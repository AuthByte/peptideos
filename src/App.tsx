import type { CSSProperties } from 'react'
import { useEffect, useMemo, useState } from 'react'
import { CompoundProfilePanels } from './components/CompoundProfilePanels'
import { searchCompoundsWithAi, type AiSearchMatch } from './lib/ai-search'
import { COMMUNITY_SUBREDDITS, ingestCommunityReports } from './lib/community-ingest'
import { fetchCompounds, type Compound } from './lib/compounds'
import { ingestPubmed } from './lib/ingest'

const categories = [
  'All',
  'Recovery',
  'Metabolic',
  'Cognitive',
  'Longevity',
  'Vitamins & Minerals',
  'Pharmacy & Grocery',
  'Nootropics',
]

const compoundTypeFilters = [
  { value: 'All', label: 'All' },
  { value: 'Peptide', label: 'Peptides' },
  { value: 'Supplement', label: 'Supplements' },
  { value: 'Medication', label: 'Medications' },
] as const

type CompoundTypeFilter = (typeof compoundTypeFilters)[number]['value']

const typeBadgeTone: Record<Compound['type'], string> = {
  Peptide: 'border-violet-300/25 bg-violet-300/10 text-violet-100',
  Supplement: 'border-white/10 bg-white/[0.04] text-stone-400',
  Medication: 'border-sky-300/30 bg-sky-300/10 text-sky-100',
}

const scoreTone: Record<Compound['signal'], string> = {
  'Human data': 'border-emerald-300/30 bg-emerald-300/10 text-emerald-100',
  'Early human': 'border-amber-300/30 bg-amber-300/10 text-amber-100',
  Preclinical: 'border-stone-300/25 bg-stone-300/10 text-stone-100',
}

function CompoundSkeleton({ index }: { index: number }) {
  return (
    <div
      className="rounded-[1.75rem] border border-white/10 bg-white/[0.035] p-5"
      style={{ '--index': index } as CSSProperties}
    >
      <div className="flex items-start justify-between gap-4">
        <div className="flex-1 space-y-4">
          <div className="flex gap-2">
            <div className="h-7 w-20 animate-pulse rounded-full bg-white/10" />
            <div className="h-7 w-24 animate-pulse rounded-full bg-white/10" />
          </div>
          <div className="h-8 w-48 animate-pulse rounded-lg bg-white/10" />
        </div>
        <div className="h-10 w-12 animate-pulse rounded-lg bg-white/10" />
      </div>
      <div className="mt-5 space-y-2">
        <div className="h-4 w-full animate-pulse rounded bg-white/10" />
        <div className="h-4 w-5/6 animate-pulse rounded bg-white/10" />
        <div className="h-4 w-4/6 animate-pulse rounded bg-white/10" />
      </div>
      <div className="mt-5 grid gap-4 sm:grid-cols-2">
        <div className="space-y-2">
          <div className="h-3 w-20 animate-pulse rounded bg-white/10" />
          <div className="h-4 w-full animate-pulse rounded bg-white/10" />
          <div className="h-4 w-4/5 animate-pulse rounded bg-white/10" />
        </div>
        <div className="space-y-2">
          <div className="h-3 w-20 animate-pulse rounded bg-white/10" />
          <div className="h-4 w-full animate-pulse rounded bg-white/10" />
          <div className="h-4 w-4/5 animate-pulse rounded bg-white/10" />
        </div>
      </div>
    </div>
  )
}

