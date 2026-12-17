-- À exécuter dans Supabase -> SQL Editor -> New query

create table if not exists public.portfolio_photos (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  category text not null check (category in ('art', 'editorial', 'commercial')),
  image_url text not null,
  is_featured boolean default false,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.portfolio_photos enable row level security;

-- Lecture publique pour tous les visiteurs du portfolio
create policy "Public read access"
  on public.portfolio_photos
  for select
  using (true);

-- Ajout et suppression réservés aux utilisateurs connectés (Théo Tok / Admin)
create policy "Authenticated insert access"
  on public.portfolio_photos
  for insert
  to authenticated
  with check (true);

create policy "Authenticated delete access"
  on public.portfolio_photos
  for delete
  to authenticated
  using (true);
