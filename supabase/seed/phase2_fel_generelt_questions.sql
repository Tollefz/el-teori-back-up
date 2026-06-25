-- Phase 2 FEL generelt quiz questions
-- Source: docs/QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md · content_version 1.0.1
-- Run after phase2_fel_generelt_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_fel_generelt_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_fel_generelt_seed.mjs

-- Preflight: fail fast if Phase 2 FEL generelt lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('fel-generelt', 'fel-formal-ansvar'),
    ('fel-generelt', 'dokumentasjon-fel'),
    ('fel-generelt', 'planlegging-risikovurdering'),
    ('fel-generelt', 'arbeid-pa-elektriske-anlegg'),
    ('fel-generelt', 'endringer-kontroll'),
    ('fel-generelt', 'eksamen-feil-fel')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 FEL generelt lessons missing: %. Run phase2_fel_generelt_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 FEL generelt seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'fel-generelt';

  -- fel-generelt/fel-formal-ansvar (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-formal-ansvar';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/fel-formal-ansvar';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier ber montøren i **registrert firma** om å «bare» legge **nytt stikk på soverom** uten tegning: «Det er jo bare ett hull.» Hva er riktig vurdering?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG01","sort_in_lesson":1,"question_id":"FG01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Fast installasjon/endring omfattes av FEL** — faglig arbeid krever planlegging, utførelse og dokumentasjon etter virksomhetens rutiner', true, 1),
    (q_id, 'B', 'Soverom er lite — FEL gjelder ikke', false, 2),
    (q_id, 'C', 'Eier kan gjøre jobben selv hvis montøren er med', false, 3),
    (q_id, 'D', 'NEK 400 er valgfritt på soverom', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-formal-ansvar';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/fel-formal-ansvar';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Nytt næringsbygg: **eier** spør hvem som har **hovedansvar** for at det elektriske anlegget prosjekteres og utføres i tråd med FEL. Hvilket svar er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG02","sort_in_lesson":2,"question_id":"FG02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Eier, prosjekterende og utførende har **ingen** plikter etter nytt anlegg', false, 1),
    (q_id, 'B', 'Kun kommunen', false, 2),
    (q_id, 'C', 'Kun montøren som kobler', false, 3),
    (q_id, 'D', '**Eier, prosjekterende og utførende virksomhet har ulike plikter etter FEL § 9** — hovedansvar for faglig utførelse ligger på **registrert virksomhet**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-formal-ansvar';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/fel-formal-ansvar';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Kontorbygg:** Byggherre ber **montøren** signere **samsvarserklæring** og sende **§ 14-melding** til tilsyn: «Du kjenner anlegget best.» Hva er riktig om **roller etter § 9**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/fel-formal-ansvar/FG03","sort_in_lesson":3,"question_id":"FG03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Montøren har **alltid** personlig meldeplikt og signerer § 12 alene', false, 1),
    (q_id, 'B', 'Byggherre håndterer alt — installatør har ingen plikter', false, 2),
    (q_id, 'C', '**Melding og samsvar håndteres av virksomhet/faglig ansvarlig etter rolle — montør utfører, leverer grunnlag og stopper ved avvik**', true, 3),
    (q_id, 'D', '§ 14 gjelder ikke kontorbygg', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-formal-ansvar';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/fel-formal-ansvar';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Formann ber montøren koble **ekstra uttak på bad** uten RCD-krav oppfylt «fordi eieren vil ha det ferdig i dag». Hva skal montøren gjøre?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG04","sort_in_lesson":4,"question_id":"FG04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Utføre — formann har ansvar', false, 1),
    (q_id, 'B', 'Utføre og notere i dagbok', false, 2),
    (q_id, 'C', 'Ringe eier og be om signatur', false, 3),
    (q_id, 'D', '**Stoppe og eskalere** — ordre som bryter FEL skal ikke utføres', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-formal-ansvar';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/fel-formal-ansvar';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Privatperson** uten registrert elvirksomhet tilbyr å legge **ny kurs til garasje** for nabo til halv pris. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG05","sort_in_lesson":5,"question_id":"FG05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Ukyndig arbeid** — ny kurs er installasjon som krever **registrert virksomhet**', true, 1),
    (q_id, 'B', 'OK hvis han er erfaren elektriker', false, 2),
    (q_id, 'C', 'OK hvis nabo signerer eget ansvar', false, 3),
    (q_id, 'D', 'OK hvis det er under 10 000 kr', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-formal-ansvar';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/fel-formal-ansvar';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er riktig skille mellom **§ 9** og **§ 12**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/fel-formal-ansvar/FG06","sort_in_lesson":6,"question_id":"FG06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**§ 9 = ansvar (hvem)** · **§ 12 = kontroll, samsvarserklæring og overlevering (hva ved ferdigstillelse/endring)**', true, 1),
    (q_id, 'B', '§ 9 = kontroll · § 12 = ansvar', false, 2),
    (q_id, 'C', 'Begge regulerer samsvarserklæring', false, 3),
    (q_id, 'D', '§ 12 gjelder bare nybygg', false, 4);

  -- fel-generelt/dokumentasjon-fel (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'dokumentasjon-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/dokumentasjon-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Etter **ombygging av vaskerom** (ny kurs, nytt vern) sier eier: «Alt virker — trenger vi **samsvarserklæring**?» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG07","sort_in_lesson":1,"question_id":"FG07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Ja — endring av fast installasjon utløser § 12-plikt** etter kontroll', true, 1),
    (q_id, 'B', 'Nei — vaskerom er lite rom', false, 2),
    (q_id, 'C', 'Ja — men **kun** hvis kommunen krever det', false, 3),
    (q_id, 'D', 'Nei — tegning holder', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'dokumentasjon-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/dokumentasjon-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren overleverer **kursfortegnelse og enlinjeskjema** til eier etter ny garasjekurs, men **ingen samsvarserklæring**. Eier spør: «Er vi ferdige?» Hva mangler juridisk?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG08","sort_in_lesson":2,"question_id":"FG08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Internkontroll-skjema erstatter samsvar', false, 1),
    (q_id, 'B', 'FDV alene er nok', false, 2),
    (q_id, 'C', 'Plantegning', false, 3),
    (q_id, 'D', '**Samsvarserklæring § 12** — tegning **underbygger**, erklæring **bekrefter FEL-oppfyllelse**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'dokumentasjon-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/dokumentasjon-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**FEL § 13** regulerer primært:',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG09","sort_in_lesson":3,"question_id":"FG09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Overlevering av dokumentasjon til eier', false, 1),
    (q_id, 'B', 'Montørens LOTO-rutine', false, 2),
    (q_id, 'C', 'Melding til tilsyn før arbeid', false, 3),
    (q_id, 'D', '**Eiers plikt til å oppbevare** samsvarserklæring og relevant dokumentasjon', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'dokumentasjon-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/dokumentasjon-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Registrert firma** skal etablere **nytt boliganlegg**. Hvem har **meldeplikt** til tilsyn etter **FEL § 14** (før arbeid starter)?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/dokumentasjon-fel/FG10","sort_in_lesson":4,"question_id":"FG10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun eier privat', false, 1),
    (q_id, 'B', 'Montøren personlig — alltid', false, 2),
    (q_id, 'C', '**Virksomheten som etablerer/endrer anlegget** (typisk utførende eller prosjekterende — § 9)', true, 3),
    (q_id, 'D', 'Ingen — melding gjelder bare industri', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'dokumentasjon-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/dokumentasjon-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen har fullført **måling og tegning** etter **vaskerom-rehab**. Formann sier: «**Du** signerer samsvarserklæring — du gjorde jobben.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/dokumentasjon-fel/FG11","sort_in_lesson":5,"question_id":"FG11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lærling signerer alltid', false, 1),
    (q_id, 'B', 'Eier signerer', false, 2),
    (q_id, 'C', 'Internkontroll-skjema er nok', false, 3),
    (q_id, 'D', '**Faglig ansvarlig / ansvarlig for utførelsen signerer § 12** — montør/lærling **leverer grunnlag**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'dokumentasjon-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/dokumentasjon-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand er **feil**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG12","sort_in_lesson":6,"question_id":"FG12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Samsvarserklæring bekrefter at anlegg tilfredsstiller FEL', false, 1),
    (q_id, 'B', 'Kursfortegnelse er teknisk oppslag — ikke erstatning for § 12', false, 2),
    (q_id, 'C', 'Målerapport kan dokumentere at kontroll er utført', false, 3),
    (q_id, 'D', '**Bedriftens internkontroll-skjema erstatter samsvarserklæring til eier**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'dokumentasjon-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/dokumentasjon-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Før **samsvarserklæring** utstedes etter nytt anlegg, hva må være gjort?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/dokumentasjon-fel/FG13","sort_in_lesson":7,"question_id":"FG13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kontroll og prøving** i tråd med FEL § 12 — deretter erklæring og overlevering', true, 1),
    (q_id, 'B', 'Eier godkjenner muntlig', false, 2),
    (q_id, 'C', 'Kun visuell inspeksjon uten måling — alltid', false, 3),
    (q_id, 'D', 'Melding § 14 etter ferdigstillelse', false, 4);

  -- fel-generelt/planlegging-risikovurdering (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'planlegging-risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/planlegging-risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren ankommer jobb: **ingen tegning**, eier vil «bare ha det gjort nå», uklart hvilket vern som skal røres i tavle. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG14","sort_in_lesson":1,"question_id":"FG14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Start — eier tar ansvar', false, 1),
    (q_id, 'B', 'Dimensjonér vern etter erfaring', false, 2),
    (q_id, 'C', '**Stoppe og avklare plan, tegning og avspenning** før arbeid i tavle', true, 3),
    (q_id, 'D', 'Fyll ut samsvarserklæring etterpå', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'planlegging-risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/planlegging-risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket svar skiller **regelverk** riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/planlegging-risikovurdering/FG15","sort_in_lesson":2,"question_id":"FG15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'SJA = FSE · FEL = internkontroll', false, 1),
    (q_id, 'B', '**FEL kap. IV = forsvarlig planlegging/utførelse · Internkontroll/SJA = systematisk risikovurdering · FSE = sikkerhet ved arbeid på/nær anlegg**', true, 2),
    (q_id, 'C', 'FSE dekker dokumentasjon · FEL dekker LOTO', false, 3),
    (q_id, 'D', 'Internkontroll erstatter FEL', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'planlegging-risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/planlegging-risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Formann skal sende montør til **utvidelse av kjøkkenkurs** i tavle med **live side**. Hva må være klart **før** montør starter?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG16","sort_in_lesson":3,"question_id":"FG16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun muntlig avtale med eier', false, 1),
    (q_id, 'B', '**Plan/tegning, vurdert avspenning, SJA/risiko (internkontroll) og tilstrekkelig kompetanse**', true, 2),
    (q_id, 'C', 'Prisoverslag', false, 3),
    (q_id, 'D', 'At B16 «alltid holder»', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'planlegging-risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/planlegging-risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Formann sender **lærling alene** til å bytte bryter på **K3** uten at **avspenning eller SJA** er avklart. Hva skal lærlingen gjøre?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG17","sort_in_lesson":4,"question_id":"FG17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Utføre — formann er ansvarlig', false, 1),
    (q_id, 'B', '**Stoppe og be om avklart plan og tilsyn**', true, 2),
    (q_id, 'C', 'Slå av hovedbryter og jobbe videre', false, 3),
    (q_id, 'D', 'Be eier signere ansvar', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'planlegging-risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/planlegging-risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør skal **åpne gammel boligtavle** for ny **kabel-innføring**. Tavlen er **modifisert flere ganger**, merking upålitelig. Formann har **ikke sendt SJA**. Montøren ser **løse lederender** på live side. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/planlegging-risikovurdering/FG18","sort_in_lesson":5,"question_id":"FG18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Start — SJA kan fylles ut etterpå', false, 1),
    (q_id, 'B', '**Stoppe — SJA/risiko og forsvarlig plan (FEL) mangler; eskalér og avklar før arbeid i tavle**', true, 2),
    (q_id, 'C', 'Ta bilde og jobb forsiktig videre', false, 3),
    (q_id, 'D', 'SJA alene dekker alt — FEL gjelder ikke ved rehab', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'planlegging-risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/planlegging-risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamensspørsmål: «Montøren skal jobbe i tavle — **hva må være på plass før start?**» Hvilket alternativ er **mest riktig** for denne modulen?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG19","sort_in_lesson":6,"question_id":"FG19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Regne **Iz** for alle kurser', false, 1),
    (q_id, 'B', '**Plan, tegning, avspenning/risiko avklart — stopp hvis hull**', true, 2),
    (q_id, 'C', 'Velge **B/C-karakteristikk**', false, 3),
    (q_id, 'D', 'Finne **NEK 400 kap. 52**', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'planlegging-risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/planlegging-risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand om **planlegging og risiko** er **feil**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG20","sort_in_lesson":7,"question_id":"FG20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Utførende montør skal **stoppe** når plan eller avspenning er ukjent', false, 1),
    (q_id, 'B', 'Internkontroll/SJA er bedriftens **systematiske risiko** — erstatter **ikke** FELs krav om forsvarlig planlegging', false, 2),
    (q_id, 'C', '**Formell SJA gjør at montør ikke trenger å vurdere FEL — internkontroll dekker alt**', true, 3),
    (q_id, 'D', 'FEL-planlegging inkluderer arbeidsmetode og avspenning — ikke bare NEK-beregning', false, 4);

  -- fel-generelt/arbeid-pa-elektriske-anlegg (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-pa-elektriske-anlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/arbeid-pa-elektriske-anlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør skal skifte **defekt stikk** merket **«K5 Stue Ø»**. Han slår av **MCB merket K5** og starter uten å måle. **Kjøkken** mister strøm — merking viste **feil kurs**. Hva er riktig **FEL/FSE-lærdom**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG21","sort_in_lesson":1,"question_id":"FG21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Identifiser og verifiser riktig kurs før arbeid — merking alene er ikke nok; FSE krever sikker avspenning av riktig kurs**', true, 1),
    (q_id, 'B', 'Stue-stikk = alltid K5 — erfaring holder', false, 2),
    (q_id, 'C', 'FEL § 12 krever RCD-test først', false, 3),
    (q_id, 'D', 'Kollega tar resten — eiers problem', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-pa-elektriske-anlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/arbeid-pa-elektriske-anlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Spørsmålet handler om **sikkerhet under arbeid** — kursen skal byttes. Hvilket regelverk er **primært**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG22","sort_in_lesson":2,"question_id":"FG22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**FSE** (spenningsløst, verifikasjon) — FEL krever forsvarlig utførelse', true, 1),
    (q_id, 'B', 'FEL § 23 overstrøm', false, 2),
    (q_id, 'C', 'NEK 400 kap. 43', false, 3),
    (q_id, 'D', 'Internkontroll § 12', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-pa-elektriske-anlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/arbeid-pa-elektriske-anlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør er ferdig på **avspente kurser** i tavle. Formann sier: «**Skru inn hovedbryteren** — jeg tester andre kurser live mens du dokumenterer.» **Live side** er **ikke avsperret**. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG23","sort_in_lesson":3,"question_id":"FG23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'OK — montøren holdt seg på avspent del', false, 1),
    (q_id, 'B', '**Avvis — arbeid «nær spenning» krever plan, avskjerming/PPE og FSE; ikke åpne live side uten kontrollert arbeid**', true, 2),
    (q_id, 'C', 'FEL § 12 krever test først', false, 3),
    (q_id, 'D', 'Kun SJA trengs — FSE gjelder ikke når hoved er på', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-pa-elektriske-anlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/arbeid-pa-elektriske-anlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand om **FSE** er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG24","sort_in_lesson":4,"question_id":"FG24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**FSE gjelder ved arbeid på og nær elektriske anlegg — inkludert lavspenning**', true, 1),
    (q_id, 'B', 'FSE gjelder bare høyspenning', false, 2),
    (q_id, 'C', 'FSE erstatter FEL § 12', false, 3),
    (q_id, 'D', 'FSE regulerer kabeldimensjonering', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-pa-elektriske-anlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/arbeid-pa-elektriske-anlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamen: «Før arbeid på kurs K4 skal montøren avspenne. Hvilken **FEL-paragraf** beskriver **avspenningsprosedyre**?»',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG25","sort_in_lesson":5,"question_id":"FG25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '§ 12', false, 1),
    (q_id, 'B', '§ 9', false, 2),
    (q_id, 'C', '**Ingen av disse — avspenning er FSE, ikke § 23 (overstrøm)**', true, 3),
    (q_id, 'D', '§ 14', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-pa-elektriske-anlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/arbeid-pa-elektriske-anlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør skal **trekke kabel** i tavlerom der **andre kurser er live**. Han berører ikke spenning direkte. Hva gjelder?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG26","sort_in_lesson":6,"question_id":"FG26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'FEL § 12 krever RCD-test først', false, 1),
    (q_id, 'B', 'Ingen regler — han berører ikke spenning', false, 2),
    (q_id, 'C', 'NEK tabell for kabel', false, 3),
    (q_id, 'D', '**«Nær spenning» krever bevissthet, avskjerming/PPE og plan — FSE/FEL forsvarlig utførelse**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-pa-elektriske-anlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/arbeid-pa-elektriske-anlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva skiller **FEL** og **FSE** i typisk eksamensscenario?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG27","sort_in_lesson":7,"question_id":"FG27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'FEL = LOTO · FSE = dokumentasjon', false, 1),
    (q_id, 'B', 'FEL = personsikkerhet · FSE = anleggets kvalitet', false, 2),
    (q_id, 'C', 'Begge regulerer kun nybygg', false, 3),
    (q_id, 'D', '**FEL = forsvarlig anlegg (design, utførelse, doc) · FSE = ingen skade på personer under arbeid**', true, 4);

  -- fel-generelt/endringer-kontroll (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'endringer-kontroll';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/endringer-kontroll';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier har **koblet vannvarmer selv** på kjøkkenkurs. Ber firma «**bare signere** at det er OK». Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/endringer-kontroll/FG28","sort_in_lesson":1,"question_id":"FG28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Signer hvis det virker', false, 1),
    (q_id, 'B', '**Inspeksjon, vurdering, eventuell utbedring, kontroll — deretter oppdatert dokumentasjon og § 12**', true, 2),
    (q_id, 'C', 'Meld eier til politiet', false, 3),
    (q_id, 'D', 'Ignorer — eiers ansvar alene', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'endringer-kontroll';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/endringer-kontroll';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier har **byttet selskap i tavle** og **endret kursmerking** uten dokumentasjon. **Registrert firma** skal legge **ny belysning på K4**. Hva er **virksomhetens plikt**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG29","sort_in_lesson":2,"question_id":"FG29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ignorer eiers endringer — kun belysning dokumenteres', false, 1),
    (q_id, 'B', '§ 12 gjelder aldri når bare lamper byttes', false, 2),
    (q_id, 'C', '**Kartlegge eksisterende endringer, utføre egen del forsvarlig, kontrollere berørt anlegg og levere oppdatert dokumentasjon inkl. § 12 der endring krever det**', true, 3),
    (q_id, 'D', 'Eier kan signere egen § 14', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'endringer-kontroll';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/endringer-kontroll';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Faglig ansvarlig** ber montør «**bare få § 12 ut**» etter **klemmejustering** i underfordeling — **ingen isolasjonsmåling**, montøren var **ikke** til stede da arbeidet ble gjort. Hva gjelder **virksomhetens kontrollansvar**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/endringer-kontroll/FG30","sort_in_lesson":3,"question_id":"FG30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'OK — faglig ansvarlig kan alltid signere', false, 1),
    (q_id, 'B', 'Eier godkjenner muntlig — da holder det', false, 2),
    (q_id, 'C', 'Internkontroll-skjema erstatter kontroll', false, 3),
    (q_id, 'D', '**Virksomheten kan ikke erklære samsvar uten dokumentert kontroll av det som er utført — grunnlag må sikres**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'endringer-kontroll';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/endringer-kontroll';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør har fysisk lagt **ny kurs K8 Garasje**, men **kursfortegnelse og enlinje** er uendret. Før overlevering — hva må gjøres?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG31","sort_in_lesson":4,"question_id":"FG31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ingenting — fysisk anlegg teller', false, 1),
    (q_id, 'B', '**Oppdatere tegning/merking** slik dokumentasjon stemmer med ferdig anlegg — del av ferdig endring', true, 2),
    (q_id, 'C', 'Kun § 14', false, 3),
    (q_id, 'D', 'Slette gammel § 12 uten erstatning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'endringer-kontroll';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/endringer-kontroll';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken rekkefølge er riktig ved **endring** av anlegg?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG32","sort_in_lesson":5,"question_id":"FG32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Planlegg → utfør → kontroller → dokumenter (inkl. § 12 ved behov)**', true, 1),
    (q_id, 'B', 'Signer → utfør → kontroller', false, 2),
    (q_id, 'C', 'Utfør → dokumenter — kontroll valgfritt', false, 3),
    (q_id, 'D', 'Meld → signer → ferdig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'endringer-kontroll';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/endringer-kontroll';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier viser **§ 12 fra 2019**. **Forrige installatør** la **nytt bad 2024** uten erklæring. Eier har **NEK 405-rapport 2025** fra **uavhengig kontrollør**. Installatør sier: «Elkontrollen dekker badet — da trenger vi ikke ny samsvar.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG33","sort_in_lesson":6,"question_id":"FG33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 405 **periodisk** kontroll **erstatter** installatørs **§ 12 ved endring**', false, 1),
    (q_id, 'B', 'Gammel § 12 dekker hele anlegget uansett', false, 2),
    (q_id, 'C', '**Uavhengig elkontroll ≠ samsvarserklæring etter endring — utførende virksomhet skal kontrollere og erklære ferdig endring (§ 12)**', true, 3),
    (q_id, 'D', 'Eier kan selv skrive ny § 12', false, 4);

  -- fel-generelt/eksamen-feil-fel (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/eksamen-feil-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Boligeier byttet **automatsikring** selv etter YouTube. Kurset virker, merking stemmer ikke. **Registrert montør** tilkalles. **Første** riktige faglige handling?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG34","sort_in_lesson":1,"question_id":"FG34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Signer ny § 12 med en gang', false, 1),
    (q_id, 'B', 'Bytt til større vern uten måling', false, 2),
    (q_id, 'C', '**Inspeksjon, vurder tilstand, utbedre ved behov, kontroller, dokumenter**', true, 3),
    (q_id, 'D', 'Ignorer — eiers ansvar', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/eksamen-feil-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamen: «Hvilken **paragraf krever RCD på bad**?» — riktig **modulgrense**-svar?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG35","sort_in_lesson":2,"question_id":"FG35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'FEL § 12', false, 1),
    (q_id, 'B', 'FEL § 14', false, 2),
    (q_id, 'C', 'FEL § 9', false, 3),
    (q_id, 'D', '**Ikke denne modulens kjerne — pek til `fel-forskrifter`/NEK (beskyttelse), ikke generell plikt**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/eksamen-feil-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Scenario: eier uten papirer etter ombygging. Alternativer inkluderer «**NEK 400 er lov** — da holder det med tabell». Hva elimineres?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG36","sort_in_lesson":3,"question_id":"FG36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '§ 13 oppbevaring', false, 1),
    (q_id, 'B', '**NEK = metode/norm — FEL er forskrift; mangel på § 12 er fortsatt problem**', true, 2),
    (q_id, 'C', 'FSE ved arbeid', false, 3),
    (q_id, 'D', 'Internkontroll', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/eksamen-feil-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**5-stegs sjekkliste** for FEL-scenario — hva er riktig rekkefølge?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG37","sort_in_lesson":4,"question_id":"FG37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Doc → Hvem → Plan → Modul → Hva', false, 1),
    (q_id, 'B', 'Modul → Hva → Doc → Hvem → Plan', false, 2),
    (q_id, 'C', '**Hvem → Hva → Plan → Doc → Modul**', true, 3),
    (q_id, 'D', 'Plan → Hvem → Modul → Doc → Hva', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/eksamen-feil-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør sier: «**Eier** eide anlegget før jeg kom — **jeg** trenger ikke sjekke ukyndig tilkobling.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/eksamen-feil-fel/FG38","sort_in_lesson":5,"question_id":"FG38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sant — kun eiers problem', false, 1),
    (q_id, 'B', '**Utførende virksomhet skal ikke la ukjent/uforsvarlig anlegg stå — egne plikter (§ 9/§ 12)**', true, 2),
    (q_id, 'C', 'Sant hvis kurset virker', false, 3),
    (q_id, 'D', 'Montør skal kun dokumentere egen kurs', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/eksamen-feil-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Integrert scenario: arbeid i tavle planlagt, men kollega foreslår «**hopp over SJA — vi har gjort det før**». Samtidig mangler **enlinje for endringen**. Hva er **mest kritisk** å stoppe for?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/eksamen-feil-fel/FG39","sort_in_lesson":6,"question_id":"FG39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'SJA alene — FEL krever ikke plan', false, 1),
    (q_id, 'B', 'Enlinje alene — SJA dekker FEL', false, 2),
    (q_id, 'C', '**Begge hull: forsvarlig plan (FEL) og risiko (internkontroll) — ikke start**', true, 3),
    (q_id, 'D', 'Regn Iz først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-generelt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-generelt. Run phase2_fel_generelt_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-fel';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-generelt/eksamen-feil-fel';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket tema hører **primært** til **`kretsskjemaer-symboler`**, ikke `fel-generelt`?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG40","sort_in_lesson":7,"question_id":"FG40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Finne kurs K4 på enlinjeskjema**', true, 1),
    (q_id, 'B', '§ 14 meldeplikt', false, 2),
    (q_id, 'C', 'Faglig vs ukyndig', false, 3),
    (q_id, 'D', 'Etterpå-godkjenning uten kontroll', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'fel-generelt'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'fel-generelt';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'fel-generelt';
-- Expected: 160