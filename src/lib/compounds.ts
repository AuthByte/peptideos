import { supabase } from './supabase'
import type { CompoundAtlasRow, CommunityReportRow, EvidenceSignal } from '../types/database'

export type StackRef = { slug: string; name: string }

export type CommunityReport = {
  id: string
  sourceType: CommunityReportRow['source_type']
  sourceLabel: string
  authorHandle: string | null
  title: string | null
  excerpt: string
  url: string
  postedAt: string | null
}

export type Compound = {
  id: string
  slug: string
  name: string
  type: 'Peptide' | 'Supplement' | 'Medication'
  signal: EvidenceSignal
  category: string
  score: number
  confidence: string
  summary: string
  benefits: string[]
  cautions: string[]
  papers: number
  trend: string
  halfLife: string | null
  typicalDoseRange: string | null
  storage: string | null
  administrationRoutes: string[]
  commonStacks: StackRef[]
  researchFindings: string[]
  reportedEffects: string[]
  communityReports: CommunityReport[]
}

function asStringArray(value: unknown): string[] {
  if (!Array.isArray(value)) return []
  return value.filter((item): item is string => typeof item === 'string')
}

function asStackArray(value: unknown): StackRef[] {
  if (!Array.isArray(value)) return []
  return value
    .filter((item): item is { slug: string; name: string } => {
      return (
        typeof item === 'object' &&
        item !== null &&
        typeof (item as StackRef).slug === 'string' &&
        typeof (item as StackRef).name === 'string'
      )
    })
    .map((item) => ({ slug: item.slug, name: item.name }))
}

function asCommunityReports(value: unknown): CommunityReport[] {
  if (!Array.isArray(value)) return []
  return value
    .filter((item): item is CommunityReportRow => {
      return (
        typeof item === 'object' &&
        item !== null &&
        typeof (item as CommunityReportRow).id === 'string' &&
        typeof (item as CommunityReportRow).excerpt === 'string'
      )
    })
    .map((item) => ({
      id: item.id,
      sourceType: item.source_type,
      sourceLabel: item.source_label,
      authorHandle: item.author_handle,
      title: item.title,
      excerpt: item.excerpt,
      url: item.url,
      postedAt: item.posted_at,
    }))
}

function mapRow(row: CompoundAtlasRow): Compound {
  return {
    id: row.id,
    slug: row.slug,
    name: row.name,
    type: row.compound_type,
    signal: row.evidence_signal,
    category: row.category,
    score: row.score,
    confidence: row.confidence,
    summary: row.summary,
    benefits: asStringArray(row.benefits),
    cautions: asStringArray(row.cautions),
    papers: row.papers_count,
    trend: row.trend ?? '',
    halfLife: row.half_life,
    typicalDoseRange: row.typical_dose_range,
    storage: row.storage,
    administrationRoutes: asStringArray(row.administration_routes),
    commonStacks: asStackArray(row.common_stacks),
    researchFindings: asStringArray(row.research_findings),
    reportedEffects: asStringArray(row.reported_effects),
    communityReports: asCommunityReports(row.community_reports),
  }
}

export async function fetchCompounds(): Promise<Compound[]> {
  const { data, error } = await supabase
    .from('compound_atlas')
    .select('*')
    .order('score', { ascending: false })

  if (error) throw error
  return (data ?? []).map(mapRow)
}
