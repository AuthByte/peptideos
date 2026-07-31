import { formatFunctionError } from './function-errors'
import { supabase } from './supabase'

export type CommunityIngestResult = {
  compound_slug: string
  reports_found: number
  reports_saved: number
  status: 'complete' | 'failed'
  error?: string
}

export const COMMUNITY_SUBREDDITS = [
  'Biohackers',
  'Peptides',
  'Nootropics',
  'Supplements',
  'Longevity',
  'PeptideForum',
] as const

export async function ingestCommunityReports(options?: {
  compoundSlug?: string
  all?: boolean
  maxPerCompound?: number
}): Promise<CommunityIngestResult[]> {
  const { data, error } = await supabase.functions.invoke<
    { results: CommunityIngestResult[] } | { error: string }
  >('ingest-community', {
    body: {
      compound_slug: options?.compoundSlug,
      all: options?.all ?? false,
      max_per_compound: options?.maxPerCompound ?? 4,
    },
  })

  if (error) throw new Error(await formatFunctionError(error, 'Community sync failed'))
  if (!data) throw new Error('Community ingestion returned no data')
  if ('error' in data) throw new Error(data.error)

  return data.results
}
