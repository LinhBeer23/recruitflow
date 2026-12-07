-- RecruitFlow schema for Supabase PostgreSQL
create extension if not exists pgcrypto;

create table if not exists public.candidates (
  id uuid primary key default gen_random_uuid(),
  full_name text not null,
  phone text not null,
  company text not null,
  note text,
  status text not null default 'Đăng ký'
    check (status in ('Đăng ký','Có lịch','Đã đến','Thành công','Đã đi làm','Đủ 10 công','Không đi làm')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists candidates_created_at_idx on public.candidates(created_at desc);
create index if not exists candidates_phone_idx on public.candidates(phone);

alter table public.candidates enable row level security;

-- Public QR form may submit new applications only.
drop policy if exists "Public can submit applications" on public.candidates;
create policy "Public can submit applications"
on public.candidates for insert
to anon, authenticated
with check (
  full_name is not null and length(trim(full_name)) > 0
  and phone is not null and length(trim(phone)) > 0
);

-- Only signed-in accounts can view or manage candidate records.
drop policy if exists "Admins can read candidates" on public.candidates;
create policy "Admins can read candidates"
on public.candidates for select
to authenticated using (true);

drop policy if exists "Admins can update candidates" on public.candidates;
create policy "Admins can update candidates"
on public.candidates for update
to authenticated using (true) with check (true);

drop policy if exists "Admins can delete candidates" on public.candidates;
create policy "Admins can delete candidates"
on public.candidates for delete
to authenticated using (true);

-- Do not enable public signup. Create the 10–20 admin accounts by invitation
-- from Supabase Dashboard > Authentication > Users.
