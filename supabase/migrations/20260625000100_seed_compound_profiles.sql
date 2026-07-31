-- Auto-generated compound profile seeds

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, '~4 hours (estimated, rodent data)', '250–500 mcg/day (subcutaneous) — research context only', 'Lyophilized: −20°C or cold dry; reconstituted: refrigerate, use within ~30 days', ARRAY['Subcutaneous', 'Oral (stable gastric)']::text[]
from public.compounds where slug = 'bpc-157'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Accelerates tendon-to-bone healing and ligament repair in rodent injury models', 1
from public.compounds where slug = 'bpc-157'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Protects gastric mucosa and modulates GI inflammation in preclinical studies', 2
from public.compounds where slug = 'bpc-157'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Angiogenic and growth-factor pathway involvement reported across tissue repair models', 3
from public.compounds where slug = 'bpc-157'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'No robust human RCT safety profile', 1
from public.compounds where slug = 'bpc-157'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site irritation (anecdotal)', 2
from public.compounds where slug = 'bpc-157'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Unknown long-term peptide exposure risk', 3
from public.compounds where slug = 'bpc-157'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'bpc-157'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'ghk-cu'
where c.slug = 'bpc-157'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'kpv'
where c.slug = 'bpc-157'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Serum clearance ~1–2 hours; intracellular pools persist with daily use', '3–5 g/day maintenance; 20 g/day loading optional', 'Dry, sealed — very stable', ARRAY['Oral']::text[]
from public.compounds where slug = 'creatine-monohydrate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Strong RCT evidence for strength, power, and lean mass in training populations', 1
from public.compounds where slug = 'creatine-monohydrate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Emerging cognitive resilience data under sleep deprivation and aging', 2
from public.compounds where slug = 'creatine-monohydrate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'One of the best-studied ergogenic supplements', 3
from public.compounds where slug = 'creatine-monohydrate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Water retention / weight gain common initially', 1
from public.compounds where slug = 'creatine-monohydrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'GI bloating if loading dose too high', 2
from public.compounds where slug = 'creatine-monohydrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Use clinical guidance if kidney disease is present', 3
from public.compounds where slug = 'creatine-monohydrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'creatine-monohydrate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'creatine-monohydrate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'creatine-monohydrate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown in humans; mitochondrial peptide with rapid clearance expected', '5–10 mg/week (subcutaneous) — experimental research context', 'Lyophilized: cold dry; reconstituted: refrigerate', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'mots-c'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Mitochondrial-derived peptide linked to metabolic stress response and exercise-mimetic pathways', 1
from public.compounds where slug = 'mots-c'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Improves insulin sensitivity in aging mouse models', 2
from public.compounds where slug = 'mots-c'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Early human exercise studies suggest metabolic signaling interest', 3
from public.compounds where slug = 'mots-c'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Sparse human pharmacology and safety data', 1
from public.compounds where slug = 'mots-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions (anecdotal)', 2
from public.compounds where slug = 'mots-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Theoretical mitochondrial pathway interactions', 3
from public.compounds where slug = 'mots-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'mots-c'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'ss-31'
where c.slug = 'mots-c'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A (mineral; tissue repletion over weeks)', '200–400 mg elemental Mg/day (often evening for sleep stacks)', 'Room temperature, dry', ARRAY['Oral']::text[]
from public.compounds where slug = 'magnesium-glycinate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Glycinate form often preferred for sleep and GI tolerance', 1
from public.compounds where slug = 'magnesium-glycinate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Repletion improves markers when intake is suboptimal', 2
from public.compounds where slug = 'magnesium-glycinate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cofactor for hundreds of enzymatic reactions including GABAergic tone', 3
from public.compounds where slug = 'magnesium-glycinate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Loose stools at high doses (form-dependent)', 1
from public.compounds where slug = 'magnesium-glycinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Caution with renal impairment', 2
from public.compounds where slug = 'magnesium-glycinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'May interact with certain antibiotics and thyroid meds', 3
from public.compounds where slug = 'magnesium-glycinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'glycine'
where c.slug = 'magnesium-glycinate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'magnesium-glycinate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'magnesium-glycinate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'omega-3-epa-dha'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cardiometabolic and inflammatory marker studies are mature, while hard outcomes depend heavily on baseline risk and dose.', 1
from public.compounds where slug = 'omega-3-epa-dha'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Omega-3 EPA/DHA is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'omega-3-epa-dha'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'omega-3-epa-dha'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'omega-3-epa-dha'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'omega-3-epa-dha'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'omega-3-epa-dha'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'omega-3-epa-dha'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'berberine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Trials often report favorable glucose and lipid markers, but medication interactions and GI tolerance make personalization important.', 1
from public.compounds where slug = 'berberine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Berberine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'berberine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'berberine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'berberine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'berberine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'berberine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'berberine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'ace-031'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'ACE-031 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'ace-031'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'ACE-031 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ace-031'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'ace-031'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'ace-031'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'ace-031'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'ace-031'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'ace-031'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'ace-031'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'acetylcholine-precursor'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Acetylcholine Precursor is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'acetylcholine-precursor'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Acetylcholine Precursor is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'acetylcholine-precursor'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'acetylcholine-precursor'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'acetylcholine-precursor'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'acetylcholine-precursor'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'acetylcholine-precursor'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'acetylcholine-precursor'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'acetylcholine-precursor'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'adamax'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Adamax is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'adamax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Adamax is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'adamax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'adamax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'adamax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'adamax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'adamax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'adamax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'adamax'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'adipotide'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Adipotide is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'adipotide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Adipotide is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'adipotide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'adipotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'adipotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'adipotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'adipotide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'adipotide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'adipotide'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'agmatine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Agmatine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'agmatine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Agmatine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'agmatine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'agmatine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'agmatine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'agmatine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'agmatine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'agmatine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'agmatine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'ahk-cu'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'AHK-CU is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'ahk-cu'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'AHK-CU is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ahk-cu'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'ahk-cu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'ahk-cu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'ahk-cu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'ahk-cu'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'ahk-cu'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ahk-cu'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'aicar'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Aicar is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'aicar'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Aicar is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'aicar'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'aicar'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'aicar'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'aicar'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'aicar'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'aicar'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'aicar'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, '~4–6 hours (oral, estimated)', '300–600 mg/day (oral) — common nootropic range', 'Dry, room temperature; hygroscopic — keep sealed', ARRAY['Oral']::text[]
from public.compounds where slug = 'alpha-gpc'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Choline donor that crosses the BBB and supports acetylcholine synthesis', 1
from public.compounds where slug = 'alpha-gpc'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Some trials report cognitive and power-output signals in specific populations', 2
from public.compounds where slug = 'alpha-gpc'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Often stacked with racetams or adaptogens in nootropic protocols', 3
from public.compounds where slug = 'alpha-gpc'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Headache at high doses (choline overload)', 1
from public.compounds where slug = 'alpha-gpc'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'GI upset in sensitive users', 2
from public.compounds where slug = 'alpha-gpc'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'May affect blood pressure in high doses (limited data)', 3
from public.compounds where slug = 'alpha-gpc'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'lions-mane'
where c.slug = 'alpha-gpc'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'alpha-gpc'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'cdp-choline'
where c.slug = 'alpha-gpc'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'aod-9604'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'AOD-9604 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'aod-9604'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'AOD-9604 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'aod-9604'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'aod-9604'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'aod-9604'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'aod-9604'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'aod-9604'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'aod-9604'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'aod-9604'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'apigenin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Apigenin is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'apigenin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Apigenin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'apigenin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'apigenin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'apigenin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'apigenin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'apigenin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'apigenin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'apigenin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'ara-290'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ara 290 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'ara-290'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ara 290 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ara-290'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'ara-290'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'ara-290'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'ara-290'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'ara-290'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'ara-290'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ara-290'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'ashwagandha'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ashwagandha is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'ashwagandha'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ashwagandha is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ashwagandha'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'ashwagandha'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'ashwagandha'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'ashwagandha'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'ashwagandha'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ashwagandha'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'ashwagandha'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'astaxanthin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Astaxanthin is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'astaxanthin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Astaxanthin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'astaxanthin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'astaxanthin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'astaxanthin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'astaxanthin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'astaxanthin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'astaxanthin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'astaxanthin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'astressin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Astressin is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'astressin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Astressin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'astressin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'astressin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'astressin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'astressin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'astressin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'astressin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'astressin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'atp'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'ATP is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'atp'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'ATP is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'atp'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'atp'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'atp'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'atp'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'atp'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'atp'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'atp'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'b7-33'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'B7-33 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'b7-33'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'B7-33 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'b7-33'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'b7-33'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'b7-33'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'b7-33'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'b7-33'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'b7-33'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'b7-33'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'bacopa-monnieri'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Bacopa monnieri is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'bacopa-monnieri'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Bacopa monnieri is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'bacopa-monnieri'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'bacopa-monnieri'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'bacopa-monnieri'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'bacopa-monnieri'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'bacopa-monnieri'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'lions-mane'
where c.slug = 'bacopa-monnieri'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'bacopa-monnieri'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'benfotiamine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Benfotiamine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'benfotiamine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Benfotiamine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'benfotiamine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'benfotiamine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'benfotiamine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'benfotiamine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'benfotiamine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'benfotiamine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'benfotiamine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'boron'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Boron is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'boron'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Boron is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'boron'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'boron'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'boron'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'boron'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'boron'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'boron'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'boron'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'bromelain'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Bromelain is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'bromelain'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Bromelain is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'bromelain'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'bromelain'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'bromelain'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'bromelain'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'bromelain'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'bromelain'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'bromelain'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'ghk-cu'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GHK-Cu is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'ghk-cu'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GHK-Cu is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ghk-cu'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'ghk-cu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'ghk-cu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'ghk-cu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'ghk-cu'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'ghk-cu'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'ghk-cu'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'bronchogen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Bronchogen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'bronchogen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Bronchogen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'bronchogen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'bronchogen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'bronchogen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'bronchogen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'bronchogen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'bronchogen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'bronchogen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'cagrilintide'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cagrilintide is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'cagrilintide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cagrilintide is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'cagrilintide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'cagrilintide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'cagrilintide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'cagrilintide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'cagrilintide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'cagrilintide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'cagrilintide'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'cardiogen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cardiogen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'cardiogen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cardiogen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'cardiogen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'cardiogen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'cardiogen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'cardiogen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'cardiogen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'cardiogen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'cardiogen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'cartalax'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cartalax is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'cartalax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cartalax is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'cartalax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'cartalax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'cartalax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'cartalax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'cartalax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'cartalax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'cartalax'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'cdp-choline'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'CDP-Choline (Citicoline) is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'cdp-choline'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'CDP-Choline (Citicoline) is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'cdp-choline'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'cdp-choline'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'cdp-choline'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'cdp-choline'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'cdp-choline'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'lions-mane'
where c.slug = 'cdp-choline'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'cdp-choline'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'cerebrolysin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cerebrolysin is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'cerebrolysin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cerebrolysin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'cerebrolysin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'cerebrolysin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'cerebrolysin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'cerebrolysin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'cerebrolysin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'cerebrolysin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'cerebrolysin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'chaga'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Chaga is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'chaga'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Chaga is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'chaga'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'chaga'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'chaga'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'chaga'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'chaga'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'chaga'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'chaga'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'chlorophyll'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Chlorophyll is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'chlorophyll'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Chlorophyll is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'chlorophyll'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'chlorophyll'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'chlorophyll'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'chlorophyll'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'chlorophyll'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'chlorophyll'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'chlorophyll'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'cjc-1295'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'CJC-1295 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'cjc-1295'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'CJC-1295 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'cjc-1295'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'cjc-1295'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'cjc-1295'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'cjc-1295'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'cjc-1295'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'cjc-1295'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'cjc-1295'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'colostrum-45'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Colostrum 45% is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'colostrum-45'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Colostrum 45% is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'colostrum-45'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'colostrum-45'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'colostrum-45'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'colostrum-45'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'colostrum-45'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'colostrum-45'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'colostrum-45'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'coq10'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'CoQ10 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'coq10'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'CoQ10 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'coq10'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'coq10'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'coq10'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'coq10'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'coq10'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'coq10'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'coq10'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'cortagen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cortagen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'cortagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Cortagen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'cortagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'cortagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'cortagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'cortagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'cortagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'cortagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'cortagen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'crystagen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Crystagen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'crystagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Crystagen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'crystagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'crystagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'crystagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'crystagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'crystagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'crystagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'crystagen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'dhea'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'DHEA is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'dhea'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'DHEA is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'dhea'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'dhea'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'dhea'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'dhea'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'dhea'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'dhea'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'dhea'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'dihexa'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Dihexa is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'dihexa'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Dihexa is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'dihexa'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'dihexa'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'dihexa'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'dihexa'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'dihexa'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'dihexa'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'dihexa'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'dim'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'DIM is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'dim'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'DIM is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'dim'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'dim'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'dim'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'dim'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'dim'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'dim'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'dim'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'diosmin-hesperidin-liposomal-vitamin-c'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Diosmin Hesperidin Liposomal Vitamin C is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'diosmin-hesperidin-liposomal-vitamin-c'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Diosmin Hesperidin Liposomal Vitamin C is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'diosmin-hesperidin-liposomal-vitamin-c'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'diosmin-hesperidin-liposomal-vitamin-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'diosmin-hesperidin-liposomal-vitamin-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'diosmin-hesperidin-liposomal-vitamin-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'diosmin-hesperidin-liposomal-vitamin-c'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'diosmin-hesperidin-liposomal-vitamin-c'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'diosmin-hesperidin-liposomal-vitamin-c'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'dsip'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'DSIP is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'dsip'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'DSIP is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'dsip'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'dsip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'dsip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'dsip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'dsip'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'dsip'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'dsip'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'epithalon'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Epithalon is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'epithalon'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Epithalon is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'epithalon'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'epithalon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'epithalon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'epithalon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'epithalon'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'epithalon'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'fenugreek'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Fenugreek is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'fenugreek'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Fenugreek is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'fenugreek'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'fenugreek'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'fenugreek'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'fenugreek'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'fenugreek'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'fenugreek'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'fenugreek'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'fisetin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Fisetin is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'fisetin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Fisetin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'fisetin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'fisetin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'fisetin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'fisetin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'fisetin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'fisetin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'fisetin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'flmodafinil'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Flmodafinil Bisfluoromodafinil is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'flmodafinil'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Flmodafinil Bisfluoromodafinil is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'flmodafinil'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'flmodafinil'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'flmodafinil'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'flmodafinil'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'flmodafinil'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'flmodafinil'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'flmodafinil'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'folic-acid'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Folic acid is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'folic-acid'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Folic acid is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'folic-acid'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'folic-acid'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'folic-acid'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'folic-acid'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'folic-acid'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'folic-acid'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'folic-acid'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'follistatin-344'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Follistatin-344 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'follistatin-344'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Follistatin-344 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'follistatin-344'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'follistatin-344'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'follistatin-344'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'follistatin-344'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'follistatin-344'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'follistatin-344'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'follistatin-344'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'foxo4-dri'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'FOXO4-DRI is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'foxo4-dri'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'FOXO4-DRI is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'foxo4-dri'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'foxo4-dri'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'foxo4-dri'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'foxo4-dri'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'foxo4-dri'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'foxo4-dri'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'foxo4-dri'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'gaba'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GABA is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'gaba'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GABA is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'gaba'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'gaba'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'gaba'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'gaba'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'gaba'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'gaba'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'gaba'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'ghrp-2'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GHRP-2 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'ghrp-2'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GHRP-2 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ghrp-2'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'ghrp-2'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'ghrp-2'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'ghrp-2'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'ghrp-2'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'ghrp-2'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ghrp-2'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'ghrp-6'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GHRP-6 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'ghrp-6'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GHRP-6 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ghrp-6'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'ghrp-6'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'ghrp-6'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'ghrp-6'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'ghrp-6'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'ghrp-6'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ghrp-6'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'gip'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GIP / is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'gip'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GIP / is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'gip'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'gip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'gip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'gip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'gip'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'gip'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'gip'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'glutathione'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Glutathione is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'glutathione'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Glutathione is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'glutathione'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'glutathione'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'glutathione'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'glutathione'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'glutathione'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'glutathione'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'glutathione'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'glutathione-nacet-stronger-than-nac'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Glutathione – Nacet Stronger Than NAC is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'glutathione-nacet-stronger-than-nac'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Glutathione – Nacet Stronger Than NAC is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'glutathione-nacet-stronger-than-nac'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'glutathione-nacet-stronger-than-nac'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'glutathione-nacet-stronger-than-nac'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'glutathione-nacet-stronger-than-nac'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'glutathione-nacet-stronger-than-nac'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'glutathione-nacet-stronger-than-nac'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'glutathione-nacet-stronger-than-nac'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'glycine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Glycine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'glycine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Glycine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'glycine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'glycine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'glycine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'glycine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'glycine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'glycine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'glycine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'hexarelin-acetate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Hexarelin Acetate is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'hexarelin-acetate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Hexarelin Acetate is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'hexarelin-acetate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'hexarelin-acetate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'hexarelin-acetate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'hexarelin-acetate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'hexarelin-acetate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'hexarelin-acetate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'hexarelin-acetate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'hgh-fragment-176-191'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'HGH fragment 176-191 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'hgh-fragment-176-191'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'HGH fragment 176-191 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'hgh-fragment-176-191'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'hgh-fragment-176-191'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'hgh-fragment-176-191'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'hgh-fragment-176-191'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'hgh-fragment-176-191'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'hgh-fragment-176-191'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'hgh-fragment-176-191'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'himalayan-shilajit'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Himalayan Shilajit is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'himalayan-shilajit'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Himalayan Shilajit is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'himalayan-shilajit'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'himalayan-shilajit'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'himalayan-shilajit'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'himalayan-shilajit'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'himalayan-shilajit'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'himalayan-shilajit'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'himalayan-shilajit'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'hmg'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'HMG is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'hmg'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'HMG is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'hmg'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'hmg'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'hmg'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'hmg'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'hmg'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'hmg'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'hmg'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'humanin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Humanin is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'humanin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Humanin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'humanin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'humanin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'humanin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'humanin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'humanin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'humanin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'humanin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'igf-1-des'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'IGF-1 DES is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'igf-1-des'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'IGF-1 DES is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'igf-1-des'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'igf-1-des'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'igf-1-des'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'igf-1-des'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'igf-1-des'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'igf-1-des'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'igf-1-des'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'igf-1lr3'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'IGF-1LR3 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'igf-1lr3'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'IGF-1LR3 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'igf-1lr3'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'igf-1lr3'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'igf-1lr3'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'igf-1lr3'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'igf-1lr3'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'igf-1lr3'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'igf-1lr3'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'ipamorelin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ipamorelin is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'ipamorelin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ipamorelin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ipamorelin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'ipamorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'ipamorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'ipamorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'ipamorelin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'ipamorelin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ipamorelin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'kisspeptin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Kisspeptin is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'kisspeptin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Kisspeptin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'kisspeptin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'kisspeptin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'kisspeptin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'kisspeptin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'kisspeptin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'kisspeptin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'kisspeptin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'kpv'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'KPV is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'kpv'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'KPV is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'kpv'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'kpv'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'kpv'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'kpv'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'kpv'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'kpv'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'kpv'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'kpv-klow'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'KPV – Klow is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'kpv-klow'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'KPV – Klow is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'kpv-klow'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'kpv-klow'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'kpv-klow'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'kpv-klow'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'kpv-klow'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'kpv-klow'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'kpv-klow'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'krill-oil'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Krill OIL is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'krill-oil'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Krill OIL is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'krill-oil'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'krill-oil'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'krill-oil'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'krill-oil'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'krill-oil'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'krill-oil'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'krill-oil'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'l-theanine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'L-Theanine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'l-theanine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'L-Theanine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'l-theanine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'l-theanine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'l-theanine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'l-theanine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'l-theanine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'lions-mane'
where c.slug = 'l-theanine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'laktoferrin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Laktoferrin is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'laktoferrin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Laktoferrin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'laktoferrin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'laktoferrin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'laktoferrin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'laktoferrin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'laktoferrin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'laktoferrin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'laktoferrin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'lgd-4033-ligandrol'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'LGD-4033 / Ligandrol is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'lgd-4033-ligandrol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'LGD-4033 / Ligandrol is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'lgd-4033-ligandrol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'lgd-4033-ligandrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'lgd-4033-ligandrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'lgd-4033-ligandrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'lgd-4033-ligandrol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'lgd-4033-ligandrol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'lgd-4033-ligandrol'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'libidox'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Libidox is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'libidox'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Libidox is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'libidox'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'libidox'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'libidox'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'libidox'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'libidox'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'libidox'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'libidox'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A (herbal extract; depends on formulation)', '500–1000 mg/day (extract) — typical supplement range', 'Cool, dry, sealed', ARRAY['Oral']::text[]
from public.compounds where slug = 'lions-mane'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Hericenones and erinacines stimulate NGF-related pathways in vitro', 1
from public.compounds where slug = 'lions-mane'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Small human trials suggest cognitive and mood endpoints worth follow-up', 2
from public.compounds where slug = 'lions-mane'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Popular in neuroplasticity and focus stacks', 3
from public.compounds where slug = 'lions-mane'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Skin itching reported rarely (NGF-related hypothesis)', 1
from public.compounds where slug = 'lions-mane'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'GI discomfort in some users', 2
from public.compounds where slug = 'lions-mane'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality varies widely by extract standardization', 3
from public.compounds where slug = 'lions-mane'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'lions-mane'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'lions-mane'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'bacopa-monnieri'
where c.slug = 'lions-mane'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'lithium'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Lithium is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'lithium'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Lithium is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'lithium'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'lithium'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'lithium'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'lithium'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'lithium'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'lithium'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'lithium'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'll-37'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'LL-37 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'll-37'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'LL-37 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'll-37'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'll-37'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'll-37'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'll-37'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'll-37'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'll-37'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'll-37'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'lycopene'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Lycopene is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'lycopene'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Lycopene is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'lycopene'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'lycopene'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'lycopene'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'lycopene'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'lycopene'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'lycopene'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'lycopene'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'magnesium-citrate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Magnesium citrate is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'magnesium-citrate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Magnesium citrate is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'magnesium-citrate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'magnesium-citrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'magnesium-citrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'magnesium-citrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'magnesium-citrate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'magnesium-citrate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'magnesium-citrate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'magnesium-threonate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Magnesium L-threonate is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'magnesium-threonate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Magnesium L-threonate is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'magnesium-threonate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'magnesium-threonate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'magnesium-threonate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'magnesium-threonate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'magnesium-threonate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'magnesium-threonate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'magnesium-threonate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'melanotan-ii'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Melanotan II is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'melanotan-ii'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Melanotan II is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'melanotan-ii'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'melanotan-ii'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'melanotan-ii'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'melanotan-ii'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'melanotan-ii'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'melanotan-ii'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'melanotan-ii'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'melatonin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Melatonin is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'melatonin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Melatonin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'melatonin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'melatonin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'melatonin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'melatonin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'melatonin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'melatonin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'melatonin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'methyl-blue'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Methyl Blue is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'methyl-blue'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Methyl Blue is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'methyl-blue'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'methyl-blue'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'methyl-blue'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'methyl-blue'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'methyl-blue'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'methyl-blue'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'methyl-blue'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'methylene-blue-1'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Methylene Blue 1% is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'methylene-blue-1'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Methylene Blue 1% is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'methylene-blue-1'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'methylene-blue-1'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'methylene-blue-1'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'methylene-blue-1'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'methylene-blue-1'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'methylene-blue-1'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'methylene-blue-1'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'mk-677-ibutamoren-100'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'MK-677 Ibutamoren – 100 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'mk-677-ibutamoren-100'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'MK-677 Ibutamoren – 100 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'mk-677-ibutamoren-100'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'mk-677-ibutamoren-100'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'mk-677-ibutamoren-100'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'mk-677-ibutamoren-100'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'mk-677-ibutamoren-100'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'mk-677-ibutamoren-100'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'mk-677-ibutamoren-100'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'myo-inositol'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'MYO-INOSITOL is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'myo-inositol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'MYO-INOSITOL is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'myo-inositol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'myo-inositol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'myo-inositol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'myo-inositol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'myo-inositol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'myo-inositol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'myo-inositol'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'n-acetyl-epithalon-amidate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'N-ACETYL Epithalon Amidate is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'n-acetyl-epithalon-amidate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'N-ACETYL Epithalon Amidate is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'n-acetyl-epithalon-amidate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'n-acetyl-epithalon-amidate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'n-acetyl-epithalon-amidate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'n-acetyl-epithalon-amidate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'n-acetyl-epithalon-amidate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'n-acetyl-epithalon-amidate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'n-acetyl-epithalon-amidate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nac'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NAC is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nac'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NAC is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nac'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nac'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nac'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nac'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'nac'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'nac'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'nac'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nad-plus'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NAD+ is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nad-plus'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NAD+ is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nad-plus'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nad-plus'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nad-plus'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nad-plus'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'nad-plus'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'nad-plus'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nattokinase'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nattokinase is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nattokinase'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nattokinase is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nattokinase'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nattokinase'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nattokinase'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nattokinase'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'nattokinase'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'nattokinase'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'nattokinase'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nicotinamide-adenine-dinucleotide'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nicotinamide Adenine Dinucleotide is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nicotinamide-adenine-dinucleotide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nicotinamide Adenine Dinucleotide is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nicotinamide-adenine-dinucleotide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nicotinamide-adenine-dinucleotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nicotinamide-adenine-dinucleotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nicotinamide-adenine-dinucleotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'nicotinamide-adenine-dinucleotide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'nicotinamide-adenine-dinucleotide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'nicotinamide-adenine-dinucleotide'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nmn'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NMN is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nmn'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NMN is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nmn'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nmn'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nmn'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nmn'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'nmn'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'nmn'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'nmn'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nmn-mononukleotyd-nikotynamidu'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NMN Mononukleotyd Nikotynamidu is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nmn-mononukleotyd-nikotynamidu'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'NMN Mononukleotyd Nikotynamidu is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nmn-mononukleotyd-nikotynamidu'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nmn-mononukleotyd-nikotynamidu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nmn-mononukleotyd-nikotynamidu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nmn-mononukleotyd-nikotynamidu'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'nmn-mononukleotyd-nikotynamidu'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'nmn-mononukleotyd-nikotynamidu'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'nmn-mononukleotyd-nikotynamidu'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nmn-spermidine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nmn, Spermidine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nmn-spermidine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nmn, Spermidine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nmn-spermidine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nmn-spermidine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nmn-spermidine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nmn-spermidine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'nmn-spermidine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'nmn-spermidine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'nmn-spermidine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'nmnh-reduced-nmn'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nmnh – Reduced NMN is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'nmnh-reduced-nmn'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Nmnh – Reduced NMN is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'nmnh-reduced-nmn'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'nmnh-reduced-nmn'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'nmnh-reduced-nmn'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'nmnh-reduced-nmn'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'nmnh-reduced-nmn'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'nmnh-reduced-nmn'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'nmnh-reduced-nmn'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'noopept'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Noopept is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'noopept'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Noopept is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'noopept'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'noopept'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'noopept'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'noopept'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'noopept'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'lions-mane'
where c.slug = 'noopept'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'noopept'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'ostarine-mk-2866'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ostarine / MK-2866 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'ostarine-mk-2866'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ostarine / MK-2866 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ostarine-mk-2866'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'ostarine-mk-2866'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'ostarine-mk-2866'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'ostarine-mk-2866'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'ostarine-mk-2866'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'ostarine-mk-2866'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ostarine-mk-2866'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'ovagen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ovagen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'ovagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Ovagen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ovagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'ovagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'ovagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'ovagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'ovagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'ovagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ovagen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'oxytocin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Oxytocin / is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'oxytocin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Oxytocin / is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'oxytocin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'oxytocin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'oxytocin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'oxytocin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'oxytocin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'oxytocin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'oxytocin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'p21'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'P-21 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'p21'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'P-21 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'p21'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'p21'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'p21'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'p21'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'p21'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'p21'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'p21'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'pe-22-28'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PE-22-28 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'pe-22-28'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PE-22-28 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pe-22-28'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'pe-22-28'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'pe-22-28'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'pe-22-28'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'pe-22-28'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'pe-22-28'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'pe-22-28'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'peg-mgf'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PEG-MGF is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'peg-mgf'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PEG-MGF is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'peg-mgf'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'peg-mgf'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'peg-mgf'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'peg-mgf'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'peg-mgf'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'peg-mgf'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'peg-mgf'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'phosphatidyl-serine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Phosphatidyl Serine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'phosphatidyl-serine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Phosphatidyl Serine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'phosphatidyl-serine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'phosphatidyl-serine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'phosphatidyl-serine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'phosphatidyl-serine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'phosphatidyl-serine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'phosphatidyl-serine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'phosphatidyl-serine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'pine-bark-95-opc-extract'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pine Bark 95% OPC Extract is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'pine-bark-95-opc-extract'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pine Bark 95% OPC Extract is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pine-bark-95-opc-extract'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'pine-bark-95-opc-extract'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'pine-bark-95-opc-extract'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'pine-bark-95-opc-extract'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pine-bark-95-opc-extract'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pine-bark-95-opc-extract'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pine-bark-95-opc-extract'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'pine-pollen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pine Pollen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'pine-pollen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pine Pollen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pine-pollen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'pine-pollen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'pine-pollen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'pine-pollen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pine-pollen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pine-pollen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pine-pollen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'pnc-27'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PNC-27 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'pnc-27'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PNC-27 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pnc-27'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'pnc-27'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'pnc-27'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'pnc-27'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pnc-27'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pnc-27'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pnc-27'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'pqq'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PQQ is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'pqq'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PQQ is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pqq'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'pqq'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'pqq'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'pqq'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pqq'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pqq'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pqq'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'pregnenolone'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pregnenolone is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'pregnenolone'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pregnenolone is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pregnenolone'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'pregnenolone'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'pregnenolone'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'pregnenolone'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pregnenolone'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pregnenolone'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pregnenolone'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'prostacare'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Prostacare is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'prostacare'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Prostacare is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'prostacare'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'prostacare'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'prostacare'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'prostacare'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'prostacare'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'prostacare'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'prostacare'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'prostamax'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Prostamax is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'prostamax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Prostamax is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'prostamax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'prostamax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'prostamax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'prostamax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'prostamax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'prostamax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'prostamax'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'pt-141'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PT-141 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'pt-141'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PT-141 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pt-141'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'pt-141'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'pt-141'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'pt-141'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pt-141'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pt-141'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pt-141'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'pt-141-bremelanotide'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PT-141 Bremelanotide is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'pt-141-bremelanotide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'PT-141 Bremelanotide is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pt-141-bremelanotide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'pt-141-bremelanotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'pt-141-bremelanotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'pt-141-bremelanotide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pt-141-bremelanotide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pt-141-bremelanotide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pt-141-bremelanotide'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'pyridoxine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pyridoxine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'pyridoxine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Pyridoxine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'pyridoxine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'pyridoxine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'pyridoxine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'pyridoxine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'pyridoxine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'pyridoxine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'pyridoxine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'rad140'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Rad140 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'rad140'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Rad140 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'rad140'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'rad140'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'rad140'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'rad140'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'rad140'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'rad140'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'rad140'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'reishi'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Reishi is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'reishi'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Reishi is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'reishi'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'reishi'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'reishi'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'reishi'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'reishi'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'reishi'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'reishi'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'resveratrol'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Resveratrol is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'resveratrol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Resveratrol is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'resveratrol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'resveratrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'resveratrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'resveratrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'resveratrol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'resveratrol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'resveratrol'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'resweratrol'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Resweratrol is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'resweratrol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Resweratrol is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'resweratrol'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'resweratrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'resweratrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'resweratrol'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'resweratrol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'resweratrol'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'resweratrol'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'retatrutide'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Retatrutide is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'retatrutide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Retatrutide is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'retatrutide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'retatrutide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'retatrutide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'retatrutide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'retatrutide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'retatrutide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'retatrutide'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'same-s-adenosyl-l-methionin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Same S-ADENOSYL-L-METHIONIN is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'same-s-adenosyl-l-methionin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Same S-ADENOSYL-L-METHIONIN is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'same-s-adenosyl-l-methionin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'same-s-adenosyl-l-methionin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'same-s-adenosyl-l-methionin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'same-s-adenosyl-l-methionin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'same-s-adenosyl-l-methionin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'same-s-adenosyl-l-methionin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'same-s-adenosyl-l-methionin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'selank'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Selank is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'selank'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Selank is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'selank'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'selank'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'selank'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'selank'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'selank'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'selank'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'selank'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, '~7 days (subcutaneous, approved product)', '0.25–2.4 mg/week (approved GLP-1 dosing tiers)', 'Refrigerate; protect from light per label', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'semaglutide'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'STEP and SUSTAIN trials show meaningful weight loss and glycemic improvement in obesity/T2D', 1
from public.compounds where slug = 'semaglutide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'CV outcome trials support cardiovascular benefit in high-risk populations', 2
from public.compounds where slug = 'semaglutide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'GI tolerability is dose-limiting early in titration for many users', 3
from public.compounds where slug = 'semaglutide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Nausea, vomiting, constipation (common during titration)', 1
from public.compounds where slug = 'semaglutide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Gallbladder events reported in trials', 2
from public.compounds where slug = 'semaglutide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Requires medical supervision and prescription context', 3
from public.compounds where slug = 'semaglutide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'cagrilintide'
where c.slug = 'semaglutide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'semaglutide'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'semax'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Semax is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'semax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Semax is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'semax'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'semax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'semax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'semax'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'semax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'semax'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'creatine-monohydrate'
where c.slug = 'semax'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'sermorelin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Sermorelin is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'sermorelin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Sermorelin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'sermorelin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'sermorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'sermorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'sermorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'sermorelin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'sermorelin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'sermorelin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'slu-pp'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SLU-PP is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'slu-pp'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SLU-PP is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'slu-pp'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'slu-pp'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'slu-pp'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'slu-pp'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'slu-pp'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'slu-pp'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'slu-pp'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'slu-pp-332'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SLU-PP-332 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'slu-pp-332'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SLU-PP-332 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'slu-pp-332'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'slu-pp-332'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'slu-pp-332'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'slu-pp-332'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'slu-pp-332'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'slu-pp-332'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'slu-pp-332'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'snap-8'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SNAP-8 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'snap-8'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SNAP-8 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'snap-8'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'snap-8'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'snap-8'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'snap-8'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'snap-8'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'snap-8'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'snap-8'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'sodium-butyrate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Sodium Butyrate is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'sodium-butyrate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Sodium Butyrate is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'sodium-butyrate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'sodium-butyrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'sodium-butyrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'sodium-butyrate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'sodium-butyrate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'sodium-butyrate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'sodium-butyrate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'somniva'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Somniva is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'somniva'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Somniva is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'somniva'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'somniva'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'somniva'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'somniva'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'somniva'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'somniva'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'somniva'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'spermidine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Spermidine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'spermidine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Spermidine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'spermidine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'spermidine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'spermidine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'spermidine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'spermidine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'spermidine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'spermidine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'sr9009-rev-erba-agonist'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Sr9009 REV-ERBA Agonist is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'sr9009-rev-erba-agonist'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Sr9009 REV-ERBA Agonist is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'sr9009-rev-erba-agonist'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'sr9009-rev-erba-agonist'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'sr9009-rev-erba-agonist'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'sr9009-rev-erba-agonist'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'sr9009-rev-erba-agonist'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'sr9009-rev-erba-agonist'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'sr9009-rev-erba-agonist'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'ss-31'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SS-31 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'ss-31'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'SS-31 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ss-31'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'ss-31'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'ss-31'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'ss-31'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'ss-31'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'ss-31'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'ss-31'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'taurine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Taurine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'taurine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Taurine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'taurine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'taurine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'taurine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'taurine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'taurine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'taurine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'taurine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'tb-500'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'TB-500 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'tb-500'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'TB-500 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tb-500'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'tb-500'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'tb-500'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'tb-500'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'tb-500'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'tb-500'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'tb500-glow'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tb500 Glow is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'tb500-glow'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tb500 Glow is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tb500-glow'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'tb500-glow'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'tb500-glow'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'tb500-glow'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'tb500-glow'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'tb500-glow'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'tb500-glow'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'tesamorelin'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tesamorelin is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'tesamorelin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tesamorelin is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tesamorelin'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'tesamorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'tesamorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'tesamorelin'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'tesamorelin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'tesamorelin'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'tesamorelin'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'tesofensine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tesofensine is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'tesofensine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tesofensine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tesofensine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'tesofensine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'tesofensine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'tesofensine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'tesofensine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'tesofensine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'tesofensine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'testagen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Testagen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'testagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Testagen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'testagen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'testagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'testagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'testagen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'testagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'testagen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'testagen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'thymosin-alpha-1'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Thymosin Alpha 1 is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'thymosin-alpha-1'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Thymosin Alpha 1 is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'thymosin-alpha-1'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'thymosin-alpha-1'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'thymosin-alpha-1'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'thymosin-alpha-1'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'thymosin-alpha-1'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'thymosin-alpha-1'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'thymosin-alpha-1'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'tmg'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'TMG is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'tmg'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'TMG is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tmg'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'tmg'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'tmg'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'tmg'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'tmg'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'tmg'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'tmg'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'tribulus-terrestris'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tribulus Terrestris is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'tribulus-terrestris'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tribulus Terrestris is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tribulus-terrestris'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'tribulus-terrestris'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'tribulus-terrestris'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'tribulus-terrestris'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'tribulus-terrestris'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'tribulus-terrestris'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'tribulus-terrestris'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'tudca'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tudca is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'tudca'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tudca is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tudca'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'tudca'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'tudca'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'tudca'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'tudca'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'tudca'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'tudca'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'ultra-strength-methylated-vitamin-b-complex'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'ULTRA-STRENGTH Methylated Vitamin B Complex is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'ultra-strength-methylated-vitamin-b-complex'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'ULTRA-STRENGTH Methylated Vitamin B Complex is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'ultra-strength-methylated-vitamin-b-complex'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'ultra-strength-methylated-vitamin-b-complex'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'ultra-strength-methylated-vitamin-b-complex'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'ultra-strength-methylated-vitamin-b-complex'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'ultra-strength-methylated-vitamin-b-complex'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'ultra-strength-methylated-vitamin-b-complex'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'ultra-strength-methylated-vitamin-b-complex'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'uridine'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Uridine is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'uridine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Uridine is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'uridine'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'uridine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'uridine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'uridine'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'alpha-gpc'
where c.slug = 'uridine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'lions-mane'
where c.slug = 'uridine'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'l-theanine'
where c.slug = 'uridine'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'urolithin-a'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Urolithin A is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'urolithin-a'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Urolithin A is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'urolithin-a'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'urolithin-a'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'urolithin-a'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'urolithin-a'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'urolithin-a'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'urolithin-a'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'urolithin-a'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'vesugen'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vesugen is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'vesugen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vesugen is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'vesugen'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'vesugen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'vesugen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'vesugen'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'nad-plus'
where c.slug = 'vesugen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'epithalon'
where c.slug = 'vesugen'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'vesugen'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'vilon'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vilon is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'vilon'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vilon is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'vilon'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'vilon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'vilon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'vilon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'vilon'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'vilon'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'vilon'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'vip'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'VIP is cataloged for evidence tracking. Peptide research is often preclinical or early-phase; human safety and dosing remain limited.', 1
from public.compounds where slug = 'vip'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'VIP is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'vip'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'vip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'vip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'vip'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'vip'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'vip'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'vip'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'vitamin-a'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin A is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'vitamin-a'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin A is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'vitamin-a'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'vitamin-a'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'vitamin-a'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'vitamin-a'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'vitamin-a'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'vitamin-a'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'vitamin-a'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'vitamin-c'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin C is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'vitamin-c'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin C is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'vitamin-c'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'vitamin-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'vitamin-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'vitamin-c'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'vitamin-c'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'vitamin-c'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'vitamin-c'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, '~2–3 weeks (25-OH-D half-life in circulation)', '1000–4000 IU/day maintenance; individualized to serum 25-OH-D', 'Room temperature, away from heat/light', ARRAY['Oral']::text[]
from public.compounds where slug = 'vitamin-d3'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Strong evidence for repletion when deficient; bone and immune endpoints well studied', 1
from public.compounds where slug = 'vitamin-d3'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Muscle function and mood associations depend on baseline status', 2
from public.compounds where slug = 'vitamin-d3'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Often paired with K2 and magnesium for calcium handling context', 3
from public.compounds where slug = 'vitamin-d3'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 3
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Hypercalcemia risk at excessive doses without monitoring', 1
from public.compounds where slug = 'vitamin-d3'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions with certain medications', 2
from public.compounds where slug = 'vitamin-d3'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Fat-soluble — take with dietary fat for absorption', 3
from public.compounds where slug = 'vitamin-d3'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-k2-mk7'
where c.slug = 'vitamin-d3'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'vitamin-d3'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'vitamin-d3'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'vitamin-e'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin E is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'vitamin-e'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin E is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'vitamin-e'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'vitamin-e'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'vitamin-e'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'vitamin-e'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'vitamin-e'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'vitamin-e'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'vitamin-e'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'vitamin-k2-mk7'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin K2 (MK-7) is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'vitamin-k2-mk7'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Vitamin K2 (MK-7) is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'vitamin-k2-mk7'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'vitamin-k2-mk7'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'vitamin-k2-mk7'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'vitamin-k2-mk7'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'vitamin-k2-mk7'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'vitamin-k2-mk7'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'vitamin-k2-mk7'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'wormageddon'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Wormageddon is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'wormageddon'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Wormageddon is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'wormageddon'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'wormageddon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'wormageddon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'wormageddon'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'wormageddon'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'wormageddon'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'wormageddon'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'YK-11 Myostine Yk11 Myostatin Inhibitor is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'YK-11 Myostine Yk11 Myostatin Inhibitor is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'yk-11-myostine-yk11-myostatin-inhibitor'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'yohimbine-hcl'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Yohimbine HCL is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'yohimbine-hcl'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Yohimbine HCL is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'yohimbine-hcl'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'yohimbine-hcl'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'yohimbine-hcl'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'yohimbine-hcl'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'bpc-157'
where c.slug = 'yohimbine-hcl'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'tb-500'
where c.slug = 'yohimbine-hcl'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'yohimbine-hcl'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'zinc-bisglycinate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Zinc Bisglycinate is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'zinc-bisglycinate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Zinc Bisglycinate is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'zinc-bisglycinate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'zinc-bisglycinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'zinc-bisglycinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'zinc-bisglycinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'zinc-bisglycinate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'zinc-bisglycinate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'zinc-bisglycinate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'N/A — nutritional supplement; depends on formulation', 'Typical supplement range varies by form and goal — verify label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds where slug = 'zinc-picolinate'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Zinc Picolinate is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'zinc-picolinate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Zinc Picolinate is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'zinc-picolinate'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Formulation and dose affect tolerability', 1
from public.compounds where slug = 'zinc-picolinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Interactions possible with medications — review personally', 2
from public.compounds where slug = 'zinc-picolinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Quality and standardization vary by brand', 3
from public.compounds where slug = 'zinc-picolinate'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'vitamin-d3'
where c.slug = 'zinc-picolinate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'magnesium-glycinate'
where c.slug = 'zinc-picolinate'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'zinc-picolinate'
on conflict do nothing;

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select id, 'Unknown — limited human pharmacokinetic data', 'Research context only; no established clinical dosing', 'Lyophilized: store cold and dry; reconstituted: refrigerate 2–8°C', ARRAY['Subcutaneous']::text[]
from public.compounds where slug = 'tirzepatide'
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tir GLP-1 is cataloged for evidence tracking. Supplement evidence varies by population, dose, and formulation—use PubMed sync to populate papers.', 1
from public.compounds where slug = 'tirzepatide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 1
);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select id, 'Tirzepatide is tracked in the Peptideos evidence atlas — run PubMed sync for paper-backed findings.', 2
from public.compounds where slug = 'tirzepatide'
and not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = public.compounds.id and rf.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Limited regulated human safety data', 1
from public.compounds where slug = 'tirzepatide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 1
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Source quality and purity vary by vendor', 2
from public.compounds where slug = 'tirzepatide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 2
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select id, 'Injection-site reactions reported anecdotally', 3
from public.compounds where slug = 'tirzepatide'
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = public.compounds.id and re.sort_order = 3
);

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 1
from public.compounds c
join public.compounds s on s.slug = 'berberine'
where c.slug = 'tirzepatide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 2
from public.compounds c
join public.compounds s on s.slug = 'mots-c'
where c.slug = 'tirzepatide'
on conflict do nothing;

insert into public.compound_stacks (compound_id, stacked_compound_id, sort_order)
select c.id, s.id, 3
from public.compounds c
join public.compounds s on s.slug = 'omega-3-epa-dha'
where c.slug = 'tirzepatide'
on conflict do nothing;