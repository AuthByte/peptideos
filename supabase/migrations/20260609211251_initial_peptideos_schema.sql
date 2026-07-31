create extension if not exists pgcrypto;

create type public.compound_type as enum ('Peptide', 'Supplement');
create type public.evidence_signal as enum ('Human data', 'Early human', 'Preclinical');
create type public.paper_analysis_status as enum ('pending', 'analyzing', 'complete', 'failed');

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  sort_order smallint not null default 0,
  created_at timestamptz not null default now()
);

create table public.compounds (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  compound_type public.compound_type not null,
  evidence_signal public.evidence_signal not null,
  category_id uuid not null references public.categories(id) on delete restrict,
  score smallint not null check (score between 0 and 100),
  confidence text not null,
  summary text not null,
  papers_count integer not null default 0 check (papers_count >= 0),
  trend text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index compounds_category_id_idx on public.compounds(category_id);
create index compounds_compound_type_idx on public.compounds(compound_type);
create index compounds_evidence_signal_idx on public.compounds(evidence_signal);
create index compounds_score_idx on public.compounds(score desc);

create table public.compound_benefits (
  id uuid primary key default gen_random_uuid(),
  compound_id uuid not null references public.compounds(id) on delete cascade,
  benefit text not null,
  sort_order smallint not null default 0
);

create index compound_benefits_compound_id_idx on public.compound_benefits(compound_id);

create table public.compound_cautions (
  id uuid primary key default gen_random_uuid(),
  compound_id uuid not null references public.compounds(id) on delete cascade,
  caution text not null,
  sort_order smallint not null default 0
);

create index compound_cautions_compound_id_idx on public.compound_cautions(compound_id);

create table public.papers (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  doi text unique,
  pubmed_id text unique,
  abstract text,
  published_at date,
  source text,
  url text,
  created_at timestamptz not null default now()
);

create table public.compound_papers (
  compound_id uuid not null references public.compounds(id) on delete cascade,
  paper_id uuid not null references public.papers(id) on delete cascade,
  relevance_score smallint check (relevance_score between 0 and 100),
  primary key (compound_id, paper_id)
);

create table public.paper_analyses (
  id uuid primary key default gen_random_uuid(),
  paper_id uuid not null unique references public.papers(id) on delete cascade,
  status public.paper_analysis_status not null default 'pending',
  ai_summary text,
  endpoints jsonb not null default '[]'::jsonb,
  quality_score smallint check (quality_score between 0 and 100),
  adverse_events jsonb not null default '[]'::jsonb,
  analyzed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create or replace view public.compound_atlas
with (security_invoker = true) as
select
  c.id,
  c.slug,
  c.name,
  c.compound_type,
  c.evidence_signal,
  cat.slug as category_slug,
  cat.name as category,
  c.score,
  c.confidence,
  c.summary,
  c.papers_count,
  c.trend,
  coalesce(
    (
      select jsonb_agg(b.benefit order by b.sort_order)
      from public.compound_benefits b
      where b.compound_id = c.id
    ),
    '[]'::jsonb
  ) as benefits,
  coalesce(
    (
      select jsonb_agg(ca.caution order by ca.sort_order)
      from public.compound_cautions ca
      where ca.compound_id = c.id
    ),
    '[]'::jsonb
  ) as cautions
from public.compounds c
join public.categories cat on cat.id = c.category_id;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger compounds_set_updated_at
before update on public.compounds
for each row execute function public.set_updated_at();

create trigger paper_analyses_set_updated_at
before update on public.paper_analyses
for each row execute function public.set_updated_at();

alter table public.categories enable row level security;
alter table public.compounds enable row level security;
alter table public.compound_benefits enable row level security;
alter table public.compound_cautions enable row level security;
alter table public.papers enable row level security;
alter table public.compound_papers enable row level security;
alter table public.paper_analyses enable row level security;

create policy "Public read categories"
  on public.categories for select
  to anon, authenticated
  using (true);

create policy "Public read compounds"
  on public.compounds for select
  to anon, authenticated
  using (true);

create policy "Public read compound benefits"
  on public.compound_benefits for select
  to anon, authenticated
  using (true);

create policy "Public read compound cautions"
  on public.compound_cautions for select
  to anon, authenticated
  using (true);

create policy "Public read papers"
  on public.papers for select
  to anon, authenticated
  using (true);

create policy "Public read compound papers"
  on public.compound_papers for select
  to anon, authenticated
  using (true);

create policy "Public read paper analyses"
  on public.paper_analyses for select
  to anon, authenticated
  using (true);

grant select on public.compound_atlas to anon, authenticated;
