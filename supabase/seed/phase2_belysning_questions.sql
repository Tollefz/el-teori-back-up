-- Phase 2 Belysning quiz questions
-- Source: docs/QUIZ_DRAFT_BELYSNING_v1.0.1.md · content_version 1.0.1
-- Run after phase2_belysning_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_belysning_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_belysning_seed.mjs

-- Preflight: fail fast if Phase 2 Belysning lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('belysning', 'lys-grunnbegreper'),
    ('belysning', 'lyskilder'),
    ('belysning', 'plassering-dimensjonering'),
    ('belysning', 'styring-belysning'),
    ('belysning', 'feilsoking-belysning'),
    ('belysning', 'eksamen-feil-belysning')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Belysning lessons missing: %. Run phase2_belysning_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Belysning seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'belysning';

  -- belysning/lys-grunnbegreper (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lys-grunnbegreper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lys-grunnbegreper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier vil erstatte **5× 50 W halogen GU10** i stue med **5× 5 W LED**. Hun sier: «5 W er jo ingenting — blir det mørkere?» Armaturer har **~750 lm halogen** vs. **~500 lm LED** per punkt, men LED har **mye høyere lm/W**. Hva er riktig forklaring til kunden?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lys-grunnbegreper/BL01","sort_in_lesson":1,"question_id":"BL01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '5 W gir alltid mindre lys — hun må beholde halogen', false, 1),
    (q_id, 'B', 'Watt er det eneste som teller på merkeplate', false, 2),
    (q_id, 'C', 'Halogen er alltid lysere fordi den bruker mer strøm', false, 3),
    (q_id, 'D', '**Sammenlign lumen (lm) og lm/W** — LED kan gi **nok opplevd lys** til **langt lavere watt**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lys-grunnbegreper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lys-grunnbegreper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren monterer **800 lm downlight** i tak over **4 m kjøkkenbenk**. Eier klager: «Benken er mørk selv om lampen er kraftig.» Hva er **mest sannsynlig** forklaring?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL02","sort_in_lesson":2,"question_id":"BL02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '800 lm er for lite — bare watt kan løse det', false, 1),
    (q_id, 'B', 'Lux står på esken — lampen er feil merket', false, 2),
    (q_id, 'C', 'Candela og lux er det samme', false, 3),
    (q_id, 'D', '**Lux på benken** avhenger av **plassering og avstand** — lm fra kilden gir **ulike lux** på flaten', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lys-grunnbegreper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lys-grunnbegreper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kunde i **soverom** vil ha «**varmt og koselig lys**». Selger foreslår **8 W LED med 4000 K**. Hva bør montøren anbefale?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL03","sort_in_lesson":3,"question_id":"BL03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Lavere kelvin (ca. 2700–3000 K)** — «varmt lys» er **fargetemperatur**, ikke lav watt', true, 1),
    (q_id, 'B', '4000 K er alltid best i bolig', false, 2),
    (q_id, 'C', 'Varmt lys oppnås ved å velge lavest mulig watt', false, 3),
    (q_id, 'D', 'Kelvin må matche watt for at lampen skal virke', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lys-grunnbegreper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lys-grunnbegreper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Butikk vil **lyse opp maleri** på vegg — smal **spot** med **høy lysstyrke i sentrum** og **smal strålevinkel**. Hvilket begrep beskriver **styrke i retning**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL04","sort_in_lesson":4,"question_id":"BL04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Candela (cd)**', true, 1),
    (q_id, 'B', 'Lumen', false, 2),
    (q_id, 'C', 'Lux', false, 3),
    (q_id, 'D', 'lm/W', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lys-grunnbegreper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lys-grunnbegreper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Klesbutikk klager: «Fargene ser grå ut under nye LED — lyset er lyst nok.» Armaturer har **høy lm**, men **Ra 70**. Hva er sannsynlig årsak?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL05","sort_in_lesson":5,"question_id":"BL05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'For lav watt', false, 1),
    (q_id, 'B', '**Lav Ra (CRI)** — dårlig **fargegjengivelse** selv om lux/lm er OK', true, 2),
    (q_id, 'C', 'For høy kelvin alene kan aldri påvirke farge', false, 3),
    (q_id, 'D', 'Ra måles i watt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lys-grunnbegreper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lys-grunnbegreper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket utsagn om **lux (lx)** er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL06","sort_in_lesson":6,"question_id":"BL06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lux er total lysmengde fra pæren', false, 1),
    (q_id, 'B', 'Lux står alltid på emballasjen som hovedtall', false, 2),
    (q_id, 'C', '**Lux er belysningsstyrke på en flate** (lm/m²) — resultat av kilde og plassering', true, 3),
    (q_id, 'D', 'Lux og lumen er alltid like store tall', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lys-grunnbegreper';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lys-grunnbegreper';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærling sier: «Denne **6 W LED** er kaldere enn **60 W glødpære** fordi den bruker mindre strøm.» Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lys-grunnbegreper/BL07","sort_in_lesson":7,"question_id":"BL07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kelvin (K) bestemmer opplevd farge** — lav watt betyr ikke automatisk «varmere» lys', true, 1),
    (q_id, 'B', 'Lavere watt gir alltid lavere kelvin', false, 2),
    (q_id, 'C', 'Glødpære og LED kan ikke sammenlignes', false, 3),
    (q_id, 'D', '6 W kan ikke ha 2700 K', false, 4);

  -- belysning/lyskilder (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lyskilder';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lyskilder';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Verksted**: **500 W halogen arbeidslampe** skal byttes. Leverandør tilbyr **50 W LED arbeidslampe** merket **4500 lm** og **smal strålevinkel**. Montøren skal **kvalitativt** vurdere om erstatningen **dekker arbeidsområdet**. Hva er **riktig faglig tilnærming**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL08","sort_in_lesson":1,"question_id":"BL08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '50 W er for lite — halogen må beholdes', false, 1),
    (q_id, 'B', 'Regn månedlig kWh før valg', false, 2),
    (q_id, 'C', 'Watt er det samme når begge er merket 230 V', false, 3),
    (q_id, 'D', '**Sammenlign lm og lysfordeling/strålevinkel** — lm alene sier ikke om arbeidsflaten får nok lux', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lyskilder';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lyskilder';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Eldre kontorarmatur** uten merking: montøren ser **T8 rør** og **synlig starter** ved endekappen. Kunde vil bestille **LED-rør «direct fit»** uten videre info. Hva er riktig **før bestilling**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL09","sort_in_lesson":2,"question_id":"BL09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'LED-rør kan alltid byttes uten endring', false, 1),
    (q_id, 'B', '**Gammelt system med starter krever LED-kit/driver eller armaturbytte** — ikke «plug and play» uten sjekk', true, 2),
    (q_id, 'C', 'Bytt kun starter — da virker LED-rør', false, 3),
    (q_id, 'D', 'DALI-gateway må installeres først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lyskilder';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lyskilder';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ranger lyskilder etter **typisk lm/W** (høyest først) — montør-perspektiv:',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL10","sort_in_lesson":3,"question_id":"BL10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**LED → lysstoff (system) → halogen → glødpære**', true, 1),
    (q_id, 'B', 'Halogen → LED → glødpære → lysstoff', false, 2),
    (q_id, 'C', 'Glødpære → halogen → lysstoff → LED', false, 3),
    (q_id, 'D', 'Alle har samme lm/W', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lyskilder';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lyskilder';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren kobler **LED-panel med integrert driver** merket **«ikke dimbar»** på kurs med **dimmer**. På **fullt lys** er alt OK, men **dimmer på minimum** — **panel blinker av og på**. Hva er **mest sannsynlig** årsak?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL11","sort_in_lesson":4,"question_id":"BL11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'LED fungerer aldri på 230 V', false, 1),
    (q_id, 'B', 'For mange armaturer på kursen — regn Ib', false, 2),
    (q_id, 'C', '**Armatur er ikke dimbar** — dimmer på lav steg gir ustabilitet; velg **dimbar armatur** eller **fast kobling uten dimmer**', true, 3),
    (q_id, 'D', 'Alle LED er alltid dimbare', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lyskilder';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lyskilder';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Downlights **50 W halogen** montert **nær isolasjon** i tak. Hva er **sikkerhetsmessig** bekymring montøren må vurdere?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lyskilder/BL12","sort_in_lesson":5,"question_id":"BL12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Halogen gir ingen varme — isolasjon spiller ingen rolle', false, 1),
    (q_id, 'B', 'Kun RCD er relevant', false, 2),
    (q_id, 'C', '**Halogen gir høy varme** — **avstand til isolasjon/tre** etter regelverk', true, 3),
    (q_id, 'D', 'Bytt til lysstoff uten videre vurdering', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lyskilder';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lyskilder';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Facility sammenligner **T8 36 W lysstoff** med **36 W LED-armatur** — **samme merket watt**. Leder tror de er **like effektive**. Hva er riktig?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL13","sort_in_lesson":6,"question_id":"BL13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Sammenlign lm og lm/W** — LED-armatur har ofte **høyere lm/W** enn eldre T8-system', true, 1),
    (q_id, 'B', 'Samme watt = samme lm/W alltid', false, 2),
    (q_id, 'C', 'Lysstoff er alltid mer effektivt enn LED', false, 3),
    (q_id, 'D', 'Watt er samme som lumen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'lyskilder';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/lyskilder';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal bytte **T8 rør** med **LED-rør i samme armatur**. Hva må han **alltid** sjekke?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL14","sort_in_lesson":7,"question_id":"BL14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun at sokkel passer', false, 1),
    (q_id, 'B', 'At **DALI-gateway** finnes', false, 2),
    (q_id, 'C', 'At watt er identisk — da holder det', false, 3),
    (q_id, 'D', '**LED-rør krever riktig driver/kit** — **starter** fra gammelt rør er **feil løsning**', true, 4);

  -- belysning/plassering-dimensjonering (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'plassering-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/plassering-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Stue med god takbelysning** — eier klager at **lesehjørnet** er **for mørkt** til kveldslesing. Taklyset er **2700 K og jevnt** over rommet. Hva er **beste tiltak**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL15","sort_in_lesson":1,"question_id":"BL15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Øke watt på alle taklamper', false, 1),
    (q_id, 'B', 'Bytt til 5000 K i hele stuen', false, 2),
    (q_id, 'C', '**Tilføy lokal lese-/arbeidslys i sonen** — generell belysning erstatter ikke **oppgavebelyst** leseflate', true, 3),
    (q_id, 'D', 'Lux er lik overalt når lm er høy nok', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'plassering-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/plassering-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Bad**: eier vil ha **spotlight rett ned fra tak** midt foran speil. Montøren anbefaler **side- eller frontlys ved speil**. Hvorfor?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL16","sort_in_lesson":2,"question_id":"BL16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Spot i tak er alltid best i bad', false, 1),
    (q_id, 'B', '**Unngå skygge i ansikt** — side/front gir jevnere **ansiktsbelysning**', true, 2),
    (q_id, 'C', 'IP-krav forbyr all belysning i bad', false, 3),
    (q_id, 'D', 'Speil krever alltid 5000 K', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'plassering-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/plassering-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Næringsbygg**: etter **kontor-LED-ombygging** skal anlegget **overleveres til facility**. Hva bør montøren **minst** dokumentere (K08)?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/plassering-dimensjonering/BL17","sort_in_lesson":3,"question_id":"BL17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun muntlig gjennomgang', false, 1),
    (q_id, 'B', 'Bare total watt på hovedsikring', false, 2),
    (q_id, 'C', '**Armaturtype, antall, kelvin** i **kursfortegnelse/FDV** — ikke bare «lamper montert»', true, 3),
    (q_id, 'D', 'Full DALI-programmering er alltid påkrevd', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'plassering-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/plassering-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Verksted: montør plasserer **belysning bak** arbeidsbenk. Bruker klager på **skygge**. Hva var feil?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL18","sort_in_lesson":4,"question_id":"BL18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Lys skal være foran/for arbeidsflaten** — bak bruker gir skygge', true, 1),
    (q_id, 'B', 'For lav kelvin', false, 2),
    (q_id, 'C', 'For få candela', false, 3),
    (q_id, 'D', 'For høy Ra', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'plassering-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/plassering-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Butikk med høye hyller (3 m)** — **downlights i lavt tak** gir god belysning i **gang**, men **hyllene er mørke på bunnen**. Hva er riktig **dimensjoneringsprinsipp**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL19","sort_in_lesson":5,"question_id":"BL19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Regn lux med DIALux og memorér tabell', false, 1),
    (q_id, 'B', 'Øk watt på alle downlights til maks', false, 2),
    (q_id, 'C', '**Tilføy armaturer som lyser inn i hyllflatene / juster plassering** — generell gangbelysning lyser ikke **varer/flate**', true, 3),
    (q_id, 'D', 'Bytt til halogen for varmere farge', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'plassering-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/plassering-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva skiller **generell belysning** og **arbeidsbelysning** i praksis?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL20","sort_in_lesson":6,"question_id":"BL20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Generell er alltid sterkere enn arbeid', false, 1),
    (q_id, 'B', '**Arbeidsbelysning rettes mot oppgaveflaten** (benk, skrivebord) og er ofte **høyere nivå enn generell** i rommet', true, 2),
    (q_id, 'C', 'Det er samme krav overalt i bolig', false, 3),
    (q_id, 'D', 'Arbeidsbelysning gjelder bare utendørs', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'plassering-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/plassering-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Kontor** med **skjermarbeid**: ansatte klager på **blending** fra **downlights rett over pult**. Hva bør montøren vurdere **først**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL21","sort_in_lesson":7,"question_id":"BL21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Plassering og blendingsrisiko (UGR)** — **jevnere/indirekte** løsning fremfor spot rett i øyehøyde', true, 1),
    (q_id, 'B', 'Bytt til halogen for varmere lys', false, 2),
    (q_id, 'C', 'Øk watt til maks på alle armaturer', false, 3),
    (q_id, 'D', 'Regn lux med DIALux', false, 4);

  -- belysning/styring-belysning (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/styring-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Carport**: eier vil at **utelys** skal **på ved mørke og når noen kommer** — **ikke** på dagtid. Hvilken **kombinasjon** er riktig?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/styring-belysning/BL22","sort_in_lesson":1,"question_id":"BL22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Skumringssensor + PIR (kombisensor)** — **mørkt + bevegelse**', true, 1),
    (q_id, 'B', 'Kun trappeautomat', false, 2),
    (q_id, 'C', 'Kun manuell bryter', false, 3),
    (q_id, 'D', 'Skumringssensor inne i garasje', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/styring-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Stue med **dimmbare LED-downlights**. Eier har **gammel halogen-dimmer**. **Flimmer** og **summende**. Hva er riktig løsning?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL23","sort_in_lesson":2,"question_id":"BL23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt alle LED til halogen', false, 1),
    (q_id, 'B', '**Bytt til LED-kompatibel dimmer** (ofte **trailing edge**) — sjekk produsent', true, 2),
    (q_id, 'C', 'Installer DALI-gateway', false, 3),
    (q_id, 'D', 'Øk sikringen i tavlen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/styring-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Trapp i boligblokk**: lys skal **være på i 5 minutter etter at noen trykker bryter**, deretter av — **uavhengig av bevegelse** i trapperommet. Hvilken styring?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL24","sort_in_lesson":3,"question_id":"BL24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PIR alene', false, 1),
    (q_id, 'B', 'Skumringssensor', false, 2),
    (q_id, 'C', '**Trappeautomat (tidsstyring etter trykk)**', true, 3),
    (q_id, 'D', 'KNX-scene', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/styring-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Møterom**: facility kobler **trappeautomat** på **belysning**. Lys slås **av midt i presentasjon** fordi **ingen trykker bryter** på nytt. Hva var **feil produktvalg**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL25","sort_in_lesson":4,"question_id":"BL25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Trappeautomat er ulovlig i næring', false, 1),
    (q_id, 'B', '**Trappeautomat er laget for kort tid etter trykk** — møterom trenger **manuell bryter/dimmer** eller **justert tidsstyring**', true, 2),
    (q_id, 'C', 'Skumringssensor alene hadde løst det', false, 3),
    (q_id, 'D', 'Øk Ib på kursen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/styring-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal styre **fasadebelysning** som **kun skal lyse når det er mørkt ute**. Hvilken sensor?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/styring-belysning/BL26","sort_in_lesson":5,"question_id":"BL26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PIR inne i teknikkrom', false, 1),
    (q_id, 'B', '**Skumringssensor (fotocelle)** — måler **omgivelseslys**', true, 2),
    (q_id, 'C', 'Trappeautomat', false, 3),
    (q_id, 'D', 'Temperaturføler', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/styring-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærling spør: «Kan vi bruke **gammel leading-edge dimmer** på **nye LED-paneler** uten å sjekke?» Hva er riktig svar?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL27","sort_in_lesson":6,"question_id":"BL27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — alle dimmere er like', false, 1),
    (q_id, 'B', 'Ja — LED er alltid dimbar', false, 2),
    (q_id, 'C', 'Nei — LED krever alltid DALI', false, 3),
    (q_id, 'D', '**Nei — sjekk dimmerens LED-kompatibilitet og produsentanbefaling**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'styring-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/styring-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva gjør en **trappeautomat**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL28","sort_in_lesson":7,"question_id":"BL28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Detekterer bevegelse med infrarødt', false, 1),
    (q_id, 'B', '**Slår på lyset ved trykk og slår av etter innstilt tid**', true, 2),
    (q_id, 'C', 'Måler lux og slår på ved mørke', false, 3),
    (q_id, 'D', 'Styrer all belysning via DALI-bus', false, 4);

  -- belysning/feilsoking-belysning (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/feilsoking-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Kjøkken**: **3 av 6 LED downlights flimrer** på **dimmer**. Montøren kobler **én armatur direkte uten dimmer** — **fortsatt flimmer**. Hva sjekker han **neste**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL29","sort_in_lesson":1,"question_id":"BL29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Løse koblinger** i takboks og **armatur/driver** — feilen er **ikke bare dimmer**', true, 1),
    (q_id, 'B', 'Bytt sikring B16', false, 2),
    (q_id, 'C', 'Mål lux med luxmeter først', false, 3),
    (q_id, 'D', 'Installer KNX', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/feilsoking-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Én LED-armatur** lyser ikke — **resten på kursen OK**. Spenning **OK etter bryter**. Montøren bytter armatur med **kjent OK enhet** — **lyser**. Hva var **mest sannsynlig** feil?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL30","sort_in_lesson":2,"question_id":"BL30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Hovedsikring', false, 1),
    (q_id, 'B', '**Defekt armatur/driver** på den ene enheten', true, 2),
    (q_id, 'C', 'Feil i hele kabelen til huset', false, 3),
    (q_id, 'D', 'RCD er feil dimensjonert', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/feilsoking-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eldre **kontor**: **ett lysstoffrør blinker** og **halv mørk**. Nabo-rør lyser normalt. Første tiltak?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL31","sort_in_lesson":3,"question_id":"BL31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt alle armaturer i rommet', false, 1),
    (q_id, 'B', 'Bytt RCD', false, 2),
    (q_id, 'C', 'Regn Ib for kursen', false, 3),
    (q_id, 'D', '**Bytt defekt rør eller starter/driver på det ene armaturet**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/feilsoking-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Utendørs downlight** ved inngang — **RCD løser** når lyset **slås på** etter regnvær. Hva er **mest sannsynlig**?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL32","sort_in_lesson":4,"question_id":"BL32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'For mange watt på kursen', false, 1),
    (q_id, 'B', 'Feil kelvin valgt', false, 2),
    (q_id, 'C', '**Fukt/feil IP eller isolasjonssvikt** i armatur/kobling', true, 3),
    (q_id, 'D', 'PIR er feilkoblet — alltid bytt sensor', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/feilsoking-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**WC i næring**: **PIR** slår **av lyset** mens bruker **står stille** for lenge. Facility vil ha **mindre klager** uten å fjerne sparing. Hva er **beste** justering?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/feilsoking-belysning/BL33","sort_in_lesson":5,"question_id":"BL33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Fjern all automatikk', false, 1),
    (q_id, 'B', 'Bytt til DALI', false, 2),
    (q_id, 'C', 'Skru ned kelvin', false, 3),
    (q_id, 'D', '**Øk tidsforsinkelse** eller **kombiner med manuell override** — **PIR-tuning**, ikke bare bytte armatur', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'feilsoking-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/feilsoking-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Etter **dimmer-bytte** i bolig løser montøren **flimmer**. Eier ber om **skriftlig overlevering** til **forsikring**. Hva bør **noteres** (K08)?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/feilsoking-belysning/BL34","sort_in_lesson":6,"question_id":"BL34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun «jobb utført»', false, 1),
    (q_id, 'B', '**Dimmer-type (LED/trailing edge)** og **armatur** som ble testet OK', true, 2),
    (q_id, 'C', 'Full kWh-beregning for året', false, 3),
    (q_id, 'D', 'DALI-adresseliste', false, 4);

  -- belysning/eksamen-feil-belysning (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/eksamen-feil-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamen: «Hvilken påstand er **feil**?»',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/eksamen-feil-belysning/BL35","sort_in_lesson":1,"question_id":"BL35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'lm/W beskriver energieffektivitet for lyskilder', false, 1),
    (q_id, 'B', '4000 K er kjøligere enn 2700 K', false, 2),
    (q_id, 'C', 'Lux kan måles på arbeidsflaten', false, 3),
    (q_id, 'D', '**DALI er standard dimmer i norsk bolig**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/eksamen-feil-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Oppgave i **belysningsmodulen**: «**12 downlights à 7 W** + **under skap 20 W** — **holder B16?** Regn **Ib**.» Hva er riktig **modulmessig** respons?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/eksamen-feil-belysning/BL36","sort_in_lesson":2,"question_id":"BL36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Regn og svar B16 holder alltid', false, 1),
    (q_id, 'B', 'Dette er **K06** — velg LED', false, 2),
    (q_id, 'C', '**Peke til `installasjon` / `vekselstrom-effekt`** — **Ib-regning** er **modulgrense** i belysning-quiz', true, 3),
    (q_id, 'D', 'Svar med lux-tabell fra NS 8200', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/eksamen-feil-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Integrert scenario: **Kjøkken rehab** — eier vil ha **varmt lys**, **lavt forbruk**, **nok lys på benk**. Forslag: **8× 7 W LED 2700 K**, **dimmer**, **3 spots over benk**. Hvilket alternativ er **feil**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/eksamen-feil-belysning/BL37","sort_in_lesson":3,"question_id":"BL37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**2700 K** for varmt uttrykk i stue-sone', false, 1),
    (q_id, 'B', '**Ekstra punkter over benk** for arbeidslys', false, 2),
    (q_id, 'C', '**7 W LED** fremfor halogen for K06', false, 3),
    (q_id, 'D', '«Bytt til **50 W halogen** — varmere lys og lavere forbruk»', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/eksamen-feil-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamen — integrert stem: **Bad speil** · **4000 K downlight rett i tak** · **dimbar LED** · eier vil «**jevnt ansiktslys**». Hvilket **første grep** er **mest riktig** (L6)?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/eksamen-feil-belysning/BL38","sort_in_lesson":4,"question_id":"BL38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Vurder plassering (side/frontlys) og dimbarhet/K** — tak midt gir **skygge** uansett watt', true, 1),
    (q_id, 'B', 'Bytt til 2700 K alene — da er speil OK', false, 2),
    (q_id, 'C', 'Mål lux med luxmeter og slå opp NS-tabell', false, 3),
    (q_id, 'D', 'Regn Ib for speilkurs', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/eksamen-feil-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Oppgave viser **PIR i gang** og spør: «Hvor mye **kWh spares** per år med sensor vs. lyset alltid på?» Hvilken modul eier **regningen**?',
    'Se mikroleksjon etter quiz.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/eksamen-feil-belysning/BL39","sort_in_lesson":5,"question_id":"BL39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Belysning — sensor er K06', false, 1),
    (q_id, 'B', 'Kretsskjema — tegn PIR', false, 2),
    (q_id, 'C', 'Måling — mål strøm først', false, 3),
    (q_id, 'D', '**`vekselstrom-effekt` — E = P × t** — belysning eier **at sensor reduserer tid**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: belysning. Run phase2_belysning_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil-belysning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: belysning/eksamen-feil-belysning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Før svar på **belysningsoppgave** med **bryter, watt, lux og dimmer** i samme stem — hva er **steg 1** i L6-sjekklisten?',
    'Se mikroleksjon etter quiz.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/eksamen-feil-belysning/BL40","sort_in_lesson":6,"question_id":"BL40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Regn Ib med en gang', false, 1),
    (q_id, 'B', 'Velg høyest watt', false, 2),
    (q_id, 'C', '**Klassifiser: begrep / kilde / rom / styring / feil / modulgrense?**', true, 3),
    (q_id, 'D', 'Slå opp DALI-manual', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'belysning'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'belysning';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'belysning';
-- Expected: 160