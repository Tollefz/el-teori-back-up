-- Phase 2 Kretsskjema quiz questions
-- Source: docs/QUIZ_DRAFT_KRETSSKJEMA.md · content_version 1.0.1
-- Run after phase2_kretsskjema_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_kretsskjema_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_kretsskjema_seed.mjs

-- Preflight: fail fast if Phase 2 Kretsskjema lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('kretsskjemaer-symboler', 'enlinjeskjema'),
    ('kretsskjemaer-symboler', 'kursfortegnelse-dokumentasjon'),
    ('kretsskjemaer-symboler', 'elektriske-symboler'),
    ('kretsskjemaer-symboler', 'styrestromsskjema'),
    ('kretsskjemaer-symboler', 'feilsoking-skjema'),
    ('kretsskjemaer-symboler', 'tegning-eksamen')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Kretsskjema lessons missing: %. Run phase2_kretsskjema_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Kretsskjema seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'kretsskjemaer-symboler';

  -- kretsskjemaer-symboler/enlinjeskjema (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enlinjeskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/enlinjeskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier melder **ingen strøm på kjøkkenstikk**. Montøren åpner tavle — **tre gruppevern står ut**. Han slår opp **enlinjeskjema**: «Kjøkken stikk» = **K4 / B20** under **RCD 1**; «Kjøkken belysning» = **K5 / B16** under **RCD 2**. Hva er riktig **første faglige handling** med skjemaet?',
    'Skjemaet brukes til **kursidentitet**: K4/B20 er stikk-kursen. Vern som allerede står ut er avspente — montøren skal **identifisere riktig vern**, ikke slå av feil kurs. Plantegning viser **hvor**, ikke **hvilken kurs**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K01","sort_in_lesson":1,"question_id":"K01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Slå av **K5 / B16** — det er også kjøkken', false, 1),
    (q_id, 'B', '**Identifiser og bekreft K4 / B20** — vernet som hører til stikk-kursen, ikke nabo-kursen', true, 2),
    (q_id, 'C', 'Bytt **RCD 1** — flere vern står ut', false, 3),
    (q_id, 'D', 'Bruk **plantegning** for å finne hvor stikket sitter', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enlinjeskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/enlinjeskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal planlegge **utvidelse av gruppefordeling** og må vite **hvilke kurser som finnes**, **vern-hierarki** og **hovedstrømvei** fra inntak. Eier har **plantegning**, **kursfortegnelse** og **enlinjeskjema**. Hvilket dokument er **primært** for elektrisk kursoversikt?',
    '**Enlinjeskjema** viser **elektrisk logikk**: inntak → vern → kurser. Plantegning viser **plassering i bygg**. Kursfortegnelse **supplerer** med tabell — enlinje er primær grafisk oversikt.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K02","sort_in_lesson":2,"question_id":"K02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Enlinjeskjema**', true, 1),
    (q_id, 'B', 'Plantegning', false, 2),
    (q_id, 'C', 'Prisoverslag fra entreprenør', false, 3),
    (q_id, 'D', 'Intern HMS-sjekkliste', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enlinjeskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/enlinjeskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen sammenligner tavle og enlinjeskjema: **B16 for «Bad»** står **fysisk til høyre** for **B20 for «Kjøkken»**, men på tegningen er rekkefølgen **omvendt**. Elektrisk hierarki stemmer ellers. Hva er riktig?',
    'Enlinje viser **hierarki og kobling**, ikke nødvendigvis **fysisk plassering** på vern-skinne. Ved tvil: **merking, kursfortegnelse og måling** — ikke anta at venstre–høyre på papir = tavle.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K03","sort_in_lesson":3,"question_id":"K03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Tavlen er feil — rekkefølge skal alltid følge tegningen venstre–høyre', false, 1),
    (q_id, 'B', 'Enlinjeskjema er ugyldig når rekkefølge avviker', false, 2),
    (q_id, 'C', '**Elektrisk logikk og kursidentitet** på tegning er det viktige — fysisk rekkefølge på skinne **matcher ikke alltid** papiret', true, 3),
    (q_id, 'D', 'Montøren må tegne nytt skjema før service', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enlinjeskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/enlinjeskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal finne **hvilken klemme N og PE** skal på for **nytt stikk** — detaljert kobling mellom komponenter. Hvilket dokument slår han opp?',
    '**Enlinjeskjema** = oversikt per kurs. **Klemmedetalj** (N/PE på riktig klemme) ligger i **koblingsskjema**. Dette er Phase 2-dybde — ikke generell «hva er et skjema» (Phase 1).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K04","sort_in_lesson":4,"question_id":"K04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Enlinjeskjema alene', false, 1),
    (q_id, 'B', 'Kursfortegnelse alene', false, 2),
    (q_id, 'C', 'Samsvarserklæring', false, 3),
    (q_id, 'D', '**Koblingsskjema**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enlinjeskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/enlinjeskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Enlinjeskjema viser: **RCD 1 (30 mA)** beskytter **K3 Bad / B16** og **K4 Vaskerom / B16**. **RCD 2** dekker kjøkken og stue. **RCD 1 står ut**. Hva kan montøren **konkludere fra skjemaet**?',
    'Enlinje viser **hva RCD dekker**. RCD ut → alle kurser **under** den RCD-en er deaktiverte. MCB kan stå **inne** selv om kurs er spenningsløse — les **hierarki**, ikke bare «håndtak ut».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K05","sort_in_lesson":5,"question_id":"K05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun **Bad** er berørt — vaskerom har eget RCD', false, 1),
    (q_id, 'B', '**Bad og vaskerom** tilhører samme RCD-gruppe og er **spenningsløse** — kjøkken/stue kan fortsatt ha strøm', true, 2),
    (q_id, 'C', 'Alle kurser i huset er ute', false, 3),
    (q_id, 'D', '**B16 på Bad** har løst ut — RCD er uendret', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enlinjeskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/enlinjeskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Service på **garasjekurs**: merking på vern er **falmet og uleselig**. Eier vet bare «det er garasjen». Montøren har **kursfortegnelse** og **enlinjeskjema** i tavlemappen. Hva er riktig rekkefølge?',
    '**Kursidentifikasjon** via dokumentasjon før handling. Kursfortegnelse + enlinje kobler **romnavn → vern**. Måling kommer **etter** riktig kurs er funnet (måling-modul).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K06","sort_in_lesson":6,"question_id":"K06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Slå opp kursnavn «Garasje»** i kursfortegnelse/enlinje → identifiser **kursnr. og vern** → bekreft mot merking/tavle før avspenning', true, 1),
    (q_id, 'B', 'Slå av **nederste vern** i tavlen — garasje er ofte sist', false, 2),
    (q_id, 'C', 'Måle alle kurser med multimeter uten skjema', false, 3),
    (q_id, 'D', 'Be eier tegne **ny plantegning** først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enlinjeskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/enlinjeskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand om **enlinjeskjema og kursfortegnelse** er riktig?',
    '**Enlinje** = hierarki og hovedstrøm. **Kursfortegnelse** = rask tabell (nr, vern, kabel, rom). **Samsvarserklæring** er **eget** FEL-dokument — ikke erstatning for teknisk tegning.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K07","sort_in_lesson":7,"question_id":"K07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Enlinjeskjema **erstatter** kursfortegnelse fullt ut', false, 1),
    (q_id, 'B', 'Kursfortegnelse **erstatter** behovet for enlinjeskjema', false, 2),
    (q_id, 'C', 'De **supplerer** hverandre — grafisk oversikt og tabelloppslag', true, 3),
    (q_id, 'D', 'Bare **samsvarserklæring** trengs ved overlevering', false, 4);

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kursfortegnelse-dokumentasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/kursfortegnelse-dokumentasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved overlevering av **nytt bad** har eier **signert samsvarserklæring**, men **mangler kursfortegnelse og enlinjeskjema**. Montøren sier: «Samsvar er det viktigste — resten finner neste montør.» Hva er riktig?',
    '**Samsvarserklæring** = erklæring om krav oppfylt. **Kursfortegnelse + enlinje** = **teknisk innhold** montøren trenger i felt. K05/K08 krever **sporbar dokumentasjon** — ikke minimum «ett ark». (NEK-modulen eier FEL-hierarki-dybde.)',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K08","sort_in_lesson":1,"question_id":"K08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Montøren har rett — samsvarserklæring dekker alt', false, 1),
    (q_id, 'B', '**Kursfortegnelse alene** holder hvis merking i tavle er OK', false, 2),
    (q_id, 'C', 'Plantegning **erstatter** kursfortegnelse for bad', false, 3),
    (q_id, 'D', '**Ufullstendig pakke** — eier trenger **teknisk kursoversikt** (enlinje + kursfortegnelse) for service og sikkerhet, ikke bare samsvarserklæring', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kursfortegnelse-dokumentasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/kursfortegnelse-dokumentasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren feilsøker **stue-stikk**. Merking på vern i tavle: **«K2 Stue»**. **Kursfortegnelse** sier **K2 = Kjøkken / B20**. Enlinjeskjema stemmer med **kursfortegnelsen**. Hva er mest sannsynlig?',
    '**Merking i tavle** skal **matche** kursfortegnelse og enlinje. Avvik = **dokumentasjonsfeil** eller feil merking — farlig ved avspenning. Dette er **praktisk K05-dokumentasjon**, ikke NEK tabelloppslag.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K09","sort_in_lesson":2,"question_id":"K09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kursfortegnelsen er alltid feil når merking avviker', false, 1),
    (q_id, 'B', '**Merking i tavle følger ikke dokumentasjon** — oppdater merking eller dokumentasjon før service; ikke gjett kurs', true, 2),
    (q_id, 'C', 'Stue og kjøkken er alltid samme kurs', false, 3),
    (q_id, 'D', 'Slå av **alle vern** i tavlen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kursfortegnelse-dokumentasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/kursfortegnelse-dokumentasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket dokument er typisk en **tabell** med kolonner for **kursnr., kursnavn, vern, kabeltype og rom**?',
    '**Kursfortegnelse** = tabelloppslag. **Enlinjeskjema** = grafisk. **Plantegning** = fysisk plassering. Skiller dokument**type**, ikke FEL § 12-hierarki (NEK-modul).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K10","sort_in_lesson":3,"question_id":"K10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kursfortegnelse**', true, 1),
    (q_id, 'B', 'Samsvarserklæring', false, 2),
    (q_id, 'C', 'Plantegning', false, 3),
    (q_id, 'D', 'Arbeidstidsliste', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kursfortegnelse-dokumentasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/kursfortegnelse-dokumentasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren har lagt **ny kurs til garasje** med **B16** og oppdatert **kobling i tavle**. Eier spør om papirer er i orden. Hva **må** være oppdatert i dokumentasjonspakken?',
    'Ved **endring** skal **teknisk dokumentasjon** og **fysisk merking** følge anlegget. Målerapport og revidert samsvar kan kreves ved omfang — minimum er **sporbar kobling** kurs ↔ vern.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K11","sort_in_lesson":4,"question_id":"K11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun kvittering fra materialhandelen', false, 1),
    (q_id, 'B', 'Bare muntlig «alt OK» til eier', false, 2),
    (q_id, 'C', '**Enlinjeskjema, kursfortegnelse og merking i tavle** — konsistent med nytt kurs «Garasje»', true, 3),
    (q_id, 'D', 'Kun **intern HMS-sjekkliste** i bedriften', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kursfortegnelse-dokumentasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/kursfortegnelse-dokumentasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er **målerapport / verifikasjonsprotokoll** primært?',
    '**Målerapport** = **resultater** (isolasjon, RCD-test, kontinuitet). **Enlinje/kursfortegnelse** = **hva som er bygget**. Ulike roller i pakken — detaljer i måling-modulen.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K12","sort_in_lesson":5,"question_id":"K12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Erstatning for enlinjeskjema', false, 1),
    (q_id, 'B', 'Plantegning over rom', false, 2),
    (q_id, 'C', 'Prisoverslag', false, 3),
    (q_id, 'D', '**Dokumentasjon av måleresultater** etter kontroll — bevis på verifikasjon, ikke kursoversikt', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kursfortegnelse-dokumentasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/kursfortegnelse-dokumentasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ansvarlig montør overleverer **intern bedrifts-sjekkliste** (HMS) som eneste papir til eier etter **totalrenovering av el-anlegg**. Eier skal bruke dokumentasjonen ved **fremtidig service**. Hva mangler?',
    '**Internkontroll** (bedrift) ≠ **overleveringsdokumentasjon** (eier). Kretsskjema-modulen fokuserer på **tegningstyper og praktisk pakke** — NEK-modulen eier **FEL § 12 vs § 10**-hierarki.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K13","sort_in_lesson":6,"question_id":"K13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ingenting — internkontroll er nok for eier', false, 1),
    (q_id, 'B', '**FEL-relevant dokumentasjonspakke** til eier: bl.a. enlinje, kursfortegnelse, samsvarserklæring — intern HMS **erstatter ikke** installasjonstegning', true, 2),
    (q_id, 'C', 'Bare plantegning fra arkitekt', false, 3),
    (q_id, 'D', 'Zs-beregning for hele anlegget', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kursfortegnelse-dokumentasjon';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/kursfortegnelse-dokumentasjon';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Arkitekt har sendt **plantegning** med stikk og lamper tegnet inn i **soverom**. Montøren skal **verifisere hvilket vern** som beskytter soverom-kursen. Hvilket dokument trenger han?',
    'Plantegning svarer på **hvor** — ikke **hvilken kurs/vern**. **Enlinje + kursfortegnelse** for kursidentitet. Zs og Iz hører **jording** og **vern** — modulgrense.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K14","sort_in_lesson":7,"question_id":"K14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Enlinjeskjema** (ev. supplert med kursfortegnelse)', true, 1),
    (q_id, 'B', 'Plantegning alene', false, 2),
    (q_id, 'C', 'Jordingsberegning Zs', false, 3),
    (q_id, 'D', 'Vern-tabell In/Iz for B-karakteristikk', false, 4);

  -- kretsskjemaer-symboler/elektriske-symboler (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-symboler';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/elektriske-symboler';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'På eldre koblingsskjema ser symbolet ut som **automatsikring**, men det står **«30 mA»** og **«RCD»** i notat. Montøren skal bestille erstatningskomponent. Hva bestiller han?',
    'Eldre tegninger kan ha **avvikende symbol**. **30 mA + RCD** = jordfeilvern — ikke overstrømsvern alene. **MCB ≠ RCD** (symbolforståelse, ikke verndimensjonering).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K15","sort_in_lesson":1,"question_id":"K15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B16 MCB uten jordfeilfunksjon', false, 1),
    (q_id, 'B', 'Hovedsikring gG', false, 2),
    (q_id, 'C', '**Jordfeilautomat (RCD)** — les **funksjon og merking**, ikke bare ikonform', true, 3),
    (q_id, 'D', 'PLS-modul', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-symboler';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/elektriske-symboler';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'To ledere **krysser** på tegningen **uten nodeprikk** (punkt). Hva betyr det normalt i koblingsskjema?',
    '**Nodeprikk** = felles punkt. Kryss **uten** prikk = ofte **ikke koblet** — klassisk eksamensfelle. Phase 1 introduserte strømvei; Phase 2 tester **tegningslesing**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K16","sort_in_lesson":2,"question_id":"K16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ledere er **alltid** koblet ved kryss', false, 1),
    (q_id, 'B', 'Det er alltid **PE-forbindelse**', false, 2),
    (q_id, 'C', '**Parallell kurs** er opprettet', false, 3),
    (q_id, 'D', '**Ingen elektrisk forbindelse** ved krysset — kobling krever **nodeprikk** eller tydelig T', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-symboler';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/elektriske-symboler';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Koblingsskjema viser: **L → bryter → lampe → N**, **PE** direkte til lampe. Bryteren står **åpen**. Hva skjer med lampen?',
    '**Serie** bryter–lampe: åpen bryter = brutt strømvei. Phase 1 Q19 handlet om **plassering i L** — her testes **lesing av symbolrekke** på tegning.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K17","sort_in_lesson":3,"question_id":"K17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Lampen får ikke strøm** — bryter i serie bryter strømveien', true, 1),
    (q_id, 'B', 'Lampen lyser via PE', false, 2),
    (q_id, 'C', 'Lampen lyser — N leder strøm forbi bryter', false, 3),
    (q_id, 'D', 'Vern i tavle må stå ut for at lampen slukker', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-symboler';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/elektriske-symboler';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren bytter komponent i tavle etter skjema. Han tar **MCB** fra hylla fordi symbolet «så likt ut», men kursen skal ha **RCD-beskyttelse** ifølge enlinje. Hva var feilen?',
    '**Symbolforståelse** i praksis — feil komponent gir feil beskyttelse. Ib/Zs hører **vern/jording** — ikke denne modulen.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K18","sort_in_lesson":4,"question_id":"K18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Enlinjeskjema trengs aldri ved komponentbytte', false, 1),
    (q_id, 'B', '**Forvekslet MCB- og RCD-symbol/funksjon** — ulike vern med ulike formål', true, 2),
    (q_id, 'C', 'Han skulle regnet **Ib** først', false, 3),
    (q_id, 'D', 'Han skulle målt **Zs** før bytte', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-symboler';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/elektriske-symboler';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvorfor skal **PE** være med på koblingsskjema for **klasse I-stikk**?',
    '**Symbol L/N/PE** på tegning — montøren skal **ikke** koble N på PE-klemme. Dyp **jordingsmotstand/Zs** hører jording-modulen; her: **symbol → riktig klemme**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K19","sort_in_lesson":5,"question_id":"K19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PE er valgfritt i bolig', false, 1),
    (q_id, 'B', 'PE er **reserve fase** ved høy last', false, 2),
    (q_id, 'C', '**PE gir feilstrømvei** til jord — skal kobles til jordterminal, **ikke** byttes med N', true, 3),
    (q_id, 'D', 'PE erstatter RCD', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-symboler';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/elektriske-symboler';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamen viser **bolig-scenario** med symboler for **stikk, lampe og bryter**. Ett svaralternativ viser **motorstarter / star-delta**. Hva gjør kandidaten?',
    'Modulscope: **ELE3030 bolig/næring** — motor, PLS, star-delta er **distraktorer**. Symboloppgaven handler om **stikk/lampe/bryter**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K20","sort_in_lesson":6,"question_id":"K20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Velger motorstarter — garasje har ofte motor', false, 1),
    (q_id, 'B', 'Velger **PLS-trinn** — moderne bolig', false, 2),
    (q_id, 'C', 'Velger **frekvensomformer**', false, 3),
    (q_id, 'D', '**Avviser industridistraktor** — oppgaven er enkel bolig/næring, ikke motorstyring', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-symboler';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/elektriske-symboler';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Enlinjeskjema viser **én kurs B20** som grener til **to stikk** i stua. Hvordan er stikkene koblet elektrisk?',
    '**Parallell** = vanlig for flere uttak på **samme kurs**. Serie ville gi uvanlig spenningsdeling mellom stikk. Les **enlinje-gren**, ikke romstørrelse.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K21","sort_in_lesson":7,"question_id":"K21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Parallelt** på samme kurs — begge får spenning fra B20', true, 1),
    (q_id, 'B', 'Serie — det andre stikket virker bare når første er i bruk', false, 2),
    (q_id, 'C', 'Hvert stikk har eget hovedvern på enlinje', false, 3),
    (q_id, 'D', 'Stikk kobles kun via styrestrømsskjema', false, 4);

  -- kretsskjemaer-symboler/styrestromsskjema (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styrestromsskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/styrestromsskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Trappelys** i blokk **lyser ikke**. **B16** står **inne**. Montøren har målt **230 V L–N** på kurs ved tavle. Enlinjeskjema viser kurs «Trappelys felles». Hvilket dokument bør han slå opp **neste**?',
    '**Vern inne + spenning ved tavle + ingen lys** → tenk **styre** (bryter, trappautomat, brudd i styreleder) — ikke bytt B16 blindt. Måling av punkter hører måling-modul — **dokumentvalg** testes her.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K22","sort_in_lesson":1,"question_id":"K22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Plantegning for å finne trapp', false, 1),
    (q_id, 'B', '**Styrestrømsskjema / detaljkobling** — trappbrytere og trappautomat', true, 2),
    (q_id, 'C', 'Prisliste for nye lamper', false, 3),
    (q_id, 'D', 'Zs-tabell for kursen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styrestromsskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/styrestromsskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier trykker **dørklokke** — **ingen lyd**. **Ringespole-kurs** har **intakt vern** og spenning ved tavle. Hva er mest sannsynlig fokus for feilsøking?',
    '**Kraft = enlinje/vern OK**. **Styre = signal til ringespole**. Ingen motor-dimensjonering — symbolnivå dørklokke (L4). Unngår motor/PLS-distraktorer.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K23","sort_in_lesson":2,"question_id":"K23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt hoved-RCD for hele huset', false, 1),
    (q_id, 'B', 'Dimensjoner **star-delta** for ringespole', false, 2),
    (q_id, 'C', 'Regn **motorstrøm** for klokke', false, 3),
    (q_id, 'D', '**Styrekrets** — trykkknapp, ledning eller ringespole — **ikke** hovedstrøm-vern i tavle', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styrestromsskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/styrestromsskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'To **trappbrytere** skal styre **ett trappelys** (trappelys-logikk). Hvilket dokument viser **bryterkoblingen** best?',
    '**Enlinje** viser at kurs «Trappelys» finnes — **styrelogikk** (to brytere) ligger i **styrestrømsskjema**. Skille **kraft vs. styre** er L4-kjerne.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K24","sort_in_lesson":3,"question_id":"K24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Styrestrømsskjema** / detaljkobling', true, 1),
    (q_id, 'B', 'Enlinjeskjema alene', false, 2),
    (q_id, 'C', 'Kursfortegnelse alene', false, 3),
    (q_id, 'D', 'Samsvarserklæring', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styrestromsskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/styrestromsskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamen: «Lys på **trapp** virker ikke. Vern står.» Ett svar er **«installer frekvensomformer»**. Hva er riktig vurdering av svaret?',
    '**Modulgrense L4:** avvis **motor/PLS/VFD** i bolig-trapp-scenario. Riktig spor: **styrestrømsskjema** og enkel logikk.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K25","sort_in_lesson":4,"question_id":"K25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Riktig — trapp trenger alltid VFD', false, 1),
    (q_id, 'B', 'Riktig — star-delta er minimum', false, 2),
    (q_id, 'C', 'Riktig — PLS er standard i bolig', false, 3),
    (q_id, 'D', '**Feil distraktor** — enkel bolig trappelys: **styre/bryter/trappautomat**, ikke motorstyring', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styrestromsskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/styrestromsskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket spørsmål passer best til **enlinjeskjema** — ikke styrestrømsskjema?',
    '**Enlinje** = kursoversikt og vern. **Styre** = bryterlogikk/spole. **Koblingsskjema** = klemmer. Dokumentvalg-tabell fra L4.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K26","sort_in_lesson":5,"question_id":"K26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '«Hvordan trappbryter A og B kobles?»', false, 1),
    (q_id, 'B', '«Hvilken klemme får N på stikk 3?»', false, 2),
    (q_id, 'C', '«Hvilken spole aktiverer ringespolen?»', false, 3),
    (q_id, 'D', '**«Hvilke kurser finnes i tavle og hvilket vern beskytter dem?»**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styrestromsskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/styrestromsskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Utelys** styres av **fotocelle** som **aktiverer kontaktor/spole** om kvelden. Enlinjeskjema viser kurs «Utebelysning / B16». Lyset kommer ikke på — vern står. Hvor leter montøren **etter skjema**?',
    '**Kontaktor/spole** = styre aktiverer kraft. Enlinje bekrefter **kurs og vern** — **styrelogikk** for fotocelle i styreskjema. Ikke dimensjonering (vern-modul).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K27","sort_in_lesson":6,"question_id":"K27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bare i **prisliste** for armatur', false, 1),
    (q_id, 'B', '**Styrestrømsskjema** — fotocelle, spole og kontakt — kraftkurs kan være OK', true, 2),
    (q_id, 'C', 'Jordingsberegning Zs', false, 3),
    (q_id, 'D', 'Iz-tabell for kabeldimensjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styrestromsskjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/styrestromsskjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen sier: «All **styrestrøm** i bolig er **24 V** — derfor trenger vi ikke lese styreskjema.» Hva er riktig?',
    '**230 V styre** (bryter i fase) er vanlig i enkel bolig. SELV/PELV har egne regler — oversikt på ELE3030. **Styreskjema** kan være **nødvendig for service** — ikke «valgfritt overalt».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K28","sort_in_lesson":7,"question_id":"K28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Feil** — mange enkle installasjoner har **230 V bryterstyrt** styre; styreskjema kan fortsatt være nødvendig', true, 1),
    (q_id, 'B', 'Riktig — 24 V er alltid brukt i Norge', false, 2),
    (q_id, 'C', 'Riktig — styre finnes bare i industri', false, 3),
    (q_id, 'D', 'Riktig — enlinjeskjema erstatter alltid styre', false, 4);

  -- kretsskjemaer-symboler/feilsoking-skjema (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-skjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/feilsoking-skjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD 1 står ut**. **Bad (B12)** og **vaskerom (B16)** er **spenningsløse** — vern kan stå **inne**. **Kjøkken virker**. Montøren har enlinjeskjema og kursfortegnelse tilgjengelig. Hva er **første steg**?',
    '**Skjemaførst:** RCD ut + flere kurser spenningsløse → les **hva RCD dekker** (L1/L5). Eliminasjon (f.eks. frakoble last) **før** RCD-bytte. Megger-prosedyre = måling-modul.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K29","sort_in_lesson":1,"question_id":"K29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt **RCD 1** umiddelbart', false, 1),
    (q_id, 'B', 'Start med **stikk på kjøkken** — nærmest tavle', false, 2),
    (q_id, 'C', '**Les enlinje** — hvilke kurser **RCD 1** dekker; eliminer feil på felles gruppe før komponentbytte', true, 3),
    (q_id, 'D', 'Megger **hele huset** uten plan', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-skjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/feilsoking-skjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Hele huset er mørkt** — ingen kurser virker. Eier antar «bad-RCD er defekt». Montøren finner **hovedvern/inntak står ut** på enlinjeskjema. Hvor starter feilsøkingen **logisk**?',
    '**Symptom bredde** → **hierarki øverst**. Hovedvern ut = ikke start på stikk/RCD-gruppe nederst. Selektivitetsberegning = vern-modul.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K30","sort_in_lesson":2,"question_id":"K30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt **30 mA RCD på bad** først', false, 1),
    (q_id, 'B', '**Hoved/inntak på enlinje** — start **øverst** i hierarki, ikke nederst på bad', true, 2),
    (q_id, 'C', 'Plantegning for soverom', false, 3),
    (q_id, 'D', 'Regn **selektivitet** mellom B16 og B20', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-skjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/feilsoking-skjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I **soverom** virker **taklampe**, men **stikk** er døde. **Ett fysisk rom**. Montøren slår opp enlinjeskjema. Hva er riktig **antagelse**?',
    '**Enlinje** avslører **logiske kurser** — belysning og stikk er ofte **splittet**. Ikke anta felles vern. Neste: identifiser **stikk-kurs** spesifikt.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K31","sort_in_lesson":3,"question_id":"K31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Samme vern må alltid dekke lys og stikk i samme rom', false, 1),
    (q_id, 'B', 'Plantegning viser hvilket vern som skal av', false, 2),
    (q_id, 'C', '**Lys og stikk kan være separate kurser** — les enlinje for **to vern**, ikke én', true, 3),
    (q_id, 'D', 'Må alltid bytte RCD', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-skjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/feilsoking-skjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal feilsøke **død kurs** uten å ha sett skjema. Kollegaen sier: «Bare bytt vernet — det står jo ut.» Dokumentasjon ligger i **tavlemappen**. Hva bør montøren gjøre?',
    '**Skjema reduserer feil kurs og feil diagnose** — erstatter **ikke** måling/FSE. Symptombehandling (bytt vern) uten skjema = typisk feltfeil (L5/L6 top 10).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K32","sort_in_lesson":4,"question_id":"K32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Slå opp enlinje/kursfortegnelse først** — bekreft riktig kurs og hierarki; unngå å bytte feil vern eller overse felles RCD-problem', true, 1),
    (q_id, 'B', 'Bytt vern uten skjema — raskere', false, 2),
    (q_id, 'C', 'Skjema **erstatter** spenningsprøver — ikke mål', false, 3),
    (q_id, 'D', 'Kun plantegning er nødvendig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-skjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/feilsoking-skjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand om **skjema og måling** er riktig?',
    '**Skjemaførst, måling etter** (modulgrense mot måling-modul). Skjema viser **hva du skal slå av** — ikke at det er trygt å røre ledere uten **spenningsprøver**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K33","sort_in_lesson":5,"question_id":"K33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Skjema gjør **spenningsprøver unødvendige**', false, 1),
    (q_id, 'B', '**Skjema først** (finn kurs/vern) → **avspenning og måling** etterpå — skjema og måling **supplerer** hverandre', true, 2),
    (q_id, 'C', 'Skjema **erstatter** FSE', false, 3),
    (q_id, 'D', 'Måling uten skjema er alltid best når dokument finnes', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-skjema';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/feilsoking-skjema';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD 1 står ut** (Bad + vaskerom). **Kursfortegnelse** viser **vaskemaskin på vaskerom-kurs**. Montøren **frakobler maskin**, slår inn **RCD 1** — den **holder**. Hva er riktig **neste steg**?',
    '**Skjemabasert eliminasjon:** kursfortegnelse + enlinje → frakoble dokumentert last → test RCD. Funn skal **dokumenteres** (K05). Målemetode hører måling-modul — **diagnose via skjema** testes her.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K34","sort_in_lesson":6,"question_id":"K34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt RCD 1 — den er defekt', false, 1),
    (q_id, 'B', '**Feil sannsynligvis på maskin eller stikk** — dokumenter funn; deretter **måling/reparasjon** på aktuell kurs (måling-modul)', true, 2),
    (q_id, 'C', 'Oppdater bare muntlig til eier — papir unødvendig', false, 3),
    (q_id, 'D', 'Ignorer skjema — maskin var tilfeldig', false, 4);

  -- kretsskjemaer-symboler/tegning-eksamen (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tegning-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/tegning-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamen: «**Hvilken påstand om dokumentasjon er FEIL?**» Fire alternativer. Hvilket svar **møter du mest sannsynlig** som riktig (dvs. den **feil** påstanden)?',
    '**Type 6 — feil påstand:** samsvarserklæring = **erklæring**, ikke tegning. Enlinje/kobling = **teknisk innhold**. Klassisk L6-oppgave — skiller **dokumenttype**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K35","sort_in_lesson":1,"question_id":"K35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Enlinjeskjema viser **elektrisk kursoversikt**', false, 1),
    (q_id, 'B', 'Kursfortegnelse er **tabell** med vern og kabel', false, 2),
    (q_id, 'C', 'Plantegning viser **fysisk plassering**', false, 3),
    (q_id, 'D', '**«Samsvarserklæring viser detaljert kobling klemme for klemme»**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tegning-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/tegning-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Sensor spør: «Oppgaven handler om **hvilket dokument** montøren skal bruke.» Kandidaten vurderer alternativene. Hvilket svar er **typisk distraktor** som skal **elimineres først**?',
    '**Modulgrense L6:** Zs, jordelektrode, TN/TT-dybde = **jording-modul**. Oppgave om **tegning** → eliminer **beregning/måling**-svar. Sjekkliste steg 4: eliminer feil modul.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K36","sort_in_lesson":2,"question_id":"K36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Enlinjeskjema', false, 1),
    (q_id, 'B', 'Koblingsskjema', false, 2),
    (q_id, 'C', '**Jordingsmotstand Zs** — når spørsmålet er **dokumenttype/tegning**', true, 3),
    (q_id, 'D', 'Styrestrømsskjema', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tegning-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/tegning-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Oppgave: «Montøren trenger **oversikt over vern og kurser** i nytt næringsbygg.» Kandidaten velger **plantegning** fordi «det er en tegning». Hva er feilen?',
    '**Top 10 feil #1:** plantegning ≠ kretsskjema. **Impulssvar** under tidspress — L6 sjekkliste: **spørsmålstype først**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K37","sort_in_lesson":3,"question_id":"K37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Plantegning er **alltid riktig** for alt', false, 1),
    (q_id, 'B', 'Enlinjeskjema viser romplassering', false, 2),
    (q_id, 'C', '**Plantegning viser hvor** — ikke **elektrisk hierarki**; velg **enlinjeskjema**', true, 3),
    (q_id, 'D', 'Prisoverslag er bedre', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tegning-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/tegning-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket tema hører **primært** til en **annen modul** — ikke kretsskjemaer?',
    '**Vern-selektivitet** eier In, Iz, karakteristikk. Kretsskjema kan **lese In på tegning** — ikke **dimensjonere** vern. Modulgrense-tabell L6.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K38","sort_in_lesson":4,"question_id":"K38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Enlinjeskjema vs. plantegning', false, 1),
    (q_id, 'B', '**B/C/D-karakteristikk og In/Iz-valg**', true, 2),
    (q_id, 'C', 'Symbol for RCD', false, 3),
    (q_id, 'D', 'Kursfortegnelse ved overlevering', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tegning-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/tegning-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren fant **løs klemme** på kurs identifisert via enlinje. Han strammet og **målte OK**. Eier takker — montøren kjører videre uten papir. Hva mangler **faglig**?',
    '**Skjema + reparasjon + måling + dokumentasjon** — L5/L6. Feil funnet ≠ ferdig uten papir. Verifikasjonsdetaljer i måling/NEK — **dokumentasjonsplikt** testes her.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K39","sort_in_lesson":5,"question_id":"K39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ingenting — feil er fikset', false, 1),
    (q_id, 'B', 'Bytt alltid hoved-RCD etter reparasjon', false, 2),
    (q_id, 'C', 'Tegn ny **plantegning** for huset', false, 3),
    (q_id, 'D', '**Dokumenter reparasjon og verifikasjon** — serviceprotokoll / oppdater merking ved behov (K05, FEL § 12)', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: kretsskjemaer-symboler. Run phase2_kretsskjema_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tegning-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: kretsskjemaer-symboler/tegning-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamenssammensatt oppgave: «**Ingen lys i trapp**, vern **inne**, **230 V ved tavle** på kurs. Hva er **beste kombinasjon** av dokument og handling?»',
    '**Sammensatt L6-scenario:** symptom + dokument + handling. **Kraft OK, vern inne, ingen lys** = **styre** (L4). Eliminer plantegning, vern-bytte uten diagnose, jording-beregning.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K40","sort_in_lesson":6,"question_id":"K40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Styrestrømsskjema** → feilsøk bryter/trappautomat — **ikke** bytt vern blindt', true, 1),
    (q_id, 'B', 'Plantegning → finn trapp → ferdig', false, 2),
    (q_id, 'C', 'Bytt B16 → alltid løser trapp', false, 3),
    (q_id, 'D', 'Regn Zs → deretter jordelektrode', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'kretsskjemaer-symboler'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'kretsskjemaer-symboler';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'kretsskjemaer-symboler';
-- Expected: 160