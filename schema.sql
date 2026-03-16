-- ─────────────────────────────────────────────
--  Woolly — Supabase Database Schema
--  Paste this entire file into:
--  Supabase → SQL Editor → New query → Run
-- ─────────────────────────────────────────────

-- Projects table
create table if not exists projects (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid references auth.users(id) on delete cascade not null,
  name        text not null,
  status      text default 'Active',
  icon        text,
  yarn        text default '',
  colorway    text default '',
  weight      text default '',
  yardage     text default '',
  pattern     text default '',
  link        text default '',
  notes       text default '',
  pinned      boolean default false,
  archived    boolean default false,
  counters    jsonb default '[]',
  created_at  timestamptz default now(),
  updated_at  timestamptz default now()
);

-- Photos table
create table if not exists photos (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid references auth.users(id) on delete cascade not null,
  project_name  text,
  date          text,
  time_str      text,
  tag           text,
  bg_idx        integer default 0,
  created_at    timestamptz default now()
);

-- Row Level Security — users only see their own data
alter table projects enable row level security;
alter table photos    enable row level security;

create policy "projects: select own"
  on projects for select using (auth.uid() = user_id);

create policy "projects: insert own"
  on projects for insert with check (auth.uid() = user_id);

create policy "projects: update own"
  on projects for update using (auth.uid() = user_id);

create policy "projects: delete own"
  on projects for delete using (auth.uid() = user_id);

create policy "photos: select own"
  on photos for select using (auth.uid() = user_id);

create policy "photos: insert own"
  on photos for insert with check (auth.uid() = user_id);

create policy "photos: delete own"
  on photos for delete using (auth.uid() = user_id);
