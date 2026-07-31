import { corsHeaders, jsonResponse } from './_shared/cors.ts'
import { chatCompletion, MODELS, parseJson } from './_shared/openrouter.ts'
import { createServiceClient, type CompoundCatalogRow } from './_shared/supabase.ts'

type SearchMatch = {
  slug: string
  relevance: number
  reason: string
}

type SearchResponse = {
  query: string
  summary: string
  matches: SearchMatch[]
}

function compactCatalog(rows: CompoundCatalogRow[]) {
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

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  if (req.method !== 'POST') {
    return jsonResponse({ error: 'Method not allowed' }, 405)
  }

  try {
    const body = await req.json()
    const query = typeof body?.query === 'string' ? body.query.trim() : ''

    if (!query) {
      return jsonResponse({ error: 'query is required' }, 400)
    }

    const supabase = createServiceClient()
    const { data, error } = await supabase.from('compound_atlas').select('*')

    if (error) throw error

    const catalog = compactCatalog((data ?? []) as CompoundCatalogRow[])

    if (catalog.length === 0) {
      return jsonResponse({
        query,
        summary: 'No compounds are in the database yet.',
        matches: [],
      } satisfies SearchResponse)
    }

    const raw = await chatCompletion({
      model: MODELS.fastFallbacks,
      json: true,
      maxTokens: 1500,
      messages: [
        {
          role: 'system',
          content:
            'You are a biomedical research assistant for a peptide and supplement evidence atlas. Match user intent to compounds using benefits, categories, evidence signal, and summaries. Return strict JSON only.',
        },
        {
          role: 'user',
          content: JSON.stringify({
            task: 'Rank compounds for the user query. Prefer semantic benefit matches over exact name matches.',
            query,
            compounds: catalog,
            output_schema: {
              summary: 'one sentence overview for the user',
              matches: [
                {
                  slug: 'compound slug',
                  relevance: '0-100 integer',
                  reason: 'short reason tied to evidence in catalog',
                },
              ],
            },
            rules: [
              'Return up to 6 matches sorted by relevance descending.',
              'Only use slugs from the provided catalog.',
              'If nothing fits, return an empty matches array with a helpful summary.',
            ],
          }),
        },
      ],
    })

    const parsed = parseJson<SearchResponse>(raw)
    const allowed = new Set(catalog.map((item) => item.slug))
    const matches = (parsed.matches ?? [])
      .filter((match) => allowed.has(match.slug))
      .map((match) => ({
        slug: match.slug,
        relevance: Math.max(0, Math.min(100, Number(match.relevance) || 0)),
        reason: match.reason,
      }))
      .sort((a, b) => b.relevance - a.relevance)
      .slice(0, 6)

    return jsonResponse({
      query,
      summary: parsed.summary ?? 'Here are the closest matches from the atlas.',
      matches,
    } satisfies SearchResponse)
  } catch (error) {
    const message = error instanceof Error ? error.message : 'AI search failed'
    return jsonResponse({ error: message }, 500)
  }
})
