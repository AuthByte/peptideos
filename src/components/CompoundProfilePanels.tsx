import type { Compound } from '../lib/compounds'

type ProfileSectionProps = {
  title: string
  children: React.ReactNode
}

function ProfileSection({ title, children }: ProfileSectionProps) {
  return (
    <section className="rounded-2xl border border-white/10 bg-black/25 p-4">
      <h4 className="font-mono text-[11px] uppercase tracking-[0.28em] text-stone-400">{title}</h4>
      <div className="mt-3">{children}</div>
    </section>
  )
}

function BulletList({ items, tone = 'emerald' }: { items: string[]; tone?: 'emerald' | 'amber' }) {
  const dot = tone === 'emerald' ? 'bg-emerald-400/80' : 'bg-amber-300/80'
  return (
    <ul className="space-y-2.5">
      {items.map((item) => (
        <li key={item} className="flex gap-2.5 text-sm leading-6 text-stone-300">
          <span className={`mt-2 size-1.5 shrink-0 rounded-sm ${dot}`} />
          <span>{item}</span>
        </li>
      ))}
    </ul>
  )
}

function InfoRow({ label, value }: { label: string; value: string }) {
  return (
    <div className="grid gap-1 border-b border-white/5 pb-3 last:border-0 last:pb-0">
      <p className="font-mono text-[10px] uppercase tracking-[0.22em] text-stone-500">{label}</p>
      <p className="text-sm leading-6 text-stone-200">{value}</p>
    </div>
  )
}

export function CompoundProfilePanels({ compound }: { compound: Compound }) {
  const routes = compound.administrationRoutes.length > 0 ? compound.administrationRoutes : ['Unknown']

  return (
    <div className="mt-5 space-y-3 border-t border-white/10 pt-5">
      <ProfileSection title="Key information">
        <div className="space-y-3">
          <InfoRow label="Half-life" value={compound.halfLife ?? 'Not established'} />
          <InfoRow label="Typical dose range" value={compound.typicalDoseRange ?? 'Research context only'} />
          <InfoRow label="Storage" value={compound.storage ?? 'Follow manufacturer guidance'} />
          <div className="grid gap-1 pt-1">
            <p className="font-mono text-[10px] uppercase tracking-[0.22em] text-stone-500">
              Administration routes
            </p>
            <div className="flex flex-wrap gap-2">
              {routes.map((route) => (
                <span
                  key={route}
                  className="rounded-full border border-emerald-300/25 bg-emerald-300/10 px-3 py-1 text-xs text-emerald-100"
                >
                  {route}
                </span>
              ))}
            </div>
          </div>
        </div>
      </ProfileSection>

      {compound.commonStacks.length > 0 ? (
        <ProfileSection title="Common stacks">
          <div className="flex flex-wrap gap-2">
            {compound.commonStacks.map((stack) => (
              <span
                key={stack.slug}
                className="rounded-full border border-emerald-300/30 bg-emerald-300/10 px-3 py-1.5 text-sm text-emerald-100"
              >
                {stack.name}
              </span>
            ))}
          </div>
          <p className="mt-3 text-xs leading-5 text-stone-500">
            Inferred from category peers and community patterns — not medical advice.
          </p>
        </ProfileSection>
      ) : null}

      {compound.researchFindings.length > 0 ? (
        <ProfileSection title="Key research findings">
          <BulletList items={compound.researchFindings} />
        </ProfileSection>
      ) : null}

      {compound.reportedEffects.length > 0 ? (
        <ProfileSection title="Reported side effects">
          <BulletList items={compound.reportedEffects} tone="amber" />
        </ProfileSection>
      ) : null}

      <ProfileSection title="Community reports">
        {compound.communityReports.length > 0 ? (
          <ul className="space-y-3">
            {compound.communityReports.map((report) => (
              <li key={report.id} className="rounded-xl border border-white/8 bg-white/[0.03] p-3">
                <div className="flex flex-wrap items-center gap-2 text-xs text-stone-500">
                  <span className="rounded-full border border-white/10 px-2 py-0.5 uppercase tracking-[0.16em]">
                    {report.sourceType}
                  </span>
                  <span>{report.sourceLabel}</span>
                  {report.authorHandle ? <span>· {report.authorHandle}</span> : null}
                </div>
                {report.title ? (
                  <p className="mt-2 text-sm font-medium text-stone-200">{report.title}</p>
                ) : null}
                <p className="mt-2 text-sm leading-6 text-stone-400">{report.excerpt}</p>
                <a
                  href={report.url}
                  target="_blank"
                  rel="noreferrer"
                  className="mt-2 inline-block text-xs text-emerald-200/90 underline-offset-2 hover:underline"
                >
                  Read source
                </a>
              </li>
            ))}
          </ul>
        ) : (
          <p className="text-sm leading-6 text-stone-500">
            No Reddit or forum reports synced yet. Use &ldquo;Sync community reports&rdquo; to pull
            first-hand anecdotes from biohacking subreddits.
          </p>
        )}
      </ProfileSection>
    </div>
  )
}
