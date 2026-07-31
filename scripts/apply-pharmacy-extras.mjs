import { readFileSync, writeFileSync } from 'node:fs';

const slugs = [
  'vitamin-b1', 'vitamin-b2', 'vitamin-b3', 'vitamin-b5', 'vitamin-b6', 'vitamin-b12',
  'biotin', 'multivitamin', 'prenatal-vitamin', 'calcium-citrate', 'iron-bisglycinate',
  'potassium-citrate', 'selenium', 'iodine', 'chromium-picolinate', 'copper', 'manganese',
  '5-htp', 'l-tryptophan', 'valerian-root', 'chamomile', 'fish-oil', 'flaxseed-oil',
  'evening-primrose-oil', 'probiotic-blend', 'lactobacillus-acidophilus',
  'saccharomyces-boulardii', 'psyllium-husk', 'digestive-enzymes', 'apple-cider-vinegar',
  'collagen-peptides', 'glucosamine-chondroitin', 'msm', 'turmeric-curcumin', 'ginger-root',
  'echinacea', 'elderberry', 'milk-thistle', 'saw-palmetto', 'cranberry-extract', 'd-mannose',
  'st-johns-wort', 'rhodiola-rosea', 'ginseng', 'quercetin', 'electrolyte-powder',
  'caffeine-tablet', 'fiber-gummies', 'vitamin-c-zinc-lozenge',
];

const inList = slugs.map((s) => `'${s}'`).join(', ');

const profilesSql = `
insert into public.compound_profiles (compound_id, half_life, typical_dose_range, storage, administration_routes)
select c.id, 'N/A — nutritional supplement; depends on formulation', 'Typical OTC range — verify product label', 'Cool, dry place; follow manufacturer guidance', ARRAY['Oral']::text[]
from public.compounds c
where c.slug in (${inList})
and not exists (select 1 from public.compound_profiles cp where cp.compound_id = c.id);

insert into public.compound_research_findings (compound_id, finding, sort_order)
select c.id, c.summary, 1
from public.compounds c
where c.slug in (${inList})
and not exists (select 1 from public.compound_research_findings rf where rf.compound_id = c.id and rf.sort_order = 1);

insert into public.compound_reported_effects (compound_id, effect, sort_order)
select c.id, v.effect, v.sort_order
from public.compounds c
cross join (values
  ('Formulation and dose affect tolerability', 1),
  ('Review interactions with medications', 2)
) as v(effect, sort_order)
where c.slug in (${inList})
and not exists (
  select 1 from public.compound_reported_effects re
  where re.compound_id = c.id and re.sort_order = v.sort_order
);
`;

writeFileSync('pharmacy-profiles.sql', profilesSql.trim());

const benefits = readFileSync('pharmacy-benefits.sql', 'utf8');
const cautions = readFileSync('pharmacy-cautions.sql', 'utf8');

writeFileSync(
  'pharmacy-extras-combined.sql',
  `${benefits}\n\n${cautions}\n\n${profilesSql.trim()}\n`,
);

console.log(JSON.stringify({
  benefits: benefits.length,
  cautions: cautions.length,
  profiles: profilesSql.length,
  combined: benefits.length + cautions.length + profilesSql.length,
}));
