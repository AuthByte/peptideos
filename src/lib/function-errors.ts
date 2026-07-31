import { FunctionsHttpError } from '@supabase/supabase-js'

export async function formatFunctionError(error: unknown, fallback: string): Promise<string> {
  if (error instanceof FunctionsHttpError) {
    const response = error.context
    if (response?.status === 401) {
      return 'Edge function auth failed (401). Use the legacy anon JWT key in VITE_SUPABASE_ANON_KEY, not the sb_publishable_ key.'
    }

    try {
      const body = await response.clone().json()
      if (body && typeof body === 'object' && 'error' in body && typeof body.error === 'string') {
        return body.error
      }
    } catch {
      // ignore JSON parse errors
    }

    return `${fallback} (HTTP ${response?.status ?? 'error'})`
  }

  if (error instanceof Error && error.message) {
    return error.message
  }

  return fallback
}
