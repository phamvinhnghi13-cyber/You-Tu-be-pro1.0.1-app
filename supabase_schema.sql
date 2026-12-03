-- YouTube Pro VN - Supabase Schema (Tùy chọn đồng bộ tài khoản)
create table if not exists public.ytpro_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_url text,
  bg_playback boolean default true,
  auto_pip boolean default true,
  updated_at timestamptz default now()
);

create table if not exists public.ytpro_history (
  id bigserial primary key,
  user_id uuid references auth.users(id) on delete cascade,
  video_id text not null,
  title text,
  channel text,
  thumbnail text,
  duration text,
  watched_at timestamptz default now()
);

create table if not exists public.ytpro_saved (
  id bigserial primary key,
  user_id uuid references auth.users(id) on delete cascade,
  video_id text not null,
  title text,
  channel text,
  thumbnail text,
  duration text,
  list_type text default 'watch_later',
  created_at timestamptz default now(),
  unique(user_id, video_id, list_type)
);

create table if not exists public.ytpro_subscriptions (
  id bigserial primary key,
  user_id uuid references auth.users(id) on delete cascade,
  channel_name text not null,
  channel_id text,
  subscribed_at timestamptz default now(),
  unique(user_id, channel_name)
);

alter table public.ytpro_profiles enable row level security;
alter table public.ytpro_history enable row level security;
alter table public.ytpro_saved enable row level security;
alter table public.ytpro_subscriptions enable row level security;

create policy "Users manage own profile" on public.ytpro_profiles for all using (auth.uid() = id);
create policy "Users manage own history" on public.ytpro_history for all using (auth.uid() = user_id);
create policy "Users manage own saved" on public.ytpro_saved for all using (auth.uid() = user_id);
create policy "Users manage own subs" on public.ytpro_subscriptions for all using (auth.uid() = user_id);
