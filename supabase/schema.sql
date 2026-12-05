-- جدول الشكاوى والاقتراحات
create table if not exists public.feedback (
  id          uuid primary key default gen_random_uuid(),
  created_at  timestamptz not null default now(),
  type        text not null check (type in ('suggestion','complaint','bug')),
  message     text not null check (char_length(message) between 5 and 1000),
  email       text check (email is null or char_length(email) <= 200),
  app_version text,
  platform    text
);

alter table public.feedback enable row level security;

-- المستخدم (anon) يقدر يضيف فقط، ولا يقدر يقرأ أو يعدّل أو يحذف
create policy "anyone can insert feedback"
  on public.feedback for insert
  to anon, authenticated
  with check (true);

-- القراءة من لوحة تحكم Supabase (service role) فقط.
