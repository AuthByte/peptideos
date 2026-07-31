const OPENROUTER_URL = 'https://openrouter.ai/api/v1/chat/completions'

/** Free models tried in order when one is degraded or unavailable. */
export const FAST_MODELS = [
  'openai/gpt-oss-20b:free',
  'nvidia/nemotron-3-nano-omni-30b-a3b-reasoning:free',
  'meta-llama/llama-3.3-70b-instruct:free',
  'meta-llama/llama-3.2-3b-instruct:free',
] as const

export const MODELS = {
  fast: FAST_MODELS[0],
  fastFallbacks: FAST_MODELS,
  digest: 'anthropic/claude-sonnet-4.6',
} as const

type ChatMessage = { role: 'system' | 'user' | 'assistant'; content: string }

function parseOpenRouterError(status: number, detail: string): string {
  try {
    const payload = JSON.parse(detail) as {
      error?: { message?: string; metadata?: { raw?: string; provider_name?: string } }
    }
    const raw = payload.error?.metadata?.raw
    if (raw) {
      const inner = JSON.parse(raw) as { detail?: string; title?: string }
      if (inner.detail?.includes('DEGRADED')) {
        return 'The AI model is temporarily degraded on OpenRouter. Retrying with a fallback model…'
      }
      if (inner.detail) return inner.detail
    }
    if (payload.error?.message) return payload.error.message
  } catch {
    // fall through
  }
  return `OpenRouter request failed (${status})`
}

async function chatCompletionOnce(options: {
  model: string
  messages: ChatMessage[]
  json?: boolean
  maxTokens?: number
}): Promise<string> {
  const apiKey = Deno.env.get('OPENROUTER_API_KEY')
  if (!apiKey) {
    throw new Error('OPENROUTER_API_KEY is not configured on Supabase Edge Functions')
  }

  const response = await fetch(OPENROUTER_URL, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${apiKey}`,
      'Content-Type': 'application/json',
      'HTTP-Referer': 'https://peptideos.app',
      'X-Title': 'Peptideos',
    },
    body: JSON.stringify({
      model: options.model,
      messages: options.messages,
      max_tokens: options.maxTokens ?? 1200,
      ...(options.json ? { response_format: { type: 'json_object' } } : {}),
    }),
  })

  if (!response.ok) {
    const detail = await response.text()
    throw new Error(parseOpenRouterError(response.status, detail))
  }

  const payload = await response.json()
  const message = payload?.choices?.[0]?.message
  const content = message?.content

  if (typeof content === 'string' && content.trim()) {
    return content.trim()
  }

  const reasoning = message?.reasoning
  if (typeof reasoning === 'string' && reasoning.trim()) {
    const jsonMatch = reasoning.match(/\{[\s\S]*\}/)
    if (jsonMatch) return jsonMatch[0]
  }

  throw new Error('OpenRouter returned an empty response')
}

function isRetryableModelError(message: string): boolean {
  return /degraded|provider returned error|no endpoints found|rate-limited|empty response|429|503|502|404|timeout/i.test(
    message,
  )
}

export async function chatCompletion(options: {
  model: string | readonly string[]
  messages: ChatMessage[]
  json?: boolean
  maxTokens?: number
}): Promise<string> {
  const models = typeof options.model === 'string' ? [options.model] : [...options.model]
  let lastError: Error | null = null

  for (const model of models) {
    try {
      return await chatCompletionOnce({ ...options, model })
    } catch (error) {
      const err = error instanceof Error ? error : new Error(String(error))
      lastError = err
      if (!isRetryableModelError(err.message)) throw err
    }
  }

  throw lastError ?? new Error('All AI models failed. Try again in a few minutes.')
}

export function parseJson<T>(raw: string): T {
  const cleaned = raw.replace(/^```json\s*/i, '').replace(/^```\s*/i, '').replace(/\s*```$/, '')
  return JSON.parse(cleaned) as T
}
