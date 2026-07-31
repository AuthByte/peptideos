insert into public.categories (slug, name, sort_order) values
  ('recovery', 'Recovery', 1),
  ('metabolic', 'Metabolic', 2),
  ('cognitive', 'Cognitive', 3),
  ('longevity', 'Longevity', 4)
on conflict (slug) do nothing;

insert into public.compounds (
  slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend
)
select * from (
  values
    ('bpc-157', 'BPC-157', 'Peptide'::public.compound_type, 'Preclinical'::public.evidence_signal, (select id from public.categories where slug = 'recovery'), 62, 'Mechanistic promise, limited clinical evidence', 'Animal and cell studies suggest tissue-repair pathways worth tracking, but human dosing and safety remain unsettled.', 38, '+14%'),
    ('creatine-monohydrate', 'Creatine monohydrate', 'Supplement'::public.compound_type, 'Human data'::public.evidence_signal, (select id from public.categories where slug = 'cognitive'), 91, 'High confidence for performance, emerging cognitive signal', 'Repeated controlled trials support strength and power outcomes, with a growing evidence cluster around sleep-loss cognition.', 212, '+8%'),
    ('mots-c', 'MOTS-c', 'Peptide'::public.compound_type, 'Early human'::public.evidence_signal, (select id from public.categories where slug = 'metabolic'), 68, 'Compelling mitochondrial biology, small human footprint', 'Research maps MOTS-c to metabolic stress response and insulin sensitivity, with human work still early and narrow.', 54, '+22%'),
    ('magnesium-glycinate', 'Magnesium glycinate', 'Supplement'::public.compound_type, 'Human data'::public.evidence_signal, (select id from public.categories where slug = 'recovery'), 82, 'Strong deficiency rationale, mixed sleep endpoints', 'Human evidence supports repletion when intake is low; sleep and stress outcomes look most useful when deficiency risk is present.', 129, '+5%'),
    ('omega-3-epa-dha', 'Omega-3 EPA/DHA', 'Supplement'::public.compound_type, 'Human data'::public.evidence_signal, (select id from public.categories where slug = 'longevity'), 86, 'Robust biomarker work, outcome effects depend on population', 'Cardiometabolic and inflammatory marker studies are mature, while hard outcomes depend heavily on baseline risk and dose.', 308, '+3%'),
    ('berberine', 'Berberine', 'Supplement'::public.compound_type, 'Human data'::public.evidence_signal, (select id from public.categories where slug = 'metabolic'), 79, 'Consistent metabolic markers, interaction-heavy profile', 'Trials often report favorable glucose and lipid markers, but medication interactions and GI tolerance make personalization important.', 146, '+11%')
) as v(slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend)
on conflict (slug) do nothing;

insert into public.compound_benefits (compound_id, benefit, sort_order)
select c.id, b.benefit, b.sort_order
from (
  values
    ('bpc-157', 'Tendon and ligament repair signals', 1),
    ('bpc-157', 'Gut barrier models', 2),
    ('bpc-157', 'Inflammation modulation', 3),
    ('creatine-monohydrate', 'Power output support', 1),
    ('creatine-monohydrate', 'Lean mass training aid', 2),
    ('creatine-monohydrate', 'Possible cognitive resilience', 3),
    ('mots-c', 'Metabolic flexibility hypothesis', 1),
    ('mots-c', 'Mitochondrial signaling', 2),
    ('mots-c', 'Exercise-mimetic pathways', 3),
    ('magnesium-glycinate', 'Sleep quality support', 1),
    ('magnesium-glycinate', 'Muscle relaxation', 2),
    ('magnesium-glycinate', 'Nervous-system cofactor', 3),
    ('omega-3-epa-dha', 'Triglyceride reduction', 1),
    ('omega-3-epa-dha', 'Inflammatory lipid mediators', 2),
    ('omega-3-epa-dha', 'Cardiovascular risk context', 3),
    ('berberine', 'Glucose marker support', 1),
    ('berberine', 'Lipid marker support', 2),
    ('berberine', 'AMPK pathway interest', 3)
) as b(slug, benefit, sort_order)
join public.compounds c on c.slug = b.slug;

insert into public.compound_cautions (compound_id, caution, sort_order)
select c.id, ca.caution, ca.sort_order
from (
  values
    ('bpc-157', 'No strong human trial base', 1),
    ('bpc-157', 'Quality varies by source', 2),
    ('creatine-monohydrate', 'Water-weight shift', 1),
    ('creatine-monohydrate', 'Use renal guidance when clinically relevant', 2),
    ('mots-c', 'Sparse safety data', 1),
    ('mots-c', 'Protocol design is experimental', 2),
    ('magnesium-glycinate', 'GI tolerance varies', 1),
    ('magnesium-glycinate', 'Medication interactions need review', 2),
    ('omega-3-epa-dha', 'Bleeding-risk context', 1),
    ('omega-3-epa-dha', 'Oxidation quality matters', 2),
    ('berberine', 'Drug interaction potential', 1),
    ('berberine', 'GI side effects common', 2)
) as ca(slug, caution, sort_order)
join public.compounds c on c.slug = ca.slug;
