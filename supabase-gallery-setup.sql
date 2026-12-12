-- Replace ADMIN_EMAIL@example.com with the email allowed to upload.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'shared-gallery',
  'shared-gallery',
  true,
  20971520,
  array[
    'application/pdf',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'application/vnd.ms-excel',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'image/jpeg',
    'image/png',
    'image/webp',
    'image/gif',
    'text/plain',
    'text/csv'
  ]
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Public can view shared gallery files" on storage.objects;
create policy "Public can view shared gallery files"
on storage.objects for select
to anon, authenticated
using (bucket_id = 'shared-gallery');

drop policy if exists "Gallery admin can upload files" on storage.objects;
create policy "Gallery admin can upload files"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'shared-gallery'
  and lower((select auth.jwt() ->> 'email')) = lower('ADMIN_EMAIL@example.com')
);

drop policy if exists "Gallery admin can delete files" on storage.objects;
create policy "Gallery admin can delete files"
on storage.objects for delete
to authenticated
using (
  bucket_id = 'shared-gallery'
  and lower((select auth.jwt() ->> 'email')) = lower('ADMIN_EMAIL@example.com')
);
