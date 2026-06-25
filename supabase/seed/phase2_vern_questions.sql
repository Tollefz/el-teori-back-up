-- Phase 2 Vern quiz questions
-- Source: docs/QUIZ_DRAFT_VERN_v1.0.1.md · content_version 1.0.0
-- Run after phase2_vern_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_vern_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_vern_seed.mjs

-- Preflight: fail fast if Phase 2 Vern lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('vern-selektivitet', 'vern-typer'),
    ('vern-selektivitet', 'vern-koordinering'),
    ('vern-selektivitet', 'selektivitet-grunnlag'),
    ('vern-selektivitet', 'selektivitet-rcd'),
    ('vern-selektivitet', 'hoved-gruppe'),
    ('vern-selektivitet', 'vern-feil')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Vern lessons missing: %. Run phase2_vern_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Vern seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'vern-selektivitet';

  -- vern-selektivitet/vern-typer (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-typer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-typer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal sette vern på ny **belysningskurs** (LED og stikk i soverom, moderat innrush). Kollegaen foreslår **C20** «fordi det er mer robust enn B». Hva er riktig faglig vurdering?',
    'C har høyere magnetisk terskel (**Im**) enn B. På ren boliglast uten dokumentert innrush er B normalt riktig. C er tilpasset innrush — ikke «sterkere vern generelt».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V01","sort_in_lesson":1,"question_id":"V01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Velg **B** med riktig In etter Ib og Iz — C uten innrush-behov gir **senere magnetisk utløsning** ved samme If enn B', true, 1),
    (q_id, 'B', 'C20 er alltid bedre — høyere In gir bedre beskyttelse', false, 2),
    (q_id, 'C', 'D20 er standard boligvern når man er usikker', false, 3),
    (q_id, 'D', 'Karakteristikk er valgfritt så lenge In ≥ Ib', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-typer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-typer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kompressor er merket **startstrøm 7 × In**. Montøren har montert **B16** og eier klager på at vernet løser ved hver oppstart. Hva er riktig neste steg?',
    'Høy startstrøm kan utløse B-vern (lav Im). Løsningen er riktig **karakteristikk** (C/D) med fortsatt koordinering mot kabel — ikke blindt større In.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V02","sort_in_lesson":2,"question_id":"V02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Skru opp til B25 uten kabelkontroll', false, 1),
    (q_id, 'B', 'Bytt til D «for sikkerhets skyld» på all boliglast', false, 2),
    (q_id, 'C', 'Vurder **C** eller **D** etter produsent og last — ikke bare øke In uten Iz ≥ In ≥ Ib', true, 3),
    (q_id, 'D', 'Fjern vernet — kompressor har egen beskyttelse', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-typer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-typer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva beskriver **Im** på en automatsikring (MCB)?',
    '**Im** = vernets magnetiske utløser. **Ik** = kortslutningsstrøm i anlegget — ikke forveksle symbolene på ELE3030.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V03","sort_in_lesson":3,"question_id":"V03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kortslutningsstrøm i anlegget ved feilpunktet', false, 1),
    (q_id, 'B', 'Kabelens strømtålighet etter tabell', false, 2),
    (q_id, 'C', 'Belastningens driftsstrøm', false, 3),
    (q_id, 'D', 'Magnetisk utløseterskel — typisk 3–5 × In for B, høyere for C/D', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-typer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-typer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren monterer **D10** på vanlig **stikkontaktkurs** i stue uten spesiell innrush. Hva er hovedrisikoen ved kortslutning?',
    'D har høyest Im (typisk 10–20 × In). Uten innrush-behov er det feil valg — kortslutningsbeskyttelsen blir for treg. Bolig = typisk **B**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V04","sort_in_lesson":4,"question_id":"V04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Vernet løser for raskt og gir nuisance tripping', false, 1),
    (q_id, 'B', 'Tregere magnetisk utløsning — kabel kan skades før vern utløser', true, 2),
    (q_id, 'C', 'D10 har for lav In til stikkontakter', false, 3),
    (q_id, 'D', 'D-vern kan ikke brukes i bolig i det hele tatt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-typer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-typer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken utløsemekanisme gjelder typisk ved **overlast** (f.eks. 18 A på B16 over tid)?',
    'Overlast = termisk. Kortslutning = magnetisk. Eksamen tester ofte at kandidaten skiller feiltype og utløsemekanisme.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V05","sort_in_lesson":5,"question_id":"V05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Termisk utløser (bimetall) — sekunder til minutter', true, 1),
    (q_id, 'B', 'Magnetisk utløser — millisekunder', false, 2),
    (q_id, 'C', 'RCD-differansemåling', false, 3),
    (q_id, 'D', 'Elektronisk overvåking uten utløsning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-typer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-typer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Ventilasjonsvifte** i garasje er merket **4 × In** startstrøm. **B10** løser ved hver oppstart. Kabel **1,5 mm²**, oppgitt **Iz = 15 A**, **Ib ≈ 6 A**. Hva er riktig?',
    'Scenario tester **karakteristikkvalg** (B → C ved innrush), ikke merking-recall. C10: 15 ≥ 10 ≥ 6 — koordinering OK. Løsningen er riktig kurve, ikke blindt større In.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V06","sort_in_lesson":6,"question_id":"V06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Øk til B16 uten videre sjekk — mer margin løser problemet', false, 1),
    (q_id, 'B', 'Bytt til D32 på alle garasjekurser', false, 2),
    (q_id, 'C', 'Vurder **C10** (eller tilsvarende) etter produsent — fortsatt **Iz ≥ In ≥ Ib**', true, 3),
    (q_id, 'D', 'Fjern vernet — viften har intern motorvern', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-typer';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-typer';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Typisk magnetisk utløseområde for **karakteristikk C** (IEC 60898) er:',
    'B = 3–5 × In · C = 5–10 × In · D = 10–20 × In. 1,13–1,45 × In gjelder termisk område (Irn), ikke magnetisk Im.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V07","sort_in_lesson":7,"question_id":"V07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '3–5 × In', false, 1),
    (q_id, 'B', '5–10 × In', true, 2),
    (q_id, 'C', '10–20 × In', false, 3),
    (q_id, 'D', '1,13–1,45 × In', false, 4);

  -- vern-selektivitet/vern-koordinering (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-koordinering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-koordinering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Varmtvannsbereder **230 V, 3000 W**, cos φ ≈ 1. Montøren velger **B16** og **2,5 mm²** (oppgitt **Iz = 21 A**). Hva er riktig vurdering?',
    'Ib = P/U = 3000/230 ≈ 13 A. Sjekk **Iz ≥ In ≥ Ib**: 21 ≥ 16 ≥ 13. Anvendelse, ikke tabelloppslag (NEK-modulen).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V08","sort_in_lesson":1,"question_id":"V08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ib ≈ 13 A · 21 ≥ 16 ≥ 13 — koordinering OK', true, 1),
    (q_id, 'B', 'B16 er for lite — må alltid være B25 på bereder', false, 2),
    (q_id, 'C', 'Iz = In er nok — Ib spiller ingen rolle', false, 3),
    (q_id, 'D', '3000 W krever 3 A — B16 er for stort', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-koordinering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-koordinering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kurs: **Ib = 14 A**, kabel **2,5 mm²** med **Iz = 21 A**. Kollegaen monterer **B25** «for margin». Hva er feilen?',
    '«Større vern = tryggere» er eksamensfelle. In > Iz betyr at vernet kan tillate kabeloveroppheting. Riktig: In ≤ Iz og In ≥ Ib.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V09","sort_in_lesson":2,"question_id":"V09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B25 er for lite — skulle vært B32', false, 1),
    (q_id, 'B', 'In må alltid være lik Ib', false, 2),
    (q_id, 'C', '2,5 mm² kan aldri brukes over 10 A', false, 3),
    (q_id, 'D', 'In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-koordinering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-koordinering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Komfyrkurs med beregnet **Ib = 16 A**. Montøren setter **B10**. Hva skjer ved normal drift?',
    'For lite vern (In < Ib) gir utløsning ved normal last. Motsatt problem av In > Iz. Hele kjeden Iz ≥ In ≥ Ib må oppfylles.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V10","sort_in_lesson":3,"question_id":"V10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Alt OK — B10 er mer konservativt', false, 1),
    (q_id, 'B', 'Nuisance tripping — In (10) < Ib (16), kursen kan ikke drives normalt', true, 2),
    (q_id, 'C', 'Kabelen overopphetes fordi vernet er for lite', false, 3),
    (q_id, 'D', 'Vernet løser aldri — det er ønskelig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-koordinering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-koordinering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kontroll etter montering: **Ib = 15 A**, **In = 16 A (B16)**, **Iz = 21 A** (oppgitt). Montøren konkluderer «OK». Hva er riktig?',
    'Scenario tester **anvendelse** av Iz ≥ In ≥ Ib med tall — ikke ren formel-recall (NEK N22 / P1). Alle tre ledd oppfylt.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V11","sort_in_lesson":4,"question_id":"V11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Koordinering OK — 21 ≥ 16 ≥ 15', true, 1),
    (q_id, 'B', 'Feil — In må være nøyaktig lik Ib', false, 2),
    (q_id, 'C', 'Feil — B20 kreves alltid som margin', false, 3),
    (q_id, 'D', 'Feil — Iz er irrelevant når In ≥ Ib', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-koordinering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-koordinering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren sier «**B20 for sikkerhets skyld**» på kurs med **Ib = 12 A** og **1,5 mm²** (oppgitt **Iz = 15 A**). Hva er **den kritiske feilen**?',
    'In > Iz er den entydige hovedfeilen. Zs/Ia er egen sjekk (jording-modul) — ikke blandet inn i samme svaralternativ.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V12","sort_in_lesson":5,"question_id":"V12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B20 er for lite for fremtidig last', false, 1),
    (q_id, 'B', '1,5 mm² krever alltid B10', false, 2),
    (q_id, 'C', 'In (20) > Iz (15) — kabelen er ikke beskyttet forsvarlig', true, 3),
    (q_id, 'D', 'Ib = 12 A krever 12 mm² kabel', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-koordinering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-koordinering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er **Ib** i dimensjoneringskjeden?',
    'Ib = last · In = vern · Iz = kabel. Eksamen tester ofte at kandidaten regner Ib først, ikke hopper til In.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V13","sort_in_lesson":6,"question_id":"V13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Vernets nominelle strøm (merking B16 → 16 A)', false, 1),
    (q_id, 'B', 'Belastningens driftsstrøm — typisk P/U for resistiv last', true, 2),
    (q_id, 'C', 'Kabelens strømtålighet etter tabell', false, 3),
    (q_id, 'D', 'Kortslutningsstrøm ved feilpunktet', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-koordinering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-koordinering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Etter feilmontering oppdages: **In = 20 A (B20)**, **Iz = 21 A**, **Ib = 18 A**. Montøren sier «det er feil fordi B20 er for stort». Hva er korrekt?',
    'Tester presis forståelse etter teori v1.0.1. B20 oppfyller regelen. Hovedfeil på eksamen er In > Iz — ikke «alt annet enn B16».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V14","sort_in_lesson":7,"question_id":"V14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Han har rett — B20 er alltid feil når Ib = 18 A', false, 1),
    (q_id, 'B', 'In må være nøyaktig lik Ib', false, 2),
    (q_id, 'C', 'Iz = 21 A betyr at B25 er riktig løsning', false, 3),
    (q_id, 'D', '21 ≥ 20 ≥ 18 — koordinering er teknisk OK; B16 kan anbefales som margin', true, 4);

  -- vern-selektivitet/selektivitet-grunnlag (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Leilighet: kortslutning i **stikk på barnerom**. **B16 gruppevern** er korrekt koordinert med **B63 hovedvern**, men **hele leiligheten** blir mørk. Hva er mest sannsynlig årsak?',
    'Lokal feil → lokal vern. «Alt mørkt ved liten feil» = selektivitetsproblem. Større hovedvern alene gir ikke automatisk selektivitet.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V15","sort_in_lesson":1,"question_id":"V15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Dårlig selektivitet — hovedvern løste i stedet for (eller sammen med) gruppevern', true, 1),
    (q_id, 'B', 'B16 er for lite — må være B63 på kurs', false, 2),
    (q_id, 'C', 'Kortslutning krever alltid total utkobling', false, 3),
    (q_id, 'D', 'Selektivitet gjelder bare RCD, ikke MCB', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilke **tre mekanismer** for selektivitet mellom vern skal kandidaten kjenne på oversiktsnivå (ELE3030)?',
    'Strømselektivitet (In/Im), tidsselektivitet (forsinkelse), energiselektivitet (industri). Siste alternativ er RCD-nivåer — egen leksjon (L4).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V16","sort_in_lesson":2,"question_id":"V16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Spenning · strøm · effekt', false, 1),
    (q_id, 'B', 'Strøm · tid · energi', true, 2),
    (q_id, 'C', 'Ib · In · Iz', false, 3),
    (q_id, 'D', '30 mA · 100 mA · 300 mA', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Påstand: «**Automatisk selektivitet** oppnås når hovedvern er større enn gruppevern.» Hva er riktig?',
    'Klassisk eksamensdistraktor. B63 over B16 er nødvendig, ikke tilstrekkelig. Planlegging ved tavleprosjektering.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V17","sort_in_lesson":3,"question_id":"V17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Alltid sant i bolig', false, 1),
    (q_id, 'B', 'Sant bare for RCD', false, 2),
    (q_id, 'C', 'Feil — selektivitet krever bevisst koordinering (In, Im, tid) — størrelse alene er ikke garanti', true, 3),
    (q_id, 'D', 'Sant bare i næring', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Tavle: **B25 hovedvern** · **B16 gruppevern** stue. Kortslutning gir høy **Ik** på stuekursen. Ideelt selektivt opplegg — hva skjer?',
    'Strømselektivitet: kortslutningsstrøm ved kursfeil skal nå gruppevernets Im før hovedvernets Im. Full beregning utover ELE3030 — prinsipp er eksamensnivå.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V18","sort_in_lesson":4,"question_id":"V18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B25 løser alltid først fordi den er nærmest nett', false, 1),
    (q_id, 'B', 'Begge skal alltid løse', false, 2),
    (q_id, 'C', 'Ingen vern skal løse — kortslutning er ufarlig', false, 3),
    (q_id, 'D', 'B16 løser — hovedvern skal stå (forutsatt tilstrekkelig Ik for B16s Im)', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er **tidsselektivitet** mellom vern?',
    'Tidsforsinkelse på hovedvern (MCB eller RCD S-type) er selektivitetsgrep. Skilles fra strømselektivitet (Im/In).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V19","sort_in_lesson":5,"question_id":"V19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først', true, 1),
    (q_id, 'B', 'Vern utløser raskere jo høyere In er', false, 2),
    (q_id, 'C', 'RCD måler tid siden siste utløsning', false, 3),
    (q_id, 'D', 'Selektivitet måles i millisekunder på kWh-måler', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '«Selektivitet = **30 mA før 300 mA**» — er dette fullstendig riktig som definisjon av selektivitet?',
    'Phase 2 skiller L3 (MCB/vern generelt) fra L4 (RCD-hierarki). P1 introduserte 30/300 mA — P2 går dypere uten å blande alt i én definisjon.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V20","sort_in_lesson":6,"question_id":"V20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ja — selektivitet handler bare om RCD', false, 1),
    (q_id, 'B', 'Nei — det er RCD-selektivitet; MCB-hierarki har egne prinsipper (L3 vs L4)', true, 2),
    (q_id, 'C', 'Ja — gjelder både MCB og RCD identisk', false, 3),
    (q_id, 'D', 'Nei — selektivitet finnes ikke i bolig', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Næringsbygg: kortslutning i **en enkelt maskinkurs**. Eier klager: «Hele hallen mørk.» Montøren finner at **hovedvern og gruppevern** løste ut (cascade). Hva er faglig vurdering?',
    'Cascade (gruppe + hoved) er dårligere enn selektivt. Backup er at hoved tåler feilen — ikke at alt mørklegges ved lokal feil.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V21","sort_in_lesson":7,"question_id":"V21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Normalt og ønskelig backup', false, 1),
    (q_id, 'B', 'Selektivitet er ulovlig i næring', false, 2),
    (q_id, 'C', 'Dårligere enn selektivt — ideelt skal gruppevern ta feilen alene; hoved skal tåle kortslutning (Icn)', true, 3),
    (q_id, 'D', 'Kun RCD kan gi selektivitet', false, 4);

  -- vern-selektivitet/selektivitet-rcd (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Tavle: **300 mA type S** (selektiv/tidsforsinket) hoved-RCD · **30 mA** gruppe-RCD på våtrom. Ved **jordfeil 25 mA** på badkurs under gruppe-RCD — hva er forventet?',
    'Tester **S-type/tidsselektivitet** — ikke P1 «30 mA før 300 mA»-intro alene. Underordnet RCD kobler ut før forsinket hoved-RCD.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V22","sort_in_lesson":1,"question_id":"V22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Type S løser umiddelbart — hele boligen mørk', false, 1),
    (q_id, 'B', 'Ingen løser — under 300 mA', false, 2),
    (q_id, 'C', 'Begge deaktiveres permanent', false, 3),
    (q_id, 'D', '30 mA gruppe-RCD løser; type S venter (tidsselektivitet)', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved jordfeil på vaskemaskin mister **hele boligen** strøm. Tavlen har **300 mA hoved-RCD**, men **ingen 30 mA** foran vaskemaskinkursen. Hva er hovedproblemet?',
    '«Alt mørkt ved jordfeil» = typisk feil plassering/nivå. Skiller seg fra jording-modulens PE/PEN-fokus — her er vernhierarki.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V23","sort_in_lesson":2,"question_id":"V23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Feil RCD-hierarki — lokal jordfeil tas av hoved-RCD i stedet for gruppe-RCD', true, 1),
    (q_id, 'B', 'Vaskemaskinen er defekt — ingen vern kan hjelpe', false, 2),
    (q_id, 'C', '300 mA er for følsomt', false, 3),
    (q_id, 'D', 'Selektivitet krever at PEN går gjennom RCD', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er hovedformålet med **S-type / tidsforsinket hoved-RCD** i vernhierarki?',
    'S-type = tid-selektivitet mellom RCD-er. NEK 400-5-53 kap. 536 omhandler koordinering. Ikke «pynt» — planlagt grep.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V24","sort_in_lesson":3,"question_id":"V24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Redusere energiforbruk', false, 1),
    (q_id, 'B', 'Tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD', true, 2),
    (q_id, 'C', 'Erstatte 30 mA på alle kurser', false, 3),
    (q_id, 'D', 'Unngå behov for PE', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Isolasjonssvikt på inntaksleder** mellom **300 mA hoved-RCD** og **30 mA gruppe-RCD-er** gir jordfeilstrøm **~150 mA**. Hvilket vern skal primært løse?',
    'Feil **oppstrøms** underordnet RCD → hoved-RCD tar feilen. Gruppe-RCD nedstrøms ser ikke nødvendigvis denne feilen. 150 mA > 30 mA, men feilplassering avgjør.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V25","sort_in_lesson":4,"question_id":"V25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '30 mA gruppe-RCD på bad', false, 1),
    (q_id, 'B', 'RCBO på stue alene', false, 2),
    (q_id, 'C', '300 mA hoved-RCD — feilen er oppstrøms gruppe-RCD-ene', true, 3),
    (q_id, 'D', 'Ingen — 150 mA er under 300 mA terskel alltid', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren monterer **300 mA RCD** som **eneste** jordfeilvern på **utendørs stikk** der NEK krever **30 mA personvern**. Hva er riktig vurdering?',
    'Scenario tester **IΔn-nivå og lovkrav** — ikke ren recall «30 vs 300». Skiller seg fra V27 (våtrom) og P1 grunnintro.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V26","sort_in_lesson":5,"question_id":"V26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'OK — 300 mA er mer robust', false, 1),
    (q_id, 'B', 'OK hvis PE er intakt — RCD er valgfritt', false, 2),
    (q_id, 'C', 'Personbeskyttelse mangler — 300 mA erstatter ikke 30 mA der det kreves', true, 3),
    (q_id, 'D', 'Selektivt nok med 300 mA alene', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren monterer **kun 300 mA hoved-RCD** på **badekurs** uten 30 mA der FEL/NEK krever personvern. Hva er riktig vurdering?',
    'Lovkrav (30 mA våtrom) vs selektivitetsplanlegging. Fokus på IΔn-nivå — ikke jording-modulens «fjern PE»-scenario.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V27","sort_in_lesson":6,"question_id":"V27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'OK — 300 mA er mer robust', false, 1),
    (q_id, 'B', 'Brudd på personbeskyttelse — 300 mA er ikke primær personvern på utsatte kurser', true, 2),
    (q_id, 'C', 'OK hvis PE er intakt — RCD er valgfritt', false, 3),
    (q_id, 'D', 'Selektivt nok med 300 mA alene', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'selektivitet-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/selektivitet-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren setter **RCBO 30 mA B16** på hver stikkontaktkurs og mener da at **300 mA hoved-RCD** og selektivitetsplan er «unødvendig». Hva er riktig?',
    'RCBO = kombi MCB+RCD på kurs. Hierarki mot hoved-RCD må fortsatt vurderes. Eksamensfelle: «RCBO = ferdig plan».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V28","sort_in_lesson":7,"question_id":"V28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'RCBO på kurs + hoved krever fortsatt plan — selektivitet gjelder hele kjeden', true, 1),
    (q_id, 'B', 'RCBO eliminerer behov for all RCD-koordinering', false, 2),
    (q_id, 'C', 'Hoved-RCD skal alltid fjernes når RCBO brukes', false, 3),
    (q_id, 'D', 'RCBO erstatter behov for MCB', false, 4);

  -- vern-selektivitet/hoved-gruppe (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'hoved-gruppe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/hoved-gruppe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Enlinjeskjema: kortslutning mellom fase og nøytral **i tavle rett etter B16** (på kurs-side av gruppevernet). Hvilket vern skal primært løse?',
    'Feilplassering avgjør vern. «I tavle etter B16» = fortsatt den kursens gruppevern. Hovedvern ved buss/hovedside.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V29","sort_in_lesson":1,"question_id":"V29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Hovedvern B63 — feil er i tavle', false, 1),
    (q_id, 'B', '300 mA RCD alltid', false, 2),
    (q_id, 'C', 'B16 gruppevern — feil er etter gruppevern på den kursen', true, 3),
    (q_id, 'D', 'Hovedbryter uten vernfunksjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'hoved-gruppe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/hoved-gruppe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kortslutning i **stikkontakt på kjøkken** (nedstrøms kabel i vegg). Tavle: B63 hoved · B20 kjøkken. Hvilket vern skal løse ved ideal selektivitet?',
    'Feil på kurs → gruppevern. Tester **feilplassering**, ikke P1-definisjon av hovedvern.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V30","sort_in_lesson":2,"question_id":"V30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B20 kjøkken-gruppevern', true, 1),
    (q_id, 'B', 'B63 hovedvern', false, 2),
    (q_id, 'C', 'Hovedbryter isolasjon', false, 3),
    (q_id, 'D', 'Måleren i inntak', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'hoved-gruppe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/hoved-gruppe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Enlinjeskjema: **kortslutning L–N på samleskinne** etter hovedvern B63, men **før** B20 kjøkken-gruppevern. Hvilket vern skal primært løse?',
    'Erstatter microbølgeovn/RCD-repetisjon (V23). Tester **enlinjeskjema og feilplassering** på hovedside vs kurs — L5-kjerne.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V31","sort_in_lesson":3,"question_id":"V31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B20 kjøkken — nærmest uttak', false, 1),
    (q_id, 'B', '30 mA RCD kjøkken', false, 2),
    (q_id, 'C', 'Gruppevern med lavest In i tavlen', false, 3),
    (q_id, 'D', 'Hovedvern B63 — feilen er foran gruppevernet', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'hoved-gruppe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/hoved-gruppe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva kreves av **hovedvern** ved kortslutning **i tavlen** (bryteevne)?',
    'Icn = bryteevne (L5 v1.0.1). Zs/Ia gjelder rask utkobling på kurs — jording-modul. Ikke forveksle begrepene.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V32","sort_in_lesson":4,"question_id":"V32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Icn dimensjonert for forventet kortslutningsstrøm Ik i tavle', true, 1),
    (q_id, 'B', 'Ik min via Zs på hver enkeltkurs', false, 2),
    (q_id, 'C', 'In = sum av alle Ib', false, 3),
    (q_id, 'D', 'Hovedvern trenger ikke bryte kortslutning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'hoved-gruppe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/hoved-gruppe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kortslutning på **samleskinne / hovedside** foran alle gruppevern. Hva er forventet utløsning?',
    'Tabell feilplassering fra teori. Gruppevern beskytter nedstrøms kurs — ikke hovedsiden.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V33","sort_in_lesson":5,"question_id":"V33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Gruppevern B16 for stue — nærmest feilen', false, 1),
    (q_id, 'B', 'Hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil', true, 2),
    (q_id, 'C', 'Ingen vern — buss er beskyttet av nett', false, 3),
    (q_id, 'D', 'Kun RCD 30 mA', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'hoved-gruppe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/hoved-gruppe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Underfordeling i næring: **Hoved → Underfordeling hovedvern → Gruppevern**. Kortslutning på maskinkurs. Hva gjelder?',
    'Hierarki gjentas per nivå. Samme prinsipp som bolig — utvidet scenario.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V34","sort_in_lesson":6,"question_id":"V34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Selektivitet trengs bare i bolig', false, 1),
    (q_id, 'B', 'Kun ett vern i hele bygget er nok', false, 2),
    (q_id, 'C', 'Underfordeling fjerner behov for gruppevern', false, 3),
    (q_id, 'D', 'Selektivitet kreves på hvert nivå — gruppevern skal ta lokal feil', true, 4);

  -- vern-selektivitet/vern-feil (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren har montert **C25** på **2,5 mm²** (oppgitt **Iz = 21 A**). Belastning **Ib = 18 A**. Eier klager på **varm luft i tavlen**. Hva er hovedfeilen?',
    'Integrert scenario fra teori L6. In > Iz = klassisk eksamensfelle. B20/B16 ville oppfylt Iz ≥ In ≥ Ib — hovedpoeng er oversizing mot kabel.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V35","sort_in_lesson":1,"question_id":"V35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'C-karakteristikk er alltid feil på bereder', false, 1),
    (q_id, 'B', 'Ib = 18 A krever 4 mm² minimum', false, 2),
    (q_id, 'C', 'In (25) > Iz (21) — kabel ubeskyttet; vern løser ikke ved 18 A overlast', true, 3),
    (q_id, 'D', 'C25 er for lite — skulle vært C32', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ny **belysningskurs** (kun LED). Montøren velger **D20** «for ekstra sikkerhet». Hva er mest sannsynlig konsekvens ved kortslutning?',
    'D uten behov = senere magnetisk utløsning (høy Im). «Større/sterkere vern» distraktor.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V36","sort_in_lesson":2,"question_id":"V36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Raskere utløsning enn B20', false, 1),
    (q_id, 'B', 'Treg kortslutningsutløsning — feil karakteristikk uten innrush-behov', true, 2),
    (q_id, 'C', 'Nuisance tripping ved oppstart', false, 3),
    (q_id, 'D', 'D20 er standard i norske boliger', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamensscenario med flere symptomer: «Sikringen løser hele tiden» på vaskemaskinkurs. Hva bør være **første steg** i sjekklisten?',
    'L6 5-stegs sjekkliste: feiltype først. Tripping kan være jordfeil, ikke bare In for lavt. Symptom ≠ automatisk årsak.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V37","sort_in_lesson":3,"question_id":"V37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt til større vern umiddelbart', false, 1),
    (q_id, 'B', 'Ignorer karakteristikk — kun In', false, 2),
    (q_id, 'C', 'Anta at tripping alltid betyr for lite vern', false, 3),
    (q_id, 'D', 'Avklar feiltype — overlast · kortslutning · jordfeil — før vern byttes', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken påstand er en typisk **eksamensdistraktor** om vern?',
    'Topp 10-felle L6. A, B og C er korrekte påstander — D er distraktoren. Oversizing gir In > Iz og dårlig kabelbeskyttelse.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V38","sort_in_lesson":4,"question_id":"V38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Iz ≥ In ≥ Ib må oppfylles', false, 1),
    (q_id, 'B', 'Lokal feil bør tas av gruppevern', false, 2),
    (q_id, 'C', '30 mA og 300 mA har ulikt formål', false, 3),
    (q_id, 'D', '«Større vern er alltid tryggere»', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren verifiserer nytt anlegg etter **FEL § 12**. Han har testet RCD med testknapp, men **ikke** funksjonstest av vern/koordinering i praksis. Hva mangler?',
    '§ 12 verifikasjon — ikke § 9. Fokus på **vernfunksjon** — skiller seg fra jording-modulens manglende Zs/PE-måling.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V39","sort_in_lesson":5,"question_id":"V39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ingenting — testknapp er nok', false, 1),
    (q_id, 'B', '§ 12 krever kun dokumentasjon uten måling', false, 2),
    (q_id, 'C', 'Verifikasjon er valgfritt i bolig', false, 3),
    (q_id, 'D', 'Vern skal prøves — funksjon, ikke bare visuell inspeksjon; måling der relevant', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: vern-selektivitet. Run phase2_vern_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-feil';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: vern-selektivitet/vern-feil';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Fire montører diskuterer feilmontering. Hvilken påstand er **feil**?',
    'Integrert «hvilken er feil»-oppgave. 300 mA erstatter ikke 30 mA der personvern kreves.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V40","sort_in_lesson":6,"question_id":"V40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'B16 på motor med 8 × In start kan gi tripping — vurder C/D', false, 1),
    (q_id, 'B', 'In > Iz på 2,5 mm² gir kabelrisiko', false, 2),
    (q_id, 'C', '300 mA RCD på våtrom erstatter 30 mA personvern', true, 3),
    (q_id, 'D', '«Automatisk selektivitet» uten koordinering er upålitelig', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'vern-selektivitet'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'vern-selektivitet';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'vern-selektivitet';
-- Expected: 160