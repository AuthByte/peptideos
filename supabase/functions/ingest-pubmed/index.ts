import { corsHeaders, jsonResponse } from './_shared/cors.ts'
import { chatCompletion, MODELS, parseJson } from './_shared/openrouter.ts'
import {
  buildPubmedQuery,
  fetchPubmedArticles,
  searchPubmedIds,
  toPaperMarkdown,
} from './_shared/pubmed.ts'
import { createServiceClient } from './_shared/supabase.ts'

type DigestResult = {
  ai_summary: string
  quality_score: number
  endpoints: string[]
  adverse_events: string[]
}

async function digestPaper(markdown: string, compoundName: string): Promise<DigestResult> {
  const raw = await chatCompletion({
    model: MODELS.digest,
    json: true,
    maxTokens: 900,
    messages: [
      {
        role: 'system',
        content:
          'You analyze biomedical papers for a peptide/supplement evidence atlas. Be conservative, cite only what is in the paper, and flag uncertainty.',
      },
      {
        role: 'user',
        content: JSON.stringify({
          compound: compoundName,
          paper_markdown: markdown,
          output_schema: {
            ai_summary: '2-3 sentence neutral summary',
            quality_score: '0-100 study quality for evidence grading',
            endpoints: ['primary outcomes or biomarkers mentioned'],
            adverse_events: ['adverse events or safety signals mentioned, empty if none'],
          },
        }),
      },
    ],
  })

  const parsed = parseJson<DigestResult>(raw)
  return {
    ai_summary: parsed.ai_summary ?? 'No summary generated.',
    quality_score: Math.max(0, Math.min(100, Number(parsed.quality_score) || 0)),
    endpoints: Array.isArray(parsed.endpoints) ? parsed.endpoints : [],
    adverse_events: Array.isArray(parsed.adverse_events) ? parsed.adverse_events : [],
  }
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
    const compoundSlug = typeof body?.compound_slug === 'string' ? body.compound_slug : null
    const ingestAll = Boolean(body?.all)
    const maxPerCompound = Math.min(Math.max(Number(body?.max_per_compound) || 3, 1), 10)

    const supabase = createServiceClient()

    let compoundQuery = supabase
      .from('compounds')
      .select('id, slug, name, compound_type')

    if (!ingestAll) {
      if (!compoundSlug) {
        return jsonResponse({ error: 'compound_slug or all=true is required' }, 400)
      }
      compoundQuery = compoundQuery.eq('slug', compoundSlug)
    }

    const { data: compounds, error: compoundError } = await compoundQuery
    if (compoundError) throw compoundError
    if (!compounds?.length) {
      return jsonResponse({ error: 'No compounds found for ingestion' }, 404)
    }

    const results = []

    for (const compound of compounds) {
      const { data: run, error: runError } = await supabase
        .from('ingestion_runs')
        .insert({ compound_id: compound.id, status: 'running' })
        .select('id')
        .single()

      if (runError) throw runError

      let papersFound = 0
      let papersDigested = 0

      try {
        const term = buildPubmedQuery(compound.name, compound.compound_type)
        const pmids = await searchPubmedIds(term, maxPerCompound)
        papersFound = pmids.length

        const articles = await fetchPubmedArticles(pmids)

        for (const article of articles) {
          const markdown = toPaperMarkdown(article)

          const { data: paper, error: paperError } = await supabase
            .from('papers')
            .upsert(
              {
                title: article.title,
                pubmed_id: article.pmid,
                doi: article.doi,
                abstract: article.abstract,
                published_at: article.year ? `${article.year}-01-01` : null,
                source: 'pubmed',
                url: `https://pubmed.ncbi.nlm.nih.gov/${article.pmid}/`,
                content_markdown: markdown,
              },
              { onConflict: 'pubmed_id' },
            )
            .select('id')
            .single()

          if (paperError) throw paperError

          await supabase.from('compound_papers').upsert(
            {
              compound_id: compound.id,
              paper_id: paper.id,
              relevance_score: 70,
            },
            { onConflict: 'compound_id,paper_id' },
          )

          await supabase.from('paper_analyses').upsert(
            {
              paper_id: paper.id,
              status: 'analyzing',
            },
            { onConflict: 'paper_id' },
          )

          const digest = await digestPaper(markdown, compound.name)

          await supabase.from('paper_analyses').upsert(
            {
              paper_id: paper.id,
              status: 'complete',
              ai_summary: digest.ai_summary,
              quality_score: digest.quality_score,
              endpoints: digest.endpoints,
              adverse_events: digest.adverse_events,
              analyzed_at: new Date().toISOString(),
            },
            { onConflict: 'paper_id' },
          )

          papersDigested += 1
        }

        const { count } = await supabase
          .from('compound_papers')
          .select('*', { count: 'exact', head: true })
          .eq('compound_id', compound.id)

        await supabase
          .from('compounds')
          .update({ papers_count: count ?? papersDigested })
          .eq('id', compound.id)

        await supabase
          .from('ingestion_runs')
          .update({
            status: 'complete',
            papers_found: papersFound,
            papers_digested: papersDigested,
            finished_at: new Date().toISOString(),
          })
          .eq('id', run.id)

        results.push({
          compound_slug: compound.slug,
          papers_found: papersFound,
          papers_digested: papersDigested,
          status: 'complete',
        })
      } catch (error) {
        const message = error instanceof Error ? error.message : 'Ingestion failed'
        await supabase
          .from('ingestion_runs')
          .update({
            status: 'failed',
            papers_found: papersFound,
            papers_digested: papersDigested,
            error_message: message,
            finished_at: new Date().toISOString(),
          })
          .eq('id', run.id)

        results.push({
          compound_slug: compound.slug,
          papers_found: papersFound,
          papers_digested: papersDigested,
          status: 'failed',
          error: message,
        })
      }
    }

    return jsonResponse({ results })
  } catch (error) {
    const message = error instanceof Error ? error.message : 'PubMed ingestion failed'
    return jsonResponse({ error: message }, 500)
  }
})
