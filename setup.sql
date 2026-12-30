-- MHA Product Catalogue: run once in Supabase SQL Editor.
-- Admin write access is restricted to the main owner email configured below.

create table if not exists public.mha_catalog_categories (
  id text primary key,
  name text not null unique,
  is_visible boolean not null default true,
  sort_order integer not null default 0,
  updated_at timestamptz not null default now()
);

create table if not exists public.mha_catalog_products (
  id text primary key,
  name text not null,
  formula text not null default '',
  company text not null default '',
  mrp numeric(12,2) not null default 0 check (mrp >= 0),
  image_url text,
  is_active boolean not null default true,
  updated_at timestamptz not null default now()
);

create table if not exists public.mha_catalog_product_categories (
  product_id text not null references public.mha_catalog_products(id) on delete cascade,
  category_id text not null references public.mha_catalog_categories(id) on delete cascade,
  primary key (product_id, category_id)
);

create table if not exists public.mha_catalogue_orders (
  id uuid primary key default gen_random_uuid(),
  store_name text not null,
  contact text not null default '',
  items jsonb not null check (jsonb_typeof(items) = 'array'),
  total_items integer not null default 0,
  status text not null default 'New',
  created_at timestamptz not null default now()
);

alter table public.mha_catalog_categories enable row level security;
alter table public.mha_catalog_products enable row level security;
alter table public.mha_catalog_product_categories enable row level security;
alter table public.mha_catalogue_orders enable row level security;

-- Public customers can read only visible catalogues and active products.
drop policy if exists "MHA public read visible catalogues" on public.mha_catalog_categories;
create policy "MHA public read visible catalogues" on public.mha_catalog_categories
for select to anon, authenticated using (is_visible or (auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

drop policy if exists "MHA owner manage catalogues" on public.mha_catalog_categories;
create policy "MHA owner manage catalogues" on public.mha_catalog_categories
for all to authenticated using ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com')
with check ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

drop policy if exists "MHA public read active products" on public.mha_catalog_products;
create policy "MHA public read active products" on public.mha_catalog_products
for select to anon, authenticated using (is_active or (auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

drop policy if exists "MHA owner manage products" on public.mha_catalog_products;
create policy "MHA owner manage products" on public.mha_catalog_products
for all to authenticated using ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com')
with check ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

drop policy if exists "MHA public read product catalogue links" on public.mha_catalog_product_categories;
create policy "MHA public read product catalogue links" on public.mha_catalog_product_categories
for select to anon, authenticated using (true);

drop policy if exists "MHA owner manage product catalogue links" on public.mha_catalog_product_categories;
create policy "MHA owner manage product catalogue links" on public.mha_catalog_product_categories
for all to authenticated using ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com')
with check ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

-- Customers may submit orders; only the owner can read or update them.
drop policy if exists "MHA customers submit orders" on public.mha_catalogue_orders;
create policy "MHA customers submit orders" on public.mha_catalogue_orders
for insert to anon, authenticated with check (length(trim(store_name)) > 0 and jsonb_typeof(items) = 'array');

drop policy if exists "MHA owner read orders" on public.mha_catalogue_orders;
create policy "MHA owner read orders" on public.mha_catalogue_orders
for select to authenticated using ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

drop policy if exists "MHA owner update orders" on public.mha_catalogue_orders;
create policy "MHA owner update orders" on public.mha_catalogue_orders
for update to authenticated using ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com')
with check ((auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

-- Public image display; only main owner can upload/change/delete catalogue images.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('mha-catalogue-images', 'mha-catalogue-images', true, 5242880, array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public = true, file_size_limit = 5242880,
  allowed_mime_types = array['image/jpeg','image/png','image/webp','image/gif'];

drop policy if exists "MHA catalogue images public view" on storage.objects;
create policy "MHA catalogue images public view" on storage.objects
for select to anon, authenticated using (bucket_id = 'mha-catalogue-images');

drop policy if exists "MHA owner upload catalogue images" on storage.objects;
create policy "MHA owner upload catalogue images" on storage.objects
for insert to authenticated with check (bucket_id = 'mha-catalogue-images' and (auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

drop policy if exists "MHA owner update catalogue images" on storage.objects;
create policy "MHA owner update catalogue images" on storage.objects
for update to authenticated using (bucket_id = 'mha-catalogue-images' and (auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com')
with check (bucket_id = 'mha-catalogue-images' and (auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');

drop policy if exists "MHA owner delete catalogue images" on storage.objects;
create policy "MHA owner delete catalogue images" on storage.objects
for delete to authenticated using (bucket_id = 'mha-catalogue-images' and (auth.jwt() ->> 'email') = 'mehmathassan4@gmail.com');
