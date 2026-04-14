-- ===================================
-- QUIZ ATTEMPTS (Lịch sử chơi quiz)
-- ===================================
-- Lưu tất cả các lần chơi quiz của user để có thể xem lại lịch sử

create table if not exists public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  points_earned int not null default 0,
  correct_answers int not null default 0,
  total_questions int not null default 0,
  completed_at timestamp with time zone not null default now(),
  created_at timestamp with time zone not null default now()
);

-- Enable RLS
alter table public.quiz_attempts enable row level security;

-- RLS Policies
create policy "User can view their quiz attempts"
on public.quiz_attempts for select
using (auth.uid() = user_id);

create policy "User can insert their own quiz attempts"
on public.quiz_attempts for insert
with check (auth.uid() = user_id);

-- Indexes for performance
create index if not exists idx_quiz_attempts_user_lesson 
on public.quiz_attempts(user_id, lesson_id, completed_at desc);

create index if not exists idx_quiz_attempts_completed_at 
on public.quiz_attempts(completed_at desc);
