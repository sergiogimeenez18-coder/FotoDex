drop policy if exists capture_images_read_visible on storage.objects;
create policy capture_images_read_visible on storage.objects
  for select to authenticated using (
    bucket_id = 'captures' and (
      exists (select 1 from public.captures c where c.image_path = storage.objects.name)
      or exists (select 1 from public.profiles p where p.avatar_path = storage.objects.name)
    )
  );
