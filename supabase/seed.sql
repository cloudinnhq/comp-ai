-- create a storage bucket in supabase
insert into storage.buckets
  (id, name, public)
values
  ('ci.compliance.bucket', 'ci.compliance.bucket', false);

-- create a storage policy in supabase
CREATE POLICY "Give users access to own folder ur7wyo_0" ON storage.objects FOR SELECT TO authenticated USING (bucket_id = 'ci.compliance.bucket' AND auth.uid()::text = (storage.foldername(name))[1]);
CREATE POLICY "Give users access to own folder ur7wyo_1" ON storage.objects FOR INSERT TO authenticated WITH CHECK (bucket_id = 'ci.compliance.bucket' AND auth.uid()::text = (storage.foldername(name))[1]);
CREATE POLICY "Give users access to own folder ur7wyo_2" ON storage.objects FOR UPDATE TO authenticated USING (bucket_id = 'ci.compliance.bucket' AND auth.uid()::text = (storage.foldername(name))[1]);
CREATE POLICY "Give users access to own folder ur7wyo_3" ON storage.objects FOR DELETE TO authenticated USING (bucket_id = 'ci.compliance.bucket' AND auth.uid()::text = (storage.foldername(name))[1]);