-- Add Medication type for Rx drugs, former pharmaceuticals, and unapproved drug analogs
alter type public.compound_type add value if not exists 'Medication';

insert into public.compounds (
  slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend
)
select * from (
  values
    (
      'modafinil',
      'Modafinil',
      'Medication'::public.compound_type,
      'Human data'::public.evidence_signal,
      (select id from public.categories where slug = 'cognitive'),
      92,
      'FDA-approved; extensive controlled-trial literature',
      'Prescription wakefulness agent (Provigil) for narcolepsy, shift-work sleep disorder, and OSA-related sleepiness. Schedule IV in the US — not a supplement. Off-label cognitive use is common in biohacker communities but requires medical supervision.',
      0,
      '+6%'
    ),
    (
      'armodafinil',
      'Armodafinil',
      'Medication'::public.compound_type,
      'Human data'::public.evidence_signal,
      (select id from public.categories where slug = 'cognitive'),
      90,
      'FDA-approved R-enantiomer; strong clinical evidence',
      'Prescription R-enantiomer of modafinil (Nuvigil) with similar wakefulness indications. Longer effective half-life than racemic modafinil in many users. Rx-only in the US and most jurisdictions.',
      0,
      '+5%'
    ),
    (
      'bromantane',
      'Bromantane',
      'Medication'::public.compound_type,
      'Early human'::public.evidence_signal,
      (select id from public.categories where slug = 'nootropics'),
      68,
      'Former pharmaceutical; limited Western trial data',
      'Developed as an actoprotector/adaptogen drug in Russia (ADHD-UF) but not FDA-approved. Mechanistically linked to tyrosine hydroxylase and dopamine synthesis. Often sourced as a research chemical — regulatory status varies by country.',
      0,
      '+11%'
    )
) as v(slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend)
on conflict (slug) do update set
  compound_type = excluded.compound_type,
  evidence_signal = excluded.evidence_signal,
  score = excluded.score,
  confidence = excluded.confidence,
  summary = excluded.summary;

-- Reclassify research eugeroic analog
update public.compounds
set compound_type = 'Medication'::public.compound_type,
    category_id = (select id from public.categories where slug = 'cognitive'),
    summary = 'Fluorinated modafinil analog sold in gray-market research channels. Not an approved drug — structurally related to prescription eugeroics with unknown clinical safety compared to modafinil.',
    confidence = 'Unapproved analog; sparse regulated human data'
where slug = 'flmodafinil';

insert into public.compound_benefits (compound_id, benefit, sort_order)
select c.id, b.benefit, b.sort_order
from (
  values
    ('modafinil', 'Wakefulness and alertness (approved indications)', 1),
    ('modafinil', 'Cognitive performance under sleep deprivation (studied)', 2),
    ('modafinil', 'Shift-work and narcolepsy management', 3),
    ('armodafinil', 'Sustained wakefulness (approved indications)', 1),
    ('armodafinil', 'Longer-acting vs racemic modafinil (clinical use)', 2),
    ('armodafinil', 'OSA-related daytime sleepiness', 3),
    ('bromantane', 'Actoprotector / anti-fatigue (Russian clinical use)', 1),
    ('bromantane', 'Dopamine pathway modulation (preclinical + limited human)', 2),
    ('bromantane', 'Anxiolytic-adjacent adaptogen claims (limited data)', 3)
) as b(slug, benefit, sort_order)
join public.compounds c on c.slug = b.slug
where not exists (
  select 1 from public.compound_benefits cb where cb.compound_id = c.id and cb.sort_order = b.sort_order
);

insert into public.compound_cautions (compound_id, caution, sort_order)
select c.id, ca.caution, ca.sort_order
from (
  values
    ('modafinil', 'Prescription required — Schedule IV (US)', 1),
    ('modafinil', 'Cardiovascular monitoring; insomnia and headache common', 2),
    ('modafinil', 'CYP3A4 interactions; not for unsupervised cognitive enhancement', 3),
    ('armodafinil', 'Prescription required — same class warnings as modafinil', 1),
    ('armodafinil', 'Stevens-Johnson syndrome risk (rare, labeled)', 2),
    ('armodafinil', 'Avoid combining with other stimulants without medical guidance', 3),
    ('bromantane', 'Not FDA-approved; regulatory status varies globally', 1),
    ('bromantane', 'Limited Western RCT safety data', 2),
    ('bromantane', 'Source purity concerns in research-chemical markets', 3)
) as ca(slug, caution, sort_order)
join public.compounds c on c.slug = ca.slug
where not exists (
  select 1 from public.compound_cautions cc where cc.compound_id = c.id and cc.sort_order = ca.sort_order
);

insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select c.id, p.half_life, p.dose, p.storage, p.routes
from (
  values
    ('modafinil', '~12–15 hours', '100–200 mg/day (Rx; indication-specific)', 'Room temperature per label', ARRAY['Oral']::text[]),
    ('armodafinil', '~15–20 hours (R-enantiomer)', '150–250 mg/day (Rx; indication-specific)', 'Room temperature per label', ARRAY['Oral']::text[]),
    ('bromantane', '~11–13 hours (limited PK data)', '50–100 mg/day (historical Russian clinical range; not established elsewhere)', 'Cool, dry, sealed', ARRAY['Oral']::text[])
) as p(slug, half_life, dose, storage, routes)
join public.compounds c on c.slug = p.slug
on conflict (compound_id) do update set
  half_life = excluded.half_life,
  typical_dose_range = excluded.typical_dose_range,
  storage = excluded.storage,
  administration_routes = excluded.administration_routes;

insert into public.compound_research_findings (compound_id, finding, sort_order)
select c.id, f.finding, f.sort_order
from (
  values
    ('modafinil', 'Multiple RCTs support efficacy for excessive sleepiness in narcolepsy and shift-work disorder', 1),
    ('modafinil', 'Military and sleep-deprivation cognition studies show alertness benefits with dose-dependent side effects', 2),
    ('modafinil', 'Low abuse liability relative to amphetamines but still Schedule IV controlled', 3),
    ('armodafinil', 'Approved as the R-enantiomer with similar efficacy profile to modafinil in labeled indications', 1),
    ('armodafinil', 'Some patients achieve stable wakefulness at lower mg doses vs racemic modafinil', 2),
    ('bromantane', 'Russian clinical literature describes anti-asthenic and actoprotective effects', 1),
    ('bromantane', 'Animal data suggest tyrosine hydroxylase upregulation and dopamine synthesis support', 2),
    ('bromantane', 'Western peer-reviewed human trials remain sparse vs community anecdote', 3)
) as f(slug, finding, sort_order)
join public.compounds c on c.slug = f.slug
where not exists (
  select 1 from public.compound_research_findings rf
  where rf.compound_id = c.id and rf.sort_order = f.sort_order
);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select c.id, e.effect, e.sort_order
from (
  values
    ('modafinil', 'Headache and insomnia (common)', 1),
    ('modafinil', 'Anxiety or elevated heart rate in sensitive users', 2),
    ('modafinil', 'Serious rash (rare; discontinue and seek care)', 3),
    ('armodafinil', 'Headache, nausea, insomnia (common)', 1),
    ('armodafinil', 'Dizziness and dry mouth', 2),
    ('bromantane', 'Overstimulation or irritability (anecdotal)', 1),
    ('bromantane', 'Unknown long-term safety outside limited clinical use', 2)
) as e(slug, effect, sort_order)
join public.compounds c on c.slug = e.slug
where not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = c.id and re.sort_order = e.sort_order
);
