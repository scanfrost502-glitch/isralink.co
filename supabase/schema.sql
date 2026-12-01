-- ISRALINK Supabase starter schema
-- Run in Supabase SQL Editor. Review policies with your developer before production use.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  phone text,
  role text not null default 'customer' check (role in ('customer','admin')),
  created_at timestamptz not null default now()
);

create table if not exists public.quote_requests (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid references auth.users(id) on delete set null,
  name text not null,
  phone text not null,
  email text,
  location text not null,
  property_type text,
  service text not null,
  budget text,
  details text not null,
  status text not null default 'new' check (status in ('new','reviewing','quoted','approved','declined','closed')),
  created_at timestamptz not null default now()
);

create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid references auth.users(id) on delete set null,
  quote_id uuid references public.quote_requests(id) on delete set null,
  reference text unique not null,
  title text not null,
  description text,
  status text not null default 'consultation' check (status in ('consultation','quotation','approved','installation','testing','completed','on_hold')),
  start_date date,
  target_date date,
  created_at timestamptz not null default now()
);

create table if not exists public.project_updates (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  title text not null,
  body text,
  status text,
  created_at timestamptz not null default now()
);

create table if not exists public.blog_posts (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text unique not null,
  category text,
  excerpt text,
  body text,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.gallery_items (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text,
  description text,
  image_url text not null,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = public
as $$ select exists (select 1 from public.profiles where id = auth.uid() and role = 'admin'); $$;

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public
as $$ begin
  insert into public.profiles (id, full_name) values (new.id, coalesce(new.raw_user_meta_data->>'full_name','')) on conflict (id) do nothing;
  return new;
end; $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();

alter table public.profiles enable row level security;
alter table public.quote_requests enable row level security;
alter table public.projects enable row level security;
alter table public.project_updates enable row level security;
alter table public.blog_posts enable row level security;
alter table public.gallery_items enable row level security;

create policy "Users can view own profile or admins all" on public.profiles for select to authenticated using (id = auth.uid() or public.is_admin());
create policy "Users can update own profile" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());
create policy "Public can submit quote requests" on public.quote_requests for insert to anon, authenticated with check (true);
create policy "Customers can view own quotes and admins all" on public.quote_requests for select to authenticated using (customer_id = auth.uid() or public.is_admin());
create policy "Admins manage quote requests" on public.quote_requests for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "Customers view own projects and admins all" on public.projects for select to authenticated using (customer_id = auth.uid() or public.is_admin());
create policy "Admins manage projects" on public.projects for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "Customers view updates for own projects" on public.project_updates for select to authenticated using (exists (select 1 from public.projects p where p.id = project_id and p.customer_id = auth.uid()) or public.is_admin());
create policy "Admins manage project updates" on public.project_updates for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "Published blog posts are public" on public.blog_posts for select to anon, authenticated using (published = true or public.is_admin());
create policy "Admins manage blog posts" on public.blog_posts for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "Published gallery is public" on public.gallery_items for select to anon, authenticated using (published = true or public.is_admin());
create policy "Admins manage gallery" on public.gallery_items for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- After creating your own account, promote it to admin from the Supabase SQL editor:
-- update public.profiles set role = 'admin' where id = 'YOUR_AUTH_USER_UUID';
