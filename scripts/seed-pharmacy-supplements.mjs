/**
 * Generates SQL migration for common pharmacy / grocery supplements.
 * Run: node scripts/seed-pharmacy-supplements.mjs > supabase/migrations/20260703120000_seed_pharmacy_supplements.sql
 */
import { writeFileSync } from 'node:fs';

const CATEGORY = 'pharmacy-grocery';

const SUPPLEMENTS = [
  // B vitamins
  { slug: 'vitamin-b1', name: 'Vitamin B1 (Thiamine)', signal: 'Human data', score: 82, category: 'vitamins-minerals', summary: 'Essential for carbohydrate metabolism and nerve function; deficiency causes beriberi and is repleted reliably with oral supplementation.', benefits: ['Energy metabolism', 'Nerve function', 'Deficiency repletion'] },
  { slug: 'vitamin-b2', name: 'Vitamin B2 (Riboflavin)', signal: 'Human data', score: 80, category: 'vitamins-minerals', summary: 'Cofactor in mitochondrial energy production; widely used in multivitamins and migraine prophylaxis protocols at higher doses.', benefits: ['Energy production', 'Migraine prophylaxis (high-dose trials)', 'Skin and eye health'] },
  { slug: 'vitamin-b3', name: 'Vitamin B3 (Niacin)', signal: 'Human data', score: 84, category: 'vitamins-minerals', summary: 'Established lipid-modifying agent at pharmacologic doses; nicotinamide forms support NAD+ pathways with a different side-effect profile.', benefits: ['Lipid markers (nicotinic acid)', 'NAD+ precursor pathways', 'Deficiency prevention (pellagra)'] },
  { slug: 'vitamin-b5', name: 'Vitamin B5 (Pantothenic acid)', signal: 'Human data', score: 76, category: 'vitamins-minerals', summary: 'Precursor to coenzyme A; deficiency is rare but supplementation is common in B-complex and skin-health formulas.', benefits: ['Coenzyme A synthesis', 'Energy metabolism', 'Skin barrier support (topical/oral formulas)'] },
  { slug: 'vitamin-b6', name: 'Vitamin B6 (Pyridoxine)', signal: 'Human data', score: 83, category: 'vitamins-minerals', summary: 'Supports amino acid metabolism and neurotransmitter synthesis; pregnancy nausea protocols and homocysteine metabolism are well studied.', benefits: ['Neurotransmitter synthesis', 'Pregnancy nausea (pyridoxine)', 'Homocysteine metabolism'] },
  { slug: 'vitamin-b12', name: 'Vitamin B12 (Cobalamin)', signal: 'Human data', score: 90, category: 'vitamins-minerals', summary: 'Critical for red blood cell formation and myelin integrity; methylcobalamin and cyanocobalamin forms replete deficiency and support vegan/aging populations.', benefits: ['Red blood cell formation', 'Neurological function', 'Deficiency repletion (vegan, PPI users)'] },
  { slug: 'biotin', name: 'Biotin (Vitamin B7)', signal: 'Human data', score: 78, category: 'vitamins-minerals', summary: 'Popular for hair, skin, and nail support; deficiency is uncommon but supplementation is widespread in beauty and prenatal products.', benefits: ['Hair, skin, nail support', 'Carboxylase cofactor', 'Deficiency repletion (rare)'] },
  { slug: 'multivitamin', name: 'Multivitamin', signal: 'Human data', score: 79, category: 'vitamins-minerals', summary: 'Broad-spectrum daily formulas fill common micronutrient gaps; outcome effects depend on baseline diet, age, and formulation quality.', benefits: ['Micronutrient gap coverage', 'Convenient daily baseline', 'Prenatal and senior formulations available'] },
  { slug: 'prenatal-vitamin', name: 'Prenatal vitamin', signal: 'Human data', score: 88, category: 'vitamins-minerals', summary: 'Standard of care in pregnancy for folate, iron, iodine, and DHA; reduces neural tube defect risk and supports maternal repletion.', benefits: ['Neural tube defect prevention (folate)', 'Pregnancy nutrient repletion', 'Iron and iodine support'] },

  // Minerals
  { slug: 'calcium-citrate', name: 'Calcium citrate', signal: 'Human data', score: 85, category: 'vitamins-minerals', summary: 'Well-absorbed calcium form often preferred without food; bone density and fracture prevention depend on dose, vitamin D status, and age.', benefits: ['Bone density support', 'Absorbable without meals', 'Often paired with D3 and K2'] },
  { slug: 'iron-bisglycinate', name: 'Iron (bisglycinate)', signal: 'Human data', score: 86, category: 'vitamins-minerals', summary: 'Gentler chelated iron form for deficiency repletion; bisglycinate often tolerated better than ferrous sulfate with comparable absorption.', benefits: ['Iron deficiency repletion', 'Better GI tolerance vs sulfate', 'Athletic and menstrual deficiency contexts'] },
  { slug: 'potassium-citrate', name: 'Potassium citrate', signal: 'Human data', score: 81, category: 'vitamins-minerals', summary: 'Electrolyte repletion and kidney stone prevention studied at pharmacologic doses; OTC supplements are dose-capped for safety.', benefits: ['Electrolyte balance', 'Blood pressure (dietary context)', 'Kidney stone prevention (Rx doses)'] },
  { slug: 'selenium', name: 'Selenium', signal: 'Human data', score: 80, category: 'vitamins-minerals', summary: 'Trace mineral for thyroid and antioxidant selenoproteins; repletion helps when intake is low but excess carries toxicity risk.', benefits: ['Thyroid function', 'Antioxidant selenoproteins', 'Deficiency repletion'] },
  { slug: 'iodine', name: 'Iodine', signal: 'Human data', score: 84, category: 'vitamins-minerals', summary: 'Essential for thyroid hormone synthesis; kelp and potassium iodide supplements address deficiency but require dose caution.', benefits: ['Thyroid hormone synthesis', 'Deficiency prevention', 'Pregnancy requirements'] },
  { slug: 'chromium-picolinate', name: 'Chromium picolinate', signal: 'Early human', score: 72, category: 'vitamins-minerals', summary: 'Insulin sensitization claims are mixed in trials; picolinate form is the most common OTC glucose-support supplement.', benefits: ['Glucose metabolism (mixed evidence)', 'Cravings and appetite (anecdotal)', 'Trace mineral repletion'] },
  { slug: 'copper', name: 'Copper', signal: 'Human data', score: 77, category: 'vitamins-minerals', summary: 'Cofactor for iron metabolism and connective tissue enzymes; usually balanced with zinc in multimineral formulas.', benefits: ['Iron metabolism cofactor', 'Connective tissue enzymes', 'Balance with zinc supplementation'] },
  { slug: 'manganese', name: 'Manganese', signal: 'Human data', score: 74, category: 'vitamins-minerals', summary: 'Trace mineral for bone and antioxidant enzymes; typically covered in multivitamins with low standalone use.', benefits: ['Bone formation cofactor', 'Antioxidant enzymes', 'Multimineral coverage'] },

  // Sleep & mood (pharmacy aisle)
  { slug: '5-htp', name: '5-HTP', signal: 'Early human', score: 70, category: CATEGORY, summary: 'Serotonin precursor sold OTC for mood and sleep; interacts with SSRIs and requires dose caution due to serotonin syndrome risk.', benefits: ['Serotonin precursor pathway', 'Sleep and mood (small trials)', 'Appetite modulation (limited data)'] },
  { slug: 'l-tryptophan', name: 'L-Tryptophan', signal: 'Human data', score: 75, category: CATEGORY, summary: 'Essential amino acid and serotonin/melatonin precursor; used for sleep support and mood, often compared to 5-HTP with slower conversion.', benefits: ['Sleep support', 'Serotonin precursor', 'Protein synthesis'] },
  { slug: 'valerian-root', name: 'Valerian root', signal: 'Human data', score: 74, category: CATEGORY, summary: 'Traditional herbal sleep aid with modest RCT support for sleep latency; often combined with melatonin or magnesium in pharmacy blends.', benefits: ['Sleep latency (modest RCT signal)', 'Anxiety adjunct (traditional use)', 'Often stacked with melatonin'] },
  { slug: 'chamomile', name: 'Chamomile extract', signal: 'Human data', score: 73, category: CATEGORY, summary: 'Apigenin-rich herbal tea and extract used for relaxation and mild sleep support; generally well tolerated in OTC forms.', benefits: ['Relaxation and sleep support', 'GI soothing (traditional)', 'Low side-effect profile'] },

  // Omegas & fats
  { slug: 'fish-oil', name: 'Fish oil', signal: 'Human data', score: 87, category: CATEGORY, summary: 'Standard OTC omega-3 source for EPA/DHA; triglyceride lowering and anti-inflammatory endpoints are well established at adequate doses.', benefits: ['EPA/DHA delivery', 'Triglyceride reduction', 'Anti-inflammatory markers'] },
  { slug: 'flaxseed-oil', name: 'Flaxseed oil', signal: 'Human data', score: 76, category: CATEGORY, summary: 'Plant-based ALA omega-3 source; conversion to EPA/DHA is limited but useful for vegetarian lipid support.', benefits: ['Plant-based ALA omega-3', 'Vegetarian lipid support', 'Lignan content (whole seed)'] },
  { slug: 'evening-primrose-oil', name: 'Evening primrose oil', signal: 'Early human', score: 68, category: CATEGORY, summary: 'GLA-rich oil marketed for skin, PMS, and hormonal balance; evidence is mixed across endpoints.', benefits: ['GLA (gamma-linolenic acid)', 'PMS symptoms (mixed trials)', 'Eczema (historical interest)'] },

  // Digestive aisle
  { slug: 'probiotic-blend', name: 'Probiotic blend', signal: 'Human data', score: 80, category: CATEGORY, summary: 'Multi-strain live cultures for gut microbiome support; strain-specific evidence varies for IBS, antibiotic recovery, and immunity.', benefits: ['Gut microbiome support', 'Antibiotic-associated diarrhea (select strains)', 'IBS symptom modulation (strain-specific)'] },
  { slug: 'lactobacillus-acidophilus', name: 'Lactobacillus acidophilus', signal: 'Human data', score: 78, category: CATEGORY, summary: 'Classic probiotic strain in yogurt cultures and capsules; studied for lactose digestion and vaginal/gut microbiome balance.', benefits: ['Lactose digestion support', 'Gut flora balance', 'Vaginal microbiome (specific products)'] },
  { slug: 'saccharomyces-boulardii', name: "Saccharomyces boulardii", signal: 'Human data', score: 82, category: CATEGORY, summary: 'Beneficial yeast probiotic with strong evidence for antibiotic-associated and travelers diarrhea prevention.', benefits: ['Antibiotic-associated diarrhea', 'Travelers diarrhea prevention', 'C. diff adjunct (clinical context)'] },
  { slug: 'psyllium-husk', name: 'Psyllium husk', signal: 'Human data', score: 86, category: CATEGORY, summary: 'Soluble fiber bulk laxative and lipid-lowering agent; one of the best-evidence OTC digestive supplements for regularity and LDL.', benefits: ['Regularity / constipation relief', 'LDL cholesterol reduction', 'Blood sugar blunting with meals'] },
  { slug: 'digestive-enzymes', name: 'Digestive enzymes', signal: 'Early human', score: 72, category: CATEGORY, summary: 'OTC blends of protease, lipase, and amylase for bloating and meal digestion; pancreatic insufficiency requires medical-grade Rx enzymes.', benefits: ['Post-meal bloating relief', 'Lactase and gluten-adjunct products', 'Pancreatic support (OTC mild use)'] },
  { slug: 'apple-cider-vinegar', name: 'Apple cider vinegar', signal: 'Early human', score: 70, category: CATEGORY, summary: 'Pantry staple marketed for glucose, weight, and digestion; small trials show modest post-meal glucose blunting at standard doses.', benefits: ['Post-meal glucose blunting (small trials)', 'Appetite (anecdotal)', 'Pantry-available ACV gummies and capsules'] },

  // Joint & beauty aisle
  { slug: 'collagen-peptides', name: 'Collagen peptides', signal: 'Human data', score: 79, category: CATEGORY, summary: 'Hydrolyzed collagen for skin elasticity and joint comfort; type I/III peptides show modest RCT signals in aging and active populations.', benefits: ['Skin elasticity (modest RCTs)', 'Joint comfort in active adults', 'Hair and nail (marketing; limited data)'] },
  { slug: 'glucosamine-chondroitin', name: 'Glucosamine & chondroitin', signal: 'Human data', score: 77, category: CATEGORY, summary: 'Classic joint supplement pair; OA trials show mixed but meaningful benefit in moderate-to-severe knee OA subsets.', benefits: ['Knee OA symptom relief (subset)', 'Cartilage component supply', 'Long-term tolerability'] },
  { slug: 'msm', name: 'MSM (Methylsulfonylmethane)', signal: 'Early human', score: 71, category: CATEGORY, summary: 'Sulfur donor supplement for joint pain and exercise recovery; often stacked with glucosamine in pharmacy joint formulas.', benefits: ['Joint pain (small trials)', 'Exercise recovery (limited)', 'Often combined with glucosamine'] },

  // Herbal pharmacy staples
  { slug: 'turmeric-curcumin', name: 'Turmeric / Curcumin', signal: 'Human data', score: 81, category: CATEGORY, summary: 'Curcuminoids with anti-inflammatory and antioxidant activity; bioavailability improves dramatically with piperine or liposomal forms.', benefits: ['Anti-inflammatory markers', 'Joint comfort', 'Bioenhanced formulas (piperine, liposomal)'] },
  { slug: 'ginger-root', name: 'Ginger root extract', signal: 'Human data', score: 80, category: CATEGORY, summary: 'OTC nausea remedy with strong evidence for pregnancy nausea and motion sickness; anti-inflammatory uses are also studied.', benefits: ['Nausea and motion sickness', 'Pregnancy nausea (studied)', 'Anti-inflammatory (moderate evidence)'] },
  { slug: 'echinacea', name: 'Echinacea', signal: 'Human data', score: 72, category: CATEGORY, summary: 'Cold-season herbal staple; meta-analyses show modest reduction in cold incidence and duration with consistent use at onset.', benefits: ['Cold duration reduction (modest)', 'Immune support (traditional)', 'Seasonal pharmacy staple'] },
  { slug: 'elderberry', name: 'Elderberry extract', signal: 'Early human', score: 73, category: CATEGORY, summary: 'Sambucus extracts popular for flu-season immune support; small trials suggest shorter illness duration when started early.', benefits: ['Flu-season immune support', 'Illness duration (small trials)', 'Syrup and gummy OTC forms'] },
  { slug: 'milk-thistle', name: 'Milk thistle (Silymarin)', signal: 'Human data', score: 76, category: CATEGORY, summary: 'Hepatoprotective herbal standard for liver support; silymarin studied in fatty liver and toxin-exposure contexts.', benefits: ['Liver support (silymarin)', 'NAFLD adjunct (mixed trials)', 'Antioxidant hepatoprotection'] },
  { slug: 'saw-palmetto', name: 'Saw palmetto', signal: 'Human data', score: 75, category: CATEGORY, summary: 'Most common OTC botanical for benign prostatic hyperplasia symptoms; LUTS improvement is modest and formulation-dependent.', benefits: ['BPH urinary symptoms (modest)', '5-alpha-reductase pathway (in vitro)', 'Men\'s health aisle staple'] },
  { slug: 'cranberry-extract', name: 'Cranberry extract', signal: 'Human data', score: 79, category: CATEGORY, summary: 'Proanthocyanidins reduce UTI adhesion in vitro; recurrent UTI prevention trials support daily extract or juice at adequate doses.', benefits: ['Recurrent UTI prevention', 'Urinary tract health', 'PAC-standardized extracts'] },
  { slug: 'd-mannose', name: 'D-Mannose', signal: 'Early human', score: 74, category: CATEGORY, summary: 'Simple sugar that inhibits E. coli adhesion in the urinary tract; popular OTC UTI prevention adjunct alongside cranberry.', benefits: ['UTI prevention (E. coli adhesion)', 'Often paired with cranberry', 'Well-tolerated simple sugar'] },
  { slug: 'st-johns-wort', name: "St. John's wort", signal: 'Human data', score: 78, category: CATEGORY, summary: 'OTC herbal antidepressant with RCT support for mild-moderate depression; major CYP450 and SSRI interaction warnings apply.', benefits: ['Mild-moderate depression (RCTs)', 'OTC mood support', 'Significant drug interaction profile'] },
  { slug: 'rhodiola-rosea', name: 'Rhodiola rosea', signal: 'Early human', score: 73, category: CATEGORY, summary: 'Adaptogen for fatigue and stress resilience; small trials report reduced burnout and improved mental performance under stress.', benefits: ['Stress and fatigue resilience', 'Adaptogen (salidroside/rosavin)', 'Focus under stress (small trials)'] },
  { slug: 'ginseng', name: 'Ginseng (Panax)', signal: 'Human data', score: 76, category: CATEGORY, summary: 'Panax ginseng is a pharmacy energy and cognition staple; trials show modest effects on fatigue, glucose, and cognitive function.', benefits: ['Energy and fatigue (modest RCTs)', 'Cognitive function (small trials)', 'Glucose metabolism interest'] },

  // Misc pharmacy staples
  { slug: 'quercetin', name: 'Quercetin', signal: 'Early human', score: 74, category: CATEGORY, summary: 'Flavonoid antioxidant popular for allergy, immune, and senolytic stacks; bioavailability improves with phytosome or lipid forms.', benefits: ['Allergy and histamine modulation', 'Antioxidant flavonoid', 'Immune season stacking'] },
  { slug: 'electrolyte-powder', name: 'Electrolyte powder', signal: 'Human data', score: 83, category: CATEGORY, summary: 'Sodium, potassium, and magnesium blends for hydration, exercise, and illness recovery; pharmacy and sports aisles carry many formulations.', benefits: ['Hydration and repletion', 'Exercise and heat recovery', 'Illness-related fluid support'] },
  { slug: 'caffeine-tablet', name: 'Caffeine (tablet)', signal: 'Human data', score: 85, category: CATEGORY, summary: 'Standard OTC alertness aid at 100–200 mg doses; ergogenic and cognitive effects are among the best-documented supplement endpoints.', benefits: ['Alertness and focus', 'Ergogenic performance', 'Headache adjunct (limited context)'] },
  { slug: 'fiber-gummies', name: 'Fiber gummies', signal: 'Human data', score: 78, category: CATEGORY, summary: 'Inulin or chicory fiber in gummy form for daily regularity; lower dose than psyllium but widely available in grocery stores.', benefits: ['Daily fiber intake', 'Regularity support', 'Grocery-accessible format'] },
  { slug: 'vitamin-c-zinc-lozenge', name: 'Vitamin C + zinc lozenge', signal: 'Human data', score: 77, category: CATEGORY, summary: 'Cold-season pharmacy combo; zinc lozenges at onset may shorten cold duration while vitamin C effects are modest in meta-analyses.', benefits: ['Cold-season immune combo', 'Zinc lozenge timing at onset', 'Pharmacy checkout staple'] },
];

