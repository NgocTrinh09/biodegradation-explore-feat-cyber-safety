-- ===================================
-- CYBER SAFETY TRAINING GAME SCHEMA
-- ===================================
-- Tables:
-- - profiles (id, username, avatar_url, total_points)
-- - categories
-- - lessons
-- - quizzes
-- - user_progress

-- Ensure UUID generation helpers exist
create extension if not exists pgcrypto;

-- ===================================
-- PROFILES
-- ===================================
drop table if exists public.profiles cascade;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text not null,
  avatar_url text,
  total_points int not null default 0,
  created_at timestamptz not null default timezone('utc'::text, now()),
  updated_at timestamptz not null default timezone('utc'::text, now())
);

alter table public.profiles enable row level security;

create policy "Public profiles are viewable by everyone"
on public.profiles for select
using (true);

create policy "Users can insert their own profile"
on public.profiles for insert
with check (auth.uid() = id);

create policy "Users can update their own profile"
on public.profiles for update
using (auth.uid() = id);

-- Trigger: create a minimal profile row on sign-up
drop trigger if exists on_auth_user_created on auth.users;
drop function if exists public.handle_new_user() cascade;

create function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
declare
  v_username text;
  v_avatar_url text;
begin
  v_username :=
    coalesce(new.raw_user_meta_data->>'username', split_part(new.email, '@', 1), 'Player');
  v_avatar_url :=
    coalesce(new.raw_user_meta_data->>'avatar_url', null);

  insert into public.profiles (id, username, avatar_url, total_points)
  values (new.id, v_username, v_avatar_url, 0)
  on conflict (id) do nothing;

  return new;
end;
$$;

create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();

-- ===================================
-- CATEGORIES
-- ===================================
drop table if exists public.categories cascade;

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  image_url text,
  created_at timestamptz not null default timezone('utc'::text, now()),
  updated_at timestamptz not null default timezone('utc'::text, now())
);

alter table public.categories enable row level security;
create policy "Categories are viewable by everyone"
on public.categories for select
using (true);

-- ===================================
-- LESSONS
-- ===================================
drop table if exists public.lessons cascade;

create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.categories(id) on delete cascade,
  title text not null,
  summary text,
  content text not null,
  hint text,
  image_url text,
  created_at timestamptz not null default timezone('utc'::text, now()),
  updated_at timestamptz not null default timezone('utc'::text, now())
);

alter table public.lessons enable row level security;
create policy "Lessons are viewable by everyone"
on public.lessons for select
using (true);

create index idx_lessons_category_id on public.lessons(category_id);

-- ===================================
-- QUIZZES
-- ===================================
drop table if exists public.quizzes cascade;

create table public.quizzes (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  question text not null,
  options text[] not null,
  correct_index int not null,
  question_index int not null default 0,
  hint text,
  created_at timestamptz not null default timezone('utc'::text, now())
);

alter table public.quizzes enable row level security;
create policy "Quizzes are viewable by everyone"
on public.quizzes for select
using (true);

create index idx_quizzes_lesson_id on public.quizzes(lesson_id);
create index idx_quizzes_lesson_question_index on public.quizzes(lesson_id, question_index);

-- ===================================
-- USER PROGRESS
-- ===================================
drop table if exists public.user_progress cascade;

create table public.user_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  completed_at timestamptz null,
  points_earned int not null default 0,
  correct_answers int not null default 0,
  total_questions int not null default 0,
  created_at timestamptz not null default timezone('utc'::text, now()),
  updated_at timestamptz not null default timezone('utc'::text, now()),
  unique (user_id, lesson_id)
);

alter table public.user_progress enable row level security;

create policy "User can view their progress"
on public.user_progress for select
using (auth.uid() = user_id);

create policy "User can insert their own progress"
on public.user_progress for insert
with check (auth.uid() = user_id);

create policy "User can update their own progress"
on public.user_progress for update
using (auth.uid() = user_id);

