-- Phase 1 quiz questions (MVP-1) — Sprint H: micro-lesson explanations v3.0.0
-- Run after phase1_lessons_content.sql in Supabase SQL Editor
-- Or run combined: supabase/seed/apply_phase1.sql
-- 100 questions × 4 options = 400 question_options

-- Preflight: fail fast if Phase 1 lessons are missing
DO $$
DECLARE
  missing TEXT;
BEGIN
  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.module_slug, expected.lesson_slug)
  INTO missing
  FROM (VALUES
    ('grunnleggende-elektrisitet', 'elektriske-storrelser'),
    ('grunnleggende-elektrisitet', 'ohms-lov'),
    ('grunnleggende-elektrisitet', 'effekt-energi'),
    ('grunnleggende-elektrisitet', 'serie-parallell'),
    ('grunnleggende-elektrisitet', 'kretsskjema-grunnlag'),
    ('sikkerhet', 'risikovurdering'),
    ('sikkerhet', 'arbeid-ved-spenning'),
    ('sikkerhet', 'internkontroll-hms'),
    ('sikkerhet', 'verneutstyr'),
    ('sikkerhet', 'forstehjelp-strom'),
    ('fel-forskrifter', 'fel-innledning'),
    ('fel-forskrifter', 'beskyttelse-sjokk'),
    ('fel-forskrifter', 'overstrom-beskyttelse'),
    ('fel-forskrifter', 'jordfeil-rcd'),
    ('fel-forskrifter', 'rom-soner-ip'),
    ('maleteknikk', 'maleinstrumenter'),
    ('maleteknikk', 'male-spenning-strom'),
    ('maleteknikk', 'isolasjonsmotstand'),
    ('maleteknikk', 'jordingsmotstand'),
    ('maleteknikk', 'sikker-maling'),
    ('installasjon', 'fordelingstavle'),
    ('installasjon', 'inntak-kurser'),
    ('installasjon', 'jording-potential'),
    ('installasjon', 'kabel-dimensjonering'),
    ('installasjon', 'vern-selektivitet')
  ) AS expected(module_slug, lesson_slug)
  LEFT JOIN public.modules m ON m.slug = expected.module_slug
  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug
  WHERE l.id IS NULL;

  IF missing IS NOT NULL THEN
    RAISE EXCEPTION 'Phase 1 lessons missing: %. Run supabase/seed/phase1_lessons_content.sql (or apply_phase1.sql) before phase1_questions.sql.', missing;
  END IF;
END $$;

DO $$
DECLARE
  q_id UUID;
  mod_id UUID;
  les_id UUID;
BEGIN
  -- Remove prior Phase 1 seed questions (idempotent re-run)
  DELETE FROM public.questions
  WHERE metadata->>'phase' = '1';

  -- Remove legacy dev questions on obsolete lessons
  DELETE FROM public.questions
  WHERE lesson_id IN (
    SELECT l.id FROM public.lessons l
    JOIN public.modules m ON m.id = l.module_id
    WHERE (m.slug = 'grunnleggende-elektrisitet' AND l.slug = 'intro')
       OR (m.slug = 'sikkerhet' AND l.slug = 'ppe')
  );

  -- grunnleggende-elektrisitet/elektriske-storrelser
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-storrelser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/elektriske-storrelser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er enheten for elektrisk spenning?',
    'Riktig svar: Volt (V)

Hvorfor riktig svar er riktig
Volt (V) er SI-enheten for elektrisk spenning, og det er det første du må ha rett på eksamen — og i praksis. Spenning er den «drivkraften» som presser strøm gjennom ledere og laster. Uten riktig enhetsbegrep kan du ikke lese målinger, tolke utstyrsmerkinger eller dimensjonere en kurs riktig. Alle spenningsprøvere, multimetre og tavlemerkinger bruker volt.

Hva konseptet betyr
Spenning forteller hvor mye energi som driver ladningene mellom to punkter i kretsen. Symbol: U, enhet: volt (V). Dette er én av fire grunnstørrelser montøren bruker daglig — spenning (V), strøm (A), motstand (Ω) og effekt (W). Forstår du disse fire og enhetene deres, har du grunnlaget for alt videre arbeid med dimensjonering og feilsøking.

Praktisk eksempel fra elektrikerfaget
Når montøren feilsøker en stikkontakt i stua, holder han spenningsprøveren mellom fase (L) og nøytral (N) og leser av 230 V. Det er volt. Hadde kontakten vært død, ville prøveren vist 0 V. Feiltolker montøren enheten og tror det er ampere, kan han velge feil vern eller kabel til kursen.

⚠️ Typisk eksamensfelle
Mange velger ampere fordi de kobler «elektrisitet» direkte til strøm, eller watt fordi det står på apparater. Spørsmålet spør om enheten for spenning — da er volt det eneste riktige svaret. Ampere, ohm og watt er enheter for helt andre størrelser.

Hvorfor de andre svarene er feil
• Ampere (A) — Ampere (A) er enheten for strøm — altså hvor mye som flyter. En B16-sikring angir 16 A strøm, ikke 16 volt spenning. Forveksler du disse to, kan du dimensjonere kurs helt feil.
• Ohm (Ω) — Ohm (Ω) er enheten for motstand — hvor vanskelig det er for strøm å flyte gjennom en leder. Motstand begrenser strøm ved gitt spenning, men er en helt annen størrelse enn spenning.
• Watt (W) — Watt (W) er enheten for effekt — hvor mye energi som omsettes per sekund. Effekt beregnes som P = U × I, men er ikke det samme som spenning og har sin helt egen enhet.

Huskeregel
Hvis du ser enheten volt (V) i en oppgave, handler det alltid om spenning (U). Ampere = strøm, ohm = motstand, watt = effekt.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Volt (V)","why_correct":"Volt (V) er SI-enheten for elektrisk spenning, og det er det første du må ha rett på eksamen — og i praksis. Spenning er den «drivkraften» som presser strøm gjennom ledere og laster. Uten riktig enhetsbegrep kan du ikke lese målinger, tolke utstyrsmerkinger eller dimensjonere en kurs riktig. Alle spenningsprøvere, multimetre og tavlemerkinger bruker volt.","concept":"Spenning forteller hvor mye energi som driver ladningene mellom to punkter i kretsen. Symbol: U, enhet: volt (V). Dette er én av fire grunnstørrelser montøren bruker daglig — spenning (V), strøm (A), motstand (Ω) og effekt (W). Forstår du disse fire og enhetene deres, har du grunnlaget for alt videre arbeid med dimensjonering og feilsøking.","practical":"Når montøren feilsøker en stikkontakt i stua, holder han spenningsprøveren mellom fase (L) og nøytral (N) og leser av 230 V. Det er volt. Hadde kontakten vært død, ville prøveren vist 0 V. Feiltolker montøren enheten og tror det er ampere, kan han velge feil vern eller kabel til kursen.","exam_trap":"⚠️ **Typisk eksamensfelle:** Mange velger ampere fordi de kobler «elektrisitet» direkte til strøm, eller watt fordi det står på apparater. Spørsmålet spør om enheten for spenning — da er volt det eneste riktige svaret. Ampere, ohm og watt er enheter for helt andre størrelser.","wrong_options":[{"option_text":"Ampere (A)","reason":"Ampere (A) er enheten for strøm — altså hvor mye som flyter. En B16-sikring angir 16 A strøm, ikke 16 volt spenning. Forveksler du disse to, kan du dimensjonere kurs helt feil."},{"option_text":"Ohm (Ω)","reason":"Ohm (Ω) er enheten for motstand — hvor vanskelig det er for strøm å flyte gjennom en leder. Motstand begrenser strøm ved gitt spenning, men er en helt annen størrelse enn spenning."},{"option_text":"Watt (W)","reason":"Watt (W) er enheten for effekt — hvor mye energi som omsettes per sekund. Effekt beregnes som P = U × I, men er ikke det samme som spenning og har sin helt egen enhet."}],"rule":"Hvis du ser enheten volt (V) i en oppgave, handler det alltid om spenning (U). Ampere = strøm, ohm = motstand, watt = effekt.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Volt (V)', true, 1),
    (q_id, 'B', 'Ampere (A)', false, 2),
    (q_id, 'C', 'Ohm (Ω)', false, 3),
    (q_id, 'D', 'Watt (W)', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-storrelser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/elektriske-storrelser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken spenning er normal fase–nøytral i norske boliganlegg?',
    'Riktig svar: 230 V

Hvorfor riktig svar er riktig
I norske boliger er spenningen mellom faseleder (L) og nøytral (N) 230 V vekselstrøm. Dette er det du møter hver eneste dag — alle stikkontakter, belysningskurser og vanlige apparater er dimensjonert for 230 V L–N. Kjenner du ikke dette grunntallet, risikerer du å velge feil utstyr eller misforstå målinger i en boliginstallasjon.

Hva konseptet betyr
Norsk lavspenningsnett leverer 230 V AC mellom fase og nøytral, og 400 V AC mellom to faser. Begge spenningsnivåene er i bruk i bolig: 230 V til stikkontakter og belysning, 400 V til trefase-kurs som komfyr og varmepumpe. Montøren må holde disse to fra hverandre for å velge riktig utstyr og lese målinger korrekt.

Praktisk eksempel fra elektrikerfaget
Montøren bytter en stikkontakt på kjøkken og forventer 230 V mellom L og N — og det stemmer. Skal han jobbe på komfyrkursen, kan han derimot måle 400 V mellom to faser (L1–L2). Forveksler han de to spenningsnivåene, risikerer han å koble til feil utstyr — med overbelastning eller sikringsutløsning som resultat.

⚠️ Typisk eksamensfelle
400 V er fristende fordi det også er en norsk nettspenning — men 400 V gjelder mellom to faser, ikke fase–nøytral. Spørsmålet spør spesifikt om fase–nøytral i bolig, og da er 230 V det eneste riktige.

Hvorfor de andre svarene er feil
• 400 V — 400 V er spenningen mellom to faser (L1–L2), og gjelder for eksempel komfyrkurs og trefasemotorer. Det er ikke standard fase–nøytral-spenning i bolig.
• 110 V — 110 V er standard nettspenning i USA og Japan. Norge har harmonisert med Europa og bruker 230 V som fasenøytral-spenning.
• 24 V — 24 V er en typisk styrespenning eller SELV-krets — for eksempel dørklokke eller termostat. Det er ikke spenningen du finner på vanlige boligkurser.

Huskeregel
Hvis du måler mellom L og N i en norsk bolig, skal du alltid få 230 V. Mellom to faser er det 400 V. Spørsmålet sier fase–nøytral, så svaret er 230 V.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"230 V","why_correct":"I norske boliger er spenningen mellom faseleder (L) og nøytral (N) 230 V vekselstrøm. Dette er det du møter hver eneste dag — alle stikkontakter, belysningskurser og vanlige apparater er dimensjonert for 230 V L–N. Kjenner du ikke dette grunntallet, risikerer du å velge feil utstyr eller misforstå målinger i en boliginstallasjon.","concept":"Norsk lavspenningsnett leverer 230 V AC mellom fase og nøytral, og 400 V AC mellom to faser. Begge spenningsnivåene er i bruk i bolig: 230 V til stikkontakter og belysning, 400 V til trefase-kurs som komfyr og varmepumpe. Montøren må holde disse to fra hverandre for å velge riktig utstyr og lese målinger korrekt.","practical":"Montøren bytter en stikkontakt på kjøkken og forventer 230 V mellom L og N — og det stemmer. Skal han jobbe på komfyrkursen, kan han derimot måle 400 V mellom to faser (L1–L2). Forveksler han de to spenningsnivåene, risikerer han å koble til feil utstyr — med overbelastning eller sikringsutløsning som resultat.","exam_trap":"⚠️ **Typisk eksamensfelle:** 400 V er fristende fordi det også er en norsk nettspenning — men 400 V gjelder mellom to faser, ikke fase–nøytral. Spørsmålet spør spesifikt om fase–nøytral i bolig, og da er 230 V det eneste riktige.","wrong_options":[{"option_text":"400 V","reason":"400 V er spenningen mellom to faser (L1–L2), og gjelder for eksempel komfyrkurs og trefasemotorer. Det er ikke standard fase–nøytral-spenning i bolig."},{"option_text":"110 V","reason":"110 V er standard nettspenning i USA og Japan. Norge har harmonisert med Europa og bruker 230 V som fasenøytral-spenning."},{"option_text":"24 V","reason":"24 V er en typisk styrespenning eller SELV-krets — for eksempel dørklokke eller termostat. Det er ikke spenningen du finner på vanlige boligkurser."}],"rule":"Hvis du måler mellom L og N i en norsk bolig, skal du alltid få 230 V. Mellom to faser er det 400 V. Spørsmålet sier fase–nøytral, så svaret er 230 V.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '230 V', true, 1),
    (q_id, 'B', '400 V', false, 2),
    (q_id, 'C', '110 V', false, 3),
    (q_id, 'D', '24 V', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-storrelser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/elektriske-storrelser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva måles i ampere (A)?',
    'Riktig svar: Strøm

Hvorfor riktig svar er riktig
Strøm (I) er den størrelsen vi måler i ampere (A), og det er ampere-verdien som avgjør om en sikring løser ut, om en kabel blir varm, eller om et anlegg er riktig dimensjonert. Kjenner du ikke til at strøm = ampere, kan du ikke forstå hva en B16-automat gjør eller bruke en strømtang riktig ved feilsøking.

Hva konseptet betyr
Elektrisk strøm beskriver hvor mange ladninger som passerer et punkt i kretsen per sekund. Symbol: I, enhet: ampere (A). Det er strømmen som skaper varme i ledere, utløser vern ved overlast og gir elektrisk sjokk. Strøm henger nøye sammen med spenning og motstand via Ohms lov: I = U/R.

Praktisk eksempel fra elektrikerfaget
En belysningskurs sikret med B10-automat tåler maksimalt 10 A. Montøren henger strømtangen rundt faseleder på komfyrkursen og leser av 16 A — da vet han at lasten er innenfor grensen for en B16-automat. Feiltolker han ampere som volt, kan han dimensjonere kursen feil og risikere overbelastning av kabelen.

⚠️ Typisk eksamensfelle
Strøm og spenning forveksles fordi begge «handler om elektrisitet». Spørsmålet nevner ampere eksplisitt — da er svaret strøm. Spenning måles i volt, motstand i ohm og effekt i watt.

Hvorfor de andre svarene er feil
• Spenning — Spenning måles i volt (V) og beskriver «trykket» som driver strøm gjennom kretsen — ikke selve mengden ladning som flyter per sekund.
• Motstand — Motstand måles i ohm (Ω) og sier noe om hvor vanskelig det er for strøm å passere gjennom en leder eller last. Det er ikke det samme som strøm.
• Effekt — Effekt måles i watt (W) og er produktet av spenning og strøm (P = U × I). Det er en avledet størrelse, ikke grunnenheten for strøm.

Huskeregel
Hvis du ser ampere (A) i en oppgave, handler det alltid om strøm (I). Husk: sikringer og strømtang opererer i ampere.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Strøm","why_correct":"Strøm (I) er den størrelsen vi måler i ampere (A), og det er ampere-verdien som avgjør om en sikring løser ut, om en kabel blir varm, eller om et anlegg er riktig dimensjonert. Kjenner du ikke til at strøm = ampere, kan du ikke forstå hva en B16-automat gjør eller bruke en strømtang riktig ved feilsøking.","concept":"Elektrisk strøm beskriver hvor mange ladninger som passerer et punkt i kretsen per sekund. Symbol: I, enhet: ampere (A). Det er strømmen som skaper varme i ledere, utløser vern ved overlast og gir elektrisk sjokk. Strøm henger nøye sammen med spenning og motstand via Ohms lov: I = U/R.","practical":"En belysningskurs sikret med B10-automat tåler maksimalt 10 A. Montøren henger strømtangen rundt faseleder på komfyrkursen og leser av 16 A — da vet han at lasten er innenfor grensen for en B16-automat. Feiltolker han ampere som volt, kan han dimensjonere kursen feil og risikere overbelastning av kabelen.","exam_trap":"⚠️ **Typisk eksamensfelle:** Strøm og spenning forveksles fordi begge «handler om elektrisitet». Spørsmålet nevner ampere eksplisitt — da er svaret strøm. Spenning måles i volt, motstand i ohm og effekt i watt.","wrong_options":[{"option_text":"Spenning","reason":"Spenning måles i volt (V) og beskriver «trykket» som driver strøm gjennom kretsen — ikke selve mengden ladning som flyter per sekund."},{"option_text":"Motstand","reason":"Motstand måles i ohm (Ω) og sier noe om hvor vanskelig det er for strøm å passere gjennom en leder eller last. Det er ikke det samme som strøm."},{"option_text":"Effekt","reason":"Effekt måles i watt (W) og er produktet av spenning og strøm (P = U × I). Det er en avledet størrelse, ikke grunnenheten for strøm."}],"rule":"Hvis du ser ampere (A) i en oppgave, handler det alltid om strøm (I). Husk: sikringer og strømtang opererer i ampere.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Strøm', true, 1),
    (q_id, 'B', 'Spenning', false, 2),
    (q_id, 'C', 'Motstand', false, 3),
    (q_id, 'D', 'Effekt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'elektriske-storrelser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/elektriske-storrelser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hvilken type strøm leverer det norske fordelingsnettet?',
    'Riktig svar: Vekselstrøm (AC)

Hvorfor riktig svar er riktig
Det norske fordelingsnettet leverer vekselstrøm (AC) med frekvens 50 Hz til alle boliger og næringsbygg. Dette er viktig å vite fordi all dimensjonering av installasjoner, valg av utstyr og forståelse av transformatorer bygger på at nettet er AC. Likestrøm finnes i batterier og elektronikk, men kommer ikke fra stikkontakten i veggen.

Hva konseptet betyr
Vekselstrøm (AC) skifter retning 50 ganger per sekund i Norge. Det er denne frekvensen som gjør det mulig å transformere spenningen opp og ned effektivt i distribusjonsnettet. Likestrøm (DC) flyter konstant i én retning og brukes i batterier, solcelleanlegg og elektronikk — men ikke direkte fra nettet til stikkontakten.

Praktisk eksempel fra elektrikerfaget
Montøren setter multimeteret i AC-modus og måler 230 V på stikkontakten — AC er riktig innstilling fordi nettet leverer vekselstrøm. Solcelleanlegget på taket produserer DC, men en inverter konverterer det til AC før strømmen kan brukes i boligen eller mates inn på nettet.

⚠️ Typisk eksamensfelle
Mange velger likestrøm (DC) fordi batterier, elbiler og ladetilkoblinger er synlige i hverdagen. Men spørsmålet handler om det norske fordelingsnettet — og det leverer alltid vekselstrøm (AC) til lavspenningsinstallasjoner.

Hvorfor de andre svarene er feil
• Likestrøm (DC) — Likestrøm (DC) brukes i batterier, solcellepaneler og etter likeretting i elektronikk — men ikke i selve fordelingsnettet som leverer strøm til boligen.
• Pulsstrøm — Pulsstrøm er ikke en standard strømform i norsk fordelingsnett. Nettet leverer sinusformet vekselstrøm, ikke pulser.
• Ingen av delene — Nettet leverer definitivt elektrisk energi — alternativet «ingen av delene» er faktisk feil og finnes ikke i virkeligheten.

Huskeregel
Hvis du kobler noe til en vanlig stikkontakt i Norge, er det alltid AC 230 V 50 Hz. DC finner du i batterier og etter omforming — ikke direkte fra nettet.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Vekselstrøm (AC)","why_correct":"Det norske fordelingsnettet leverer vekselstrøm (AC) med frekvens 50 Hz til alle boliger og næringsbygg. Dette er viktig å vite fordi all dimensjonering av installasjoner, valg av utstyr og forståelse av transformatorer bygger på at nettet er AC. Likestrøm finnes i batterier og elektronikk, men kommer ikke fra stikkontakten i veggen.","concept":"Vekselstrøm (AC) skifter retning 50 ganger per sekund i Norge. Det er denne frekvensen som gjør det mulig å transformere spenningen opp og ned effektivt i distribusjonsnettet. Likestrøm (DC) flyter konstant i én retning og brukes i batterier, solcelleanlegg og elektronikk — men ikke direkte fra nettet til stikkontakten.","practical":"Montøren setter multimeteret i AC-modus og måler 230 V på stikkontakten — AC er riktig innstilling fordi nettet leverer vekselstrøm. Solcelleanlegget på taket produserer DC, men en inverter konverterer det til AC før strømmen kan brukes i boligen eller mates inn på nettet.","exam_trap":"⚠️ **Typisk eksamensfelle:** Mange velger likestrøm (DC) fordi batterier, elbiler og ladetilkoblinger er synlige i hverdagen. Men spørsmålet handler om det norske fordelingsnettet — og det leverer alltid vekselstrøm (AC) til lavspenningsinstallasjoner.","wrong_options":[{"option_text":"Likestrøm (DC)","reason":"Likestrøm (DC) brukes i batterier, solcellepaneler og etter likeretting i elektronikk — men ikke i selve fordelingsnettet som leverer strøm til boligen."},{"option_text":"Pulsstrøm","reason":"Pulsstrøm er ikke en standard strømform i norsk fordelingsnett. Nettet leverer sinusformet vekselstrøm, ikke pulser."},{"option_text":"Ingen av delene","reason":"Nettet leverer definitivt elektrisk energi — alternativet «ingen av delene» er faktisk feil og finnes ikke i virkeligheten."}],"rule":"Hvis du kobler noe til en vanlig stikkontakt i Norge, er det alltid AC 230 V 50 Hz. DC finner du i batterier og etter omforming — ikke direkte fra nettet.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Vekselstrøm (AC)', true, 1),
    (q_id, 'B', 'Likestrøm (DC)', false, 2),
    (q_id, 'C', 'Pulsstrøm', false, 3),
    (q_id, 'D', 'Ingen av delene', false, 4);

  -- grunnleggende-elektrisitet/ohms-lov
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/ohms-lov';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ohms lov er:',
    'Riktig svar: U = I × R

Hvorfor riktig svar er riktig
Ohms lov — U = I × R — er den viktigste formelen i elektrofaget. Den beskriver sammenhengen mellom spenning, strøm og motstand, og du trenger den til dimensjonering, beregning og feilsøking. På eksamen dukker den opp i mange former, og du må kjenne den opprinnelige formelen for å avlede de andre. Vet du at U = I × R, kan du alltid finne den ukjente størrelsen.

Hva konseptet betyr
Ohms lov sier at spenningen (U) over en motstand er lik strømmen (I) gjennom den multiplisert med motstanden (R). Formelen kan omformes til I = U/R for å finne strøm, og R = U/I for å finne motstand. Loven gjelder for resistive laster — altså varmeelementer, glødepærer og resistorer — i likestrøm og resistiv vekselstrøm.

Praktisk eksempel fra elektrikerfaget
Montøren feilsøker en varmeovn med R = 23 Ω som er tilkoblet 230 V. Han bruker I = U/R = 230/23 = 10 A for å sjekke om B10-automaten er passende for lasten. Hadde han brukt feil formel, ville han kommet frem til feil strøm og kanskje valgt et vern som enten løser ut unødvendig eller ikke beskytter kabelen godt nok.

⚠️ Typisk eksamensfelle
P = U × I er effektformelen — den forveksles ofte med Ohms lov på eksamen. Ohms lov handler bare om spenning (U), strøm (I) og motstand (R) — ikke effekt (P). Ser du R i formelen, er det Ohms lov. Ser du P, er det effektformelen.

Hvorfor de andre svarene er feil
• P = U × I — P = U × I er effektformelen som gir deg effekten i watt — ikke forholdet mellom spenning, strøm og motstand som Ohms lov beskriver.
• R = P × I — R = P × I er dimensjonsmessig feil. Motstand beregnes alltid med R = U/I, ikke ved å multiplisere effekt med strøm.
• I = P × R — I = P × R er feil. Strøm fra Ohms lov er I = U/R, og strøm fra effektformelen er I = P/U — ikke produktet av effekt og motstand.

Huskeregel
Ohms lov: U = I × R. Husk trekanten: dekk over den du vil finne. Dekker du U, ser du I × R. Dekker du I, ser du U/R.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"U = I × R","why_correct":"Ohms lov — U = I × R — er den viktigste formelen i elektrofaget. Den beskriver sammenhengen mellom spenning, strøm og motstand, og du trenger den til dimensjonering, beregning og feilsøking. På eksamen dukker den opp i mange former, og du må kjenne den opprinnelige formelen for å avlede de andre. Vet du at U = I × R, kan du alltid finne den ukjente størrelsen.","concept":"Ohms lov sier at spenningen (U) over en motstand er lik strømmen (I) gjennom den multiplisert med motstanden (R). Formelen kan omformes til I = U/R for å finne strøm, og R = U/I for å finne motstand. Loven gjelder for resistive laster — altså varmeelementer, glødepærer og resistorer — i likestrøm og resistiv vekselstrøm.","practical":"Montøren feilsøker en varmeovn med R = 23 Ω som er tilkoblet 230 V. Han bruker I = U/R = 230/23 = 10 A for å sjekke om B10-automaten er passende for lasten. Hadde han brukt feil formel, ville han kommet frem til feil strøm og kanskje valgt et vern som enten løser ut unødvendig eller ikke beskytter kabelen godt nok.","exam_trap":"⚠️ **Typisk eksamensfelle:** P = U × I er effektformelen — den forveksles ofte med Ohms lov på eksamen. Ohms lov handler bare om spenning (U), strøm (I) og motstand (R) — ikke effekt (P). Ser du R i formelen, er det Ohms lov. Ser du P, er det effektformelen.","wrong_options":[{"option_text":"P = U × I","reason":"P = U × I er effektformelen som gir deg effekten i watt — ikke forholdet mellom spenning, strøm og motstand som Ohms lov beskriver."},{"option_text":"R = P × I","reason":"R = P × I er dimensjonsmessig feil. Motstand beregnes alltid med R = U/I, ikke ved å multiplisere effekt med strøm."},{"option_text":"I = P × R","reason":"I = P × R er feil. Strøm fra Ohms lov er I = U/R, og strøm fra effektformelen er I = P/U — ikke produktet av effekt og motstand."}],"rule":"Ohms lov: U = I × R. Husk trekanten: dekk over den du vil finne. Dekker du U, ser du I × R. Dekker du I, ser du U/R.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'U = I × R', true, 1),
    (q_id, 'B', 'P = U × I', false, 2),
    (q_id, 'C', 'R = P × I', false, 3),
    (q_id, 'D', 'I = P × R', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/ohms-lov';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'En last har R = 23 Ω og U = 230 V. Hva er strømmen?',
    'Riktig svar: 10 A

Hvorfor riktig svar er riktig
Med Ohms lov I = U/R deler vi spenningen på motstanden: 230 V ÷ 23 Ω = 10 A. Dette er en typisk regnoppgave på eksamen med norske verdier som du vil møte i hverdagen — en varmeovn eller et varmeelement med rundt 23 Ω tilkoblet 230 V trekker nøyaktig 10 A. Regner du feil, kan du velge feil automat og risikere overbelastning av kabel.

Hva konseptet betyr
Strømberegning med Ohms lov krever at du kjenner to av tre størrelser. Her er U = 230 V og R = 23 Ω. Strømmen blir spenningen delt på motstanden: I = U/R. Husk at resultatet alltid skal oppgis i ampere, og kontroller at svaret er logisk — en last på 23 Ω ved 230 V skal ikke gi hundrevis av ampere.

Praktisk eksempel fra elektrikerfaget
Montøren sjekker en varmeovn på 230 V med 23 Ω motstand. Han beregner I = 230/23 = 10 A og ser at en B10- eller B13-automat er riktig. Kabelvalg 1,5 mm² tåler 10 A, men hvis strømmen hadde vært feil beregnet til 23 A, ville han valgt for tynn kabel og skapt brannfare over tid.

⚠️ Typisk eksamensfelle
Den vanligste feilen er å lese av motstandsverdien (23) som strøm uten å regne — da svarer man 23 A. En annen vanlig feil er å multiplisere i stedet for å dele. Husk: I = U/R betyr spenning delt på motstand, ikke omvendt.

Hvorfor de andre svarene er feil
• 5 A — 5 A er en regnefeil — den oppstår gjerne ved å dele på feil tall (46 i stedet for 23) eller gjøre en annen feil i regnestykket. Sjekk alltid: 230 ÷ 23 = 10, ikke 5.
• 23 A — 23 A er den klassiske eksamensfellen: kandidaten tar motstandsverdien direkte som strøm uten å bruke formelen I = U/R. Det er samme tall, men en helt feil fremgangsmåte.
• 230 A — 230 A ville kreve en motstand nær 1 Ω — det tilsvarer nesten kortslutning. En normal varmelast på 23 Ω gir aldri hundrevis av ampere ved 230 V.

Huskeregel
Hvis du kjenner spenning og motstand, er strømmen alltid U ÷ R. I = 230 ÷ 23 = 10 A. Del, ikke multipliser.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"10 A","why_correct":"Med Ohms lov I = U/R deler vi spenningen på motstanden: 230 V ÷ 23 Ω = 10 A. Dette er en typisk regnoppgave på eksamen med norske verdier som du vil møte i hverdagen — en varmeovn eller et varmeelement med rundt 23 Ω tilkoblet 230 V trekker nøyaktig 10 A. Regner du feil, kan du velge feil automat og risikere overbelastning av kabel.","concept":"Strømberegning med Ohms lov krever at du kjenner to av tre størrelser. Her er U = 230 V og R = 23 Ω. Strømmen blir spenningen delt på motstanden: I = U/R. Husk at resultatet alltid skal oppgis i ampere, og kontroller at svaret er logisk — en last på 23 Ω ved 230 V skal ikke gi hundrevis av ampere.","practical":"Montøren sjekker en varmeovn på 230 V med 23 Ω motstand. Han beregner I = 230/23 = 10 A og ser at en B10- eller B13-automat er riktig. Kabelvalg 1,5 mm² tåler 10 A, men hvis strømmen hadde vært feil beregnet til 23 A, ville han valgt for tynn kabel og skapt brannfare over tid.","exam_trap":"⚠️ **Typisk eksamensfelle:** Den vanligste feilen er å lese av motstandsverdien (23) som strøm uten å regne — da svarer man 23 A. En annen vanlig feil er å multiplisere i stedet for å dele. Husk: I = U/R betyr spenning delt på motstand, ikke omvendt.","wrong_options":[{"option_text":"5 A","reason":"5 A er en regnefeil — den oppstår gjerne ved å dele på feil tall (46 i stedet for 23) eller gjøre en annen feil i regnestykket. Sjekk alltid: 230 ÷ 23 = 10, ikke 5."},{"option_text":"23 A","reason":"23 A er den klassiske eksamensfellen: kandidaten tar motstandsverdien direkte som strøm uten å bruke formelen I = U/R. Det er samme tall, men en helt feil fremgangsmåte."},{"option_text":"230 A","reason":"230 A ville kreve en motstand nær 1 Ω — det tilsvarer nesten kortslutning. En normal varmelast på 23 Ω gir aldri hundrevis av ampere ved 230 V."}],"rule":"Hvis du kjenner spenning og motstand, er strømmen alltid U ÷ R. I = 230 ÷ 23 = 10 A. Del, ikke multipliser.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '10 A', true, 1),
    (q_id, 'B', '5 A', false, 2),
    (q_id, 'C', '23 A', false, 3),
    (q_id, 'D', '230 A', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/ohms-lov';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva skjer med strømmen hvis motstanden reduseres og spenningen er uendret?',
    'Riktig svar: Strømmen øker

Hvorfor riktig svar er riktig
Når motstanden senkes og spenningen er den samme, øker strømmen — fordi motstanden er i nevneren i formelen I = U/R. Jo lavere nevner, jo høyere resultat. Dette forklarer hvorfor kortslutning — der motstanden er nær null — gir ekstrem strøm som løser ut automaten. Forstår du ikke dette, kan du misforstå hvorfor vern utløser og hva som er farlig.

Hva konseptet betyr
Forholdet mellom strøm og motstand er omvendt proporsjonalt når spenningen er konstant: halverer du motstanden, dobler du strømmen. Dette er kjernen i å forstå kortslutning, overlast og inrush-strøm ved oppstart av motorer. Montøren bruker dette prinsippet daglig — enten bevisst eller intuitivt — ved dimensjonering av vern og kabel.

Praktisk eksempel fra elektrikerfaget
En elektrisk varmeovn med 23 Ω trekker 10 A ved 230 V. Oppstår en kortslutning i kabelen slik at motstanden blir nær 0 Ω, kan strømmen bli hundrevis av ampere — og automaten utløser på millisekunder for å hindre brann. Det er nettopp fordi lav motstand gir høy strøm at vern er nødvendig.

⚠️ Typisk eksamensfelle
Mange svarer at strømmen reduseres når motstanden synker, fordi de tenker at motstand «begrenser» noe. Men i Ohms lov er motstanden i nevneren — lavere R gir høyere I når U er konstant. Det er det motsatte av hva intuitiv tenkning tilsier.

Hvorfor de andre svarene er feil
• Strømmen reduseres — Strømmen reduseres bare hvis motstanden øker eller spenningen synker. Senker du motstanden med uendret spenning, øker strømmen — ikke motsatt.
• Strømmen er uendret — Strømmen endres alltid når motstanden endres ved konstant spenning. Uendret strøm ville bare skje om motstanden og spenningen begge ble stående uforandret.
• Strømmen blir null — Null strøm oppstår ved åpen krets — der motstanden er uendelig stor. Lavere motstand gir det stikk motsatte: høyere strøm.

Huskeregel
Hvis spenningen er fast og motstanden går ned, går strømmen opp. I = U/R — lavere nevner betyr alltid høyere resultat.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Strømmen øker","why_correct":"Når motstanden senkes og spenningen er den samme, øker strømmen — fordi motstanden er i nevneren i formelen I = U/R. Jo lavere nevner, jo høyere resultat. Dette forklarer hvorfor kortslutning — der motstanden er nær null — gir ekstrem strøm som løser ut automaten. Forstår du ikke dette, kan du misforstå hvorfor vern utløser og hva som er farlig.","concept":"Forholdet mellom strøm og motstand er omvendt proporsjonalt når spenningen er konstant: halverer du motstanden, dobler du strømmen. Dette er kjernen i å forstå kortslutning, overlast og inrush-strøm ved oppstart av motorer. Montøren bruker dette prinsippet daglig — enten bevisst eller intuitivt — ved dimensjonering av vern og kabel.","practical":"En elektrisk varmeovn med 23 Ω trekker 10 A ved 230 V. Oppstår en kortslutning i kabelen slik at motstanden blir nær 0 Ω, kan strømmen bli hundrevis av ampere — og automaten utløser på millisekunder for å hindre brann. Det er nettopp fordi lav motstand gir høy strøm at vern er nødvendig.","exam_trap":"⚠️ **Typisk eksamensfelle:** Mange svarer at strømmen reduseres når motstanden synker, fordi de tenker at motstand «begrenser» noe. Men i Ohms lov er motstanden i nevneren — lavere R gir høyere I når U er konstant. Det er det motsatte av hva intuitiv tenkning tilsier.","wrong_options":[{"option_text":"Strømmen reduseres","reason":"Strømmen reduseres bare hvis motstanden øker eller spenningen synker. Senker du motstanden med uendret spenning, øker strømmen — ikke motsatt."},{"option_text":"Strømmen er uendret","reason":"Strømmen endres alltid når motstanden endres ved konstant spenning. Uendret strøm ville bare skje om motstanden og spenningen begge ble stående uforandret."},{"option_text":"Strømmen blir null","reason":"Null strøm oppstår ved åpen krets — der motstanden er uendelig stor. Lavere motstand gir det stikk motsatte: høyere strøm."}],"rule":"Hvis spenningen er fast og motstanden går ned, går strømmen opp. I = U/R — lavere nevner betyr alltid høyere resultat.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Strømmen øker', true, 1),
    (q_id, 'B', 'Strømmen reduseres', false, 2),
    (q_id, 'C', 'Strømmen er uendret', false, 3),
    (q_id, 'D', 'Strømmen blir null', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'ohms-lov';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/ohms-lov';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kortslutning innebærer typisk:',
    'Riktig svar: Svært lav motstand og høy strøm

Hvorfor riktig svar er riktig
Kortslutning oppstår når fase og nøytral (eller fase og jord) kobles direkte med svært lav eller ingen motstand. Da gir I = U/R en ekstrem strøm som kan bli hundrevis eller tusenvis av ampere. Det er nettopp denne farlige situasjonen vernene i sikringsskapet er laget for å stoppe — raskt og sikkert. Forstår du ikke kortslutning, forstår du heller ikke hvorfor vern er kritisk.

Hva konseptet betyr
Ved kortslutning er strømveiens motstand nær null, og strømbegrensningen kommer nesten bare fra kabelens og nettets egne motstand (impedans). Resultatet er farlig høy strøm på svært kort tid — nok til å smelte ledere, antenne brann eller skape lysbue. Automatvern med magnetisk utløser reagerer på millisekunder for å bryte strømmen.

Praktisk eksempel fra elektrikerfaget
Montøren borer gjennom en kabel i veggen og treffer både fase og jord — kortslutning. B16-automaten i sikringsskapet utløser umiddelbart og bryter strømmen. Uten automaten ville kabelen blitt glødende varm og brannfarlig. Etter utløsning inspiserer montøren kabelen, bytter den skadet delen og tester at alt er i orden.

⚠️ Typisk eksamensfelle
Noen svarer «høy motstand og lav strøm» fordi de tror kortslutning «stopper» noe. Det er det stikk motsatte: kortslutning fjerner nesten all motstand og gir maksimal strøm — det er akkurat det som gjør det farlig.

Hvorfor de andre svarene er feil
• Høy motstand og lav strøm — Høy motstand og lav strøm beskriver en normal last eller en nesten-åpen krets — det er det stikk motsatte av en kortslutning.
• Ingen strøm — Null strøm oppstår ved brudd i kretsen, ikke kortslutning. Kortslutning gir maksimal strøm, ikke null.
• Konstant effekt — Konstant effekt er ikke noen definisjon av kortslutning. Ved kortslutning kan den øyeblikkelige effekten bli enorm, men vernet bryter raskt slik at det ikke varer.

Huskeregel
Kortslutning = nær null motstand = farlig høy strøm. Vernet i sikringsskapet er der for å stoppe nettopp dette.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Svært lav motstand og høy strøm","why_correct":"Kortslutning oppstår når fase og nøytral (eller fase og jord) kobles direkte med svært lav eller ingen motstand. Da gir I = U/R en ekstrem strøm som kan bli hundrevis eller tusenvis av ampere. Det er nettopp denne farlige situasjonen vernene i sikringsskapet er laget for å stoppe — raskt og sikkert. Forstår du ikke kortslutning, forstår du heller ikke hvorfor vern er kritisk.","concept":"Ved kortslutning er strømveiens motstand nær null, og strømbegrensningen kommer nesten bare fra kabelens og nettets egne motstand (impedans). Resultatet er farlig høy strøm på svært kort tid — nok til å smelte ledere, antenne brann eller skape lysbue. Automatvern med magnetisk utløser reagerer på millisekunder for å bryte strømmen.","practical":"Montøren borer gjennom en kabel i veggen og treffer både fase og jord — kortslutning. B16-automaten i sikringsskapet utløser umiddelbart og bryter strømmen. Uten automaten ville kabelen blitt glødende varm og brannfarlig. Etter utløsning inspiserer montøren kabelen, bytter den skadet delen og tester at alt er i orden.","exam_trap":"⚠️ **Typisk eksamensfelle:** Noen svarer «høy motstand og lav strøm» fordi de tror kortslutning «stopper» noe. Det er det stikk motsatte: kortslutning fjerner nesten all motstand og gir maksimal strøm — det er akkurat det som gjør det farlig.","wrong_options":[{"option_text":"Høy motstand og lav strøm","reason":"Høy motstand og lav strøm beskriver en normal last eller en nesten-åpen krets — det er det stikk motsatte av en kortslutning."},{"option_text":"Ingen strøm","reason":"Null strøm oppstår ved brudd i kretsen, ikke kortslutning. Kortslutning gir maksimal strøm, ikke null."},{"option_text":"Konstant effekt","reason":"Konstant effekt er ikke noen definisjon av kortslutning. Ved kortslutning kan den øyeblikkelige effekten bli enorm, men vernet bryter raskt slik at det ikke varer."}],"rule":"Kortslutning = nær null motstand = farlig høy strøm. Vernet i sikringsskapet er der for å stoppe nettopp dette.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Svært lav motstand og høy strøm', true, 1),
    (q_id, 'B', 'Høy motstand og lav strøm', false, 2),
    (q_id, 'C', 'Ingen strøm', false, 3),
    (q_id, 'D', 'Konstant effekt', false, 4);

  -- grunnleggende-elektrisitet/effekt-energi
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/effekt-energi';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hva er grunnformelen for effekt ved resistiv belastning?',
    'Riktig svar: P = U × I

Hvorfor riktig svar er riktig
Grunnformelen for effekt er P = U × I — spenning ganger strøm. Dette er formelen du bruker daglig for å beregne last på kurser, dimensjonere vern og sjekke om kabelen tåler forbruket. Er du usikker på effektformelen, kan du feilberegne kurser i boliginstallasjoner og ende opp med overlast eller unødvendig store sikringer.

Hva konseptet betyr
Effekt (P) forteller deg hvor mye energi som omsettes per sekund, og enheten er watt (W). Grunnformelen P = U × I gjelder for resistive laster som varmeovner og varmtvannsberedere. Det finnes også P = I²R og P = U²/R, som er nyttige når du kjenner enten strøm og motstand, eller spenning og motstand — men grunnformelen er alltid P = U × I.

Praktisk eksempel fra elektrikerfaget
Montøren skal dimensjonere kurs til varmekabler i badet. Varmekablene er merket 2000 W. Han bruker I = P/U = 2000/230 ≈ 8,7 A og velger B10-automat med kabel 1,5 mm². Hadde han brukt feil formel og kommet frem til feil strøm, kunne han ha valgt for liten kabel — og risikert overoppheting i veggen.

⚠️ Typisk eksamensfelle
P = U/I forveksles av og til med P = U × I fordi det er lett å blande divisjon og multiplikasjon. Husk at effekt øker når spenning eller strøm øker — så det gir mening å multiplisere, ikke dividere. P = U × I er grunnformelen.

Hvorfor de andre svarene er feil
• P = U / I — P = U/I er dimensjonsmessig feil og gir en meningsløs størrelse. Effekt er alltid produktet av spenning og strøm — ikke den ene delt på den andre.
• P = R × I — P = R × I er feil. Den riktige formelen med motstand er P = I²R, der strøm er kvadrert — ikke P = R × I.
• P = U² × R — P = U² × R er feil. Den riktige formelen med spenning og motstand er P = U²/R — motstanden skal stå i nevneren, ikke multipliseres.

Huskeregel
Hvis du vet spenning og strøm, bruker du P = U × I for å finne effekten. 230 V × 10 A = 2300 W. Multiplikasjon, ikke divisjon.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"P = U × I","why_correct":"Grunnformelen for effekt er P = U × I — spenning ganger strøm. Dette er formelen du bruker daglig for å beregne last på kurser, dimensjonere vern og sjekke om kabelen tåler forbruket. Er du usikker på effektformelen, kan du feilberegne kurser i boliginstallasjoner og ende opp med overlast eller unødvendig store sikringer.","concept":"Effekt (P) forteller deg hvor mye energi som omsettes per sekund, og enheten er watt (W). Grunnformelen P = U × I gjelder for resistive laster som varmeovner og varmtvannsberedere. Det finnes også P = I²R og P = U²/R, som er nyttige når du kjenner enten strøm og motstand, eller spenning og motstand — men grunnformelen er alltid P = U × I.","practical":"Montøren skal dimensjonere kurs til varmekabler i badet. Varmekablene er merket 2000 W. Han bruker I = P/U = 2000/230 ≈ 8,7 A og velger B10-automat med kabel 1,5 mm². Hadde han brukt feil formel og kommet frem til feil strøm, kunne han ha valgt for liten kabel — og risikert overoppheting i veggen.","exam_trap":"⚠️ **Typisk eksamensfelle:** P = U/I forveksles av og til med P = U × I fordi det er lett å blande divisjon og multiplikasjon. Husk at effekt øker når spenning eller strøm øker — så det gir mening å multiplisere, ikke dividere. P = U × I er grunnformelen.","wrong_options":[{"option_text":"P = U / I","reason":"P = U/I er dimensjonsmessig feil og gir en meningsløs størrelse. Effekt er alltid produktet av spenning og strøm — ikke den ene delt på den andre."},{"option_text":"P = R × I","reason":"P = R × I er feil. Den riktige formelen med motstand er P = I²R, der strøm er kvadrert — ikke P = R × I."},{"option_text":"P = U² × R","reason":"P = U² × R er feil. Den riktige formelen med spenning og motstand er P = U²/R — motstanden skal stå i nevneren, ikke multipliseres."}],"rule":"Hvis du vet spenning og strøm, bruker du P = U × I for å finne effekten. 230 V × 10 A = 2300 W. Multiplikasjon, ikke divisjon.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'P = U × I', true, 1),
    (q_id, 'B', 'P = U / I', false, 2),
    (q_id, 'C', 'P = R × I', false, 3),
    (q_id, 'D', 'P = U² × R', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/effekt-energi';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '2000 W i 2 timer gir energiforbruk på:',
    'Riktig svar: 4 kWh

Hvorfor riktig svar er riktig
Energiforbruk beregnes med E = P × t — effekt ganger tid. 2000 W er det samme som 2 kW. Over 2 timer gir det 2 kW × 2 t = 4 kWh. Det er denne enheten som vises på strømmåleren og strømregningen, og kandidaten må kunne denne omregningen for å hjelpe kunder og sjekke anleggsbelastning over tid.

Hva konseptet betyr
Effekt (W) sier noe om hvor raskt energi omsettes akkurat nå. Energi (kWh) sier noe om totalt forbruk over tid. Sammenhengen er E = P × t, der P er i kilowatt og t er i timer for å få kilowattime. Det er viktig å konvertere watt til kilowatt (dele på 1000) før du ganger med timer.

Praktisk eksempel fra elektrikerfaget
En varmtvannsbereder på 2000 W varmer opp tanken i 2 timer. Forbruket blir 2 kW × 2 t = 4 kWh. Montøren bruker dette til å anslå daglig strømforbruk for kunde og dimensjonere om kursen kan tåle planlagt bruk uten overlast eller unødvendig store sikringer.

⚠️ Typisk eksamensfelle
Den vanligste feilen er å glemme å konvertere watt til kilowatt og svare 2 kWh (2000 W × 1 t feil beregnet) eller 4000 kWh (2000 × 2 uten konvertering). Husk: 2000 W = 2 kW, og 2 kW × 2 t = 4 kWh.

Hvorfor de andre svarene er feil
• 2 kWh — 2 kWh tilsvarer 2 kW i bare én time. Her er driftstiden 2 timer, så energien dobles til 4 kWh.
• 4000 kWh — 4000 kWh er resultatet når man multipliserer 2000 W med 2 timer uten å dele på 1000 for å konvertere til kilowatt. Det er en vanlig enhetsfeil.
• 1 kWh — 1 kWh er halvparten av riktig svar. Det kunne vært riktig hvis lasten var 0,5 kW eller driftstiden bare 30 minutter — ikke 2 kW i 2 timer.

Huskeregel
Hvis du skal beregne energiforbruk: konverter watt til kilowatt (÷1000), gang deretter med timer. 2000 W = 2 kW × 2 t = 4 kWh.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"4 kWh","why_correct":"Energiforbruk beregnes med E = P × t — effekt ganger tid. 2000 W er det samme som 2 kW. Over 2 timer gir det 2 kW × 2 t = 4 kWh. Det er denne enheten som vises på strømmåleren og strømregningen, og kandidaten må kunne denne omregningen for å hjelpe kunder og sjekke anleggsbelastning over tid.","concept":"Effekt (W) sier noe om hvor raskt energi omsettes akkurat nå. Energi (kWh) sier noe om totalt forbruk over tid. Sammenhengen er E = P × t, der P er i kilowatt og t er i timer for å få kilowattime. Det er viktig å konvertere watt til kilowatt (dele på 1000) før du ganger med timer.","practical":"En varmtvannsbereder på 2000 W varmer opp tanken i 2 timer. Forbruket blir 2 kW × 2 t = 4 kWh. Montøren bruker dette til å anslå daglig strømforbruk for kunde og dimensjonere om kursen kan tåle planlagt bruk uten overlast eller unødvendig store sikringer.","exam_trap":"⚠️ **Typisk eksamensfelle:** Den vanligste feilen er å glemme å konvertere watt til kilowatt og svare 2 kWh (2000 W × 1 t feil beregnet) eller 4000 kWh (2000 × 2 uten konvertering). Husk: 2000 W = 2 kW, og 2 kW × 2 t = 4 kWh.","wrong_options":[{"option_text":"2 kWh","reason":"2 kWh tilsvarer 2 kW i bare én time. Her er driftstiden 2 timer, så energien dobles til 4 kWh."},{"option_text":"4000 kWh","reason":"4000 kWh er resultatet når man multipliserer 2000 W med 2 timer uten å dele på 1000 for å konvertere til kilowatt. Det er en vanlig enhetsfeil."},{"option_text":"1 kWh","reason":"1 kWh er halvparten av riktig svar. Det kunne vært riktig hvis lasten var 0,5 kW eller driftstiden bare 30 minutter — ikke 2 kW i 2 timer."}],"rule":"Hvis du skal beregne energiforbruk: konverter watt til kilowatt (÷1000), gang deretter med timer. 2000 W = 2 kW × 2 t = 4 kWh.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '4 kWh', true, 1),
    (q_id, 'B', '2 kWh', false, 2),
    (q_id, 'C', '4000 kWh', false, 3),
    (q_id, 'D', '1 kWh', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/effekt-energi';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Effekt måles i:',
    'Riktig svar: Watt (W)

Hvorfor riktig svar er riktig
Effekt måles i watt (W) — ikke i wattime, joule per time eller noe annet. Watt er øyeblikkets energiomsetning, mens wattime (Wh) og kilowattime (kWh) er energi over tid. Skillet mellom effekt og energi er kritisk fordi de brukes ulikt: effekt ved dimensjonering av vern og kabel, energi ved beregning av strømkostnader.

Hva konseptet betyr
Effekt (P) og energi (E) er to forskjellige størrelser. Effekt sier noe om «nå» — hvor raskt energi omsettes — og måles i watt. Energi sier noe om «totalt» — hvor mye er omsatt over en periode — og måles i wattime (Wh) eller kilowattime (kWh). Sammenhengen er E = P × t. Du møter begge i fagfaget og må ikke blande dem.

Praktisk eksempel fra elektrikerfaget
En varmeovn merket 2000 W har effekt på 2000 W. Strømmåleren i husets fordelingstavle teller opp kilowattime over tid og viser det totale energiforbruket. Montøren oppgir effekt i watt når han dimensjonerer kursen, og energiforbruk i kWh når han kalkulerer strømkostnader for kunden.

⚠️ Typisk eksamensfelle
Wattime (Wh) forveksles med watt fordi begge inneholder ordet «watt». Men Wh er energi — det er watt multiplisert med timer. Spørsmålet spør om enheten for effekt (øyeblikkelig kraft), og da er svaret watt.

Hvorfor de andre svarene er feil
• Wattime (Wh) — Wattime (Wh) er enheten for energi — altså effekt ganger tid. 1 Wh betyr at en last på 1 W har vært i drift i 1 time. Det er ikke det samme som øyeblikkelig effekt.
• Joule per time — Joule per time kan regnes om til watt (1 W = 1 J/s), men i elektrofaget brukes aldri «joule per time» som standard effektenhet.
• Voltampere time — Voltampere-time (VAh) brukes i sammenheng med reaktiv effekt i vekselsstrømanlegg med induktive eller kapasitive laster — ikke som grunnenheten for aktiv effekt.

Huskeregel
Hvis du ser enheten watt (W) i en oppgave, handler det om effekt — øyeblikkelig energiomsetning. Wh og kWh = energi over tid. Ikke bland dem.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Watt (W)","why_correct":"Effekt måles i watt (W) — ikke i wattime, joule per time eller noe annet. Watt er øyeblikkets energiomsetning, mens wattime (Wh) og kilowattime (kWh) er energi over tid. Skillet mellom effekt og energi er kritisk fordi de brukes ulikt: effekt ved dimensjonering av vern og kabel, energi ved beregning av strømkostnader.","concept":"Effekt (P) og energi (E) er to forskjellige størrelser. Effekt sier noe om «nå» — hvor raskt energi omsettes — og måles i watt. Energi sier noe om «totalt» — hvor mye er omsatt over en periode — og måles i wattime (Wh) eller kilowattime (kWh). Sammenhengen er E = P × t. Du møter begge i fagfaget og må ikke blande dem.","practical":"En varmeovn merket 2000 W har effekt på 2000 W. Strømmåleren i husets fordelingstavle teller opp kilowattime over tid og viser det totale energiforbruket. Montøren oppgir effekt i watt når han dimensjonerer kursen, og energiforbruk i kWh når han kalkulerer strømkostnader for kunden.","exam_trap":"⚠️ **Typisk eksamensfelle:** Wattime (Wh) forveksles med watt fordi begge inneholder ordet «watt». Men Wh er energi — det er watt multiplisert med timer. Spørsmålet spør om enheten for effekt (øyeblikkelig kraft), og da er svaret watt.","wrong_options":[{"option_text":"Wattime (Wh)","reason":"Wattime (Wh) er enheten for energi — altså effekt ganger tid. 1 Wh betyr at en last på 1 W har vært i drift i 1 time. Det er ikke det samme som øyeblikkelig effekt."},{"option_text":"Joule per time","reason":"Joule per time kan regnes om til watt (1 W = 1 J/s), men i elektrofaget brukes aldri «joule per time» som standard effektenhet."},{"option_text":"Voltampere time","reason":"Voltampere-time (VAh) brukes i sammenheng med reaktiv effekt i vekselsstrømanlegg med induktive eller kapasitive laster — ikke som grunnenheten for aktiv effekt."}],"rule":"Hvis du ser enheten watt (W) i en oppgave, handler det om effekt — øyeblikkelig energiomsetning. Wh og kWh = energi over tid. Ikke bland dem.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Watt (W)', true, 1),
    (q_id, 'B', 'Wattime (Wh)', false, 2),
    (q_id, 'C', 'Joule per time', false, 3),
    (q_id, 'D', 'Voltampere time', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'effekt-energi';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/effekt-energi';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '230 V og 10 A gir effekt:',
    'Riktig svar: 2300 W

Hvorfor riktig svar er riktig
P = U × I gir 230 V × 10 A = 2300 W. Dette er en beregning montøren gjør kontinuerlig: gitt spenning og strøm, hva er effekten? Resultatet avgjør om kursen er riktig dimensjonert og om kabelen tåler belastningen. Gjøres beregningen feil, kan kursen bli overbelastet uten at automaten løser ut.

Hva konseptet betyr
Effektberegning fra kjent spenning og strøm er kanskje den mest brukte formelen i praksis. 230 V er standard nettspenning, og 10 A er en typisk kursstrøm. Produktet gir effekten i watt. Resultatet brukes til å sjekke om valgt vern og kabeltype er passende for lasten på kursen.

Praktisk eksempel fra elektrikerfaget
Montøren setter strømtangen rundt faseleder på en kurs og leser av 10 A ved 230 V. Han beregner P = 230 × 10 = 2300 W og ser at lasten er akkurat på grensen for en B10-automat. Hadde han regnet feil og fått 230 W, ville han trodd at kursen var godt under grensen — og kanskje oversett en potensiell overbelastning.

⚠️ Typisk eksamensfelle
Desimalfeil er vanlig her — kandidaten får 23 W eller 230 W i stedet for 2300 W. Det skjer gjerne ved deling i stedet for multiplikasjon, eller ved å flytte desimalen feil. Sjekk alltid: 230 × 10 = 2300, ikke 230 og ikke 23.

Hvorfor de andre svarene er feil
• 23 W — 23 W er hundre ganger for lite. Det er typisk en desimalfeil der kandidaten har mistet ett siffer i regnestykket.
• 230 W — 230 W tilsvarer en last som trekker omtrent 1 A ved 230 V. Her er strømmen oppgitt til 10 A, ikke 1 A. Kandidaten har sannsynligvis delt i stedet for å multiplisere.
• 0,043 W — 0,043 W er absurd lavt og oppstår ved å beregne I/U (10/230) i stedet for U×I. Det tilsvarer ikke noe reelt elektrisk utstyr på en vanlig 230 V-kurs.

Huskeregel
Hvis du kjenner spenning og strøm, multipliserer du for å finne effekt. P = 230 V × 10 A = 2300 W. Husk: produkt, ikke kvotient.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"2300 W","why_correct":"P = U × I gir 230 V × 10 A = 2300 W. Dette er en beregning montøren gjør kontinuerlig: gitt spenning og strøm, hva er effekten? Resultatet avgjør om kursen er riktig dimensjonert og om kabelen tåler belastningen. Gjøres beregningen feil, kan kursen bli overbelastet uten at automaten løser ut.","concept":"Effektberegning fra kjent spenning og strøm er kanskje den mest brukte formelen i praksis. 230 V er standard nettspenning, og 10 A er en typisk kursstrøm. Produktet gir effekten i watt. Resultatet brukes til å sjekke om valgt vern og kabeltype er passende for lasten på kursen.","practical":"Montøren setter strømtangen rundt faseleder på en kurs og leser av 10 A ved 230 V. Han beregner P = 230 × 10 = 2300 W og ser at lasten er akkurat på grensen for en B10-automat. Hadde han regnet feil og fått 230 W, ville han trodd at kursen var godt under grensen — og kanskje oversett en potensiell overbelastning.","exam_trap":"⚠️ **Typisk eksamensfelle:** Desimalfeil er vanlig her — kandidaten får 23 W eller 230 W i stedet for 2300 W. Det skjer gjerne ved deling i stedet for multiplikasjon, eller ved å flytte desimalen feil. Sjekk alltid: 230 × 10 = 2300, ikke 230 og ikke 23.","wrong_options":[{"option_text":"23 W","reason":"23 W er hundre ganger for lite. Det er typisk en desimalfeil der kandidaten har mistet ett siffer i regnestykket."},{"option_text":"230 W","reason":"230 W tilsvarer en last som trekker omtrent 1 A ved 230 V. Her er strømmen oppgitt til 10 A, ikke 1 A. Kandidaten har sannsynligvis delt i stedet for å multiplisere."},{"option_text":"0,043 W","reason":"0,043 W er absurd lavt og oppstår ved å beregne I/U (10/230) i stedet for U×I. Det tilsvarer ikke noe reelt elektrisk utstyr på en vanlig 230 V-kurs."}],"rule":"Hvis du kjenner spenning og strøm, multipliserer du for å finne effekt. P = 230 V × 10 A = 2300 W. Husk: produkt, ikke kvotient.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '2300 W', true, 1),
    (q_id, 'B', '23 W', false, 2),
    (q_id, 'C', '230 W', false, 3),
    (q_id, 'D', '0,043 W', false, 4);

  -- grunnleggende-elektrisitet/serie-parallell
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'serie-parallell';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/serie-parallell';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I seriekobling er strømmen:',
    'Riktig svar: Lik gjennom alle elementer

Hvorfor riktig svar er riktig
I en seriekrets er det bare én vei for strøm å flyte gjennom — slik at strømmen nødvendigvis er den samme gjennom hvert element. Dette følger av Kirchhoffs strømlov: all ladning som passerer ett punkt, må passere alle andre punkter i den lukkede kretsen. Forstår du dette prinsippet, forstår du også hvorfor én defekt komponent i serie slår ut hele kretsen.

Hva konseptet betyr
Seriekobling betyr at komponenter er koplet ende for ende, slik at det bare er én strømvei. Strømmen er lik overalt i kretsen — dette er det definerende kjennetegnet. Spenningen derimot fordeles mellom elementene, proporsjonalt med motstandene. Det er motsatt av parallellkobling, der spenningen er lik og strømmen fordeles.

Praktisk eksempel fra elektrikerfaget
Gammel type julelyslenke er bygget i serie: alle pærene er koplet etter hverandre. Samme strøm flyter gjennom alle pærene. Ryker én pære, brytes kretsen og hele strengen slukner. I boliginstallasjoner brukes parallellkobling — men serieprinsippet er grunnleggende teori som eksamen alltid tester.

⚠️ Typisk eksamensfelle
«Delt likt» forveksles med serie fordi man vet at «noe deles» i kretser. Men strøm deles i parallellkobling — i serie er strømmen lik overalt. Det er spenningen som fordeles i serie.

Hvorfor de andre svarene er feil
• Delt likt — Strøm deles likt mellom grener i parallellkobling, ikke i serie. I en seriekrets er det bare én strømvei, og strømmen er identisk overalt.
• Alltid null — Null strøm betyr åpen krets — ikke seriekobling. I en lukket seriekrets flyter det alltid strøm (med mindre én komponent svikter og bryter kretsen).
• Avhengig av spenning alene — Strøm avhenger av både spenning og motstand via Ohms lov (I = U/R), ikke av spenning alene. Å si at strøm bare avhenger av spenning er direkte feil.

Huskeregel
I serie: strømmen er lik overalt. Tenk én enkelt vei — strømmen har ingen valgmuligheter og må passere alle komponentene.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Lik gjennom alle elementer","why_correct":"I en seriekrets er det bare én vei for strøm å flyte gjennom — slik at strømmen nødvendigvis er den samme gjennom hvert element. Dette følger av Kirchhoffs strømlov: all ladning som passerer ett punkt, må passere alle andre punkter i den lukkede kretsen. Forstår du dette prinsippet, forstår du også hvorfor én defekt komponent i serie slår ut hele kretsen.","concept":"Seriekobling betyr at komponenter er koplet ende for ende, slik at det bare er én strømvei. Strømmen er lik overalt i kretsen — dette er det definerende kjennetegnet. Spenningen derimot fordeles mellom elementene, proporsjonalt med motstandene. Det er motsatt av parallellkobling, der spenningen er lik og strømmen fordeles.","practical":"Gammel type julelyslenke er bygget i serie: alle pærene er koplet etter hverandre. Samme strøm flyter gjennom alle pærene. Ryker én pære, brytes kretsen og hele strengen slukner. I boliginstallasjoner brukes parallellkobling — men serieprinsippet er grunnleggende teori som eksamen alltid tester.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Delt likt» forveksles med serie fordi man vet at «noe deles» i kretser. Men strøm deles i parallellkobling — i serie er strømmen lik overalt. Det er spenningen som fordeles i serie.","wrong_options":[{"option_text":"Delt likt","reason":"Strøm deles likt mellom grener i parallellkobling, ikke i serie. I en seriekrets er det bare én strømvei, og strømmen er identisk overalt."},{"option_text":"Alltid null","reason":"Null strøm betyr åpen krets — ikke seriekobling. I en lukket seriekrets flyter det alltid strøm (med mindre én komponent svikter og bryter kretsen)."},{"option_text":"Avhengig av spenning alene","reason":"Strøm avhenger av både spenning og motstand via Ohms lov (I = U/R), ikke av spenning alene. Å si at strøm bare avhenger av spenning er direkte feil."}],"rule":"I serie: strømmen er lik overalt. Tenk én enkelt vei — strømmen har ingen valgmuligheter og må passere alle komponentene.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lik gjennom alle elementer', true, 1),
    (q_id, 'B', 'Delt likt', false, 2),
    (q_id, 'C', 'Alltid null', false, 3),
    (q_id, 'D', 'Avhengig av spenning alene', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'serie-parallell';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/serie-parallell';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I parallellkobling er spenningen over hver gren:',
    'Riktig svar: Den samme

Hvorfor riktig svar er riktig
I parallellkobling er alle grener koblet mellom de samme to punktene, og spenningen over hver gren er identisk. Det er dette som gjør parallellkobling til standardmetoden i boliginstallasjoner — hver stikkontakt og lampe får full 230 V, uavhengig av hva andre kurser trekker. Forstår du ikke dette, vil du ha vanskeligheter med å forklare hvorfor stue og bad ikke påvirker hverandre.

Hva konseptet betyr
Parallellkobling betyr at alle grener deler de samme to tilkoblingspunktene. Spenningen er alltid den samme over alle grenene — det er det definerende kjennetegnet. Strømmen derimot fordeler seg mellom grenene etter motstandene i hver gren. Total strøm er summen av alle grenstrømmene.

Praktisk eksempel fra elektrikerfaget
I sikringsskapet er alle kurser parallelt koblet mellom faseleder og nøytral. Stue, kjøkken og bad får alle 230 V, uavhengig av hverandre. Slår du av belysningskursen, mister du lyset — men stikkontaktene og komfyrkursen fortsetter å virke uforstyrret. Montøren tegner dette som parallelle grener i enlinjeskjemaet.

⚠️ Typisk eksamensfelle
Mange svarer «delt likt» fordi de vet at noe deles i parallellkobling. Men det er strømmen som deles — ikke spenningen. Spenningen er den samme over alle grener i parallell.

Hvorfor de andre svarene er feil
• Delt likt — Spenning deles mellom elementer i seriekobling, ikke i parallell. I serie summeres spenningsfall over elementene til totalspennigen.
• Alltid 0 V — 0 V oppstår bare ved brudd eller avkobling. I en fungerende parallellkrets er spenningen lik over alle grener — ikke null.
• Summen av alle spenninger — Spenninger summeres i seriekobling. I parallell er spenningen identisk over alle grener — det er ikke en sum, men ett og samme potensial.

Huskeregel
Parallell = samme spenning over alle grener. Tenk på det som at alle grener «ser» den samme spenningskilden direkte.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Den samme","why_correct":"I parallellkobling er alle grener koblet mellom de samme to punktene, og spenningen over hver gren er identisk. Det er dette som gjør parallellkobling til standardmetoden i boliginstallasjoner — hver stikkontakt og lampe får full 230 V, uavhengig av hva andre kurser trekker. Forstår du ikke dette, vil du ha vanskeligheter med å forklare hvorfor stue og bad ikke påvirker hverandre.","concept":"Parallellkobling betyr at alle grener deler de samme to tilkoblingspunktene. Spenningen er alltid den samme over alle grenene — det er det definerende kjennetegnet. Strømmen derimot fordeler seg mellom grenene etter motstandene i hver gren. Total strøm er summen av alle grenstrømmene.","practical":"I sikringsskapet er alle kurser parallelt koblet mellom faseleder og nøytral. Stue, kjøkken og bad får alle 230 V, uavhengig av hverandre. Slår du av belysningskursen, mister du lyset — men stikkontaktene og komfyrkursen fortsetter å virke uforstyrret. Montøren tegner dette som parallelle grener i enlinjeskjemaet.","exam_trap":"⚠️ **Typisk eksamensfelle:** Mange svarer «delt likt» fordi de vet at noe deles i parallellkobling. Men det er strømmen som deles — ikke spenningen. Spenningen er den samme over alle grener i parallell.","wrong_options":[{"option_text":"Delt likt","reason":"Spenning deles mellom elementer i seriekobling, ikke i parallell. I serie summeres spenningsfall over elementene til totalspennigen."},{"option_text":"Alltid 0 V","reason":"0 V oppstår bare ved brudd eller avkobling. I en fungerende parallellkrets er spenningen lik over alle grener — ikke null."},{"option_text":"Summen av alle spenninger","reason":"Spenninger summeres i seriekobling. I parallell er spenningen identisk over alle grener — det er ikke en sum, men ett og samme potensial."}],"rule":"Parallell = samme spenning over alle grener. Tenk på det som at alle grener «ser» den samme spenningskilden direkte.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Den samme', true, 1),
    (q_id, 'B', 'Delt likt', false, 2),
    (q_id, 'C', 'Alltid 0 V', false, 3),
    (q_id, 'D', 'Summen av alle spenninger', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'serie-parallell';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/serie-parallell';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Boligkurser er normalt koblet:',
    'Riktig svar: Parallelt

Hvorfor riktig svar er riktig
Alle boligkurser er parallelt koblet fra fordelingstavlen — det er grunnprinsippet bak hele boliginstallasjoner i henhold til NEK 400. Hver kurs er en selvstendig gren med egen automat, og den får full 230 V uavhengig av de andre kursene. Faller én kurs ut, påvirkes ikke de andre. Forstår du dette, forstår du logikken bak sikringsskap og kursoppsett.

Hva konseptet betyr
Parallellkobling av kurser betyr at hver kurs er en selvstendig gren fra fordelingstavlen til lasten, med sin egen automat som vern. Alle kursene deler fase og nøytral i tavlen, men strøm flyter uavhengig i hver kurs. Seriekobling av boligkurser ville betydd felles strøm og spenningsdeling — upraktisk, farlig og umulig i en vanlig bolig.

Praktisk eksempel fra elektrikerfaget
I sikringsskapet har belysningskursen B10, stikkontaktkursen B16 og komfyrkursen B16/B25. Alle er parallelle grener. Koker sikringen på kjøkkenet ut, mister du komfyren — men lyset i gangen og stikkontakten i stua fungerer like bra som før. Montøren ser dette tydelig i enlinjeskjemaet der alle kursene er tegnet parallelt.

⚠️ Typisk eksamensfelle
Noen velger seriekobling fordi de husker serie fra teorien om julelys eller enkel kretslære. Men i bolig er kursene alltid parallelt koblet — det er NEK 400-praksis og selve grunnen til at boliginstallasjoner fungerer praktisk.

Hvorfor de andre svarene er feil
• Serielt — Seriekobling av boligkurser ville betydd at alle kurser delte samme strøm og at én defekt kurs ville slått ut alle andre. Det er upraktisk og farlig — brukes ikke i bolig.
• Blandet serie kun — «Blandet serie kun» finnes ikke som standard boligpraksis. Alle kurser fra fordelingstavlen er parallelt koblet — det er ingen unntak for normal boliginstallasjon.
• Utelukkende i serie — Utelukkende serie er det samme som alternativ B — det ville gjort boligen fullstendig ufunksjonal ved minste feil på én kurs.

Huskeregel
Boligkurser: alle parallelt koblet fra fordelingstavlen. Én kurs = én gren med egen automat. Feil på én påvirker ikke de andre.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Parallelt","why_correct":"Alle boligkurser er parallelt koblet fra fordelingstavlen — det er grunnprinsippet bak hele boliginstallasjoner i henhold til NEK 400. Hver kurs er en selvstendig gren med egen automat, og den får full 230 V uavhengig av de andre kursene. Faller én kurs ut, påvirkes ikke de andre. Forstår du dette, forstår du logikken bak sikringsskap og kursoppsett.","concept":"Parallellkobling av kurser betyr at hver kurs er en selvstendig gren fra fordelingstavlen til lasten, med sin egen automat som vern. Alle kursene deler fase og nøytral i tavlen, men strøm flyter uavhengig i hver kurs. Seriekobling av boligkurser ville betydd felles strøm og spenningsdeling — upraktisk, farlig og umulig i en vanlig bolig.","practical":"I sikringsskapet har belysningskursen B10, stikkontaktkursen B16 og komfyrkursen B16/B25. Alle er parallelle grener. Koker sikringen på kjøkkenet ut, mister du komfyren — men lyset i gangen og stikkontakten i stua fungerer like bra som før. Montøren ser dette tydelig i enlinjeskjemaet der alle kursene er tegnet parallelt.","exam_trap":"⚠️ **Typisk eksamensfelle:** Noen velger seriekobling fordi de husker serie fra teorien om julelys eller enkel kretslære. Men i bolig er kursene alltid parallelt koblet — det er NEK 400-praksis og selve grunnen til at boliginstallasjoner fungerer praktisk.","wrong_options":[{"option_text":"Serielt","reason":"Seriekobling av boligkurser ville betydd at alle kurser delte samme strøm og at én defekt kurs ville slått ut alle andre. Det er upraktisk og farlig — brukes ikke i bolig."},{"option_text":"Blandet serie kun","reason":"«Blandet serie kun» finnes ikke som standard boligpraksis. Alle kurser fra fordelingstavlen er parallelt koblet — det er ingen unntak for normal boliginstallasjon."},{"option_text":"Utelukkende i serie","reason":"Utelukkende serie er det samme som alternativ B — det ville gjort boligen fullstendig ufunksjonal ved minste feil på én kurs."}],"rule":"Boligkurser: alle parallelt koblet fra fordelingstavlen. Én kurs = én gren med egen automat. Feil på én påvirker ikke de andre.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Parallelt', true, 1),
    (q_id, 'B', 'Serielt', false, 2),
    (q_id, 'C', 'Blandet serie kun', false, 3),
    (q_id, 'D', 'Utelukkende i serie', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'serie-parallell';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/serie-parallell';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Totalmotstand i serie:',
    'Riktig svar: Øker (sum av motstander)

Hvorfor riktig svar er riktig
I seriekobling summeres motstandene: R_total = R1 + R2 + R3 + ... Legger du til flere motstander i serie, øker totalmotstand og strømmen i kretsen synker (ved samme spenning). Det er motsatt i parallellkobling, der totalmotstand synker når du legger til grener. Forveksler du disse to, vil du beregne kretser feil og potensielt misforstå hvordan laster påvirker en kurs.

Hva konseptet betyr
Seriekoblet totalmotstand øker fordi strømmen tvinges gjennom alle motstandene etter hverandre — summen av dem utgjør den totale barrieren. I parallell får strømmen flere veier, noe som gjør det lettere for ladningene å flyte — og totalmotstand synker. Husk: serie = summering, parallell = «deling» av motstanden.

Praktisk eksempel fra elektrikerfaget
Montøren analyserer en krets med to elementer i serie — for eksempel en kabel med 2 Ω motstand og en varmelast med 23 Ω. Totalmotstand blir 25 Ω. Strøm blir I = 230/25 ≈ 9,2 A — litt lavere enn de 10 A ved bare 23 Ω. Det er spenningsfallet over kabelmotstand som er problemet montøren beregner ved lange kurser.

⚠️ Typisk eksamensfelle
Mange svarer at totalmotstand synker i serie fordi de blander serie og parallell. I parallell synker R — i serie øker R. Husk: serie = summering av motstander.

Hvorfor de andre svarene er feil
• Synker — Totalmotstand synker i parallellkobling, ikke i serie. Når strømmen får flere parallelle veier, blir det lettere å flyte — og totalmotstand blir lavere enn den minste grenmotstand.
• Er alltid 0 — R = 0 oppstår bare ved ideell kortslutning uten last. Normal seriekobling med ekte motstander gir alltid positiv og reell totalmotstand.
• Er uavhengig av antall — Totalmotstand er alltid avhengig av antall og verdier på motstandene. Å si at den er uavhengig av antall, er direkte feil — hvert element bidrar til totalen.

Huskeregel
Hvis du kobler motstander i serie, legger du dem alle sammen: R_total = R1 + R2 + ... Jo flere i serie, jo høyere totalmotstand og lavere strøm.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Øker (sum av motstander)","why_correct":"I seriekobling summeres motstandene: R_total = R1 + R2 + R3 + ... Legger du til flere motstander i serie, øker totalmotstand og strømmen i kretsen synker (ved samme spenning). Det er motsatt i parallellkobling, der totalmotstand synker når du legger til grener. Forveksler du disse to, vil du beregne kretser feil og potensielt misforstå hvordan laster påvirker en kurs.","concept":"Seriekoblet totalmotstand øker fordi strømmen tvinges gjennom alle motstandene etter hverandre — summen av dem utgjør den totale barrieren. I parallell får strømmen flere veier, noe som gjør det lettere for ladningene å flyte — og totalmotstand synker. Husk: serie = summering, parallell = «deling» av motstanden.","practical":"Montøren analyserer en krets med to elementer i serie — for eksempel en kabel med 2 Ω motstand og en varmelast med 23 Ω. Totalmotstand blir 25 Ω. Strøm blir I = 230/25 ≈ 9,2 A — litt lavere enn de 10 A ved bare 23 Ω. Det er spenningsfallet over kabelmotstand som er problemet montøren beregner ved lange kurser.","exam_trap":"⚠️ **Typisk eksamensfelle:** Mange svarer at totalmotstand synker i serie fordi de blander serie og parallell. I parallell synker R — i serie øker R. Husk: serie = summering av motstander.","wrong_options":[{"option_text":"Synker","reason":"Totalmotstand synker i parallellkobling, ikke i serie. Når strømmen får flere parallelle veier, blir det lettere å flyte — og totalmotstand blir lavere enn den minste grenmotstand."},{"option_text":"Er alltid 0","reason":"R = 0 oppstår bare ved ideell kortslutning uten last. Normal seriekobling med ekte motstander gir alltid positiv og reell totalmotstand."},{"option_text":"Er uavhengig av antall","reason":"Totalmotstand er alltid avhengig av antall og verdier på motstandene. Å si at den er uavhengig av antall, er direkte feil — hvert element bidrar til totalen."}],"rule":"Hvis du kobler motstander i serie, legger du dem alle sammen: R_total = R1 + R2 + ... Jo flere i serie, jo høyere totalmotstand og lavere strøm.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Øker (sum av motstander)', true, 1),
    (q_id, 'B', 'Synker', false, 2),
    (q_id, 'C', 'Er alltid 0', false, 3),
    (q_id, 'D', 'Er uavhengig av antall', false, 4);

  -- grunnleggende-elektrisitet/kretsskjema-grunnlag
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kretsskjema-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/kretsskjema-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Enlinjeskjema viser:',
    'Riktig svar: Oversikt over kretser og komponenter

Hvorfor riktig svar er riktig
Enlinjeskjema gir en oversikt over kretser, vern og komponenter i et elektrisk anlegg — altså den elektriske sammenhengen, ikke den fysiske plasseringen. Det er dokumentasjonen montøren bruker for å forstå anlegget, finne riktig kurs i sikringsskapet og planlegge arbeid. Uten evne til å lese enlinjeskjema vil du slite med både planlegging og feilsøking.

Hva konseptet betyr
Et enlinjeskjema er et forenklet kretsskjema som viser hovedstrømveiene fra inntaket gjennom vern og kurser til lastene. Det bruker standardsymboler for komponenter og linjer for forbindelser. Skjemaet er grunnleggende dokumentasjon — det viser hva som er koblet til hva elektrisk, men sier ingenting om fysisk avstand eller plassering i rommet.

Praktisk eksempel fra elektrikerfaget
Montøren åpner sikringsskapet i en bolig og ser enlinjeskjemaet festet på innsiden av dekselet. Han ser at bad-kursen er sikret med B16 og jordfeilvern 30 mA, og at den går til det nordre badet. Han bruker skjemaet for å slå av riktig kurs — uten å slå av noe som ikke skal av. Det er enlinjeskjemaet som gir ham denne oversikten.

⚠️ Typisk eksamensfelle
Fysisk plassering forveksles med enlinjeskjema fordi begge «viser noe om anlegget». Husk at enlinjeskjema viser den elektriske sammenhengen — hvem er koblet til hvem. Fysisk plassering hører til plantegning.

Hvorfor de andre svarene er feil
• Kun fysisk plassering — Fysisk plassering av utstyr i rommet vises i installasjonstegning eller plantegning — ikke i enlinjeskjema. Enlinjeskjema viser elektrisk, ikke geometrisk, oppbygning.
• Kun jordingsmotstand — Jordingsmotstand dokumenteres i målerapporter og er ett målepunkt — det er ikke hovedformålet med enlinjeskjema, som gir hele kretsoverlikten.
• Kun priser — Priser og kostnader hører til anbudsunderlag og økonomi. Et kretsskjema inneholder ingen prisinformasjon.

Huskeregel
Enlinjeskjema = hvem er koblet til hvem, elektrisk. Vil du vite fysisk plassering, trenger du en plantegning.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Oversikt over kretser og komponenter","why_correct":"Enlinjeskjema gir en oversikt over kretser, vern og komponenter i et elektrisk anlegg — altså den elektriske sammenhengen, ikke den fysiske plasseringen. Det er dokumentasjonen montøren bruker for å forstå anlegget, finne riktig kurs i sikringsskapet og planlegge arbeid. Uten evne til å lese enlinjeskjema vil du slite med både planlegging og feilsøking.","concept":"Et enlinjeskjema er et forenklet kretsskjema som viser hovedstrømveiene fra inntaket gjennom vern og kurser til lastene. Det bruker standardsymboler for komponenter og linjer for forbindelser. Skjemaet er grunnleggende dokumentasjon — det viser hva som er koblet til hva elektrisk, men sier ingenting om fysisk avstand eller plassering i rommet.","practical":"Montøren åpner sikringsskapet i en bolig og ser enlinjeskjemaet festet på innsiden av dekselet. Han ser at bad-kursen er sikret med B16 og jordfeilvern 30 mA, og at den går til det nordre badet. Han bruker skjemaet for å slå av riktig kurs — uten å slå av noe som ikke skal av. Det er enlinjeskjemaet som gir ham denne oversikten.","exam_trap":"⚠️ **Typisk eksamensfelle:** Fysisk plassering forveksles med enlinjeskjema fordi begge «viser noe om anlegget». Husk at enlinjeskjema viser den elektriske sammenhengen — hvem er koblet til hvem. Fysisk plassering hører til plantegning.","wrong_options":[{"option_text":"Kun fysisk plassering","reason":"Fysisk plassering av utstyr i rommet vises i installasjonstegning eller plantegning — ikke i enlinjeskjema. Enlinjeskjema viser elektrisk, ikke geometrisk, oppbygning."},{"option_text":"Kun jordingsmotstand","reason":"Jordingsmotstand dokumenteres i målerapporter og er ett målepunkt — det er ikke hovedformålet med enlinjeskjema, som gir hele kretsoverlikten."},{"option_text":"Kun priser","reason":"Priser og kostnader hører til anbudsunderlag og økonomi. Et kretsskjema inneholder ingen prisinformasjon."}],"rule":"Enlinjeskjema = hvem er koblet til hvem, elektrisk. Vil du vite fysisk plassering, trenger du en plantegning.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Oversikt over kretser og komponenter', true, 1),
    (q_id, 'B', 'Kun fysisk plassering', false, 2),
    (q_id, 'C', 'Kun jordingsmotstand', false, 3),
    (q_id, 'D', 'Kun priser', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kretsskjema-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/kretsskjema-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hovedstrømvei i en enkel krets går fra:',
    'Riktig svar: Fase (L) via last til nøytral (N)

Hvorfor riktig svar er riktig
Normal strømvei i en enkel krets går fra faseleder (L) gjennom lasten og tilbake via nøytral (N). PE (beskyttelsesjord) bærer ikke arbeidsstrøm under normal drift — den er der bare for beskyttelse ved jordfeil. Forstår du dette, forstår du grunnlaget for kabeltyper, kobling av stikkontakter og sikker arbeidsmetode.

Hva konseptet betyr
Arbeidsstrømmen er den strømmen som faktisk utfører arbeid — varmer, lyser eller driver en motor. Den trenger en lukket strømvei fra spenningssatt leder (L) gjennom lasten og tilbake via nøytral (N). PE (grønn/gul) kobles til utstyrets metalldeler, men er ikke del av arbeidsstrømkretsen — den leder bare strøm ved jordfeil.

Praktisk eksempel fra elektrikerfaget
Montøren kobler en lampe i stuen: faseleder (L) går inn i bryteren og videre til lampefatningen, nøytral (N) kobles direkte til lampefatningen, og PE klemmes til armaturets metalldeksel. Under normal drift flyter strøm L → lyspære → N. PE er tilkoblet men leder ingenting — helt til det eventuelt oppstår en jordfeil.

⚠️ Typisk eksamensfelle
PE forveksles med normal strømvei fordi «jord» høres relevant ut for elektrisk strøm. Men PE er en beskyttende leder, ikke en arbeidsstrømleder. Normal strøm går alltid L → last → N.

Hvorfor de andre svarene er feil
• N til PE uten last — N til PE uten last er ikke en normal strømvei — det ville ført strøm direkte mellom nøytral og jord uten å gå gjennom en last. Det bryter TN-prinsippet og kan gi jordfeil.
• PE til L direkte — PE til L direkte er en jordfeil eller kortslutning — ikke en normal strømvei. Det ville løst ut jordfeilbryteren umiddelbart.
• Jord til jord — «Jord til jord» er ikke en definert eller meningsfull strømvei i elektriske installasjoner. Det er ikke en kategori i kretslære.

Huskeregel
Arbeidsstrøm går alltid: L → gjennom lasten → N. PE er tilkoblet men leder ingen strøm under normal drift — bare ved feil.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Fase (L) via last til nøytral (N)","why_correct":"Normal strømvei i en enkel krets går fra faseleder (L) gjennom lasten og tilbake via nøytral (N). PE (beskyttelsesjord) bærer ikke arbeidsstrøm under normal drift — den er der bare for beskyttelse ved jordfeil. Forstår du dette, forstår du grunnlaget for kabeltyper, kobling av stikkontakter og sikker arbeidsmetode.","concept":"Arbeidsstrømmen er den strømmen som faktisk utfører arbeid — varmer, lyser eller driver en motor. Den trenger en lukket strømvei fra spenningssatt leder (L) gjennom lasten og tilbake via nøytral (N). PE (grønn/gul) kobles til utstyrets metalldeler, men er ikke del av arbeidsstrømkretsen — den leder bare strøm ved jordfeil.","practical":"Montøren kobler en lampe i stuen: faseleder (L) går inn i bryteren og videre til lampefatningen, nøytral (N) kobles direkte til lampefatningen, og PE klemmes til armaturets metalldeksel. Under normal drift flyter strøm L → lyspære → N. PE er tilkoblet men leder ingenting — helt til det eventuelt oppstår en jordfeil.","exam_trap":"⚠️ **Typisk eksamensfelle:** PE forveksles med normal strømvei fordi «jord» høres relevant ut for elektrisk strøm. Men PE er en beskyttende leder, ikke en arbeidsstrømleder. Normal strøm går alltid L → last → N.","wrong_options":[{"option_text":"N til PE uten last","reason":"N til PE uten last er ikke en normal strømvei — det ville ført strøm direkte mellom nøytral og jord uten å gå gjennom en last. Det bryter TN-prinsippet og kan gi jordfeil."},{"option_text":"PE til L direkte","reason":"PE til L direkte er en jordfeil eller kortslutning — ikke en normal strømvei. Det ville løst ut jordfeilbryteren umiddelbart."},{"option_text":"Jord til jord","reason":"«Jord til jord» er ikke en definert eller meningsfull strømvei i elektriske installasjoner. Det er ikke en kategori i kretslære."}],"rule":"Arbeidsstrøm går alltid: L → gjennom lasten → N. PE er tilkoblet men leder ingen strøm under normal drift — bare ved feil.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Fase (L) via last til nøytral (N)', true, 1),
    (q_id, 'B', 'N til PE uten last', false, 2),
    (q_id, 'C', 'PE til L direkte', false, 3),
    (q_id, 'D', 'Jord til jord', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kretsskjema-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/kretsskjema-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Bryter skal normalt plasseres i:',
    'Riktig svar: Faseleder (L)

Hvorfor riktig svar er riktig
Bryter skal alltid plasseres i faseleder (L) slik at lasten og lederne etter bryteren blir spenningsløse når bryteren slår av. Bryter kun i nøytral etterlater fasen spenningssatt inne i armaturet og lederne — en livstruende situasjon for den som tror at «av er av». Dette er en grunnleggende sikkerhetsregel som eksamen alltid tester.

Hva konseptet betyr
En bryter bryter tilførselen til lasten. Plasseres den i fase, er hele lastens krets spenningsløs mot jord når bryteren er av — trygt å jobbe på. Plasseres den kun i nøytral, slukner lampen, men fasen er fortsatt spenningssatt inne i fatningen og lederne. Det ser trygt ut, men er det ikke.

Praktisk eksempel fra elektrikerfaget
Montøren monterer en veggbryter til taklampe. Han kobler faslederen i bryteren, nøytral kobles direkte til lampen. Slår noen av bryteren og deretter skrur ut lyspæren, er det ingen spenning i fatningen — trygt. Hadde nøytral vært i bryteren og fase koblet direkte, ville fatningen hatt 230 V selv med bryteren av — farlig berøring.

⚠️ Typisk eksamensfelle
Nøytral-plassering velges fordi «det slår jo av lampen». Men lampen slukner uansett — det viktige er om lasten er spenningsløs. Kun bryter i nøytral etterlater fase spenningssatt, noe som er forbudt etter NEK 400.

Hvorfor de andre svarene er feil
• Nøytralleder (N) alene — Bryter kun i nøytral bryter ikke fase fra lasten. Fasen er fortsatt spenningssatt inne i armaturet — livsfarlig ved vedlikehold og utskifting av pære.
• PE — PE skal aldri brytes for av/på-betjening. PE er en permanent beskyttende forbindelse som aldri skal avbrytes under normal drift.
• PEN etter splitt — PEN-lederen splittes til N og PE ved inntaket, og etter splittepunktet skal verken N eller PE brukes alene som bryterleder. Bryteren skal alltid kobles i L.

Huskeregel
Bryter alltid i faseleder (L). Hvis du er i tvil om hvilken leder som er fase, mål med spenningsprøver — og plasser bryteren der.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Faseleder (L)","why_correct":"Bryter skal alltid plasseres i faseleder (L) slik at lasten og lederne etter bryteren blir spenningsløse når bryteren slår av. Bryter kun i nøytral etterlater fasen spenningssatt inne i armaturet og lederne — en livstruende situasjon for den som tror at «av er av». Dette er en grunnleggende sikkerhetsregel som eksamen alltid tester.","concept":"En bryter bryter tilførselen til lasten. Plasseres den i fase, er hele lastens krets spenningsløs mot jord når bryteren er av — trygt å jobbe på. Plasseres den kun i nøytral, slukner lampen, men fasen er fortsatt spenningssatt inne i fatningen og lederne. Det ser trygt ut, men er det ikke.","practical":"Montøren monterer en veggbryter til taklampe. Han kobler faslederen i bryteren, nøytral kobles direkte til lampen. Slår noen av bryteren og deretter skrur ut lyspæren, er det ingen spenning i fatningen — trygt. Hadde nøytral vært i bryteren og fase koblet direkte, ville fatningen hatt 230 V selv med bryteren av — farlig berøring.","exam_trap":"⚠️ **Typisk eksamensfelle:** Nøytral-plassering velges fordi «det slår jo av lampen». Men lampen slukner uansett — det viktige er om lasten er spenningsløs. Kun bryter i nøytral etterlater fase spenningssatt, noe som er forbudt etter NEK 400.","wrong_options":[{"option_text":"Nøytralleder (N) alene","reason":"Bryter kun i nøytral bryter ikke fase fra lasten. Fasen er fortsatt spenningssatt inne i armaturet — livsfarlig ved vedlikehold og utskifting av pære."},{"option_text":"PE","reason":"PE skal aldri brytes for av/på-betjening. PE er en permanent beskyttende forbindelse som aldri skal avbrytes under normal drift."},{"option_text":"PEN etter splitt","reason":"PEN-lederen splittes til N og PE ved inntaket, og etter splittepunktet skal verken N eller PE brukes alene som bryterleder. Bryteren skal alltid kobles i L."}],"rule":"Bryter alltid i faseleder (L). Hvis du er i tvil om hvilken leder som er fase, mål med spenningsprøver — og plasser bryteren der.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Faseleder (L)', true, 1),
    (q_id, 'B', 'Nøytralleder (N) alene', false, 2),
    (q_id, 'C', 'PE', false, 3),
    (q_id, 'D', 'PEN etter splitt', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kretsskjema-grunnlag';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: grunnleggende-elektrisitet/kretsskjema-grunnlag';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kretsskjema viser:',
    'Riktig svar: Elektrisk sammenheng, ikke nødvendigvis fysisk plassering

Hvorfor riktig svar er riktig
Et kretsskjema viser den elektriske sammenhengen mellom komponenter — symboler, forbindelser og kobling — men ikke nødvendigvis den fysiske plasseringen i rommet. En lampe kan stå øverst i skjemaet, men henge midt i stua. Forstår du dette skillet, kan du lese og tegne dokumentasjon riktig og ikke bli forvirret av at skjema og virkelighet ser forskjellig ut.

Hva konseptet betyr
Kretsskjema er en abstrakt, elektrisk representasjon av et anlegg. Det fokuserer på hva som er koblet til hva, ikke på avstander eller geometri. Enlinjeskjema, koblingsskjema og oppbygningsskjema er ulike typer — alle viser elektrisk logikk, ikke romlig plassering. Plantegning er det riktige dokumentet for fysisk plassering.

Praktisk eksempel fra elektrikerfaget
Koblingsskjema for en stikkontakt viser L, N og PE tilkoblet de riktige klemmene — uavhengig av om stikket sitter i gulvlinja eller over kjøkkenbenken. Montøren bruker skjemaet for å koble riktig, og plantegningen for å finne ut hvor i rommet stikket skal plasseres. Blander han disse to, kan han ende opp med å koble feil.

⚠️ Typisk eksamensfelle
Kretsskjema forveksles med plantegning fordi begge er «tegninger av anlegget». Husk: kretsskjema viser hvordan det er koblet elektrisk — plantegning viser hvor det er plassert fysisk.

Hvorfor de andre svarene er feil
• Kun romplassering — Romplassering hører til plantegningen eller installasjonstegningen. Kretsskjema sier ingenting om hvor i rommet komponenter befinner seg fysisk.
• Kun kabelpris — Kabelpriser og materialkostnader hører til anbudsunderlag og prosjektøkonomi — ikke til tekniske kretsskjemaer.
• Kun arbeidstid — Arbeidstid og ressursplanlegging hører til prosjektledelse og fremdriftsplaner — ikke til elektriske kretsskjemaer.

Huskeregel
Kretsskjema = elektrisk logikk. Plantegning = fysisk plassering. Disse er to forskjellige dokumenttyper med ulike formål.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Elektrisk sammenheng, ikke nødvendigvis fysisk plassering","why_correct":"Et kretsskjema viser den elektriske sammenhengen mellom komponenter — symboler, forbindelser og kobling — men ikke nødvendigvis den fysiske plasseringen i rommet. En lampe kan stå øverst i skjemaet, men henge midt i stua. Forstår du dette skillet, kan du lese og tegne dokumentasjon riktig og ikke bli forvirret av at skjema og virkelighet ser forskjellig ut.","concept":"Kretsskjema er en abstrakt, elektrisk representasjon av et anlegg. Det fokuserer på hva som er koblet til hva, ikke på avstander eller geometri. Enlinjeskjema, koblingsskjema og oppbygningsskjema er ulike typer — alle viser elektrisk logikk, ikke romlig plassering. Plantegning er det riktige dokumentet for fysisk plassering.","practical":"Koblingsskjema for en stikkontakt viser L, N og PE tilkoblet de riktige klemmene — uavhengig av om stikket sitter i gulvlinja eller over kjøkkenbenken. Montøren bruker skjemaet for å koble riktig, og plantegningen for å finne ut hvor i rommet stikket skal plasseres. Blander han disse to, kan han ende opp med å koble feil.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kretsskjema forveksles med plantegning fordi begge er «tegninger av anlegget». Husk: kretsskjema viser hvordan det er koblet elektrisk — plantegning viser hvor det er plassert fysisk.","wrong_options":[{"option_text":"Kun romplassering","reason":"Romplassering hører til plantegningen eller installasjonstegningen. Kretsskjema sier ingenting om hvor i rommet komponenter befinner seg fysisk."},{"option_text":"Kun kabelpris","reason":"Kabelpriser og materialkostnader hører til anbudsunderlag og prosjektøkonomi — ikke til tekniske kretsskjemaer."},{"option_text":"Kun arbeidstid","reason":"Arbeidstid og ressursplanlegging hører til prosjektledelse og fremdriftsplaner — ikke til elektriske kretsskjemaer."}],"rule":"Kretsskjema = elektrisk logikk. Plantegning = fysisk plassering. Disse er to forskjellige dokumenttyper med ulike formål.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Elektrisk sammenheng, ikke nødvendigvis fysisk plassering', true, 1),
    (q_id, 'B', 'Kun romplassering', false, 2),
    (q_id, 'C', 'Kun kabelpris', false, 3),
    (q_id, 'D', 'Kun arbeidstid', false, 4);

  -- sikkerhet/risikovurdering
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Formålet med risikovurdering er å:',
    'Riktig svar: Identifisere farer og velge tiltak før arbeid

Hvorfor riktig svar er riktig
Formålet med risikovurdering er å identifisere farer og velge tiltak før arbeidet starter — ikke etterpå. Det er proaktivt HMS-arbeid som er lovpålagt gjennom internkontrollforskriften. Gjøres ikke risikovurdering, kan montøren gå inn i en farlig situasjon uten å vite hvilke tiltak som trengs — med potensielt fatale konsekvenser.

Hva konseptet betyr
Risikovurdering er en systematisk gjennomgang av hva som kan gå galt, hvor sannsynlig det er, og hva konsekvensen vil være — slik at du kan velge tiltak som reduserer risikoen til et akseptabelt nivå. Den skal gjøres før arbeid, dokumenteres skriftlig og være tilpasset den konkrete oppgaven — ikke generisk.

Praktisk eksempel fra elektrikerfaget
Montøren skal jobbe i en gammel fordelingstavle i et næringsbygg. Han gjennomfører risikovurdering: spenningssatte deler nær arbeidsstedet, ukjent kablingshistorikk og trange arbeidsforhold. Tiltak: avspenning, LOTO-merking, spenningsprøve og bruk av isolert verktøy. Vurderingen noteres i arbeidsordren og kan fremvises ved tilsyn.

⚠️ Typisk eksamensfelle
Noen svarer at vern i tavle «er nok» fordi de tenker at tekniske sikringer erstatter risikovurdering. Men vern beskytter anlegget ved feil — risikovurdering beskytter montøren ved arbeid. De to erstatter ikke hverandre.

Hvorfor de andre svarene er feil
• Unngå all dokumentasjon — Å unngå dokumentasjon er det motsatte av hva internkontroll krever. Risikovurdering skal dokumenteres skriftlig for å være sporbar og etterprøvbar — muntlig er ikke tilstrekkelig.
• Alltid arbeide ved spenning — Risikovurdering er ikke et argument for å alltid arbeide ved spenning — det er tvert imot en prosess som oftest konkluderer med at spenningsløst arbeid er det riktige tiltaket.
• Erstatte vern i tavle — Vern i tavlen beskytter mot overstrøm og jordfeil i anlegget — ikke mot risikoen ved selve arbeidsutførelsen. Risikovurdering adresserer arbeidsmiljøet og arbeidsmetoden.

Huskeregel
Risikovurdering gjøres alltid før arbeid starter: identifiser farer, vurder risiko, velg tiltak, dokumenter. Ikke etter.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/risikovurdering/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Identifisere farer og velge tiltak før arbeid","why_correct":"Formålet med risikovurdering er å identifisere farer og velge tiltak før arbeidet starter — ikke etterpå. Det er proaktivt HMS-arbeid som er lovpålagt gjennom internkontrollforskriften. Gjøres ikke risikovurdering, kan montøren gå inn i en farlig situasjon uten å vite hvilke tiltak som trengs — med potensielt fatale konsekvenser.","concept":"Risikovurdering er en systematisk gjennomgang av hva som kan gå galt, hvor sannsynlig det er, og hva konsekvensen vil være — slik at du kan velge tiltak som reduserer risikoen til et akseptabelt nivå. Den skal gjøres før arbeid, dokumenteres skriftlig og være tilpasset den konkrete oppgaven — ikke generisk.","practical":"Montøren skal jobbe i en gammel fordelingstavle i et næringsbygg. Han gjennomfører risikovurdering: spenningssatte deler nær arbeidsstedet, ukjent kablingshistorikk og trange arbeidsforhold. Tiltak: avspenning, LOTO-merking, spenningsprøve og bruk av isolert verktøy. Vurderingen noteres i arbeidsordren og kan fremvises ved tilsyn.","exam_trap":"⚠️ **Typisk eksamensfelle:** Noen svarer at vern i tavle «er nok» fordi de tenker at tekniske sikringer erstatter risikovurdering. Men vern beskytter anlegget ved feil — risikovurdering beskytter montøren ved arbeid. De to erstatter ikke hverandre.","wrong_options":[{"option_text":"Unngå all dokumentasjon","reason":"Å unngå dokumentasjon er det motsatte av hva internkontroll krever. Risikovurdering skal dokumenteres skriftlig for å være sporbar og etterprøvbar — muntlig er ikke tilstrekkelig."},{"option_text":"Alltid arbeide ved spenning","reason":"Risikovurdering er ikke et argument for å alltid arbeide ved spenning — det er tvert imot en prosess som oftest konkluderer med at spenningsløst arbeid er det riktige tiltaket."},{"option_text":"Erstatte vern i tavle","reason":"Vern i tavlen beskytter mot overstrøm og jordfeil i anlegget — ikke mot risikoen ved selve arbeidsutførelsen. Risikovurdering adresserer arbeidsmiljøet og arbeidsmetoden."}],"rule":"Risikovurdering gjøres alltid før arbeid starter: identifiser farer, vurder risiko, velg tiltak, dokumenter. Ikke etter.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Identifisere farer og velge tiltak før arbeid', true, 1),
    (q_id, 'B', 'Unngå all dokumentasjon', false, 2),
    (q_id, 'C', 'Alltid arbeide ved spenning', false, 3),
    (q_id, 'D', 'Erstatte vern i tavle', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Risiko vurderes som kombinasjon av:',
    'Riktig svar: Sannsynlighet og konsekvens

Hvorfor riktig svar er riktig
Risiko vurderes alltid som kombinasjonen av sannsynlighet for at noe skjer og konsekvensen hvis det skjer. En lav sannsynlighet med svært høy konsekvens (for eksempel elektrisk sjokk med dødelig utfall) krever likevel tiltak. Dette er standardmodellen i HMS og den du vil møte på eksamen og i arbeidslivet.

Hva konseptet betyr
Risiko er ikke én enkeltstående faktor — det er en kombinasjon av to dimensjoner. Sannsynlighet beskriver hvor ofte eller trolig en uønsket hendelse kan inntreffe. Konsekvens beskriver alvorlighetsgraden av utfallet. Produktet gir risikoen. Høy konsekvens (som elektrisk sjokk) betyr at selv lav sannsynlighet ikke er akseptabelt uten tiltak.

Praktisk eksempel fra elektrikerfaget
Montøren jobber nær en spenningssatt toppskjerm i en tavle. Sannsynligheten for berøring er lav med gode rutiner — men konsekvensen ved berøring er potensielt fatal. Risikovurderingen konkluderer med avspenning og LOTO selv om risikoen «statistisk» er liten. Det er slik elektrisk HMS fungerer i praksis.

⚠️ Typisk eksamensfelle
«Spenning og strøm» velges fordi de er elektriske størrelser som høres relevante ut. Men spørsmålet handler om risikomodell i HMS — ikke om fysikkformlene. Risiko = sannsynlighet × konsekvens er svaret.

Hvorfor de andre svarene er feil
• Spenning og strøm — Spenning og strøm er fysiske størrelser i kretsen — de inngår i risikovurderingen som farekilder, men de er ikke selve definisjonen av risiko i HMS-sammenheng.
• Kabel og vern — Kabel og vern er tekniske tiltak som reduserer risiko — men definisjonen av risiko handler om sannsynlighet og konsekvens, ikke om tiltakene alene.
• Pris og tid — Pris og tid er prosjektøkonomiske faktorer. De er irrelevante for risikovurdering, som handler om helse, sikkerhet og konsekvens for personell og anlegg.

Huskeregel
Risiko = sannsynlighet × konsekvens. Høy konsekvens krever tiltak selv ved lav sannsynlighet. Husk dette prinsippet — det er grunnlaget for all HMS i elektrofaget.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/risikovurdering/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Sannsynlighet og konsekvens","why_correct":"Risiko vurderes alltid som kombinasjonen av sannsynlighet for at noe skjer og konsekvensen hvis det skjer. En lav sannsynlighet med svært høy konsekvens (for eksempel elektrisk sjokk med dødelig utfall) krever likevel tiltak. Dette er standardmodellen i HMS og den du vil møte på eksamen og i arbeidslivet.","concept":"Risiko er ikke én enkeltstående faktor — det er en kombinasjon av to dimensjoner. Sannsynlighet beskriver hvor ofte eller trolig en uønsket hendelse kan inntreffe. Konsekvens beskriver alvorlighetsgraden av utfallet. Produktet gir risikoen. Høy konsekvens (som elektrisk sjokk) betyr at selv lav sannsynlighet ikke er akseptabelt uten tiltak.","practical":"Montøren jobber nær en spenningssatt toppskjerm i en tavle. Sannsynligheten for berøring er lav med gode rutiner — men konsekvensen ved berøring er potensielt fatal. Risikovurderingen konkluderer med avspenning og LOTO selv om risikoen «statistisk» er liten. Det er slik elektrisk HMS fungerer i praksis.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Spenning og strøm» velges fordi de er elektriske størrelser som høres relevante ut. Men spørsmålet handler om risikomodell i HMS — ikke om fysikkformlene. Risiko = sannsynlighet × konsekvens er svaret.","wrong_options":[{"option_text":"Spenning og strøm","reason":"Spenning og strøm er fysiske størrelser i kretsen — de inngår i risikovurderingen som farekilder, men de er ikke selve definisjonen av risiko i HMS-sammenheng."},{"option_text":"Kabel og vern","reason":"Kabel og vern er tekniske tiltak som reduserer risiko — men definisjonen av risiko handler om sannsynlighet og konsekvens, ikke om tiltakene alene."},{"option_text":"Pris og tid","reason":"Pris og tid er prosjektøkonomiske faktorer. De er irrelevante for risikovurdering, som handler om helse, sikkerhet og konsekvens for personell og anlegg."}],"rule":"Risiko = sannsynlighet × konsekvens. Høy konsekvens krever tiltak selv ved lav sannsynlighet. Husk dette prinsippet — det er grunnlaget for all HMS i elektrofaget.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sannsynlighet og konsekvens', true, 1),
    (q_id, 'B', 'Spenning og strøm', false, 2),
    (q_id, 'C', 'Kabel og vern', false, 3),
    (q_id, 'D', 'Pris og tid', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Typisk fare i elektroarbeid inkluderer:',
    'Riktig svar: Elektrisk sjokk og brann

Hvorfor riktig svar er riktig
Typiske farer ved elektroarbeid er elektrisk sjokk, brann og lysbue. Disse er alvorlige og potensielt fatale farer som risikovurdering og FSE-regler er laget for å håndtere. Kjenner du de reelle farene, kan du ta riktige tiltak — ikke bare generelle HMS-tiltak som ikke er spesifikke nok for elektroarbeid.

Hva konseptet betyr
Elektrofaget har særskilte farer som skiller seg fra andre håndverksfag. Elektrisk sjokk kan gi hjertestans, forbrenninger og nevrologiske skader. Brann kan oppstå ved overlast, kortslutning og feilkobling. Lysbue ved kortslutning i tavle er ekstremt varm og kan gi alvorlige brannsår. Alle tre krever spesifikke tiltak i risikovurderingen.

Praktisk eksempel fra elektrikerfaget
Montøren skal koble i en tett fordelingstavle i et næringsbygg med spenningssatte tilkoblingsskinner i nærheten. Farene er: berøring av spenningssatt del (sjokk), kortslutning med lysbue (brannskade), og feilkobling med overbelastning (brann). Tiltak: avspenning, vernebriller, isolert verktøy og riktig rekkefølge. Uten kjennskap til disse spesifikke farene vil risikovurderingen mangle viktige tiltak.

⚠️ Typisk eksamensfelle
«Ergonomiske belastninger» velges fordi det er et HMS-tema. Men spørsmålet spør om typiske farer spesifikt ved elektroarbeid. Sjokk, brann og lysbue er de sentrale og livstruende farene — ikke ryggbelastning eller ergonomi.

Hvorfor de andre svarene er feil
• Kun ergonomiske belastninger uten elektrisk risiko — Ergonomiske belastninger er et viktig HMS-tema generelt, men spørsmålet spør om typiske farer ved elektroarbeid spesifikt. Sjokk og brann er de livstruende farene som kjennetegner akkurat dette faget.
• Kun administrative forsinkelser — Administrative forsinkelser er ikke en sikkerhetsfare i risikovurdering av elektroarbeid. Det er en prosjektledelsesutfordring — ikke en fysisk fare for personell.
• Kun kosmetiske skader på utstyr — Kosmetiske skader på utstyr (ripete kapsling, etc.) er ikke typiske hoveddarer ved elektroarbeid. Sjokk, brann og lysbue er de farene som kan ta liv.

Huskeregel
Husk de tre typiske elektrofarene: elektrisk sjokk, brann og lysbue. Disse skal alltid adresseres i risikovurdering før arbeid i tavle eller ved spenningssatte anlegg.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"sikkerhet/risikovurdering/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Elektrisk sjokk og brann","why_correct":"Typiske farer ved elektroarbeid er elektrisk sjokk, brann og lysbue. Disse er alvorlige og potensielt fatale farer som risikovurdering og FSE-regler er laget for å håndtere. Kjenner du de reelle farene, kan du ta riktige tiltak — ikke bare generelle HMS-tiltak som ikke er spesifikke nok for elektroarbeid.","concept":"Elektrofaget har særskilte farer som skiller seg fra andre håndverksfag. Elektrisk sjokk kan gi hjertestans, forbrenninger og nevrologiske skader. Brann kan oppstå ved overlast, kortslutning og feilkobling. Lysbue ved kortslutning i tavle er ekstremt varm og kan gi alvorlige brannsår. Alle tre krever spesifikke tiltak i risikovurderingen.","practical":"Montøren skal koble i en tett fordelingstavle i et næringsbygg med spenningssatte tilkoblingsskinner i nærheten. Farene er: berøring av spenningssatt del (sjokk), kortslutning med lysbue (brannskade), og feilkobling med overbelastning (brann). Tiltak: avspenning, vernebriller, isolert verktøy og riktig rekkefølge. Uten kjennskap til disse spesifikke farene vil risikovurderingen mangle viktige tiltak.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Ergonomiske belastninger» velges fordi det er et HMS-tema. Men spørsmålet spør om typiske farer spesifikt ved elektroarbeid. Sjokk, brann og lysbue er de sentrale og livstruende farene — ikke ryggbelastning eller ergonomi.","wrong_options":[{"option_text":"Kun ergonomiske belastninger uten elektrisk risiko","reason":"Ergonomiske belastninger er et viktig HMS-tema generelt, men spørsmålet spør om typiske farer ved elektroarbeid spesifikt. Sjokk og brann er de livstruende farene som kjennetegner akkurat dette faget."},{"option_text":"Kun administrative forsinkelser","reason":"Administrative forsinkelser er ikke en sikkerhetsfare i risikovurdering av elektroarbeid. Det er en prosjektledelsesutfordring — ikke en fysisk fare for personell."},{"option_text":"Kun kosmetiske skader på utstyr","reason":"Kosmetiske skader på utstyr (ripete kapsling, etc.) er ikke typiske hoveddarer ved elektroarbeid. Sjokk, brann og lysbue er de farene som kan ta liv."}],"rule":"Husk de tre typiske elektrofarene: elektrisk sjokk, brann og lysbue. Disse skal alltid adresseres i risikovurdering før arbeid i tavle eller ved spenningssatte anlegg.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Elektrisk sjokk og brann', true, 1),
    (q_id, 'B', 'Kun ergonomiske belastninger uten elektrisk risiko', false, 2),
    (q_id, 'C', 'Kun administrative forsinkelser', false, 3),
    (q_id, 'D', 'Kun kosmetiske skader på utstyr', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'risikovurdering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/risikovurdering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Risikovurdering skal:',
    'Riktig svar: Dokumenteres

Hvorfor riktig svar er riktig
Risikovurdering skal dokumenteres — det er et krav i internkontrollforskriften. Dokumentasjonen er bevis på at bedriften har tatt risikoen på alvor, og den kan kreves fremlagt ved tilsyn fra Arbeidstilsynet eller ved etterforskning etter en hendelse. Muntlig vurdering uten spor holder ikke — og «vi gjør det alltid slik» er ikke tilstrekkelig dokumentasjon.

Hva konseptet betyr
Dokumentert risikovurdering er en skriftlig oversikt over identifiserte farer, vurdert risiko og valgte tiltak — signert av ansvarlig person. Den gjør det mulig å etterprøve at rutiner ble fulgt, og den gir bedriften et grunnlag for å lære av hendelser og forbedre praksis over tid. Internkontroll krever skriftlighet.

Praktisk eksempel fra elektrikerfaget
Montøren fyller ut risikovurderingsskjema før arbeid i en eksisterende tavle: han noterer identifiserte farer (spenningssatte deler, trang plass), valgte tiltak (avspenning, LOTO, spenningsprøve) og skriver under. Skjemaet arkiveres i prosjektmappen. Skulle det oppstå en hendelse, eller tilsynet dukke opp, kan han vise at rutinene ble fulgt.

⚠️ Typisk eksamensfelle
«Rutineoppgaver trenger ikke dokumentasjon» velges fordi enkle jobber føles unødvendig å dokumentere. Men internkontroll krever systematisk dokumentasjon — spesielt av arbeidsoppgaver med risiko. Selv kjente og rutinepregede oppgaver skal vurderes.

Hvorfor de andre svarene er feil
• Kun gjøres muntlig uten etterprøvbarhet — Kun muntlig vurdering uten etterprøvbarhet bryter internkontrollforskriften. Dokumentasjon skal være skriftlig slik at bedriften kan vise at de har hatt kontroll over risikoen.
• Erstattes av vern i fordelingstavle — Vern i fordelingstavlen beskytter anlegget mot overstrøm og jordfeil — det erstatter ikke risikovurdering av selve arbeidsmetoden og arbeidsforholdene rundt jobben.
• Utelates ved rutineoppgaver — Rutineoppgaver krever også risikovurdering. Det at du har gjort noe mange ganger betyr ikke at risikoen er borte — og det gir deg heller ikke fritak fra dokumentasjonskravet.

Huskeregel
Risikovurdering skal alltid dokumenteres skriftlig. Ingen unntak for «rutineoppgaver». Arkiver skjemaet slik at det kan fremvises ved tilsyn.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/risikovurdering/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Dokumenteres","why_correct":"Risikovurdering skal dokumenteres — det er et krav i internkontrollforskriften. Dokumentasjonen er bevis på at bedriften har tatt risikoen på alvor, og den kan kreves fremlagt ved tilsyn fra Arbeidstilsynet eller ved etterforskning etter en hendelse. Muntlig vurdering uten spor holder ikke — og «vi gjør det alltid slik» er ikke tilstrekkelig dokumentasjon.","concept":"Dokumentert risikovurdering er en skriftlig oversikt over identifiserte farer, vurdert risiko og valgte tiltak — signert av ansvarlig person. Den gjør det mulig å etterprøve at rutiner ble fulgt, og den gir bedriften et grunnlag for å lære av hendelser og forbedre praksis over tid. Internkontroll krever skriftlighet.","practical":"Montøren fyller ut risikovurderingsskjema før arbeid i en eksisterende tavle: han noterer identifiserte farer (spenningssatte deler, trang plass), valgte tiltak (avspenning, LOTO, spenningsprøve) og skriver under. Skjemaet arkiveres i prosjektmappen. Skulle det oppstå en hendelse, eller tilsynet dukke opp, kan han vise at rutinene ble fulgt.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Rutineoppgaver trenger ikke dokumentasjon» velges fordi enkle jobber føles unødvendig å dokumentere. Men internkontroll krever systematisk dokumentasjon — spesielt av arbeidsoppgaver med risiko. Selv kjente og rutinepregede oppgaver skal vurderes.","wrong_options":[{"option_text":"Kun gjøres muntlig uten etterprøvbarhet","reason":"Kun muntlig vurdering uten etterprøvbarhet bryter internkontrollforskriften. Dokumentasjon skal være skriftlig slik at bedriften kan vise at de har hatt kontroll over risikoen."},{"option_text":"Erstattes av vern i fordelingstavle","reason":"Vern i fordelingstavlen beskytter anlegget mot overstrøm og jordfeil — det erstatter ikke risikovurdering av selve arbeidsmetoden og arbeidsforholdene rundt jobben."},{"option_text":"Utelates ved rutineoppgaver","reason":"Rutineoppgaver krever også risikovurdering. Det at du har gjort noe mange ganger betyr ikke at risikoen er borte — og det gir deg heller ikke fritak fra dokumentasjonskravet."}],"rule":"Risikovurdering skal alltid dokumenteres skriftlig. Ingen unntak for «rutineoppgaver». Arkiver skjemaet slik at det kan fremvises ved tilsyn.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Dokumenteres', true, 1),
    (q_id, 'B', 'Kun gjøres muntlig uten etterprøvbarhet', false, 2),
    (q_id, 'C', 'Erstattes av vern i fordelingstavle', false, 3),
    (q_id, 'D', 'Utelates ved rutineoppgaver', false, 4);

  -- sikkerhet/arbeid-ved-spenning
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-ved-spenning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/arbeid-ved-spenning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hovedregelen for arbeid i elektriske anlegg er:',
    'Riktig svar: Spenningsløst arbeid

Hvorfor riktig svar er riktig
Hovedregelen for alt arbeid i elektriske anlegg er spenningsløst arbeid — det er lovfestet i FSE og FEL. Arbeid ved spenning er et strengt regulert unntak som krever særskilte rutiner, dokumentert kompetanse og risikovurdering. Forstår du dette, forstår du grunnmuren i sikker arbeidsmetode for elektrikere.

Hva konseptet betyr
Spenningsløst arbeid betyr at anlegget er avspent (strøm brutt), sikret mot utilsiktet gjeninnkobling (LOTO), og verifisert spenningsløst med godkjent spenningsprøver — før noe berøres. Dette er den tryggeste og lovpålagte standardmetoden. Arbeid ved spenning er et unntak som bare tillates under strenge vilkår, og aldri som standard.

Praktisk eksempel fra elektrikerfaget
Montøren skal bytte en stikkontakt i stua. Han slår av riktig kurs i sikringsskapet, henger et LOTO-skilt på automaten, og måler med spenningsprøver at det er null volt mellom L og N — og mellom L og PE — i kontaktdåsen. Først etter bekreftet nullmåling begynner han å jobbe. Det er spenningsløst arbeid i praksis.

⚠️ Typisk eksamensfelle
«Alltid arbeid ved spenning» velges fordi det «går raskere». Men eksamen tester om du kjenner hovedregelen — og det er alltid spenningsløst arbeid. Arbeid ved spenning er unntaket, ikke normen.

Hvorfor de andre svarene er feil
• Alltid arbeid ved spenning — Alltid arbeid ved spenning er feil — det bryter FSE og FEL. Arbeid ved spenning er et strengt regulert unntak og krever skriftlig rutine, risikovurdering og dokumentert kompetanse.
• Arbeid uten verktøy — Arbeid uten verktøy er meningsløst og ikke en reell arbeidsmetode. Isolert verktøy brukes som et tilleggstiltak ved godkjente unntak — ikke som alternativ til spenningsløst arbeid.
• Arbeid uten HMS — Arbeid uten HMS er aldri et alternativ — hverken som unntak eller som normal praksis. HMS-krav gjelder alltid og for alle oppgaver, uansett størrelse eller varighet.

Huskeregel
Hovedregel: alltid spenningsløst arbeid. Slå av, lås (LOTO), mål med spenningsprøver — i den rekkefølgen. Arbeid ved spenning er unntaket og krever spesielle rutiner.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Spenningsløst arbeid","why_correct":"Hovedregelen for alt arbeid i elektriske anlegg er spenningsløst arbeid — det er lovfestet i FSE og FEL. Arbeid ved spenning er et strengt regulert unntak som krever særskilte rutiner, dokumentert kompetanse og risikovurdering. Forstår du dette, forstår du grunnmuren i sikker arbeidsmetode for elektrikere.","concept":"Spenningsløst arbeid betyr at anlegget er avspent (strøm brutt), sikret mot utilsiktet gjeninnkobling (LOTO), og verifisert spenningsløst med godkjent spenningsprøver — før noe berøres. Dette er den tryggeste og lovpålagte standardmetoden. Arbeid ved spenning er et unntak som bare tillates under strenge vilkår, og aldri som standard.","practical":"Montøren skal bytte en stikkontakt i stua. Han slår av riktig kurs i sikringsskapet, henger et LOTO-skilt på automaten, og måler med spenningsprøver at det er null volt mellom L og N — og mellom L og PE — i kontaktdåsen. Først etter bekreftet nullmåling begynner han å jobbe. Det er spenningsløst arbeid i praksis.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Alltid arbeid ved spenning» velges fordi det «går raskere». Men eksamen tester om du kjenner hovedregelen — og det er alltid spenningsløst arbeid. Arbeid ved spenning er unntaket, ikke normen.","wrong_options":[{"option_text":"Alltid arbeid ved spenning","reason":"Alltid arbeid ved spenning er feil — det bryter FSE og FEL. Arbeid ved spenning er et strengt regulert unntak og krever skriftlig rutine, risikovurdering og dokumentert kompetanse."},{"option_text":"Arbeid uten verktøy","reason":"Arbeid uten verktøy er meningsløst og ikke en reell arbeidsmetode. Isolert verktøy brukes som et tilleggstiltak ved godkjente unntak — ikke som alternativ til spenningsløst arbeid."},{"option_text":"Arbeid uten HMS","reason":"Arbeid uten HMS er aldri et alternativ — hverken som unntak eller som normal praksis. HMS-krav gjelder alltid og for alle oppgaver, uansett størrelse eller varighet."}],"rule":"Hovedregel: alltid spenningsløst arbeid. Slå av, lås (LOTO), mål med spenningsprøver — i den rekkefølgen. Arbeid ved spenning er unntaket og krever spesielle rutiner.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Spenningsløst arbeid', true, 1),
    (q_id, 'B', 'Alltid arbeid ved spenning', false, 2),
    (q_id, 'C', 'Arbeid uten verktøy', false, 3),
    (q_id, 'D', 'Arbeid uten HMS', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-ved-spenning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/arbeid-ved-spenning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Før berøring av ledere skal du:',
    'Riktig svar: Avspenne, sikre og verifisere spenningsløst

Hvorfor riktig svar er riktig
Før du rører ledere må du avspenne i tavlen, sikre mot gjeninnkobling (LOTO) og verifisere spenningsløst med godkjent spenningsprøver. Fem-stegs-regelen er grunnlaget for sikker arbeidsmetode. Gjøres dette feil, kan du berøre en spenningssatt leder og få livstruende strømgjennomgang.

Hva konseptet betyr
Verifisering av spenningsløs tilstand er obligatorisk i henhold til FSE. Rekkefølgen er: avspenn, sikre (LOTO), verifiser spenningsløst med spenningsprøver, jord og kortslut ved behov, dekk til og merk. Spenningsprøver skal alltid testes på kjent spenning før og etter bruk for å bekrefte at den virker.

Praktisk eksempel fra elektrikerfaget
Montøren skal bytte en lampe i stue. Riktig fremgangsmåte: slå av B16 for belysningskursen i tavlen, heng LOTO-skilt, ta med spenningsprøver og mål mellom L–N og L–PE i veggboksen — bekreft null volt — før lederne berøres. Aldri anta at bryteren har slått av riktig kurs.

⚠️ Typisk eksamensfelle
Å velge «kun slå av lysbryter» fordi lampen slukker. En lysbryter bryter kun lasten, ikke nødvendigvis alle spenningssatte ledere. Feilkobling, delt kurs eller spenning fra annen fase kan gjøre lederne spenningssatte selv om lyset er av.

Hvorfor de andre svarene er feil
• Kun slå av lysbryter — Kun lysbryter gir ingen garanti mot spenning. Bryteren kan være feil koblet, betjene feil kurs, eller fasen kan ha spenning fra en annen kilde.
• Anta at kursen er død — Å anta at kursen er død uten verifikasjon er årsaken til mange alvorlige elektroulykker. Alltid verifiser med spenningsprøver — antakelser er farlige.
• Måle isolasjon først uten avspenning — Isolasjonsmåling på live anlegg er feil rekkefølge og livsfarlig. Avspenning og verifikasjon kommer alltid før isolasjonsmåling.

Huskeregel
Hvis du skal røre ledere: avspenn i tavle → sikre med LOTO → mål spenningsløst med spenningsprøver. Aldri anta — alltid verifiser.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Avspenne, sikre og verifisere spenningsløst","why_correct":"Før du rører ledere må du avspenne i tavlen, sikre mot gjeninnkobling (LOTO) og verifisere spenningsløst med godkjent spenningsprøver. Fem-stegs-regelen er grunnlaget for sikker arbeidsmetode. Gjøres dette feil, kan du berøre en spenningssatt leder og få livstruende strømgjennomgang.","concept":"Verifisering av spenningsløs tilstand er obligatorisk i henhold til FSE. Rekkefølgen er: avspenn, sikre (LOTO), verifiser spenningsløst med spenningsprøver, jord og kortslut ved behov, dekk til og merk. Spenningsprøver skal alltid testes på kjent spenning før og etter bruk for å bekrefte at den virker.","practical":"Montøren skal bytte en lampe i stue. Riktig fremgangsmåte: slå av B16 for belysningskursen i tavlen, heng LOTO-skilt, ta med spenningsprøver og mål mellom L–N og L–PE i veggboksen — bekreft null volt — før lederne berøres. Aldri anta at bryteren har slått av riktig kurs.","exam_trap":"⚠️ **Typisk eksamensfelle:** Å velge «kun slå av lysbryter» fordi lampen slukker. En lysbryter bryter kun lasten, ikke nødvendigvis alle spenningssatte ledere. Feilkobling, delt kurs eller spenning fra annen fase kan gjøre lederne spenningssatte selv om lyset er av.","wrong_options":[{"option_text":"Kun slå av lysbryter","reason":"Kun lysbryter gir ingen garanti mot spenning. Bryteren kan være feil koblet, betjene feil kurs, eller fasen kan ha spenning fra en annen kilde."},{"option_text":"Anta at kursen er død","reason":"Å anta at kursen er død uten verifikasjon er årsaken til mange alvorlige elektroulykker. Alltid verifiser med spenningsprøver — antakelser er farlige."},{"option_text":"Måle isolasjon først uten avspenning","reason":"Isolasjonsmåling på live anlegg er feil rekkefølge og livsfarlig. Avspenning og verifikasjon kommer alltid før isolasjonsmåling."}],"rule":"Hvis du skal røre ledere: avspenn i tavle → sikre med LOTO → mål spenningsløst med spenningsprøver. Aldri anta — alltid verifiser.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Avspenne, sikre og verifisere spenningsløst', true, 1),
    (q_id, 'B', 'Kun slå av lysbryter', false, 2),
    (q_id, 'C', 'Anta at kursen er død', false, 3),
    (q_id, 'D', 'Måle isolasjon først uten avspenning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-ved-spenning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/arbeid-ved-spenning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Arbeid ved spenning er:',
    'Riktig svar: Unntak med særskilte rutiner

Hvorfor riktig svar er riktig
Arbeid ved spenning er et begrenset unntak som krever særskilte rutiner, dokumentert risikovurdering og godkjent kompetanse. Det er ikke tillatt for alle med isolerte verktøy — FSE og FEL regulerer vilkårene strengt. Misforståelse her kan gi ufaglig arbeid på spenningssatte anlegg med livsfare.

Hva konseptet betyr
Unntak fra spenningsløst arbeid kan gjelde der avspenning er umulig eller medfører urimelig risiko, for eksempel ved nødvendig måling i drift. Da kreves skriftlige rutiner, spesialutstyr merket for spenningsnivå, opplæring og godkjent risikovurdering. Det er ikke noe alle montører kan gjøre med ordinært verktøy.

Praktisk eksempel fra elektrikerfaget
En montør skal feilsøke spenningsfall i en industriell tavle som ikke kan avspenningssettes uten driftsstans. Bedriften har skriftlig rutine, og montøren bruker isolerte prober godkjent for spenningsnivået. En annen person er til stede. Uten disse kravene er arbeid ved spenning forbudt.

⚠️ Typisk eksamensfelle
«Tillatt for alle med isolerte verktøy» høres riktig ut fordi isolasjon er viktig — men isolert verktøy alene er ikke nok. Unntak krever skriftlige rutiner, kompetanse og risikovurdering utover bare verktøy.

Hvorfor de andre svarene er feil
• Standard uten krav — Arbeid ved spenning uten krav bryter FSE. Unntak har strenge vilkår — ikke fri adgang for alle som har lyst til å unngå avspenning.
• Tillatt for alle med isolerte verktøy — Isolerte verktøy er en forutsetning, men gir ikke generell tillatelse. Rutiner, kompetanse og godkjent vurdering er like nødvendig.
• Normal praksis uten risikovurdering — Normal praksis uten risikovurdering er forbudt etter FSE. Arbeid ved spenning er alltid unntaket, ikke regelen.

Huskeregel
Hvis du arbeider ved spenning: det er et dokumentert unntak, ikke standard. Sjekk at bedriften har rutine, du har kompetanse og risikovurdering er gjort.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Unntak med særskilte rutiner","why_correct":"Arbeid ved spenning er et begrenset unntak som krever særskilte rutiner, dokumentert risikovurdering og godkjent kompetanse. Det er ikke tillatt for alle med isolerte verktøy — FSE og FEL regulerer vilkårene strengt. Misforståelse her kan gi ufaglig arbeid på spenningssatte anlegg med livsfare.","concept":"Unntak fra spenningsløst arbeid kan gjelde der avspenning er umulig eller medfører urimelig risiko, for eksempel ved nødvendig måling i drift. Da kreves skriftlige rutiner, spesialutstyr merket for spenningsnivå, opplæring og godkjent risikovurdering. Det er ikke noe alle montører kan gjøre med ordinært verktøy.","practical":"En montør skal feilsøke spenningsfall i en industriell tavle som ikke kan avspenningssettes uten driftsstans. Bedriften har skriftlig rutine, og montøren bruker isolerte prober godkjent for spenningsnivået. En annen person er til stede. Uten disse kravene er arbeid ved spenning forbudt.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Tillatt for alle med isolerte verktøy» høres riktig ut fordi isolasjon er viktig — men isolert verktøy alene er ikke nok. Unntak krever skriftlige rutiner, kompetanse og risikovurdering utover bare verktøy.","wrong_options":[{"option_text":"Standard uten krav","reason":"Arbeid ved spenning uten krav bryter FSE. Unntak har strenge vilkår — ikke fri adgang for alle som har lyst til å unngå avspenning."},{"option_text":"Tillatt for alle med isolerte verktøy","reason":"Isolerte verktøy er en forutsetning, men gir ikke generell tillatelse. Rutiner, kompetanse og godkjent vurdering er like nødvendig."},{"option_text":"Normal praksis uten risikovurdering","reason":"Normal praksis uten risikovurdering er forbudt etter FSE. Arbeid ved spenning er alltid unntaket, ikke regelen."}],"rule":"Hvis du arbeider ved spenning: det er et dokumentert unntak, ikke standard. Sjekk at bedriften har rutine, du har kompetanse og risikovurdering er gjort.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Unntak med særskilte rutiner', true, 1),
    (q_id, 'B', 'Standard uten krav', false, 2),
    (q_id, 'C', 'Tillatt for alle med isolerte verktøy', false, 3),
    (q_id, 'D', 'Normal praksis uten risikovurdering', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'arbeid-ved-spenning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/arbeid-ved-spenning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Bryter i stue garanterer ikke alltid:',
    'Riktig svar: At anlegget er spenningsløst

Hvorfor riktig svar er riktig
En bryter i stuen bryter strøm til lasten, men garanterer ikke at alle ledere i kretsen er spenningsløse. Feilkobling, delt nøytral eller spenning fra en annen kurs kan etterlate lederne spenningssatte selv om lyset er av. Konsekvensen av å anta det motsatte kan være livstruende strømgjennomgang.

Hva konseptet betyr
«Lys av» betyr ikke «spenningsløst». En bryter bryter normalt kun faseleder til lasten. Spenning kan likevel finnes på grunn av feilkobling i veggboks, krysskobling mellom kurser eller spenning fra en tilgrensende leder. Verifikasjon med spenningsprøver er den eneste sikre metoden å bekrefte spenningsløs tilstand.

Praktisk eksempel fra elektrikerfaget
Montøren skal bytte stikkontakt i stue. Bryter er slått av, men spenningsprøver viser 230 V på faseleder. Årsak: feilkobling i veggboksen der fase og nøytral er byttet om. Uten spenningsprøver hadde montøren berørt en spenningssatt leder. Arbeidet utsettes til kursen er avspent i tavlen og verifisert.

⚠️ Typisk eksamensfelle
Å velge «at lyset er av» som bevis på at anlegget er spenningsløst. Spørsmålet handler om verifisert spenningsløs tilstand — ikke om hva lyspæren gjør. Spenning er usynlig og kan finnes i ledere selv om lasten ikke er aktiv.

Hvorfor de andre svarene er feil
• At lyset er av — At lyset er av viser kun at strøm gjennom lasten er brutt. Faseleder kan fortsatt ha 230 V fra tavlen eller via feilkobling.
• At rommet er mørkt — Mørkt rom gir ingen informasjon om om lederne er spenningsløse. Spenning måles — den sees ikke med øynene.
• At bryteren ser pen ut — At bryteren ser pen ut er irrelevant. Estetikk forteller ingenting om elektrisk tilstand i lederne.

Huskeregel
Hvis bryter er av: det er ikke nok. Avspenn alltid i tavlen og verifiser spenningsløst med spenningsprøver på alle poler.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"At anlegget er spenningsløst","why_correct":"En bryter i stuen bryter strøm til lasten, men garanterer ikke at alle ledere i kretsen er spenningsløse. Feilkobling, delt nøytral eller spenning fra en annen kurs kan etterlate lederne spenningssatte selv om lyset er av. Konsekvensen av å anta det motsatte kan være livstruende strømgjennomgang.","concept":"«Lys av» betyr ikke «spenningsløst». En bryter bryter normalt kun faseleder til lasten. Spenning kan likevel finnes på grunn av feilkobling i veggboks, krysskobling mellom kurser eller spenning fra en tilgrensende leder. Verifikasjon med spenningsprøver er den eneste sikre metoden å bekrefte spenningsløs tilstand.","practical":"Montøren skal bytte stikkontakt i stue. Bryter er slått av, men spenningsprøver viser 230 V på faseleder. Årsak: feilkobling i veggboksen der fase og nøytral er byttet om. Uten spenningsprøver hadde montøren berørt en spenningssatt leder. Arbeidet utsettes til kursen er avspent i tavlen og verifisert.","exam_trap":"⚠️ **Typisk eksamensfelle:** Å velge «at lyset er av» som bevis på at anlegget er spenningsløst. Spørsmålet handler om verifisert spenningsløs tilstand — ikke om hva lyspæren gjør. Spenning er usynlig og kan finnes i ledere selv om lasten ikke er aktiv.","wrong_options":[{"option_text":"At lyset er av","reason":"At lyset er av viser kun at strøm gjennom lasten er brutt. Faseleder kan fortsatt ha 230 V fra tavlen eller via feilkobling."},{"option_text":"At rommet er mørkt","reason":"Mørkt rom gir ingen informasjon om om lederne er spenningsløse. Spenning måles — den sees ikke med øynene."},{"option_text":"At bryteren ser pen ut","reason":"At bryteren ser pen ut er irrelevant. Estetikk forteller ingenting om elektrisk tilstand i lederne."}],"rule":"Hvis bryter er av: det er ikke nok. Avspenn alltid i tavlen og verifiser spenningsløst med spenningsprøver på alle poler.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'At anlegget er spenningsløst', true, 1),
    (q_id, 'B', 'At lyset er av', false, 2),
    (q_id, 'C', 'At rommet er mørkt', false, 3),
    (q_id, 'D', 'At bryteren ser pen ut', false, 4);

  -- sikkerhet/internkontroll-hms
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'internkontroll-hms';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/internkontroll-hms';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Internkontroll innebærer at bedriften skal:',
    'Riktig svar: Systematisk kartlegge farer og ha rutiner

Hvorfor riktig svar er riktig
Internkontroll er et system der bedriften systematisk kartlegger farer og har rutiner for å forebygge skader. Det er et proaktivt HMS-arbeid — ikke noe som kun dokumenteres etter ulykker. Bedriften bærer det juridiske ansvaret for at systemet fungerer og at ansatte kjenner rutinene.

Hva konseptet betyr
Internkontroll er bedriftens eget system for å sikre at lover og forskrifter overholdes. Det inkluderer risikovurdering, prosedyrer, opplæring og avvikshåndtering. Formålet er forebygging — ikke bare reaksjon på hendelser. Arbeidstilsynet kan be om dokumentasjon på internkontrollen ved tilsyn.

Praktisk eksempel fra elektrikerfaget
En elvirksomhet har skriftlige rutiner for arbeid i tavler, regelmessige vernerunder og obligatorisk innføring for nye montører. Avvik fra prosedyrer registreres og følges opp. Når Arbeidstilsynet kommer på tilsyn, fremvises dokumentasjonen som bevis på systematisk HMS-arbeid.

⚠️ Typisk eksamensfelle
Å velge «kun dokumentere etter ulykker». Det høres logisk ut fordi ulykker utløser rapporter — men internkontroll er forebyggende og systematisk, ikke reaktivt. Riktig internkontroll hindrer ulykken, ikke bare dokumenterer den.

Hvorfor de andre svarene er feil
• Kun dokumentere etter ulykker — Kun dokumentere etter ulykker er reaktivt og bryter formålet med internkontroll. Forebygging er kjernen — ikke etterpåklokskap.
• Overlate all HMS til den enkelte montør — HMS-ansvaret kan ikke overlates til den enkelte montør alene. Bedriften har et overordnet systemansvar som ikke delegeres bort.
• Kun følge leverandørmanualer uten egne rutiner — Leverandørmanualer beskriver produkt — ikke bedriftens egne rutiner for HMS og arbeidsutførelse. Internkontroll er bedriftens eget system.

Huskeregel
Hvis du tenker på internkontroll: det er bedriftens forebyggende HMS-system med rutiner, risikovurdering og dokumentasjon — ikke bare skjemaer etter ulykker.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Systematisk kartlegge farer og ha rutiner","why_correct":"Internkontroll er et system der bedriften systematisk kartlegger farer og har rutiner for å forebygge skader. Det er et proaktivt HMS-arbeid — ikke noe som kun dokumenteres etter ulykker. Bedriften bærer det juridiske ansvaret for at systemet fungerer og at ansatte kjenner rutinene.","concept":"Internkontroll er bedriftens eget system for å sikre at lover og forskrifter overholdes. Det inkluderer risikovurdering, prosedyrer, opplæring og avvikshåndtering. Formålet er forebygging — ikke bare reaksjon på hendelser. Arbeidstilsynet kan be om dokumentasjon på internkontrollen ved tilsyn.","practical":"En elvirksomhet har skriftlige rutiner for arbeid i tavler, regelmessige vernerunder og obligatorisk innføring for nye montører. Avvik fra prosedyrer registreres og følges opp. Når Arbeidstilsynet kommer på tilsyn, fremvises dokumentasjonen som bevis på systematisk HMS-arbeid.","exam_trap":"⚠️ **Typisk eksamensfelle:** Å velge «kun dokumentere etter ulykker». Det høres logisk ut fordi ulykker utløser rapporter — men internkontroll er forebyggende og systematisk, ikke reaktivt. Riktig internkontroll hindrer ulykken, ikke bare dokumenterer den.","wrong_options":[{"option_text":"Kun dokumentere etter ulykker","reason":"Kun dokumentere etter ulykker er reaktivt og bryter formålet med internkontroll. Forebygging er kjernen — ikke etterpåklokskap."},{"option_text":"Overlate all HMS til den enkelte montør","reason":"HMS-ansvaret kan ikke overlates til den enkelte montør alene. Bedriften har et overordnet systemansvar som ikke delegeres bort."},{"option_text":"Kun følge leverandørmanualer uten egne rutiner","reason":"Leverandørmanualer beskriver produkt — ikke bedriftens egne rutiner for HMS og arbeidsutførelse. Internkontroll er bedriftens eget system."}],"rule":"Hvis du tenker på internkontroll: det er bedriftens forebyggende HMS-system med rutiner, risikovurdering og dokumentasjon — ikke bare skjemaer etter ulykker.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Systematisk kartlegge farer og ha rutiner', true, 1),
    (q_id, 'B', 'Kun dokumentere etter ulykker', false, 2),
    (q_id, 'C', 'Overlate all HMS til den enkelte montør', false, 3),
    (q_id, 'D', 'Kun følge leverandørmanualer uten egne rutiner', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'internkontroll-hms';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/internkontroll-hms';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'FEL sier hva som skal oppfylles; internkontroll sier:',
    'Riktig svar: Hvordan bedriften gjør det i praksis

Hvorfor riktig svar er riktig
FEL definerer hva som skal oppfylles — lovkravene. Internkontroll sier hvordan bedriften gjør det i praksis — konkrete rutiner og prosedyrer som implementerer kravene. Disse to er komplementære: FEL er rammeverket, internkontroll er det praktiske svaret. Uten internkontroll er det uklart om FEL faktisk følges.

Hva konseptet betyr
Forskrift (FEL) angir minstekrav til elektriske anlegg. Bedriftens internkontroll beskriver hvordan de oppfyller disse kravene gjennom prosedyrer, opplæring og dokumentasjon. FEL sier for eksempel «spenningsløst arbeid» — internkontrollen beskriver den konkrete fem-stegsprosedyren montørene bruker.

Praktisk eksempel fra elektrikerfaget
FEL krever verifikasjon av spenningsløs tilstand. Bedriftens internkontroll har et LOTO-skjema, opplæringsplan og sjekklisteutfylling ved hvert oppdrag. Når tilsyn kontrollerer om FEL-kravet er oppfylt, viser bedriften internkontrolldokumentasjonen som bevis på systematisk etterlevelse.

⚠️ Typisk eksamensfelle
«Ingenting» velges fordi internkontroll kan virke abstrakt og diffust. Men internkontroll er et konkret og viktig dokument som beskriver akkurat hvordan bedriften implementerer FEL-kravene i det daglige arbeidet.

Hvorfor de andre svarene er feil
• Kun pris — Pris er ikke relatert til forholdet mellom FEL og internkontroll. FEL handler om tekniske og sikkerhetsmessige krav — internkontroll om implementering.
• Kun farge på verktøy — Farge på verktøy er irrelevant. Internkontroll handler om systemer, rutiner og dokumentasjon — ikke utstyrsfarge.
• Ingenting — Internkontroll sier definitivt noe — den sier nøyaktig hvordan bedriften etterlever kravene i FEL og annet regelverk.

Huskeregel
Hvis noen spør om internkontroll vs. FEL: FEL = hva som kreves. Internkontroll = hvordan bedriften gjør det i praksis.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Hvordan bedriften gjør det i praksis","why_correct":"FEL definerer hva som skal oppfylles — lovkravene. Internkontroll sier hvordan bedriften gjør det i praksis — konkrete rutiner og prosedyrer som implementerer kravene. Disse to er komplementære: FEL er rammeverket, internkontroll er det praktiske svaret. Uten internkontroll er det uklart om FEL faktisk følges.","concept":"Forskrift (FEL) angir minstekrav til elektriske anlegg. Bedriftens internkontroll beskriver hvordan de oppfyller disse kravene gjennom prosedyrer, opplæring og dokumentasjon. FEL sier for eksempel «spenningsløst arbeid» — internkontrollen beskriver den konkrete fem-stegsprosedyren montørene bruker.","practical":"FEL krever verifikasjon av spenningsløs tilstand. Bedriftens internkontroll har et LOTO-skjema, opplæringsplan og sjekklisteutfylling ved hvert oppdrag. Når tilsyn kontrollerer om FEL-kravet er oppfylt, viser bedriften internkontrolldokumentasjonen som bevis på systematisk etterlevelse.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Ingenting» velges fordi internkontroll kan virke abstrakt og diffust. Men internkontroll er et konkret og viktig dokument som beskriver akkurat hvordan bedriften implementerer FEL-kravene i det daglige arbeidet.","wrong_options":[{"option_text":"Kun pris","reason":"Pris er ikke relatert til forholdet mellom FEL og internkontroll. FEL handler om tekniske og sikkerhetsmessige krav — internkontroll om implementering."},{"option_text":"Kun farge på verktøy","reason":"Farge på verktøy er irrelevant. Internkontroll handler om systemer, rutiner og dokumentasjon — ikke utstyrsfarge."},{"option_text":"Ingenting","reason":"Internkontroll sier definitivt noe — den sier nøyaktig hvordan bedriften etterlever kravene i FEL og annet regelverk."}],"rule":"Hvis noen spør om internkontroll vs. FEL: FEL = hva som kreves. Internkontroll = hvordan bedriften gjør det i praksis.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Hvordan bedriften gjør det i praksis', true, 1),
    (q_id, 'B', 'Kun pris', false, 2),
    (q_id, 'C', 'Kun farge på verktøy', false, 3),
    (q_id, 'D', 'Ingenting', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'internkontroll-hms';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/internkontroll-hms';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'HMS står for:',
    'Riktig svar: Helse, miljø og sikkerhet

Hvorfor riktig svar er riktig
HMS er en etablert norsk og internasjonal forkortelse for Helse, Miljø og Sikkerhet. Det er det overordnede rammeverket for arbeidsmiljøarbeid. I elektrobransjen er sikkerhetsdelen særlig viktig på grunn av fare for strøm, fall og brann. HMS-arbeid er lovpålagt etter arbeidsmiljøloven og internkontrollforskriften.

Hva konseptet betyr
HMS dekker tre dimensjoner: Helse (fysisk og psykisk arbeidsmiljø), Miljø (ytre miljøpåvirkning som avfall og utslipp) og Sikkerhet (forebygging av ulykker og skader). Elvirksomheter har et spesielt ansvar for sikkerhetsdelen fordi elektroarbeid innebærer potensielt livsfarlige risikoer.

Praktisk eksempel fra elektrikerfaget
I en elvirksomhet inkluderer HMS-arbeid vernerunder på anlegg, risikovurdering ved tavlearbeid, håndtering av kabelavfall etter forskrifter, og oppfølging av montører som arbeider i trange og ergonomisk belastende stillinger. Montøren melder avvik i HMS-systemet etter enhver nestenulykke.

⚠️ Typisk eksamensfelle
Fabrikkerte forkortelser som «Høy spenning og motstand» eller «Hurtig montasje standard» lager distraktorer som høres faglig relevante. HMS er en fast og etablert forkortelse — ikke noe man gjetter seg til.

Hvorfor de andre svarene er feil
• Høy spenning og motstand — «Høy spenning og motstand» er fabrikkert for å lure. Det finnes ingen slik forkortelse i norsk elektrobransje eller HMS-regelverk.
• Hurtig montasje standard — «Hurtig montasje standard» finnes ikke som begrep. HMS er Helse, Miljø og Sikkerhet — en fast norsk og internasjonal definisjon.
• Hovedsikring og måler — «Hovedsikring og måler» er elektrotekniske komponenter — ikke relatert til HMS som arbeidsmiljøbegrep.

Huskeregel
Hvis du ser HMS: det betyr alltid Helse, Miljø og Sikkerhet. Lær denne som et fast faktum — den er ikke til diskusjon.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Helse, miljø og sikkerhet","why_correct":"HMS er en etablert norsk og internasjonal forkortelse for Helse, Miljø og Sikkerhet. Det er det overordnede rammeverket for arbeidsmiljøarbeid. I elektrobransjen er sikkerhetsdelen særlig viktig på grunn av fare for strøm, fall og brann. HMS-arbeid er lovpålagt etter arbeidsmiljøloven og internkontrollforskriften.","concept":"HMS dekker tre dimensjoner: Helse (fysisk og psykisk arbeidsmiljø), Miljø (ytre miljøpåvirkning som avfall og utslipp) og Sikkerhet (forebygging av ulykker og skader). Elvirksomheter har et spesielt ansvar for sikkerhetsdelen fordi elektroarbeid innebærer potensielt livsfarlige risikoer.","practical":"I en elvirksomhet inkluderer HMS-arbeid vernerunder på anlegg, risikovurdering ved tavlearbeid, håndtering av kabelavfall etter forskrifter, og oppfølging av montører som arbeider i trange og ergonomisk belastende stillinger. Montøren melder avvik i HMS-systemet etter enhver nestenulykke.","exam_trap":"⚠️ **Typisk eksamensfelle:** Fabrikkerte forkortelser som «Høy spenning og motstand» eller «Hurtig montasje standard» lager distraktorer som høres faglig relevante. HMS er en fast og etablert forkortelse — ikke noe man gjetter seg til.","wrong_options":[{"option_text":"Høy spenning og motstand","reason":"«Høy spenning og motstand» er fabrikkert for å lure. Det finnes ingen slik forkortelse i norsk elektrobransje eller HMS-regelverk."},{"option_text":"Hurtig montasje standard","reason":"«Hurtig montasje standard» finnes ikke som begrep. HMS er Helse, Miljø og Sikkerhet — en fast norsk og internasjonal definisjon."},{"option_text":"Hovedsikring og måler","reason":"«Hovedsikring og måler» er elektrotekniske komponenter — ikke relatert til HMS som arbeidsmiljøbegrep."}],"rule":"Hvis du ser HMS: det betyr alltid Helse, Miljø og Sikkerhet. Lær denne som et fast faktum — den er ikke til diskusjon.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Helse, miljø og sikkerhet', true, 1),
    (q_id, 'B', 'Høy spenning og motstand', false, 2),
    (q_id, 'C', 'Hurtig montasje standard', false, 3),
    (q_id, 'D', 'Hovedsikring og måler', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'internkontroll-hms';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/internkontroll-hms';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Dokumentasjon av arbeidsoppdrag er viktig fordi:',
    'Riktig svar: Det viser at rutiner er fulgt

Hvorfor riktig svar er riktig
Dokumentasjon av arbeidsoppdrag er bevis på at rutiner er fulgt og at anlegget er utført faglig. Dette er viktig ved tilsyn, reklamasjon og ved eventuelle tvister. Uten dokumentasjon er det umulig å bevise i ettertid at kravene i FEL og internkontroll ble overholdt.

Hva konseptet betyr
Dokumentasjon kan inkludere risikovurderingsskjema, måleprotokoll, samsvarserklæring og arbeidsordre. Det er en del av K01-kravene til internkontroll og K20-kravene til verifikasjon. Juridisk sett er dokumentasjon bedriftens forsvar og kundens garanti for faglig utførelse.

Praktisk eksempel fra elektrikerfaget
Etter installasjon av ny kurs på kjøkken dokumenterer montøren koblingsskjema, isolasjons- og kontinuitetsmåling, og utsteder samsvarserklæring. Kunden får kopi. Tre år senere oppstår en skade i anlegget — dokumentasjonen viser at alt ble utført korrekt, og bedriften er beskyttet mot urettmessig reklamasjon.

⚠️ Typisk eksamensfelle
«Erstatter behov for opplæring» høres plausibelt ut fordi begge er HMS-krav. Men dokumentasjon og opplæring er separate krav — god dokumentasjon erstatter ikke kompetansen man trenger for å utføre arbeidet sikkert.

Hvorfor de andre svarene er feil
• Det erstatter behov for opplæring — Dokumentasjon og opplæring er komplementære — ikke alternativer. Dokumentasjon viser etterlevelse; opplæring gir kompetansen til å utføre arbeidet.
• Det gjør FEL-krav overflødige — FEL-krav gjelder uansett. Dokumentasjon er bevis på at kravene er oppfylt — ikke et argument for å fjerne dem.
• Det kun er et salgsargument — Dokumentasjon er langt mer enn et salgsargument. Det er juridisk bevis, internkontrolldokumentasjon og grunnlag for samsvarserklæring.

Huskeregel
Hvis du fullfører et installasjonsoppdrag: dokumenter alltid. Uten dokumentasjon kan du ikke bevise at rutiner ble fulgt.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Det viser at rutiner er fulgt","why_correct":"Dokumentasjon av arbeidsoppdrag er bevis på at rutiner er fulgt og at anlegget er utført faglig. Dette er viktig ved tilsyn, reklamasjon og ved eventuelle tvister. Uten dokumentasjon er det umulig å bevise i ettertid at kravene i FEL og internkontroll ble overholdt.","concept":"Dokumentasjon kan inkludere risikovurderingsskjema, måleprotokoll, samsvarserklæring og arbeidsordre. Det er en del av K01-kravene til internkontroll og K20-kravene til verifikasjon. Juridisk sett er dokumentasjon bedriftens forsvar og kundens garanti for faglig utførelse.","practical":"Etter installasjon av ny kurs på kjøkken dokumenterer montøren koblingsskjema, isolasjons- og kontinuitetsmåling, og utsteder samsvarserklæring. Kunden får kopi. Tre år senere oppstår en skade i anlegget — dokumentasjonen viser at alt ble utført korrekt, og bedriften er beskyttet mot urettmessig reklamasjon.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Erstatter behov for opplæring» høres plausibelt ut fordi begge er HMS-krav. Men dokumentasjon og opplæring er separate krav — god dokumentasjon erstatter ikke kompetansen man trenger for å utføre arbeidet sikkert.","wrong_options":[{"option_text":"Det erstatter behov for opplæring","reason":"Dokumentasjon og opplæring er komplementære — ikke alternativer. Dokumentasjon viser etterlevelse; opplæring gir kompetansen til å utføre arbeidet."},{"option_text":"Det gjør FEL-krav overflødige","reason":"FEL-krav gjelder uansett. Dokumentasjon er bevis på at kravene er oppfylt — ikke et argument for å fjerne dem."},{"option_text":"Det kun er et salgsargument","reason":"Dokumentasjon er langt mer enn et salgsargument. Det er juridisk bevis, internkontrolldokumentasjon og grunnlag for samsvarserklæring."}],"rule":"Hvis du fullfører et installasjonsoppdrag: dokumenter alltid. Uten dokumentasjon kan du ikke bevise at rutiner ble fulgt.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Det viser at rutiner er fulgt', true, 1),
    (q_id, 'B', 'Det erstatter behov for opplæring', false, 2),
    (q_id, 'C', 'Det gjør FEL-krav overflødige', false, 3),
    (q_id, 'D', 'Det kun er et salgsargument', false, 4);

  -- sikkerhet/verneutstyr
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'PPE står for:',
    'Riktig svar: Personlig verneutstyr

Hvorfor riktig svar er riktig
PPE er en etablert internasjonal forkortelse for Personal Protective Equipment — på norsk personlig verneutstyr. Det er utstyr som beskytter den enkelte arbeidstaker mot identifiserte farer: hansker mot kutt, hjelm mot fall, vernebriller mot lysbue. PPE er siste forsvarslinje etter tekniske og organisatoriske tiltak.

Hva konseptet betyr
Personlig verneutstyr velges på grunnlag av risikovurdering. Det skal dekke den spesifikke risikoen — mekanisk, termisk, elektrisk eller kjemisk. PPE erstatter ikke spenningsløst arbeid eller andre sikkerhetstiltak, men supplerer dem. Defekt PPE skal kasseres og erstattes umiddelbart.

Praktisk eksempel fra elektrikerfaget
Ved arbeid i tavlerom bruker montøren vernebriller mot lysbue, vernesko merket S3, og arbeidsklær mot eventuelle lysbue-eksponeringer. Ved kabelarbeid brukes hansker mot kutt fra kabelplugg og kappe. Alt inspiseres for skade og gyldighet før bruk.

⚠️ Typisk eksamensfelle
De fabrikkerte alternativene «Potensiell parallell effekt» og «Primær parallell enhet» ligner på fagterminologi. PPE er en fast og kjent forkortelse — lær den som faktum, ikke noe du gjetter basert på lydlikhet.

Hvorfor de andre svarene er feil
• Potensiell parallell effekt — «Potensiell parallell effekt» er fabrikkert for å line opp bokstavene P-P-E. Det er ikke et reelt begrep i elektrofaget.
• Primær parallell enhet — «Primær parallell enhet» finnes ikke. PPE er personlig verneutstyr — knytt forkortelsen til verneutstyr, ikke elektriske kretskonsepter.
• Permanent pen jording — «Permanent pen jording» er også fabrikkert. PE (Protective Earth) er jordingsbegrepet — ikke PPE.

Huskeregel
Hvis du ser PPE: personlig verneutstyr, alltid. Lær dette som fast kunnskap — P-P-E = Personal Protective Equipment.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Personlig verneutstyr","why_correct":"PPE er en etablert internasjonal forkortelse for Personal Protective Equipment — på norsk personlig verneutstyr. Det er utstyr som beskytter den enkelte arbeidstaker mot identifiserte farer: hansker mot kutt, hjelm mot fall, vernebriller mot lysbue. PPE er siste forsvarslinje etter tekniske og organisatoriske tiltak.","concept":"Personlig verneutstyr velges på grunnlag av risikovurdering. Det skal dekke den spesifikke risikoen — mekanisk, termisk, elektrisk eller kjemisk. PPE erstatter ikke spenningsløst arbeid eller andre sikkerhetstiltak, men supplerer dem. Defekt PPE skal kasseres og erstattes umiddelbart.","practical":"Ved arbeid i tavlerom bruker montøren vernebriller mot lysbue, vernesko merket S3, og arbeidsklær mot eventuelle lysbue-eksponeringer. Ved kabelarbeid brukes hansker mot kutt fra kabelplugg og kappe. Alt inspiseres for skade og gyldighet før bruk.","exam_trap":"⚠️ **Typisk eksamensfelle:** De fabrikkerte alternativene «Potensiell parallell effekt» og «Primær parallell enhet» ligner på fagterminologi. PPE er en fast og kjent forkortelse — lær den som faktum, ikke noe du gjetter basert på lydlikhet.","wrong_options":[{"option_text":"Potensiell parallell effekt","reason":"«Potensiell parallell effekt» er fabrikkert for å line opp bokstavene P-P-E. Det er ikke et reelt begrep i elektrofaget."},{"option_text":"Primær parallell enhet","reason":"«Primær parallell enhet» finnes ikke. PPE er personlig verneutstyr — knytt forkortelsen til verneutstyr, ikke elektriske kretskonsepter."},{"option_text":"Permanent pen jording","reason":"«Permanent pen jording» er også fabrikkert. PE (Protective Earth) er jordingsbegrepet — ikke PPE."}],"rule":"Hvis du ser PPE: personlig verneutstyr, alltid. Lær dette som fast kunnskap — P-P-E = Personal Protective Equipment.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Personlig verneutstyr', true, 1),
    (q_id, 'B', 'Potensiell parallell effekt', false, 2),
    (q_id, 'C', 'Primær parallell enhet', false, 3),
    (q_id, 'D', 'Permanent pen jording', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Vanlige arbeidshansker beskytter:',
    'Riktig svar: Mot kutt — ikke primært mot elektrisk sjokk

Hvorfor riktig svar er riktig
Vanlige arbeidshansker beskytter mot kutt og mekanisk skade — ikke mot elektrisk sjokk. De er ikke testet eller godkjent for spenning. Å stole på vanlige hansker ved spenningssatt arbeid gir falsk trygghet og kan gi dødelig strømgjennomgang. Elektrisk beskyttelse krever spesialhansker med dokumentert spenningsklasse.

Hva konseptet betyr
Hansker har ulike beskyttelsesklasser for ulike risikoer. Mekaniske hansker beskytter mot kutt og slitasje. Elektrisk isolerende hansker er testet og merket etter IEC 60903 og angir spenningsnivå. Vanlige hansker oppfyller ikke kravene til elektrisk isolasjon. Spenningsløst arbeid er alltid første forsvar — hansker er ikke erstatning.

Praktisk eksempel fra elektrikerfaget
Under kabelarbeid i kabelkanal bruker montøren hansker mot kutt fra kabelens metalltape og kappe. Hvis montøren deretter skal berøre ledere i tavlen, er det ikke hanskene som beskytter — det er verifikasjon av spenningsløs tilstand som gjelder. Hansker for kabelarbeid er aldri godkjent som elektrisk beskyttelse.

⚠️ Typisk eksamensfelle
«Mot all høyspenning» velges fordi hansker ser robuste og beskyttende ut. Vanlige hansker gir kun mekanisk beskyttelse — de er ikke testet for elektrisk spenning og gir livsfarlig falsk trygghet ved spenningssatt arbeid.

Hvorfor de andre svarene er feil
• Mot all høyspenning — Vanlige hansker beskytter ikke mot elektrisk sjokk, verken ved lavspenning eller høyspenning. For elektrisk beskyttelse kreves hansker merket etter IEC 60903.
• Mot alt — Hansker beskytter mot kutt og mekanisk skade — ikke «alt». At de beskytter mot elektrisk sjokk er direkte feil og livsfarlig misforståelse.
• Ikke noe — Hansker har et klart og viktig vernformål ved kabelarbeid — men det er mekanisk vern, ikke elektrisk vern.

Huskeregel
Hvis du bruker vanlige hansker: de beskytter mot kutt, ikke strøm. For elektrisk arbeid gjelder spenningsløst — ikke hanskene.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Mot kutt — ikke primært mot elektrisk sjokk","why_correct":"Vanlige arbeidshansker beskytter mot kutt og mekanisk skade — ikke mot elektrisk sjokk. De er ikke testet eller godkjent for spenning. Å stole på vanlige hansker ved spenningssatt arbeid gir falsk trygghet og kan gi dødelig strømgjennomgang. Elektrisk beskyttelse krever spesialhansker med dokumentert spenningsklasse.","concept":"Hansker har ulike beskyttelsesklasser for ulike risikoer. Mekaniske hansker beskytter mot kutt og slitasje. Elektrisk isolerende hansker er testet og merket etter IEC 60903 og angir spenningsnivå. Vanlige hansker oppfyller ikke kravene til elektrisk isolasjon. Spenningsløst arbeid er alltid første forsvar — hansker er ikke erstatning.","practical":"Under kabelarbeid i kabelkanal bruker montøren hansker mot kutt fra kabelens metalltape og kappe. Hvis montøren deretter skal berøre ledere i tavlen, er det ikke hanskene som beskytter — det er verifikasjon av spenningsløs tilstand som gjelder. Hansker for kabelarbeid er aldri godkjent som elektrisk beskyttelse.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Mot all høyspenning» velges fordi hansker ser robuste og beskyttende ut. Vanlige hansker gir kun mekanisk beskyttelse — de er ikke testet for elektrisk spenning og gir livsfarlig falsk trygghet ved spenningssatt arbeid.","wrong_options":[{"option_text":"Mot all høyspenning","reason":"Vanlige hansker beskytter ikke mot elektrisk sjokk, verken ved lavspenning eller høyspenning. For elektrisk beskyttelse kreves hansker merket etter IEC 60903."},{"option_text":"Mot alt","reason":"Hansker beskytter mot kutt og mekanisk skade — ikke «alt». At de beskytter mot elektrisk sjokk er direkte feil og livsfarlig misforståelse."},{"option_text":"Ikke noe","reason":"Hansker har et klart og viktig vernformål ved kabelarbeid — men det er mekanisk vern, ikke elektrisk vern."}],"rule":"Hvis du bruker vanlige hansker: de beskytter mot kutt, ikke strøm. For elektrisk arbeid gjelder spenningsløst — ikke hanskene.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Mot kutt — ikke primært mot elektrisk sjokk', true, 1),
    (q_id, 'B', 'Mot all høyspenning', false, 2),
    (q_id, 'C', 'Mot alt', false, 3),
    (q_id, 'D', 'Ikke noe', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Før bruk av verneutstyr skal du:',
    'Riktig svar: Inspisere tilstand og gyldighet

Hvorfor riktig svar er riktig
Før bruk av verneutstyr skal du alltid inspisere tilstand, merking og gyldighet. Defekt PPE — hull i hansker, sprukket visir, utløpt testdato — gir falsk trygghet som er farligere enn å ikke bruke utstyr. Inspeksjon tar sekunder og kan redde liv.

Hva konseptet betyr
Inspeksjon av verneutstyr inkluderer visuell kontroll for skader, sjekk av CE-merking og spesifikasjonsetiketter, og kontroll av at utstyr ikke er utløpt dersom det har testdatoer (f.eks. isolerte hansker etter IEC 60903). Utstyr som ikke passerer inspeksjon tas ut av bruk og erstattes.

Praktisk eksempel fra elektrikerfaget
Montøren tar frem isolerte hansker fra verktøykassa. Før bruk: hold dem opp mot lys og sjekk for hull, kontroller testdato på etiketten, og kjenn etter at materialet er intakt. Hannske med hull kastes. Nye hansker er billige — ulykken er dyr. Vernebriller sjekkes for riper som svekker sikt og beskyttelse.

⚠️ Typisk eksamensfelle
«Bruke det uten kontroll hvis det ser rent ut» virker tilstrekkelig fordi rent utstyr ser brukbart ut. Renhet er irrelevant for elektrisk isolasjon — et rent hull i hanskens isolasjon er like farlig som et skittent ett.

Hvorfor de andre svarene er feil
• Bruke det uten kontroll hvis det ser rent ut — Å bruke utstyr fordi det ser rent ut er utilstrekkelig. Rent og fungerende er ulike ting — sjekk isolasjon, merking og holdbarhet, ikke bare renhet.
• Dele med kollega uten merking — Dele PPE med kollega uten merking og kontroll betyr at ingen vet hva utstyret har vært utsatt for — ukjent slitasje og risiko.
• Lagre det sammen med skarpe verktøy — Lagring med skarpe verktøy kan lage mikrohull i hanskeisolasjon som ikke sees uten nøye inspeksjon, men som svekker den elektriske beskyttelsen vesentlig.

Huskeregel
Hvis du tar frem verneutstyr: inspiser det alltid — hull, sprekker, utløpt dato. Defekt PPE kastes, ikke brukes.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Inspisere tilstand og gyldighet","why_correct":"Før bruk av verneutstyr skal du alltid inspisere tilstand, merking og gyldighet. Defekt PPE — hull i hansker, sprukket visir, utløpt testdato — gir falsk trygghet som er farligere enn å ikke bruke utstyr. Inspeksjon tar sekunder og kan redde liv.","concept":"Inspeksjon av verneutstyr inkluderer visuell kontroll for skader, sjekk av CE-merking og spesifikasjonsetiketter, og kontroll av at utstyr ikke er utløpt dersom det har testdatoer (f.eks. isolerte hansker etter IEC 60903). Utstyr som ikke passerer inspeksjon tas ut av bruk og erstattes.","practical":"Montøren tar frem isolerte hansker fra verktøykassa. Før bruk: hold dem opp mot lys og sjekk for hull, kontroller testdato på etiketten, og kjenn etter at materialet er intakt. Hannske med hull kastes. Nye hansker er billige — ulykken er dyr. Vernebriller sjekkes for riper som svekker sikt og beskyttelse.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Bruke det uten kontroll hvis det ser rent ut» virker tilstrekkelig fordi rent utstyr ser brukbart ut. Renhet er irrelevant for elektrisk isolasjon — et rent hull i hanskens isolasjon er like farlig som et skittent ett.","wrong_options":[{"option_text":"Bruke det uten kontroll hvis det ser rent ut","reason":"Å bruke utstyr fordi det ser rent ut er utilstrekkelig. Rent og fungerende er ulike ting — sjekk isolasjon, merking og holdbarhet, ikke bare renhet."},{"option_text":"Dele med kollega uten merking","reason":"Dele PPE med kollega uten merking og kontroll betyr at ingen vet hva utstyret har vært utsatt for — ukjent slitasje og risiko."},{"option_text":"Lagre det sammen med skarpe verktøy","reason":"Lagring med skarpe verktøy kan lage mikrohull i hanskeisolasjon som ikke sees uten nøye inspeksjon, men som svekker den elektriske beskyttelsen vesentlig."}],"rule":"Hvis du tar frem verneutstyr: inspiser det alltid — hull, sprekker, utløpt dato. Defekt PPE kastes, ikke brukes.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Inspisere tilstand og gyldighet', true, 1),
    (q_id, 'B', 'Bruke det uten kontroll hvis det ser rent ut', false, 2),
    (q_id, 'C', 'Dele med kollega uten merking', false, 3),
    (q_id, 'D', 'Lagre det sammen med skarpe verktøy', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'verneutstyr';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/verneutstyr';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Vernesko på byggeplass er:',
    'Riktig svar: Grunnleggende PPE

Hvorfor riktig svar er riktig
Vernesko er grunnleggende PPE på alle byggeplasser og er obligatorisk — ikke valgfritt. De beskytter mot fallende gjenstander, stikk gjennom sålen og sklisikring. HMS-regelverket gir ingen unntak for «korte oppdrag», og brudd på kravet er et avvik i internkontrollen.

Hva konseptet betyr
Vernesko er merket etter EN ISO 20345. S3-klassen (vanligst) har forsterket tåhette, punkteringsbestandig såle og sklisikring. Disse egenskapene gir beskyttelse mot de typiske byggeplassfarer: nedfallende redskaper, spikre i gulv og glatt underlag. Joggesko og sneakers oppfyller ikke noen av disse kravene.

Praktisk eksempel fra elektrikerfaget
Montøren ankommer et nybygg for å trekke kabel i etasjedekkene. Byggelederen kontrollerer ved inngangen: riktige vernesko, hjelm og refleksvest. Har montøren bare sneakers, stoppes arbeidet til riktig utstyr er på plass. Regelen gjelder fra første steg inn på byggeplassen — uansett om jobben tar fem minutter.

⚠️ Typisk eksamensfelle
«Valgfritt for korte oppdrag» virker rimelig — en rask jobb på fem minutter, er da vernesko nødvendig? Ja. HMS-kravene har ingen «under X minutter»-unntak. Fallende gjenstand tar like lang tid å forårsake skade uavhengig av oppdragets varighet.

Hvorfor de andre svarene er feil
• Valgfritt for korte oppdrag — Korte oppdrag fritar ikke fra HMS-krav. En fallende drill tar 0,1 sekunder å skade en usikret fot — uavhengig av om du er der fem minutter eller fem timer.
• Kun nødvendig ved høyspenning — Vernesko gjelder all bygge- og anleggsvirksomhet — ikke bare ved høyspenning. Lavspenning og mekanisk fare eksisterer uavhengig av spenningsnivå.
• Erstattet av vanlige joggesko utendørs — Vanlige joggesko mangler tåhette og punkteringsbestandig såle. De er ikke godkjent verneutstyr på byggeplass etter noen HMS-standard.

Huskeregel
Hvis du er på byggeplass: vernesko er obligatorisk fra første steg. Ingen unntak for korte oppdrag.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Grunnleggende PPE","why_correct":"Vernesko er grunnleggende PPE på alle byggeplasser og er obligatorisk — ikke valgfritt. De beskytter mot fallende gjenstander, stikk gjennom sålen og sklisikring. HMS-regelverket gir ingen unntak for «korte oppdrag», og brudd på kravet er et avvik i internkontrollen.","concept":"Vernesko er merket etter EN ISO 20345. S3-klassen (vanligst) har forsterket tåhette, punkteringsbestandig såle og sklisikring. Disse egenskapene gir beskyttelse mot de typiske byggeplassfarer: nedfallende redskaper, spikre i gulv og glatt underlag. Joggesko og sneakers oppfyller ikke noen av disse kravene.","practical":"Montøren ankommer et nybygg for å trekke kabel i etasjedekkene. Byggelederen kontrollerer ved inngangen: riktige vernesko, hjelm og refleksvest. Har montøren bare sneakers, stoppes arbeidet til riktig utstyr er på plass. Regelen gjelder fra første steg inn på byggeplassen — uansett om jobben tar fem minutter.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Valgfritt for korte oppdrag» virker rimelig — en rask jobb på fem minutter, er da vernesko nødvendig? Ja. HMS-kravene har ingen «under X minutter»-unntak. Fallende gjenstand tar like lang tid å forårsake skade uavhengig av oppdragets varighet.","wrong_options":[{"option_text":"Valgfritt for korte oppdrag","reason":"Korte oppdrag fritar ikke fra HMS-krav. En fallende drill tar 0,1 sekunder å skade en usikret fot — uavhengig av om du er der fem minutter eller fem timer."},{"option_text":"Kun nødvendig ved høyspenning","reason":"Vernesko gjelder all bygge- og anleggsvirksomhet — ikke bare ved høyspenning. Lavspenning og mekanisk fare eksisterer uavhengig av spenningsnivå."},{"option_text":"Erstattet av vanlige joggesko utendørs","reason":"Vanlige joggesko mangler tåhette og punkteringsbestandig såle. De er ikke godkjent verneutstyr på byggeplass etter noen HMS-standard."}],"rule":"Hvis du er på byggeplass: vernesko er obligatorisk fra første steg. Ingen unntak for korte oppdrag.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Grunnleggende PPE', true, 1),
    (q_id, 'B', 'Valgfritt for korte oppdrag', false, 2),
    (q_id, 'C', 'Kun nødvendig ved høyspenning', false, 3),
    (q_id, 'D', 'Erstattet av vanlige joggesko utendørs', false, 4);

  -- sikkerhet/forstehjelp-strom
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/forstehjelp-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Første tiltak ved strømgjennomgang er:',
    'Riktig svar: Slå av strømmen / skille offeret fra spenning

Hvorfor riktig svar er riktig
Det første tiltaket ved strømgjennomgang er å fjerne spenningskilden eller skille offeret fra den — uten selv å bli offer. Berøring av et offer som fortsatt er koblet til spenning gjør redderen til offer nummer to. Bruk av isolert gjenstand, avstand, eller å slå av strøm er alternativene.

Hva konseptet betyr
Ved strømgjennomgang holder muskelkramper offeret fast i spenningskilden. Redderen kan ikke berøre offeret direkte uten risiko. Prioritet: sikre strøm fra kilden (slå av bryter, utløs vern, trekk støpsel) eller skille med et isolerende objekt. Deretter vurder pust, ring 113, start HLR om nødvendig.

Praktisk eksempel fra elektrikerfaget
En montør får strøm fra et defekt skjøtelederstikk og klarer ikke slippe. Kollegaen slår umiddelbart av stikkontakten i veggen — strøm borte — og deretter vurderes pust og 113 ringes. Hadde kollegaen tatt tak i montørens arm, ville kollegaen fått strøm gjennom seg selv.

⚠️ Typisk eksamensfelle
«Berøre offeret for å vurdere puls» virker som riktig førstehjelp. Det er riktig — etter at strøm er fjernet. Å vurdere puls på et offer som fortsatt er koblet til spenning gir strømgjennomgang til deg. Strøm av alltid først.

Hvorfor de andre svarene er feil
• Gi vann for å «lade ut» kroppen — Å gi vann for å «lade ut» kroppen er en farlig folkemyte. Vann leder strøm og forvandler hjelpen til en ytterligere fare. Fjern strøm fra kilden.
• Berøre offeret for å vurdere puls — Å berøre offer som fortsatt er koblet til spenning vil gi strømgjennomgang til redderen og gjøre situasjonen dobbelt så farlig. Aldri berør før strøm er av.
• Flytte offeret umiddelbart uten å sikre strøm — Å flytte offer uten å sikre strøm betyr at spenningskilden fortsatt er aktiv. Offer kan fortsatt ha spenning i kroppen, og berøring er farlig.

Huskeregel
Hvis noen får strøm: slå av strøm først — berør aldri offer direkte før strøm er sikret borte.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Slå av strømmen / skille offeret fra spenning","why_correct":"Det første tiltaket ved strømgjennomgang er å fjerne spenningskilden eller skille offeret fra den — uten selv å bli offer. Berøring av et offer som fortsatt er koblet til spenning gjør redderen til offer nummer to. Bruk av isolert gjenstand, avstand, eller å slå av strøm er alternativene.","concept":"Ved strømgjennomgang holder muskelkramper offeret fast i spenningskilden. Redderen kan ikke berøre offeret direkte uten risiko. Prioritet: sikre strøm fra kilden (slå av bryter, utløs vern, trekk støpsel) eller skille med et isolerende objekt. Deretter vurder pust, ring 113, start HLR om nødvendig.","practical":"En montør får strøm fra et defekt skjøtelederstikk og klarer ikke slippe. Kollegaen slår umiddelbart av stikkontakten i veggen — strøm borte — og deretter vurderes pust og 113 ringes. Hadde kollegaen tatt tak i montørens arm, ville kollegaen fått strøm gjennom seg selv.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Berøre offeret for å vurdere puls» virker som riktig førstehjelp. Det er riktig — etter at strøm er fjernet. Å vurdere puls på et offer som fortsatt er koblet til spenning gir strømgjennomgang til deg. Strøm av alltid først.","wrong_options":[{"option_text":"Gi vann for å «lade ut» kroppen","reason":"Å gi vann for å «lade ut» kroppen er en farlig folkemyte. Vann leder strøm og forvandler hjelpen til en ytterligere fare. Fjern strøm fra kilden."},{"option_text":"Berøre offeret for å vurdere puls","reason":"Å berøre offer som fortsatt er koblet til spenning vil gi strømgjennomgang til redderen og gjøre situasjonen dobbelt så farlig. Aldri berør før strøm er av."},{"option_text":"Flytte offeret umiddelbart uten å sikre strøm","reason":"Å flytte offer uten å sikre strøm betyr at spenningskilden fortsatt er aktiv. Offer kan fortsatt ha spenning i kroppen, og berøring er farlig."}],"rule":"Hvis noen får strøm: slå av strøm først — berør aldri offer direkte før strøm er sikret borte.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Slå av strømmen / skille offeret fra spenning', true, 1),
    (q_id, 'B', 'Gi vann for å «lade ut» kroppen', false, 2),
    (q_id, 'C', 'Berøre offeret for å vurdere puls', false, 3),
    (q_id, 'D', 'Flytte offeret umiddelbart uten å sikre strøm', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/forstehjelp-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ved strømgjennomgang skal du ringe:',
    'Riktig svar: 113

Hvorfor riktig svar er riktig
113 er det norske nødnummeret for medisinsk akutthjelp. Ved strømgjennomgang er det dette nummeret som brukes — ikke 110 (brann) og ikke politiet. Å ringe feil nummer forsinker livreddende hjelp. Nummeret må sitte automatisk.

Hva konseptet betyr
Norske nødnumre: 113 medisinsk nød, 110 brannvesen, 112 politi (og europeisk nød). Ved strømgjennomgang er medisinsk nød alltid prioritet. Ring 113 umiddelbart etter at strøm er sikret borte og offer er fri fra spenning. Gi adresse, beskriv hendelsen, og følg instruksjoner fra AMK.

Praktisk eksempel fra elektrikerfaget
Etter at kollegaen er skilt fra spenningskilden sjekker montøren pust. Ingen normal pust — ring 113, oppgi adresse og beskriv strømgjennomgang, start HLR etter instruksjoner fra AMK. Hold linjen åpen. AMK kan guide HLR i sanntid.

⚠️ Typisk eksamensfelle
110 velges fordi det er et kjent nødnummer man husker fra brannøvelser. 110 er brannvesenet — ikke medisinsk nød. Strømgjennomgang krever medisinsk respons, og da er 113 det eneste riktige.

Hvorfor de andre svarene er feil
• 110 — 110 er brannvesenet. I nødsituasjoner med strømgjennomgang og potensielt hjertestans trenger du medisinsk personell — ring 113.
• 1881 — 1881 er opplysningen/telefoni-katalogen — ikke et nødnummer i det hele tatt. Aldri relevant ved medisinsk nød.
• Ingen — Å ringe ingen er direkte livsfarlig. Strømgjennomgang kan gi hjertestans og skjulte skader som krever medisinsk behandling.

Huskeregel
Hvis noen har fått strøm: 113 er nummeret for medisinsk nød. Husk: 110 = brann, 113 = medisin, 112 = politi.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"113","why_correct":"113 er det norske nødnummeret for medisinsk akutthjelp. Ved strømgjennomgang er det dette nummeret som brukes — ikke 110 (brann) og ikke politiet. Å ringe feil nummer forsinker livreddende hjelp. Nummeret må sitte automatisk.","concept":"Norske nødnumre: 113 medisinsk nød, 110 brannvesen, 112 politi (og europeisk nød). Ved strømgjennomgang er medisinsk nød alltid prioritet. Ring 113 umiddelbart etter at strøm er sikret borte og offer er fri fra spenning. Gi adresse, beskriv hendelsen, og følg instruksjoner fra AMK.","practical":"Etter at kollegaen er skilt fra spenningskilden sjekker montøren pust. Ingen normal pust — ring 113, oppgi adresse og beskriv strømgjennomgang, start HLR etter instruksjoner fra AMK. Hold linjen åpen. AMK kan guide HLR i sanntid.","exam_trap":"⚠️ **Typisk eksamensfelle:** 110 velges fordi det er et kjent nødnummer man husker fra brannøvelser. 110 er brannvesenet — ikke medisinsk nød. Strømgjennomgang krever medisinsk respons, og da er 113 det eneste riktige.","wrong_options":[{"option_text":"110","reason":"110 er brannvesenet. I nødsituasjoner med strømgjennomgang og potensielt hjertestans trenger du medisinsk personell — ring 113."},{"option_text":"1881","reason":"1881 er opplysningen/telefoni-katalogen — ikke et nødnummer i det hele tatt. Aldri relevant ved medisinsk nød."},{"option_text":"Ingen","reason":"Å ringe ingen er direkte livsfarlig. Strømgjennomgang kan gi hjertestans og skjulte skader som krever medisinsk behandling."}],"rule":"Hvis noen har fått strøm: 113 er nummeret for medisinsk nød. Husk: 110 = brann, 113 = medisin, 112 = politi.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '113', true, 1),
    (q_id, 'B', '110', false, 2),
    (q_id, 'C', '1881', false, 3),
    (q_id, 'D', 'Ingen', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/forstehjelp-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Person som har fått strømgjennomgang skal:',
    'Riktig svar: Alltid vurderes av helsepersonell

Hvorfor riktig svar er riktig
Person som har fått strømgjennomgang skal alltid vurderes av helsepersonell — selv om de virker upåvirket og kan gå. Strøm kan gi indre forbrenninger, hjertearytmi og nerveskade som ikke vises umiddelbart. Skader kan opptre timer etter hendelsen.

Hva konseptet betyr
Strøm gjennom kroppen kan forstyrre hjertets elektriske rytme (arytmi), gi forbrenning langs strømbanen, skade nerver og muskler, og føre til nyresvikt i alvorlige tilfeller. Disse skadene er ikke alltid synlige på utsiden. Medisinsk overvåking og EKG er nødvendig for å utelukke hjertepåvirkning.

Praktisk eksempel fra elektrikerfaget
En montør arbeider ved 230 V og berører en spenningssatt leder. Han slipper raskt og virker normal — litt rystet, men kan gå. Kollegaen slår av strøm, ringer 113 og sørger for at offeret kjøres til legevakt. Legen tar EKG og blodprøver. Å sende ham hjem hadde vært livsfarlig.

⚠️ Typisk eksamensfelle
«Kun sendes hjem uten kontroll» velges fordi offeret virker ok. Dette er en klassisk og farlig feil — et upåvirket offer etter strømgjennomgang er ikke nødvendigvis uskadt. Indre skader krever medisinsk vurdering, ikke sunn fornuft.

Hvorfor de andre svarene er feil
• Aldri til lege — «Aldri til lege» er direkte livsfarlig råd. Strømgjennomgang er alltid en medisinsk hendelse som krever faglig vurdering.
• Kun sendes hjem uten kontroll — «Kun sendes hjem» kan koste liv. Arytmi og indre forbrenninger kan opptre timer etter hendelsen — i hjemmet, uten medisinsk overvåking.
• Ignoreres hvis de kan gå — Å ignorere offeret fordi de kan gå er alvorlig omsorgssvikt. Strøm er usynlig — skadene er det også.

Huskeregel
Hvis noen har fått strøm: alltid til helsepersonell for vurdering — uansett om de virker uskadde og kan gå selv.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Alltid vurderes av helsepersonell","why_correct":"Person som har fått strømgjennomgang skal alltid vurderes av helsepersonell — selv om de virker upåvirket og kan gå. Strøm kan gi indre forbrenninger, hjertearytmi og nerveskade som ikke vises umiddelbart. Skader kan opptre timer etter hendelsen.","concept":"Strøm gjennom kroppen kan forstyrre hjertets elektriske rytme (arytmi), gi forbrenning langs strømbanen, skade nerver og muskler, og føre til nyresvikt i alvorlige tilfeller. Disse skadene er ikke alltid synlige på utsiden. Medisinsk overvåking og EKG er nødvendig for å utelukke hjertepåvirkning.","practical":"En montør arbeider ved 230 V og berører en spenningssatt leder. Han slipper raskt og virker normal — litt rystet, men kan gå. Kollegaen slår av strøm, ringer 113 og sørger for at offeret kjøres til legevakt. Legen tar EKG og blodprøver. Å sende ham hjem hadde vært livsfarlig.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kun sendes hjem uten kontroll» velges fordi offeret virker ok. Dette er en klassisk og farlig feil — et upåvirket offer etter strømgjennomgang er ikke nødvendigvis uskadt. Indre skader krever medisinsk vurdering, ikke sunn fornuft.","wrong_options":[{"option_text":"Aldri til lege","reason":"«Aldri til lege» er direkte livsfarlig råd. Strømgjennomgang er alltid en medisinsk hendelse som krever faglig vurdering."},{"option_text":"Kun sendes hjem uten kontroll","reason":"«Kun sendes hjem» kan koste liv. Arytmi og indre forbrenninger kan opptre timer etter hendelsen — i hjemmet, uten medisinsk overvåking."},{"option_text":"Ignoreres hvis de kan gå","reason":"Å ignorere offeret fordi de kan gå er alvorlig omsorgssvikt. Strøm er usynlig — skadene er det også."}],"rule":"Hvis noen har fått strøm: alltid til helsepersonell for vurdering — uansett om de virker uskadde og kan gå selv.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Alltid vurderes av helsepersonell', true, 1),
    (q_id, 'B', 'Aldri til lege', false, 2),
    (q_id, 'C', 'Kun sendes hjem uten kontroll', false, 3),
    (q_id, 'D', 'Ignoreres hvis de kan gå', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'forstehjelp-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: sikkerhet/forstehjelp-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'HLR skal startes når:',
    'Riktig svar: Personen ikke puster normalt

Hvorfor riktig svar er riktig
HLR (hjerte-lungeredning) starter når en person ikke puster normalt. Ved strømgjennomgang kan hjertestans oppstå. Manglende normal pust er tegnet på at hjertet ikke pumper blod effektivt og at HLR er nødvendig for å holde offeret i live til ambulansen kommer.

Hva konseptet betyr
Indikasjonen for HLR er fravær av normal pust etter strømgjennomgang eller annen hendelse. Sjekk: person reagerer ikke, puster ikke normalt (eventuelt snorkelyder). Ring 113, start HLR med 30 kompresjoner etterfulgt av 2 innblåsinger (eller kun kompresjoner). Fortsett til hjelp ankommer eller offeret begynner å puste normalt.

Praktisk eksempel fra elektrikerfaget
Montøren finner kollegaen bevisstløs etter strømgjennomgang. Sjekker respons — ingen. Sjekker pust — ingen normal pust. Ringer 113, starter HLR umiddelbart: 30 hjertekompresjoner, 2 innblåsinger, gjentar. AMK-operatøren holder linjen åpen og gir instruksjoner. Dette er livreddende trening som gjelder i praksis.

⚠️ Typisk eksamensfelle
«Smerter i finger» velges fordi det høres ut som skade etter strøm. Smerter i finger er en skade som krever behandling — men ikke HLR. HLR starter kun ved fravær av normal pust. Forveksling kan gi unødvendig HLR eller — verre — utelatt HLR ved faktisk hjertestans.

Hvorfor de andre svarene er feil
• Personen har smerter i finger — Smerter i finger er lokal skade som behandles som sår eller forbrenning. HLR er ikke indisert ved bevisst person med smerter.
• Personen er trøtt — Trøtthet etter strøm er mulig symptom, men ikke indikasjon for HLR. Fravær av normal pust er kriteriet.
• Personen ber om det uten nød — HLR skal aldri startes på bevisst person uten behov. Indikasjon er bevisstløs person uten normal pust — ikke verbal forespørsel.

Huskeregel
Hvis du finner noen etter strøm: sjekk pust. Ingen normal pust → ring 113 og start HLR umiddelbart.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Personen ikke puster normalt","why_correct":"HLR (hjerte-lungeredning) starter når en person ikke puster normalt. Ved strømgjennomgang kan hjertestans oppstå. Manglende normal pust er tegnet på at hjertet ikke pumper blod effektivt og at HLR er nødvendig for å holde offeret i live til ambulansen kommer.","concept":"Indikasjonen for HLR er fravær av normal pust etter strømgjennomgang eller annen hendelse. Sjekk: person reagerer ikke, puster ikke normalt (eventuelt snorkelyder). Ring 113, start HLR med 30 kompresjoner etterfulgt av 2 innblåsinger (eller kun kompresjoner). Fortsett til hjelp ankommer eller offeret begynner å puste normalt.","practical":"Montøren finner kollegaen bevisstløs etter strømgjennomgang. Sjekker respons — ingen. Sjekker pust — ingen normal pust. Ringer 113, starter HLR umiddelbart: 30 hjertekompresjoner, 2 innblåsinger, gjentar. AMK-operatøren holder linjen åpen og gir instruksjoner. Dette er livreddende trening som gjelder i praksis.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Smerter i finger» velges fordi det høres ut som skade etter strøm. Smerter i finger er en skade som krever behandling — men ikke HLR. HLR starter kun ved fravær av normal pust. Forveksling kan gi unødvendig HLR eller — verre — utelatt HLR ved faktisk hjertestans.","wrong_options":[{"option_text":"Personen har smerter i finger","reason":"Smerter i finger er lokal skade som behandles som sår eller forbrenning. HLR er ikke indisert ved bevisst person med smerter."},{"option_text":"Personen er trøtt","reason":"Trøtthet etter strøm er mulig symptom, men ikke indikasjon for HLR. Fravær av normal pust er kriteriet."},{"option_text":"Personen ber om det uten nød","reason":"HLR skal aldri startes på bevisst person uten behov. Indikasjon er bevisstløs person uten normal pust — ikke verbal forespørsel."}],"rule":"Hvis du finner noen etter strøm: sjekk pust. Ingen normal pust → ring 113 og start HLR umiddelbart.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Personen ikke puster normalt', true, 1),
    (q_id, 'B', 'Personen har smerter i finger', false, 2),
    (q_id, 'C', 'Personen er trøtt', false, 3),
    (q_id, 'D', 'Personen ber om det uten nød', false, 4);

  -- fel-forskrifter/fel-innledning
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-innledning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/fel-innledning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'FEL gjelder for:',
    'Riktig svar: Elektriske lavspenningsanlegg

Hvorfor riktig svar er riktig
FEL (Forskrift om elektriske lavspenningsanlegg) gjelder elektriske lavspenningsanlegg — bolig, næring og generelle installasjoner opp til fastsatt grense (typisk 1000 V AC). Dette er den sentrale forskriften for det meste av det elektrikere installerer daglig. Høyspenning er regulert av egne forskrifter.

Hva konseptet betyr
FEL definerer krav til prosjektering, utførelse, drift og vedlikehold av lavspenningsanlegg. Virkeområdet er bredt: boliger, kontorer, industri, yrkesbygg — alle med lavspenningsinstallasjoner. FEL er hjemmelsgrunnlaget for mye av det NEK 400 spesifiserer praktisk.

Praktisk eksempel fra elektrikerfaget
Ny bolig med fordelingstavle, stikkontakter, belysningskurser, jordfeilbrytere og jordingssystem faller under FEL. Montøren må kjenne FEL fordi den definerer kravene til beskyttelse, dokumentasjon og samsvarserklæring ved ferdigstillelse. Uten FEL-kunnskap vet ikke montøren hva anlegget faktisk må oppfylle.

⚠️ Typisk eksamensfelle
«Kun høyspenningsanlegg over 22 kV» velges fordi «elektriske anlegg» høres teknisk og kraftig ut. FEL handler nettopp om lavspenning — det lavspente anlegget vi installerer i boliger og næringsbygg. Høyspenning har helt egne forskrifter.

Hvorfor de andre svarene er feil
• Kun høyspenningsanlegg over 22 kV — Høyspenning over 22 kV reguleres av egne forskrifter (FEH) — FEL gjelder lavspenning, typisk til 1000 V AC.
• Kun tele- og datanett uten strøm — Tele- og datainstallasjoner uten strømforsyning faller utenfor FELs kjernevirkeområde, selv om noen grensetilfeller kan finnes.
• Kun mobile batterianlegg — Mobile batterianlegg kan falle inn under FEL når de er del av et lavspenningsanlegg — men FEL er ikke avgrenset til dette.

Huskeregel
Hvis du husker FEL: det gjelder lavspenningsanlegg — det meste av det en elektriker installerer i boliger og næringsbygg.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/fel-innledning/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Elektriske lavspenningsanlegg","why_correct":"FEL (Forskrift om elektriske lavspenningsanlegg) gjelder elektriske lavspenningsanlegg — bolig, næring og generelle installasjoner opp til fastsatt grense (typisk 1000 V AC). Dette er den sentrale forskriften for det meste av det elektrikere installerer daglig. Høyspenning er regulert av egne forskrifter.","concept":"FEL definerer krav til prosjektering, utførelse, drift og vedlikehold av lavspenningsanlegg. Virkeområdet er bredt: boliger, kontorer, industri, yrkesbygg — alle med lavspenningsinstallasjoner. FEL er hjemmelsgrunnlaget for mye av det NEK 400 spesifiserer praktisk.","practical":"Ny bolig med fordelingstavle, stikkontakter, belysningskurser, jordfeilbrytere og jordingssystem faller under FEL. Montøren må kjenne FEL fordi den definerer kravene til beskyttelse, dokumentasjon og samsvarserklæring ved ferdigstillelse. Uten FEL-kunnskap vet ikke montøren hva anlegget faktisk må oppfylle.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kun høyspenningsanlegg over 22 kV» velges fordi «elektriske anlegg» høres teknisk og kraftig ut. FEL handler nettopp om lavspenning — det lavspente anlegget vi installerer i boliger og næringsbygg. Høyspenning har helt egne forskrifter.","wrong_options":[{"option_text":"Kun høyspenningsanlegg over 22 kV","reason":"Høyspenning over 22 kV reguleres av egne forskrifter (FEH) — FEL gjelder lavspenning, typisk til 1000 V AC."},{"option_text":"Kun tele- og datanett uten strøm","reason":"Tele- og datainstallasjoner uten strømforsyning faller utenfor FELs kjernevirkeområde, selv om noen grensetilfeller kan finnes."},{"option_text":"Kun mobile batterianlegg","reason":"Mobile batterianlegg kan falle inn under FEL når de er del av et lavspenningsanlegg — men FEL er ikke avgrenset til dette."}],"rule":"Hvis du husker FEL: det gjelder lavspenningsanlegg — det meste av det en elektriker installerer i boliger og næringsbygg.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Elektriske lavspenningsanlegg', true, 1),
    (q_id, 'B', 'Kun høyspenningsanlegg over 22 kV', false, 2),
    (q_id, 'C', 'Kun tele- og datanett uten strøm', false, 3),
    (q_id, 'D', 'Kun mobile batterianlegg', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-innledning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/fel-innledning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Faglig arbeid på elektriske anlegg skal utføres av:',
    'Riktig svar: Registrert elvirksomhet

Hvorfor riktig svar er riktig
Faglig arbeid på elektriske anlegg skal utføres av registrert elvirksomhet med ansvarlig person og nødvendig kompetanse. Ukyndig arbeid — uten registrering og faglig kompetanse — er forbudt for de fleste installasjonsarbeider. Dette er et krav i FEL og Elsikkerhetsloven.

Hva konseptet betyr
Registrert elvirksomhet er en virksomhet godkjent av DSB (Direktoratet for samfunnssikkerhet og beredskap) med ansvarlig søker som har dokumentert faglig kompetanse. Faglig arbeid inkluderer installasjon, endring og vedlikehold. Bruker (boligeier) har kun begrenset rett til egeninnsats.

Praktisk eksempel fra elektrikerfaget
Huseier ønsker ny kurs til garasjen. Han ringer en registrert elvirksomhet som sender en faglig kvalifisert montør. Montøren installerer kursen, måler og dokumenterer, og virksomheten utsteder samsvarserklæring. Huseier kan bytte lyspære selv — men ikke installere ny kurs.

⚠️ Typisk eksamensfelle
«Enhver uten krav» velges fordi begrenset egeninnsats finnes. Det er riktig at boligeier kan gjøre enkle ting — men faglig installasjonsarbeid krever registrert elvirksomhet. Grensen kan virke uklar, men faglig = registrert.

Hvorfor de andre svarene er feil
• Enhver uten krav — Enhver uten krav er ukyndig arbeid og direkte brudd på FEL og Elsikkerhetsloven. Faglig installasjon krever kompetanse og registrering.
• Kun bruker — Bruker (boligeier) har begrenset rett til egeninnsats i egen bolig — men ikke til alle faglige installasjonsoppgaver. Det er ikke «kun bruker» som gjør alt.
• Kun nettselskap — Nettselskapet eier og drifter distribusjonsnettet — ikke installasjonen inne i bygget. Elvirksomheten installerer i bygget.

Huskeregel
Hvis du spørres hvem som kan utføre faglig elektroarbeid: registrert elvirksomhet — ikke enhver, ikke bare bruker.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"fel-forskrifter/fel-innledning/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Registrert elvirksomhet","why_correct":"Faglig arbeid på elektriske anlegg skal utføres av registrert elvirksomhet med ansvarlig person og nødvendig kompetanse. Ukyndig arbeid — uten registrering og faglig kompetanse — er forbudt for de fleste installasjonsarbeider. Dette er et krav i FEL og Elsikkerhetsloven.","concept":"Registrert elvirksomhet er en virksomhet godkjent av DSB (Direktoratet for samfunnssikkerhet og beredskap) med ansvarlig søker som har dokumentert faglig kompetanse. Faglig arbeid inkluderer installasjon, endring og vedlikehold. Bruker (boligeier) har kun begrenset rett til egeninnsats.","practical":"Huseier ønsker ny kurs til garasjen. Han ringer en registrert elvirksomhet som sender en faglig kvalifisert montør. Montøren installerer kursen, måler og dokumenterer, og virksomheten utsteder samsvarserklæring. Huseier kan bytte lyspære selv — men ikke installere ny kurs.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Enhver uten krav» velges fordi begrenset egeninnsats finnes. Det er riktig at boligeier kan gjøre enkle ting — men faglig installasjonsarbeid krever registrert elvirksomhet. Grensen kan virke uklar, men faglig = registrert.","wrong_options":[{"option_text":"Enhver uten krav","reason":"Enhver uten krav er ukyndig arbeid og direkte brudd på FEL og Elsikkerhetsloven. Faglig installasjon krever kompetanse og registrering."},{"option_text":"Kun bruker","reason":"Bruker (boligeier) har begrenset rett til egeninnsats i egen bolig — men ikke til alle faglige installasjonsoppgaver. Det er ikke «kun bruker» som gjør alt."},{"option_text":"Kun nettselskap","reason":"Nettselskapet eier og drifter distribusjonsnettet — ikke installasjonen inne i bygget. Elvirksomheten installerer i bygget."}],"rule":"Hvis du spørres hvem som kan utføre faglig elektroarbeid: registrert elvirksomhet — ikke enhver, ikke bare bruker.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Registrert elvirksomhet', true, 1),
    (q_id, 'B', 'Enhver uten krav', false, 2),
    (q_id, 'C', 'Kun bruker', false, 3),
    (q_id, 'D', 'Kun nettselskap', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-innledning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/fel-innledning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Samsvarserklæring dokumenterer at:',
    'Riktig svar: Anlegg oppfyller krav

Hvorfor riktig svar er riktig
Samsvarserklæring er et juridisk dokument som erklærer at anlegget oppfyller kravene i FEL og NEK 400 ved ferdigstillelse eller ved vesentlig endring. Den er montørens og virksomhetens formelle bekreftelse på faglig utførelse. Uten samsvarserklæring mangler anlegget nødvendig dokumentasjon.

Hva konseptet betyr
Samsvarserklæring utstedes av ansvarlig søker (registrert elvirksomhet) ved ferdigstillelse av nytt anlegg eller ved vesentlig endring av eksisterende. Den bekrefter at alle krav til beskyttelse, dimensjonering, jording og dokumentasjon er oppfylt. Kunden skal motta et eksemplar som del av leveransen.

Praktisk eksempel fra elektrikerfaget
Etter nyinstallasjon av baderomsoppvarming med gulvvarme og ny kurs utsteder elvirksomheten samsvarserklæring. Huseier får kopi. Fem år senere skal boligen selges — eiendomsmegleren spør etter dokumentasjon. Samsvarserklæringen er bevis på at anlegget er faglig installert og lovlig.

⚠️ Typisk eksamensfelle
«Anlegg er gratis» og «anlegg er gammelt» er distraktorer som spiller på at «samsvar» kan høres ut som noe annet. Samsvarserklæring handler utelukkende om kravoppfyllelse — ikke pris, alder eller vedlikehold.

Hvorfor de andre svarene er feil
• Anlegg er gratis — Gratis og samsvar har ingenting med hverandre å gjøre. Samsvarserklæring er en teknisk og juridisk bekreftelse — ikke en prislapp.
• Anlegg er gammelt — Alder er irrelevant for samsvar. En ny installasjon kan mangle samsvarserklæring; en gammel kan ha en. Samsvar gjelder ved ferdigstillelse.
• Anlegg ikke trenger vedlikehold — Samsvarserklæring dokumenterer at kravene var oppfylt da anlegget ble levert — vedlikeholdsbehov i fremtiden er et separat spørsmål.

Huskeregel
Hvis du installerer nytt anlegg eller gjør vesentlige endringer: samsvarserklæring er obligatorisk dokumentasjon til kunden.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"fel-forskrifter/fel-innledning/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Anlegg oppfyller krav","why_correct":"Samsvarserklæring er et juridisk dokument som erklærer at anlegget oppfyller kravene i FEL og NEK 400 ved ferdigstillelse eller ved vesentlig endring. Den er montørens og virksomhetens formelle bekreftelse på faglig utførelse. Uten samsvarserklæring mangler anlegget nødvendig dokumentasjon.","concept":"Samsvarserklæring utstedes av ansvarlig søker (registrert elvirksomhet) ved ferdigstillelse av nytt anlegg eller ved vesentlig endring av eksisterende. Den bekrefter at alle krav til beskyttelse, dimensjonering, jording og dokumentasjon er oppfylt. Kunden skal motta et eksemplar som del av leveransen.","practical":"Etter nyinstallasjon av baderomsoppvarming med gulvvarme og ny kurs utsteder elvirksomheten samsvarserklæring. Huseier får kopi. Fem år senere skal boligen selges — eiendomsmegleren spør etter dokumentasjon. Samsvarserklæringen er bevis på at anlegget er faglig installert og lovlig.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Anlegg er gratis» og «anlegg er gammelt» er distraktorer som spiller på at «samsvar» kan høres ut som noe annet. Samsvarserklæring handler utelukkende om kravoppfyllelse — ikke pris, alder eller vedlikehold.","wrong_options":[{"option_text":"Anlegg er gratis","reason":"Gratis og samsvar har ingenting med hverandre å gjøre. Samsvarserklæring er en teknisk og juridisk bekreftelse — ikke en prislapp."},{"option_text":"Anlegg er gammelt","reason":"Alder er irrelevant for samsvar. En ny installasjon kan mangle samsvarserklæring; en gammel kan ha en. Samsvar gjelder ved ferdigstillelse."},{"option_text":"Anlegg ikke trenger vedlikehold","reason":"Samsvarserklæring dokumenterer at kravene var oppfylt da anlegget ble levert — vedlikeholdsbehov i fremtiden er et separat spørsmål."}],"rule":"Hvis du installerer nytt anlegg eller gjør vesentlige endringer: samsvarserklæring er obligatorisk dokumentasjon til kunden.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K01"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Anlegg oppfyller krav', true, 1),
    (q_id, 'B', 'Anlegg er gratis', false, 2),
    (q_id, 'C', 'Anlegg er gammelt', false, 3),
    (q_id, 'D', 'Anlegg ikke trenger vedlikehold', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fel-innledning';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/fel-innledning';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'NEK 400 er:',
    'Riktig svar: Norm som viser hvordan FEL oppfylles praktisk

Hvorfor riktig svar er riktig
NEK 400 er den norske normen som viser i praksis hvordan FEL-kravene oppfylles — med tabeller for strømføringsevne, dimensjoneringsregler, beskyttelsestiltak og installasjonsmetoder. FEL angir hva som kreves; NEK 400 sier konkret hvordan du gjør det. Uten NEK 400-kunnskap er det vanskelig å vite om en installasjon faktisk oppfyller lovkravene.

Hva konseptet betyr
NEK 400 er Norges nasjonale norm for lavspenningsinstallasjoner, basert på IEC 60364. Den er normativ referanse i FEL og regnes som den tekniske metoden for å oppfylle forskriftskravene. NEK 400 brukes ved prosjektering, utførelse og verifikasjon. Nytt sett utgis jevnlig — siste versjon er den gjeldende.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer en ny kurs til en varmepumpe. NEK 400 gir tabeller for tillatt strømbelastning per kabeltype og installasjonsmetode. Montøren velger 3G4 kabel etter tabellene, og B20-automat som oppfyller koordineringskravet Iz ≥ In ≥ Ib. Dette er NEK 400 i daglig bruk.

⚠️ Typisk eksamensfelle
«Valgfri veiledning uten teknisk status» velges fordi normer høres ut som anbefalinger man kan ignorere. NEK 400 er normativ referanse for FEL-oppfyllelse — å ignorere den betyr i praksis å ikke kjenne til hvordan kravene oppfylles.

Hvorfor de andre svarene er feil
• Erstatning for arbeidsmiljøloven — NEK 400 omhandler elektriske installasjoner — ikke arbeidsmiljøforhold. Arbeidsmiljøloven og internkontrollforskriften er separate regelverk.
• Valgfri veiledning uten teknisk status — NEK 400 er normativ referanse med sterk juridisk forankring i FEL — ikke valgfri brosjyre. Brudd på NEK 400 er i praksis brudd på FEL.
• Norm kun for industrielle motoranlegg — NEK 400 gjelder hele lavspenningsinstallasjoner i alle bygningstyper — bolig, kontor og industri — ikke bare motorer.

Huskeregel
Hvis du spørres om NEK 400: det er normen som viser how du oppfyller FEL-kravene i praksis. FEL = krav, NEK 400 = metode.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/fel-innledning/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Norm som viser hvordan FEL oppfylles praktisk","why_correct":"NEK 400 er den norske normen som viser i praksis hvordan FEL-kravene oppfylles — med tabeller for strømføringsevne, dimensjoneringsregler, beskyttelsestiltak og installasjonsmetoder. FEL angir hva som kreves; NEK 400 sier konkret hvordan du gjør det. Uten NEK 400-kunnskap er det vanskelig å vite om en installasjon faktisk oppfyller lovkravene.","concept":"NEK 400 er Norges nasjonale norm for lavspenningsinstallasjoner, basert på IEC 60364. Den er normativ referanse i FEL og regnes som den tekniske metoden for å oppfylle forskriftskravene. NEK 400 brukes ved prosjektering, utførelse og verifikasjon. Nytt sett utgis jevnlig — siste versjon er den gjeldende.","practical":"Montøren dimensjonerer en ny kurs til en varmepumpe. NEK 400 gir tabeller for tillatt strømbelastning per kabeltype og installasjonsmetode. Montøren velger 3G4 kabel etter tabellene, og B20-automat som oppfyller koordineringskravet Iz ≥ In ≥ Ib. Dette er NEK 400 i daglig bruk.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Valgfri veiledning uten teknisk status» velges fordi normer høres ut som anbefalinger man kan ignorere. NEK 400 er normativ referanse for FEL-oppfyllelse — å ignorere den betyr i praksis å ikke kjenne til hvordan kravene oppfylles.","wrong_options":[{"option_text":"Erstatning for arbeidsmiljøloven","reason":"NEK 400 omhandler elektriske installasjoner — ikke arbeidsmiljøforhold. Arbeidsmiljøloven og internkontrollforskriften er separate regelverk."},{"option_text":"Valgfri veiledning uten teknisk status","reason":"NEK 400 er normativ referanse med sterk juridisk forankring i FEL — ikke valgfri brosjyre. Brudd på NEK 400 er i praksis brudd på FEL."},{"option_text":"Norm kun for industrielle motoranlegg","reason":"NEK 400 gjelder hele lavspenningsinstallasjoner i alle bygningstyper — bolig, kontor og industri — ikke bare motorer."}],"rule":"Hvis du spørres om NEK 400: det er normen som viser how du oppfyller FEL-kravene i praksis. FEL = krav, NEK 400 = metode.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Norm som viser hvordan FEL oppfylles praktisk', true, 1),
    (q_id, 'B', 'Erstatning for arbeidsmiljøloven', false, 2),
    (q_id, 'C', 'Valgfri veiledning uten teknisk status', false, 3),
    (q_id, 'D', 'Norm kun for industrielle motoranlegg', false, 4);

  -- fel-forskrifter/beskyttelse-sjokk
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beskyttelse-sjokk';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/beskyttelse-sjokk';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Grunnleggende beskyttelse mot sjokk inkluderer:',
    'Riktig svar: Isolasjon og kapsling

Hvorfor riktig svar er riktig
Grunnleggende beskyttelse mot elektrisk sjokk skal hindre berøring av spenningssatte deler under normal drift. Dette oppnås gjennom isolasjon av ledere og kapsling av utstyr. Uten disse barrierene kan hvem som helst ved en feiltakelse berøre spenningssatte deler. Isolasjon og kapsling er ikke valg — de er obligatoriske basistiltak.

Hva konseptet betyr
Grunnleggende beskyttelse (tidl. ''direkte berøringsbeskyttelse'') er det første forsvarslagene. Isolasjon på ledere hindrer berøring av kobber under plast. Kapsling på utstyr hindrer innsetting av fingre eller gjenstander. Feilbeskyttelse (f.eks. RCD, automatisk utkobling) er det andre laget og griper inn ved isolasjonssvikt.

Praktisk eksempel fra elektrikerfaget
Stikkontakten du setter inn plassen i veggen har isolerte ledere bak plastfronten — det er grunnleggende beskyttelse. Når isolasjon svikter (fukt, alder, mekanisk skade) og du berører metallkapslingen, er det 30 mA jordfeilvernet som griper inn — det er feilbeskyttelse. Begge lag er nødvendige.

⚠️ Typisk eksamensfelle
«Kun merking» velges fordi merking er tydelig og viktig som informasjon. Advarselsmerking hindrer ikke fysisk berøring. Grunnleggende beskyttelse er fysiske barrierer — isolasjon og kapsling — ikke informasjonsskilt.

Hvorfor de andre svarene er feil
• Kun maling — Maling alene er ikke godkjent isolasjonstiltak. Isolasjon krever testet og klassifisert materiale — ikke overflatebehandling.
• Kun merking — Merking informerer brukere om fare, men hindrer ikke at en person berører spenningssatte deler. Merking er supplement — ikke beskyttelse.
• Ingen tiltak — Ingen tiltak er direkte brudd på FEL og NEK 400. Grunnleggende beskyttelse er obligatorisk for alt elektrisk utstyr.

Huskeregel
Hvis du tenker på grunnleggende sjokk-beskyttelse: isolasjon av ledere + kapsling av utstyr. Det er de fysiske barrierene — ikke skilting.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Isolasjon og kapsling","why_correct":"Grunnleggende beskyttelse mot elektrisk sjokk skal hindre berøring av spenningssatte deler under normal drift. Dette oppnås gjennom isolasjon av ledere og kapsling av utstyr. Uten disse barrierene kan hvem som helst ved en feiltakelse berøre spenningssatte deler. Isolasjon og kapsling er ikke valg — de er obligatoriske basistiltak.","concept":"Grunnleggende beskyttelse (tidl. ''direkte berøringsbeskyttelse'') er det første forsvarslagene. Isolasjon på ledere hindrer berøring av kobber under plast. Kapsling på utstyr hindrer innsetting av fingre eller gjenstander. Feilbeskyttelse (f.eks. RCD, automatisk utkobling) er det andre laget og griper inn ved isolasjonssvikt.","practical":"Stikkontakten du setter inn plassen i veggen har isolerte ledere bak plastfronten — det er grunnleggende beskyttelse. Når isolasjon svikter (fukt, alder, mekanisk skade) og du berører metallkapslingen, er det 30 mA jordfeilvernet som griper inn — det er feilbeskyttelse. Begge lag er nødvendige.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kun merking» velges fordi merking er tydelig og viktig som informasjon. Advarselsmerking hindrer ikke fysisk berøring. Grunnleggende beskyttelse er fysiske barrierer — isolasjon og kapsling — ikke informasjonsskilt.","wrong_options":[{"option_text":"Kun maling","reason":"Maling alene er ikke godkjent isolasjonstiltak. Isolasjon krever testet og klassifisert materiale — ikke overflatebehandling."},{"option_text":"Kun merking","reason":"Merking informerer brukere om fare, men hindrer ikke at en person berører spenningssatte deler. Merking er supplement — ikke beskyttelse."},{"option_text":"Ingen tiltak","reason":"Ingen tiltak er direkte brudd på FEL og NEK 400. Grunnleggende beskyttelse er obligatorisk for alt elektrisk utstyr."}],"rule":"Hvis du tenker på grunnleggende sjokk-beskyttelse: isolasjon av ledere + kapsling av utstyr. Det er de fysiske barrierene — ikke skilting.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Isolasjon og kapsling', true, 1),
    (q_id, 'B', 'Kun maling', false, 2),
    (q_id, 'C', 'Kun merking', false, 3),
    (q_id, 'D', 'Ingen tiltak', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beskyttelse-sjokk';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/beskyttelse-sjokk';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Feilbeskyttelse i TN-anlegg omfatter blant annet typisk:',
    'Riktig svar: Automatisk utkobling ved jordfeil

Hvorfor riktig svar er riktig
Feilbeskyttelse i TN-anlegg skal sikre at en farlig situasjon — isolasjonssvikt som gir spenning på berørbare deler — kobles ut automatisk og raskt. Automatisk utkobling via jordfeilvern (RCD) og god PE-forbindelse er det sentrale tiltaket. Uten dette vil en person som berører defekt utstyr ikke beskyttes.

Hva konseptet betyr
I TN-system skal jordfeil utløse automatisk utkobling innen kravtid fastsatt i NEK 400. Jordfeilvern (RCD med 30 mA) er vanligst i bolig. Feilstrøm returnerer via PE og utløser RCD. TN-S gir best separasjon mellom N og PE. Manglende utkobling betyr at spenning forblir på berørbare deler.

Praktisk eksempel fra elektrikerfaget
Vaskemaskinen i kjelleren har slitt kabel — fase berører metallkabinettet. Kunden berører maskinen og blir eksponert for spenning. Dersom 30 mA RCD er installert, kobler den ut på under 40 ms og begrenser strømgjennomgangen. Uten RCD er kunden eksponert til vernet utløser, noe som kan ta mye lenger tid.

⚠️ Typisk eksamensfelle
«Synlig advarselsmerking» velges fordi merking er en kjent HMS-tiltak. Advarselsmerking er ikke feilbeskyttelse — det er informasjon. Feilbeskyttelse er noe som faktisk kobler ut spenningen ved isolasjonssvikt.

Hvorfor de andre svarene er feil
• Kun synlig advarselsmerking — Advarselsmerking informerer, men beskytter ikke. Feilbeskyttelse er aktiv utkobling — ikke passiv informasjon til brukere.
• Kun bruk av 230 V i alle soner — 230 V i alle soner bryter NEK 400-kravene for våtrom. Det er ikke et beskyttelsestiltak — det er et krav om tilpasset spenningsnivå.
• Kun ekstra tykk kabel uten vern — Tykk kabel begrenser spenningsfall, men er ikke feilbeskyttelse. RCD og PE er nødvendige komponenter i feilbeskyttelsessystemet.

Huskeregel
Hvis du tenker på feilbeskyttelse i TN-anlegg: automatisk utkobling via RCD (jordfeilvern) ved jordfeil er kjernen.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Automatisk utkobling ved jordfeil","why_correct":"Feilbeskyttelse i TN-anlegg skal sikre at en farlig situasjon — isolasjonssvikt som gir spenning på berørbare deler — kobles ut automatisk og raskt. Automatisk utkobling via jordfeilvern (RCD) og god PE-forbindelse er det sentrale tiltaket. Uten dette vil en person som berører defekt utstyr ikke beskyttes.","concept":"I TN-system skal jordfeil utløse automatisk utkobling innen kravtid fastsatt i NEK 400. Jordfeilvern (RCD med 30 mA) er vanligst i bolig. Feilstrøm returnerer via PE og utløser RCD. TN-S gir best separasjon mellom N og PE. Manglende utkobling betyr at spenning forblir på berørbare deler.","practical":"Vaskemaskinen i kjelleren har slitt kabel — fase berører metallkabinettet. Kunden berører maskinen og blir eksponert for spenning. Dersom 30 mA RCD er installert, kobler den ut på under 40 ms og begrenser strømgjennomgangen. Uten RCD er kunden eksponert til vernet utløser, noe som kan ta mye lenger tid.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Synlig advarselsmerking» velges fordi merking er en kjent HMS-tiltak. Advarselsmerking er ikke feilbeskyttelse — det er informasjon. Feilbeskyttelse er noe som faktisk kobler ut spenningen ved isolasjonssvikt.","wrong_options":[{"option_text":"Kun synlig advarselsmerking","reason":"Advarselsmerking informerer, men beskytter ikke. Feilbeskyttelse er aktiv utkobling — ikke passiv informasjon til brukere."},{"option_text":"Kun bruk av 230 V i alle soner","reason":"230 V i alle soner bryter NEK 400-kravene for våtrom. Det er ikke et beskyttelsestiltak — det er et krav om tilpasset spenningsnivå."},{"option_text":"Kun ekstra tykk kabel uten vern","reason":"Tykk kabel begrenser spenningsfall, men er ikke feilbeskyttelse. RCD og PE er nødvendige komponenter i feilbeskyttelsessystemet."}],"rule":"Hvis du tenker på feilbeskyttelse i TN-anlegg: automatisk utkobling via RCD (jordfeilvern) ved jordfeil er kjernen.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Automatisk utkobling ved jordfeil', true, 1),
    (q_id, 'B', 'Kun synlig advarselsmerking', false, 2),
    (q_id, 'C', 'Kun bruk av 230 V i alle soner', false, 3),
    (q_id, 'D', 'Kun ekstra tykk kabel uten vern', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beskyttelse-sjokk';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/beskyttelse-sjokk';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'SELV er:',
    'Riktig svar: Sikker ekstra lav spenning

Hvorfor riktig svar er riktig
SELV (Safety Extra Low Voltage — sikker ekstra lav spenning) er et beskyttelsestiltak der spenningen er så lav at direkte berøring ikke medfører farlig sjokk under normale betingelser og ved isolasjonssvikt. Typisk ≤ 50 V AC, og ≤ 12 V AC i sone 0 i våtrom. Strøm fra separat transformator med dobbelt isolasjon.

Hva konseptet betyr
SELV er et av beskyttelsestiltakene i NEK 400 for situasjoner der lavere spenning er nødvendig, for eksempel i våtrom og lekeapparater. SELV-krets har isolert strømsystem (separat fra jordede deler), og spenningen holdes lav nok til at strøm gjennom kroppen ikke er farlig. PELV er en variant med jording av en pol.

Praktisk eksempel fra elektrikerfaget
Downlights i dusjsonen (sone 1) krever SELV 12 V via en separat sikkerhetstransformator. 230 V er forbudt i sone 0 og sone 1 i norske våtrom. Montøren installerer en SELV-krets med transformator plassert utenfor våtsonen, og kun 12 V-ledere går inn i sonen.

⚠️ Typisk eksamensfelle
«Alltid 230 V» velges fordi det er norsk standardspenning og det man er vant til. SELV er nettopp det motsatte — definert av at spenningen er LAVERE enn normalt, og spesielt brukt der 230 V er forbudt som i sone 0 og 1 i våtrom.

Hvorfor de andre svarene er feil
• Alltid 230 V — 230 V er standard nettspenning — det er det SELV beskytter mot i farlige soner. SELV er lav spenning, typisk 12–50 V, ikke nettspennning.
• Samme som PEN — PEN er kombinasjonen av nøytral- og jordleder i inntakssystemet — ikke et beskyttelsestiltak. Forveksling av PEN og SELV er en faktafeil.
• Kun for motor — SELV brukes i mange situasjoner utover motorer: våtrom, leker, porttelefoner, medisinsk utstyr, etc.

Huskeregel
Hvis du ser SELV: sikker ekstra lav spenning — typisk 12–50 V fra separat transformator. Brukes der 230 V er forbudt.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Sikker ekstra lav spenning","why_correct":"SELV (Safety Extra Low Voltage — sikker ekstra lav spenning) er et beskyttelsestiltak der spenningen er så lav at direkte berøring ikke medfører farlig sjokk under normale betingelser og ved isolasjonssvikt. Typisk ≤ 50 V AC, og ≤ 12 V AC i sone 0 i våtrom. Strøm fra separat transformator med dobbelt isolasjon.","concept":"SELV er et av beskyttelsestiltakene i NEK 400 for situasjoner der lavere spenning er nødvendig, for eksempel i våtrom og lekeapparater. SELV-krets har isolert strømsystem (separat fra jordede deler), og spenningen holdes lav nok til at strøm gjennom kroppen ikke er farlig. PELV er en variant med jording av en pol.","practical":"Downlights i dusjsonen (sone 1) krever SELV 12 V via en separat sikkerhetstransformator. 230 V er forbudt i sone 0 og sone 1 i norske våtrom. Montøren installerer en SELV-krets med transformator plassert utenfor våtsonen, og kun 12 V-ledere går inn i sonen.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Alltid 230 V» velges fordi det er norsk standardspenning og det man er vant til. SELV er nettopp det motsatte — definert av at spenningen er LAVERE enn normalt, og spesielt brukt der 230 V er forbudt som i sone 0 og 1 i våtrom.","wrong_options":[{"option_text":"Alltid 230 V","reason":"230 V er standard nettspenning — det er det SELV beskytter mot i farlige soner. SELV er lav spenning, typisk 12–50 V, ikke nettspennning."},{"option_text":"Samme som PEN","reason":"PEN er kombinasjonen av nøytral- og jordleder i inntakssystemet — ikke et beskyttelsestiltak. Forveksling av PEN og SELV er en faktafeil."},{"option_text":"Kun for motor","reason":"SELV brukes i mange situasjoner utover motorer: våtrom, leker, porttelefoner, medisinsk utstyr, etc."}],"rule":"Hvis du ser SELV: sikker ekstra lav spenning — typisk 12–50 V fra separat transformator. Brukes der 230 V er forbudt.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sikker ekstra lav spenning', true, 1),
    (q_id, 'B', 'Alltid 230 V', false, 2),
    (q_id, 'C', 'Samme som PEN', false, 3),
    (q_id, 'D', 'Kun for motor', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'beskyttelse-sjokk';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/beskyttelse-sjokk';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Dobbelt eller forsterket isolasjon er:',
    'Riktig svar: Beskyttelsestiltak

Hvorfor riktig svar er riktig
Dobbelt eller forsterket isolasjon er et etablert og godkjent beskyttelsestiltak i henhold til FEL og NEK 400. Klasse II-utstyr har to isolasjonslag mellom spenningssatte deler og berørbare overflater — slik at svikt i første lag ikke gir farlig spenning utenpå. PE er ikke nødvendig i slike konstruksjoner.

Hva konseptet betyr
Klasse II-utstyr er merket med symbol for to kvadrater (□□). Det har enten to separate isolasjonslag (dobbelt isolasjon) eller ett lag med ekvivalent tykkelse (forsterket isolasjon). Typiske eksempler: håndverktøy, ladekabler, elektrisk hårtørker. Forveksles gjerne med klasse I som krever PE.

Praktisk eksempel fra elektrikerfaget
En sirkelsag merket med to kvadrater er klasse II — den trenger ikke PE-tilkobling. Montøren kan bruke den med forlengelsesledning uten jord. En vinkelslipper uten klasse II-merking trenger PE. Å vite forskjellen er viktig ved valg av forlengelsesledning og kontroll av utstyr på byggeplass.

⚠️ Typisk eksamensfelle
«Forbudt» velges fordi to isolasjonslag virker overdrevet og mistenkelig. Tvert imot — dobbelt isolasjon er et anerkjent og vidt utbredt beskyttelsesdesign som eksplisitt er godkjent i FEL og NEK 400 som alternativ til PE.

Hvorfor de andre svarene er feil
• Kun dekor — Dobbelt isolasjon er et teknisk beskyttelsestiltak med dokumentert effekt — ikke estetisk dekor på utstyr.
• Kun for høyspenning uten regler — Det finnes detaljerte og strenge regler for dobbelt isolasjon i lavspenning. Klasse II er standardisert i IEC 60335 og mange andre normer.
• Forbudt — Dobbelt isolasjon er lovlig, vanlig og anbefalt i mange brukstilfeller. Det er ikke forbudt.

Huskeregel
Hvis du ser to kvadrater (□□) på utstyr: klasse II, dobbelt isolasjon — ingen PE nødvendig. Godkjent beskyttelsestiltak.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Beskyttelsestiltak","why_correct":"Dobbelt eller forsterket isolasjon er et etablert og godkjent beskyttelsestiltak i henhold til FEL og NEK 400. Klasse II-utstyr har to isolasjonslag mellom spenningssatte deler og berørbare overflater — slik at svikt i første lag ikke gir farlig spenning utenpå. PE er ikke nødvendig i slike konstruksjoner.","concept":"Klasse II-utstyr er merket med symbol for to kvadrater (□□). Det har enten to separate isolasjonslag (dobbelt isolasjon) eller ett lag med ekvivalent tykkelse (forsterket isolasjon). Typiske eksempler: håndverktøy, ladekabler, elektrisk hårtørker. Forveksles gjerne med klasse I som krever PE.","practical":"En sirkelsag merket med to kvadrater er klasse II — den trenger ikke PE-tilkobling. Montøren kan bruke den med forlengelsesledning uten jord. En vinkelslipper uten klasse II-merking trenger PE. Å vite forskjellen er viktig ved valg av forlengelsesledning og kontroll av utstyr på byggeplass.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Forbudt» velges fordi to isolasjonslag virker overdrevet og mistenkelig. Tvert imot — dobbelt isolasjon er et anerkjent og vidt utbredt beskyttelsesdesign som eksplisitt er godkjent i FEL og NEK 400 som alternativ til PE.","wrong_options":[{"option_text":"Kun dekor","reason":"Dobbelt isolasjon er et teknisk beskyttelsestiltak med dokumentert effekt — ikke estetisk dekor på utstyr."},{"option_text":"Kun for høyspenning uten regler","reason":"Det finnes detaljerte og strenge regler for dobbelt isolasjon i lavspenning. Klasse II er standardisert i IEC 60335 og mange andre normer."},{"option_text":"Forbudt","reason":"Dobbelt isolasjon er lovlig, vanlig og anbefalt i mange brukstilfeller. Det er ikke forbudt."}],"rule":"Hvis du ser to kvadrater (□□) på utstyr: klasse II, dobbelt isolasjon — ingen PE nødvendig. Godkjent beskyttelsestiltak.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Beskyttelsestiltak', true, 1),
    (q_id, 'B', 'Kun dekor', false, 2),
    (q_id, 'C', 'Kun for høyspenning uten regler', false, 3),
    (q_id, 'D', 'Forbudt', false, 4);

  -- fel-forskrifter/overstrom-beskyttelse
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'overstrom-beskyttelse';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/overstrom-beskyttelse';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Overstrømsvern skal beskytte mot:',
    'Riktig svar: Overlast og kortslutning

Hvorfor riktig svar er riktig
Overstrømsvern (automatsikringer og smeltesikringer) beskytter mot to typer overstrøm: overlast (for høy strøm over tid, som overbelaster kabel termisk) og kortslutning (momentan svært høy strøm ved direkte forbindelse mellom fase og nøytral). Disse er ulike farer med ulike vernmekanismer.

Hva konseptet betyr
Automatbrytere (MCB) har to utløsemekanismer: termisk (bimetallelement) for overlast over tid, og magnetisk (spole) for kortslutning momentant. Smeltesikringer smelter ved overstrøm. RCD (jordfeilvern) er et separat prinsipp som reagerer på differansestrøm — ikke overstrøm. Disse kan kombineres men er ikke det samme.

Praktisk eksempel fra elektrikerfaget
En B16-automat på stuekursen beskytter mot overlast om du kobler for mange varmeovner (f.eks. 20 A over tid), og mot kortslutning om en kabel borer gjennom en vegg (momentan høy strøm). Begge tilfeller løses av overstrømsvernet. En jordfeil uten overstrøm krever et RCD i tillegg.

⚠️ Typisk eksamensfelle
«Kun jordfeil uten overstrøm» velges fordi jordfeilbeskyttelse er et nærliggende tema. Overstrømsvern og jordfeilvern er fundamentalt ulike — overstrøm er for mye strøm totalt, jordfeil er lekkasje til jord. Forveksling her er en gjenganger på eksamen.

Hvorfor de andre svarene er feil
• Kun overspenning fra lyn — Overspenning fra lyn beskyttes med dedikerte overspenningsvern (SPD/OV) — ikke overstrømsvern. Overstrøm handler om strømmengde, ikke spenningsnivå.
• Kun jordfeil uten overstrøm — Jordfeil uten overstrøm beskyttes med RCD (jordfeilvern som måler differansestrøm). Overstrømsautomaten alene reagerer ikke på rent jordfeil under nominell strøm.
• Kun spenningsfall i lange kurser — Spenningsfall bestemmer kabeldimensjon men utløser ikke overstrømsvern. Vern reagerer på strøm over nominell — ikke spenningsfall.

Huskeregel
Hvis du tenker overstrømsvern: det beskytter mot overlast (for høy strøm over tid) og kortslutning (momentan ekstremstrøm). Jordfeil er noe annet — det er RCD.

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/overstrom-beskyttelse/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Overlast og kortslutning","why_correct":"Overstrømsvern (automatsikringer og smeltesikringer) beskytter mot to typer overstrøm: overlast (for høy strøm over tid, som overbelaster kabel termisk) og kortslutning (momentan svært høy strøm ved direkte forbindelse mellom fase og nøytral). Disse er ulike farer med ulike vernmekanismer.","concept":"Automatbrytere (MCB) har to utløsemekanismer: termisk (bimetallelement) for overlast over tid, og magnetisk (spole) for kortslutning momentant. Smeltesikringer smelter ved overstrøm. RCD (jordfeilvern) er et separat prinsipp som reagerer på differansestrøm — ikke overstrøm. Disse kan kombineres men er ikke det samme.","practical":"En B16-automat på stuekursen beskytter mot overlast om du kobler for mange varmeovner (f.eks. 20 A over tid), og mot kortslutning om en kabel borer gjennom en vegg (momentan høy strøm). Begge tilfeller løses av overstrømsvernet. En jordfeil uten overstrøm krever et RCD i tillegg.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kun jordfeil uten overstrøm» velges fordi jordfeilbeskyttelse er et nærliggende tema. Overstrømsvern og jordfeilvern er fundamentalt ulike — overstrøm er for mye strøm totalt, jordfeil er lekkasje til jord. Forveksling her er en gjenganger på eksamen.","wrong_options":[{"option_text":"Kun overspenning fra lyn","reason":"Overspenning fra lyn beskyttes med dedikerte overspenningsvern (SPD/OV) — ikke overstrømsvern. Overstrøm handler om strømmengde, ikke spenningsnivå."},{"option_text":"Kun jordfeil uten overstrøm","reason":"Jordfeil uten overstrøm beskyttes med RCD (jordfeilvern som måler differansestrøm). Overstrømsautomaten alene reagerer ikke på rent jordfeil under nominell strøm."},{"option_text":"Kun spenningsfall i lange kurser","reason":"Spenningsfall bestemmer kabeldimensjon men utløser ikke overstrømsvern. Vern reagerer på strøm over nominell — ikke spenningsfall."}],"rule":"Hvis du tenker overstrømsvern: det beskytter mot overlast (for høy strøm over tid) og kortslutning (momentan ekstremstrøm). Jordfeil er noe annet — det er RCD.","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Overlast og kortslutning', true, 1),
    (q_id, 'B', 'Kun overspenning fra lyn', false, 2),
    (q_id, 'C', 'Kun jordfeil uten overstrøm', false, 3),
    (q_id, 'D', 'Kun spenningsfall i lange kurser', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'overstrom-beskyttelse';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/overstrom-beskyttelse';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'B16 på automatsikring betyr typisk:',
    'Riktig svar: Kurve B, 16 A nominell strøm

Hvorfor riktig svar er riktig
B16 på automatsikring betyr to ting: kurve-karakteristikk B og nominell strøm In = 16 A. Bokstaven B angir utløsekurven (B-kurve kobler ut ved 3–5 × In magnetisk), og tallet 16 er grenseverdien i ampere. Feil tolkning her kan gi valg av feil vern til kursen.

Hva konseptet betyr
Automatmerking følger IEC 60898: bokstav angir magnetisk utløsekarakteristikk (B = 3–5 × In, C = 5–10 × In, D = 10–20 × In), og tall angir nominell strøm In i ampere. B-kurve brukes til bolig og generell belastning. C-kurve til motorer med inrush. D-kurve til spesielle laster. In 16 A betyr vernet tåler 16 A kontinuerlig.

Praktisk eksempel fra elektrikerfaget
Montøren skal velge vern til en ny belysningskurs med beregnet belastningsstrøm Ib = 10 A. Kabel 3G1,5 med Iz = 15,5 A. Riktig valg: B10 (Iz ≥ In ≥ Ib: 15,5 ≥ 10 ≥ 10). Velges B16 har In = 16 A som er ≤ Iz, men er overdimensjonert for lasten. Å lese B16 som «16 kW» ville gi feil dimensjonering.

⚠️ Typisk eksamensfelle
«16 kW», «16 V» eller «16 mm kabel alltid» velges fordi tallet 16 er det eneste kjente de fester seg ved. B16 betyr kurve B + 16 A nominell strøm — bokstaven sier karakteristikk, tallet sier ampere. Effekt, spenning og kabel er helt andre størrelser.

Hvorfor de andre svarene er feil
• 16 kW — 16 kW er effekt, ikke automatmerking. Effekten ved 16 A og 230 V er 230 × 16 = 3680 W — men det er ikke det B16 angir.
• 16 V — 16 V er spenning — irrelevant for automatmerking. Automaten velges etter strøm og last, ikke spenning.
• 16 mm kabel alltid — 16 mm² er tverrsnitt for kabel — ikke direkte bestemt av automatverdien alene. Koordinering Iz ≥ In avgjør valget.

Huskeregel
Hvis du leser B16: kurve B + nominell strøm 16 A. Bokstav = kurvekarakteristikk, tall = ampere. Ikke effekt, ikke spenning.

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/overstrom-beskyttelse/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Kurve B, 16 A nominell strøm","why_correct":"B16 på automatsikring betyr to ting: kurve-karakteristikk B og nominell strøm In = 16 A. Bokstaven B angir utløsekurven (B-kurve kobler ut ved 3–5 × In magnetisk), og tallet 16 er grenseverdien i ampere. Feil tolkning her kan gi valg av feil vern til kursen.","concept":"Automatmerking følger IEC 60898: bokstav angir magnetisk utløsekarakteristikk (B = 3–5 × In, C = 5–10 × In, D = 10–20 × In), og tall angir nominell strøm In i ampere. B-kurve brukes til bolig og generell belastning. C-kurve til motorer med inrush. D-kurve til spesielle laster. In 16 A betyr vernet tåler 16 A kontinuerlig.","practical":"Montøren skal velge vern til en ny belysningskurs med beregnet belastningsstrøm Ib = 10 A. Kabel 3G1,5 med Iz = 15,5 A. Riktig valg: B10 (Iz ≥ In ≥ Ib: 15,5 ≥ 10 ≥ 10). Velges B16 har In = 16 A som er ≤ Iz, men er overdimensjonert for lasten. Å lese B16 som «16 kW» ville gi feil dimensjonering.","exam_trap":"⚠️ **Typisk eksamensfelle:** «16 kW», «16 V» eller «16 mm kabel alltid» velges fordi tallet 16 er det eneste kjente de fester seg ved. B16 betyr kurve B + 16 A nominell strøm — bokstaven sier karakteristikk, tallet sier ampere. Effekt, spenning og kabel er helt andre størrelser.","wrong_options":[{"option_text":"16 kW","reason":"16 kW er effekt, ikke automatmerking. Effekten ved 16 A og 230 V er 230 × 16 = 3680 W — men det er ikke det B16 angir."},{"option_text":"16 V","reason":"16 V er spenning — irrelevant for automatmerking. Automaten velges etter strøm og last, ikke spenning."},{"option_text":"16 mm kabel alltid","reason":"16 mm² er tverrsnitt for kabel — ikke direkte bestemt av automatverdien alene. Koordinering Iz ≥ In avgjør valget."}],"rule":"Hvis du leser B16: kurve B + nominell strøm 16 A. Bokstav = kurvekarakteristikk, tall = ampere. Ikke effekt, ikke spenning.","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kurve B, 16 A nominell strøm', true, 1),
    (q_id, 'B', '16 kW', false, 2),
    (q_id, 'C', '16 V', false, 3),
    (q_id, 'D', '16 mm kabel alltid', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'overstrom-beskyttelse';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/overstrom-beskyttelse';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kortslutning gir:',
    'Riktig svar: Svært høy strøm på kort tid

Hvorfor riktig svar er riktig
Kortslutning oppstår når fase og nøytral kobles direkte med nær null motstand — strømmen eksploderer momentant til mange ganger nominell verdi. Dette betyr i praksis at automatsikringen må reagere på millisekunder med den magnetiske utløseren, ellers kan kabelen antenne eller utstyret ødelegges. Å forstå dette skiller kortslutning fra overlast på eksamen.

Hva konseptet betyr
Dette betyr i praksis at kortslutning og overlast er to helt ulike feil. Overlast er for høy strøm over tid — kabelen varmes gradvis opp og termisk utløser reagerer. Kortslutning er momentan og ekstrem — motstanden nærmer seg null, strømmen blir enorm, og magnetisk utløser er eneste løsning. Hvis du forveksler disse to vil du velge feil verntype og responstid.

Praktisk eksempel fra elektrikerfaget
Tenk deg at en montør skrur en løs kabelende i sikringsskapet og fase og nøytral berører hverandre. B16-automaten utløser med et klikk og lysglimt på millisekunder. Etterpå måler montøren med multimeter mellom L og N — lav ohm bekrefter kortslutning. Uten riktig vern ville kobberlederen i kabelen smeltet og brann kunne oppstått.

⚠️ Typisk eksamensfelle
Kandidater velger «lav strøm over lang tid» fordi de husker at overstrømsvern beskytter mot begge deler. Men kortslutning er det motsatte — plutselig og ekstrem strøm, ikke gradvis. Sjekk alltid: kortslutning = momentan og høy, overlast = gradvis og moderat.

Hvorfor de andre svarene er feil
• Ingen strøm — Ingen strøm er fysisk umulig ved kortslutning — nettopp for mye strøm er problemet. Kortslutning gir maksimal strøm begrenset kun av kretsimpedans og vernets bryteevne, ikke null strøm.
• Kun lav strøm over lang tid — Lav strøm over lang tid er definisjonen på overlast, ikke kortslutning. Overlast utløser termisk del av vernet sakte; kortslutning utløser magnetisk del øyeblikkelig og gir en helt annen faresituasjon.
• Kun høy spenning uten strøm — Høy spenning uten strøm er det motsatte av kortslutning. Ved kortslutning er spenningen normal nettverdi, men strømmen er farlig høy fordi impedansen er nær null.

Huskeregel
Hvis du ser kortslutning på eksamen: tenk momentan, ekstrem strøm — ikke gradvis. Overlast er gradvis, kortslutning er momentan.

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/overstrom-beskyttelse/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Svært høy strøm på kort tid","why_correct":"Kortslutning oppstår når fase og nøytral kobles direkte med nær null motstand — strømmen eksploderer momentant til mange ganger nominell verdi. Dette betyr i praksis at automatsikringen må reagere på millisekunder med den magnetiske utløseren, ellers kan kabelen antenne eller utstyret ødelegges. Å forstå dette skiller kortslutning fra overlast på eksamen.","concept":"Dette betyr i praksis at kortslutning og overlast er to helt ulike feil. Overlast er for høy strøm over tid — kabelen varmes gradvis opp og termisk utløser reagerer. Kortslutning er momentan og ekstrem — motstanden nærmer seg null, strømmen blir enorm, og magnetisk utløser er eneste løsning. Hvis du forveksler disse to vil du velge feil verntype og responstid.","practical":"Tenk deg at en montør skrur en løs kabelende i sikringsskapet og fase og nøytral berører hverandre. B16-automaten utløser med et klikk og lysglimt på millisekunder. Etterpå måler montøren med multimeter mellom L og N — lav ohm bekrefter kortslutning. Uten riktig vern ville kobberlederen i kabelen smeltet og brann kunne oppstått.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «lav strøm over lang tid» fordi de husker at overstrømsvern beskytter mot begge deler. Men kortslutning er det motsatte — plutselig og ekstrem strøm, ikke gradvis. Sjekk alltid: kortslutning = momentan og høy, overlast = gradvis og moderat.","wrong_options":[{"option_text":"Ingen strøm","reason":"Ingen strøm er fysisk umulig ved kortslutning — nettopp for mye strøm er problemet. Kortslutning gir maksimal strøm begrenset kun av kretsimpedans og vernets bryteevne, ikke null strøm."},{"option_text":"Kun lav strøm over lang tid","reason":"Lav strøm over lang tid er definisjonen på overlast, ikke kortslutning. Overlast utløser termisk del av vernet sakte; kortslutning utløser magnetisk del øyeblikkelig og gir en helt annen faresituasjon."},{"option_text":"Kun høy spenning uten strøm","reason":"Høy spenning uten strøm er det motsatte av kortslutning. Ved kortslutning er spenningen normal nettverdi, men strømmen er farlig høy fordi impedansen er nær null."}],"rule":"Hvis du ser kortslutning på eksamen: tenk momentan, ekstrem strøm — ikke gradvis. Overlast er gradvis, kortslutning er momentan.","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Svært høy strøm på kort tid', true, 1),
    (q_id, 'B', 'Ingen strøm', false, 2),
    (q_id, 'C', 'Kun lav strøm over lang tid', false, 3),
    (q_id, 'D', 'Kun høy spenning uten strøm', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'overstrom-beskyttelse';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/overstrom-beskyttelse';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Vern skal dimensjoneres i forhold til:',
    'Riktig svar: Kabel og belastning

Hvorfor riktig svar er riktig
Overstrømsvern dimensjoneres alltid etter to tekniske størrelser: kabelens tillatte strøm (Iz) og belastningens strøm (Ib). For stort vern gir for dårlig kabelbeskyttelse — kabelen kan overopphetes uten at vernet løser ut. For lite vern gir unødvendige utløsninger ved normal last. Koordinering mellom vern, kabel og belastning er kjernen i NEK 400 og en klassisk eksamenstema.

Hva konseptet betyr
Dette betyr i praksis at montøren må beregne Ib (belastningsstrøm fra effekt og spenning), velge vern med In som passer, og verifisere at kabelen tåler In (Iz ≥ In ≥ Ib). Vernkarakteristikk B, C eller D velges ut fra lasttype. Hvis du dimensjonerer etter romstørrelse eller kabelens farge, er anlegget verken trygt eller forskriftsmessig.

Praktisk eksempel fra elektrikerfaget
Tenk deg en montør som installerer komfyrkurs: komfyren tar 7200 W på 230 V = 31 A. Montøren velger 4 mm² kabel (Iz ~36 A) og B32 automatsikring. Stuekurs med 2000 W belastning (8,7 A) får 2,5 mm² og B16. Feil vernvalg her kan gi brann eller hyppige utfall.

⚠️ Typisk eksamensfelle
Kandidater ser alternativene «farge» og «romstørrelse» og velger dem fordi de virker spesifikke. Husk: vern dimensjoneres alltid etter elektriske størrelser — strøm og kabelkapasitet — ikke estetikk eller rom.

Hvorfor de andre svarene er feil
• Kun farge — Kabelens isolasjonsfarge følger standard, men har absolutt null påvirkning på vernvalg. Dimensjonering baseres utelukkende på kabelens strømkapasitet Iz og belastningsstrøm Ib — ikke fargevalg.
• Kun merke på verktøy — Merke på verktøy er irrelevant for verndimensjonering. Det handler om Ib, Iz og In — elektriske størrelser beregnet fra belastning og kabeltype, ikke produsentpreferanser.
• Kun romstørrelse — Romstørrelse alene sier ingenting om elektrisk strømbehov. Det er antall og type forbrukere som bestemmer Ib, ikke kvadratmeter — en stor kjeller trenger ikke nødvendigvis stort vern.

Huskeregel
Hvis du dimensjonerer vern: start med Ib (belastning), velg In (vern), kontroller Iz (kabel). Regelen er Iz ≥ In ≥ Ib.

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-forskrifter/overstrom-beskyttelse/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Kabel og belastning","why_correct":"Overstrømsvern dimensjoneres alltid etter to tekniske størrelser: kabelens tillatte strøm (Iz) og belastningens strøm (Ib). For stort vern gir for dårlig kabelbeskyttelse — kabelen kan overopphetes uten at vernet løser ut. For lite vern gir unødvendige utløsninger ved normal last. Koordinering mellom vern, kabel og belastning er kjernen i NEK 400 og en klassisk eksamenstema.","concept":"Dette betyr i praksis at montøren må beregne Ib (belastningsstrøm fra effekt og spenning), velge vern med In som passer, og verifisere at kabelen tåler In (Iz ≥ In ≥ Ib). Vernkarakteristikk B, C eller D velges ut fra lasttype. Hvis du dimensjonerer etter romstørrelse eller kabelens farge, er anlegget verken trygt eller forskriftsmessig.","practical":"Tenk deg en montør som installerer komfyrkurs: komfyren tar 7200 W på 230 V = 31 A. Montøren velger 4 mm² kabel (Iz ~36 A) og B32 automatsikring. Stuekurs med 2000 W belastning (8,7 A) får 2,5 mm² og B16. Feil vernvalg her kan gi brann eller hyppige utfall.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater ser alternativene «farge» og «romstørrelse» og velger dem fordi de virker spesifikke. Husk: vern dimensjoneres alltid etter elektriske størrelser — strøm og kabelkapasitet — ikke estetikk eller rom.","wrong_options":[{"option_text":"Kun farge","reason":"Kabelens isolasjonsfarge følger standard, men har absolutt null påvirkning på vernvalg. Dimensjonering baseres utelukkende på kabelens strømkapasitet Iz og belastningsstrøm Ib — ikke fargevalg."},{"option_text":"Kun merke på verktøy","reason":"Merke på verktøy er irrelevant for verndimensjonering. Det handler om Ib, Iz og In — elektriske størrelser beregnet fra belastning og kabeltype, ikke produsentpreferanser."},{"option_text":"Kun romstørrelse","reason":"Romstørrelse alene sier ingenting om elektrisk strømbehov. Det er antall og type forbrukere som bestemmer Ib, ikke kvadratmeter — en stor kjeller trenger ikke nødvendigvis stort vern."}],"rule":"Hvis du dimensjonerer vern: start med Ib (belastning), velg In (vern), kontroller Iz (kabel). Regelen er Iz ≥ In ≥ Ib.","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kabel og belastning', true, 1),
    (q_id, 'B', 'Kun farge', false, 2),
    (q_id, 'C', 'Kun merke på verktøy', false, 3),
    (q_id, 'D', 'Kun romstørrelse', false, 4);

  -- fel-forskrifter/jordfeil-rcd
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordfeil-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/jordfeil-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'RCD/HI måler:',
    'Riktig svar: Differansestrøm (lekkasje)

Hvorfor riktig svar er riktig
RCD (jordfeilvern) er fundamentalt annerledes enn en automatsikring. Det måler ikke total strøm, men differansen mellom strøm inn og strøm ut på de strømførende lederne. Denne differansen avslører lekkasjestrøm til jord — som kan gå gjennom en person. 30 mA er standard personbeskyttelse fordi det er under den livsfarlige grensen for hjertestans.

Hva konseptet betyr
Dette betyr i praksis at RCD har en ringkjernetransformator som summerer strømmene i L og N. Er de like, er differansen null og alt er greit. Lekker noe til jord via feil isolasjon eller via en person, er differansen plutselig 30 mA eller mer — og vernet utløser på under 40 ms. Overstrømsvern reagerer ikke på denne typen feil.

Praktisk eksempel fra elektrikerfaget
Tenk deg en vaskemaskin med skadet kabel som lekker strøm til metallkabinettet. Noen berører maskinen og strøm går gjennom kroppen til gulvet. 30 mA RCD oppdager differansen og utløser på millisekunder — beskytter personen. Uten RCD ville automatsikringen (som kun reagerer ved mye høyere strøm) ikke utløse i tide.

⚠️ Typisk eksamensfelle
Kandidater forveksler RCD med automatsikring og velger «total strøm». RCD måler differanse mellom inn og ut — ikke total strøm. Temperatur og fuktighet er distraktorer uten relevans for RCD-prinsippet.

Hvorfor de andre svarene er feil
• Kun total strøm uten differanse — Total strøm uten differanse er det automatsikringen overvåker. RCD reagerer spesifikt på lekkasje — differansen mellom strøm inn og ut — ikke det absolutte strømnivået i kretsen.
• Kun temperatur — Temperatur har ingen rolle i RCD-målingen. RCD reagerer utelukkende på elektrisk differansestrøm mellom L og N, ikke på omgivelsestemperatur eller varmeutvikling i utstyret.
• Kun luftfuktighet — Luftfuktighet påvirker ikke selve RCD-funksjonen direkte. Det er differansestrøm — elektrisk lekkasje til jord — som utløser vernet, ikke fuktighetsnivå i luften.

Huskeregel
Hvis noen spør om RCD: differansestrøm (lekkasje) — ikke total strøm. RCD og automat beskytter mot ulike farer.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Differansestrøm (lekkasje)","why_correct":"RCD (jordfeilvern) er fundamentalt annerledes enn en automatsikring. Det måler ikke total strøm, men differansen mellom strøm inn og strøm ut på de strømførende lederne. Denne differansen avslører lekkasjestrøm til jord — som kan gå gjennom en person. 30 mA er standard personbeskyttelse fordi det er under den livsfarlige grensen for hjertestans.","concept":"Dette betyr i praksis at RCD har en ringkjernetransformator som summerer strømmene i L og N. Er de like, er differansen null og alt er greit. Lekker noe til jord via feil isolasjon eller via en person, er differansen plutselig 30 mA eller mer — og vernet utløser på under 40 ms. Overstrømsvern reagerer ikke på denne typen feil.","practical":"Tenk deg en vaskemaskin med skadet kabel som lekker strøm til metallkabinettet. Noen berører maskinen og strøm går gjennom kroppen til gulvet. 30 mA RCD oppdager differansen og utløser på millisekunder — beskytter personen. Uten RCD ville automatsikringen (som kun reagerer ved mye høyere strøm) ikke utløse i tide.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater forveksler RCD med automatsikring og velger «total strøm». RCD måler differanse mellom inn og ut — ikke total strøm. Temperatur og fuktighet er distraktorer uten relevans for RCD-prinsippet.","wrong_options":[{"option_text":"Kun total strøm uten differanse","reason":"Total strøm uten differanse er det automatsikringen overvåker. RCD reagerer spesifikt på lekkasje — differansen mellom strøm inn og ut — ikke det absolutte strømnivået i kretsen."},{"option_text":"Kun temperatur","reason":"Temperatur har ingen rolle i RCD-målingen. RCD reagerer utelukkende på elektrisk differansestrøm mellom L og N, ikke på omgivelsestemperatur eller varmeutvikling i utstyret."},{"option_text":"Kun luftfuktighet","reason":"Luftfuktighet påvirker ikke selve RCD-funksjonen direkte. Det er differansestrøm — elektrisk lekkasje til jord — som utløser vernet, ikke fuktighetsnivå i luften."}],"rule":"Hvis noen spør om RCD: differansestrøm (lekkasje) — ikke total strøm. RCD og automat beskytter mot ulike farer.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Differansestrøm (lekkasje)', true, 1),
    (q_id, 'B', 'Kun total strøm uten differanse', false, 2),
    (q_id, 'C', 'Kun temperatur', false, 3),
    (q_id, 'D', 'Kun luftfuktighet', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordfeil-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/jordfeil-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Typisk personvern i bolig er RCD med:',
    'Riktig svar: 30 mA

Hvorfor riktig svar er riktig
30 mA er standardverdien for personbeskyttelse i norske boliganlegg fordi det er under terskelen for livstruende hjertepåvirkning. Strøm over 30–50 mA som går gjennom brystet kan forårsake hjertestans. RCD-vernet reagerer raskt nok til å begrense eksponeringstiden. 300 mA brukes som brannvern på et overordnet nivå — ikke som personvern på enkelt kurser.

Hva konseptet betyr
Dette betyr i praksis at det er en faktor 1000 forskjell mellom mA (milliampere) og A (ampere). Forveksler du disse på eksamen, er svaret alltid feil. 30 mA personvern utløser ved 30/1000 = 0,03 A lekkasje — en svært lav verdi som stopper sjokk. 300 mA er branngrense for hoved-RCD i store anlegg, ikke enkelt kursvern.

Praktisk eksempel fra elektrikerfaget
Montøren installerer 30 mA RCD på bad og stue i boligen og merker hvert vern i kursfortegnelsen. Kunden informeres om å teste månedlig med testknappen. Hvis montøren ved feil skulle montere 300 mA RCD på personvernskurs, ville ikke vernet beskytte mot strømgjennomgang — farlig feil.

⚠️ Typisk eksamensfelle
Alternativene 300 A og 30 A inneholder tallet 30 og kan virke riktige. Men RCD angis alltid i mA — milliampere — ikke A. 3000 mA = 3 A er alt for høyt for personbeskyttelse, 30 A er en automatsikrings nominelle strøm.

Hvorfor de andre svarene er feil
• 300 A — 300 A er en overstrømsverdi som passer for store industrianlegg — fullstendig feil for RCD personvern. En slik RCD ville aldri utløse ved jordfeil på en person, noe som ville være livsfarlig.
• 30 A — 30 A er nominell strøm for en automatsikring — ikke RCD-følsomhet. Forveksling av enheter (A vs. mA) er en klassisk eksamensfeil som gir svar som er faktor 1000 for høyt.
• 3000 mA — 3000 mA er 3 A — alt for høyt for personbeskyttelse. Standard personvern er 30 mA, en faktor 100 lavere. Et 3000 mA-vern ville ikke reagere i tide ved strøm gjennom en persons kropp.

Huskeregel
Hvis du ser RCD-spørsmål: personvern = 30 mA. Ikke miks mA og A — faktor 1000 forskjell.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"30 mA","why_correct":"30 mA er standardverdien for personbeskyttelse i norske boliganlegg fordi det er under terskelen for livstruende hjertepåvirkning. Strøm over 30–50 mA som går gjennom brystet kan forårsake hjertestans. RCD-vernet reagerer raskt nok til å begrense eksponeringstiden. 300 mA brukes som brannvern på et overordnet nivå — ikke som personvern på enkelt kurser.","concept":"Dette betyr i praksis at det er en faktor 1000 forskjell mellom mA (milliampere) og A (ampere). Forveksler du disse på eksamen, er svaret alltid feil. 30 mA personvern utløser ved 30/1000 = 0,03 A lekkasje — en svært lav verdi som stopper sjokk. 300 mA er branngrense for hoved-RCD i store anlegg, ikke enkelt kursvern.","practical":"Montøren installerer 30 mA RCD på bad og stue i boligen og merker hvert vern i kursfortegnelsen. Kunden informeres om å teste månedlig med testknappen. Hvis montøren ved feil skulle montere 300 mA RCD på personvernskurs, ville ikke vernet beskytte mot strømgjennomgang — farlig feil.","exam_trap":"⚠️ **Typisk eksamensfelle:** Alternativene 300 A og 30 A inneholder tallet 30 og kan virke riktige. Men RCD angis alltid i mA — milliampere — ikke A. 3000 mA = 3 A er alt for høyt for personbeskyttelse, 30 A er en automatsikrings nominelle strøm.","wrong_options":[{"option_text":"300 A","reason":"300 A er en overstrømsverdi som passer for store industrianlegg — fullstendig feil for RCD personvern. En slik RCD ville aldri utløse ved jordfeil på en person, noe som ville være livsfarlig."},{"option_text":"30 A","reason":"30 A er nominell strøm for en automatsikring — ikke RCD-følsomhet. Forveksling av enheter (A vs. mA) er en klassisk eksamensfeil som gir svar som er faktor 1000 for høyt."},{"option_text":"3000 mA","reason":"3000 mA er 3 A — alt for høyt for personbeskyttelse. Standard personvern er 30 mA, en faktor 100 lavere. Et 3000 mA-vern ville ikke reagere i tide ved strøm gjennom en persons kropp."}],"rule":"Hvis du ser RCD-spørsmål: personvern = 30 mA. Ikke miks mA og A — faktor 1000 forskjell.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '30 mA', true, 1),
    (q_id, 'B', '300 A', false, 2),
    (q_id, 'C', '30 A', false, 3),
    (q_id, 'D', '3000 mA', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordfeil-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/jordfeil-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Jordfeil oppstår når strøm:',
    'Riktig svar: Lekker til jord via feil

Hvorfor riktig svar er riktig
Jordfeil oppstår når strøm tar en uønsket vei til jord — typisk via skadet isolasjon, fukt, eller direkte berøring av en spenningssatt del. Dette er ikke planlagt drift, men en feiltilstand. RCD-vernet er designet spesifikt for å oppdage og bryte denne lekkasjestrømmen raskt, slik at personer og utstyr beskyttes.

Hva konseptet betyr
Dette betyr i praksis at jordfeil er en uønsket strømvei fra aktiv leder (L) til jord via noe som ikke skal lede strøm. Normal strøm i nøytral er planlagt returvei — ikke jordfeil. Årsaker til jordfeil: slitt isolasjon, fukt i kabelinnføring, mekanisk skade, eller at noen berører spenningssatt del. Konsekvens uten vern: brann eller elektrisk sjokk.

Praktisk eksempel fra elektrikerfaget
Tenk deg en eldre vaskemaskin med slitt kabel i kjelleren. Fukt trenger inn og strøm lekker via kabelmantel til gulvet. 30 mA RCD oppdager differansestrøm og utløser. Montøren måler isolasjon med megger og finner lav MΩ — bytter kabelen og verifiserer isolasjon før gjeninnkobling.

⚠️ Typisk eksamensfelle
«Kun går i nøytral planlagt» beskrives som jordfeil — men det er normal drift. Jordfeil er uplanlagt lekkasje til jord, ikke planlagt returstrøm i N. Les alternativene nøye og tenk: er dette planlagt eller uønsket?

Hvorfor de andre svarene er feil
• Kun går i nøytral planlagt — Planlagt strøm i nøytral er normal returvei i kretsen — absolutt ikke jordfeil. Jordfeil er uønsket lekkasje utenom planlagt strømbane, der strøm går via feil til jord i stedet for via N tilbake.
• Alltid er null — Strøm er sjelden null under drift. Jordfeil handler om feil strømvei og uønsket lekkasje til jord — ikke om fravær av strøm. Null strøm i kretsen er åpen krets, ikke jordfeil.
• Kun er DC — Jordfeil kan oppstå i både AC- og DC-anlegg. Det er ikke begrenset til likestrøm — AC jordfeil er faktisk vanligst i norske boliganlegg og det RCD-systemet er primært dimensjonert for.

Huskeregel
Jordfeil = uønsket strøm til jord. Planlagt N-strøm er ikke jordfeil. Hvis du ser ''lekker til jord'', tenk RCD.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Lekker til jord via feil","why_correct":"Jordfeil oppstår når strøm tar en uønsket vei til jord — typisk via skadet isolasjon, fukt, eller direkte berøring av en spenningssatt del. Dette er ikke planlagt drift, men en feiltilstand. RCD-vernet er designet spesifikt for å oppdage og bryte denne lekkasjestrømmen raskt, slik at personer og utstyr beskyttes.","concept":"Dette betyr i praksis at jordfeil er en uønsket strømvei fra aktiv leder (L) til jord via noe som ikke skal lede strøm. Normal strøm i nøytral er planlagt returvei — ikke jordfeil. Årsaker til jordfeil: slitt isolasjon, fukt i kabelinnføring, mekanisk skade, eller at noen berører spenningssatt del. Konsekvens uten vern: brann eller elektrisk sjokk.","practical":"Tenk deg en eldre vaskemaskin med slitt kabel i kjelleren. Fukt trenger inn og strøm lekker via kabelmantel til gulvet. 30 mA RCD oppdager differansestrøm og utløser. Montøren måler isolasjon med megger og finner lav MΩ — bytter kabelen og verifiserer isolasjon før gjeninnkobling.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kun går i nøytral planlagt» beskrives som jordfeil — men det er normal drift. Jordfeil er uplanlagt lekkasje til jord, ikke planlagt returstrøm i N. Les alternativene nøye og tenk: er dette planlagt eller uønsket?","wrong_options":[{"option_text":"Kun går i nøytral planlagt","reason":"Planlagt strøm i nøytral er normal returvei i kretsen — absolutt ikke jordfeil. Jordfeil er uønsket lekkasje utenom planlagt strømbane, der strøm går via feil til jord i stedet for via N tilbake."},{"option_text":"Alltid er null","reason":"Strøm er sjelden null under drift. Jordfeil handler om feil strømvei og uønsket lekkasje til jord — ikke om fravær av strøm. Null strøm i kretsen er åpen krets, ikke jordfeil."},{"option_text":"Kun er DC","reason":"Jordfeil kan oppstå i både AC- og DC-anlegg. Det er ikke begrenset til likestrøm — AC jordfeil er faktisk vanligst i norske boliganlegg og det RCD-systemet er primært dimensjonert for."}],"rule":"Jordfeil = uønsket strøm til jord. Planlagt N-strøm er ikke jordfeil. Hvis du ser ''lekker til jord'', tenk RCD.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lekker til jord via feil', true, 1),
    (q_id, 'B', 'Kun går i nøytral planlagt', false, 2),
    (q_id, 'C', 'Alltid er null', false, 3),
    (q_id, 'D', 'Kun er DC', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordfeil-rcd';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/jordfeil-rcd';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'RCD testknapp skal brukes:',
    'Riktig svar: Regelmessig (typisk månedlig av bruker)

Hvorfor riktig svar er riktig
RCD testknapp simulerer differansestrøm internt og kontrollerer at utløsemekanismen faktisk fungerer. NEK 400 og produsentene anbefaler månedlig test av bruker. Dette er viktig fordi RCD kan blokkeres mekanisk over tid og se intakt ut uten å fungere. Regelmessig test er det enkleste sikkerhetstiltaket huseier kan gjøre.

Hva konseptet betyr
Dette betyr i praksis at testknappen ikke er et alternativ til å la elektriker verifisere anlegget — men det er et enkelt og effektivt vedlikeholdstiltak som alle kan gjøre. Vernet kan låse seg i «på»-posisjon uten å detektere feil. Testen tar fem sekunder og bekrefter at mekanisme og elektronikk responderer. Uteblitt utløsning = defekt vern, bytt umiddelbart.

Praktisk eksempel fra elektrikerfaget
Montøren informerer kunden ved overtakelse: «Trykk testknappen på RCD i sikringsskapet en gang i måneden — vernet skal utløse og du reaktiverer det igjen.» Huseier logger dato. Ved utskiftning av bolig informeres ny eier om samme rutine. Et vern som ikke utløser ved test, byttes ut — ingen unntak.

⚠️ Typisk eksamensfelle
Kandidater velger «kun ved installasjon» fordi de tenker at elektriker allerede har testet det. Men RCD kan feile etter installasjon — regelmessig brukertest er separat krav for å oppdage dette over tid.

Hvorfor de andre svarene er feil
• Aldri — Aldri teste er direkte imot anbefaling og sunn fornuft. RCD kan låse seg mekanisk uten synlig skade — uten regelmessig testknapp-bruk vet man ikke om vernet faktisk ville fungert ved en jordfeil.
• Kun ved installasjon uten videre — Test kun ved installasjon er langt fra tilstrekkelig. Løpende bruk over måneder og år kan degradere RCD-mekanismen — periodisk test avdekker dette i tide og forhindrer at en stille defekt oppstår.
• Kun når vernet er defekt — Vente til vernet åpenbart er defekt betyr at man aldri tester preventivt. Da er det stor sjanse for å ikke oppdage feilen før en farlig jordfeilsituasjon faktisk oppstår.

Huskeregel
Hvis du installerer RCD: instruer kunde om månedlig testknapp-test. Uteblitt utløsning = defekt vern — bytt umiddelbart.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Regelmessig (typisk månedlig av bruker)","why_correct":"RCD testknapp simulerer differansestrøm internt og kontrollerer at utløsemekanismen faktisk fungerer. NEK 400 og produsentene anbefaler månedlig test av bruker. Dette er viktig fordi RCD kan blokkeres mekanisk over tid og se intakt ut uten å fungere. Regelmessig test er det enkleste sikkerhetstiltaket huseier kan gjøre.","concept":"Dette betyr i praksis at testknappen ikke er et alternativ til å la elektriker verifisere anlegget — men det er et enkelt og effektivt vedlikeholdstiltak som alle kan gjøre. Vernet kan låse seg i «på»-posisjon uten å detektere feil. Testen tar fem sekunder og bekrefter at mekanisme og elektronikk responderer. Uteblitt utløsning = defekt vern, bytt umiddelbart.","practical":"Montøren informerer kunden ved overtakelse: «Trykk testknappen på RCD i sikringsskapet en gang i måneden — vernet skal utløse og du reaktiverer det igjen.» Huseier logger dato. Ved utskiftning av bolig informeres ny eier om samme rutine. Et vern som ikke utløser ved test, byttes ut — ingen unntak.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «kun ved installasjon» fordi de tenker at elektriker allerede har testet det. Men RCD kan feile etter installasjon — regelmessig brukertest er separat krav for å oppdage dette over tid.","wrong_options":[{"option_text":"Aldri","reason":"Aldri teste er direkte imot anbefaling og sunn fornuft. RCD kan låse seg mekanisk uten synlig skade — uten regelmessig testknapp-bruk vet man ikke om vernet faktisk ville fungert ved en jordfeil."},{"option_text":"Kun ved installasjon uten videre","reason":"Test kun ved installasjon er langt fra tilstrekkelig. Løpende bruk over måneder og år kan degradere RCD-mekanismen — periodisk test avdekker dette i tide og forhindrer at en stille defekt oppstår."},{"option_text":"Kun når vernet er defekt","reason":"Vente til vernet åpenbart er defekt betyr at man aldri tester preventivt. Da er det stor sjanse for å ikke oppdage feilen før en farlig jordfeilsituasjon faktisk oppstår."}],"rule":"Hvis du installerer RCD: instruer kunde om månedlig testknapp-test. Uteblitt utløsning = defekt vern — bytt umiddelbart.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Regelmessig (typisk månedlig av bruker)', true, 1),
    (q_id, 'B', 'Aldri', false, 2),
    (q_id, 'C', 'Kun ved installasjon uten videre', false, 3),
    (q_id, 'D', 'Kun når vernet er defekt', false, 4);

  -- fel-forskrifter/rom-soner-ip
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'rom-soner-ip';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/rom-soner-ip';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'IP-grad angir beskyttelse mot:',
    'Riktig svar: Faste partikler og vann

Hvorfor riktig svar er riktig
IP-grad (Ingress Protection) er en internasjonal kode som beskriver hvor godt en kapsling hindrer at partikler og vann trenger inn. Første siffer angir beskyttelse mot fast stoff (støv, fingre, verktøy), andre siffer angir vannbeskyttelse. Dette er avgjørende for å velge riktig utstyr til riktig rom — feil IP kan gi kortslutning, jordfeil eller brann.

Hva konseptet betyr
Dette betyr i praksis at IP20 er vanlig innendørs i tørre rom (kun beskyttelse mot fingre), IP44 tåler sprut og brukes i våtrom og utendørs, og IPX7 tåler nedsenking. Montøren slår alltid opp i NEK 400-sonetabellen for å finne minimum IP per rom og sone. Pris, spenning og strøm har ingenting med IP-koden å gjøre.

Praktisk eksempel fra elektrikerfaget
Montøren skal installere downlight i bad sone 1. NEK 400 krever minimum IP44. Han velger armatur merket IP44, monterer og dokumenterer. Et armatur merket IP20 ville vært lovstridig og farlig — fukt kunne trenge inn og gi jordfeil eller brann i tak.

⚠️ Typisk eksamensfelle
Kandidater blander IP-grad med elektriske størrelser som spenning, strøm eller pris. IP beskriver utelukkende fysisk inntrengning av partikler og vann — ikke elektriske parametere.

Hvorfor de andre svarene er feil
• Kun pris — IP har absolutt ingenting med pris å gjøre. IP er en teknisk standardkode (IEC 60529) for kapslingstetthet mot støv og vann — ikke et kostnadsmål eller priskategori.
• Kun spenning — Spenning er en elektrisk størrelse målt i volt og angir potensialforskjell. IP angir derimot fysisk beskyttelse mot vanninntrengning og partikler — de to er helt urelaterte begreper.
• Kun strøm — Strøm måles i ampere og er en elektrisk størrelse som beskriver ladningsflyt. IP er en mekanisk og fysisk kapslingsklasse — de to tingene er fundamentalt separate og må ikke blandes.

Huskeregel
Hvis du velger utstyr til våtrom eller utendørs: sjekk alltid IP-grad. Første siffer = støv/partikler, andre siffer = vann.

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Faste partikler og vann","why_correct":"IP-grad (Ingress Protection) er en internasjonal kode som beskriver hvor godt en kapsling hindrer at partikler og vann trenger inn. Første siffer angir beskyttelse mot fast stoff (støv, fingre, verktøy), andre siffer angir vannbeskyttelse. Dette er avgjørende for å velge riktig utstyr til riktig rom — feil IP kan gi kortslutning, jordfeil eller brann.","concept":"Dette betyr i praksis at IP20 er vanlig innendørs i tørre rom (kun beskyttelse mot fingre), IP44 tåler sprut og brukes i våtrom og utendørs, og IPX7 tåler nedsenking. Montøren slår alltid opp i NEK 400-sonetabellen for å finne minimum IP per rom og sone. Pris, spenning og strøm har ingenting med IP-koden å gjøre.","practical":"Montøren skal installere downlight i bad sone 1. NEK 400 krever minimum IP44. Han velger armatur merket IP44, monterer og dokumenterer. Et armatur merket IP20 ville vært lovstridig og farlig — fukt kunne trenge inn og gi jordfeil eller brann i tak.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater blander IP-grad med elektriske størrelser som spenning, strøm eller pris. IP beskriver utelukkende fysisk inntrengning av partikler og vann — ikke elektriske parametere.","wrong_options":[{"option_text":"Kun pris","reason":"IP har absolutt ingenting med pris å gjøre. IP er en teknisk standardkode (IEC 60529) for kapslingstetthet mot støv og vann — ikke et kostnadsmål eller priskategori."},{"option_text":"Kun spenning","reason":"Spenning er en elektrisk størrelse målt i volt og angir potensialforskjell. IP angir derimot fysisk beskyttelse mot vanninntrengning og partikler — de to er helt urelaterte begreper."},{"option_text":"Kun strøm","reason":"Strøm måles i ampere og er en elektrisk størrelse som beskriver ladningsflyt. IP er en mekanisk og fysisk kapslingsklasse — de to tingene er fundamentalt separate og må ikke blandes."}],"rule":"Hvis du velger utstyr til våtrom eller utendørs: sjekk alltid IP-grad. Første siffer = støv/partikler, andre siffer = vann.","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Faste partikler og vann', true, 1),
    (q_id, 'B', 'Kun pris', false, 2),
    (q_id, 'C', 'Kun spenning', false, 3),
    (q_id, 'D', 'Kun strøm', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'rom-soner-ip';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/rom-soner-ip';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I våtrom sone 0 gjelder:',
    'Riktig svar: 230 V er forbudt — kun SELV ≤ 12 V AC

Hvorfor riktig svar er riktig
Våtrom sone 0 er det innerste området — inne i selve dusjkabinen eller badekar. Her er risikoen for direkte vannkontakt maksimal. Derfor er 230 V absolutt forbudt i sone 0. Kun SELV (sikker ekstra lav spenning) med maks 12 V AC er tillatt. Dette er NEK 400 sitt strengeste sonekrav og en klassisk eksamenstema.

Hva konseptet betyr
Dette betyr i praksis at våtrom deles i fire soner: 0 (inne i kar/dusj), 1 (over kar), 2 (60 cm ut fra dusjsone) og utenfor. Kravene er strengest i sone 0 og lempes gradvis utover. 230 V stikkontakter er forbudt i sone 0 og 1. SELV-transformatorer gir 12 V for dusjbelysning eller spesielle armaturer i sone 0.

Praktisk eksempel fra elektrikerfaget
Montøren renoverer et bad. Kunden vil ha belysning inne i dusjkabinen. Montøren forklarer at 230 V er forbudt der — kun 12 V SELV-armatur er lovlig. Transformatoren plasseres utenfor sone 1. Feil installasjon med 230 V i sone 0 er et alvorlig avvik som gir ansvarsansvar og livsfare.

⚠️ Typisk eksamensfelle
Kandidater velger «ingen regler» eller «alle stikk uten krav» fordi de tror at sone 0 er «inne» og dermed «trygt». Faktisk er sone 0 det strengeste — ikke det mest liberale. Husk: jo nærmere vann, jo strengere krav.

Hvorfor de andre svarene er feil
• Alle stikk uten krav — Stikkontakter i sone 0 er absolutt forbudt — langt fra «uten krav». 230 V i sone 0 er livsfarlig ved direkte vannkontakt og er direkte lovstridig etter NEK 400 kapittel 701.
• Ingen regler — Det finnes svært detaljerte regler for våtrom i NEK 400 kapittel 701. «Ingen regler» er direkte feil og farlig — soneinndelingen er obligatorisk grunnlagskunnskap for enhver montør.
• Kun høyspenning — Høyspenning i sone 0 er absurd og totalt forbudt. Sone 0 krever det laveste mulige spenningsnivået — 12 V SELV — ikke høyere. Høyere spenning = høyere risiko ved vannsplask.

Huskeregel
Sone 0 = SELV ≤ 12 V AC, 230 V forbudt. Husk: strengere jo nærmere vann.

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"230 V er forbudt — kun SELV ≤ 12 V AC","why_correct":"Våtrom sone 0 er det innerste området — inne i selve dusjkabinen eller badekar. Her er risikoen for direkte vannkontakt maksimal. Derfor er 230 V absolutt forbudt i sone 0. Kun SELV (sikker ekstra lav spenning) med maks 12 V AC er tillatt. Dette er NEK 400 sitt strengeste sonekrav og en klassisk eksamenstema.","concept":"Dette betyr i praksis at våtrom deles i fire soner: 0 (inne i kar/dusj), 1 (over kar), 2 (60 cm ut fra dusjsone) og utenfor. Kravene er strengest i sone 0 og lempes gradvis utover. 230 V stikkontakter er forbudt i sone 0 og 1. SELV-transformatorer gir 12 V for dusjbelysning eller spesielle armaturer i sone 0.","practical":"Montøren renoverer et bad. Kunden vil ha belysning inne i dusjkabinen. Montøren forklarer at 230 V er forbudt der — kun 12 V SELV-armatur er lovlig. Transformatoren plasseres utenfor sone 1. Feil installasjon med 230 V i sone 0 er et alvorlig avvik som gir ansvarsansvar og livsfare.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «ingen regler» eller «alle stikk uten krav» fordi de tror at sone 0 er «inne» og dermed «trygt». Faktisk er sone 0 det strengeste — ikke det mest liberale. Husk: jo nærmere vann, jo strengere krav.","wrong_options":[{"option_text":"Alle stikk uten krav","reason":"Stikkontakter i sone 0 er absolutt forbudt — langt fra «uten krav». 230 V i sone 0 er livsfarlig ved direkte vannkontakt og er direkte lovstridig etter NEK 400 kapittel 701."},{"option_text":"Ingen regler","reason":"Det finnes svært detaljerte regler for våtrom i NEK 400 kapittel 701. «Ingen regler» er direkte feil og farlig — soneinndelingen er obligatorisk grunnlagskunnskap for enhver montør."},{"option_text":"Kun høyspenning","reason":"Høyspenning i sone 0 er absurd og totalt forbudt. Sone 0 krever det laveste mulige spenningsnivået — 12 V SELV — ikke høyere. Høyere spenning = høyere risiko ved vannsplask."}],"rule":"Sone 0 = SELV ≤ 12 V AC, 230 V forbudt. Husk: strengere jo nærmere vann.","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '230 V er forbudt — kun SELV ≤ 12 V AC', true, 1),
    (q_id, 'B', 'Alle stikk uten krav', false, 2),
    (q_id, 'C', 'Ingen regler', false, 3),
    (q_id, 'D', 'Kun høyspenning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'rom-soner-ip';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/rom-soner-ip';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'IP44 betyr blant annet beskyttelse mot:',
    'Riktig svar: Sprut fra alle retninger

Hvorfor riktig svar er riktig
IP44 betyr: første siffer 4 = beskyttelse mot objekter > 1 mm og begrenset støv; andre siffer 4 = beskyttelse mot sprut fra alle retninger. Dette er standardkravet for sone 1 i våtrom og mange utendørsinstallasjoner. Å kjenne IP-kodens oppbygging er nødvendig for å velge riktig utstyr på eksamen og i felt.

Hva konseptet betyr
Dette betyr i praksis at IP-kodens to siffer leses separat. Siffer 1: 0=ingen, 1=store gjenstander, 4=verktøy/ledninger, 6=støvtett. Siffer 2: 0=ingen, 4=sprut allretninger, 5=vannstråle, 7=nedsenking. IP44 er altså sprut (ikke nedsenking). IPX7 gjelder nedsenking — strengere enn IP44. ATEX er en helt annen standard for eksplosive atmosfærer.

Praktisk eksempel fra elektrikerfaget
Montøren velger armatur til dusj sone 1 — sjekker at IP44 er påskrevet på armaturen. En armatur med bare IP20 er ulovlig der — fuktig luft og sprut ville trenge inn. IP65 (støvtett + vannstråle) er overkill men akseptabelt. IPX7 brukes for nedsenkbar belysning i bassenger.

⚠️ Typisk eksamensfelle
Kandidater velger IPX7 (nedsenking) og tror det er det samme som sprut. Les begge sifrene! IP44 = sprut (siffer 4), IPX7 = nedsenking (siffer 7). ATEX gjelder kun eksplosive atmosfærer og er et eget fagfelt.

Hvorfor de andre svarene er feil
• Nedsenking i vann (IPX7) — IPX7 beskriver nedsenking i vann opp til 1 meter — det er strengere enn IP44 sprutbeskyttelse og gjelder bassenger og undervannsutstyr, ikke standard bad sone 1.
• Kun støv uten vannbeskyttelse — Kun støv uten vann ville vært IP4X (manglende andre siffer). IP44 har eksplisitt vannsiffer 4 som angir sprutbeskyttelse fra alle retninger — begge sifrene er relevante.
• Eksplosive atmosfærer (ATEX) — ATEX er en standard for utstyr i eksplosive atmosfærer (brennbare gasser og støv) — et helt eget fagfelt uten sammenheng med IP-kode for våtrom eller standard installasjoner.

Huskeregel
IP44 = sprut fra alle retninger. Husk: andre siffer 4 = sprut, 7 = nedsenking. Les begge sifrene!

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Sprut fra alle retninger","why_correct":"IP44 betyr: første siffer 4 = beskyttelse mot objekter > 1 mm og begrenset støv; andre siffer 4 = beskyttelse mot sprut fra alle retninger. Dette er standardkravet for sone 1 i våtrom og mange utendørsinstallasjoner. Å kjenne IP-kodens oppbygging er nødvendig for å velge riktig utstyr på eksamen og i felt.","concept":"Dette betyr i praksis at IP-kodens to siffer leses separat. Siffer 1: 0=ingen, 1=store gjenstander, 4=verktøy/ledninger, 6=støvtett. Siffer 2: 0=ingen, 4=sprut allretninger, 5=vannstråle, 7=nedsenking. IP44 er altså sprut (ikke nedsenking). IPX7 gjelder nedsenking — strengere enn IP44. ATEX er en helt annen standard for eksplosive atmosfærer.","practical":"Montøren velger armatur til dusj sone 1 — sjekker at IP44 er påskrevet på armaturen. En armatur med bare IP20 er ulovlig der — fuktig luft og sprut ville trenge inn. IP65 (støvtett + vannstråle) er overkill men akseptabelt. IPX7 brukes for nedsenkbar belysning i bassenger.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger IPX7 (nedsenking) og tror det er det samme som sprut. Les begge sifrene! IP44 = sprut (siffer 4), IPX7 = nedsenking (siffer 7). ATEX gjelder kun eksplosive atmosfærer og er et eget fagfelt.","wrong_options":[{"option_text":"Nedsenking i vann (IPX7)","reason":"IPX7 beskriver nedsenking i vann opp til 1 meter — det er strengere enn IP44 sprutbeskyttelse og gjelder bassenger og undervannsutstyr, ikke standard bad sone 1."},{"option_text":"Kun støv uten vannbeskyttelse","reason":"Kun støv uten vann ville vært IP4X (manglende andre siffer). IP44 har eksplisitt vannsiffer 4 som angir sprutbeskyttelse fra alle retninger — begge sifrene er relevante."},{"option_text":"Eksplosive atmosfærer (ATEX)","reason":"ATEX er en standard for utstyr i eksplosive atmosfærer (brennbare gasser og støv) — et helt eget fagfelt uten sammenheng med IP-kode for våtrom eller standard installasjoner."}],"rule":"IP44 = sprut fra alle retninger. Husk: andre siffer 4 = sprut, 7 = nedsenking. Les begge sifrene!","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Sprut fra alle retninger', true, 1),
    (q_id, 'B', 'Nedsenking i vann (IPX7)', false, 2),
    (q_id, 'C', 'Kun støv uten vannbeskyttelse', false, 3),
    (q_id, 'D', 'Eksplosive atmosfærer (ATEX)', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'rom-soner-ip';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: fel-forskrifter/rom-soner-ip';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Utendørs utstyr bør typisk ha:',
    'Riktig svar: Høyere IP-grad enn innendørs tørt rom

Hvorfor riktig svar er riktig
Utendørs utstyr utsettes for regn, sludd, snø, støv, insekter og temperatursvingninger. Innendørs tørt rom krever typisk bare IP20. Utendørs trenger utstyret høyere IP — minimum IP44 for veggstikk, IP65 for fasadelamper i utsatt posisjon. Feil IP utendørs fører til fuktinntrengning, kortslutning og brann.

Hva konseptet betyr
Dette betyr i praksis at miljøet alltid styrer minimum IP-krav. Tørt innerom: IP20. Fuktig rom eller utendørs: IP44 minimum. Marint miljø eller nedsunket: IP67–IP68. Montøren leser alltid miljøbeskrivelse og velger IP deretter. Å montere IP20 utendørs er en typisk nybegynnerfeil som kan gi alvorlig feil.

Praktisk eksempel fra elektrikerfaget
Kunde vil ha stikkontakt på terrasseveggen. Montøren velger veggboks og stikkontakt merket IP44, med lokk som beskytter mot sprut. Hagelampe på pergola velges med IP65 for full beskyttelse mot regn og støv. En IP20 stikkontakt utendørs ville blitt fylt med vann ved første regnvær — kortslutning og brannfare.

⚠️ Typisk eksamensfelle
Kandidater velger «lavere IP» eller «IP00» fordi de ikke tenker på miljøet. Utendørs betyr alltid høyere IP enn innendørs tørt rom — aldri lavere. Tenk: hva utsettes utstyret for?

Hvorfor de andre svarene er feil
• Lavere IP enn innendørs — Lavere IP utendørs enn innendørs er direkte farlig feil — fukt, partikler og regn trenger inn og gir kortslutning eller jordfeil. Utendørs krever alltid høyere, ikke lavere beskyttelse enn innendørs.
• IP00 — IP00 gir absolutt ingen beskyttelse mot hverken støv eller vann — totalt uakseptabelt utendørs og faktisk uegnet overalt unntatt i svært beskyttede, tørre, utilgjengelige rom.
• Ingen kapsling — Ingen kapsling utendørs er livsfarlig — regn, fukt og insekter ville trenge direkte inn i spenningssatte deler og skape kortslutning, jordfeil eller berøringsfare for brukere.

Huskeregel
Utendørs = alltid høyere IP enn innendørs tørt rom. Tenk: hva utsettes utstyret for i dette miljøet?

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Høyere IP-grad enn innendørs tørt rom","why_correct":"Utendørs utstyr utsettes for regn, sludd, snø, støv, insekter og temperatursvingninger. Innendørs tørt rom krever typisk bare IP20. Utendørs trenger utstyret høyere IP — minimum IP44 for veggstikk, IP65 for fasadelamper i utsatt posisjon. Feil IP utendørs fører til fuktinntrengning, kortslutning og brann.","concept":"Dette betyr i praksis at miljøet alltid styrer minimum IP-krav. Tørt innerom: IP20. Fuktig rom eller utendørs: IP44 minimum. Marint miljø eller nedsunket: IP67–IP68. Montøren leser alltid miljøbeskrivelse og velger IP deretter. Å montere IP20 utendørs er en typisk nybegynnerfeil som kan gi alvorlig feil.","practical":"Kunde vil ha stikkontakt på terrasseveggen. Montøren velger veggboks og stikkontakt merket IP44, med lokk som beskytter mot sprut. Hagelampe på pergola velges med IP65 for full beskyttelse mot regn og støv. En IP20 stikkontakt utendørs ville blitt fylt med vann ved første regnvær — kortslutning og brannfare.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «lavere IP» eller «IP00» fordi de ikke tenker på miljøet. Utendørs betyr alltid høyere IP enn innendørs tørt rom — aldri lavere. Tenk: hva utsettes utstyret for?","wrong_options":[{"option_text":"Lavere IP enn innendørs","reason":"Lavere IP utendørs enn innendørs er direkte farlig feil — fukt, partikler og regn trenger inn og gir kortslutning eller jordfeil. Utendørs krever alltid høyere, ikke lavere beskyttelse enn innendørs."},{"option_text":"IP00","reason":"IP00 gir absolutt ingen beskyttelse mot hverken støv eller vann — totalt uakseptabelt utendørs og faktisk uegnet overalt unntatt i svært beskyttede, tørre, utilgjengelige rom."},{"option_text":"Ingen kapsling","reason":"Ingen kapsling utendørs er livsfarlig — regn, fukt og insekter ville trenge direkte inn i spenningssatte deler og skape kortslutning, jordfeil eller berøringsfare for brukere."}],"rule":"Utendørs = alltid høyere IP enn innendørs tørt rom. Tenk: hva utsettes utstyret for i dette miljøet?","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Høyere IP-grad enn innendørs tørt rom', true, 1),
    (q_id, 'B', 'Lavere IP enn innendørs', false, 2),
    (q_id, 'C', 'IP00', false, 3),
    (q_id, 'D', 'Ingen kapsling', false, 4);

  -- maleteknikk/maleinstrumenter
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'maleinstrumenter';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/maleinstrumenter';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'For isolasjonsmåling brukes typisk:',
    'Riktig svar: Isolasjonstester (megger)

Hvorfor riktig svar er riktig
Isolasjonstesting med megger (isolasjonstester) er obligatorisk ved ferdigstillelse av nye anlegg og ved feilsøking. Megger påfører høy DC testspenning (typisk 500 V) på avspent kurs og måler resulterende strøm — resultatet gis i MΩ. Et vanlig ohmmeter kan ikke brukes på live kurs, og ville heller ikke avsløre svak isolasjon som bare viser seg under høy spenning.

Hva konseptet betyr
Dette betyr i praksis at megger er det eneste riktige verktøyet for isolasjonsmåling. Den er designet for å stresse isolasjonen med høy spenning og avdekke svakheter som ikke er synlige med lavere spenning. Termometer og barometer er instrumenter for temperatur og lufttrykk — uten relevans for elektrisk isolasjon.

Praktisk eksempel fra elektrikerfaget
Montøren avslutter installasjon av ny bolig. Før innkobling måler han isolasjon mellom L og PE på alle kurser med 500 V megger — minimum 1 MΩ kreves. Kurs med 0,3 MΩ feilsøkes videre. Alle resultater dokumenteres i protokoll og legges ved samsvarserklæringen.

⚠️ Typisk eksamensfelle
Kandidater velger «ohmmeter på live kurs» fordi ohmmeter måler motstand. Men ohms-modus på live kurs er farlig og gir upålitelig resultat — isolasjon måles med megger på avspent kurs. Termometer og barometer er åpenbare distraktorer.

Hvorfor de andre svarene er feil
• Kun ohmmeter på live kurs — Ohmmeter på live kurs kan kortslutte internt i instrumentet og skade både meter og person. Isolasjonsmåling krever spesialisert megger med høy DC testspenning på et komplett avspent anlegg.
• Kun termometer — Termometer måler temperatur i grader Celsius og brukes i HVAC og temperaturlogging — det har absolutt ingen funksjon for måling av elektrisk isolasjonsmotstand i kabler og ledere.
• Kun barometer — Barometer måler lufttrykk i pascal eller millibar og brukes i meteorologi og HVAC — fullstendig irrelevant for elektrisk isolasjonsmåling og feilsøking av kabler og anlegg.

Huskeregel
Isolasjonsmåling = megger på avspent kurs. Aldri ohms-modus live. Dokumenter alltid i protokoll.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Isolasjonstester (megger)","why_correct":"Isolasjonstesting med megger (isolasjonstester) er obligatorisk ved ferdigstillelse av nye anlegg og ved feilsøking. Megger påfører høy DC testspenning (typisk 500 V) på avspent kurs og måler resulterende strøm — resultatet gis i MΩ. Et vanlig ohmmeter kan ikke brukes på live kurs, og ville heller ikke avsløre svak isolasjon som bare viser seg under høy spenning.","concept":"Dette betyr i praksis at megger er det eneste riktige verktøyet for isolasjonsmåling. Den er designet for å stresse isolasjonen med høy spenning og avdekke svakheter som ikke er synlige med lavere spenning. Termometer og barometer er instrumenter for temperatur og lufttrykk — uten relevans for elektrisk isolasjon.","practical":"Montøren avslutter installasjon av ny bolig. Før innkobling måler han isolasjon mellom L og PE på alle kurser med 500 V megger — minimum 1 MΩ kreves. Kurs med 0,3 MΩ feilsøkes videre. Alle resultater dokumenteres i protokoll og legges ved samsvarserklæringen.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «ohmmeter på live kurs» fordi ohmmeter måler motstand. Men ohms-modus på live kurs er farlig og gir upålitelig resultat — isolasjon måles med megger på avspent kurs. Termometer og barometer er åpenbare distraktorer.","wrong_options":[{"option_text":"Kun ohmmeter på live kurs","reason":"Ohmmeter på live kurs kan kortslutte internt i instrumentet og skade både meter og person. Isolasjonsmåling krever spesialisert megger med høy DC testspenning på et komplett avspent anlegg."},{"option_text":"Kun termometer","reason":"Termometer måler temperatur i grader Celsius og brukes i HVAC og temperaturlogging — det har absolutt ingen funksjon for måling av elektrisk isolasjonsmotstand i kabler og ledere."},{"option_text":"Kun barometer","reason":"Barometer måler lufttrykk i pascal eller millibar og brukes i meteorologi og HVAC — fullstendig irrelevant for elektrisk isolasjonsmåling og feilsøking av kabler og anlegg."}],"rule":"Isolasjonsmåling = megger på avspent kurs. Aldri ohms-modus live. Dokumenter alltid i protokoll.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Isolasjonstester (megger)', true, 1),
    (q_id, 'B', 'Kun ohmmeter på live kurs', false, 2),
    (q_id, 'C', 'Kun termometer', false, 3),
    (q_id, 'D', 'Kun barometer', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'maleinstrumenter';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/maleinstrumenter';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Multimeter brukes blant annet til:',
    'Riktig svar: Spenning, strøm og motstand

Hvorfor riktig svar er riktig
Multimeter er standardinstrumentet for daglig elektrikerarbeid og måler spenning (V), strøm (A) og motstand (Ω) ved valg av riktig modus og område. Det er allsidig, men har begrensninger — for eksempel krever jordingsmotstand og loop impedance spesialiserte instrumenter. Å kjenne multimeterets bruksområde er grunnleggende for sikker og korrekt måling.

Hva konseptet betyr
Dette betyr i praksis at multimeter er godt egnet til: måle 230 V på stikkontakt, sjekke kontinuitet i PE-leder, avlese strøm med tang-funksjon. Det er ikke godt egnet til: isolasjonsmåling (trenger megger), jordingsmotstand (trenger loop-tester), fuktmåling (trenger fuktmeter), trykk (trenger manometer). CAT-kategori på multimeter angir trygg bruk ved ulike spenningsnivåer.

Praktisk eksempel fra elektrikerfaget
Montøren bruker multimeter i V AC-modus for å verifisere 230 V på stikkontakt, bytter til Ω-modus (avspent kurs) for å sjekke kontinuitet i PE-leder fra uttak til klemme i sikringsskap. Til isolasjonsmåling tar han frem megger. Feil instrument til feil oppgave gir upålitelige resultater og sikkerhetsrisiko.

⚠️ Typisk eksamensfelle
Kandidater velger «jordingsmotstand» for multimeter fordi begge er elektriske størrelser. Men jordingsmotstand og loop impedance krever egne instrumenter. Multimeter alene er ikke tilstrekkelig for denne målingen.

Hvorfor de andre svarene er feil
• Kun jordingsmotstand uten riktig instrument — Jordingsmotstand måles med dedikert jordingsmåler eller loop-impedance-tester — ikke standard multimeter alene. Multimeter mangler funksjonalitet for korrekt og pålitelig jordingsmåling i felt.
• Kun fukt — Fuktmåling krever fuktmeter med spesielle elektroder og sensorer for materialfuktighet — multimeter måler elektriske størrelser og ikke fuktinnhold i betong, tre eller mur.
• Kun trykk — Trykk måles med manometer eller trykktransducer — multimeter har ingen sensorikk for å måle mekanisk trykk i rør, beholdere eller luft. Disse er fundamentalt forskjellige instrumenttyper.

Huskeregel
Multimeter = U, I, R. Isolasjon = megger. Jordingsmotstand = loop-tester. Velg riktig instrument til riktig oppgave.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Spenning, strøm og motstand","why_correct":"Multimeter er standardinstrumentet for daglig elektrikerarbeid og måler spenning (V), strøm (A) og motstand (Ω) ved valg av riktig modus og område. Det er allsidig, men har begrensninger — for eksempel krever jordingsmotstand og loop impedance spesialiserte instrumenter. Å kjenne multimeterets bruksområde er grunnleggende for sikker og korrekt måling.","concept":"Dette betyr i praksis at multimeter er godt egnet til: måle 230 V på stikkontakt, sjekke kontinuitet i PE-leder, avlese strøm med tang-funksjon. Det er ikke godt egnet til: isolasjonsmåling (trenger megger), jordingsmotstand (trenger loop-tester), fuktmåling (trenger fuktmeter), trykk (trenger manometer). CAT-kategori på multimeter angir trygg bruk ved ulike spenningsnivåer.","practical":"Montøren bruker multimeter i V AC-modus for å verifisere 230 V på stikkontakt, bytter til Ω-modus (avspent kurs) for å sjekke kontinuitet i PE-leder fra uttak til klemme i sikringsskap. Til isolasjonsmåling tar han frem megger. Feil instrument til feil oppgave gir upålitelige resultater og sikkerhetsrisiko.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «jordingsmotstand» for multimeter fordi begge er elektriske størrelser. Men jordingsmotstand og loop impedance krever egne instrumenter. Multimeter alene er ikke tilstrekkelig for denne målingen.","wrong_options":[{"option_text":"Kun jordingsmotstand uten riktig instrument","reason":"Jordingsmotstand måles med dedikert jordingsmåler eller loop-impedance-tester — ikke standard multimeter alene. Multimeter mangler funksjonalitet for korrekt og pålitelig jordingsmåling i felt."},{"option_text":"Kun fukt","reason":"Fuktmåling krever fuktmeter med spesielle elektroder og sensorer for materialfuktighet — multimeter måler elektriske størrelser og ikke fuktinnhold i betong, tre eller mur."},{"option_text":"Kun trykk","reason":"Trykk måles med manometer eller trykktransducer — multimeter har ingen sensorikk for å måle mekanisk trykk i rør, beholdere eller luft. Disse er fundamentalt forskjellige instrumenttyper."}],"rule":"Multimeter = U, I, R. Isolasjon = megger. Jordingsmotstand = loop-tester. Velg riktig instrument til riktig oppgave.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Spenning, strøm og motstand', true, 1),
    (q_id, 'B', 'Kun jordingsmotstand uten riktig instrument', false, 2),
    (q_id, 'C', 'Kun fukt', false, 3),
    (q_id, 'D', 'Kun trykk', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'maleinstrumenter';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/maleinstrumenter';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Spenningsprøver brukes til:',
    'Riktig svar: Verifisere spenningsløs tilstand

Hvorfor riktig svar er riktig
Spenningsprøver er et dedikert to-polet instrument som brukes for å verifisere at en kurs faktisk er spenningsløs før man begynner å arbeide. FSE-regelverket krever at spenningsløs tilstand bekreftes med spenningsprøver — ikke antakelser, ikke bare å slå av bryteren. Feil her kan koste livet.

Hva konseptet betyr
Dette betyr i praksis at spenningsprøver er obligatorisk steg i arbeidssikkerhet. To-polet design tvinger montøren til å måle mellom alle kombinasjoner: L-N, L-PE og N-PE. Alle tre skal vise null volt. Kun deretter kan man starte arbeidet. Spenningsprøver er ikke isolasjonstester, kabelskjøteverktøy eller malerutstyr.

Praktisk eksempel fra elektrikerfaget
Montøren skal skifte en stikkontakt. Han slår av kursvernet, tar frem spenningsprøver og tester mellom L og N, L og PE, N og PE — alle viser 0 V. Deretter kan han starte. Uten dette steget kan kursen fortsatt ha spenning fra nabokurs, feil kobling eller tilbakemating — livsfarlig å ignorere.

⚠️ Typisk eksamensfelle
Kandidater velger «måle isolasjon» fordi spenningsprøver og megger begge er måleinstrumenter. Men spenningsprøver verifiserer fravær av spenning — megger måler isolasjonskvalitet. To helt ulike formål.

Hvorfor de andre svarene er feil
• Måle isolasjon — Isolasjonsmåling bruker megger og måler isolasjonskvalitet i MΩ på avspent kurs. Spenningsprøvers eneste funksjon er å verifisere at det ikke er farlig spenning tilstede — to helt forskjellige oppgaver.
• Skjøte kabel — Kabelskjøt er en installasjonsteknikk for å forbinde to kabelender — spenningsprøvers funksjon er sikkerhetsmessig verifisering av spenningsløs tilstand, ikke et monteringsverktøy for kabler.
• Male tavle — Maling av tavle er vedlikehold og estetikk uten tilknytning til elektrisk måling. Spenningsprøvers funksjon er utelukkende å bekrefte sikker arbeidstilstand — fravær av farlig spenning.

Huskeregel
Hvis du skal arbeide på kurs: spenningsprøver på alle poler (L-N, L-PE, N-PE) før du rører noe. Null volt = arbeid kan starte.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Verifisere spenningsløs tilstand","why_correct":"Spenningsprøver er et dedikert to-polet instrument som brukes for å verifisere at en kurs faktisk er spenningsløs før man begynner å arbeide. FSE-regelverket krever at spenningsløs tilstand bekreftes med spenningsprøver — ikke antakelser, ikke bare å slå av bryteren. Feil her kan koste livet.","concept":"Dette betyr i praksis at spenningsprøver er obligatorisk steg i arbeidssikkerhet. To-polet design tvinger montøren til å måle mellom alle kombinasjoner: L-N, L-PE og N-PE. Alle tre skal vise null volt. Kun deretter kan man starte arbeidet. Spenningsprøver er ikke isolasjonstester, kabelskjøteverktøy eller malerutstyr.","practical":"Montøren skal skifte en stikkontakt. Han slår av kursvernet, tar frem spenningsprøver og tester mellom L og N, L og PE, N og PE — alle viser 0 V. Deretter kan han starte. Uten dette steget kan kursen fortsatt ha spenning fra nabokurs, feil kobling eller tilbakemating — livsfarlig å ignorere.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «måle isolasjon» fordi spenningsprøver og megger begge er måleinstrumenter. Men spenningsprøver verifiserer fravær av spenning — megger måler isolasjonskvalitet. To helt ulike formål.","wrong_options":[{"option_text":"Måle isolasjon","reason":"Isolasjonsmåling bruker megger og måler isolasjonskvalitet i MΩ på avspent kurs. Spenningsprøvers eneste funksjon er å verifisere at det ikke er farlig spenning tilstede — to helt forskjellige oppgaver."},{"option_text":"Skjøte kabel","reason":"Kabelskjøt er en installasjonsteknikk for å forbinde to kabelender — spenningsprøvers funksjon er sikkerhetsmessig verifisering av spenningsløs tilstand, ikke et monteringsverktøy for kabler."},{"option_text":"Male tavle","reason":"Maling av tavle er vedlikehold og estetikk uten tilknytning til elektrisk måling. Spenningsprøvers funksjon er utelukkende å bekrefte sikker arbeidstilstand — fravær av farlig spenning."}],"rule":"Hvis du skal arbeide på kurs: spenningsprøver på alle poler (L-N, L-PE, N-PE) før du rører noe. Null volt = arbeid kan starte.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Verifisere spenningsløs tilstand', true, 1),
    (q_id, 'B', 'Måle isolasjon', false, 2),
    (q_id, 'C', 'Skjøte kabel', false, 3),
    (q_id, 'D', 'Male tavle', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'maleinstrumenter';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/maleinstrumenter';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Måleinstrumenter skal:',
    'Riktig svar: Være egnet for målepunkt (CAT) og kalibrert/kontrollert

Hvorfor riktig svar er riktig
Måleinstrumenter er sikkerhetskritisk utstyr og må være riktig egnet for bruksstedet (CAT-kategori) og ha gyldig kalibrering eller kontroll. CAT II passer for stikkontakter, CAT III for tavler og fast installasjon, CAT IV for inntak og nettnivå. Feil CAT-kategori eller utløpt kalibrering kan gi instrumentsvikt og personskade ved bruk i høyenergi-punkter.

Hva konseptet betyr
Dette betyr i praksis at CAT-kategori (IEC 61010) angir transientbeskyttelse — jo høyere kategori, jo bedre beskyttelse mot spenningstopper ved bryteroperasjoner. Kalibrering sikrer at avlesningene er pålitelige. Ohms-modus på live kurs er farlig fordi instrumentet har lav intern impedans i den modusen og kan kortslutte kretsen. Sporbarhet krever registrering av instrument og kalibreringsdata.

Praktisk eksempel fra elektrikerfaget
Montøren bruker CAT III multimeter i sikringsskap og sjekker kalibreringsmerket. Instrumentet har gyldig kontroll fra i år. Kollega med CAT II instrument i tavle avvises — ikke egnet. Instrument uten kontrollmerke tas ut av bruk inntil kontrollert. Feil instrument i tavle har ført til instrumenteksplosjon og personskade.

⚠️ Typisk eksamensfelle
Kandidater velger «aldri kontrolleres» eller «ohms-modus live» fordi de glemmer vedlikeholdsaspektet og modusfaren. CAT og kalibrering er obligatoriske krav — ikke valgfritt. Ohms-modus live er en av de vanligste farlige feilene.

Hvorfor de andre svarene er feil
• Aldri kontrolleres — Instrumenter skal kontrolleres og kalibreres regelmessig for å sikre pålitelighet og sporbarhet. Ukontrollert instrument kan gi farlig feilavlesning som fører til feilvurdering av spenningsnivå eller strøm.
• Deles uten merking — Deling av instrument uten merking bryter sporbarhet — man vet ikke hvem som brukte det, i hvilken tilstand det var, eller om det er kalibrert og egnet for oppgaven. Merking er obligatorisk.
• Brukes i ohms-modus på live kurs — Ohms-modus på live kurs har svært lav intern impedans — kortslutter spenning direkte, kan skade instrument og gi personskade. Alltid avspenn kurs fullstendig før motstandsmåling.

Huskeregel
Instrument = riktig CAT for stedet + gyldig kalibrering. Ohms-modus live er farlig. Kontroller alltid merket.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Være egnet for målepunkt (CAT) og kalibrert/kontrollert","why_correct":"Måleinstrumenter er sikkerhetskritisk utstyr og må være riktig egnet for bruksstedet (CAT-kategori) og ha gyldig kalibrering eller kontroll. CAT II passer for stikkontakter, CAT III for tavler og fast installasjon, CAT IV for inntak og nettnivå. Feil CAT-kategori eller utløpt kalibrering kan gi instrumentsvikt og personskade ved bruk i høyenergi-punkter.","concept":"Dette betyr i praksis at CAT-kategori (IEC 61010) angir transientbeskyttelse — jo høyere kategori, jo bedre beskyttelse mot spenningstopper ved bryteroperasjoner. Kalibrering sikrer at avlesningene er pålitelige. Ohms-modus på live kurs er farlig fordi instrumentet har lav intern impedans i den modusen og kan kortslutte kretsen. Sporbarhet krever registrering av instrument og kalibreringsdata.","practical":"Montøren bruker CAT III multimeter i sikringsskap og sjekker kalibreringsmerket. Instrumentet har gyldig kontroll fra i år. Kollega med CAT II instrument i tavle avvises — ikke egnet. Instrument uten kontrollmerke tas ut av bruk inntil kontrollert. Feil instrument i tavle har ført til instrumenteksplosjon og personskade.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «aldri kontrolleres» eller «ohms-modus live» fordi de glemmer vedlikeholdsaspektet og modusfaren. CAT og kalibrering er obligatoriske krav — ikke valgfritt. Ohms-modus live er en av de vanligste farlige feilene.","wrong_options":[{"option_text":"Aldri kontrolleres","reason":"Instrumenter skal kontrolleres og kalibreres regelmessig for å sikre pålitelighet og sporbarhet. Ukontrollert instrument kan gi farlig feilavlesning som fører til feilvurdering av spenningsnivå eller strøm."},{"option_text":"Deles uten merking","reason":"Deling av instrument uten merking bryter sporbarhet — man vet ikke hvem som brukte det, i hvilken tilstand det var, eller om det er kalibrert og egnet for oppgaven. Merking er obligatorisk."},{"option_text":"Brukes i ohms-modus på live kurs","reason":"Ohms-modus på live kurs har svært lav intern impedans — kortslutter spenning direkte, kan skade instrument og gi personskade. Alltid avspenn kurs fullstendig før motstandsmåling."}],"rule":"Instrument = riktig CAT for stedet + gyldig kalibrering. Ohms-modus live er farlig. Kontroller alltid merket.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Være egnet for målepunkt (CAT) og kalibrert/kontrollert', true, 1),
    (q_id, 'B', 'Aldri kontrolleres', false, 2),
    (q_id, 'C', 'Deles uten merking', false, 3),
    (q_id, 'D', 'Brukes i ohms-modus på live kurs', false, 4);

  -- maleteknikk/male-spenning-strom
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'male-spenning-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/male-spenning-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Spenning måles:',
    'Riktig svar: Parallelt med kretsen

Hvorfor riktig svar er riktig
Spenning er en potensialforskjell mellom to punkter og måles alltid parallelt med den kretsdelen man vil undersøke. Kobler man prober mellom for eksempel L og N i en stikkontakt, leser man spenningsfallet over kretsen uten å forstyrre strømmen. Seriekobling for spenning ville brutt kretsen og gitt meningsløs avlesning — en klassisk nybegynnerfeil.

Hva konseptet betyr
Dette betyr i praksis at multimeter i V-modus har svært høy intern impedans — det trekker nesten ingen strøm og påvirker ikke kretsen. Strøm måles derimot serielt (bryt kretsen og sett meter i serie) eller med tang rundt én leder. Megger på live kurs er farlig og gjelder isolasjonsmåling, ikke spenningmåling. Hammer er ikke måleinstrument.

Praktisk eksempel fra elektrikerfaget
Montøren vil sjekke at stikkontakten leverer 230 V. Han setter multimeter på V AC, holder én probe mot L og én mot N i kontakten — parallelt — og leser 230 V. For å måle strøm på samme kurs bruker han tang rundt faseleder alene. De to metodene er prinsipielt ulike.

⚠️ Typisk eksamensfelle
Kandidater velger «serielt i kretsen» fordi de husker at noe måles serielt. Strøm måles serielt — spenning måles parallelt. Ikke bland disse to.

Hvorfor de andre svarene er feil
• Serielt i kretsen — Seriell kobling brukes for strømmåling — ikke spenning. Koblet serielt for spenning vil multimeter med høy impedans effektivt bryte kretsen, og avlesningen gir ingenting meningsfullt.
• Kun med megger på live — Megger på live kurs er direkte farlig og uakseptabelt. Megger er et isolasjonsmåleinstrument som påfører høy DC testspenning på avspent kurs — ikke egnet for spenningsavlesning i drift.
• Kun med hammer — Hammer er et mekanisk håndverktøy for slagging og montering — absolutt ikke et måleinstrument for elektrisk spenning. Dette er en åpenbar distraktor som ikke bør forvirre noen.

Huskeregel
Spenning = parallelt (prober over kretsdelen). Strøm = serielt eller tang rundt én leder. Aldri bland disse.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Parallelt med kretsen","why_correct":"Spenning er en potensialforskjell mellom to punkter og måles alltid parallelt med den kretsdelen man vil undersøke. Kobler man prober mellom for eksempel L og N i en stikkontakt, leser man spenningsfallet over kretsen uten å forstyrre strømmen. Seriekobling for spenning ville brutt kretsen og gitt meningsløs avlesning — en klassisk nybegynnerfeil.","concept":"Dette betyr i praksis at multimeter i V-modus har svært høy intern impedans — det trekker nesten ingen strøm og påvirker ikke kretsen. Strøm måles derimot serielt (bryt kretsen og sett meter i serie) eller med tang rundt én leder. Megger på live kurs er farlig og gjelder isolasjonsmåling, ikke spenningmåling. Hammer er ikke måleinstrument.","practical":"Montøren vil sjekke at stikkontakten leverer 230 V. Han setter multimeter på V AC, holder én probe mot L og én mot N i kontakten — parallelt — og leser 230 V. For å måle strøm på samme kurs bruker han tang rundt faseleder alene. De to metodene er prinsipielt ulike.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «serielt i kretsen» fordi de husker at noe måles serielt. Strøm måles serielt — spenning måles parallelt. Ikke bland disse to.","wrong_options":[{"option_text":"Serielt i kretsen","reason":"Seriell kobling brukes for strømmåling — ikke spenning. Koblet serielt for spenning vil multimeter med høy impedans effektivt bryte kretsen, og avlesningen gir ingenting meningsfullt."},{"option_text":"Kun med megger på live","reason":"Megger på live kurs er direkte farlig og uakseptabelt. Megger er et isolasjonsmåleinstrument som påfører høy DC testspenning på avspent kurs — ikke egnet for spenningsavlesning i drift."},{"option_text":"Kun med hammer","reason":"Hammer er et mekanisk håndverktøy for slagging og montering — absolutt ikke et måleinstrument for elektrisk spenning. Dette er en åpenbar distraktor som ikke bør forvirre noen."}],"rule":"Spenning = parallelt (prober over kretsdelen). Strøm = serielt eller tang rundt én leder. Aldri bland disse.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Parallelt med kretsen', true, 1),
    (q_id, 'B', 'Serielt i kretsen', false, 2),
    (q_id, 'C', 'Kun med megger på live', false, 3),
    (q_id, 'D', 'Kun med hammer', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'male-spenning-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/male-spenning-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Strøm måles best med strømtang ved:',
    'Riktig svar: Én leder om gangen

Hvorfor riktig svar er riktig
Strømtang (clamp meter) bruker elektromagnetisk induksjon rundt én strømførende leder for å måle strøm uten å bryte kretsen. Klemmer man tang rundt hele kabelen med både L og N inne, kansellerer de motstatte magnetfeltene hverandre — avlesningen blir nær null, helt feil. Én leder om gangen er eneste måte å få riktig avlesning på.

Hva konseptet betyr
Dette betyr i praksis at tangen må omslutte nøyaktig én leder. Faseleder alene gir arbeidsstrøm i kretsen. Hele kabelen med L og N gir kansellering. PE alene gir kun feilstrøm i unntakssituasjoner, ikke normal arbeidsstrøm. Jordspyd uten leder gir ingen relevante avlesninger. Forstår man dette prinsippet, unngår man den vanligste feltfeilen.

Praktisk eksempel fra elektrikerfaget
Montøren skal måle strøm på en varmepumpe. Han åpner kabelkanalen, isolerer faseleder fra resten og legger tangen rundt den alene — avleser 8,5 A. Kollega som la tangen rundt hele kabelen fikk 0,2 A — lavt restnivå pga asymmetri — og misforsto at maskinen trakk liten strøm. Feilen: hele kabelen ga kansellering.

⚠️ Typisk eksamensfelle
Kandidater velger «hele kabelen med begge ledere» fordi det virker praktisk og man slipper å skille lederne. Men motstående felt kansellerer — avlesningen er feil. Én leder = korrekt strøm.

Hvorfor de andre svarene er feil
• Hele kabelen med begge ledere — Hele kabelen med L og N inne i tangen gir kansellering av motstatte magnetfelt — avlesningen nærmer seg null og gir et fundamentalt feil bilde av faktisk strøm i kretsen.
• Kun PE — PE bærer feilstrøm, ikke normal arbeidsstrøm under normal drift. Tangmåling rundt PE alene gir null eller neglisjerbar avlesning i et feilfritt anlegg — ikke et meningsfullt mål av laststrøm.
• Kun jordspyd uten leder — Jordspyd utenfor bygget leder ikke normal arbeidsstrøm under drift. Tangmåling rundt jordspydforbindelsen gir ingen strømmåling relevant for lastanalyse med strømtang.

Huskeregel
Strømtang = én leder om gangen. Hele kabelen gir kansellering og feil avlesning.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Én leder om gangen","why_correct":"Strømtang (clamp meter) bruker elektromagnetisk induksjon rundt én strømførende leder for å måle strøm uten å bryte kretsen. Klemmer man tang rundt hele kabelen med både L og N inne, kansellerer de motstatte magnetfeltene hverandre — avlesningen blir nær null, helt feil. Én leder om gangen er eneste måte å få riktig avlesning på.","concept":"Dette betyr i praksis at tangen må omslutte nøyaktig én leder. Faseleder alene gir arbeidsstrøm i kretsen. Hele kabelen med L og N gir kansellering. PE alene gir kun feilstrøm i unntakssituasjoner, ikke normal arbeidsstrøm. Jordspyd uten leder gir ingen relevante avlesninger. Forstår man dette prinsippet, unngår man den vanligste feltfeilen.","practical":"Montøren skal måle strøm på en varmepumpe. Han åpner kabelkanalen, isolerer faseleder fra resten og legger tangen rundt den alene — avleser 8,5 A. Kollega som la tangen rundt hele kabelen fikk 0,2 A — lavt restnivå pga asymmetri — og misforsto at maskinen trakk liten strøm. Feilen: hele kabelen ga kansellering.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «hele kabelen med begge ledere» fordi det virker praktisk og man slipper å skille lederne. Men motstående felt kansellerer — avlesningen er feil. Én leder = korrekt strøm.","wrong_options":[{"option_text":"Hele kabelen med begge ledere","reason":"Hele kabelen med L og N inne i tangen gir kansellering av motstatte magnetfelt — avlesningen nærmer seg null og gir et fundamentalt feil bilde av faktisk strøm i kretsen."},{"option_text":"Kun PE","reason":"PE bærer feilstrøm, ikke normal arbeidsstrøm under normal drift. Tangmåling rundt PE alene gir null eller neglisjerbar avlesning i et feilfritt anlegg — ikke et meningsfullt mål av laststrøm."},{"option_text":"Kun jordspyd uten leder","reason":"Jordspyd utenfor bygget leder ikke normal arbeidsstrøm under drift. Tangmåling rundt jordspydforbindelsen gir ingen strømmåling relevant for lastanalyse med strømtang."}],"rule":"Strømtang = én leder om gangen. Hele kabelen gir kansellering og feil avlesning.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Én leder om gangen', true, 1),
    (q_id, 'B', 'Hele kabelen med begge ledere', false, 2),
    (q_id, 'C', 'Kun PE', false, 3),
    (q_id, 'D', 'Kun jordspyd uten leder', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'male-spenning-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/male-spenning-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Feil modus på multimeter ved spenning kan:',
    'Riktig svar: Gi farlig feil eller kortslutning

Hvorfor riktig svar er riktig
Multimeter i feil modus ved spenningmåling er en reell sikkerhetsfaktor. Ohms-modus har lav intern impedans — kobler man prober i stikkontakt i ohms-modus, kortslutter instrumentet kretsen. Ampere-modus er enda farligere — instrumentet er designet for lav impedans seriemåling og kan gi store strømmer og eksplosjon. Feil modus er en dokumentert årsak til instrumentsulykker.

Hva konseptet betyr
Dette betyr i praksis at bekreftelse av modus og måleområde er obligatorisk steg før enhver måling. V AC for vekselspenning, V DC for likestrøm. Velger man ohms- eller ampere-modus på live kurs, risikerer man kortslutning, sikringsbrenning i instrumentet, bogbrann og personskade. Gode rutiner forebygger dette.

Praktisk eksempel fra elektrikerfaget
Montøren skal måle spenning i en tavle. Han sjekker at multimeter står på V AC og 600 V-området, deretter plasserer han probene. En kollega som glemte å bytte fra Ω til V fikk gnist og ødelagt instrument da han berørte live skinne — dyr og farlig leksjon. Feil modus tar sekunder å unngå.

⚠️ Typisk eksamensfelle
Kandidater velger «alltid ufarlig» eller «ingen betydning» fordi de ikke har sett konsekvenser av feil modus. Feil modus har forårsaket ulykker. Bekreft alltid modus og område — det tar to sekunder.

Hvorfor de andre svarene er feil
• Alltid være ufarlig — Feil modus er aldri ufarlig — ohms-modus på live kurs er dokumentert farlig og kan gi kortslutning, instrumentskade og personskade. «Alltid ufarlig» er en farlig antakelse.
• Gi bedre resultat — Feil modus gir verken bedre avlesning eller bedre resultat — tvert imot, det er direkte farlig og gir meningsløse eller ufullstendige avlesninger som kan misforstås.
• Ikke ha betydning — Modus har svært stor betydning for sikkerhet og korrekthet. Det avgjør instrumentets interne impedans og dermed om det er trygt å koble til den aktuelle kretsen.

Huskeregel
Bekreft alltid modus (V AC/DC) og område FØR du setter probene på. To sekunder kan forhindre ulykke.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Gi farlig feil eller kortslutning","why_correct":"Multimeter i feil modus ved spenningmåling er en reell sikkerhetsfaktor. Ohms-modus har lav intern impedans — kobler man prober i stikkontakt i ohms-modus, kortslutter instrumentet kretsen. Ampere-modus er enda farligere — instrumentet er designet for lav impedans seriemåling og kan gi store strømmer og eksplosjon. Feil modus er en dokumentert årsak til instrumentsulykker.","concept":"Dette betyr i praksis at bekreftelse av modus og måleområde er obligatorisk steg før enhver måling. V AC for vekselspenning, V DC for likestrøm. Velger man ohms- eller ampere-modus på live kurs, risikerer man kortslutning, sikringsbrenning i instrumentet, bogbrann og personskade. Gode rutiner forebygger dette.","practical":"Montøren skal måle spenning i en tavle. Han sjekker at multimeter står på V AC og 600 V-området, deretter plasserer han probene. En kollega som glemte å bytte fra Ω til V fikk gnist og ødelagt instrument da han berørte live skinne — dyr og farlig leksjon. Feil modus tar sekunder å unngå.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «alltid ufarlig» eller «ingen betydning» fordi de ikke har sett konsekvenser av feil modus. Feil modus har forårsaket ulykker. Bekreft alltid modus og område — det tar to sekunder.","wrong_options":[{"option_text":"Alltid være ufarlig","reason":"Feil modus er aldri ufarlig — ohms-modus på live kurs er dokumentert farlig og kan gi kortslutning, instrumentskade og personskade. «Alltid ufarlig» er en farlig antakelse."},{"option_text":"Gi bedre resultat","reason":"Feil modus gir verken bedre avlesning eller bedre resultat — tvert imot, det er direkte farlig og gir meningsløse eller ufullstendige avlesninger som kan misforstås."},{"option_text":"Ikke ha betydning","reason":"Modus har svært stor betydning for sikkerhet og korrekthet. Det avgjør instrumentets interne impedans og dermed om det er trygt å koble til den aktuelle kretsen."}],"rule":"Bekreft alltid modus (V AC/DC) og område FØR du setter probene på. To sekunder kan forhindre ulykke.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Gi farlig feil eller kortslutning', true, 1),
    (q_id, 'B', 'Alltid være ufarlig', false, 2),
    (q_id, 'C', 'Gi bedre resultat', false, 3),
    (q_id, 'D', 'Ikke ha betydning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'male-spenning-strom';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/male-spenning-strom';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '0 V målt kan bety:',
    'Riktig svar: Spenningsløst eller åpen krets — må tolkes i sammenheng

Hvorfor riktig svar er riktig
0 V på multimeter kan bety spenningsløst anlegg — eller det kan bety åpen krets, defekt instrument, lavt batteri, eller at man har målt på feil punkt. Det er farlig å anta at 0 V alltid betyr trygt. FSE-regelverket krever verifikasjon med spenningsprøver og måling på alle poler — ikke bare en enkelt avlesning.

Hva konseptet betyr
Dette betyr i praksis at 0 V på én avlesning ikke er tilstrekkelig verifikasjon. En åpen kurs kan vise 0 V mellom L og N, men likevel ha 230 V mellom L og PE via en annen feil. Instrument med dårlig batteri kan vise 0 feilaktig. Korrekt prosedyre: spenningsprøver på L-N, L-PE og N-PE — alle tre skal vise 0 V.

Praktisk eksempel fra elektrikerfaget
Montøren måler 0 V mellom L og N etter avkobling — men sjekker også L-PE og N-PE med spenningsprøver. L-PE viser 115 V — spenning finnes likevel pga. feil i anlegget. Uten den ekstra kontrollen hadde han berørt spenningssatt del. 0 V i én måling = ikke nok.

⚠️ Typisk eksamensfelle
Kandidater velger «alltid trygt å berøre» ved 0 V. Men 0 V kan bety åpen krets — spenning kan finnes på andre poler. Alltid verifiser med spenningsprøver på alle tre kombinasjoner.

Hvorfor de andre svarene er feil
• Alltid trygt å berøre — 0 V betyr ikke automatisk trygt å berøre. Åpen krets kan gi 0 V på én polkombinasjon men fortsatt ha farlig spenning på en annen. Verifiser alltid med spenningsprøver på alle poler.
• Alltid kortslutning — 0 V er ikke kortslutning. Kortslutning gir høy strøm, og spenningen over kortslutningspunktet kollapser til nær null — men dette er en aktiv feiltilstand, ikke det samme som spenningsløs avspent kurs.
• Alltid jordfeil — 0 V indikerer ikke nødvendigvis jordfeil. Jordfeil gir differansestrøm, ikke nødvendigvis 0 V målt på noen lederkombinasjon — disse to tingene er ikke direkte knyttet til hverandre.

Huskeregel
0 V på én måling = ikke nok. Verifiser alltid med spenningsprøver på L-N, L-PE og N-PE. Alle tre skal vise 0 V.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Spenningsløst eller åpen krets — må tolkes i sammenheng","why_correct":"0 V på multimeter kan bety spenningsløst anlegg — eller det kan bety åpen krets, defekt instrument, lavt batteri, eller at man har målt på feil punkt. Det er farlig å anta at 0 V alltid betyr trygt. FSE-regelverket krever verifikasjon med spenningsprøver og måling på alle poler — ikke bare en enkelt avlesning.","concept":"Dette betyr i praksis at 0 V på én avlesning ikke er tilstrekkelig verifikasjon. En åpen kurs kan vise 0 V mellom L og N, men likevel ha 230 V mellom L og PE via en annen feil. Instrument med dårlig batteri kan vise 0 feilaktig. Korrekt prosedyre: spenningsprøver på L-N, L-PE og N-PE — alle tre skal vise 0 V.","practical":"Montøren måler 0 V mellom L og N etter avkobling — men sjekker også L-PE og N-PE med spenningsprøver. L-PE viser 115 V — spenning finnes likevel pga. feil i anlegget. Uten den ekstra kontrollen hadde han berørt spenningssatt del. 0 V i én måling = ikke nok.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «alltid trygt å berøre» ved 0 V. Men 0 V kan bety åpen krets — spenning kan finnes på andre poler. Alltid verifiser med spenningsprøver på alle tre kombinasjoner.","wrong_options":[{"option_text":"Alltid trygt å berøre","reason":"0 V betyr ikke automatisk trygt å berøre. Åpen krets kan gi 0 V på én polkombinasjon men fortsatt ha farlig spenning på en annen. Verifiser alltid med spenningsprøver på alle poler."},{"option_text":"Alltid kortslutning","reason":"0 V er ikke kortslutning. Kortslutning gir høy strøm, og spenningen over kortslutningspunktet kollapser til nær null — men dette er en aktiv feiltilstand, ikke det samme som spenningsløs avspent kurs."},{"option_text":"Alltid jordfeil","reason":"0 V indikerer ikke nødvendigvis jordfeil. Jordfeil gir differansestrøm, ikke nødvendigvis 0 V målt på noen lederkombinasjon — disse to tingene er ikke direkte knyttet til hverandre."}],"rule":"0 V på én måling = ikke nok. Verifiser alltid med spenningsprøver på L-N, L-PE og N-PE. Alle tre skal vise 0 V.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Spenningsløst eller åpen krets — må tolkes i sammenheng', true, 1),
    (q_id, 'B', 'Alltid trygt å berøre', false, 2),
    (q_id, 'C', 'Alltid kortslutning', false, 3),
    (q_id, 'D', 'Alltid jordfeil', false, 4);

  -- maleteknikk/isolasjonsmotstand
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjonsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/isolasjonsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Isolasjonsmotstand måles typisk i:',
    'Riktig svar: MΩ (megohm)

Hvorfor riktig svar er riktig
Isolasjonsmotstand er elektrisk motstand mellom ledere og jord, eller mellom ledere. God isolasjon motstår strøm svært effektivt — verdiene er i millioner ohm, altså megohm (MΩ). Et nytt anlegg bør typisk vise > 100 MΩ; NEK 400 setter nedre grense på minimum 1 MΩ. kW, km og Hz er for henholdsvis effekt, lengde og frekvens — helt irrelevante enheter her.

Hva konseptet betyr
Dette betyr i praksis at MΩ (megohm) = 1 000 000 Ω. Jo høyere MΩ-verdi, jo bedre isolasjon. Megger (isolasjonstester) måler og viser direkte i MΩ. Montøren dokumenterer MΩ-verdier per kurs i protokoll. Lav MΩ krever feilsøk. Enheten MΩ er grunnleggende kunnskap for alle som jobber med elektriske installasjoner.

Praktisk eksempel fra elektrikerfaget
Montøren kobler megger mellom L og PE på en ny kurs og trykker start. Displayet viser 450 MΩ — excellent isolasjon. En annen kurs viser 0,4 MΩ — under grensen, feilsøk kreves. Montøren noterer verdiene i protokoll med kursnummer, dato og signatur, og legger det ved samsvarserklæringen.

⚠️ Typisk eksamensfelle
Kandidater velger kW, km eller Hz fordi de er kjente enheter fra elektriker-verdenen. Isolasjonsmotstand måles alltid i MΩ — sjekk enheten i alternativene, ikke bare tallet.

Hvorfor de andre svarene er feil
• kW — kW (kilowatt) er effektenhet og beskriver energiomsetning per tidsenhet — ikke elektrisk motstand i isolasjon. Effekt og isolasjonsmotstand er to helt urelaterte størrelser.
• km — km (kilometer) er lengdeenhet for avstand og brukes i kabelberegninger for spenningsfall — fullstendig irrelevant som enhet for isolasjonsmotstand som alltid angis i MΩ.
• Hz — Hz (hertz) er frekvensenhet for vekselspenning og angir svingninger per sekund — ikke en motstandsenhet. Isolasjonsmotstand måles i MΩ, ikke i frekvens.

Huskeregel
Isolasjonsmotstand = MΩ (megohm). Høy MΩ = god isolasjon. Under 1 MΩ = feilsøk.

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/isolasjonsmotstand/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"MΩ (megohm)","why_correct":"Isolasjonsmotstand er elektrisk motstand mellom ledere og jord, eller mellom ledere. God isolasjon motstår strøm svært effektivt — verdiene er i millioner ohm, altså megohm (MΩ). Et nytt anlegg bør typisk vise > 100 MΩ; NEK 400 setter nedre grense på minimum 1 MΩ. kW, km og Hz er for henholdsvis effekt, lengde og frekvens — helt irrelevante enheter her.","concept":"Dette betyr i praksis at MΩ (megohm) = 1 000 000 Ω. Jo høyere MΩ-verdi, jo bedre isolasjon. Megger (isolasjonstester) måler og viser direkte i MΩ. Montøren dokumenterer MΩ-verdier per kurs i protokoll. Lav MΩ krever feilsøk. Enheten MΩ er grunnleggende kunnskap for alle som jobber med elektriske installasjoner.","practical":"Montøren kobler megger mellom L og PE på en ny kurs og trykker start. Displayet viser 450 MΩ — excellent isolasjon. En annen kurs viser 0,4 MΩ — under grensen, feilsøk kreves. Montøren noterer verdiene i protokoll med kursnummer, dato og signatur, og legger det ved samsvarserklæringen.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger kW, km eller Hz fordi de er kjente enheter fra elektriker-verdenen. Isolasjonsmotstand måles alltid i MΩ — sjekk enheten i alternativene, ikke bare tallet.","wrong_options":[{"option_text":"kW","reason":"kW (kilowatt) er effektenhet og beskriver energiomsetning per tidsenhet — ikke elektrisk motstand i isolasjon. Effekt og isolasjonsmotstand er to helt urelaterte størrelser."},{"option_text":"km","reason":"km (kilometer) er lengdeenhet for avstand og brukes i kabelberegninger for spenningsfall — fullstendig irrelevant som enhet for isolasjonsmotstand som alltid angis i MΩ."},{"option_text":"Hz","reason":"Hz (hertz) er frekvensenhet for vekselspenning og angir svingninger per sekund — ikke en motstandsenhet. Isolasjonsmotstand måles i MΩ, ikke i frekvens."}],"rule":"Isolasjonsmotstand = MΩ (megohm). Høy MΩ = god isolasjon. Under 1 MΩ = feilsøk.","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'MΩ (megohm)', true, 1),
    (q_id, 'B', 'kW', false, 2),
    (q_id, 'C', 'km', false, 3),
    (q_id, 'D', 'Hz', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjonsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/isolasjonsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Isolasjonsmåling utføres på:',
    'Riktig svar: Avspent kurs uten tilkoblet elektronikk

Hvorfor riktig svar er riktig
Isolasjonsmåling med megger utføres alltid på avspent kurs uten tilkoblet sensitiv elektronikk. Megger påfører 500 V DC testspenning — på et live anlegg ville dette vært livsfarlig. Sensitiv elektronikk som LED-drivere, frekvensomformere og styreenheter kan ødelegges av testspenningen og må kobles fra.

Hva konseptet betyr
Dette betyr i praksis at prosedyren for isolasjonsmåling alltid er: 1) Avspenn kursen (slå av vern). 2) Koble fra all sensitiv elektronikk. 3) Koble megger mellom ledere og jord. 4) Start test. 5) Dokumenter resultat. Live anlegg med alt tilkoblet er en kombinasjon av farlig og destruktiv — aldri gjøres.

Praktisk eksempel fra elektrikerfaget
Montøren skal måle isolasjon på en kurs med LED-belysning. Han slår av kursvernet, kobler løs LED-driverne fra klemme, kobler megger mellom L og PE og starter test. Uten frakoblingen ville 500 V ha brent LED-driverelektronikken. Med korrekt prosedyre er resultatet pålitelig og utstyret uskadet.

⚠️ Typisk eksamensfelle
Kandidater velger «live anlegg med alt tilkoblet» fordi de tenker at man måler anlegget «som det er i drift». Men megger-testspenning på live anlegg er farlig og ødelegger elektronikk — alltid avspenn og isoler sensitiv elektronikk.

Hvorfor de andre svarene er feil
• Live anlegg med alt tilkoblet — Live anlegg med tilkoblet utstyr er direkte farlig — megger 500 V på live kurs kan gi elektrisk støt til person og ødelegge all sensitiv elektronikk som styreenheter, LED-drivere og frekvensomformere.
• Kun under regn — Regn eller vær har ingen innvirkning på om kursen skal avspennes for måling. Isolasjonsmåling krever alltid fullstendig avspent kurs uansett utendørs forhold og årstid.
• Kun med spenning på — Spenning på under isolasjonsmåling er absolutt forbudt. Da adderes nettspenning og megger-testspenning og gir livsfarlig høy spenning som kan skade person og ødelegge instrument.

Huskeregel
Isolasjonsmåling = avspent kurs + sensitiv elektronikk frakoblet. Aldri live. Dokumenter resultatet.

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/isolasjonsmotstand/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Avspent kurs uten tilkoblet elektronikk","why_correct":"Isolasjonsmåling med megger utføres alltid på avspent kurs uten tilkoblet sensitiv elektronikk. Megger påfører 500 V DC testspenning — på et live anlegg ville dette vært livsfarlig. Sensitiv elektronikk som LED-drivere, frekvensomformere og styreenheter kan ødelegges av testspenningen og må kobles fra.","concept":"Dette betyr i praksis at prosedyren for isolasjonsmåling alltid er: 1) Avspenn kursen (slå av vern). 2) Koble fra all sensitiv elektronikk. 3) Koble megger mellom ledere og jord. 4) Start test. 5) Dokumenter resultat. Live anlegg med alt tilkoblet er en kombinasjon av farlig og destruktiv — aldri gjøres.","practical":"Montøren skal måle isolasjon på en kurs med LED-belysning. Han slår av kursvernet, kobler løs LED-driverne fra klemme, kobler megger mellom L og PE og starter test. Uten frakoblingen ville 500 V ha brent LED-driverelektronikken. Med korrekt prosedyre er resultatet pålitelig og utstyret uskadet.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «live anlegg med alt tilkoblet» fordi de tenker at man måler anlegget «som det er i drift». Men megger-testspenning på live anlegg er farlig og ødelegger elektronikk — alltid avspenn og isoler sensitiv elektronikk.","wrong_options":[{"option_text":"Live anlegg med alt tilkoblet","reason":"Live anlegg med tilkoblet utstyr er direkte farlig — megger 500 V på live kurs kan gi elektrisk støt til person og ødelegge all sensitiv elektronikk som styreenheter, LED-drivere og frekvensomformere."},{"option_text":"Kun under regn","reason":"Regn eller vær har ingen innvirkning på om kursen skal avspennes for måling. Isolasjonsmåling krever alltid fullstendig avspent kurs uansett utendørs forhold og årstid."},{"option_text":"Kun med spenning på","reason":"Spenning på under isolasjonsmåling er absolutt forbudt. Da adderes nettspenning og megger-testspenning og gir livsfarlig høy spenning som kan skade person og ødelegge instrument."}],"rule":"Isolasjonsmåling = avspent kurs + sensitiv elektronikk frakoblet. Aldri live. Dokumenter resultatet.","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Avspent kurs uten tilkoblet elektronikk', true, 1),
    (q_id, 'B', 'Live anlegg med alt tilkoblet', false, 2),
    (q_id, 'C', 'Kun under regn', false, 3),
    (q_id, 'D', 'Kun med spenning på', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjonsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/isolasjonsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Lav isolasjonsmotstand indikerer:',
    'Riktig svar: Mulig feil i isolasjon — fare for jordfeil

Hvorfor riktig svar er riktig
Lav isolasjonsmotstand — typisk under 1 MΩ — er et alvorlig teknisk funn som indikerer at isolasjonen er svekket, fuktskadet eller mekanisk skadet. Konsekvensene kan være jordfeil, lekkasjestrøm, brann eller elektrisk sjokk. Anlegget skal ikke settes i drift med lav isolasjon — feilsøk og utbedring er obligatorisk.

Hva konseptet betyr
Dette betyr i praksis at lav MΩ aldri er «perfekt» og aldri kun kosmetisk. Isolasjon degraderes av alder, fukt, termisk stress og mekanisk skade. Lav isolasjonsmotstand øker lekkasjestrøm som kan utløse RCD unødvendig, men er også direkte brann- og sjokkrisiko ved mer alvorlig svikt. NEK 400 setter minimum 1 MΩ for nye anlegg.

Praktisk eksempel fra elektrikerfaget
Montøren måler isolasjon i en gammel kjellerkurs og får 0,3 MΩ. Han feilsøker: sjekker for fukt i kabler, løse tilkoblinger og skadet kabelisolasjon. Finner fuktig kabel bak gammel veggpanel — bytter kabelen, måler på nytt og får 250 MΩ. Først da er det forsvarlig å sette kursen i drift igjen.

⚠️ Typisk eksamensfelle
Kandidater velger «perfekt anlegg» eller «kosmetisk feil» fordi lavt tall kan misforstås som «nesten null = bra». Men lav MΩ er dårlig — høy MΩ er bra. Tenk: motstand mot lekkasjestrøm — mer er bedre.

Hvorfor de andre svarene er feil
• Perfekt anlegg alltid — Lav MΩ er det stikk motsatte av perfekt anlegg. Det er et alvorlig teknisk funn som indikerer isolasjonssvikt og krever feilsøk og utbedring før kursen settes i drift.
• Kun kosmetisk feil — Isolasjonsfeil er på ingen måte kosmetisk — det er en sikkerhetskritisk feil med direkte potensiale for jordfeil, uønsket RCD-utløsning, brann og elektrisk sjokk.
• Ingen betydning — Lav isolasjon har stor og umiddelbar praktisk betydning for jordfeilrisiko, RCD-utløsningsrisiko og brannsikkerhet. Det er aldri uten konsekvenser og skal alltid følges opp.

Huskeregel
Lav MΩ = isolasjonsfeil — feilsøk og utbedre FØR idrift. Høy MΩ = god isolasjon.

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K15","seed_key":"maleteknikk/isolasjonsmotstand/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Mulig feil i isolasjon — fare for jordfeil","why_correct":"Lav isolasjonsmotstand — typisk under 1 MΩ — er et alvorlig teknisk funn som indikerer at isolasjonen er svekket, fuktskadet eller mekanisk skadet. Konsekvensene kan være jordfeil, lekkasjestrøm, brann eller elektrisk sjokk. Anlegget skal ikke settes i drift med lav isolasjon — feilsøk og utbedring er obligatorisk.","concept":"Dette betyr i praksis at lav MΩ aldri er «perfekt» og aldri kun kosmetisk. Isolasjon degraderes av alder, fukt, termisk stress og mekanisk skade. Lav isolasjonsmotstand øker lekkasjestrøm som kan utløse RCD unødvendig, men er også direkte brann- og sjokkrisiko ved mer alvorlig svikt. NEK 400 setter minimum 1 MΩ for nye anlegg.","practical":"Montøren måler isolasjon i en gammel kjellerkurs og får 0,3 MΩ. Han feilsøker: sjekker for fukt i kabler, løse tilkoblinger og skadet kabelisolasjon. Finner fuktig kabel bak gammel veggpanel — bytter kabelen, måler på nytt og får 250 MΩ. Først da er det forsvarlig å sette kursen i drift igjen.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «perfekt anlegg» eller «kosmetisk feil» fordi lavt tall kan misforstås som «nesten null = bra». Men lav MΩ er dårlig — høy MΩ er bra. Tenk: motstand mot lekkasjestrøm — mer er bedre.","wrong_options":[{"option_text":"Perfekt anlegg alltid","reason":"Lav MΩ er det stikk motsatte av perfekt anlegg. Det er et alvorlig teknisk funn som indikerer isolasjonssvikt og krever feilsøk og utbedring før kursen settes i drift."},{"option_text":"Kun kosmetisk feil","reason":"Isolasjonsfeil er på ingen måte kosmetisk — det er en sikkerhetskritisk feil med direkte potensiale for jordfeil, uønsket RCD-utløsning, brann og elektrisk sjokk."},{"option_text":"Ingen betydning","reason":"Lav isolasjon har stor og umiddelbar praktisk betydning for jordfeilrisiko, RCD-utløsningsrisiko og brannsikkerhet. Det er aldri uten konsekvenser og skal alltid følges opp."}],"rule":"Lav MΩ = isolasjonsfeil — feilsøk og utbedre FØR idrift. Høy MΩ = god isolasjon.","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K15"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Mulig feil i isolasjon — fare for jordfeil', true, 1),
    (q_id, 'B', 'Perfekt anlegg alltid', false, 2),
    (q_id, 'C', 'Kun kosmetisk feil', false, 3),
    (q_id, 'D', 'Ingen betydning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'isolasjonsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/isolasjonsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Resultat av isolasjonsmåling skal:',
    'Riktig svar: Dokumenteres

Hvorfor riktig svar er riktig
Isolasjonsmålinger skal dokumenteres i måleprotokoll som legges ved samsvarserklæringen. Dette er krav i internkontroll og NEK 400. Dokumentasjon gir sporbarhet: ved hendelse, klage eller tilsyn kan man vise hva som ble målt, av hvem og når. Kun muntlig eller ingen dokumentasjon er ikke akseptabelt.

Hva konseptet betyr
Dette betyr i praksis at måleprotokoll er juridisk og faglig dokumentasjon av at verifikasjon er utført. Protokollen skal inneholde: kursnummer, måledato, instrument brukt, MΩ-verdi, og montørens signatur. Samsvarserklæringen er ugyldig uten dokumenterte målinger. Glemmer man dette, mister man sporbarhet og bryter internkontrollkrav.

Praktisk eksempel fra elektrikerfaget
Montøren avslutter installasjon i en enebolig. Han fyller ut måleprotokoll for alle 12 kurser med MΩ-verdier, signerer og gir kopi til kunden med samsvarserklæringen. To år senere oppstår en jordfeil — med protokollen kan man dokumentere at isolasjonen var god ved overtakelse og feilen er ny. Uten protokoll er bevisbyrden uklar.

⚠️ Typisk eksamensfelle
Kandidater velger «glemmes» eller «kun muntlig» fordi dokumentasjon virker byråkratisk. Men uten skriftlig protokoll har man ingen sporbarhet — det er brudd på internkontrollkrav og NEK 400. Dokumentasjon er obligatorisk, ikke valgfritt.

Hvorfor de andre svarene er feil
• Glemmes — Glemme resultatene bryter sporbarhetskrav og gjør verifikasjonen rettslig ubrukelig ved tvist eller hendelse. Målinger som ikke dokumenteres skriftlig, eksisterer ikke som faglig bevis.
• Aldri noteres — Aldri notere måleresultater er direkte i strid med NEK 400 og internkontrollkrav. Verifikasjon uten skriftlig dokumentasjon er en alvorlig mangel i fagarbeidet.
• Kun sies muntlig uten logg — Kun muntlig uten logg gir absolutt ingen sporbarhet ved tvist, forsikringssak, klage eller tilsyn. Skriftlig signert protokoll er obligatorisk del av leveransen.

Huskeregel
Isolasjonsmåling = dokumenter alltid i protokoll. Kurs, dato, MΩ-verdi, signatur. Legges ved samsvarserklæring.

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/isolasjonsmotstand/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Dokumenteres","why_correct":"Isolasjonsmålinger skal dokumenteres i måleprotokoll som legges ved samsvarserklæringen. Dette er krav i internkontroll og NEK 400. Dokumentasjon gir sporbarhet: ved hendelse, klage eller tilsyn kan man vise hva som ble målt, av hvem og når. Kun muntlig eller ingen dokumentasjon er ikke akseptabelt.","concept":"Dette betyr i praksis at måleprotokoll er juridisk og faglig dokumentasjon av at verifikasjon er utført. Protokollen skal inneholde: kursnummer, måledato, instrument brukt, MΩ-verdi, og montørens signatur. Samsvarserklæringen er ugyldig uten dokumenterte målinger. Glemmer man dette, mister man sporbarhet og bryter internkontrollkrav.","practical":"Montøren avslutter installasjon i en enebolig. Han fyller ut måleprotokoll for alle 12 kurser med MΩ-verdier, signerer og gir kopi til kunden med samsvarserklæringen. To år senere oppstår en jordfeil — med protokollen kan man dokumentere at isolasjonen var god ved overtakelse og feilen er ny. Uten protokoll er bevisbyrden uklar.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «glemmes» eller «kun muntlig» fordi dokumentasjon virker byråkratisk. Men uten skriftlig protokoll har man ingen sporbarhet — det er brudd på internkontrollkrav og NEK 400. Dokumentasjon er obligatorisk, ikke valgfritt.","wrong_options":[{"option_text":"Glemmes","reason":"Glemme resultatene bryter sporbarhetskrav og gjør verifikasjonen rettslig ubrukelig ved tvist eller hendelse. Målinger som ikke dokumenteres skriftlig, eksisterer ikke som faglig bevis."},{"option_text":"Aldri noteres","reason":"Aldri notere måleresultater er direkte i strid med NEK 400 og internkontrollkrav. Verifikasjon uten skriftlig dokumentasjon er en alvorlig mangel i fagarbeidet."},{"option_text":"Kun sies muntlig uten logg","reason":"Kun muntlig uten logg gir absolutt ingen sporbarhet ved tvist, forsikringssak, klage eller tilsyn. Skriftlig signert protokoll er obligatorisk del av leveransen."}],"rule":"Isolasjonsmåling = dokumenter alltid i protokoll. Kurs, dato, MΩ-verdi, signatur. Legges ved samsvarserklæring.","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Dokumenteres', true, 1),
    (q_id, 'B', 'Glemmes', false, 2),
    (q_id, 'C', 'Aldri noteres', false, 3),
    (q_id, 'D', 'Kun sies muntlig uten logg', false, 4);

  -- maleteknikk/jordingsmotstand
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/jordingsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Formålet med jordingsmåling er å verifisere:',
    'Riktig svar: At feilstrøm har vei til jord slik at vern utløser

Hvorfor riktig svar er riktig
Jordingsmåling (loop impedance-test) verifiserer at det finnes en tilstrekkelig lav impedanssvei for feilstrøm tilbake til transformatoren via PE. Uten dette vil ikke automatsikringen utløse raskt nok ved jordfeil. Lav loop impedance = høy feilstrøm = rask utkobling. Dette er fundamentalt for sikkerheten i TN-anlegget.

Hva konseptet betyr
Dette betyr i praksis at TN-systemets sikkerhet avhenger av at feilstrøm kan flyte fritt tilbake via PE. Høy jordingsmotstand eller lang, tynn PE-leder øker impedansen og reduserer feilstrøm. Vernet utløser kanskje ikke innen kravtid, og spenningssatte kapsler kan forbli farlig spenningssatte i sekunder. Spenning, effekt og lux er urelaterte målinger.

Praktisk eksempel fra elektrikerfaget
Montøren måler loop impedance på stikkontakt med loop-tester og får 0,45 Ω. Han beregner forventet kortslutningsstrøm: 230/0,45 = 511 A — godt over B16-automatens magnetiske utløsergrense på 80 A. Vernet vil utløse raskt. Dårlig jordingsforbindelse gir høyere impedans og kan føre til at vernet ikke utløser i tide.

⚠️ Typisk eksamensfelle
Kandidater velger «spenning på fase» fordi jordingsmåling høres ut som noe med jord og spenning. Jordingsmåling handler om feilstrøm og vernutløsning — ikke om å avlese nettspenning.

Hvorfor de andre svarene er feil
• Kun spenning på fase — Spenning på fase måles med multimeter på stikkontakt — en helt annen måleopgave enn jordingsmåling som verifiserer at feilstrøm har lav impedansvei tilbake for å utløse vernet.
• Kun effektforbruk — Effektforbruk beregnes fra P = U × I og er driftsdata for energianalyse — ikke verifikasjon av jordingssystemets evne til å sikre rask vernutløsning ved jordfeil.
• Kun belysningsnivå — Belysningsnivå måles i lux med luxmeter og tilhører lysplanlegging — absolutt ikke relevant for jordingsmåling som handler om elektrisk impedans og vernets utløsningsevne.

Huskeregel
Jordingsmåling = verifiser at feilstrøm har lav impedansvei tilbake, slik at vernet utløser i tide ved jordfeil.

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/jordingsmotstand/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"At feilstrøm har vei til jord slik at vern utløser","why_correct":"Jordingsmåling (loop impedance-test) verifiserer at det finnes en tilstrekkelig lav impedanssvei for feilstrøm tilbake til transformatoren via PE. Uten dette vil ikke automatsikringen utløse raskt nok ved jordfeil. Lav loop impedance = høy feilstrøm = rask utkobling. Dette er fundamentalt for sikkerheten i TN-anlegget.","concept":"Dette betyr i praksis at TN-systemets sikkerhet avhenger av at feilstrøm kan flyte fritt tilbake via PE. Høy jordingsmotstand eller lang, tynn PE-leder øker impedansen og reduserer feilstrøm. Vernet utløser kanskje ikke innen kravtid, og spenningssatte kapsler kan forbli farlig spenningssatte i sekunder. Spenning, effekt og lux er urelaterte målinger.","practical":"Montøren måler loop impedance på stikkontakt med loop-tester og får 0,45 Ω. Han beregner forventet kortslutningsstrøm: 230/0,45 = 511 A — godt over B16-automatens magnetiske utløsergrense på 80 A. Vernet vil utløse raskt. Dårlig jordingsforbindelse gir høyere impedans og kan føre til at vernet ikke utløser i tide.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «spenning på fase» fordi jordingsmåling høres ut som noe med jord og spenning. Jordingsmåling handler om feilstrøm og vernutløsning — ikke om å avlese nettspenning.","wrong_options":[{"option_text":"Kun spenning på fase","reason":"Spenning på fase måles med multimeter på stikkontakt — en helt annen måleopgave enn jordingsmåling som verifiserer at feilstrøm har lav impedansvei tilbake for å utløse vernet."},{"option_text":"Kun effektforbruk","reason":"Effektforbruk beregnes fra P = U × I og er driftsdata for energianalyse — ikke verifikasjon av jordingssystemets evne til å sikre rask vernutløsning ved jordfeil."},{"option_text":"Kun belysningsnivå","reason":"Belysningsnivå måles i lux med luxmeter og tilhører lysplanlegging — absolutt ikke relevant for jordingsmåling som handler om elektrisk impedans og vernets utløsningsevne."}],"rule":"Jordingsmåling = verifiser at feilstrøm har lav impedansvei tilbake, slik at vernet utløser i tide ved jordfeil.","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'At feilstrøm har vei til jord slik at vern utløser', true, 1),
    (q_id, 'B', 'Kun spenning på fase', false, 2),
    (q_id, 'C', 'Kun effektforbruk', false, 3),
    (q_id, 'D', 'Kun belysningsnivå', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/jordingsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'PE-leder er:',
    'Riktig svar: Beskyttelsesjord

Hvorfor riktig svar er riktig
PE-leder (Protective Earth) er beskyttelsesjordens leder i anlegget. Den er ikke en arbeidsleder — den fører ikke normal driftsstrøm. PE kobler alle metalliske kapsler og utsatt-for-berøring-deler til jord. Ved jordfeil leder PE feilstrømmen trygt tilbake slik at vern utløser og kapslingen ikke forblir spenningssatt. Forveksling av PE og N er livsfarlig.

Hva konseptet betyr
Dette betyr i praksis at PE skiller seg fra N (nøytral) på et viktig punkt: N bærer planlagt returstrøm under normal drift; PE bærer kun feilstrøm. Under normal drift er PE-strøm neglisjerbar. Grønngul farge i Norge. PEN kombinerer begge — brukes i TN-C frem til splitting i boligen. PE-leder skal aldri brytes eller brukes som faseerstatning.

Praktisk eksempel fra elektrikerfaget
Montøren kobler tre-lederkabel i stikkontakt: brun til L, blå til N, grønngul til PE-klemme. PE kobles videre til metallkappen på kontakten. Hvis vaskemaskinen kobles til og isolasjonssvikt oppstår, går strøm via PE og automaten utløser. Uten PE ville kabinettet stå spenningssatt — berøringsfaren ville vært stor.

⚠️ Typisk eksamensfelle
Kandidater forveksler PE med N fordi begge er «tilbakegående» ledere. Men N bærer arbeidstrøm; PE kun feilstrøm. Grønngul farge er alltid PE — blå er N. Kobles disse feil, er anlegget livsfarlig.

Hvorfor de andre svarene er feil
• Faseleder — Faseleder (L) bærer arbeidsstrøm fra nettet til forbrukeren — PE er jordforbindelsen for sikkerhetsbeskyttelse og bærer ikke arbeidsstrøm under normal drift.
• Nøytralleder som bærer arbeidstrøm — Nøytral (N) bærer planlagt returstrøm under normal drift og er en arbeidsleder. PE derimot bærer kun feilstrøm ved svikt i isolasjonen — de to har helt ulike funksjoner i anlegget.
• Signalleder for styring — Signalleder for styring, f.eks. busskommunikasjon (KNX, Modbus), er lavspent lavstrøm-leder for dataoverføring mellom komponenter. PE er kraftelektrikk-jording for personbeskyttelse — fundamentalt forskjellige roller og kabeltyper.

Huskeregel
PE = beskyttelsesjord — grønngul. Bærer ikke arbeidsstrøm, kun feilstrøm. Aldri forveksle med N (blå).

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maleteknikk/jordingsmotstand/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Beskyttelsesjord","why_correct":"PE-leder (Protective Earth) er beskyttelsesjordens leder i anlegget. Den er ikke en arbeidsleder — den fører ikke normal driftsstrøm. PE kobler alle metalliske kapsler og utsatt-for-berøring-deler til jord. Ved jordfeil leder PE feilstrømmen trygt tilbake slik at vern utløser og kapslingen ikke forblir spenningssatt. Forveksling av PE og N er livsfarlig.","concept":"Dette betyr i praksis at PE skiller seg fra N (nøytral) på et viktig punkt: N bærer planlagt returstrøm under normal drift; PE bærer kun feilstrøm. Under normal drift er PE-strøm neglisjerbar. Grønngul farge i Norge. PEN kombinerer begge — brukes i TN-C frem til splitting i boligen. PE-leder skal aldri brytes eller brukes som faseerstatning.","practical":"Montøren kobler tre-lederkabel i stikkontakt: brun til L, blå til N, grønngul til PE-klemme. PE kobles videre til metallkappen på kontakten. Hvis vaskemaskinen kobles til og isolasjonssvikt oppstår, går strøm via PE og automaten utløser. Uten PE ville kabinettet stå spenningssatt — berøringsfaren ville vært stor.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater forveksler PE med N fordi begge er «tilbakegående» ledere. Men N bærer arbeidstrøm; PE kun feilstrøm. Grønngul farge er alltid PE — blå er N. Kobles disse feil, er anlegget livsfarlig.","wrong_options":[{"option_text":"Faseleder","reason":"Faseleder (L) bærer arbeidsstrøm fra nettet til forbrukeren — PE er jordforbindelsen for sikkerhetsbeskyttelse og bærer ikke arbeidsstrøm under normal drift."},{"option_text":"Nøytralleder som bærer arbeidstrøm","reason":"Nøytral (N) bærer planlagt returstrøm under normal drift og er en arbeidsleder. PE derimot bærer kun feilstrøm ved svikt i isolasjonen — de to har helt ulike funksjoner i anlegget."},{"option_text":"Signalleder for styring","reason":"Signalleder for styring, f.eks. busskommunikasjon (KNX, Modbus), er lavspent lavstrøm-leder for dataoverføring mellom komponenter. PE er kraftelektrikk-jording for personbeskyttelse — fundamentalt forskjellige roller og kabeltyper."}],"rule":"PE = beskyttelsesjord — grønngul. Bærer ikke arbeidsstrøm, kun feilstrøm. Aldri forveksle med N (blå).","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Beskyttelsesjord', true, 1),
    (q_id, 'B', 'Faseleder', false, 2),
    (q_id, 'C', 'Nøytralleder som bærer arbeidstrøm', false, 3),
    (q_id, 'D', 'Signalleder for styring', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/jordingsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Jordingsmåling er del av:',
    'Riktig svar: Verifikasjon ved ferdigstillelse/feilsøking

Hvorfor riktig svar er riktig
Jordingsmåling er en obligatorisk del av verifikasjonen ved ferdigstillelse av nye anlegg og ved feilsøking av driftsfeil. Visuell kontroll alene kan ikke bekrefte at impedansen er lav nok for rask utkobling. Feltmåling med loop-tester og jordingsmåler er det eneste som gir faktisk, dokumenterbar bekreftelse på at jordingssystemet fungerer som det skal.

Hva konseptet betyr
Dette betyr i praksis at verifikasjon (K14/K15) alltid inneholder tre elementer: visuell inspeksjon, funksjonsprøving og instrumentell måling. Jordingsmåling er instrumentell måling — den kan ikke erstattes av visuell kontroll eller prosjekteringsberegninger alene. Feilsøking av RCD som ikke utløser, løs PE-forbindelse eller dårlig jordspyd krever måling.

Praktisk eksempel fra elektrikerfaget
Montøren fullfører ny enebolig. I verifikasjonsprotokollen dokumenterer han: visuell kontroll av PE-forbindelser, kontinuitetstest på alle PE-ledere, loop impedance-måling på representative uttak. Alt dokumenteres og legges ved samsvarserklæringen. Uten feltmåling kan anlegget se riktig ut, men ha for høy loop impedance som gjør at vernet ikke utløser i tide.

⚠️ Typisk eksamensfelle
Kandidater velger «kun visuell kontroll» eller «kun prosjektering» fordi disse høres fornuftige ut. Men jordingsmåling krever faktisk instrumentell måling i felt — det er ikke valgfritt og kan ikke erstattes av beregning eller øyetest.

Hvorfor de andre svarene er feil
• Kun visuell kontroll av kabel farge — Visuell kontroll av kabelfarger bekrefter korrekt kobling, men sier absolutt ingenting om faktisk loop impedanse. Jordingsmåling krever instrument og feltmåling — ikke øye og farge.
• Kun prosjekteringsfase uten feltmåling — Prosjekteringsberegninger er teoretiske estimater basert på antakelser om kabeldata og jordkvalitet — de kan ikke bekrefte faktisk installert jordingskvalitet. Kun feltmåling gir dette.
• Kun intern revisjon uten teknisk måling — Intern revisjon uten teknisk måling er administrativ og dokumentasjonsmessig kontroll — den erstatter absolutt ikke instrumentell verifikasjon av at jordingssystemet faktisk fungerer som krevd.

Huskeregel
Jordingsmåling = obligatorisk feltmåling ved ferdigstillelse og feilsøking. Visuell kontroll og prosjektering er ikke nok.

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/jordingsmotstand/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Verifikasjon ved ferdigstillelse/feilsøking","why_correct":"Jordingsmåling er en obligatorisk del av verifikasjonen ved ferdigstillelse av nye anlegg og ved feilsøking av driftsfeil. Visuell kontroll alene kan ikke bekrefte at impedansen er lav nok for rask utkobling. Feltmåling med loop-tester og jordingsmåler er det eneste som gir faktisk, dokumenterbar bekreftelse på at jordingssystemet fungerer som det skal.","concept":"Dette betyr i praksis at verifikasjon (K14/K15) alltid inneholder tre elementer: visuell inspeksjon, funksjonsprøving og instrumentell måling. Jordingsmåling er instrumentell måling — den kan ikke erstattes av visuell kontroll eller prosjekteringsberegninger alene. Feilsøking av RCD som ikke utløser, løs PE-forbindelse eller dårlig jordspyd krever måling.","practical":"Montøren fullfører ny enebolig. I verifikasjonsprotokollen dokumenterer han: visuell kontroll av PE-forbindelser, kontinuitetstest på alle PE-ledere, loop impedance-måling på representative uttak. Alt dokumenteres og legges ved samsvarserklæringen. Uten feltmåling kan anlegget se riktig ut, men ha for høy loop impedance som gjør at vernet ikke utløser i tide.","exam_trap":"⚠️ **Typisk eksamensfelle:** Kandidater velger «kun visuell kontroll» eller «kun prosjektering» fordi disse høres fornuftige ut. Men jordingsmåling krever faktisk instrumentell måling i felt — det er ikke valgfritt og kan ikke erstattes av beregning eller øyetest.","wrong_options":[{"option_text":"Kun visuell kontroll av kabel farge","reason":"Visuell kontroll av kabelfarger bekrefter korrekt kobling, men sier absolutt ingenting om faktisk loop impedanse. Jordingsmåling krever instrument og feltmåling — ikke øye og farge."},{"option_text":"Kun prosjekteringsfase uten feltmåling","reason":"Prosjekteringsberegninger er teoretiske estimater basert på antakelser om kabeldata og jordkvalitet — de kan ikke bekrefte faktisk installert jordingskvalitet. Kun feltmåling gir dette."},{"option_text":"Kun intern revisjon uten teknisk måling","reason":"Intern revisjon uten teknisk måling er administrativ og dokumentasjonsmessig kontroll — den erstatter absolutt ikke instrumentell verifikasjon av at jordingssystemet faktisk fungerer som krevd."}],"rule":"Jordingsmåling = obligatorisk feltmåling ved ferdigstillelse og feilsøking. Visuell kontroll og prosjektering er ikke nok.","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Verifikasjon ved ferdigstillelse/feilsøking', true, 1),
    (q_id, 'B', 'Kun visuell kontroll av kabel farge', false, 2),
    (q_id, 'C', 'Kun prosjekteringsfase uten feltmåling', false, 3),
    (q_id, 'D', 'Kun intern revisjon uten teknisk måling', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jordingsmotstand';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/jordingsmotstand';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Dårlig jordforbindelse kan gi:',
    'Riktig svar: At feilbeskyttelse ikke fungerer tilstrekkelig raskt

Hvorfor riktig svar er riktig
Dårlig jordforbindelse gir høy impedans i feilstrømkretsen. Det betyr at når noe går galt — for eksempel isolasjon svikter på en vaskemaskin — får ikke feilstrømmen rask nok vei tilbake, og vernet utløser for sent eller ikke i det hele tatt. Da kan kapslinger stå spenningssatte lenge nok til å skade eller drepe. Lavere strømregning og bedre isolasjon er helt irrelevant for denne sammenhengen.

Hva konseptet betyr
TN-systemet forutsetter lav impedans hele veien fra feilpunktet, gjennom PE og tilbake til transformatoren. Dårlig jordspyd, korrosjon i klemmer, løs PE-leder eller for høy loop impedance svekker feilbeskyttelsen alvorlig. Utløsningstiden for automaten økes kraftig — og personen som tilfeldigvis berører det feilede utstyret kan få et fatalt sjokk.

Praktisk eksempel fra elektrikerfaget
Montøren sjekker et eldre anlegg med rustent jordspyd. Loop impedance-måleren viser 8 Ω — langt over grensen for at B16 skal utløse innen kravtid. Montøren bytter jordspyd, strammer PE-klemmer og måler på nytt til under 1 Ω. Uten denne jobben ville personvernet ikke fungert.

⚠️ Typisk eksamensfelle
Alternativene «lavere regning» og «ingen konsekvens» frister fordi de høres rimelige ut. Men jordingskvalitet påvirker kun feilbeskyttelsen — ikke kostnader eller isolasjonstilstand. Dårlig jord kan gjøre hele feilbeskyttelsen virkningsløs.

Hvorfor de andre svarene er feil
• Lavere regning alltid — Lavere strømregning har ingen sammenheng med jordingskvalitet. Jordingssystemet bruker ikke strøm i normal drift og påvirker ikke forbruket.
• Bedre isolasjon — Dårlig jord svekker feilbeskyttelsen — det forbedrer ikke isolasjonen. Isolasjonsmotstand og jordingskvalitet er to uavhengige egenskaper.
• Ingen konsekvens — Dårlig jordforbindelse har svært alvorlig konsekvens — feilbeskyttelsen kan slutte å virke, og person kan dø av elektrisk sjokk.

Huskeregel
Hvis jordspydet er dårlig eller PE er løs, kan automaten la det gå sekunder — eller aldri løse ut — ved jordfeil. Mål loop impedance og bytt jordspyd ved for høy verdi.

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maleteknikk/jordingsmotstand/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"At feilbeskyttelse ikke fungerer tilstrekkelig raskt","why_correct":"Dårlig jordforbindelse gir høy impedans i feilstrømkretsen. Det betyr at når noe går galt — for eksempel isolasjon svikter på en vaskemaskin — får ikke feilstrømmen rask nok vei tilbake, og vernet utløser for sent eller ikke i det hele tatt. Da kan kapslinger stå spenningssatte lenge nok til å skade eller drepe. Lavere strømregning og bedre isolasjon er helt irrelevant for denne sammenhengen.","concept":"TN-systemet forutsetter lav impedans hele veien fra feilpunktet, gjennom PE og tilbake til transformatoren. Dårlig jordspyd, korrosjon i klemmer, løs PE-leder eller for høy loop impedance svekker feilbeskyttelsen alvorlig. Utløsningstiden for automaten økes kraftig — og personen som tilfeldigvis berører det feilede utstyret kan få et fatalt sjokk.","practical":"Montøren sjekker et eldre anlegg med rustent jordspyd. Loop impedance-måleren viser 8 Ω — langt over grensen for at B16 skal utløse innen kravtid. Montøren bytter jordspyd, strammer PE-klemmer og måler på nytt til under 1 Ω. Uten denne jobben ville personvernet ikke fungert.","exam_trap":"⚠️ **Typisk eksamensfelle:** Alternativene «lavere regning» og «ingen konsekvens» frister fordi de høres rimelige ut. Men jordingskvalitet påvirker kun feilbeskyttelsen — ikke kostnader eller isolasjonstilstand. Dårlig jord kan gjøre hele feilbeskyttelsen virkningsløs.","wrong_options":[{"option_text":"Lavere regning alltid","reason":"Lavere strømregning har ingen sammenheng med jordingskvalitet. Jordingssystemet bruker ikke strøm i normal drift og påvirker ikke forbruket."},{"option_text":"Bedre isolasjon","reason":"Dårlig jord svekker feilbeskyttelsen — det forbedrer ikke isolasjonen. Isolasjonsmotstand og jordingskvalitet er to uavhengige egenskaper."},{"option_text":"Ingen konsekvens","reason":"Dårlig jordforbindelse har svært alvorlig konsekvens — feilbeskyttelsen kan slutte å virke, og person kan dø av elektrisk sjokk."}],"rule":"Hvis jordspydet er dårlig eller PE er løs, kan automaten la det gå sekunder — eller aldri løse ut — ved jordfeil. Mål loop impedance og bytt jordspyd ved for høy verdi.","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'At feilbeskyttelse ikke fungerer tilstrekkelig raskt', true, 1),
    (q_id, 'B', 'Lavere regning alltid', false, 2),
    (q_id, 'C', 'Bedre isolasjon', false, 3),
    (q_id, 'D', 'Ingen konsekvens', false, 4);

  -- maleteknikk/sikker-maling
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'sikker-maling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/sikker-maling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Før berøring av anlegg etter avspenning skal du:',
    'Riktig svar: Verifisere spenningsløst med spenningsprøver

Hvorfor riktig svar er riktig
Etter avspenning av en kurs er det ikke nok å se at bryteren er slått av. Kabelen kan være feil merket, en kollega kan ha koblet inn igjen uten å si fra, eller det kan være spenning fra annen retning. Spenningsprøver gir deg bevis — ikke antakelser — om at lederen er trygg å ta på.

Hva konseptet betyr
Spenningsprøver er det siste sikkerhetsnettet i FSE-prosessen. Du skal måle mellom alle kombinasjoner: L-N, L-PE og N-PE — alle tre skal vise 0 V. To-polet instrument er obligatorisk fordi et pol ikke er nok. Kun etter at alle kombinasjoner er verifisert spenningsløse, kan du starte arbeid.

Praktisk eksempel fra elektrikerfaget
Montøren skal bytte en stikkontakt. Han kobler fra B16 i tavlen, låser med LOTO, og tester deretter L-N, L-PE og N-PE med spenningsprøver — alle viser 0 V. Først da åpner han boks og starter arbeid. Kollegaen hans som bare «sjekket bryteren» ble utsatt for strøm da en annen kurs gikk til samme boks.

⚠️ Typisk eksamensfelle
«Anta spenningsløst» og «spørre kollega» virker som en rask løsning i eksamenssituasjonen. Men disse metodene har forårsaket dødsulykker i virkeligheten. Spenningsprøver er ikke valgfritt — det er obligatorisk i alle situasjoner.

Hvorfor de andre svarene er feil
• Anta spenningsløst — Å anta spenningsløst etter avspenning bryter direkte med FSE. Kabelen kan ha spenning fra annen kilde, feil merking eller etter gjeninnkobling av kollega.
• Kun se på bryter — Å se på bryterposisjonen gir ingen garanti. Bryteren kan være feil koblet, defekt eller referere til feil kurs.
• Spørre kollega uten måling — Å spørre kollega uten å måle er ikke akseptert verifikasjon. Kun spenningsprøver gir pålitelig bekreftelse på spenningsløs tilstand.

Huskeregel
Hvis du ikke bruker spenningsprøver etter avspenning, vet du ikke om anlegget er spenningsløst. Mål alltid L-N, L-PE og N-PE med to-polet instrument.

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/sikker-maling/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Verifisere spenningsløst med spenningsprøver","why_correct":"Etter avspenning av en kurs er det ikke nok å se at bryteren er slått av. Kabelen kan være feil merket, en kollega kan ha koblet inn igjen uten å si fra, eller det kan være spenning fra annen retning. Spenningsprøver gir deg bevis — ikke antakelser — om at lederen er trygg å ta på.","concept":"Spenningsprøver er det siste sikkerhetsnettet i FSE-prosessen. Du skal måle mellom alle kombinasjoner: L-N, L-PE og N-PE — alle tre skal vise 0 V. To-polet instrument er obligatorisk fordi et pol ikke er nok. Kun etter at alle kombinasjoner er verifisert spenningsløse, kan du starte arbeid.","practical":"Montøren skal bytte en stikkontakt. Han kobler fra B16 i tavlen, låser med LOTO, og tester deretter L-N, L-PE og N-PE med spenningsprøver — alle viser 0 V. Først da åpner han boks og starter arbeid. Kollegaen hans som bare «sjekket bryteren» ble utsatt for strøm da en annen kurs gikk til samme boks.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Anta spenningsløst» og «spørre kollega» virker som en rask løsning i eksamenssituasjonen. Men disse metodene har forårsaket dødsulykker i virkeligheten. Spenningsprøver er ikke valgfritt — det er obligatorisk i alle situasjoner.","wrong_options":[{"option_text":"Anta spenningsløst","reason":"Å anta spenningsløst etter avspenning bryter direkte med FSE. Kabelen kan ha spenning fra annen kilde, feil merking eller etter gjeninnkobling av kollega."},{"option_text":"Kun se på bryter","reason":"Å se på bryterposisjonen gir ingen garanti. Bryteren kan være feil koblet, defekt eller referere til feil kurs."},{"option_text":"Spørre kollega uten måling","reason":"Å spørre kollega uten å måle er ikke akseptert verifikasjon. Kun spenningsprøver gir pålitelig bekreftelse på spenningsløs tilstand."}],"rule":"Hvis du ikke bruker spenningsprøver etter avspenning, vet du ikke om anlegget er spenningsløst. Mål alltid L-N, L-PE og N-PE med to-polet instrument.","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Verifisere spenningsløst med spenningsprøver', true, 1),
    (q_id, 'B', 'Anta spenningsløst', false, 2),
    (q_id, 'C', 'Kun se på bryter', false, 3),
    (q_id, 'D', 'Spørre kollega uten måling', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'sikker-maling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/sikker-maling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Sikker målerutine inkluderer:',
    'Riktig svar: Planlegge, avspenne, verifisere, måle, dokumentere

Hvorfor riktig svar er riktig
En strukturert målerutine finnes ikke for å gjøre jobben tregere — den finnes fordi hvert steg fjerner én risiko. Planlegger du ikke, velger du feil instrument. Avspenne du ikke, måler du live. Verifiserer du ikke, vet du ikke om kabelen er spenningsløs. Dokumenterer du ikke, kan ingen kontrollere arbeidet. Hopp over ett steg og ulykken kan skje.

Hva konseptet betyr
Den fullstendige sikre målerutinen er: 1) Planlegg (vurder risiko, velg riktig instrument og CAT-kategori), 2) Avspenn med LOTO, 3) Verifiser spenningsløst med spenningsprøver, 4) Mål med riktig modus og område, 5) Dokumenter resultater i protokoll. Alle fem steg er obligatoriske for faglig og sikker gjennomføring.

Praktisk eksempel fra elektrikerfaget
Montøren skal isolasjonsmåle en ny kurs. Han fyller ut sjekkliste: risikovurdering gjort ✓, LOTO satt ✓, spenningsprøver bekreftet 0 V ✓, megger valgt for avspent kurs ✓, protokoll klar ✓. Kollegaen kan gå gjennom listen etterpå. Ingen steg hoppes over, og ingen tar sjanser.

⚠️ Typisk eksamensfelle
Alternativet «kun måle live» høres effektivt ut, men det er unødvendig risikotaking ved de fleste arbeider. «Dokumentere uten måling» gir falsk trygghet. Full rutine er standarden — ikke en tungvint ekstra prosess.

Hvorfor de andre svarene er feil
• Kun måle live — Å kun måle live uten avspenning øker risikoen unødvendig ved de fleste elektroarbeider. Spenningsløst arbeid er hovedregelen.
• Kun dokumentere uten måling — Å dokumentere uten å faktisk måle gir ingen teknisk verifikasjon. Protokoll uten målte verdier er verdiløs.
• Hoppe over verifikasjon — Å hoppe over verifikasjonssteget bryter FSE og god målepraksis. Hvert steg i rutinen er der av en grunn.

Huskeregel
Hvis du hopper over ett steg i målerutinen, fjerner du et sikkerhetsnett. Følg alltid: planlegg → avspenn → verifiser → mål → dokumenter.

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/sikker-maling/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Planlegge, avspenne, verifisere, måle, dokumentere","why_correct":"En strukturert målerutine finnes ikke for å gjøre jobben tregere — den finnes fordi hvert steg fjerner én risiko. Planlegger du ikke, velger du feil instrument. Avspenne du ikke, måler du live. Verifiserer du ikke, vet du ikke om kabelen er spenningsløs. Dokumenterer du ikke, kan ingen kontrollere arbeidet. Hopp over ett steg og ulykken kan skje.","concept":"Den fullstendige sikre målerutinen er: 1) Planlegg (vurder risiko, velg riktig instrument og CAT-kategori), 2) Avspenn med LOTO, 3) Verifiser spenningsløst med spenningsprøver, 4) Mål med riktig modus og område, 5) Dokumenter resultater i protokoll. Alle fem steg er obligatoriske for faglig og sikker gjennomføring.","practical":"Montøren skal isolasjonsmåle en ny kurs. Han fyller ut sjekkliste: risikovurdering gjort ✓, LOTO satt ✓, spenningsprøver bekreftet 0 V ✓, megger valgt for avspent kurs ✓, protokoll klar ✓. Kollegaen kan gå gjennom listen etterpå. Ingen steg hoppes over, og ingen tar sjanser.","exam_trap":"⚠️ **Typisk eksamensfelle:** Alternativet «kun måle live» høres effektivt ut, men det er unødvendig risikotaking ved de fleste arbeider. «Dokumentere uten måling» gir falsk trygghet. Full rutine er standarden — ikke en tungvint ekstra prosess.","wrong_options":[{"option_text":"Kun måle live","reason":"Å kun måle live uten avspenning øker risikoen unødvendig ved de fleste elektroarbeider. Spenningsløst arbeid er hovedregelen."},{"option_text":"Kun dokumentere uten måling","reason":"Å dokumentere uten å faktisk måle gir ingen teknisk verifikasjon. Protokoll uten målte verdier er verdiløs."},{"option_text":"Hoppe over verifikasjon","reason":"Å hoppe over verifikasjonssteget bryter FSE og god målepraksis. Hvert steg i rutinen er der av en grunn."}],"rule":"Hvis du hopper over ett steg i målerutinen, fjerner du et sikkerhetsnett. Følg alltid: planlegg → avspenn → verifiser → mål → dokumenter.","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Planlegge, avspenne, verifisere, måle, dokumentere', true, 1),
    (q_id, 'B', 'Kun måle live', false, 2),
    (q_id, 'C', 'Kun dokumentere uten måling', false, 3),
    (q_id, 'D', 'Hoppe over verifikasjon', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'sikker-maling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/sikker-maling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Ohm-modus på multimeter på live kurs er:',
    'Riktig svar: Farlig og feil

Hvorfor riktig svar er riktig
Ohms-modus på et multimeter er designet for å måle motstand i en avspent krets — den bruker et lite batteri internt. Kobler du probene til en spenningssatt kurs på 230 V, kortslutter du nettspenningen gjennom meterens lave ohms-impedans. Resultatet er en kraftig lysbue, ødelagt meter, brent sikring og potensielt brannskade på hendene.

Hva konseptet betyr
Multimeter har ulike interne impedanser per modus. I spenningsmodus (V) er impedansen høy — trygt å koble parallelt. I ohms-modus (Ω) er impedansen lav — internt batteri forutsetter ingen ekstern spenning. I amperemodus (A) er impedansen nær null — ekstremt farlig mot 230 V. Alltid kontroller modus og område før du setter probene til.

Praktisk eksempel fra elektrikerfaget
En lærling sjekker en stikkontakt og tenker at han vil måle «motstand» — men har glemt å bytte modus fra Ω til V. Han setter probene til. Gnist, klikk, meter røyker. Hendene slipper raskt. Leksjonen er lært. Rutinen er nå: alltid se på displayet og bekreft modus FØR probene rører noe.

⚠️ Typisk eksamensfelle
Alternativene «anbefalt alltid» og «påkrevd» i eksamensspørsmål frister som om ohms-modus er en slags grundigere metode. Det er det stikk motsatte — det er forbudt og farlig å bruke ohms-modus på spenningssatt anlegg.

Hvorfor de andre svarene er feil
• Anbefalt alltid — Ohms-modus på spenningssatt kurs er aldri anbefalt — det er dokumentert farlig og kan forårsake alvorlig personskade.
• Påkrevd — Ohms-modus på live kurs er ikke påkrevd. Det er forbudt. Spenning skal måles i V-modus parallelt.
• Ufarlig alltid — Ohms-modus på spenningssatt kurs er aldri ufarlig. Lav intern impedans i Ω-modus kortslutter nettspenningen.

Huskeregel
Hvis du setter multimeter i Ω-modus på en spenningssatt kurs, kortslutter du 230 V gjennom meteret. Bekreft alltid V-modus og riktig område FØR probene tilkobles.

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/sikker-maling/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Farlig og feil","why_correct":"Ohms-modus på et multimeter er designet for å måle motstand i en avspent krets — den bruker et lite batteri internt. Kobler du probene til en spenningssatt kurs på 230 V, kortslutter du nettspenningen gjennom meterens lave ohms-impedans. Resultatet er en kraftig lysbue, ødelagt meter, brent sikring og potensielt brannskade på hendene.","concept":"Multimeter har ulike interne impedanser per modus. I spenningsmodus (V) er impedansen høy — trygt å koble parallelt. I ohms-modus (Ω) er impedansen lav — internt batteri forutsetter ingen ekstern spenning. I amperemodus (A) er impedansen nær null — ekstremt farlig mot 230 V. Alltid kontroller modus og område før du setter probene til.","practical":"En lærling sjekker en stikkontakt og tenker at han vil måle «motstand» — men har glemt å bytte modus fra Ω til V. Han setter probene til. Gnist, klikk, meter røyker. Hendene slipper raskt. Leksjonen er lært. Rutinen er nå: alltid se på displayet og bekreft modus FØR probene rører noe.","exam_trap":"⚠️ **Typisk eksamensfelle:** Alternativene «anbefalt alltid» og «påkrevd» i eksamensspørsmål frister som om ohms-modus er en slags grundigere metode. Det er det stikk motsatte — det er forbudt og farlig å bruke ohms-modus på spenningssatt anlegg.","wrong_options":[{"option_text":"Anbefalt alltid","reason":"Ohms-modus på spenningssatt kurs er aldri anbefalt — det er dokumentert farlig og kan forårsake alvorlig personskade."},{"option_text":"Påkrevd","reason":"Ohms-modus på live kurs er ikke påkrevd. Det er forbudt. Spenning skal måles i V-modus parallelt."},{"option_text":"Ufarlig alltid","reason":"Ohms-modus på spenningssatt kurs er aldri ufarlig. Lav intern impedans i Ω-modus kortslutter nettspenningen."}],"rule":"Hvis du setter multimeter i Ω-modus på en spenningssatt kurs, kortslutter du 230 V gjennom meteret. Bekreft alltid V-modus og riktig område FØR probene tilkobles.","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K14"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Farlig og feil', true, 1),
    (q_id, 'B', 'Anbefalt alltid', false, 2),
    (q_id, 'C', 'Påkrevd', false, 3),
    (q_id, 'D', 'Ufarlig alltid', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'sikker-maling';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: maleteknikk/sikker-maling';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'LOTO står for:',
    'Riktig svar: Lock-out tag-out (lås og merk)

Hvorfor riktig svar er riktig
LOTO — Lock-Out Tag-Out — er prosedyren som hindrer at noen kobler inn strømmen igjen mens du arbeider på anlegget. Fysisk lås på bryteren, pluss merkelapp med navn og tidspunkt, betyr at selv en velmenende kollega ikke kan reaktivere spenningen ved en feil. Uten LOTO er du avhengig av at ingen andre gjør noe galt.

Hva konseptet betyr
LOTO innebærer tre trinn: 1) Isoler energikilden (slå av vern/bryter), 2) Lås med personlig hengelås, 3) Merk med navn, dato og hva du jobber med. Flere montører på samme anlegg setter sin egen lås — tavlen kan ikke kobles inn før alle låser er fjernet. FSE og HMS-forskrifter krever lignende tiltak.

Praktisk eksempel fra elektrikerfaget
Montøren skal skifte en stikkontakt i et leilighetsbygg. Han slår av kurs 3, setter personlig hengelås på bryteren og henger merkelapp: «Arbeid på stue, kurs 3 — Ole — 14.06 kl. 11:15». Naboens elektriker ser låsen og skjønner at kursen ikke skal røres. Etter arbeidet fjernes låsen og kursen kobles inn igjen.

⚠️ Typisk eksamensfelle
LOTO-akronymet presenteres med falske alternativer som «Low ohm test only» eller «Light on terminal open». Disse er konstruert for å forveksle. LOTO = Lock-Out Tag-Out — lås og merk. Ingenting annet.

Hvorfor de andre svarene er feil
• Low ohm test only — «Low ohm test only» er ikke LOTO og finnes ikke som etablert prosedyre. Det er en konstruert distraktor.
• Light on terminal open — «Light on terminal open» er ikke LOTO. Det er en meningsløs frase laget for å forveksle deg.
• Long operation time out — «Long operation time out» er ikke LOTO. LOTO handler om fysisk sikring, ikke tidsgrenser.

Huskeregel
Hvis du ikke låser bryteren med LOTO, kan en kollega koble inn strømmen mens du jobber. Lås alltid med personlig hengelås og merk med navn og tidspunkt.

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"maleteknikk/sikker-maling/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Lock-out tag-out (lås og merk)","why_correct":"LOTO — Lock-Out Tag-Out — er prosedyren som hindrer at noen kobler inn strømmen igjen mens du arbeider på anlegget. Fysisk lås på bryteren, pluss merkelapp med navn og tidspunkt, betyr at selv en velmenende kollega ikke kan reaktivere spenningen ved en feil. Uten LOTO er du avhengig av at ingen andre gjør noe galt.","concept":"LOTO innebærer tre trinn: 1) Isoler energikilden (slå av vern/bryter), 2) Lås med personlig hengelås, 3) Merk med navn, dato og hva du jobber med. Flere montører på samme anlegg setter sin egen lås — tavlen kan ikke kobles inn før alle låser er fjernet. FSE og HMS-forskrifter krever lignende tiltak.","practical":"Montøren skal skifte en stikkontakt i et leilighetsbygg. Han slår av kurs 3, setter personlig hengelås på bryteren og henger merkelapp: «Arbeid på stue, kurs 3 — Ole — 14.06 kl. 11:15». Naboens elektriker ser låsen og skjønner at kursen ikke skal røres. Etter arbeidet fjernes låsen og kursen kobles inn igjen.","exam_trap":"⚠️ **Typisk eksamensfelle:** LOTO-akronymet presenteres med falske alternativer som «Low ohm test only» eller «Light on terminal open». Disse er konstruert for å forveksle. LOTO = Lock-Out Tag-Out — lås og merk. Ingenting annet.","wrong_options":[{"option_text":"Low ohm test only","reason":"«Low ohm test only» er ikke LOTO og finnes ikke som etablert prosedyre. Det er en konstruert distraktor."},{"option_text":"Light on terminal open","reason":"«Light on terminal open» er ikke LOTO. Det er en meningsløs frase laget for å forveksle deg."},{"option_text":"Long operation time out","reason":"«Long operation time out» er ikke LOTO. LOTO handler om fysisk sikring, ikke tidsgrenser."}],"rule":"Hvis du ikke låser bryteren med LOTO, kan en kollega koble inn strømmen mens du jobber. Lås alltid med personlig hengelås og merk med navn og tidspunkt.","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K03"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Lock-out tag-out (lås og merk)', true, 1),
    (q_id, 'B', 'Low ohm test only', false, 2),
    (q_id, 'C', 'Light on terminal open', false, 3),
    (q_id, 'D', 'Long operation time out', false, 4);

  -- installasjon/fordelingstavle
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fordelingstavle';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/fordelingstavle';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hovedbryterens hovedfunksjon er å:',
    'Riktig svar: Kunne frakoble hele fordelingen

Hvorfor riktig svar er riktig
Hovedbryteren — eller hovedvernet — sitter mellom inntak/måler og alle kursene i tavlen. Dens eneste hensikt er å koble fra absolutt alt i fordelingen med ett grep. Det er dette brannvesenet ber om, det er dette montøren trenger ved totalservice, og det er dette som gir trygghet ved nødsituasjoner. Måling, merking og jording er andre funksjoner med egne komponenter.

Hva konseptet betyr
Fordelingstransmisjon: nett → inntak → måler → hovedvern → RCD og gruppevern. Hovedvernet har høyere In enn gruppevern og beskytter hele fordelingen og inntakskabelen. Det kan være en automat, en sikringsswitch eller en kombiovern. PE-jord kobles til jordklemme — ikke via hovedbryterens funksjon.

Praktisk eksempel fra elektrikerfaget
Montøren skal renovere hele boligen og trenger at alt er spenningsløst. Han slår av hovedbryteren B25 og setter LOTO. Hele tavlen, alle kursene og alt elektrisk i boligen er nå uten spenning. Han trenger ikke gå kurs for kurs — ett grep tar alt. Uten en tydelig og fungerende hovedbryter ville dette vært mye mer tidkrevende og risikofylt.

⚠️ Typisk eksamensfelle
Alternativene «kun måle spenning», «kun merke kurser» og «kun jorde» høres faglige ut, men er funksjoner som tilhører andre komponenter. Ikke la fagbegrepene forvirre deg — spørsmålet er om HOVEDbryterens HOVEDfunksjon.

Hvorfor de andre svarene er feil
• Kun måle spenning — Måling av spenning gjøres med multimeter — det er ikke en funksjon som er bygget inn i hovedbryteren.
• Kun merke kurser — Merking og kursfortegnelse er separate krav til tavle-dokumentasjon — ikke hovedbryterens rolle.
• Kun jorde anlegget alene — Jording skjer via PE-skinne og jordklemme. Hovedbryterens oppgave er frakobling, ikke jording.

Huskeregel
Hvis du trenger å koble fra hele fordelingen — service, nød, brann — er det hovedbryteren du bruker. Den kobler alt fra i ett grep.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Kunne frakoble hele fordelingen","why_correct":"Hovedbryteren — eller hovedvernet — sitter mellom inntak/måler og alle kursene i tavlen. Dens eneste hensikt er å koble fra absolutt alt i fordelingen med ett grep. Det er dette brannvesenet ber om, det er dette montøren trenger ved totalservice, og det er dette som gir trygghet ved nødsituasjoner. Måling, merking og jording er andre funksjoner med egne komponenter.","concept":"Fordelingstransmisjon: nett → inntak → måler → hovedvern → RCD og gruppevern. Hovedvernet har høyere In enn gruppevern og beskytter hele fordelingen og inntakskabelen. Det kan være en automat, en sikringsswitch eller en kombiovern. PE-jord kobles til jordklemme — ikke via hovedbryterens funksjon.","practical":"Montøren skal renovere hele boligen og trenger at alt er spenningsløst. Han slår av hovedbryteren B25 og setter LOTO. Hele tavlen, alle kursene og alt elektrisk i boligen er nå uten spenning. Han trenger ikke gå kurs for kurs — ett grep tar alt. Uten en tydelig og fungerende hovedbryter ville dette vært mye mer tidkrevende og risikofylt.","exam_trap":"⚠️ **Typisk eksamensfelle:** Alternativene «kun måle spenning», «kun merke kurser» og «kun jorde» høres faglige ut, men er funksjoner som tilhører andre komponenter. Ikke la fagbegrepene forvirre deg — spørsmålet er om HOVEDbryterens HOVEDfunksjon.","wrong_options":[{"option_text":"Kun måle spenning","reason":"Måling av spenning gjøres med multimeter — det er ikke en funksjon som er bygget inn i hovedbryteren."},{"option_text":"Kun merke kurser","reason":"Merking og kursfortegnelse er separate krav til tavle-dokumentasjon — ikke hovedbryterens rolle."},{"option_text":"Kun jorde anlegget alene","reason":"Jording skjer via PE-skinne og jordklemme. Hovedbryterens oppgave er frakobling, ikke jording."}],"rule":"Hvis du trenger å koble fra hele fordelingen — service, nød, brann — er det hovedbryteren du bruker. Den kobler alt fra i ett grep.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Kunne frakoble hele fordelingen', true, 1),
    (q_id, 'B', 'Kun måle spenning', false, 2),
    (q_id, 'C', 'Kun merke kurser', false, 3),
    (q_id, 'D', 'Kun jorde anlegget alene', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fordelingstavle';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/fordelingstavle';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Gruppevern beskytter:',
    'Riktig svar: Enkeltkurs

Hvorfor riktig svar er riktig
Gruppevernet — én MCB/automat per kurs — beskytter nettopp den ene kursen det sitter foran. Ikke hele tavlen, ikke hele inntaket, ikke OV-funksjonen og ikke jordspydet. Tanken er at kortslutning eller overlast på stuekursen ikke skal slå ut kjøkkenkursen, badet eller kjøleskapets kurs.

Hva konseptet betyr
Tavlehierarkiet er: nett → inntak → måler → hovedvern → (RCD) → gruppevern per kurs. Hvert gruppevern har In tilpasset kabelens Iz og belastningens Ib. Selektivitet sikrer at ved feil på én kurs, løser kun det kursets gruppevern ut. Resten av boligen beholder strøm.

Praktisk eksempel fra elektrikerfaget
Stuekursen på B16 med 3G2,5 kortslutter ved feil i en lampe. B16 løser ut — kun stuelyset slukker. Kjøkken, bad og gang beholder strøm. Montøren finner utløst B16 i tavlen, feilsøker lampen, reparerer feilen og kobler inn igjen. God selektivitet betyr minimal forstyrrelse.

⚠️ Typisk eksamensfelle
«Hele inntaket» tilhører hovedvernet, ikke gruppevernet. «Kun OV» forveksler overspenningsvern med overstrømsvern. Hold styr på hvilken komponent som gjør hva.

Hvorfor de andre svarene er feil
• Hele inntaket uten unntak — Hele inntaket beskyttes av hovedvernet — ikke gruppevernet. Gruppevern er alltid for én enkelt kurs.
• Kun overspenningsvern for hele bygget — OV (overspenningsvern) beskytter mot transienter og lyn — ikke mot overlast på enkelt kurs.
• Kun jordspydet utenfor tavle — Jordspyd er jordelektroden i bakken — ikke et vern og ikke et gruppevern.

Huskeregel
Hvis det er feil på én kurs, skal kun den kursens gruppevern løse ut. Hvert gruppevern beskytter sin kurs og sin kurs alene.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Enkeltkurs","why_correct":"Gruppevernet — én MCB/automat per kurs — beskytter nettopp den ene kursen det sitter foran. Ikke hele tavlen, ikke hele inntaket, ikke OV-funksjonen og ikke jordspydet. Tanken er at kortslutning eller overlast på stuekursen ikke skal slå ut kjøkkenkursen, badet eller kjøleskapets kurs.","concept":"Tavlehierarkiet er: nett → inntak → måler → hovedvern → (RCD) → gruppevern per kurs. Hvert gruppevern har In tilpasset kabelens Iz og belastningens Ib. Selektivitet sikrer at ved feil på én kurs, løser kun det kursets gruppevern ut. Resten av boligen beholder strøm.","practical":"Stuekursen på B16 med 3G2,5 kortslutter ved feil i en lampe. B16 løser ut — kun stuelyset slukker. Kjøkken, bad og gang beholder strøm. Montøren finner utløst B16 i tavlen, feilsøker lampen, reparerer feilen og kobler inn igjen. God selektivitet betyr minimal forstyrrelse.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Hele inntaket» tilhører hovedvernet, ikke gruppevernet. «Kun OV» forveksler overspenningsvern med overstrømsvern. Hold styr på hvilken komponent som gjør hva.","wrong_options":[{"option_text":"Hele inntaket uten unntak","reason":"Hele inntaket beskyttes av hovedvernet — ikke gruppevernet. Gruppevern er alltid for én enkelt kurs."},{"option_text":"Kun overspenningsvern for hele bygget","reason":"OV (overspenningsvern) beskytter mot transienter og lyn — ikke mot overlast på enkelt kurs."},{"option_text":"Kun jordspydet utenfor tavle","reason":"Jordspyd er jordelektroden i bakken — ikke et vern og ikke et gruppevern."}],"rule":"Hvis det er feil på én kurs, skal kun den kursens gruppevern løse ut. Hvert gruppevern beskytter sin kurs og sin kurs alene.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Enkeltkurs', true, 1),
    (q_id, 'B', 'Hele inntaket uten unntak', false, 2),
    (q_id, 'C', 'Kun overspenningsvern for hele bygget', false, 3),
    (q_id, 'D', 'Kun jordspydet utenfor tavle', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fordelingstavle';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/fordelingstavle';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Overspenningsvern (OV) beskytter mot:',
    'Riktig svar: Transienter/overspenning

Hvorfor riktig svar er riktig
Overspenningsvern (OV) monteres for å beskytte mot kortvarige spenningstopper — transienter — som oppstår ved lynnedslag i nærheten eller ved inn- og utkobling av store laster. Disse toppene varer mikrosekunder til millisekunder, men er kraftige nok til å ødelegge PCer, varmepumper og styreelektronikk. Overlast og jordfeil håndteres av helt andre vern.

Hva konseptet betyr
Overspenning er spenning vesentlig over normalt nettnivå, men svært kortvarig. OV er koblet mellom fasene og jord, og leder overspenningspulsen bort til jord — i stedet for inn i utstyret. Overlast håndteres av automaten over tid. Jordfeil håndteres av RCD. OV håndterer impuls.

Praktisk eksempel fra elektrikerfaget
Lynet slår ned 200 meter fra huset. Indusert overspenning i strømnettet treffer inntaket — OV ved inntak i tavlen leder transientpulsen til jord. Varmepumpen og PC-ene overlever. Uten OV hadde styrekortet i varmepumpen brent ut på millisekunder.

⚠️ Typisk eksamensfelle
Overlast og jordfeil er langt mer kjente begreper, og kandidater blander dem med overspenning. Husk: OV = transient/lyn, MCB/automat = overlast/kortslutning, RCD = jordfeil. Tre ulike komponenter — tre ulike farer.

Hvorfor de andre svarene er feil
• Kun overlast langsomt — Overlast (langsom, for høy strøm over tid) håndteres av automaten — ikke av OV. OV reagerer på raske spenningstopper, ikke strømøkning.
• Kun jordfeil — Jordfeil håndteres av RCD. OV har ingen differansestrømsensor og vil ikke utløse ved jordfeil.
• Kun mørke — Mørke (lyset slukker) skjer ved strømbrudd — det er ikke hva OV beskytter mot og ikke relevant som distraktor.

Huskeregel
Hvis lyn eller bryteroperasjon skaper en kort spenningstopp, er det OV som absorberer den. Installer OV ved inntak for å beskytte elektronikk mot transienter.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Transienter/overspenning","why_correct":"Overspenningsvern (OV) monteres for å beskytte mot kortvarige spenningstopper — transienter — som oppstår ved lynnedslag i nærheten eller ved inn- og utkobling av store laster. Disse toppene varer mikrosekunder til millisekunder, men er kraftige nok til å ødelegge PCer, varmepumper og styreelektronikk. Overlast og jordfeil håndteres av helt andre vern.","concept":"Overspenning er spenning vesentlig over normalt nettnivå, men svært kortvarig. OV er koblet mellom fasene og jord, og leder overspenningspulsen bort til jord — i stedet for inn i utstyret. Overlast håndteres av automaten over tid. Jordfeil håndteres av RCD. OV håndterer impuls.","practical":"Lynet slår ned 200 meter fra huset. Indusert overspenning i strømnettet treffer inntaket — OV ved inntak i tavlen leder transientpulsen til jord. Varmepumpen og PC-ene overlever. Uten OV hadde styrekortet i varmepumpen brent ut på millisekunder.","exam_trap":"⚠️ **Typisk eksamensfelle:** Overlast og jordfeil er langt mer kjente begreper, og kandidater blander dem med overspenning. Husk: OV = transient/lyn, MCB/automat = overlast/kortslutning, RCD = jordfeil. Tre ulike komponenter — tre ulike farer.","wrong_options":[{"option_text":"Kun overlast langsomt","reason":"Overlast (langsom, for høy strøm over tid) håndteres av automaten — ikke av OV. OV reagerer på raske spenningstopper, ikke strømøkning."},{"option_text":"Kun jordfeil","reason":"Jordfeil håndteres av RCD. OV har ingen differansestrømsensor og vil ikke utløse ved jordfeil."},{"option_text":"Kun mørke","reason":"Mørke (lyset slukker) skjer ved strømbrudd — det er ikke hva OV beskytter mot og ikke relevant som distraktor."}],"rule":"Hvis lyn eller bryteroperasjon skaper en kort spenningstopp, er det OV som absorberer den. Installer OV ved inntak for å beskytte elektronikk mot transienter.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Transienter/overspenning', true, 1),
    (q_id, 'B', 'Kun overlast langsomt', false, 2),
    (q_id, 'C', 'Kun jordfeil', false, 3),
    (q_id, 'D', 'Kun mørke', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'fordelingstavle';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/fordelingstavle';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kursfortegnelse i tavle skal:',
    'Riktig svar: Være tydelig og oppdatert

Hvorfor riktig svar er riktig
Kursfortegnelsen i tavlen er kartet over anlegget. Uten den vet ikke montøren, eieren eller brannvesenet hvilken bryter som styrer hva. NEK 400 krever tydelig og oppdatert merking. Muntlig overleverig er ikke tilstrekkelig — neste person som jobber på anlegget trenger skriftlig informasjon.

Hva konseptet betyr
Kursfortegnelsen skal inkludere kursnummer, hva det betjener (rom/utstyr), verntype (B10/B16), RCD-gruppe hvis relevant, og eventuelt kabeldimensjon. Den skal henge på tavledøren, leses tydelig, og oppdateres hver gang anlegget endres. Feil eller utdatert merking gir farlig feilsøking og kan forsinke redningspersonell.

Praktisk eksempel fra elektrikerfaget
Montøren ferdigstiller et tilbygg med tre nye kurser. Han oppdaterer kursfortegnelsen: «Kurs 12 — Tilbygg belysning — B10», «Kurs 13 — Tilbygg stikk — B16», «Kurs 14 — Tilbygg komfyr — B25». Kunden signerer samsvarserklæringen med kursfortegnelse som vedlegg. Neste montør vet nøyaktig hva alt er.

⚠️ Typisk eksamensfelle
«Mangler alltid» og «kun muntlig» høres ut som smarte snarveier i en travel hverdag, men bryter direkte krav i NEK 400. Kursfortegnelse er ikke et valgfritt tillegg — det er obligatorisk dokumentasjon.

Hvorfor de andre svarene er feil
• Manglers alltid — Kursfortegnelse skal ikke mangle — den er et krav etter NEK 400. Et anlegg uten kursfortegnelse er ikke godkjent levert.
• Kun være muntlig — Kun muntlig overlevering holder ikke. Neste person på anlegget, som kanskje møter opp år senere, trenger skriftlig informasjon.
• Skjules — Skjult kursfortegnelse er ulovlig. Den skal alltid være lett tilgjengelig på tavledøren.

Huskeregel
Hvis kursfortegnelsen mangler eller er utdatert, er anlegget ikke korrekt levert. Oppdater alltid fortegnelsen etter endringer og fest den tydelig på tavledøren.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Være tydelig og oppdatert","why_correct":"Kursfortegnelsen i tavlen er kartet over anlegget. Uten den vet ikke montøren, eieren eller brannvesenet hvilken bryter som styrer hva. NEK 400 krever tydelig og oppdatert merking. Muntlig overleverig er ikke tilstrekkelig — neste person som jobber på anlegget trenger skriftlig informasjon.","concept":"Kursfortegnelsen skal inkludere kursnummer, hva det betjener (rom/utstyr), verntype (B10/B16), RCD-gruppe hvis relevant, og eventuelt kabeldimensjon. Den skal henge på tavledøren, leses tydelig, og oppdateres hver gang anlegget endres. Feil eller utdatert merking gir farlig feilsøking og kan forsinke redningspersonell.","practical":"Montøren ferdigstiller et tilbygg med tre nye kurser. Han oppdaterer kursfortegnelsen: «Kurs 12 — Tilbygg belysning — B10», «Kurs 13 — Tilbygg stikk — B16», «Kurs 14 — Tilbygg komfyr — B25». Kunden signerer samsvarserklæringen med kursfortegnelse som vedlegg. Neste montør vet nøyaktig hva alt er.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Mangler alltid» og «kun muntlig» høres ut som smarte snarveier i en travel hverdag, men bryter direkte krav i NEK 400. Kursfortegnelse er ikke et valgfritt tillegg — det er obligatorisk dokumentasjon.","wrong_options":[{"option_text":"Manglers alltid","reason":"Kursfortegnelse skal ikke mangle — den er et krav etter NEK 400. Et anlegg uten kursfortegnelse er ikke godkjent levert."},{"option_text":"Kun være muntlig","reason":"Kun muntlig overlevering holder ikke. Neste person på anlegget, som kanskje møter opp år senere, trenger skriftlig informasjon."},{"option_text":"Skjules","reason":"Skjult kursfortegnelse er ulovlig. Den skal alltid være lett tilgjengelig på tavledøren."}],"rule":"Hvis kursfortegnelsen mangler eller er utdatert, er anlegget ikke korrekt levert. Oppdater alltid fortegnelsen etter endringer og fest den tydelig på tavledøren.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Være tydelig og oppdatert', true, 1),
    (q_id, 'B', 'Manglers alltid', false, 2),
    (q_id, 'C', 'Kun være muntlig', false, 3),
    (q_id, 'D', 'Skjules', false, 4);

  -- installasjon/inntak-kurser
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'inntak-kurser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/inntak-kurser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Typisk rekkefølge fra nett er:',
    'Riktig svar: Inntak → måler → hovedvern → kurser

Hvorfor riktig svar er riktig
Fra strømnettet til forbruker er det alltid én bestemt rekkefølge: inntak (tilknytningspunktet fra nettet) → måler (registrerer forbruk) → hovedvern (frakobler alt) → kursene (fordeler til rom og utstyr). Å snu rekkefølgen gir enten ingenting å måle, ingenting å beskytte, eller kortslutning.

Hva konseptet betyr
Fordelingskjeden sikrer at: nettselskapets kabel kobles til inntaket, forbruket kan avleses via måler, hele anlegget kan kobles fra via hovedvern, og at hvert rom/utstyr beskyttes av sitt eget gruppevern. Rekkefølgen er logisk: energi inn → mål → beskytt → fordel.

Praktisk eksempel fra elektrikerfaget
Montøren installerer ny tavle i nybygg. Fra inntaksskapet øverst monterer han måler, deretter B25 som hovedvern, så fire 30 mA RCD-er, og til slutt B16 og B10 per kurs. Han starter feilsøking fra inntaket og jobber nedover i hierarkiet. Rekkefølgen er ikke tilfeldig — den er logisk og lovpålagt.

⚠️ Typisk eksamensfelle
«Kurs → inntak» høres ut som å gå «baklengs», og «PE → L direkte» er åpenbart kortslutning — men i stresset eksamenssituasjon kan ulogiske alternativer forvirre. Husk: energi kommer alltid inn via inntaket FØRST.

Hvorfor de andre svarene er feil
• Kurs → inntak → sol — Kursene kommer etter inntak, ikke før. Inntak er tilknytningspunktet fra nettselskapet — det må alltid komme først.
• Kun kurs uten inntak — Kurser uten inntak har ingen nett-tilknytning og ingen spenningsforsyning. Det gir ingenting.
• PE → L direkte — PE direkte til L er kortslutning — ikke en fordelingsrekkefølge. PE er beskyttelsesjord, ikke faseleder.

Huskeregel
Rekkefølgen er alltid: inntak → måler → hovedvern → kurser. Energi inn → mål → beskytt → fordel.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Inntak → måler → hovedvern → kurser","why_correct":"Fra strømnettet til forbruker er det alltid én bestemt rekkefølge: inntak (tilknytningspunktet fra nettet) → måler (registrerer forbruk) → hovedvern (frakobler alt) → kursene (fordeler til rom og utstyr). Å snu rekkefølgen gir enten ingenting å måle, ingenting å beskytte, eller kortslutning.","concept":"Fordelingskjeden sikrer at: nettselskapets kabel kobles til inntaket, forbruket kan avleses via måler, hele anlegget kan kobles fra via hovedvern, og at hvert rom/utstyr beskyttes av sitt eget gruppevern. Rekkefølgen er logisk: energi inn → mål → beskytt → fordel.","practical":"Montøren installerer ny tavle i nybygg. Fra inntaksskapet øverst monterer han måler, deretter B25 som hovedvern, så fire 30 mA RCD-er, og til slutt B16 og B10 per kurs. Han starter feilsøking fra inntaket og jobber nedover i hierarkiet. Rekkefølgen er ikke tilfeldig — den er logisk og lovpålagt.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kurs → inntak» høres ut som å gå «baklengs», og «PE → L direkte» er åpenbart kortslutning — men i stresset eksamenssituasjon kan ulogiske alternativer forvirre. Husk: energi kommer alltid inn via inntaket FØRST.","wrong_options":[{"option_text":"Kurs → inntak → sol","reason":"Kursene kommer etter inntak, ikke før. Inntak er tilknytningspunktet fra nettselskapet — det må alltid komme først."},{"option_text":"Kun kurs uten inntak","reason":"Kurser uten inntak har ingen nett-tilknytning og ingen spenningsforsyning. Det gir ingenting."},{"option_text":"PE → L direkte","reason":"PE direkte til L er kortslutning — ikke en fordelingsrekkefølge. PE er beskyttelsesjord, ikke faseleder."}],"rule":"Rekkefølgen er alltid: inntak → måler → hovedvern → kurser. Energi inn → mål → beskytt → fordel.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Inntak → måler → hovedvern → kurser', true, 1),
    (q_id, 'B', 'Kurs → inntak → sol', false, 2),
    (q_id, 'C', 'Kun kurs uten inntak', false, 3),
    (q_id, 'D', 'PE → L direkte', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'inntak-kurser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/inntak-kurser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Komfyr har typisk:',
    'Riktig svar: Egen kurs med høyere vern/dimensjon

Hvorfor riktig svar er riktig
Komfyren er en av de høyeste enkeltlastene i en bolig — typisk 6–12 kW, som gir 26–52 A ved enfase eller 9–16 A per fase ved trefase. Den trenger en dedikert kurs dimensjonert for nettopp dette. Deler du komfyrkursen med belysning, vil den kursen raskt bli overbelastet — vernet løser ut eller kabelen overopphetes.

Hva konseptet betyr
Store laster krever dedikert kurs av tre grunner: 1) Kabelen dimensjoneres for Ib uten å ta hensyn til andre forbrukere, 2) Vernet settes riktig uten å gå for lavt for andre, 3) Feil på komfyrkursen stopper bare komfyren — ikke belysning og øvrig elektrisk. NEK 400 har egne krav til komfyrkurs.

Praktisk eksempel fra elektrikerfaget
Nytt kjøkken — montøren legger 5G6 fra tavlen til komfyrkontakten med B25 som vern. Kunden spør om man kan koble kaffemaskin og mikrobølgeovn på samme kurs. Nei — komfyren alene bruker full kapasitet. Kaffe og mikro får egne kurser på stikkontaktstripe.

⚠️ Typisk eksamensfelle
«Delt kurs med 10 lamper» og «kun 6 A vern» undervurderer enormt komfyrens strømbehov. 6 A gir bare 1380 W ved 230 V — komfyren trenger typisk 10–20 ganger mer enn det.

Hvorfor de andre svarene er feil
• Delt kurs med 10 lamper — Delt kurs med lamper og komfyr gir overlastrisiko. Komfyren alene fyller kursen — andre forbrukere har ingenting å gå på.
• Ingen vern — Ingen vern på komfyrkurs er ulovlig. Alle kurser skal ha overstrømsvern.
• Kun 6 A vern alltid — 6 A vern gir bare 1380 W ved 230 V. En komfyr trenger typisk B20–B32. 6 A ville løse ut umiddelbart.

Huskeregel
Komfyren skal alltid ha sin egen kurs. Hvis du deler komfyrkursen med andre forbrukere, vil den bli overbelastet og vernet løser ut.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Egen kurs med høyere vern/dimensjon","why_correct":"Komfyren er en av de høyeste enkeltlastene i en bolig — typisk 6–12 kW, som gir 26–52 A ved enfase eller 9–16 A per fase ved trefase. Den trenger en dedikert kurs dimensjonert for nettopp dette. Deler du komfyrkursen med belysning, vil den kursen raskt bli overbelastet — vernet løser ut eller kabelen overopphetes.","concept":"Store laster krever dedikert kurs av tre grunner: 1) Kabelen dimensjoneres for Ib uten å ta hensyn til andre forbrukere, 2) Vernet settes riktig uten å gå for lavt for andre, 3) Feil på komfyrkursen stopper bare komfyren — ikke belysning og øvrig elektrisk. NEK 400 har egne krav til komfyrkurs.","practical":"Nytt kjøkken — montøren legger 5G6 fra tavlen til komfyrkontakten med B25 som vern. Kunden spør om man kan koble kaffemaskin og mikrobølgeovn på samme kurs. Nei — komfyren alene bruker full kapasitet. Kaffe og mikro får egne kurser på stikkontaktstripe.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Delt kurs med 10 lamper» og «kun 6 A vern» undervurderer enormt komfyrens strømbehov. 6 A gir bare 1380 W ved 230 V — komfyren trenger typisk 10–20 ganger mer enn det.","wrong_options":[{"option_text":"Delt kurs med 10 lamper","reason":"Delt kurs med lamper og komfyr gir overlastrisiko. Komfyren alene fyller kursen — andre forbrukere har ingenting å gå på."},{"option_text":"Ingen vern","reason":"Ingen vern på komfyrkurs er ulovlig. Alle kurser skal ha overstrømsvern."},{"option_text":"Kun 6 A vern alltid","reason":"6 A vern gir bare 1380 W ved 230 V. En komfyr trenger typisk B20–B32. 6 A ville løse ut umiddelbart."}],"rule":"Komfyren skal alltid ha sin egen kurs. Hvis du deler komfyrkursen med andre forbrukere, vil den bli overbelastet og vernet løser ut.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Egen kurs med høyere vern/dimensjon', true, 1),
    (q_id, 'B', 'Delt kurs med 10 lamper', false, 2),
    (q_id, 'C', 'Ingen vern', false, 3),
    (q_id, 'D', 'Kun 6 A vern alltid', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'inntak-kurser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/inntak-kurser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Belastningsstrøm Ib brukes til:',
    'Riktig svar: Dimensjonere vern og kabel

Hvorfor riktig svar er riktig
Belastningsstrøm Ib er strømmen kretsen faktisk vil trekke under normal drift. Det er utgangspunktet for alt: du velger vern (In ≥ Ib) og kabel (Iz ≥ In) basert på Ib. Uten riktig Ib som grunnlag, kan du ende opp med for lite kabel som overopphetes, eller vern som løser ut unødvendig.

Hva konseptet betyr
Ib beregnes fra effekt og spenning: enfase Ib = P/U, trefase Ib = P/(√3 × U × cos φ). Samtidighetsfaktor brukes når mange kurser sjelden trekker full last samtidig. Dimensjoneringsregelen er Iz ≥ In ≥ Ib — kabelen tåler vernets strøm, som igjen tillater belastningsstrømmen.

Praktisk eksempel fra elektrikerfaget
Komfyr 7400 W enfase: Ib = 7400/230 = 32,2 A → velg B32 (In=32) og 5G6 mm² (Iz ≥ 36 A). Stue med lamper og TV samlet 1500 W: Ib = 1500/230 = 6,5 A → B16 er romslig. Begge dimensjoneringene starter med Ib.

⚠️ Typisk eksamensfelle
Alternativene «kabel farge», «målerplassering» og «antall stikk uten belastning» handler ikke om dimensjonering. Ib handler utelukkende om strøm — elektriske størrelser, ikke estetikk eller fysisk plassering.

Hvorfor de andre svarene er feil
• Bestemme farge på kabelisolasjon — Kabel farge er standardisert i NEK 400 og sier ingenting om dimensjoneringsbehov. Ib styrer tverrsnitt, ikke farge.
• Beregne målerens visuelle plassering — Målerens plassering er et installasjonsvalg basert på plass og tilgjengelighet — ikke beregnet fra Ib.
• Fastsette antall stikk uten belastning — Antall stikk uten belastningsberegning gir ingen informasjon om faktisk strømbehov. Ib krever kjent effekt og spenning.

Huskeregel
Ib er utgangspunktet for all dimensjonering. Beregn Ib fra P/U, velg In ≥ Ib og Iz ≥ In.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Dimensjonere vern og kabel","why_correct":"Belastningsstrøm Ib er strømmen kretsen faktisk vil trekke under normal drift. Det er utgangspunktet for alt: du velger vern (In ≥ Ib) og kabel (Iz ≥ In) basert på Ib. Uten riktig Ib som grunnlag, kan du ende opp med for lite kabel som overopphetes, eller vern som løser ut unødvendig.","concept":"Ib beregnes fra effekt og spenning: enfase Ib = P/U, trefase Ib = P/(√3 × U × cos φ). Samtidighetsfaktor brukes når mange kurser sjelden trekker full last samtidig. Dimensjoneringsregelen er Iz ≥ In ≥ Ib — kabelen tåler vernets strøm, som igjen tillater belastningsstrømmen.","practical":"Komfyr 7400 W enfase: Ib = 7400/230 = 32,2 A → velg B32 (In=32) og 5G6 mm² (Iz ≥ 36 A). Stue med lamper og TV samlet 1500 W: Ib = 1500/230 = 6,5 A → B16 er romslig. Begge dimensjoneringene starter med Ib.","exam_trap":"⚠️ **Typisk eksamensfelle:** Alternativene «kabel farge», «målerplassering» og «antall stikk uten belastning» handler ikke om dimensjonering. Ib handler utelukkende om strøm — elektriske størrelser, ikke estetikk eller fysisk plassering.","wrong_options":[{"option_text":"Bestemme farge på kabelisolasjon","reason":"Kabel farge er standardisert i NEK 400 og sier ingenting om dimensjoneringsbehov. Ib styrer tverrsnitt, ikke farge."},{"option_text":"Beregne målerens visuelle plassering","reason":"Målerens plassering er et installasjonsvalg basert på plass og tilgjengelighet — ikke beregnet fra Ib."},{"option_text":"Fastsette antall stikk uten belastning","reason":"Antall stikk uten belastningsberegning gir ingen informasjon om faktisk strømbehov. Ib krever kjent effekt og spenning."}],"rule":"Ib er utgangspunktet for all dimensjonering. Beregn Ib fra P/U, velg In ≥ Ib og Iz ≥ In.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Dimensjonere vern og kabel', true, 1),
    (q_id, 'B', 'Bestemme farge på kabelisolasjon', false, 2),
    (q_id, 'C', 'Beregne målerens visuelle plassering', false, 3),
    (q_id, 'D', 'Fastsette antall stikk uten belastning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'inntak-kurser';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/inntak-kurser';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'TN-C-S innebærer at PEN splittes til N og PE i:',
    'Riktig svar: Fordelingstavle

Hvorfor riktig svar er riktig
TN-C-S er det vanligste norske inntakssystemet. PEN-lederen i inntakskabelen fra nettet bærer både jord og nøytralen i én leder. I fordelingstavlen splittes den til to separate ledere: N (nøytral, arbeidsstrøm tilbake) og PE (beskyttelsesjord, kun feilstrøm). Etter tavlen er de alltid to separate ledere.

Hva konseptet betyr
TN = jordet nøytralpunkt ved transformator. C = PEN-kombinert leder fra transformator til tavle. S = separate N og PE fra tavle ut til forbrukerne. Splitten skjer én gang, ved tavlen — ikke ved hver stikkontakt. Etter splitten er det forbudt å koble N og PE sammen igjen (ville tilbakeføre til TN-C).

Praktisk eksempel fra elektrikerfaget
Inntakskabelen 4G16 ankommer tavlen. Montøren kobler PEN til kombinert N/PE-skinne via kortslutningsplate. Derfra går separate N-ledere (blå) og PE-ledere (grønngul) ut til kursene. Montøren sjekker med multimeter at PE-skinnen og N-skinnen ikke bærer arbeidsstrøm på PE etter splitten.

⚠️ Typisk eksamensfelle
«Hver stikkontakt» er et klassisk feil svar — splitting ved stikkontaktene ville bety at PEN-leder gikk hele veien, noe som er forbudt etter inntaket. «Aldri» er totalt galt for norsk standard.

Hvorfor de andre svarene er feil
• Hver stikkontakt — PEN splittes ikke i hver stikkontakt. Det skjer én gang — i fordelingstavlen. Fra tavlen er N og PE alltid separate.
• Kun solcelle — Solcelleanlegg har sin egen tilknytningsproblematikk. TN-C-S gjelder det ordinære nettilknyttede inntakssystemet.
• Aldri — I norsk standard praksis splittes alltid PEN i tavlen. «Aldri» er direkte feil.

Huskeregel
I TN-C-S splittes PEN én gang — i fordelingstavlen — til N og PE. Fra tavlen og ut er de alltid to separate ledere.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Fordelingstavle","why_correct":"TN-C-S er det vanligste norske inntakssystemet. PEN-lederen i inntakskabelen fra nettet bærer både jord og nøytralen i én leder. I fordelingstavlen splittes den til to separate ledere: N (nøytral, arbeidsstrøm tilbake) og PE (beskyttelsesjord, kun feilstrøm). Etter tavlen er de alltid to separate ledere.","concept":"TN = jordet nøytralpunkt ved transformator. C = PEN-kombinert leder fra transformator til tavle. S = separate N og PE fra tavle ut til forbrukerne. Splitten skjer én gang, ved tavlen — ikke ved hver stikkontakt. Etter splitten er det forbudt å koble N og PE sammen igjen (ville tilbakeføre til TN-C).","practical":"Inntakskabelen 4G16 ankommer tavlen. Montøren kobler PEN til kombinert N/PE-skinne via kortslutningsplate. Derfra går separate N-ledere (blå) og PE-ledere (grønngul) ut til kursene. Montøren sjekker med multimeter at PE-skinnen og N-skinnen ikke bærer arbeidsstrøm på PE etter splitten.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Hver stikkontakt» er et klassisk feil svar — splitting ved stikkontaktene ville bety at PEN-leder gikk hele veien, noe som er forbudt etter inntaket. «Aldri» er totalt galt for norsk standard.","wrong_options":[{"option_text":"Hver stikkontakt","reason":"PEN splittes ikke i hver stikkontakt. Det skjer én gang — i fordelingstavlen. Fra tavlen er N og PE alltid separate."},{"option_text":"Kun solcelle","reason":"Solcelleanlegg har sin egen tilknytningsproblematikk. TN-C-S gjelder det ordinære nettilknyttede inntakssystemet."},{"option_text":"Aldri","reason":"I norsk standard praksis splittes alltid PEN i tavlen. «Aldri» er direkte feil."}],"rule":"I TN-C-S splittes PEN én gang — i fordelingstavlen — til N og PE. Fra tavlen og ut er de alltid to separate ledere.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Fordelingstavle', true, 1),
    (q_id, 'B', 'Hver stikkontakt', false, 2),
    (q_id, 'C', 'Kun solcelle', false, 3),
    (q_id, 'D', 'Aldri', false, 4);

  -- installasjon/jording-potential
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-potential';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/jording-potential';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Formål med jording (PE) er:',
    'Riktig svar: Feilstrømvei og beskyttelse mot farlig spenning på kapsling

Hvorfor riktig svar er riktig
PE-lederens formål er todelt: 1) Den gir feilstrøm en lavimpedans returvei til transformatoren, slik at vernet utløser raskt ved isolasjonssvikt. 2) Den holder metallkapslinger (vaskemaskiner, stekeovner, sikringsskapet) på jordpotensial, slik at en person som berører dem ikke får sjokk. PE erstatter ikke RCD — de to jobber sammen.

Hva konseptet betyr
PE skaper en ledende sti fra metallkapsling → PE-leder → tavle → PEN → transformator. Ved isolasjonssvikt i en motor går feilstrøm gjennom denne veien og utløser automaten eller RCD. Uten PE ville kapslinger kunnet stå spenningssatt lenge — og personen som berørte dem ville blitt en del av kretsen.

Praktisk eksempel fra elektrikerfaget
Vaskemaskinen får isolasjonssvikt i motoren — fase berører metallkassen. Siden kassen er koblet til PE (grønngul leder i stikkontakten), renner feilstrøm gjennom PE-lederen og utløser 30 mA RCD på under 40 ms. Ingen sjokk for personen. Uten PE hadde kassen stått på 230 V til noen tok i den.

⚠️ Typisk eksamensfelle
«Erstatte RCD» og «redusere kabeldimensjon» er helt feil formål for PE. PE og RCD utfyller hverandre — de erstatter ikke hverandre. PE uten RCD er ikke tilstrekkelig personvern alene.

Hvorfor de andre svarene er feil
• Øke spenningen i nøytralleder — PE øker ikke spenningen i nøytralen — den fører feilstrøm til jord. Disse er to fullstendig ulike funksjoner.
• Erstatte jordfeilvern fullt ut — PE erstatter ikke RCD. PE er feilstrømveien; RCD er sensoren som oppdager lekkasjen. Begge er nødvendige i TN.
• Redusere kabeldimensjon uten beregning — PE reduserer ikke kabeldimensjon. Kabel dimensjoneres fra Ib og Iz — PE er en sikkerhetsleder, ikke en dimensjoneringsparameter.

Huskeregel
PE gir to ting: feilstrømvei som utløser vernet, og sikker kapsling for alle metalloverflater. Begge deler er livsviktige.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Feilstrømvei og beskyttelse mot farlig spenning på kapsling","why_correct":"PE-lederens formål er todelt: 1) Den gir feilstrøm en lavimpedans returvei til transformatoren, slik at vernet utløser raskt ved isolasjonssvikt. 2) Den holder metallkapslinger (vaskemaskiner, stekeovner, sikringsskapet) på jordpotensial, slik at en person som berører dem ikke får sjokk. PE erstatter ikke RCD — de to jobber sammen.","concept":"PE skaper en ledende sti fra metallkapsling → PE-leder → tavle → PEN → transformator. Ved isolasjonssvikt i en motor går feilstrøm gjennom denne veien og utløser automaten eller RCD. Uten PE ville kapslinger kunnet stå spenningssatt lenge — og personen som berørte dem ville blitt en del av kretsen.","practical":"Vaskemaskinen får isolasjonssvikt i motoren — fase berører metallkassen. Siden kassen er koblet til PE (grønngul leder i stikkontakten), renner feilstrøm gjennom PE-lederen og utløser 30 mA RCD på under 40 ms. Ingen sjokk for personen. Uten PE hadde kassen stått på 230 V til noen tok i den.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Erstatte RCD» og «redusere kabeldimensjon» er helt feil formål for PE. PE og RCD utfyller hverandre — de erstatter ikke hverandre. PE uten RCD er ikke tilstrekkelig personvern alene.","wrong_options":[{"option_text":"Øke spenningen i nøytralleder","reason":"PE øker ikke spenningen i nøytralen — den fører feilstrøm til jord. Disse er to fullstendig ulike funksjoner."},{"option_text":"Erstatte jordfeilvern fullt ut","reason":"PE erstatter ikke RCD. PE er feilstrømveien; RCD er sensoren som oppdager lekkasjen. Begge er nødvendige i TN."},{"option_text":"Redusere kabeldimensjon uten beregning","reason":"PE reduserer ikke kabeldimensjon. Kabel dimensjoneres fra Ib og Iz — PE er en sikkerhetsleder, ikke en dimensjoneringsparameter."}],"rule":"PE gir to ting: feilstrømvei som utløser vernet, og sikker kapsling for alle metalloverflater. Begge deler er livsviktige.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Feilstrømvei og beskyttelse mot farlig spenning på kapsling', true, 1),
    (q_id, 'B', 'Øke spenningen i nøytralleder', false, 2),
    (q_id, 'C', 'Erstatte jordfeilvern fullt ut', false, 3),
    (q_id, 'D', 'Redusere kabeldimensjon uten beregning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-potential';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/jording-potential';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Potentialutjevning kobler:',
    'Riktig svar: Ledende deler for å unngå potensialforskjell

Hvorfor riktig svar er riktig
Potentialutjevning binder alle ledende deler i et rom — vannrør, avløpsrør, dusjarmatur, badekar — til same potensial via PE. Poenget er at selv om én del uventet får spenning ved en feil, skal det ikke oppstå farlig potensialforskjell mellom de delene et menneske kan berøre samtidig. Det er ikke en kobling av strømledere.

Hva konseptet betyr
Ved isolasjonssvikt kan metallrør få spenning på seg. Uten utjevning kan det være 230 V mellom dusjhodet og avløpsrøret — begge deler du berører i dusjen. Med supplerende utjevning (lokalt i bad) og hovedutjevning (til tavle) er alle deler på samme potensial, og potensialforskjellen er nær null.

Praktisk eksempel fra elektrikerfaget
Montøren installerer ny dusj. Han kobler grønngul utjevningsleder fra kobberrøret under badekaret, rørfestet og dusjstangen til utjevningsskinnen under vasken, som igjen er koblet til PE-skinnen i tavlen. Kontinuitetstest bekrefter under 1 Ω mellom alle deler. Farlig potensialforskjell er eliminert.

⚠️ Typisk eksamensfelle
«Kun fase og fase» og «kun N og L» høres ut som kobling av strøm — men potentialutjevning handler om å binde passive ledende konstruksjonsdeler til samme potensial. Det er ingen arbeidsstrøm i utjevningslederne under normal drift.

Hvorfor de andre svarene er feil
• Kun fase og fase — Kobling av fase og fase er kortslutning eller trefasekobling — ingenting med utjevning. Utjevning kobler passive metallkonstruksjoner.
• Kun N og L — N og L er arbeidslederne — utjevning kobler rør, armaturer og kapper til PE, ikke arbeidslederne til hverandre.
• Ingenting — Utjevningsledere kobler definitivt noe — alle ledende deler i badet til PE. «Ingenting» er direkte galt.

Huskeregel
Potentialutjevning binder alle metalloverflater du kan berøre i en sone til PE. Hvis du ikke gjør dette, kan det oppstå dødelig potensialforskjell ved feil.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Ledende deler for å unngå potensialforskjell","why_correct":"Potentialutjevning binder alle ledende deler i et rom — vannrør, avløpsrør, dusjarmatur, badekar — til same potensial via PE. Poenget er at selv om én del uventet får spenning ved en feil, skal det ikke oppstå farlig potensialforskjell mellom de delene et menneske kan berøre samtidig. Det er ikke en kobling av strømledere.","concept":"Ved isolasjonssvikt kan metallrør få spenning på seg. Uten utjevning kan det være 230 V mellom dusjhodet og avløpsrøret — begge deler du berører i dusjen. Med supplerende utjevning (lokalt i bad) og hovedutjevning (til tavle) er alle deler på samme potensial, og potensialforskjellen er nær null.","practical":"Montøren installerer ny dusj. Han kobler grønngul utjevningsleder fra kobberrøret under badekaret, rørfestet og dusjstangen til utjevningsskinnen under vasken, som igjen er koblet til PE-skinnen i tavlen. Kontinuitetstest bekrefter under 1 Ω mellom alle deler. Farlig potensialforskjell er eliminert.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kun fase og fase» og «kun N og L» høres ut som kobling av strøm — men potentialutjevning handler om å binde passive ledende konstruksjonsdeler til samme potensial. Det er ingen arbeidsstrøm i utjevningslederne under normal drift.","wrong_options":[{"option_text":"Kun fase og fase","reason":"Kobling av fase og fase er kortslutning eller trefasekobling — ingenting med utjevning. Utjevning kobler passive metallkonstruksjoner."},{"option_text":"Kun N og L","reason":"N og L er arbeidslederne — utjevning kobler rør, armaturer og kapper til PE, ikke arbeidslederne til hverandre."},{"option_text":"Ingenting","reason":"Utjevningsledere kobler definitivt noe — alle ledende deler i badet til PE. «Ingenting» er direkte galt."}],"rule":"Potentialutjevning binder alle metalloverflater du kan berøre i en sone til PE. Hvis du ikke gjør dette, kan det oppstå dødelig potensialforskjell ved feil.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Ledende deler for å unngå potensialforskjell', true, 1),
    (q_id, 'B', 'Kun fase og fase', false, 2),
    (q_id, 'C', 'Kun N og L', false, 3),
    (q_id, 'D', 'Ingenting', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-potential';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/jording-potential';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'I TN-system kommer jord tilbake via:',
    'Riktig svar: PE/PEN til transformator

Hvorfor riktig svar er riktig
I TN-systemet er transformatorens nøytralpunkt jordet. Det betyr at jordfeilstrøm kan returnere via PE (og PEN) hele veien tilbake til transformatoren — og lukke kretsen med lav impedans. Denne lukkede sløyfen er hele grunnlaget for at automaten kan utløse raskt ved jordfeil. Luft, isolasjon og batteri kan ikke lede strøm tilbake.

Hva konseptet betyr
TN = Terra (jord) + Nøytral jordet. Returveien ved jordfeil er: feilsted → PE-leder i kursen → PE-skinne i tavle → PEN i inntakskabel → jordpunkt ved transformator. Lav impedans i sløyfen gir høy feilstrøm som utløser automaten raskt. Sløyfeimpedans måles for å verifisere dette.

Praktisk eksempel fra elektrikerfaget
Jordfeil i komfyr på bad — feilstrøm går fra isolasjonssvikt, via metallkassen til PE-lederen, gjennom tavlen, via inntaks-PEN til transformatoren, og tilbake via faselederen. B25 løser ut på under 0,4 sekunder. Montøren forstår dette ved feilsøking — høy sløyfeimpedans ville ha forsinket utløsningen.

⚠️ Typisk eksamensfelle
«Via luft», «isolasjon» og «batteri» er konstruert for å virke absurde — men under eksamen kan distraksjon føre til at man velger feil alternativ. TN-jord returnerer alltid via PE/PEN som ledende metall — ikke gjennom luft.

Hvorfor de andre svarene er feil
• Kun luft — Feilstrøm returnerer ikke via luft. Luft er isolator og leder ikke strøm under normale betingelser.
• Kun isolasjon — Isolasjon hindrer strøm — det er dens hensikt. Det kan ikke fungere som returvei for feilstrøm.
• Kun batteri — Batteri er ikke del av nettjordingssystemet. Det er en separat energikilde.

Huskeregel
I TN-systemet returnerer jordfeilstrøm via PE/PEN til transformatoren. Denne ledende sløyfen er forutsetningen for at automaten utløser raskt.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"PE/PEN til transformator","why_correct":"I TN-systemet er transformatorens nøytralpunkt jordet. Det betyr at jordfeilstrøm kan returnere via PE (og PEN) hele veien tilbake til transformatoren — og lukke kretsen med lav impedans. Denne lukkede sløyfen er hele grunnlaget for at automaten kan utløse raskt ved jordfeil. Luft, isolasjon og batteri kan ikke lede strøm tilbake.","concept":"TN = Terra (jord) + Nøytral jordet. Returveien ved jordfeil er: feilsted → PE-leder i kursen → PE-skinne i tavle → PEN i inntakskabel → jordpunkt ved transformator. Lav impedans i sløyfen gir høy feilstrøm som utløser automaten raskt. Sløyfeimpedans måles for å verifisere dette.","practical":"Jordfeil i komfyr på bad — feilstrøm går fra isolasjonssvikt, via metallkassen til PE-lederen, gjennom tavlen, via inntaks-PEN til transformatoren, og tilbake via faselederen. B25 løser ut på under 0,4 sekunder. Montøren forstår dette ved feilsøking — høy sløyfeimpedans ville ha forsinket utløsningen.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Via luft», «isolasjon» og «batteri» er konstruert for å virke absurde — men under eksamen kan distraksjon føre til at man velger feil alternativ. TN-jord returnerer alltid via PE/PEN som ledende metall — ikke gjennom luft.","wrong_options":[{"option_text":"Kun luft","reason":"Feilstrøm returnerer ikke via luft. Luft er isolator og leder ikke strøm under normale betingelser."},{"option_text":"Kun isolasjon","reason":"Isolasjon hindrer strøm — det er dens hensikt. Det kan ikke fungere som returvei for feilstrøm."},{"option_text":"Kun batteri","reason":"Batteri er ikke del av nettjordingssystemet. Det er en separat energikilde."}],"rule":"I TN-systemet returnerer jordfeilstrøm via PE/PEN til transformatoren. Denne ledende sløyfen er forutsetningen for at automaten utløser raskt.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'PE/PEN til transformator', true, 1),
    (q_id, 'B', 'Kun luft', false, 2),
    (q_id, 'C', 'Kun isolasjon', false, 3),
    (q_id, 'D', 'Kun batteri', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'jording-potential';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/jording-potential';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'PE-leder skal:',
    'Riktig svar: Aldri brytes for å «fikse» jordfeil

Hvorfor riktig svar er riktig
PE-lederen er sikkerhetssystemets ryggrad. Bryter du PE — selv med godt formål, som å stoppe en irriterende RCD — fjerner du feilstrømveien. Neste gang det oppstår isolasjonssvikt, vil kapslinger stå spenningssatt uten at noen vern utløser. Det er direkte livsfarlig.

Hva konseptet betyr
PE er obligatorisk og permanent. Å bryte PE for å «fikse» en utløsende RCD er en livsfarlig kortsiktig løsning — feilen som utløser RCD-en finnes fortsatt, men nå er det ingen som varsler om den. Riktig handling er å reparere isolasjonsfeil, bytte defekt utstyr eller finne lekkasjestrøm.

Praktisk eksempel fra elektrikerfaget
RCD løser ut på vaskekjøkkenet. Huseieren klipper PE-lederne i vaskemaskinstikkontakten for å «fikse» problemet. RCD slutter å løse ut — men neste gang motoren lekker, er metallkassen på vaskemaskinen på 230 V. Den neste som åpner luken risikerer elektrokusjon. Montøren som kommer inn etterpå finner isolasjonssvikten, bytter vaskemaskinen og gjenoppretter PE.

⚠️ Typisk eksamensfelle
«Alltid fjernes», «byttes med N» og «brukes som fase» er alle direkte farlige. I praksis skjer slike feil — særlig bytte av PE og N — hos folk som ikke vet bedre. Hold disse funksjonene klart adskilt.

Hvorfor de andre svarene er feil
• Alltid fjernes — PE skal aldri fjernes. Den er obligatorisk sikkerhetsleder og ikke et tillegg som kan hoppes over.
• Byttes med N — PE og N skal aldri byttes om. N fører arbeidsstrøm; PE fører kun feilstrøm. Forveksling er direkte farlig.
• Kun brukes som fase — PE skal aldri brukes som fase. Den er beskyttelsesjord og ikke en strømleder.

Huskeregel
Hvis RCD-en løser ut, er det et symptom på en feil — finn og reparer feilen. Å bryte PE er livsfarlig og forbudt.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Aldri brytes for å «fikse» jordfeil","why_correct":"PE-lederen er sikkerhetssystemets ryggrad. Bryter du PE — selv med godt formål, som å stoppe en irriterende RCD — fjerner du feilstrømveien. Neste gang det oppstår isolasjonssvikt, vil kapslinger stå spenningssatt uten at noen vern utløser. Det er direkte livsfarlig.","concept":"PE er obligatorisk og permanent. Å bryte PE for å «fikse» en utløsende RCD er en livsfarlig kortsiktig løsning — feilen som utløser RCD-en finnes fortsatt, men nå er det ingen som varsler om den. Riktig handling er å reparere isolasjonsfeil, bytte defekt utstyr eller finne lekkasjestrøm.","practical":"RCD løser ut på vaskekjøkkenet. Huseieren klipper PE-lederne i vaskemaskinstikkontakten for å «fikse» problemet. RCD slutter å løse ut — men neste gang motoren lekker, er metallkassen på vaskemaskinen på 230 V. Den neste som åpner luken risikerer elektrokusjon. Montøren som kommer inn etterpå finner isolasjonssvikten, bytter vaskemaskinen og gjenoppretter PE.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Alltid fjernes», «byttes med N» og «brukes som fase» er alle direkte farlige. I praksis skjer slike feil — særlig bytte av PE og N — hos folk som ikke vet bedre. Hold disse funksjonene klart adskilt.","wrong_options":[{"option_text":"Alltid fjernes","reason":"PE skal aldri fjernes. Den er obligatorisk sikkerhetsleder og ikke et tillegg som kan hoppes over."},{"option_text":"Byttes med N","reason":"PE og N skal aldri byttes om. N fører arbeidsstrøm; PE fører kun feilstrøm. Forveksling er direkte farlig."},{"option_text":"Kun brukes som fase","reason":"PE skal aldri brukes som fase. Den er beskyttelsesjord og ikke en strømleder."}],"rule":"Hvis RCD-en løser ut, er det et symptom på en feil — finn og reparer feilen. Å bryte PE er livsfarlig og forbudt.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Aldri brytes for å «fikse» jordfeil', true, 1),
    (q_id, 'B', 'Alltid fjernes', false, 2),
    (q_id, 'C', 'Byttes med N', false, 3),
    (q_id, 'D', 'Kun brukes som fase', false, 4);

  -- installasjon/kabel-dimensjonering
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kabel-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/kabel-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Kabeldimensjon velges blant annet etter:',
    'Riktig svar: Belastning og forlegning

Hvorfor riktig svar er riktig
Kabeldimensjonen (mm²) bestemmer kabelens strømføringsevne Iz. For å velge riktig dimensjon trenger du to ting: hvor mye strøm kretsen faktisk trekker (Ib) og hvilken installasjonsmetode som brukes (forlegning påvirker kjøling og dermed Iz). Farge, verktøymerke og lengde uten strøm gir ingenting av dette.

Hva konseptet betyr
Iz er hentet fra tabeller i NEK 400 etter installasjonsmetode: kabel i luft har høyere Iz enn kabel i rør i isolert vegg. Regelen Iz ≥ In ≥ Ib binder dem sammen: kabelen tåler vernets strøm, vernet beskytter kabelen og er satt til å tillate belastningsstrøm. Alle tre størrelser henger sammen.

Praktisk eksempel fra elektrikerfaget
Montøren skal legge kurs for badstue: P = 3000 W, U = 230 V, Ib = 13 A. Kabelen legges i rør i isolert vegg — NEK 400 tabell gir Iz for 2,5 mm² i rør i vegg ≈ 16 A. B16 som vern. Iz(16) ≥ In(16) ≥ Ib(13) — alle krav oppfylt. Uten riktig Iz fra forleggingstabellen kan kabelen dimensjoneres feil.

⚠️ Typisk eksamensfelle
Farge, verktøymerke og «lengde uten strøm» er konstruerte distraktorer. Tenk alltid: hva sier noe om STRØM og VARME? Det er Ib og forlegning. Lengde kan påvirke spenningsfall, men ikke dimensjoneringen av Iz mot Ib.

Hvorfor de andre svarene er feil
• Kun farge — Kabel farge følger standard (grønngul = PE, blå = N, brun/svart = fase) — fargen sier ingenting om tverrsnitt og dimensjonering.
• Kun merke på verktøy — Merke på verktøy er helt irrelevant for kabelvalg. Ib og Iz styrer kabeltverrsnitt.
• Kun lengde uten strøm — Lengde alene uten kjent strøm gir ikke dimensjon. Spenningsfall er en separat beregning som kan krevere større kabel, men utgangspunktet er alltid Ib og Iz.

Huskeregel
Kabeldimensjon velges fra to ting: belastningsstrøm Ib og forlegning (Iz). Slå opp Iz i tabell etter installasjonsmetode og pass at Iz ≥ In ≥ Ib.

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Belastning og forlegning","why_correct":"Kabeldimensjonen (mm²) bestemmer kabelens strømføringsevne Iz. For å velge riktig dimensjon trenger du to ting: hvor mye strøm kretsen faktisk trekker (Ib) og hvilken installasjonsmetode som brukes (forlegning påvirker kjøling og dermed Iz). Farge, verktøymerke og lengde uten strøm gir ingenting av dette.","concept":"Iz er hentet fra tabeller i NEK 400 etter installasjonsmetode: kabel i luft har høyere Iz enn kabel i rør i isolert vegg. Regelen Iz ≥ In ≥ Ib binder dem sammen: kabelen tåler vernets strøm, vernet beskytter kabelen og er satt til å tillate belastningsstrøm. Alle tre størrelser henger sammen.","practical":"Montøren skal legge kurs for badstue: P = 3000 W, U = 230 V, Ib = 13 A. Kabelen legges i rør i isolert vegg — NEK 400 tabell gir Iz for 2,5 mm² i rør i vegg ≈ 16 A. B16 som vern. Iz(16) ≥ In(16) ≥ Ib(13) — alle krav oppfylt. Uten riktig Iz fra forleggingstabellen kan kabelen dimensjoneres feil.","exam_trap":"⚠️ **Typisk eksamensfelle:** Farge, verktøymerke og «lengde uten strøm» er konstruerte distraktorer. Tenk alltid: hva sier noe om STRØM og VARME? Det er Ib og forlegning. Lengde kan påvirke spenningsfall, men ikke dimensjoneringen av Iz mot Ib.","wrong_options":[{"option_text":"Kun farge","reason":"Kabel farge følger standard (grønngul = PE, blå = N, brun/svart = fase) — fargen sier ingenting om tverrsnitt og dimensjonering."},{"option_text":"Kun merke på verktøy","reason":"Merke på verktøy er helt irrelevant for kabelvalg. Ib og Iz styrer kabeltverrsnitt."},{"option_text":"Kun lengde uten strøm","reason":"Lengde alene uten kjent strøm gir ikke dimensjon. Spenningsfall er en separat beregning som kan krevere større kabel, men utgangspunktet er alltid Ib og Iz."}],"rule":"Kabeldimensjon velges fra to ting: belastningsstrøm Ib og forlegning (Iz). Slå opp Iz i tabell etter installasjonsmetode og pass at Iz ≥ In ≥ Ib.","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Belastning og forlegning', true, 1),
    (q_id, 'B', 'Kun farge', false, 2),
    (q_id, 'C', 'Kun merke på verktøy', false, 3),
    (q_id, 'D', 'Kun lengde uten strøm', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kabel-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/kabel-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    '3G2,5 betyr:',
    'Riktig svar: 3 ledere, 2,5 mm²

Hvorfor riktig svar er riktig
Kabelmerking er en standardisert kode: antall ledere, G (med grønngul jord) og tverrsnitt i mm². 3G2,5 betyr altså tre ledere (L, N og PE) med 2,5 mm² tverrsnitt. Ikke kilowatt, ikke volt, ikke antall kurs og ikke meter.

Hva konseptet betyr
Systemet fungerer slik: første tall = antall ledere, G = inkludert jord (grønngul PE), siste tall = tverrsnitt mm². 3G2,5 = L + N + PE, alle 2,5 mm². 5G6 = L1 + L2 + L3 + N + PE, alle 6 mm² (til komfyr). Uten G = ingen grønngul jordleder inkludert (sjeldnere i installasjonskabel).

Praktisk eksempel fra elektrikerfaget
Montøren bestiller materiell til tre nye kurser: stue og gang (3G2,5), komfyr (5G6), varmepumpe utvendig enhet (3G4). Han leser merkingen på kabeldrum og sjekker mot prosjekteringstegningen. Feil bestilling av kabel koster tid og ekstra arbeid.

⚠️ Typisk eksamensfelle
Tallene i 3G2,5 ligner på kilowatt, volt, ampere og meter — og kandidater kan assosiere feil. Nøkkelregelen: kabelmerking handler alltid om ANTALL LEDERE og TVERRSNITT, aldri om effekt, spenning eller lengde.

Hvorfor de andre svarene er feil
• 3 kW, 2,5 timer — 3 kW og 2,5 timer er effekt og tid — helt andre fysiske størrelser. Kabelmerking handler ikke om disse.
• 3 V, 2,5 A — 3 V og 2,5 A er spenning og strøm — ikke kabelens tverrsnittsmerking.
• 3 kurs, 2,5 m — 3 kurs og 2,5 m er antall kurser og lengde — ikke hva 3G2,5 betyr.

Huskeregel
3G2,5 = 3 ledere med jord (G), 2,5 mm² tverrsnitt. Antall ledere × G × tverrsnitt — aldri effekt, spenning eller lengde.

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"3 ledere, 2,5 mm²","why_correct":"Kabelmerking er en standardisert kode: antall ledere, G (med grønngul jord) og tverrsnitt i mm². 3G2,5 betyr altså tre ledere (L, N og PE) med 2,5 mm² tverrsnitt. Ikke kilowatt, ikke volt, ikke antall kurs og ikke meter.","concept":"Systemet fungerer slik: første tall = antall ledere, G = inkludert jord (grønngul PE), siste tall = tverrsnitt mm². 3G2,5 = L + N + PE, alle 2,5 mm². 5G6 = L1 + L2 + L3 + N + PE, alle 6 mm² (til komfyr). Uten G = ingen grønngul jordleder inkludert (sjeldnere i installasjonskabel).","practical":"Montøren bestiller materiell til tre nye kurser: stue og gang (3G2,5), komfyr (5G6), varmepumpe utvendig enhet (3G4). Han leser merkingen på kabeldrum og sjekker mot prosjekteringstegningen. Feil bestilling av kabel koster tid og ekstra arbeid.","exam_trap":"⚠️ **Typisk eksamensfelle:** Tallene i 3G2,5 ligner på kilowatt, volt, ampere og meter — og kandidater kan assosiere feil. Nøkkelregelen: kabelmerking handler alltid om ANTALL LEDERE og TVERRSNITT, aldri om effekt, spenning eller lengde.","wrong_options":[{"option_text":"3 kW, 2,5 timer","reason":"3 kW og 2,5 timer er effekt og tid — helt andre fysiske størrelser. Kabelmerking handler ikke om disse."},{"option_text":"3 V, 2,5 A","reason":"3 V og 2,5 A er spenning og strøm — ikke kabelens tverrsnittsmerking."},{"option_text":"3 kurs, 2,5 m","reason":"3 kurs og 2,5 m er antall kurser og lengde — ikke hva 3G2,5 betyr."}],"rule":"3G2,5 = 3 ledere med jord (G), 2,5 mm² tverrsnitt. Antall ledere × G × tverrsnitt — aldri effekt, spenning eller lengde.","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '3 ledere, 2,5 mm²', true, 1),
    (q_id, 'B', '3 kW, 2,5 timer', false, 2),
    (q_id, 'C', '3 V, 2,5 A', false, 3),
    (q_id, 'D', '3 kurs, 2,5 m', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kabel-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/kabel-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Grunnregel for dimensjonering:',
    'Riktig svar: Iz ≥ In ≥ Ib (forenklet)

Hvorfor riktig svar er riktig
Grunnregelen Iz ≥ In ≥ Ib sikrer at systemet er koordinert: kabelen tåler vernets utløsningsstrøm, og vernet er satt til å beskytte kabelen mens det tillater den faktiske belastningsstrømmen. Bryter du denne regelen — f.eks. for stor vern mot liten kabel — kan kabelen overopphetes og brenne før vernet løser ut.

Hva konseptet betyr
Iz = kabelens strømføringsevne fra tabell etter forlegning. In = vernets nominelle strøm (merket på automaten, f.eks. B16 = 16 A). Ib = beregnet belastningsstrøm fra P/U. Regelen er at alle tre er koordinert: Iz ≥ In betyr kabel tåler vernets strøm; In ≥ Ib betyr vernet tillater normal drift uten unødig utløsning.

Praktisk eksempel fra elektrikerfaget
Stue: Ib = 14 A, velg B16 (In = 16 A), 3G2,5 i rør gir Iz ≈ 20 A. Sjekk: Iz(20) ≥ In(16) ≥ Ib(14) ✓. Badstue: Ib = 13 A, velg B16, 3G2,5 frittvil Iz ≈ 23 A. Sjekk: Iz(23) ≥ In(16) ≥ Ib(13) ✓. Regelen er enkel å sjekke når du har tre tall.

⚠️ Typisk eksamensfelle
«Minst mulig kabel» virker kostnadseffektivt, og «størst mulig vern» virker som ekstra sikkerhet. Begge er farlige — for liten kabel overopphetes, for stort vern beskytter ikke kabelen. Koordinering er obligatorisk.

Hvorfor de andre svarene er feil
• Kabel alltid minst mulig — Minst mulig kabel uten beregning gir overoppheting. Kabelen må dimensjoneres etter Ib og forlegning — ikke etter ønske om å spare.
• Vern alltid størst mulig uten kontroll — Størst mulig vern uten koordinering gir dårlig kabelbeskyttelse. Vernet løser ikke ut ved overbelastning av kabelen.
• Ingen regler — Det finnes klare regler — Iz ≥ In ≥ Ib er fundamentet for all dimensjonering i NEK 400.

Huskeregel
Sjekk alltid: Iz ≥ In ≥ Ib. Kabelen tåler vernets strøm; vernet er satt til å tillate belastningen.

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Iz ≥ In ≥ Ib (forenklet)","why_correct":"Grunnregelen Iz ≥ In ≥ Ib sikrer at systemet er koordinert: kabelen tåler vernets utløsningsstrøm, og vernet er satt til å beskytte kabelen mens det tillater den faktiske belastningsstrømmen. Bryter du denne regelen — f.eks. for stor vern mot liten kabel — kan kabelen overopphetes og brenne før vernet løser ut.","concept":"Iz = kabelens strømføringsevne fra tabell etter forlegning. In = vernets nominelle strøm (merket på automaten, f.eks. B16 = 16 A). Ib = beregnet belastningsstrøm fra P/U. Regelen er at alle tre er koordinert: Iz ≥ In betyr kabel tåler vernets strøm; In ≥ Ib betyr vernet tillater normal drift uten unødig utløsning.","practical":"Stue: Ib = 14 A, velg B16 (In = 16 A), 3G2,5 i rør gir Iz ≈ 20 A. Sjekk: Iz(20) ≥ In(16) ≥ Ib(14) ✓. Badstue: Ib = 13 A, velg B16, 3G2,5 frittvil Iz ≈ 23 A. Sjekk: Iz(23) ≥ In(16) ≥ Ib(13) ✓. Regelen er enkel å sjekke når du har tre tall.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Minst mulig kabel» virker kostnadseffektivt, og «størst mulig vern» virker som ekstra sikkerhet. Begge er farlige — for liten kabel overopphetes, for stort vern beskytter ikke kabelen. Koordinering er obligatorisk.","wrong_options":[{"option_text":"Kabel alltid minst mulig","reason":"Minst mulig kabel uten beregning gir overoppheting. Kabelen må dimensjoneres etter Ib og forlegning — ikke etter ønske om å spare."},{"option_text":"Vern alltid størst mulig uten kontroll","reason":"Størst mulig vern uten koordinering gir dårlig kabelbeskyttelse. Vernet løser ikke ut ved overbelastning av kabelen."},{"option_text":"Ingen regler","reason":"Det finnes klare regler — Iz ≥ In ≥ Ib er fundamentet for all dimensjonering i NEK 400."}],"rule":"Sjekk alltid: Iz ≥ In ≥ Ib. Kabelen tåler vernets strøm; vernet er satt til å tillate belastningen.","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Iz ≥ In ≥ Ib (forenklet)', true, 1),
    (q_id, 'B', 'Kabel alltid minst mulig', false, 2),
    (q_id, 'C', 'Vern alltid størst mulig uten kontroll', false, 3),
    (q_id, 'D', 'Ingen regler', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'kabel-dimensjonering';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/kabel-dimensjonering';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'For liten kabel ved høy strøm gir:',
    'Riktig svar: Overoppheting og brannfare

Hvorfor riktig svar er riktig
En for liten kabel har for høy elektrisk motstand. Når strøm over kabelens kapasitet løper gjennom, omdannes den ekstra elektriske energien til varme (P = I²R). Over tid økes temperaturen, isolasjonen brytes ned, og det kan starte brann i veggen — uten at noe vern nødvendigvis har løst ut, fordi feilen er i kabelen, ikke i vernet.

Hva konseptet betyr
Kabelens strømføringsevne Iz er det øvre grensen for kontinuerlig strøm uten termisk skade. Over Iz stiger temperaturen over isolasjonens grense. Et for lite vern beskytter kabelen; et for stort vern beskytter ikke kabelen og lar overbelastning skje. Derfor er Iz ≥ In obligatorisk.

Praktisk eksempel fra elektrikerfaget
1,5 mm² kabel (Iz ≈ 13 A i rør) brukt på en kurs med B20 vern og faktisk last på 18 A. B20 løser ikke ut — strømmen er under In. Men kabelen er over Iz og varmes opp. Etter måneder med slik overbelastning begynner isolasjonen å smelte bak en veggplate. Brann oppstår uten noen advarsel. Montøren oppgraderer til 2,5 mm² og B16.

⚠️ Typisk eksamensfelle
«Lavere risiko» og «bedre isolasjon» er direkte motsatt av hva som faktisk skjer. For liten kabel gir alltid høyere risiko — aldri lavere. Overoppheting er det grunnleggende problemet.

Hvorfor de andre svarene er feil
• Lavere risiko — Overoppheting øker risikoen — den senker den ikke. For liten kabel er en av de vanligste branntårsakene i norske boliger.
• Bedre isolasjon alltid — Overoppheting svekker isolasjonen — den forbedrer den ikke. Høy temperatur bryter ned polymerene i isolasjonsmaterialet over tid.
• Ingen effekt — For liten kabel har svært stor effekt — termisk nedbrytning og brannfare. «Ingen effekt» er direkte feil.

Huskeregel
Hvis kabelen er for liten for strømmen som løper, overopphetes den og kan starte brann. Sørg alltid for at Iz ≥ In.

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Overoppheting og brannfare","why_correct":"En for liten kabel har for høy elektrisk motstand. Når strøm over kabelens kapasitet løper gjennom, omdannes den ekstra elektriske energien til varme (P = I²R). Over tid økes temperaturen, isolasjonen brytes ned, og det kan starte brann i veggen — uten at noe vern nødvendigvis har løst ut, fordi feilen er i kabelen, ikke i vernet.","concept":"Kabelens strømføringsevne Iz er det øvre grensen for kontinuerlig strøm uten termisk skade. Over Iz stiger temperaturen over isolasjonens grense. Et for lite vern beskytter kabelen; et for stort vern beskytter ikke kabelen og lar overbelastning skje. Derfor er Iz ≥ In obligatorisk.","practical":"1,5 mm² kabel (Iz ≈ 13 A i rør) brukt på en kurs med B20 vern og faktisk last på 18 A. B20 løser ikke ut — strømmen er under In. Men kabelen er over Iz og varmes opp. Etter måneder med slik overbelastning begynner isolasjonen å smelte bak en veggplate. Brann oppstår uten noen advarsel. Montøren oppgraderer til 2,5 mm² og B16.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Lavere risiko» og «bedre isolasjon» er direkte motsatt av hva som faktisk skjer. For liten kabel gir alltid høyere risiko — aldri lavere. Overoppheting er det grunnleggende problemet.","wrong_options":[{"option_text":"Lavere risiko","reason":"Overoppheting øker risikoen — den senker den ikke. For liten kabel er en av de vanligste branntårsakene i norske boliger."},{"option_text":"Bedre isolasjon alltid","reason":"Overoppheting svekker isolasjonen — den forbedrer den ikke. Høy temperatur bryter ned polymerene i isolasjonsmaterialet over tid."},{"option_text":"Ingen effekt","reason":"For liten kabel har svært stor effekt — termisk nedbrytning og brannfare. «Ingen effekt» er direkte feil."}],"rule":"Hvis kabelen er for liten for strømmen som løper, overopphetes den og kan starte brann. Sørg alltid for at Iz ≥ In.","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Overoppheting og brannfare', true, 1),
    (q_id, 'B', 'Lavere risiko', false, 2),
    (q_id, 'C', 'Bedre isolasjon alltid', false, 3),
    (q_id, 'D', 'Ingen effekt', false, 4);

  -- installasjon/vern-selektivitet
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-selektivitet';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/vern-selektivitet';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Selektivitet betyr at:',
    'Riktig svar: Vern nærmest feilen løser ut først

Hvorfor riktig svar er riktig
Selektivitet betyr at kun vernet nærmest feilen — det som sitter rett foran den feilede kretsen — løser ut. Resten av anlegget forblir i drift. I en bolig betyr det at kortslutning i stuelyset bare slår ut stuekursen, ikke kjøkken, bad og gang. Uten selektivitet mister du alt strøm ved enhver liten feil.

Hva konseptet betyr
Selektivitet oppnås ved at undergruppevernene har lavere In og raskere utløsningstid enn overliggende vern. Automaten nærmest feilen ser mest strøm og reagerer raskest. Hovedvernet ser samme strøm, men er satt til høyere terskel og er tregere — det sitter stille. Selektivitet planlegges ved tavleprosjektering.

Praktisk eksempel fra elektrikerfaget
Kortslutning i lampe på stue. B16 for stuekursen løser ut — kun stuelyset slukker. Kjøkken, bad og gang forblir på. Montøren finner utløst B16 i tavlen, feilsøker og reparerer lampen. Uten selektivitet ville kortslutningen ha løst ut hovedvern B25 — hele huset spenningsløst.

⚠️ Typisk eksamensfelle
«Hele anlegget alltid» og «ingen vern løser ut» er begge gale ytterpunkter. Selektivitet er akkurat midtveien: riktig vern løser ut, resten forblir upåvirket.

Hvorfor de andre svarene er feil
• Hele anlegget alltid slås ut — Hele anlegget ut ved enhver feil er manglende selektivitet — dårlig prosjektering. I et selektivt system isoleres feilen lokalt.
• Ingen vern noensinne løser ut — Vern skal løse ut ved feil. Selektivitet handler om HVILKET vern som løser ut — ikke at ingen gjør det.
• Kun hovedvern brukes — Kun ett hovedvern uten undergruppeselektivitet gir alltid totalbortfall ved enhver feil, uansett størrelse.

Huskeregel
Selektivitet betyr at vernet nærmest feilen løser ut — resten forblir på. Hvis hele anlegget slås ut av en liten kursfeil, mangler selektivitet.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Vern nærmest feilen løser ut først","why_correct":"Selektivitet betyr at kun vernet nærmest feilen — det som sitter rett foran den feilede kretsen — løser ut. Resten av anlegget forblir i drift. I en bolig betyr det at kortslutning i stuelyset bare slår ut stuekursen, ikke kjøkken, bad og gang. Uten selektivitet mister du alt strøm ved enhver liten feil.","concept":"Selektivitet oppnås ved at undergruppevernene har lavere In og raskere utløsningstid enn overliggende vern. Automaten nærmest feilen ser mest strøm og reagerer raskest. Hovedvernet ser samme strøm, men er satt til høyere terskel og er tregere — det sitter stille. Selektivitet planlegges ved tavleprosjektering.","practical":"Kortslutning i lampe på stue. B16 for stuekursen løser ut — kun stuelyset slukker. Kjøkken, bad og gang forblir på. Montøren finner utløst B16 i tavlen, feilsøker og reparerer lampen. Uten selektivitet ville kortslutningen ha løst ut hovedvern B25 — hele huset spenningsløst.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Hele anlegget alltid» og «ingen vern løser ut» er begge gale ytterpunkter. Selektivitet er akkurat midtveien: riktig vern løser ut, resten forblir upåvirket.","wrong_options":[{"option_text":"Hele anlegget alltid slås ut","reason":"Hele anlegget ut ved enhver feil er manglende selektivitet — dårlig prosjektering. I et selektivt system isoleres feilen lokalt."},{"option_text":"Ingen vern noensinne løser ut","reason":"Vern skal løse ut ved feil. Selektivitet handler om HVILKET vern som løser ut — ikke at ingen gjør det."},{"option_text":"Kun hovedvern brukes","reason":"Kun ett hovedvern uten undergruppeselektivitet gir alltid totalbortfall ved enhver feil, uansett størrelse."}],"rule":"Selektivitet betyr at vernet nærmest feilen løser ut — resten forblir på. Hvis hele anlegget slås ut av en liten kursfeil, mangler selektivitet.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Vern nærmest feilen løser ut først', true, 1),
    (q_id, 'B', 'Hele anlegget alltid slås ut', false, 2),
    (q_id, 'C', 'Ingen vern noensinne løser ut', false, 3),
    (q_id, 'D', 'Kun hovedvern brukes', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-selektivitet';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/vern-selektivitet';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Typisk selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD gir ved jordfeil på kurs at:',
    'Riktig svar: 30 mA bør løse ut først

Hvorfor riktig svar er riktig
Med 30 mA gruppe-RCD og 300 mA hoved-RCD er prinsippet at 30 mA-vernet reagerer raskere og ved lavere differansestrøm. Ved jordfeil på en kurs (f.eks. vaskemaskin) ser 30 mA gruppe-RCD feilen direkte og løser ut — resten av boligen beholder strøm. 300 mA-vernet skal bare gripe inn hvis feilen er i fellesanlegget foran gruppe-RCD-ene.

Hva konseptet betyr
Selektivitet i RCD-hierarki fungerer på to måter: følsomhet (30 mA vs. 300 mA) og tid (gruppe-RCD er raskere, hoved-RCD er tidsforsinkede ''S-type''). Ved lokal jordfeil på kurs: 30 mA gruppe-RCD reagerer → 300 mA hoved-RCD sitter stille. Hvis feilen er i inntaksledningen: 300 mA hoved-RCD reagerer → alle gruppe-RCD-er avhengig av hoved-RCD slukker.

Praktisk eksempel fra elektrikerfaget
Jordfeil i vaskemaskin: 30 mA RCD for vaskekjøkken utløser. Stue, bad og kjøkken beholder strøm. Montøren isolerer vaskemaskin, måler isolasjon og finner feilen. 300 mA hoved-RCD har ikke rørt seg. Uten selektivitet i RCD hadde hele boligen mistet strøm ved vaskemaskinens jordfeil.

⚠️ Typisk eksamensfelle
«300 mA alltid slår ut alle» ignorerer det selektive prinsippet. 300 mA-vernet er der for feil FØR gruppevern — ikke for feil etter. Husk hierarkiet: 30 mA gruppe → 300 mA hoved.

Hvorfor de andre svarene er feil
• 300 mA alltid slår ut alle kurser uten unntak — 300 mA hoved-RCD skal ikke løse ut ved lokal jordfeil på en kurs — da har 30 mA gruppe-RCD-en gjort jobben sin. 300 mA er backup for fellesfeil.
• Ingen av vernene skal løse ut — RCD-ene skal løse ut ved jordfeil — det er hele poenget. Spørsmålet handler om rekkefølge og hierarki, ikke om å unngå utløsning.
• Begge vernene permanent deaktiveres — Permanent deaktivering av RCD er forbudt og livsfarlig. Selektivitet løser problemet på riktig måte.

Huskeregel
30 mA gruppe-RCD løser ut lokalt ved kursfeil. 300 mA hoved-RCD er backup for feil i fellesanlegget. De arbeider hierarkisk — ikke begge på én gang.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"30 mA bør løse ut først","why_correct":"Med 30 mA gruppe-RCD og 300 mA hoved-RCD er prinsippet at 30 mA-vernet reagerer raskere og ved lavere differansestrøm. Ved jordfeil på en kurs (f.eks. vaskemaskin) ser 30 mA gruppe-RCD feilen direkte og løser ut — resten av boligen beholder strøm. 300 mA-vernet skal bare gripe inn hvis feilen er i fellesanlegget foran gruppe-RCD-ene.","concept":"Selektivitet i RCD-hierarki fungerer på to måter: følsomhet (30 mA vs. 300 mA) og tid (gruppe-RCD er raskere, hoved-RCD er tidsforsinkede ''S-type''). Ved lokal jordfeil på kurs: 30 mA gruppe-RCD reagerer → 300 mA hoved-RCD sitter stille. Hvis feilen er i inntaksledningen: 300 mA hoved-RCD reagerer → alle gruppe-RCD-er avhengig av hoved-RCD slukker.","practical":"Jordfeil i vaskemaskin: 30 mA RCD for vaskekjøkken utløser. Stue, bad og kjøkken beholder strøm. Montøren isolerer vaskemaskin, måler isolasjon og finner feilen. 300 mA hoved-RCD har ikke rørt seg. Uten selektivitet i RCD hadde hele boligen mistet strøm ved vaskemaskinens jordfeil.","exam_trap":"⚠️ **Typisk eksamensfelle:** «300 mA alltid slår ut alle» ignorerer det selektive prinsippet. 300 mA-vernet er der for feil FØR gruppevern — ikke for feil etter. Husk hierarkiet: 30 mA gruppe → 300 mA hoved.","wrong_options":[{"option_text":"300 mA alltid slår ut alle kurser uten unntak","reason":"300 mA hoved-RCD skal ikke løse ut ved lokal jordfeil på en kurs — da har 30 mA gruppe-RCD-en gjort jobben sin. 300 mA er backup for fellesfeil."},{"option_text":"Ingen av vernene skal løse ut","reason":"RCD-ene skal løse ut ved jordfeil — det er hele poenget. Spørsmålet handler om rekkefølge og hierarki, ikke om å unngå utløsning."},{"option_text":"Begge vernene permanent deaktiveres","reason":"Permanent deaktivering av RCD er forbudt og livsfarlig. Selektivitet løser problemet på riktig måte."}],"rule":"30 mA gruppe-RCD løser ut lokalt ved kursfeil. 300 mA hoved-RCD er backup for feil i fellesanlegget. De arbeider hierarkisk — ikke begge på én gang.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', '30 mA bør løse ut først', true, 1),
    (q_id, 'B', '300 mA alltid slår ut alle kurser uten unntak', false, 2),
    (q_id, 'C', 'Ingen av vernene skal løse ut', false, 3),
    (q_id, 'D', 'Begge vernene permanent deaktiveres', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-selektivitet';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/vern-selektivitet';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Feil vernvalg kan gi:',
    'Riktig svar: Brann, utilsiktede utløsninger eller dårlig beskyttelse

Hvorfor riktig svar er riktig
Feil vernvalg er en av de viktigste praksisfeilene i elektrofaget. For stort vern beskytter ikke kabelen og lar overbelastning skje. For lite vern løser ut unødvendig og gir klager fra kunden. Feil karakteristikk (B vs. C) gir feil utløsningstid for lasten. Manglende RCD gir ingen jordfeilbeskyttelse. Alt dette er koordineringsfeil.

Hva konseptet betyr
Vernvalg er tredelt: 1) Overstrømskarakteristikk — B (bolig, lys), C (motor, transformator), D (ekstremt høy innrushstrøm). 2) Nominell strøm In koordinert med kabel Iz og belastning Ib. 3) RCD med riktig utløsestrøm (30 mA personvern, 300 mA brannvern). Feil på ett av disse punktene gir sikkerhetsproblem.

Praktisk eksempel fra elektrikerfaget
Ny kurs for varmepumpe: montøren velger B16, men motoren har høy innrushstrøm og utløser B16 ved oppstart. Han bytter til C16 — motoren starter uten problem, og kabelen er fortsatt beskyttet. En annen montør har satt B32 på en 2,5 mm² kurs — vernet beskytter ikke kabelen som kan overopphetes.

⚠️ Typisk eksamensfelle
«Lavere energiforbruk» og «automatisk bedre selektivitet» er feil — vernvalg påvirker ikke energiforbruk, og selektivitet krever bevisst prosjektering, ikke tilfeldig vernstørrelse.

Hvorfor de andre svarene er feil
• Alltid lavere energiforbruk — Feil vernvalg gir ikke lavere energiforbruk. Vernet kontrollerer sikring — ikke forbruk. Energiforbruk styres av utstyret, ikke vernets karakteristikk.
• Automatisk bedre selektivitet — Selektivitet oppnås ved bevisst koordinering av vern i hierarki — det skjer ikke automatisk av seg selv.
• Unngåelse av all termisk belastning — Feil vern øker den termiske risikoen — det unngår den ikke. Et oversized vern beskytter ikke kabelen.

Huskeregel
Velg alltid vern med riktig karakteristikk (B/C/D), koordinert In mot kabelens Iz og belastningens Ib, og med RCD der det kreves.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    2,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Brann, utilsiktede utløsninger eller dårlig beskyttelse","why_correct":"Feil vernvalg er en av de viktigste praksisfeilene i elektrofaget. For stort vern beskytter ikke kabelen og lar overbelastning skje. For lite vern løser ut unødvendig og gir klager fra kunden. Feil karakteristikk (B vs. C) gir feil utløsningstid for lasten. Manglende RCD gir ingen jordfeilbeskyttelse. Alt dette er koordineringsfeil.","concept":"Vernvalg er tredelt: 1) Overstrømskarakteristikk — B (bolig, lys), C (motor, transformator), D (ekstremt høy innrushstrøm). 2) Nominell strøm In koordinert med kabel Iz og belastning Ib. 3) RCD med riktig utløsestrøm (30 mA personvern, 300 mA brannvern). Feil på ett av disse punktene gir sikkerhetsproblem.","practical":"Ny kurs for varmepumpe: montøren velger B16, men motoren har høy innrushstrøm og utløser B16 ved oppstart. Han bytter til C16 — motoren starter uten problem, og kabelen er fortsatt beskyttet. En annen montør har satt B32 på en 2,5 mm² kurs — vernet beskytter ikke kabelen som kan overopphetes.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Lavere energiforbruk» og «automatisk bedre selektivitet» er feil — vernvalg påvirker ikke energiforbruk, og selektivitet krever bevisst prosjektering, ikke tilfeldig vernstørrelse.","wrong_options":[{"option_text":"Alltid lavere energiforbruk","reason":"Feil vernvalg gir ikke lavere energiforbruk. Vernet kontrollerer sikring — ikke forbruk. Energiforbruk styres av utstyret, ikke vernets karakteristikk."},{"option_text":"Automatisk bedre selektivitet","reason":"Selektivitet oppnås ved bevisst koordinering av vern i hierarki — det skjer ikke automatisk av seg selv."},{"option_text":"Unngåelse av all termisk belastning","reason":"Feil vern øker den termiske risikoen — det unngår den ikke. Et oversized vern beskytter ikke kabelen."}],"rule":"Velg alltid vern med riktig karakteristikk (B/C/D), koordinert In mot kabelens Iz og belastningens Ib, og med RCD der det kreves.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Brann, utilsiktede utløsninger eller dårlig beskyttelse', true, 1),
    (q_id, 'B', 'Alltid lavere energiforbruk', false, 2),
    (q_id, 'C', 'Automatisk bedre selektivitet', false, 3),
    (q_id, 'D', 'Unngåelse av all termisk belastning', false, 4);

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon';
  END IF;
  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = 'vern-selektivitet';
  IF les_id IS NULL THEN
    RAISE EXCEPTION 'Lesson not found: installasjon/vern-selektivitet';
  END IF;
  INSERT INTO public.questions (
    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata
  ) VALUES (
    mod_id,
    les_id,
    'Hovedvern vs gruppevern — hovedvern:',
    'Riktig svar: Beskytter hele tavle/inntak

Hvorfor riktig svar er riktig
Hovedvernet beskytter hele fordelingen — alle kurser, alle RCD-er, alle kabler fra tavlen og ut. Det sitter mellom inntaket og resten, og ved kortslutning eller overbelastning i fellesanlegget løser det ut og frakobler alt. Gruppevernet beskytter kun sin ene kurs. De er i hierarki, ikke likestilte.

Hva konseptet betyr
Hierarkiet er: nett → inntak → (måler) → hovedvern → (RCD) → gruppevern per kurs → forbruker. Hovedvernet har høyere In enn alle gruppevern og er normalt tregere (selektivitet). Det sikrer inntakskabelen og tavlen mot totalfeil. Gruppevernet sikrer kun sin kurs.

Praktisk eksempel fra elektrikerfaget
Tavlen har B25 som hovedvern og B10, B16, B20 som gruppevern. Kortslutning på stuekurs: B16 løser ut (selektivt). Kortslutning ved inntaket: B25 løser ut — hele tavlen av. Montøren vet at ved feil på én kurs er det gruppevernet som løser ut; ved feil i tavlen er det B25.

⚠️ Typisk eksamensfelle
«Kun én lampe» hører til én forbruker — det er kursens gruppevern som beskytter det, ikke hovedvernet. «Kun PE» og «kun data» er distraktorer. Husk: hoved = hele tavlen, gruppe = én kurs.

Hvorfor de andre svarene er feil
• Kun én lampe — Én lampe beskyttes av sin kurs'' gruppevern — ikke av hovedvernet. Hovedvernet er for hele fordelingen.
• Kun PE — PE er beskyttelseslederen — det er ikke et vern. PE og vern er to ulike ting med ulike funksjoner.
• Kun data — En datakurs beskyttes av sitt eget gruppevern. Hovedvernet er ikke spesifikt for noen enkelt kurs.

Huskeregel
Hovedvern = beskytter hele tavlen og inntakskabelen. Gruppevern = beskytter kun sin ene kurs. Aldri bland dem.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    3,
    TRUE,
    '{"phase":1,"content_version":"3.0.0","explanation_version":"3.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Beskytter hele tavle/inntak","why_correct":"Hovedvernet beskytter hele fordelingen — alle kurser, alle RCD-er, alle kabler fra tavlen og ut. Det sitter mellom inntaket og resten, og ved kortslutning eller overbelastning i fellesanlegget løser det ut og frakobler alt. Gruppevernet beskytter kun sin ene kurs. De er i hierarki, ikke likestilte.","concept":"Hierarkiet er: nett → inntak → (måler) → hovedvern → (RCD) → gruppevern per kurs → forbruker. Hovedvernet har høyere In enn alle gruppevern og er normalt tregere (selektivitet). Det sikrer inntakskabelen og tavlen mot totalfeil. Gruppevernet sikrer kun sin kurs.","practical":"Tavlen har B25 som hovedvern og B10, B16, B20 som gruppevern. Kortslutning på stuekurs: B16 løser ut (selektivt). Kortslutning ved inntaket: B25 løser ut — hele tavlen av. Montøren vet at ved feil på én kurs er det gruppevernet som løser ut; ved feil i tavlen er det B25.","exam_trap":"⚠️ **Typisk eksamensfelle:** «Kun én lampe» hører til én forbruker — det er kursens gruppevern som beskytter det, ikke hovedvernet. «Kun PE» og «kun data» er distraktorer. Husk: hoved = hele tavlen, gruppe = én kurs.","wrong_options":[{"option_text":"Kun én lampe","reason":"Én lampe beskyttes av sin kurs'' gruppevern — ikke av hovedvernet. Hovedvernet er for hele fordelingen."},{"option_text":"Kun PE","reason":"PE er beskyttelseslederen — det er ikke et vern. PE og vern er to ulike ting med ulike funksjoner."},{"option_text":"Kun data","reason":"En datakurs beskyttes av sitt eget gruppevern. Hovedvernet er ikke spesifikt for noen enkelt kurs."}],"rule":"Hovedvern = beskytter hele tavlen og inntakskabelen. Gruppevern = beskytter kun sin ene kurs. Aldri bland dem.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb
  ) RETURNING id INTO q_id;
  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q_id, 'A', 'Beskytter hele tavle/inntak', true, 1),
    (q_id, 'B', 'Kun én lampe', false, 2),
    (q_id, 'C', 'Kun PE', false, 3),
    (q_id, 'D', 'Kun data', false, 4);

END $$;

-- Verification
SELECT m.slug AS module_slug, l.slug AS lesson_slug, COUNT(q.id) AS question_count
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.is_active = TRUE
WHERE m.slug IN (
  'grunnleggende-elektrisitet', 'sikkerhet', 'fel-forskrifter',
  'maleteknikk', 'installasjon'
)
GROUP BY m.slug, l.slug, m.sort_order, l.sort_order
ORDER BY m.sort_order, l.sort_order;

SELECT COUNT(*) AS total_questions FROM public.questions WHERE metadata->>'phase' = '1';
SELECT COUNT(*) AS v3_questions FROM public.questions WHERE metadata->>'content_version' = '3.0.0';
SELECT COUNT(*) AS total_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '1';