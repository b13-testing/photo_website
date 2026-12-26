-- Run once in a new Supabase project. Create your Auth user first.
create table public.admins (id uuid primary key references auth.users(id) on delete cascade);
alter table public.admins enable row level security;
create function public.is_admin() returns boolean language sql stable security definer set search_path = '' as $$ select exists(select 1 from public.admins where id=auth.uid()) $$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;
create table public.photos (id uuid primary key default gen_random_uuid(), path text unique not null, title text not null check(char_length(title) between 1 and 120), category text not null check(char_length(category) between 1 and 80), published boolean not null default false, created_at timestamptz default now());
alter table public.photos enable row level security;
create policy "public gallery" on public.photos for select to anon, authenticated using (published or public.is_admin());
create policy "admin photos" on public.photos for all to authenticated using (public.is_admin()) with check (public.is_admin());
create table public.enquiries (id uuid primary key default gen_random_uuid(), name text not null check(char_length(name) between 1 and 120), email text not null check(char_length(email) between 3 and 254), kind text not null check(kind in ('Photography booking','Print purchase enquiry','Other')), message text not null check(char_length(message) between 1 and 3000), created_at timestamptz default now());
alter table public.enquiries enable row level security;
create policy "submit enquiry" on public.enquiries for insert to anon, authenticated with check (true);
create policy "admin read enquiries" on public.enquiries for select to authenticated using (public.is_admin());
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values ('photos','photos',true,20971520,array['image/webp']);
create policy "admin storage" on storage.objects for all to authenticated using (bucket_id='photos' and public.is_admin()) with check (bucket_id='photos' and public.is_admin());
-- Replace the email below and run separately after creating the user:
-- insert into public.admins(id) select id from auth.users where email='you@example.com';
