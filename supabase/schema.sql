-- Run this in Supabase SQL Editor. RLS ensures each user can access only their applications.
create type public.application_status as enum ('Saved','Applied','Interview','Offer','Rejected');
create table public.applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  company text not null check (char_length(company) between 1 and 120),
  role text not null check (char_length(role) between 1 and 160),
  status public.application_status not null default 'Saved',
  location text,
  job_url text,
  applied_at date,
  next_action_at date,
  salary_min integer,
  salary_max integer,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.applications enable row level security;
create policy "Users manage their own applications" on public.applications for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
create index applications_user_status_idx on public.applications(user_id,status);
create or replace function public.set_updated_at() returns trigger language plpgsql as $$ begin new.updated_at=now(); return new; end; $$;
create trigger applications_updated_at before update on public.applications for each row execute procedure public.set_updated_at();
