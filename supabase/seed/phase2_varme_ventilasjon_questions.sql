-- Phase 2 Varme og ventilasjon quiz questions
-- Source: docs/QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md · content_version 1.0.2
-- Run after phase2_varme_ventilasjon_lessons_content.sql
-- 20 questions × 4 options = 80 question_options
-- Full micro-lessons applied in phase2_varme_ventilasjon_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_varme_ventilasjon_seed.mjs

-- Preflight: fail fast if Phase 2 Varme og ventilasjon lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('varme-ventilasjon', 'varmeprinsipper'),
    ('varme-ventilasjon', 'elektrisk-oppvarming'),
    ('varme-ventilasjon', 'ventilasjon-grunnlag'),
    ('varme-ventilasjon', 'styring-og-regulering'),
    ('varme-ventilasjon', 'feilsoking-varme-ventilasjon'),
    ('varme-ventilasjon', 'eksamen-feil-varme')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Varme og ventilasjon lessons missing: %. Run phase2_varme_ventilasjon_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Varme og ventilasjon seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'varme-ventilasjon';

  -- varme-ventilasjon/varmeprinsipper (3 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'varmeprinsipper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/varmeprinsipper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier har **2000 W panelovn** i stue, men klager på **kalde vinduer** selv om ovnen går på full effekt. Montøren ser at ovnen står **sentralt i rommet**, langt fra vinduene. Hva er **mest riktig** forklaring?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/varmeprinsipper/VV01","sort_in_lesson":1,"question_id":"VV01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Konveksjon varmer luft i rommet**, men **varmetap ved vindu** kan gi kalde soner — **større ovn alene** løser ikke uten **plassering** og eventuelle **tilleggstiltak**', true, 1),
    (q_id, 'B', 'Bytt til **varmepumpe** — COP 4,2 gir alltid bedre komfort ved vindu', false, 2),
    (q_id, 'C', '**2000 W = 2000 kWh per dag** — ovnen er for liten til rommet', false, 3),
    (q_id, 'D', '**Gulvvarme** er eneste riktige varmeform i stue — panelovn er ulovlig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'varmeprinsipper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/varmeprinsipper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier har **ytterdør stående åpen** en **vinterkveld** mens **2000 W panelovn** går på **full effekt**. Han klager på **kalde soner** og at «**varmen forsvinner ut**». Hva er riktig råd?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/varmeprinsipper/VV02","sort_in_lesson":2,"question_id":"VV02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt til **varmepumpe** — COP 4,2 gir bedre komfort i stue', false, 1),
    (q_id, 'B', '**Steng dør/vindu** og vurder **setpunkt og styring** — unngå **full varme samtidig som stort varmetap** (K06 prinsipp)', true, 2),
    (q_id, 'C', 'Regn **kWh** for kvelden — da finner du riktig ovnstørrelse', false, 3),
    (q_id, 'D', '**Gulvvarme** er eneste komfortable løsning i stue', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'varmeprinsipper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/varmeprinsipper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kunde spør hvorfor **gulvvarme** føles annerledes enn **panelovn** i samme rom. Montøren skal forklare **varmeoverføring**. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/varmeprinsipper/VV03","sort_in_lesson":3,"question_id":"VV03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Gulvvarme varmer **primært med stråling** som infrarød panelovn', false, 1),
    (q_id, 'B', 'Begge bruker **kun konveksjon** — ingen forskjell', false, 2),
    (q_id, 'C', '**Gulvvarme overfører varme primært via ledning** gjennom gulv/såle; **panelovn** dominerer **konveksjon** i luft', true, 3),
    (q_id, 'D', 'Varmepumpens **COP** avgjør om gulvet blir varmt', false, 4);

  -- varme-ventilasjon/elektrisk-oppvarming (5 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektrisk-oppvarming';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/elektrisk-oppvarming';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved befaring ligger **2000 W panelovn** med **toppen 15 cm fra gardin** som nesten berører ovnen. Eier sier: «Den har gått slik i årevis.» Hva bør montøren prioritere?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV04","sort_in_lesson":1,"question_id":"VV04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Regn **Ib** — kanskje B10 er nok', false, 1),
    (q_id, 'B', 'Bytt til **500 W** — da er avstanden ufarlig', false, 2),
    (q_id, 'C', 'Anbefal **KNX-styring** for sikker drift', false, 3),
    (q_id, 'D', '**Øk avstand til brennbart** / flytt ovn eller gardin — **K05 brannsikkerhet** og produsentkrav', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektrisk-oppvarming';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/elektrisk-oppvarming';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen klipper **varmekabel** på gulv for å «passe lengden» og skjøter med **vanlig koblingsboks** uten produsentgodkjenning. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV05","sort_in_lesson":2,"question_id":"VV05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Feil** — **skjøting/klipping** av varmekabel **kun etter produsent og NEK 400-7-712**', true, 1),
    (q_id, 'B', 'OK hvis koblingsboksen er IP44', false, 2),
    (q_id, 'C', 'OK hvis du **regner Ib på nytt** etter kortere kabel', false, 3),
    (q_id, 'D', 'Gulvvarme trenger **ikke termostat** når kabelen er kort', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektrisk-oppvarming';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/elektrisk-oppvarming';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I **uoppvarmet kjeller** skal **varmekabel på vannrør** monteres. Eier vil bruke **samme romtermostat** som stuen. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV06","sort_in_lesson":3,"question_id":"VV06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Romtermostat i stue styrer **alle** varmekabler i huset', false, 1),
    (q_id, 'B', '**Egen frosttermostat** (rørtemp) — **frostbeskyttelse** er **ikke** romoppvarming', true, 2),
    (q_id, 'C', 'Dette er **gulvvarme** — koble til gulvføler i gangen', false, 3),
    (q_id, 'D', 'Dimensjoner **avtrekkskanal** for kjelleren først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektrisk-oppvarming';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/elektrisk-oppvarming';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Nytt bad** skal ha **gulvvarme under flis**. Hva beskriver et **typisk korrekt system** montøren skal planlegge?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV07","sort_in_lesson":4,"question_id":"VV07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Varmekabel alene — termostat er valgfritt', false, 1),
    (q_id, 'B', '**Panelovn** under servant — enklere enn gulv', false, 2),
    (q_id, 'C', '**Varmekabel + termostat med gulvføler + egnet såle/isolasjon** (dimensjonering av kurs → annen modul)', true, 3),
    (q_id, 'D', '**DALI-gateway** styrer gulvtemp standard i våtrom', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektrisk-oppvarming';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/elektrisk-oppvarming';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Hytta:** **2000 W panelovn** i stue og **500 W gulvvarme** i bad skal dokumenteres etter jobb. Lærlingen starter med **«Tåler 10 A kurs 2500 W?»** Hva er riktig **prioritet for varme-ventilasjon-pensum**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV08","sort_in_lesson":5,"question_id":"VV08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Full **Ib-beregning** — det er hovedoppgaven', false, 1),
    (q_id, 'B', '**COP** på varmepumpe før du ser anlegget', false, 2),
    (q_id, 'C', '**Dimensjon avtrekkskanal 125 mm** for hytta', false, 3),
    (q_id, 'D', '**Identifiser systemtype**, **termostat/føler** og **dokumenter effekt og type** — **dimensjonering** pekes til `installasjon` / `vekselstrom-effekt`', true, 4);

  -- varme-ventilasjon/ventilasjon-grunnlag (3 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ventilasjon-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/ventilasjon-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Bad** uten **mekanisk avtrekk** — eier har bare **lite vindu**. **Kondens** på speil og **mugg** i hjørne. Hva er montørens **mest relevante** elektriker-tiltak?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/ventilasjon-grunnlag/VV09","sort_in_lesson":1,"question_id":"VV09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Mekanisk avtrekk** (vifte) koblet riktig — **fukt ut**; **tilluft** via ventil/spalte', true, 1),
    (q_id, 'B', 'Regn **luftmengde 120 m³/h** med tabell — det er elektrikerens jobb', false, 2),
    (q_id, 'C', '**Varmepumpe** med høy **COP** fjerner fukt uten avtrekk', false, 3),
    (q_id, 'D', '**Tilluft er unødvendig** når avtrekk er kraftig nok', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ventilasjon-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/ventilasjon-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I **ny bolig** monteres **boligaggregat** med **varmegjenvinning**. VVS har planlagt kanaler. Hva beskriver **balansert ventilasjon** på pensum-nivå?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/ventilasjon-grunnlag/VV10","sort_in_lesson":2,"question_id":"VV10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kun avtrekksvifte** på bad — resten ordner seg via sprekker', false, 1),
    (q_id, 'B', '**Tilluft og avtrekk koordinert** — elektriker kobler aggregat; **luftmengde** er VVS', true, 2),
    (q_id, 'C', '**KNX-bus** styrer all ventilasjon — standard i bolig', false, 3),
    (q_id, 'D', 'Elektriker **dimensjonerer kanalnett** i **m³/h** etter TEK17-tabell', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ventilasjon-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/ventilasjon-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier spør: «Er **varmegjenvinner** det samme som **varmepumpe** på taket?» Hva er riktig svar?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/ventilasjon-grunnlag/VV11","sort_in_lesson":3,"question_id":"VV11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — begge har **COP** som må regnes', false, 1),
    (q_id, 'B', 'Ja — begge **kjører kuldekjøring** om vinteren', false, 2),
    (q_id, 'C', '**Nei — varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030', true, 3),
    (q_id, 'D', 'Nei — varmegjenvinner **slår av** behov for oppvarming helt', false, 4);

  -- varme-ventilasjon/styring-og-regulering (4 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-og-regulering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/styring-og-regulering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Gulvvarme bad** er koblet med **kun romtermostat i vegg** (ingen **gulvføler**). Eier klager: «**Gulvet blir for varmt**, men luften føles OK.» Hva er sannsynlig årsak?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/styring-og-regulering/VV12","sort_in_lesson":1,"question_id":"VV12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt til **høyere watt** kabel — mer effekt jevner ut', false, 1),
    (q_id, 'B', '**KNX-scene** «bad komfort» løser reguleringen', false, 2),
    (q_id, 'C', 'Regn **kWh-besparelse** med lavere setpunkt — da blir gulvet kaldere', false, 3),
    (q_id, 'D', '**Gulvføler/begrensning mangler** — **romføler alene** er **ofte utilstrekkelig** for gulvvarme', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-og-regulering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/styring-og-regulering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Hytta** står **tom** store deler av uken. Eier vil **senke strømregningen** uten å fryse innbo. Hvilket tiltak er **mest K06-relevant**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/styring-og-regulering/VV13","sort_in_lesson":2,"question_id":"VV13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Programmerbar termostat** med **natt-/bortesenkning** (f.eks. 15 °C borte, 21 °C ved ankomst)', true, 1),
    (q_id, 'B', 'Bytt **merke** på panelovn uten å endre innstillinger', false, 2),
    (q_id, 'C', 'Installer **KNX/DALI** for hele hytta', false, 3),
    (q_id, 'D', '**Høyere setpunkt** om vinteren — jevnere temperatur sparer alltid energi', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-og-regulering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/styring-og-regulering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Bolig — stue:** **Gammel termostat uten klokke** holder **22 °C hele døgnet**. Eieren våkner ofte **for varmt om natten** og vil **spare** uten å fryse om morgenen. Hva bør montøren anbefale?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/styring-og-regulering/VV14","sort_in_lesson":3,"question_id":"VV14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt til **lavere watt** panelovn — da brukes mindre strøm automatisk', false, 1),
    (q_id, 'B', '**Programmerbar termostat med natt senking** (lavere setpunkt når husstanden sover)', true, 2),
    (q_id, 'C', 'Regn **kWh** for ukeforbruk og sammenlign ovnmerker', false, 3),
    (q_id, 'D', '**KNX/DALI** er eneste løsning for temperaturstyring i bolig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-og-regulering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/styring-og-regulering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamensspørsmål-stil: «**KNX-termostat er standard** i norsk hytte — enkel termostat er utdatert.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/styring-og-regulering/VV15","sort_in_lesson":4,"question_id":"VV15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — **KNX** er **påkrevd** i TEK17 for bolig', false, 1),
    (q_id, 'B', 'Ja — **DALI** styrer **gulvvarme** som standard', false, 2),
    (q_id, 'C', '**Nei — enkel termostat og viftebryter er normalt pensum**; **KNX/DALI** er **modulgrense**', true, 3),
    (q_id, 'D', 'Montør må **alltid** programmere **bus** for panelovn', false, 4);

  -- varme-ventilasjon/feilsoking-varme-ventilasjon (3 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-varme-ventilasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/feilsoking-varme-ventilasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier ringer: «**Gulvvarme virker ikke.**» Montøren leser termostat: **setpunkt 20 °C**, **romtemperatur (romføler) 22 °C** — **ingen call for varme**. Første vurdering?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/feilsoking-varme-ventilasjon/VV16","sort_in_lesson":1,"question_id":"VV16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kabelbrudd** — bestill nytt gulv med en gang', false, 1),
    (q_id, 'B', '**Ib for liten** — regn dimensjonering på nytt', false, 2),
    (q_id, 'C', '**Varmepumpe defekt** — henvis til VVS', false, 3),
    (q_id, 'D', '**Termostat har oppnådd setpunkt** — **normal regulering**; sjekk **tidsprogram/føler** før utskifting av kabel', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-varme-ventilasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/feilsoking-varme-ventilasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Gulvvarme bad** — **jordfeilbryter** løser ut når gulvvarmen **slås på**. Forrige montør foreslår «**bytt til 30 mA** — da tripper den ikke». Montøren skal **stoppe**, **dokumentere symptomet** og vurdere **isolasjonsfeil** (måling → `maaling-feilsoking`). Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"varme-ventilasjon/feilsoking-varme-ventilasjon/VV17","sort_in_lesson":2,"question_id":"VV17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Stopp arbeid** — **dokumenter funn** og mistenkt **isolasjonsfeil** i kabel/fukt; **mål isolasjon** etter prosedyre — **ikke** «bytt RCD» alene', true, 1),
    (q_id, 'B', 'Bytt RCD til **300 mA** — da er problemet borte', false, 2),
    (q_id, 'C', 'Regn **cos φ** på varmekabel — feil effektfaktor', false, 3),
    (q_id, 'D', '**Dimensjon avtrekkskanal** — fukt kommer fra dårlig ventilasjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-varme-ventilasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/feilsoking-varme-ventilasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Bad-vifte** er **helt stille**. Eier sier det **ikke trengs luftskifte** — «jeg vasker sjelden.» Montøren skal feilsøke **elektrisk**. Første steg?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/feilsoking-varme-ventilasjon/VV18","sort_in_lesson":3,"question_id":"VV18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Mål **m³/h** med anemometer — elektriker-standard', false, 1),
    (q_id, 'B', '**Sjekk sikring, bryter og spenning** til motor — **systematisk** før du bytter vifte', true, 2),
    (q_id, 'C', '**COP** på ventilasjonsaggregat må være feil', false, 3),
    (q_id, 'D', '**KNX-gateway** må resettes', false, 4);

  -- varme-ventilasjon/eksamen-feil-varme (2 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-varme';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/eksamen-feil-varme';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Hvilken påstand er feil?**',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/eksamen-feil-varme/VV19","sort_in_lesson":1,"question_id":"VV19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Varmegjenvinning** kan redusere varmetap via **avtrekksluft**', false, 1),
    (q_id, 'B', '**Gulvvarme** i bad krever i **typisk løsning** **termostat med gulvføler**', false, 2),
    (q_id, 'C', '**Elektriker dimensjonerer alltid luftmengde i m³/h** for **boligaggregat**', true, 3),
    (q_id, 'D', '**Balansert ventilasjon** har **både tilluft og avtrekk**', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: varme-ventilasjon. Run phase2_varme_ventilasjon_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-varme';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: varme-ventilasjon/eksamen-feil-varme';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Nytt bad:** **800 W gulvvarme**, **avtrekksvifte**, **termostat med gulvføler**. Eier vil ha **lavt forbruk** og **godt inneklima**. Hvilket svar er **best K06-tiltak** (uten regning)?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/eksamen-feil-varme/VV20","sort_in_lesson":2,"question_id":"VV20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**KNX-programmering** er påkrevd', false, 1),
    (q_id, 'B', '**Regn kanal 160 mm** og trykkfall', false, 2),
    (q_id, 'C', '**Varmepumpe COP 3,5** før panelovn', false, 3),
    (q_id, 'D', '**Tidsprogram på gulvvarme** + **avtrekksvifte ved behov/fukt** — ikke **max drift 24/7**', true, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'varme-ventilasjon'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'varme-ventilasjon';
-- Expected: 20

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'varme-ventilasjon';
-- Expected: 80