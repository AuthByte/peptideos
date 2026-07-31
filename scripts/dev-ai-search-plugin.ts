import type { IncomingMessage } from 'node:http'
import type { Plugin } from 'vite'
import { loadEnv } from 'vite'

const FAST_MODELS = [
  'openai/gpt-oss-20b:free',
  'nvidia/nemotron-3-nano-omni-30b-a3b-reasoning:free',
  'meta-llama/llama-3.3-70b-instruct:free',
  'meta-llama/llama-3.2-3b-instruct:free',
] as const

function isRetryableModelError(message: string): boolean {
  return /degraded|provider returned error|no endpoints found|rate-limited|empty response|429|503|502|404|timeout/i.test(
    message,
  )
}

function readBody(req: IncomingMessage): Promise<string> {
  return new Promise((resolve, reject) => {
    const chunks: Buffer[] = []
    req.on('data', (chunk) => chunks.push(Buffer.from(chunk)))
    req.on('end', () => resolve(Buffer.concat(chunks).toString('utf8')))
    req.on('error', reject)
  })
}

function compactCatalog(rows: Array<Record<string, unknown>>) {
  return rows.map((row) => ({
    slug: row.slug,
    name: row.name,
    type: row.compound_type,
    signal: row.evidence_signal,
    category: row.category,
    score: row.score,
    summary:
      typeof row.summary === 'string' && row.summary.length > 180
        ? `${row.summary.slice(0, 177)}…`
        : row.summary,
    benefits: row.benefits,
  }))
}

function parseOpenRouterError(status: number, detail: string): string {
  try {
    const payload = JSON.parse(detail) as {
      error?: { message?: string; metadata?: { raw?: string } }
    }
    const raw = payload.error?.metadata?.raw
    if (raw) {
      const inner = JSON.parse(raw) as { detail?: string }
      if (inner.detail?.includes('DEGRADED')) {
        return 'AI model temporarily degraded — trying fallback…'
      }
      if (inner.detail) return inner.detail
    }
    if (payload.error?.message) return payload.error.message
  } catch {
    // ignore
  }
  return `OpenRouter request failed (${status})`
}

async function callOpenRouter(apiKey: string, model: string, query: string, catalog: unknown[]) {
  const response = await fetch('https://openrouter.ai/api/v1/chat/completions', {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${apiKey}`,
      'Content-Type': 'application/json',
      'HTTP-Referer': 'http://localhost:5174',
      'X-Title': 'Peptideos Dev',
    },
    body: JSON.stringify({
      model,
      response_format: { type: 'json_object' },
      max_tokens: 1500,
      messages: [
        {
          role: 'system',
          content:
            'You are a biomedical research assistant for a peptide and supplement evidence atlas. Return strict JSON only.',
        },
        {
          role: 'user',
          content: JSON.stringify({
            task: 'Rank compounds for the user query. Prefer semantic benefit matches over exact name matches.',
            query,
            compounds: catalog,
            output_schema: {
              summary: 'one sentence overview',
              matches: [{ slug: 'string', relevance: '0-100', reason: 'string' }],
            },
            rules: [
              'Return up to 6 matches sorted by relevance descending.',
              'Only use slugs from the provided catalog.',
            ],
          }),
        },
      ],
    }),
  })

  if (!response.ok) {
    throw new Error(parseOpenRouterError(response.status, await response.text()))
  }

  const payload = (await response.json()) as {
    choices?: Array<{ message?: { content?: string; reasoning?: string } }>
  }
  const message = payload.choices?.[0]?.message
  const content = message?.content
  if (typeof content === 'string' && content.trim()) return content.trim()

  const reasoning = message?.reasoning
  if (typeof reasoning === 'string') {
    const jsonMatch = reasoning.match(/\{[\s\S]*\}/)
    if (jsonMatch) return jsonMatch[0]
  }

  throw new Error('OpenRouter returned empty content')
}

export function devAiSearchPlugin(): Plugin {
  return {
    name: 'dev-ai-search',
    configureServer(server) {
      const env = loadEnv(server.config.mode, server.config.envDir ?? process.cwd(), '')

      server.middlewares.use('/api/ai-search', async (req, res) => {
        if (req.method === 'OPTIONS') {
          res.statusCode = 204
          res.end()
          return
        }

        if (req.method !== 'POST') {
          res.statusCode = 405
          res.end('Method not allowed')
          return
        }

        try {
          const apiKey = env.OPENROUTER_API_KEY
          const supabaseUrl = env.VITE_SUPABASE_URL
          const supabaseKey = env.VITE_SUPABASE_ANON_KEY

          if (!apiKey) throw new Error('OPENROUTER_API_KEY missing in .env')
          if (!supabaseUrl || !supabaseKey) throw new Error('Supabase env vars missing')

          const body = JSON.parse(await readBody(req)) as { query?: string }
          const query = body.query?.trim() ?? ''
          if (!query) {
            res.statusCode = 400
            res.end(JSON.stringify({ error: 'query is required' }))
            return
          }

          const catalogResponse = await fetch(`${supabaseUrl}/rest/v1/compound_atlas?select=*`, {
            headers: {
              apikey: supabaseKey,
              Authorization: `Bearer ${supabaseKey}`,
            },
          })

          if (!catalogResponse.ok) {
            throw new Error(`Failed to load catalog (${catalogResponse.status})`)
          }

          const catalog = compactCatalog((await catalogResponse.json()) as Array<Record<string, unknown>>)

          let content: string | null = null
          let lastError: Error | null = null

          for (const model of FAST_MODELS) {
            try {
              content = await callOpenRouter(apiKey, model, query, catalog)
              break
            } catch (error) {
              const err = error instanceof Error ? error : new Error(String(error))
              lastError = err
              if (!isRetryableModelError(err.message)) throw err
            }
          }

          if (!content) {
            throw lastError ?? new Error('All AI models failed')
          }

          const parsed = JSON.parse(content.replace(/^```json\s*/i, '').replace(/```$/, ''))
          const allowed = new Set(catalog.map((item) => item.slug as string))
          const matches = (parsed.matches ?? [])
            .filter((match: { slug: string }) => allowed.has(match.slug))
            .map((match: { slug: string; relevance: number; reason: string }) => ({
              slug: match.slug,
              relevance: Math.max(0, Math.min(100, Number(match.relevance) || 0)),
              reason: match.reason,
            }))
            .sort((a: { relevance: number }, b: { relevance: number }) => b.relevance - a.relevance)
            .slice(0, 6)

          res.setHeader('Content-Type', 'application/json')
          res.end(
            JSON.stringify({
              query,
              summary: parsed.summary ?? 'Here are the closest matches from the atlas.',
              matches,
            }),
          )
        } catch (error) {
          res.statusCode = 500
          res.end(JSON.stringify({ error: error instanceof Error ? error.message : 'AI search failed' }))
        }
      })
    },
  }
}
