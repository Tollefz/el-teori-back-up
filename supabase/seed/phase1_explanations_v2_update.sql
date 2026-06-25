-- Phase 1 micro-lesson UPDATE (Sprint F v2.0.0)
-- Run in Supabase SQL Editor AFTER apply_all.sql + phase1 lessons exist.
-- Preserves existing question UUIDs (safe when user_answers reference questions).
-- Regenerate: node scripts/generate_phase1_explanations_update.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
BEGIN
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Volt (V)

Hvorfor riktig svar er riktig
Spenning er potensialforskjellen som driver ladning gjennom en krets, og den internasjonale SI-enheten er volt (V). På teoriprøven må kandidaten skille spenning fra strøm, motstand og effekt fordi hver størrelse har egen enhet og fysisk betydning. Volt brukes i målinger, merking av utstyr og dimensjonering av installasjoner.

Hva konseptet betyr
Elektrisk spenning (U) beskriver energipotensialet per ladningsenhet mellom to punkter i en krets. Sammen med strøm, motstand og effekt utgjør spenning en av de fire grunnstørrelsene elektrikere arbeider med daglig. Symbol U, enhet volt (V). Høyere spenning betyr større drivkraft for strøm gjennom en gitt motstand.

Praktisk eksempel fra elektrikerfaget
Ved feilsøking på stikkontakt i stue måler montøren 230 V mellom fase (L) og nøytral (N) med godkjent spenningsprøver. Resultatet oppgis i volt. Feiltolkning av enheten kan føre til valg av feil vern eller utstyr dimensjonert for annen spenning.

Typisk eksamensfelle
Kandidater velger ofte ampere fordi de assosierer «elektrisitet» med strøm, eller watt fordi effekt står på apparater. Spørsmålet handler uttrykkelig om enhet for spenning — da er volt det eneste riktige svaret.

Hvorfor de andre svarene er feil
• Ampere (A) — Ampere (A) er enheten for strøm — hvor mye ladning som passerer et punkt per sekund. B16-sikring angir 16 A, ikke volt.
• Ohm (Ω) — Ohm (Ω) måler motstand, altså hvor vanskelig det er for strøm å flyte. Motstand begrenser strøm ved gitt spenning etter Ohms lov.
• Watt (W) — Watt (W) måler effekt — energiomsetning per sekund. Effekt beregnes som P = U × I, men er ikke spenningsenheten.

Huskeregel
Volt = spenning (U). Ampere = strøm. Ohm = motstand. Watt = effekt.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Volt (V)","why_correct":"Spenning er potensialforskjellen som driver ladning gjennom en krets, og den internasjonale SI-enheten er volt (V). På teoriprøven må kandidaten skille spenning fra strøm, motstand og effekt fordi hver størrelse har egen enhet og fysisk betydning. Volt brukes i målinger, merking av utstyr og dimensjonering av installasjoner.","concept":"Elektrisk spenning (U) beskriver energipotensialet per ladningsenhet mellom to punkter i en krets. Sammen med strøm, motstand og effekt utgjør spenning en av de fire grunnstørrelsene elektrikere arbeider med daglig. Symbol U, enhet volt (V). Høyere spenning betyr større drivkraft for strøm gjennom en gitt motstand.","practical":"Ved feilsøking på stikkontakt i stue måler montøren 230 V mellom fase (L) og nøytral (N) med godkjent spenningsprøver. Resultatet oppgis i volt. Feiltolkning av enheten kan føre til valg av feil vern eller utstyr dimensjonert for annen spenning.","exam_trap":"Kandidater velger ofte ampere fordi de assosierer «elektrisitet» med strøm, eller watt fordi effekt står på apparater. Spørsmålet handler uttrykkelig om enhet for spenning — da er volt det eneste riktige svaret.","wrong_options":[{"option_text":"Ampere (A)","reason":"Ampere (A) er enheten for strøm — hvor mye ladning som passerer et punkt per sekund. B16-sikring angir 16 A, ikke volt."},{"option_text":"Ohm (Ω)","reason":"Ohm (Ω) måler motstand, altså hvor vanskelig det er for strøm å flyte. Motstand begrenser strøm ved gitt spenning etter Ohms lov."},{"option_text":"Watt (W)","reason":"Watt (W) måler effekt — energiomsetning per sekund. Effekt beregnes som P = U × I, men er ikke spenningsenheten."}],"rule":"Volt = spenning (U). Ampere = strøm. Ohm = motstand. Watt = effekt.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'elektriske-storrelser'
    AND q.stem = 'Hva er enheten for elektrisk spenning?';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/elektriske-storrelser/q1: Hva er enheten for elektrisk spenning?...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 230 V

Hvorfor riktig svar er riktig
Norske boliganlegg får 230 V vekselstrøm mellom fase og nøytral (L–N) fra fordelingsnettet. Dette er standard nettspenning for stikkontakter, belysning og vanlige kurser. 400 V er fase–fase og gjelder spesialkurser som komfyr, ikke normal stikkontakt.

Hva konseptet betyr
Nettspenning i bolig beskriver forholdet mellom faseleder og nøytralleder. I Norge er dette 230 V AC ved 50 Hz. Mellom to faser (L–L) er spenningen 400 V. Elektrikeren må kjenne begge for å velge riktig utstyr, tolke målinger og dimensjonere kurser korrekt.

Praktisk eksempel fra elektrikerfaget
Ved utskifting av stikkontakt på kjøkken forventer montøren 230 V mellom L og N. Komfyrkurs med tre faser kan ha 230 V fase–nøytral per fase, men spenning mellom L1 og L2 er 400 V — derfor skilles kursene i tavlen.

Typisk eksamensfelle
400 V er fristende fordi det også er norsk nettspenning, men det gjelder mellom to faser — ikke fase–nøytral i bolig. 110 V og 24 V er utenlandske eller styrespenninger, ikke hovednett.

Hvorfor de andre svarene er feil
• 400 V — 400 V er spenning mellom to faser (L1–L2), brukt på komfyrkurs og industrimotorer — ikke standard fase–nøytral i bolig.
• 110 V — 110 V brukes i USA og Japan. Norge har 230 V som standard etter europeisk lavspenningsnivå.
• 24 V — 24 V er typisk styrespenning, dørklokke eller SELV — ikke nettspenning fra fordelingstavle til vanlige kurser.

Huskeregel
Bolig: 230 V L–N. 400 V L–L. Spør alltid mellom hvilke ledere.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"230 V","why_correct":"Norske boliganlegg får 230 V vekselstrøm mellom fase og nøytral (L–N) fra fordelingsnettet. Dette er standard nettspenning for stikkontakter, belysning og vanlige kurser. 400 V er fase–fase og gjelder spesialkurser som komfyr, ikke normal stikkontakt.","concept":"Nettspenning i bolig beskriver forholdet mellom faseleder og nøytralleder. I Norge er dette 230 V AC ved 50 Hz. Mellom to faser (L–L) er spenningen 400 V. Elektrikeren må kjenne begge for å velge riktig utstyr, tolke målinger og dimensjonere kurser korrekt.","practical":"Ved utskifting av stikkontakt på kjøkken forventer montøren 230 V mellom L og N. Komfyrkurs med tre faser kan ha 230 V fase–nøytral per fase, men spenning mellom L1 og L2 er 400 V — derfor skilles kursene i tavlen.","exam_trap":"400 V er fristende fordi det også er norsk nettspenning, men det gjelder mellom to faser — ikke fase–nøytral i bolig. 110 V og 24 V er utenlandske eller styrespenninger, ikke hovednett.","wrong_options":[{"option_text":"400 V","reason":"400 V er spenning mellom to faser (L1–L2), brukt på komfyrkurs og industrimotorer — ikke standard fase–nøytral i bolig."},{"option_text":"110 V","reason":"110 V brukes i USA og Japan. Norge har 230 V som standard etter europeisk lavspenningsnivå."},{"option_text":"24 V","reason":"24 V er typisk styrespenning, dørklokke eller SELV — ikke nettspenning fra fordelingstavle til vanlige kurser."}],"rule":"Bolig: 230 V L–N. 400 V L–L. Spør alltid mellom hvilke ledere.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'elektriske-storrelser'
    AND q.stem = 'Hvilken spenning er normal fase–nøytral i norske boliganlegg?';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/elektriske-storrelser/q2: Hvilken spenning er normal fase–nøytral i norske boliganlegg...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Strøm

Hvorfor riktig svar er riktig
Strøm (I) er ladningstransport per tidsenhet og måles i ampere (A). Sikringer, kabeldimensjonering og strømtang angir alle verdier i ampere. Spenning driver strømmen, men det er ampere som flyter i ledningene og som vern skal bryte ved feil.

Hva konseptet betyr
Elektrisk strøm beskriver hvor mye elektrisk ladning som passerer et punkt i kretsen hvert sekund. Symbol I, enhet ampere (A). Strøm er den størrelsen som skaper varme i ledere, utløser vern og kan gi elektrisk sjokk. Den henger sammen med spenning og motstand via Ohms lov.

Praktisk eksempel fra elektrikerfaget
En belysningskurs med B10-automat tåler maksimalt 10 A kontinuerlig strøm. Montøren beregner lastens strøm ved P = U × I for å sjekke om kursen er riktig dimensjonert. Strømtang på kompressor i garasje viser faktisk forbruk i ampere.

Typisk eksamensfelle
Kandidater forveksler ofte strøm med spenning fordi begge «handler om elektrisitet». Husk: spørsmålet nevner ampere eksplisitt — da er svaret strøm, ikke spenning, motstand eller effekt.

Hvorfor de andre svarene er feil
• Spenning — Spenning måles i volt og beskriver potensialforskjell — drivkraften — ikke ladning per sekund.
• Motstand — Motstand måles i ohm og beskriver hvor vanskelig strøm flyter, ikke selve strømmengden.
• Effekt — Effekt måles i watt og er produktet av spenning og strøm (P = U × I), ikke grunnenheten for strøm.

Huskeregel
Ampere (A) = strøm (I). «Hvor mye som flyter» → alltid ampere.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Strøm","why_correct":"Strøm (I) er ladningstransport per tidsenhet og måles i ampere (A). Sikringer, kabeldimensjonering og strømtang angir alle verdier i ampere. Spenning driver strømmen, men det er ampere som flyter i ledningene og som vern skal bryte ved feil.","concept":"Elektrisk strøm beskriver hvor mye elektrisk ladning som passerer et punkt i kretsen hvert sekund. Symbol I, enhet ampere (A). Strøm er den størrelsen som skaper varme i ledere, utløser vern og kan gi elektrisk sjokk. Den henger sammen med spenning og motstand via Ohms lov.","practical":"En belysningskurs med B10-automat tåler maksimalt 10 A kontinuerlig strøm. Montøren beregner lastens strøm ved P = U × I for å sjekke om kursen er riktig dimensjonert. Strømtang på kompressor i garasje viser faktisk forbruk i ampere.","exam_trap":"Kandidater forveksler ofte strøm med spenning fordi begge «handler om elektrisitet». Husk: spørsmålet nevner ampere eksplisitt — da er svaret strøm, ikke spenning, motstand eller effekt.","wrong_options":[{"option_text":"Spenning","reason":"Spenning måles i volt og beskriver potensialforskjell — drivkraften — ikke ladning per sekund."},{"option_text":"Motstand","reason":"Motstand måles i ohm og beskriver hvor vanskelig strøm flyter, ikke selve strømmengden."},{"option_text":"Effekt","reason":"Effekt måles i watt og er produktet av spenning og strøm (P = U × I), ikke grunnenheten for strøm."}],"rule":"Ampere (A) = strøm (I). «Hvor mye som flyter» → alltid ampere.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'elektriske-storrelser'
    AND q.stem = 'Hva måles i ampere (A)?';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/elektriske-storrelser/q3: Hva måles i ampere (A)?...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Vekselstrøm (AC)

Hvorfor riktig svar er riktig
Norsk fordelingsnett leverer vekselstrøm (AC) med 50 Hz frekvens til boliger og næringsbygg. AC gjør transformasjon og effektiv distribusjon mulig. Likestrøm finnes i batterier og elektronikk, men ikke som hovedform fra nettselskapet til installasjonen.

Hva konseptet betyr
Vekselstrøm (AC) skifter retning periodisk — i Norge 50 ganger per sekund (50 Hz). Likestrøm (DC) flyter konstant i én retning. Norsk lavspenning er AC fordi hele distribusjonssystemet, transformatorer og de fleste forbrukere er dimensjonert for vekselstrøm.

Praktisk eksempel fra elektrikerfaget
Multimeter i AC-modus brukes for å måle 230 V på stikkontakt. Elektriske ovner, varmtvann og belysning i bolig er laget for 230 V AC. Solcelleinverter konverterer likestrøm fra paneler til AC før nettilkobling.

Typisk eksamensfelle
Kandidater velger likestrøm fordi batterier og elbiler bruker DC, men spørsmålet gjelder det norske fordelingsnettet — som alltid leverer vekselstrøm til lavspenningsinstallasjoner.

Hvorfor de andre svarene er feil
• Likestrøm (DC) — Likestrøm (DC) finnes i batterier, ladere og etter likeretting — ikke i hovednettet til boliginstallasjoner.
• Pulsstrøm — Pulsstrøm er ikke standard nettform i norsk fordelingsnett. Nettet leverer sinusformet vekselstrøm.
• Ingen av delene — Nettet leverer definitivt elektrisk energi — alternativet «ingen av delene» er faktisk feil.

Huskeregel
Norsk nett = AC 50 Hz. DC = batteri, lader og elektronikk.

Teorikobling
Elektriske størrelser og enheter (grunnleggende-elektrisitet/elektriske-storrelser)
THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/elektriske-storrelser/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Vekselstrøm (AC)","why_correct":"Norsk fordelingsnett leverer vekselstrøm (AC) med 50 Hz frekvens til boliger og næringsbygg. AC gjør transformasjon og effektiv distribusjon mulig. Likestrøm finnes i batterier og elektronikk, men ikke som hovedform fra nettselskapet til installasjonen.","concept":"Vekselstrøm (AC) skifter retning periodisk — i Norge 50 ganger per sekund (50 Hz). Likestrøm (DC) flyter konstant i én retning. Norsk lavspenning er AC fordi hele distribusjonssystemet, transformatorer og de fleste forbrukere er dimensjonert for vekselstrøm.","practical":"Multimeter i AC-modus brukes for å måle 230 V på stikkontakt. Elektriske ovner, varmtvann og belysning i bolig er laget for 230 V AC. Solcelleinverter konverterer likestrøm fra paneler til AC før nettilkobling.","exam_trap":"Kandidater velger likestrøm fordi batterier og elbiler bruker DC, men spørsmålet gjelder det norske fordelingsnettet — som alltid leverer vekselstrøm til lavspenningsinstallasjoner.","wrong_options":[{"option_text":"Likestrøm (DC)","reason":"Likestrøm (DC) finnes i batterier, ladere og etter likeretting — ikke i hovednettet til boliginstallasjoner."},{"option_text":"Pulsstrøm","reason":"Pulsstrøm er ikke standard nettform i norsk fordelingsnett. Nettet leverer sinusformet vekselstrøm."},{"option_text":"Ingen av delene","reason":"Nettet leverer definitivt elektrisk energi — alternativet «ingen av delene» er faktisk feil."}],"rule":"Norsk nett = AC 50 Hz. DC = batteri, lader og elektronikk.","theory":{"lesson_slug":"grunnleggende-elektrisitet/elektriske-storrelser","lesson_title":"Elektriske størrelser og enheter","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'elektriske-storrelser'
    AND q.stem = 'Hvilken type strøm leverer det norske fordelingsnettet?';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/elektriske-storrelser/q4: Hvilken type strøm leverer det norske fordelingsnettet?...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: U = I × R

Hvorfor riktig svar er riktig
Ohms lov sier at spenning er produktet av strøm og motstand: U = I × R. Dette er grunnformelen for alle strømberegninger i resistive kretser. Kjenner du to av størrelsene, finner du den tredje. Teoriprøven tester denne fordi den ligger til grunn for dimensjonering og feilsøking.

Hva konseptet betyr
Ohms lov beskriver forholdet mellom spenning (U), strøm (I) og motstand (R) i en krets. Ved konstant temperatur er spenningen proporsjonal med strømmen. Formelen U = I × R kan omformes til I = U/R og R = U/I. Loven gjelder for resistive laster i likestrøm og resistiv vekselstrøm.

Praktisk eksempel fra elektrikerfaget
Varmeovn med 23 Ω tilkoblet 230 V trekker I = 230/23 = 10 A. Montøren bruker Ohms lov for å beregne strøm ved feilsøking, verifisere last og kontrollere om sikring er riktig dimensjonert for kretsens motstand.

Typisk eksamensfelle
P = U × I er effektformelen — ofte forvekslet med Ohms lov på eksamen. Ohms lov handler kun om spenning, strøm og motstand — ikke effekt. Se etter U, I og R i formelen.

Hvorfor de andre svarene er feil
• P = U × I — P = U × I er effektformelen, ikke Ohms lov. Effekt handler om energiomsetning, ikke U–I–R-forholdet.
• R = P × I — R = P × I er dimensjonsmessig feil. Motstand beregnes med R = U/I, ikke produktet av effekt og strøm.
• I = P × R — I = P × R er feil. Riktig strøm fra effekt er I = P/U, og fra Ohms lov er I = U/R.

Huskeregel
Ohms lov: U = I × R. Avled: I = U/R, R = U/I.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"U = I × R","why_correct":"Ohms lov sier at spenning er produktet av strøm og motstand: U = I × R. Dette er grunnformelen for alle strømberegninger i resistive kretser. Kjenner du to av størrelsene, finner du den tredje. Teoriprøven tester denne fordi den ligger til grunn for dimensjonering og feilsøking.","concept":"Ohms lov beskriver forholdet mellom spenning (U), strøm (I) og motstand (R) i en krets. Ved konstant temperatur er spenningen proporsjonal med strømmen. Formelen U = I × R kan omformes til I = U/R og R = U/I. Loven gjelder for resistive laster i likestrøm og resistiv vekselstrøm.","practical":"Varmeovn med 23 Ω tilkoblet 230 V trekker I = 230/23 = 10 A. Montøren bruker Ohms lov for å beregne strøm ved feilsøking, verifisere last og kontrollere om sikring er riktig dimensjonert for kretsens motstand.","exam_trap":"P = U × I er effektformelen — ofte forvekslet med Ohms lov på eksamen. Ohms lov handler kun om spenning, strøm og motstand — ikke effekt. Se etter U, I og R i formelen.","wrong_options":[{"option_text":"P = U × I","reason":"P = U × I er effektformelen, ikke Ohms lov. Effekt handler om energiomsetning, ikke U–I–R-forholdet."},{"option_text":"R = P × I","reason":"R = P × I er dimensjonsmessig feil. Motstand beregnes med R = U/I, ikke produktet av effekt og strøm."},{"option_text":"I = P × R","reason":"I = P × R er feil. Riktig strøm fra effekt er I = P/U, og fra Ohms lov er I = U/R."}],"rule":"Ohms lov: U = I × R. Avled: I = U/R, R = U/I.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'ohms-lov'
    AND q.stem = 'Ohms lov er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/ohms-lov/q1: Ohms lov er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 10 A

Hvorfor riktig svar er riktig
Med Ohms lov I = U/R får vi 230 V delt på 23 Ω, som gir nøyaktig 10 A. Dette er typisk eksamensregning med norske nettspenning og realistisk lastmotstand. Kandidaten må kunne dele spenning på motstand og tolke resultatet i ampere.

Hva konseptet betyr
Strømberegning med Ohms lov krever at to størrelser er kjent. Her er spenning 230 V og motstand 23 Ω. Strømmen blir spenningen delt på motstanden. Resultatet uttrykkes i ampere og viser hvor mye strøm varmelasten trekker fra nettet ved full drift.

Praktisk eksempel fra elektrikerfaget
Elektrisk varmeovn eller vannvarmeelement med 23 Ω tilkoblet 230 V-kurs trekker 10 A. Montøren sjekker at B10 eller B13-automat er passende og at kabeldimensjon tåler strømmen uten overlast over tid.

Typisk eksamensfelle
Vanlig feil er å ta motstandsverdien 23 som strøm uten å regne, eller å multiplisere i stedet for å dele. Husk: I = U/R betyr spenning delt på motstand — ikke omvendt.

Hvorfor de andre svarene er feil
• 5 A — 5 A er regnefeil, ofte fra feil divisor eller å dele på 46 i stedet for 23. Kontroller alltid at U/R gir riktig tall.
• 23 A — 23 A er klassisk eksamensfelle: kandidaten tar R-verdien direkte som strøm uten å bruke formelen I = U/R.
• 230 A — 230 A ville kreve motstand nær 1 Ω — det tilsvarer nesten kortslutning, ikke en normal varmelast på 23 Ω.

Huskeregel
Strøm = spenning ÷ motstand. 230 ÷ 23 = 10 A.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"10 A","why_correct":"Med Ohms lov I = U/R får vi 230 V delt på 23 Ω, som gir nøyaktig 10 A. Dette er typisk eksamensregning med norske nettspenning og realistisk lastmotstand. Kandidaten må kunne dele spenning på motstand og tolke resultatet i ampere.","concept":"Strømberegning med Ohms lov krever at to størrelser er kjent. Her er spenning 230 V og motstand 23 Ω. Strømmen blir spenningen delt på motstanden. Resultatet uttrykkes i ampere og viser hvor mye strøm varmelasten trekker fra nettet ved full drift.","practical":"Elektrisk varmeovn eller vannvarmeelement med 23 Ω tilkoblet 230 V-kurs trekker 10 A. Montøren sjekker at B10 eller B13-automat er passende og at kabeldimensjon tåler strømmen uten overlast over tid.","exam_trap":"Vanlig feil er å ta motstandsverdien 23 som strøm uten å regne, eller å multiplisere i stedet for å dele. Husk: I = U/R betyr spenning delt på motstand — ikke omvendt.","wrong_options":[{"option_text":"5 A","reason":"5 A er regnefeil, ofte fra feil divisor eller å dele på 46 i stedet for 23. Kontroller alltid at U/R gir riktig tall."},{"option_text":"23 A","reason":"23 A er klassisk eksamensfelle: kandidaten tar R-verdien direkte som strøm uten å bruke formelen I = U/R."},{"option_text":"230 A","reason":"230 A ville kreve motstand nær 1 Ω — det tilsvarer nesten kortslutning, ikke en normal varmelast på 23 Ω."}],"rule":"Strøm = spenning ÷ motstand. 230 ÷ 23 = 10 A.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'ohms-lov'
    AND q.stem = 'En last har R = 23 Ω og U = 230 V. Hva er strømmen?';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/ohms-lov/q2: En last har R = 23 Ω og U = 230 V. Hva er strømmen?...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Strømmen øker

Hvorfor riktig svar er riktig
Fra I = U/R følger det at lavere motstand ved uendret spenning gir høyere strøm. Motstanden er nevneren i formelen — reduserer du den, øker resultatet. Dette forklarer inrush ved oppstart og den ekstreme strømmen ved kortslutning.

Hva konseptet betyr
Forholdet mellom strøm og motstand er omvendt proporsjonalt når spenningen holdes konstant. Mindre motstand betyr lettere vei for ladningene, og strømmen øker tilsvarende. Dette er grunnleggende kretsfysikk som elektrikere bruker ved dimensjonering av vern og analyse av feil.

Praktisk eksempel fra elektrikerfaget
Glødetråden i gammel lyspære har lav motstand når den er kald — kortvarig høy inrush-strøm ved tænding. Ved kortslutning i kabel blir motstanden nær null og strømmen kan bli tusenvis av ampere før automat utløser.

Typisk eksamensfelle
Mange tror lavere motstand «begrenser» strømmen fordi de assosierer motstand med begrensning generelt. Men i Ohms lov er motstand i nevneren — lavere R gir høyere I ved samme spenning.

Hvorfor de andre svarene er feil
• Strømmen reduseres — Strømmen reduseres bare hvis motstanden øker eller spenningen synker — ikke når R reduseres ved konstant spenning.
• Strømmen er uendret — Strømmen endres alltid når motstanden endres. «Uendret» gjelder bare når R og U begge er konstante.
• Strømmen blir null — Null strøm oppstår ved åpen krets der motstanden tilnærmer seg uendelig — ikke ved redusert motstand.

Huskeregel
Samme spenning + lavere motstand = høyere strøm.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Strømmen øker","why_correct":"Fra I = U/R følger det at lavere motstand ved uendret spenning gir høyere strøm. Motstanden er nevneren i formelen — reduserer du den, øker resultatet. Dette forklarer inrush ved oppstart og den ekstreme strømmen ved kortslutning.","concept":"Forholdet mellom strøm og motstand er omvendt proporsjonalt når spenningen holdes konstant. Mindre motstand betyr lettere vei for ladningene, og strømmen øker tilsvarende. Dette er grunnleggende kretsfysikk som elektrikere bruker ved dimensjonering av vern og analyse av feil.","practical":"Glødetråden i gammel lyspære har lav motstand når den er kald — kortvarig høy inrush-strøm ved tænding. Ved kortslutning i kabel blir motstanden nær null og strømmen kan bli tusenvis av ampere før automat utløser.","exam_trap":"Mange tror lavere motstand «begrenser» strømmen fordi de assosierer motstand med begrensning generelt. Men i Ohms lov er motstand i nevneren — lavere R gir høyere I ved samme spenning.","wrong_options":[{"option_text":"Strømmen reduseres","reason":"Strømmen reduseres bare hvis motstanden øker eller spenningen synker — ikke når R reduseres ved konstant spenning."},{"option_text":"Strømmen er uendret","reason":"Strømmen endres alltid når motstanden endres. «Uendret» gjelder bare når R og U begge er konstante."},{"option_text":"Strømmen blir null","reason":"Null strøm oppstår ved åpen krets der motstanden tilnærmer seg uendelig — ikke ved redusert motstand."}],"rule":"Samme spenning + lavere motstand = høyere strøm.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'ohms-lov'
    AND q.stem = 'Hva skjer med strømmen hvis motstanden reduseres og spenningen er uendret?';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/ohms-lov/q3: Hva skjer med strømmen hvis motstanden reduseres og spenning...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Svært lav motstand og høy strøm

Hvorfor riktig svar er riktig
Kortslutning betyr at strømveien har svært lav impedans — ofte nær 0 Ω — mellom spenningssatte punkter. Da gir I = U/R ekstremt høy strøm. Vern må bryte raskt med magnetisk utløsning for å begrense skade og brannfare.

Hva konseptet betyr
En kortslutning oppstår når fase og nøytral (eller fase og jord) kobles sammen med minimal motstand. Strømmen begrenses nesten bare av nettimpedans og kabelmotstand. Resultatet er farlig høy strøm, varmeutvikling og risiko for lysbue og brann.

Praktisk eksempel fra elektrikerfaget
Boret gjennom kabel i vegg kan koble fase til jordleder — kortslutning som utløser B16-automat på millisekunder. Montøren inspiserer skader, bytter kabel og verifiserer at vern har riktig kortslutningskapasitet.

Typisk eksamensfelle
Kandidater velger «høy motstand og lav strøm» fordi de tror kortslutning «stopper» strømmen. Motsatt: kortslutning gir maksimal strøm fordi motstanden er minimal.

Hvorfor de andre svarene er feil
• Høy motstand og lav strøm — Høy motstand og lav strøm beskriver normal last eller åpen krets — det motsatte av kortslutning.
• Ingen strøm — Kortslutning gir maksimal strøm i kretsen, ikke null strøm. Null strøm oppstår ved brudd i kretsen.
• Konstant effekt — Konstant effekt er ikke definisjonen av kortslutning. Ved kortslutning kan effekten bli enorm i kort tid før vern bryter.

Huskeregel
Kortslutning = nær null ohm → farlig høy strøm.

Teorikobling
Ohms lov (grunnleggende-elektrisitet/ohms-lov)
THEORY_EXPANDED_PHASE1.md § ohms-lov',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/ohms-lov/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Svært lav motstand og høy strøm","why_correct":"Kortslutning betyr at strømveien har svært lav impedans — ofte nær 0 Ω — mellom spenningssatte punkter. Da gir I = U/R ekstremt høy strøm. Vern må bryte raskt med magnetisk utløsning for å begrense skade og brannfare.","concept":"En kortslutning oppstår når fase og nøytral (eller fase og jord) kobles sammen med minimal motstand. Strømmen begrenses nesten bare av nettimpedans og kabelmotstand. Resultatet er farlig høy strøm, varmeutvikling og risiko for lysbue og brann.","practical":"Boret gjennom kabel i vegg kan koble fase til jordleder — kortslutning som utløser B16-automat på millisekunder. Montøren inspiserer skader, bytter kabel og verifiserer at vern har riktig kortslutningskapasitet.","exam_trap":"Kandidater velger «høy motstand og lav strøm» fordi de tror kortslutning «stopper» strømmen. Motsatt: kortslutning gir maksimal strøm fordi motstanden er minimal.","wrong_options":[{"option_text":"Høy motstand og lav strøm","reason":"Høy motstand og lav strøm beskriver normal last eller åpen krets — det motsatte av kortslutning."},{"option_text":"Ingen strøm","reason":"Kortslutning gir maksimal strøm i kretsen, ikke null strøm. Null strøm oppstår ved brudd i kretsen."},{"option_text":"Konstant effekt","reason":"Konstant effekt er ikke definisjonen av kortslutning. Ved kortslutning kan effekten bli enorm i kort tid før vern bryter."}],"rule":"Kortslutning = nær null ohm → farlig høy strøm.","theory":{"lesson_slug":"grunnleggende-elektrisitet/ohms-lov","lesson_title":"Ohms lov","theory_ref":"THEORY_EXPANDED_PHASE1.md § ohms-lov","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'ohms-lov'
    AND q.stem = 'Kortslutning innebærer typisk:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/ohms-lov/q4: Kortslutning innebærer typisk:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: P = U × I

Hvorfor riktig svar er riktig
For resistiv belastning er grunnformelen for effekt P = U × I. Den gjelder likestrøm og resistiv vekselstrøm der cos φ ≈ 1. Effekten viser hvor mye energi som omsettes per sekund — avgjørende for dimensjonering av kurser og vern.

Hva konseptet betyr
Effekt (P) måler energiomsetning per tidsenhet og uttrykkes i watt. For ren resistiv last er effekten produktet av spenning og strøm. Alternative formler er P = I²R og P = U²/R. Effekt skiller seg fra energi (Wh/kWh) som måler total forbruk over tid.

Praktisk eksempel fra elektrikerfaget
Varmekabler i bad med 2000 W på 230 V trekker I = P/U ≈ 8,7 A. Montøren velger B10 eller B13-automat og dimensjonerer kabel etter effektforbruket. Effektmåling med wattmeter bekrefter faktisk last.

Typisk eksamensfelle
P = U²/R og P = U/I forveksles ofte med grunnformelen. Spørsmålet ber om grunnformelen — da er P = U × I riktig. Husk også at P = U² × R er dimensjonsfeil (R skal være i nevner).

Hvorfor de andre svarene er feil
• P = U / I — P = U/I er dimensjonsmessig feil. Effekt er produkt av spenning og strøm, ikke spenning delt på strøm.
• P = R × I — P = R × I er feil formel. Riktige varianter er P = I²R eller P = U²/R, der motstand inngår kvadrert.
• P = U² × R — P = U² × R er feil — motstand skal stå i nevneren: P = U²/R, ikke multiplisert med R.

Huskeregel
Effekt: P = U × I. Også P = I²R og P = U²/R.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"P = U × I","why_correct":"For resistiv belastning er grunnformelen for effekt P = U × I. Den gjelder likestrøm og resistiv vekselstrøm der cos φ ≈ 1. Effekten viser hvor mye energi som omsettes per sekund — avgjørende for dimensjonering av kurser og vern.","concept":"Effekt (P) måler energiomsetning per tidsenhet og uttrykkes i watt. For ren resistiv last er effekten produktet av spenning og strøm. Alternative formler er P = I²R og P = U²/R. Effekt skiller seg fra energi (Wh/kWh) som måler total forbruk over tid.","practical":"Varmekabler i bad med 2000 W på 230 V trekker I = P/U ≈ 8,7 A. Montøren velger B10 eller B13-automat og dimensjonerer kabel etter effektforbruket. Effektmåling med wattmeter bekrefter faktisk last.","exam_trap":"P = U²/R og P = U/I forveksles ofte med grunnformelen. Spørsmålet ber om grunnformelen — da er P = U × I riktig. Husk også at P = U² × R er dimensjonsfeil (R skal være i nevner).","wrong_options":[{"option_text":"P = U / I","reason":"P = U/I er dimensjonsmessig feil. Effekt er produkt av spenning og strøm, ikke spenning delt på strøm."},{"option_text":"P = R × I","reason":"P = R × I er feil formel. Riktige varianter er P = I²R eller P = U²/R, der motstand inngår kvadrert."},{"option_text":"P = U² × R","reason":"P = U² × R er feil — motstand skal stå i nevneren: P = U²/R, ikke multiplisert med R."}],"rule":"Effekt: P = U × I. Også P = I²R og P = U²/R.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'effekt-energi'
    AND q.stem = 'Hva er grunnformelen for effekt ved resistiv belastning?';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/effekt-energi/q1: Hva er grunnformelen for effekt ved resistiv belastning?...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 4 kWh

Hvorfor riktig svar er riktig
Energi er effekt ganger tid: E = P × t. 2000 W tilsvarer 2 kW. Over 2 timer gir det 2 kW × 2 h = 4 kWh. Dette er standard strømregningsenhet på faktura og det kandidaten må kunne beregne på teoriprøven.

Hva konseptet betyr
Energiforbruk måler total elektrisk energi over en tidsperiode. Enheten er wattime (Wh) eller kilowattime (kWh). Sammenhengen E = P × t krever at effekt og tid bruker kompatible enheter — watt med timer, eller kilowatt med timer for kWh.

Praktisk eksempel fra elektrikerfaget
Varmtvannsbereder på 2000 W som går i 2 timer per dag bruker 4 kWh per oppvarmingssyklus. Montøren beregner årsforbruk for kunde og vurderer om kurs og sikring tåler tidsplanlagt drift uten overlast.

Typisk eksamensfelle
Kandidater glemmer å konvertere watt til kilowatt (2000 W = 2 kW) og svarer 2 kWh i stedet for 4 kWh. Eller de multipliserer 2000 × 2 direkte uten enhetskonvertering og får 4000 kWh.

Hvorfor de andre svarene er feil
• 2 kWh — 2 kWh tilsvarer 2 kW i én time — her er tiden 2 timer, så energien dobles til 4 kWh.
• 4000 kWh — 4000 kWh er regnefeil fra å multiplisere watt direkte med timer uten å konvertere til kilowatt først.
• 1 kWh — 1 kWh tilsvarer halvparten av beregnet energi — enten halv effekt eller halv tid, ikke begge.

Huskeregel
kWh = kW × timer. 2 kW × 2 t = 4 kWh.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"4 kWh","why_correct":"Energi er effekt ganger tid: E = P × t. 2000 W tilsvarer 2 kW. Over 2 timer gir det 2 kW × 2 h = 4 kWh. Dette er standard strømregningsenhet på faktura og det kandidaten må kunne beregne på teoriprøven.","concept":"Energiforbruk måler total elektrisk energi over en tidsperiode. Enheten er wattime (Wh) eller kilowattime (kWh). Sammenhengen E = P × t krever at effekt og tid bruker kompatible enheter — watt med timer, eller kilowatt med timer for kWh.","practical":"Varmtvannsbereder på 2000 W som går i 2 timer per dag bruker 4 kWh per oppvarmingssyklus. Montøren beregner årsforbruk for kunde og vurderer om kurs og sikring tåler tidsplanlagt drift uten overlast.","exam_trap":"Kandidater glemmer å konvertere watt til kilowatt (2000 W = 2 kW) og svarer 2 kWh i stedet for 4 kWh. Eller de multipliserer 2000 × 2 direkte uten enhetskonvertering og får 4000 kWh.","wrong_options":[{"option_text":"2 kWh","reason":"2 kWh tilsvarer 2 kW i én time — her er tiden 2 timer, så energien dobles til 4 kWh."},{"option_text":"4000 kWh","reason":"4000 kWh er regnefeil fra å multiplisere watt direkte med timer uten å konvertere til kilowatt først."},{"option_text":"1 kWh","reason":"1 kWh tilsvarer halvparten av beregnet energi — enten halv effekt eller halv tid, ikke begge."}],"rule":"kWh = kW × timer. 2 kW × 2 t = 4 kWh.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'effekt-energi'
    AND q.stem = '2000 W i 2 timer gir energiforbruk på:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/effekt-energi/q2: 2000 W i 2 timer gir energiforbruk på:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Watt (W)

Hvorfor riktig svar er riktig
Effekt måles i watt (W) og beskriver øyeblikkelig energiomsetning per sekund. Wattime (Wh) og kilowattime (kWh) måler energi over tid — en annen størrelse. På teoriprøven skilles dette konsekvent, og kandidaten må kjenne grunnenheten for effekt.

Hva konseptet betyr
Effekt og energi er relaterte, men ulike størrelser. Effekt (P) forteller hvor raskt energi omsettes akkurat nå — enheten er watt. Energi (E) forteller total mengde over en periode — enheten er Wh eller kWh. Forholdet er E = P × t.

Praktisk eksempel fra elektrikerfaget
Ovn merket 2000 W har effekt på 2000 watt. Strømmåleren registrerer energi i kWh over tid. Montøren oppgir effekt i watt ved dimensjonering, men energiforbruk i kWh ved kalkyle av strømkostnader for kunde.

Typisk eksamensfelle
Wattime (Wh) forveksles ofte med watt fordi begge inneholder «watt». Wh er energi — watt er effekt. Se på spørsmålet: det spør om effekt, ikke energi over tid.

Hvorfor de andre svarene er feil
• Wattime (Wh) — Wattime (Wh) er enhet for energi — effekt ganger tid — ikke for øyeblikks effekt. 1 Wh = 1 W i 1 time.
• Joule per time — Joule per sekund tilsvarer watt, men «joule per time» er ikke standard effektenhet i elektrofaget.
• Voltampere time — Voltampere-time (VAh) brukes ved reaktiv last og skjev belastning — grunnenheten for effekt er watt.

Huskeregel
W = effekt nå. Wh og kWh = energi over tid.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Watt (W)","why_correct":"Effekt måles i watt (W) og beskriver øyeblikkelig energiomsetning per sekund. Wattime (Wh) og kilowattime (kWh) måler energi over tid — en annen størrelse. På teoriprøven skilles dette konsekvent, og kandidaten må kjenne grunnenheten for effekt.","concept":"Effekt og energi er relaterte, men ulike størrelser. Effekt (P) forteller hvor raskt energi omsettes akkurat nå — enheten er watt. Energi (E) forteller total mengde over en periode — enheten er Wh eller kWh. Forholdet er E = P × t.","practical":"Ovn merket 2000 W har effekt på 2000 watt. Strømmåleren registrerer energi i kWh over tid. Montøren oppgir effekt i watt ved dimensjonering, men energiforbruk i kWh ved kalkyle av strømkostnader for kunde.","exam_trap":"Wattime (Wh) forveksles ofte med watt fordi begge inneholder «watt». Wh er energi — watt er effekt. Se på spørsmålet: det spør om effekt, ikke energi over tid.","wrong_options":[{"option_text":"Wattime (Wh)","reason":"Wattime (Wh) er enhet for energi — effekt ganger tid — ikke for øyeblikks effekt. 1 Wh = 1 W i 1 time."},{"option_text":"Joule per time","reason":"Joule per sekund tilsvarer watt, men «joule per time» er ikke standard effektenhet i elektrofaget."},{"option_text":"Voltampere time","reason":"Voltampere-time (VAh) brukes ved reaktiv last og skjev belastning — grunnenheten for effekt er watt."}],"rule":"W = effekt nå. Wh og kWh = energi over tid.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'effekt-energi'
    AND q.stem = 'Effekt måles i:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/effekt-energi/q3: Effekt måles i:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 2300 W

Hvorfor riktig svar er riktig
Med P = U × I blir effekten 230 V multiplisert med 10 A, som gir 2300 W. Dette er typisk last på en 10 A-kurs og en regning elektrikere gjør daglig ved dimensjonering og kontroll av kursbelastning.

Hva konseptet betyr
Effektberegning fra kjente spenning og strøm er en av de mest brukte formlene i praksis. Spenning i volt ganger strøm i ampere gir effekt i watt. Resultatet viser om en kurs med gitt sikring kan drive lasten uten overlast.

Praktisk eksempel fra elektrikerfaget
Kompressor på garasjekurs med 10 A målt strøm ved 230 V forbruker 2300 W. Montøren sammenligner med kursens maksimale kapasitet (2300 W ved 10 A) og vurderer om kabel og sikring er tilstrekkelig.

Typisk eksamensfelle
Desimalfeil gir 23 W eller 230 W — ofte fra å dele i stedet for å multiplisere, eller å flytte desimalen feil. 230 × 10 = 2300, ikke 230 eller 23.

Hvorfor de andre svarene er feil
• 23 W — 23 W er 100 ganger for lite — typisk desimalfeil. Riktig produkt av 230 og 10 er 2300.
• 230 W — 230 W tilsvarer omtrent 1 A ved 230 V, ikke 10 A. Kandidaten har sannsynligvis delt i stedet for multiplisert.
• 0,043 W — 0,043 W er absurd lavt for en 10 A-kurs og viser invertert regning (I/U i stedet for U×I).

Huskeregel
230 V × 10 A = 2300 W.

Teorikobling
Effekt og energi (grunnleggende-elektrisitet/effekt-energi)
THEORY_EXPANDED_PHASE1.md § effekt-energi',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/effekt-energi/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"2300 W","why_correct":"Med P = U × I blir effekten 230 V multiplisert med 10 A, som gir 2300 W. Dette er typisk last på en 10 A-kurs og en regning elektrikere gjør daglig ved dimensjonering og kontroll av kursbelastning.","concept":"Effektberegning fra kjente spenning og strøm er en av de mest brukte formlene i praksis. Spenning i volt ganger strøm i ampere gir effekt i watt. Resultatet viser om en kurs med gitt sikring kan drive lasten uten overlast.","practical":"Kompressor på garasjekurs med 10 A målt strøm ved 230 V forbruker 2300 W. Montøren sammenligner med kursens maksimale kapasitet (2300 W ved 10 A) og vurderer om kabel og sikring er tilstrekkelig.","exam_trap":"Desimalfeil gir 23 W eller 230 W — ofte fra å dele i stedet for å multiplisere, eller å flytte desimalen feil. 230 × 10 = 2300, ikke 230 eller 23.","wrong_options":[{"option_text":"23 W","reason":"23 W er 100 ganger for lite — typisk desimalfeil. Riktig produkt av 230 og 10 er 2300."},{"option_text":"230 W","reason":"230 W tilsvarer omtrent 1 A ved 230 V, ikke 10 A. Kandidaten har sannsynligvis delt i stedet for multiplisert."},{"option_text":"0,043 W","reason":"0,043 W er absurd lavt for en 10 A-kurs og viser invertert regning (I/U i stedet for U×I)."}],"rule":"230 V × 10 A = 2300 W.","theory":{"lesson_slug":"grunnleggende-elektrisitet/effekt-energi","lesson_title":"Effekt og energi","theory_ref":"THEORY_EXPANDED_PHASE1.md § effekt-energi","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'effekt-energi'
    AND q.stem = '230 V og 10 A gir effekt:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/effekt-energi/q4: 230 V og 10 A gir effekt:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Lik gjennom alle elementer

Hvorfor riktig svar er riktig
I seriekobling er det bare én strømvei — strømmen må være lik gjennom alle elementer i kretsen. Dette følger av Kirchhoffs første lov om ladningsbevaring. Strømmen er den samme ved hvert punkt i en seriekoblet krets.

Hva konseptet betyr
Seriekobling betyr at komponenter er koblet ende-til-ende slik at samme strøm passerer gjennom alle. Spenningen deles mellom elementene, men strømmen er identisk. Dette er motsatt av parallellkobling der spenningen er lik og strømmen deles.

Praktisk eksempel fra elektrikerfaget
Julelys (gammel type) i serie har samme strøm gjennom hver pære. Brytes én pære, blir kretsen åpen og strømmen stopper i hele kjeden. I boliginstallasjoner seriekobling av kurser er uaktuelt — men prinsippet gjelder for enkelte komponenter.

Typisk eksamensfelle
«Delt likt» forveksles med parallellkobling der strømmen fordeles. I serie er strømmen lik — det er spenningen som deles (med mindre motstandene er like).

Hvorfor de andre svarene er feil
• Delt likt — Strøm deles likt i parallellkobling, ikke i serie. I serie er det spenningen som fordeles mellom elementene.
• Alltid null — Strøm er null bare ved åpen krets. I lukket seriekobling flyter strøm — den er lik overalt.
• Avhengig av spenning alene — Strøm avhenger av både spenning og motstand (I = U/R), ikke av spenning alene.

Huskeregel
Serie: samme strøm overalt. Parallell: samme spenning over grener.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Lik gjennom alle elementer","why_correct":"I seriekobling er det bare én strømvei — strømmen må være lik gjennom alle elementer i kretsen. Dette følger av Kirchhoffs første lov om ladningsbevaring. Strømmen er den samme ved hvert punkt i en seriekoblet krets.","concept":"Seriekobling betyr at komponenter er koblet ende-til-ende slik at samme strøm passerer gjennom alle. Spenningen deles mellom elementene, men strømmen er identisk. Dette er motsatt av parallellkobling der spenningen er lik og strømmen deles.","practical":"Julelys (gammel type) i serie har samme strøm gjennom hver pære. Brytes én pære, blir kretsen åpen og strømmen stopper i hele kjeden. I boliginstallasjoner seriekobling av kurser er uaktuelt — men prinsippet gjelder for enkelte komponenter.","exam_trap":"«Delt likt» forveksles med parallellkobling der strømmen fordeles. I serie er strømmen lik — det er spenningen som deles (med mindre motstandene er like).","wrong_options":[{"option_text":"Delt likt","reason":"Strøm deles likt i parallellkobling, ikke i serie. I serie er det spenningen som fordeles mellom elementene."},{"option_text":"Alltid null","reason":"Strøm er null bare ved åpen krets. I lukket seriekobling flyter strøm — den er lik overalt."},{"option_text":"Avhengig av spenning alene","reason":"Strøm avhenger av både spenning og motstand (I = U/R), ikke av spenning alene."}],"rule":"Serie: samme strøm overalt. Parallell: samme spenning over grener.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'serie-parallell'
    AND q.stem = 'I seriekobling er strømmen:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/serie-parallell/q1: I seriekobling er strømmen:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Den samme

Hvorfor riktig svar er riktig
I parallellkobling er alle grener koblet mellom samme to punkter, og spenningen over hver gren er identisk. Dette er grunnlaget for boliginstallasjoner der hver kurs får 230 V uavhengig av andre kurser.

Hva konseptet betyr
Parallellkobling betyr at komponenter deler samme tilkoblingspunkter. Spenningen er lik over alle grener, mens strømmen fordeler seg etter hver gres motstand. Total strøm er summen av grenstrømmene. I bolig er dette standard for kurser fra fordelingstavle.

Praktisk eksempel fra elektrikerfaget
Stikkontakt og lampe på samme kurs i stue er parallelt koblet — begge får 230 V L–N. Slås én av, påvirker det ikke spenningen til den andre. Montøren tegner parallellkobling i enlinjeskjema for hver kurs.

Typisk eksamensfelle
Kandidater tror spenning «deles» i parallell fordi de husker at noe deles i kretser. I parallell deles strømmen — spenningen er den samme over alle grener.

Hvorfor de andre svarene er feil
• Delt likt — Spenning deles i seriekobling, ikke parallell. I serie summeres spenningene over elementene.
• Alltid 0 V — 0 V oppstår bare ved brudd eller avkobling — ikke i normal parallellkoblet krets med spenning.
• Summen av alle spenninger — Spenninger summeres i seriekobling. I parallell er spenningen lik, ikke summert.

Huskeregel
Parallell = samme spenning. Serie = samme strøm.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Den samme","why_correct":"I parallellkobling er alle grener koblet mellom samme to punkter, og spenningen over hver gren er identisk. Dette er grunnlaget for boliginstallasjoner der hver kurs får 230 V uavhengig av andre kurser.","concept":"Parallellkobling betyr at komponenter deler samme tilkoblingspunkter. Spenningen er lik over alle grener, mens strømmen fordeler seg etter hver gres motstand. Total strøm er summen av grenstrømmene. I bolig er dette standard for kurser fra fordelingstavle.","practical":"Stikkontakt og lampe på samme kurs i stue er parallelt koblet — begge får 230 V L–N. Slås én av, påvirker det ikke spenningen til den andre. Montøren tegner parallellkobling i enlinjeskjema for hver kurs.","exam_trap":"Kandidater tror spenning «deles» i parallell fordi de husker at noe deles i kretser. I parallell deles strømmen — spenningen er den samme over alle grener.","wrong_options":[{"option_text":"Delt likt","reason":"Spenning deles i seriekobling, ikke parallell. I serie summeres spenningene over elementene."},{"option_text":"Alltid 0 V","reason":"0 V oppstår bare ved brudd eller avkobling — ikke i normal parallellkoblet krets med spenning."},{"option_text":"Summen av alle spenninger","reason":"Spenninger summeres i seriekobling. I parallell er spenningen lik, ikke summert."}],"rule":"Parallell = samme spenning. Serie = samme strøm.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'serie-parallell'
    AND q.stem = 'I parallellkobling er spenningen over hver gren:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/serie-parallell/q2: I parallellkobling er spenningen over hver gren:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Parallelt

Hvorfor riktig svar er riktig
Boligkurser er normalt parallelle fra fordelingstavle — hver kurs får 230 V L–N uavhengig. Én kurs kan slås ut uten at alle mister spenning. Dette er standard praksis i alle norske boliginstallasjoner etter NEK 400.

Hva konseptet betyr
Parallellkobling av kurser betyr at hver kurs er en egen gren fra sikring til last. Kurser deler spenning men har uavhengig strømvei. Seriekobling av boligkurser ville vært upraktisk og farlig — alle laster ville påvirket hverandre.

Praktisk eksempel fra elektrikerfaget
I fordelingstavle har hver kurs egen automat (f.eks. B16 for stue, B10 for bad). Komfyrkurs, belysning og stikk er parallelle grener. Feil på én kurs slår bare ut den kursens sikring — ikke hele boligen.

Typisk eksamensfelle
Seriekobling velges fordi kandidaten husser serie fra julelys eller teorioppgaver. I bolig er kurser alltid parallelle — det er NEK 400-praksis og grunnleggende installasjonskunnskap.

Hvorfor de andre svarene er feil
• Serielt — Seriekobling av boligkurser ville gitt spenningsdeling og felles strømgrense — uaktuelt og farlig i praksis.
• Blandet serie kun — «Blandet serie kun» finnes ikke som standard boligpraksis. Alle kurser er parallelle fra tavle.
• Utelukkende i serie — Serie alene ville slått ut hele kjeden ved én feil — upraktisk for bolig med mange uavhengige laster.

Huskeregel
Boligkurser = parallelt fra fordelingstavle.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Parallelt","why_correct":"Boligkurser er normalt parallelle fra fordelingstavle — hver kurs får 230 V L–N uavhengig. Én kurs kan slås ut uten at alle mister spenning. Dette er standard praksis i alle norske boliginstallasjoner etter NEK 400.","concept":"Parallellkobling av kurser betyr at hver kurs er en egen gren fra sikring til last. Kurser deler spenning men har uavhengig strømvei. Seriekobling av boligkurser ville vært upraktisk og farlig — alle laster ville påvirket hverandre.","practical":"I fordelingstavle har hver kurs egen automat (f.eks. B16 for stue, B10 for bad). Komfyrkurs, belysning og stikk er parallelle grener. Feil på én kurs slår bare ut den kursens sikring — ikke hele boligen.","exam_trap":"Seriekobling velges fordi kandidaten husser serie fra julelys eller teorioppgaver. I bolig er kurser alltid parallelle — det er NEK 400-praksis og grunnleggende installasjonskunnskap.","wrong_options":[{"option_text":"Serielt","reason":"Seriekobling av boligkurser ville gitt spenningsdeling og felles strømgrense — uaktuelt og farlig i praksis."},{"option_text":"Blandet serie kun","reason":"«Blandet serie kun» finnes ikke som standard boligpraksis. Alle kurser er parallelle fra tavle."},{"option_text":"Utelukkende i serie","reason":"Serie alene ville slått ut hele kjeden ved én feil — upraktisk for bolig med mange uavhengige laster."}],"rule":"Boligkurser = parallelt fra fordelingstavle.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'serie-parallell'
    AND q.stem = 'Boligkurser er normalt koblet:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/serie-parallell/q3: Boligkurser er normalt koblet:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Øker (sum av motstander)

Hvorfor riktig svar er riktig
I seriekobling summeres motstandene: R_total = R1 + R2 + R3 + ... Flere motstander i serie gir høyere totalmotstand fordi strømmen må gjennom alle. Dette er grunnleggende for feilsøking og kretsanalyse.

Hva konseptet betyr
Seriekoblet totalmotstand øker fordi hver motstand bidrar til å begrense strømmen. Jo flere elementer i serie, desto vanskeligere for strømmen å flyte. Motsatt synker totalmotstand i parallellkobling fordi strømmen får flere parallelle veier.

Praktisk eksempel fra elektrikerfaget
To varmeovner i serie (sjelden i bolig, men i teori) med 10 Ω og 15 Ω gir R_total = 25 Ω. Lavere totalstrøm enn ved parallell. Montøren bruker dette ved analyse av kretser og beregning av spenningsfall.

Typisk eksamensfelle
Kandidater velger «synker» fordi de forveksler serie med parallell. I parallell synker R — i serie øker den. Husk: serie = summering av motstander.

Hvorfor de andre svarene er feil
• Synker — Motstand synker i parallellkobling, ikke serie. I parallell gir flere grener lavere totalmotstand.
• Er alltid 0 — R = 0 bare ved ideell kortslutning uten last. Normal serie har alltid positiv totalmotstand.
• Er uavhengig av antall — Totalmotstand avhenger alltid av antall og verdi på motstandene — aldri uavhengig av dem.

Huskeregel
Serie: R summeres. Parallell: 1/R_total = 1/R1 + 1/R2.

Teorikobling
Seriekobling og parallellkobling (grunnleggende-elektrisitet/serie-parallell)
Leksjon serie-parallell',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/serie-parallell/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Øker (sum av motstander)","why_correct":"I seriekobling summeres motstandene: R_total = R1 + R2 + R3 + ... Flere motstander i serie gir høyere totalmotstand fordi strømmen må gjennom alle. Dette er grunnleggende for feilsøking og kretsanalyse.","concept":"Seriekoblet totalmotstand øker fordi hver motstand bidrar til å begrense strømmen. Jo flere elementer i serie, desto vanskeligere for strømmen å flyte. Motsatt synker totalmotstand i parallellkobling fordi strømmen får flere parallelle veier.","practical":"To varmeovner i serie (sjelden i bolig, men i teori) med 10 Ω og 15 Ω gir R_total = 25 Ω. Lavere totalstrøm enn ved parallell. Montøren bruker dette ved analyse av kretser og beregning av spenningsfall.","exam_trap":"Kandidater velger «synker» fordi de forveksler serie med parallell. I parallell synker R — i serie øker den. Husk: serie = summering av motstander.","wrong_options":[{"option_text":"Synker","reason":"Motstand synker i parallellkobling, ikke serie. I parallell gir flere grener lavere totalmotstand."},{"option_text":"Er alltid 0","reason":"R = 0 bare ved ideell kortslutning uten last. Normal serie har alltid positiv totalmotstand."},{"option_text":"Er uavhengig av antall","reason":"Totalmotstand avhenger alltid av antall og verdi på motstandene — aldri uavhengig av dem."}],"rule":"Serie: R summeres. Parallell: 1/R_total = 1/R1 + 1/R2.","theory":{"lesson_slug":"grunnleggende-elektrisitet/serie-parallell","lesson_title":"Seriekobling og parallellkobling","theory_ref":"Leksjon serie-parallell","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'serie-parallell'
    AND q.stem = 'Totalmotstand i serie:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/serie-parallell/q4: Totalmotstand i serie:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Oversikt over kretser og komponenter

Hvorfor riktig svar er riktig
Enlinjeskjema gir oversikt over kretser, komponenter og vern — den elektriske sammenhengen i anlegget. Det viser ikke fysisk plassering i bygget, men hvordan alt er koblet elektrisk. Dette er standard dokumentasjon i elektrofaget.

Hva konseptet betyr
Enlinjeskjema er et forenklet kretsskjema som viser hovedstrømveier fra inntak via vern til kurser og laster. Symboler representerer komponenter, og linjer viser elektriske forbindelser. Det er grunnlaget for planlegging, installasjon og feilsøking.

Praktisk eksempel fra elektrikerfaget
Montøren leser enlinjeskjema i fordelingstavle for å finne hvilken automat som beskytter badkursen. Skjemaet viser B16-automat, 30 mA jordfeilvern og kurs til våtrom — uten å vise at tavlen står i gangen.

Typisk eksamensfelle
Fysisk plassering forveksles med enlinjeskjema fordi begge «viser noe om anlegget». Plassering hører til plantegning — enlinje viser elektrisk sammenheng og kobling.

Hvorfor de andre svarene er feil
• Kun fysisk plassering — Fysisk plassering vises i installasjonstegning eller plantegning — ikke i enlinjeskjema.
• Kun jordingsmotstand — Jordingsmotstand dokumenteres i målerapport og protokoll — ikke som hovedformål i enlinjeskjema.
• Kun priser — Priser og kostnader hører til anbud og økonomi — ikke til tekniske kretsskjemaer.

Huskeregel
Enlinje = hva er koblet til hva, elektrisk.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Oversikt over kretser og komponenter","why_correct":"Enlinjeskjema gir oversikt over kretser, komponenter og vern — den elektriske sammenhengen i anlegget. Det viser ikke fysisk plassering i bygget, men hvordan alt er koblet elektrisk. Dette er standard dokumentasjon i elektrofaget.","concept":"Enlinjeskjema er et forenklet kretsskjema som viser hovedstrømveier fra inntak via vern til kurser og laster. Symboler representerer komponenter, og linjer viser elektriske forbindelser. Det er grunnlaget for planlegging, installasjon og feilsøking.","practical":"Montøren leser enlinjeskjema i fordelingstavle for å finne hvilken automat som beskytter badkursen. Skjemaet viser B16-automat, 30 mA jordfeilvern og kurs til våtrom — uten å vise at tavlen står i gangen.","exam_trap":"Fysisk plassering forveksles med enlinjeskjema fordi begge «viser noe om anlegget». Plassering hører til plantegning — enlinje viser elektrisk sammenheng og kobling.","wrong_options":[{"option_text":"Kun fysisk plassering","reason":"Fysisk plassering vises i installasjonstegning eller plantegning — ikke i enlinjeskjema."},{"option_text":"Kun jordingsmotstand","reason":"Jordingsmotstand dokumenteres i målerapport og protokoll — ikke som hovedformål i enlinjeskjema."},{"option_text":"Kun priser","reason":"Priser og kostnader hører til anbud og økonomi — ikke til tekniske kretsskjemaer."}],"rule":"Enlinje = hva er koblet til hva, elektrisk.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'kretsskjema-grunnlag'
    AND q.stem = 'Enlinjeskjema viser:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/kretsskjema-grunnlag/q1: Enlinjeskjema viser:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Fase (L) via last til nøytral (N)

Hvorfor riktig svar er riktig
Normal strømvei i en enkel krets går fra fase (L) via lasten til nøytral (N). PE (beskyttelsesjord) skal ikke bære arbeidsstrøm under normal drift. Dette er grunnleggende for forståelse av kretser og sikker arbeidsmetode.

Hva konseptet betyr
Arbeidsstrømmen er den strømmen som går gjennom lasten og utfører arbeid. Den krever en lukket krets fra spenningssatt leder (L) tilbake via nøytral (N). PE gir beskyttelsesjording ved feil, men er ikke del av normal strømvei.

Praktisk eksempel fra elektrikerfaget
Lampe i stue: strøm fra L via lyspære til N. Montøren måler spenning L–N og strøm i faseleder. PE er tilkoblet lampearmatur for feilbeskyttelse, men bærer ikke strøm under normal drift.

Typisk eksamensfelle
PE forveksles med strømvei fordi «jord» høres relevant ut. PE er beskyttelse — arbeidsstrøm går L → last → N, aldri L → PE under normal drift.

Hvorfor de andre svarene er feil
• N til PE uten last — N til PE uten last er feil kobling. PE skal ikke brukes som arbeidsleder — det bryter TN-prinsippet.
• PE til L direkte — PE til L direkte er kortslutning eller jordfeil — ikke normal strømvei.
• Jord til jord — «Jord til jord» er ikke definert arbeidsstrømvei i elektriske installasjoner.

Huskeregel
Arbeidsstrøm: L → last → N. PE = beskyttelse ved feil.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Fase (L) via last til nøytral (N)","why_correct":"Normal strømvei i en enkel krets går fra fase (L) via lasten til nøytral (N). PE (beskyttelsesjord) skal ikke bære arbeidsstrøm under normal drift. Dette er grunnleggende for forståelse av kretser og sikker arbeidsmetode.","concept":"Arbeidsstrømmen er den strømmen som går gjennom lasten og utfører arbeid. Den krever en lukket krets fra spenningssatt leder (L) tilbake via nøytral (N). PE gir beskyttelsesjording ved feil, men er ikke del av normal strømvei.","practical":"Lampe i stue: strøm fra L via lyspære til N. Montøren måler spenning L–N og strøm i faseleder. PE er tilkoblet lampearmatur for feilbeskyttelse, men bærer ikke strøm under normal drift.","exam_trap":"PE forveksles med strømvei fordi «jord» høres relevant ut. PE er beskyttelse — arbeidsstrøm går L → last → N, aldri L → PE under normal drift.","wrong_options":[{"option_text":"N til PE uten last","reason":"N til PE uten last er feil kobling. PE skal ikke brukes som arbeidsleder — det bryter TN-prinsippet."},{"option_text":"PE til L direkte","reason":"PE til L direkte er kortslutning eller jordfeil — ikke normal strømvei."},{"option_text":"Jord til jord","reason":"«Jord til jord» er ikke definert arbeidsstrømvei i elektriske installasjoner."}],"rule":"Arbeidsstrøm: L → last → N. PE = beskyttelse ved feil.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'kretsskjema-grunnlag'
    AND q.stem = 'Hovedstrømvei i en enkel krets går fra:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/kretsskjema-grunnlag/q2: Hovedstrømvei i en enkel krets går fra:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Faseleder (L)

Hvorfor riktig svar er riktig
Bryter skal plasseres i faseleder (L) slik at lasten blir spenningsløs ved avstenging. Bryter kun i nøytral etterlater fase spenningssatt — livsfarlig ved vedlikehold. Dette er grunnleggende sikkerhetsregel i alle installasjoner.

Hva konseptet betyr
Bryterens oppgave er å bryte strømtilførselen til lasten. Plassering i fase sikrer at både bryter og last er spenningsløse mot nøytral ved av. Bryter i nøytral alene etterlater fase spenningssatt på last og ledninger — alvorlig sikkerhetsbrudd.

Praktisk eksempel fra elektrikerfaget
Ved montering av bryter til taklampe kobles den alltid i faseleder — aldri kun i nøytral. Montøren verifiserer med spenningsprøver at L er brutt ved av, før arbeid på armatur.

Typisk eksamensfelle
Nøytral-bryter velges fordi det «slår av strømmen» til lampen. Lampen slukker, men fase kan fortsatt være spenningssatt inne i bryter og armatur — livsfarlig ved berøring.

Hvorfor de andre svarene er feil
• Nøytralleder (N) alene — Bryter kun i nøytral etterlater fase spenningssatt — forbudt som eneste avstenging etter NEK 400.
• PE — PE skal aldri brytes for normal av/på-betjening. PE er permanent beskyttelsesjord.
• PEN etter splitt — PEN splittes til N og PE i inntak. Bryter plasseres i L — ikke i PEN etter splitt som eneste sikring.

Huskeregel
Bryter alltid i fase (L) — aldri kun i nøytral.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Faseleder (L)","why_correct":"Bryter skal plasseres i faseleder (L) slik at lasten blir spenningsløs ved avstenging. Bryter kun i nøytral etterlater fase spenningssatt — livsfarlig ved vedlikehold. Dette er grunnleggende sikkerhetsregel i alle installasjoner.","concept":"Bryterens oppgave er å bryte strømtilførselen til lasten. Plassering i fase sikrer at både bryter og last er spenningsløse mot nøytral ved av. Bryter i nøytral alene etterlater fase spenningssatt på last og ledninger — alvorlig sikkerhetsbrudd.","practical":"Ved montering av bryter til taklampe kobles den alltid i faseleder — aldri kun i nøytral. Montøren verifiserer med spenningsprøver at L er brutt ved av, før arbeid på armatur.","exam_trap":"Nøytral-bryter velges fordi det «slår av strømmen» til lampen. Lampen slukker, men fase kan fortsatt være spenningssatt inne i bryter og armatur — livsfarlig ved berøring.","wrong_options":[{"option_text":"Nøytralleder (N) alene","reason":"Bryter kun i nøytral etterlater fase spenningssatt — forbudt som eneste avstenging etter NEK 400."},{"option_text":"PE","reason":"PE skal aldri brytes for normal av/på-betjening. PE er permanent beskyttelsesjord."},{"option_text":"PEN etter splitt","reason":"PEN splittes til N og PE i inntak. Bryter plasseres i L — ikke i PEN etter splitt som eneste sikring."}],"rule":"Bryter alltid i fase (L) — aldri kun i nøytral.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'kretsskjema-grunnlag'
    AND q.stem = 'Bryter skal normalt plasseres i:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/kretsskjema-grunnlag/q3: Bryter skal normalt plasseres i:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Elektrisk sammenheng, ikke nødvendigvis fysisk plassering

Hvorfor riktig svar er riktig
Kretsskjema viser elektrisk sammenheng mellom komponenter — symboler og forbindelser — ikke nødvendigvis fysisk plassering i rommet. Skjema og virkelighet kan ha helt ulik rekkefølge. Dette er grunnleggende for å lese og tegne dokumentasjon.

Hva konseptet betyr
Kretsskjema er abstrakt representasjon av et elektrisk anlegg. Det fokuserer på hvordan komponenter er koblet, ikke hvor de står fysisk. Enlinjeskjema, koblingsskjema og oppbygningsskjema er ulike typer med ulike formål.

Praktisk eksempel fra elektrikerfaget
Koblingsskjema for stikkontakt viser L, N og PE tilkoblet — uavhengig av om stikket sitter i vegg ved gulv eller benk. Montøren følger skjemaet for kobling, og plantegning for fysisk plassering.

Typisk eksamensfelle
Romplassering forveksles med kretsskjema fordi begge er «tegninger». Plantegning viser hvor — kretsskjema viser hvordan det er koblet elektrisk.

Hvorfor de andre svarene er feil
• Kun romplassering — Romplassering vises i plantegning eller installasjonstegning — ikke i kretsskjema.
• Kun kabelpris — Kabelpris og materialkostnader hører til anbudsunderlag — ikke kretsskjema.
• Kun arbeidstid — Arbeidstid og produksjon planlegges i prosjektledelse — ikke i tekniske kretsskjemaer.

Huskeregel
Skjema viser elektrisk sammenheng — ikke fysisk plassering.

Teorikobling
Grunnleggende kretsskjemaer (grunnleggende-elektrisitet/kretsskjema-grunnlag)
Leksjon kretsskjema-grunnlag',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"foundation","seed_key":"grunnleggende-elektrisitet/kretsskjema-grunnlag/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Elektrisk sammenheng, ikke nødvendigvis fysisk plassering","why_correct":"Kretsskjema viser elektrisk sammenheng mellom komponenter — symboler og forbindelser — ikke nødvendigvis fysisk plassering i rommet. Skjema og virkelighet kan ha helt ulik rekkefølge. Dette er grunnleggende for å lese og tegne dokumentasjon.","concept":"Kretsskjema er abstrakt representasjon av et elektrisk anlegg. Det fokuserer på hvordan komponenter er koblet, ikke hvor de står fysisk. Enlinjeskjema, koblingsskjema og oppbygningsskjema er ulike typer med ulike formål.","practical":"Koblingsskjema for stikkontakt viser L, N og PE tilkoblet — uavhengig av om stikket sitter i vegg ved gulv eller benk. Montøren følger skjemaet for kobling, og plantegning for fysisk plassering.","exam_trap":"Romplassering forveksles med kretsskjema fordi begge er «tegninger». Plantegning viser hvor — kretsskjema viser hvordan det er koblet elektrisk.","wrong_options":[{"option_text":"Kun romplassering","reason":"Romplassering vises i plantegning eller installasjonstegning — ikke i kretsskjema."},{"option_text":"Kun kabelpris","reason":"Kabelpris og materialkostnader hører til anbudsunderlag — ikke kretsskjema."},{"option_text":"Kun arbeidstid","reason":"Arbeidstid og produksjon planlegges i prosjektledelse — ikke i tekniske kretsskjemaer."}],"rule":"Skjema viser elektrisk sammenheng — ikke fysisk plassering.","theory":{"lesson_slug":"grunnleggende-elektrisitet/kretsskjema-grunnlag","lesson_title":"Grunnleggende kretsskjemaer","theory_ref":"Leksjon kretsskjema-grunnlag","competence_ref":"foundation"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'grunnleggende-elektrisitet'
    AND l.slug = 'kretsskjema-grunnlag'
    AND q.stem = 'Kretsskjema viser:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for grunnleggende-elektrisitet/kretsskjema-grunnlag/q4: Kretsskjema viser:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Identifisere farer og velge tiltak før arbeid

Hvorfor riktig svar er riktig
Risikovurdering skal identifisere farer og velge tiltak før arbeid starter — ikke etter ulykken. Det er grunnlaget for trygg utførelse og del av internkontroll (K01). Uten risikovurdering kan montøren ikke vite hvilke tiltak som trengs.

Hva konseptet betyr
Risikovurdering er en systematisk prosess der farer kartlegges, risiko vurderes og tiltak velges for å redusere risiko til akseptabelt nivå. Den skal gjøres før arbeid ved spenning eller spenningsløst, og dokumenteres som del av HMS-arbeidet.

Praktisk eksempel fra elektrikerfaget
Før arbeid i gammel fordelingstavle vurderer montøren risiko for spenningssatte deler, manglende merking og ukjent kobling. Tiltak: avspenning, sikring, spenningsprøver og verktøy med isolasjon. Vurderingen noteres i arbeidsordre.

Typisk eksamensfelle
Kandidater tror vern i tavle «er nok» og at risikovurdering handler om utstyr — ikke arbeidsmetode. Risikovurdering gjelder den konkrete arbeidsoppgaven og farer ved utførelse.

Hvorfor de andre svarene er feil
• Unngå all dokumentasjon — Å unngå dokumentasjon er motsatt av kravet. Risikovurdering skal dokumenteres for sporbarhet og internkontroll.
• Alltid arbeide ved spenning — Arbeid ved spenning er unntak — ikke formålet med risikovurdering. Hovedregel er spenningsløst arbeid.
• Erstatte vern i tavle — Vern i tavle beskytter anlegget, men erstatter ikke risikovurdering av arbeidsmetode og arbeidsmiljø.

Huskeregel
Risikovurdering før arbeid: identifiser farer, velg tiltak.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/risikovurdering/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Identifisere farer og velge tiltak før arbeid","why_correct":"Risikovurdering skal identifisere farer og velge tiltak før arbeid starter — ikke etter ulykken. Det er grunnlaget for trygg utførelse og del av internkontroll (K01). Uten risikovurdering kan montøren ikke vite hvilke tiltak som trengs.","concept":"Risikovurdering er en systematisk prosess der farer kartlegges, risiko vurderes og tiltak velges for å redusere risiko til akseptabelt nivå. Den skal gjøres før arbeid ved spenning eller spenningsløst, og dokumenteres som del av HMS-arbeidet.","practical":"Før arbeid i gammel fordelingstavle vurderer montøren risiko for spenningssatte deler, manglende merking og ukjent kobling. Tiltak: avspenning, sikring, spenningsprøver og verktøy med isolasjon. Vurderingen noteres i arbeidsordre.","exam_trap":"Kandidater tror vern i tavle «er nok» og at risikovurdering handler om utstyr — ikke arbeidsmetode. Risikovurdering gjelder den konkrete arbeidsoppgaven og farer ved utførelse.","wrong_options":[{"option_text":"Unngå all dokumentasjon","reason":"Å unngå dokumentasjon er motsatt av kravet. Risikovurdering skal dokumenteres for sporbarhet og internkontroll."},{"option_text":"Alltid arbeide ved spenning","reason":"Arbeid ved spenning er unntak — ikke formålet med risikovurdering. Hovedregel er spenningsløst arbeid."},{"option_text":"Erstatte vern i tavle","reason":"Vern i tavle beskytter anlegget, men erstatter ikke risikovurdering av arbeidsmetode og arbeidsmiljø."}],"rule":"Risikovurdering før arbeid: identifiser farer, velg tiltak.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'risikovurdering'
    AND q.stem = 'Formålet med risikovurdering er å:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/risikovurdering/q1: Formålet med risikovurdering er å:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Sannsynlighet og konsekvens

Hvorfor riktig svar er riktig
Risiko vurderes som kombinasjon av sannsynlighet for at noe skjer og konsekvens hvis det skjer. Lav sannsynlighet med høy konsekvens kan fortsatt kreve tiltak. Dette er standard risikomodell i HMS og internkontroll.

Hva konseptet betyr
Risiko er ikke én enkelt faktor — det er produktet av to dimensjoner. Sannsynlighet beskriver hvor ofte noe kan inntreffe. Konsekvens beskriver hvor alvorlig utfallet er. Elektrisk sjokk har høy konsekvens selv ved lav sannsynlighet.

Praktisk eksempel fra elektrikerfaget
Arbeid nær spenningssatt skap i tavlerom: sannsynlighet lav med gode rutiner, men konsekvens dødsfall. Tiltak: avspenning, LOTO, spenningsprøver. Risikovurdering dokumenterer begge dimensjoner og valgte tiltak.

Typisk eksamensfelle
Spenning og strøm velges fordi de er «elektriske størrelser» — men spørsmålet handler om risikomodell, ikke fysikk. Risiko = sannsynlighet × konsekvens.

Hvorfor de andre svarene er feil
• Spenning og strøm — Spenning og strøm er fysiske størrelser i kretser — ikke definisjonen av risiko i HMS-sammenheng.
• Kabel og vern — Kabel og vern er tiltak som reduserer risiko — ikke selve definisjonen av risiko.
• Pris og tid — Pris og tid er økonomiske faktorer — ikke risikovurderingens to dimensjoner.

Huskeregel
Risiko = sannsynlighet × konsekvens.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/risikovurdering/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Sannsynlighet og konsekvens","why_correct":"Risiko vurderes som kombinasjon av sannsynlighet for at noe skjer og konsekvens hvis det skjer. Lav sannsynlighet med høy konsekvens kan fortsatt kreve tiltak. Dette er standard risikomodell i HMS og internkontroll.","concept":"Risiko er ikke én enkelt faktor — det er produktet av to dimensjoner. Sannsynlighet beskriver hvor ofte noe kan inntreffe. Konsekvens beskriver hvor alvorlig utfallet er. Elektrisk sjokk har høy konsekvens selv ved lav sannsynlighet.","practical":"Arbeid nær spenningssatt skap i tavlerom: sannsynlighet lav med gode rutiner, men konsekvens dødsfall. Tiltak: avspenning, LOTO, spenningsprøver. Risikovurdering dokumenterer begge dimensjoner og valgte tiltak.","exam_trap":"Spenning og strøm velges fordi de er «elektriske størrelser» — men spørsmålet handler om risikomodell, ikke fysikk. Risiko = sannsynlighet × konsekvens.","wrong_options":[{"option_text":"Spenning og strøm","reason":"Spenning og strøm er fysiske størrelser i kretser — ikke definisjonen av risiko i HMS-sammenheng."},{"option_text":"Kabel og vern","reason":"Kabel og vern er tiltak som reduserer risiko — ikke selve definisjonen av risiko."},{"option_text":"Pris og tid","reason":"Pris og tid er økonomiske faktorer — ikke risikovurderingens to dimensjoner."}],"rule":"Risiko = sannsynlighet × konsekvens.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'risikovurdering'
    AND q.stem = 'Risiko vurderes som kombinasjon av:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/risikovurdering/q2: Risiko vurderes som kombinasjon av:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Elektrisk sjokk og brann

Hvorfor riktig svar er riktig
Typiske farer ved elektroarbeid er elektrisk sjokk, brann og lysbue. Disse adresseres i risikovurdering, FSE og FEL. Kandidaten må kjenne de reelle farene — ikke administrative eller kosmetiske problemer.

Hva konseptet betyr
Elektrofaget har særskilte farer knyttet til spenning, strøm og energi. Elektrisk sjokk kan gi hjertestans og forbrenninger. Brann og lysbue oppstår ved kortslutning, overlast og feilkobling. Risikovurdering skal identifisere og redusere disse.

Praktisk eksempel fra elektrikerfaget
Ved kobling i tett tavle vurderes risiko for lysbue ved kortslutning og berøring av spenningssatte deler. Tiltak: avspenning, verktøy med isolasjon, vernebriller og riktig arbeidsrekkefølge.

Typisk eksamensfelle
Ergonomi velges fordi det er HMS — men spørsmålet spør om typisk elektrofare. Sjokk og brann er de sentrale farene, ikke ryggplager eller forsinkelser.

Hvorfor de andre svarene er feil
• Kun ergonomiske belastninger uten elektrisk risiko — Ergonomiske belastninger er HMS-tema, men spørsmålet handler om typisk elektrisk fare — sjokk og brann.
• Kun administrative forsinkelser — Administrative forsinkelser er ikke sikkerhetsfare i risikovurdering av elektroarbeid.
• Kun kosmetiske skader på utstyr — Kosmetiske skader på utstyr er ikke typisk hovedfare — sjokk og brann er livstruende.

Huskeregel
Elektrofarer: sjokk, brann og lysbue.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"sikkerhet/risikovurdering/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Elektrisk sjokk og brann","why_correct":"Typiske farer ved elektroarbeid er elektrisk sjokk, brann og lysbue. Disse adresseres i risikovurdering, FSE og FEL. Kandidaten må kjenne de reelle farene — ikke administrative eller kosmetiske problemer.","concept":"Elektrofaget har særskilte farer knyttet til spenning, strøm og energi. Elektrisk sjokk kan gi hjertestans og forbrenninger. Brann og lysbue oppstår ved kortslutning, overlast og feilkobling. Risikovurdering skal identifisere og redusere disse.","practical":"Ved kobling i tett tavle vurderes risiko for lysbue ved kortslutning og berøring av spenningssatte deler. Tiltak: avspenning, verktøy med isolasjon, vernebriller og riktig arbeidsrekkefølge.","exam_trap":"Ergonomi velges fordi det er HMS — men spørsmålet spør om typisk elektrofare. Sjokk og brann er de sentrale farene, ikke ryggplager eller forsinkelser.","wrong_options":[{"option_text":"Kun ergonomiske belastninger uten elektrisk risiko","reason":"Ergonomiske belastninger er HMS-tema, men spørsmålet handler om typisk elektrisk fare — sjokk og brann."},{"option_text":"Kun administrative forsinkelser","reason":"Administrative forsinkelser er ikke sikkerhetsfare i risikovurdering av elektroarbeid."},{"option_text":"Kun kosmetiske skader på utstyr","reason":"Kosmetiske skader på utstyr er ikke typisk hovedfare — sjokk og brann er livstruende."}],"rule":"Elektrofarer: sjokk, brann og lysbue.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'risikovurdering'
    AND q.stem = 'Typisk fare i elektroarbeid inkluderer:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/risikovurdering/q3: Typisk fare i elektroarbeid inkluderer:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dokumenteres

Hvorfor riktig svar er riktig
Risikovurdering skal dokumenteres for sporbarhet og etterprøvbarhet i internkontroll (K01). Muntlig vurdering uten logg holder ikke ved tilsyn eller etter hendelse. Dokumentasjon viser at rutiner er fulgt.

Hva konseptet betyr
Dokumentert risikovurdering er bevis på at bedriften har vurdert farer systematisk. Den kan kreves ved tilsyn, reklamasjon eller ulykkesetterforskning. Internkontroll krever skriftlighet — ikke bare muntlig avtale.

Praktisk eksempel fra elektrikerfaget
Montøren fyller ut risikovurderingsskjema før arbeid i eksisterende anlegg: identifiserte farer, tiltak og signatur. Skjema arkiveres i prosjektmappe og kan fremvises ved tilsyn fra Arbeidstilsynet.

Typisk eksamensfelle
«Rutineoppgaver» unntas ofte feilaktig fra dokumentasjonskrav. Selv enkle oppgaver krever vurdering — og viktige funn skal dokumenteres.

Hvorfor de andre svarene er feil
• Kun gjøres muntlig uten etterprøvbarhet — Kun muntlig uten etterprøvbarhet bryter internkontroll. Dokumentasjon skal være skriftlig og sporbar.
• Erstattes av vern i fordelingstavle — Vern i tavle erstatter ikke risikovurdering av den konkrete arbeidsoppgaven og arbeidsmetoden.
• Utelates ved rutineoppgaver — Rutineoppgaver krever også vurdering. «Vi gjør det alltid sånn» må dokumenteres som del av systematisk HMS.

Huskeregel
Risikovurdering skal dokumenteres — skriftlig og sporbar.

Teorikobling
Risikovurdering (sikkerhet/risikovurdering)
THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/risikovurdering/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Dokumenteres","why_correct":"Risikovurdering skal dokumenteres for sporbarhet og etterprøvbarhet i internkontroll (K01). Muntlig vurdering uten logg holder ikke ved tilsyn eller etter hendelse. Dokumentasjon viser at rutiner er fulgt.","concept":"Dokumentert risikovurdering er bevis på at bedriften har vurdert farer systematisk. Den kan kreves ved tilsyn, reklamasjon eller ulykkesetterforskning. Internkontroll krever skriftlighet — ikke bare muntlig avtale.","practical":"Montøren fyller ut risikovurderingsskjema før arbeid i eksisterende anlegg: identifiserte farer, tiltak og signatur. Skjema arkiveres i prosjektmappe og kan fremvises ved tilsyn fra Arbeidstilsynet.","exam_trap":"«Rutineoppgaver» unntas ofte feilaktig fra dokumentasjonskrav. Selv enkle oppgaver krever vurdering — og viktige funn skal dokumenteres.","wrong_options":[{"option_text":"Kun gjøres muntlig uten etterprøvbarhet","reason":"Kun muntlig uten etterprøvbarhet bryter internkontroll. Dokumentasjon skal være skriftlig og sporbar."},{"option_text":"Erstattes av vern i fordelingstavle","reason":"Vern i tavle erstatter ikke risikovurdering av den konkrete arbeidsoppgaven og arbeidsmetoden."},{"option_text":"Utelates ved rutineoppgaver","reason":"Rutineoppgaver krever også vurdering. «Vi gjør det alltid sånn» må dokumenteres som del av systematisk HMS."}],"rule":"Risikovurdering skal dokumenteres — skriftlig og sporbar.","theory":{"lesson_slug":"sikkerhet/risikovurdering","lesson_title":"Risikovurdering","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'risikovurdering'
    AND q.stem = 'Risikovurdering skal:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/risikovurdering/q4: Risikovurdering skal:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Spenningsløst arbeid

Hvorfor riktig svar er riktig
Hovedregelen for arbeid i elektriske anlegg er spenningsløst arbeid — i henhold til FSE og FEL. Arbeid ved spenning er unntak som krever særskilte rutiner, risikovurdering og dokumentert kompetanse.

Hva konseptet betyr
Spenningsløst arbeid betyr at anlegget er avspent, sikret mot gjeninnkobling og verifisert spenningsløst før berøring. Dette er den tryggeste metoden og skal brukes som standard. Unntak krever skriftlig tillatelse og spesialrutiner.

Praktisk eksempel fra elektrikerfaget
Ved bytte av stikkontakt slår montøren av kurs i tavle, låser med LOTO, måler med spenningsprøver at L og N er spenningsløse — før demontering. Ingen berøring av ledere uten verifisering.

Typisk eksamensfelle
Arbeid ved spenning velges fordi det «går raskere» — men det er unntak, ikke hovedregel. Teoriprøven tester at kandidaten kjenner hovedregelen: spenningsløst.

Hvorfor de andre svarene er feil
• Alltid arbeid ved spenning — Arbeid ved spenning er unntak med særskilte krav — ikke hovedregel eller standard praksis.
• Arbeid uten verktøy — Verktøy alene erstatter ikke spenningsløs metode. Isolerte verktøy brukes ved unntak, ikke som standard.
• Arbeid uten HMS — HMS kreves alltid — arbeid uten HMS er ikke et alternativ i noen situasjon.

Huskeregel
Hovedregel: spenningsløst arbeid. Ved spenning = unntak.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Spenningsløst arbeid","why_correct":"Hovedregelen for arbeid i elektriske anlegg er spenningsløst arbeid — i henhold til FSE og FEL. Arbeid ved spenning er unntak som krever særskilte rutiner, risikovurdering og dokumentert kompetanse.","concept":"Spenningsløst arbeid betyr at anlegget er avspent, sikret mot gjeninnkobling og verifisert spenningsløst før berøring. Dette er den tryggeste metoden og skal brukes som standard. Unntak krever skriftlig tillatelse og spesialrutiner.","practical":"Ved bytte av stikkontakt slår montøren av kurs i tavle, låser med LOTO, måler med spenningsprøver at L og N er spenningsløse — før demontering. Ingen berøring av ledere uten verifisering.","exam_trap":"Arbeid ved spenning velges fordi det «går raskere» — men det er unntak, ikke hovedregel. Teoriprøven tester at kandidaten kjenner hovedregelen: spenningsløst.","wrong_options":[{"option_text":"Alltid arbeid ved spenning","reason":"Arbeid ved spenning er unntak med særskilte krav — ikke hovedregel eller standard praksis."},{"option_text":"Arbeid uten verktøy","reason":"Verktøy alene erstatter ikke spenningsløs metode. Isolerte verktøy brukes ved unntak, ikke som standard."},{"option_text":"Arbeid uten HMS","reason":"HMS kreves alltid — arbeid uten HMS er ikke et alternativ i noen situasjon."}],"rule":"Hovedregel: spenningsløst arbeid. Ved spenning = unntak.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'arbeid-ved-spenning'
    AND q.stem = 'Hovedregelen for arbeid i elektriske anlegg er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/arbeid-ved-spenning/q1: Hovedregelen for arbeid i elektriske anlegg er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Avspenne, sikre og verifisere spenningsløst

Hvorfor riktig svar er riktig
Før berøring av ledere skal du avspenne, sikre mot gjeninnkobling og verifisere spenningsløst med godkjent spenningsprøver. Fem-stegs-regelen er grunnlaget for sikker arbeidsmetode. Lysbryter alene er ikke tilstrekkelig.

Hva konseptet betyr
Verifisering av spenningsløs tilstand er obligatorisk før berøring av ledere. Rekkefølgen er: avspenn, sikre (LOTO), verifiser spenningsløst, jord og kortslut (ved behov), dekk til. Spenningsprøver skal testes på kjent spenning før og etter måling.

Praktisk eksempel fra elektrikerfaget
Montøren slår av B16 for stuekurs, henger LOTO-skilt på tavle, måler mellom L–N og L–PE med spenningsprøver — null volt bekreftet — før kobling av ny lampe. Ingen antakelser om at bryter har slått av riktig kurs.

Typisk eksamensfelle
Lysbryter velges fordi lampen slukker — men bryter kan være feil koblet, eller det kan være flere kilder. Alltid avspenn i tavle og verifiser med spenningsprøver.

Hvorfor de andre svarene er feil
• Kun slå av lysbryter — Kun lysbryter gir ingen sikring mot feilkobling, feil kurs eller spenning fra annen fase.
• Anta at kursen er død — Å anta at kursen er død uten måling har forårsaket alvorlige ulykker — alltid verifiser.
• Måle isolasjon først uten avspenning — Isolasjonsmåling på live anlegg er feil rekkefølge og farlig. Først avspenn, deretter mål.

Huskeregel
Avspenn → sikre → mål spenningsløst før berøring.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Avspenne, sikre og verifisere spenningsløst","why_correct":"Før berøring av ledere skal du avspenne, sikre mot gjeninnkobling og verifisere spenningsløst med godkjent spenningsprøver. Fem-stegs-regelen er grunnlaget for sikker arbeidsmetode. Lysbryter alene er ikke tilstrekkelig.","concept":"Verifisering av spenningsløs tilstand er obligatorisk før berøring av ledere. Rekkefølgen er: avspenn, sikre (LOTO), verifiser spenningsløst, jord og kortslut (ved behov), dekk til. Spenningsprøver skal testes på kjent spenning før og etter måling.","practical":"Montøren slår av B16 for stuekurs, henger LOTO-skilt på tavle, måler mellom L–N og L–PE med spenningsprøver — null volt bekreftet — før kobling av ny lampe. Ingen antakelser om at bryter har slått av riktig kurs.","exam_trap":"Lysbryter velges fordi lampen slukker — men bryter kan være feil koblet, eller det kan være flere kilder. Alltid avspenn i tavle og verifiser med spenningsprøver.","wrong_options":[{"option_text":"Kun slå av lysbryter","reason":"Kun lysbryter gir ingen sikring mot feilkobling, feil kurs eller spenning fra annen fase."},{"option_text":"Anta at kursen er død","reason":"Å anta at kursen er død uten måling har forårsaket alvorlige ulykker — alltid verifiser."},{"option_text":"Måle isolasjon først uten avspenning","reason":"Isolasjonsmåling på live anlegg er feil rekkefølge og farlig. Først avspenn, deretter mål."}],"rule":"Avspenn → sikre → mål spenningsløst før berøring.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'arbeid-ved-spenning'
    AND q.stem = 'Før berøring av ledere skal du:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/arbeid-ved-spenning/q2: Før berøring av ledere skal du:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Unntak med særskilte rutiner

Hvorfor riktig svar er riktig
Arbeid ved spenning er unntak som krever særskilte rutiner, risikovurdering og dokumentert kompetanse. Det er ikke standard for alle, og ikke tillatt uten oppfylte vilkår. FSE og FEL regulerer unntakene strengt.

Hva konseptet betyr
Unntak fra spenningsløst arbeid gjelder situasjoner der avspenning er umulig eller urimelig vanskelig — f.eks. måling i drift. Da kreves skriftlige rutiner, spesialverktøy, opplæring og risikovurdering. Generell tillatelse finnes ikke.

Praktisk eksempel fra elektrikerfaget
Måling av spenning i drift på industrielt anlegg kan kreves med isolerte verktøy og to montører — etter skriftlig risikovurdering og godkjent rutine. Ikke noe alle kan gjøre med vanlig verktøy.

Typisk eksamensfelle
«Alle med isolerte verktøy» velges fordi verktøy virker beskyttende — men unntak krever rutiner, kompetanse og tillatelse — ikke bare verktøy.

Hvorfor de andre svarene er feil
• Standard uten krav — Arbeid ved spenning uten krav bryter FSE. Unntak har strenge vilkår — ikke fri adgang.
• Tillatt for alle med isolerte verktøy — Isolerte verktøy alene gir ikke generell tillatelse til arbeid ved spenning for alle.
• Normal praksis uten risikovurdering — Normal praksis uten risikovurdering er forbudt. Unntak krever alltid dokumentert vurdering.

Huskeregel
Ved spenning = unntak med rutine og kompetanse.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Unntak med særskilte rutiner","why_correct":"Arbeid ved spenning er unntak som krever særskilte rutiner, risikovurdering og dokumentert kompetanse. Det er ikke standard for alle, og ikke tillatt uten oppfylte vilkår. FSE og FEL regulerer unntakene strengt.","concept":"Unntak fra spenningsløst arbeid gjelder situasjoner der avspenning er umulig eller urimelig vanskelig — f.eks. måling i drift. Da kreves skriftlige rutiner, spesialverktøy, opplæring og risikovurdering. Generell tillatelse finnes ikke.","practical":"Måling av spenning i drift på industrielt anlegg kan kreves med isolerte verktøy og to montører — etter skriftlig risikovurdering og godkjent rutine. Ikke noe alle kan gjøre med vanlig verktøy.","exam_trap":"«Alle med isolerte verktøy» velges fordi verktøy virker beskyttende — men unntak krever rutiner, kompetanse og tillatelse — ikke bare verktøy.","wrong_options":[{"option_text":"Standard uten krav","reason":"Arbeid ved spenning uten krav bryter FSE. Unntak har strenge vilkår — ikke fri adgang."},{"option_text":"Tillatt for alle med isolerte verktøy","reason":"Isolerte verktøy alene gir ikke generell tillatelse til arbeid ved spenning for alle."},{"option_text":"Normal praksis uten risikovurdering","reason":"Normal praksis uten risikovurdering er forbudt. Unntak krever alltid dokumentert vurdering."}],"rule":"Ved spenning = unntak med rutine og kompetanse.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'arbeid-ved-spenning'
    AND q.stem = 'Arbeid ved spenning er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/arbeid-ved-spenning/q3: Arbeid ved spenning er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: At anlegget er spenningsløst

Hvorfor riktig svar er riktig
Bryter i stue garanterer ikke at anlegget er spenningsløst. Feilkobling, feil kurs eller flere spenningskilder kan gi spenning på ledere selv om lyset er av. Alltid avspenn i tavle og verifiser med spenningsprøver.

Hva konseptet betyr
En bryter bryter strømtilførselen til lasten — men feil i kobling, delt nøytral eller krysskobling kan etterlate spenning. «Lys av» betyr ikke «spenningsløst». Verifisering med måleinstrument er obligatorisk før berøring.

Praktisk eksempel fra elektrikerfaget
Montøren skal bytte stikk i stue. Bryter slått av, men spenningsprøver viser 230 V på L — feilkobling i veggboks. Arbeid utsettes til kurs er avspent i tavle og verifisert spenningsløst.

Typisk eksamensfelle
«Lyset er av» velges fordi det virker logisk — men spørsmålet handler om spenningsløst anlegg, ikke synlig lys. Spenning kan være til stede uten at lampen lyser.

Hvorfor de andre svarene er feil
• At lyset er av — Lyset av betyr ikke at alle ledere er spenningsløse — fase kan fortsatt være spenningssatt.
• At rommet er mørkt — Mørkt rom betyr ikke sikker kurs. Spenning er usynlig — måles med spenningsprøver.
• At bryteren ser pen ut — At bryteren ser pen ut er irrelevant for om anlegget er spenningsløst.

Huskeregel
Bryter av ≠ verifisert spenningsløst. Mål alltid.

Teorikobling
Arbeid ved spenning vs. spenningsløst (sikkerhet/arbeid-ved-spenning)
FSE + leksjon arbeid-ved-spenning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/arbeid-ved-spenning/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"At anlegget er spenningsløst","why_correct":"Bryter i stue garanterer ikke at anlegget er spenningsløst. Feilkobling, feil kurs eller flere spenningskilder kan gi spenning på ledere selv om lyset er av. Alltid avspenn i tavle og verifiser med spenningsprøver.","concept":"En bryter bryter strømtilførselen til lasten — men feil i kobling, delt nøytral eller krysskobling kan etterlate spenning. «Lys av» betyr ikke «spenningsløst». Verifisering med måleinstrument er obligatorisk før berøring.","practical":"Montøren skal bytte stikk i stue. Bryter slått av, men spenningsprøver viser 230 V på L — feilkobling i veggboks. Arbeid utsettes til kurs er avspent i tavle og verifisert spenningsløst.","exam_trap":"«Lyset er av» velges fordi det virker logisk — men spørsmålet handler om spenningsløst anlegg, ikke synlig lys. Spenning kan være til stede uten at lampen lyser.","wrong_options":[{"option_text":"At lyset er av","reason":"Lyset av betyr ikke at alle ledere er spenningsløse — fase kan fortsatt være spenningssatt."},{"option_text":"At rommet er mørkt","reason":"Mørkt rom betyr ikke sikker kurs. Spenning er usynlig — måles med spenningsprøver."},{"option_text":"At bryteren ser pen ut","reason":"At bryteren ser pen ut er irrelevant for om anlegget er spenningsløst."}],"rule":"Bryter av ≠ verifisert spenningsløst. Mål alltid.","theory":{"lesson_slug":"sikkerhet/arbeid-ved-spenning","lesson_title":"Arbeid ved spenning vs. spenningsløst","theory_ref":"FSE + leksjon arbeid-ved-spenning","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'arbeid-ved-spenning'
    AND q.stem = 'Bryter i stue garanterer ikke alltid:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/arbeid-ved-spenning/q4: Bryter i stue garanterer ikke alltid:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Systematisk kartlegge farer og ha rutiner

Hvorfor riktig svar er riktig
Internkontroll innebærer at bedriften systematisk kartlegger farer og har rutiner for å forebygge skader. Det er proaktivt HMS-arbeid (K01) — ikke reaktivt etter ulykker. Bedriften har ansvar for system og oppfølging.

Hva konseptet betyr
Internkontroll er bedriftens system for å sikre at lover og forskrifter overholdes. Det inkluderer risikovurdering, rutiner, opplæring og dokumentasjon. Målet er å forebygge — ikke bare reagere på hendelser.

Praktisk eksempel fra elektrikerfaget
Elvirksomheten har rutine for risikovurdering før arbeid i tavle, årlig vernerunde og opplæring i FSE. Nye montører får innføring i rutiner. Avvik registreres og følges opp systematisk.

Typisk eksamensfelle
«Kun etter ulykker» velges fordi dokumentasjon ofte skrives etter hendelser — men internkontroll er proaktivt og systematisk, ikke reaktivt.

Hvorfor de andre svarene er feil
• Kun dokumentere etter ulykker — Kun dokumentere etter ulykker er reaktivt — internkontroll krever forebyggende systematisk arbeid.
• Overlate all HMS til den enkelte montør — HMS er bedriftens ansvar — ikke noe som overlates helt til den enkelte montør uten rutiner.
• Kun følge leverandørmanualer uten egne rutiner — Leverandørmanualer supplerer — men erstatter ikke bedriftens egne rutiner og internkontroll.

Huskeregel
Internkontroll = systematisk kartlegging og rutiner.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Systematisk kartlegge farer og ha rutiner","why_correct":"Internkontroll innebærer at bedriften systematisk kartlegger farer og har rutiner for å forebygge skader. Det er proaktivt HMS-arbeid (K01) — ikke reaktivt etter ulykker. Bedriften har ansvar for system og oppfølging.","concept":"Internkontroll er bedriftens system for å sikre at lover og forskrifter overholdes. Det inkluderer risikovurdering, rutiner, opplæring og dokumentasjon. Målet er å forebygge — ikke bare reagere på hendelser.","practical":"Elvirksomheten har rutine for risikovurdering før arbeid i tavle, årlig vernerunde og opplæring i FSE. Nye montører får innføring i rutiner. Avvik registreres og følges opp systematisk.","exam_trap":"«Kun etter ulykker» velges fordi dokumentasjon ofte skrives etter hendelser — men internkontroll er proaktivt og systematisk, ikke reaktivt.","wrong_options":[{"option_text":"Kun dokumentere etter ulykker","reason":"Kun dokumentere etter ulykker er reaktivt — internkontroll krever forebyggende systematisk arbeid."},{"option_text":"Overlate all HMS til den enkelte montør","reason":"HMS er bedriftens ansvar — ikke noe som overlates helt til den enkelte montør uten rutiner."},{"option_text":"Kun følge leverandørmanualer uten egne rutiner","reason":"Leverandørmanualer supplerer — men erstatter ikke bedriftens egne rutiner og internkontroll."}],"rule":"Internkontroll = systematisk kartlegging og rutiner.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'internkontroll-hms'
    AND q.stem = 'Internkontroll innebærer at bedriften skal:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/internkontroll-hms/q1: Internkontroll innebærer at bedriften skal:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Hvordan bedriften gjør det i praksis

Hvorfor riktig svar er riktig
FEL sier hva som skal oppfylles — lovkrav og minstekrav. Internkontroll sier hvordan bedriften gjør det i praksis — rutiner, prosedyrer og dokumentasjon. FEL er ekstern norm; internkontroll er intern implementering.

Hva konseptet betyr
Forskrift og internkontroll har ulike roller. FEL definerer krav til elektriske anlegg. Internkontroll beskriver bedriftens system for å oppfylle kravene — inkludert HMS, opplæring og etterlevelse. Begge er nødvendige.

Praktisk eksempel fra elektrikerfaget
FEL krever spenningsløst arbeid. Bedriftens internkontroll beskriver fem-stegs-prosedyre, LOTO-skjema og opplæring. Montøren følger bedriftens rutine som implementerer FEL-kravet. Ved tilsyn fremvises rutinedokumentasjon som systematisk bevis på etterlevelse av FEL-krav i praksis på alle arbeidssteder og prosjekter i bedriften over tid.

Typisk eksamensfelle
«Ingenting» velges fordi internkontroll kan virke abstrakt — men den sier definitivt hvordan bedriften oppfyller krav i praksis.

Hvorfor de andre svarene er feil
• Kun pris — Pris er ikke forskjellen mellom FEL og internkontroll — det handler om krav versus implementering.
• Kun farge på verktøy — Farge på verktøy er irrelevant for forholdet mellom forskrift og internkontroll.
• Ingenting — Internkontroll sier definitivt noe — den beskriver hvordan bedriften oppfyller krav i praksis.

Huskeregel
FEL = krav. Internkontroll = hvordan i praksis.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Hvordan bedriften gjør det i praksis","why_correct":"FEL sier hva som skal oppfylles — lovkrav og minstekrav. Internkontroll sier hvordan bedriften gjør det i praksis — rutiner, prosedyrer og dokumentasjon. FEL er ekstern norm; internkontroll er intern implementering.","concept":"Forskrift og internkontroll har ulike roller. FEL definerer krav til elektriske anlegg. Internkontroll beskriver bedriftens system for å oppfylle kravene — inkludert HMS, opplæring og etterlevelse. Begge er nødvendige.","practical":"FEL krever spenningsløst arbeid. Bedriftens internkontroll beskriver fem-stegs-prosedyre, LOTO-skjema og opplæring. Montøren følger bedriftens rutine som implementerer FEL-kravet. Ved tilsyn fremvises rutinedokumentasjon som systematisk bevis på etterlevelse av FEL-krav i praksis på alle arbeidssteder og prosjekter i bedriften over tid.","exam_trap":"«Ingenting» velges fordi internkontroll kan virke abstrakt — men den sier definitivt hvordan bedriften oppfyller krav i praksis.","wrong_options":[{"option_text":"Kun pris","reason":"Pris er ikke forskjellen mellom FEL og internkontroll — det handler om krav versus implementering."},{"option_text":"Kun farge på verktøy","reason":"Farge på verktøy er irrelevant for forholdet mellom forskrift og internkontroll."},{"option_text":"Ingenting","reason":"Internkontroll sier definitivt noe — den beskriver hvordan bedriften oppfyller krav i praksis."}],"rule":"FEL = krav. Internkontroll = hvordan i praksis.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'internkontroll-hms'
    AND q.stem = 'FEL sier hva som skal oppfylles; internkontroll sier:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/internkontroll-hms/q2: FEL sier hva som skal oppfylles; internkontroll sier:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Helse, miljø og sikkerhet

Hvorfor riktig svar er riktig
HMS står for Helse, Miljø og Sikkerhet — det overordnede begrepet for arbeidsmiljøarbeid i Norge. Det omfatter fysisk og psykisk helse, miljøpåvirkning og sikkerhet mot skader. K01 og internkontroll bygger på HMS.

Hva konseptet betyr
HMS er rammeverket for systematisk arbeid med arbeidsmiljø. Helse dekker fysisk og psykisk belastning. Miljø dekker utslipp og avfall. Sikkerhet dekker forebygging av ulykker og skader. Elektrobransjen har sterkt fokus på sikkerhet.

Praktisk eksempel fra elektrikerfaget
Bedriftens HMS-rutiner omfatter vernerunder, risikovurdering ved elektroarbeid, avfallshåndtering av kabel og emballasje, og oppfølging av montørers helse ved ergonomisk belastning. Montøren melder avvik i HMS-systemet etter hendelser på anlegg og deltar i årlig opplæring i sikker arbeidsmetode på byggeplass og tavlerom.

Typisk eksamensfelle
Fabrikkerte forkortelser som «Høy spenning og motstand» eller «Hurtig montasje standard» fanges kandidater som gjettar — HMS er etablert og står for Helse, Miljø og Sikkerhet.

Hvorfor de andre svarene er feil
• Høy spenning og motstand — «Høy spenning og motstand» er fabrikkert — ikke riktig forklaring av HMS.
• Hurtig montasje standard — «Hurtig montasje standard» finnes ikke — HMS er etablert norsk og internasjonal forkortelse.
• Hovedsikring og måler — «Hovedsikring og måler» er feil — HMS handler om arbeidsmiljø, ikke tekniske komponenter.

Huskeregel
HMS = Helse, Miljø og Sikkerhet.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Helse, miljø og sikkerhet","why_correct":"HMS står for Helse, Miljø og Sikkerhet — det overordnede begrepet for arbeidsmiljøarbeid i Norge. Det omfatter fysisk og psykisk helse, miljøpåvirkning og sikkerhet mot skader. K01 og internkontroll bygger på HMS.","concept":"HMS er rammeverket for systematisk arbeid med arbeidsmiljø. Helse dekker fysisk og psykisk belastning. Miljø dekker utslipp og avfall. Sikkerhet dekker forebygging av ulykker og skader. Elektrobransjen har sterkt fokus på sikkerhet.","practical":"Bedriftens HMS-rutiner omfatter vernerunder, risikovurdering ved elektroarbeid, avfallshåndtering av kabel og emballasje, og oppfølging av montørers helse ved ergonomisk belastning. Montøren melder avvik i HMS-systemet etter hendelser på anlegg og deltar i årlig opplæring i sikker arbeidsmetode på byggeplass og tavlerom.","exam_trap":"Fabrikkerte forkortelser som «Høy spenning og motstand» eller «Hurtig montasje standard» fanges kandidater som gjettar — HMS er etablert og står for Helse, Miljø og Sikkerhet.","wrong_options":[{"option_text":"Høy spenning og motstand","reason":"«Høy spenning og motstand» er fabrikkert — ikke riktig forklaring av HMS."},{"option_text":"Hurtig montasje standard","reason":"«Hurtig montasje standard» finnes ikke — HMS er etablert norsk og internasjonal forkortelse."},{"option_text":"Hovedsikring og måler","reason":"«Hovedsikring og måler» er feil — HMS handler om arbeidsmiljø, ikke tekniske komponenter."}],"rule":"HMS = Helse, Miljø og Sikkerhet.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'internkontroll-hms'
    AND q.stem = 'HMS står for:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/internkontroll-hms/q3: HMS står for:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Det viser at rutiner er fulgt

Hvorfor riktig svar er riktig
Dokumentasjon av arbeidsoppdrag viser at rutiner er fulgt — viktig ved tilsyn, reklamasjon og læring. Den underbygger K01 og K20. Uten dokumentasjon er det vanskelig å bevise etterlevelse av krav og rutiner.

Hva konseptet betyr
Dokumentasjon er bevis på systematisk arbeid. Den kan inkludere risikovurdering, målerapporter, samsvarserklæring og arbeidsordre. Ved tilsyn eller tvist kan dokumentasjon vise at bedriften har fulgt god praksis.

Praktisk eksempel fra elektrikerfaget
Etter installasjon av ny kurs dokumenteres koblingsskjema, måleresultater og samsvarserklæring. Ved reklamasjon kan montøren vise at rutiner ble fulgt og at anlegget oppfyller krav.

Typisk eksamensfelle
«Erstatter opplæring» velges fordi dokumentasjon og opplæring begge er HMS — men dokumentasjon viser etterlevelse, den erstatter ikke opplæring.

Hvorfor de andre svarene er feil
• Det erstatter behov for opplæring — Dokumentasjon supplerer opplæring — den erstatter ikke behov for kompetanse og trening.
• Det gjør FEL-krav overflødige — FEL-krav forblir uansett — dokumentasjon viser etterlevelse, ikke at krav er overflødige.
• Det kun er et salgsargument — Dokumentasjon er mer enn salgsargument — den er juridisk og kvalitetssikrende bevis.

Huskeregel
Dokumentasjon = bevis på at rutiner er fulgt.

Teorikobling
Internkontroll og HMS (sikkerhet/internkontroll-hms)
THEORY_EXPANDED_PHASE1.md § internkontroll-hms',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"sikkerhet/internkontroll-hms/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Det viser at rutiner er fulgt","why_correct":"Dokumentasjon av arbeidsoppdrag viser at rutiner er fulgt — viktig ved tilsyn, reklamasjon og læring. Den underbygger K01 og K20. Uten dokumentasjon er det vanskelig å bevise etterlevelse av krav og rutiner.","concept":"Dokumentasjon er bevis på systematisk arbeid. Den kan inkludere risikovurdering, målerapporter, samsvarserklæring og arbeidsordre. Ved tilsyn eller tvist kan dokumentasjon vise at bedriften har fulgt god praksis.","practical":"Etter installasjon av ny kurs dokumenteres koblingsskjema, måleresultater og samsvarserklæring. Ved reklamasjon kan montøren vise at rutiner ble fulgt og at anlegget oppfyller krav.","exam_trap":"«Erstatter opplæring» velges fordi dokumentasjon og opplæring begge er HMS — men dokumentasjon viser etterlevelse, den erstatter ikke opplæring.","wrong_options":[{"option_text":"Det erstatter behov for opplæring","reason":"Dokumentasjon supplerer opplæring — den erstatter ikke behov for kompetanse og trening."},{"option_text":"Det gjør FEL-krav overflødige","reason":"FEL-krav forblir uansett — dokumentasjon viser etterlevelse, ikke at krav er overflødige."},{"option_text":"Det kun er et salgsargument","reason":"Dokumentasjon er mer enn salgsargument — den er juridisk og kvalitetssikrende bevis."}],"rule":"Dokumentasjon = bevis på at rutiner er fulgt.","theory":{"lesson_slug":"sikkerhet/internkontroll-hms","lesson_title":"Internkontroll og HMS","theory_ref":"THEORY_EXPANDED_PHASE1.md § internkontroll-hms","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'internkontroll-hms'
    AND q.stem = 'Dokumentasjon av arbeidsoppdrag er viktig fordi:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/internkontroll-hms/q4: Dokumentasjon av arbeidsoppdrag er viktig fordi:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Personlig verneutstyr

Hvorfor riktig svar er riktig
PPE står for personlig verneutstyr — hansker, hjelm, vernesko, vernebriller og annet utstyr som beskytter den enkelte. Det er siste forsvarslinje etter tekniske og organisatoriske tiltak. K04 omfatter riktig bruk av PPE.

Hva konseptet betyr
Personlig verneutstyr (PPE) beskytter brukeren mot identifiserte farer. Det skal velges etter risikovurdering og brukes korrekt. PPE erstatter ikke spenningsløst arbeid eller andre tiltak — det supplerer dem.

Praktisk eksempel fra elektrikerfaget
Ved arbeid i tavle bruker montøren vernebriller mot lysbue, vernesko og isolerte hansker (ved unntak). Hansker for kutt ved kabelarbeid. Alt inspiseres før bruk.

Typisk eksamensfelle
Fabrikkerte forkortelser fanger gjettende kandidater. PPE er etablert internasjonalt og betyr personlig verneutstyr — ikke tekniske begreper som parallell effekt.

Hvorfor de andre svarene er feil
• Potensiell parallell effekt — «Potensiell parallell effekt» er fabrikkert — ikke riktig forklaring av PPE.
• Primær parallell enhet — «Primær parallell enhet» finnes ikke — PPE er personlig verneutstyr.
• Permanent pen jording — «Permanent pen jording» er feil — PPE beskytter personen, ikke jordingsprinsippet.

Huskeregel
PPE = personlig verneutstyr. Siste forsvarslinje.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Personlig verneutstyr","why_correct":"PPE står for personlig verneutstyr — hansker, hjelm, vernesko, vernebriller og annet utstyr som beskytter den enkelte. Det er siste forsvarslinje etter tekniske og organisatoriske tiltak. K04 omfatter riktig bruk av PPE.","concept":"Personlig verneutstyr (PPE) beskytter brukeren mot identifiserte farer. Det skal velges etter risikovurdering og brukes korrekt. PPE erstatter ikke spenningsløst arbeid eller andre tiltak — det supplerer dem.","practical":"Ved arbeid i tavle bruker montøren vernebriller mot lysbue, vernesko og isolerte hansker (ved unntak). Hansker for kutt ved kabelarbeid. Alt inspiseres før bruk.","exam_trap":"Fabrikkerte forkortelser fanger gjettende kandidater. PPE er etablert internasjonalt og betyr personlig verneutstyr — ikke tekniske begreper som parallell effekt.","wrong_options":[{"option_text":"Potensiell parallell effekt","reason":"«Potensiell parallell effekt» er fabrikkert — ikke riktig forklaring av PPE."},{"option_text":"Primær parallell enhet","reason":"«Primær parallell enhet» finnes ikke — PPE er personlig verneutstyr."},{"option_text":"Permanent pen jording","reason":"«Permanent pen jording» er feil — PPE beskytter personen, ikke jordingsprinsippet."}],"rule":"PPE = personlig verneutstyr. Siste forsvarslinje.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'verneutstyr'
    AND q.stem = 'PPE står for:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/verneutstyr/q1: PPE står for:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Mot kutt — ikke primært mot elektrisk sjokk

Hvorfor riktig svar er riktig
Vanlige arbeidshansker beskytter mot kutt og mekanisk skade — ikke primært mot elektrisk sjokk ved spenning. PPE erstatter ikke spenningsløst arbeid. Elektrisk beskyttelse krever spesialhansker og riktig spenningsklasse.

Hva konseptet betyr
Hansker har ulike beskyttelsesfunksjoner. Mekaniske hansker beskytter mot kutt og slitasje. Elektrisk isolasjon krever hansker testet og merket for spenning — og brukes kun ved godkjent unntak. Vanlige hansker gir falsk trygghet ved spenning.

Praktisk eksempel fra elektrikerfaget
Ved trekking av kabel i kabelkanal bruker montøren hansker mot kutt fra kabelkappe. Ved arbeid på spenningssatt anlegg: avspenn først — ikke stol på vanlige hansker for elektrisk beskyttelse.

Typisk eksamensfelle
«Mot all høyspenning» velges fordi hansker virker beskyttende — men vanlige hansker er ikke godkjent for elektrisk sjokk. Spenningsløst arbeid er hovedregel.

Hvorfor de andre svarene er feil
• Mot all høyspenning — Vanlige hansker beskytter ikke mot høyspenning eller generell elektrisk sjokk ved spenning.
• Mot alt — Hansker beskytter mot noe — kutt og mekanisk skade — ikke «alt» inkludert elektrisk sjokk.
• Ikke noe — Hansker har klart vernformål — kutt og mekanisk beskyttelse — ikke «ikke noe».

Huskeregel
Vanlige hansker = kutt, ikke elektrisk sjokk.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Mot kutt — ikke primært mot elektrisk sjokk","why_correct":"Vanlige arbeidshansker beskytter mot kutt og mekanisk skade — ikke primært mot elektrisk sjokk ved spenning. PPE erstatter ikke spenningsløst arbeid. Elektrisk beskyttelse krever spesialhansker og riktig spenningsklasse.","concept":"Hansker har ulike beskyttelsesfunksjoner. Mekaniske hansker beskytter mot kutt og slitasje. Elektrisk isolasjon krever hansker testet og merket for spenning — og brukes kun ved godkjent unntak. Vanlige hansker gir falsk trygghet ved spenning.","practical":"Ved trekking av kabel i kabelkanal bruker montøren hansker mot kutt fra kabelkappe. Ved arbeid på spenningssatt anlegg: avspenn først — ikke stol på vanlige hansker for elektrisk beskyttelse.","exam_trap":"«Mot all høyspenning» velges fordi hansker virker beskyttende — men vanlige hansker er ikke godkjent for elektrisk sjokk. Spenningsløst arbeid er hovedregel.","wrong_options":[{"option_text":"Mot all høyspenning","reason":"Vanlige hansker beskytter ikke mot høyspenning eller generell elektrisk sjokk ved spenning."},{"option_text":"Mot alt","reason":"Hansker beskytter mot noe — kutt og mekanisk skade — ikke «alt» inkludert elektrisk sjokk."},{"option_text":"Ikke noe","reason":"Hansker har klart vernformål — kutt og mekanisk beskyttelse — ikke «ikke noe»."}],"rule":"Vanlige hansker = kutt, ikke elektrisk sjokk.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'verneutstyr'
    AND q.stem = 'Vanlige arbeidshansker beskytter:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/verneutstyr/q2: Vanlige arbeidshansker beskytter:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Inspisere tilstand og gyldighet

Hvorfor riktig svar er riktig
Før bruk av verneutstyr skal du inspisere tilstand, merking og gyldighet. Defekt PPE kan gi falsk trygghet. Sertifikat, hull, elde og slitasje må sjekkes. Inspeksjon er obligatorisk hver gang.

Hva konseptet betyr
Verneutstyr må være i god stand for å fungere. Inspeksjon inkluderer visuell kontroll, sjekk av merking (spenningsklasse, CE), og at utstyr ikke er utløpt. Defekt utstyr skal kasseres og erstattes.

Praktisk eksempel fra elektrikerfaget
Før bruk av isolerte hansker sjekker montøren hull, sprekker og gyldighet på testmerke. Vernesko inspiseres for skadet tåhette. Vernebriller for riper som svekker beskyttelse.

Typisk eksamensfelle
«Ser rent ut» velges fordi det virker tilstrekkelig — men inspeksjon krever sjekk av isolasjon, merking og sertifikat — ikke bare renhet.

Hvorfor de andre svarene er feil
• Bruke det uten kontroll hvis det ser rent ut — Å bruke utstyr uten kontroll fordi det ser rent ut er utilstrekkelig — sjekk isolasjon og gyldighet.
• Dele med kollega uten merking — Dele PPE med kollega uten merking og kontroll gir ukjent slitasje og risiko.
• Lagre det sammen med skarpe verktøy — Lagring med skarpe verktøy kan skade isolasjon på hansker og svekke beskyttelse.

Huskeregel
Inspiser PPE hver gang før bruk.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Inspisere tilstand og gyldighet","why_correct":"Før bruk av verneutstyr skal du inspisere tilstand, merking og gyldighet. Defekt PPE kan gi falsk trygghet. Sertifikat, hull, elde og slitasje må sjekkes. Inspeksjon er obligatorisk hver gang.","concept":"Verneutstyr må være i god stand for å fungere. Inspeksjon inkluderer visuell kontroll, sjekk av merking (spenningsklasse, CE), og at utstyr ikke er utløpt. Defekt utstyr skal kasseres og erstattes.","practical":"Før bruk av isolerte hansker sjekker montøren hull, sprekker og gyldighet på testmerke. Vernesko inspiseres for skadet tåhette. Vernebriller for riper som svekker beskyttelse.","exam_trap":"«Ser rent ut» velges fordi det virker tilstrekkelig — men inspeksjon krever sjekk av isolasjon, merking og sertifikat — ikke bare renhet.","wrong_options":[{"option_text":"Bruke det uten kontroll hvis det ser rent ut","reason":"Å bruke utstyr uten kontroll fordi det ser rent ut er utilstrekkelig — sjekk isolasjon og gyldighet."},{"option_text":"Dele med kollega uten merking","reason":"Dele PPE med kollega uten merking og kontroll gir ukjent slitasje og risiko."},{"option_text":"Lagre det sammen med skarpe verktøy","reason":"Lagring med skarpe verktøy kan skade isolasjon på hansker og svekke beskyttelse."}],"rule":"Inspiser PPE hver gang før bruk.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'verneutstyr'
    AND q.stem = 'Før bruk av verneutstyr skal du:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/verneutstyr/q3: Før bruk av verneutstyr skal du:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Grunnleggende PPE

Hvorfor riktig svar er riktig
Vernesko er grunnleggende PPE på byggeplass og ved elektroarbeid. De beskytter mot fallende gjenstander, punktering og slip. Krav gjelder uavhengig av oppdragets lengde — HMS gjelder alltid på anlegg.

Hva konseptet betyr
Vernesko har forsterket tåhette og såle som tåler belastning og stikk. De er minimum på byggeplass etter HMS-regelverk. Joggesko og vanlige sko oppfyller ikke kravene. Vernesko er del av grunnleggende personlig verneutstyr.

Praktisk eksempel fra elektrikerfaget
Montøren ankommer byggeplass med vernesko merket S3 — forsterket tåhette og punkteringsbestandig såle. Ved arbeid i garasje under oppføring gjelder samme krav som på hovedanlegg.

Typisk eksamensfelle
«Valgfritt for korte oppdrag» velges fordi man tror raske jobber unntas — men vernesko er obligatorisk på byggeplass uansett varighet.

Hvorfor de andre svarene er feil
• Valgfritt for korte oppdrag — Korte oppdrag fritar ikke fra HMS-krav. Vernesko gjelder alltid på byggeplass og anlegg.
• Kun nødvendig ved høyspenning — Vernesko gjelder all byggeplass — ikke bare ved høyspenning. Lavspenning krever også vernesko.
• Erstattet av vanlige joggesko utendørs — Joggesko oppfyller ikke krav til vernesko — mangler tåhette og godkjent såle.

Huskeregel
Byggeplass = vernesko minimum, alltid.

Teorikobling
Personlig verneutstyr (sikkerhet/verneutstyr)
Leksjon verneutstyr',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K04","seed_key":"sikkerhet/verneutstyr/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Grunnleggende PPE","why_correct":"Vernesko er grunnleggende PPE på byggeplass og ved elektroarbeid. De beskytter mot fallende gjenstander, punktering og slip. Krav gjelder uavhengig av oppdragets lengde — HMS gjelder alltid på anlegg.","concept":"Vernesko har forsterket tåhette og såle som tåler belastning og stikk. De er minimum på byggeplass etter HMS-regelverk. Joggesko og vanlige sko oppfyller ikke kravene. Vernesko er del av grunnleggende personlig verneutstyr.","practical":"Montøren ankommer byggeplass med vernesko merket S3 — forsterket tåhette og punkteringsbestandig såle. Ved arbeid i garasje under oppføring gjelder samme krav som på hovedanlegg.","exam_trap":"«Valgfritt for korte oppdrag» velges fordi man tror raske jobber unntas — men vernesko er obligatorisk på byggeplass uansett varighet.","wrong_options":[{"option_text":"Valgfritt for korte oppdrag","reason":"Korte oppdrag fritar ikke fra HMS-krav. Vernesko gjelder alltid på byggeplass og anlegg."},{"option_text":"Kun nødvendig ved høyspenning","reason":"Vernesko gjelder all byggeplass — ikke bare ved høyspenning. Lavspenning krever også vernesko."},{"option_text":"Erstattet av vanlige joggesko utendørs","reason":"Joggesko oppfyller ikke krav til vernesko — mangler tåhette og godkjent såle."}],"rule":"Byggeplass = vernesko minimum, alltid.","theory":{"lesson_slug":"sikkerhet/verneutstyr","lesson_title":"Personlig verneutstyr","theory_ref":"Leksjon verneutstyr","competence_ref":"K04"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'verneutstyr'
    AND q.stem = 'Vernesko på byggeplass er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/verneutstyr/q4: Vernesko på byggeplass er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Slå av strømmen / skille offeret fra spenning

Hvorfor riktig svar er riktig
Første tiltak ved strømgjennomgang er å slå av strømmen eller skille offeret fra spenning — uten selv å bli offer. Avstand, isolert gjenstand eller hovedbryter brukes. Berøring av offer som kan være spenningssatt er livsfarlig.

Hva konseptet betyr
Ved strømgjennomgang er offeret koblet til spenningskilden. Redderen må først sikre at spenningen fjernes — ellers kan berøring av offer gi strømgjennomgang til redderen. Rekkefølgen er: sikre strøm, deretter førstehjelp.

Praktisk eksempel fra elektrikerfaget
Kollega får strømgjennomgang fra defekt stikk. Redderen slår av hovedbryter eller bruker isolert gjenstand til å skyve offer bort — uten direkte berøring. Deretter vurderes pust og 113 ringes.

Typisk eksamensfelle
«Berøre for å vurdere puls» velges fordi det virker som førstehjelp — men berøring kan gi strømgjennomgang til redderen. Strøm av først.

Hvorfor de andre svarene er feil
• Gi vann for å «lade ut» kroppen — Vann «lader ikke ut» kroppen — det er farlig og feil. Strøm må fjernes ved kilden.
• Berøre offeret for å vurdere puls — Berøre offer som kan være spenningssatt gjør deg til offer nummer to — aldri berør før strøm er av.
• Flytte offeret umiddelbart uten å sikre strøm — Flytte offer uten å sikre strøm etterlater fare for fortsatt strømgjennomgang.

Huskeregel
Strøm av først — beskytt deg selv.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Slå av strømmen / skille offeret fra spenning","why_correct":"Første tiltak ved strømgjennomgang er å slå av strømmen eller skille offeret fra spenning — uten selv å bli offer. Avstand, isolert gjenstand eller hovedbryter brukes. Berøring av offer som kan være spenningssatt er livsfarlig.","concept":"Ved strømgjennomgang er offeret koblet til spenningskilden. Redderen må først sikre at spenningen fjernes — ellers kan berøring av offer gi strømgjennomgang til redderen. Rekkefølgen er: sikre strøm, deretter førstehjelp.","practical":"Kollega får strømgjennomgang fra defekt stikk. Redderen slår av hovedbryter eller bruker isolert gjenstand til å skyve offer bort — uten direkte berøring. Deretter vurderes pust og 113 ringes.","exam_trap":"«Berøre for å vurdere puls» velges fordi det virker som førstehjelp — men berøring kan gi strømgjennomgang til redderen. Strøm av først.","wrong_options":[{"option_text":"Gi vann for å «lade ut» kroppen","reason":"Vann «lader ikke ut» kroppen — det er farlig og feil. Strøm må fjernes ved kilden."},{"option_text":"Berøre offeret for å vurdere puls","reason":"Berøre offer som kan være spenningssatt gjør deg til offer nummer to — aldri berør før strøm er av."},{"option_text":"Flytte offeret umiddelbart uten å sikre strøm","reason":"Flytte offer uten å sikre strøm etterlater fare for fortsatt strømgjennomgang."}],"rule":"Strøm av først — beskytt deg selv.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'forstehjelp-strom'
    AND q.stem = 'Første tiltak ved strømgjennomgang er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/forstehjelp-strom/q1: Første tiltak ved strømgjennomgang er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 113

Hvorfor riktig svar er riktig
Ved strømgjennomgang og akutt medisinsk nødsituasjon ringer du 113 i Norge. Det er nødnummeret for medisinsk hjelp. 110 er politi, 1881 er katalog — ikke akutt medisinsk nød.

Hva konseptet betyr
Nødnumre i Norge: 113 for medisinsk nød, 110 for politi, 112 for europeisk nød (videresender). Ved strømgjennomgang med bevissthetstap, pustestans eller alvorlig skade skal 113 ringes umiddelbart.

Praktisk eksempel fra elektrikerfaget
Etter at strøm er slått av og offer er frakoblet spenning, vurderes pust. Ved manglende normal pust ringes 113 mens HLR startes. Oppgi adresse og hva som har skjedd.

Typisk eksamensfelle
110 velges fordi det er kjent nødnummer — men 110 er politi. Medisinsk nød = 113. 1881 er opplysningen, ikke nød.

Hvorfor de andre svarene er feil
• 110 — 110 er politi — ikke akutt medisinsk nød. Ved strømgjennomgang med skade ringes 113.
• 1881 — 1881 er opplysningen/katalog — ikke nødnummer for medisinsk hjelp.
• Ingen — Ved alvorlig strømgjennomgang skal nødnummer alltid ringes — ikke «ingen».

Huskeregel
Medisinsk nød i Norge = 113.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"113","why_correct":"Ved strømgjennomgang og akutt medisinsk nødsituasjon ringer du 113 i Norge. Det er nødnummeret for medisinsk hjelp. 110 er politi, 1881 er katalog — ikke akutt medisinsk nød.","concept":"Nødnumre i Norge: 113 for medisinsk nød, 110 for politi, 112 for europeisk nød (videresender). Ved strømgjennomgang med bevissthetstap, pustestans eller alvorlig skade skal 113 ringes umiddelbart.","practical":"Etter at strøm er slått av og offer er frakoblet spenning, vurderes pust. Ved manglende normal pust ringes 113 mens HLR startes. Oppgi adresse og hva som har skjedd.","exam_trap":"110 velges fordi det er kjent nødnummer — men 110 er politi. Medisinsk nød = 113. 1881 er opplysningen, ikke nød.","wrong_options":[{"option_text":"110","reason":"110 er politi — ikke akutt medisinsk nød. Ved strømgjennomgang med skade ringes 113."},{"option_text":"1881","reason":"1881 er opplysningen/katalog — ikke nødnummer for medisinsk hjelp."},{"option_text":"Ingen","reason":"Ved alvorlig strømgjennomgang skal nødnummer alltid ringes — ikke «ingen»."}],"rule":"Medisinsk nød i Norge = 113.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'forstehjelp-strom'
    AND q.stem = 'Ved strømgjennomgang skal du ringe:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/forstehjelp-strom/q2: Ved strømgjennomgang skal du ringe:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Alltid vurderes av helsepersonell

Hvorfor riktig svar er riktig
Person som har fått strømgjennomgang skal alltid vurderes av helsepersonell. Indre skader — arytmi, forbrenninger, nerveskade — kan komme timer senere. «Kan gå» betyr ikke frisk.

Hva konseptet betyr
Strømgjennomgang kan gi skjulte skader som ikke er synlige umiddelbart. Hjertarytme kan forstyrres. Indre forbrenninger kan utvikle seg. Derfor kreves alltid medisinsk vurdering — selv ved tilsynelatende mild hendelse.

Praktisk eksempel fra elektrikerfaget
Montør får strømgjennomgang fra 230 V, slipper taket og kan gå. Kollega slår av strøm og ringer 113. Offer transporteres til legevakt — indre skader kan oppstå senere.

Typisk eksamensfelle
«Kan gå» eller «kun sendes hjem» velges fordi offer virker ok — men strømgjennomgang krever alltid medisinsk vurdering. Klassisk feil på eksamen.

Hvorfor de andre svarene er feil
• Aldri til lege — Å aldri sende til lege er farlig — strømgjennomgang krever medisinsk vurdering.
• Kun sendes hjem uten kontroll — Å sende hjem uten kontroll er livsfarlig — indre skader kan komme senere.
• Ignoreres hvis de kan gå — Å ignorere offer fordi de kan gå er alvorlig feil — alltid helsepersonell.

Huskeregel
Strømgjennomgang → alltid vurdering av helsepersonell.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Alltid vurderes av helsepersonell","why_correct":"Person som har fått strømgjennomgang skal alltid vurderes av helsepersonell. Indre skader — arytmi, forbrenninger, nerveskade — kan komme timer senere. «Kan gå» betyr ikke frisk.","concept":"Strømgjennomgang kan gi skjulte skader som ikke er synlige umiddelbart. Hjertarytme kan forstyrres. Indre forbrenninger kan utvikle seg. Derfor kreves alltid medisinsk vurdering — selv ved tilsynelatende mild hendelse.","practical":"Montør får strømgjennomgang fra 230 V, slipper taket og kan gå. Kollega slår av strøm og ringer 113. Offer transporteres til legevakt — indre skader kan oppstå senere.","exam_trap":"«Kan gå» eller «kun sendes hjem» velges fordi offer virker ok — men strømgjennomgang krever alltid medisinsk vurdering. Klassisk feil på eksamen.","wrong_options":[{"option_text":"Aldri til lege","reason":"Å aldri sende til lege er farlig — strømgjennomgang krever medisinsk vurdering."},{"option_text":"Kun sendes hjem uten kontroll","reason":"Å sende hjem uten kontroll er livsfarlig — indre skader kan komme senere."},{"option_text":"Ignoreres hvis de kan gå","reason":"Å ignorere offer fordi de kan gå er alvorlig feil — alltid helsepersonell."}],"rule":"Strømgjennomgang → alltid vurdering av helsepersonell.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'forstehjelp-strom'
    AND q.stem = 'Person som har fått strømgjennomgang skal:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/forstehjelp-strom/q3: Person som har fått strømgjennomgang skal:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Personen ikke puster normalt

Hvorfor riktig svar er riktig
HLR (hjerte-lungeredning) skal startes når personen ikke puster normalt. Det er indikasjonen for livredende førstehjelp ved strømgjennomgang. Smerter i finger eller tretthet alene krever ikke HLR.

Hva konseptet betyr
HLR er livredende teknikk for å opprettholde sirkulasjon og pusting til profesjonell hjelp kommer. Indikasjon er fravær av normal pust etter strømgjennomgang eller annen hendelse. Sjekk pust, ring 113, start HLR.

Praktisk eksempel fra elektrikerfaget
Etter strømgjennomgang og frakobling fra spenning sjekkes pust. Ingen normal pust — 113 ringes og HLR startes med 30 kompresjoner og 2 innblåsinger (eller kun kompresjoner). Fortsett til hjelp kommer.

Typisk eksamensfelle
«Ber om det uten nød» velges som absurd alternativ — men kandidater velger ofte «smerter i finger» fordi det høres ut som skade. HLR krever pustestans.

Hvorfor de andre svarene er feil
• Personen har smerter i finger — Smerter i finger krever førstehjelp for sår — ikke HLR. HLR ved pustestans.
• Personen er trøtt — Trøtthet alene er ikke indikasjon for HLR. Fravær av normal pust er kriteriet.
• Personen ber om det uten nød — HLR skal ikke startes uten nød — kun når personen ikke puster normalt.

Huskeregel
HLR når personen ikke puster normalt.

Teorikobling
Førstehjelp ved strømgjennomgang (sikkerhet/forstehjelp-strom)
Leksjon forstehjelp-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"sikkerhet/forstehjelp-strom/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Personen ikke puster normalt","why_correct":"HLR (hjerte-lungeredning) skal startes når personen ikke puster normalt. Det er indikasjonen for livredende førstehjelp ved strømgjennomgang. Smerter i finger eller tretthet alene krever ikke HLR.","concept":"HLR er livredende teknikk for å opprettholde sirkulasjon og pusting til profesjonell hjelp kommer. Indikasjon er fravær av normal pust etter strømgjennomgang eller annen hendelse. Sjekk pust, ring 113, start HLR.","practical":"Etter strømgjennomgang og frakobling fra spenning sjekkes pust. Ingen normal pust — 113 ringes og HLR startes med 30 kompresjoner og 2 innblåsinger (eller kun kompresjoner). Fortsett til hjelp kommer.","exam_trap":"«Ber om det uten nød» velges som absurd alternativ — men kandidater velger ofte «smerter i finger» fordi det høres ut som skade. HLR krever pustestans.","wrong_options":[{"option_text":"Personen har smerter i finger","reason":"Smerter i finger krever førstehjelp for sår — ikke HLR. HLR ved pustestans."},{"option_text":"Personen er trøtt","reason":"Trøtthet alene er ikke indikasjon for HLR. Fravær av normal pust er kriteriet."},{"option_text":"Personen ber om det uten nød","reason":"HLR skal ikke startes uten nød — kun når personen ikke puster normalt."}],"rule":"HLR når personen ikke puster normalt.","theory":{"lesson_slug":"sikkerhet/forstehjelp-strom","lesson_title":"Førstehjelp ved strømgjennomgang","theory_ref":"Leksjon forstehjelp-strom","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'sikkerhet'
    AND l.slug = 'forstehjelp-strom'
    AND q.stem = 'HLR skal startes når:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for sikkerhet/forstehjelp-strom/q4: HLR skal startes når:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Elektriske lavspenningsanlegg

Hvorfor riktig svar er riktig
FEL (Forskrift om elektriske lavspenningsanlegg) gjelder elektriske lavspenningsanlegg — bolig, næring og installasjoner opp til definert grense (typisk 1000 V AC). Det er hovedforskriften for elektroinstallasjoner i Norge.

Hva konseptet betyr
FEL definerer krav til prosjektering, utførelse og vedlikehold av lavspenningsanlegg. Virkeområdet omfatter de fleste bolig- og næringsinstallasjoner. Høyspenning har egne forskrifter. FEL er lovfestet og må følges.

Praktisk eksempel fra elektrikerfaget
Ny boliginstallasjon med 230 V kurser, fordelingstavle og jordfeilvern omfattes av FEL. Montøren må kjenne krav til beskyttelse, dokumentasjon og samsvarserklæring ved ferdigstillelse.

Typisk eksamensfelle
«Kun høyspenning» velges fordi FEL høres teknisk — men FEL er nettopp for lavspenning. Høyspenning har egne forskrifter.

Hvorfor de andre svarene er feil
• Kun høyspenningsanlegg over 22 kV — Høyspenning over 22 kV har egne forskrifter — FEL gjelder lavspenning, ikke høyspenning.
• Kun tele- og datanett uten strøm — Tele- og datanett uten strømforsyning er utenfor FELs kjernevirkeområde.
• Kun mobile batterianlegg — Mobile batterianlegg kan omfattes når del av lavspenningsanlegg — FEL er ikke begrenset til dette unntaket.

Huskeregel
FEL = elektriske lavspenningsanlegg.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/fel-innledning/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Elektriske lavspenningsanlegg","why_correct":"FEL (Forskrift om elektriske lavspenningsanlegg) gjelder elektriske lavspenningsanlegg — bolig, næring og installasjoner opp til definert grense (typisk 1000 V AC). Det er hovedforskriften for elektroinstallasjoner i Norge.","concept":"FEL definerer krav til prosjektering, utførelse og vedlikehold av lavspenningsanlegg. Virkeområdet omfatter de fleste bolig- og næringsinstallasjoner. Høyspenning har egne forskrifter. FEL er lovfestet og må følges.","practical":"Ny boliginstallasjon med 230 V kurser, fordelingstavle og jordfeilvern omfattes av FEL. Montøren må kjenne krav til beskyttelse, dokumentasjon og samsvarserklæring ved ferdigstillelse.","exam_trap":"«Kun høyspenning» velges fordi FEL høres teknisk — men FEL er nettopp for lavspenning. Høyspenning har egne forskrifter.","wrong_options":[{"option_text":"Kun høyspenningsanlegg over 22 kV","reason":"Høyspenning over 22 kV har egne forskrifter — FEL gjelder lavspenning, ikke høyspenning."},{"option_text":"Kun tele- og datanett uten strøm","reason":"Tele- og datanett uten strømforsyning er utenfor FELs kjernevirkeområde."},{"option_text":"Kun mobile batterianlegg","reason":"Mobile batterianlegg kan omfattes når del av lavspenningsanlegg — FEL er ikke begrenset til dette unntaket."}],"rule":"FEL = elektriske lavspenningsanlegg.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'fel-innledning'
    AND q.stem = 'FEL gjelder for:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/fel-innledning/q1: FEL gjelder for:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Registrert elvirksomhet

Hvorfor riktig svar er riktig
Faglig arbeid på elektriske anlegg skal utføres av registrert elvirksomhet med ansvarlig søker og riktig kompetanse. Ukyndig arbeid er forbudt for de fleste installasjoner. K01 og K02 regulerer dette.

Hva konseptet betyr
Registrert elvirksomhet har godkjennelse fra myndigheter og ansvarlig søker med dokumentert kompetanse. Faglig arbeid omfatter prosjektering, installasjon og vedlikehold som krever fagkunnskap. Bruker har begrenset egeninnsats.

Praktisk eksempel fra elektrikerfaget
Ny kurs til garasje installeres av registrert elvirksomhet. Samsvarserklæring utstedes ved ferdigstillelse. Bruker kan bytte pære — ikke installere ny kurs uten fagperson.

Typisk eksamensfelle
«Enhver uten krav» velges fordi egeninnsats finnes — men faglig installasjon krever registrert elvirksomhet. Egeninnsats er begrenset.

Hvorfor de andre svarene er feil
• Enhver uten krav — Enhver uten krav er ukyndig arbeid — forbudt for de fleste installasjoner etter FEL.
• Kun bruker — Bruker kan gjøre begrenset egeninnsats — ikke alt faglig arbeid på anlegg.
• Kun nettselskap — Nettselskap eier nett — ikke all installasjon i bygget. Elvirksomhet installerer i bygget.

Huskeregel
Faglig installasjon = registrert elvirksomhet.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"fel-forskrifter/fel-innledning/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Registrert elvirksomhet","why_correct":"Faglig arbeid på elektriske anlegg skal utføres av registrert elvirksomhet med ansvarlig søker og riktig kompetanse. Ukyndig arbeid er forbudt for de fleste installasjoner. K01 og K02 regulerer dette.","concept":"Registrert elvirksomhet har godkjennelse fra myndigheter og ansvarlig søker med dokumentert kompetanse. Faglig arbeid omfatter prosjektering, installasjon og vedlikehold som krever fagkunnskap. Bruker har begrenset egeninnsats.","practical":"Ny kurs til garasje installeres av registrert elvirksomhet. Samsvarserklæring utstedes ved ferdigstillelse. Bruker kan bytte pære — ikke installere ny kurs uten fagperson.","exam_trap":"«Enhver uten krav» velges fordi egeninnsats finnes — men faglig installasjon krever registrert elvirksomhet. Egeninnsats er begrenset.","wrong_options":[{"option_text":"Enhver uten krav","reason":"Enhver uten krav er ukyndig arbeid — forbudt for de fleste installasjoner etter FEL."},{"option_text":"Kun bruker","reason":"Bruker kan gjøre begrenset egeninnsats — ikke alt faglig arbeid på anlegg."},{"option_text":"Kun nettselskap","reason":"Nettselskap eier nett — ikke all installasjon i bygget. Elvirksomhet installerer i bygget."}],"rule":"Faglig installasjon = registrert elvirksomhet.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'fel-innledning'
    AND q.stem = 'Faglig arbeid på elektriske anlegg skal utføres av:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/fel-innledning/q2: Faglig arbeid på elektriske anlegg skal utføres av:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Anlegg oppfyller krav

Hvorfor riktig svar er riktig
Samsvarserklæring dokumenterer at anlegget oppfyller krav ved ferdigstillelse eller endring. Det er juridisk og praktisk bevis på at installasjonen er utført faglig og i henhold til FEL og NEK 400.

Hva konseptet betyr
Samsvarserklæring utstedes av ansvarlig søker ved ferdigstillelse. Den bekrefter at anlegget oppfyller forskriftskrav. Den er påkrevd ved ny installasjon og vesentlige endringer. Uten den mangler dokumentasjon på lovlighet.

Praktisk eksempel fra elektrikerfaget
Etter nytt bad med oppvarmet gulv og ny kurs utstedes samsvarserklæring. Kunde får kopi. Ved salg av bolig kan dokumentasjon fremvises som bevis på faglig utført arbeid.

Typisk eksamensfelle
«Gratis» eller «gammelt» velges som distraktorer — samsvarserklæring handler om kravoppfyllelse, ikke pris eller alder.

Hvorfor de andre svarene er feil
• Anlegg er gratis — Gratis er irrelevant — samsvarserklæring dokumenterer kravoppfyllelse, ikke kostnad.
• Anlegg er gammelt — Alder dokumenteres ikke som samsvar — samsvar gjelder oppfyllelse av krav ved utlevering.
• Anlegg ikke trenger vedlikehold — Vedlikehold kreves uansett — samsvar gjelder at anlegget oppfylte krav ved ferdigstillelse.

Huskeregel
Samsvarserklæring = anlegget oppfyller krav.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"fel-forskrifter/fel-innledning/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Anlegg oppfyller krav","why_correct":"Samsvarserklæring dokumenterer at anlegget oppfyller krav ved ferdigstillelse eller endring. Det er juridisk og praktisk bevis på at installasjonen er utført faglig og i henhold til FEL og NEK 400.","concept":"Samsvarserklæring utstedes av ansvarlig søker ved ferdigstillelse. Den bekrefter at anlegget oppfyller forskriftskrav. Den er påkrevd ved ny installasjon og vesentlige endringer. Uten den mangler dokumentasjon på lovlighet.","practical":"Etter nytt bad med oppvarmet gulv og ny kurs utstedes samsvarserklæring. Kunde får kopi. Ved salg av bolig kan dokumentasjon fremvises som bevis på faglig utført arbeid.","exam_trap":"«Gratis» eller «gammelt» velges som distraktorer — samsvarserklæring handler om kravoppfyllelse, ikke pris eller alder.","wrong_options":[{"option_text":"Anlegg er gratis","reason":"Gratis er irrelevant — samsvarserklæring dokumenterer kravoppfyllelse, ikke kostnad."},{"option_text":"Anlegg er gammelt","reason":"Alder dokumenteres ikke som samsvar — samsvar gjelder oppfyllelse av krav ved utlevering."},{"option_text":"Anlegg ikke trenger vedlikehold","reason":"Vedlikehold kreves uansett — samsvar gjelder at anlegget oppfylte krav ved ferdigstillelse."}],"rule":"Samsvarserklæring = anlegget oppfyller krav.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'fel-innledning'
    AND q.stem = 'Samsvarserklæring dokumenterer at:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/fel-innledning/q3: Samsvarserklæring dokumenterer at:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Norm som viser hvordan FEL oppfylles praktisk

Hvorfor riktig svar er riktig
NEK 400 er normen som viser hvordan FEL oppfylles praktisk — dimensjonering, vern, jording og installasjonsmetoder. FEL er lovkrav; NEK 400 er den tekniske metoden for å oppfylle kravene.

Hva konseptet betyr
NEK 400 er Norges nasjonale norm for lavspenningsinstallasjoner. Den er normativ referanse og brukes ved prosjektering og utførelse. FEL sier hva som skal oppfylles; NEK 400 sier hvordan. Begge er nødvendige for faglig arbeid.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer kabel etter NEK 400 kapittel om strømføringsevne. Valg av B16-automat, 30 mA RCD og kabel 3G2,5 følger normen. Samsvarserklæring bekrefter oppfyllelse.

Typisk eksamensfelle
«Valgfri veiledning» velges fordi normer kan virke anbefalende — men NEK 400 er normativ referanse for å oppfylle FEL, ikke valgfri brochure.

Hvorfor de andre svarene er feil
• Erstatning for arbeidsmiljøloven — NEK 400 erstatter ikke arbeidsmiljøloven — den gjelder teknisk utførelse av elektriske anlegg.
• Valgfri veiledning uten teknisk status — NEK 400 er normativ referanse — ikke valgfri veiledning uten teknisk status.
• Norm kun for industrielle motoranlegg — NEK 400 gjelder lavspenning generelt — ikke kun industrielle motoranlegg.

Huskeregel
FEL = krav. NEK 400 = hvordan oppfylle.

Teorikobling
FEL — virkeområde og definisjoner (fel-forskrifter/fel-innledning)
THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/fel-innledning/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Norm som viser hvordan FEL oppfylles praktisk","why_correct":"NEK 400 er normen som viser hvordan FEL oppfylles praktisk — dimensjonering, vern, jording og installasjonsmetoder. FEL er lovkrav; NEK 400 er den tekniske metoden for å oppfylle kravene.","concept":"NEK 400 er Norges nasjonale norm for lavspenningsinstallasjoner. Den er normativ referanse og brukes ved prosjektering og utførelse. FEL sier hva som skal oppfylles; NEK 400 sier hvordan. Begge er nødvendige for faglig arbeid.","practical":"Montøren dimensjonerer kabel etter NEK 400 kapittel om strømføringsevne. Valg av B16-automat, 30 mA RCD og kabel 3G2,5 følger normen. Samsvarserklæring bekrefter oppfyllelse.","exam_trap":"«Valgfri veiledning» velges fordi normer kan virke anbefalende — men NEK 400 er normativ referanse for å oppfylle FEL, ikke valgfri brochure.","wrong_options":[{"option_text":"Erstatning for arbeidsmiljøloven","reason":"NEK 400 erstatter ikke arbeidsmiljøloven — den gjelder teknisk utførelse av elektriske anlegg."},{"option_text":"Valgfri veiledning uten teknisk status","reason":"NEK 400 er normativ referanse — ikke valgfri veiledning uten teknisk status."},{"option_text":"Norm kun for industrielle motoranlegg","reason":"NEK 400 gjelder lavspenning generelt — ikke kun industrielle motoranlegg."}],"rule":"FEL = krav. NEK 400 = hvordan oppfylle.","theory":{"lesson_slug":"fel-forskrifter/fel-innledning","lesson_title":"FEL — virkeområde og definisjoner","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'fel-innledning'
    AND q.stem = 'NEK 400 er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/fel-innledning/q4: NEK 400 er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Isolasjon og kapsling

Hvorfor riktig svar er riktig
Grunnleggende beskyttelse mot sjokk inkluderer isolasjon og kapsling — tiltak som hindrer direkte berøring av spenningssatte deler. Feilbeskyttelse (RCD, automatisk utkobling) er tillegg ved feil.

Hva konseptet betyr
Grunnleggende beskyttelse forhindrer kontakt med spenningssatte deler under normal drift. Isolasjon på ledere og kapsling av utstyr er hovedtiltak. Feilbeskyttelse griper inn ved isolasjonssvikt. Begge lag er nødvendige.

Praktisk eksempel fra elektrikerfaget
Stikkontakt har isolerte ledere og plastkapsling — grunnleggende beskyttelse. Ved brudd på isolasjon utløser 30 mA jordfeilvern — feilbeskyttelse. Montøren sjekker at kapsling er intakt.

Typisk eksamensfelle
«Kun merking» velges fordi merking er viktig — men merking er informasjon, ikke fysisk beskyttelse. Isolasjon og kapsling er grunnleggende.

Hvorfor de andre svarene er feil
• Kun maling — Maling alene er ikke godkjent beskyttelse — isolasjon og kapsling kreves.
• Kun merking — Merking er informasjon til bruker — ikke fysisk beskyttelse mot berøring.
• Ingen tiltak — Ingen tiltak bryter FEL — grunnleggende beskyttelse er obligatorisk.

Huskeregel
Grunnleggende = isolasjon og kapsling.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Isolasjon og kapsling","why_correct":"Grunnleggende beskyttelse mot sjokk inkluderer isolasjon og kapsling — tiltak som hindrer direkte berøring av spenningssatte deler. Feilbeskyttelse (RCD, automatisk utkobling) er tillegg ved feil.","concept":"Grunnleggende beskyttelse forhindrer kontakt med spenningssatte deler under normal drift. Isolasjon på ledere og kapsling av utstyr er hovedtiltak. Feilbeskyttelse griper inn ved isolasjonssvikt. Begge lag er nødvendige.","practical":"Stikkontakt har isolerte ledere og plastkapsling — grunnleggende beskyttelse. Ved brudd på isolasjon utløser 30 mA jordfeilvern — feilbeskyttelse. Montøren sjekker at kapsling er intakt.","exam_trap":"«Kun merking» velges fordi merking er viktig — men merking er informasjon, ikke fysisk beskyttelse. Isolasjon og kapsling er grunnleggende.","wrong_options":[{"option_text":"Kun maling","reason":"Maling alene er ikke godkjent beskyttelse — isolasjon og kapsling kreves."},{"option_text":"Kun merking","reason":"Merking er informasjon til bruker — ikke fysisk beskyttelse mot berøring."},{"option_text":"Ingen tiltak","reason":"Ingen tiltak bryter FEL — grunnleggende beskyttelse er obligatorisk."}],"rule":"Grunnleggende = isolasjon og kapsling.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'beskyttelse-sjokk'
    AND q.stem = 'Grunnleggende beskyttelse mot sjokk inkluderer:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/beskyttelse-sjokk/q1: Grunnleggende beskyttelse mot sjokk inkluderer:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Automatisk utkobling ved jordfeil

Hvorfor riktig svar er riktig
Feilbeskyttelse i TN-anlegg omfatter automatisk utkobling ved jordfeil — typisk via RCD (jordfeilvern) og PE-leder. Rask utkobling begrenser sjokkvarighet. Dette er sentralt i norske boliganlegg.

Hva konseptet betyr
Feilbeskyttelse griper inn når grunnleggende beskyttelse svikter — f.eks. ved isolasjonssvikt. I TN-system utløser jordfeilvern ved differansestrøm og kobler ut. Utkoblingstid skal være kort nok til å begrense sjokk.

Praktisk eksempel fra elektrikerfaget
Badkurs med 30 mA RCD utløser ved jordfeil — f.eks. person berører spenningssatt del via vann. Automatisk utkobling på millisekunder begrenser sjokk. Montøren tester RCD månedlig.

Typisk eksamensfelle
«Kun merking» eller «tykk kabel» velges — men feilbeskyttelse er automatisk utkobling ved jordfeil, ikke informasjon eller kabeldimensjon.

Hvorfor de andre svarene er feil
• Kun synlig advarselsmerking — Advarselsmerking alene er informasjon — ikke feilbeskyttelse som utkobler ved jordfeil.
• Kun bruk av 230 V i alle soner — 230 V i alle soner er feil — våtrom sone 0 forbyr 230 V. Ikke feilbeskyttelse.
• Kun ekstra tykk kabel uten vern — Tykk kabel uten vern løser ikke feilbeskyttelse — RCD og PE er nødvendig.

Huskeregel
TN feilbeskyttelse = automatisk utkobling ved jordfeil.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Automatisk utkobling ved jordfeil","why_correct":"Feilbeskyttelse i TN-anlegg omfatter automatisk utkobling ved jordfeil — typisk via RCD (jordfeilvern) og PE-leder. Rask utkobling begrenser sjokkvarighet. Dette er sentralt i norske boliganlegg.","concept":"Feilbeskyttelse griper inn når grunnleggende beskyttelse svikter — f.eks. ved isolasjonssvikt. I TN-system utløser jordfeilvern ved differansestrøm og kobler ut. Utkoblingstid skal være kort nok til å begrense sjokk.","practical":"Badkurs med 30 mA RCD utløser ved jordfeil — f.eks. person berører spenningssatt del via vann. Automatisk utkobling på millisekunder begrenser sjokk. Montøren tester RCD månedlig.","exam_trap":"«Kun merking» eller «tykk kabel» velges — men feilbeskyttelse er automatisk utkobling ved jordfeil, ikke informasjon eller kabeldimensjon.","wrong_options":[{"option_text":"Kun synlig advarselsmerking","reason":"Advarselsmerking alene er informasjon — ikke feilbeskyttelse som utkobler ved jordfeil."},{"option_text":"Kun bruk av 230 V i alle soner","reason":"230 V i alle soner er feil — våtrom sone 0 forbyr 230 V. Ikke feilbeskyttelse."},{"option_text":"Kun ekstra tykk kabel uten vern","reason":"Tykk kabel uten vern løser ikke feilbeskyttelse — RCD og PE er nødvendig."}],"rule":"TN feilbeskyttelse = automatisk utkobling ved jordfeil.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'beskyttelse-sjokk'
    AND q.stem = 'Feilbeskyttelse i TN-anlegg omfatter blant annet typisk:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/beskyttelse-sjokk/q2: Feilbeskyttelse i TN-anlegg omfatter blant annet typisk:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Sikker ekstra lav spenning

Hvorfor riktig svar er riktig
SELV (Safety Extra Low Voltage) er sikker ekstra lav spenning — typisk ≤ 50 V AC generelt, strengere i våtrom (12 V i sone 0). Isolasjon og separat transformator gir sikkerhet uten PE.

Hva konseptet betyr
SELV er beskyttelsestiltak der spenningen er så lav at farlig sjokk ikke oppstår under normal og feilforhold. Styrespenning fra separat transformator, dobbelt isolasjon. Brukes i våtrom, leker og elektronikk.

Praktisk eksempel fra elektrikerfaget
Downlights i dusj sone 1 krever SELV 12 V via transformator. 230 V er forbudt i sone 0 og 1. Montøren installerer SELV-krets med separat transformator og dobbelt isolasjon.

Typisk eksamensfelle
«Alltid 230 V» velges fordi det er norsk nettspenning — men SELV er ekstra lav spenning, ikke 230 V. 230 V er forbudd i våtrom soner.

Hvorfor de andre svarene er feil
• Alltid 230 V — 230 V er hovedspenning — ikke SELV. SELV er typisk 12–50 V avhengig av sone.
• Samme som PEN — PEN er jord/nøytral-kombinasjon i inntak — ikke SELV-beskyttelse.
• Kun for motor — SELV brukes også utenfor motor — våtrom, leker, elektronikk.

Huskeregel
SELV = sikker ekstra lav spenning.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Sikker ekstra lav spenning","why_correct":"SELV (Safety Extra Low Voltage) er sikker ekstra lav spenning — typisk ≤ 50 V AC generelt, strengere i våtrom (12 V i sone 0). Isolasjon og separat transformator gir sikkerhet uten PE.","concept":"SELV er beskyttelsestiltak der spenningen er så lav at farlig sjokk ikke oppstår under normal og feilforhold. Styrespenning fra separat transformator, dobbelt isolasjon. Brukes i våtrom, leker og elektronikk.","practical":"Downlights i dusj sone 1 krever SELV 12 V via transformator. 230 V er forbudt i sone 0 og 1. Montøren installerer SELV-krets med separat transformator og dobbelt isolasjon.","exam_trap":"«Alltid 230 V» velges fordi det er norsk nettspenning — men SELV er ekstra lav spenning, ikke 230 V. 230 V er forbudd i våtrom soner.","wrong_options":[{"option_text":"Alltid 230 V","reason":"230 V er hovedspenning — ikke SELV. SELV er typisk 12–50 V avhengig av sone."},{"option_text":"Samme som PEN","reason":"PEN er jord/nøytral-kombinasjon i inntak — ikke SELV-beskyttelse."},{"option_text":"Kun for motor","reason":"SELV brukes også utenfor motor — våtrom, leker, elektronikk."}],"rule":"SELV = sikker ekstra lav spenning.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'beskyttelse-sjokk'
    AND q.stem = 'SELV er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/beskyttelse-sjokk/q3: SELV er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Beskyttelsestiltak

Hvorfor riktig svar er riktig
Dobbelt eller forsterket isolasjon er godkjent beskyttelsestiltak — brukt i klasse II-utstyr uten PE. To isolasjonslag gir feilbeskyttelse ved svikt i første lag. Utbredt i ladekabler og verktøy.

Hva konseptet betyr
Klasse II-utstyr har dobbelt eller forsterket isolasjon mellom spenningssatte deler og berørbare overflater. PE er ikke nødvendig. Symbolet er to kvadrater. Beskyttelse ved isolasjonssvikt i første lag.

Praktisk eksempel fra elektrikerfaget
Ladekabel til elbil uten PE-krav har dobbelt isolasjon. Håndverktøy klasse II har forsterket isolasjon. Montøren velger utstyr merket med to kvadrater der PE ikke er tilgjengelig.

Typisk eksamensfelle
«Kun dekor» eller «forbudt» velges — men dobbelt isolasjon er etablert og godkjent tiltak i FEL og NEK 400.

Hvorfor de andre svarene er feil
• Kun dekor — Dekor er irrelevant — dobbelt isolasjon er teknisk beskyttelsestiltak.
• Kun for høyspenning uten regler — Regler finnes for lavspenning — klasse II er utbredt i bolig og verktøy.
• Forbudt — Ikke forbudt — dobbelt isolasjon er godkjent og vanlig i moderne utstyr.

Huskeregel
Klasse II = dobbelt isolasjon, ingen PE.

Teorikobling
Beskyttelse mot elektrisk sjokk (fel-forskrifter/beskyttelse-sjokk)
THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/beskyttelse-sjokk/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Beskyttelsestiltak","why_correct":"Dobbelt eller forsterket isolasjon er godkjent beskyttelsestiltak — brukt i klasse II-utstyr uten PE. To isolasjonslag gir feilbeskyttelse ved svikt i første lag. Utbredt i ladekabler og verktøy.","concept":"Klasse II-utstyr har dobbelt eller forsterket isolasjon mellom spenningssatte deler og berørbare overflater. PE er ikke nødvendig. Symbolet er to kvadrater. Beskyttelse ved isolasjonssvikt i første lag.","practical":"Ladekabel til elbil uten PE-krav har dobbelt isolasjon. Håndverktøy klasse II har forsterket isolasjon. Montøren velger utstyr merket med to kvadrater der PE ikke er tilgjengelig.","exam_trap":"«Kun dekor» eller «forbudt» velges — men dobbelt isolasjon er etablert og godkjent tiltak i FEL og NEK 400.","wrong_options":[{"option_text":"Kun dekor","reason":"Dekor er irrelevant — dobbelt isolasjon er teknisk beskyttelsestiltak."},{"option_text":"Kun for høyspenning uten regler","reason":"Regler finnes for lavspenning — klasse II er utbredt i bolig og verktøy."},{"option_text":"Forbudt","reason":"Ikke forbudt — dobbelt isolasjon er godkjent og vanlig i moderne utstyr."}],"rule":"Klasse II = dobbelt isolasjon, ingen PE.","theory":{"lesson_slug":"fel-forskrifter/beskyttelse-sjokk","lesson_title":"Beskyttelse mot elektrisk sjokk","theory_ref":"THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'beskyttelse-sjokk'
    AND q.stem = 'Dobbelt eller forsterket isolasjon er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/beskyttelse-sjokk/q4: Dobbelt eller forsterket isolasjon er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Overlast og kortslutning

Hvorfor riktig svar er riktig
Overstrømsvern beskytter mot overlast (for høy strøm over tid) og kortslutning (svært høy momentanstrøm). Automatisk sikring og automater er overstrømsvern. RCD beskytter mot jordfeil — annet prinsipp.

Hva konseptet betyr
Overstrøm er strøm høyere enn nominell. Overlast gir termisk utløsning over tid. Kortslutning gir magnetisk utløsning på millisekunder. Vern dimensjoneres etter kabel og belastning. Koordinering med RCD er viktig.

Praktisk eksempel fra elektrikerfaget
B16-automat på stuekurs beskytter mot overlast over 16 A og kortslutning. Ved 20 A langvarig last utløser termisk del. Ved kortslutning utløser magnetisk del umiddelbart.

Typisk eksamensfelle
«Kun jordfeil» velges fordi RCD er viktig — men overstrømsvern og jordfeilvern er ulike. Overstrøm = overlast og kortslutning.

Hvorfor de andre svarene er feil
• Kun overspenning fra lyn — Overspenning fra lyn beskyttes med overspenningsvern (OV) — ikke overstrømsvern.
• Kun jordfeil uten overstrøm — Jordfeil uten overstrøm beskyttes med RCD — ikke automat alene for differansestrøm.
• Kun spenningsfall i lange kurser — Spenningsfall dimensjonerer kabel — vern utløser på strøm, ikke spenningsfall.

Huskeregel
Overstrømvern = overlast og kortslutning.

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/overstrom-beskyttelse/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Overlast og kortslutning","why_correct":"Overstrømsvern beskytter mot overlast (for høy strøm over tid) og kortslutning (svært høy momentanstrøm). Automatisk sikring og automater er overstrømsvern. RCD beskytter mot jordfeil — annet prinsipp.","concept":"Overstrøm er strøm høyere enn nominell. Overlast gir termisk utløsning over tid. Kortslutning gir magnetisk utløsning på millisekunder. Vern dimensjoneres etter kabel og belastning. Koordinering med RCD er viktig.","practical":"B16-automat på stuekurs beskytter mot overlast over 16 A og kortslutning. Ved 20 A langvarig last utløser termisk del. Ved kortslutning utløser magnetisk del umiddelbart.","exam_trap":"«Kun jordfeil» velges fordi RCD er viktig — men overstrømsvern og jordfeilvern er ulike. Overstrøm = overlast og kortslutning.","wrong_options":[{"option_text":"Kun overspenning fra lyn","reason":"Overspenning fra lyn beskyttes med overspenningsvern (OV) — ikke overstrømsvern."},{"option_text":"Kun jordfeil uten overstrøm","reason":"Jordfeil uten overstrøm beskyttes med RCD — ikke automat alene for differansestrøm."},{"option_text":"Kun spenningsfall i lange kurser","reason":"Spenningsfall dimensjonerer kabel — vern utløser på strøm, ikke spenningsfall."}],"rule":"Overstrømvern = overlast og kortslutning.","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'overstrom-beskyttelse'
    AND q.stem = 'Overstrømsvern skal beskytte mot:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/overstrom-beskyttelse/q1: Overstrømsvern skal beskytte mot:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kurve B, 16 A nominell strøm

Hvorfor riktig svar er riktig
B16 på automatsikring betyr kurve B og 16 A nominell strøm (In). B-kurve er standard for bolig og generell bruk. Tallet 16 er ampere — ikke kW, volt eller mm².

Hva konseptet betyr
Automatmerking: bokstav (B, C, D) angir utløsekarakteristikk — hvor raskt magnetisk utløsning skjer. Tallet angir nominell strøm In i ampere. B16 tåler 16 A kontinuerlig og utløser ved kortslutning etter B-kurve.

Praktisk eksempel fra elektrikerfaget
Stuekurs med B16 tåler opptil 16 A — ca. 3680 W ved 230 V. Ved valg av automat sjekker montøren at In matcher kabelens strømføringsevne og lastens strøm.

Typisk eksamensfelle
16 kW, 16 V eller 16 mm kabel velges fordi tallet 16 forekommer — men B16 betyr kurve B og 16 A, ikke effekt, spenning eller kabeldimensjon.

Hvorfor de andre svarene er feil
• 16 kW — 16 kW er effekt — ikke automatmerking. B16 angir 16 A nominell strøm.
• 16 V — 16 V er spenning — ikke relevant for automatmerking B16.
• 16 mm kabel alltid — 16 mm² er kabeldimensjon — ikke automatmerking. B16 = kurve B, 16 A.

Huskeregel
B16 = kurve B + 16 A nominell strøm.

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/overstrom-beskyttelse/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Kurve B, 16 A nominell strøm","why_correct":"B16 på automatsikring betyr kurve B og 16 A nominell strøm (In). B-kurve er standard for bolig og generell bruk. Tallet 16 er ampere — ikke kW, volt eller mm².","concept":"Automatmerking: bokstav (B, C, D) angir utløsekarakteristikk — hvor raskt magnetisk utløsning skjer. Tallet angir nominell strøm In i ampere. B16 tåler 16 A kontinuerlig og utløser ved kortslutning etter B-kurve.","practical":"Stuekurs med B16 tåler opptil 16 A — ca. 3680 W ved 230 V. Ved valg av automat sjekker montøren at In matcher kabelens strømføringsevne og lastens strøm.","exam_trap":"16 kW, 16 V eller 16 mm kabel velges fordi tallet 16 forekommer — men B16 betyr kurve B og 16 A, ikke effekt, spenning eller kabeldimensjon.","wrong_options":[{"option_text":"16 kW","reason":"16 kW er effekt — ikke automatmerking. B16 angir 16 A nominell strøm."},{"option_text":"16 V","reason":"16 V er spenning — ikke relevant for automatmerking B16."},{"option_text":"16 mm kabel alltid","reason":"16 mm² er kabeldimensjon — ikke automatmerking. B16 = kurve B, 16 A."}],"rule":"B16 = kurve B + 16 A nominell strøm.","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'overstrom-beskyttelse'
    AND q.stem = 'B16 på automatsikring betyr typisk:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/overstrom-beskyttelse/q2: B16 på automatsikring betyr typisk:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Svært høy strøm på kort tid

Hvorfor riktig svar er riktig
Kortslutning oppstår når fase og nøytral (eller to faser) kobles sammen med svært lav impedans. Strømmen blir da ekstremt høy på brøkdelen av et sekund fordi motstanden i kretsen nærmer seg null. Overstrømsvernet må utløse magnetisk og raskt — ellers risikerer man brann i kabel og utstyr.

Hva konseptet betyr
Kortslutning er en feiltilstand der strømmen finner en direkte vei med minimal motstand. I motsetning til overlast, som bygger seg opp over tid med moderat forhøyet strøm, gir kortslutning momentanstrøm mange ganger høyere enn nominell. Automatsikringer har magnetisk utløser nettopp for å bryte slik strøm raskt.

Praktisk eksempel fra elektrikerfaget
Ved skruing av løs kabelende i tavle kan fase og nøytral kortsluttes — B16-automat utløser på millisekunder med hørbar klikk og lysglimt. Montøren inspiserer kabel og vern etter hendelsen. Feilsøking med multimeter avslører kortslutning ved lav ohmmåling mellom L og N.

Typisk eksamensfelle
Kandidater velger «lav strøm over lang tid» fordi de forveksler kortslutning med overlast. Overlast er gradvis for høy strøm; kortslutning er plutselig og ekstrem. «Ingen strøm» er fysisk feil — det er nettopp for mye strøm som er problemet.

Hvorfor de andre svarene er feil
• Ingen strøm — Ingen strøm er feil — kortslutning gir maksimal strøm, ikke null. Strømmen er begrenset kun av kretsimpedans og vernets kapasitet.
• Kun lav strøm over lang tid — Lav strøm over lang tid beskriver overlast, ikke kortslutning. Overlast utløser termisk del av vern over tid.
• Kun høy spenning uten strøm — Høy spenning uten strøm er ikke kortslutning. Kortslutning gir høy strøm ved normal nettspenning og lav impedans.

Huskeregel
Kortslutning = svært høy momentanstrøm. Overlast = for høy strøm over tid.

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/overstrom-beskyttelse/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Svært høy strøm på kort tid","why_correct":"Kortslutning oppstår når fase og nøytral (eller to faser) kobles sammen med svært lav impedans. Strømmen blir da ekstremt høy på brøkdelen av et sekund fordi motstanden i kretsen nærmer seg null. Overstrømsvernet må utløse magnetisk og raskt — ellers risikerer man brann i kabel og utstyr.","concept":"Kortslutning er en feiltilstand der strømmen finner en direkte vei med minimal motstand. I motsetning til overlast, som bygger seg opp over tid med moderat forhøyet strøm, gir kortslutning momentanstrøm mange ganger høyere enn nominell. Automatsikringer har magnetisk utløser nettopp for å bryte slik strøm raskt.","practical":"Ved skruing av løs kabelende i tavle kan fase og nøytral kortsluttes — B16-automat utløser på millisekunder med hørbar klikk og lysglimt. Montøren inspiserer kabel og vern etter hendelsen. Feilsøking med multimeter avslører kortslutning ved lav ohmmåling mellom L og N.","exam_trap":"Kandidater velger «lav strøm over lang tid» fordi de forveksler kortslutning med overlast. Overlast er gradvis for høy strøm; kortslutning er plutselig og ekstrem. «Ingen strøm» er fysisk feil — det er nettopp for mye strøm som er problemet.","wrong_options":[{"option_text":"Ingen strøm","reason":"Ingen strøm er feil — kortslutning gir maksimal strøm, ikke null. Strømmen er begrenset kun av kretsimpedans og vernets kapasitet."},{"option_text":"Kun lav strøm over lang tid","reason":"Lav strøm over lang tid beskriver overlast, ikke kortslutning. Overlast utløser termisk del av vern over tid."},{"option_text":"Kun høy spenning uten strøm","reason":"Høy spenning uten strøm er ikke kortslutning. Kortslutning gir høy strøm ved normal nettspenning og lav impedans."}],"rule":"Kortslutning = svært høy momentanstrøm. Overlast = for høy strøm over tid.","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'overstrom-beskyttelse'
    AND q.stem = 'Kortslutning gir:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/overstrom-beskyttelse/q3: Kortslutning gir:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kabel og belastning

Hvorfor riktig svar er riktig
Overstrømsvern skal beskytte kabel og utstyr mot overlast og kortslutning, men også tillate normal drift. Derfor dimensjoneres vern etter kabelens strømføringsevne (Iz) og belastningens strøm (Ib). For stort vern gir dårlig beskyttelse; for lite vern gir utilsiktede utløsninger. Koordinering mellom vern, kabel og last er kjernen i NEK 400.

Hva konseptet betyr
Dimensjonering av vern innebærer at nominell strøm In velges i forhold til kabel og belastning. Kabelen må tåle strømmen kontinuerlig; vernet skal beskytte kabelen uten å utløse ved normal last. Regelen Iz ≥ In ≥ Ib er grunnleggende. Vernkarakteristikk (B, C) og koordinering med RCD er også viktig.

Praktisk eksempel fra elektrikerfaget
Stuekurs med 3G2,5 har Iz ca. 20 A — montøren velger B16 fordi belastningen er under 16 A og vernet beskytter kabelen. Ved komfyrkurs med høyere Ib velges større kabel og tilsvarende vern.

Typisk eksamensfelle
«Kun farge» eller «romstørrelse» virker absurd, men kandidater kan overse spørsmålet og velge irrelevante alternativer. Husk: vern dimensjoneres alltid etter kabel og belastning — tekniske størrelser, ikke estetikk.

Hvorfor de andre svarene er feil
• Kun farge — Kabel- eller ledningsfarge har ingen betydning for verndimensjonering. Farge følger standard, men Iz og Ib styrer valget.
• Kun merke på verktøy — Merke på verktøy er irrelevant for vernvalg. Dimensjonering følger kabeldata og beregnet belastningsstrøm.
• Kun romstørrelse — Romstørrelse påvirker ikke verndimensjonering direkte. Antall og type forbrukere bestemmer Ib, ikke kvadratmeter alene.

Huskeregel
Vern dimensjoneres etter kabel (Iz) og belastning (Ib).

Teorikobling
Overstrømsbeskyttelse (fel-forskrifter/overstrom-beskyttelse)
THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-forskrifter/overstrom-beskyttelse/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Kabel og belastning","why_correct":"Overstrømsvern skal beskytte kabel og utstyr mot overlast og kortslutning, men også tillate normal drift. Derfor dimensjoneres vern etter kabelens strømføringsevne (Iz) og belastningens strøm (Ib). For stort vern gir dårlig beskyttelse; for lite vern gir utilsiktede utløsninger. Koordinering mellom vern, kabel og last er kjernen i NEK 400.","concept":"Dimensjonering av vern innebærer at nominell strøm In velges i forhold til kabel og belastning. Kabelen må tåle strømmen kontinuerlig; vernet skal beskytte kabelen uten å utløse ved normal last. Regelen Iz ≥ In ≥ Ib er grunnleggende. Vernkarakteristikk (B, C) og koordinering med RCD er også viktig.","practical":"Stuekurs med 3G2,5 har Iz ca. 20 A — montøren velger B16 fordi belastningen er under 16 A og vernet beskytter kabelen. Ved komfyrkurs med høyere Ib velges større kabel og tilsvarende vern.","exam_trap":"«Kun farge» eller «romstørrelse» virker absurd, men kandidater kan overse spørsmålet og velge irrelevante alternativer. Husk: vern dimensjoneres alltid etter kabel og belastning — tekniske størrelser, ikke estetikk.","wrong_options":[{"option_text":"Kun farge","reason":"Kabel- eller ledningsfarge har ingen betydning for verndimensjonering. Farge følger standard, men Iz og Ib styrer valget."},{"option_text":"Kun merke på verktøy","reason":"Merke på verktøy er irrelevant for vernvalg. Dimensjonering følger kabeldata og beregnet belastningsstrøm."},{"option_text":"Kun romstørrelse","reason":"Romstørrelse påvirker ikke verndimensjonering direkte. Antall og type forbrukere bestemmer Ib, ikke kvadratmeter alene."}],"rule":"Vern dimensjoneres etter kabel (Iz) og belastning (Ib).","theory":{"lesson_slug":"fel-forskrifter/overstrom-beskyttelse","lesson_title":"Overstrømsbeskyttelse","theory_ref":"THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'overstrom-beskyttelse'
    AND q.stem = 'Vern skal dimensjoneres i forhold til:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/overstrom-beskyttelse/q4: Vern skal dimensjoneres i forhold til:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Differansestrøm (lekkasje)

Hvorfor riktig svar er riktig
RCD (jordfeilvern/HI) overvåker differansestrøm — differansen mellom strøm inn og strøm ut på de strømførende lederne. Ved jordfeil lekker strøm til jord, differansen øker, og vernet utløser. Dette er fundamentalt annerledes enn overstrømsvern som måler total strøm. 30 mA RCD er standard personbeskyttelse i bolig.

Hva konseptet betyr
Differansestrøm (lekkasjestrøm) oppstår når ikke all strøm returnerer via nøytral — noe lekker til jord via feil. RCD summastrømtransformator detekterer denne differansen. Utløsestrøm IΔn (typisk 30 mA) angir følsomhet. RCD beskytter mot jordfeil og elektrisk sjokk, ikke overlast.

Praktisk eksempel fra elektrikerfaget
Ved jordfeil på vaskemaskin øker differansestrømmen — 30 mA RCD utløser på under 40 ms. Montøren feilsøker med isolasjonsmåling og visuell inspeksjon. Testknapp simulerer differansestrøm for å verifisere mekanisme.

Typisk eksamensfelle
«Kun total strøm» forveksles med overstrømsvern. RCD måler differanse, ikke absolutt strømnivå. Temperatur og luftfuktighet er distraktorer uten relevans for RCD-prinsippet.

Hvorfor de andre svarene er feil
• Kun total strøm uten differanse — Total strøm uten differanse er overstrømsvernets domene. RCD reagerer spesifikt på lekkasje/differanse mellom inn- og utgående leder.
• Kun temperatur — Temperatur måles med termometer — RCD har ingen temperatursensor for utløsning.
• Kun luftfuktighet — Luftfuktighet påvirker ikke RCD-måling direkte. Differansestrøm er det avgjørende.

Huskeregel
RCD måler differansestrøm (lekkasje), ikke total strøm.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Differansestrøm (lekkasje)","why_correct":"RCD (jordfeilvern/HI) overvåker differansestrøm — differansen mellom strøm inn og strøm ut på de strømførende lederne. Ved jordfeil lekker strøm til jord, differansen øker, og vernet utløser. Dette er fundamentalt annerledes enn overstrømsvern som måler total strøm. 30 mA RCD er standard personbeskyttelse i bolig.","concept":"Differansestrøm (lekkasjestrøm) oppstår når ikke all strøm returnerer via nøytral — noe lekker til jord via feil. RCD summastrømtransformator detekterer denne differansen. Utløsestrøm IΔn (typisk 30 mA) angir følsomhet. RCD beskytter mot jordfeil og elektrisk sjokk, ikke overlast.","practical":"Ved jordfeil på vaskemaskin øker differansestrømmen — 30 mA RCD utløser på under 40 ms. Montøren feilsøker med isolasjonsmåling og visuell inspeksjon. Testknapp simulerer differansestrøm for å verifisere mekanisme.","exam_trap":"«Kun total strøm» forveksles med overstrømsvern. RCD måler differanse, ikke absolutt strømnivå. Temperatur og luftfuktighet er distraktorer uten relevans for RCD-prinsippet.","wrong_options":[{"option_text":"Kun total strøm uten differanse","reason":"Total strøm uten differanse er overstrømsvernets domene. RCD reagerer spesifikt på lekkasje/differanse mellom inn- og utgående leder."},{"option_text":"Kun temperatur","reason":"Temperatur måles med termometer — RCD har ingen temperatursensor for utløsning."},{"option_text":"Kun luftfuktighet","reason":"Luftfuktighet påvirker ikke RCD-måling direkte. Differansestrøm er det avgjørende."}],"rule":"RCD måler differansestrøm (lekkasje), ikke total strøm.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'jordfeil-rcd'
    AND q.stem = 'RCD/HI måler:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/jordfeil-rcd/q1: RCD/HI måler:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 30 mA

Hvorfor riktig svar er riktig
30 mA er standard utløsestrøm for personbeskyttelse i norske boliganlegg. Ved denne nivået begrenses sjokkvarighet og -styrke slik at personer beskyttes. 300 mA brukes som hoved-RCD for brannbeskyttelse, ikke som enkelt personvern på hver kurs. 30 A og 300 A er helt feil størrelsesorden — de forveksler mA med A.

Hva konseptet betyr
RCD utløsestrøm IΔn angir differansestrøm som utløser vernet. 30 mA er terskel for personbeskyttelse — strøm gjennom kropp til jord over dette utløser raskt. 300 mA er branngrense for hovedvern. Forskjellen mellom mA (milliampere) og A (ampere) er kritisk — faktor 1000.

Praktisk eksempel fra elektrikerfaget
Badkurs og stuekurs i bolig beskyttes med 30 mA RCD. Montøren merker vernet og tester månedlig. Ved valg av RCD sjekker montøren at IΔn er 30 mA for personvern, ikke 300 mA.

Typisk eksamensfelle
300 A og 30 A frister fordi tallet 30 forekommer — men RCD-personvern angis i mA, ikke A. 3000 mA (3 A) er for høyt for personbeskyttelse.

Hvorfor de andre svarene er feil
• 300 A — 300 A er overstrømsvern-nivå, ikke RCD utløsestrøm. 300 A ville aldri utløse ved jordfeil — livsfarlig.
• 30 A — 30 A er nominell strøm for automat, ikke RCD følsomhet. Forveksling av enheter er vanlig eksamensfeil.
• 3000 mA — 3000 mA (3 A) er alt for høyt for personbeskyttelse. 30 mA er standard.

Huskeregel
Personvern RCD = 30 mA. Ikke forveksle mA med A.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"30 mA","why_correct":"30 mA er standard utløsestrøm for personbeskyttelse i norske boliganlegg. Ved denne nivået begrenses sjokkvarighet og -styrke slik at personer beskyttes. 300 mA brukes som hoved-RCD for brannbeskyttelse, ikke som enkelt personvern på hver kurs. 30 A og 300 A er helt feil størrelsesorden — de forveksler mA med A.","concept":"RCD utløsestrøm IΔn angir differansestrøm som utløser vernet. 30 mA er terskel for personbeskyttelse — strøm gjennom kropp til jord over dette utløser raskt. 300 mA er branngrense for hovedvern. Forskjellen mellom mA (milliampere) og A (ampere) er kritisk — faktor 1000.","practical":"Badkurs og stuekurs i bolig beskyttes med 30 mA RCD. Montøren merker vernet og tester månedlig. Ved valg av RCD sjekker montøren at IΔn er 30 mA for personvern, ikke 300 mA.","exam_trap":"300 A og 30 A frister fordi tallet 30 forekommer — men RCD-personvern angis i mA, ikke A. 3000 mA (3 A) er for høyt for personbeskyttelse.","wrong_options":[{"option_text":"300 A","reason":"300 A er overstrømsvern-nivå, ikke RCD utløsestrøm. 300 A ville aldri utløse ved jordfeil — livsfarlig."},{"option_text":"30 A","reason":"30 A er nominell strøm for automat, ikke RCD følsomhet. Forveksling av enheter er vanlig eksamensfeil."},{"option_text":"3000 mA","reason":"3000 mA (3 A) er alt for høyt for personbeskyttelse. 30 mA er standard."}],"rule":"Personvern RCD = 30 mA. Ikke forveksle mA med A.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'jordfeil-rcd'
    AND q.stem = 'Typisk personvern i bolig er RCD med:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/jordfeil-rcd/q2: Typisk personvern i bolig er RCD med:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Lekker til jord via feil

Hvorfor riktig svar er riktig
Jordfeil oppstår når strøm tar en uønsket vei til jord — typisk via skadet isolasjon, vann eller berøring av spenningssatte deler. Planlagt strøm i nøytral er normal drift, ikke jordfeil. RCD og PE-systemet er dimensjonert for å oppdage og begrense slike lekkasjer.

Hva konseptet betyr
Jordfeil er uønsket strømvei fra aktiv leder til jord. Årsaker: isolasjonssvikt, fukt, mekanisk skade. Feilstrøm returnerer via jord og PE til transformator. RCD detekterer differanse; TN-system krever rask utkobling. Null strøm og DC er irrelevante for definisjonen av jordfeil.

Praktisk eksempel fra elektrikerfaget
Eldre vaskemaskin med slitt kabel kan lekke strøm til jord via fuktig gulv — 30 mA RCD utløser. Montøren måler isolasjon og reparerer feilen før gjeninnkobling.

Typisk eksamensfelle
«Kun går i nøytral planlagt» beskriver normal drift — ikke feil. «Alltid null» og «kun DC» er distraktorer som ignorerer definisjonen av jordfeil som lekkasje til jord.

Hvorfor de andre svarene er feil
• Kun går i nøytral planlagt — Planlagt strøm i nøytral er normal returvei — ikke jordfeil. Jordfeil er uønsket lekkasje utenom planlagt bane.
• Alltid er null — Strøm er sjelden null i drift. Jordfeil handler om feilvei, ikke fravær av strøm.
• Kun er DC — Jordfeil kan oppstå i både AC og DC-anlegg. Spørsmålet begrenser seg ikke til likestrøm.

Huskeregel
Jordfeil = strøm lekker til jord via feil.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Lekker til jord via feil","why_correct":"Jordfeil oppstår når strøm tar en uønsket vei til jord — typisk via skadet isolasjon, vann eller berøring av spenningssatte deler. Planlagt strøm i nøytral er normal drift, ikke jordfeil. RCD og PE-systemet er dimensjonert for å oppdage og begrense slike lekkasjer.","concept":"Jordfeil er uønsket strømvei fra aktiv leder til jord. Årsaker: isolasjonssvikt, fukt, mekanisk skade. Feilstrøm returnerer via jord og PE til transformator. RCD detekterer differanse; TN-system krever rask utkobling. Null strøm og DC er irrelevante for definisjonen av jordfeil.","practical":"Eldre vaskemaskin med slitt kabel kan lekke strøm til jord via fuktig gulv — 30 mA RCD utløser. Montøren måler isolasjon og reparerer feilen før gjeninnkobling.","exam_trap":"«Kun går i nøytral planlagt» beskriver normal drift — ikke feil. «Alltid null» og «kun DC» er distraktorer som ignorerer definisjonen av jordfeil som lekkasje til jord.","wrong_options":[{"option_text":"Kun går i nøytral planlagt","reason":"Planlagt strøm i nøytral er normal returvei — ikke jordfeil. Jordfeil er uønsket lekkasje utenom planlagt bane."},{"option_text":"Alltid er null","reason":"Strøm er sjelden null i drift. Jordfeil handler om feilvei, ikke fravær av strøm."},{"option_text":"Kun er DC","reason":"Jordfeil kan oppstå i både AC og DC-anlegg. Spørsmålet begrenser seg ikke til likestrøm."}],"rule":"Jordfeil = strøm lekker til jord via feil.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'jordfeil-rcd'
    AND q.stem = 'Jordfeil oppstår når strøm:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/jordfeil-rcd/q3: Jordfeil oppstår når strøm:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Regelmessig (typisk månedlig av bruker)

Hvorfor riktig svar er riktig
RCD testknapp simulerer differansestrøm og verifiserer at utløsemekanismen fungerer. NEK 400 og bruksanvisninger anbefaler regelmessig test — typisk månedlig av bruker. Testen sjekker ikke full funksjonstest alene, men er viktig for å oppdage låst eller defekt vern.

Hva konseptet betyr
RCD testknapp skaper kunstig differansestrøm internt i vernet. Utløsning bekrefter at mekanisme og elektronikk responderer. Full verifikasjon krever også måling, men brukertest er enkel og viktig. «Aldri» og «kun ved defekt» er feil — vernet kan være defekt uten at man vet det uten test.

Praktisk eksempel fra elektrikerfaget
Huseier trykker testknapp på RCD i tavle månedlig — vernet skal utløse og kunne reaktiveres. Montøren informerer kunde om rutine ved overtakelse. Ved uteblitt utløsning byttes vernet.

Typisk eksamensfelle
«Kun ved installasjon» eller «aldri» undervurderer vedlikehold. RCD kan feile over tid — regelmessig test er enkel sikkerhetstiltak.

Hvorfor de andre svarene er feil
• Aldri — Aldri teste er direkte imot anbefaling. RCD kan låse seg eller miste funksjon uten synlig skade.
• Kun ved installasjon uten videre — Test kun ved installasjon er utilstrekkelig. Løpende bruk krever periodisk verifikasjon av mekanisme.
• Kun når vernet er defekt — Vente til defekt er for sent — test skal oppdage problemer før jordfeil oppstår.

Huskeregel
RCD testknapp — regelmessig, typisk månedlig.

Teorikobling
Jordfeil og RCD (fel-forskrifter/jordfeil-rcd)
THEORY_EXPANDED_PHASE1.md § jordfeil-rcd',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/jordfeil-rcd/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Regelmessig (typisk månedlig av bruker)","why_correct":"RCD testknapp simulerer differansestrøm og verifiserer at utløsemekanismen fungerer. NEK 400 og bruksanvisninger anbefaler regelmessig test — typisk månedlig av bruker. Testen sjekker ikke full funksjonstest alene, men er viktig for å oppdage låst eller defekt vern.","concept":"RCD testknapp skaper kunstig differansestrøm internt i vernet. Utløsning bekrefter at mekanisme og elektronikk responderer. Full verifikasjon krever også måling, men brukertest er enkel og viktig. «Aldri» og «kun ved defekt» er feil — vernet kan være defekt uten at man vet det uten test.","practical":"Huseier trykker testknapp på RCD i tavle månedlig — vernet skal utløse og kunne reaktiveres. Montøren informerer kunde om rutine ved overtakelse. Ved uteblitt utløsning byttes vernet.","exam_trap":"«Kun ved installasjon» eller «aldri» undervurderer vedlikehold. RCD kan feile over tid — regelmessig test er enkel sikkerhetstiltak.","wrong_options":[{"option_text":"Aldri","reason":"Aldri teste er direkte imot anbefaling. RCD kan låse seg eller miste funksjon uten synlig skade."},{"option_text":"Kun ved installasjon uten videre","reason":"Test kun ved installasjon er utilstrekkelig. Løpende bruk krever periodisk verifikasjon av mekanisme."},{"option_text":"Kun når vernet er defekt","reason":"Vente til defekt er for sent — test skal oppdage problemer før jordfeil oppstår."}],"rule":"RCD testknapp — regelmessig, typisk månedlig.","theory":{"lesson_slug":"fel-forskrifter/jordfeil-rcd","lesson_title":"Jordfeil og RCD","theory_ref":"THEORY_EXPANDED_PHASE1.md § jordfeil-rcd","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'jordfeil-rcd'
    AND q.stem = 'RCD testknapp skal brukes:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/jordfeil-rcd/q4: RCD testknapp skal brukes:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Faste partikler og vann

Hvorfor riktig svar er riktig
IP-kode (Ingress Protection) angir beskyttelsesgrad mot faste partikler (første siffer) og vann (andre siffer). IP44 i våtrom betyr blant annet beskyttelse mot sprut. IP er ikke pris, spenning eller strøm — det beskriver kapslingens tetthet.

Hva konseptet betyr
IP-grad følger IEC 60529. Første siffer: støv/partikler (0–6). Andre siffer: vann (0–9). IP20 er standard innendørs tørt; IP44 tåler sprut; IPX7 tåler nedsenking. Valg av IP avhenger av rom, sone og miljø.

Praktisk eksempel fra elektrikerfaget
Downlight i bad sone 1 krever minimum IP44. Utendørs stikk i veggboks trenger høyere IP enn innendørs. Montøren sjekker merking på armatur og boks mot NEK 400 sonetabell.

Typisk eksamensfelle
Pris, spenning og strøm er distraktorer. IP handler utelukkende om fysisk beskyttelse mot partikler og vann i kapsling.

Hvorfor de andre svarene er feil
• Kun pris — IP har ingenting med pris å gjøre. Det er en teknisk kode for kapslingsbeskyttelse.
• Kun spenning — Spenning er elektrisk størrelse — IP beskriver fysisk inntrengning av partikler og vann.
• Kun strøm — Strøm måles i ampere — IP angir ikke strømnivå, men kapslingstetthet.

Huskeregel
IP = beskyttelse mot partikler (1. siffer) og vann (2. siffer).

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Faste partikler og vann","why_correct":"IP-kode (Ingress Protection) angir beskyttelsesgrad mot faste partikler (første siffer) og vann (andre siffer). IP44 i våtrom betyr blant annet beskyttelse mot sprut. IP er ikke pris, spenning eller strøm — det beskriver kapslingens tetthet.","concept":"IP-grad følger IEC 60529. Første siffer: støv/partikler (0–6). Andre siffer: vann (0–9). IP20 er standard innendørs tørt; IP44 tåler sprut; IPX7 tåler nedsenking. Valg av IP avhenger av rom, sone og miljø.","practical":"Downlight i bad sone 1 krever minimum IP44. Utendørs stikk i veggboks trenger høyere IP enn innendørs. Montøren sjekker merking på armatur og boks mot NEK 400 sonetabell.","exam_trap":"Pris, spenning og strøm er distraktorer. IP handler utelukkende om fysisk beskyttelse mot partikler og vann i kapsling.","wrong_options":[{"option_text":"Kun pris","reason":"IP har ingenting med pris å gjøre. Det er en teknisk kode for kapslingsbeskyttelse."},{"option_text":"Kun spenning","reason":"Spenning er elektrisk størrelse — IP beskriver fysisk inntrengning av partikler og vann."},{"option_text":"Kun strøm","reason":"Strøm måles i ampere — IP angir ikke strømnivå, men kapslingstetthet."}],"rule":"IP = beskyttelse mot partikler (1. siffer) og vann (2. siffer).","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'rom-soner-ip'
    AND q.stem = 'IP-grad angir beskyttelse mot:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/rom-soner-ip/q1: IP-grad angir beskyttelse mot:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 230 V er forbudt — kun SELV ≤ 12 V AC

Hvorfor riktig svar er riktig
Våtrom sone 0 er inne i dusj-/badekar — direkte vannkontakt. Her er 230 V forbudt. Kun SELV med maks 12 V AC er tillatt. Dette er strengeste sone i NEK 400 for våtrom. 230 V er tillatt i sone 2 og utenfor, med riktig IP og vern.

Hva konseptet betyr
Våtrom deles i soner 0, 1, 2 og utenfor. Sone 0: inne i kar/dusj. Sone 1: over kar. Sone 2: 60 cm ut. Kravene strammes innover — sone 0 krever SELV ≤ 12 V AC. 230 V stikk og belysning er forbudt i sone 0 og 1.

Praktisk eksempel fra elektrikerfaget
Dusjhode og armatur i sone 0 drives via SELV-transformator 12 V. Montøren installerer aldri 230 V stikk i dusjsonen. Ved renovering sjekkes soner mot plantegning.

Typisk eksamensfelle
«Alle stikk uten krav» og «ingen regler» er farlig feil. Sone 0 har de strengeste kravene — ikke de svakeste.

Hvorfor de andre svarene er feil
• Alle stikk uten krav — Stikk i sone 0 er forbudt — ikke «uten krav». 230 V er direkte forbudt i sone 0.
• Ingen regler — Det finnes detaljerte regler for våtrom. NEK 400 kapittel om våtrom er omfattende.
• Kun høyspenning — Høyspenning er irrelevant og forbudt. Sone 0 krever SELV, ikke høyere spenning.

Huskeregel
Sone 0 = SELV ≤ 12 V AC. 230 V forbudt.

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"230 V er forbudt — kun SELV ≤ 12 V AC","why_correct":"Våtrom sone 0 er inne i dusj-/badekar — direkte vannkontakt. Her er 230 V forbudt. Kun SELV med maks 12 V AC er tillatt. Dette er strengeste sone i NEK 400 for våtrom. 230 V er tillatt i sone 2 og utenfor, med riktig IP og vern.","concept":"Våtrom deles i soner 0, 1, 2 og utenfor. Sone 0: inne i kar/dusj. Sone 1: over kar. Sone 2: 60 cm ut. Kravene strammes innover — sone 0 krever SELV ≤ 12 V AC. 230 V stikk og belysning er forbudt i sone 0 og 1.","practical":"Dusjhode og armatur i sone 0 drives via SELV-transformator 12 V. Montøren installerer aldri 230 V stikk i dusjsonen. Ved renovering sjekkes soner mot plantegning.","exam_trap":"«Alle stikk uten krav» og «ingen regler» er farlig feil. Sone 0 har de strengeste kravene — ikke de svakeste.","wrong_options":[{"option_text":"Alle stikk uten krav","reason":"Stikk i sone 0 er forbudt — ikke «uten krav». 230 V er direkte forbudt i sone 0."},{"option_text":"Ingen regler","reason":"Det finnes detaljerte regler for våtrom. NEK 400 kapittel om våtrom er omfattende."},{"option_text":"Kun høyspenning","reason":"Høyspenning er irrelevant og forbudt. Sone 0 krever SELV, ikke høyere spenning."}],"rule":"Sone 0 = SELV ≤ 12 V AC. 230 V forbudt.","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'rom-soner-ip'
    AND q.stem = 'I våtrom sone 0 gjelder:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/rom-soner-ip/q2: I våtrom sone 0 gjelder:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Sprut fra alle retninger

Hvorfor riktig svar er riktig
IP44: første siffer 4 = beskyttelse mot objekter større enn 1 mm og begrenset støv. Andre siffer 4 = beskyttelse mot sprut fra alle retninger. Dette er vanlig krav i våtrom sone 1 og 2. IPX7 er nedsenking; IP uten vannsiffer har ingen vannbeskyttelse. ATEX gjelder eksplosive atmosfærer — annet fagområde.

Hva konseptet betyr
IP-kodens andre siffer angir vannbeskyttelse. 4 = sprut fra alle retninger. 5 = vannstråle. 7 = nedsenking. Første siffer 4 betyr også beskyttelse mot små objekter. Kombinasjonen IP44 er standard for fuktige rom.

Praktisk eksempel fra elektrikerfaget
Taklampe over dusj sone 1 merkes IP44 minimum. Montøren velger armatur med riktig IP mot fukt og sprut. IP20 lampe er ulovlig i våtsone.

Typisk eksamensfelle
IPX7 (nedsenking) og ATEX forveksles med IP44. Les begge sifrene — 44 betyr sprut, ikke nedsenking eller eksplosjon.

Hvorfor de andre svarene er feil
• Nedsenking i vann (IPX7) — IPX7 beskriver nedsenking i vann — langt strengere enn IP44 sprutbeskyttelse.
• Kun støv uten vannbeskyttelse — Kun støv uten vann ville vært IP4X — IP44 har eksplisitt vannsiffer 4 (sprut).
• Eksplosive atmosfærer (ATEX) — ATEX gjelder eksplosive atmosfærer — ikke standard IP-klassifisering for våtrom.

Huskeregel
IP44 = sprut fra alle retninger (siffer 4 vann).

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Sprut fra alle retninger","why_correct":"IP44: første siffer 4 = beskyttelse mot objekter større enn 1 mm og begrenset støv. Andre siffer 4 = beskyttelse mot sprut fra alle retninger. Dette er vanlig krav i våtrom sone 1 og 2. IPX7 er nedsenking; IP uten vannsiffer har ingen vannbeskyttelse. ATEX gjelder eksplosive atmosfærer — annet fagområde.","concept":"IP-kodens andre siffer angir vannbeskyttelse. 4 = sprut fra alle retninger. 5 = vannstråle. 7 = nedsenking. Første siffer 4 betyr også beskyttelse mot små objekter. Kombinasjonen IP44 er standard for fuktige rom.","practical":"Taklampe over dusj sone 1 merkes IP44 minimum. Montøren velger armatur med riktig IP mot fukt og sprut. IP20 lampe er ulovlig i våtsone.","exam_trap":"IPX7 (nedsenking) og ATEX forveksles med IP44. Les begge sifrene — 44 betyr sprut, ikke nedsenking eller eksplosjon.","wrong_options":[{"option_text":"Nedsenking i vann (IPX7)","reason":"IPX7 beskriver nedsenking i vann — langt strengere enn IP44 sprutbeskyttelse."},{"option_text":"Kun støv uten vannbeskyttelse","reason":"Kun støv uten vann ville vært IP4X — IP44 har eksplisitt vannsiffer 4 (sprut)."},{"option_text":"Eksplosive atmosfærer (ATEX)","reason":"ATEX gjelder eksplosive atmosfærer — ikke standard IP-klassifisering for våtrom."}],"rule":"IP44 = sprut fra alle retninger (siffer 4 vann).","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'rom-soner-ip'
    AND q.stem = 'IP44 betyr blant annet beskyttelse mot:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/rom-soner-ip/q3: IP44 betyr blant annet beskyttelse mot:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Høyere IP-grad enn innendørs tørt rom

Hvorfor riktig svar er riktig
Utendørs utstyr utsettes for regn, snø, støv og temperatursvingninger. Høyere IP-grad enn innendørs tørt rom (typisk IP20) er nødvendig for å beskytte mot fukt og partikler. IP00 eller ingen kapsling er uakseptabelt utendørs.

Hva konseptet betyr
Miljøet bestemmer minimum IP. Innendørs tørt: IP20 ofte tilstrekkelig. Utendørs vegg, fasade, hage: typisk IP44 eller høyere. Nedgravd eller marint miljø krever enda høyere grad. Lavere IP utendørs øker risiko for fuktinntrengning og kortslutning.

Praktisk eksempel fra elektrikerfaget
Utendørs stikkontakt i veggboks merkes IP44 minimum. Havelampe på fasade velges med IP65 for regn og støv. Montøren sammenligner alltid utendørs krav med innendørs IP20.

Typisk eksamensfelle
«Lavere IP» eller «IP00» virker illogisk, men kandidater kan undervurdere utendørs krav. Utendørs = alltid høyere IP enn tørt innendørs.

Hvorfor de andre svarene er feil
• Lavere IP enn innendørs — Lavere IP utendørs gir fuktinntrengning og feil. Utendørs krever høyere, ikke lavere beskyttelse.
• IP00 — IP00 gir ingen beskyttelse — helt uegnet utendørs.
• Ingen kapsling — Ingen kapsling er livsfarlig utendørs — fukt og berøring krever kapslet utstyr.

Huskeregel
Utendørs = høyere IP enn innendørs tørt rom.

Teorikobling
Rom, soner og IP-grad (fel-forskrifter/rom-soner-ip)
THEORY_EXPANDED_PHASE1.md § rom-soner-ip',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"fel-forskrifter/rom-soner-ip/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Høyere IP-grad enn innendørs tørt rom","why_correct":"Utendørs utstyr utsettes for regn, snø, støv og temperatursvingninger. Høyere IP-grad enn innendørs tørt rom (typisk IP20) er nødvendig for å beskytte mot fukt og partikler. IP00 eller ingen kapsling er uakseptabelt utendørs.","concept":"Miljøet bestemmer minimum IP. Innendørs tørt: IP20 ofte tilstrekkelig. Utendørs vegg, fasade, hage: typisk IP44 eller høyere. Nedgravd eller marint miljø krever enda høyere grad. Lavere IP utendørs øker risiko for fuktinntrengning og kortslutning.","practical":"Utendørs stikkontakt i veggboks merkes IP44 minimum. Havelampe på fasade velges med IP65 for regn og støv. Montøren sammenligner alltid utendørs krav med innendørs IP20.","exam_trap":"«Lavere IP» eller «IP00» virker illogisk, men kandidater kan undervurdere utendørs krav. Utendørs = alltid høyere IP enn tørt innendørs.","wrong_options":[{"option_text":"Lavere IP enn innendørs","reason":"Lavere IP utendørs gir fuktinntrengning og feil. Utendørs krever høyere, ikke lavere beskyttelse."},{"option_text":"IP00","reason":"IP00 gir ingen beskyttelse — helt uegnet utendørs."},{"option_text":"Ingen kapsling","reason":"Ingen kapsling er livsfarlig utendørs — fukt og berøring krever kapslet utstyr."}],"rule":"Utendørs = høyere IP enn innendørs tørt rom.","theory":{"lesson_slug":"fel-forskrifter/rom-soner-ip","lesson_title":"Rom, soner og IP-grad","theory_ref":"THEORY_EXPANDED_PHASE1.md § rom-soner-ip","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'fel-forskrifter'
    AND l.slug = 'rom-soner-ip'
    AND q.stem = 'Utendørs utstyr bør typisk ha:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for fel-forskrifter/rom-soner-ip/q4: Utendørs utstyr bør typisk ha:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Isolasjonstester (megger)

Hvorfor riktig svar er riktig
Isolasjonsmotstand måles med isolasjonstester (megger) som påfører høy DC testspenning (typisk 500 V) på avspent kurs. Dette avslører svak isolasjon som vanlig ohmmeter på live kurs ikke kan måle sikkert. Megger er standard verktøy ved verifikasjon og feilsøking.

Hva konseptet betyr
Isolasjonstester genererer høy testspenning for å måle motstand mellom ledere og jord, eller mellom ledere. Resultat uttrykkes i MΩ. Måling krever avspent anlegg uten tilkoblet elektronikk. Multimeter i ohms-modus på live kurs er farlig og gir upålitelige resultater.

Praktisk eksempel fra elektrikerfaget
Ved overtakelse av nytt anlegg måler montøren isolasjon mellom L og PE — krav typisk minimum 1 MΩ. Megger 500 V brukes på avspent kurs. Resultat dokumenteres i protokoll.

Typisk eksamensfelle
Ohmmeter på live kurs er farlig og feil. Termometer og barometer er distraktorer — isolasjon måles med megger på avspent kurs.

Hvorfor de andre svarene er feil
• Kun ohmmeter på live kurs — Ohmmeter på live kurs kan kortslutte og skade meter og person. Isolasjonsmåling krever megger på avspent anlegg.
• Kun termometer — Termometer måler temperatur — ikke isolasjonsmotstand.
• Kun barometer — Barometer måler lufttrykk — irrelevant for elektrisk isolasjon.

Huskeregel
Isolasjon = megger på avspent kurs. Aldri ohms-modus live.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Isolasjonstester (megger)","why_correct":"Isolasjonsmotstand måles med isolasjonstester (megger) som påfører høy DC testspenning (typisk 500 V) på avspent kurs. Dette avslører svak isolasjon som vanlig ohmmeter på live kurs ikke kan måle sikkert. Megger er standard verktøy ved verifikasjon og feilsøking.","concept":"Isolasjonstester genererer høy testspenning for å måle motstand mellom ledere og jord, eller mellom ledere. Resultat uttrykkes i MΩ. Måling krever avspent anlegg uten tilkoblet elektronikk. Multimeter i ohms-modus på live kurs er farlig og gir upålitelige resultater.","practical":"Ved overtakelse av nytt anlegg måler montøren isolasjon mellom L og PE — krav typisk minimum 1 MΩ. Megger 500 V brukes på avspent kurs. Resultat dokumenteres i protokoll.","exam_trap":"Ohmmeter på live kurs er farlig og feil. Termometer og barometer er distraktorer — isolasjon måles med megger på avspent kurs.","wrong_options":[{"option_text":"Kun ohmmeter på live kurs","reason":"Ohmmeter på live kurs kan kortslutte og skade meter og person. Isolasjonsmåling krever megger på avspent anlegg."},{"option_text":"Kun termometer","reason":"Termometer måler temperatur — ikke isolasjonsmotstand."},{"option_text":"Kun barometer","reason":"Barometer måler lufttrykk — irrelevant for elektrisk isolasjon."}],"rule":"Isolasjon = megger på avspent kurs. Aldri ohms-modus live.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'maleinstrumenter'
    AND q.stem = 'For isolasjonsmåling brukes typisk:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/maleinstrumenter/q1: For isolasjonsmåling brukes typisk:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Spenning, strøm og motstand

Hvorfor riktig svar er riktig
Multimeter er allround-instrument for spenning (V), strøm (A) og motstand (Ω). Riktig modus og område velges for hver måling. Det er ikke riktig verktøy for jordingsmotstand (krever spesialinstrument) eller fukt/trykk.

Hva konseptet betyr
Multimeter måler flere elektriske størrelser ved valg av funksjon. Spenning parallelt, strøm serielt eller med tang. Motstand med ohms-modus kun på avspent kurs. CAT-kategori angir sikker bruk ved spenning. Jordingsmotstand krever jordingsmåler eller loop impedance-tester.

Praktisk eksempel fra elektrikerfaget
Montøren måler 230 V AC på stikkontakt i V-modus, strøm på kompressor med tang i A-modus, og kontrollerer kontinuitet på PE i Ω-modus på avspent kurs.

Typisk eksamensfelle
Multimeter brukes til jordingsmotstand uten riktig instrument — det krever spesialmåler. Fukt og trykk er distraktorer.

Hvorfor de andre svarene er feil
• Kun jordingsmotstand uten riktig instrument — Jordingsmotstand måles med dedikert jordingsmåler eller loop-tester — ikke standard multimeter alene.
• Kun fukt — Fukt måles med fuktmåler — ikke multimeter.
• Kun trykk — Trykk måles med manometer — irrelevant for multimeter.

Huskeregel
Multimeter = U, I, R. Velg riktig modus og område.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Spenning, strøm og motstand","why_correct":"Multimeter er allround-instrument for spenning (V), strøm (A) og motstand (Ω). Riktig modus og område velges for hver måling. Det er ikke riktig verktøy for jordingsmotstand (krever spesialinstrument) eller fukt/trykk.","concept":"Multimeter måler flere elektriske størrelser ved valg av funksjon. Spenning parallelt, strøm serielt eller med tang. Motstand med ohms-modus kun på avspent kurs. CAT-kategori angir sikker bruk ved spenning. Jordingsmotstand krever jordingsmåler eller loop impedance-tester.","practical":"Montøren måler 230 V AC på stikkontakt i V-modus, strøm på kompressor med tang i A-modus, og kontrollerer kontinuitet på PE i Ω-modus på avspent kurs.","exam_trap":"Multimeter brukes til jordingsmotstand uten riktig instrument — det krever spesialmåler. Fukt og trykk er distraktorer.","wrong_options":[{"option_text":"Kun jordingsmotstand uten riktig instrument","reason":"Jordingsmotstand måles med dedikert jordingsmåler eller loop-tester — ikke standard multimeter alene."},{"option_text":"Kun fukt","reason":"Fukt måles med fuktmåler — ikke multimeter."},{"option_text":"Kun trykk","reason":"Trykk måles med manometer — irrelevant for multimeter."}],"rule":"Multimeter = U, I, R. Velg riktig modus og område.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'maleinstrumenter'
    AND q.stem = 'Multimeter brukes blant annet til:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/maleinstrumenter/q2: Multimeter brukes blant annet til:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Verifisere spenningsløs tilstand

Hvorfor riktig svar er riktig
Spenningsprøver er dedikert to-polet instrument for å verifisere spenningsløs tilstand før berøring. Den er mer pålitelig enn multimeter for sikkerhetskontroll ved arbeid på anlegg. FSE krever verifikasjon av spenningsløs tilstand.

Hva konseptet betyr
Spenningsprøver bekrefter fravær av farlig spenning på alle poler. To-polet design tvinger måling mellom alle kombinasjoner. Brukes etter avspenning og før jording/berøring. Er ikke isolasjonsmåler, kabelskjøt eller maleutstyr.

Praktisk eksempel fra elektrikerfaget
Før arbeid på belysningskurs kobler montøren fra vern, tester spenningsprøver mellom L-N, L-PE og N-PE — alle skal vise spenningsløst. Først da jordes og arbeides.

Typisk eksamensfelle
Isolasjonsmåling og kabelskjøt forveksles med spenningsprøver. Spenningsprøver = verifisere spenningsløst, ikke måle isolasjon.

Hvorfor de andre svarene er feil
• Måle isolasjon — Isolasjonsmåling bruker megger — spenningsprøver verifiserer spenningsløs tilstand.
• Skjøte kabel — Kabelskjøt er installasjonsarbeid — ikke funksjonen til spenningsprøver.
• Male tavle — Maling av tavle er irrelevant for spenningsprøver.

Huskeregel
Spenningsprøver = verifisere spenningsløst før berøring.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Verifisere spenningsløs tilstand","why_correct":"Spenningsprøver er dedikert to-polet instrument for å verifisere spenningsløs tilstand før berøring. Den er mer pålitelig enn multimeter for sikkerhetskontroll ved arbeid på anlegg. FSE krever verifikasjon av spenningsløs tilstand.","concept":"Spenningsprøver bekrefter fravær av farlig spenning på alle poler. To-polet design tvinger måling mellom alle kombinasjoner. Brukes etter avspenning og før jording/berøring. Er ikke isolasjonsmåler, kabelskjøt eller maleutstyr.","practical":"Før arbeid på belysningskurs kobler montøren fra vern, tester spenningsprøver mellom L-N, L-PE og N-PE — alle skal vise spenningsløst. Først da jordes og arbeides.","exam_trap":"Isolasjonsmåling og kabelskjøt forveksles med spenningsprøver. Spenningsprøver = verifisere spenningsløst, ikke måle isolasjon.","wrong_options":[{"option_text":"Måle isolasjon","reason":"Isolasjonsmåling bruker megger — spenningsprøver verifiserer spenningsløs tilstand."},{"option_text":"Skjøte kabel","reason":"Kabelskjøt er installasjonsarbeid — ikke funksjonen til spenningsprøver."},{"option_text":"Male tavle","reason":"Maling av tavle er irrelevant for spenningsprøver."}],"rule":"Spenningsprøver = verifisere spenningsløst før berøring.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'maleinstrumenter'
    AND q.stem = 'Spenningsprøver brukes til:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/maleinstrumenter/q3: Spenningsprøver brukes til:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Være egnet for målepunkt (CAT) og kalibrert/kontrollert

Hvorfor riktig svar er riktig
Måleinstrumenter skal være egnet for målepunktet (CAT II/III/IV) og kalibrert eller kontrollert. CAT angir transientbeskyttelse ved spenning. Kalibrering sikrer pålitelige avlesninger. Ohms-modus på live kurs er farlig. Deling uten merking bryter sporbarhet.

Hva konseptet betyr
CAT-kategori (IEC 61010) angir hvor instrumentet trygt kan brukes — CAT II for stikkontakt, CAT III for tavle, CAT IV for inntak. Kalibrering/kontroll dokumenterer nøyaktighet. Feil CAT eller utløpt kalibrering gir usikre målinger og personrisiko.

Praktisk eksempel fra elektrikerfaget
Montøren bruker CAT III multimeter i tavle og sjekker kalibreringsmerke. Ved måling på inntak velges CAT IV. Instrument uten gyldig kontroll tas ut av bruk.

Typisk eksamensfelle
«Aldri kontrolleres» og «ohms-modus live» er direkte farlige. CAT og kalibrering er obligatoriske krav, ikke valgfritt.

Hvorfor de andre svarene er feil
• Aldri kontrolleres — Instrumenter skal kontrolleres/kalibreres regelmessig — ikke brukes uten verifikasjon.
• Deles uten merking — Deling uten merking bryter sporbarhet og kan gi feil målinger.
• Brukes i ohms-modus på live kurs — Ohms-modus på live kurs er farlig — kan kortslutte og skade.

Huskeregel
Måleinstrument: riktig CAT + kalibrert/kontrollert.

Teorikobling
Måleinstrumenter og valg (maleteknikk/maleinstrumenter)
THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/maleinstrumenter/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Være egnet for målepunkt (CAT) og kalibrert/kontrollert","why_correct":"Måleinstrumenter skal være egnet for målepunktet (CAT II/III/IV) og kalibrert eller kontrollert. CAT angir transientbeskyttelse ved spenning. Kalibrering sikrer pålitelige avlesninger. Ohms-modus på live kurs er farlig. Deling uten merking bryter sporbarhet.","concept":"CAT-kategori (IEC 61010) angir hvor instrumentet trygt kan brukes — CAT II for stikkontakt, CAT III for tavle, CAT IV for inntak. Kalibrering/kontroll dokumenterer nøyaktighet. Feil CAT eller utløpt kalibrering gir usikre målinger og personrisiko.","practical":"Montøren bruker CAT III multimeter i tavle og sjekker kalibreringsmerke. Ved måling på inntak velges CAT IV. Instrument uten gyldig kontroll tas ut av bruk.","exam_trap":"«Aldri kontrolleres» og «ohms-modus live» er direkte farlige. CAT og kalibrering er obligatoriske krav, ikke valgfritt.","wrong_options":[{"option_text":"Aldri kontrolleres","reason":"Instrumenter skal kontrolleres/kalibreres regelmessig — ikke brukes uten verifikasjon."},{"option_text":"Deles uten merking","reason":"Deling uten merking bryter sporbarhet og kan gi feil målinger."},{"option_text":"Brukes i ohms-modus på live kurs","reason":"Ohms-modus på live kurs er farlig — kan kortslutte og skade."}],"rule":"Måleinstrument: riktig CAT + kalibrert/kontrollert.","theory":{"lesson_slug":"maleteknikk/maleinstrumenter","lesson_title":"Måleinstrumenter og valg","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'maleinstrumenter'
    AND q.stem = 'Måleinstrumenter skal:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/maleinstrumenter/q4: Måleinstrumenter skal:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Parallelt med kretsen

Hvorfor riktig svar er riktig
Spenning måles parallelt med kretsen — probene kobles mellom de to punktene der spenningen skal måles (f.eks. L og N). Strøm måles serielt eller med tang. Parallellkobling påvirker ikke kretsstrøm. Seriekobling for spenning ville forstyrre kretsen.

Hva konseptet betyr
Spenningsmåling krever høy impedans i meteret — kobles parallelt for å lese potensialforskjell uten å belaste kretsen. Strømmåling krever lav impedans — serielt eller tang rundt én leder. Forveksling av koblingsmetode gir feil avlesning eller farlige tilstander.

Praktisk eksempel fra elektrikerfaget
Montøren setter multimeter-prober på L og N i stikkontakt — parallelt, avleser 230 V. Strøm på samme kurs måles med tang rundt L-leder alene.

Typisk eksamensfelle
Seriell kobling for spenning er klassisk feil. Megger på live og hammer er absurde distraktorer.

Hvorfor de andre svarene er feil
• Serielt i kretsen — Seriell kobling brukes for strømmåling, ikke spenning. Spenning måles parallelt.
• Kun med megger på live — Megger på live er farlig — isolasjonsmåling krever avspent kurs.
• Kun med hammer — Hammer er ikke måleinstrument.

Huskeregel
Spenning = parallelt. Strøm = serielt/tang.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Parallelt med kretsen","why_correct":"Spenning måles parallelt med kretsen — probene kobles mellom de to punktene der spenningen skal måles (f.eks. L og N). Strøm måles serielt eller med tang. Parallellkobling påvirker ikke kretsstrøm. Seriekobling for spenning ville forstyrre kretsen.","concept":"Spenningsmåling krever høy impedans i meteret — kobles parallelt for å lese potensialforskjell uten å belaste kretsen. Strømmåling krever lav impedans — serielt eller tang rundt én leder. Forveksling av koblingsmetode gir feil avlesning eller farlige tilstander.","practical":"Montøren setter multimeter-prober på L og N i stikkontakt — parallelt, avleser 230 V. Strøm på samme kurs måles med tang rundt L-leder alene.","exam_trap":"Seriell kobling for spenning er klassisk feil. Megger på live og hammer er absurde distraktorer.","wrong_options":[{"option_text":"Serielt i kretsen","reason":"Seriell kobling brukes for strømmåling, ikke spenning. Spenning måles parallelt."},{"option_text":"Kun med megger på live","reason":"Megger på live er farlig — isolasjonsmåling krever avspent kurs."},{"option_text":"Kun med hammer","reason":"Hammer er ikke måleinstrument."}],"rule":"Spenning = parallelt. Strøm = serielt/tang.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'male-spenning-strom'
    AND q.stem = 'Spenning måles:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/male-spenning-strom/q1: Spenning måles:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Én leder om gangen

Hvorfor riktig svar er riktig
Strømtang måler magnetfelt rundt én leder. Klemmer man hele kabelen med L og N, oppheves feltene og avlesningen blir feil (ca. null). Én leder om gangen gir korrekt strømverdi.

Hva konseptet betyr
Strømtang (clamp meter) utnytter induksjon fra magnetfelt rundt strømførende leder. Symmetrisk kabel med L og N gir motsatte felt som kansellerer. Kun én leder skal omsluttes. PE alene gir ikke arbeidsstrøm i normal drift.

Praktisk eksempel fra elektrikerfaget
Montøren klemmer tangen kun rundt faseleder på kompressorkabel — avleser 8,5 A. Hele kabelen gir ~0 A. Ved feilsøking isoleres én leder for korrekt måling.

Typisk eksamensfelle
Hele kabelen med begge ledere er vanlig feltfeil. PE og jordspyd uten leder gir ikke arbeidsstrøm.

Hvorfor de andre svarene er feil
• Hele kabelen med begge ledere — Hele kabelen med L og N kansellerer felt — feil avlesning.
• Kun PE — PE bærer feilstrøm, ikke normal arbeidsstrøm — feil valg for tangmåling av last.
• Kun jordspyd uten leder — Jordspyd uten leder gir ingen strømmåling med tang.

Huskeregel
Strømtang = én leder om gangen.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Én leder om gangen","why_correct":"Strømtang måler magnetfelt rundt én leder. Klemmer man hele kabelen med L og N, oppheves feltene og avlesningen blir feil (ca. null). Én leder om gangen gir korrekt strømverdi.","concept":"Strømtang (clamp meter) utnytter induksjon fra magnetfelt rundt strømførende leder. Symmetrisk kabel med L og N gir motsatte felt som kansellerer. Kun én leder skal omsluttes. PE alene gir ikke arbeidsstrøm i normal drift.","practical":"Montøren klemmer tangen kun rundt faseleder på kompressorkabel — avleser 8,5 A. Hele kabelen gir ~0 A. Ved feilsøking isoleres én leder for korrekt måling.","exam_trap":"Hele kabelen med begge ledere er vanlig feltfeil. PE og jordspyd uten leder gir ikke arbeidsstrøm.","wrong_options":[{"option_text":"Hele kabelen med begge ledere","reason":"Hele kabelen med L og N kansellerer felt — feil avlesning."},{"option_text":"Kun PE","reason":"PE bærer feilstrøm, ikke normal arbeidsstrøm — feil valg for tangmåling av last."},{"option_text":"Kun jordspyd uten leder","reason":"Jordspyd uten leder gir ingen strømmåling med tang."}],"rule":"Strømtang = én leder om gangen.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'male-spenning-strom'
    AND q.stem = 'Strøm måles best med strømtang ved:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/male-spenning-strom/q2: Strøm måles best med strømtang ved:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Gi farlig feil eller kortslutning

Hvorfor riktig svar er riktig
Feil modus på multimeter ved spenning — f.eks. ohms-modus eller ampere-modus på live kurs — kan gi kortslutning, skade på meter og personskade. Alltid bekreft modus (V AC/DC) og område før måling.

Hva konseptet betyr
Multimeter har ulike interne impedanser per modus. Ohms-modus har lav impedans — kortslutter spenning. Ampere-modus har enda lavere — farlig ved feil kobling. Spenningsmodus har høy impedans — trygg for parallellmåling. Feil modus = farlig.

Praktisk eksempel fra elektrikerfaget
Montøren sjekker alltid at multimeter står på V AC før måling i stikkontakt. Kollega som målte i ohms-modus på live fikk gnist og ødelagt sikring — lærdom om modus.

Typisk eksamensfelle
«Alltid ufarlig» og «ingen betydning» undervurderer risiko. Feil modus har forårsaket alvorlige ulykker.

Hvorfor de andre svarene er feil
• Alltid være ufarlig — Feil modus er aldri ufarlig — ohms på live er dokumentert farlig.
• Gi bedre resultat — Feil modus gir dårligere, ikke bedre resultat — og er farlig.
• Ikke ha betydning — Modus har stor betydning for sikkerhet og korrekt avlesning.

Huskeregel
Bekreft alltid modus og område før spenningmåling.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Gi farlig feil eller kortslutning","why_correct":"Feil modus på multimeter ved spenning — f.eks. ohms-modus eller ampere-modus på live kurs — kan gi kortslutning, skade på meter og personskade. Alltid bekreft modus (V AC/DC) og område før måling.","concept":"Multimeter har ulike interne impedanser per modus. Ohms-modus har lav impedans — kortslutter spenning. Ampere-modus har enda lavere — farlig ved feil kobling. Spenningsmodus har høy impedans — trygg for parallellmåling. Feil modus = farlig.","practical":"Montøren sjekker alltid at multimeter står på V AC før måling i stikkontakt. Kollega som målte i ohms-modus på live fikk gnist og ødelagt sikring — lærdom om modus.","exam_trap":"«Alltid ufarlig» og «ingen betydning» undervurderer risiko. Feil modus har forårsaket alvorlige ulykker.","wrong_options":[{"option_text":"Alltid være ufarlig","reason":"Feil modus er aldri ufarlig — ohms på live er dokumentert farlig."},{"option_text":"Gi bedre resultat","reason":"Feil modus gir dårligere, ikke bedre resultat — og er farlig."},{"option_text":"Ikke ha betydning","reason":"Modus har stor betydning for sikkerhet og korrekt avlesning."}],"rule":"Bekreft alltid modus og område før spenningmåling.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'male-spenning-strom'
    AND q.stem = 'Feil modus på multimeter ved spenning kan:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/male-spenning-strom/q3: Feil modus på multimeter ved spenning kan:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Spenningsløst eller åpen krets — må tolkes i sammenheng

Hvorfor riktig svar er riktig
0 V målt kan bety spenningsløst anlegg, åpen kurs, feil målepunkt eller defekt instrument. Kontekst og flere målinger (L-N, L-PE, N-PE) er nødvendig. 0 V betyr ikke automatisk trygt å berøre uten verifikasjon med spenningsprøver.

Hva konseptet betyr
Spenningsmåling må tolkes i sammenheng. Åpen kurs: ingen strøm, men kan være spenning ved annet punkt. Spenningsløst etter avspenning: 0 V ved korrekt måling. Multimeter med lavt batteri kan vise 0 feilaktig. Alltid spenningsprøver og flere punkter.

Praktisk eksempel fra elektrikerfaget
Montøren måler 0 V på kurs etter avkobling — verifiserer med spenningsprøver på alle poler før arbeid. 0 V på én leder med spenning på annen indikerer åpen krets, ikke trygg tilstand.

Typisk eksamensfelle
«Alltid trygt å berøre» er livsfarlig antakelse. 0 V kan også bety åpen krets — ikke nødvendigvis spenningsløst anlegg.

Hvorfor de andre svarene er feil
• Alltid trygt å berøre — 0 V betyr ikke automatisk trygt — verifiser med spenningsprøver på alle poler.
• Alltid kortslutning — 0 V er ikke kortslutning — kortslutning gir høy strøm, ikke nødvendigvis 0 V målt.
• Alltid jordfeil — 0 V er ikke jordfeil — jordfeil gir differansestrøm, ikke nødvendigvis 0 V.

Huskeregel
0 V må tolkes i kontekst — verifiser med spenningsprøver.

Teorikobling
Måling av spenning og strøm (maleteknikk/male-spenning-strom)
Leksjon male-spenning-strom',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/male-spenning-strom/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Spenningsløst eller åpen krets — må tolkes i sammenheng","why_correct":"0 V målt kan bety spenningsløst anlegg, åpen kurs, feil målepunkt eller defekt instrument. Kontekst og flere målinger (L-N, L-PE, N-PE) er nødvendig. 0 V betyr ikke automatisk trygt å berøre uten verifikasjon med spenningsprøver.","concept":"Spenningsmåling må tolkes i sammenheng. Åpen kurs: ingen strøm, men kan være spenning ved annet punkt. Spenningsløst etter avspenning: 0 V ved korrekt måling. Multimeter med lavt batteri kan vise 0 feilaktig. Alltid spenningsprøver og flere punkter.","practical":"Montøren måler 0 V på kurs etter avkobling — verifiserer med spenningsprøver på alle poler før arbeid. 0 V på én leder med spenning på annen indikerer åpen krets, ikke trygg tilstand.","exam_trap":"«Alltid trygt å berøre» er livsfarlig antakelse. 0 V kan også bety åpen krets — ikke nødvendigvis spenningsløst anlegg.","wrong_options":[{"option_text":"Alltid trygt å berøre","reason":"0 V betyr ikke automatisk trygt — verifiser med spenningsprøver på alle poler."},{"option_text":"Alltid kortslutning","reason":"0 V er ikke kortslutning — kortslutning gir høy strøm, ikke nødvendigvis 0 V målt."},{"option_text":"Alltid jordfeil","reason":"0 V er ikke jordfeil — jordfeil gir differansestrøm, ikke nødvendigvis 0 V."}],"rule":"0 V må tolkes i kontekst — verifiser med spenningsprøver.","theory":{"lesson_slug":"maleteknikk/male-spenning-strom","lesson_title":"Måling av spenning og strøm","theory_ref":"Leksjon male-spenning-strom","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'male-spenning-strom'
    AND q.stem = '0 V målt kan bety:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/male-spenning-strom/q4: 0 V målt kan bety:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: MΩ (megohm)

Hvorfor riktig svar er riktig
Isolasjonsmotstand uttrykkes i megohm (MΩ) — millioner ohm. God isolasjon gir høy MΩ-verdi (typisk >1 MΩ). kW, km og Hz er helt andre enheter for effekt, lengde og frekvens.

Hva konseptet betyr
Isolasjonsmotstand beskriver hvor godt isolasjon skiller ledere fra hverandre og jord. Høy verdi = god isolasjon. MΩ er standard enhet ved megger-måling. NEK 400 stiller minimumskrav ved verifikasjon.

Praktisk eksempel fra elektrikerfaget
Megger viser 250 MΩ mellom L og PE — god isolasjon. Under 1 MΩ krever feilsøk. Montøren noterer MΩ i protokoll.

Typisk eksamensfelle
kW, km og Hz er distraktorer med tall som kan forvirre. Isolasjon = alltid MΩ ved standard måling.

Hvorfor de andre svarene er feil
• kW — kW (kilowatt) er effektenhet — ikke isolasjonsmotstand.
• km — km (kilometer) er lengdeenhet — irrelevant for isolasjon.
• Hz — Hz (hertz) er frekvensenhet — ikke motstand.

Huskeregel
Isolasjonsmotstand måles i MΩ (megohm).

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/isolasjonsmotstand/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"MΩ (megohm)","why_correct":"Isolasjonsmotstand uttrykkes i megohm (MΩ) — millioner ohm. God isolasjon gir høy MΩ-verdi (typisk >1 MΩ). kW, km og Hz er helt andre enheter for effekt, lengde og frekvens.","concept":"Isolasjonsmotstand beskriver hvor godt isolasjon skiller ledere fra hverandre og jord. Høy verdi = god isolasjon. MΩ er standard enhet ved megger-måling. NEK 400 stiller minimumskrav ved verifikasjon.","practical":"Megger viser 250 MΩ mellom L og PE — god isolasjon. Under 1 MΩ krever feilsøk. Montøren noterer MΩ i protokoll.","exam_trap":"kW, km og Hz er distraktorer med tall som kan forvirre. Isolasjon = alltid MΩ ved standard måling.","wrong_options":[{"option_text":"kW","reason":"kW (kilowatt) er effektenhet — ikke isolasjonsmotstand."},{"option_text":"km","reason":"km (kilometer) er lengdeenhet — irrelevant for isolasjon."},{"option_text":"Hz","reason":"Hz (hertz) er frekvensenhet — ikke motstand."}],"rule":"Isolasjonsmotstand måles i MΩ (megohm).","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'isolasjonsmotstand'
    AND q.stem = 'Isolasjonsmotstand måles typisk i:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/isolasjonsmotstand/q1: Isolasjonsmotstand måles typisk i:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Avspent kurs uten tilkoblet elektronikk

Hvorfor riktig svar er riktig
Isolasjonsmåling utføres på avspent kurs uten tilkoblet sensitive elektronikk. Live måling med megger er farlig og kan ødelegge utstyr. Alt utstyr kobles fra; vern utløst.

Hva konseptet betyr
Megger påfører høy DC spenning (500 V typisk). På live anlegg er dette livsfarlig. Elektronikk (styringer, LED-drivere) tåler ikke testspenning. Avspenn, isoler utstyr, mål, dokumenter.

Praktisk eksempel fra elektrikerfaget
Før isolasjonsmåling på ny kurs kobler montøren fra alle uttak og utløser vern. Megger mellom L og PE på avspent kabel.

Typisk eksamensfelle
«Live med alt tilkoblet» og «kun med spenning på» er direkte farlige. Isolasjonsmåling = alltid avspent.

Hvorfor de andre svarene er feil
• Live anlegg med alt tilkoblet — Live anlegg med tilkoblet utstyr — farlig og kan ødelegge elektronikk.
• Kun under regn — Regn er irrelevant — måling krever avspent kurs uansett vær.
• Kun med spenning på — Spenning på under isolasjonsmåling er forbudt og farlig.

Huskeregel
Isolasjonsmåling = avspent kurs, utstyr frakoblet.

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/isolasjonsmotstand/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Avspent kurs uten tilkoblet elektronikk","why_correct":"Isolasjonsmåling utføres på avspent kurs uten tilkoblet sensitive elektronikk. Live måling med megger er farlig og kan ødelegge utstyr. Alt utstyr kobles fra; vern utløst.","concept":"Megger påfører høy DC spenning (500 V typisk). På live anlegg er dette livsfarlig. Elektronikk (styringer, LED-drivere) tåler ikke testspenning. Avspenn, isoler utstyr, mål, dokumenter.","practical":"Før isolasjonsmåling på ny kurs kobler montøren fra alle uttak og utløser vern. Megger mellom L og PE på avspent kabel.","exam_trap":"«Live med alt tilkoblet» og «kun med spenning på» er direkte farlige. Isolasjonsmåling = alltid avspent.","wrong_options":[{"option_text":"Live anlegg med alt tilkoblet","reason":"Live anlegg med tilkoblet utstyr — farlig og kan ødelegge elektronikk."},{"option_text":"Kun under regn","reason":"Regn er irrelevant — måling krever avspent kurs uansett vær."},{"option_text":"Kun med spenning på","reason":"Spenning på under isolasjonsmåling er forbudt og farlig."}],"rule":"Isolasjonsmåling = avspent kurs, utstyr frakoblet.","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'isolasjonsmotstand'
    AND q.stem = 'Isolasjonsmåling utføres på:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/isolasjonsmotstand/q2: Isolasjonsmåling utføres på:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Mulig feil i isolasjon — fare for jordfeil

Hvorfor riktig svar er riktig
Lav isolasjonsmotstand (f.eks. under 1 MΩ) indikerer svak eller skadet isolasjon — fare for jordfeil, lekkasjestrøm og brann. Krever feilsøk før idriftsettelse. Det er ikke kosmetisk eller uten betydning.

Hva konseptet betyr
Isolasjon skal begrense lekkasjestrøm. Fukt, alder, mekanisk skade senker MΩ. Lav verdi → RCD kan utløse, jordfeilfare øker. Verifikasjon krever akseptable verdier før drift.

Praktisk eksempel fra elektrikerfaget
Megger viser 0,3 MΩ på eldgammel kabel i kjeller — montøren feilsøker fukt og skade, bytter kabel før idrift.

Typisk eksamensfelle
«Perfekt anlegg» og «kosmetisk feil» bagatelliserer lav MΩ. Lav isolasjon er alvorlig teknisk funn.

Hvorfor de andre svarene er feil
• Perfekt anlegg alltid — Lav MΩ indikerer ikke perfekt anlegg — tvert imot, isolasjonssvikt.
• Kun kosmetisk feil — Isolasjonsfeil er ikke kosmetisk — den er sikkerhetskritisk.
• Ingen betydning — Lav isolasjon har stor betydning for jordfeil og brannrisiko.

Huskeregel
Lav MΩ = mulig isolasjonsfeil — feilsøk før idrift.

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K15","seed_key":"maleteknikk/isolasjonsmotstand/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Mulig feil i isolasjon — fare for jordfeil","why_correct":"Lav isolasjonsmotstand (f.eks. under 1 MΩ) indikerer svak eller skadet isolasjon — fare for jordfeil, lekkasjestrøm og brann. Krever feilsøk før idriftsettelse. Det er ikke kosmetisk eller uten betydning.","concept":"Isolasjon skal begrense lekkasjestrøm. Fukt, alder, mekanisk skade senker MΩ. Lav verdi → RCD kan utløse, jordfeilfare øker. Verifikasjon krever akseptable verdier før drift.","practical":"Megger viser 0,3 MΩ på eldgammel kabel i kjeller — montøren feilsøker fukt og skade, bytter kabel før idrift.","exam_trap":"«Perfekt anlegg» og «kosmetisk feil» bagatelliserer lav MΩ. Lav isolasjon er alvorlig teknisk funn.","wrong_options":[{"option_text":"Perfekt anlegg alltid","reason":"Lav MΩ indikerer ikke perfekt anlegg — tvert imot, isolasjonssvikt."},{"option_text":"Kun kosmetisk feil","reason":"Isolasjonsfeil er ikke kosmetisk — den er sikkerhetskritisk."},{"option_text":"Ingen betydning","reason":"Lav isolasjon har stor betydning for jordfeil og brannrisiko."}],"rule":"Lav MΩ = mulig isolasjonsfeil — feilsøk før idrift.","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K15"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'isolasjonsmotstand'
    AND q.stem = 'Lav isolasjonsmotstand indikerer:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/isolasjonsmotstand/q3: Lav isolasjonsmotstand indikerer:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dokumenteres

Hvorfor riktig svar er riktig
Resultat av isolasjonsmåling skal dokumenteres i protokoll eller samsvarserklæring. Verifikasjon krever sporbar dokumentasjon (K14/K20). Glemmes eller kun muntlig er ikke godkjent.

Hva konseptet betyr
Dokumentasjon av måleresultater er del av kvalitetssikring og juridisk sporbarhet. Ved hendelse eller reklamasjon viser protokoll hva som ble målt. NEK 400 og internkontroll krever registrering.

Praktisk eksempel fra elektrikerfaget
Montøren fyller ut måleprotokoll med MΩ-verdier, dato og signatur ved overtakelse. Kunde får kopi med samsvarserklæring.

Typisk eksamensfelle
«Glemmes» og «aldri noteres» bryter krav til verifikasjon. Dokumentasjon er obligatorisk, ikke valgfritt.

Hvorfor de andre svarene er feil
• Glemmes — Glemme resultater bryter verifikasjonskrav og sporbarhet.
• Aldri noteres — Aldri notere er direkte imot NEK 400 og god praksis.
• Kun sies muntlig uten logg — Kun muntlig uten logg gir ingen dokumentasjon ved tvist eller hendelse.

Huskeregel
Isolasjonsmåling skal dokumenteres.

Teorikobling
Isolasjonsmotstand (maleteknikk/isolasjonsmotstand)
THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/isolasjonsmotstand/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Dokumenteres","why_correct":"Resultat av isolasjonsmåling skal dokumenteres i protokoll eller samsvarserklæring. Verifikasjon krever sporbar dokumentasjon (K14/K20). Glemmes eller kun muntlig er ikke godkjent.","concept":"Dokumentasjon av måleresultater er del av kvalitetssikring og juridisk sporbarhet. Ved hendelse eller reklamasjon viser protokoll hva som ble målt. NEK 400 og internkontroll krever registrering.","practical":"Montøren fyller ut måleprotokoll med MΩ-verdier, dato og signatur ved overtakelse. Kunde får kopi med samsvarserklæring.","exam_trap":"«Glemmes» og «aldri noteres» bryter krav til verifikasjon. Dokumentasjon er obligatorisk, ikke valgfritt.","wrong_options":[{"option_text":"Glemmes","reason":"Glemme resultater bryter verifikasjonskrav og sporbarhet."},{"option_text":"Aldri noteres","reason":"Aldri notere er direkte imot NEK 400 og god praksis."},{"option_text":"Kun sies muntlig uten logg","reason":"Kun muntlig uten logg gir ingen dokumentasjon ved tvist eller hendelse."}],"rule":"Isolasjonsmåling skal dokumenteres.","theory":{"lesson_slug":"maleteknikk/isolasjonsmotstand","lesson_title":"Isolasjonsmotstand","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'isolasjonsmotstand'
    AND q.stem = 'Resultat av isolasjonsmåling skal:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/isolasjonsmotstand/q4: Resultat av isolasjonsmåling skal:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: At feilstrøm har vei til jord slik at vern utløser

Hvorfor riktig svar er riktig
Jordingsmåling verifiserer at feilstrøm har tilstrekkelig vei til jord slik at vern utløser raskt. Lav loop impedance og god PE-forbindelse er nødvendig for TN-system. Spenning, effekt og belysning er andre målinger.

Hva konseptet betyr
Ved jordfeil må feilstrøm returnere via PE til transformator med lav impedans. Høy jordingsmotstand eller loop impedance gir langsom eller manglende utkobling. Jordingsmåler verifiserer at systemet oppfyller krav.

Praktisk eksempel fra elektrikerfaget
Montøren måler loop impedance på stikkontakt — verifiserer at vern utløser innen kravtid ved jordfeil. Dårlig jordspyd eller løs PE gir høy verdi.

Typisk eksamensfelle
Spenning, effekt og belysning er distraktorer. Jordingsmåling handler om feilstrømvei og vernutløsning.

Hvorfor de andre svarene er feil
• Kun spenning på fase — Spenning på fase er annen måling — jordingsmåling verifiserer feilstrømvei.
• Kun effektforbruk — Effektforbruk måles med P=UI — ikke jordingsmåling.
• Kun belysningsnivå — Belysningsnivå (lux) er helt annet fagområde.

Huskeregel
Jordingsmåling = feilstrøm har vei til jord, vern utløser.

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/jordingsmotstand/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"At feilstrøm har vei til jord slik at vern utløser","why_correct":"Jordingsmåling verifiserer at feilstrøm har tilstrekkelig vei til jord slik at vern utløser raskt. Lav loop impedance og god PE-forbindelse er nødvendig for TN-system. Spenning, effekt og belysning er andre målinger.","concept":"Ved jordfeil må feilstrøm returnere via PE til transformator med lav impedans. Høy jordingsmotstand eller loop impedance gir langsom eller manglende utkobling. Jordingsmåler verifiserer at systemet oppfyller krav.","practical":"Montøren måler loop impedance på stikkontakt — verifiserer at vern utløser innen kravtid ved jordfeil. Dårlig jordspyd eller løs PE gir høy verdi.","exam_trap":"Spenning, effekt og belysning er distraktorer. Jordingsmåling handler om feilstrømvei og vernutløsning.","wrong_options":[{"option_text":"Kun spenning på fase","reason":"Spenning på fase er annen måling — jordingsmåling verifiserer feilstrømvei."},{"option_text":"Kun effektforbruk","reason":"Effektforbruk måles med P=UI — ikke jordingsmåling."},{"option_text":"Kun belysningsnivå","reason":"Belysningsnivå (lux) er helt annet fagområde."}],"rule":"Jordingsmåling = feilstrøm har vei til jord, vern utløser.","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'jordingsmotstand'
    AND q.stem = 'Formålet med jordingsmåling er å verifisere:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/jordingsmotstand/q1: Formålet med jordingsmåling er å verifisere:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Beskyttelsesjord

Hvorfor riktig svar er riktig
PE-leder (Protective Earth) er beskyttelsesjord — fører feilstrøm til jord og utløser vern. Den er ikke fase, nøytral med arbeidstrøm eller signalleder. Grønngul farge i Norge.

Hva konseptet betyr
PE er dedikert jordleder for sikkerhet. Fase (L) bærer arbeidsstrøm. Nøytral (N) bærer returstrøm. PE skal ikke bære arbeidsstrøm under normal drift — kun feilstrøm. Forveksling av PE og N er livsfarlig.

Praktisk eksempel fra elektrikerfaget
Montøren kobler grønngul PE til jordklemme i stikkontakt og tavle. Kontinuitetstest bekrefter PE fra uttak til jordspyd.

Typisk eksamensfelle
PE forveksles med N (returstrøm) eller L (fase). PE = beskyttelsesjord, aldri arbeidsleder.

Hvorfor de andre svarene er feil
• Faseleder — Faseleder (L) bærer arbeidsstrøm — ikke PE.
• Nøytralleder som bærer arbeidstrøm — Nøytral (N) bærer planlagt returstrøm — PE er kun for feilstrøm.
• Signalleder for styring — Signalleder for styring er ikke PE — PE er beskyttelsesjord.

Huskeregel
PE = beskyttelsesjord (Protective Earth).

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maleteknikk/jordingsmotstand/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Beskyttelsesjord","why_correct":"PE-leder (Protective Earth) er beskyttelsesjord — fører feilstrøm til jord og utløser vern. Den er ikke fase, nøytral med arbeidstrøm eller signalleder. Grønngul farge i Norge.","concept":"PE er dedikert jordleder for sikkerhet. Fase (L) bærer arbeidsstrøm. Nøytral (N) bærer returstrøm. PE skal ikke bære arbeidsstrøm under normal drift — kun feilstrøm. Forveksling av PE og N er livsfarlig.","practical":"Montøren kobler grønngul PE til jordklemme i stikkontakt og tavle. Kontinuitetstest bekrefter PE fra uttak til jordspyd.","exam_trap":"PE forveksles med N (returstrøm) eller L (fase). PE = beskyttelsesjord, aldri arbeidsleder.","wrong_options":[{"option_text":"Faseleder","reason":"Faseleder (L) bærer arbeidsstrøm — ikke PE."},{"option_text":"Nøytralleder som bærer arbeidstrøm","reason":"Nøytral (N) bærer planlagt returstrøm — PE er kun for feilstrøm."},{"option_text":"Signalleder for styring","reason":"Signalleder for styring er ikke PE — PE er beskyttelsesjord."}],"rule":"PE = beskyttelsesjord (Protective Earth).","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'jordingsmotstand'
    AND q.stem = 'PE-leder er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/jordingsmotstand/q2: PE-leder er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Verifikasjon ved ferdigstillelse/feilsøking

Hvorfor riktig svar er riktig
Jordingsmåling er del av verifikasjon ved ferdigstillelse og feilsøking — ikke kun visuell kontroll eller teoretisk prosjektering. Feltmåling med riktig instrument er obligatorisk for å bekrefte at anlegget fungerer ved jordfeil.

Hva konseptet betyr
Verifikasjon (K14/K15) inkluderer måling av isolasjon, jording og kontinuitet. Visuell kontroll alene er utilstrekkelig. Jordingsmåling dokumenteres i protokoll. Feilsøking ved mistanke om dårlig jord krever også måling.

Praktisk eksempel fra elektrikerfaget
Ved overtakelse måler montøren loop impedance og jordingsmotstand — dokumenterer i protokoll. Ved RCD som ikke utløser ved jordfeil feilsøkes jordingsvei med måling.

Typisk eksamensfelle
«Kun visuell» og «kun prosjektering» uten feltmåling er utilstrekkelig. Verifikasjon krever faktisk måling.

Hvorfor de andre svarene er feil
• Kun visuell kontroll av kabel farge — Visuell kontroll av kabel farge er ikke jordingsmåling — måling krever instrument.
• Kun prosjekteringsfase uten feltmåling — Prosjektering uten feltmåling verifiserer ikke faktisk jordingskvalitet.
• Kun intern revisjon uten teknisk måling — Intern revisjon uten teknisk måling erstatter ikke jordingsverifikasjon.

Huskeregel
Jordingsmåling = verifikasjon ved ferdigstillelse/feilsøking.

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/jordingsmotstand/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Verifikasjon ved ferdigstillelse/feilsøking","why_correct":"Jordingsmåling er del av verifikasjon ved ferdigstillelse og feilsøking — ikke kun visuell kontroll eller teoretisk prosjektering. Feltmåling med riktig instrument er obligatorisk for å bekrefte at anlegget fungerer ved jordfeil.","concept":"Verifikasjon (K14/K15) inkluderer måling av isolasjon, jording og kontinuitet. Visuell kontroll alene er utilstrekkelig. Jordingsmåling dokumenteres i protokoll. Feilsøking ved mistanke om dårlig jord krever også måling.","practical":"Ved overtakelse måler montøren loop impedance og jordingsmotstand — dokumenterer i protokoll. Ved RCD som ikke utløser ved jordfeil feilsøkes jordingsvei med måling.","exam_trap":"«Kun visuell» og «kun prosjektering» uten feltmåling er utilstrekkelig. Verifikasjon krever faktisk måling.","wrong_options":[{"option_text":"Kun visuell kontroll av kabel farge","reason":"Visuell kontroll av kabel farge er ikke jordingsmåling — måling krever instrument."},{"option_text":"Kun prosjekteringsfase uten feltmåling","reason":"Prosjektering uten feltmåling verifiserer ikke faktisk jordingskvalitet."},{"option_text":"Kun intern revisjon uten teknisk måling","reason":"Intern revisjon uten teknisk måling erstatter ikke jordingsverifikasjon."}],"rule":"Jordingsmåling = verifikasjon ved ferdigstillelse/feilsøking.","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'jordingsmotstand'
    AND q.stem = 'Jordingsmåling er del av:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/jordingsmotstand/q3: Jordingsmåling er del av:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: At feilbeskyttelse ikke fungerer tilstrekkelig raskt

Hvorfor riktig svar er riktig
Dårlig jordforbindelse gir høy impedans i feilstrømkretsen — vern utløser ikke tilstrekkelig raskt eller ikke i det hele tatt. Person kan utsettes for farlig spenning på kapslinger. Lavere regning og bedre isolasjon er irrelevante.

Hva konseptet betyr
TN-system forutsetter lav impedans mellom feilpunkt og jord. Dårlig jordspyd, korrosjon, løs PE eller for høy loop impedance svekker feilbeskyttelse. Utløsningstid økes — sjokkrisko.

Praktisk eksempel fra elektrikerfaget
Eldre anlegg med rustent jordspyd — loop impedance for høy, automat utløser ikke ved jordfeil. Montøren forbedrer jordforbindelse og måler på nytt.

Typisk eksamensfelle
«Lavere regning» og «ingen konsekvens» bagatelliserer dårlig jord. Feilbeskyttelse kan være helt ute av funksjon.

Hvorfor de andre svarene er feil
• Lavere regning alltid — Lavere regning har ingen sammenheng med jordingskvalitet.
• Bedre isolasjon — Dårlig jord gir ikke bedre isolasjon — feilbeskyttelse svekkes.
• Ingen konsekvens — Dårlig jord har alvorlig konsekvens for feilbeskyttelse og personsikkerhet.

Huskeregel
Dårlig jord = feilbeskyttelse fungerer ikke tilstrekkelig.

Teorikobling
Jordingsmotstand (maleteknikk/jordingsmotstand)
Leksjon jordingsmotstand',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maleteknikk/jordingsmotstand/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"At feilbeskyttelse ikke fungerer tilstrekkelig raskt","why_correct":"Dårlig jordforbindelse gir høy impedans i feilstrømkretsen — vern utløser ikke tilstrekkelig raskt eller ikke i det hele tatt. Person kan utsettes for farlig spenning på kapslinger. Lavere regning og bedre isolasjon er irrelevante.","concept":"TN-system forutsetter lav impedans mellom feilpunkt og jord. Dårlig jordspyd, korrosjon, løs PE eller for høy loop impedance svekker feilbeskyttelse. Utløsningstid økes — sjokkrisko.","practical":"Eldre anlegg med rustent jordspyd — loop impedance for høy, automat utløser ikke ved jordfeil. Montøren forbedrer jordforbindelse og måler på nytt.","exam_trap":"«Lavere regning» og «ingen konsekvens» bagatelliserer dårlig jord. Feilbeskyttelse kan være helt ute av funksjon.","wrong_options":[{"option_text":"Lavere regning alltid","reason":"Lavere regning har ingen sammenheng med jordingskvalitet."},{"option_text":"Bedre isolasjon","reason":"Dårlig jord gir ikke bedre isolasjon — feilbeskyttelse svekkes."},{"option_text":"Ingen konsekvens","reason":"Dårlig jord har alvorlig konsekvens for feilbeskyttelse og personsikkerhet."}],"rule":"Dårlig jord = feilbeskyttelse fungerer ikke tilstrekkelig.","theory":{"lesson_slug":"maleteknikk/jordingsmotstand","lesson_title":"Jordingsmotstand","theory_ref":"Leksjon jordingsmotstand","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'jordingsmotstand'
    AND q.stem = 'Dårlig jordforbindelse kan gi:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/jordingsmotstand/q4: Dårlig jordforbindelse kan gi:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Verifisere spenningsløst med spenningsprøver

Hvorfor riktig svar er riktig
Før berøring av anlegg etter antatt avspenning skal spenningsløs tilstand verifiseres med spenningsprøver — ikke anta, se på bryter eller spørre kollega. FSE krever dette som obligatorisk steg.

Hva konseptet betyr
Spenningsprøver er det siste sikkerhetsnettet før berøring. Bryter kan være feil merket; kollega kan ha koblet inn igjen. To-polet spenningsprøver på alle poler. Først etter 0 V på alle kombinasjoner: jord og arbeid.

Praktisk eksempel fra elektrikerfaget
Montøren kobler fra B16, låser med LOTO, tester L-N, L-PE, N-PE med spenningsprøver — alle spenningsløse. Først da tas hansker av og arbeid påbegynnes.

Typisk eksamensfelle
«Anta spenningsløst» og «spørre kollega» har forårsaket dødsulykker. Spenningsprøver er obligatorisk — ingen unntak.

Hvorfor de andre svarene er feil
• Anta spenningsløst — Anta spenningsløst bryter FSE — alltid verifiser med spenningsprøver.
• Kun se på bryter — Se på bryter viser ikke om annen har koblet inn eller kabel er feil merket.
• Spørre kollega uten måling — Spørre kollega uten måling er ikke godkjent verifikasjon.

Huskeregel
Etter avspenning: verifiser spenningsløst med spenningsprøver.

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/sikker-maling/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Verifisere spenningsløst med spenningsprøver","why_correct":"Før berøring av anlegg etter antatt avspenning skal spenningsløs tilstand verifiseres med spenningsprøver — ikke anta, se på bryter eller spørre kollega. FSE krever dette som obligatorisk steg.","concept":"Spenningsprøver er det siste sikkerhetsnettet før berøring. Bryter kan være feil merket; kollega kan ha koblet inn igjen. To-polet spenningsprøver på alle poler. Først etter 0 V på alle kombinasjoner: jord og arbeid.","practical":"Montøren kobler fra B16, låser med LOTO, tester L-N, L-PE, N-PE med spenningsprøver — alle spenningsløse. Først da tas hansker av og arbeid påbegynnes.","exam_trap":"«Anta spenningsløst» og «spørre kollega» har forårsaket dødsulykker. Spenningsprøver er obligatorisk — ingen unntak.","wrong_options":[{"option_text":"Anta spenningsløst","reason":"Anta spenningsløst bryter FSE — alltid verifiser med spenningsprøver."},{"option_text":"Kun se på bryter","reason":"Se på bryter viser ikke om annen har koblet inn eller kabel er feil merket."},{"option_text":"Spørre kollega uten måling","reason":"Spørre kollega uten måling er ikke godkjent verifikasjon."}],"rule":"Etter avspenning: verifiser spenningsløst med spenningsprøver.","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'sikker-maling'
    AND q.stem = 'Før berøring av anlegg etter avspenning skal du:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/sikker-maling/q1: Før berøring av anlegg etter avspenning skal du:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Planlegge, avspenne, verifisere, måle, dokumentere

Hvorfor riktig svar er riktig
Sikker målerutine følger strukturert prosess: planlegge, avspenne, verifisere spenningsløst, måle, dokumentere. Hoppe over steg eller måle live uten grunn øker risiko.

Hva konseptet betyr
Systematisk tilnærming reduserer menneskelige feil. Planlegging inkluderer risikovurdering og valg av instrument. Avspenning med LOTO. Verifikasjon med spenningsprøver. Måling med riktig modus. Dokumentasjon av resultater.

Praktisk eksempel fra elektrikerfaget
Montøren følger sjekkliste: LOTO → spenningsprøver → isolasjonsmåling → protokoll. Kollega kontrollerer at ingen steg hoppes over.

Typisk eksamensfelle
«Kun måle live» og «hoppe over verifikasjon» er farlige snarveier. Full rutine er standard.

Hvorfor de andre svarene er feil
• Kun måle live — Kun måle live uten avspenning er unødvendig risiko ved de fleste arbeider.
• Kun dokumentere uten måling — Dokumentere uten måling gir ingen teknisk verifikasjon.
• Hoppe over verifikasjon — Hoppe over verifikasjon bryter FSE og god måleteknikk.

Huskeregel
Sikker måling: planlegg → avspenn → verifiser → mål → dokumenter.

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/sikker-maling/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Planlegge, avspenne, verifisere, måle, dokumentere","why_correct":"Sikker målerutine følger strukturert prosess: planlegge, avspenne, verifisere spenningsløst, måle, dokumentere. Hoppe over steg eller måle live uten grunn øker risiko.","concept":"Systematisk tilnærming reduserer menneskelige feil. Planlegging inkluderer risikovurdering og valg av instrument. Avspenning med LOTO. Verifikasjon med spenningsprøver. Måling med riktig modus. Dokumentasjon av resultater.","practical":"Montøren følger sjekkliste: LOTO → spenningsprøver → isolasjonsmåling → protokoll. Kollega kontrollerer at ingen steg hoppes over.","exam_trap":"«Kun måle live» og «hoppe over verifikasjon» er farlige snarveier. Full rutine er standard.","wrong_options":[{"option_text":"Kun måle live","reason":"Kun måle live uten avspenning er unødvendig risiko ved de fleste arbeider."},{"option_text":"Kun dokumentere uten måling","reason":"Dokumentere uten måling gir ingen teknisk verifikasjon."},{"option_text":"Hoppe over verifikasjon","reason":"Hoppe over verifikasjon bryter FSE og god måleteknikk."}],"rule":"Sikker måling: planlegg → avspenn → verifiser → mål → dokumenter.","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'sikker-maling'
    AND q.stem = 'Sikker målerutine inkluderer:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/sikker-maling/q2: Sikker målerutine inkluderer:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Farlig og feil

Hvorfor riktig svar er riktig
Ohm-modus på multimeter på live kurs er farlig og feil — lav impedans kortslutter spenning, kan skade meter, utløse gnist og gi personskade. Aldri bruk ohms-modus på spenningssatt anlegg.

Hva konseptet betyr
Ohms-modus er designet for avspent krets med begrenset testspenning fra batteri. Ved tilkobling til 230 V nett kortsluttes spenningen gjennom meteret. Kan ødelegge sikring, meter og forårsake brannskade.

Praktisk eksempel fra elektrikerfaget
Uerfarne montører har ødelagt multimeter og fått brannskade ved ohms-modus på stikkontakt. Rutine: alltid sjekk modus før probene settes til.

Typisk eksamensfelle
«Anbefalt» og «påkrevd» på live er livsfarlig feil. Ohms-modus live er aldri tillatt.

Hvorfor de andre svarene er feil
• Anbefalt alltid — Ohms-modus på live er aldri anbefalt — det er farlig.
• Påkrevd — Ohms-modus på live er ikke påkrevd — det er forbudt.
• Ufarlig alltid — Ohms-modus på live er aldri ufarlig.

Huskeregel
Aldri ohms-modus på live kurs.

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K14","seed_key":"maleteknikk/sikker-maling/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Farlig og feil","why_correct":"Ohm-modus på multimeter på live kurs er farlig og feil — lav impedans kortslutter spenning, kan skade meter, utløse gnist og gi personskade. Aldri bruk ohms-modus på spenningssatt anlegg.","concept":"Ohms-modus er designet for avspent krets med begrenset testspenning fra batteri. Ved tilkobling til 230 V nett kortsluttes spenningen gjennom meteret. Kan ødelegge sikring, meter og forårsake brannskade.","practical":"Uerfarne montører har ødelagt multimeter og fått brannskade ved ohms-modus på stikkontakt. Rutine: alltid sjekk modus før probene settes til.","exam_trap":"«Anbefalt» og «påkrevd» på live er livsfarlig feil. Ohms-modus live er aldri tillatt.","wrong_options":[{"option_text":"Anbefalt alltid","reason":"Ohms-modus på live er aldri anbefalt — det er farlig."},{"option_text":"Påkrevd","reason":"Ohms-modus på live er ikke påkrevd — det er forbudt."},{"option_text":"Ufarlig alltid","reason":"Ohms-modus på live er aldri ufarlig."}],"rule":"Aldri ohms-modus på live kurs.","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K14"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'sikker-maling'
    AND q.stem = 'Ohm-modus på multimeter på live kurs er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/sikker-maling/q3: Ohm-modus på multimeter på live kurs er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Lock-out tag-out (lås og merk)

Hvorfor riktig svar er riktig
LOTO står for Lock-Out Tag-Out — lås og merk utstyr som er avspent for å hindre gjeninnkobling under arbeid. Sentralt sikkerhetstiltak ved arbeid på anlegg.

Hva konseptet betyr
LOTO innebærer fysisk lås på bryter/vern, merkelapp med navn og tid, og verifisering at ingen kan koble inn. Hindrer at kollega eller automatisk system reaktiverer spenning under arbeid. FSE og HMS krever lignende tiltak.

Praktisk eksempel fra elektrikerfaget
Montøren låser hovedbryter med personlig hengelås og merkelapp «Arbeid på kurs 3 — Rollo — 14.06». Først etter ferdig arbeid fjernes lås.

Typisk eksamensfelle
Falske akronymer (Low ohm test only, Light on terminal) forveksles. LOTO = Lock-Out Tag-Out.

Hvorfor de andre svarene er feil
• Low ohm test only — Low ohm test only er ikke LOTO — det er en falsk tolkning.
• Light on terminal open — Light on terminal open er ikke LOTO.
• Long operation time out — Long operation time out er ikke LOTO.

Huskeregel
LOTO = Lock-Out Tag-Out (lås og merk).

Teorikobling
Sikker måleteknikk (maleteknikk/sikker-maling)
Leksjon sikker-maling + FSE',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K03","seed_key":"maleteknikk/sikker-maling/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Lock-out tag-out (lås og merk)","why_correct":"LOTO står for Lock-Out Tag-Out — lås og merk utstyr som er avspent for å hindre gjeninnkobling under arbeid. Sentralt sikkerhetstiltak ved arbeid på anlegg.","concept":"LOTO innebærer fysisk lås på bryter/vern, merkelapp med navn og tid, og verifisering at ingen kan koble inn. Hindrer at kollega eller automatisk system reaktiverer spenning under arbeid. FSE og HMS krever lignende tiltak.","practical":"Montøren låser hovedbryter med personlig hengelås og merkelapp «Arbeid på kurs 3 — Rollo — 14.06». Først etter ferdig arbeid fjernes lås.","exam_trap":"Falske akronymer (Low ohm test only, Light on terminal) forveksles. LOTO = Lock-Out Tag-Out.","wrong_options":[{"option_text":"Low ohm test only","reason":"Low ohm test only er ikke LOTO — det er en falsk tolkning."},{"option_text":"Light on terminal open","reason":"Light on terminal open er ikke LOTO."},{"option_text":"Long operation time out","reason":"Long operation time out er ikke LOTO."}],"rule":"LOTO = Lock-Out Tag-Out (lås og merk).","theory":{"lesson_slug":"maleteknikk/sikker-maling","lesson_title":"Sikker måleteknikk","theory_ref":"Leksjon sikker-maling + FSE","competence_ref":"K03"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'maleteknikk'
    AND l.slug = 'sikker-maling'
    AND q.stem = 'LOTO står for:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for maleteknikk/sikker-maling/q4: LOTO står for:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kunne frakoble hele fordelingen

Hvorfor riktig svar er riktig
Hovedbryterens hovedfunksjon er å kunne frakoble hele fordelingen fra spenning — for service, brann, nødsituasjon eller total vedlikehold. Den er ikke primært for måling, merking eller jording alene.

Hva konseptet betyr
Hovedbryter (hovedvern) sitter etter inntak/måler og foran gruppevern. Kobler fra alle kurser samtidig. Kan være automat eller sikringsswitch. Uskiftbar funksjon i tavle. PE-jording skjer via jordklemme, ikke via hovedbryterens hovedformål.

Praktisk eksempel fra elektrikerfaget
Ved total renovering kobler montøren hovedbryter fra og LOTO — hele boligen spenningsløs. Brannvesen kan be om frakobling via hovedbryter.

Typisk eksamensfelle
Måling, merking og jording er viktige, men ikke hovedbryterens primære funksjon. Hovedbryter = frakoble hele fordeling.

Hvorfor de andre svarene er feil
• Kun måle spenning — Måling av spenning gjøres med multimeter — ikke hovedbryterens funksjon.
• Kun merke kurser — Merking av kurser er kursfortegnelse — ikke hovedbryterens hovedoppgave.
• Kun jorde anlegget alene — Jording skjer via PE og jordklemme — hovedbryter kobler fra spenning.

Huskeregel
Hovedbryter = frakoble hele fordelingen.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Kunne frakoble hele fordelingen","why_correct":"Hovedbryterens hovedfunksjon er å kunne frakoble hele fordelingen fra spenning — for service, brann, nødsituasjon eller total vedlikehold. Den er ikke primært for måling, merking eller jording alene.","concept":"Hovedbryter (hovedvern) sitter etter inntak/måler og foran gruppevern. Kobler fra alle kurser samtidig. Kan være automat eller sikringsswitch. Uskiftbar funksjon i tavle. PE-jording skjer via jordklemme, ikke via hovedbryterens hovedformål.","practical":"Ved total renovering kobler montøren hovedbryter fra og LOTO — hele boligen spenningsløs. Brannvesen kan be om frakobling via hovedbryter.","exam_trap":"Måling, merking og jording er viktige, men ikke hovedbryterens primære funksjon. Hovedbryter = frakoble hele fordeling.","wrong_options":[{"option_text":"Kun måle spenning","reason":"Måling av spenning gjøres med multimeter — ikke hovedbryterens funksjon."},{"option_text":"Kun merke kurser","reason":"Merking av kurser er kursfortegnelse — ikke hovedbryterens hovedoppgave."},{"option_text":"Kun jorde anlegget alene","reason":"Jording skjer via PE og jordklemme — hovedbryter kobler fra spenning."}],"rule":"Hovedbryter = frakoble hele fordelingen.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'fordelingstavle'
    AND q.stem = 'Hovedbryterens hovedfunksjon er å:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/fordelingstavle/q1: Hovedbryterens hovedfunksjon er å:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Enkeltkurs

Hvorfor riktig svar er riktig
Gruppevern (MCB/automat per kurs) beskytter enkeltkurs mot overlast og kortslutning. Hovedvern beskytter hele inntaket. OV beskytter mot overspenning. Gruppevern er ikke for hele bygget eller kun jordspyd.

Hva konseptet betyr
Tavle hierarki: hovedvern → eventuelt RCD → gruppevern per kurs. Hvert gruppevern beskytter sin kabel og last. Selektivitet sikrer at kun feilkurs kobles ut.

Praktisk eksempel fra elektrikerfaget
Stuekurs har B16, kjøkken B16, komfyr B20/25 — hvert gruppevern beskytter én kurs. Ved kortslutning på stue slås kun stuekurs ut.

Typisk eksamensfelle
«Hele inntaket» er hovedvern, ikke gruppevern. «Kun OV» og «kun jordspyd» forveksler komponenter.

Hvorfor de andre svarene er feil
• Hele inntaket uten unntak — Hele inntaket beskyttes av hovedvern — gruppevern er per kurs.
• Kun overspenningsvern for hele bygget — OV beskytter mot overspenning — ikke overlast per kurs.
• Kun jordspydet utenfor tavle — Jordspyd er jordelektrode — ikke gruppevern.

Huskeregel
Gruppevern = beskytter enkeltkurs.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Enkeltkurs","why_correct":"Gruppevern (MCB/automat per kurs) beskytter enkeltkurs mot overlast og kortslutning. Hovedvern beskytter hele inntaket. OV beskytter mot overspenning. Gruppevern er ikke for hele bygget eller kun jordspyd.","concept":"Tavle hierarki: hovedvern → eventuelt RCD → gruppevern per kurs. Hvert gruppevern beskytter sin kabel og last. Selektivitet sikrer at kun feilkurs kobles ut.","practical":"Stuekurs har B16, kjøkken B16, komfyr B20/25 — hvert gruppevern beskytter én kurs. Ved kortslutning på stue slås kun stuekurs ut.","exam_trap":"«Hele inntaket» er hovedvern, ikke gruppevern. «Kun OV» og «kun jordspyd» forveksler komponenter.","wrong_options":[{"option_text":"Hele inntaket uten unntak","reason":"Hele inntaket beskyttes av hovedvern — gruppevern er per kurs."},{"option_text":"Kun overspenningsvern for hele bygget","reason":"OV beskytter mot overspenning — ikke overlast per kurs."},{"option_text":"Kun jordspydet utenfor tavle","reason":"Jordspyd er jordelektrode — ikke gruppevern."}],"rule":"Gruppevern = beskytter enkeltkurs.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'fordelingstavle'
    AND q.stem = 'Gruppevern beskytter:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/fordelingstavle/q2: Gruppevern beskytter:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Transienter/overspenning

Hvorfor riktig svar er riktig
Overspenningsvern (OV) beskytter mot transienter og overspenning — typisk fra lyn og bryteroperasjoner. Det er ikke overlastvern (langsom) eller jordfeilvern.

Hva konseptet betyr
Overspenning er spenningstopper over normal nivå — varer millisekunder til mikrosekunder. OV leder overspenning til jord. Beskytter utstyr og installasjon. Overlast og jordfeil håndteres av andre vern.

Praktisk eksempel fra elektrikerfaget
OV monteres typisk ved inntak i tavle. Lynnedslag i nærheten kan indusere overspenning — OV begrenser skade på elektronikk.

Typisk eksamensfelle
Overlast og jordfeil forveksles med overspenning. OV = transienter/lyn, ikke overstrøm eller lekkasje.

Hvorfor de andre svarene er feil
• Kun overlast langsomt — Overlast håndteres av automat/sikring over tid — ikke OV.
• Kun jordfeil — Jordfeil håndteres av RCD — ikke overspenningsvern.
• Kun mørke — Mørke er irrelevant distraktor.

Huskeregel
OV = beskyttelse mot overspenning/transienter.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Transienter/overspenning","why_correct":"Overspenningsvern (OV) beskytter mot transienter og overspenning — typisk fra lyn og bryteroperasjoner. Det er ikke overlastvern (langsom) eller jordfeilvern.","concept":"Overspenning er spenningstopper over normal nivå — varer millisekunder til mikrosekunder. OV leder overspenning til jord. Beskytter utstyr og installasjon. Overlast og jordfeil håndteres av andre vern.","practical":"OV monteres typisk ved inntak i tavle. Lynnedslag i nærheten kan indusere overspenning — OV begrenser skade på elektronikk.","exam_trap":"Overlast og jordfeil forveksles med overspenning. OV = transienter/lyn, ikke overstrøm eller lekkasje.","wrong_options":[{"option_text":"Kun overlast langsomt","reason":"Overlast håndteres av automat/sikring over tid — ikke OV."},{"option_text":"Kun jordfeil","reason":"Jordfeil håndteres av RCD — ikke overspenningsvern."},{"option_text":"Kun mørke","reason":"Mørke er irrelevant distraktor."}],"rule":"OV = beskyttelse mot overspenning/transienter.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'fordelingstavle'
    AND q.stem = 'Overspenningsvern (OV) beskytter mot:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/fordelingstavle/q3: Overspenningsvern (OV) beskytter mot:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Være tydelig og oppdatert

Hvorfor riktig svar er riktig
Kursfortegnelse i tavle skal være tydelig og oppdatert — viser hvilken kurs som betjener hvilke rom og utstyr. Krav i NEK 400 for merking og oversikt. Muntlig eller skjult er ikke godkjent.

Hva konseptet betyr
Kursfortegnelse er kart over tavlens kurser. Ved feilsøking og nødsituasjon sparer tydelig merking tid og feil. Oppdateres ved endringer. Inkluderer kursnummer, rom, vern-type og eventuelt RCD-gruppe.

Praktisk eksempel fra elektrikerfaget
Montøren merker «Kurs 4 — Bad — B10 — 30 mA RCD» på kursfortegnelse og vern. Ved tilbygg oppdateres listen.

Typisk eksamensfelle
«Mangler alltid» og «kun muntlig» bryter krav. Kursfortegnelse skal være synlig og oppdatert.

Hvorfor de andre svarene er feil
• Manglers alltid — Kursfortegnelse skal ikke mangle — det er krav til merking.
• Kun være muntlig — Kun muntlig gir ingen varig oversikt for andre brukere.
• Skjules — Skjult kursfortegnelse er ugyldig — skal være tydelig tilgjengelig.

Huskeregel
Kursfortegnelse = tydelig og oppdatert.

Teorikobling
Fordelingstavle og oppbygging (installasjon/fordelingstavle)
Leksjon fordelingstavle',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/fordelingstavle/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Være tydelig og oppdatert","why_correct":"Kursfortegnelse i tavle skal være tydelig og oppdatert — viser hvilken kurs som betjener hvilke rom og utstyr. Krav i NEK 400 for merking og oversikt. Muntlig eller skjult er ikke godkjent.","concept":"Kursfortegnelse er kart over tavlens kurser. Ved feilsøking og nødsituasjon sparer tydelig merking tid og feil. Oppdateres ved endringer. Inkluderer kursnummer, rom, vern-type og eventuelt RCD-gruppe.","practical":"Montøren merker «Kurs 4 — Bad — B10 — 30 mA RCD» på kursfortegnelse og vern. Ved tilbygg oppdateres listen.","exam_trap":"«Mangler alltid» og «kun muntlig» bryter krav. Kursfortegnelse skal være synlig og oppdatert.","wrong_options":[{"option_text":"Manglers alltid","reason":"Kursfortegnelse skal ikke mangle — det er krav til merking."},{"option_text":"Kun være muntlig","reason":"Kun muntlig gir ingen varig oversikt for andre brukere."},{"option_text":"Skjules","reason":"Skjult kursfortegnelse er ugyldig — skal være tydelig tilgjengelig."}],"rule":"Kursfortegnelse = tydelig og oppdatert.","theory":{"lesson_slug":"installasjon/fordelingstavle","lesson_title":"Fordelingstavle og oppbygging","theory_ref":"Leksjon fordelingstavle","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'fordelingstavle'
    AND q.stem = 'Kursfortegnelse i tavle skal:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/fordelingstavle/q4: Kursfortegnelse i tavle skal:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Inntak → måler → hovedvern → kurser

Hvorfor riktig svar er riktig
Typisk rekkefølge fra nett: inntak → måler → hovedvern → kurser. Strømmen kommer fra nettselskap via inntakskabel, gjennom måler for avregning, hovedvern for total frakobling, deretter gruppevern og kurser.

Hva konseptet betyr
Fordelingskjeden beskriver hvordan spenning fordeles fra nett til forbrukere. Inntak er tilknytningspunkt. Måler måler forbruk. Hovedvern beskytter og frakobler alt. Gruppevern per kurs.

Praktisk eksempel fra elektrikerfaget
Montøren installerer tavle med inntak øverst, måler, hovedbryter B25, deretter RCD og gruppevern for hver kurs. Feilsøking starter fra inntak og nedover.

Typisk eksamensfelle
«Kurs → inntak» og «PE → L direkte» er fysisk feil rekkefølge. Standard er inntak først fra nett.

Hvorfor de andre svarene er feil
• Kurs → inntak → sol — Kurs kommer etter inntak — ikke før. Inntak er nett-tilknytning.
• Kun kurs uten inntak — Kurs uten inntak har ingen nett-tilknytning.
• PE → L direkte — PE og L direkte er kortslutning — ikke fordelingsrekkefølge.

Huskeregel
Rekkefølge: inntak → måler → hovedvern → kurser.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Inntak → måler → hovedvern → kurser","why_correct":"Typisk rekkefølge fra nett: inntak → måler → hovedvern → kurser. Strømmen kommer fra nettselskap via inntakskabel, gjennom måler for avregning, hovedvern for total frakobling, deretter gruppevern og kurser.","concept":"Fordelingskjeden beskriver hvordan spenning fordeles fra nett til forbrukere. Inntak er tilknytningspunkt. Måler måler forbruk. Hovedvern beskytter og frakobler alt. Gruppevern per kurs.","practical":"Montøren installerer tavle med inntak øverst, måler, hovedbryter B25, deretter RCD og gruppevern for hver kurs. Feilsøking starter fra inntak og nedover.","exam_trap":"«Kurs → inntak» og «PE → L direkte» er fysisk feil rekkefølge. Standard er inntak først fra nett.","wrong_options":[{"option_text":"Kurs → inntak → sol","reason":"Kurs kommer etter inntak — ikke før. Inntak er nett-tilknytning."},{"option_text":"Kun kurs uten inntak","reason":"Kurs uten inntak har ingen nett-tilknytning."},{"option_text":"PE → L direkte","reason":"PE og L direkte er kortslutning — ikke fordelingsrekkefølge."}],"rule":"Rekkefølge: inntak → måler → hovedvern → kurser.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'inntak-kurser'
    AND q.stem = 'Typisk rekkefølge fra nett er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/inntak-kurser/q1: Typisk rekkefølge fra nett er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Egen kurs med høyere vern/dimensjon

Hvorfor riktig svar er riktig
Komfyr har høy effekt og krever typisk egen kurs med høyere vern og kabeldimensjon — ofte tre faser. Delt kurs med lamper eller 6 A vern er utilstrekkelig.

Hva konseptet betyr
Store laster krever dedikert kurs dimensjonert for Ib. Komfyr kan trekke 20–32 A per fase. Egen kurs unngår overlast på andre forbrukere og muliggjør riktig vern. NEK 400 har krav til komfyrkurs.

Praktisk eksempel fra elektrikerfaget
Nytt kjøkken får 5G6 eller 5G10 komfyrkurs med B20/25 og egen automat. Aldri delt med belysning.

Typisk eksamensfelle
«Delt med lamper» og «6 A alltid» undervurderer komfyrlast. Komfyr = egen kurs, høyere dimensjon.

Hvorfor de andre svarene er feil
• Delt kurs med 10 lamper — Delt kurs med lamper gir overlastrisiko — komfyr trenger egen kurs.
• Ingen vern — Ingen vern er ulovlig — alltid vern på kurs.
• Kun 6 A vern alltid — 6 A vern er for lavt for komfyr — typisk B20/25 eller høyere.

Huskeregel
Komfyr = egen kurs, høyere vern/dimensjon.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Egen kurs med høyere vern/dimensjon","why_correct":"Komfyr har høy effekt og krever typisk egen kurs med høyere vern og kabeldimensjon — ofte tre faser. Delt kurs med lamper eller 6 A vern er utilstrekkelig.","concept":"Store laster krever dedikert kurs dimensjonert for Ib. Komfyr kan trekke 20–32 A per fase. Egen kurs unngår overlast på andre forbrukere og muliggjør riktig vern. NEK 400 har krav til komfyrkurs.","practical":"Nytt kjøkken får 5G6 eller 5G10 komfyrkurs med B20/25 og egen automat. Aldri delt med belysning.","exam_trap":"«Delt med lamper» og «6 A alltid» undervurderer komfyrlast. Komfyr = egen kurs, høyere dimensjon.","wrong_options":[{"option_text":"Delt kurs med 10 lamper","reason":"Delt kurs med lamper gir overlastrisiko — komfyr trenger egen kurs."},{"option_text":"Ingen vern","reason":"Ingen vern er ulovlig — alltid vern på kurs."},{"option_text":"Kun 6 A vern alltid","reason":"6 A vern er for lavt for komfyr — typisk B20/25 eller høyere."}],"rule":"Komfyr = egen kurs, høyere vern/dimensjon.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'inntak-kurser'
    AND q.stem = 'Komfyr har typisk:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/inntak-kurser/q2: Komfyr har typisk:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dimensjonere vern og kabel

Hvorfor riktig svar er riktig
Belastningsstrøm Ib brukes til å dimensjonere vern og kabel — beregnet fra P/U og samtidighetsfaktor. Det er ikke for kabel farge, målerplassering eller antall stikk uten belastningsberegning.

Hva konseptet betyr
Ib er strømmen kretsen faktisk belastes med under normal drift. Grunnregel Iz ≥ In ≥ Ib. Beregning: Ib = P/(√3×U×cos φ) for trefase, Ib = P/U for enfase. Samtidighet reduserer Ib ved mange kurser.

Praktisk eksempel fra elektrikerfaget
Komfyr 7,4 kW enfase: Ib = 7400/230 ≈ 32 A — krever B32 og 5G6. Stue med lamper og TV: Ib beregnes med samtidighet.

Typisk eksamensfelle
Farge, plassering og antall stikk uten beregning er distraktorer. Ib = dimensjonering av vern og kabel.

Hvorfor de andre svarene er feil
• Bestemme farge på kabelisolasjon — Kabel farge følger standard — Ib styrer dimensjon, ikke farge.
• Beregne målerens visuelle plassering — Målerplassering er installasjonsvalg — ikke Ib-beregning.
• Fastsette antall stikk uten belastning — Antall stikk krever Ib-beregning for total last — ikke fastsettelse uten belastning.

Huskeregel
Ib = belastningsstrøm → dimensjoner vern og kabel.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Dimensjonere vern og kabel","why_correct":"Belastningsstrøm Ib brukes til å dimensjonere vern og kabel — beregnet fra P/U og samtidighetsfaktor. Det er ikke for kabel farge, målerplassering eller antall stikk uten belastningsberegning.","concept":"Ib er strømmen kretsen faktisk belastes med under normal drift. Grunnregel Iz ≥ In ≥ Ib. Beregning: Ib = P/(√3×U×cos φ) for trefase, Ib = P/U for enfase. Samtidighet reduserer Ib ved mange kurser.","practical":"Komfyr 7,4 kW enfase: Ib = 7400/230 ≈ 32 A — krever B32 og 5G6. Stue med lamper og TV: Ib beregnes med samtidighet.","exam_trap":"Farge, plassering og antall stikk uten beregning er distraktorer. Ib = dimensjonering av vern og kabel.","wrong_options":[{"option_text":"Bestemme farge på kabelisolasjon","reason":"Kabel farge følger standard — Ib styrer dimensjon, ikke farge."},{"option_text":"Beregne målerens visuelle plassering","reason":"Målerplassering er installasjonsvalg — ikke Ib-beregning."},{"option_text":"Fastsette antall stikk uten belastning","reason":"Antall stikk krever Ib-beregning for total last — ikke fastsettelse uten belastning."}],"rule":"Ib = belastningsstrøm → dimensjoner vern og kabel.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'inntak-kurser'
    AND q.stem = 'Belastningsstrøm Ib brukes til:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/inntak-kurser/q3: Belastningsstrøm Ib brukes til:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Fordelingstavle

Hvorfor riktig svar er riktig
TN-C-S innebærer at PEN (kombinert jord/nøytral) splittes til N og PE i fordelingstavle — typisk norsk inntakssystem. Etter tavle er N og PE separat.

Hva konseptet betyr
TN-C-S: inntak har PEN. I tavle splittes PEN til N (nøytral) og PE (beskyttelsesjord). Fra tavle ut er systemet TN-S (separate N og PE). PEN splittes ikke i hver stikkontakt.

Praktisk eksempel fra elektrikerfaget
Inntakskabel 4G16 eller 5G16 har PEN. I tavle kobles PEN til N-skinne og PE-skinne via kortslutningsplate eller separat klemme. Montøren sjekker at PE aldri bærer arbeidsstrøm.

Typisk eksamensfelle
«Hver stikkontakt» og «aldri» er feil. Splitt skjer i tavle — standard norsk praksis.

Hvorfor de andre svarene er feil
• Hver stikkontakt — PEN splittes ikke i hver stikk — det skjer i fordelingstavle.
• Kun solcelle — Solcelle er irrelevant — TN-C-S gjelder inntak generelt.
• Aldri — TN-C-S splittes alltid i tavle i norsk praksis — ikke «aldri».

Huskeregel
TN-C-S: PEN splittes til N og PE i tavle.

Teorikobling
Inntak og kurser (installasjon/inntak-kurser)
THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/inntak-kurser/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Fordelingstavle","why_correct":"TN-C-S innebærer at PEN (kombinert jord/nøytral) splittes til N og PE i fordelingstavle — typisk norsk inntakssystem. Etter tavle er N og PE separat.","concept":"TN-C-S: inntak har PEN. I tavle splittes PEN til N (nøytral) og PE (beskyttelsesjord). Fra tavle ut er systemet TN-S (separate N og PE). PEN splittes ikke i hver stikkontakt.","practical":"Inntakskabel 4G16 eller 5G16 har PEN. I tavle kobles PEN til N-skinne og PE-skinne via kortslutningsplate eller separat klemme. Montøren sjekker at PE aldri bærer arbeidsstrøm.","exam_trap":"«Hver stikkontakt» og «aldri» er feil. Splitt skjer i tavle — standard norsk praksis.","wrong_options":[{"option_text":"Hver stikkontakt","reason":"PEN splittes ikke i hver stikk — det skjer i fordelingstavle."},{"option_text":"Kun solcelle","reason":"Solcelle er irrelevant — TN-C-S gjelder inntak generelt."},{"option_text":"Aldri","reason":"TN-C-S splittes alltid i tavle i norsk praksis — ikke «aldri»."}],"rule":"TN-C-S: PEN splittes til N og PE i tavle.","theory":{"lesson_slug":"installasjon/inntak-kurser","lesson_title":"Inntak og kurser","theory_ref":"THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'inntak-kurser'
    AND q.stem = 'TN-C-S innebærer at PEN splittes til N og PE i:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/inntak-kurser/q4: TN-C-S innebærer at PEN splittes til N og PE i:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feilstrømvei og beskyttelse mot farlig spenning på kapsling

Hvorfor riktig svar er riktig
Formål med jording (PE) er feilstrømvei og beskyttelse mot farlig spenning på kapslinger — ved jordfeil fører PE strøm til jord og utløser vern. PE erstatter ikke RCD; øker ikke spenning i N; reduserer ikke kabel uten beregning.

Hva konseptet betyr
PE skaper lavimpedans vei for feilstrøm. Metallkapslinger kobles til PE — ved isolasjonssvikt utløses vern før person berører spenningssatt kapsling. Utjevner potensial. Komplementerer RCD, erstatter ikke.

Praktisk eksempel fra elektrikerfaget
Vaskemaskin kobles med L, N og PE. Ved jordfeil i motor går strøm via PE — automat/RCD utløser. Montøren verifiserer PE-kontinuitet.

Typisk eksamensfelle
«Erstatte RCD» og «redusere kabel» forveksler PEs rolle. PE = feilstrømvei og kapslingsbeskyttelse.

Hvorfor de andre svarene er feil
• Øke spenningen i nøytralleder — PE øker ikke spenning i nøytral — den fører feilstrøm til jord.
• Erstatte jordfeilvern fullt ut — PE erstatter ikke jordfeilvern — begge er nødvendige i TN.
• Redusere kabeldimensjon uten beregning — PE reduserer ikke kabeldimensjon — dimensjonering følger Ib og Iz.

Huskeregel
PE = feilstrømvei + beskyttelse mot spenning på kapsling.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Feilstrømvei og beskyttelse mot farlig spenning på kapsling","why_correct":"Formål med jording (PE) er feilstrømvei og beskyttelse mot farlig spenning på kapslinger — ved jordfeil fører PE strøm til jord og utløser vern. PE erstatter ikke RCD; øker ikke spenning i N; reduserer ikke kabel uten beregning.","concept":"PE skaper lavimpedans vei for feilstrøm. Metallkapslinger kobles til PE — ved isolasjonssvikt utløses vern før person berører spenningssatt kapsling. Utjevner potensial. Komplementerer RCD, erstatter ikke.","practical":"Vaskemaskin kobles med L, N og PE. Ved jordfeil i motor går strøm via PE — automat/RCD utløser. Montøren verifiserer PE-kontinuitet.","exam_trap":"«Erstatte RCD» og «redusere kabel» forveksler PEs rolle. PE = feilstrømvei og kapslingsbeskyttelse.","wrong_options":[{"option_text":"Øke spenningen i nøytralleder","reason":"PE øker ikke spenning i nøytral — den fører feilstrøm til jord."},{"option_text":"Erstatte jordfeilvern fullt ut","reason":"PE erstatter ikke jordfeilvern — begge er nødvendige i TN."},{"option_text":"Redusere kabeldimensjon uten beregning","reason":"PE reduserer ikke kabeldimensjon — dimensjonering følger Ib og Iz."}],"rule":"PE = feilstrømvei + beskyttelse mot spenning på kapsling.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'jording-potential'
    AND q.stem = 'Formål med jording (PE) er:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/jording-potential/q1: Formål med jording (PE) er:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ledende deler for å unngå potensialforskjell

Hvorfor riktig svar er riktig
Potentialutjevning kobler ledende deler (rør, kummer, armaturer) for å unngå potensialforskjell ved feil — alt på samme potensial reduserer sjokkrisko. Det er ikke kobling av L-L eller L-N.

Hva konseptet betyr
Ved feil kan ledende deler få spenning. Utjevning binder dem til PE slik at potensialforskjell mellom f.eks. dusjarmatur og rør er minimal. Supplerende og hovedutjevning.

Praktisk eksempel fra elektrikerfaget
I bad kobles rør, dusjstang og eventuelt badekar til utjevningsskinne og PE. Montøren måler kontinuitet mellom deler.

Typisk eksamensfelle
«Kun fase og fase» og «kun N og L» forveksler utjevning med strømkobling. Utjevning = ledende deler til samme potensial.

Hvorfor de andre svarene er feil
• Kun fase og fase — Fase og fase er strømforsyning — ikke potentialutjevning.
• Kun N og L — N og L er arbeidsledere — utjevning kobler ledende deler til PE.
• Ingenting — Utjevning kobler definitivt — «ingenting» er feil.

Huskeregel
Potentialutjevning = koble ledende deler, unngå potensialforskjell.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"Ledende deler for å unngå potensialforskjell","why_correct":"Potentialutjevning kobler ledende deler (rør, kummer, armaturer) for å unngå potensialforskjell ved feil — alt på samme potensial reduserer sjokkrisko. Det er ikke kobling av L-L eller L-N.","concept":"Ved feil kan ledende deler få spenning. Utjevning binder dem til PE slik at potensialforskjell mellom f.eks. dusjarmatur og rør er minimal. Supplerende og hovedutjevning.","practical":"I bad kobles rør, dusjstang og eventuelt badekar til utjevningsskinne og PE. Montøren måler kontinuitet mellom deler.","exam_trap":"«Kun fase og fase» og «kun N og L» forveksler utjevning med strømkobling. Utjevning = ledende deler til samme potensial.","wrong_options":[{"option_text":"Kun fase og fase","reason":"Fase og fase er strømforsyning — ikke potentialutjevning."},{"option_text":"Kun N og L","reason":"N og L er arbeidsledere — utjevning kobler ledende deler til PE."},{"option_text":"Ingenting","reason":"Utjevning kobler definitivt — «ingenting» er feil."}],"rule":"Potentialutjevning = koble ledende deler, unngå potensialforskjell.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'jording-potential'
    AND q.stem = 'Potentialutjevning kobler:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/jording-potential/q2: Potentialutjevning kobler:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PE/PEN til transformator

Hvorfor riktig svar er riktig
I TN-system returnerer feilstrøm via PE/PEN til transformatorens jordede nøytralpunkt — det er derfor «TN» (Terra, jordet nøytral). Ikke via luft, isolasjon eller batteri.

Hva konseptet betyr
TN: nøytral er jordet ved transformator. Ved jordfeil går strøm L → feil → PE/PEN → N → transformator. Loop må ha lav impedans for rask utkobling. Forskjell TN-C, TN-S, TN-C-S.

Praktisk eksempel fra elektrikerfaget
Ved jordfeil i komfyr går strøm via PE til tavle, videre via PEN/N til transformator — B20 utløser. Montøren forstår returvei ved feilsøking.

Typisk eksamensfelle
Luft, isolasjon og batteri er absurde returveier. TN = jord tilbake via PE/PEN.

Hvorfor de andre svarene er feil
• Kun luft — Feilstrøm returnerer ikke via luft — den trenger ledende vei.
• Kun isolasjon — Isolasjon hindrer strøm — ikke returvei.
• Kun batteri — Batteri er ikke del av nettjordingsystemet.

Huskeregel
TN: feilstrøm retur via PE/PEN til transformator.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"PE/PEN til transformator","why_correct":"I TN-system returnerer feilstrøm via PE/PEN til transformatorens jordede nøytralpunkt — det er derfor «TN» (Terra, jordet nøytral). Ikke via luft, isolasjon eller batteri.","concept":"TN: nøytral er jordet ved transformator. Ved jordfeil går strøm L → feil → PE/PEN → N → transformator. Loop må ha lav impedans for rask utkobling. Forskjell TN-C, TN-S, TN-C-S.","practical":"Ved jordfeil i komfyr går strøm via PE til tavle, videre via PEN/N til transformator — B20 utløser. Montøren forstår returvei ved feilsøking.","exam_trap":"Luft, isolasjon og batteri er absurde returveier. TN = jord tilbake via PE/PEN.","wrong_options":[{"option_text":"Kun luft","reason":"Feilstrøm returnerer ikke via luft — den trenger ledende vei."},{"option_text":"Kun isolasjon","reason":"Isolasjon hindrer strøm — ikke returvei."},{"option_text":"Kun batteri","reason":"Batteri er ikke del av nettjordingsystemet."}],"rule":"TN: feilstrøm retur via PE/PEN til transformator.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'jording-potential'
    AND q.stem = 'I TN-system kommer jord tilbake via:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/jording-potential/q3: I TN-system kommer jord tilbake via:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Aldri brytes for å «fikse» jordfeil

Hvorfor riktig svar er riktig
PE-leder skal aldri brytes for å «fikse» jordfeil — brudd fjerner feilstrømvei og kan gjøre kapslinger livsfarlige. PE skal aldri fjernes, byttes med N eller brukes som fase.

Hva konseptet betyr
Å bryte PE for å stoppe RCD-utløsning er livsfarlig juks. RCD utløser av god grunn — feilen må repareres. PE er permanent del av sikkerhetssystemet. Forveksling PE/N er forbudt.

Praktisk eksempel fra elektrikerfaget
Huseier som klapper ut PE for å unngå RCD-utløsning utsetter seg for dødelig spenning på vaskemaskinkapsling. Montøren reparerer isolasjonsfeil — aldri bryter PE.

Typisk eksamensfelle
«Alltid fjernes» og «byttes med N» er direkte farlige. PE skal aldri brytes som løsning.

Hvorfor de andre svarene er feil
• Alltid fjernes — PE skal aldri fjernes — det er obligatorisk sikkerhetsleder.
• Byttes med N — PE og N skal aldri byttes — forskjellige funksjoner.
• Kun brukes som fase — PE skal aldri brukes som fase — det er beskyttelsesjord.

Huskeregel
PE skal aldri brytes for å «fikse» jordfeil.

Teorikobling
Jording og potentialutjevning (installasjon/jording-potential)
THEORY_EXPANDED_PHASE1.md § jording-potential',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/jording-potential/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Aldri brytes for å «fikse» jordfeil","why_correct":"PE-leder skal aldri brytes for å «fikse» jordfeil — brudd fjerner feilstrømvei og kan gjøre kapslinger livsfarlige. PE skal aldri fjernes, byttes med N eller brukes som fase.","concept":"Å bryte PE for å stoppe RCD-utløsning er livsfarlig juks. RCD utløser av god grunn — feilen må repareres. PE er permanent del av sikkerhetssystemet. Forveksling PE/N er forbudt.","practical":"Huseier som klapper ut PE for å unngå RCD-utløsning utsetter seg for dødelig spenning på vaskemaskinkapsling. Montøren reparerer isolasjonsfeil — aldri bryter PE.","exam_trap":"«Alltid fjernes» og «byttes med N» er direkte farlige. PE skal aldri brytes som løsning.","wrong_options":[{"option_text":"Alltid fjernes","reason":"PE skal aldri fjernes — det er obligatorisk sikkerhetsleder."},{"option_text":"Byttes med N","reason":"PE og N skal aldri byttes — forskjellige funksjoner."},{"option_text":"Kun brukes som fase","reason":"PE skal aldri brukes som fase — det er beskyttelsesjord."}],"rule":"PE skal aldri brytes for å «fikse» jordfeil.","theory":{"lesson_slug":"installasjon/jording-potential","lesson_title":"Jording og potentialutjevning","theory_ref":"THEORY_EXPANDED_PHASE1.md § jording-potential","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'jording-potential'
    AND q.stem = 'PE-leder skal:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/jording-potential/q4: PE-leder skal:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Belastning og forlegning

Hvorfor riktig svar er riktig
Kabeldimensjon velges etter belastning (Ib) og forlegning (installasjonsmetode som påvirker Iz) — ikke farge, verktøymerke eller lengde uten strøm. NEK 400 tabeller gir Iz.

Hva konseptet betyr
Kabeldimensjon (mm²) bestemmer strømføringsevne Iz. Forlegning (i rør, på kabelbro, i isolasjon) reduserer eller øker Iz. Ib fra belastning styrer minimum. Regel Iz ≥ In ≥ Ib.

Praktisk eksempel fra elektrikerfaget
Stuekurs 16 A i rør i vegg: 3G2,5 har Iz tilstrekkelig. Komfyr 32 A: 5G6. Montøren slår opp Iz i NEK 400 etter forlegning.

Typisk eksamensfelle
Farge, merke og lengde uten strøm er distraktorer. Dimensjon = belastning + forlegning.

Hvorfor de andre svarene er feil
• Kun farge — Kabel farge er standardisert — ikke dimensjoneringsgrunnlag.
• Kun merke på verktøy — Verktøymerke påvirker ikke kabelvalg.
• Kun lengde uten strøm — Lengde alene uten strøm gir ikke dimensjon — Ib og Iz styrer.

Huskeregel
Kabeldimensjon etter belastning (Ib) og forlegning (Iz).

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Belastning og forlegning","why_correct":"Kabeldimensjon velges etter belastning (Ib) og forlegning (installasjonsmetode som påvirker Iz) — ikke farge, verktøymerke eller lengde uten strøm. NEK 400 tabeller gir Iz.","concept":"Kabeldimensjon (mm²) bestemmer strømføringsevne Iz. Forlegning (i rør, på kabelbro, i isolasjon) reduserer eller øker Iz. Ib fra belastning styrer minimum. Regel Iz ≥ In ≥ Ib.","practical":"Stuekurs 16 A i rør i vegg: 3G2,5 har Iz tilstrekkelig. Komfyr 32 A: 5G6. Montøren slår opp Iz i NEK 400 etter forlegning.","exam_trap":"Farge, merke og lengde uten strøm er distraktorer. Dimensjon = belastning + forlegning.","wrong_options":[{"option_text":"Kun farge","reason":"Kabel farge er standardisert — ikke dimensjoneringsgrunnlag."},{"option_text":"Kun merke på verktøy","reason":"Verktøymerke påvirker ikke kabelvalg."},{"option_text":"Kun lengde uten strøm","reason":"Lengde alene uten strøm gir ikke dimensjon — Ib og Iz styrer."}],"rule":"Kabeldimensjon etter belastning (Ib) og forlegning (Iz).","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'kabel-dimensjonering'
    AND q.stem = 'Kabeldimensjon velges blant annet etter:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/kabel-dimensjonering/q1: Kabeldimensjon velges blant annet etter:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 3 ledere, 2,5 mm²

Hvorfor riktig svar er riktig
3G2,5 betyr 3 ledere med 2,5 mm² tverrsnitt — standard kabelmerking i Norge. G = jord (grønngul), tallet = antall ledere, 2,5 = mm². Ikke kW, volt, ampere eller meter.

Hva konseptet betyr
Kabelmerking: antall ledere + G (med jord) + tverrsnitt. 3G2,5 = L, N, PE med 2,5 mm². 5G6 = tre faser + N + PE med 6 mm². Vanlig for stikkontaktkurser.

Praktisk eksempel fra elektrikerfaget
Montøren bestiller 3G2,5 for stuekurs — tre ledere, 2,5 mm². Komfyr får 5G6 eller 5G10. Merking leses på kabeldrum og i prosjekt.

Typisk eksamensfelle
3 kW, 3 V, 3 kurs forveksles med 3 ledere. G2,5 = 3 ledere, 2,5 mm².

Hvorfor de andre svarene er feil
• 3 kW, 2,5 timer — 3 kW og 2,5 timer er effekt og tid — ikke kabelmerking.
• 3 V, 2,5 A — 3 V og 2,5 A er spenning og strøm — ikke kabelbetegnelse.
• 3 kurs, 2,5 m — 3 kurs og 2,5 m er antall kurser og lengde — ikke standard merking.

Huskeregel
3G2,5 = 3 ledere, 2,5 mm² tverrsnitt.

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"3 ledere, 2,5 mm²","why_correct":"3G2,5 betyr 3 ledere med 2,5 mm² tverrsnitt — standard kabelmerking i Norge. G = jord (grønngul), tallet = antall ledere, 2,5 = mm². Ikke kW, volt, ampere eller meter.","concept":"Kabelmerking: antall ledere + G (med jord) + tverrsnitt. 3G2,5 = L, N, PE med 2,5 mm². 5G6 = tre faser + N + PE med 6 mm². Vanlig for stikkontaktkurser.","practical":"Montøren bestiller 3G2,5 for stuekurs — tre ledere, 2,5 mm². Komfyr får 5G6 eller 5G10. Merking leses på kabeldrum og i prosjekt.","exam_trap":"3 kW, 3 V, 3 kurs forveksles med 3 ledere. G2,5 = 3 ledere, 2,5 mm².","wrong_options":[{"option_text":"3 kW, 2,5 timer","reason":"3 kW og 2,5 timer er effekt og tid — ikke kabelmerking."},{"option_text":"3 V, 2,5 A","reason":"3 V og 2,5 A er spenning og strøm — ikke kabelbetegnelse."},{"option_text":"3 kurs, 2,5 m","reason":"3 kurs og 2,5 m er antall kurser og lengde — ikke standard merking."}],"rule":"3G2,5 = 3 ledere, 2,5 mm² tverrsnitt.","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'kabel-dimensjonering'
    AND q.stem = '3G2,5 betyr:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/kabel-dimensjonering/q2: 3G2,5 betyr:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Iz ≥ In ≥ Ib (forenklet)

Hvorfor riktig svar er riktig
Grunnregel for dimensjonering: Iz ≥ In ≥ Ib — kabelens strømføringsevne minst like stor som vernets nominelle strøm, som minst dekker belastningsstrømmen. Forenklet men fundamental.

Hva konseptet betyr
Iz fra NEK 400 tabell etter forlegning. In = automatmerking (B16 = 16 A). Ib = beregnet laststrøm. Kabel må tåle In; vern må beskytte kabel og tillate Ib. Koordinert valg.

Praktisk eksempel fra elektrikerfaget
Stue Ib=14 A: velg B16 (In=16), 3G2,5 med Iz≥20 A. Alt koordinert. Montøren dokumenterer valg i kursfortegnelse.

Typisk eksamensfelle
«Minst mulig kabel» og «størst vern uten kontroll» er farlige snarveier. Iz ≥ In ≥ Ib er grunnregelen.

Hvorfor de andre svarene er feil
• Kabel alltid minst mulig — Minst mulig kabel uten beregning gir overoppheting.
• Vern alltid størst mulig uten kontroll — Størst vern uten kontroll gir dårlig kabelbeskyttelse.
• Ingen regler — Det finnes klare regler — Iz ≥ In ≥ Ib.

Huskeregel
Dimensjonering: Iz ≥ In ≥ Ib.

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Iz ≥ In ≥ Ib (forenklet)","why_correct":"Grunnregel for dimensjonering: Iz ≥ In ≥ Ib — kabelens strømføringsevne minst like stor som vernets nominelle strøm, som minst dekker belastningsstrømmen. Forenklet men fundamental.","concept":"Iz fra NEK 400 tabell etter forlegning. In = automatmerking (B16 = 16 A). Ib = beregnet laststrøm. Kabel må tåle In; vern må beskytte kabel og tillate Ib. Koordinert valg.","practical":"Stue Ib=14 A: velg B16 (In=16), 3G2,5 med Iz≥20 A. Alt koordinert. Montøren dokumenterer valg i kursfortegnelse.","exam_trap":"«Minst mulig kabel» og «størst vern uten kontroll» er farlige snarveier. Iz ≥ In ≥ Ib er grunnregelen.","wrong_options":[{"option_text":"Kabel alltid minst mulig","reason":"Minst mulig kabel uten beregning gir overoppheting."},{"option_text":"Vern alltid størst mulig uten kontroll","reason":"Størst vern uten kontroll gir dårlig kabelbeskyttelse."},{"option_text":"Ingen regler","reason":"Det finnes klare regler — Iz ≥ In ≥ Ib."}],"rule":"Dimensjonering: Iz ≥ In ≥ Ib.","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'kabel-dimensjonering'
    AND q.stem = 'Grunnregel for dimensjonering:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/kabel-dimensjonering/q3: Grunnregel for dimensjonering:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Overoppheting og brannfare

Hvorfor riktig svar er riktig
For liten kabel ved høy strøm gir overoppheting og brannfare — lederen tåler ikke termisk belastning. I²R-tap blir varme. Kabel må dimensjoneres for Ib og forlegning.

Hva konseptet betyr
Kabel har maksimal strøm den kan føre uten overoppheting — avhengig av tverrsnitt og forlegning. Overbelastning over tid øker temperatur, svekker isolasjon, kan antenne. Vern skal utløse, men undersized kabel er farlig.

Praktisk eksempel fra elektrikerfaget
1,5 mm² kabel på 20 A last overopphetes — isolasjon smelter, brannfare. Montøren oppgraderer til 2,5 mm² og B16.

Typisk eksamensfelle
«Lavere risiko» og «bedre isolasjon» er feil. For liten kabel = overoppheting, ikke forbedring.

Hvorfor de andre svarene er feil
• Lavere risiko — Overoppheting øker risiko — ikke senker den.
• Bedre isolasjon alltid — Overoppheting svekker isolasjon — forbedrer den ikke.
• Ingen effekt — For liten kabel har stor effekt — termisk skade og brann.

Huskeregel
For liten kabel + høy strøm = overoppheting/brannfare.

Teorikobling
Kabel og dimensjonering (grunnlag) (installasjon/kabel-dimensjonering)
THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/kabel-dimensjonering/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Overoppheting og brannfare","why_correct":"For liten kabel ved høy strøm gir overoppheting og brannfare — lederen tåler ikke termisk belastning. I²R-tap blir varme. Kabel må dimensjoneres for Ib og forlegning.","concept":"Kabel har maksimal strøm den kan føre uten overoppheting — avhengig av tverrsnitt og forlegning. Overbelastning over tid øker temperatur, svekker isolasjon, kan antenne. Vern skal utløse, men undersized kabel er farlig.","practical":"1,5 mm² kabel på 20 A last overopphetes — isolasjon smelter, brannfare. Montøren oppgraderer til 2,5 mm² og B16.","exam_trap":"«Lavere risiko» og «bedre isolasjon» er feil. For liten kabel = overoppheting, ikke forbedring.","wrong_options":[{"option_text":"Lavere risiko","reason":"Overoppheting øker risiko — ikke senker den."},{"option_text":"Bedre isolasjon alltid","reason":"Overoppheting svekker isolasjon — forbedrer den ikke."},{"option_text":"Ingen effekt","reason":"For liten kabel har stor effekt — termisk skade og brann."}],"rule":"For liten kabel + høy strøm = overoppheting/brannfare.","theory":{"lesson_slug":"installasjon/kabel-dimensjonering","lesson_title":"Kabel og dimensjonering (grunnlag)","theory_ref":"THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'kabel-dimensjonering'
    AND q.stem = 'For liten kabel ved høy strøm gir:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/kabel-dimensjonering/q4: For liten kabel ved høy strøm gir:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Vern nærmest feilen løser ut først

Hvorfor riktig svar er riktig
Selektivitet betyr at vern nærmest feilen løser ut først — lokal utkobling minimerer påvirkning. Hele anlegget skal ikke slås ut ved feil på én kurs.

Hva konseptet betyr
Vern hierarki: hovedvern → undervern → gruppevern. Ved feil skal lavest nivå med tilstrekkelig beskyttelse utløse først. Tid- og strømselektivitet. Koordinering ved prosjektering.

Praktisk eksempel fra elektrikerfaget
Kortslutning på stuekurs — kun B16 for stue utløser, ikke hovedvern eller alle RCD-grupper. Montøren velger vern med selektivitet i mente.

Typisk eksamensfelle
«Hele anlegget alltid» og «ingen vern» er motsatt av selektivitet. Lokal utkobling er målet.

Hvorfor de andre svarene er feil
• Hele anlegget alltid slås ut — Hele anlegget ut uten selektivitet — dårlig prosjektering.
• Ingen vern noensinne løser ut — Vern skal løse ut ved feil — selektivitet styrer hvilket.
• Kun hovedvern brukes — Kun hovedvern gir ingen lokal beskyttelse.

Huskeregel
Selektivitet = vern nærmest feilen løser først.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q1","sort_in_lesson":1,"micro_lesson":{"correct_answer":"Vern nærmest feilen løser ut først","why_correct":"Selektivitet betyr at vern nærmest feilen løser ut først — lokal utkobling minimerer påvirkning. Hele anlegget skal ikke slås ut ved feil på én kurs.","concept":"Vern hierarki: hovedvern → undervern → gruppevern. Ved feil skal lavest nivå med tilstrekkelig beskyttelse utløse først. Tid- og strømselektivitet. Koordinering ved prosjektering.","practical":"Kortslutning på stuekurs — kun B16 for stue utløser, ikke hovedvern eller alle RCD-grupper. Montøren velger vern med selektivitet i mente.","exam_trap":"«Hele anlegget alltid» og «ingen vern» er motsatt av selektivitet. Lokal utkobling er målet.","wrong_options":[{"option_text":"Hele anlegget alltid slås ut","reason":"Hele anlegget ut uten selektivitet — dårlig prosjektering."},{"option_text":"Ingen vern noensinne løser ut","reason":"Vern skal løse ut ved feil — selektivitet styrer hvilket."},{"option_text":"Kun hovedvern brukes","reason":"Kun hovedvern gir ingen lokal beskyttelse."}],"rule":"Selektivitet = vern nærmest feilen løser først.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'vern-selektivitet'
    AND q.stem = 'Selektivitet betyr at:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/vern-selektivitet/q1: Selektivitet betyr at:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 30 mA bør løse ut først

Hvorfor riktig svar er riktig
Ved selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD skal 30 mA løse ut først ved jordfeil på kurs — lokal utkobling. 300 mA er tregere/høyere terskel for brannbeskyttelse.

Hva konseptet betyr
Selektivitet i RCD: gruppe-RCD (30 mA) følsommere og nærmere forbruker. Hoved-RCD (300 mA) som backup. Ved jordfeil på én kurs utløser 30 mA — ikke hele huset via 300 mA med mindre feilen er før gruppe-RCD.

Praktisk eksempel fra elektrikerfaget
Jordfeil på vaskemaskin — 30 mA RCD for vaskerom utløser, øvrige kurser forblir på. Montøren forstår hierarki ved feilsøking.

Typisk eksamensfelle
«300 mA alltid slår ut alle» ignorerer selektivitet. 30 mA gruppe skal gripe inn først ved lokal jordfeil.

Hvorfor de andre svarene er feil
• 300 mA alltid slår ut alle kurser uten unntak — 300 mA skal ikke alltid slå ut alle ved lokal jordfeil — 30 mA gruppe først.
• Ingen av vernene skal løse ut — Vern skal løse ut ved jordfeil — spørsmålet handler om rekkefølge.
• Begge vernene permanent deaktiveres — Deaktivering er ikke løsning — selektivitet krever riktig opplegg.

Huskeregel
Selektiv RCD: 30 mA gruppe løser først ved kursfeil.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q2","sort_in_lesson":2,"micro_lesson":{"correct_answer":"30 mA bør løse ut først","why_correct":"Ved selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD skal 30 mA løse ut først ved jordfeil på kurs — lokal utkobling. 300 mA er tregere/høyere terskel for brannbeskyttelse.","concept":"Selektivitet i RCD: gruppe-RCD (30 mA) følsommere og nærmere forbruker. Hoved-RCD (300 mA) som backup. Ved jordfeil på én kurs utløser 30 mA — ikke hele huset via 300 mA med mindre feilen er før gruppe-RCD.","practical":"Jordfeil på vaskemaskin — 30 mA RCD for vaskerom utløser, øvrige kurser forblir på. Montøren forstår hierarki ved feilsøking.","exam_trap":"«300 mA alltid slår ut alle» ignorerer selektivitet. 30 mA gruppe skal gripe inn først ved lokal jordfeil.","wrong_options":[{"option_text":"300 mA alltid slår ut alle kurser uten unntak","reason":"300 mA skal ikke alltid slå ut alle ved lokal jordfeil — 30 mA gruppe først."},{"option_text":"Ingen av vernene skal løse ut","reason":"Vern skal løse ut ved jordfeil — spørsmålet handler om rekkefølge."},{"option_text":"Begge vernene permanent deaktiveres","reason":"Deaktivering er ikke løsning — selektivitet krever riktig opplegg."}],"rule":"Selektiv RCD: 30 mA gruppe løser først ved kursfeil.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'vern-selektivitet'
    AND q.stem = 'Typisk selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD gir ved jordfeil på kurs at:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/vern-selektivitet/q2: Typisk selektivt opplegg med 30 mA gruppe-RCD og 300 mA hove...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Brann, utilsiktede utløsninger eller dårlig beskyttelse

Hvorfor riktig svar er riktig
Feil vernvalg kan gi brann (for stort vern, kabel ikke beskyttet), utilsiktede utløsninger (for lite vern) eller dårlig beskyttelse. Koordinering mellom vern, kabel og last er nødvendig.

Hva konseptet betyr
Vern må matche kabel Iz og belastning Ib. Feil kurve (B vs C) kan gi feil utløsning. Manglende RCD gir ingen jordfeilbeskyttelse. Koordinering med OV og selektivitet.

Praktisk eksempel fra elektrikerfaget
B16 på 1,5 mm² lang kurs med 18 A last — vern utløser ikke, kabel overopphetes. Montøren velger riktig vern og kabel.

Typisk eksamensfelle
«Lavere energiforbruk» og «automatisk bedre selektivitet» er feil. Feil vern gir sikkerhetsproblemer.

Hvorfor de andre svarene er feil
• Alltid lavere energiforbruk — Feil vern gir ikke lavere energiforbruk — det gir sikkerhetsrisiko.
• Automatisk bedre selektivitet — Selektivitet krever bevisst koordinering — ikke automatisk.
• Unngåelse av all termisk belastning — Feil vern øker termisk risiko — unngår ikke belastning.

Huskeregel
Feil vern = brann, feilutløsning eller dårlig beskyttelse.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q3","sort_in_lesson":3,"micro_lesson":{"correct_answer":"Brann, utilsiktede utløsninger eller dårlig beskyttelse","why_correct":"Feil vernvalg kan gi brann (for stort vern, kabel ikke beskyttet), utilsiktede utløsninger (for lite vern) eller dårlig beskyttelse. Koordinering mellom vern, kabel og last er nødvendig.","concept":"Vern må matche kabel Iz og belastning Ib. Feil kurve (B vs C) kan gi feil utløsning. Manglende RCD gir ingen jordfeilbeskyttelse. Koordinering med OV og selektivitet.","practical":"B16 på 1,5 mm² lang kurs med 18 A last — vern utløser ikke, kabel overopphetes. Montøren velger riktig vern og kabel.","exam_trap":"«Lavere energiforbruk» og «automatisk bedre selektivitet» er feil. Feil vern gir sikkerhetsproblemer.","wrong_options":[{"option_text":"Alltid lavere energiforbruk","reason":"Feil vern gir ikke lavere energiforbruk — det gir sikkerhetsrisiko."},{"option_text":"Automatisk bedre selektivitet","reason":"Selektivitet krever bevisst koordinering — ikke automatisk."},{"option_text":"Unngåelse av all termisk belastning","reason":"Feil vern øker termisk risiko — unngår ikke belastning."}],"rule":"Feil vern = brann, feilutløsning eller dårlig beskyttelse.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'vern-selektivitet'
    AND q.stem = 'Feil vernvalg kan gi:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/vern-selektivitet/q3: Feil vernvalg kan gi:...';
  END IF;

  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Beskytter hele tavle/inntak

Hvorfor riktig svar er riktig
Hovedvern beskytter hele tavle/inntak — før gruppevern som beskytter enkeltkurser. Hierarki: nett → hovedvern → gruppevern → forbruker.

Hva konseptet betyr
Hovedvern (hovedsikring/automat) har høyere In enn gruppevern og beskytter hele fordelingen. Gruppevern beskytter én kurs. Ved total overbelastning eller kortslutning før fordeling kan hovedvern utløse.

Praktisk eksempel fra elektrikerfaget
Tavle med hovedbryter B25 og gruppevern B10/B16/B20 — hovedvern beskytter alt, gruppevern hver kurs. Ved kortslutning på én kurs utløser gruppevern først (selektivitet).

Typisk eksamensfelle
«Kun én lampe» og «kun PE» forveksler hovedvern med gruppevern. Hovedvern = hele tavle/inntak.

Hvorfor de andre svarene er feil
• Kun én lampe — Én lampe er én forbruker — gruppevern, ikke hovedvern.
• Kun PE — PE er jordleder — ikke vern.
• Kun data — Datakurs har gruppevern — hovedvern beskytter hele tavlen.

Huskeregel
Hovedvern = beskytter hele tavle/inntak.

Teorikobling
Vern og selektivitet (intro) (installasjon/vern-selektivitet)
THEORY_EXPANDED_PHASE1.md § vern-selektivitet',
    metadata = '{"phase":1,"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"installasjon/vern-selektivitet/q4","sort_in_lesson":4,"micro_lesson":{"correct_answer":"Beskytter hele tavle/inntak","why_correct":"Hovedvern beskytter hele tavle/inntak — før gruppevern som beskytter enkeltkurser. Hierarki: nett → hovedvern → gruppevern → forbruker.","concept":"Hovedvern (hovedsikring/automat) har høyere In enn gruppevern og beskytter hele fordelingen. Gruppevern beskytter én kurs. Ved total overbelastning eller kortslutning før fordeling kan hovedvern utløse.","practical":"Tavle med hovedbryter B25 og gruppevern B10/B16/B20 — hovedvern beskytter alt, gruppevern hver kurs. Ved kortslutning på én kurs utløser gruppevern først (selektivitet).","exam_trap":"«Kun én lampe» og «kun PE» forveksler hovedvern med gruppevern. Hovedvern = hele tavle/inntak.","wrong_options":[{"option_text":"Kun én lampe","reason":"Én lampe er én forbruker — gruppevern, ikke hovedvern."},{"option_text":"Kun PE","reason":"PE er jordleder — ikke vern."},{"option_text":"Kun data","reason":"Datakurs har gruppevern — hovedvern beskytter hele tavlen."}],"rule":"Hovedvern = beskytter hele tavle/inntak.","theory":{"lesson_slug":"installasjon/vern-selektivitet","lesson_title":"Vern og selektivitet (intro)","theory_ref":"THEORY_EXPANDED_PHASE1.md § vern-selektivitet","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  FROM public.lessons l
  JOIN public.modules m ON m.id = l.module_id
  WHERE q.lesson_id = l.id
    AND m.slug = 'installasjon'
    AND l.slug = 'vern-selektivitet'
    AND q.stem = 'Hovedvern vs gruppevern — hovedvern:';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for installasjon/vern-selektivitet/q4: Hovedvern vs gruppevern — hovedvern:...';
  END IF;

END $$;

-- Verification
SELECT COUNT(*) AS v2_questions FROM public.questions WHERE metadata->>'content_version' = '2.0.0';
SELECT COUNT(*) AS with_micro_lesson FROM public.questions WHERE metadata->'micro_lesson' IS NOT NULL;
SELECT id, LEFT(stem, 50) AS stem, LENGTH(explanation) AS explanation_len, metadata->>'content_version' AS cv
FROM public.questions
WHERE metadata->>'phase' = '1'
ORDER BY metadata->>'seed_key'
LIMIT 5;