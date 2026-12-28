create extension if not exists pgcrypto;
create table if not exists public.project_enquiries(id uuid primary key default gen_random_uuid(),name text not null,email text not null,company text,website text,service text,budget text,message text not null,source text,created_at timestamptz not null default now());
alter table public.project_enquiries enable row level security;
create policy "Public can submit project enquiries" on public.project_enquiries for insert to anon,authenticated with check(char_length(name) between 2 and 120 and char_length(email) between 5 and 254 and char_length(message) between 10 and 10000);
create table if not exists public.consultation_requests(id uuid primary key default gen_random_uuid(),name text not null,email text not null,company text,preferred_date date,topic text,message text,status text not null default 'requested' check(status in('requested','confirmed','declined','completed')),created_at timestamptz not null default now());
alter table public.consultation_requests enable row level security;
create policy "Public can request consultations" on public.consultation_requests for insert to anon,authenticated with check(char_length(name) between 2 and 120 and char_length(email) between 5 and 254);
create table if not exists public.client_profiles(user_id uuid primary key references auth.users(id) on delete cascade,display_name text not null,company text,created_at timestamptz not null default now());
alter table public.client_profiles enable row level security;
create policy "Clients can read their own profile" on public.client_profiles for select to authenticated using(auth.uid()=user_id);
create table if not exists public.client_projects(id uuid primary key default gen_random_uuid(),client_user_id uuid not null references auth.users(id) on delete cascade,project_name text not null,status text not null default 'in progress',next_milestone text,updated_at timestamptz not null default now());
alter table public.client_projects enable row level security;
create policy "Clients can read their own projects" on public.client_projects for select to authenticated using(auth.uid()=client_user_id);
-- Keep client documents in a private Storage bucket. Add object policies before enabling uploads.