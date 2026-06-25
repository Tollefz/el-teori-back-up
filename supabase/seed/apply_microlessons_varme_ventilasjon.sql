-- Microlesson migration: varme-ventilasjon (18 befaring lessons, 20 quiz)
--
-- Kjør ETTER apply_phase2_varme_ventilasjon.sql (modul + spørsmål finnes).
--
-- STEG 1: Regenerer og kjør leksjons-UPSERT:
--   npm run lessons:generate -- --module=varme-ventilasjon
--   supabase/seed/generated/varme-ventilasjon_lessons_document.sql
--
-- STEG 2: Kjør denne filen (deaktiverer 5 brede leksjoner, remapper VV04–VV20)
--
-- Verifiser:
--   SELECT slug, is_active FROM lessons l
--   JOIN modules m ON m.id = l.module_id
--   WHERE m.slug = 'varme-ventilasjon' ORDER BY sort_order;
--   -- Forventet: 18 aktive mikroleksjoner + 5 inaktive legacy

DO $$
DECLARE
  mod_id UUID;
  les_id UUID;
  updated_count INT;
  rec RECORD;
BEGIN
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon';
  END IF;

  -- Deaktiver brede leksjoner erstattet av mikroleksjoner
  UPDATE public.lessons
  SET
    is_active = FALSE,
    metadata = COALESCE(metadata, '{}'::jsonb) || '{"superseded_by":"microlessons_v2","content_format":"legacy_broad"}'::jsonb
  WHERE module_id = mod_id
    AND slug IN (
      'elektrisk-oppvarming',
      'ventilasjon-grunnlag',
      'styring-og-regulering',
      'feilsoking-varme-ventilasjon',
      'eksamen-feil-varme'
    );

  -- Remap quiz → mikroleksjon (1 spørsmål per leksjon)
  FOR rec IN
    SELECT * FROM (VALUES
      ('VV04', 'panelovn-brennbart',       'varme-ventilasjon/elektrisk-oppvarming/VV04',       'varme-ventilasjon/panelovn-brennbart/VV04'),
      ('VV05', 'varmekabel-klipp',         'varme-ventilasjon/elektrisk-oppvarming/VV05',       'varme-ventilasjon/varmekabel-klipp/VV05'),
      ('VV06', 'frostkabel-termostat',     'varme-ventilasjon/elektrisk-oppvarming/VV06',       'varme-ventilasjon/frostkabel-termostat/VV06'),
      ('VV07', 'gulvvarme-bad',            'varme-ventilasjon/elektrisk-oppvarming/VV07',       'varme-ventilasjon/gulvvarme-bad/VV07'),
      ('VV08', 'dokumenter-varmeanlegg',   'varme-ventilasjon/elektrisk-oppvarming/VV08',       'varme-ventilasjon/dokumenter-varmeanlegg/VV08'),
      ('VV09', 'avtrekk-fukt-bad',         'varme-ventilasjon/ventilasjon-grunnlag/VV09',       'varme-ventilasjon/avtrekk-fukt-bad/VV09'),
      ('VV10', 'balansert-ventilasjon',    'varme-ventilasjon/ventilasjon-grunnlag/VV10',       'varme-ventilasjon/balansert-ventilasjon/VV10'),
      ('VV11', 'varmegjenvinner-vsd-vp',   'varme-ventilasjon/ventilasjon-grunnlag/VV11',       'varme-ventilasjon/varmegjenvinner-vsd-vp/VV11'),
      ('VV12', 'gulvfoler-mangler',        'varme-ventilasjon/styring-og-regulering/VV12',      'varme-ventilasjon/gulvfoler-mangler/VV12'),
      ('VV13', 'bortesenkning-hytte',      'varme-ventilasjon/styring-og-regulering/VV13',      'varme-ventilasjon/bortesenkning-hytte/VV13'),
      ('VV14', 'nattesenking-termostat',   'varme-ventilasjon/styring-og-regulering/VV14',      'varme-ventilasjon/nattesenking-termostat/VV14'),
      ('VV15', 'knx-modulgrense',          'varme-ventilasjon/styring-og-regulering/VV15',      'varme-ventilasjon/knx-modulgrense/VV15'),
      ('VV16', 'gulvvarme-setpunkt',       'varme-ventilasjon/feilsoking-varme-ventilasjon/VV16','varme-ventilasjon/gulvvarme-setpunkt/VV16'),
      ('VV17', 'jordfeil-gulvvarme',       'varme-ventilasjon/feilsoking-varme-ventilasjon/VV17','varme-ventilasjon/jordfeil-gulvvarme/VV17'),
      ('VV18', 'vifte-feilsoking',         'varme-ventilasjon/feilsoking-varme-ventilasjon/VV18','varme-ventilasjon/vifte-feilsoking/VV18'),
      ('VV19', 'feil-pastand-luftmengde',  'varme-ventilasjon/eksamen-feil-varme/VV19',         'varme-ventilasjon/feil-pastand-luftmengde/VV19'),
      ('VV20', 'integrert-bad-styring',    'varme-ventilasjon/eksamen-feil-varme/VV20',         'varme-ventilasjon/integrert-bad-styring/VV20')
    ) AS t(question_id, lesson_slug, old_seed_key, new_seed_key)
  LOOP
    SELECT id INTO les_id
    FROM public.lessons
    WHERE module_id = mod_id AND slug = rec.lesson_slug AND is_active = TRUE;

    IF les_id IS NULL THEN
      RAISE EXCEPTION 'Active microlesson not found: varme-ventilasjon/% (run generated SQL first)', rec.lesson_slug;
    END IF;

    UPDATE public.questions q
    SET
      lesson_id = les_id,
      metadata = (q.metadata - 'seed_key' - 'sort_in_lesson' - 'content_version')
        || jsonb_build_object(
          'seed_key', rec.new_seed_key,
          'sort_in_lesson', 1,
          'content_version', '2.0.0'
        )
    WHERE q.metadata->>'module_slug' = 'varme-ventilasjon'
      AND q.metadata->>'question_id' = rec.question_id;

    GET DIAGNOSTICS updated_count = ROW_COUNT;
    IF updated_count = 0 THEN
      RAISE WARNING 'No question updated for % (expected seed_key %)', rec.question_id, rec.old_seed_key;
    END IF;
  END LOOP;

  -- Oppdater module metadata
  UPDATE public.modules
  SET metadata = COALESCE(metadata, '{}'::jsonb) || '{"content_version":"2.0.0","content_format":"document_v2","microlessons":true}'::jsonb
  WHERE id = mod_id;

  RAISE NOTICE 'Microlesson migration complete for varme-ventilasjon (VV04–VV20 remapped).';
END $$;
