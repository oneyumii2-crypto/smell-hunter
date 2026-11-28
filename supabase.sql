-- Supabase 대시보드 → SQL Editor에 붙여 넣고 Run 하세요.
-- 랭킹 표를 만들고, 누구나 읽기·추가만 할 수 있게 하고(수정·삭제 불가), 실시간 갱신을 켭니다.

create table if not exists public.scores (
  id bigint generated always as identity primary key,
  team text not null check (char_length(team) between 1 and 12),
  who text not null check (char_length(who) between 1 and 12),
  won boolean not null,
  secs real not null check (secs between 0 and 10),
  found integer not null check (found >= 0),
  goal integer not null check (goal between 5 and 500),
  played_at bigint not null,
  created_at timestamptz not null default now(),
  check (found <= goal)
);

alter table public.scores enable row level security;

drop policy if exists "anyone can read scores" on public.scores;
create policy "anyone can read scores" on public.scores
  for select to anon, authenticated using (true);

drop policy if exists "anyone can add a score" on public.scores;
create policy "anyone can add a score" on public.scores
  for insert to anon, authenticated with check (true);

grant select, insert on public.scores to anon, authenticated;

alter publication supabase_realtime add table public.scores;
notify pgrst, 'reload schema';

