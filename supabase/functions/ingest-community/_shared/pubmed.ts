const EUTILS = 'https://eutils.ncbi.nlm.nih.gov/entrez/eutils'
const TOOL = 'peptideos'
const EMAIL = 'dev@peptideos.local'

export type PubmedArticle = {
  pmid: string
  title: string
  abstract: string
  year: string | null
  doi: string | null
}

function sleep(ms: number) {
  return new Promise((resolve) => setTimeout(resolve, ms))
}

function decodeXml(value: string) {
  return value
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&amp;/g, '&')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
}

export function toPaperMarkdown(article: PubmedArticle) {
  const lines = [
    `# ${article.title}`,
    '',
    `- **PMID:** ${article.pmid}`,
    article.year ? `- **Year:** ${article.year}` : null,
    article.doi ? `- **DOI:** ${article.doi}` : null,
    '',
    '## Abstract',
    '',
    article.abstract || '_No abstract available._',
  ].filter(Boolean)

  return lines.join('\n')
}

export async function searchPubmedIds(term: string, max = 5): Promise<string[]> {
  const url = new URL(`${EUTILS}/esearch.fcgi`)
  url.searchParams.set('db', 'pubmed')
  url.searchParams.set('term', term)
  url.searchParams.set('retmax', String(max))
  url.searchParams.set('retmode', 'json')
  url.searchParams.set('sort', 'relevance')
  url.searchParams.set('tool', TOOL)
  url.searchParams.set('email', EMAIL)

  const response = await fetch(url)
  if (!response.ok) {
    throw new Error(`PubMed search failed (${response.status})`)
  }

  const payload = await response.json()
  return payload?.esearchresult?.idlist ?? []
}

export function parsePubmedXml(xml: string): PubmedArticle[] {
  const chunks = xml.split('<PubmedArticle>').slice(1)
  const articles: PubmedArticle[] = []

  for (const chunk of chunks) {
    const pmid = chunk.match(/<PMID[^>]*>(\d+)<\/PMID>/)?.[1]
    const title = chunk.match(/<ArticleTitle[^>]*>([\s\S]*?)<\/ArticleTitle>/)?.[1]
    if (!pmid || !title) continue

    const abstractParts = [...chunk.matchAll(/<AbstractText[^>]*>([\s\S]*?)<\/AbstractText>/g)].map(
      (match) => decodeXml(match[1].replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').trim()),
    )

    const year =
      chunk.match(/<PubDate>[\s\S]*?<Year>(\d{4})<\/Year>/)?.[1] ??
      chunk.match(/<DateCompleted>[\s\S]*?<Year>(\d{4})<\/Year>/)?.[1] ??
      null

    const doi =
      chunk.match(/<ArticleId IdType="doi">([^<]+)<\/ArticleId>/)?.[1] ?? null

    articles.push({
      pmid,
      title: decodeXml(title.replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').trim()),
      abstract: abstractParts.join(' ').trim(),
      year,
      doi,
    })
  }

  return articles
}

export async function fetchPubmedArticles(pmids: string[]): Promise<PubmedArticle[]> {
  if (pmids.length === 0) return []

  const url = new URL(`${EUTILS}/efetch.fcgi`)
  url.searchParams.set('db', 'pubmed')
  url.searchParams.set('id', pmids.join(','))
  url.searchParams.set('retmode', 'xml')
  url.searchParams.set('tool', TOOL)
  url.searchParams.set('email', EMAIL)

  await sleep(350)

  const response = await fetch(url)
  if (!response.ok) {
    throw new Error(`PubMed fetch failed (${response.status})`)
  }

  const xml = await response.text()
  return parsePubmedXml(xml)
}

export function buildPubmedQuery(compoundName: string, compoundType: string) {
  const quoted = `"${compoundName}"`
  if (compoundType === 'Peptide') {
    return `(${quoted}[Title/Abstract] OR ${quoted}[MeSH Terms]) AND (peptide OR supplementation)`
  }
  return `(${quoted}[Title/Abstract] OR ${quoted}[MeSH Terms]) AND (supplement OR dietary)`
}
