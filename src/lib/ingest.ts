import { formatFunctionError } from './function-errors'
import { supabase } from './supabase'

export type IngestResult = {
  compound_slug: string
  papers_found: number
  papers_digested: number
  status: 'complete' | 'failed'
  error?: string
}

export async function ingestPubmed(options?: {
  compoundSlug?: string
  all?: boolean
  maxPerCompound?: number
}): Promise<IngestResult[]> {
  const { data, error } = await supabase.functions.invoke<{ results: IngestResult[] } | { error: string }>(
    'ingest-pubmed',
    {
      body: {
        compound_slug: options?.compoundSlug,
        all: options?.all ?? false,
        max_per_compound: options?.maxPerCompound ?? 3,
      },
    },
  )

  if (error) throw new Error(await formatFunctionError(error, 'PubMed sync failed'))
  if (!data) throw new Error('PubMed ingestion returned no data')
  if ('error' in data) throw new Error(data.error)

  return data.results
}
