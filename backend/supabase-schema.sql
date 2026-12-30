-- Growth OS central account data contract (Supabase / PostgreSQL)
-- Apply in a new Supabase project after enabling Supabase Auth.
create extension if not exists pgcrypto;

create table if not exists public.growth_accounts (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  company_name text not null,
  normalized_name text generated always as (lower(regexp_replace(trim(company_name), '[^a-zA-Z0-9]+', ' ', 'g'))) stored,
  domain text,
  industry text,
  geography text,
  fit_score integer not null default 0 check (fit_score between 0 and 100),
  buying_signal text,
  qualification_status text not null default 'Research',
  research_notes text,
  evidence_urls jsonb not null default '[]'::jsonb,
  source text,
  pipeline_stage text not null default 'Discovered',
  priority text not null default 'Medium',
  account_owner text,
  opportunity_value numeric(14,2) not null default 0 check (opportunity_value >= 0),
  next_action text,
  due_date date,
  expected_close_date date,
  lost_reason text,
  lifecycle_status text not null default 'Prospect',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  version integer not null default 1
);

create unique index if not exists growth_accounts_owner_name_uq
  on public.growth_accounts(owner_id, normalized_name);
create unique index if not exists growth_accounts_owner_domain_uq
  on public.growth_accounts(owner_id, lower(trim(domain)))
  where domain is not null and trim(domain) <> '';
create index if not exists growth_accounts_owner_stage_idx
  on public.growth_accounts(owner_id, pipeline_stage);
create index if not exists growth_accounts_owner_updated_idx
  on public.growth_accounts(owner_id, updated_at desc);

create table if not exists public.growth_account_activities (
  id uuid primary key default gen_random_uuid(),
  account_id uuid not null references public.growth_accounts(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  activity_type text not null,
  detail text not null,
  created_at timestamptz not null default now()
);
create index if not exists growth_account_activities_account_time_idx
  on public.growth_account_activities(account_id, created_at desc);

alter table public.growth_accounts enable row level security;
alter table public.growth_account_activities enable row level security;

drop policy if exists "Users can read own growth accounts" on public.growth_accounts;
create policy "Users can read own growth accounts" on public.growth_accounts
  for select to authenticated using (auth.uid() = owner_id);
drop policy if exists "Users can insert own growth accounts" on public.growth_accounts;
create policy "Users can insert own growth accounts" on public.growth_accounts
  for insert to authenticated with check (auth.uid() = owner_id);
drop policy if exists "Users can update own growth accounts" on public.growth_accounts;
create policy "Users can update own growth accounts" on public.growth_accounts
  for update to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
drop policy if exists "Users can delete own growth accounts" on public.growth_accounts;
create policy "Users can delete own growth accounts" on public.growth_accounts
  for delete to authenticated using (auth.uid() = owner_id);

drop policy if exists "Users can read own account activities" on public.growth_account_activities;
create policy "Users can read own account activities" on public.growth_account_activities
  for select to authenticated using (auth.uid() = owner_id);
drop policy if exists "Users can insert own account activities" on public.growth_account_activities;
create policy "Users can insert own account activities" on public.growth_account_activities
  for insert to authenticated with check (
    auth.uid() = owner_id and exists (
      select 1 from public.growth_accounts a
      where a.id = account_id and a.owner_id = auth.uid()
    )
  );
drop policy if exists "Users can delete own account activities" on public.growth_account_activities;
create policy "Users can delete own account activities" on public.growth_account_activities
  for delete to authenticated using (auth.uid() = owner_id);

-- Never expose a service_role key in the browser. Use Supabase Auth + anon/publishable key
-- and the row-level security policies above for client access.
