-- FINORA database setup for Supabase
-- Paste all of this into Supabase > SQL Editor > New query, then press Run.
-- Safe to run more than once. Every user can only ever see their own rows.

create table if not exists public.user_settings (
  user_id    uuid primary key references auth.users(id) on delete cascade default auth.uid(),
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.transactions (
  user_id     uuid not null references auth.users(id) on delete cascade default auth.uid(),
  id          text not null,
  demo        boolean not null default false,
  type        text not null,
  title       text not null default '',
  amount      numeric not null,
  category    text,
  date        text not null,
  time        text,
  notes       text,
  status      text,
  method      text,
  recv_date   text,
  remind      text,
  remind_done boolean not null default false,
  rec_id      text,
  occ         text,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now(),
  primary key (user_id, id)
);

create table if not exists public.recurring (
  user_id    uuid not null references auth.users(id) on delete cascade default auth.uid(),
  id         text not null,
  demo       boolean not null default false,
  type       text not null,
  title      text,
  amount     numeric not null,
  category   text,
  method     text,
  freq       text not null,
  every      integer not null default 1,
  start_date text not null,
  end_date   text,
  active     boolean not null default true,
  skips      jsonb not null default '[]'::jsonb,
  notes      text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

create table if not exists public.goals (
  user_id     uuid not null references auth.users(id) on delete cascade default auth.uid(),
  id          text not null,
  demo        boolean not null default false,
  name        text not null,
  target      numeric not null,
  saved       numeric not null default 0,
  target_date text,
  icon        text,
  color       text,
  hist        jsonb not null default '[]'::jsonb,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now(),
  primary key (user_id, id)
);

create table if not exists public.notes (
  user_id     uuid not null references auth.users(id) on delete cascade default auth.uid(),
  id          text not null,
  demo        boolean not null default false,
  date        text not null,
  text        text,
  tag         text,
  time        text,
  remind      text,
  remind_done boolean not null default false,
  done        boolean not null default false,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now(),
  primary key (user_id, id)
);

-- Row Level Security: each signed-in person sees and changes only their own data.
do $$
declare t text;
begin
  foreach t in array array['user_settings','transactions','recurring','goals','notes'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists "own rows" on public.%I', t);
    execute format('create policy "own rows" on public.%I for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id)', t);
    execute format('grant select, insert, update, delete on public.%I to authenticated', t);
  end loop;
end $$;
