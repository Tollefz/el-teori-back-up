-- Phase 2 Vekselstrøm quiz questions
-- Source: docs/QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md · content_version 1.0.1
-- Run after phase2_vekselstrom_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_vekselstrom_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_vekselstrom_seed.mjs

-- Preflight: fail fast if Phase 2 Vekselstrøm lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('vekselstrom-effekt', 'strom-spenning-effekt'),
    ('vekselstrom-effekt', 'ohms-lov-praksis'),
    ('vekselstrom-effekt', 'effekt-energi-virkningsgrad'),
    ('vekselstrom-effekt', 'enfase-trefase'),
    ('vekselstrom-effekt', 'cos-fi-reaktiv-effekt'),
    ('vekselstrom-effekt', 'eksamen-feil')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Vekselstrøm lessons missing: %. Run phase2_vekselstrom_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Vekselstrøm seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'vekselstrom-effekt';

  -- vekselstrom-effekt/strom-spenning-effekt (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'strom-spenning-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/strom-spenning-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen måler **L–N** på stikkontakt med multimeter i **AC-modus** og leser **228 V**. Eier spør: «Er det nesten 325 V som står i læreboka?» Hva er riktig forklaring?',
    '**230 V** (ca.) på nett er **effektivverdi**. Toppspensning ≈ 230 × 1,41 ≈ **325 V** — brukes **ikke** i montør-beregning av effekt. Dette er **RMS i regning**, ikke måleprosedyre (Måling-modulen).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS01","sort_in_lesson":1,"question_id":"VS01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — 325 V er driftsspenningen montøren skal regne med', false, 1),
    (q_id, 'B', '**228 V er RMS (effektivverdi)** — det multimeteret viser ved nett · **325 V ≈ toppverdi** (√2 × RMS), ikke grunnlag for P = U × I', true, 2),
    (q_id, 'C', '228 V betyr at anlegget er DC', false, 3),
    (q_id, 'D', 'RMS gjelder bare trefase — stikk er alltid toppverdi', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'strom-spenning-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/strom-spenning-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ny **speilovn bad**: merkeplate **2750 W, 230 V AC**, cos φ = 1. Montøren vurderer **dedikert B16-kurs** uten annen stor last. Hva er riktig strømvurdering?',
    'I = P/U = 2750/230 ≈ **12,0 A**. Scenarioet tester **AC-effektregning** — ikke vern-karakteristikk (B/C) eller Iz-tabell (NEK).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS02","sort_in_lesson":2,"question_id":"VS02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'I ≈ 6,5 A — B10 holder', false, 1),
    (q_id, 'B', 'I ≈ 9,5 A — B13 er nok', false, 2),
    (q_id, 'C', '**I ≈ 12,0 A** — **B16** er riktig In-nivå for dedikert kurs (Ib ≈ 2750/230)', true, 3),
    (q_id, 'D', 'I ≈ 17,5 A — krever B20', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'strom-spenning-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/strom-spenning-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal koble **24 V DC styring** fra solcellesystem og **230 V AC varmekabel** samme dag. Lærlingen sier: «Begge er spenning — samme regler.» Hva er riktig?',
    'AC vs. DC er **første skille** på ELE3030. Dette er **ikke** «hva er en volt» (Phase 1), men **felt-tolkning** i montasje.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS03","sort_in_lesson":3,"question_id":"VS03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — Ohms lov er identisk uten hensyn til AC/DC', false, 1),
    (q_id, 'B', '24 V er farligere enn 230 V fordi det er likstrøm', false, 2),
    (q_id, 'C', 'Styrespenning kan måles med samme **P = U × I** uten å lese merkeplate', false, 3),
    (q_id, 'D', '**230 V nett er AC (50 Hz)** · **24 V batteri/solcelle er DC** — **ulike felt, ulike formler/kontekst** for sikker jobb', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'strom-spenning-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/strom-spenning-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Varmtvannsbereder** merket **3000 W, 230 V AC**. Multimeter under drift: **U = 228 V AC**, **I = 12 A**. Hva er **beregnet effekt**?',
    'Resistiv AC-last: **P = U × I** med **RMS**. cos φ ≈ 1 for ovn/bereder — cos φ kommer i L5 for motor.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS04","sort_in_lesson":4,"question_id":"VS04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**P ≈ 2736 W** (228 × 12) — noe under merkeplate pga. målt U', true, 1),
    (q_id, 'B', 'P = 3000 W uansett måling', false, 2),
    (q_id, 'C', 'P = 228 / 12 ≈ 19 W', false, 3),
    (q_id, 'D', 'P kan ikke beregnes uten cos φ på varmebereder', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'strom-spenning-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/strom-spenning-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen skal sjekke om **2 kW varmefolie** kan på **egen B16** (230 V AC, cos φ = 1, ingen annen last). Hva er riktig konklusjon?',
    'I = 2000/230 ≈ **8,7 A**. Sammenligning **Ib vs. In** på oversikt — **Iz-tabell** hører til NEK/vern-modul.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS05","sort_in_lesson":5,"question_id":"VS05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'I ≈ 17 A — B16 er for lite', false, 1),
    (q_id, 'B', '**I ≈ 8,7 A** — **OK** på B16 alene (Ib under In = 16 A)', true, 2),
    (q_id, 'C', 'I ≈ 4,3 A — B10 er nok', false, 3),
    (q_id, 'D', 'Må regne med 400 V fordi anlegget er trefase', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'strom-spenning-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/strom-spenning-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Norsk fordelingsnett har frekvens **50 Hz**. Hva er **perioden T** for én full sinussyklus?',
    'T = 1/f = 1/50 = **0,02 s**. Ele3030 tester **Hz vs. A** — ikke bare «50 Hz finnes» (Phase 1).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS06","sort_in_lesson":6,"question_id":"VS06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '0,50 s', false, 1),
    (q_id, 'B', '0,05 s', false, 2),
    (q_id, 'C', '**0,02 s** (20 ms)', true, 3),
    (q_id, 'D', '50 s', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'strom-spenning-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/strom-spenning-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand om **resistiv AC-last** (ovn, varmekabel) er riktig?',
    'For ren motstand er **RMS** grunnlaget for **P, I, U**-regning. **Målemodus/CAT** er Måling-modulens ansvar.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS07","sort_in_lesson":7,"question_id":"VS07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'P = U × I gjelder bare likestrøm', false, 1),
    (q_id, 'B', 'Toppspensning skal brukes i P-beregning', false, 2),
    (q_id, 'C', '50 Hz betyr at effekten er null halve tiden', false, 3),
    (q_id, 'D', '**P ≈ U × I** med **RMS-verdier** av U og I', true, 4);

  -- vekselstrom-effekt/ohms-lov-praksis (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/ohms-lov-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Garasje:** varmeovn **3000 W, 230 V**. **25 m kurs 3G1,5**. Under drift: **U ved tavle = 230 V**, **U ved ovn = 218 V**, **I ved ovn = 12,4 A**. Merkeplate-R ≈ **17,6 Ω**. Hva er mest sannsynlig?',
    '**R = U_nom²/P** fra merkeplate er fast referanse. Lavere U ved ovn med normal tavle-U → **spenningsfall**. Ikke identisk med Phase 1 «2000 W / 205 V»-scenario.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS08","sort_in_lesson":1,"question_id":"VS08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Spenningsfall i kurs** — ovn trolig OK · sjekk kabeldimensjon og klemmer', true, 1),
    (q_id, 'B', 'Ovnen har intern feil — bytt umiddelbart', false, 2),
    (q_id, 'C', '218 V beviser løs nøytral — start med N–PE (jording-modul)', false, 3),
    (q_id, 'D', 'R = 218/12,4 er riktig merkeplate-R for all fremtidig regning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/ohms-lov-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Varmeovn **2300 W, 230 V** — **R = 23,0 Ω** (fra merkeplate). Ved ovn måles **U = 210 V** under drift. Hva er **I og P**?',
    '**Fast R fra merkeplate:** I = U/R = 210/23 ≈ **9,1 A** · P = U × I ≈ **1910 W**. Spenningsfall reduserer **både I og P**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS09","sort_in_lesson":2,"question_id":"VS09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'I = 10 A · P = 2300 W', false, 1),
    (q_id, 'B', '**I ≈ 9,1 A** · **P ≈ 1910 W**', true, 2),
    (q_id, 'C', 'I = 210/230 = 0,91 A', false, 3),
    (q_id, 'D', 'I = 23 A · P = 4410 W', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/ohms-lov-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier: «Det står 230 V på multimeteret — ovnen må være feil.» Montøren målte **L–N uten last**. Under full ovnlast faller U til **212 V**. Hva burde montøren ha gjort annerledes?',
    '**Spenningsfall** vises under **last**. Ulastet 230 V kan skjule kabel-/klemmeproblem. **Zs** er utenfor denne modulen.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS10","sort_in_lesson":3,"question_id":"VS10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Måle DC i stedet for AC', false, 1),
    (q_id, 'B', 'Måle kun strøm — spenning er irrelevant', false, 2),
    (q_id, 'C', '**Måle under last** når symptom er «svak varme»', true, 3),
    (q_id, 'D', 'Regne Zs før spenning (jording-modul)', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/ohms-lov-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved feilsøking finner montøren **R ≈ 0,2 Ω** mellom L og N i en kurs (normal last frakoblet). **U ≈ 230 V**. Hva forventes?',
    '**Lav R → høy I** — kortslutningsbilde. **Utløsningstid/Ik** utdypes i vern/jording — her: **Ohm-konsekvens**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS11","sort_in_lesson":4,"question_id":"VS11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'I ≈ 0 A — lav R er bra isolasjon', false, 1),
    (q_id, 'B', 'Vern løser aldri ved lav R', false, 2),
    (q_id, 'C', 'P = 0 W uansett', false, 3),
    (q_id, 'D', '**I blir svært høy (I = U/R)** — **vern skal løse raskt** · jobb avspente', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/ohms-lov-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'To **ovner på samme 230 V kurs** (parallell) er begge på. Hva gjelder for **spenning og strøm**?',
    'Stikk på samme kurs er **parallell** — **samme U**, **I summeres** til Ib. Dyp serie/parallell-regning er Phase 1 — her: **feltforståelse**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS12","sort_in_lesson":5,"question_id":"VS12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Samme U (≈230 V) over hver** · **total I er sum** av greinstrømmer', true, 1),
    (q_id, 'B', 'Strømmen er lik i begge ovner alltid', false, 2),
    (q_id, 'C', 'Spenningen deles — hver får 115 V', false, 3),
    (q_id, 'D', 'Kun serie-kobling brukes i boligstikk', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/ohms-lov-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvordan finner montøren **R** fra **merkeplate** (230 V, P watt, cos φ = 1)?',
    'Fra P = U²/R følger **R = U²/P**. Dette er **Phase 2 spenningsfall-modell** — ikke generell «finn R» uten kontekst (Phase 1).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS13","sort_in_lesson":6,"question_id":"VS13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'R = P / U', false, 1),
    (q_id, 'B', '**R = U² / P**', true, 2),
    (q_id, 'C', 'R = U × I uten måling', false, 3),
    (q_id, 'D', 'R = √3 × U / P', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov-praksis';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/ohms-lov-praksis';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Varmeovn har **fast R fra merkeplate**. **U faller** fra 230 V til 210 V ved ovn. Hva skjer med **P**?',
    'Ved **samme R** gir lavere U **lavere I og P** — symptom «ovn varmer dårlig».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS14","sort_in_lesson":7,"question_id":"VS14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'P uendret — merkeplate bestemmer', false, 1),
    (q_id, 'B', 'P stiger fordi U synker', false, 2),
    (q_id, 'C', '**P faller** (P = U²/R eller P = U × I)', true, 3),
    (q_id, 'D', 'P kan ikke endres uten cos φ', false, 4);

  -- vekselstrom-effekt/effekt-energi-virkningsgrad (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi-virkningsgrad';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/effekt-energi-virkningsgrad';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Garasje B16** (230 V). Samtidig drift:

| Last | P | cos φ |
|------|:-:|:-:|
| Varmeovn | 2000 W | 1,0 |
| Avtrekksvifte | 400 W | 0,85 |
| LED-armatur | 60 W | 1,0 |

Hva er **Ib** (ca.)?',
    'Motor: I = 400/(230×0,85) ≈ **2,0 A**. **Ikke** identisk Phase 1 «2370 W stue sum» — her **cos φ** i Ib.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS15","sort_in_lesson":1,"question_id":"VS15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '8,7 A — kun ovn teller', false, 1),
    (q_id, 'B', '10,3 A — sum P / U uten cos φ', false, 2),
    (q_id, 'C', '14,5 A — over B16', false, 3),
    (q_id, 'D', '**≈ 11,0 A** — **OK** mot B16 (8,7 + 2,0 + 0,3 A)', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi-virkningsgrad';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/effekt-energi-virkningsgrad';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Varmtvannsbereder 2,5 kW** kjører **2 timer per dag**. Hva er **daglig energiforbruk**?',
    '**E = P × t** med **kW × h = kWh**. Skiller **W** (effekt) og **kWh** (energi) — Phase 2 med **AC-kontekst**, ikke bare formel uten enhetssjekk.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS16","sort_in_lesson":2,"question_id":"VS16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**5 kWh/dag** (2,5 kW × 2 h)', true, 1),
    (q_id, 'B', '2,5 kWh/dag', false, 2),
    (q_id, 'C', '5 kW/dag', false, 3),
    (q_id, 'D', '2500 kWh/dag', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi-virkningsgrad';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/effekt-energi-virkningsgrad';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Avtrekksvifte:** merkeplate **P_in = 500 W**, **η = 75 %** (motor). Hva er **mekanisk nyttig effekt P_ut**?',
    '**Motor-η:** P_ut = η × P_in. **Ikke** bland med K06 «10 W LED vs. 60 W glød» (energieffektivitet).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS17","sort_in_lesson":3,"question_id":"VS17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '500 W — merkeplate er alltid ut', false, 1),
    (q_id, 'B', '**375 W** (0,75 × 500)', true, 2),
    (q_id, 'C', '625 W', false, 3),
    (q_id, 'D', '75 W', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi-virkningsgrad';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/effekt-energi-virkningsgrad';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier vil **senke strømregningen** i stue. Samme **bruktid per dag**. Hvilken anbefaling følger **K06 energieffektivitet**?',
    '**Lavere P** over samme tid → **lavere kWh**. Dette er **K06**, ikke motor-η. Vern-dimensjon uten lastendring løser ikke forbruk.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS18","sort_in_lesson":4,"question_id":"VS18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Øk termostat på panelovn', false, 1),
    (q_id, 'B', 'Bytt B16 til B20 «for sikkerhet»', false, 2),
    (q_id, 'C', '**Erstatt 60 W glød med 10 W LED** der lux-behovet dekkes', true, 3),
    (q_id, 'D', 'Skru opp effekt på varmeovn for kortere tid', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi-virkningsgrad';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/effekt-energi-virkningsgrad';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Kjøkken B20** — oppgaven antar **samtidig** bruk: vannkoker **2200 W**, micro **900 W**, kaffemaskin **1000 W** (cos φ = 1). Hva er **Ib**?',
    'Sum P = 4100 W · Ib = 4100/230 ≈ **17,8 A** < 20 A. Scenarioet er **kjøkken B20**, ikke Phase 1 stue-sum.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS19","sort_in_lesson":5,"question_id":"VS19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '13,0 A — OK med stor margin', false, 1),
    (q_id, 'B', '21,7 A — over B20', false, 2),
    (q_id, 'C', '17,8 A — akkurat på grensen uten margin', false, 3),
    (q_id, 'D', '**≈ 17,8 A** — **under B20** men **liten margin** · informer eier', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi-virkningsgrad';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/effekt-energi-virkningsgrad';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Panelovn kontor 1,8 kW, 230 V AC** (cos φ = 1) står på **3,5 timer** en dag. Eier spør: «Hvor mye **energi (kWh)** gikk det med?»',
    '**E = P × t** · **kW × h = kWh**. Ikke identisk Phase 1 «2 kW × 2 h = 4 kWh» eller VS16 (2,5 kW × 2 h).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS20","sort_in_lesson":6,"question_id":"VS20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**6,3 kWh** (1,8 kW × 3,5 h)', true, 1),
    (q_id, 'B', '1,8 kWh — effekt og energi er det samme', false, 2),
    (q_id, 'C', '6300 kWh — watt ble ikke omregnet til kilowatt', false, 3),
    (q_id, 'D', '5,4 kWh — regnet 1,8 × 3 timer uten desimal', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi-virkningsgrad';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/effekt-energi-virkningsgrad';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er **virkningsgrad η** for **motor**?',
    'Motor-η er **ut/inn**. **LED vs. glød** er **energieffektivitet (K06)** — eget begrep i teori v1.0.1.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS21","sort_in_lesson":7,"question_id":"VS21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lysutbytte i lumen per watt', false, 1),
    (q_id, 'B', '**η = P_ut / P_in**', true, 2),
    (q_id, 'C', 'η = P_in / P_ut', false, 3),
    (q_id, 'D', 'η = kWh per måned', false, 4);

  -- vekselstrom-effekt/enfase-trefase (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enfase-trefase';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/enfase-trefase';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ny **komfyr** merket **11 kW, 400 V 3~**, cos φ ≈ 1. Hva er **fase-strøm I** (ca.)?',
    'Trefase: **I = P / (√3 × U_L-L × cos φ)**. **230 V** i nevneren er klassisk **ELE3030-feil** (L6).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS22","sort_in_lesson":1,"question_id":"VS22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '47,8 A', false, 1),
    (q_id, 'B', '27,5 A', false, 2),
    (q_id, 'C', '**≈ 15,9 A** (11000 / (1,73 × 400))', true, 3),
    (q_id, 'D', '11 A', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enfase-trefase';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/enfase-trefase';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærling regner **11 kW komfyr** med **I = 11000 / 230 = 47,8 A** og konkluderer **B50**. Merkeplate sier **400 V 3~**. Hva er feilen?',
    '**400 V trefase ≠ 230 V stikk**. Riktig I ≈ **15,9 A** — helt annen vernvurdering.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS23","sort_in_lesson":2,"question_id":"VS23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'cos φ må være 0,8', false, 1),
    (q_id, 'B', '11 kW er for lite for trefase', false, 2),
    (q_id, 'C', '√3 skal **multipliseres med U**, ikke brukes som spenning', false, 3),
    (q_id, 'D', '**Feil spenning** — skal bruke **400 V L–L** og **√3** i trefaseformel', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enfase-trefase';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/enfase-trefase';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Enfase panelovn 5000 W, 230 V** (cos φ = 1). Hvilken **Ib** er riktig?',
    'Enfase **L–N 230 V**: I = P/U. **Iz/vern-detalj** i andre moduler — her **I-beregning**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS24","sort_in_lesson":3,"question_id":"VS24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**≈ 21,7 A** (5000/230)', true, 1),
    (q_id, 'B', '4,3 A', false, 2),
    (q_id, 'C', '15,9 A', false, 3),
    (q_id, 'D', '32 A uten regning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enfase-trefase';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/enfase-trefase';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**3000 W last**, cos φ = 1. Sammenlign **enfase 230 V** og **trefase 400 V L–L**. Hva er riktig **I per fase/leiter**?',
    '3000/230 ≈ **13 A** · 3000/(1,73×400) ≈ **4,3 A**. **Samme P — lavere fase-strøm på trefase**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS25","sort_in_lesson":4,"question_id":"VS25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Begge gir 13 A', false, 1),
    (q_id, 'B', '**Enfase ≈ 13,0 A** · **Trefase ≈ 4,3 A** per fase', true, 2),
    (q_id, 'C', 'Trefase gir høyere I alltid', false, 3),
    (q_id, 'D', 'Enfase ≈ 4,3 A · trefase ≈ 13 A', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enfase-trefase';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/enfase-trefase';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal måle spenning på **vanlig stikkontakt i stue** (enfase). Hvilket **målepunkt og spenning** er riktig for **beregning av stikk-last**?',
    'Stikk = **enfase 230 V L–N**. **400 V L–L** er trefase mellom faser. **N–PE-prosedyre** = Måling-modul.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS26","sort_in_lesson":5,"question_id":"VS26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'L–L **400 V**', false, 1),
    (q_id, 'B', 'L–PE jordingsberegning', false, 2),
    (q_id, 'C', '**L–N ≈ 230 V AC**', true, 3),
    (q_id, 'D', 'N–PE for å finne Ib', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enfase-trefase';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/enfase-trefase';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Symmetrisk **trefase** aktiv effekt (ELE3030). Hvilken formel er riktig?',
    '**U = 400 V L–L** · **√3 ≈ 1,73**. Ingen transformator- eller stjerne/delta-utledning.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS27","sort_in_lesson":6,"question_id":"VS27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'P = 3 × U × I', false, 1),
    (q_id, 'B', 'P = U × I / √3', false, 2),
    (q_id, 'C', 'P = 400 × I (uten cos φ)', false, 3),
    (q_id, 'D', '**P = √3 × U_L-L × I × cos φ**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'enfase-trefase';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/enfase-trefase';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er **√3** avrundet brukt på ELE3030?',
    '**1,41 ≈ √2** (RMS–topp) — **ikke** trefase. **3,0** er distraktor fra «3 faser».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS28","sort_in_lesson":7,"question_id":"VS28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**≈ 1,73**', true, 1),
    (q_id, 'B', '1,41', false, 2),
    (q_id, 'C', '2,00', false, 3),
    (q_id, 'D', '3,00', false, 4);

  -- vekselstrom-effekt/cos-fi-reaktiv-effekt (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'cos-fi-reaktiv-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/cos-fi-reaktiv-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Avtrekksvifte 230 V:** merkeplate **P = 1500 W**, **cos φ = 0,8**. Hva er **Ib**?',
    '**I = P / (U × cos φ)**. cos φ = 1 gir **6,5 A** — **undervurdering** (teori-eksempel).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS29","sort_in_lesson":1,"question_id":"VS29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '6,5 A (P/U uten cos φ)', false, 1),
    (q_id, 'B', '**≈ 8,2 A** (1500 / (230 × 0,8))', true, 2),
    (q_id, 'C', '10,0 A', false, 3),
    (q_id, 'D', '4,1 A', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'cos-fi-reaktiv-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/cos-fi-reaktiv-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'To laster: **ovn P = 2300 W, cos φ = 1** og **motor P = 2300 W, cos φ = 0,75** — begge **230 V**. Hvilken har **høyest strøm**?',
    '**Lavere cos φ → høyere I** ved samme P. **Ikke** motorteor — bare **Ib-formel**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS30","sort_in_lesson":2,"question_id":"VS30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ovnen', false, 1),
    (q_id, 'B', 'Lik strøm — samme P', false, 2),
    (q_id, 'C', '**Motoren** (I ≈ 13,3 A vs. ovn ≈ 10,0 A)', true, 3),
    (q_id, 'D', 'Kan ikke sammenlignes uten Q-regning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'cos-fi-reaktiv-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/cos-fi-reaktiv-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Målt på **230 V enfase-last:** **I = 10 A**, **P = 2000 W**. Hva er **cos φ** (ca.)?',
    'S = U × I = **2300 VA** · cos φ = P/S ≈ **0,87**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS31","sort_in_lesson":3,"question_id":"VS31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '1,00', false, 1),
    (q_id, 'B', '0,50', false, 2),
    (q_id, 'C', '0,75', false, 3),
    (q_id, 'D', '**≈ 0,87** (P/S = 2000/2300)', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'cos-fi-reaktiv-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/cos-fi-reaktiv-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Garagekurs dimensjonert med **Ib = P/U** (cos φ = 1) for **kompressor P = 4000 W, cos φ = 0,85**. Hva skjedde?',
    '**Antatt cos φ = 1 på motor** er klassisk feil. **Kondensatorbank** er utenfor pensum.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS32","sort_in_lesson":4,"question_id":"VS32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Ib er undervurdert** — reell I ≈ 4000/(230×0,85) ≈ **20,5 A**, ikke ≈ 17,4 A', true, 1),
    (q_id, 'B', 'Beregningen er alltid konservativ — trygg margin', false, 2),
    (q_id, 'C', 'Strømmen blir lavere enn beregnet', false, 3),
    (q_id, 'D', 'cos φ påvirker ikke Ib på motor', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'cos-fi-reaktiv-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/cos-fi-reaktiv-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er **tilsynelatende effekt S** (enfase)?',
    '**S = U × I** · **P = S × cos φ**. Skille **W** og **VA** på eksamen.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS33","sort_in_lesson":5,"question_id":"VS33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'S = P × cos φ', false, 1),
    (q_id, 'B', '**S = U × I** (VA)', true, 2),
    (q_id, 'C', 'S = Q / U', false, 3),
    (q_id, 'D', 'S = kWh per time', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'cos-fi-reaktiv-effekt';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/cos-fi-reaktiv-effekt';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er riktig om **reaktiv effekt Q** og **strømregning (kWh)**?',
    '**Reaktiv effekt** styrer **strøm** — **kWh** måles på **P**. **cos φ = 0** er teoretisk ekstrem (beholdt distraktor).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS34","sort_in_lesson":6,"question_id":"VS34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Q vises direkte på strømmåleren som kWh', false, 1),
    (q_id, 'B', 'cos φ = 0 er målet for alle anlegg', false, 2),
    (q_id, 'C', '**kWh forbruk følger aktiv effekt P** — Q påvirker **I/S**, ikke kWh direkte', true, 3),
    (q_id, 'D', 'Q erstatter P i P = U × I', false, 4);

  -- vekselstrom-effekt/eksamen-feil (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/eksamen-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Verksted:** ny **kompressor 400 V 3~**, **P = 5500 W**, **cos φ = 0,85**. Eksisterende **3-pol B16**. Hva er riktig **strømvurdering** (ELE3030-nivå)?',
    'I = 5500/(1,73×400×0,85) ≈ **9,4 A**. Distraktor **5500/230** er **feil U**. **Inrush** nevnes — ikke industridimensjonering.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS35","sort_in_lesson":1,"question_id":"VS35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'I ≈ 23,9 A — B16 for lite', false, 1),
    (q_id, 'B', 'I ≈ 15,9 A — cos φ irrelevant', false, 2),
    (q_id, 'C', 'I ≈ 6,5 A — B16 stort nok', false, 3),
    (q_id, 'D', '**I ≈ 9,4 A** — **B16 OK** for Ib (sjekk startstrøm/Iz i praksis — utenfor ren regning)', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/eksamen-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamensscenario: «Motor merket 230 V, P og cos φ gitt — finn I.» Hva er **steg 1** i **5-stegs sjekklisten**?',
    'Sjekkliste: **AC/DC → enfase/trefase → cos φ → formel → enheter**. **Iz-tabell** = NEK · **enlinje** = Kretsskjema.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS36","sort_in_lesson":2,"question_id":"VS36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**AC eller DC?** (nett vs. batteri)', true, 1),
    (q_id, 'B', 'Regn √3 umiddelbart', false, 2),
    (q_id, 'C', 'Slå opp Iz-tabell', false, 3),
    (q_id, 'D', 'Tegn enlinjeskjema', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/eksamen-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'På teoriprøven: «Beregn **Zs** for vernutløsning ved endepunkt.» Hvilket svar viser **modulgrense-forståelse**?',
    '**Zs, Ik, utløsningstid** = jording + vern. Vekselstrøm kan **peke** dit — ikke **eie** beregningen.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS37","sort_in_lesson":3,"question_id":"VS37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Zs = U/I fra lasten', false, 1),
    (q_id, 'B', '**Dette hører primært til jording/vern-modulen** — ikke kjernen i vekselstrøm', true, 2),
    (q_id, 'C', 'Zs = √3 × U × I', false, 3),
    (q_id, 'D', 'Zs = P × cos φ', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/eksamen-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Distraktor på eksamen: «**cos φ = 0** gir lavest strøm og er best for anlegget.» Hva er riktig?',
    '**cos φ = 0** er **gyldig distraktor** (teori P2-5). **Motor** krever magnetiserende strøm — cos φ < 1, men **nær 1** er ønskelig.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS38","sort_in_lesson":4,"question_id":"VS38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — ingen reaktiv strøm', false, 1),
    (q_id, 'B', 'cos φ = 0 er standard for norske boliger', false, 2),
    (q_id, 'C', '**cos φ nær 1 er effektivt** — **0 er teoretisk ekstrem**, ikke mål', true, 3),
    (q_id, 'D', 'cos φ gjelder bare trefase', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/eksamen-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**B16-kurs** har allerede **varmtvannsbereder 3000 W** (cos φ = 1). Eier kobler **tilleggsvarme 2000 W** på samme kurs. Hva er **Ib** og vurdering?',
    '**Sum Ib** på **samme kurs**. Integrert **eksamen-feil** — ikke separat modul.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS39","sort_in_lesson":5,"question_id":"VS39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ib ≈ 8,7 A — fortsatt OK', false, 1),
    (q_id, 'B', 'Ib ≈ 13 A — OK med margin', false, 2),
    (q_id, 'C', 'Ib ≈ 17,4 A — grenseverdi OK', false, 3),
    (q_id, 'D', '**Ib ≈ 21,7 A** — **over B16** (5000/230) · egen kurs nødvendig', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vekselstrom-effekt. Run phase2_vekselstrom_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'eksamen-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vekselstrom-effekt/eksamen-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket tema er **utenfor** `vekselstrom-effekt`-modulens kjerne på ELE3030?',
    'Modulen dekker **AC-effekt, √3, cos φ intro** — **ikke** elkraft-dypdykk. **Star-delta** er eksplisitt utenfor scope.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS40","sort_in_lesson":6,"question_id":"VS40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Transformatorberegning og star-delta-motor**', true, 1),
    (q_id, 'B', 'P = U × I × cos φ', false, 2),
    (q_id, 'C', 'Spenningsfall med Ohms lov', false, 3),
    (q_id, 'D', 'kWh fra P × t', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'vekselstrom-effekt'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'vekselstrom-effekt';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'vekselstrom-effekt';
-- Expected: 160