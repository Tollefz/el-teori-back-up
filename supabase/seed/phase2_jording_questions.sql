-- Phase 2 Jording quiz questions
-- Source: docs/QUIZ_DRAFT_JORDING.md v1.0.1 · content_version 1.0.0
-- Run after phase2_jording_lessons_content.sql
-- 40 questions × 4 options = 160 question_options
-- Full micro-lessons applied in phase2_jording_explanations_v1.sql
-- Regenerate: node scripts/generate_phase2_jording_seed.mjs

-- Preflight: fail fast if Phase 2 Jording lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('jording-potentialutjevning', 'jording-formaal'),
    ('jording-potentialutjevning', 'tn-tt-it'),
    ('jording-potentialutjevning', 'pen-pe-n'),
    ('jording-potentialutjevning', 'potentialutjevning'),
    ('jording-potentialutjevning', 'jordingsanlegg')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 2 Jording lessons missing: %. Run phase2_jording_lessons_content.sql first.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Idempotent: remove prior Phase 2 Jording seed questions
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '2'
    AND metadata->>'module_slug' = 'jording-potentialutjevning';

  -- jording-potentialutjevning/jording-formaal (8 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved verifikasjon av ny stikkontaktkurs måler montøren 0,3 Ω mellom PE-klemme i stikk og PE-skinne i tavle. Automat B16 er montert. Hva er hovedformålet med denne målingen i forhold til jordingsfunksjonen?',
    'PE-kontinuitet og lav impedans i sløyfe (fase → feil → PE → tilbake) er grunnlaget for automatisk utkobling. Målingen verifiserer feilstrømvei — ikke isolasjon eller jordelektrode alene.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J01","sort_in_lesson":1,"question_id":"J01"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bekrefte lav impedans i feilstrømsløyfe slik at vern kan utløse raskt ved jordfeil — ikke «måle jord» generelt', true, 1),
    (q_id, 'B', 'Erstatte isolasjonsmåling L–PE', false, 2),
    (q_id, 'C', 'Dokumentere at PE har samme spenning som N under normal drift', false, 3),
    (q_id, 'D', 'Vise at jordelektroden alene har riktig motstand', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva skiller beskyttelsesjord (PE) fra funksjonsjord i et TN-anlegg?',
    'PE har sikkerhetsfunksjon (feilstrøm + potentialutjevning). Funksjonsjord (f.eks. skjerm, støy) skal ikke erstatte PE. Eksamensfelle: blande «jord» uten å skille formål.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J02","sort_in_lesson":2,"question_id":"J02"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PE er del av feilbeskyttelsessystemet og skal føre feilstrøm — funksjonsjord er for drift/EMC og erstatter ikke PE', true, 1),
    (q_id, 'B', 'PE og funksjonsjord er alltid samme leder i bolig', false, 2),
    (q_id, 'C', 'Funksjonsjord kan brukes som PE hvis tverrsnittet er stort nok', false, 3),
    (q_id, 'D', 'PE brukes kun i IT-system — aldri i TN', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Klasse I-komfyr er koblet med 5G6. Montøren finner at grønn/gul leder er koblet til N-klemme i tavle fordi «det er jordet uansett i TN». Hva er feilen?',
    'PE og N har samme potensial i normal drift, men **forskjellig funksjon**. PE skal kun føre feilstrøm. Feilkobling gir farlige tilstander ved N-brudd og forstyrrer feilbeskyttelse.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J03","sort_in_lesson":3,"question_id":"J03"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PE er koblet som N — arbeidsstrøm kan gå i beskyttelsesleder; ved brudd i N kan kapsling bli spenningssatt', true, 1),
    (q_id, 'B', 'Komfyr krever alltid IT-system', false, 2),
    (q_id, 'C', '5G6 kan ikke brukes til komfyr — kun 3G2,5', false, 3),
    (q_id, 'D', 'Feilen er ufarlig fordi TN har felles jordpunkt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvorfor er PE obligatorisk for klasse I-utstyr, men normalt unødvendig for klasse II?',
    'Beskyttelsesklasse avgjør om PE er påkrevd. Klasse II (dobbeltisolert) skal ikke kobles til PE med mindre produkt/normal krever det. Eksamensfelle: «alt trenger jord».',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J04","sort_in_lesson":4,"question_id":"J04"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Klasse I har bare grunnleggende isolasjon — ved feil trengs PE for feilstrømvei; klasse II har dobbelt/forsterket isolasjon uten PE-krav', true, 1),
    (q_id, 'B', 'Klasse II har sterkere PE enn klasse I', false, 2),
    (q_id, 'C', 'Klasse I er unntatt FEL i bolig', false, 3),
    (q_id, 'D', 'Klasse II krever PEN i stedet for PE', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'RCD 30 mA på vaskekjøkkenkurs utløser jevnlig. Huseieren ber montøren «fjerne jordlederen så RCD-en slutter å plage». Hva er riktig faglig respons?',
    'RCD som utløser signaliserer feil eller lekkasje. Å fjerne PE eliminerer beskyttelse mot indirekte berøring — livsfarlig og i strid med FEL/NEK. Riktig vei: feilsøk og utbedring.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J05","sort_in_lesson":5,"question_id":"J05"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Avvise — PE skal være intakt; finn og utbedre lekkasje/isolasjonssvikt, ikke fjern feilstrømvei', true, 1),
    (q_id, 'B', 'Fjern PE midlertidig og dokumenter muntlig til eier', false, 2),
    (q_id, 'C', 'Bytt RCD til 300 mA i stedet for å finne feil', false, 3),
    (q_id, 'D', 'Koble PE til N i stikkontakten — da forsvinner utløsningen permanent', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er riktig om PE og RCD i TN-anlegg?',
    'Eksamensfelle: «RCD = slipper PE». Ved indirekte berøring trengs både lavimpedans returvei (PE) og rask utkobling (RCD/MCB). FEL § 21 krever jordfeilvern der relevant.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J06","sort_in_lesson":6,"question_id":"J06"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'De supplerer hverandre — PE gir feilstrømvei; RCD oppdager differanse/lekkasje — RCD erstatter ikke PE', true, 1),
    (q_id, 'B', 'RCD gjør PE overflødig i alle kurser', false, 2),
    (q_id, 'C', 'PE er kun nødvendig der det ikke finnes RCD', false, 3),
    (q_id, 'D', 'RCD krever at N og PE er koblet sammen i hver stikkontakt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren skal montere utendørs stikk med metallkapsling. Kunden spør hvorfor grønn/gul leder må kobles til egen PE-klemme og ikke bare til metallkassen «som jordes via skruene». Hva er riktig svar?',
    'Beskyttelsesjord skal være kontrollert leder med dokumentert kontinuitet. Kapsling jordes via **PE-leder**, ikke bare mekanisk feste. Verifiseres ved ferdigstillelse (FEL § 12).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J07","sort_in_lesson":7,"question_id":"J07"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PE skal være definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne — tilfeldig kapslingskontakt er ikke godkjent feilstrømvei', true, 1),
    (q_id, 'B', 'Metallkapsling trenger aldri PE utendørs', false, 2),
    (q_id, 'C', 'PE kan kobles via vannrør i stedet', false, 3),
    (q_id, 'D', 'Utendørs stikk er unntatt jordingskrav i TN', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-formaal';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jording-formaal';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved jordfeil i vaskemaskin (L til kapsling) i TN-C-S-anlegg — hvilken beskrivelse av strømveien er riktig?',
    'I TN lukkes feilkretsen via PE/PEN til jordet nøytralpunkt. Det gir høy nok feilstrøm til vernutløsning. Jordspyd alene er ikke hovedreturvei i TN — det er nettets jordede nøytral.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J08","sort_in_lesson":8,"question_id":"J08"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Feilstrøm: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator', true, 1),
    (q_id, 'B', 'Feilstrøm går direkte i jordelektroden uten å passere vern', false, 2),
    (q_id, 'C', 'Feilstrøm returnerer via avløpsrør til kommunalt vann', false, 3),
    (q_id, 'D', 'Feilstrøm går kun via RCD-sensoren — ikke via PE', false, 4);

  -- jording-potentialutjevning/tn-tt-it (8 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket jordingsarrangement er **dominerende** i norske bolig- og småhusanlegg fra lavspenningsnett?',
    'Norsk standard: TN-C-S fra nettleverandør. PEN splittes i hovedfordeling. TN-S finnes, men typisk **etter** splitt — ikke som nettform fra gaten i bolig.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J09","sort_in_lesson":1,"question_id":"J09"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'TN-C-S — PEN i inntak, splitt til N og PE i hovedfordeling', true, 1),
    (q_id, 'B', 'TT — lokal jordelektrode som eneste returvei', false, 2),
    (q_id, 'C', 'IT — isolert nett uten jordfeilreturvei', false, 3),
    (q_id, 'D', 'TN-S fra nett med separate N og PE hele veien fra transformator til stikk', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier av eldre hytte uten innlagt strøm vil ha solcelle med lokal jordelektrode og **ingen** tilknytning til offentlig TN-nett. Jordfeil skal begrenses via RCD og lav spenning. Hvilket system er mest relevant å vurdere?',
    'TT: all feilstrøm via **lokal** jordelektrode. Typisk for isolerte anlegg uten TN-inntak. IT krever isolert forsyning — annet prinsipp. Eksamensfelle: TT vs TN i Norge.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J10","sort_in_lesson":2,"question_id":"J10"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'TT — lokal jordelektrode som feilreturvei; RCD som tilleggsvern', true, 1),
    (q_id, 'B', 'TN-C-S — krever PEN fra nett', false, 2),
    (q_id, 'C', 'IT — krever galvanisk adskilt fordeling uten jordelektrode', false, 3),
    (q_id, 'D', 'TN-C — PEN hele veien til alle kurser uten splitt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva kjennetegner et **IT-system** på oversiktsnivå?',
    'IT brukes i spesialanlegg (sykehus, UPS-drift). Første jordfeil utløser normalt ikke vern umiddelbart. Ikke boligstandard fra nett. Eksamensfelle: forveksle IT og TN.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J11","sort_in_lesson":3,"question_id":"J11"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm; overvåking/utbedring kreves', true, 1),
    (q_id, 'B', 'Nøytral og PE er kombinert i PEN hele veien', false, 2),
    (q_id, 'C', 'All feilstrøm returnerer via offentlig TN-PEN', false, 3),
    (q_id, 'D', 'IT er standard i norske eneboliger fra nett', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren måler høy jordingsmotstand (RA > 200 Ω) på hyttens jordelektrode i **TT-anlegg**. RCD 30 mA er montert. Hva er hovedkonsekvensen?',
    'I TT er jordelektrode **returvei**. Høy RA → høyere Zs → lavere feilstrøm. RCD beskytter mot lekkasje, men systemforståelse krever at montøren skiller TN (nett-returvei) fra TT (lokal electrode).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J12","sort_in_lesson":4,"question_id":"J12"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Feilstrøm ved jordfeil kan bli for lav til rask vernutløsning — RCD kan fortsatt verne person, men loop/feilstrøm må vurderes samlet', true, 1),
    (q_id, 'B', 'Ingen konsekvens — TN og TT har samme krav til RA', false, 2),
    (q_id, 'C', 'Hytta konverteres automatisk til TN-C-S', false, 3),
    (q_id, 'D', 'PE kan fjernes når RA er høy', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er hovedforskjellen mellom TN og TT ved **indirekte berøring**?',
    'Kjerneprinsipp på ELE3030: **hvor** feilstrømmen returnerer. TN = nett. TT = jord lokalt. Bestemmer Zs, vernutløsning og feilsøkingsstrategi.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J13","sort_in_lesson":5,"question_id":"J13"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'TN: feilstrøm returnerer via nettets jordede nøytral (PEN/PE) · TT: via lokal jordelektrode og jord', true, 1),
    (q_id, 'B', 'TN har ingen jordelektrode · TT har ingen PE', false, 2),
    (q_id, 'C', 'TN krever aldri RCD · TT krever alltid IT-trafo', false, 3),
    (q_id, 'D', 'Forskjellen er kun navn — funksjonen er identisk', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Nytt næringsbygg får TN-S fra transformatorrom — separate N og PE fra trafo hele veien. Montør fra boligbakgrunn sier: «Det er som TN-C-S, bare to ledere extra.» Hva er riktig presisering?',
    'TN-S: N og PE adskilt fra kilde. TN-C-S: PEN til splitt. Eksamensfelle: tro at «alt TN er likt» — PEN-regler og splitt gjelder spesifikt TN-C-S.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J14","sort_in_lesson":6,"question_id":"J14"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'I TN-S er N og PE **aldri** kombinert — det er ikke PEN i fordeling; regler for PEN og splittpunkt gjelder annerledes enn TN-C-S-inntak', true, 1),
    (q_id, 'B', 'TN-S og TN-C-S er identiske etter hovedtavle', false, 2),
    (q_id, 'C', 'TN-S krever IT-trafo i tillegg', false, 3),
    (q_id, 'D', 'TN-S tillater N og PE sammen i underfordelinger', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvorfor er lav **sløyfeimpedans (Zs)** kritisk i TN-system for vernutløsning?',
    'Zs = impedans i løkke fase → feil → PE → tilbake. U = Z × I. For rask utkobling ved 230 V må feilstrømmen bli tilstrekkelig høy. Verifiseres ved ferdigstillelse (NEK 400-6).',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J15","sort_in_lesson":7,"question_id":"J15"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lav Zs gir høy feilstrøm som utløser MCB/vern innen tillatt tid — høy Zs kan gi for langsom utkobling ved jordfeil', true, 1),
    (q_id, 'B', 'Zs måler kun jordelektrodens RA — irrelevant for TN', false, 2),
    (q_id, 'C', 'Zs gjelder bare IT-system', false, 3),
    (q_id, 'D', 'Høy Zs er alltid ønskelig for å spare energi', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'tn-tt-it';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/tn-tt-it';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Elevarbeider sier: «Vi har TN fra nett, så jordelektroden i fundamentet brukes bare som pynt.» Hva er riktig i typisk TN-C-S bolig?',
    'Eksamensfelle: «jordspyd = all jordning». I TN er nettets jordede nøytral hovedreturvei. Lokal electrode kobles typisk til hovedjordingsklemme for utjevning og jordingsanlegg — ikke som erstatning for PEN.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J16","sort_in_lesson":8,"question_id":"J16"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Jordspyd/fundamentjord er del av jordingsanlegg (utjevning, ekvipotential) — men **feilreturvei** ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode', true, 1),
    (q_id, 'B', 'Jordspyd er alltid feilreturvei — PEN spiller ingen rolle', false, 2),
    (q_id, 'C', 'TN-C-S har aldri jordelektrode', false, 3),
    (q_id, 'D', 'Fundamentjord erstatter PE-skinne i tavle', false, 4);

  -- jording-potentialutjevning/pen-pe-n (8 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvor skal PEN normalt **splittes** til separate N og PE i et TN-C-S boliganlegg?',
    'TN-C-S: PEN fra inntak → **splitt i hovedfordeling** → N til N-skinne, PE til PE-skinne. Etter splitt: **aldri** koble N og PE sammen igjen. Kjernestoff ELE3030.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J17","sort_in_lesson":1,"question_id":"J17"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'I hovedfordeling — splittpunkt der PEN deles; deretter skal N og PE være separate', true, 1),
    (q_id, 'B', 'I hver stikkontakt for enkelthets skyld', false, 2),
    (q_id, 'C', 'PEN skal aldri splittes — fortsett som PEN til alle kurser', false, 3),
    (q_id, 'D', 'Kun i nettstation — ikke i bygget', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren finner 4-leder inntak (L, L, L, PEN) i gammel tavle. Han fortsetter PEN som grønn/gul leder til alle kurser «fordi det er PE-farge». Hva er feilen?',
    'Etter splitt: N og PE adskilt. PEN i kurs er feil (unntatt spesielle tilfeller før splitt). Eksamensfelle: grønn/gul farge = PE, men **PEN før splitt** har dobbelt ansvar.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J18","sort_in_lesson":2,"question_id":"J18"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PEN etter splittpunkt skal være **separate** N og PE — PEN videreført som enkeltleder til kurser bryter TN-C-S-prinsippet', true, 1),
    (q_id, 'B', 'PEN skal alltid byttes til rød leder etter tavle', false, 2),
    (q_id, 'C', 'PEN kan brukes som PE i kurser hvis merket «PE»', false, 3),
    (q_id, 'D', 'Feilen er ufarlig i bolig under 50 m²', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er riktig om **penetrering av PEN** gjennom RCD (jordfeilvern)?',
    'Typisk TN-C-S: splitt PEN før/ved tavle; RCD på utgående kurser der krav. PEN gjennom RCD gir feil drift (summen strømmer). Eksamensfelle på tavleoppsett.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J19","sort_in_lesson":3,"question_id":"J19"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PEN skal normalt **ikke** passere RCD — RCD monteres etter splitt, på kurser med L, N og PE', true, 1),
    (q_id, 'B', 'PEN skal alltid gjennom 30 mA RCD i inntak', false, 2),
    (q_id, 'C', 'PEN og PE skal kobles sammen etter RCD for å spare ledere', false, 3),
    (q_id, 'D', 'RCD erstatter splittpunkt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I underfordeling monteres 1-pol bryter i blå (N) leder for å kunne «slå av lyset helt». PE er intakt. Hva er riktig vurdering?',
    'Eksamensfelle: «bryter i N er trygt». N-brudd + feil kan gi spenning på kapsling. NEK/FEL krever forsvarlig kobling — typisk 2-pol for utkobling av kurs.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J20","sort_in_lesson":4,"question_id":"J20"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Bryter skal **ikke** plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med PE gi farlige tilstander; bruk 2-pol bryter eller kursvern', true, 1),
    (q_id, 'B', 'Bryter i N er alltid OK når PE er intakt', false, 2),
    (q_id, 'C', 'Bryter i PE er bedre alternativ', false, 3),
    (q_id, 'D', 'N skal alltid fjernes — kun L og PE i belysning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken leder i 3G2,5 mm² til stikkontakt fører **arbeidsstrøm tilbake** i normal drift?',
    'Normal drift: L → last → N. PE skal være strømløs (bortsett fra små lekkasjer). Eksamensfelle: PE som «returleder» i normal drift.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J21","sort_in_lesson":5,"question_id":"J21"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'N (nøytral) — blå', true, 1),
    (q_id, 'B', 'PE (grønn/gul) — feilstrøm og utjevning, ikke planlagt arbeidsstrøm', false, 2),
    (q_id, 'C', 'L og PE deler returstrøm likt', false, 3),
    (q_id, 'D', 'PEN i hver stikkontakt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved ombygging kobles nytt utstyr: montøren jumper N-skinne og PE-skinne i underfordeling «for bedre jording». Hovedfordeling har allerede splittet PEN. Hva er konsekvensen?',
    '**Eneste** tillatte N–PE-forbindelse er ved splittpunkt/hovedutjevning. Underfordeling-jumper = klassisk feil. Kan gi spenning på rør/kapslinger ved N-feil.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J22","sort_in_lesson":6,"question_id":"J22"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Brudd på TN-C-S — N og PE skal være adskilt etter splitt; jumper skaper uønsket arbeidsstrøm i PE og farlige feiltilstander', true, 1),
    (q_id, 'B', 'Tillatt hvis jumper er 6 mm²', false, 2),
    (q_id, 'C', 'Påkrevd i alle underfordelinger', false, 3),
    (q_id, 'D', 'Kun problem i IT-system', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva kjennetegner PEN-leder **før** splittpunkt i TN-C-S?',
    'PEN fører **normal returstrøm og feilstrøm**. Derfor: dimensjonering, kontinuitet og **ingen** omkobling/brudd for «service». Splitt isolerer funksjonene.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J23","sort_in_lesson":7,"question_id":"J23"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kombinert funksjon som både nøytral (arbeidsstrøm) og beskyttelsesjord (feilstrøm) — derfor strengere regler enn ren PE', true, 1),
    (q_id, 'B', 'Kun beskyttelsesjord — ingen arbeidsstrøm', false, 2),
    (q_id, 'C', 'Kun nøytral — PE er separat i inntak', false, 3),
    (q_id, 'D', 'PEN brukes bare i TT-system', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'pen-pe-n';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/pen-pe-n';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Skapleverandør leverer ferdig koblet tavle med PEN-inntak, men PE- og N-skinner er allerede forbundet med removable link merket «fabrikktest». Montøren installerer i bolig med TN-C-S. Hva skal gjøres?',
    'Tavler leveres ofte med midlertidig forbindelse. Montøren må sikre **korrekt splitt** og hovedutjevning. Eksamensfelle: glemme å fjerne/omkoble fabrikklink etter installasjon.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J24","sort_in_lesson":8,"question_id":"J24"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Følg dokumentasjon for splittpunkt — link/jumper skal håndteres slik at PEN splittes korrekt til N og PE; ikke la N og PE forbli sammen etter splitt unødig', true, 1),
    (q_id, 'B', 'La link sitte — fabrikktest overstyrer NEK', false, 2),
    (q_id, 'C', 'Fjern PE-skinne helt', false, 3),
    (q_id, 'D', 'Koble PEN direkte til jordelektrode uten N-skinne', false, 4);

  -- jording-potentialutjevning/potentialutjevning (8 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva skiller **hovedutjevning** fra **supplerende utjevning**?',
    'Hovedutjevning ved inntak/tavle. Supplerende i soner med høyere risiko (våtrom NEK 400-7-701). Sammen sikrer de lav potensialforskjell mellom deler bruker kan berøre samtidig.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J25","sort_in_lesson":1,"question_id":"J25"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Hovedutjevning kobler hovedjordingsklemme til innkommende ledende deler (rør, konstruksjon) i bygg · Supplerende utjevning kobler lokalt i rom (f.eks. våtrom) mellom utstyr, rør og PE', true, 1),
    (q_id, 'B', 'Hovedutjevning gjelder kun industri · supplerende kun utendørs', false, 2),
    (q_id, 'C', 'Supplerende utjevning erstatter PE i kurser', false, 3),
    (q_id, 'D', 'Begge er identiske — bare ulike navn', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Nytt bad etter NEK 400-7-701. Montøren kobler dusjarmatur, badekar og vannrør til **supplerende utjevningsklemme** med 4 mm² grønn/gul. Mangler kobling til PE i tavle. Hva er hovedavviket?',
    'Supplerende utjevning er del av totalt utjevningssystem — skal kobles til hovedjordingsklemme/PE. 7-701 stiller krav til ledende deler i våtrom. RCD erstatter ikke utjevning.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J26","sort_in_lesson":2,"question_id":"J26"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Supplerende utjevning skal kobles til **hovedutjevning/PE-system** — lokal klemme alene uten forbindelse til hovedjordingsklemme er ufullstendig', true, 1),
    (q_id, 'B', '4 mm² er for stort — kun 1,5 mm² tillatt', false, 2),
    (q_id, 'C', 'Våtrom krever ingen utjevning når RCD finnes', false, 3),
    (q_id, 'D', 'Kun avløpsrør skal utjevnes — ikke dusjarmatur', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilke ledende deler skal typisk inngå i **supplerende utjevning** i dusjsonen (NEK 400-7-701)?',
    '7-701: reduser potensialforskjell i våtrom. Metallrør, armatur og kar. Plastrør er normalt ikke ledende — eksamensfelle: «alt rør» uten å skille materiale.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J27","sort_in_lesson":3,"question_id":"J27"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør, og annet fast utstyr i sonen — koblet til utjevningsklemme', true, 1),
    (q_id, 'B', 'Kun L og N i kursen', false, 2),
    (q_id, 'C', 'Kun synlige PE-ledere i stikk — ikke rør', false, 3),
    (q_id, 'D', 'Kun plast avløpsrør — metall unntatt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eier vil ha speil med integrert lys og **ikke** trekke ekstra jordleder «fordi speilet henger på flis». Armaturen har utjevningsklemme. Hva er riktig?',
    'Utjevningsklemme på armatur indikerer krav. Mekanisk kontakt via flis/feste er ikke dokumentert utjevning. Typisk funn ved bad-oppgradering.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J28","sort_in_lesson":4,"question_id":"J28"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning — «henger på flis» er ikke godkjent jordforbindelse', true, 1),
    (q_id, 'B', 'Flis er ledende nok — ekstra leder unødvendig', false, 2),
    (q_id, 'C', 'Speil med lys er klasse II — alltid uten utjevning', false, 3),
    (q_id, 'D', 'Utjevning i våtrom gjelder kun badekar', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er formålet med **hovedutjevningsleder** mellom hovedjordingsklemme og innkommende vannrør (metall)?',
    'Hovedutjevning binder innkommende ledende tjenester (vann, gass, varme der relevant) til jordingsanlegg. Ved feil utenfor anlegg unngås farlig potensialforskjell inn i bygget.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J29","sort_in_lesson":5,"question_id":"J29"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sikre felles potensial mellom eksterne ledende deler og anleggets PE — redusere spenning ved feil på inntak', true, 1),
    (q_id, 'B', 'Føre arbeidsstrøm fra vannrør', false, 2),
    (q_id, 'C', 'Erstatte hovedsikring', false, 3),
    (q_id, 'D', 'Koble vannrør direkte til N-skinne', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved renovering byttes kobber vannrør med **plast** (PEX). Gammel hovedutjevning til vannrør er intakt. Hva bør montøren vurdere?',
    'Hovedutjevning gjelder **ledende** deler. Plastrør endrer behovet. Supplerende utjevning i bad (armatur, kar) gjelder uansett. Eksamensfelle: «rør = alltid utjevnes».',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J30","sort_in_lesson":6,"question_id":"J30"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Plastrør er normalt ikke ledende — hovedutjevning til vann kan **bortfalle**; dokumenter endring; øvrig utjevning i våtrom gjelder fortsatt', true, 1),
    (q_id, 'B', 'Hovedutjevning til plastrør er obligatorisk med 16 mm²', false, 2),
    (q_id, 'C', 'All utjevning i huset kan fjernes', false, 3),
    (q_id, 'D', 'PEX krever kobling til N i stedet for PE', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Elevarbeider måler 0,8 V mellom dusjarmatur og avløpsrør i ferdig bad med supplerende utjevning. Begge er koblet til samme klemme. Hva er best faglig tolkning?',
    'Utjevnet system skal ha minimal potensialforskjell mellom samtidig berørbare deler. Måling trigger sjekk av klemmer, lederdimensjon og forbindelse til hovedjord — ikke ignorere.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J31","sort_in_lesson":7,"question_id":"J31"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lav spenning kan skyldes strøm i PE/utjevning under drift eller dårlig kontakt — utjevning skal gi **nær samme potensial**; undersøk koblinger og kontinuitet til hovedjord', true, 1),
    (q_id, 'B', '0,8 V er alltid akseptabelt — ingen handling', false, 2),
    (q_id, 'C', 'Målingen beviser at utjevning er unødvendig', false, 3),
    (q_id, 'D', 'Koble avløp direkte til L for utjevning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'potentialutjevning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/potentialutjevning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilket regelverk angir **spesifikke krav** til elektriske installasjoner i våtrom (soner, utjevning, IP)?',
    '7-701 = våtrom. 722 = elbillading. Kap. 43 = overstrømsvern. Potentialutjevning i bad kobles til 7-701 + kap. 54 — ikke generell «jording» uten romkrav.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J32","sort_in_lesson":8,"question_id":"J32"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'NEK 400-7-701', true, 1),
    (q_id, 'B', 'NEK 400-7-722', false, 2),
    (q_id, 'C', 'NEK 400 kap. 43 alene', false, 3),
    (q_id, 'D', 'FEL § 27 alene', false, 4);

  -- jording-potentialutjevning/jordingsanlegg (8 questions)
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er **hovedjordingsklemme** (HJK) i fordelingstavle?',
    'HJK er knutepunkt for hele byggets jordings- og utjevningssystem. PE fra kurser, hovedutjevning og jordelektrode møtes her. Eksamensfelle: forveksle HJK med N-skinne.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J33","sort_in_lesson":1,"question_id":"J33"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sentralt tilkoblingspunkt for PE-skinne, hovedutjevningsledere og jordingsleder til jordelektrode', true, 1),
    (q_id, 'B', 'Klemme kun for N-ledere', false, 2),
    (q_id, 'C', 'Valgfri klemme for signalkabler', false, 3),
    (q_id, 'D', 'Samme som PEN-inntak — ingen separat funksjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved ferdigstillelse av ny bolig skal jordingsanlegg verifiseres. Montøren har målt isolasjon og RCD, men ikke jordingsmotstand eller PE-kontinuitet. Hva mangler i forhold til FEL § 12?',
    '§ 12: kontroll før bruk. NEK 400-6 spesifiserer målinger inkl. jordings- og utjevningsanlegg, PE kontinuitet, loop impedance der relevant. «RCD har testknapp» ≠ full verifikasjon.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J34","sort_in_lesson":2,"question_id":"J34"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'FEL § 12 krever kontroll og prøving — jordingsanlegg/PE-kontinuitet inngår i verifikasjon etter NEK 400-6, ikke bare funksjonstest av utstyr', true, 1),
    (q_id, 'B', 'Kun RCD-test er nok i bolig', false, 2),
    (q_id, 'C', 'Jordingsmotstand måles bare i TT — aldri TN', false, 3),
    (q_id, 'D', 'Verifikasjon er eiers ansvar — installatør leverer kun tavle', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er typisk funksjon til **fundamentjordspyd / jordelektrode** i TN-C-S enebolig?',
    'Jordspyd kobles til hovedjordingsklemme. I TN er nett jordpunkt for feilstrøm. Elektroden bidrar til jordingsanlegg og potensialutjevning mot jord — ikke PEN-erstatning.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J35","sort_in_lesson":3,"question_id":"J35"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Del av jordingsanlegget koblet til HJK — utjevning mot jord og supplement til jordingsanlegg; feilreturvei går primært via nett', true, 1),
    (q_id, 'B', 'Erstatning for PEN fra nettleverandør', false, 2),
    (q_id, 'C', 'Kun lynvern — ingen kobling til PE', false, 3),
    (q_id, 'D', 'Kobles til N-skinne — ikke PE', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Loop impedance Zs målt ved komfyrkurs: Zs = 1,2 Ω. Kurs B20, 230 V. Omtrentlig feilstrøm If ≈ 230/1,2 ≈ 192 A. Hva er riktig vurdering for TN-system?',
    'Zs-beregning: If = U/Zs. Lav Zs → høy If → rask MCB. B20 ved jordfeil krever tilstrekkelig feilstrøm. Eksamensfelle: «Zs bare i TT». Verifiseres etter NEK 400-6.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J36","sort_in_lesson":4,"question_id":"J36"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Høy nok feilstrøm til rask utløsning av B20 ved jordfeil — forutsatt at måling og kobling er korrekt; Zs dokumenteres ved verifikasjon', true, 1),
    (q_id, 'B', 'Zs er irrelevant når RCD finnes på annen kurs', false, 2),
    (q_id, 'C', '192 A er for lavt — alltid minimum 1000 A', false, 3),
    (q_id, 'D', 'Zs gjelder bare TT — målingen er meningsløs i TN', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Montøren finner korrosjon på jordingsklemme ved jordelektrode. PE-skinne i tavle er OK. Han utelater reparasjon «fordi TN har nett-jord». Hva er riktig?',
    'Jordingsanlegg er permanent sikkerhetsinstallasjon. Selv i TN skal electrode og klemmer vedlikeholdes. FEL § 12 ved ny/endret installasjon krever forsvarlig tilstand.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J37","sort_in_lesson":5,"question_id":"J37"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Jordingsanlegg skal være intakt — korrosjon ved HJK/electrode svekker utjevning og kan øke Zs; utbedre og dokumentere', true, 1),
    (q_id, 'B', 'Korrosjon på jordelektrode er alltid ufarlig i TN', false, 2),
    (q_id, 'C', 'Fjern jordelektrode helt i TN', false, 3),
    (q_id, 'D', 'Koble jordelektrode til N i stedet', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva måles typisk med **jordingsmotstand (RA)** for jordelektrode?',
    'RA-måling (fall-of-potential e.l.) dokumenterer electrode. Særlig viktig i TT; i TN supplerer det total jordingsanlegg. Skilles fra PE-kontinuitet (lav Ω) og Zs (loop).',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J38","sort_in_lesson":6,"question_id":"J38"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Motstand mellom electrode og jord — verifiserer at jordingsanlegget har tilstrekkelig kontakt med jord', true, 1),
    (q_id, 'B', 'Motstand mellom L og N under last', false, 2),
    (q_id, 'C', 'Isolasjon mellom PE og L', false, 3),
    (q_id, 'D', 'Spenningsfall på PEN i inntak', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ny garasje med egen underfordeling får PE fra hovedtavle via 16 mm² grønn/gul. Montøren vurderer separat jordelektrode i garasjefundament **i tillegg**, koblet til lokal PE-skinne. Hovedtavle har TN-C-S. Hva er riktig prinsipp?',
    'Underbygg skal være del av **samme** jordingsanlegg. PE fra hoved-HJK. Lokal electrode kobles typisk til lokal PE/HJK for utjevning — koordinert, ikke isolert TT uten grunn.',
    2,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J39","sort_in_lesson":7,"question_id":"J39"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Garasje-PE skal føres fra hovedjordingsklemme — lokal electrode kan kobles som **supplement** til samme jordingsanlegg, ikke erstatte hoved-PE; unngå jordingsløkker og spenningsforskjell', true, 1),
    (q_id, 'B', 'Garasje skal alltid ha helt separat TT-system', false, 2),
    (q_id, 'C', 'Lokal electrode skal kobles til N i garasje', false, 3),
    (q_id, 'D', 'PE fra hovedtavle er unødvendig når garasje har jordspyd', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: jording-potentialutjevning. Run phase2_jording_lessons_content.sql first.';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsanlegg';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: jording-potentialutjevning/jordingsanlegg';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Eksamensspørsmål: «Hvilken påstand om jording i TN-C-S er **feil**?»',
    'Type «finn feil påstand»-oppgave. PE skal **ikke** brytes for drift/service (unntatt spesialtilfeller med tydelig merking og sikkerhet). PEN splitt, Zs og hovedutjevning er korrekte påstander.',
    3,
    TRUE,
    '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J40","sort_in_lesson":8,"question_id":"J40"}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PE kan brytes med bryter for service akkurat som N', true, 1),
    (q_id, 'B', 'PEN splittes i hovedfordeling til N og PE', false, 2),
    (q_id, 'C', 'Lav Zs er nødvendig for rask vernutløsning ved jordfeil', false, 3),
    (q_id, 'D', 'Hovedutjevning kobler ledende inntak (vannrør) til hovedjordingsklemme', false, 4);

END $$;

-- Verification
SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'
WHERE m.slug = 'jording-potentialutjevning'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions
WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'jording-potentialutjevning';
-- Expected: 40

SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = 'jording-potentialutjevning';
-- Expected: 160