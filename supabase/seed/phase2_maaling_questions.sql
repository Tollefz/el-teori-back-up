-- Phase 2 Måling quiz questions
-- Source: docs/QUIZ_DRAFT_MAALING_v1.0.1.md · content_version 1.0.1
-- Run after phase2_maaling_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_maaling_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_maaling_seed.mjs

-- Preflight: fail fast if Phase 2 Måling lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('maaling-feilsoking', 'multimeter-u-i-r'),
    ('maaling-feilsoking', 'stromtang-belastning'),
    ('maaling-feilsoking', 'kontinuitet-pe'),
    ('maaling-feilsoking', 'isolasjon-feilsoking'),
    ('maaling-feilsoking', 'systematisk-feilsoking'),
    ('maaling-feilsoking', 'malefeil-eksamen')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Måling lessons missing: %. Run phase2_maaling_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Måling seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'maaling-feilsoking';

  -- maaling-feilsoking/multimeter-u-i-r (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'multimeter-u-i-r';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/multimeter-u-i-r';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen skal måle om det er **230 V** på stikk i stue. Han setter multimeteret i **A (ampere)**-modus og kobler probene parallelt over stikket «for å være sikker på at det virker». Hva er den umiddelbare faren?',
    'Spenning = **parallelt** (U-modus). Strøm-modus = **serie/lav impedans** — parallelt over 230 V er klassisk feil som kortslutter. Modus **før** probene settes.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M01","sort_in_lesson":1,"question_id":"M01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lav impedans i strøm-modus gir **kortslutning** over stikket — skade på meter og fare', true, 1),
    (q_id, 'B', 'Han måler for høy impedans og får 0 V', false, 2),
    (q_id, 'C', 'Spenning kan bare måles med spenningsprøver, aldri multimeter', false, 3),
    (q_id, 'D', 'Strømmodul gir for høy reading som ser ut som 400 V', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'multimeter-u-i-r';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/multimeter-u-i-r';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier melder **ingen strøm på kjøkken**. **B20** står **ut**. Montøren måler **0 V L–N** på stikk — forventet. Han slår inn vernet — det **løser umiddelbart igjen**. All last er frakoblet, **230 V L–N** ved tavle på tom kurs. Hva er riktig neste steg?',
    'Umiddelbar utløsning på tom kurs tyder på feil i **fast installasjon** eller **tilkoblet last** ved eliminasjon. Bytte vern uten å finne årsak er symptombehandling — feilsøking først.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M02","sort_in_lesson":2,"question_id":"M02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt B20 — vernet er defekt', false, 1),
    (q_id, 'B', '**Koble til én og én last** med strømtang/multimeter — finn jordfeil eller defekt utstyr (eliminasjon)', true, 2),
    (q_id, 'C', 'Mål **Zs** og regn ut kortslutningsstrøm', false, 3),
    (q_id, 'D', 'Oppgrader til B25 — kursen trenger mer kapasitet', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'multimeter-u-i-r';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/multimeter-u-i-r';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Beboer klager på **flimrende lys** og **ovn varmer dårlig**. Du måler ved stikk: **L–N = 230 V**, **L–PE = 228 V**, **N–PE = 42 V**. Hva peker målingen mest sannsynlig mot?',
    'Frisk TN: **N–PE ≈ 0 V**. Forhøyet **N–PE** med normal **L–N** tyder på **nøytralfeil** — spenningsfall og flimring følger. PE-kontinuitet kan være OK; dette er ikke jording-modulens Zs-tema.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M03","sort_in_lesson":3,"question_id":"M03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Frisk TN-installasjon — alt normalt', false, 1),
    (q_id, 'B', 'Brudd i PE — jordleder mangler', false, 2),
    (q_id, 'C', '**Løs eller brudd i nøytral** — N flyter ikke på referansepotensial', true, 3),
    (q_id, 'D', 'For lite vern — må oppgraderes til B25', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'multimeter-u-i-r';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/multimeter-u-i-r';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kaffemaskin «surler» og **varmer dårlig**. **L–N = 218 V** uten last, **195 V** når maskinen er på. **B16** står. Hva bør du mistenke **først**?',
    'Stort **spenningsfall under last** uten at vern har løst tyder på **høy impedans** (løs N, løs klemme) — ikke nødvendigvis for lite vern. Kombiner med **strømmåling** (L2).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M04","sort_in_lesson":4,"question_id":"M04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Løs forbindelse** eller dårlig klemme i kurs — spenningsfall under last', true, 1),
    (q_id, 'B', 'Vern er for stort — bytt til B10', false, 2),
    (q_id, 'C', 'Multimeter viser feil — bruk megger', false, 3),
    (q_id, 'D', 'RCD er for følsom', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'multimeter-u-i-r';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/multimeter-u-i-r';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal bytte stikk på **avspente B16-kurs**. Multimeter viser **0 V L–N** på kursen han skal jobbe på. I **nabokurs** i samme tavle (fortsatt aktiv) måler han **85 V L–N uten last**. Kollegaen sier: «Din kurs er 0 V — start demontering.» Hva er riktig etter **FSE**?',
    '**0 V** på avspent kurs + **villedende spenning** i nabolag (fantom/indusert — jf. L6) viser at multimeter alene ikke erstatter **fem-stegs avspenning** med **spenningsprøver**. Phase 2 tester **feilsøkingsdisiplin under falsk trygghet** — ikke P1-recall «0 V = trygt?».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M05","sort_in_lesson":5,"question_id":"M05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V', false, 1),
    (q_id, 'B', 'Mål strøm i serie på kursen — det bekrefter avspenning', false, 2),
    (q_id, 'C', 'Megger 500 V på avspente kurs erstatter spenningsprøver', false, 3),
    (q_id, 'D', '**Multimeter 0 V er ikke tilstrekkelig** — **spenningsprøver på alt du skal røre** og vurder **felles N / indusert spenning** i anlegget', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'multimeter-u-i-r';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/multimeter-u-i-r';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Du skal feilsøke i **hovedfordeling** (230/400 V, inntak nær nett). Multimeteret i bilen er merket **CAT II 250 V**. Hva er riktig vurdering?',
    '**Målepunkt** bestemmer CAT — tavle ≠ stikk. Feil kategori kan gi **instrumentødeleggelse og personskare** ved transienter. Phase 1 ga tabell — her tester vi **valg under feilsøking**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M06","sort_in_lesson":6,"question_id":"M06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'CAT II er nok — det er bare 230 V', false, 1),
    (q_id, 'B', 'Bruk instrumentet raskt — transienter varer millisekunder', false, 2),
    (q_id, 'C', 'Stikk er CAT II, derfor tavle også', false, 3),
    (q_id, 'D', '**Utilstrekkelig CAT** — tavle krever typisk **CAT III** (eller høyere)', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'multimeter-u-i-r';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/multimeter-u-i-r';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal bekrefte om **230 V** finnes på **L** i en gruppe i tavle (vern inne). Hvordan kobles multimeteret?',
    'Spenning måles **parallelt** i **U-modus**. Serie = strøm. Ω live = meningsløst/feil.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M07","sort_in_lesson":7,"question_id":"M07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Serie** — bryt krets og led strøm gjennom meter', false, 1),
    (q_id, 'B', 'Ω-modus mellom L og N med kurs live', false, 2),
    (q_id, 'C', '**Parallelt** — **U-modus** mellom L og N (eller L og PE som referanse)', true, 3),
    (q_id, 'D', 'Tang rundt L og N samtidig', false, 4);

  -- maaling-feilsoking/stromtang-belastning (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromtang-belastning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/stromtang-belastning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen klemmer strømtangen rundt **hele kabelen** (L+N) på komfyrkurs og leser **0 A**. Han konkluderer «ingen forbruk — kursen er død». Hva er feilen?',
    'L og N bærer like strømmer motsatt vei → **felt ≈ 0**. Klem **kun L** (eller N alene). Klassisk felt- og eksamensfeil.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M08","sort_in_lesson":1,"question_id":"M08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kun én strømførende leder** (typisk L) skal gjennom tangen — L+N kansellerer magnetfeltet', true, 1),
    (q_id, 'B', 'Tang måler bare DC — komfyr er AC', false, 2),
    (q_id, 'C', '0 A betyr alltid at vern er utløst', false, 3),
    (q_id, 'D', 'Han skulle brukt Ω-modus i stedet', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromtang-belastning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/stromtang-belastning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Næringskjøkken: **B32** løser **hver dag kl. 11:30**. Om morgenen holder det. Strømtang på **L** kl. 11:00 viser **28 A** steady-state. Hva er mest sannsynlig?',
    '**28 A på B32** over lang tid → **termisk** utløsning. Tidspunkt matcher lunsjlast. Ikke «defekt vern» uten belastningsbilde — **målt I** vs. **In**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M09","sort_in_lesson":2,"question_id":"M09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Defekt B32 — bytt vern', false, 1),
    (q_id, 'B', '**Overlast nær In** — termisk utløsning over tid; vurder fordeling av last eller kursdimensjonering', true, 2),
    (q_id, 'C', 'Kortslutning — kall brannvesen', false, 3),
    (q_id, 'D', 'Jordfeil — mål megger først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromtang-belastning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/stromtang-belastning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ny **kompressor** på egen kurs. Vern **løser ved hver oppstart** i **under ett sekund**, deretter OK i drift. Strømtang viser **kortvarig 90 A**, deretter **12 A**. Hva skiller dette fra overlast?',
    '**Inrush** = sekunder/brøkdeler. **Overlast** = vedvarende over **In**. Feilsøking skiller **mønster** — uten å duplisere B/C/D-valg som hovedtema.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M10","sort_in_lesson":3,"question_id":"M10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Overlast gir også kortvarig 90 A — identisk', false, 1),
    (q_id, 'B', 'Kompressor trenger alltid større vern uten måling', false, 2),
    (q_id, 'C', '**Kortvarig høy strøm ved start (inrush)** vs. **langvarig Ib > In** — vurder karakteristikk/vern (henvisning vern-modul), ikke bare «for mye strøm»', true, 3),
    (q_id, 'D', 'Tang kan ikke brukes på motor', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromtang-belastning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/stromtang-belastning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier har koblet **2300 W** panelovn + **800 W** vannkoker på samme **B16**-kurs (alt på samtidig). Hva er **beregnet** total strøm approximativt — og hva peker det mot?',
    'I ≈ (2300+800)/230 ≈ **13,5 A**. Innen **In=16 A** men **lite margin** ved samtidighet. Feilsøking: **beregning + tang** — ikke NEK-tabelloppslag.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M11","sort_in_lesson":4,"question_id":"M11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**≈ 13,5 A** — innen B16, men lite margin; lang drift nær In kan gi termisk utløsning', true, 1),
    (q_id, 'B', '3 A — ingen problem', false, 2),
    (q_id, 'C', '32 A — umiddelbar kortslutning', false, 3),
    (q_id, 'D', 'Kan ikke beregnes uten cos φ-tabell fra NEK 400', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromtang-belastning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/stromtang-belastning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Stuebelysning **flimrer**. Multimeter viser **230 V L–N** uten last. Strømtang på L viser **0,8 A** med lys på, men eier sier det er «bare LED». Du mistenker **delvis kort** eller **løs klemme**. Hva styrker hypotesen best?',
    '**U uten last** + **I med last** gir ufullstendig bilde. Mål **U under last** samtidig — spenningsfall avslører **impedansfeil**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M12","sort_in_lesson":5,"question_id":"M12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Kombiner U og I** — mål spenning **under samme last** som strømmen ble målt med', true, 1),
    (q_id, 'B', 'Bytt alle LED-pærer før måling', false, 2),
    (q_id, 'C', 'Mål isolasjon med multimeter Ω live', false, 3),
    (q_id, 'D', 'Regn Zs — jording-modulen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromtang-belastning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/stromtang-belastning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD 30 mA** har løst ut. Kollegaen tar strømtangen og klemmer den rundt **PE-leder** «for å se jordfeilstrøm». Hva er riktig?',
    'Tang måler **strøm i én strømførende leder** i normal/feilsøkingskontekst — ikke som erstatning for **isolasjons-** eller **kontinuitetsmåling** ved RCD-feil.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M13","sort_in_lesson":6,"question_id":"M13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Feil metode** — jordfeil diagnostiseres med **megger/isolasjon** og **PE-kontinuitet**, ikke tang på PE', true, 1),
    (q_id, 'B', 'God idé — PE bærer feilstrøm', false, 2),
    (q_id, 'C', 'Tang på L+N+PE gir sum av feilstrøm', false, 3),
    (q_id, 'D', 'RCD-tripping krever Zs-måling først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'stromtang-belastning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/stromtang-belastning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Næringskjøkken: **B32** har **trippet ved lunsj** to dager på rad. Kunden vil **ikke** stenge kursen — produksjon pågår. Kl. 11:10 skal montøren **dokumentere steady-state I** på **L** og vurdere **overlast-hypotese** (sammenlign med **In = 32 A**). Hva velger han?',
    '**Tavle-kontekst + dokumentert målt I** kobler til M09/M31 — overlast feilsøkes med **tang uten seriebrudd**, ikke generelt P1 «tang vs multimeter». **28 A nær In** over tid → termisk utløsning.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M14","sort_in_lesson":7,"question_id":"M14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Strømtang på L** — måler **≈28 A** uten seriebrudd; grunnlag for overlast-vurdering', true, 1),
    (q_id, 'B', 'Multimeter 10 A-stikk **i serie** — krever brudd i kretsen og stopper produksjon', false, 2),
    (q_id, 'C', 'Megger **L–PE** på live kurs — jordfeildiagnose, ikke belastning', false, 3),
    (q_id, 'D', 'Ω-modus **L–N live** — gir spenning, ikke driftsstrøm', false, 4);

  -- maaling-feilsoking/kontinuitet-pe (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kontinuitet-pe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/kontinuitet-pe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Beboer kjenner **svak støt** på **vaskemaskin**. **RCD har ikke løst**. Kurs avspent: **PE stikk → PE tavle = 8 Ω**. Hva er konklusjonen?',
    'PE-kontinuitet skal være **svært lav R**. 8 Ω = **brudd/løs klemme** — «prikk» uten RCD-tripping er mulig. **Kontinuitet**, ikke Zs-regning (jording-modul).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M15","sort_in_lesson":1,"question_id":"M15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '8 Ω er OK — RCD ville løst ved feil', false, 1),
    (q_id, 'B', 'Mål **isolasjon** — PE er irrelevant', false, 2),
    (q_id, 'C', 'Bytt RCD til 10 mA', false, 3),
    (q_id, 'D', '**Brudd/løs PE** — skal være **<< 1 Ω**; reparer før bruk', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kontinuitet-pe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/kontinuitet-pe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved sluttkontroll sier lærlingen: «**PE har 50 MΩ** — utmerket jord.» Han brukte **megger L–PE** og kaller det «PE-kontinuitet». Hva er feilen?',
    '**Kontinuitet** og **isolasjon** har **motsatte** forventninger. Høy MΩ på L–PE = **god isolasjon** — ikke bevis på **uavbrutt PE-leder**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M16","sort_in_lesson":2,"question_id":"M16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '50 MΩ er for lavt — bytt kabel', false, 1),
    (q_id, 'B', 'PE skal ha **høy MΩ** — han har rett', false, 2),
    (q_id, 'C', '**Kontinuitet = lav Ω (≈ 0)** · **Isolasjon = høy MΩ** — han har målt feil størrelse for «PE OK»', true, 3),
    (q_id, 'D', 'PE måles med tang i drift', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kontinuitet-pe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/kontinuitet-pe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Nytt **våtrom** — inspektør spør om **utjevningsforbindelser** er kontrollert. Hvilken måling dokumenterer at **rør/kummer** er koblet til jordnett?',
    'Utjevning verifiseres med **kontinuitet** — ikke spenning, ikke Zs-beregning. Jording-modul dekker **teori** — her **målemetode** i våtrom.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M17","sort_in_lesson":3,"question_id":"M17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Spenning L–N** ved stikk', false, 1),
    (q_id, 'B', 'Zs ved stikk — full jording-modul', false, 2),
    (q_id, 'C', '**Kontinuitet (lav Ω)** mellom utjevningspunkt og **PE/ hovedjord** — avspent kurs', true, 3),
    (q_id, 'D', 'Megger 500 V på live armatur', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kontinuitet-pe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/kontinuitet-pe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren får **pip** på multimeter i kontinuitetsmodus PE stikk–tavle. Protokollen krever **tall**. Hva dokumenterer han?',
    '**FEL § 12** / verifikasjon krever **dokumenterte måleresultater** — ikke bare lyd. Phase 1 intro — Phase 2 tester **feltpraksis**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M18","sort_in_lesson":4,"question_id":"M18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**Målt Ω-verdi** (f.eks. 0,15 Ω) — pip er rask sjekk, ikke verifikasjonsdokumentasjon alene', true, 1),
    (q_id, 'B', '«Pip = OK» — ingen tall nødvendig', false, 2),
    (q_id, 'C', '«PE finnes» — uten verdi', false, 3),
    (q_id, 'D', 'Spenning L–PE = 230 V', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kontinuitet-pe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/kontinuitet-pe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kollegaen vil «raskt sjekke PE» ved å kjøre **megger 500 V** på **live stikk** «uten å slå av — det går jo bra med riktig hansker». Hva er riktig?',
    'Megger = **høy testspenning** — kun **avspent** krets. Live = **farlig** og **ugyldig** resultat. Skiller fra Phase 1 generell «megger finnes».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M19","sort_in_lesson":5,"question_id":"M19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Aldri — **avspent, låst, spenningsprøver** før megger; live test er farlig og feil', true, 1),
    (q_id, 'B', 'OK med PPE klasse 00', false, 2),
    (q_id, 'C', 'Megger på live er standard for PE-kontinuitet', false, 3),
    (q_id, 'D', 'Bare L–N trenger avspenning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kontinuitet-pe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/kontinuitet-pe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Etter **stikkbytte** på bad trippes **RCD** når hårføner brukes. **230 V L–N** OK. **PE-kontinuitet stikk–tavle = 0,3 Ω**. **Megger L–PE = 0,8 MΩ** (lav). Hva er mest sannsynlig feil?',
    'Lav **L–PE isolasjon** + RCD-tripping etter **eget arbeid** → sjekk **kobling**, ikke bare utstyr. PE-kontinuitet kan være OK mens **isolasjon** avslører feil.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M20","sort_in_lesson":6,"question_id":"M20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Defekt hårføner alene — ingen installasjonsfeil', false, 1),
    (q_id, 'B', '**Feil kobling i stikk** — f.eks. **N og PE byttet** eller PE på feil klemme', true, 2),
    (q_id, 'C', 'RCD for følsom', false, 3),
    (q_id, 'D', 'Zs for høy — beregn i jording-modul', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kontinuitet-pe';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/kontinuitet-pe';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lærlingen sier: «**PE-kontinuitet 0,2 Ω** og **Zs-måling 1,8 Ω** er det samme — begge måler jord.» Hva er riktig?',
    'Modulgrense: denne modulen eier **kontinuitet som feilsøking** — **Zs** henvises til jording/P1 `jordingsmotstand`. Unngår duplikat.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M21","sort_in_lesson":7,"question_id":"M21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Han har rett — begge er jordingsmotstand', false, 1),
    (q_id, 'B', '**Kontinuitet** = uavbrutt PE **punkt-til-punkt** · **Zs** = **total feilsløkke** for utkobling — ulike mål (jording-modul dekker Zs-teori)', true, 2),
    (q_id, 'C', 'Zs måles med multimeter pip', false, 3),
    (q_id, 'D', 'Kontinuitet krever megger 500 V', false, 4);

  -- maaling-feilsoking/isolasjon-feilsoking (7 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjon-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/isolasjon-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD 30 mA** utløser når det **regner**. Inne tørt. **Utelys-kurs** mistenkes. Avspent: **L–PE = 0,4 MΩ**, **L–N = 18 MΩ**. Hva er neste steg?',
    '**Lav L–PE** + **fukt-symptom** = klassisk **isolasjonssvikt** utendørs. **L–N OK** avgrenser feil mot jord. Ikke reset uten å finne lekkasje.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M22","sort_in_lesson":1,"question_id":"M22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Reset RCD og observer', false, 1),
    (q_id, 'B', 'Bytt RCD — den er gammel', false, 2),
    (q_id, 'C', '**Feilsøk utelys/boks** — fukt og **L–PE lekkasje**; reparer og **mål på nytt**', true, 3),
    (q_id, 'D', 'Øk vern til B20', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjon-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/isolasjon-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Stuekurs etter ny installasjon. Eier krever: «**Megge med TV og ruteren tilkoblet** — dere er ferdige på fem minutter.» Første test med alt på: **L–PE = 0,35 MΩ** (minimum oppgitt **≥ 1 MΩ**). **Avspent**, elektronikk **frakoblet**: **L–PE = 22 MΩ**. Hva er riktig konklusjon?',
    '**500 V DC** + tilkoblet elektronikk kan gi **villedende lav isolasjon** — Phase 2 tester **tolking og konsekvens**, ikke P1-prosedyre «frakoble elektronikk» som isolert regel. Etter frakobling: **22 MΩ** oppfyller oppgitt krav.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M23","sort_in_lesson":2,"question_id":"M23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kursen har **permanent jordfeil** — ikke idriftsett', false, 1),
    (q_id, 'B', 'Multimeter Ω gir samme svar — megger er unødvendig', false, 2),
    (q_id, 'C', '**Tilkoblet elektronikk ga falskt lav MΩ** — frakoble før megger; **OK etter riktig prosedyre**', true, 3),
    (q_id, 'D', '0,35 MΩ er akseptabelt i bolig når elektronikk står på', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjon-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/isolasjon-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Sluttkontroll: montøren har målt **L–N = 8 MΩ** og skriver «isolasjon OK». Inspektør avviser. Hva mangler mest sannsynlig?',
    '**L–N alene** gir ufullstendig bilde — feil kan sitte **L–PE** eller **N–PE**. Full serie målinger — dokumentert i protokoll.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M24","sort_in_lesson":3,"question_id":"M24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Han skulle brukt spenning L–N live', false, 1),
    (q_id, 'B', '**L–PE og N–PE** — alle kombinasjoner skal måles ved verifikasjon/feilsøking', true, 2),
    (q_id, 'C', '8 MΩ er for høyt', false, 3),
    (q_id, 'D', 'Kun Zs gjenstår', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjon-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/isolasjon-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ny garasjekurs: **L–PE = 0,3 MΩ** (minimumskrav oppgitt **≥ 1 MΩ**). Eier vil ha strøm «til helgen». Hva er riktig?',
    'Under **minimum** = **feil** — fukt, skade eller klemme. **FEL § 12** krever forsvarlig anlegg — ikke «nær nok».',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M25","sort_in_lesson":4,"question_id":"M25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Idriftsett — 0,3 MΩ er nok for garasje', false, 1),
    (q_id, 'B', 'Bytt RCD — da holder det', false, 2),
    (q_id, 'C', 'Legg til extra PE — da slipper du megger', false, 3),
    (q_id, 'D', '**Ikke idriftsett** — **reparer, tørk, megger på nytt** til krav oppfylt', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjon-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/isolasjon-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD trippes** på stuekurs. Ved **tavle** med **alle stikk frakoblet**: **L–PE = 25 MΩ** OK. Koble til **lampe A** — tripping. **Lampe B** — OK. Hva peker dette mot?',
    '**Eliminasjon**: god isolasjon ved tavle + feil ved **én last** = feil i **utstyr/tilkobling**, ikke kabel i vegg.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M26","sort_in_lesson":5,"question_id":"M26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Feil i **fast installasjon** i vegg', false, 1),
    (q_id, 'B', 'Defekt **RCD** — bytt', false, 2),
    (q_id, 'C', '**Defekt utstyr (lampe A)** eller tilkobling — eliminasjon lokaliserte feilen', true, 3),
    (q_id, 'D', 'Zs for høy i hele boligen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjon-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/isolasjon-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kunde: «**RCD trippes bare om vinteren** når det er kaldt i garasje.» Inne i garasje: **L–PE varierer 0,6–1,2 MΩ** avhengig av temperatur. Hva er sannsynlig?',
    '**Temperatur-/fuktavhengig** isolasjon = **degradering** eller **kondens** — typisk **intermittent** RCD. Megger + inspeksjon — ikke vern/RCD-bytte blindt.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M27","sort_in_lesson":6,"question_id":"M27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'RCD er for følsom — bytt til 300 mA', false, 1),
    (q_id, 'B', '**Fukt/kondens** påvirker isolasjon — feilsøk varme/kabel/boks, ikke bare reset', true, 2),
    (q_id, 'C', 'Høy MΩ betyr jordfeil', false, 3),
    (q_id, 'D', 'Vern B16 er for lite', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjon-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/isolasjon-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Multimeter i **Ω** viser **2 MΩ** mellom L og PE på **avspent** kurs. Kollegaen sier «2 MΩ er bra — ingen megger nødvendig». Inspektør krever megger. Hvem har rett?',
    'Multimeter **lav testspenning** vs. megger **500 V DC** — ulike **følsomheter**. Verifikasjon/feilsøking krever **riktig instrument** — ikke Phase 1 «navn på boks».',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M28","sort_in_lesson":7,"question_id":"M28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kollegaen — multimeter er nok', false, 1),
    (q_id, 'B', 'Begge — samme måling', false, 2),
    (q_id, 'C', 'Ingen — kun visuell inspeksjon gjelder', false, 3),
    (q_id, 'D', '**Inspektør** — **megger** med **høy testspenning** avslører **svak isolasjon** multimeter ikke ser', true, 4);

  -- maaling-feilsoking/systematisk-feilsoking (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'systematisk-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/systematisk-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**Hele kontorfløy** mister strøm kl. 08:00. **Kantine** (egen kurs) har strøm. **Felles RCD/hoved** for kontor står ut. Hvor starter du?',
    'Symptom på **felles nivå** — feilsøking starter der **symptomet** sitter i hierarki, ikke «nærmeste stikk». Vern-selektivitet som **referanse**, ikke hovedtema.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M29","sort_in_lesson":1,"question_id":"M29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Feilsøk **enkelt kontorrom** tilfeldig', false, 1),
    (q_id, 'B', 'Mål **Zs** på hvert kontor', false, 2),
    (q_id, 'C', 'Bytt alle gruppevern', false, 3),
    (q_id, 'D', '**Tavle + enlinjeskjema** — avgrense **felles nivå** vs. lokal kurs; deretter **hypotese → måling**', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'systematisk-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/systematisk-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD 30 mA** utløser ved vaskemaskin. Montørens **første handling**?',
    'L5-tabell: **RCD utløser** → **megger/PE**, ikke reset eller bytte RCD først. **Symptom ≠ defekt RCD**.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M30","sort_in_lesson":2,"question_id":"M30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bytt RCD', false, 1),
    (q_id, 'B', 'Reset og «se om det holder»', false, 2),
    (q_id, 'C', 'Skru opp vern', false, 3),
    (q_id, 'D', '**Eliminer utstyr** + **megger L–PE** / **PE-kontinuitet** — bekreft jordfeil/isolasjon før komponentbytte', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'systematisk-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/systematisk-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**B16** løser **etter 20–30 minutter** med ovn og varmeovn på samme kurs. Umiddelbar utløsning **skjer ikke**. Første **målevalg**?',
    '**Tripping etter tid** → **termisk/overlast**-hypotese → **I-måling**. Ikke jordfeil-verktøy som første steg.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M31","sort_in_lesson":3,"question_id":"M31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Megger L–PE', false, 1),
    (q_id, 'B', '**Strømtang på L** — bekreft **vedvarende høy I** nær/over **In** (overlast)', true, 2),
    (q_id, 'C', 'Zs-beregning', false, 3),
    (q_id, 'D', 'Bytt til B25 umiddelbart', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'systematisk-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/systematisk-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Du har reparert **løs PE-klemme** etter «prikk»-meldings. Hva krever **FEL § 12** før overskjøt til eier?',
    'Etter reparasjon: **verifiser** at tiltaket løste problemet — **mål på nytt**, ikke bare visuell OK.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M32","sort_in_lesson":4,"question_id":"M32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kun «fikset» på SMS', false, 1),
    (q_id, 'B', '**Relevante målinger på nytt** (kontinuitet, ev. isolasjon) + **funksjonstest** — dokumentert', true, 2),
    (q_id, 'C', 'RCD testknapp alene', false, 3),
    (q_id, 'D', 'Ingen kontroll ved reparasjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'systematisk-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/systematisk-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD** i tavle med **8 kurser** tripper. Du kobler fra **4 kurser** — RCD holder. Koble fra **2 til** av de gjenværende — tripper igjen. Hva har du gjort?',
    '**Systematisk eliminasjon** — halver problemrommet til **lokal kurs** er identifisert. Kjerne L5-metode.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M33","sort_in_lesson":5,"question_id":"M33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Tilfeldig prøving uten metode', false, 1),
    (q_id, 'B', '**Halvering/eliminasjon** — innsnevret feil til **2 aktive kurser**', true, 2),
    (q_id, 'C', 'Ødelagt RCD ved testing', false, 3),
    (q_id, 'D', 'Full Zs-kontroll nødvendig først', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'systematisk-feilsoking';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/systematisk-feilsoking';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**B16** står **ut** på soveromskurs. Eier: «**ingen strøm.**» **230 V L–N** ved tavle på kurs (kabel OK). **Ingen last** tilkoblet. Vern **løser umiddelbart** ved innkobling. Første **målevalg**?',
    '**Utløst vern = observasjon (symptom)** — **årsak** finnes med **måling**. Umiddelbar utløsning uten last peker mot **hard feil** (kort/jordfeil/isolasjon), ikke overlast (M31). Phase 2 tester **målevalg**, ikke meta-definisjon alene.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M34","sort_in_lesson":6,"question_id":"M34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Strømtang på L — finn **overlast** (typisk ved tripping **etter tid**)', false, 1),
    (q_id, 'B', 'Bytt B16 — vernet er defekt', false, 2),
    (q_id, 'C', 'Reset og «se om det holder» — symptom er «løst»', false, 3),
    (q_id, 'D', '**Megger L–PE / PE-kontinuitet** — umiddelbar utløsning **uten last** tyder **kort/jordfeil**, ikke overlast', true, 4);

  -- maaling-feilsoking/malefeil-eksamen (6 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'malefeil-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/malefeil-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren byttet **stikk på bad**. Eier: «**RCD tripper** med hårføner.» Montøren viser **230 V L–N** og sier «anlegget er OK». Hva er **faglig mangler**?',
    'L6 integrert scenario — **spenning alene ≠ verifisert**. Etter stikkarbeid: **kontinuitet + isolasjon** — klassisk ELE3030.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M35","sort_in_lesson":1,"question_id":"M35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '**230 V L–N sier ingenting om PE-kobling/isolasjon** — mål **PE-kontinuitet** og **megger L–PE** etter stikkarbeid', true, 1),
    (q_id, 'B', '230 V L–N beviser full **NEK 400-6**-verifikasjon', false, 2),
    (q_id, 'C', 'Han skulle målt Zs', false, 3),
    (q_id, 'D', 'RCD testknapp er nok dokumentasjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'malefeil-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/malefeil-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Fire påstander om måling. Hvilken er **feil**?',
    '«**Finn feil påstand**» — C er livsfarlig og faglig absurd. L6 topp 10 #3.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M36","sort_in_lesson":2,"question_id":"M36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Tang rundt **kun L** gir riktig I', false, 1),
    (q_id, 'B', 'Megger krever **avspent** krets', false, 2),
    (q_id, 'C', '**Megger på live sparer tid** — alltid tillatt med hansker', true, 3),
    (q_id, 'D', '0 V på multimeter krever **spenningsprøver** før inngrep', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'malefeil-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/malefeil-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Stikk viser **90 V L–N** uten last — «rar» middels spenning. Ingen vern utløst. Under **liten last** faller spenningen til **0 V**. Hva er sannsynlig?',
    '**Spenning alene ≠ fungerende krets**. Åpen N + kapasitiv kobling gir **villedende U** — test med **last** og **N–PE**.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M37","sort_in_lesson":3,"question_id":"M37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Normal variasjon i nett', false, 1),
    (q_id, 'B', 'Defekt multimeter', false, 2),
    (q_id, 'C', '**Fantom-/indusert spenning** ved **åpen eller høyimpedans nøytral** — test under last og sjekk **N–PE**', true, 3),
    (q_id, 'D', 'For lav Zs', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'malefeil-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/malefeil-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '**RCD** trippes i bolig. Eier ber deg «**bare resette** — vi har dårlig tid». Hva er riktig?',
    'L6 #8 — **reset uten feilsøk** = gjentatt tripping og uadressert jordfeil/brannrisiko.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M38","sort_in_lesson":4,"question_id":"M38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Reset er nok — RCD er selvtestet', false, 1),
    (q_id, 'B', 'Reset 3 ganger — da holder det statistisk', false, 2),
    (q_id, 'C', 'Bytt RCD — raskere enn feilsøk', false, 3),
    (q_id, 'D', 'Reset uten feilsøk er **farlig** — **finn årsak** med **isolasjon/PE/eliminasjon** først', true, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'malefeil-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/malefeil-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamensspørsmål om **tripping på kjøkkenkurs**. Hvilken **første handling** hører **ikke** hjemme i **måling/feilsøking**-modulen som riktig svar?',
    '**Modulgrense** L6 — Zs-tabell er **jording/vern**, ikke standard **første måling** i feilsøkingsscenario på denne modulen.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M39","sort_in_lesson":5,"question_id":"M39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Strømtang for overlast', false, 1),
    (q_id, 'B', '**Regn Zs og sammenlign med tabell 41A** — jording/vern-dimensjonering, ikke første feilsøkingssteg her', true, 2),
    (q_id, 'C', 'Megger L–PE ved RCD-tripping', false, 3),
    (q_id, 'D', 'PE-kontinuitet ved «prikk»', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maaling-feilsoking. Run phase2_maaling_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'malefeil-eksamen';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maaling-feilsoking/malefeil-eksamen';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Du har **2 minutter** på eksamen og skal velge **målerutine** før probene settes på **ukjent feil** i tavle. Hva er **beste rekkefølge**?',
    'L6 **5-stegs sjekkliste** — systematikk slår gjetting under tidspress.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M40","sort_in_lesson":6,"question_id":"M40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Mål alt tilfeldig — tid spart', false, 1),
    (q_id, 'B', 'Start med megger live', false, 2),
    (q_id, 'C', 'Bytt vern først — så mål', false, 3),
    (q_id, 'D', '**Symptom → instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter**', true, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'maaling-feilsoking'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'maaling-feilsoking';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'maaling-feilsoking';
-- Expected: 160