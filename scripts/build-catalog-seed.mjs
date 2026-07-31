import { readFileSync, writeFileSync } from 'node:fs';

const raw = readFileSync(new URL('./x-peptides-products.json', import.meta.url), 'utf8');
const jsonStart = raw.indexOf('[');
const products = JSON.parse(raw.slice(jsonStart));

const SKIP_PATTERNS = [
  /bacteriostatic water/i,
  /empty vial/i,
  /syringe/i,
  /needle/i,
  /reconstitution kit/i,
  /shipping/i,
  /gift card/i,
  /^#?\d+;?\s*$/i,
  /^klow$/i,
  /^mix$/i,
  /^dac$/i,
  /^fragment$/i,
  /^wolverine$/i,
  /^w\/o$/i,
  /^without$/i,
  /^spray$/i,
  /^powder$/i,
  /^blend$/i,
  /^stack$/i,
  /acetic acid/i,
  /proteolytic enzymes/i,
  /andarine|s4\b/i,
  /sarms?\b/i,
];

function decodeHtml(text) {
  return text
    .replace(/&#(\d+);/g, (_, code) => String.fromCharCode(Number(code)))
    .replace(/&amp;/g, '&')
    .replace(/&ndash;|&#8211;/g, '-')
    .replace(/&rsquo;|&#8217;/g, "'")
    .replace(/&nbsp;/g, ' ')
    .replace(/&quot;/g, '"')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>');
}

const BLEND_SPLIT = /\+|&| and /i;

function normalizeName(name) {
  return decodeHtml(name)
    .replace(/\([^)]*\)/g, ' ')
    .replace(/\d+(\.\d+)?\s*(mg|mcg|g|ml|iu)\b/gi, ' ')
    .replace(/\d+\s*x\s*\d+/gi, ' ')
    .replace(/\b\d+\s*mg\b/gi, ' ')
    .replace(/\b\d+\/\d+\b/g, ' ')
    .replace(/\bspray\b/gi, ' ')
    .replace(/\bvial\b/gi, ' ')
    .replace(/\bcapsules?\b/gi, ' ')
    .replace(/\btablets?\b/gi, ' ')
    .replace(/\bkit\b/gi, ' ')
    .replace(/\bblend\b/gi, ' ')
    .replace(/\bstack\b/gi, ' ')
    .replace(/\bpowder\b/gi, ' ')
    .replace(/\bpeptide\b/gi, ' ')
  .replace(/\s+/g, ' ')
    .trim();
}

function toSlug(text) {
  return text
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '');
}

const ALIASES = {
  'bpc 157': 'bpc-157',
  'bpc157': 'bpc-157',
  'tb 500': 'tb-500',
  'tb500': 'tb-500',
  'ghk cu': 'ghk-cu',
  'ghk-cu': 'ghk-cu',
  'mots c': 'mots-c',
  'motsc': 'mots-c',
  'cjc 1295': 'cjc-1295',
  'cjc-1295 without dac': 'cjc-1295',
  'cjc-1295 no dac': 'cjc-1295',
  'sem glp-1': 'semaglutide',
  'sem': 'semaglutide',
  'tir': 'tirzepatide',
  'ret': 'retatrutide',
  'aod 9604': 'aod-9604',
  'aod9604': 'aod-9604',
  'mt2': 'melanotan-ii',
  'melanotan 2': 'melanotan-ii',
  'melanotan ii': 'melanotan-ii',
  'ghrp 2': 'ghrp-2',
  'ghrp 6': 'ghrp-6',
  'mk 677': 'ibutamoren',
  'mk677': 'ibutamoren',
  'pt 141': 'pt-141',
  'pt141': 'pt-141',
  'ss 31': 'ss-31',
  'ss31': 'ss-31',
  'epitalon': 'epithalon',
  'dihexa': 'dihexa',
  'nad+': 'nad-plus',
  'nad': 'nad-plus',
  '5-amino-1mq': '5-amino-1mq',
  '5 amino 1mq': '5-amino-1mq',
  'slu pp 332': 'slu-pp-332',
  'slu-pp-332': 'slu-pp-332',
  'ace 031': 'ace-031',
  'dsip': 'dsip',
  'vip': 'vip',
  'foxo4-dri': 'foxo4-dri',
  'foxo4 dri': 'foxo4-dri',
  'll 37': 'll-37',
  'kpv': 'kpv',
  'mgf': 'mgf',
  'peg mgf': 'peg-mgf',
  'follistatin 344': 'follistatin-344',
  'igf-1 lr3': 'igf-1-lr3',
  'igf 1 lr3': 'igf-1-lr3',
  'hgh fragment 176-191': 'hgh-fragment-176-191',
  'hgh frag 176-191': 'hgh-fragment-176-191',
  'human growth hormone': 'hgh',
  'somatropin': 'hgh',
  'vitamin d3': 'vitamin-d3',
  'vit d3': 'vitamin-d3',
  'cholecalciferol': 'vitamin-d3',
  'magnesium glycinate': 'magnesium-glycinate',
  'magnesium citrate': 'magnesium-citrate',
  'magnesium threonate': 'magnesium-threonate',
  'magnesium l-threonate': 'magnesium-threonate',
  'alpha gpc': 'alpha-gpc',
  'alpha-gpc': 'alpha-gpc',
  'lions mane': 'lions-mane',
  "lion's mane": 'lions-mane',
  'lions mane': 'lions-mane',
  'lions-mane': 'lions-mane',
  'lion mane': 'lions-mane',
  'alpha gpc superior choline neuroprotection': 'alpha-gpc',
  'cdp choline': 'cdp-choline',
  'cdp-choline citicoline': 'cdp-choline',
  'coenzyme q10 ubiquinone': 'coq10',
  'coq10': 'coq10',
  'vitamin d': 'vitamin-d3',
  'vitamin d3': 'vitamin-d3',
  'folic acid': 'folic-acid',
  'melatonin': 'melatonin',
  'gaba': 'gaba',
  '5-htp': '5-htp',
  'nac': 'nac',
  'n-acetyl cysteine': 'nac',
  'sem glp-1': 'semaglutide',
  'tir glp-1+gip': 'tirzepatide',
  'tir glp-1': 'tirzepatide',
  'tirzepatide': 'tirzepatide',
  'fragment aod-9604': 'aod-9604',
  'fragment 176-191': 'hgh-fragment-176-191',
  'bpc-157 argininate': 'bpc-157',
  'arg bpc-157': 'bpc-157',
  'ghk-cu copper': 'ghk-cu',
  'ahk-cu': 'ahk-cu',
  'cjc-1295 w/o dac': 'cjc-1295',
  'cjc-1295 without dac': 'cjc-1295',
  'dsip delta sleep-inducing': 'dsip',
  'flmodafinil bisfluoromodafinil': 'flmodafinil',
  'follistatin': 'follistatin-344',
  'p-21': 'p21',
  'p21': 'p21',
  'hmg': 'hmg',
  'pnC-27': 'pnc-27',
  'omega 3': 'omega-3-epa-dha',
  'omega-3': 'omega-3-epa-dha',
  'epa dha': 'omega-3-epa-dha',
  'creatine monohydrate': 'creatine-monohydrate',
  'creatine': 'creatine-monohydrate',
};

const CATEGORY_RULES = [
  { match: /semaglutide|tirzepatide|retatrutide|liraglutide|mazdutide|survodutide|cagrilintide|aod-9604|5-amino-1mq|berberine|mots-c|adipotide|aicar|gw501516|cardarine|slu-pp-332|ace-031|humanin|oxytocin/i, category: 'metabolic' },
  { match: /alpha-gpc|lions-mane|lions mane|lion|bacopa|l-theanine|theanine|piracetam|aniracetam|phenylpiracetam|cdp-choline|citicoline|huperzine|nefiracetam|coluracetam|pramiracetam|oxiracetam|forskolin|uridine|phosphatidylserine|noopept/i, category: 'nootropics' },
  { match: /selank|semax|dihexa|flmodafinil|modafinil|p21|pe-22-28|pe22-28|cerebrolysin|nsi-189|nsi189|creatine/i, category: 'cognitive' },
  { match: /epithalon|epitalon|foxo4|ss-31|ss31|nad|humanin|ghk-cu|kisspeptin|thymosin|ta1|ta-1|thymalin|pinealon|vesugen|cardiogen|bioregulator|longevity|telomere/i, category: 'longevity' },
  { match: /vitamin|magnesium|zinc|selenium|iron|calcium|potassium|iodine|b12|b-complex|b complex|folate|folic|multivitamin|mineral|d3|k2|coq10|ubiquinol|ashwagandha|rhodiola|turmeric|curcumin|collagen|probiotic|fiber|electrolyte|omega|fish oil|krill|berberine|nac|glutathione|quercetin|resveratrol|sulforaphane|spirulina|chlorella|inositol|choline|taurine|glycine|melatonin|5-htp|theanine|gaba|sam-e|s-adenosyl/i, category: 'vitamins-minerals' },
  { match: /.*/i, category: 'recovery' },
];

const DISPLAY_NAMES = {
  'bpc-157': 'BPC-157',
  'tb-500': 'TB-500',
  'ghk-cu': 'GHK-Cu',
  'mots-c': 'MOTS-c',
  'cjc-1295': 'CJC-1295',
  'ipamorelin': 'Ipamorelin',
  'tesamorelin': 'Tesamorelin',
  'ghrp-2': 'GHRP-2',
  'ghrp-6': 'GHRP-6',
  'semaglutide': 'Semaglutide',
  'tirzepatide': 'Tirzepatide',
  'retatrutide': 'Retatrutide',
  'aod-9604': 'AOD-9604',
  'melanotan-ii': 'Melanotan II',
  'selank': 'Selank',
  'semax': 'Semax',
  'kisspeptin': 'Kisspeptin',
  'pt-141': 'PT-141',
  'ibutamoren': 'Ibutamoren (MK-677)',
  'hgh': 'Human growth hormone',
  'hgh-fragment-176-191': 'HGH fragment 176-191',
  'igf-1-lr3': 'IGF-1 LR3',
  'epithalon': 'Epithalon',
  'ss-31': 'SS-31',
  'nad-plus': 'NAD+',
  'humanin': 'Humanin',
  'dihexa': 'Dihexa',
  'dsip': 'DSIP',
  'vip': 'VIP',
  'foxo4-dri': 'FOXO4-DRI',
  'll-37': 'LL-37',
  'kpv': 'KPV',
  'mgf': 'MGF',
  'peg-mgf': 'PEG-MGF',
  'follistatin-344': 'Follistatin-344',
  'ace-031': 'ACE-031',
  'slu-pp-332': 'SLU-PP-332',
  '5-amino-1mq': '5-Amino-1MQ',
  'alpha-gpc': 'Alpha-GPC',
  'lions-mane': "Lion's mane",
  'vitamin-d3': 'Vitamin D3',
  'magnesium-glycinate': 'Magnesium glycinate',
  'magnesium-citrate': 'Magnesium citrate',
  'magnesium-threonate': 'Magnesium L-threonate',
  'creatine-monohydrate': 'Creatine monohydrate',
  'omega-3-epa-dha': 'Omega-3 EPA/DHA',
  'berberine': 'Berberine',
  'ashwagandha': 'Ashwagandha',
  'coq10': 'CoQ10',
  'cdp-choline': 'CDP-Choline (Citicoline)',
  'l-theanine': 'L-Theanine',
  'gaba': 'GABA',
  'melatonin': 'Melatonin',
  '5-htp': '5-HTP',
  'folic-acid': 'Folic acid',
  'dhea': 'DHEA',
};

const EXTRA_SUPPLEMENTS = [
  { slug: 'vitamin-d3', name: 'Vitamin D3', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 88 },
  { slug: 'magnesium-citrate', name: 'Magnesium citrate', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 80 },
  { slug: 'magnesium-threonate', name: 'Magnesium L-threonate', category: 'vitamins-minerals', type: 'Supplement', signal: 'Early human', score: 72 },
  { slug: 'zinc-picolinate', name: 'Zinc picolinate', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 78 },
  { slug: 'vitamin-k2-mk7', name: 'Vitamin K2 (MK-7)', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 76 },
  { slug: 'coq10', name: 'CoQ10', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 77 },
  { slug: 'alpha-gpc', name: 'Alpha-GPC', category: 'nootropics', type: 'Supplement', signal: 'Early human', score: 74 },
  { slug: 'lions-mane', name: "Lion's mane", category: 'nootropics', type: 'Supplement', signal: 'Early human', score: 71 },
  { slug: 'l-theanine', name: 'L-Theanine', category: 'nootropics', type: 'Supplement', signal: 'Human data', score: 79 },
  { slug: 'bacopa-monnieri', name: 'Bacopa monnieri', category: 'nootropics', type: 'Supplement', signal: 'Human data', score: 75 },
  { slug: 'cdp-choline', name: 'CDP-Choline (Citicoline)', category: 'nootropics', type: 'Supplement', signal: 'Human data', score: 73 },
  { slug: 'ashwagandha', name: 'Ashwagandha', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 78 },
  { slug: 'nac', name: 'N-Acetyl cysteine (NAC)', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 76 },
  { slug: 'glycine', name: 'Glycine', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 74 },
  { slug: 'taurine', name: 'Taurine', category: 'vitamins-minerals', type: 'Supplement', signal: 'Human data', score: 72 },
];

function resolveSlug(cleanName) {
  const key = cleanName.toLowerCase();
  if (ALIASES[key]) return ALIASES[key];
  const slug = toSlug(cleanName);
  if (ALIASES[slug]) return ALIASES[slug];
  return slug;
}

function pickCategory(slug, cleanName) {
  const hay = `${slug} ${cleanName}`;
  for (const rule of CATEGORY_RULES) {
    if (rule.match.test(hay)) return rule.category;
  }
  return 'recovery';
}

function isPeptide(slug, name) {
  if (/vitamin|magnesium|zinc|creatine|omega|berberine|ashwagandha|bacopa|theanine|gpc|lions-mane|coq10|nac|glycine|taurine|collagen|probiotic|melatonin/i.test(slug)) {
    return false;
  }
  return /peptide|ghrp|cjc|bpc|tb-500|tesamorelin|ipamorelin|semaglutide|tirzepatide|retatrutide|melanotan|selank|semax|kisspeptin|pt-141|ibutamoren|hgh|igf|epithalon|ss-31|humanin|dihexa|dsip|vip|foxo4|ll-37|kpv|mgf|follistatin|ace-031|slu-pp|aod-9604|mots-c|ghk-cu|thymosin|thymalin|pinealon|bioregulator|pe-|p21|nsi-189|cerebrolysin|modafinil|flmodafinil|noopept|adipotide|aicar|cardarine|oxytocin|kisspeptin|hexarelin|sermorelin|tesofensine/i.test(`${slug} ${name}`);
}

function displayName(slug, cleanName) {
  if (DISPLAY_NAMES[slug]) return DISPLAY_NAMES[slug];
  return cleanName
    .split(' ')
    .map((part) => {
      if (/^[a-z]\d/i.test(part) || part.includes('-')) return part.toUpperCase();
      if (part.length <= 3 && part === part.toUpperCase()) return part;
      return part.charAt(0).toUpperCase() + part.slice(1).toLowerCase();
    })
    .join(' ')
    .replace(/\bCu\b/g, 'Cu')
    .replace(/\bD3\b/g, 'D3')
    .replace(/\bGpc\b/g, 'GPC')
    .replace(/\bNad\+\b/gi, 'NAD+');
}

const compoundMap = new Map();

for (const product of products) {
  const decodedName = decodeHtml(product.name);
  if (SKIP_PATTERNS.some((re) => re.test(decodedName))) continue;

  const parts = normalizeName(decodedName).split(BLEND_SPLIT).map((p) => p.trim()).filter(Boolean);

  for (const part of parts) {
    if (!part || part.length < 2) continue;
    if (/^#?\d+;?/.test(part)) continue;
    if (/^[\/\-–—]+$/.test(part)) continue;
    if (SKIP_PATTERNS.some((re) => re.test(part))) continue;

    const slug = resolveSlug(part);
    if (/^038-|^8211-|^8217-/.test(slug)) continue;
    if (!slug || slug.length < 2) continue;

    const category = pickCategory(slug, part);
    const name = displayName(slug, part);
    const type = isPeptide(slug, part) ? 'Peptide' : 'Supplement';

    if (!compoundMap.has(slug)) {
      compoundMap.set(slug, { slug, name, category, type, sources: new Set() });
    } else {
      const existing = compoundMap.get(slug);
      existing.sources.add(product.name);
    }
    compoundMap.get(slug).sources.add(product.name);
  }
}

for (const extra of EXTRA_SUPPLEMENTS) {
  if (!compoundMap.has(extra.slug)) {
    compoundMap.set(extra.slug, {
      slug: extra.slug,
      name: extra.name,
      category: extra.category,
      type: extra.type,
      sources: new Set(['manual-seed']),
      signal: extra.signal,
      score: extra.score,
    });
  }
}

const DEDUPE_SLUGS = {
  'alpha-gpc-superior-choline-neuroprotection': 'alpha-gpc',
  'ashwagandha-9-withanolides': 'ashwagandha',
  'bpc-157-mix': 'bpc-157',
  'bpc-157-mix-wolverine': 'bpc-157',
  'bpc-157-argininate': 'bpc-157',
  'cjc-1295-w-o-dac': 'cjc-1295',
  'cjc-1295-without-dac': 'cjc-1295',
  'fragment-aod-9604': 'aod-9604',
  'ghk-cu-copper': 'ghk-cu',
  'coenzyme-q10-ubiquinone': 'coq10',
  'cdp-choline-citicoline': 'cdp-choline',
  'dsip-delta-sleep-inducing': 'dsip',
  'flmodafinil-bisfluoromodafinil': 'flmodafinil',
  'dhea-dehydroepiandrosterone': 'dhea',
  'nattokinase-powder': 'nattokinase',
  'tmg-betaine-anhydrous-powder': 'tmg-betaine',
  'tmg-betaine-anhydrous': 'tmg-betaine',
  'l-theanine-200-mg': 'l-theanine',
  'lion-s-mane': 'lions-mane',
  'lions-mane-500-mg': 'lions-mane',
};

const merged = new Map();
for (const entry of compoundMap.values()) {
  const canonical = DEDUPE_SLUGS[entry.slug] ?? entry.slug;
  if (merged.has(canonical)) {
    const existing = merged.get(canonical);
    for (const s of entry.sources) existing.sources.add(s);
    if (DISPLAY_NAMES[canonical]) existing.name = DISPLAY_NAMES[canonical];
  } else {
    merged.set(canonical, { ...entry, slug: canonical, name: DISPLAY_NAMES[canonical] ?? entry.name });
  }
}

const compounds = [...merged.values()]
  .filter((c) => !/^038-|^8211-|^8217-/.test(c.slug))
  .filter((c) => c.slug.length >= 2)
  .sort((a, b) => a.name.localeCompare(b.name));

function sqlEscape(value) {
  return value.replace(/'/g, "''");
}

function placeholderSummary(name, type, signal) {
  return `${name} is cataloged for evidence tracking. ${type === 'Peptide' ? 'Peptide research is often preclinical or early-phase; human safety and dosing remain limited.' : 'Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.'}`;
}

function defaultSignal(slug, type) {
  const human = ['creatine-monohydrate', 'magnesium-glycinate', 'magnesium-citrate', 'omega-3-epa-dha', 'berberine', 'vitamin-d3', 'zinc-picolinate', 'coq10', 'l-theanine', 'bacopa-monnieri', 'cdp-choline', 'ashwagandha', 'nac', 'glycine', 'taurine', 'vitamin-k2-mk7'];
  const early = ['mots-c', 'alpha-gpc', 'lions-mane', 'magnesium-threonate', 'semaglutide', 'tirzepatide', 'retatrutide', 'ghk-cu', 'ss-31', 'humanin', 'dihexa'];
  if (human.includes(slug)) return 'Human data';
  if (early.includes(slug)) return 'Early human';
  if (type === 'Peptide') return 'Preclinical';
  return 'Early human';
}

function defaultScore(slug, signal) {
  if (slug === 'creatine-monohydrate') return 91;
  if (slug === 'omega-3-epa-dha') return 86;
  if (slug === 'vitamin-d3') return 88;
  if (slug === 'magnesium-glycinate') return 82;
  if (slug === 'berberine') return 79;
  if (signal === 'Human data') return 75 + (slug.length % 12);
  if (signal === 'Early human') return 62 + (slug.length % 10);
  return 48 + (slug.length % 18);
}

const lines = [];
lines.push('-- Auto-generated from x-peptides.com catalog + natural supplement seeds');
lines.push('insert into public.categories (slug, name, sort_order) values');
lines.push("  ('vitamins-minerals', 'Vitamins & Minerals', 5),");
lines.push("  ('nootropics', 'Nootropics', 6)");
lines.push('on conflict (slug) do nothing;');
lines.push('');

for (const c of compounds) {
  const signal = c.signal ?? defaultSignal(c.slug, c.type);
  const score = c.score ?? defaultScore(c.slug, signal);
  const confidence = signal === 'Human data' ? 'Established human literature' : signal === 'Early human' ? 'Emerging human or mixed evidence' : 'Mostly preclinical or mechanistic';
  const summary = placeholderSummary(c.name, c.type, signal);
  const trend = signal === 'Human data' ? '+4%' : signal === 'Early human' ? '+9%' : '+12%';

  lines.push(`-- ${c.name}`);
}

lines.push('');
lines.push('insert into public.compounds (');
lines.push('  slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend');
lines.push(')');
lines.push('select * from (');
lines.push('  values');

const valueRows = compounds.map((c, i) => {
  const signal = c.signal ?? defaultSignal(c.slug, c.type);
  const score = c.score ?? defaultScore(c.slug, signal);
  const confidence = signal === 'Human data' ? 'Established human literature' : signal === 'Early human' ? 'Emerging human or mixed evidence' : 'Mostly preclinical or mechanistic';
  const summary = placeholderSummary(c.name, c.type, signal);
  const trend = signal === 'Human data' ? '+4%' : signal === 'Early human' ? '+9%' : '+12%';
  const comma = i < compounds.length - 1 ? ',' : '';
  return `    ('${sqlEscape(c.slug)}', '${sqlEscape(c.name)}', '${c.type}'::public.compound_type, '${signal}'::public.evidence_signal, (select id from public.categories where slug = '${c.category}'), ${score}, '${sqlEscape(confidence)}', '${sqlEscape(summary)}', 0, '${trend}')${comma}`;
});

lines.push(...valueRows);
lines.push(') as v(slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend)');
lines.push('on conflict (slug) do nothing;');
lines.push('');

// Benefits - generic 2 per compound
lines.push('insert into public.compound_benefits (compound_id, benefit, sort_order)');
lines.push('select c.id, b.benefit, b.sort_order');
lines.push('from (');
lines.push('  values');

const benefitRows = [];
for (const c of compounds) {
  const b1 = c.type === 'Peptide' ? 'Mechanistic pathway interest' : 'Nutritional or ergogenic support';
  const b2 = c.type === 'Peptide' ? 'Research community attention' : 'Population-dependent outcomes';
  benefitRows.push(`    ('${sqlEscape(c.slug)}', '${sqlEscape(b1)}', 1),`);
  benefitRows.push(`    ('${sqlEscape(c.slug)}', '${sqlEscape(b2)}', 2)${c === compounds[compounds.length - 1] ? '' : ','}`);
}
lines.push(...benefitRows);
lines.push(') as b(slug, benefit, sort_order)');
lines.push('join public.compounds c on c.slug = b.slug');
lines.push('where not exists (');
lines.push('  select 1 from public.compound_benefits cb where cb.compound_id = c.id and cb.sort_order = b.sort_order');
lines.push(');');
lines.push('');

lines.push('insert into public.compound_cautions (compound_id, caution, sort_order)');
lines.push('select c.id, ca.caution, ca.sort_order');
lines.push('from (');
lines.push('  values');

const cautionRows = [];
for (const c of compounds) {
  const c1 = c.type === 'Peptide' ? 'Limited regulated human data' : 'Formulation and dose matter';
  const c2 = c.type === 'Peptide' ? 'Source quality varies' : 'Interactions need personal review';
  cautionRows.push(`    ('${sqlEscape(c.slug)}', '${sqlEscape(c1)}', 1),`);
  cautionRows.push(`    ('${sqlEscape(c.slug)}', '${sqlEscape(c2)}', 2)${c === compounds[compounds.length - 1] ? '' : ','}`);
}
lines.push(...cautionRows);
lines.push(') as ca(slug, caution, sort_order)');
lines.push('join public.compounds c on c.slug = ca.slug');
lines.push('where not exists (');
lines.push('  select 1 from public.compound_cautions cc where cc.compound_id = c.id and cc.sort_order = ca.sort_order');
lines.push(');');

const outSql = lines.join('\n');
writeFileSync(new URL('../supabase/migrations/20260609230000_seed_x_peptides_catalog.sql', import.meta.url), outSql);
writeFileSync(new URL('./catalog-summary.json', import.meta.url), JSON.stringify({ count: compounds.length, compounds }, null, 2));

console.error(`Generated ${compounds.length} compounds`);
