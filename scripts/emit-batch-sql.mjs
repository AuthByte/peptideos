import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const batch = Number(process.argv[2]);
if (!batch) {
  console.error('Usage: node emit-batch-sql.mjs <batch-number>');
  process.exit(1);
}

const sql = fs.readFileSync(
  path.join(__dirname, `profile-seed-batch-${batch}.sql`),
  'utf8',
);
process.stdout.write(sql);