function sqlEscape(v) {
  return String(v).replace(/'/g, "''");
}

const lines = [];
lines.push('-- Common pharmacy and grocery supplements');
lines.push("insert into public.categories (slug, name, sort_order) values");
lines.push("  ('pharmacy-grocery', 'Pharmacy & Grocery', 7)");
lines.push('on conflict (slug) do nothing;');
lines.push('');

lines.push('insert into public.compounds (');
lines.push('  slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend');
lines.push(')');
lines.push('select * from (');
lines.push('  values');

const compoundRows = SUPPLEMENTS.map((s, i) => {
  const confidence =
    s.signal === 'Human data'
      ? 'Established human literature'
      : s.signal === 'Early human'
        ? 'Emerging human or mixed evidence'
        : 'Mostly preclinical or mechanistic';
  const trend = `+${4 + (i % 8)}%`;
  const comma = i === SUPPLEMENTS.length - 1 ? '' : ',';
  return `    ('${sqlEscape(s.slug)}', '${sqlEscape(s.name)}', 'Supplement'::public.compound_type, '${s.signal}'::public.evidence_signal, (select id from public.categories where slug = '${s.category}'), ${s.score}, '${sqlEscape(confidence)}', '${sqlEscape(s.summary)}', 0, '${trend}')${comma}`;
});
lines.push(...compoundRows);
lines.push(') as v(slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend)');
lines.push('on conflict (slug) do nothing;');
lines.push('');

lines.push('insert into public.compound_benefits (compound_id, benefit, sort_order)');
lines.push('select c.id, b.benefit, b.sort_order');
lines.push('from (');
lines.push('  values');

const benefitRows = [];
for (const s of SUPPLEMENTS) {
  s.benefits.forEach((benefit, idx) => {
    benefitRows.push(`    ('${sqlEscape(s.slug)}', '${sqlEscape(benefit)}', ${idx + 1})`);
  });
}
lines.push(benefitRows.join(',\n'));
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
const cautionRows = SUPPLEMENTS.flatMap((s) => [
  `    ('${sqlEscape(s.slug)}', 'Formulation and dose matter', 1)`,
  `    ('${sqlEscape(s.slug)}', 'Review interactions with medications', 2)`,
]);
lines.push(cautionRows.join(',\n'));
lines.push(') as ca(slug, caution, sort_order)');
lines.push('join public.compounds c on c.slug = ca.slug');
lines.push('where not exists (');
lines.push('  select 1 from public.compound_cautions cc where cc.compound_id = c.id and cc.sort_order = ca.sort_order');
lines.push(');');

const outPath = new URL('../supabase/migrations/20260703120000_seed_pharmacy_supplements.sql', import.meta.url);
writeFileSync(outPath, `${lines.join('\n')}\n`);
console.log(`Wrote ${SUPPLEMENTS.length} supplements → ${outPath.pathname}`);
