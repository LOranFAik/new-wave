-- NEW WAVE initial Supabase schema.
-- Review and apply only after creating your own Supabase project.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text unique not null,
  display_name text not null default '',
  bio text not null default '',
  avatar_url text,
  is_artist boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.tracks (
  id uuid primary key default gen_random_uuid(),
  artist_id uuid not null references public.profiles(id) on delete cascade,
  title text not null,
  description text not null default '',
  audio_url text,
  cover_url text,
  track_type text not null default 'original'
    check (track_type in ('original','cover','remix')),
  rights_confirmed boolean not null default false,
  status text not null default 'draft'
    check (status in ('draft','pending','published','rejected')),
  created_at timestamptz not null default now()
);

create table if not exists public.follows (
  follower_id uuid not null references public.profiles(id) on delete cascade,
  followed_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, followed_id),
  check (follower_id <> followed_id)
);

create table if not exists public.track_likes (
  user_id uuid not null references public.profiles(id) on delete cascade,
  track_id uuid not null references public.tracks(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, track_id)
);

create table if not exists public.comments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  track_id uuid not null references public.tracks(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 2000),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.tracks enable row level security;
alter table public.follows enable row level security;
alter table public.track_likes enable row level security;
alter table public.comments enable row level security;

create policy "Profiles are readable" on public.profiles for select using (true);
create policy "Users create own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "Users update own profile" on public.profiles for update using (auth.uid() = id);

create policy "Published tracks are readable" on public.tracks for select
  using (status = 'published' or artist_id = auth.uid());
create policy "Artists create own tracks" on public.tracks for insert
  with check (artist_id = auth.uid());
create policy "Artists update own tracks" on public.tracks for update
  using (artist_id = auth.uid()) with check (artist_id = auth.uid());

create policy "Follows are readable" on public.follows for select using (true);
create policy "Users follow as themselves" on public.follows for insert with check (follower_id = auth.uid());
create policy "Users unfollow as themselves" on public.follows for delete using (follower_id = auth.uid());

create policy "Likes are readable" on public.track_likes for select using (true);
create policy "Users like as themselves" on public.track_likes for insert with check (user_id = auth.uid());
create policy "Users remove own likes" on public.track_likes for delete using (user_id = auth.uid());

create policy "Comments are readable" on public.comments for select using (true);
create policy "Users create own comments" on public.comments for insert with check (user_id = auth.uid());
create policy "Users delete own comments" on public.comments for delete using (user_id = auth.uid());
