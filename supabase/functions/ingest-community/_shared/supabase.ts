import { createClient } from 'https://esm.sh/@supabase/supabase-js@2.49.1'

export function createServiceClient() {
  const url = Deno.env.get('SUPABASE_URL')
  const key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')

  if (!url || !key) {
    throw new Error('Missing Supabase service credentials in edge runtime')
  }

  return createClient(url, key, {
    auth: { persistSession: false, autoRefreshToken: false },
  })
}

export type CompoundCatalogRow = {
  id: string
  slug: string
  name: string
  compound_type: string
  evidence_signal: string
  category: string
  score: number
  confidence: string
  summary: string
  benefits: string[]
  cautions: string[]
}
