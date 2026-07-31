create type public.community_source_type as enum ('reddit', 'twitter', 'forum');

create table public.compound_profiles (
  compound_id uuid primary key references public.compounds(id) on delete cascade,
  half_life text,
  typical_dose_range text,
  storage text,
  administration_routes text[] not null default '{}'::text[]
);

create table public.compound_research_findings (
  id uuid primary key default gen_random_uuid(),
  compound_id uuid not null references public.compounds(id) on delete cascade,
  finding text not null,
  sort_order smallint not null default 0
);

create index compound_research_findings_compound_id_idx on public.compound_research_findings(compound_id);

create table public.compound_reported_effects (
  id uuid primary key default gen_random_uuid(),
  compound_id uuid not null references public.compounds(id) on delete cascade,
  effect text not null,
  sort_order smallint not null default 0
);

create index compound_reported_effects_compound_id_idx on public.compound_reported_effects(compound_id);

create table public.compound_stacks (
  compound_id uuid not null references public.compounds(id) on delete cascade,
  stacked_compound_id uuid not null references public.compounds(id) on delete cascade,
  sort_order smallint not null default 0,
  primary key (compound_id, stacked_compound_id),
  check (compound_id <> stacked_compound_id)
);

create index compound_stacks_compound_id_idx on public.compound_stacks(compound_id);

create table public.compound_community_reports (
  id uuid primary key default gen_random_uuid(),
  compound_id uuid not null references public.compounds(id) on delete cascade,
  source_type public.community_source_type not null,
  source_label text not null,
  author_handle text,
  title text,
  excerpt text not null,
  url text not null,
  posted_at timestamptz,
  collected_at timestamptz not null default now(),
  unique (compound_id, url)
);

create index compound_community_reports_compound_id_idx on public.compound_community_reports(compound_id);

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
  ) as cautions,
  p.half_life,
  p.typical_dose_range,
  p.storage,
  coalesce(p.administration_routes, '{}'::text[]) as administration_routes,
  coalesce(
    (
      select jsonb_agg(
        jsonb_build_object('slug', sc.slug, 'name', sc.name)
        order by cs.sort_order
      )
      from public.compound_stacks cs
      join public.compounds sc on sc.id = cs.stacked_compound_id
      where cs.compound_id = c.id
    ),
    '[]'::jsonb
  ) as common_stacks,
  coalesce(
    (
      select jsonb_agg(rf.finding order by rf.sort_order)
      from public.compound_research_findings rf
      where rf.compound_id = c.id
    ),
    '[]'::jsonb
  ) as research_findings,
  coalesce(
    (
      select jsonb_agg(re.effect order by re.sort_order)
      from public.compound_reported_effects re
      where re.compound_id = c.id
    ),
    '[]'::jsonb
  ) as reported_effects,
  coalesce(
    (
      select jsonb_agg(
        jsonb_build_object(
          'id', cr.id,
          'source_type', cr.source_type,
          'source_label', cr.source_label,
          'author_handle', cr.author_handle,
          'title', cr.title,
          'excerpt', cr.excerpt,
          'url', cr.url,
          'posted_at', cr.posted_at
        )
        order by cr.posted_at desc nulls last, cr.collected_at desc
      )
      from (
        select *
        from public.compound_community_reports
        where compound_id = c.id
        order by posted_at desc nulls last, collected_at desc
        limit 6
      ) cr
    ),
    '[]'::jsonb
  ) as community_reports
from public.compounds c
join public.categories cat on cat.id = c.category_id
left join public.compound_profiles p on p.compound_id = c.id;

alter table public.compound_profiles enable row level security;
alter table public.compound_research_findings enable row level security;
alter table public.compound_reported_effects enable row level security;
alter table public.compound_stacks enable row level security;
alter table public.compound_community_reports enable row level security;

create policy "Public read compound profiles"
  on public.compound_profiles for select to anon, authenticated using (true);

create policy "Public read compound research findings"
  on public.compound_research_findings for select to anon, authenticated using (true);

create policy "Public read compound reported effects"
  on public.compound_reported_effects for select to anon, authenticated using (true);

create policy "Public read compound stacks"
  on public.compound_stacks for select to anon, authenticated using (true);

create policy "Public read compound community reports"
  on public.compound_community_reports for select to anon, authenticated using (true);
