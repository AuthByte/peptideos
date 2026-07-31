import { readFileSync, writeFileSync } from 'node:fs';
import { createClient } from '@supabase/supabase-js';

const CURATED = {
  '5-amino-1mq': {
    half_life: '~3–4 hours (estimated, limited human data)',
    dose: '50–100 mg/day (oral) — research context only',
    storage: 'Stable powder: room temperature; solutions: refrigerate 2–8°C',
    routes: ['Oral'],
    stacks: ['mots-c', 'semaglutide', 'aod-9604'],
    findings: [
      'NNMT inhibition reduces adipocyte size, prevents fat cell formation, and improves metabolic parameters in mice',
      'NNMT identified as a novel therapeutic target for metabolic syndrome including obesity and type 2 diabetes',
      'NNMT inhibition improves cardiac function and structure in heart failure with preserved ejection fraction mouse model',
      'Emerging research suggests roles in cancer, neurodegeneration, and cardiovascular disease beyond metabolic effects',
    ],
    effects: [
      'Limited human safety data; theoretical: potential for altered NAD+ metabolism',
      'Headache (anecdotal)',
      'GI discomfort (anecdotal)',
    ],
  },
  'bpc-157': {
    half_life: '~4 hours (estimated, rodent data)',
    dose: '250–500 mcg/day (subcutaneous) — research context only',
    storage: 'Lyophilized: −20°C or cold dry; reconstituted: refrigerate, use within ~30 days',
    routes: ['Subcutaneous', 'Oral (stable gastric)'],
    stacks: ['tb-500', 'ghk-cu', 'kpv'],
    findings: [
      'Accelerates tendon-to-bone healing and ligament repair in rodent injury models',
      'Protects gastric mucosa and modulates GI inflammation in preclinical studies',
      'Angiogenic and growth-factor pathway involvement reported across tissue repair models',
    ],
    effects: [
      'No robust human RCT safety profile',
      'Injection-site irritation (anecdotal)',
      'Unknown long-term peptide exposure risk',
    ],
  },
  'semaglutide': {
    half_life: '~7 days (subcutaneous, approved product)',
    dose: '0.25–2.4 mg/week (approved GLP-1 dosing tiers)',
    storage: 'Refrigerate; protect from light per label',
    routes: ['Subcutaneous'],
    stacks: ['cagrilintide', '5-amino-1mq', 'creatine-monohydrate'],
    findings: [
      'STEP and SUSTAIN trials show meaningful weight loss and glycemic improvement in obesity/T2D',
      'CV outcome trials support cardiovascular benefit in high-risk populations',
      'GI tolerability is dose-limiting early in titration for many users',
    ],
    effects: [
      'Nausea, vomiting, constipation (common during titration)',
      'Gallbladder events reported in trials',
      'Requires medical supervision and prescription context',
    ],
  },
  'mots-c': {
    half_life: 'Unknown in humans; mitochondrial peptide with rapid clearance expected',
    dose: '5–10 mg/week (subcutaneous) — experimental research context',
    storage: 'Lyophilized: cold dry; reconstituted: refrigerate',
    routes: ['Subcutaneous'],
    stacks: ['5-amino-1mq', 'nad-plus', 'ss-31'],
    findings: [
      'Mitochondrial-derived peptide linked to metabolic stress response and exercise-mimetic pathways',
      'Improves insulin sensitivity in aging mouse models',
      'Early human exercise studies suggest metabolic signaling interest',
    ],
    effects: [
      'Sparse human pharmacology and safety data',
      'Injection-site reactions (anecdotal)',
      'Theoretical mitochondrial pathway interactions',
    ],
  },
  'alpha-gpc': {
    half_life: '~4–6 hours (oral, estimated)',
    dose: '300–600 mg/day (oral) — common nootropic range',
    storage: 'Dry, room temperature; hygroscopic — keep sealed',
    routes: ['Oral'],
    stacks: ['lions-mane', 'l-theanine', 'cdp-choline'],
    findings: [
      'Choline donor that crosses the BBB and supports acetylcholine synthesis',
      'Some trials report cognitive and power-output signals in specific populations',
      'Often stacked with racetams or adaptogens in nootropic protocols',
    ],
    effects: [
      'Headache at high doses (choline overload)',
      'GI upset in sensitive users',
      'May affect blood pressure in high doses (limited data)',
    ],
  },
  'lions-mane': {
    half_life: 'N/A (herbal extract; depends on formulation)',
    dose: '500–1000 mg/day (extract) — typical supplement range',
    storage: 'Cool, dry, sealed',
    routes: ['Oral'],
    stacks: ['alpha-gpc', 'l-theanine', 'bacopa-monnieri'],
    findings: [
      'Hericenones and erinacines stimulate NGF-related pathways in vitro',
      'Small human trials suggest cognitive and mood endpoints worth follow-up',
      'Popular in neuroplasticity and focus stacks',
    ],
    effects: [
      'Skin itching reported rarely (NGF-related hypothesis)',
      'GI discomfort in some users',
      'Quality varies widely by extract standardization',
    ],
  },
  'vitamin-d3': {
    half_life: '~2–3 weeks (25-OH-D half-life in circulation)',
    dose: '1000–4000 IU/day maintenance; individualized to serum 25-OH-D',
    storage: 'Room temperature, away from heat/light',
    routes: ['Oral'],
    stacks: ['vitamin-k2-mk7', 'magnesium-glycinate', 'omega-3-epa-dha'],
    findings: [
      'Strong evidence for repletion when deficient; bone and immune endpoints well studied',
      'Muscle function and mood associations depend on baseline status',
      'Often paired with K2 and magnesium for calcium handling context',
    ],
    effects: [
      'Hypercalcemia risk at excessive doses without monitoring',
      'Interactions with certain medications',
      'Fat-soluble — take with dietary fat for absorption',
    ],
  },
  'magnesium-glycinate': {
    half_life: 'N/A (mineral; tissue repletion over weeks)',
    dose: '200–400 mg elemental Mg/day (often evening for sleep stacks)',
    storage: 'Room temperature, dry',
    routes: ['Oral'],
    stacks: ['glycine', 'vitamin-d3', 'l-theanine'],
    findings: [
      'Glycinate form often preferred for sleep and GI tolerance',
      'Repletion improves markers when intake is suboptimal',
      'Cofactor for hundreds of enzymatic reactions including GABAergic tone',
    ],
    effects: [
      'Loose stools at high doses (form-dependent)',
      'Caution with renal impairment',
      'May interact with certain antibiotics and thyroid meds',
    ],
  },
  'creatine-monohydrate': {
    half_life: 'Serum clearance ~1–2 hours; intracellular pools persist with daily use',
    dose: '3–5 g/day maintenance; 20 g/day loading optional',
    storage: 'Dry, sealed — very stable',
    routes: ['Oral'],
    stacks: ['omega-3-epa-dha', 'magnesium-glycinate', 'alpha-gpc'],
    findings: [
      'Strong RCT evidence for strength, power, and lean mass in training populations',
      'Emerging cognitive resilience data under sleep deprivation and aging',
      'One of the best-studied ergogenic supplements',
    ],
    effects: [
      'Water retention / weight gain common initially',
      'GI bloating if loading dose too high',
      'Use clinical guidance if kidney disease is present',
    ],
  },
};

