alter table public.papers add column if not exists content_markdown text;

create index if not exists papers_pubmed_id_idx on public.papers(pubmed_id);
create index if not exists compound_papers_compound_id_idx on public.compound_papers(compound_id);

create table if not exists public.ingestion_runs (
  id uuid primary key default gen_random_uuid(),
  compound_id uuid references public.compounds(id) on delete set null,
  status text not null default 'running' check (status in ('running', 'complete', 'failed')),
  papers_found integer not null default 0,
  papers_digested integer not null default 0,
  error_message text,
  created_at timestamptz not null default now(),
  finished_at timestamptz
);

alter table public.ingestion_runs enable row level security;

create policy "Public read ingestion runs"
  on public.ingestion_runs for select
  to anon, authenticated
  using (true);
