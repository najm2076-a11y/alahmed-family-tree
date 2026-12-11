-- قاعدة بيانات شجرة عائلة الأحمد
-- شغّل هذا الملف من Supabase SQL Editor بعد إنشاء مشروع جديد.
create extension if not exists pgcrypto;

create table if not exists public.family_members (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  role text not null default 'viewer' check (role in ('admin','viewer')),
  created_at timestamptz not null default now()
);

create table if not exists public.family_tree (
  id boolean primary key default true check (id = true),
  tree_data jsonb not null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users(id)
);

alter table public.family_members enable row level security;
alter table public.family_tree enable row level security;

-- العضو يرى عضويته فقط.
drop policy if exists "members can read own membership" on public.family_members;
create policy "members can read own membership"
on public.family_members for select to authenticated
using (user_id = auth.uid());

-- أعضاء العائلة المسجلون فقط يمكنهم مشاهدة الشجرة.
drop policy if exists "family members can read tree" on public.family_tree;
create policy "family members can read tree"
on public.family_tree for select to authenticated
using (exists (
  select 1 from public.family_members m where m.user_id = auth.uid()
));

-- المشرف وحده يمكنه إضافة/تحديث بيانات الشجرة.
drop policy if exists "admins can insert tree" on public.family_tree;
create policy "admins can insert tree"
on public.family_tree for insert to authenticated
with check (exists (
  select 1 from public.family_members m
  where m.user_id = auth.uid() and m.role = 'admin'
));

drop policy if exists "admins can update tree" on public.family_tree;
create policy "admins can update tree"
on public.family_tree for update to authenticated
using (exists (
  select 1 from public.family_members m
  where m.user_id = auth.uid() and m.role = 'admin'
))
with check (exists (
  select 1 from public.family_members m
  where m.user_id = auth.uid() and m.role = 'admin'
));

-- لا توجد سياسة حذف: لا يستطيع أحد حذف سجل الشجرة من الواجهة.
