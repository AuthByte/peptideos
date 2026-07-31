export type CompoundType = 'Peptide' | 'Supplement' | 'Medication'
export type EvidenceSignal = 'Human data' | 'Early human' | 'Preclinical'

export type CompoundAtlasRow = {
  id: string
  slug: string
  name: string
  compound_type: CompoundType
  evidence_signal: EvidenceSignal
  category_slug: string
  category: string
  score: number
  confidence: string
  summary: string
  papers_count: number
  trend: string | null
  benefits: string[]
  cautions: string[]
  half_life: string | null
  typical_dose_range: string | null
  storage: string | null
  administration_routes: string[]
  common_stacks: { slug: string; name: string }[]
  research_findings: string[]
  reported_effects: string[]
  community_reports: CommunityReportRow[]
}

export type CommunityReportRow = {
  id: string
  source_type: 'reddit' | 'twitter' | 'forum'
  source_label: string
  author_handle: string | null
  title: string | null
  excerpt: string
  url: string
  posted_at: string | null
}

export type Database = {
  public: {
    Tables: {
      compound_atlas: {
        Row: CompoundAtlasRow
        Insert: never
        Update: never
        Relationships: []
      }
    }
    Views: {
      compound_atlas: {
        Row: CompoundAtlasRow
      }
    }
    Functions: Record<string, never>
    Enums: {
      compound_type: CompoundType
      evidence_signal: EvidenceSignal
      paper_analysis_status: 'pending' | 'analyzing' | 'complete' | 'failed'
    }
  }
}