const CATEGORY_STACKS = {
  metabolic: ['berberine', 'mots-c', 'omega-3-epa-dha'],
  cognitive: ['alpha-gpc', 'l-theanine', 'creatine-monohydrate'],
  recovery: ['bpc-157', 'tb-500', 'magnesium-glycinate'],
  longevity: ['nad-plus', 'epithalon', 'omega-3-epa-dha'],
  'vitamins-minerals': ['vitamin-d3', 'magnesium-glycinate', 'omega-3-epa-dha'],
  'pharmacy-grocery': ['melatonin', 'magnesium-glycinate', 'fish-oil', 'psyllium-husk'],
  nootropics: ['alpha-gpc', 'lions-mane', 'l-theanine'],
};

function sqlEscape(v) {
  return v.replace(/'/g, "''");
}

function defaultProfile(compound) {
  const isPeptide = compound.compound_type === 'Peptide';
  return {
    half_life: isPeptide
      ? 'Unknown — limited human pharmacokinetic data'
      : 'N/A — nutritional supplement; depends on formulation',
    dose: isPeptide
      ? 'Research context only; no established clinical dosing'
      : 'Typical supplement range varies by form and goal — verify label',
    storage: isPeptide
      ? 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C'
      : 'Cool, dry place; follow manufacturer guidance',
    routes: isPeptide ? ['Subcutaneous'] : ['Oral'],
    findings: [
      compound.summary,
      `${compound.name} is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.`,
    ],
    effects: isPeptide
      ? [
          'Limited regulated human safety data',
          'Source quality and purity vary by vendor',
          'Injection-site reactions reported anecdotally',
        ]
      : [
          'Formulation and dose affect tolerability',
          'Interactions possible with medications — review personally',
          'Quality and standardization vary by brand',
        ],
  };
}

async function main() {
  const url = process.env.VITE_SUPABASE_URL;
  const key = process.env.VITE_SUPABASE_ANON_KEY;
  if (!url || !key) throw new Error('Set VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY');

  const supabase = createClient(url, key);
  const { data: compounds, error } = await supabase
    .from('compound_atlas')
    .select('id, slug, name, compound_type, category_slug, summary');

  if (error) throw error;

  const bySlug = new Map(compounds.map((c) => [c.slug, c]));
  const lines = ['-- Auto-generated compound profile seeds'];

  for (const compound of compounds) {
    const curated = CURATED[compound.slug];
    const profile = curated ?? defaultProfile(compound);
    const routes = profile.routes ?? ['Oral'];

    lines.push(`
insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, '${sqlEscape(profile.half_life ?? profile.halfLife)}', '${sqlEscape(profile.dose)}', '${sqlEscape(profile.storage)}', ARRAY[${routes.map((r) => `'${sqlEscape(r)}'`).join(', ')}]::text[]
from public.compounds where slug = '${sqlEscape(compound.slug)}'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;`);

    const findings = profile.findings ?? [];
    findings.forEach((finding, i) => {
      lines.push(`
insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, '${sqlEscape(finding)}', ${i + 1}
from public.compounds where slug = '${sqlEscape(compound.slug)}'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = ${i + 1}
);`);
    });

    const effects = profile.effects ?? [];
    effects.forEach((effect, i) => {
      lines.push(`
insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, '${sqlEscape(effect)}', ${i + 1}
from public.compounds where slug = '${sqlEscape(compound.slug)}'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = ${i + 1}
);`);
    });

    const stackSlugs = curated?.stacks ?? CATEGORY_STACKS[compound.category_slug] ?? [];
    const validStacks = stackSlugs.filter((s) => s !== compound.slug && bySlug.has(s)).slice(0, 4);
    validStacks.forEach((stackSlug, i) => {
      lines.push(`
insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, ${i + 1}
from public.compounds c
join public.compounds s on s.slug = '${sqlEscape(stackSlug)}'
where c.slug = '${sqlEscape(compound.slug)}'
on conflict do nothing;`);
    });
  }

  const out = lines.join('\n');
  writeFileSync(new URL('../supabase/migrations/20260625000100_seed_compound_profiles.sql', import.meta.url), out);
  console.error(`Seeded profiles for ${compounds.length} compounds`);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
