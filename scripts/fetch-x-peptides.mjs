const base = 'https://x-peptides.com/wp-json/wp/v2/product';
const all = [];
let page = 1;

while (true) {
  const url = `${base}?per_page=100&page=${page}`;
  const res = await fetch(url);
  if (!res.ok) {
    console.error('Failed page', page, res.status);
    break;
  }
  const data = await res.json();
  if (!Array.isArray(data) || data.length === 0) break;

  for (const p of data) {
    all.push({
      name: p.title?.rendered ?? p.title,
      slug: p.slug,
      cats: p.product_cat ?? [],
    });
  }

  const total = Number(res.headers.get('x-wp-total') || 0);
  console.error(`page ${page}: ${data.length} (total ${all.length}/${total})`);
  if (all.length >= total) break;
  page += 1;
}

import { writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';

const outPath = fileURLToPath(new URL('./x-peptides-products.json', import.meta.url));
writeFileSync(outPath, JSON.stringify(all, null, 2), 'utf8');
console.error(`Wrote ${all.length} products to ${outPath}`);
