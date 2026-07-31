import { readFileSync, writeFileSync } from 'node:fs';

const sql = readFileSync(
  new URL('../supabase/migrations/20260609230000_seed_x_peptides_catalog.sql', import.meta.url),
  'utf8',
);

const compoundsMatch = sql.match(
  /insert into public\.compounds[\s\S]*?on conflict \(slug\) do nothing;/i,
);
if (!compoundsMatch) throw new Error('compounds insert not found');

const lines = compoundsMatch[0].split('\n');
const rowLines = lines.filter((line) => /^\s+\('/.test(line));
const header = `insert into public.compounds (
  slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend
)
select * from (
  values
`;
const footer = `
) as v(slug, name, compound_type, evidence_signal, category_id, score, confidence, summary, papers_count, trend)
on conflict (slug) do nothing;`;

const batchSize = 30;
for (let i = 0; i < rowLines.length; i += batchSize) {
  const rawSlice = rowLines.slice(i, i + batchSize);
  const slice = rawSlice.map((line, idx) => {
    const trimmed = line.trimEnd();
    if (idx < rawSlice.length - 1 && !trimmed.endsWith(',')) return `${trimmed},`;
    if (idx === rawSlice.length - 1 && trimmed.endsWith(',')) return trimmed.slice(0, -1);
    return trimmed;
  });
  const batchSql = `${header}${slice.map((line) => `    ${line.trim()}`).join('\n')}${footer}`;
  const batchNum = Math.floor(i / batchSize) + 1;
  writeFileSync(new URL(`./compound-batch-${batchNum}.sql`, import.meta.url), batchSql, 'utf8');
  console.error(`batch ${batchNum}: ${slice.length} rows, ${batchSql.length} bytes`);
}

const benefitsMatch = sql.match(/insert into public\.compound_benefits[\s\S]*?where not exists[\s\S]*?\);/i);
const cautionsMatch = sql.match(/insert into public\.compound_cautions[\s\S]*?where not exists[\s\S]*?\);/i);
if (benefitsMatch) writeFileSync(new URL('./compound-benefits.sql', import.meta.url), benefitsMatch[0], 'utf8');
if (cautionsMatch) writeFileSync(new URL('./compound-cautions.sql', import.meta.url), cautionsMatch[0], 'utf8');

console.log(JSON.stringify({ compoundBatches: Math.ceil(rowLines.length / batchSize), totalRows: rowLines.length }));
