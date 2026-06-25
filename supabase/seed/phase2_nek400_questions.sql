-- Phase 2 NEK 400 quiz questions
-- Source: docs/QUIZ_DRAFT_NEK400.md v1.0.1 · content_version 1.0.0
-- Run after phase2_nek400_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_nek400_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_nek400_seed.mjs

-- Preflight: fail fast if Phase 2 NEK 400 lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('nek-400-normer', 'fel-nek-forhold'),
    ('nek-400-normer', 'nek-struktur'),
    ('nek-400-normer', 'normkrav-praksis'),
    ('nek-400-normer', 'tabelloppslag-iz'),
    ('nek-400-normer', 'forlegning-faktorer'),
    ('nek-400-normer', 'nek-eksamen')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 NEK 400 lessons missing: %. Run phase2_nek400_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 NEK 400 seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'nek-400-normer';

  -- nek-400-normer/fel-nek-forhold (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-nek-forhold';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/fel-nek-forhold';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I regelverkshierarkiet for norske lavspenningsanlegg — hvilket lag kommer **directly under** FEL som standard metode for hvordan kravene oppfylles?',
    'FEL → NEK 400 → montørvalg → internkontroll. NEK er metode under FEL; internkontroll er bedriftens system — ikke normen.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N01","sort_in_lesson":1,"question_id":"N01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 400', true, 1),
    (q_id, 'B', 'Internkontroll', false, 2),
    (q_id, 'C', 'El-tilsynsloven', false, 3),
    (q_id, 'D', 'Produktdeklarasjon (CE-merking alene)', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-nek-forhold';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/fel-nek-forhold';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal legge ny kurs til garasje. Kollegaen sier: «Vi har alltid brukt 2,5 mm² og B16 — det holder.» Hva er riktig faglig svar?',
    '«Alltid 2,5 mm²» er ikke regelverksargument. FEL § 23 krever forsvarlig vern; NEK 400 kap. 52 / Tillegg 52B viser hvor mye kabelen tåler for aktuell forlegning.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/fel-nek-forhold/N02","sort_in_lesson":2,"question_id":"N02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Dimensjonering må dokumenteres med tabelloppslag etter NEK 400 — forlegning og omgivelsestemperatur avgjør Iz', true, 1),
    (q_id, 'B', 'Kollegaen har rett fordi garasje alltid er kald og kabelen tåler mer', false, 2),
    (q_id, 'C', 'FEL krever ikke dokumentasjon når det er en enkel garasjekurs', false, 3),
    (q_id, 'D', 'Bedriftens rutine «alltid 2,5 mm²» overstyrer NEK 400 hvis den er eldre enn normen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-nek-forhold';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/fel-nek-forhold';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva sier FEL § 10 om NEK 400?',
    '§ 10 gjør NEK 400 til forventet metode — ikke «valgfritt». Avvik er mulig, men da må tilsvarende sikkerhet dokumenteres.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N03","sort_in_lesson":3,"question_id":"N03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Installasjon etter NEK 400 oppfyller normalt FEL; avvik krever dokumentert tilsvarende sikkerhet', true, 1),
    (q_id, 'B', 'NEK 400 er valgfritt fordi § 10 tillater alle løsninger uten dokumentasjon', false, 2),
    (q_id, 'C', '§ 10 sier at kun NEK 400:2010 er gyldig metode', false, 3),
    (q_id, 'D', '§ 10 overfører FEL-krav til internkontrollforskriften', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-nek-forhold';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/fel-nek-forhold';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er riktig om internkontroll i forhold til FEL og NEK 400?',
    'Internkontroll = hvordan bedriften organiserer etterlevelse (rutiner, skjemaer). FEL og NEK definerer hva som skal oppfylles — rutiner kan være strengere, aldri slappere.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N04","sort_in_lesson":4,"question_id":"N04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Internkontroll er bedriftens system for å etterleve regelverket — den erstatter ikke FEL-krav', true, 1),
    (q_id, 'B', 'Internkontroll er det samme som samsvarserklæring til eier', false, 2),
    (q_id, 'C', 'Internkontroll gjelder bare høyspenning og ikke bolig', false, 3),
    (q_id, 'D', 'Internkontroll tillater lavere sikkerhet enn FEL hvis risiko vurderes lav', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-nek-forhold';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/fel-nek-forhold';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Byggherre spør: «Kan vi droppe NEK 400 og bare følge det dere gjør på andre jobber?» Hva svarer montøren faglig korrekt?',
    'Eksamensfelle: «vanlig praksis» ≠ regelverk. NEK er forventet metode (§ 10). Erfaring uten tabell/dokumentasjon holder ikke som FEL-argument.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N05","sort_in_lesson":5,"question_id":"N05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 400 er standard metode for FEL-oppfyllelse; avvik krever dokumentert tilsvarende sikkerhet — «slik vi alltid gjør» er ikke nok alene', true, 1),
    (q_id, 'B', 'Ja, vanlig praksis i bransjen erstatter normen når eier godkjenner muntlig', false, 2),
    (q_id, 'C', 'NEK 400 gjelder bare prosjektering, ikke utførelse', false, 3),
    (q_id, 'D', 'FEL krever kun at anlegget ser pent ut — metode er valgfri', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-nek-forhold';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/fel-nek-forhold';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Prosjekterende velger kabeldimensjon som avviker fra NEK 400-tabell. Hva krever FEL § 10 for at avviket er forsvarlig?',
    '§ 10: NEK er normal vei. Avvik krever dokumentert tilsvarende sikkerhet — ikke erfaring eller pris alene.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N06","sort_in_lesson":6,"question_id":"N06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Dokumentasjon som viser tilsvarende sikkerhet som ved NEK-metoden', true, 1),
    (q_id, 'B', 'Muntlig godkjenning fra byggherre', false, 2),
    (q_id, 'C', 'Ingenting — § 10 gir fritt valg uten dokumentasjon', false, 3),
    (q_id, 'D', 'At avviket er billigere enn tabell-løsningen', false, 4);

  -- nek-400-normer/nek-struktur (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-struktur';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-struktur';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvor i NEK 400:2022 finner du krav til våtrom (badekar og dusj)?',
    'NEK 400-7-701 = våtrom. **7-722** = elbillading (omdisponert i 2022). Kap. 43 = overstrømsvern, ikke soner.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N07","sort_in_lesson":1,"question_id":"N07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 400-7-701', true, 1),
    (q_id, 'B', 'NEK 400-7-722', false, 2),
    (q_id, 'C', 'NEK 400 kap. 43', false, 3),
    (q_id, 'D', 'NEK 400-6', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-struktur';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-struktur';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvor slår du normalt opp strømtålighet Iz for en kabel?',
    'Kap. **43** = vern · Kap. **52** / **Tillegg 52B** = kabel, forlegning og tabeller. Eksamensfelle: alt om kabel i kap. 43.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N08","sort_in_lesson":2,"question_id":"N08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 400 kap. 52 / Tillegg 52B', true, 1),
    (q_id, 'B', 'NEK 400 kap. 43', false, 2),
    (q_id, 'C', 'NEK 400 kap. 41', false, 3),
    (q_id, 'D', 'NEK 400-7-701', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-struktur';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-struktur';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket NEK 400-kapittel/del dekker jording og beskyttelsesledere (PE)?',
    '**54** = jording · **52** = ledningssystemer/tabell · **41** = beskyttelse mot sjokk · **400-6** = verifikasjon.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N09","sort_in_lesson":3,"question_id":"N09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kap. 54 (NEK 400-5)', true, 1),
    (q_id, 'B', 'Kap. 52', false, 2),
    (q_id, 'C', 'Kap. 41', false, 3),
    (q_id, 'D', 'NEK 400-6', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-struktur';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-struktur';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kunden vil ha utendørs stikk på terrasse. Montøren har funnet riktig kabeltverrsnitt i kap. 52, men ikke sjekket IP-grad. Hva mangler i tilnærmingen?',
    'Kapitteloversikt: kabel alene er ikke nok. Ytre påvirkning (512/522), RCD (41 + FEL § 21) og dokumentasjon/verifikasjon må med.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N10","sort_in_lesson":4,"question_id":"N10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Krav til ytre påvirkning (IP, fukt, UV) i NEK 400-5 kap. 512/522 — og jordfeilvern etter kap. 41', true, 1),
    (q_id, 'B', 'Kun større tverrsnitt — IP er valgfritt utendørs', false, 2),
    (q_id, 'C', 'Alt utendørs står i kap. 43', false, 3),
    (q_id, 'D', 'Terrasse er unntatt FEL fordi det er privat', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-struktur';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-struktur';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva dekker NEK 400-6?',
    'NEK 400-6 = verifikasjon (2022-struktur). Eldre betegnelse «400-61» er utdatert. Kobles til FEL § 12 ved ferdigstillelse.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/nek-struktur/N11","sort_in_lesson":5,"question_id":"N11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Verifikasjon og prøving av installasjon', true, 1),
    (q_id, 'B', 'Våtrom og dusjsoner', false, 2),
    (q_id, 'C', 'Solcelleanlegg', false, 3),
    (q_id, 'D', 'Valg av nettform og jordingssystem', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-struktur';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-struktur';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal prosjektere ladeboks i carport og slår opp NEK 400-7-701. Hva er feil?',
    '**7-701** = bad/dusj · **7-722** = elbillading. I eldre utgaver het våtrom 722 — på ELE3030 med 2022-struktur: skill 701 og 722.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N12","sort_in_lesson":6,"question_id":"N12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lading av elbil finnes i NEK 400-7-722 — 7-701 gjelder våtrom', true, 1),
    (q_id, 'B', 'Lading krever ingen norm — kun produktmanual', false, 2),
    (q_id, 'C', '7-701 dekker både bad og elbil', false, 3),
    (q_id, 'D', 'Carport er unntatt NEK 400', false, 4);

  -- nek-400-normer/normkrav-praksis (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'normkrav-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/normkrav-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken FEL-paragraf krever kontroll og prøving før nytt anlegg tas i bruk?',
    '**§ 12** = kontroll, samsvarserklæring, dokumentasjon. **§ 9** = ansvar (hvem skal sørge for etterlevelse) — ikke selve verifikasjonskravet.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N13","sort_in_lesson":1,"question_id":"N13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'FEL § 12', true, 1),
    (q_id, 'B', 'FEL § 9', false, 2),
    (q_id, 'C', 'FEL § 10', false, 3),
    (q_id, 'D', 'FEL § 27', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'normkrav-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/normkrav-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva handler FEL § 9 primært om?',
    '§ 9 = ansvar for etterlevelse og vedlikehold. Verifikasjon = § 12 + NEK 400-6. Eksamensfelle: forveksle § 9 og § 12.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N14","sort_in_lesson":2,"question_id":"N14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ansvar — hvem forskriften retter seg mot (eier, prosjekterende, utførende)', true, 1),
    (q_id, 'B', 'Krav til isolasjonsmåling ved ferdigstillelse', false, 2),
    (q_id, 'C', 'Tillatt spenningsfall i forbrukerens anlegg', false, 3),
    (q_id, 'D', 'Dispensasjon fra NEK 400', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'normkrav-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/normkrav-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I NEK 400-tekst: hva betyr formuleringen «bør»?',
    '**Skal** = obligatorisk i normen. **Bør** = anbefalt. På ELE3030: skille minimum (krav) fra god ekstra praksis.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N15","sort_in_lesson":3,"question_id":"N15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Anbefaling — avvik kan være mulig med begrunnelse; eksamen tester ofte minimum = «skal»', true, 1),
    (q_id, 'B', 'Det samme som juridisk plikt i FEL', false, 2),
    (q_id, 'C', 'Forbudt praksis', false, 3),
    (q_id, 'D', 'Kun relevant for høyspenning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'normkrav-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/normkrav-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Nytt bad er ferdig koblet. Montøren sier: «Det ser bra ut, RCD har testknapp — da er vi ferdige.» Hva mangler før overlevering?',
    '«Ser bra ut» er ikke verifikasjon. FEL § 12 krever kontroll og prøving. NEK 400-6 angir hva som skal testes. Samsvarserklæring ≠ internkontroll.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N16","sort_in_lesson":4,"question_id":"N16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Måling (isolasjon, PE-kontinuitet, RCD-funksjon), oppdatert dokumentasjon og samsvarserklæring etter FEL § 12', true, 1),
    (q_id, 'B', 'Kun muntlig bekreftelse til kunde', false, 2),
    (q_id, 'C', 'Ingenting — nytt utstyr trenger ikke verifikasjon', false, 3),
    (q_id, 'D', 'Kun internkontrollskjema i bedriften — ikke til eier', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'normkrav-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/normkrav-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er riktig skill mellom verifikasjon ved ferdigstillelse og periodisk elkontroll?',
    'Verifikasjon ved ferdigstillelse/endring = installatørens plikt (§ 12). NEK 405 = løpende kontroll av eksisterende anlegg — annet tidspunkt og formål.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N17","sort_in_lesson":5,"question_id":"N17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ferdigstillelse: FEL § 12 og NEK 400-6 · Periodisk kontroll: NEK 405 (eiers ansvar over tid)', true, 1),
    (q_id, 'B', 'Det er samme dokument og samme frekvens', false, 2),
    (q_id, 'C', 'Elkontroll erstatter samsvarserklæring', false, 3),
    (q_id, 'D', 'Verifikasjon er kun for industri — bolig er unntatt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'normkrav-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/normkrav-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren bytter én stikkontakt på eksisterende kurs i stue — «liten jobb». Må anlegget kontrolleres og dokumenteres etter endring?',
    'Eksamensfelle: «små jobber unntatt». § 12 gjelder ved endring. Omfanget av kontroll følger NEK 400-6, men plikten finnes.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N18","sort_in_lesson":6,"question_id":"N18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — FEL § 12 krever kontroll ved endring; ingen generelt unntak for «små» jobber', true, 1),
    (q_id, 'B', 'Nei — endring under én time er unntatt', false, 2),
    (q_id, 'C', 'Nei — kun nye anlegg omfattes', false, 3),
    (q_id, 'D', 'Kun hvis kunden betaler ekstra for måling', false, 4);

  -- nek-400-normer/tabelloppslag-iz (8 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'En oppvaskmaskin på dedikert kurs trekker 2300 W ved 230 V. Kursen har B10. Hva er riktig vurdering av Ib og In?',
    'Ib = 2300/230 = 10 A. In = 10 A (B10) ≥ Ib. Husk også Iz ≥ In — oppgaven tester Ib/In, ikke bare effektformel.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N19","sort_in_lesson":1,"question_id":"N19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ib ≈ 10 A · In = 10 A — dimensjonering OK for vern mot last (Iz må fortsatt kontrolleres)', true, 1),
    (q_id, 'B', 'Ib = 2300 A — B10 er for lite', false, 2),
    (q_id, 'C', 'In = 230 V — automat er feil type', false, 3),
    (q_id, 'D', 'Ib ≈ 10 A — B16 må alltid brukes på kjøkken', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Panelovn 5000 W, 230 V på kurs med 3G2,5 mm² i plastrør (Iz ≈ 21 A) og B20. Hva er hovedproblemet?',
    'Ib = 5000/230 ≈ 21,7 A. In = 20 A < Ib — vernet er **underdimensjonert** for lasten. Løsning: høyere In (med Iz ≥ In) eller redusere last — ikke bare «det holder litt over».',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N20","sort_in_lesson":2,"question_id":"N20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ib ≈ 21,7 A > In (20 A) — vern er for lite for lasten; dessuten må Ib ≤ In oppfylles', true, 1),
    (q_id, 'B', 'B20 er alltid riktig når Iz er 21 A', false, 2),
    (q_id, 'C', '5000 W tilsvarer 5000 A', false, 3),
    (q_id, 'D', 'Panelovn krever aldri egen kurs', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kjøkkenovn 6900 W, 230 V. Kabel 3G2,5 mm² i rør, Iz ≈ 21 A. Montøren setter B32 «for sikkerhets skyld». Hva er hovedfeilen?',
    'Ib = 6900/230 = 30 A. B32 → In = 32 A, men Iz = 21 A < 32 A. Vern utløser ikke før kabel overopphetes. Løsning: større kabel og/eller lavere In.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N21","sort_in_lesson":3,"question_id":"N21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ib ≈ 30 A — B32 har In > Iz (21 A): kabelen beskyttes ikke forsvarlig (brudd på Iz ≥ In)', true, 1),
    (q_id, 'B', 'B32 er alltid riktig på kjøkken', false, 2),
    (q_id, 'C', 'Ovner krever aldri tabelloppslag', false, 3),
    (q_id, 'D', 'Ib ≈ 3 A — B32 er for stort', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kurs med 3G2,5 mm² i rør (Iz ≈ 21 A) og B16 (In = 16 A). Montøren sjekker kun Iz ≥ In og konkluderer «OK». Lasten er **3800 W ved 230 V**. Hva er feil?',
    'Iz ≥ In alene er ikke nok. Ib = 3800/230 ≈ 16,5 A > 16 A. Full sjekk: Iz ≥ In ≥ Ib.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N22","sort_in_lesson":4,"question_id":"N22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ib ≈ 16,5 A > In (16 A) — vern er for lite selv om Iz ≥ In er oppfylt', true, 1),
    (q_id, 'B', 'Iz må alltid være lik Ib', false, 2),
    (q_id, 'C', '3800 W krever 400 V anlegg', false, 3),
    (q_id, 'D', 'B16 kan aldri brukes med 2,5 mm²', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'El-kjele 4600 W, 230 V skal kobles på kurs med 3G2,5 mm² i rør (Iz ≈ 21 A) og B16. Hva er riktig?',
    'Ib = 4600/230 = 20 A. In = 16 A < Ib — vern for lite (belastning > vern). Løsning: B20/B25 med bekreftet Iz ≥ In, ikke bare «det holder kortvarig».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N23","sort_in_lesson":5,"question_id":"N23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ib ≈ 20 A > In (16 A) — vern for lite; krev høyere In og bekreft Iz, eller dedikert kurs med riktig dimensjonering', true, 1),
    (q_id, 'B', 'B16 dekker alltid opptil 20 A last', false, 2),
    (q_id, 'C', '4600 W = 4600 A', false, 3),
    (q_id, 'D', 'Iz er irrelevant når vern er B- karakteristikk', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Varmtvannsbereder **7200 W, 230 V**. Kabel i plastrør ref. B. Veiledende tabell: 2,5 mm² ≈ 21 A · 4 mm² ≈ 28 A · 6 mm² ≈ 36 A. Hva er riktig dimensjonering?',
    'Ib = 7200/230 ≈ 31,3 A. 2,5 mm² (21 A) og 4 mm² (28 A) holder ikke for In ≥ Ib. 6 mm² (36 A) + B32 oppfyller Iz ≥ In ≥ Ib.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N24","sort_in_lesson":6,"question_id":"N24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '3G6 mm² og vern In ≥ 32 A (f.eks. B32) — Ib ≈ 31,3 A, Iz ≈ 36 A ≥ 32 A', true, 1),
    (q_id, 'B', 'Behold 3G2,5 mm² og sett B32', false, 2),
    (q_id, 'C', 'Behold 3G2,5 mm² og B16', false, 3),
    (q_id, 'D', '3G4 mm² og B25 — tilstrekkelig for 7200 W', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva beskriver symbolet Iz i kabeldimensjonering?',
    '**Ib** = last · **In** = vern · **Iz** = kabel etter tabell. Iz avhenger av tverrsnitt, materiale, isolasjon og forlegning.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N25","sort_in_lesson":7,"question_id":"N25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Maksimal strøm kabelen tåler etter tabell og forlegning', true, 1),
    (q_id, 'B', 'Belastningens strøm', false, 2),
    (q_id, 'C', 'Vernets nominelle strøm', false, 3),
    (q_id, 'D', 'Kortslutningsstrøm i transformator', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tabelloppslag-iz';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/tabelloppslag-iz';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren har B25 på 3G4 mm² i rør (Iz ≈ 28 A). Last Ib = 22 A. Er dimensjoneringen OK for strømføring?',
    'Ib 22 ≤ In 25 ≤ Iz 28. Alle ledd OK. Eksamensfelle: tro at «større vern = tryggere» uten å sjekke alle tre.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N26","sort_in_lesson":8,"question_id":"N26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — Ib 22 A ≤ In 25 A og Iz 28 A ≥ In 25 A (Iz ≥ In ≥ Ib oppfylt)', true, 1),
    (q_id, 'B', 'Nei — B25 krever alltid 6 mm²', false, 2),
    (q_id, 'C', 'Nei — Ib må alltid være lik In', false, 3),
    (q_id, 'D', 'Ja — In spiller ingen rolle når Iz er stor nok', false, 4);

  -- nek-400-normer/forlegning-faktorer (8 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Blant referansemetodene **A, B og C** for typisk boligforlegning — hvilken gir normalt **lavest** Iz for samme kabeltverrsnitt?',
    'Dårligst varmeavledning → lavest Iz (A). C gir typisk høyest blant A/B/C. Metode D (jord) har egen tabell — utenfor A/B/C-sammenligningen her.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N27","sort_in_lesson":1,"question_id":"N27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Metode A — innebygd i isolert vegg / over isolasjon', true, 1),
    (q_id, 'B', 'Metode B — i rør i vegg', false, 2),
    (q_id, 'C', 'Metode C — klamret i fri luft', false, 3),
    (q_id, 'D', 'A, B og C gir alltid identisk Iz', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er effektiv Iz når grunn-Iz fra tabell skal derates?',
    'Prosess: sted → referansemetode → tabell-Iz → multipliser faktorer → bruk i Iz ≥ In ≥ Ib.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N28","sort_in_lesson":2,"question_id":"N28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Effektiv Iz = tabell-Iz × alle relevante faktorer (gruppering, temperatur osv.)', true, 1),
    (q_id, 'B', 'Effektiv Iz = tabell-Iz + gruppering', false, 2),
    (q_id, 'C', 'Derating gjelder bare høyspenning', false, 3),
    (q_id, 'D', 'Effektiv Iz = In × Ib', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Fire 3G2,5 mm²-kurser ligger i samme stålrør. Tabell-Iz for én kabel alene ≈ 21 A. Grupperingsfaktor ≈ 0,65. Effektiv Iz ≈ 13,7 A. Hva er konsekvensen for B16 på alle kurser?',
    '21 × 0,65 ≈ 13,7 A. 13,7 < 16 A → B16 for stort for kabel i denne føringen. Løsning: færre kabler per rør, større tverrsnitt eller lavere In.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N29","sort_in_lesson":3,"question_id":"N29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B16 (In = 16 A) > effektiv Iz — vern er for stort; kabel beskyttes ikke forsvarlig i gruppen', true, 1),
    (q_id, 'B', 'B16 er alltid OK fordi hver kurs er 2,5 mm²', false, 2),
    (q_id, 'C', 'Gruppering gjelder bare industri', false, 3),
    (q_id, 'D', 'Effektiv Iz blir høyere med flere kabler', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kabel 3G2,5 mm² er lagt i isolert tak (referansemetode A). Montøren bruker Iz ≈ 21 A fra ref. B (rør i vegg). Hva er feil?',
    'Eksamensfelle: «rør = alltid B». Rør **i isolert** konstruksjon kan være A. Feil metode → feil Iz → feil vern.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N30","sort_in_lesson":4,"question_id":"N30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Feil referansemetode — innebygd i isolasjon gir lavere Iz enn ref. B; dimensjonering kan være for optimistisk', true, 1),
    (q_id, 'B', 'Tak er alltid ref. C', false, 2),
    (q_id, 'C', '2,5 mm² har samme Iz uansett', false, 3),
    (q_id, 'D', 'Metode A gir høyere Iz enn B', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilke **to** faktorer reduserer typisk Iz i praksis?',
    'Derating: temperatur (loft, teknisk rom, sol), gruppering, harmoniske (industri). Spenningssystem og verntype endrer ikke tabell-Iz direkte.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N31","sort_in_lesson":5,"question_id":"N31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Gruppering av kabler i samme føring og høy omgivelsestemperatur', true, 1),
    (q_id, 'B', 'Lav last og kort kurslengde', false, 2),
    (q_id, 'C', 'Grønn/gul PE-farge og 230 V nett', false, 3),
    (q_id, 'D', 'B-karakteristikk og jordet system', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kabel klamret direkte på betongvegg i teknisk rom (referansemetode C). Samme tverrsnitt som kabel i plastrør i vegg (ref. B). Hva er riktig om Iz?',
    'Bedre varmeavledning i fri luft/klamret (C) vs i rør (B). Samme kabel ≠ samme Iz overalt.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N32","sort_in_lesson":6,"question_id":"N32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ref. C gir normalt høyere Iz enn ref. B for samme tverrsnitt', true, 1),
    (q_id, 'B', 'Ref. C og B gir alltid identisk Iz', false, 2),
    (q_id, 'C', 'Ref. C gir lavere Iz fordi veggen er tykk', false, 3),
    (q_id, 'D', 'Referansemetode påvirker ikke Iz', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I næringsbygg mater montøren tre nye 3G2,5 mm²-kurser i eksisterende rør som allerede har to belastede kurser — totalt fem i samme føring. Hva må han vurdere?',
    '«Mater én rør til» uten reduksjon = klassisk brannrisiko. Fem kabler → sterkere derating enn én kabel alene.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N33","sort_in_lesson":7,"question_id":"N33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Grupperingsfaktor fra Tillegg 52B/52C — effektiv Iz reduseres; sjekk Iz ≥ In for alle kurser i gruppen', true, 1),
    (q_id, 'B', 'Ingenting — 2,5 mm² tåler 16 A uansett antall kabler', false, 2),
    (q_id, 'C', 'Kun spenningfall — gruppering er valgfritt', false, 3),
    (q_id, 'D', 'Bare hovedsikringen trenger dimensjonering', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forlegning-faktorer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/forlegning-faktorer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Utendørs kabel i lukket plastboks på sørvegg med direkte sol. Montøren velger Iz fra tabell for 25 °C omgivelse innendørs. Hva er risikoen?',
    'Utendørs ≠ alltid bedre kjøling. Temperaturderating og ytre påvirkning (kap. 512/522) må med i vurderingen.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N34","sort_in_lesson":8,"question_id":"N34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sol og lukket kapsling gir høyere temperatur → lavere effektiv Iz enn tabellverdi — dimensjonering for lav', true, 1),
    (q_id, 'B', 'Utendørs gir alltid bedre kjøling', false, 2),
    (q_id, 'C', 'Sol påvirker kun IP — ikke Iz', false, 3),
    (q_id, 'D', 'Kun UV-bestandighet er relevant', false, 4);

  -- nek-400-normer/nek-eksamen (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand om NEK 400 er **feil**?',
    'NEK er **norm/metode** — ikke lov. FEL er forskrift. Eksamensfelle #1 i modulen: «NEK = lov».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/nek-eksamen/N35","sort_in_lesson":1,"question_id":"N35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 400 er norsk lov på lik linje med straffeloven', true, 1),
    (q_id, 'B', 'NEK 400 er norm som viser hvordan FEL oppfylles', false, 2),
    (q_id, 'C', 'Avvik fra NEK krever dokumentert tilsvarende sikkerhet', false, 3),
    (q_id, 'D', 'NEK 400 brukes ved prosjektering, utførelse og verifikasjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren byttet B10 til B20 på stikkontaktkurs med 3G2,5 mm² i plastrør fordi vaskemaskinen «slår ut sikringen». Ib ved normal drift kan være 12–14 A. Iz ≈ 21 A. Hva er **hovedproblemet**?',
    'Iz ≥ In kan være oppfylt (21 ≥ 20), men hovedfeilen er prosess: In hevet uten årsakssøk. Brudd på god vernpraksis og FEL § 23-intensjon.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N36","sort_in_lesson":2,"question_id":"N36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Årsak til utløsning er ikke funnet — høyere In maskerer feil/overlast; løs feil, ikke skru opp vern blindt', true, 1),
    (q_id, 'B', '2,5 mm² tåler aldri 20 A under noen omstendighet', false, 2),
    (q_id, 'C', 'B20 er alltid riktig på vaskemaskin', false, 3),
    (q_id, 'D', 'FEL krever B10 på alle stikkontakter', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Anlegg er ferdig montert. Montøren overleverer muntlig «alt fungerer» uten målerapport eller samsvarserklæring. Hva er korrekt?',
    'Type 5-oppgave: verifikasjon + dokumentasjon. § 12 er juridisk plikt. NEK 400-6 sier hva som testes — FEL sier at det skal gjøres.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/nek-eksamen/N37","sort_in_lesson":3,"question_id":"N37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Brudd på FEL § 12 — kontroll, dokumentasjon og erklæring kreves før bruk', true, 1),
    (q_id, 'B', 'OK i bolig under 50 m²', false, 2),
    (q_id, 'C', 'Internkontrollskjema i bedriften erstatter overlevering til eier', false, 3),
    (q_id, 'D', 'Verifikasjon er NEK 400-6 alene — FEL har ingen krav', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvor finner du krav til IP-grad og ytre påvirkninger for utstyr og ledningssystemer i NEK 400:2022?',
    'IP og ytre påvirkning → del 5 (512 utstyr, 522 ledningssystemer). Ikke kap. 52 alene. 722 = elbillading.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N38","sort_in_lesson":4,"question_id":"N38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 400-5 kap. 512 / 522', true, 1),
    (q_id, 'B', 'Kun i NEK 400 kap. 43', false, 2),
    (q_id, 'C', 'NEK 400-7-722', false, 3),
    (q_id, 'D', 'FEL § 27', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Bereder **5500 W, 230 V**. Kabel **3G2,5 mm²** i plastrør (Iz ≈ 21 A). Montøren setter **B25**. Hva er hovedavviket?',
    'Ib ≈ 23,9 A ≤ In 25 A, men Iz 21 A < In 25 A. Iz ≥ In brutt — oppgrader kabel (f.eks. 4 mm²) eller lavere In med bekreftet Iz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N39","sort_in_lesson":5,"question_id":"N39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'In = 25 A > Iz ≈ 21 A — kabel beskyttes ikke forsvarlig', true, 1),
    (q_id, 'B', 'Ib ≈ 24 A — B25 er for lite vern', false, 2),
    (q_id, 'C', '5500 W krever alltid 6 mm² uten unntak', false, 3),
    (q_id, 'D', 'B25 kan aldri brukes på bereder', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: nek-400-normer. Run phase2_nek400_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'nek-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: nek-400-normer/nek-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren dimensjonerer lang kurs til garasje (45 m) med riktig Ib og Iz, men glemmer spenningfall. Hvilket regelverk inneholder krav om spenningsfall i forbrukerens anlegg?',
    'Topp 10-felle #10: spenningfall glemt. Strømføring (Iz) og spenningfall er **to** sjekker. FEL § 27 + NEK-beregning.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N40","sort_in_lesson":6,"question_id":"N40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'FEL § 27 — supplert av NEK 400 kap. 52 / beregning', true, 1),
    (q_id, 'B', 'FEL § 9', false, 2),
    (q_id, 'C', 'Internkontrollforskriften alene', false, 3),
    (q_id, 'D', 'Ingen krav — spenningfall er valgfritt i bolig', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'nek-400-normer'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'nek-400-normer';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'nek-400-normer';
-- Expected: 160