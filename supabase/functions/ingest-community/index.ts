import { corsHeaders, jsonResponse } from './_shared/cors.ts'
import { createServiceClient } from './_shared/supabase.ts'

const SUBREDDITS = [
  'Biohackers',
  'Peptides',
  'Nootropics',
  'Supplements',
  'Longevity',
  'PeptideForum',
]

type RedditPost = {
  title: string
  selftext: string
  author: string
  permalink: string
  created_utc: number
  subreddit: string
}

async function searchReddit(query: string, subreddit: string, limit: number): Promise<RedditPost[]> {
  const params = new URLSearchParams({
    q: query,
    restrict_sr: '1',
    sort: 'relevance',
    limit: String(limit),
    t: 'year',
  })

  const response = await fetch(`https://www.reddit.com/r/${subreddit}/search.json?${params}`, {
    headers: {
      'User-Agent': 'PeptideosAtlas/1.0 (research aggregator)',
    },
  })

  if (!response.ok) return []

  const payload = await response.json()
  const children = payload?.data?.children ?? []

  return children
    .map((child: { data?: RedditPost }) => child.data)
    .filter((post: RedditPost | undefined): post is RedditPost => Boolean(post?.title))
}

function excerpt(text: string, max = 280): string {
  const cleaned = text.replace(/\s+/g, ' ').trim()
  if (cleaned.length <= max) return cleaned
  return `${cleaned.slice(0, max - 1)}…`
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
    const maxPerCompound = Math.min(Math.max(Number(body?.max_per_compound) || 4, 1), 8)

    const supabase = createServiceClient()

    let compoundQuery = supabase.from('compounds').select('id, slug, name')
    if (!ingestAll) {
      if (!compoundSlug) {
        return jsonResponse({ error: 'compound_slug or all=true is required' }, 400)
      }
      compoundQuery = compoundQuery.eq('slug', compoundSlug)
    }

    const { data: compounds, error: compoundError } = await compoundQuery
    if (compoundError) throw compoundError
    if (!compounds?.length) {
      return jsonResponse({ error: 'No compounds matched' }, 404)
    }

    const results = []

    for (const compound of compounds) {
      let reportsFound = 0
      let reportsSaved = 0

      try {
        const seen = new Set<string>()
        const rows: {
          compound_id: string
          source_type: 'reddit'
          source_label: string
          author_handle: string
          title: string
          excerpt: string
          url: string
          posted_at: string
        }[] = []

        for (const subreddit of SUBREDDITS) {
          const posts = await searchReddit(compound.name, subreddit, 3)
          reportsFound += posts.length

          for (const post of posts) {
            const url = `https://www.reddit.com${post.permalink}`
            if (seen.has(url)) continue
            seen.add(url)

            const bodyText = post.selftext?.trim()
            rows.push({
              compound_id: compound.id,
              source_type: 'reddit',
              source_label: `r/${post.subreddit}`,
              author_handle: `u/${post.author}`,
              title: post.title,
              excerpt: excerpt(bodyText ? `${post.title}. ${bodyText}` : post.title),
              url,
              posted_at: new Date(post.created_utc * 1000).toISOString(),
            })

            if (rows.length >= maxPerCompound) break
          }

          if (rows.length >= maxPerCompound) break
          await new Promise((resolve) => setTimeout(resolve, 350))
        }

        if (rows.length > 0) {
          const { error: upsertError } = await supabase.from('compound_community_reports').upsert(rows, {
            onConflict: 'compound_id,url',
            ignoreDuplicates: false,
          })
          if (upsertError) throw upsertError
          reportsSaved = rows.length
        }

        results.push({
          compound_slug: compound.slug,
          reports_found: reportsFound,
          reports_saved: reportsSaved,
          status: 'complete',
        })
      } catch (err) {
        const message = err instanceof Error ? err.message : 'Community ingest failed'
        results.push({
          compound_slug: compound.slug,
          reports_found: reportsFound,
          reports_saved: reportsSaved,
          status: 'failed',
          error: message,
        })
      }

      await new Promise((resolve) => setTimeout(resolve, 500))
    }

    return jsonResponse({ results })
  } catch (error) {
    const message = error instanceof Error ? error.message : 'Community ingest failed'
    return jsonResponse({ error: message }, 500)
  }
})
