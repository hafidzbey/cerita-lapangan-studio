-- 0001_init.sql — skema awal CeritaLapangan Studio (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.episodes (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  title text not null, topic text, status text not null default 'research',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists episodes_owner_idx
  on public.episodes (owner_id, created_at desc);

create table if not exists public.research_sources (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  episode_id uuid references public.episodes(id) on delete cascade, claim text not null, source_url text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists research_sources_owner_idx
  on public.research_sources (owner_id, created_at desc);

create table if not exists public.scripts (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  episode_id uuid references public.episodes(id) on delete cascade, language text not null default 'id', body text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists scripts_owner_idx
  on public.scripts (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.episodes enable row level security;

create policy "episodes owner select" on public.episodes
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "episodes owner insert" on public.episodes
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "episodes owner update" on public.episodes
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "episodes owner delete" on public.episodes
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.research_sources enable row level security;

create policy "research_sources owner select" on public.research_sources
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "research_sources owner insert" on public.research_sources
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "research_sources owner update" on public.research_sources
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "research_sources owner delete" on public.research_sources
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.scripts enable row level security;

create policy "scripts owner select" on public.scripts
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "scripts owner insert" on public.scripts
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "scripts owner update" on public.scripts
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "scripts owner delete" on public.scripts
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
