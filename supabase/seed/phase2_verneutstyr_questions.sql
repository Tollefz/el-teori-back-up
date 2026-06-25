-- Phase 2 Verneutstyr og førstehjelp quiz questions
-- Source: docs/QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md · content_version 1.0.1
-- Run after phase2_verneutstyr_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_verneutstyr_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_verneutstyr_seed.mjs

-- Preflight: fail fast if Phase 2 Verneutstyr og førstehjelp lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('verneutstyr-forstehjelp', 'personlig-verneutstyr'),
    ('verneutstyr-forstehjelp', 'arbeidsplass-sikring'),
    ('verneutstyr-forstehjelp', 'stromskader'),
    ('verneutstyr-forstehjelp', 'forstehjelp-elulykker'),
    ('verneutstyr-forstehjelp', 'beredskap-varsling'),
    ('verneutstyr-forstehjelp', 'eksamen-feil-verneutstyr')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Verneutstyr og førstehjelp lessons missing: %. Run phase2_verneutstyr_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Verneutstyr og førstehjelp seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'verneutstyr-forstehjelp';

  -- verneutstyr-forstehjelp/personlig-verneutstyr (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'personlig-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/personlig-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærling skal trekke kabel i **aktiv næringstavle**. Formann sier: «Ta **vanlige arbeidshansker** og vær forsiktig — kurser ved siden av er live.» Hva er riktig vurdering?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF01","sort_in_lesson":1,"question_id":"VF01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Vanlige hansker gir tilstrekkelig sjokkvern på 230 V', false, 1),
    (q_id, 'B', 'Isolerte hansker gjør live arbeid til standard rutine', false, 2),
    (q_id, 'C', 'PVU erstatter behov for avspenning når man er «forsiktig»', false, 3),
    (q_id, 'D', '**Vanlige hansker beskytter ikke mot elektrisk sjokk — montøren skal stoppe og kreve ordentlig arbeidsplasssikring/avspenning**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'personlig-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/personlig-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal redusere **sjokkfare** før arbeid i boligtavle. Eier foreslår: «Ta på **isolerte hansker** og koble raskt.» Hva er **første** riktige tiltak i **tiltakshierarkiet**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF02","sort_in_lesson":2,"question_id":"VF02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Isolerte hansker og isolert verktøy — deretter kobling', false, 1),
    (q_id, 'B', 'Vernebriller og vernesko — deretter live kobling', false, 2),
    (q_id, 'C', '**Avspenning og sikring av anlegget** — PVU er supplement, ikke førstevalg', true, 3),
    (q_id, 'D', 'To personer i rommet — da er live arbeid OK', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'personlig-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/personlig-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Før arbeid ved spenning (unntak) skal montøren bruke **isolerte hansker**. Hansken har **lite hull** i høyre håndflate, men «resten ser fin ut». Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF03","sort_in_lesson":3,"question_id":"VF03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Ikke bruk** — skadet isolasjon gir falsk trygghet', true, 1),
    (q_id, 'B', 'Bruk på venstre hånd bare', false, 2),
    (q_id, 'C', 'Tett med tape og fortsett', false, 3),
    (q_id, 'D', 'Bruk doble vanlige hansker utenpå', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'personlig-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/personlig-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen har **1000 V-merket skrujern** og mener han trygt kan jobbe **live på 230 V** i stikk «fordi verktøyet tåler det». Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF04","sort_in_lesson":4,"question_id":"VF04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Riktig — 1000 V-verktøy gjør all live jobb trygg', false, 1),
    (q_id, 'B', 'Riktig hvis han også har vernesko', false, 2),
    (q_id, 'C', '**Feil — isolert verktøy er unntak etter FSE/rutine, ikke lisens til standard live arbeid**', true, 3),
    (q_id, 'D', 'Riktig hvis RCD er montert', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'personlig-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/personlig-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvor i **tiltakshierarkiet** plasseres **personlig verneutstyr (PVU)**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF05","sort_in_lesson":5,"question_id":"VF05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Første tiltak — alltid før avspenning', false, 1),
    (q_id, 'B', 'Erstatning for teknisk vern', false, 2),
    (q_id, 'C', 'Kun ved høyspenning', false, 3),
    (q_id, 'D', '**Siste forsvar** — når eliminering, substitusjon, teknisk og organisatorisk tiltak ikke er nok alene', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'personlig-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/personlig-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør velger **vernesko S3** til kabeltrekking i næring. Kollega sier: «Da er du trygg mot **strøm gjennom kroppen** også.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF06","sort_in_lesson":6,"question_id":"VF06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Vernesko leder strøm bort like godt som jord', false, 1),
    (q_id, 'B', '**Vernesko beskytter mot støt/fall/penetrering — ikke mot strømgjennomgang via kroppen**', true, 2),
    (q_id, 'C', 'S3 erstatter isolerte hansker', false, 3),
    (q_id, 'D', 'Vernesko er kun for synlighet', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'personlig-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/personlig-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved inspeksjon finner montøren **utløpt testdato** på **isolerte hansker** i firmabilen. Formann sier: «Bruk dem — det er bare én klemme.» Hva bør montøren gjøre?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF07","sort_in_lesson":7,"question_id":"VF07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Ikke bruke hanskene — erstatte/ettersende og melde avvik i henhold til rutine**', true, 1),
    (q_id, 'B', 'Bruke dem én gang', false, 2),
    (q_id, 'C', 'Vaske dem — da fornyes testdato', false, 3),
    (q_id, 'D', 'Bruke vanlige hansker i stedet uten å si fra', false, 4);

  -- verneutstyr-forstehjelp/arbeidsplass-sikring (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeidsplass-sikring';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/arbeidsplass-sikring';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør bytter kurser i **butikk** etter stengetid. **Hovedbryter av**, men **ingen hengelås eller skilt**. Rengjøringspersonale kommer med nøkkel. Hva er **mest kritisk** mangel?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF08","sort_in_lesson":1,"question_id":"VF08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Multimeter for å bekrefte 0 V', false, 1),
    (q_id, 'B', 'Isolerte hansker til montør', false, 2),
    (q_id, 'C', '**LOTO/skilt og adgangskontroll** — av bryter alene sikrer ikke området', true, 3),
    (q_id, 'D', '§ 12 samsvarserklæring', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeidsplass-sikring';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/arbeidsplass-sikring';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I **bolig rehab** jobber montør med **åpen tavle** — live kurser ved siden av. **Eier og barn** går inn i rommet «for å se». Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF09","sort_in_lesson":2,"question_id":"VF09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'OK — det er eiers hus', false, 1),
    (q_id, 'B', '**Informere, fysisk sperre/adgangskontroll og sikre at uvedkommende ikke er i faresonen**', true, 2),
    (q_id, 'C', 'Gi barn vernebriller', false, 3),
    (q_id, 'D', 'Be dem holde avstand uten skilt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeidsplass-sikring';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/arbeidsplass-sikring';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Tavlerom i næring: montør har **LOTO** på hovedbryter og skilt «Elektro arbeider — ikke slå på». **Vaktmester** vil «bare sjekke noe» og har nøkkel. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF10","sort_in_lesson":3,"question_id":"VF10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Stoppe vaktmester, verifisere LOTO og eskalere manglende organisatorisk sperring**', true, 1),
    (q_id, 'B', 'La vaktmester inn — han er ansatt', false, 2),
    (q_id, 'C', 'Fjerne lås midlertidig', false, 3),
    (q_id, 'D', 'Fullføre jobben raskere uten lås neste gang', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeidsplass-sikring';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/arbeidsplass-sikring';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør sier: «Jeg slo av hovedbryteren — da er arbeidsplassen **sikret**.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF11","sort_in_lesson":4,"question_id":"VF11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Feil — avspenning må suppleres med lås/skilt og kontroll av adgang**', true, 1),
    (q_id, 'B', 'Riktig — ingen spenning = ferdig', false, 2),
    (q_id, 'C', 'Riktig hvis han husker hvilken bryter', false, 3),
    (q_id, 'D', 'Riktig hvis eier er informert muntlig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeidsplass-sikring';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/arbeidsplass-sikring';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Spørsmålet handler om **fysisk avsperring** av grøft med **live kabel i nærheten** på byggplass. Hvilket alternativ svarer på **arbeidsplasssikring**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF12","sort_in_lesson":5,"question_id":"VF12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt til 10 mA RCD', false, 1),
    (q_id, 'B', 'Dimensjoner vern etter Iz', false, 2),
    (q_id, 'C', 'Signer § 12', false, 3),
    (q_id, 'D', '**Gjerde/tape/skilt og hindre uvedkommende i faresonen**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeidsplass-sikring';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/arbeidsplass-sikring';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva skiller **personlig verneutstyr (PVU)** og **arbeidsplasssikring**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF13","sort_in_lesson":6,"question_id":"VF13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PVU = område · arbeidsplass = person', false, 1),
    (q_id, 'B', 'Begge er identiske', false, 2),
    (q_id, 'C', '**PVU beskytter personen · arbeidsplasssikring sikrer området/andre mot fare**', true, 3),
    (q_id, 'D', 'Arbeidsplasssikring = kun papir', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeidsplass-sikring';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/arbeidsplass-sikring';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Etter jobb i butikk oppdager montør at **vaktmester nesten slo på** strøm — **ingen skade**, men LOTO var **nesten** brutt. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF14","sort_in_lesson":7,"question_id":"VF14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ingen skade — ingen handling', false, 1),
    (q_id, 'B', '**Rapportere near miss — vurdere tiltak mot adgang/organisatorisk sikring**', true, 2),
    (q_id, 'C', 'Melde § 14 til DSB', false, 3),
    (q_id, 'D', 'Bytte alle vern i tavlen', false, 4);

  -- verneutstyr-forstehjelp/stromskader (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromskader';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/stromskader';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kollega berører **live klemme**. **RCD utløser**. Kollega sier: «Det stakk — men jeg er fin.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF15","sort_in_lesson":1,"question_id":"VF15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**RCD utløst = antatt strømgjennomgang — stopp arbeid, ring 113 og vurder skade**', true, 1),
    (q_id, 'B', 'RCD reddet — fortsett jobben', false, 2),
    (q_id, 'C', 'Ingen synlig sår — send hjem', false, 3),
    (q_id, 'D', 'Mål spenning på kollega først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromskader';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/stromskader';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør forklarer strømvei til lærling. Hvilken vei beskrives som **særlig farlig** fordi strømmen kan gå **tvers gjennom hjertet**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF16","sort_in_lesson":2,"question_id":"VF16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Fot til fot alene — alltid ufarlig', false, 1),
    (q_id, 'B', 'Kun høyspenning', false, 2),
    (q_id, 'C', 'Statisk utladning fra gulv', false, 3),
    (q_id, 'D', '**Hånd til hånd**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromskader';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/stromskader';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærling sier: «Det er bare **230 V** i badet — det kan jo ikke drepe.» Fuktig gulv, bar fot, god kontakt på defekt stikk. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF17","sort_in_lesson":3,"question_id":"VF17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Han har rett — 230 V er hverdagsstrøm', false, 1),
    (q_id, 'B', '**230 V kan være dødelig — fukt og strømvei øker faren**', true, 2),
    (q_id, 'C', 'RCD gjør 230 V ufarlig alltid', false, 3),
    (q_id, 'D', 'Kun 400 V er farlig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromskader';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/stromskader';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kollega sier etter workshop-øvelse: «Strøm gikk **fot til fot** over våt betong — da er det **ufarlig** fordi det ikke går gjennom hjertet.» Hva er riktig (L3)?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF18","sort_in_lesson":4,"question_id":"VF18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Fot til fot er **alltid** ufarlig på 230 V', false, 1),
    (q_id, 'B', '**Fot til fot kan fortsatt være alvorlig — strøm, tid og fukt avgjør; ikke anta «ufarlig»**', true, 2),
    (q_id, 'C', 'Kun hånd til hånd kan skade', false, 3),
    (q_id, 'D', 'RCD i bygget gjør all strømvei ufarlig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromskader';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/stromskader';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilke faktorer påvirker **alvorligheten** av strømgjennomgang? (Velg best svar.)',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF19","sort_in_lesson":5,"question_id":"VF19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kontaktflate, tid, fukt og strømvei gjennom kroppen**', true, 1),
    (q_id, 'B', 'Kun vernets merkestrøm', false, 2),
    (q_id, 'C', 'Kun om anlegget har § 12', false, 3),
    (q_id, 'D', 'Kun høyspenning — aldri 230 V', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromskader';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/stromskader';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør får **støt**, **låser grepet** rundt live klemme, **besvimer** og **faller** fra stige. Hvilken **sekundær skade** må kollega også vurdere?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF20","sort_in_lesson":6,"question_id":"VF20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun elektrisk forbrenning på finger', false, 1),
    (q_id, 'B', '§ 14-melding', false, 2),
    (q_id, 'C', 'RCD-dimensjonering', false, 3),
    (q_id, 'D', '**Fall/hodeskade — ikke bare elektrisk skade**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromskader';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/stromskader';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD utløste** ved berøring. Formann vil **fortsette kobling** «siden ingen ble alvorlig skadet». Hva er riktig om **montørens plikt**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/stromskader/VF21","sort_in_lesson":7,"question_id":"VF21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Fortsette — produksjon først', false, 1),
    (q_id, 'B', '**Stoppe arbeid, sikre situasjon og følge rutine for hendelse/skadevurdering**', true, 2),
    (q_id, 'C', 'Signere § 12 og fortsette', false, 3),
    (q_id, 'D', 'Bytte RCD til større vern', false, 4);

  -- verneutstyr-forstehjelp/forstehjelp-elulykker (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-elulykker';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/forstehjelp-elulykker';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montør finner **eier bevisstløs** med **hånden på live stikk** i garasje. Spenning er **fortsatt på**. Hva er **første** riktige handling?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF22","sort_in_lesson":1,"question_id":"VF22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Grip eieren og dra ham bort', false, 1),
    (q_id, 'B', '**Frakoble spenning eller skille offer med isolerende gjenstand — uten å selv bli offer #2**', true, 2),
    (q_id, 'C', 'Ring 113 før spenning er borte', false, 3),
    (q_id, 'D', 'Mål spenning med multimeter på stikk først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-elulykker';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/forstehjelp-elulykker';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kollega står **fast i live tavle**. Du finner **metallstang** i bilen for å skyve ham løs raskt. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF23","sort_in_lesson":2,"question_id":"VF23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Ikke bruk metall — bruk isolerende gjenstand eller frakoble spenning**', true, 1),
    (q_id, 'B', 'Metallstang er OK hvis du har vernesko', false, 2),
    (q_id, 'C', 'Start HLR mens han står i spenning', false, 3),
    (q_id, 'D', 'Hell vann på tavlen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-elulykker';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/forstehjelp-elulykker';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kollega er **lammet i tavle** med spenning på. Medstudent vil **starte HLR med en gang** «fordi han ikke puster normalt». Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF24","sort_in_lesson":3,"question_id":"VF24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Riktig — HLR går foran alt', false, 1),
    (q_id, 'B', 'Ring 112 først', false, 2),
    (q_id, 'C', 'Vent på ambulanse uten å gjøre noe', false, 3),
    (q_id, 'D', '**Feil rekkefølge — frigjør fra spenning først, unngå å bli offer #2**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-elulykker';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/forstehjelp-elulykker';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kollega er **frigjort** fra live klemme og **bevisstløs**. Strøm er **borte**. En tilskuer sier: «Ring **112** — det er hovednødnummeret.» Hva er **primært riktig for medisinsk nødhjelp** ved strømskade i Norge?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF25","sort_in_lesson":4,"question_id":"VF25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '110 — brann', false, 1),
    (q_id, 'B', '112 — generelt nødnummer (tilskuer har rett)', false, 2),
    (q_id, 'C', '**113 — medisinsk nødhjelp (112 er distraktor ved medisinsk nød)**', true, 3),
    (q_id, 'D', 'Arbeidstilsynet', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-elulykker';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/forstehjelp-elulykker';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Offer er **bevisstløs etter støt**. Spenning er **borte**, **113 er ringt**. Hva skal montøren **ikke** gjøre?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF26","sort_in_lesson":5,"question_id":"VF26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sjekke om personen puster normalt', false, 1),
    (q_id, 'B', 'Følge 113/AMK instruks', false, 2),
    (q_id, 'C', '**Gi vann eller drikke til bevisstløs person**', true, 3),
    (q_id, 'D', 'Starte HLR ved manglende normal pust', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-elulykker';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/forstehjelp-elulykker';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Spenning er **borte**, offer er **bevisstløs** uten **normal pust**. **113 er ringt**. Hva er riktig neste steg?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF27","sort_in_lesson":6,"question_id":"VF27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Start HLR (brystkompresjoner) — følg 113/AMK instruks**', true, 1),
    (q_id, 'B', 'Gi drikke når han våkner', false, 2),
    (q_id, 'C', 'Punkter blærer ved eventuelle brannsår først', false, 3),
    (q_id, 'D', 'Mål tavlespenning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-elulykker';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/forstehjelp-elulykker';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'To montører finner **bevisstløs person** i tavlerom med **mulig spenning**. Hvordan fordeles roller **best**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF28","sort_in_lesson":7,"question_id":"VF28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Begge griper personen', false, 1),
    (q_id, 'B', 'Begge ringer 113 — ingen frakobler', false, 2),
    (q_id, 'C', 'En måler multimeter — en ringer formann', false, 3),
    (q_id, 'D', '**En frakobler/skilr når trygt — en ringer 113/forbereder HLR når spenning er borte**', true, 4);

  -- verneutstyr-forstehjelp/beredskap-varsling (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beredskap-varsling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/beredskap-varsling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved **HMS-gjennomgang** finner montør at **near miss forrige uke** (live arbeid uten LOTO — **ingen skade**) **aldri ble logget**. Formann: «Det ordner vi muntlig.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF29","sort_in_lesson":1,"question_id":"VF29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'For sent — hendelser uten skade teller ikke', false, 1),
    (q_id, 'B', '**Melde hendelsen skriftlig nå med dato/fakta — near miss har læringsverdi selv om forsinket**', true, 2),
    (q_id, 'C', 'Meld § 14 FEL til DSB', false, 3),
    (q_id, 'D', 'Bytt vern i tavlen — da er risikoen borte', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beredskap-varsling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/beredskap-varsling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Alvorlig arbeidsulykke** med **strømskade** — kollega bevisstløs. Hvem ringer **Arbeidstilsynet** som **første ekstern kontakt**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF30","sort_in_lesson":2,"question_id":"VF30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Montøren umiddelbart — før 113', false, 1),
    (q_id, 'B', 'Verneombudet alltid først', false, 2),
    (q_id, 'C', '**Det er normalt arbeidsgivers meldeplikt — montøren ringer 113 ved liv og varsler internt**', true, 3),
    (q_id, 'D', 'Eier av bygget', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beredskap-varsling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/beredskap-varsling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Etter **elektroskade** foreslår formann: «Vi **melder § 14** til tilsyn i morgen.» Hva er riktig om **§ 14 FEL**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF31","sort_in_lesson":3,"question_id":"VF31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '§ 14 = **melding om anlegg** ved etablering/endring — **ikke** erstatning for ulykkes-/HMS-rapportering', true, 1),
    (q_id, 'B', '§ 14 erstatter 113', false, 2),
    (q_id, 'C', '§ 14 = near miss-skjema', false, 3),
    (q_id, 'D', '§ 14 signeres av montør ved hver stikk', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beredskap-varsling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/beredskap-varsling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken beskrivelse passer **montørens rolle** etter at **L4 førstehjelp** er i gang og helsepersonell er kontaktet?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF32","sort_in_lesson":4,"question_id":"VF32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Stille medisinsk diagnose og bestemme behandling', false, 1),
    (q_id, 'B', 'Ringe Arbeidstilsynet før intern varsling', false, 2),
    (q_id, 'C', 'Skjule hendelsen for å unngå papirarbeid', false, 3),
    (q_id, 'D', '**Sikre område, varsle internt, dokumentere fakta og medvirke — ikke erstatte arbeidsgivers meldeplikt**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beredskap-varsling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/beredskap-varsling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilke opplysninger hører **minst** hjemme i en **enkel ulykkes-/hendelsesrapport** (intern)?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF33","sort_in_lesson":5,"question_id":"VF33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun hvem som fikk skylden', false, 1),
    (q_id, 'B', 'Kun vernets artikkelnummer', false, 2),
    (q_id, 'C', '**Hva skjedde, hvor, når, hvem var involvert og hvilke tiltak ble satt i verk**', true, 3),
    (q_id, 'D', 'Kun § 12-tekst', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beredskap-varsling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/beredskap-varsling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Byggplass — spørsmålet handler om **beredskap**. Hva er **mest relevant** for montøren?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF34","sort_in_lesson":6,"question_id":"VF34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun PVU i bilen', false, 1),
    (q_id, 'B', '**Kjenne nødnummer, møteplass, førstehjelpsutstyr/AED-rutine etter virksomhetens plan**', true, 2),
    (q_id, 'C', 'Dimensjonere jordfeilvern', false, 3),
    (q_id, 'D', 'Full FSE kapittel utenat', false, 4);

  -- verneutstyr-forstehjelp/eksamen-feil-verneutstyr (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/eksamen-feil-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Integrert case:** Montør A står **fast i live tavle** etter støt. Kollega B **henter isolerte hansker** for å «hjelpe A ferdig» mens A fortsatt er i kontakt med spenning. Eier C vil slå på belysning. Hva er **mest kritisk feil**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF35","sort_in_lesson":1,"question_id":"VF35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kollega B — feil fase: frigjøring/avspenning først, ikke PVU på offer i live tavle**', true, 1),
    (q_id, 'B', 'Eier C — belysning er ufarlig', false, 2),
    (q_id, 'C', 'Montør A — burde hatt hjelm', false, 3),
    (q_id, 'D', '§ 14 skulle meldes før arbeid', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/eksamen-feil-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamensspørsmål: «**Første steg før** du skifter vern i boligtavle?» Hvilken modul eier **primært** riktig svar?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF36","sort_in_lesson":2,"question_id":"VF36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '`verneutstyr-forstehjelp` — isolerte hansker', false, 1),
    (q_id, 'B', '`vern-selektivitet` — velg B16', false, 2),
    (q_id, 'C', '`fel-generelt` — signer § 12 først', false, 3),
    (q_id, 'D', '**`sikkerhet/arbeid-ved-spenning` — avspenning/LOTO (forebygging, ikke ulykke)**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/eksamen-feil-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Integrert scenario: «Lærling **nesten** live-kontakt. Ingen skade. Formann vil **ikke** skrive rapport.» Beste svar?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF37","sort_in_lesson":3,"question_id":"VF37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'OK — ingen skade', false, 1),
    (q_id, 'B', '**Rapporter near miss — vurder LOTO/avskjerming (L5 + L2)**', true, 2),
    (q_id, 'C', 'Opplæring i HLR', false, 3),
    (q_id, 'D', 'Eier signerer § 12', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/eksamen-feil-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Samme avsnitt: «230 V tavle» — **før** arbeid vs **under** ulykke. Hvilket spørsmål hører til **denne modulen (L4)**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF38","sort_in_lesson":4,"question_id":"VF38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '«Hvordan dokumentere § 12?»', false, 1),
    (q_id, 'B', '«Hvilket In for B16?»', false, 2),
    (q_id, 'C', '**«Kollega bevisstløs med hånd på live klemme — rekkefølge?»**', true, 3),
    (q_id, 'D', '«Mål L–N før berøring av klemme?»', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/eksamen-feil-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I **5-stegs sjekklisten** for verneutstyr-scenario — hva er **steg 1**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF39","sort_in_lesson":5,"question_id":"VF39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Eliminer distraktor «§ 12»', false, 1),
    (q_id, 'B', 'Velg vern B/C', false, 2),
    (q_id, 'C', 'Regn ut Iz', false, 3),
    (q_id, 'D', '**Klassifiser fase: forebygging eller skade allerede skjedd?**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: verneutstyr-forstehjelp. Run phase2_verneutstyr_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: verneutstyr-forstehjelp/eksamen-feil-verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lysbue i tavle — **flamme på jakke slukket**. Montør er **våken**, **puster normalt**, **ikke lenger i kontakt med spenning**. **Brannskade på underarm**, ingen pågående ild. Hva er **mest riktig førstehjelp**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF40","sort_in_lesson":6,"question_id":"VF40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Punkter eventuelle blærer for å slippe væske', false, 1),
    (q_id, 'B', 'Signer § 12 og fortsett jobben', false, 2),
    (q_id, 'C', '**Kjøl brannskade med kjølig vann ca. 10–20 min, dekk til — ikke punkter blærer; ring 113 ved tvil om skadeomfang**', true, 3),
    (q_id, 'D', 'Bytt RCD til 10 mA', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'verneutstyr-forstehjelp'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'verneutstyr-forstehjelp';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'verneutstyr-forstehjelp';
-- Expected: 160