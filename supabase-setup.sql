-- 2027: IN MOTION — private per-user cloud backup table
-- Paste this entire script into Supabase Dashboard → SQL Editor → New query → Run.

create table if not exists public.inmotion_backups (
  user_id uuid primary key references auth.users (id) on delete cascade,
  app_state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.inmotion_backups enable row level security;

-- Each signed-in user can access only their own backup row.
drop policy if exists "Users can read own In Motion backup" on public.inmotion_backups;
create policy "Users can read own In Motion backup"
  on public.inmotion_backups for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert own In Motion backup" on public.inmotion_backups;
create policy "Users can insert own In Motion backup"
  on public.inmotion_backups for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update own In Motion backup" on public.inmotion_backups;
create policy "Users can update own In Motion backup"
  on public.inmotion_backups for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
