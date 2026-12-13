create table if not exists public.gallery_metadata (
  path text primary key check (length(path) > 0),
  title text not null check (length(trim(title)) > 0 and length(title) <= 120),
  description text not null default '' check (length(description) <= 500),
  featured boolean not null default false
);

alter table public.gallery_metadata
  add column if not exists featured boolean not null default false;

alter table public.gallery_metadata enable row level security;

grant select on public.gallery_metadata to anon, authenticated;
grant insert, update, delete on public.gallery_metadata to authenticated;

drop policy if exists "Public can view gallery metadata" on public.gallery_metadata;
create policy "Public can view gallery metadata"
on public.gallery_metadata for select
to anon, authenticated
using (true);

drop policy if exists "File owner can add gallery metadata" on public.gallery_metadata;
create policy "File owner can add gallery metadata"
on public.gallery_metadata for insert
to authenticated
with check (
  exists (
    select 1
    from storage.objects
    where bucket_id = 'shared-gallery'
      and name = gallery_metadata.path
      and owner_id = (select auth.uid()::text)
  )
);

drop policy if exists "File owner can edit gallery metadata" on public.gallery_metadata;
create policy "File owner can edit gallery metadata"
on public.gallery_metadata for update
to authenticated
using (
  exists (
    select 1
    from storage.objects
    where bucket_id = 'shared-gallery'
      and name = gallery_metadata.path
      and owner_id = (select auth.uid()::text)
  )
)
with check (
  exists (
    select 1
    from storage.objects
    where bucket_id = 'shared-gallery'
      and name = gallery_metadata.path
      and owner_id = (select auth.uid()::text)
  )
);

drop policy if exists "File owner can delete gallery metadata" on public.gallery_metadata;
create policy "File owner can delete gallery metadata"
on public.gallery_metadata for delete
to authenticated
using (
  exists (
    select 1
    from storage.objects
    where bucket_id = 'shared-gallery'
      and name = gallery_metadata.path
      and owner_id = (select auth.uid()::text)
  )
);

