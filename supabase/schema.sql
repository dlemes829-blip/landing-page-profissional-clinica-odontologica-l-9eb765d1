-- Supabase schema for landing page profissional clinica odontologica local W
create extension if not exists pgcrypto;

create table if not exists public.landing_page_profissional_clinica_odontologica_l_workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid,
  name text not null,
  status text not null default 'active',
  created_at timestamptz not null default now()
);

create table if not exists public.landing_page_profissional_clinica_odontologica_l_items (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.landing_page_profissional_clinica_odontologica_l_workspaces(id) on delete cascade,
  title text not null,
  description text,
  status text not null default 'todo',
  amount numeric,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.landing_page_profissional_clinica_odontologica_l_activity (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.landing_page_profissional_clinica_odontologica_l_workspaces(id) on delete cascade,
  actor text not null default 'Agent Nexus',
  event text not null,
  created_at timestamptz not null default now()
);

alter table public.landing_page_profissional_clinica_odontologica_l_workspaces enable row level security;
alter table public.landing_page_profissional_clinica_odontologica_l_items enable row level security;
alter table public.landing_page_profissional_clinica_odontologica_l_activity enable row level security;

create policy "landing_page_profissional_clinica_odontologica_l_workspaces_read" on public.landing_page_profissional_clinica_odontologica_l_workspaces for select using (true);
create policy "landing_page_profissional_clinica_odontologica_l_items_read" on public.landing_page_profissional_clinica_odontologica_l_items for select using (true);
create policy "landing_page_profissional_clinica_odontologica_l_activity_read" on public.landing_page_profissional_clinica_odontologica_l_activity for select using (true);
