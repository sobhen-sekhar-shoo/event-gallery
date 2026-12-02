-- Run in Supabase: SQL Editor > New query
create table events(id uuid primary key default gen_random_uuid(),name text not null,slug text unique not null,created_at timestamptz default now());
create table photos(id uuid primary key default gen_random_uuid(),event_id uuid references events(id) on delete cascade,path text not null,grp text,descriptors jsonb,created_at timestamptz default now());
create table guests(id uuid primary key default gen_random_uuid(),event_id uuid references events(id) on delete cascade,name text,mobile text,created_at timestamptz default now());
alter table events enable row level security;alter table photos enable row level security;alter table guests enable row level security;
create policy "read events" on events for select using(true);
create policy "read photos" on photos for select using(true);
create policy "admin events" on events for all to authenticated using(true) with check(true);
create policy "admin photos" on photos for all to authenticated using(true) with check(true);
create policy "guest add" on guests for insert to anon,authenticated with check(true);
create policy "admin read guests" on guests for select to authenticated using(true);
create policy "admin delete guests" on guests for delete to authenticated using(true);
insert into storage.buckets(id,name,public) values('photos','photos',true);
create policy "admin storage" on storage.objects for all to authenticated using(bucket_id='photos') with check(bucket_id='photos');

-- Permissions for the API roles (required on newer Supabase projects)
grant usage on schema public to anon, authenticated, service_role;
grant all on public.events, public.photos, public.guests to service_role;
grant select on public.events, public.photos to anon;
grant insert on public.guests to anon;
grant select, insert, update, delete on public.events, public.photos, public.guests to authenticated;
