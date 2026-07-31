import { readFileSync, writeFileSync } from 'node:fs';

const sql = readFileSync(
  new URL('../supabase/migrations/20260625000100_seed_compound_profiles.sql', import.meta.url),
  'utf8',
);

const chunks = sql.split(/\n(?=insert into public\.compound_profiles)/i).filter(Boolean);
const header = chunks[0].startsWith('insert') ? '' : chunks.shift();

for (let i = 0; i < chunks.length; i += 25) {
  const slice = chunks.slice(i, i + 25).join('\n');
  const batch = `${header ?? ''}${slice}`.trim();
  writeFileSync(new URL(`./profile-seed-batch-${Math.floor(i / 25) + 1}.sql`, import.meta.url), batch);
  console.error(`batch ${Math.floor(i / 25) + 1}: ${batch.length} bytes`);
}

console.log(JSON.stringify({ batches: Math.ceil(chunks.length / 25), compounds: chunks.length }));