function App() {
  const [compounds, setCompounds] = useState<Compound[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [activeCategory, setActiveCategory] = useState('All')
  const [activeType, setActiveType] = useState<CompoundTypeFilter>('All')
  const [query, setQuery] = useState('')
  const [aiQuery, setAiQuery] = useState('')
  const [aiSummary, setAiSummary] = useState<string | null>(null)
  const [aiMatches, setAiMatches] = useState<AiSearchMatch[]>([])
  const [aiSearching, setAiSearching] = useState(false)
  const [aiSearchError, setAiSearchError] = useState<string | null>(null)
  const [ingesting, setIngesting] = useState(false)
  const [ingestStatus, setIngestStatus] = useState<string | null>(null)
  const [communityIngesting, setCommunityIngesting] = useState(false)
  const [communityStatus, setCommunityStatus] = useState<string | null>(null)
  const [expandedSlug, setExpandedSlug] = useState<string | null>(null)

  async function reloadCompounds() {
    setLoading(true)
    setError(null)

    try {
      const data = await fetchCompounds()
      setCompounds(data)
    } catch (err) {
      const message = err instanceof Error ? err.message : 'Failed to load compounds'
      setError(
        message.includes('fetch failed')
          ? 'Could not reach Supabase. Check your connection and try again.'
          : message,
      )
      setCompounds([])
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    let cancelled = false

    fetchCompounds()
      .then((data) => {
        if (!cancelled) setCompounds(data)
      })
      .catch((err) => {
        if (!cancelled) {
          const message = err instanceof Error ? err.message : 'Failed to load compounds'
          setError(
            message.includes('fetch failed')
              ? 'Could not reach Supabase. Check your connection and try again.'
              : message,
          )
          setCompounds([])
        }
      })
      .finally(() => {
        if (!cancelled) setLoading(false)
      })

    return () => {
      cancelled = true
    }
  }, [])

  const trimmedAiQuery = aiQuery.trim()
  const isAiSearchActive = trimmedAiQuery.length > 0

  useEffect(() => {
    if (!isAiSearchActive) return

    let cancelled = false

    const timeout = window.setTimeout(() => {
      setAiSearching(true)
      setAiSearchError(null)

      searchCompoundsWithAi(trimmedAiQuery)
        .then((result) => {
          if (cancelled) return
          setAiSummary(result.summary)
          setAiMatches(result.matches)
        })
        .catch((err) => {
          if (cancelled) return
          const message = err instanceof Error ? err.message : 'AI search failed'
          setAiSearchError(message)
          setAiSummary(null)
          setAiMatches([])
        })
        .finally(() => {
          if (!cancelled) setAiSearching(false)
        })
    }, 450)

    return () => {
      cancelled = true
      window.clearTimeout(timeout)
    }
  }, [isAiSearchActive, trimmedAiQuery])

  const aiReasonBySlug = useMemo(
    () => new Map(aiMatches.map((match) => [match.slug, match.reason])),
    [aiMatches],
  )

  const typeCounts = useMemo(() => {
    const counts: Record<CompoundTypeFilter, number> = {
      All: compounds.length,
      Peptide: 0,
      Supplement: 0,
      Medication: 0,
    }

    for (const compound of compounds) {
      if (compound.type === 'Peptide') counts.Peptide += 1
      else if (compound.type === 'Supplement') counts.Supplement += 1
      else if (compound.type === 'Medication') counts.Medication += 1
    }

    return counts
  }, [compounds])

  const filteredCompounds = useMemo(() => {
    const normalizedQuery = query.trim().toLowerCase()

    let list = compounds.filter((compound) => {
      const categoryMatch = activeCategory === 'All' || compound.category === activeCategory
      const typeMatch = activeType === 'All' || compound.type === activeType
      const queryMatch =
        !normalizedQuery ||
        [compound.name, compound.type, compound.category, compound.summary]
          .join(' ')
          .toLowerCase()
          .includes(normalizedQuery)

      return categoryMatch && typeMatch && queryMatch
    })

    if (isAiSearchActive && aiMatches.length > 0) {
      const rank = new Map(aiMatches.map((match, index) => [match.slug, index]))
      list = list
        .filter((compound) => rank.has(compound.slug))
        .sort((a, b) => (rank.get(a.slug) ?? 99) - (rank.get(b.slug) ?? 99))
    }

    return list
  }, [activeCategory, activeType, aiMatches, compounds, isAiSearchActive, query])

  async function syncCommunity() {
    setCommunityIngesting(true)
    setCommunityStatus(null)

    try {
      const results = await ingestCommunityReports({ all: true, maxPerCompound: 3 })
      const saved = results.reduce((sum, item) => sum + item.reports_saved, 0)
      const failed = results.filter((item) => item.status === 'failed').length
      setCommunityStatus(
        failed > 0
          ? `Saved ${saved} community reports. ${failed} compound(s) had errors.`
          : `Saved ${saved} first-hand reports from Reddit.`,
      )
      await reloadCompounds()
    } catch (err) {
      const message = err instanceof Error ? err.message : 'Community sync failed'
      setCommunityStatus(message)
    } finally {
      setCommunityIngesting(false)
    }
  }

  async function syncPubMed() {
    setIngesting(true)
    setIngestStatus(null)

    try {
      const results = await ingestPubmed({ all: true, maxPerCompound: 2 })
      const digested = results.reduce((sum, item) => sum + item.papers_digested, 0)
      const failed = results.filter((item) => item.status === 'failed').length
      setIngestStatus(
        failed > 0
          ? `Synced ${digested} papers. ${failed} compound(s) had errors.`
          : `Synced ${digested} new paper analyses from PubMed.`,
      )
      await reloadCompounds()
    } catch (err) {
      const message = err instanceof Error ? err.message : 'PubMed sync failed'
      setIngestStatus(message)
    } finally {
      setIngesting(false)
    }
  }

  const heroStats = useMemo(() => {
    const papersTotal = compounds.reduce((sum, compound) => sum + compound.papers, 0)
    const evidenceTiers = new Set(compounds.map((compound) => compound.signal)).size

    return [
      [papersTotal.toLocaleString(), 'papers indexed'],
      [String(compounds.length), compounds.length === 1 ? 'compound' : 'compounds'],
      [String(evidenceTiers), 'evidence tiers'],
    ] as const
  }, [compounds])

  return (
    <main className="min-h-[100dvh] overflow-hidden bg-[#0f1411] text-stone-100">
      <div className="pointer-events-none fixed inset-0 bg-[radial-gradient(circle_at_18%_12%,rgba(204,169,96,0.18),transparent_28%),radial-gradient(circle_at_80%_18%,rgba(66,130,96,0.18),transparent_30%),linear-gradient(135deg,rgba(255,255,255,0.04),transparent_35%)]" />
      <div className="noise-layer" />

      <div className="relative mx-auto flex min-h-[100dvh] max-w-[1400px] flex-col px-4 py-4 sm:px-6 lg:px-8">
        <header className="flex flex-col gap-4 border-b border-white/10 pb-5 md:flex-row md:items-center md:justify-between">
          <a href="#atlas" className="group flex w-fit items-center gap-3">
            <span className="grid size-11 place-items-center rounded-2xl border border-amber-200/25 bg-amber-200/10 shadow-[inset_0_1px_0_rgba(255,255,255,0.12)] transition-transform duration-300 group-hover:-rotate-3">
              <span className="h-5 w-5 rounded-full border border-amber-100/80 bg-[conic-gradient(from_140deg,#f6d58c,#58745d,#f6d58c)]" />
            </span>
            <span>
              <span className="block font-display text-xl tracking-tight text-stone-50">Peptideos</span>
              <span className="block font-mono text-[10px] uppercase tracking-[0.34em] text-stone-500">
                AI evidence atlas
              </span>
            </span>
          </a>

          <nav className="flex flex-wrap items-center gap-2 text-sm text-stone-300">
            {['Atlas'].map((item) => (
              <a
                key={item}
                href={`#${item.toLowerCase().replaceAll(' ', '-')}`}
                className="rounded-full border border-white/10 px-4 py-2 transition duration-300 hover:border-amber-200/40 hover:bg-white/[0.08] focus:outline-none focus:ring-2 focus:ring-amber-200/60"
              >
                {item}
              </a>
            ))}
          </nav>
        </header>

        <section className="py-10 lg:py-14">
          <p className="mb-5 w-fit rounded-full border border-emerald-200/25 bg-emerald-200/10 px-4 py-2 font-mono text-xs uppercase tracking-[0.28em] text-emerald-100">
            Literature first, hype second
          </p>
          <h1 className="max-w-4xl font-display text-5xl leading-[0.92] tracking-[-0.08em] text-stone-50 sm:text-7xl lg:text-8xl">
            Peptides and supplements scored like a research desk.
          </h1>
          <p className="mt-6 max-w-2xl text-base leading-8 text-stone-300 sm:text-lg">
            Browse compounds, compare evidence strength, and preview how AI-analyzed medical papers
            could translate into practical benefit maps, cautions, and protocol ideas.
          </p>

          <div className="mt-8 max-w-3xl">
            <label htmlFor="ai-search" className="font-mono text-xs uppercase tracking-[0.28em] text-stone-500">
              AI natural language search
            </label>
            <div className="relative mt-3">
              <input
                id="ai-search"
                value={aiQuery}
                onChange={(event) => {
                  const value = event.target.value
                  setAiQuery(value)
                  if (!value.trim()) {
                    setAiSummary(null)
                    setAiMatches([])
                    setAiSearchError(null)
                    setAiSearching(false)
                  }
                }}
                placeholder="e.g. cognitive support peptides, recovery after tendon injury"
                disabled={loading}
                className="w-full rounded-[1.75rem] border border-emerald-200/25 bg-black/30 px-5 py-4 text-base text-stone-100 outline-none transition placeholder:text-stone-600 focus:border-emerald-200/50 focus:ring-2 focus:ring-emerald-200/15 disabled:cursor-not-allowed disabled:opacity-50"
              />
              {aiSearching ? (
                <span className="pointer-events-none absolute right-5 top-1/2 -translate-y-1/2 font-mono text-xs uppercase tracking-[0.2em] text-emerald-200">
                  Matching
                </span>
              ) : null}
            </div>
            {aiSearchError ? (
              <p className="mt-3 text-sm text-rose-300">{aiSearchError}</p>
            ) : isAiSearchActive && aiSummary ? (
              <p className="mt-3 text-sm leading-7 text-stone-300">{aiSummary}</p>
            ) : (
              <p className="mt-3 text-sm text-stone-500">
                Describe a goal or benefit. AI ranks compounds from your database by evidence fit.
              </p>
            )}
          </div>

          <div className="mt-8 grid max-w-3xl gap-3 sm:grid-cols-3">
            {loading
              ? Array.from({ length: 3 }, (_, index) => (
                  <div key={index} className="border-l border-amber-200/30 pl-4">
                    <div className="h-9 w-16 animate-pulse rounded bg-white/10" />
                    <div className="mt-2 h-4 w-24 animate-pulse rounded bg-white/10" />
                  </div>
                ))
              : heroStats.map(([value, label]) => (
                  <div key={label} className="border-l border-amber-200/30 pl-4">
                    <p className="font-mono text-3xl tracking-[-0.08em] text-amber-100">{value}</p>
                    <p className="text-sm uppercase tracking-[0.2em] text-stone-500">{label}</p>
                  </div>
                ))}
          </div>
        </section>

        <section id="atlas" className="grid gap-6 lg:grid-cols-[300px_1fr]">
          <aside className="space-y-4">
            <div className="glass-panel rounded-[1.75rem] p-4">
              <label htmlFor="compound-search" className="block text-sm font-medium text-stone-200">
                Filter compounds
              </label>
              <p className="mt-1 text-sm text-stone-500">Keyword filter on top of AI results.</p>
              <input
                id="compound-search"
                value={query}
                onChange={(event) => setQuery(event.target.value)}
                placeholder="Try creatine or metabolic"
                disabled={loading}
                className="mt-4 w-full rounded-2xl border border-white/10 bg-black/25 px-4 py-3 text-sm text-stone-100 outline-none transition placeholder:text-stone-600 focus:border-amber-200/60 focus:ring-2 focus:ring-amber-200/20 disabled:cursor-not-allowed disabled:opacity-50"
              />
            </div>

            <div className="glass-panel rounded-[1.75rem] p-4">
              <p className="text-sm font-medium text-stone-200">Filter by intent</p>
              <div className="mt-4 flex flex-wrap gap-2">
                {categories.map((category) => (
                  <button
                    key={category}
                    type="button"
                    onClick={() => setActiveCategory(category)}
                    disabled={loading}
                    className={`rounded-full border px-4 py-2 text-sm transition active:translate-y-[1px] disabled:cursor-not-allowed disabled:opacity-50 ${
                      activeCategory === category
                        ? 'border-amber-200/60 bg-amber-200/15 text-amber-50'
                        : 'border-white/10 bg-white/[0.03] text-stone-400 hover:border-white/25 hover:text-stone-100'
                    }`}
                  >
                    {category}
                  </button>
                ))}
              </div>
            </div>

            <div id="paper-queue" className="rounded-[1.75rem] border border-amber-200/20 bg-amber-200/[0.07] p-4">
              <p className="font-mono text-xs uppercase tracking-[0.24em] text-amber-100">
                PubMed ingestion
              </p>
              <p className="mt-3 text-sm leading-6 text-stone-300">
                Fetches papers via NCBI E-utilities, stores markdown abstracts, and digests each with
                Claude Sonnet on OpenRouter.
              </p>
              {ingestStatus ? <p className="mt-3 text-sm text-stone-400">{ingestStatus}</p> : null}
              <button
                type="button"
                onClick={() => void syncPubMed()}
                disabled={ingesting || loading}
                className="mt-4 rounded-full border border-amber-200/40 px-4 py-2 text-sm text-amber-50 transition hover:bg-amber-200/10 active:translate-y-[1px] disabled:cursor-not-allowed disabled:opacity-50"
              >
                {ingesting ? 'Syncing PubMed...' : 'Sync PubMed papers'}
              </button>
            </div>

            <div className="rounded-[1.75rem] border border-emerald-200/20 bg-emerald-200/[0.06] p-4">
              <p className="font-mono text-xs uppercase tracking-[0.24em] text-emerald-100">
                Community reports
              </p>
              <p className="mt-3 text-sm leading-6 text-stone-300">
                Pulls first-hand anecdotes from {COMMUNITY_SUBREDDITS.map((s) => `r/${s}`).join(', ')}.
                Twitter requires manual curation for now (no free API).
              </p>
              {communityStatus ? <p className="mt-3 text-sm text-stone-400">{communityStatus}</p> : null}
              <button
                type="button"
                onClick={() => void syncCommunity()}
                disabled={communityIngesting || loading}
                className="mt-4 rounded-full border border-emerald-200/40 px-4 py-2 text-sm text-emerald-50 transition hover:bg-emerald-200/10 active:translate-y-[1px] disabled:cursor-not-allowed disabled:opacity-50"
              >
                {communityIngesting ? 'Syncing Reddit...' : 'Sync community reports'}
              </button>
            </div>
          </aside>

          <div className="space-y-4">
            <div className="border-b border-white/10 pb-5">
              <div className="flex flex-col gap-4 lg:flex-row lg:items-start lg:justify-between">
                <div className="min-w-0 flex-1">
                  <p className="font-mono text-xs uppercase tracking-[0.28em] text-stone-500">
                    Compound atlas
                  </p>
                  <h2 className="mt-2 font-display text-3xl tracking-[-0.06em] text-stone-50 sm:text-4xl">
                    {loading
                      ? 'Loading profiles...'
                      : isAiSearchActive && aiMatches.length > 0
                        ? `${filteredCompounds.length} AI-matched profiles`
                        : `${filteredCompounds.length} research profiles`}
                  </h2>
                  <p className="mt-2 text-sm text-stone-500">
                    {loading
                      ? 'Fetching compounds from Supabase...'
                      : activeType === 'All'
                        ? `${typeCounts.Peptide} peptides · ${typeCounts.Supplement} supplements · ${typeCounts.Medication} medications`
                        : activeType === 'Peptide'
                          ? 'Research and therapeutic peptides'
                          : activeType === 'Supplement'
                            ? 'OTC vitamins, herbs, and grocery supplements'
                            : 'Prescription drugs, former pharmaceuticals, and unapproved analogs'}
                  </p>
                </div>
                <p className="max-w-sm text-sm leading-6 text-stone-500 lg:text-right">
                  Scores are placeholders for product design only. Medical decisions require a qualified clinician.
                </p>
              </div>

              <div
                className="mt-5 grid grid-cols-2 gap-px overflow-hidden rounded-2xl border border-white/10 bg-white/10 sm:grid-cols-4"
                role="tablist"
                aria-label="Filter by compound type"
              >
                {compoundTypeFilters.map((filter) => {
                  const isActive = activeType === filter.value

                  return (
                    <button
                      key={filter.value}
                      type="button"
                      role="tab"
                      aria-selected={isActive}
                      onClick={() => setActiveType(filter.value)}
                      disabled={loading}
                      className={`px-3 py-3 text-left transition duration-200 active:translate-y-px disabled:cursor-not-allowed disabled:opacity-50 sm:px-5 sm:py-4 ${
                        isActive
                          ? 'bg-[#161d19] text-stone-50'
                          : 'bg-[#111714] text-stone-500 hover:bg-[#141a17] hover:text-stone-300'
                      }`}
                    >
                      <span className="block text-sm font-medium">{filter.label}</span>
                      <span
                        className={`mt-1 block font-mono text-[11px] uppercase tracking-[0.18em] ${
                          isActive ? 'text-amber-200/80' : 'text-stone-600'
                        }`}
                      >
                        {loading ? '—' : `${typeCounts[filter.value]} items`}
                      </span>
                    </button>
                  )
                })}
              </div>
            </div>

            {error ? (
              <div className="rounded-[2rem] border border-rose-200/25 bg-rose-200/[0.06] p-10 text-center">
                <p className="font-display text-3xl tracking-[-0.05em] text-stone-100">
                  Could not load compounds
                </p>
                <p className="mx-auto mt-3 max-w-md text-sm leading-6 text-stone-400">{error}</p>
                <button
                  type="button"
                  onClick={() => void reloadCompounds()}
                  className="mt-6 rounded-full border border-amber-200/40 px-5 py-3 text-sm text-amber-50 transition hover:bg-amber-200/10 active:translate-y-[1px]"
                >
                  Retry
                </button>
              </div>
            ) : loading ? (
              <div className="grid gap-4 xl:grid-cols-2">
                {Array.from({ length: 4 }, (_, index) => (
                  <CompoundSkeleton key={index} index={index} />
                ))}
              </div>
            ) : filteredCompounds.length > 0 ? (
              <div className="grid gap-4 xl:grid-cols-2">
                {filteredCompounds.map((compound, index) => (
                  <article
                    key={compound.id}
                    className={`compound-card group rounded-[1.75rem] border border-white/10 bg-white/[0.035] p-5 transition duration-500 hover:-translate-y-1 hover:border-amber-200/30 hover:bg-white/[0.055] ${
                      expandedSlug === compound.slug ? 'xl:col-span-2' : ''
                    }`}
                    style={{ '--index': index } as CSSProperties}
                  >
                    <div className="flex items-start justify-between gap-4">
                      <div>
                        <div className="flex flex-wrap items-center gap-2">
                          <span className={`rounded-full border px-3 py-1 text-xs ${typeBadgeTone[compound.type]}`}>
                            {compound.type}
                          </span>
                          <span className={`rounded-full border px-3 py-1 text-xs ${scoreTone[compound.signal]}`}>
                            {compound.signal}
                          </span>
                        </div>
                        <h3 className="mt-5 font-display text-3xl tracking-[-0.06em] text-stone-50">
                          {compound.name}
                        </h3>
                      </div>
                      <div className="text-right">
                        <p className="font-mono text-4xl tracking-[-0.12em] text-amber-100">
                          {compound.score}
                        </p>
                        {compound.trend ? (
                          <p className="font-mono text-xs text-emerald-200">{compound.trend}</p>
                        ) : null}
                      </div>
                    </div>

                    <p className="mt-5 min-h-20 text-sm leading-7 text-stone-300">{compound.summary}</p>
                    {aiReasonBySlug.get(compound.slug) ? (
                      <p className="mt-4 rounded-2xl border border-emerald-200/20 bg-emerald-200/[0.06] p-3 text-sm text-stone-200">
                        <span className="text-emerald-200/80">Match:</span>{' '}
                        {aiReasonBySlug.get(compound.slug)}
                      </p>
                    ) : null}
                    <p className="mt-4 rounded-2xl border border-white/10 bg-black/20 p-3 text-sm text-stone-300">
                      <span className="text-stone-500">AI read:</span> {compound.confidence}
                    </p>

                    <div className="mt-5 grid gap-4 sm:grid-cols-2">
                      <div>
                        <p className="font-mono text-[11px] uppercase tracking-[0.24em] text-stone-500">
                          Benefit map
                        </p>
                        <ul className="mt-3 space-y-2">
                          {compound.benefits.map((benefit) => (
                            <li key={benefit} className="flex gap-2 text-sm text-stone-300">
                              <span className="mt-2 h-px w-4 bg-emerald-200/60" />
                              {benefit}
                            </li>
                          ))}
                        </ul>
                      </div>
                      <div>
                        <p className="font-mono text-[11px] uppercase tracking-[0.24em] text-stone-500">
                          Caution flags
                        </p>
                        <ul className="mt-3 space-y-2">
                          {compound.cautions.map((caution) => (
                            <li key={caution} className="flex gap-2 text-sm text-stone-300">
                              <span className="mt-2 h-px w-4 bg-amber-200/60" />
                              {caution}
                            </li>
                          ))}
                        </ul>
                      </div>
                    </div>

                    <div className="mt-5 flex items-center justify-between border-t border-white/10 pt-4 text-sm text-stone-500">
                      <span>{compound.papers} papers scanned</span>
                      <button
                        type="button"
                        onClick={() =>
                          setExpandedSlug((current) =>
                            current === compound.slug ? null : compound.slug,
                          )
                        }
                        className="rounded-full border border-white/10 px-4 py-2 text-stone-300 transition hover:border-amber-200/40 hover:text-amber-50 active:translate-y-[1px]"
                      >
                        {expandedSlug === compound.slug ? 'Hide profile' : 'Open profile'}
                      </button>
                    </div>

                    {expandedSlug === compound.slug ? (
                      <CompoundProfilePanels compound={compound} />
                    ) : null}
                  </article>
                ))}
              </div>
            ) : compounds.length === 0 ? (
              <div className="rounded-[2rem] border border-dashed border-white/15 bg-white/[0.03] p-10 text-center">
                <p className="font-display text-3xl tracking-[-0.05em] text-stone-100">No compounds yet</p>
                <p className="mx-auto mt-3 max-w-md text-sm leading-6 text-stone-500">
                  The atlas is empty. Add compounds in Supabase to populate this view.
                </p>
              </div>
            ) : (
              <div className="rounded-[2rem] border border-dashed border-white/15 bg-white/[0.03] p-10 text-center">
                <p className="font-display text-3xl tracking-[-0.05em] text-stone-100">No compounds found</p>
                <p className="mx-auto mt-3 max-w-md text-sm leading-6 text-stone-500">
                  {isAiSearchActive && aiMatches.length > 0
                    ? 'AI found matches but your filters excluded them. Clear filters or broaden your search.'
                    : 'Try another query or clear the active filter.'}
                </p>
                <button
                  type="button"
                  onClick={() => {
                    setQuery('')
                    setActiveCategory('All')
                    setActiveType('All')
                    setAiQuery('')
                  }}
                  className="mt-6 rounded-full border border-amber-200/40 px-5 py-3 text-sm text-amber-50 transition hover:bg-amber-200/10 active:translate-y-[1px]"
                >
                  Clear filters
                </button>
              </div>
            )}
          </div>
        </section>
      </div>
    </main>
  )
}

export default App
