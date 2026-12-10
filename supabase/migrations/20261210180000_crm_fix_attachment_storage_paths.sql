-- Resolve the lead from the first folder of the Storage object path.
ALTER POLICY crm_lead_files_insert ON storage.objects
  WITH CHECK (
    bucket_id = 'crm-lead-files'
    AND EXISTS (
      SELECT 1
      FROM public.crm_leads AS lead
      WHERE lead.id::text = (storage.foldername(storage.objects.name))[1]
        AND (lead.owner_user_id = auth.uid() OR public.crm_is_manager())
    )
  );

ALTER POLICY crm_lead_files_select ON storage.objects
  USING (
    bucket_id = 'crm-lead-files'
    AND EXISTS (
      SELECT 1
      FROM public.crm_leads AS lead
      WHERE lead.id::text = (storage.foldername(storage.objects.name))[1]
        AND (lead.owner_user_id = auth.uid() OR public.crm_is_manager())
    )
  );
