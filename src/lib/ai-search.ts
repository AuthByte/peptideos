import { formatFunctionError } from './function-errors'
import { supabase } from './supabase'

export type AiSearchMatch = {
  slug: string
  relevance: number
  reason: string
}

export type AiSearchResult = {
  query: string
  summary: string
  matches: AiSearchMatch[]
}

export async function searchCompoundsWithAi(query: string): Promise<AiSearchResult> {
  if (import.meta.env.DEV) {
    const response = await fetch('/api/ai-search', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ query }),
    })

    const payload = (await response.json()) as AiSearchResult | { error: string }
    if (!response.ok) throw new Error('error' in payload ? payload.error : 'AI search failed')
    if ('error' in payload) throw new Error(payload.error)
    return payload
  }

  const { data, error } = await supabase.functions.invoke<AiSearchResult | { error: string }>(
    'ai-search',
    { body: { query } },
  )

  if (error) throw new Error(await formatFunctionError(error, 'AI search failed'))
  if (!data) throw new Error('AI search returned no data')
  if ('error' in data) throw new Error(data.error)

  return data
}
