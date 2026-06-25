-- Phase 2 Jording micro-lesson explanations v1.0.0
-- Run AFTER phase2_jording_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_JORDING_V1.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_jording_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- jording-potentialutjevning/jording-formaal/J01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Bekrefte lav impedans i feilstrømsløyfe slik at vern kan utløse raskt ved jordfeil — ikke «måle jord» generelt

Hvorfor riktig svar er riktig
Målingen av 0,3 Ω mellom PE-klemme i stikk og PE-skinne i tavle verifiserer at beskyttelseslederen er kontinuerlig og har lav impedans hele veien. Det er nettopp denne feilstrømveien — fase → feil → PE → tilbake til jordpunkt — som gjør at automat B16 kan utløse raskt ved jordfeil. Målingen handler altså om feilstrømsløyfe og automatisk utkobling, ikke om generell «jordkvalitet» eller isolasjon.

Hva konseptet betyr
PE-kontinuitet og lav impedans i feilstrømsløyfe er grunnlaget for beskyttelse mot indirekte berøring i TN-anlegg. Ved isolasjonssvikt skal feilstrømmen finne vei tilbake via PE/PEN slik at vern utløser innen kravtid (NEK 400 kap. 411). Kontinuitetsmåling bekrefter at lederbanen er hel; loop impedance (Zs) bekrefter at total løkke er lav nok. Jordingsmotstand på elektrode alene sier lite om PE-banen i installasjonen.

Praktisk eksempel fra elektrikerfaget
Montøren har montert stikkontaktkurs og skal verifisere før overlevering etter FEL § 12. Han måler 0,3 Ω PE-kontinuitet og dokumenterer det i målerapporten — det bekrefter at grønn/gul leder er koblet riktig hele veien. Deretter måler han Zs på kursen for å bekrefte at B16 faktisk utløser ved jordfeil. Isolasjon L–PE er et separat steg som ikke erstattes av PE-kontinuitet.

⚠️ Typisk eksamensfelle
Mange velger «måle jordelektroden» fordi ordet «jording» står i spørsmålet. I TN-system er hovedreturveien via nettets jordede nøytral — PE-kontinuitet og sløyfeimpedans er det som verifiseres på kurs, ikke RA på spyd alene.

Hvorfor de andre svarene er feil
• Erstatte isolasjonsmåling L–PE — Isolasjonsmåling L–PE sjekker om det er lekkasje mellom fase og jord — et annet målepunkt enn PE-kontinuitet. Begge inngår i verifikasjon, men erstatter ikke hverandre.
• Dokumentere at PE har samme spenning som N under normal drift — At PE og N har samme potensial under normal drift er et systemtrekk i TN — det er ikke det montøren verifiserer med ohmmeter mellom stikk-PE og tavle-PE.
• Vise at jordelektroden alene har riktig motstand — Jordelektrodens motstand (RA) dokumenterer kontakt med jordmassen. PE-kontinuitet i installasjonen er en egen måling — elektrode alene bekrefter ikke kursens feilstrømvei.

Huskeregel
PE-kontinuitet + lav Zs = feilstrømvei for rask utkobling. Ikke forveksle med isolasjon eller RA.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Verifikasjonsscenario der montøren måler lav Ω mellom PE-punkter. Spørsmålet ber om hovedformål i forhold til jordingsfunksjonen — kandidaten skal koble målingen til feilstrømsløyfe og vernutløsning.
• Ord som avslører riktig svar: «PE-klemme», «PE-skinne», «kontinuitet», «lav impedans», «feilstrømsløyfe» og «automat utløser» peker mot feilstrømvei — ikke isolasjon eller elektrode alene.
• Distraktorer som ofte lurer: «Måle jord» uten kontekst frister til jordelektrode. «Erstatte isolasjonsmåling» blander to ulike verifikasjonssteg. «Samme spenning som N» er TN-systemtrekk, ikke måleformål.
• Slik eliminerer du feil svar: Steg 1: Målingen er mellom to PE-punkter — det er kontinuitet/sløyfe, ikke isolasjon. Steg 2: Strikk jordelektrode alene. Steg 3: Strikk N-potensial. Steg 4: Velg feilstrømsløyfe for rask vernutløsning.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J01","sort_in_lesson":1,"question_id":"J01","micro_lesson":{"correct_answer":"Bekrefte lav impedans i feilstrømsløyfe slik at vern kan utløse raskt ved jordfeil — ikke «måle jord» generelt","why_correct":"Målingen av 0,3 Ω mellom PE-klemme i stikk og PE-skinne i tavle verifiserer at beskyttelseslederen er kontinuerlig og har lav impedans hele veien. Det er nettopp denne feilstrømveien — fase → feil → PE → tilbake til jordpunkt — som gjør at automat B16 kan utløse raskt ved jordfeil. Målingen handler altså om feilstrømsløyfe og automatisk utkobling, ikke om generell «jordkvalitet» eller isolasjon.","concept":"PE-kontinuitet og lav impedans i feilstrømsløyfe er grunnlaget for beskyttelse mot indirekte berøring i TN-anlegg. Ved isolasjonssvikt skal feilstrømmen finne vei tilbake via PE/PEN slik at vern utløser innen kravtid (NEK 400 kap. 411). Kontinuitetsmåling bekrefter at lederbanen er hel; loop impedance (Zs) bekrefter at total løkke er lav nok. Jordingsmotstand på elektrode alene sier lite om PE-banen i installasjonen.","practical":"Montøren har montert stikkontaktkurs og skal verifisere før overlevering etter FEL § 12. Han måler 0,3 Ω PE-kontinuitet og dokumenterer det i målerapporten — det bekrefter at grønn/gul leder er koblet riktig hele veien. Deretter måler han Zs på kursen for å bekrefte at B16 faktisk utløser ved jordfeil. Isolasjon L–PE er et separat steg som ikke erstattes av PE-kontinuitet.","exam_trap":"Mange velger «måle jordelektroden» fordi ordet «jording» står i spørsmålet. I TN-system er hovedreturveien via nettets jordede nøytral — PE-kontinuitet og sløyfeimpedans er det som verifiseres på kurs, ikke RA på spyd alene.","wrong_options":[{"option_text":"Erstatte isolasjonsmåling L–PE","reason":"Isolasjonsmåling L–PE sjekker om det er lekkasje mellom fase og jord — et annet målepunkt enn PE-kontinuitet. Begge inngår i verifikasjon, men erstatter ikke hverandre."},{"option_text":"Dokumentere at PE har samme spenning som N under normal drift","reason":"At PE og N har samme potensial under normal drift er et systemtrekk i TN — det er ikke det montøren verifiserer med ohmmeter mellom stikk-PE og tavle-PE."},{"option_text":"Vise at jordelektroden alene har riktig motstand","reason":"Jordelektrodens motstand (RA) dokumenterer kontakt med jordmassen. PE-kontinuitet i installasjonen er en egen måling — elektrode alene bekrefter ikke kursens feilstrømvei."}],"rule":"PE-kontinuitet + lav Zs = feilstrømvei for rask utkobling. Ikke forveksle med isolasjon eller RA.","exam_strategy":{"look_for":"Verifikasjonsscenario der montøren måler lav Ω mellom PE-punkter. Spørsmålet ber om hovedformål i forhold til jordingsfunksjonen — kandidaten skal koble målingen til feilstrømsløyfe og vernutløsning.","keywords":"«PE-klemme», «PE-skinne», «kontinuitet», «lav impedans», «feilstrømsløyfe» og «automat utløser» peker mot feilstrømvei — ikke isolasjon eller elektrode alene.","traps":"«Måle jord» uten kontekst frister til jordelektrode. «Erstatte isolasjonsmåling» blander to ulike verifikasjonssteg. «Samme spenning som N» er TN-systemtrekk, ikke måleformål.","elimination":"Steg 1: Målingen er mellom to PE-punkter — det er kontinuitet/sløyfe, ikke isolasjon. Steg 2: Strikk jordelektrode alene. Steg 3: Strikk N-potensial. Steg 4: Velg feilstrømsløyfe for rask vernutløsning."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J01 (J01)';
  END IF;

  -- jording-potentialutjevning/jording-formaal/J02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PE er del av feilbeskyttelsessystemet og skal føre feilstrøm — funksjonsjord er for drift/EMC og erstatter ikke PE

Hvorfor riktig svar er riktig
Beskyttelsesjord (PE) er en integrert del av feilbeskyttelsessystemet og skal føre feilstrøm tilbake slik at vern utløser og kapsling holdes på lavt potensial. Funksjonsjord brukes til driftformål som EMC, skjerming og signalreferanse — den har ikke samme sikkerhetsfunksjon og skal ikke erstatte PE. På ELE3030 handler nesten alle jordspørsmål om PE, ikke funksjonsjord.

Hva konseptet betyr
PE og funksjonsjord kan fysisk eksistere som separate ledere eller være adskilt i utstyr, men de har ulike roller i regelverket. PE er obligatorisk for klasse I-utstyr og kobles til jordingsanlegget via PE-skinne. Funksjonsjord skal normalt være adskilt fra PE i normal drift for å unngå at støy og signalstrøm forstyrrer feilbeskyttelsen. I bolig er de sjelden «samme leder» — selv om farge kan forveksles.

Praktisk eksempel fra elektrikerfaget
Montøren kobler dataskjermet kabel med skjerm (funksjonsjord) og komfyr med PE i samme rom. Skjermen kobles etter produsentens EMC-anvisning — den erstatter ikke komfyr-PE til PE-skinne. Ved verifikasjon måler han PE-kontinuitet på komfyren, ikke skjermlederens funksjon.

⚠️ Typisk eksamensfelle
«Alt som heter jord er det samme» er den vanligste feilen. Kandidater velger at PE og funksjonsjord «alltid er samme leder i bolig» — eller at stort tverrsnitt gjør funksjonsjord til godkjent PE.

Hvorfor de andre svarene er feil
• PE og funksjonsjord er alltid samme leder i bolig — I bolig skilles PE og funksjonsjord — de er ikke automatisk samme fysiske leder. Skjerm og støyjord har driftformål, ikke feilbeskyttelsesfunksjon.
• Funksjonsjord kan brukes som PE hvis tverrsnittet er stort nok — Tverrsnitt alene gjør ikke funksjonsjord til godkjent PE. PE må være en definert beskyttelsesleder i systemet — funksjonsjord skal ikke brukes som erstatning.
• PE brukes kun i IT-system — aldri i TN — PE brukes i alle TN-systemer, inkludert norske boliger. Påstanden om at PE kun finnes i IT er grunnleggende feil — IT har PE, men annen feilstrategi.

Huskeregel
PE = feilbeskyttelse + feilstrømvei. Funksjonsjord = drift/EMC — erstatter aldri PE.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål som ber om å skille PE fra funksjonsjord. Kandidaten skal kjenne sikkerhetsfunksjon vs. driftformål og at de ikke er utbyttbare.
• Ord som avslører riktig svar: «feilbeskyttelsessystem», «føre feilstrøm», «drift/EMC», «erstatter ikke PE» er nøkkelformuleringer i riktig svar.
• Distraktorer som ofte lurer: «Alltid samme leder i bolig» høres praktisk ut. «Stort tverrsnitt = OK som PE» appellerer til dimensjonering uten funksjon. «PE kun i IT» forveksler systemtyper.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet skiller to jordtyper — finn sikkerhetsfunksjon vs. drift. Steg 2: Strikk «alltid samme leder». Steg 3: Strikk tverrsnittsargument. Steg 4: Strikk IT-påstand. Steg 5: Velg PE som feilbeskyttelse.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J02","sort_in_lesson":2,"question_id":"J02","micro_lesson":{"correct_answer":"PE er del av feilbeskyttelsessystemet og skal føre feilstrøm — funksjonsjord er for drift/EMC og erstatter ikke PE","why_correct":"Beskyttelsesjord (PE) er en integrert del av feilbeskyttelsessystemet og skal føre feilstrøm tilbake slik at vern utløser og kapsling holdes på lavt potensial. Funksjonsjord brukes til driftformål som EMC, skjerming og signalreferanse — den har ikke samme sikkerhetsfunksjon og skal ikke erstatte PE. På ELE3030 handler nesten alle jordspørsmål om PE, ikke funksjonsjord.","concept":"PE og funksjonsjord kan fysisk eksistere som separate ledere eller være adskilt i utstyr, men de har ulike roller i regelverket. PE er obligatorisk for klasse I-utstyr og kobles til jordingsanlegget via PE-skinne. Funksjonsjord skal normalt være adskilt fra PE i normal drift for å unngå at støy og signalstrøm forstyrrer feilbeskyttelsen. I bolig er de sjelden «samme leder» — selv om farge kan forveksles.","practical":"Montøren kobler dataskjermet kabel med skjerm (funksjonsjord) og komfyr med PE i samme rom. Skjermen kobles etter produsentens EMC-anvisning — den erstatter ikke komfyr-PE til PE-skinne. Ved verifikasjon måler han PE-kontinuitet på komfyren, ikke skjermlederens funksjon.","exam_trap":"«Alt som heter jord er det samme» er den vanligste feilen. Kandidater velger at PE og funksjonsjord «alltid er samme leder i bolig» — eller at stort tverrsnitt gjør funksjonsjord til godkjent PE.","wrong_options":[{"option_text":"PE og funksjonsjord er alltid samme leder i bolig","reason":"I bolig skilles PE og funksjonsjord — de er ikke automatisk samme fysiske leder. Skjerm og støyjord har driftformål, ikke feilbeskyttelsesfunksjon."},{"option_text":"Funksjonsjord kan brukes som PE hvis tverrsnittet er stort nok","reason":"Tverrsnitt alene gjør ikke funksjonsjord til godkjent PE. PE må være en definert beskyttelsesleder i systemet — funksjonsjord skal ikke brukes som erstatning."},{"option_text":"PE brukes kun i IT-system — aldri i TN","reason":"PE brukes i alle TN-systemer, inkludert norske boliger. Påstanden om at PE kun finnes i IT er grunnleggende feil — IT har PE, men annen feilstrategi."}],"rule":"PE = feilbeskyttelse + feilstrømvei. Funksjonsjord = drift/EMC — erstatter aldri PE.","exam_strategy":{"look_for":"Konseptspørsmål som ber om å skille PE fra funksjonsjord. Kandidaten skal kjenne sikkerhetsfunksjon vs. driftformål og at de ikke er utbyttbare.","keywords":"«feilbeskyttelsessystem», «føre feilstrøm», «drift/EMC», «erstatter ikke PE» er nøkkelformuleringer i riktig svar.","traps":"«Alltid samme leder i bolig» høres praktisk ut. «Stort tverrsnitt = OK som PE» appellerer til dimensjonering uten funksjon. «PE kun i IT» forveksler systemtyper.","elimination":"Steg 1: Spørsmålet skiller to jordtyper — finn sikkerhetsfunksjon vs. drift. Steg 2: Strikk «alltid samme leder». Steg 3: Strikk tverrsnittsargument. Steg 4: Strikk IT-påstand. Steg 5: Velg PE som feilbeskyttelse."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J02 (J02)';
  END IF;

  -- jording-potentialutjevning/jording-formaal/J03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PE er koblet som N — arbeidsstrøm kan gå i beskyttelsesleder; ved brudd i N kan kapsling bli spenningssatt

Hvorfor riktig svar er riktig
PE og N har samme potensial i normal drift i TN, men helt forskjellig funksjon: N bærer planlagt arbeidsstrøm, PE skal kun føre feilstrøm. Når grønn/gul leder kobles til N-klemme, kan arbeidsstrøm flyte i beskyttelseslederen — og ved brudd i N kan kapsling bli spenningssatt via PE. Dette er en alvorlig systemfeil som forstyrrer både MCB og RCD.

Hva konseptet betyr
Feilkobling PE→N er en av de farligste feilene montøren kan gjøre, fordi utstyret «fungerer» i normal drift. Ved jordfeil blir feilstrømveien uforutsigbar — feilstrømmen kan bli for liten til rask MCB-utløsning. Ved N-brudd kan spenning fra L via last overføres til PE og alt tilkoblet beskyttelsesjord. NEK 400 kap. 54 og FEL § 20–21 forutsetter korrekt lederfunksjon.

Praktisk eksempel fra elektrikerfaget
Montøren oppdager at komfyrens grønn/gul leder sitter i N-klemme «fordi det er jordet uansett». Riktig handling: koble PE til PE-klemme, mål kontinuitet og Zs, dokumenter i verifikasjonsrapport. Komfyren skal aldri kreve IT-system — det er et distraktor-argument.

⚠️ Typisk eksamensfelle
«TN har felles jordpunkt, så det spiller ingen rolle» er klassisk feil. Samme potensial betyr ikke samme funksjon — PE skal aldri bære arbeidsstrøm.

Hvorfor de andre svarene er feil
• Komfyr krever alltid IT-system — Komfyr krever ikke IT-system. Klasse I-utstyr i TN-anlegg skal ha korrekt PE — systemvalg endres ikke av feilkobling.
• 5G6 kan ikke brukes til komfyr — kun 3G2,5 — 5G6 er et gyldig kabelvalg for komfyr — spørsmålet handler om lederfunksjon, ikke tverrsnitt. Dimensjonering er et distraktor-tema.
• Feilen er ufarlig fordi TN har felles jordpunkt — At TN har felles jordpunkt gjør feilen ikke ufarlig — tvert imot skjuler det feilen i normal drift og gir farlige tilstander ved N-brudd eller jordfeil.

Huskeregel
PE → PE-klemme. N → N-klemme. Aldri bytt — samme potensial ≠ samme funksjon.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der grønn/gul leder er koblet til N-klemme med begrunnelsen «det er jordet uansett». Kandidaten skal identifisere arbeidsstrøm i PE og fare ved N-brudd.
• Ord som avslører riktig svar: «PE koblet som N», «arbeidsstrøm i beskyttelsesleder», «N-brudd», «kapsling spenningssatt» er fasitmarkører.
• Distraktorer som ofte lurer: «Ufarlig i TN» er den vanligste feilforståelsen. IT-krav og kabeldimensjon er irrelevante distraktorer som frister usikre kandidater.
• Slik eliminerer du feil svar: Steg 1: Grønn/gul i N-klemme = feilkobling uansett system. Steg 2: Strikk «ufarlig fordi TN». Steg 3: Strikk IT og kabeltype. Steg 4: Velg arbeidsstrøm i PE + fare ved N-brudd.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J03","sort_in_lesson":3,"question_id":"J03","micro_lesson":{"correct_answer":"PE er koblet som N — arbeidsstrøm kan gå i beskyttelsesleder; ved brudd i N kan kapsling bli spenningssatt","why_correct":"PE og N har samme potensial i normal drift i TN, men helt forskjellig funksjon: N bærer planlagt arbeidsstrøm, PE skal kun føre feilstrøm. Når grønn/gul leder kobles til N-klemme, kan arbeidsstrøm flyte i beskyttelseslederen — og ved brudd i N kan kapsling bli spenningssatt via PE. Dette er en alvorlig systemfeil som forstyrrer både MCB og RCD.","concept":"Feilkobling PE→N er en av de farligste feilene montøren kan gjøre, fordi utstyret «fungerer» i normal drift. Ved jordfeil blir feilstrømveien uforutsigbar — feilstrømmen kan bli for liten til rask MCB-utløsning. Ved N-brudd kan spenning fra L via last overføres til PE og alt tilkoblet beskyttelsesjord. NEK 400 kap. 54 og FEL § 20–21 forutsetter korrekt lederfunksjon.","practical":"Montøren oppdager at komfyrens grønn/gul leder sitter i N-klemme «fordi det er jordet uansett». Riktig handling: koble PE til PE-klemme, mål kontinuitet og Zs, dokumenter i verifikasjonsrapport. Komfyren skal aldri kreve IT-system — det er et distraktor-argument.","exam_trap":"«TN har felles jordpunkt, så det spiller ingen rolle» er klassisk feil. Samme potensial betyr ikke samme funksjon — PE skal aldri bære arbeidsstrøm.","wrong_options":[{"option_text":"Komfyr krever alltid IT-system","reason":"Komfyr krever ikke IT-system. Klasse I-utstyr i TN-anlegg skal ha korrekt PE — systemvalg endres ikke av feilkobling."},{"option_text":"5G6 kan ikke brukes til komfyr — kun 3G2,5","reason":"5G6 er et gyldig kabelvalg for komfyr — spørsmålet handler om lederfunksjon, ikke tverrsnitt. Dimensjonering er et distraktor-tema."},{"option_text":"Feilen er ufarlig fordi TN har felles jordpunkt","reason":"At TN har felles jordpunkt gjør feilen ikke ufarlig — tvert imot skjuler det feilen i normal drift og gir farlige tilstander ved N-brudd eller jordfeil."}],"rule":"PE → PE-klemme. N → N-klemme. Aldri bytt — samme potensial ≠ samme funksjon.","exam_strategy":{"look_for":"Scenario der grønn/gul leder er koblet til N-klemme med begrunnelsen «det er jordet uansett». Kandidaten skal identifisere arbeidsstrøm i PE og fare ved N-brudd.","keywords":"«PE koblet som N», «arbeidsstrøm i beskyttelsesleder», «N-brudd», «kapsling spenningssatt» er fasitmarkører.","traps":"«Ufarlig i TN» er den vanligste feilforståelsen. IT-krav og kabeldimensjon er irrelevante distraktorer som frister usikre kandidater.","elimination":"Steg 1: Grønn/gul i N-klemme = feilkobling uansett system. Steg 2: Strikk «ufarlig fordi TN». Steg 3: Strikk IT og kabeltype. Steg 4: Velg arbeidsstrøm i PE + fare ved N-brudd."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J03 (J03)';
  END IF;

  -- jording-potentialutjevning/jording-formaal/J04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Klasse I har bare grunnleggende isolasjon — ved feil trengs PE for feilstrømvei; klasse II har dobbelt/forsterket isolasjon uten PE-krav

Hvorfor riktig svar er riktig
Klasse I-utstyr har bare grunnleggende isolasjon — ved isolasjonssvikt trengs PE som feilstrømvei for automatisk utkobling og for å holde kapsling på lavt potensial. Klasse II har dobbelt eller forsterket isolasjon og skal normalt ikke kobles til PE med mindre produkt eller norm spesifikt krever det. Beskyttelsesklasse avgjør altså om PE er påkrevd — ikke «alt trenger jord».

Hva konseptet betyr
Beskyttelsesklasse er en produktegenskap som bestemmer hvilke tiltak som kreves i installasjonen. Klasse I: grunnleggende isolasjon + PE. Klasse II: dobbeltisolert — ingen PE-krav. Klasse III: SELV/PELV — annet prinsipp. På eksamen: «trenger stikkontakt PE?» avhenger av utstyrsklasse og romkrav — ikke av at «jording alltid er lurt».

Praktisk eksempel fra elektrikerfaget
Montøren monterer dobbeltisolert støvsuger (klasse II) uten PE-tilkobling — det er korrekt. Komfyr (klasse I) skal ha PE til klemme. Han sjekker merkeplaten og kobler etter klasse — ikke etter vane om at «alt skal jordes».

⚠️ Typisk eksamensfelle
«Alt elektrisk utstyr trenger jord» er den vanligste feilen. Kandidater velger at klasse II har «sterkere PE» eller at klasse I er unntatt FEL — begge er feil.

Hvorfor de andre svarene er feil
• Klasse II har sterkere PE enn klasse I — Klasse II har ikke «sterkere PE» — den har dobbeltisolert kapsling uten PE-krav. Det er et annet beskyttelsesprinsipp, ikke sterkere jordleder.
• Klasse I er unntatt FEL i bolig — Klasse I-utstyr er ikke unntatt FEL i bolig — tvert imot krever det korrekt PE som del av feilbeskyttelsen.
• Klasse II krever PEN i stedet for PE — PEN er et TN-systembegrep for inntak — det har ingenting med beskyttelsesklasse II å gjøre. Klasse II trenger normalt ikke PE.

Huskeregel
Klasse I = PE påkrevd. Klasse II = dobbeltisolert, normalt uten PE. Sjekk merkeplaten.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om hvorfor PE er obligatorisk for klasse I men normalt unødvendig for klasse II. Kandidaten skal kjenne beskyttelsesklasser og deres tilknytning til PE.
• Ord som avslører riktig svar: «grunnleggende isolasjon», «dobbelt/forsterket isolasjon», «feilstrømvei», «klasse II uten PE-krav» er nøkkelord.
• Distraktorer som ofte lurer: «Alt trenger jord» og «klasse II har sterkere PE» er klassiske feil. «Klasse I unntatt FEL» og «PEN i stedet for PE» er absurde distraktorer.
• Slik eliminerer du feil svar: Steg 1: Skille klasse I (trenger PE) fra klasse II (dobbeltisolert). Steg 2: Strikk «sterkere PE» og «unntatt FEL». Steg 3: Strikk PEN-påstand. Steg 4: Velg isolasjonsnivå som begrunnelse.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J04","sort_in_lesson":4,"question_id":"J04","micro_lesson":{"correct_answer":"Klasse I har bare grunnleggende isolasjon — ved feil trengs PE for feilstrømvei; klasse II har dobbelt/forsterket isolasjon uten PE-krav","why_correct":"Klasse I-utstyr har bare grunnleggende isolasjon — ved isolasjonssvikt trengs PE som feilstrømvei for automatisk utkobling og for å holde kapsling på lavt potensial. Klasse II har dobbelt eller forsterket isolasjon og skal normalt ikke kobles til PE med mindre produkt eller norm spesifikt krever det. Beskyttelsesklasse avgjør altså om PE er påkrevd — ikke «alt trenger jord».","concept":"Beskyttelsesklasse er en produktegenskap som bestemmer hvilke tiltak som kreves i installasjonen. Klasse I: grunnleggende isolasjon + PE. Klasse II: dobbeltisolert — ingen PE-krav. Klasse III: SELV/PELV — annet prinsipp. På eksamen: «trenger stikkontakt PE?» avhenger av utstyrsklasse og romkrav — ikke av at «jording alltid er lurt».","practical":"Montøren monterer dobbeltisolert støvsuger (klasse II) uten PE-tilkobling — det er korrekt. Komfyr (klasse I) skal ha PE til klemme. Han sjekker merkeplaten og kobler etter klasse — ikke etter vane om at «alt skal jordes».","exam_trap":"«Alt elektrisk utstyr trenger jord» er den vanligste feilen. Kandidater velger at klasse II har «sterkere PE» eller at klasse I er unntatt FEL — begge er feil.","wrong_options":[{"option_text":"Klasse II har sterkere PE enn klasse I","reason":"Klasse II har ikke «sterkere PE» — den har dobbeltisolert kapsling uten PE-krav. Det er et annet beskyttelsesprinsipp, ikke sterkere jordleder."},{"option_text":"Klasse I er unntatt FEL i bolig","reason":"Klasse I-utstyr er ikke unntatt FEL i bolig — tvert imot krever det korrekt PE som del av feilbeskyttelsen."},{"option_text":"Klasse II krever PEN i stedet for PE","reason":"PEN er et TN-systembegrep for inntak — det har ingenting med beskyttelsesklasse II å gjøre. Klasse II trenger normalt ikke PE."}],"rule":"Klasse I = PE påkrevd. Klasse II = dobbeltisolert, normalt uten PE. Sjekk merkeplaten.","exam_strategy":{"look_for":"Konseptspørsmål om hvorfor PE er obligatorisk for klasse I men normalt unødvendig for klasse II. Kandidaten skal kjenne beskyttelsesklasser og deres tilknytning til PE.","keywords":"«grunnleggende isolasjon», «dobbelt/forsterket isolasjon», «feilstrømvei», «klasse II uten PE-krav» er nøkkelord.","traps":"«Alt trenger jord» og «klasse II har sterkere PE» er klassiske feil. «Klasse I unntatt FEL» og «PEN i stedet for PE» er absurde distraktorer.","elimination":"Steg 1: Skille klasse I (trenger PE) fra klasse II (dobbeltisolert). Steg 2: Strikk «sterkere PE» og «unntatt FEL». Steg 3: Strikk PEN-påstand. Steg 4: Velg isolasjonsnivå som begrunnelse."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J04 (J04)';
  END IF;

  -- jording-potentialutjevning/jording-formaal/J05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Avvise — PE skal være intakt; finn og utbedre lekkasje/isolasjonssvikt, ikke fjern feilstrømvei

Hvorfor riktig svar er riktig
RCD som utløser jevnlig signaliserer lekkasje eller isolasjonssvikt — riktig respons er feilsøking og utbedring, aldri å fjerne PE. PE er obligatorisk beskyttelse mot indirekte berøring i TN-anlegg; uten den kan kapsling forbli spenningssatt selv om RCD ikke utløser. Å fjerne jordleder er livsfarlig og i strid med FEL og NEK 400.

Hva konseptet betyr
RCD og PE utfyller hverandre — de erstatter ikke hverandre. RCD oppdager differanse mellom strøm inn og ut på L/N (typisk 30 mA). PE sikrer feilstrømvei for indirekte berøring og lar MCB utløse ved høy feilstrøm. FEL § 21 krever jordfeilvern der relevant — det løser ikke PE-kravet. Å bytte til 300 mA RCD eller koble PE til N maskerer feilen uten å utbedre den.

Praktisk eksempel fra elektrikerfaget
Huseier på vaskekjøkken ber montøren «fjerne jordlederen» fordi RCD plager. Montøren avviser, finner lekkasje i vaskemaskin eller fuktighet i stikk, utbedrer feilen og tester RCD på nytt. Dokumentasjon i henhold til FEL § 12 — aldri muntlig avtale om å fjerne sikkerhet.

⚠️ Typisk eksamensfelle
«Koble PE til N så forsvinner utløsningen» appellerer fordi det «løser problemet» — men det er en farlig feilkobling som skjuler lekkasje og bryter TN-C-S-prinsippet.

Hvorfor de andre svarene er feil
• Fjern PE midlertidig og dokumenter muntlig til eier — Midlertidig fjerning av PE uten dokumentasjon er ulovlig og livsfarlig. Muntlig avtale med eier endrer ikke FEL-krav — feilsøk og utbedring er eneste forsvarlige vei.
• Bytt RCD til 300 mA i stedet for å finne feil — Bytte til 300 mA RCD reduserer personbeskyttelse drastisk og løser ikke isolasjonssvikten. 30 mA er typisk krav i våtrom/nasjon — ikke noe man «oppgraderer bort» for komfort.
• Koble PE til N i stikkontakten — da forsvinner utløsningen permanent — PE koblet til N i stikk er farlig feilkobling — utløsningen stopper, men arbeidsstrøm kan flyte i PE og kapsling kan bli spenningssatt ved N-brudd.

Huskeregel
RCD utløser = finn feilen. Aldri fjern PE. Aldri koble PE til N. RCD erstatter ikke PE.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Etikk-/sikkerhetsscenario der kunde ber om å deaktivere beskyttelse. Kandidaten skal velge feilsøk og utbedring — avvise alle snarveier som fjerner PE eller maskerer feil.
• Ord som avslører riktig svar: «Avvise», «PE intakt», «finn lekkasje», «isolasjonssvikt», «ikke fjern feilstrømvei» er fasitmarkører.
• Distraktorer som ofte lurer: «Koble PE til N» løser utløsning — men er farlig. «300 mA i stedet» høres teknisk ut. «Muntlig dokumentasjon» er aldri akseptabelt for sikkerhetskompromiss.
• Slik eliminerer du feil svar: Steg 1: Kunden ber om å fjerne sikkerhet — alltid avvis. Steg 2: Strikk midlertidig PE-fjerning og RCD-byttet. Steg 3: Strikk PE→N. Steg 4: Velg feilsøk og utbedring.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J05","sort_in_lesson":5,"question_id":"J05","micro_lesson":{"correct_answer":"Avvise — PE skal være intakt; finn og utbedre lekkasje/isolasjonssvikt, ikke fjern feilstrømvei","why_correct":"RCD som utløser jevnlig signaliserer lekkasje eller isolasjonssvikt — riktig respons er feilsøking og utbedring, aldri å fjerne PE. PE er obligatorisk beskyttelse mot indirekte berøring i TN-anlegg; uten den kan kapsling forbli spenningssatt selv om RCD ikke utløser. Å fjerne jordleder er livsfarlig og i strid med FEL og NEK 400.","concept":"RCD og PE utfyller hverandre — de erstatter ikke hverandre. RCD oppdager differanse mellom strøm inn og ut på L/N (typisk 30 mA). PE sikrer feilstrømvei for indirekte berøring og lar MCB utløse ved høy feilstrøm. FEL § 21 krever jordfeilvern der relevant — det løser ikke PE-kravet. Å bytte til 300 mA RCD eller koble PE til N maskerer feilen uten å utbedre den.","practical":"Huseier på vaskekjøkken ber montøren «fjerne jordlederen» fordi RCD plager. Montøren avviser, finner lekkasje i vaskemaskin eller fuktighet i stikk, utbedrer feilen og tester RCD på nytt. Dokumentasjon i henhold til FEL § 12 — aldri muntlig avtale om å fjerne sikkerhet.","exam_trap":"«Koble PE til N så forsvinner utløsningen» appellerer fordi det «løser problemet» — men det er en farlig feilkobling som skjuler lekkasje og bryter TN-C-S-prinsippet.","wrong_options":[{"option_text":"Fjern PE midlertidig og dokumenter muntlig til eier","reason":"Midlertidig fjerning av PE uten dokumentasjon er ulovlig og livsfarlig. Muntlig avtale med eier endrer ikke FEL-krav — feilsøk og utbedring er eneste forsvarlige vei."},{"option_text":"Bytt RCD til 300 mA i stedet for å finne feil","reason":"Bytte til 300 mA RCD reduserer personbeskyttelse drastisk og løser ikke isolasjonssvikten. 30 mA er typisk krav i våtrom/nasjon — ikke noe man «oppgraderer bort» for komfort."},{"option_text":"Koble PE til N i stikkontakten — da forsvinner utløsningen permanent","reason":"PE koblet til N i stikk er farlig feilkobling — utløsningen stopper, men arbeidsstrøm kan flyte i PE og kapsling kan bli spenningssatt ved N-brudd."}],"rule":"RCD utløser = finn feilen. Aldri fjern PE. Aldri koble PE til N. RCD erstatter ikke PE.","exam_strategy":{"look_for":"Etikk-/sikkerhetsscenario der kunde ber om å deaktivere beskyttelse. Kandidaten skal velge feilsøk og utbedring — avvise alle snarveier som fjerner PE eller maskerer feil.","keywords":"«Avvise», «PE intakt», «finn lekkasje», «isolasjonssvikt», «ikke fjern feilstrømvei» er fasitmarkører.","traps":"«Koble PE til N» løser utløsning — men er farlig. «300 mA i stedet» høres teknisk ut. «Muntlig dokumentasjon» er aldri akseptabelt for sikkerhetskompromiss.","elimination":"Steg 1: Kunden ber om å fjerne sikkerhet — alltid avvis. Steg 2: Strikk midlertidig PE-fjerning og RCD-byttet. Steg 3: Strikk PE→N. Steg 4: Velg feilsøk og utbedring."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J05 (J05)';
  END IF;

  -- jording-potentialutjevning/jording-formaal/J06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: De supplerer hverandre — PE gir feilstrømvei; RCD oppdager differanse/lekkasje — RCD erstatter ikke PE

Hvorfor riktig svar er riktig
PE og RCD supplerer hverandre i TN-anlegg: PE gir definert feilstrømvei og holder kapsling på lavt potensial, mens RCD oppdager lekkasje og differansestrøm raskt. RCD erstatter ikke PE — uten riktig PE kan kapsling forbli spenningssatt ved feil som gir for liten differanse til å utløse RCD. FEL § 21 krever jordfeilvern der relevant, uavhengig av PE.

Hva konseptet betyr
To lag beskyttelse: automatisk utkobling via MCB (krever PE for feilstrøm i TN) og tilleggsvern via RCD (30 mA der krav). RCD måler summen L/N — den erstatter ikke lavimpedans returvei. Ved indirekte berøring trengs både at spenning fjernes raskt (RCD/MCB) og at systemet er korrekt koblet (PE). «RCD = slipper PE» er en av de vanligste eksamensfallene.

Praktisk eksempel fra elektrikerfaget
Montøren monterer RCD 30 mA på våtromskurs — men PE skal fortsatt føres til alle stikk og fast utstyr. Ved verifikasjon måler han både RCD-funksjon (testknapp/instrument) og PE-kontinuitet. RCD alene gir ikke grønt lys for hele feilbeskyttelsen.

⚠️ Typisk eksamensfelle
«RCD gjør PE overflødig» velges fordi mange opplever at RCD «tar seg av jordfeil». RCD oppdager lekkasje — PE er fortsatt obligatorisk feilstrømvei i TN.

Hvorfor de andre svarene er feil
• RCD gjør PE overflødig i alle kurser — RCD gjør PE ikke overflødig — i TN er PE obligatorisk uansett RCD. RCD er tillegg, ikke erstatning for feilstrømvei.
• PE er kun nødvendig der det ikke finnes RCD — PE er nødvendig i alle relevante TN-kurser — ikke bare der RCD mangler. Kravene er parallelle, ikke enten/eller.
• RCD krever at N og PE er koblet sammen i hver stikkontakt — N og PE skal aldri kobles sammen i stikkontakt etter splitt — det bryter TN-C-S og er farlig, uavhengig av RCD.

Huskeregel
PE + RCD = begge. RCD erstatter aldri PE. MCB trenger PE for feilstrøm i TN.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om forholdet PE–RCD. Kandidaten skal vite at de utfyller hverandre og at «RCD erstatter PE» er feil.
• Ord som avslører riktig svar: «supplerer hverandre», «PE gir feilstrømvei», «RCD oppdager differanse», «RCD erstatter ikke PE» er nøkkelformuleringer.
• Distraktorer som ofte lurer: «RCD gjør PE overflødig» er hovedfellen. «PE kun uten RCD» og «N+PE sammen i stikk» er også feil — men sjeldnere valgt.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet handler om PE vs. RCD — finn «supplerer». Steg 2: Strikk «RCD erstatter PE». Steg 3: Strikk «PE kun uten RCD». Steg 4: Strikk N–PE-kobling.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J06","sort_in_lesson":6,"question_id":"J06","micro_lesson":{"correct_answer":"De supplerer hverandre — PE gir feilstrømvei; RCD oppdager differanse/lekkasje — RCD erstatter ikke PE","why_correct":"PE og RCD supplerer hverandre i TN-anlegg: PE gir definert feilstrømvei og holder kapsling på lavt potensial, mens RCD oppdager lekkasje og differansestrøm raskt. RCD erstatter ikke PE — uten riktig PE kan kapsling forbli spenningssatt ved feil som gir for liten differanse til å utløse RCD. FEL § 21 krever jordfeilvern der relevant, uavhengig av PE.","concept":"To lag beskyttelse: automatisk utkobling via MCB (krever PE for feilstrøm i TN) og tilleggsvern via RCD (30 mA der krav). RCD måler summen L/N — den erstatter ikke lavimpedans returvei. Ved indirekte berøring trengs både at spenning fjernes raskt (RCD/MCB) og at systemet er korrekt koblet (PE). «RCD = slipper PE» er en av de vanligste eksamensfallene.","practical":"Montøren monterer RCD 30 mA på våtromskurs — men PE skal fortsatt føres til alle stikk og fast utstyr. Ved verifikasjon måler han både RCD-funksjon (testknapp/instrument) og PE-kontinuitet. RCD alene gir ikke grønt lys for hele feilbeskyttelsen.","exam_trap":"«RCD gjør PE overflødig» velges fordi mange opplever at RCD «tar seg av jordfeil». RCD oppdager lekkasje — PE er fortsatt obligatorisk feilstrømvei i TN.","wrong_options":[{"option_text":"RCD gjør PE overflødig i alle kurser","reason":"RCD gjør PE ikke overflødig — i TN er PE obligatorisk uansett RCD. RCD er tillegg, ikke erstatning for feilstrømvei."},{"option_text":"PE er kun nødvendig der det ikke finnes RCD","reason":"PE er nødvendig i alle relevante TN-kurser — ikke bare der RCD mangler. Kravene er parallelle, ikke enten/eller."},{"option_text":"RCD krever at N og PE er koblet sammen i hver stikkontakt","reason":"N og PE skal aldri kobles sammen i stikkontakt etter splitt — det bryter TN-C-S og er farlig, uavhengig av RCD."}],"rule":"PE + RCD = begge. RCD erstatter aldri PE. MCB trenger PE for feilstrøm i TN.","exam_strategy":{"look_for":"Konseptspørsmål om forholdet PE–RCD. Kandidaten skal vite at de utfyller hverandre og at «RCD erstatter PE» er feil.","keywords":"«supplerer hverandre», «PE gir feilstrømvei», «RCD oppdager differanse», «RCD erstatter ikke PE» er nøkkelformuleringer.","traps":"«RCD gjør PE overflødig» er hovedfellen. «PE kun uten RCD» og «N+PE sammen i stikk» er også feil — men sjeldnere valgt.","elimination":"Steg 1: Spørsmålet handler om PE vs. RCD — finn «supplerer». Steg 2: Strikk «RCD erstatter PE». Steg 3: Strikk «PE kun uten RCD». Steg 4: Strikk N–PE-kobling."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J06 (J06)';
  END IF;

  -- jording-potentialutjevning/jording-formaal/J07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PE skal være definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne — tilfeldig kapslingskontakt er ikke godkjent feilstrømvei

Hvorfor riktig svar er riktig
PE skal være en definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne i tavle — ikke tilfeldig kontakt via skruer eller kapsling. Metallkapsling på utendørs stikk skal jordes via grønn/gul leder med dokumentert kontinuitet, slik at feilstrøm ved isolasjonssvikt finner vei til vern. Mekanisk feste alene er ikke godkjent feilstrømvei.

Hva konseptet betyr
Beskyttelsesjord skal være kontrollert leder med merking, riktig tverrsnitt og verifiserbar kontinuitet (NEK 400 kap. 54). Kapsling jordes via PE-leder til PE-skinne — ikke via vannrør, skruer eller håp om kontakt. Utendørs stikk har samme jordingskrav som innendørs i TN — IP-klassifisering gjelder fukt, ikke fritak for PE.

Praktisk eksempel fra elektrikerfaget
Montøren monterer utendørs stikk med metalldeksel og kobler grønn/gul til egen PE-klemme — ikke bare lader kapslingen «jordes via skruene». Ved ferdigstillelse etter FEL § 12 måler han PE-kontinuitet fra stikk til tavle og sjekker at kapsling er koblet via leder.

⚠️ Typisk eksamensfelle
«Metallkapsling trenger aldri PE utendørs» eller «PE via vannrør» appellerer til feil erfaring. Utendørs stikk er ikke unntatt jordingskrav — tvert imot er fukt og berøring ekstra relevant.

Hvorfor de andre svarene er feil
• Metallkapsling trenger aldri PE utendørs — Metallkapsling utendørs skal jordes via PE — utendørs plassering endrer ikke jordingskravet. IP-klassifisering handler om fukt, ikke fritak for PE.
• PE kan kobles via vannrør i stedet — Vannrør som jordforbindelse er forbudt og upålitelig — PE skal være definert leder til PE-skinne, ikke tilfeldig rør.
• Utendørs stikk er unntatt jordingskrav i TN — Utendørs stikk i TN-anlegg har samme krav til PE som innendørs — det finnes ikke generelt unntak for jordingskrav utendørs.

Huskeregel
PE = definert leder til PE-skinne. Kapsling jordes via leder — ikke skruer, rør eller tilfeldig kontakt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der kunde spør hvorfor grønn/gul må til egen PE-klemme og ikke «bare kapslingen». Kandidaten skal forsvare definert, kontinuerlig beskyttelsesleder.
• Ord som avslører riktig svar: «definert, kontinuerlig beskyttelsesleder», «PE-skinne», «tilfeldig kapslingskontakt ikke godkjent», «verifiseres ved ferdigstillelse» peker mot riktig svar.
• Distraktorer som ofte lurer: «Aldri PE utendørs» og «PE via vannrør» er klassiske feil. «Utendørs unntatt jordingskrav» forveksler IP med PE.
• Slik eliminerer du feil svar: Steg 1: Metallkapsling = klasse I-prinsipp, trenger PE via leder. Steg 2: Strikk utendørs-unntak. Steg 3: Strikk vannrør. Steg 4: Velg definert leder til PE-skinne.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J07","sort_in_lesson":7,"question_id":"J07","micro_lesson":{"correct_answer":"PE skal være definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne — tilfeldig kapslingskontakt er ikke godkjent feilstrømvei","why_correct":"PE skal være en definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne i tavle — ikke tilfeldig kontakt via skruer eller kapsling. Metallkapsling på utendørs stikk skal jordes via grønn/gul leder med dokumentert kontinuitet, slik at feilstrøm ved isolasjonssvikt finner vei til vern. Mekanisk feste alene er ikke godkjent feilstrømvei.","concept":"Beskyttelsesjord skal være kontrollert leder med merking, riktig tverrsnitt og verifiserbar kontinuitet (NEK 400 kap. 54). Kapsling jordes via PE-leder til PE-skinne — ikke via vannrør, skruer eller håp om kontakt. Utendørs stikk har samme jordingskrav som innendørs i TN — IP-klassifisering gjelder fukt, ikke fritak for PE.","practical":"Montøren monterer utendørs stikk med metalldeksel og kobler grønn/gul til egen PE-klemme — ikke bare lader kapslingen «jordes via skruene». Ved ferdigstillelse etter FEL § 12 måler han PE-kontinuitet fra stikk til tavle og sjekker at kapsling er koblet via leder.","exam_trap":"«Metallkapsling trenger aldri PE utendørs» eller «PE via vannrør» appellerer til feil erfaring. Utendørs stikk er ikke unntatt jordingskrav — tvert imot er fukt og berøring ekstra relevant.","wrong_options":[{"option_text":"Metallkapsling trenger aldri PE utendørs","reason":"Metallkapsling utendørs skal jordes via PE — utendørs plassering endrer ikke jordingskravet. IP-klassifisering handler om fukt, ikke fritak for PE."},{"option_text":"PE kan kobles via vannrør i stedet","reason":"Vannrør som jordforbindelse er forbudt og upålitelig — PE skal være definert leder til PE-skinne, ikke tilfeldig rør."},{"option_text":"Utendørs stikk er unntatt jordingskrav i TN","reason":"Utendørs stikk i TN-anlegg har samme krav til PE som innendørs — det finnes ikke generelt unntak for jordingskrav utendørs."}],"rule":"PE = definert leder til PE-skinne. Kapsling jordes via leder — ikke skruer, rør eller tilfeldig kontakt.","exam_strategy":{"look_for":"Scenario der kunde spør hvorfor grønn/gul må til egen PE-klemme og ikke «bare kapslingen». Kandidaten skal forsvare definert, kontinuerlig beskyttelsesleder.","keywords":"«definert, kontinuerlig beskyttelsesleder», «PE-skinne», «tilfeldig kapslingskontakt ikke godkjent», «verifiseres ved ferdigstillelse» peker mot riktig svar.","traps":"«Aldri PE utendørs» og «PE via vannrør» er klassiske feil. «Utendørs unntatt jordingskrav» forveksler IP med PE.","elimination":"Steg 1: Metallkapsling = klasse I-prinsipp, trenger PE via leder. Steg 2: Strikk utendørs-unntak. Steg 3: Strikk vannrør. Steg 4: Velg definert leder til PE-skinne."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J07 (J07)';
  END IF;

  -- jording-potentialutjevning/jording-formaal/J08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feilstrøm: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator

Hvorfor riktig svar er riktig
Ved jordfeil i vaskemaskin (L til kapsling) i TN-C-S går feilstrømmen: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator. Denne lukkede veien gir høy nok feilstrøm til at vern utløser. Jordspyd alene er ikke hovedreturvei i TN — nettets jordede nøytral er.

Hva konseptet betyr
Feilstrømvei i TN-C-S er kort og effektiv fordi PE er koblet til nettets jordingspunkt via PEN (før splitt) og N/PE-system (etter splitt). Jordingsanlegg (spyd) kobles til HJK for utjevning og som del av jordingsanlegg — men feilretur går primært via nett, ikke «direkte i jorda» uten å passere vern. RCD oppdager ubalanse, men feilstrømmen flyter fortsatt via PE.

Praktisk eksempel fra elektrikerfaget
Vaskemaskin får jordfeil — montøren feilsøker med forståelse av strømvei: han måler ikke bare «jorda», men sjekker PE-kontinuitet, Zs og vernutløsning. Feilstrømmen skal utløse kursvern — hvis ikke, er Zs for høy eller PE brutt.

⚠️ Typisk eksamensfelle
«Feilstrøm går direkte i jordelektroden» er den vanligste feilen — kandidater tror jorda «tar strømmen» uten at den går tilbake til kilden via PEN/N.

Hvorfor de andre svarene er feil
• Feilstrøm går direkte i jordelektroden uten å passere vern — Feilstrøm går ikke «direkte i jordelektroden uten vern» — den lukker kretsen via PE/PEN til transformator slik at MCB/RCD kan utløse.
• Feilstrøm returnerer via avløpsrør til kommunalt vann — Avløpsrør er ikke feilstrømretur — det er en absurd distraktor. Feilstrøm følger definert PE/PEN-bane, ikke rørnett.
• Feilstrøm går kun via RCD-sensoren — ikke via PE — Feilstrøm går via PE — RCD-sensoren oppdager ubalanse, men strømveien er gjennom beskyttelsesleder, ikke «kun via RCD uten PE».

Huskeregel
TN jordfeil: L → kapsling → PE → PEN/N → trafo. Nett er returvei — ikke spyd alene.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario om strømvei ved jordfeil i TN-C-S. Kandidaten skal tegne/ beskrive feilstrøm via PE/PEN til nett — ikke «ned i jorda» eller via rør.
• Ord som avslører riktig svar: «fase → kapsling → PE → PE-skinne → PEN/inntak → jordpunkt» er eksakt feilstrømvei i TN-C-S.
• Distraktorer som ofte lurer: «Direkte i jordelektrode» er hovedfellen. «Via avløpsrør» er absurd men tester om kandidaten panikker. «Kun via RCD» forveksler deteksjon med strømvei.
• Slik eliminerer du feil svar: Steg 1: TN = retur via nett/PEN. Steg 2: Strikk «direkte i electrode». Steg 3: Strikk avløpsrør. Steg 4: Strikk «kun RCD». Steg 5: Velg PE → PEN → trafo.

Teorikobling
Formål med jording og beskyttelsesjord (jording-potentialutjevning/jording-formaal)
THEORY_JORDING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jording-formaal/J08","sort_in_lesson":8,"question_id":"J08","micro_lesson":{"correct_answer":"Feilstrøm: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator","why_correct":"Ved jordfeil i vaskemaskin (L til kapsling) i TN-C-S går feilstrømmen: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator. Denne lukkede veien gir høy nok feilstrøm til at vern utløser. Jordspyd alene er ikke hovedreturvei i TN — nettets jordede nøytral er.","concept":"Feilstrømvei i TN-C-S er kort og effektiv fordi PE er koblet til nettets jordingspunkt via PEN (før splitt) og N/PE-system (etter splitt). Jordingsanlegg (spyd) kobles til HJK for utjevning og som del av jordingsanlegg — men feilretur går primært via nett, ikke «direkte i jorda» uten å passere vern. RCD oppdager ubalanse, men feilstrømmen flyter fortsatt via PE.","practical":"Vaskemaskin får jordfeil — montøren feilsøker med forståelse av strømvei: han måler ikke bare «jorda», men sjekker PE-kontinuitet, Zs og vernutløsning. Feilstrømmen skal utløse kursvern — hvis ikke, er Zs for høy eller PE brutt.","exam_trap":"«Feilstrøm går direkte i jordelektroden» er den vanligste feilen — kandidater tror jorda «tar strømmen» uten at den går tilbake til kilden via PEN/N.","wrong_options":[{"option_text":"Feilstrøm går direkte i jordelektroden uten å passere vern","reason":"Feilstrøm går ikke «direkte i jordelektroden uten vern» — den lukker kretsen via PE/PEN til transformator slik at MCB/RCD kan utløse."},{"option_text":"Feilstrøm returnerer via avløpsrør til kommunalt vann","reason":"Avløpsrør er ikke feilstrømretur — det er en absurd distraktor. Feilstrøm følger definert PE/PEN-bane, ikke rørnett."},{"option_text":"Feilstrøm går kun via RCD-sensoren — ikke via PE","reason":"Feilstrøm går via PE — RCD-sensoren oppdager ubalanse, men strømveien er gjennom beskyttelsesleder, ikke «kun via RCD uten PE»."}],"rule":"TN jordfeil: L → kapsling → PE → PEN/N → trafo. Nett er returvei — ikke spyd alene.","exam_strategy":{"look_for":"Scenario om strømvei ved jordfeil i TN-C-S. Kandidaten skal tegne/ beskrive feilstrøm via PE/PEN til nett — ikke «ned i jorda» eller via rør.","keywords":"«fase → kapsling → PE → PE-skinne → PEN/inntak → jordpunkt» er eksakt feilstrømvei i TN-C-S.","traps":"«Direkte i jordelektrode» er hovedfellen. «Via avløpsrør» er absurd men tester om kandidaten panikker. «Kun via RCD» forveksler deteksjon med strømvei.","elimination":"Steg 1: TN = retur via nett/PEN. Steg 2: Strikk «direkte i electrode». Steg 3: Strikk avløpsrør. Steg 4: Strikk «kun RCD». Steg 5: Velg PE → PEN → trafo."},"theory":{"lesson_slug":"jording-potentialutjevning/jording-formaal","lesson_title":"Formål med jording og beskyttelsesjord","theory_ref":"THEORY_JORDING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jording-formaal/J08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jording-formaal/J08 (J08)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: TN-C-S — PEN i inntak, splitt til N og PE i hovedfordeling

Hvorfor riktig svar er riktig
TN-C-S er dominerende i norske bolig- og småhusanlegg fra lavspenningsnett: PEN i inntak, splitt til separate N og PE i hovedfordeling. Nettleverandør leverer jordet nøytralsystem med PEN — montøren splitter i tavle og fører N og PE adskilt ut i installasjonen. TN-S fra transformator hele veien finnes i industri, men er ikke standard boligform fra gaten.

Hva konseptet betyr
Norske TN-undergrupper: TN-C-S (PEN → splitt → N+PE) er boligstandard; TN-S (N og PE separate fra trafo); TN-C (PEN hele veien — sjelden i sluttbruker). TT har lokal jordelektrode som returvei — ikke dominerende fra nett. IT har isolert nøytral — sykehus/spesial, ikke bolig. Systemvalg bestemmer feilstrategi — det er ikke montørens frie valg ved standard nettinntak.

Praktisk eksempel fra elektrikerfaget
Ny enebolig får 230/400 V inntak med PEN i kabel. Montøren prosjekterer splitt i hovedtavle, N-skinne og PE-skinne adskilt, og måler Zs på kurser. Han sier ikke «TN-S fra gaten» — nettet leverer TN-C-S.

⚠️ Typisk eksamensfelle
«Norge = TN-S» er den klassiske feilen. Kandidater velger TN-S fordi N og PE er «separate i boligen» — men de ble separate ved splitt, ikke fra transformator.

Hvorfor de andre svarene er feil
• TT — lokal jordelektrode som eneste returvei — TT med lokal jordelektrode som eneste returvei er typisk hytte/isolert anlegg — ikke dominerende fra lavspenningsnett i boligstrøk.
• IT — isolert nett uten jordfeilreturvei — IT med isolert nett uten jordfeilreturvei brukes i spesialanlegg — aldri standard bolig fra nett.
• TN-S fra nett med separate N og PE hele veien fra transformator til stikk — TN-S fra transformator med separate N og PE hele veien finnes i næring/industri — men norsk boligstandard fra nett er TN-C-S med PEN i inntak.

Huskeregel
Norge bolig ≈ TN-C-S: PEN inn → splitt i tavle → N + PE ut.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om dominerende jordingsarrangement i norske boliger fra nett. Kandidaten skal svare TN-C-S — ikke TN-S, TT eller IT.
• Ord som avslører riktig svar: «TN-C-S», «PEN i inntak», «splitt til N og PE i hovedfordeling», «dominerende bolig» er fasitmarkører.
• Distraktorer som ofte lurer: TN-S frister fordi N og PE er separate «i huset». TT og IT er andre systemer — gjenkjenn, men ikke som boligstandard fra nett.
• Slik eliminerer du feil svar: Steg 1: «Fra lavspenningsnett» + «bolig» = TN-C-S. Steg 2: Strikk TT og IT. Steg 3: Strikk TN-S fra trafo. Steg 4: Velg PEN → splitt.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J09","sort_in_lesson":1,"question_id":"J09","micro_lesson":{"correct_answer":"TN-C-S — PEN i inntak, splitt til N og PE i hovedfordeling","why_correct":"TN-C-S er dominerende i norske bolig- og småhusanlegg fra lavspenningsnett: PEN i inntak, splitt til separate N og PE i hovedfordeling. Nettleverandør leverer jordet nøytralsystem med PEN — montøren splitter i tavle og fører N og PE adskilt ut i installasjonen. TN-S fra transformator hele veien finnes i industri, men er ikke standard boligform fra gaten.","concept":"Norske TN-undergrupper: TN-C-S (PEN → splitt → N+PE) er boligstandard; TN-S (N og PE separate fra trafo); TN-C (PEN hele veien — sjelden i sluttbruker). TT har lokal jordelektrode som returvei — ikke dominerende fra nett. IT har isolert nøytral — sykehus/spesial, ikke bolig. Systemvalg bestemmer feilstrategi — det er ikke montørens frie valg ved standard nettinntak.","practical":"Ny enebolig får 230/400 V inntak med PEN i kabel. Montøren prosjekterer splitt i hovedtavle, N-skinne og PE-skinne adskilt, og måler Zs på kurser. Han sier ikke «TN-S fra gaten» — nettet leverer TN-C-S.","exam_trap":"«Norge = TN-S» er den klassiske feilen. Kandidater velger TN-S fordi N og PE er «separate i boligen» — men de ble separate ved splitt, ikke fra transformator.","wrong_options":[{"option_text":"TT — lokal jordelektrode som eneste returvei","reason":"TT med lokal jordelektrode som eneste returvei er typisk hytte/isolert anlegg — ikke dominerende fra lavspenningsnett i boligstrøk."},{"option_text":"IT — isolert nett uten jordfeilreturvei","reason":"IT med isolert nett uten jordfeilreturvei brukes i spesialanlegg — aldri standard bolig fra nett."},{"option_text":"TN-S fra nett med separate N og PE hele veien fra transformator til stikk","reason":"TN-S fra transformator med separate N og PE hele veien finnes i næring/industri — men norsk boligstandard fra nett er TN-C-S med PEN i inntak."}],"rule":"Norge bolig ≈ TN-C-S: PEN inn → splitt i tavle → N + PE ut.","exam_strategy":{"look_for":"Spørsmål om dominerende jordingsarrangement i norske boliger fra nett. Kandidaten skal svare TN-C-S — ikke TN-S, TT eller IT.","keywords":"«TN-C-S», «PEN i inntak», «splitt til N og PE i hovedfordeling», «dominerende bolig» er fasitmarkører.","traps":"TN-S frister fordi N og PE er separate «i huset». TT og IT er andre systemer — gjenkjenn, men ikke som boligstandard fra nett.","elimination":"Steg 1: «Fra lavspenningsnett» + «bolig» = TN-C-S. Steg 2: Strikk TT og IT. Steg 3: Strikk TN-S fra trafo. Steg 4: Velg PEN → splitt."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J09 (J09)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: TT — lokal jordelektrode som feilreturvei; RCD som tilleggsvern

Hvorfor riktig svar er riktig
Isolert hytte uten TN-inntak med lokal jordelektrode og solcelle er typisk TT-scenario: all feilstrøm returnerer via lokal jord, og RCD 30 mA er tilleggsvern. TN-C-S krever PEN fra nett — utilgjengelig her. IT krever galvanisk adskilt/isolert forsyning — annet prinsipp enn «jordspyd + RCD».

Hva konseptet betyr
TT: N ikke koblet til nettjord; egen jordelektrode som feilreturvei; RCD ofte sentralt. TN-C-S: PEN fra nett, splitt i tavle. IT: isolert nøytral, første jordfeil gir lav strøm. Valg av system følger inntak og prosjektering — hytte uten nett → vurder TT (eller IT ved spesialkrav), ikke TN-C-S.

Praktisk eksempel fra elektrikerfaget
Eier vil ha solcelle og jordspyd uten nettilknytning. Montøren prosjekterer TT: dokumenterer RA på elektrode, monterer RCD 30 mA foran kurser, skiller TN-logikk (PEN, Zs mot nett) fra TT-logikk (RA, RCD-fokus).

⚠️ Typisk eksamensfelle
Kandidater velger TN-C-S «fordi det er Norge» — men uten nettinntak finnes ikke PEN. TT vs. TN er et av de mest testede temaene på ELE3030.

Hvorfor de andre svarene er feil
• TN-C-S — krever PEN fra nett — TN-C-S krever PEN fra nett — uten offentlig TN-inntak er dette systemet ikke relevant som hovedvalg.
• IT — krever galvanisk adskilt fordeling uten jordelektrode — IT krever isolert forsyning og overvåking — det er ikke «solcelle + jordspyd + RCD»-standard; det er spesialanlegg.
• TN-C — PEN hele veien til alle kurser uten splitt — TN-C med PEN hele veien uten splitt er sjelden i sluttbruker og krever uansett nett — ikke isolert hytte.

Huskeregel
Uten nettinntak + lokal electrode → TT. TN-C-S krever PEN fra nett.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: isolert anlegg, lokal jordelektrode, ingen TN-nett. Kandidaten skal identifisere TT som mest relevant.
• Ord som avslører riktig svar: «lokal jordelektrode», «ingen tilknytning TN-nett», «RCD tilleggsvern», «TT» hører sammen.
• Distraktorer som ofte lurer: «TN-C-S fordi Norge» er hovedfellen. IT forveksles med «isolert» generelt. TN-C uten splitt er irrelevant uten nett.
• Slik eliminerer du feil svar: Steg 1: Ingen nett = ikke TN-C-S. Steg 2: Strikk IT (spesial). Steg 3: Strikk TN-C. Steg 4: Velg TT med lokal electrode + RCD.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J10","sort_in_lesson":2,"question_id":"J10","micro_lesson":{"correct_answer":"TT — lokal jordelektrode som feilreturvei; RCD som tilleggsvern","why_correct":"Isolert hytte uten TN-inntak med lokal jordelektrode og solcelle er typisk TT-scenario: all feilstrøm returnerer via lokal jord, og RCD 30 mA er tilleggsvern. TN-C-S krever PEN fra nett — utilgjengelig her. IT krever galvanisk adskilt/isolert forsyning — annet prinsipp enn «jordspyd + RCD».","concept":"TT: N ikke koblet til nettjord; egen jordelektrode som feilreturvei; RCD ofte sentralt. TN-C-S: PEN fra nett, splitt i tavle. IT: isolert nøytral, første jordfeil gir lav strøm. Valg av system følger inntak og prosjektering — hytte uten nett → vurder TT (eller IT ved spesialkrav), ikke TN-C-S.","practical":"Eier vil ha solcelle og jordspyd uten nettilknytning. Montøren prosjekterer TT: dokumenterer RA på elektrode, monterer RCD 30 mA foran kurser, skiller TN-logikk (PEN, Zs mot nett) fra TT-logikk (RA, RCD-fokus).","exam_trap":"Kandidater velger TN-C-S «fordi det er Norge» — men uten nettinntak finnes ikke PEN. TT vs. TN er et av de mest testede temaene på ELE3030.","wrong_options":[{"option_text":"TN-C-S — krever PEN fra nett","reason":"TN-C-S krever PEN fra nett — uten offentlig TN-inntak er dette systemet ikke relevant som hovedvalg."},{"option_text":"IT — krever galvanisk adskilt fordeling uten jordelektrode","reason":"IT krever isolert forsyning og overvåking — det er ikke «solcelle + jordspyd + RCD»-standard; det er spesialanlegg."},{"option_text":"TN-C — PEN hele veien til alle kurser uten splitt","reason":"TN-C med PEN hele veien uten splitt er sjelden i sluttbruker og krever uansett nett — ikke isolert hytte."}],"rule":"Uten nettinntak + lokal electrode → TT. TN-C-S krever PEN fra nett.","exam_strategy":{"look_for":"Scenario: isolert anlegg, lokal jordelektrode, ingen TN-nett. Kandidaten skal identifisere TT som mest relevant.","keywords":"«lokal jordelektrode», «ingen tilknytning TN-nett», «RCD tilleggsvern», «TT» hører sammen.","traps":"«TN-C-S fordi Norge» er hovedfellen. IT forveksles med «isolert» generelt. TN-C uten splitt er irrelevant uten nett.","elimination":"Steg 1: Ingen nett = ikke TN-C-S. Steg 2: Strikk IT (spesial). Steg 3: Strikk TN-C. Steg 4: Velg TT med lokal electrode + RCD."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J10 (J10)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm; overvåking/utbedring kreves

Hvorfor riktig svar er riktig
IT-system har nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm og utløser normalt ikke vern umiddelbart. Drift kan fortsette kort tid, men krever overvåking og rask utbedring. IT brukes i spesialanlegg som sykehus og kritisk UPS-drift — ikke som standard i norske eneboliger fra nett.

Hva konseptet betyr
IEC-betegnelser: I = isolert/impedansjordet nøytral; T = ledende deler koblet til lokal jord (IT) eller nettjord (TN). IT gir at første feil ikke skal slippe ut kritisk utstyr — andre feil kan bli farlig. PEN er TN-begrep — finnes ikke i IT. Gjenkjennelse på eksamen er nok; detaljprosjektering av IT er utenfor vanlig montøreksamen.

Praktisk eksempel fra elektrikerfaget
Montøren møter IT kun i sykehus eller datasenter — han gjenkjenner at nøytral ikke er direkte jordet og at feil krever inspeksjon. I boligprosjekter arbeider han med TN-C-S — han forveksler ikke IT med «isolert hytte» (som oftere er TT).

⚠️ Typisk eksamensfelle
«IT = vanlig bolig» eller «PEN hele veien» forveksler IT med TN. Kandidater må skille isolert nøytral (IT) fra PEN (TN) og fra TT (lokal electrode).

Hvorfor de andre svarene er feil
• Nøytral og PE er kombinert i PEN hele veien — Nøytral og PE kombinert i PEN er TN-system (TN-C/TN-C-S) — ikke IT. IT har isolert nøytral, ikke PEN.
• All feilstrøm returnerer via offentlig TN-PEN — All feilstrøm via offentlig TN-PEN er TN-system — IT har bevisst begrenset feilstrøm ved første jordfeil.
• IT er standard i norske eneboliger fra nett — IT er ikke standard i norske eneboliger fra nett — det er TN-C-S som dominerer.

Huskeregel
IT = isolert nøytral, lav feilstrøm ved 1. jordfeil, overvåking. Ikke boligstandard.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Oversiktsspørsmål om IT-systemets kjennetegn. Kandidaten skal beskrive isolert/impedansjordet nøytral og første jordfeil — ikke PEN eller boligstandard.
• Ord som avslører riktig svar: «isolert eller høy impedans», «første jordfeil lav feilstrøm», «overvåking/utbedring» er IT-kjennetegn.
• Distraktorer som ofte lurer: PEN (TN) og «IT i bolig» er klassiske feil. «Feilstrøm via TN-PEN» beskriver TN, ikke IT.
• Slik eliminerer du feil svar: Steg 1: IT = I i IEC (isolert nøytral). Steg 2: Strikk PEN. Steg 3: Strikk TN-returvei. Steg 4: Strikk boligstandard. Steg 5: Velg isolert nøytral + overvåking.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J11","sort_in_lesson":3,"question_id":"J11","micro_lesson":{"correct_answer":"Nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm; overvåking/utbedring kreves","why_correct":"IT-system har nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm og utløser normalt ikke vern umiddelbart. Drift kan fortsette kort tid, men krever overvåking og rask utbedring. IT brukes i spesialanlegg som sykehus og kritisk UPS-drift — ikke som standard i norske eneboliger fra nett.","concept":"IEC-betegnelser: I = isolert/impedansjordet nøytral; T = ledende deler koblet til lokal jord (IT) eller nettjord (TN). IT gir at første feil ikke skal slippe ut kritisk utstyr — andre feil kan bli farlig. PEN er TN-begrep — finnes ikke i IT. Gjenkjennelse på eksamen er nok; detaljprosjektering av IT er utenfor vanlig montøreksamen.","practical":"Montøren møter IT kun i sykehus eller datasenter — han gjenkjenner at nøytral ikke er direkte jordet og at feil krever inspeksjon. I boligprosjekter arbeider han med TN-C-S — han forveksler ikke IT med «isolert hytte» (som oftere er TT).","exam_trap":"«IT = vanlig bolig» eller «PEN hele veien» forveksler IT med TN. Kandidater må skille isolert nøytral (IT) fra PEN (TN) og fra TT (lokal electrode).","wrong_options":[{"option_text":"Nøytral og PE er kombinert i PEN hele veien","reason":"Nøytral og PE kombinert i PEN er TN-system (TN-C/TN-C-S) — ikke IT. IT har isolert nøytral, ikke PEN."},{"option_text":"All feilstrøm returnerer via offentlig TN-PEN","reason":"All feilstrøm via offentlig TN-PEN er TN-system — IT har bevisst begrenset feilstrøm ved første jordfeil."},{"option_text":"IT er standard i norske eneboliger fra nett","reason":"IT er ikke standard i norske eneboliger fra nett — det er TN-C-S som dominerer."}],"rule":"IT = isolert nøytral, lav feilstrøm ved 1. jordfeil, overvåking. Ikke boligstandard.","exam_strategy":{"look_for":"Oversiktsspørsmål om IT-systemets kjennetegn. Kandidaten skal beskrive isolert/impedansjordet nøytral og første jordfeil — ikke PEN eller boligstandard.","keywords":"«isolert eller høy impedans», «første jordfeil lav feilstrøm», «overvåking/utbedring» er IT-kjennetegn.","traps":"PEN (TN) og «IT i bolig» er klassiske feil. «Feilstrøm via TN-PEN» beskriver TN, ikke IT.","elimination":"Steg 1: IT = I i IEC (isolert nøytral). Steg 2: Strikk PEN. Steg 3: Strikk TN-returvei. Steg 4: Strikk boligstandard. Steg 5: Velg isolert nøytral + overvåking."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J11 (J11)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feilstrøm ved jordfeil kan bli for lav til rask vernutløsning — RCD kan fortsatt verne person, men loop/feilstrøm må vurderes samlet

Hvorfor riktig svar er riktig
I TT-anlegg er jordelektroden feilreturvei — høy RA (> 200 Ω) gir høyere Zs og lavere feilstrøm ved jordfeil, som kan hindre rask MCB-utløsning. RCD 30 mA kan fortsatt verne person ved lekkasje, men montøren må vurdere loop og feilstrøm samlet — ikke ignorere dårlig electrode. TN og TT har ikke samme krav til RA.

Hva konseptet betyr
TT: If ved jordfeil avhenger sterkt av RA og PE-impedans — nettets PEN er ikke returvei. Høy RA → høy Zs → lav If → langsom eller manglende MCB-utløsning. RCD er sentralt i TT for personbeskyttelse. I TN er RA supplement — feilretur går via nett. Konverterer ikke hytta til TN-C-S automatisk ved dårlig måling.

Praktisk eksempel fra elektrikerfaget
Montøren måler RA = 250 Ω på hytte-TT og vurderer: RCD 30 mA er montert — personvern OK ved lekkasje, men MCB ved jordfeil i kapsling kan være for langsom. Han dokumenterer, vurderer forbedring av jordingsanlegg, og skiller TT-logikk fra TN-prosedyre han kjenner fra bolig.

⚠️ Typisk eksamensfelle
«Ingen konsekvens — TN og TT har samme krav» eller «fjern PE når RA er høy» er farlige feil. RA er kritisk i TT — det er ikke «pynt» som i typisk TN-C-S.

Hvorfor de andre svarene er feil
• Ingen konsekvens — TN og TT har samme krav til RA — TN og TT har ikke samme krav til RA — i TT er electrode hovedreturvei og RA direkte påvirker feilstrøm og Zs.
• Hytta konverteres automatisk til TN-C-S — Hytta konverteres ikke automatisk til TN-C-S ved høy RA — systemtype følger inntak/prosjektering, ikke måleresultat.
• PE kan fjernes når RA er høy — PE skal aldri fjernes — høy RA er grunn til å forbedre jordingsanlegg, ikke til å fjerne beskyttelsesleder.

Huskeregel
TT: høy RA → høy Zs → lav If. RCD hjelper person — MCB kan sløve. Forbedre electrode.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: TT-scenario med høy jordingsmotstand og RCD montert. Kandidaten skal vurdere konsekvens for feilstrøm/vernutløsning — ikke behandle som TN.
• Ord som avslører riktig svar: «TT-anlegg», «RA > 200 Ω», «feilstrøm for lav», «RCD kan fortsatt verne person», «loop må vurderes samlet».
• Distraktorer som ofte lurer: «Samme krav TN/TT» er hovedfellen. «Konverteres til TN-C-S» og «fjern PE» er absurde distraktorer.
• Slik eliminerer du feil svar: Steg 1: TT + høy RA = problem for If. Steg 2: Strikk «samme krav». Steg 3: Strikk auto-konvertering. Steg 4: Strikk fjern PE. Steg 5: Velg lav If + RCD vurdering.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J12","sort_in_lesson":4,"question_id":"J12","micro_lesson":{"correct_answer":"Feilstrøm ved jordfeil kan bli for lav til rask vernutløsning — RCD kan fortsatt verne person, men loop/feilstrøm må vurderes samlet","why_correct":"I TT-anlegg er jordelektroden feilreturvei — høy RA (> 200 Ω) gir høyere Zs og lavere feilstrøm ved jordfeil, som kan hindre rask MCB-utløsning. RCD 30 mA kan fortsatt verne person ved lekkasje, men montøren må vurdere loop og feilstrøm samlet — ikke ignorere dårlig electrode. TN og TT har ikke samme krav til RA.","concept":"TT: If ved jordfeil avhenger sterkt av RA og PE-impedans — nettets PEN er ikke returvei. Høy RA → høy Zs → lav If → langsom eller manglende MCB-utløsning. RCD er sentralt i TT for personbeskyttelse. I TN er RA supplement — feilretur går via nett. Konverterer ikke hytta til TN-C-S automatisk ved dårlig måling.","practical":"Montøren måler RA = 250 Ω på hytte-TT og vurderer: RCD 30 mA er montert — personvern OK ved lekkasje, men MCB ved jordfeil i kapsling kan være for langsom. Han dokumenterer, vurderer forbedring av jordingsanlegg, og skiller TT-logikk fra TN-prosedyre han kjenner fra bolig.","exam_trap":"«Ingen konsekvens — TN og TT har samme krav» eller «fjern PE når RA er høy» er farlige feil. RA er kritisk i TT — det er ikke «pynt» som i typisk TN-C-S.","wrong_options":[{"option_text":"Ingen konsekvens — TN og TT har samme krav til RA","reason":"TN og TT har ikke samme krav til RA — i TT er electrode hovedreturvei og RA direkte påvirker feilstrøm og Zs."},{"option_text":"Hytta konverteres automatisk til TN-C-S","reason":"Hytta konverteres ikke automatisk til TN-C-S ved høy RA — systemtype følger inntak/prosjektering, ikke måleresultat."},{"option_text":"PE kan fjernes når RA er høy","reason":"PE skal aldri fjernes — høy RA er grunn til å forbedre jordingsanlegg, ikke til å fjerne beskyttelsesleder."}],"rule":"TT: høy RA → høy Zs → lav If. RCD hjelper person — MCB kan sløve. Forbedre electrode.","exam_strategy":{"look_for":"TT-scenario med høy jordingsmotstand og RCD montert. Kandidaten skal vurdere konsekvens for feilstrøm/vernutløsning — ikke behandle som TN.","keywords":"«TT-anlegg», «RA > 200 Ω», «feilstrøm for lav», «RCD kan fortsatt verne person», «loop må vurderes samlet».","traps":"«Samme krav TN/TT» er hovedfellen. «Konverteres til TN-C-S» og «fjern PE» er absurde distraktorer.","elimination":"Steg 1: TT + høy RA = problem for If. Steg 2: Strikk «samme krav». Steg 3: Strikk auto-konvertering. Steg 4: Strikk fjern PE. Steg 5: Velg lav If + RCD vurdering."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J12 (J12)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: TN: feilstrøm returnerer via nettets jordede nøytral (PEN/PE) · TT: via lokal jordelektrode og jord

Hvorfor riktig svar er riktig
Ved indirekte berøring er hovedforskjellen mellom TN og TT hvor feilstrømmen returnerer: i TN via nettets jordede nøytral (PEN/PE-system), i TT via lokal jordelektrode og jord. Dette bestemmer Zs, vernutløsningstid, feilsøkingsstrategi og hvilke målinger som er mest relevante — kjerneprinsipp på ELE3030.

Hva konseptet betyr
TN: kort feilstrømvei via felles nettjord — effektiv for MCB. TT: feilstrøm via lokal RA — ofte høyere Zs, RCD sentralt. Begge har PE til utstyr — forskjellen er returvei til kilde, ikke «TN uten jordelektrode» eller «TT uten PE». Navnene er ikke interchangeable — funksjonen er forskjellig.

Praktisk eksempel fra elektrikerfaget
Montøren feilsøker jordfeil i vaskemaskin: i bolig (TN) sjekker han PE-kontinuitet og Zs mot nett. På hytte (TT) legger han vekt på RA, RCD og total feilstrøm — samme symptom, annen systemforståelse.

⚠️ Typisk eksamensfelle
«Forskjellen er kun navn» eller «TN har ingen jordelektrode» forveksler systemene. TN kan ha jordspyd for utjevning — men feilretur er via nett, ikke electrode alene.

Hvorfor de andre svarene er feil
• TN har ingen jordelektrode · TT har ingen PE — TN har ofte jordelektrode (utjevning) — den er ikke «uten electrode». TT har alltid PE — påstanden om «TT uten PE» er feil.
• TN krever aldri RCD · TT krever alltid IT-trafo — TN kan ha RCD der FEL/NEK krever det — det er ikke «aldri RCD». TT krever ikke IT-trafo — det er et annet system.
• Forskjellen er kun navn — funksjonen er identisk — TN og TT har identisk funksjon er grunnleggende feil — returvei er definisjonen av forskjellen.

Huskeregel
TN = feilretur via nett. TT = feilretur via lokal jord. Hvor returnerer feilstrømmen?

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om TN vs. TT ved indirekte berøring. Kandidaten skal peke på feilstrømmens returvei — nett vs. lokal electrode.
• Ord som avslører riktig svar: «feilstrøm returnerer via nettets jordede nøytral» vs. «lokal jordelektrode og jord» er definisjonen.
• Distraktorer som ofte lurer: «Kun navn» og «TN uten electrode / TT uten PE» er feil. «TN aldri RCD» og «TT krever IT» blander systemer.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet ber om hovedforskjell ved indirekte berøring. Steg 2: Strikk «kun navn». Steg 3: Strikk electrode/PE-feil. Steg 4: Velg returvei nett vs. lokal jord.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J13","sort_in_lesson":5,"question_id":"J13","micro_lesson":{"correct_answer":"TN: feilstrøm returnerer via nettets jordede nøytral (PEN/PE) · TT: via lokal jordelektrode og jord","why_correct":"Ved indirekte berøring er hovedforskjellen mellom TN og TT hvor feilstrømmen returnerer: i TN via nettets jordede nøytral (PEN/PE-system), i TT via lokal jordelektrode og jord. Dette bestemmer Zs, vernutløsningstid, feilsøkingsstrategi og hvilke målinger som er mest relevante — kjerneprinsipp på ELE3030.","concept":"TN: kort feilstrømvei via felles nettjord — effektiv for MCB. TT: feilstrøm via lokal RA — ofte høyere Zs, RCD sentralt. Begge har PE til utstyr — forskjellen er returvei til kilde, ikke «TN uten jordelektrode» eller «TT uten PE». Navnene er ikke interchangeable — funksjonen er forskjellig.","practical":"Montøren feilsøker jordfeil i vaskemaskin: i bolig (TN) sjekker han PE-kontinuitet og Zs mot nett. På hytte (TT) legger han vekt på RA, RCD og total feilstrøm — samme symptom, annen systemforståelse.","exam_trap":"«Forskjellen er kun navn» eller «TN har ingen jordelektrode» forveksler systemene. TN kan ha jordspyd for utjevning — men feilretur er via nett, ikke electrode alene.","wrong_options":[{"option_text":"TN har ingen jordelektrode · TT har ingen PE","reason":"TN har ofte jordelektrode (utjevning) — den er ikke «uten electrode». TT har alltid PE — påstanden om «TT uten PE» er feil."},{"option_text":"TN krever aldri RCD · TT krever alltid IT-trafo","reason":"TN kan ha RCD der FEL/NEK krever det — det er ikke «aldri RCD». TT krever ikke IT-trafo — det er et annet system."},{"option_text":"Forskjellen er kun navn — funksjonen er identisk","reason":"TN og TT har identisk funksjon er grunnleggende feil — returvei er definisjonen av forskjellen."}],"rule":"TN = feilretur via nett. TT = feilretur via lokal jord. Hvor returnerer feilstrømmen?","exam_strategy":{"look_for":"Konseptspørsmål om TN vs. TT ved indirekte berøring. Kandidaten skal peke på feilstrømmens returvei — nett vs. lokal electrode.","keywords":"«feilstrøm returnerer via nettets jordede nøytral» vs. «lokal jordelektrode og jord» er definisjonen.","traps":"«Kun navn» og «TN uten electrode / TT uten PE» er feil. «TN aldri RCD» og «TT krever IT» blander systemer.","elimination":"Steg 1: Spørsmålet ber om hovedforskjell ved indirekte berøring. Steg 2: Strikk «kun navn». Steg 3: Strikk electrode/PE-feil. Steg 4: Velg returvei nett vs. lokal jord."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J13 (J13)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: I TN-S er N og PE **aldri** kombinert — det er ikke PEN i fordeling; regler for PEN og splittpunkt gjelder annerledes enn TN-C-S-inntak

Hvorfor riktig svar er riktig
I TN-S er N og PE aldri kombinert — det er ikke PEN i fordeling. Regler for PEN og splittpunkt i TN-C-S gjelder annerledes: TN-S har adskilte ledere fra transformator, ingen PEN i inntak som skal splittes. Montøren fra boligbakgrunn må ikke anta at «alt TN er likt».

Hva konseptet betyr
TN-S: N ‖ PE separate fra kilde — industri/næringsbygg fra egen trafo. TN-C-S: PEN inn → splitt i hovedfordeling. TN-C: PEN hele veien (sjelden sluttbruker). «To ledere ekstra» oversimplifiserer — det er strukturelt forskjellig system uten PEN i fordelingsnettet. PEN-regler, RCD-plassering og splitt gjelder spesifikt TN-C-S-inntak.

Praktisk eksempel fra elektrikerfaget
Montøren bygger tavle i næringsbygg med TN-S fra trafo. Han splitter ikke PEN — det finnes ikke. N-skinne og PE-skinne er separate fra start; han kobler aldri N og PE sammen i underfordeling «som i bolig etter splitt».

⚠️ Typisk eksamensfelle
«TN-S og TN-C-S er identiske etter hovedtavle» er feil — TN-S hadde aldri PEN. «TN-S tillater N og PE sammen i underfordeling» bryter TN-S-prinsippet like fullt som etter splitt i TN-C-S.

Hvorfor de andre svarene er feil
• TN-S og TN-C-S er identiske etter hovedtavle — TN-S og TN-C-S er ikke identiske — TN-S har aldri hatt PEN i fordeling; splittpunkt-regler for TN-C-S gjelder ikke.
• TN-S krever IT-trafo i tillegg — TN-S krever ikke IT-trafo — det er fortsatt TN-system med jordet nøytral, bare med separate N og PE fra kilde.
• TN-S tillater N og PE sammen i underfordelinger — N og PE skal ikke sammen i underfordeling i noe TN-system — verken TN-S eller etter splitt i TN-C-S.

Huskeregel
TN-S: N + PE fra trafo — aldri PEN. TN-C-S: PEN inn → splitt. Ikke «alt TN likt».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montør oversimplifiserer TN-S som «TN-C-S med ekstra ledere». Kandidaten skal presisere at N og PE aldri kombineres i TN-S.
• Ord som avslører riktig svar: «N og PE aldri kombinert», «ikke PEN i fordeling», «PEN/splitt gjelder annerledes enn TN-C-S».
• Distraktorer som ofte lurer: «Identiske etter tavle» frister boligmontører. «IT-trafo nødvendig» og «N+PE sammen i underfordeling» er feil.
• Slik eliminerer du feil svar: Steg 1: TN-S = separate N/PE fra trafo. Steg 2: Strikk «identiske med TN-C-S». Steg 3: Strikk IT-trafo. Steg 4: Strikk N–PE sammen. Steg 5: Velg aldri kombinert i TN-S.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J14","sort_in_lesson":6,"question_id":"J14","micro_lesson":{"correct_answer":"I TN-S er N og PE **aldri** kombinert — det er ikke PEN i fordeling; regler for PEN og splittpunkt gjelder annerledes enn TN-C-S-inntak","why_correct":"I TN-S er N og PE aldri kombinert — det er ikke PEN i fordeling. Regler for PEN og splittpunkt i TN-C-S gjelder annerledes: TN-S har adskilte ledere fra transformator, ingen PEN i inntak som skal splittes. Montøren fra boligbakgrunn må ikke anta at «alt TN er likt».","concept":"TN-S: N ‖ PE separate fra kilde — industri/næringsbygg fra egen trafo. TN-C-S: PEN inn → splitt i hovedfordeling. TN-C: PEN hele veien (sjelden sluttbruker). «To ledere ekstra» oversimplifiserer — det er strukturelt forskjellig system uten PEN i fordelingsnettet. PEN-regler, RCD-plassering og splitt gjelder spesifikt TN-C-S-inntak.","practical":"Montøren bygger tavle i næringsbygg med TN-S fra trafo. Han splitter ikke PEN — det finnes ikke. N-skinne og PE-skinne er separate fra start; han kobler aldri N og PE sammen i underfordeling «som i bolig etter splitt».","exam_trap":"«TN-S og TN-C-S er identiske etter hovedtavle» er feil — TN-S hadde aldri PEN. «TN-S tillater N og PE sammen i underfordeling» bryter TN-S-prinsippet like fullt som etter splitt i TN-C-S.","wrong_options":[{"option_text":"TN-S og TN-C-S er identiske etter hovedtavle","reason":"TN-S og TN-C-S er ikke identiske — TN-S har aldri hatt PEN i fordeling; splittpunkt-regler for TN-C-S gjelder ikke."},{"option_text":"TN-S krever IT-trafo i tillegg","reason":"TN-S krever ikke IT-trafo — det er fortsatt TN-system med jordet nøytral, bare med separate N og PE fra kilde."},{"option_text":"TN-S tillater N og PE sammen i underfordelinger","reason":"N og PE skal ikke sammen i underfordeling i noe TN-system — verken TN-S eller etter splitt i TN-C-S."}],"rule":"TN-S: N + PE fra trafo — aldri PEN. TN-C-S: PEN inn → splitt. Ikke «alt TN likt».","exam_strategy":{"look_for":"Scenario der montør oversimplifiserer TN-S som «TN-C-S med ekstra ledere». Kandidaten skal presisere at N og PE aldri kombineres i TN-S.","keywords":"«N og PE aldri kombinert», «ikke PEN i fordeling», «PEN/splitt gjelder annerledes enn TN-C-S».","traps":"«Identiske etter tavle» frister boligmontører. «IT-trafo nødvendig» og «N+PE sammen i underfordeling» er feil.","elimination":"Steg 1: TN-S = separate N/PE fra trafo. Steg 2: Strikk «identiske med TN-C-S». Steg 3: Strikk IT-trafo. Steg 4: Strikk N–PE sammen. Steg 5: Velg aldri kombinert i TN-S."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J14 (J14)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Lav Zs gir høy feilstrøm som utløser MCB/vern innen tillatt tid — høy Zs kan gi for langsom utkobling ved jordfeil

Hvorfor riktig svar er riktig
Lav sløyfeimpedans (Zs) gir høy feilstrøm (If ≈ U/Zs) som utløser MCB/vern innen tillatt tid ved jordfeil. Høy Zs gir for lav If og langsom eller manglende utkobling — kapsling kan stå spenningssatt. Zs er derfor kritisk i TN for automatisk utkobling etter NEK 400 kap. 411.

Hva konseptet betyr
Zs = total impedans i feilløkke fase → feil → PE → tilbake via PEN/N. Zs måles ved verifikasjon (NEK 400-6) og sammenlignes med maksverdi for valgt vern (veiledende: B16 ≈ 2,88 Ω ved 230 V). Zs er ikke «bare jordelektrodens RA» — det er hele løkken. Gjelder TN, ikke «bare IT».

Praktisk eksempel fra elektrikerfaget
Montøren måler Zs = 1,2 Ω på B16-kurs — If ≈ 192 A, tilstrekkelig for rask utløsning. Han dokumenterer i målerapport etter FEL § 12. Høy Zs utløser undersøkelse av PE-kontinuitet, klemmer og kabel lengde — ikke bare «det er TN, så Zs spiller ingen rolle».

⚠️ Typisk eksamensfelle
«Zs måler kun jordelektrodens RA» eller «Zs gjelder bare IT» — kandidater forveksler RA (TT-fokus) med Zs (TN-hovedparameter for vernutløsning).

Hvorfor de andre svarene er feil
• Zs måler kun jordelektrodens RA — irrelevant for TN — Zs er hele feilløkkens impedans — ikke bare RA på electrode. I TN er Zs hovedparameter for MCB-utløsning.
• Zs gjelder bare IT-system — Zs er sentralt i TN-system for vernutløsning — IT har annen feilstrategi, men Zs-spørsmålet i TN er ikke «bare IT».
• Høy Zs er alltid ønskelig for å spare energi — Høy Zs er ikke ønskelig — det gir lav feilstrøm og langsom utkobling, ikke energibesparelse.

Huskeregel
Zs lav → If høy → rask utkobling. If ≈ U/Zs. Verifiser Zs i TN — skille fra RA.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om hvorfor lav Zs er kritisk i TN. Kandidaten skal koble Zs til feilstrøm og vernutløsningstid.
• Ord som avslører riktig svar: «lav Zs», «høy feilstrøm», «MCB utløser innen tillatt tid», «høy Zs langsom utkobling».
• Distraktorer som ofte lurer: «Zs = RA» og «Zs bare IT» er hovedfeller. «Høy Zs ønskelig» er absurd men tester panikk.
• Slik eliminerer du feil svar: Steg 1: Zs → If → utkoblingstid. Steg 2: Strikk «Zs = RA». Steg 3: Strikk «bare IT». Steg 4: Strikk «høy Zs bra». Steg 5: Velg lav Zs for rask vern.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J15","sort_in_lesson":7,"question_id":"J15","micro_lesson":{"correct_answer":"Lav Zs gir høy feilstrøm som utløser MCB/vern innen tillatt tid — høy Zs kan gi for langsom utkobling ved jordfeil","why_correct":"Lav sløyfeimpedans (Zs) gir høy feilstrøm (If ≈ U/Zs) som utløser MCB/vern innen tillatt tid ved jordfeil. Høy Zs gir for lav If og langsom eller manglende utkobling — kapsling kan stå spenningssatt. Zs er derfor kritisk i TN for automatisk utkobling etter NEK 400 kap. 411.","concept":"Zs = total impedans i feilløkke fase → feil → PE → tilbake via PEN/N. Zs måles ved verifikasjon (NEK 400-6) og sammenlignes med maksverdi for valgt vern (veiledende: B16 ≈ 2,88 Ω ved 230 V). Zs er ikke «bare jordelektrodens RA» — det er hele løkken. Gjelder TN, ikke «bare IT».","practical":"Montøren måler Zs = 1,2 Ω på B16-kurs — If ≈ 192 A, tilstrekkelig for rask utløsning. Han dokumenterer i målerapport etter FEL § 12. Høy Zs utløser undersøkelse av PE-kontinuitet, klemmer og kabel lengde — ikke bare «det er TN, så Zs spiller ingen rolle».","exam_trap":"«Zs måler kun jordelektrodens RA» eller «Zs gjelder bare IT» — kandidater forveksler RA (TT-fokus) med Zs (TN-hovedparameter for vernutløsning).","wrong_options":[{"option_text":"Zs måler kun jordelektrodens RA — irrelevant for TN","reason":"Zs er hele feilløkkens impedans — ikke bare RA på electrode. I TN er Zs hovedparameter for MCB-utløsning."},{"option_text":"Zs gjelder bare IT-system","reason":"Zs er sentralt i TN-system for vernutløsning — IT har annen feilstrategi, men Zs-spørsmålet i TN er ikke «bare IT»."},{"option_text":"Høy Zs er alltid ønskelig for å spare energi","reason":"Høy Zs er ikke ønskelig — det gir lav feilstrøm og langsom utkobling, ikke energibesparelse."}],"rule":"Zs lav → If høy → rask utkobling. If ≈ U/Zs. Verifiser Zs i TN — skille fra RA.","exam_strategy":{"look_for":"Konseptspørsmål om hvorfor lav Zs er kritisk i TN. Kandidaten skal koble Zs til feilstrøm og vernutløsningstid.","keywords":"«lav Zs», «høy feilstrøm», «MCB utløser innen tillatt tid», «høy Zs langsom utkobling».","traps":"«Zs = RA» og «Zs bare IT» er hovedfeller. «Høy Zs ønskelig» er absurd men tester panikk.","elimination":"Steg 1: Zs → If → utkoblingstid. Steg 2: Strikk «Zs = RA». Steg 3: Strikk «bare IT». Steg 4: Strikk «høy Zs bra». Steg 5: Velg lav Zs for rask vern."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J15 (J15)';
  END IF;

  -- jording-potentialutjevning/tn-tt-it/J16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Jordspyd/fundamentjord er del av jordingsanlegg (utjevning, ekvipotential) — men **feilreturvei** ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode

Hvorfor riktig svar er riktig
I typisk TN-C-S bolig er jordspyd/fundamentjord del av jordingsanlegget (utjevning, ekvipotential) koblet til HJK — men feilreturvei ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode. Elektrode er ikke pynt; den er heller ikke hovedreturvei som i TT.

Hva konseptet betyr
TN feilstrøm: L → PE → PEN/N → transformator. Jordingsanlegg kobles til PE/HJK for utjevning mot jord og som del av total jordingsanlegg. Eksamensfelle: «jordspyd = all jordning» vs. «jordspyd = pynt». Sannheten er begge deler delvis feil — electrode har rolle, men PEN er hovedretur i TN.

Praktisk eksempel fra elektrikerfaget
Elevarbeider lærer at fundamentjord kobles til HJK og dokumenteres ved verifikasjon — samtidig som han forstår at Zs-måling reflekterer nett-returvei, ikke RA alene. Han feilsøker jordfeil via PE/PEN-logikk, ikke «alt går i spydet».

⚠️ Typisk eksamensfelle
«Jordspyd er alltid feilreturvei — PEN spiller ingen rolle» er motsatt feil av «spyd er pynt». Kandidaten må holde begge roller samtidig: electrode for anlegg, PEN for feilretur.

Hvorfor de andre svarene er feil
• Jordspyd er alltid feilreturvei — PEN spiller ingen rolle — Jordspyd er ikke hovedfeilreturvei i TN — PEN/nettjord er. Electrode supplementerer jordingsanlegg, erstatter ikke PEN.
• TN-C-S har aldri jordelektrode — TN-C-S har normalt jordelektrode koblet til HJK — påstanden om «aldri jordelektrode» er feil.
• Fundamentjord erstatter PE-skinne i tavle — Fundamentjord erstatter ikke PE-skinne — PE-skinne forgrener beskyttelsesjord til kurser; electrode kobles til HJK.

Huskeregel
TN: feilretur via PEN/nett. Jordspyd → HJK for anlegg/utjevning — ikke erstatning for PEN.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der elev sier jordelektrode «bare er pynt» i TN. Kandidaten skal korrigere: electrode har rolle, men feilretur er via nett.
• Ord som avslører riktig svar: «del av jordingsanlegg», «utjevning», «feilreturvei primært via PEN til nett», «ikke bare lokal electrode».
• Distraktorer som ofte lurer: «Spyd = all jordning» og «spyd = pynt» er to ytterpunkter — riktig svar er begge deler. «Aldri electrode» og «erstatter PE-skinne» er feil.
• Slik eliminerer du feil svar: Steg 1: TN = PEN hovedretur. Steg 2: Electrode har rolle — strikk «pynt alene». Steg 3: Strikk «spyd = eneste retur». Steg 4: Velg begge: anlegg + PEN-retur.

Teorikobling
TN-, TT- og IT-systemer (oversikt) (jording-potentialutjevning/tn-tt-it)
THEORY_JORDING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/tn-tt-it/J16","sort_in_lesson":8,"question_id":"J16","micro_lesson":{"correct_answer":"Jordspyd/fundamentjord er del av jordingsanlegg (utjevning, ekvipotential) — men **feilreturvei** ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode","why_correct":"I typisk TN-C-S bolig er jordspyd/fundamentjord del av jordingsanlegget (utjevning, ekvipotential) koblet til HJK — men feilreturvei ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode. Elektrode er ikke pynt; den er heller ikke hovedreturvei som i TT.","concept":"TN feilstrøm: L → PE → PEN/N → transformator. Jordingsanlegg kobles til PE/HJK for utjevning mot jord og som del av total jordingsanlegg. Eksamensfelle: «jordspyd = all jordning» vs. «jordspyd = pynt». Sannheten er begge deler delvis feil — electrode har rolle, men PEN er hovedretur i TN.","practical":"Elevarbeider lærer at fundamentjord kobles til HJK og dokumenteres ved verifikasjon — samtidig som han forstår at Zs-måling reflekterer nett-returvei, ikke RA alene. Han feilsøker jordfeil via PE/PEN-logikk, ikke «alt går i spydet».","exam_trap":"«Jordspyd er alltid feilreturvei — PEN spiller ingen rolle» er motsatt feil av «spyd er pynt». Kandidaten må holde begge roller samtidig: electrode for anlegg, PEN for feilretur.","wrong_options":[{"option_text":"Jordspyd er alltid feilreturvei — PEN spiller ingen rolle","reason":"Jordspyd er ikke hovedfeilreturvei i TN — PEN/nettjord er. Electrode supplementerer jordingsanlegg, erstatter ikke PEN."},{"option_text":"TN-C-S har aldri jordelektrode","reason":"TN-C-S har normalt jordelektrode koblet til HJK — påstanden om «aldri jordelektrode» er feil."},{"option_text":"Fundamentjord erstatter PE-skinne i tavle","reason":"Fundamentjord erstatter ikke PE-skinne — PE-skinne forgrener beskyttelsesjord til kurser; electrode kobles til HJK."}],"rule":"TN: feilretur via PEN/nett. Jordspyd → HJK for anlegg/utjevning — ikke erstatning for PEN.","exam_strategy":{"look_for":"Scenario der elev sier jordelektrode «bare er pynt» i TN. Kandidaten skal korrigere: electrode har rolle, men feilretur er via nett.","keywords":"«del av jordingsanlegg», «utjevning», «feilreturvei primært via PEN til nett», «ikke bare lokal electrode».","traps":"«Spyd = all jordning» og «spyd = pynt» er to ytterpunkter — riktig svar er begge deler. «Aldri electrode» og «erstatter PE-skinne» er feil.","elimination":"Steg 1: TN = PEN hovedretur. Steg 2: Electrode har rolle — strikk «pynt alene». Steg 3: Strikk «spyd = eneste retur». Steg 4: Velg begge: anlegg + PEN-retur."},"theory":{"lesson_slug":"jording-potentialutjevning/tn-tt-it","lesson_title":"TN-, TT- og IT-systemer (oversikt)","theory_ref":"THEORY_JORDING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/tn-tt-it/J16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/tn-tt-it/J16 (J16)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: I hovedfordeling — splittpunkt der PEN deles; deretter skal N og PE være separate

Hvorfor riktig svar er riktig
PEN skal splittes til separate N og PE i hovedfordeling — splittpunktet der PEN deles er hjertet i TN-C-S. Etter splitt skal N og PE være adskilt hele veien ut i installasjonen — aldri kobles sammen igjen. Dette er kjernestoff ELE3030.

Hva konseptet betyr
TN-C-S: PEN fra inntak → splitt i hovedfordeling → N-skinne + PE-skinne. PEN skal ikke fortsette som én leder til kurser etter tavle. PEN skal ikke splittes i hver stikk «for enkelhet» — ett klart splittpunkt. Nettstation er for tidlig; byggets hovedfordeling er riktig sted.

Praktisk eksempel fra elektrikerfaget
Montøren mottar 4-leder inntak (L, L, L, PEN) og etablerer splitt ved hovedbryter/inntakssikring: PEN inn, N ut på N-skinne, PE ut på PE-skinne koblet til HJK. Kurser får L+N+PE — aldri PEN videre.

⚠️ Typisk eksamensfelle
«PEN skal aldri splittes — fortsett til alle kurser» er direkte motsatt av TN-C-S. Kandidater glemmer at splitt er obligatorisk, ikke valgfri.

Hvorfor de andre svarene er feil
• I hver stikkontakt for enkelthets skyld — Splitt i hver stikkontakt er feil — splitt skjer én gang i hovedfordeling, deretter N og PE adskilt.
• PEN skal aldri splittes — fortsett som PEN til alle kurser — PEN skal splittes — å fortsette PEN til alle kurser er TN-C, ikke TN-C-S boligstandard.
• Kun i nettstation — ikke i bygget — Splitt skjer i byggets hovedfordeling — ikke bare i nettstation. Montøren etablerer splittpunkt i tavle.

Huskeregel
TN-C-S: PEN inn → splitt i hovedfordeling → N + PE ut. Aldri PEN etter tavle.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om hvor PEN splittes i TN-C-S bolig. Kandidaten skal svare hovedfordeling — ett splittpunkt.
• Ord som avslører riktig svar: «hovedfordeling», «splittpunkt», «PEN deles», «deretter N og PE separate».
• Distraktorer som ofte lurer: «Aldri splittes» er motsatt fasit. «Hver stikk» og «kun nettstation» er feil plassering.
• Slik eliminerer du feil svar: Steg 1: TN-C-S krever splitt. Steg 2: Strikk «aldri splitt». Steg 3: Strikk «hver stikk». Steg 4: Strikk nettstation alene. Steg 5: Velg hovedfordeling.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J17","sort_in_lesson":1,"question_id":"J17","micro_lesson":{"correct_answer":"I hovedfordeling — splittpunkt der PEN deles; deretter skal N og PE være separate","why_correct":"PEN skal splittes til separate N og PE i hovedfordeling — splittpunktet der PEN deles er hjertet i TN-C-S. Etter splitt skal N og PE være adskilt hele veien ut i installasjonen — aldri kobles sammen igjen. Dette er kjernestoff ELE3030.","concept":"TN-C-S: PEN fra inntak → splitt i hovedfordeling → N-skinne + PE-skinne. PEN skal ikke fortsette som én leder til kurser etter tavle. PEN skal ikke splittes i hver stikk «for enkelhet» — ett klart splittpunkt. Nettstation er for tidlig; byggets hovedfordeling er riktig sted.","practical":"Montøren mottar 4-leder inntak (L, L, L, PEN) og etablerer splitt ved hovedbryter/inntakssikring: PEN inn, N ut på N-skinne, PE ut på PE-skinne koblet til HJK. Kurser får L+N+PE — aldri PEN videre.","exam_trap":"«PEN skal aldri splittes — fortsett til alle kurser» er direkte motsatt av TN-C-S. Kandidater glemmer at splitt er obligatorisk, ikke valgfri.","wrong_options":[{"option_text":"I hver stikkontakt for enkelthets skyld","reason":"Splitt i hver stikkontakt er feil — splitt skjer én gang i hovedfordeling, deretter N og PE adskilt."},{"option_text":"PEN skal aldri splittes — fortsett som PEN til alle kurser","reason":"PEN skal splittes — å fortsette PEN til alle kurser er TN-C, ikke TN-C-S boligstandard."},{"option_text":"Kun i nettstation — ikke i bygget","reason":"Splitt skjer i byggets hovedfordeling — ikke bare i nettstation. Montøren etablerer splittpunkt i tavle."}],"rule":"TN-C-S: PEN inn → splitt i hovedfordeling → N + PE ut. Aldri PEN etter tavle.","exam_strategy":{"look_for":"Spørsmål om hvor PEN splittes i TN-C-S bolig. Kandidaten skal svare hovedfordeling — ett splittpunkt.","keywords":"«hovedfordeling», «splittpunkt», «PEN deles», «deretter N og PE separate».","traps":"«Aldri splittes» er motsatt fasit. «Hver stikk» og «kun nettstation» er feil plassering.","elimination":"Steg 1: TN-C-S krever splitt. Steg 2: Strikk «aldri splitt». Steg 3: Strikk «hver stikk». Steg 4: Strikk nettstation alene. Steg 5: Velg hovedfordeling."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J17 (J17)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PEN etter splittpunkt skal være **separate** N og PE — PEN videreført som enkeltleder til kurser bryter TN-C-S-prinsippet

Hvorfor riktig svar er riktig
Etter splittpunkt skal N og PE være separate ledere — å videreføre PEN som grønn/gul til alle kurser bryter TN-C-S-prinsippet. Farge alene avgjør ikke funksjon: PEN før splitt har dobbelt ansvar (retur + feilstrøm), etter splitt skal det være ren PE til kurser og ren N på N-skinne.

Hva konseptet betyr
PEN før splitt: kombinert nøytral og beskyttelsesjord. Etter splitt: 3-leder + faser med L, N, PE — aldri PEN i kurs. Grønn/gul farge på PEN-inntak forveksles med «det er PE» — montøren må forstå systempunkt, ikke bare farge. Unntak før splitt er spesielle tilfeller — generelt PEN stopper i tavle.

Praktisk eksempel fra elektrikerfaget
Montøren finner gammel tavle der PEN fortsettes som grønn/gul til kurser. Ved ombygging etablerer han korrekt splitt, N-skinne og PE-skinne, og trekker kurser med separate N (blå) og PE (grønn/gul) — ikke PEN videre.

⚠️ Typisk eksamensfelle
«Grønn/gul = PE, så det er OK» er klassisk fargefeil. PEN har PE-funksjon, men etter splitt skal det være adskilte ledere — farge før splitt er ikke «PE i kurs».

Hvorfor de andre svarene er feil
• PEN skal alltid byttes til rød leder etter tavle — PEN skal ikke byttes til rød etter tavle — det skal splittes til N (blå) og PE (grønn/gul), ikke erstattes med fasefarge.
• PEN kan brukes som PE i kurser hvis merket «PE» — Merking «PE» på PEN i kurs etter splitt endrer ikke at PEN i kurs er feil — funksjonen krever adskilte N og PE.
• Feilen er ufarlig i bolig under 50 m² — Boligens størrelse endrer ikke TN-C-S-krav — feilen er like alvorlig under 50 m².

Huskeregel
Etter splitt: N + PE — aldri PEN i kurs. Farge ≠ funksjon før splitt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montør viderefører PEN som grønn/gul til kurser. Kandidaten skal identifisere brudd på splittprinsippet.
• Ord som avslører riktig svar: «PEN etter splitt skal være separate N og PE», «PEN videreført bryter TN-C-S», «grønn/gul farge ≠ PE i kurs».
• Distraktorer som ofte lurer: «Farge = PE» er hovedfellen. «Bytt til rød» og «merket PE» løser ikke systemfeil. «Under 50 m² OK» er feil.
• Slik eliminerer du feil svar: Steg 1: Etter tavle = N + PE, ikke PEN. Steg 2: Strikk fargeargument. Steg 3: Strikk merking/fargebytte. Steg 4: Velg separate ledere.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J18","sort_in_lesson":2,"question_id":"J18","micro_lesson":{"correct_answer":"PEN etter splittpunkt skal være **separate** N og PE — PEN videreført som enkeltleder til kurser bryter TN-C-S-prinsippet","why_correct":"Etter splittpunkt skal N og PE være separate ledere — å videreføre PEN som grønn/gul til alle kurser bryter TN-C-S-prinsippet. Farge alene avgjør ikke funksjon: PEN før splitt har dobbelt ansvar (retur + feilstrøm), etter splitt skal det være ren PE til kurser og ren N på N-skinne.","concept":"PEN før splitt: kombinert nøytral og beskyttelsesjord. Etter splitt: 3-leder + faser med L, N, PE — aldri PEN i kurs. Grønn/gul farge på PEN-inntak forveksles med «det er PE» — montøren må forstå systempunkt, ikke bare farge. Unntak før splitt er spesielle tilfeller — generelt PEN stopper i tavle.","practical":"Montøren finner gammel tavle der PEN fortsettes som grønn/gul til kurser. Ved ombygging etablerer han korrekt splitt, N-skinne og PE-skinne, og trekker kurser med separate N (blå) og PE (grønn/gul) — ikke PEN videre.","exam_trap":"«Grønn/gul = PE, så det er OK» er klassisk fargefeil. PEN har PE-funksjon, men etter splitt skal det være adskilte ledere — farge før splitt er ikke «PE i kurs».","wrong_options":[{"option_text":"PEN skal alltid byttes til rød leder etter tavle","reason":"PEN skal ikke byttes til rød etter tavle — det skal splittes til N (blå) og PE (grønn/gul), ikke erstattes med fasefarge."},{"option_text":"PEN kan brukes som PE i kurser hvis merket «PE»","reason":"Merking «PE» på PEN i kurs etter splitt endrer ikke at PEN i kurs er feil — funksjonen krever adskilte N og PE."},{"option_text":"Feilen er ufarlig i bolig under 50 m²","reason":"Boligens størrelse endrer ikke TN-C-S-krav — feilen er like alvorlig under 50 m²."}],"rule":"Etter splitt: N + PE — aldri PEN i kurs. Farge ≠ funksjon før splitt.","exam_strategy":{"look_for":"Scenario der montør viderefører PEN som grønn/gul til kurser. Kandidaten skal identifisere brudd på splittprinsippet.","keywords":"«PEN etter splitt skal være separate N og PE», «PEN videreført bryter TN-C-S», «grønn/gul farge ≠ PE i kurs».","traps":"«Farge = PE» er hovedfellen. «Bytt til rød» og «merket PE» løser ikke systemfeil. «Under 50 m² OK» er feil.","elimination":"Steg 1: Etter tavle = N + PE, ikke PEN. Steg 2: Strikk fargeargument. Steg 3: Strikk merking/fargebytte. Steg 4: Velg separate ledere."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J18 (J18)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PEN skal normalt **ikke** passere RCD — RCD monteres etter splitt, på kurser med L, N og PE

Hvorfor riktig svar er riktig
PEN skal normalt ikke passere RCD (jordfeilvern) — RCD monteres etter splitt, på kurser med L, N og PE. PEN gjennom RCD gir feil drift fordi summert strøm aldri balanserer (PE-strøm og PEN-funksjon forvirrer sensoren). Typisk TN-C-S: splitt PEN ved tavle; RCD på utgående kurser der krav.

Hva konseptet betyr
RCD måler differanse inn/ut på strømførende ledere den omfatter. PEN fører både arbeidsstrøm og feilstrøm — den skal ikke gjennom 30 mA RCD i inntak. Splittpunkt og RCD-plassering hører sammen i tavleoppsett. RCD erstatter ikke splitt — tvert imot forutsetter splitt at N og PE er adskilt der RCD sitter.

Praktisk eksempel fra elektrikerfaget
Montøren kobler hoved-RCD etter splitt på individuelle kurser (L+N+PE), ikke på PEN-inntak. PEN går til splittpunkt; derfra N til RCD-kurser og PE direkte til PE-skinne — aldri PEN gjennom RCD.

⚠️ Typisk eksamensfelle
«PEN skal alltid gjennom 30 mA RCD i inntak» er vanlig feil — kandidater tror RCD «beskytter hele huset» ved å putte den på PEN.

Hvorfor de andre svarene er feil
• PEN skal alltid gjennom 30 mA RCD i inntak — PEN skal ikke gjennom 30 mA RCD i inntak — RCD etter splitt på kurser med L, N, PE.
• PEN og PE skal kobles sammen etter RCD for å spare ledere — N og PE skal ikke kobles sammen etter RCD — det bryter TN-C-S og er farlig uansett.
• RCD erstatter splittpunkt — RCD erstatter ikke splittpunkt — splitt er obligatorisk i TN-C-S; RCD er tilleggsvern på kurser.

Huskeregel
PEN ikke gjennom RCD. Splitt først → RCD på L+N+PE-kurser der krav.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om PEN og RCD. Kandidaten skal vite at PEN normalt ikke passerer RCD — splitt først.
• Ord som avslører riktig svar: «PEN skal ikke passere RCD», «RCD etter splitt», «L, N og PE», «feil drift summen strømmer».
• Distraktorer som ofte lurer: «PEN gjennom RCD i inntak» er hovedfellen. «N+PE etter RCD» og «RCD erstatter splitt» er også feil.
• Slik eliminerer du feil svar: Steg 1: PEN og RCD = nei. Steg 2: Strikk inntak-RCD på PEN. Steg 3: Strikk N–PE-kobling. Steg 4: Velg RCD etter splitt på kurser.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J19","sort_in_lesson":3,"question_id":"J19","micro_lesson":{"correct_answer":"PEN skal normalt **ikke** passere RCD — RCD monteres etter splitt, på kurser med L, N og PE","why_correct":"PEN skal normalt ikke passere RCD (jordfeilvern) — RCD monteres etter splitt, på kurser med L, N og PE. PEN gjennom RCD gir feil drift fordi summert strøm aldri balanserer (PE-strøm og PEN-funksjon forvirrer sensoren). Typisk TN-C-S: splitt PEN ved tavle; RCD på utgående kurser der krav.","concept":"RCD måler differanse inn/ut på strømførende ledere den omfatter. PEN fører både arbeidsstrøm og feilstrøm — den skal ikke gjennom 30 mA RCD i inntak. Splittpunkt og RCD-plassering hører sammen i tavleoppsett. RCD erstatter ikke splitt — tvert imot forutsetter splitt at N og PE er adskilt der RCD sitter.","practical":"Montøren kobler hoved-RCD etter splitt på individuelle kurser (L+N+PE), ikke på PEN-inntak. PEN går til splittpunkt; derfra N til RCD-kurser og PE direkte til PE-skinne — aldri PEN gjennom RCD.","exam_trap":"«PEN skal alltid gjennom 30 mA RCD i inntak» er vanlig feil — kandidater tror RCD «beskytter hele huset» ved å putte den på PEN.","wrong_options":[{"option_text":"PEN skal alltid gjennom 30 mA RCD i inntak","reason":"PEN skal ikke gjennom 30 mA RCD i inntak — RCD etter splitt på kurser med L, N, PE."},{"option_text":"PEN og PE skal kobles sammen etter RCD for å spare ledere","reason":"N og PE skal ikke kobles sammen etter RCD — det bryter TN-C-S og er farlig uansett."},{"option_text":"RCD erstatter splittpunkt","reason":"RCD erstatter ikke splittpunkt — splitt er obligatorisk i TN-C-S; RCD er tilleggsvern på kurser."}],"rule":"PEN ikke gjennom RCD. Splitt først → RCD på L+N+PE-kurser der krav.","exam_strategy":{"look_for":"Spørsmål om PEN og RCD. Kandidaten skal vite at PEN normalt ikke passerer RCD — splitt først.","keywords":"«PEN skal ikke passere RCD», «RCD etter splitt», «L, N og PE», «feil drift summen strømmer».","traps":"«PEN gjennom RCD i inntak» er hovedfellen. «N+PE etter RCD» og «RCD erstatter splitt» er også feil.","elimination":"Steg 1: PEN og RCD = nei. Steg 2: Strikk inntak-RCD på PEN. Steg 3: Strikk N–PE-kobling. Steg 4: Velg RCD etter splitt på kurser."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J19 (J19)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Bryter skal **ikke** plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med PE gi farlige tilstander; bruk 2-pol bryter eller kursvern

Hvorfor riktig svar er riktig
Bryter skal ikke plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med intakt PE gi farlige tilstander (spenning på kapsling via last). Bruk 2-pol bryter (L+N) eller kursvern for sikker utkobling. PE skal aldri brytes for «å slå av lyset».

Hva konseptet betyr
NEK/FEL krever forsvarlig kobling — typisk bryter i L, eller 2-pol som bryter L og N. 1-pol i N alene: lampe kan fortsatt være spenningssatt via fase; ved visse feil kan PE/kapsling få farlig potensial. Bryter i PE er forbudt — brutt PE = ubeskyttet utstyr uten synlig tegn. Eksamensfelle: «bryter i N er trygt når PE er intakt».

Praktisk eksempel fra elektrikerfaget
Montøren skal montere bryter for belysning i underfordeling — han velger 2-pol bryter (L+N) eller plasserer bryter i L, aldri 1-pol i N alene. PE forblir uavbrutt hele veien.

⚠️ Typisk eksamensfelle
«Bryter i N er OK når PE er intakt» er den vanligste feilen — PE intakt hjelper ikke når N brytes og fase fortsatt er tilkoblet.

Hvorfor de andre svarene er feil
• Bryter i N er alltid OK når PE er intakt — Bryter i N alene er ikke trygt selv med intakt PE — L kan fortsatt være spenningssatt og gi farlige tilstander.
• Bryter i PE er bedre alternativ — Bryter i PE er forbudt — PE skal aldri brytes; det fjerner beskyttelse uten at bruker merker det.
• N skal alltid fjernes — kun L og PE i belysning — N skal ikke fjernes fra belysning — belysning krever L og N for drift; PE er tillegg for beskyttelse, ikke erstatning for N.

Huskeregel
Aldri bryter i N alene. Aldri bryter i PE. Bruk 2-pol (L+N) eller bryter i L.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med 1-pol bryter i N for «å slå av lyset helt». Kandidaten skal avvise — L kan fortsatt være aktiv.
• Ord som avslører riktig svar: «bryter skal ikke i N alene», «N-brudd + L aktiv», «2-pol bryter eller kursvern», «PE intakt hjelper ikke».
• Distraktorer som ofte lurer: «N-bryter OK med PE» er hovedfellen. «Bryter i PE bedre» er absurd men tester PE-regel. «Fjern N» er feil.
• Slik eliminerer du feil svar: Steg 1: Bryter i N alene = farlig. Steg 2: Strikk «OK med PE intakt». Steg 3: Strikk PE-bryter. Steg 4: Velg 2-pol eller kursvern.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J20","sort_in_lesson":4,"question_id":"J20","micro_lesson":{"correct_answer":"Bryter skal **ikke** plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med PE gi farlige tilstander; bruk 2-pol bryter eller kursvern","why_correct":"Bryter skal ikke plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med intakt PE gi farlige tilstander (spenning på kapsling via last). Bruk 2-pol bryter (L+N) eller kursvern for sikker utkobling. PE skal aldri brytes for «å slå av lyset».","concept":"NEK/FEL krever forsvarlig kobling — typisk bryter i L, eller 2-pol som bryter L og N. 1-pol i N alene: lampe kan fortsatt være spenningssatt via fase; ved visse feil kan PE/kapsling få farlig potensial. Bryter i PE er forbudt — brutt PE = ubeskyttet utstyr uten synlig tegn. Eksamensfelle: «bryter i N er trygt når PE er intakt».","practical":"Montøren skal montere bryter for belysning i underfordeling — han velger 2-pol bryter (L+N) eller plasserer bryter i L, aldri 1-pol i N alene. PE forblir uavbrutt hele veien.","exam_trap":"«Bryter i N er OK når PE er intakt» er den vanligste feilen — PE intakt hjelper ikke når N brytes og fase fortsatt er tilkoblet.","wrong_options":[{"option_text":"Bryter i N er alltid OK når PE er intakt","reason":"Bryter i N alene er ikke trygt selv med intakt PE — L kan fortsatt være spenningssatt og gi farlige tilstander."},{"option_text":"Bryter i PE er bedre alternativ","reason":"Bryter i PE er forbudt — PE skal aldri brytes; det fjerner beskyttelse uten at bruker merker det."},{"option_text":"N skal alltid fjernes — kun L og PE i belysning","reason":"N skal ikke fjernes fra belysning — belysning krever L og N for drift; PE er tillegg for beskyttelse, ikke erstatning for N."}],"rule":"Aldri bryter i N alene. Aldri bryter i PE. Bruk 2-pol (L+N) eller bryter i L.","exam_strategy":{"look_for":"Scenario med 1-pol bryter i N for «å slå av lyset helt». Kandidaten skal avvise — L kan fortsatt være aktiv.","keywords":"«bryter skal ikke i N alene», «N-brudd + L aktiv», «2-pol bryter eller kursvern», «PE intakt hjelper ikke».","traps":"«N-bryter OK med PE» er hovedfellen. «Bryter i PE bedre» er absurd men tester PE-regel. «Fjern N» er feil.","elimination":"Steg 1: Bryter i N alene = farlig. Steg 2: Strikk «OK med PE intakt». Steg 3: Strikk PE-bryter. Steg 4: Velg 2-pol eller kursvern."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J20 (J20)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: N (nøytral) — blå

Hvorfor riktig svar er riktig
I normal drift fører nøytrallederen planlagt returstrøm fra lasten tilbake til kilden. Faseleder leverer strøm inn; nøytral tar den tilbake. Beskyttelsesjord skal være strømløs i normal drift og aktiveres først ved feil — den er ikke returleder for arbeidsstrøm.

Hva konseptet betyr
3G2,5 mm² til stikk har tre ledere: fase (brun/sort/grå), nøytral (blå) og beskyttelsesjord (grønn/gul). Nøytral er en strømførende arbeidsleder som bærer returstrøm under normal belastning. PE har sikkerhetsfunksjon: feilstrømvei og potentialutjevning. Samme potensial mellom N og PE i TN betyr ikke at de er utbyttbare — funksjonen er helt forskjellig. PEN finnes kun før splittpunkt i inntak, aldri som enkeltleder i stikk etter tavle.

Praktisk eksempel fra elektrikerfaget
Montøren kobler stikk med 3G2,5: brun til faseklemme, blå til nøytral, grønn/gul til PE. Ved feilsøking måler han spenning fase–nøytral (~230 V) og bekrefter at PE er strømløs i normal drift. Feiler han ved å koble grønn/gul til nøytral «fordi det er jordet uansett», skaper han farlig feilkobling som kan gi arbeidsstrøm i beskyttelsesleder.

⚠️ Typisk eksamensfelle
Mange velger beskyttelsesjord fordi den heter «jord» og føles som returvei. PE fører kun feilstrøm — aldri planlagt arbeidsstrøm. Alternativet om at fase og PE deler retur likt er fysisk feil.

Hvorfor de andre svarene er feil
• PE (grønn/gul) — feilstrøm og utjevning, ikke planlagt arbeidsstrøm — Beskyttelsesjord er feilstrømvei og utjevning — ikke returleder for normal belastning. At den er grønn/gul og «jordet» gjør den ikke til nøytral. Arbeidsstrøm i PE er et alvorlig avvik.
• L og PE deler returstrøm likt — Fase og beskyttelsesjord deler ikke returstrøm i normal drift. Kun nøytral har den rollen. Denne distraktoren tester om kandidaten forstår at PE skal være strømløs i drift.
• PEN i hver stikkontakt — PEN er kombinert nøytral og beskyttelsesjord i inntak før splitt — den finnes ikke i hver stikkontakt. Etter hovedfordeling er det separate N- og PE-ledere.

Huskeregel
Normal drift: fase inn → last → nøytral tilbake. PE = feilstrøm, ikke arbeidsstrøm.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om lederroller i stikkontaktkabel. Kandidaten skal identifisere nøytral som returleder og avvise at PE eller PEN har den funksjonen i normal drift.
• Ord som avslører riktig svar: «arbeidsstrøm tilbake», «normal drift», «3G2,5» og «nøytral/blå» peker mot riktig svar. «PE som retur» og «PEN i stikk» er røde flagg.
• Distraktorer som ofte lurer: Beskyttelsesjord frister fordi den er «jordet» og knyttet til jordingsanlegg. PEN i stikk høres teknisk ut, men gjelder kun før splitt i TN-C-S.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet handler om normal drift — ikke feil. Steg 2: Strikk PE og PEN som returleder. Steg 3: Strikk delt retur mellom fase og PE. Steg 4: Velg nøytral.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J21","sort_in_lesson":5,"question_id":"J21","micro_lesson":{"correct_answer":"N (nøytral) — blå","why_correct":"I normal drift fører nøytrallederen planlagt returstrøm fra lasten tilbake til kilden. Faseleder leverer strøm inn; nøytral tar den tilbake. Beskyttelsesjord skal være strømløs i normal drift og aktiveres først ved feil — den er ikke returleder for arbeidsstrøm.","concept":"3G2,5 mm² til stikk har tre ledere: fase (brun/sort/grå), nøytral (blå) og beskyttelsesjord (grønn/gul). Nøytral er en strømførende arbeidsleder som bærer returstrøm under normal belastning. PE har sikkerhetsfunksjon: feilstrømvei og potentialutjevning. Samme potensial mellom N og PE i TN betyr ikke at de er utbyttbare — funksjonen er helt forskjellig. PEN finnes kun før splittpunkt i inntak, aldri som enkeltleder i stikk etter tavle.","practical":"Montøren kobler stikk med 3G2,5: brun til faseklemme, blå til nøytral, grønn/gul til PE. Ved feilsøking måler han spenning fase–nøytral (~230 V) og bekrefter at PE er strømløs i normal drift. Feiler han ved å koble grønn/gul til nøytral «fordi det er jordet uansett», skaper han farlig feilkobling som kan gi arbeidsstrøm i beskyttelsesleder.","exam_trap":"Mange velger beskyttelsesjord fordi den heter «jord» og føles som returvei. PE fører kun feilstrøm — aldri planlagt arbeidsstrøm. Alternativet om at fase og PE deler retur likt er fysisk feil.","wrong_options":[{"option_text":"PE (grønn/gul) — feilstrøm og utjevning, ikke planlagt arbeidsstrøm","reason":"Beskyttelsesjord er feilstrømvei og utjevning — ikke returleder for normal belastning. At den er grønn/gul og «jordet» gjør den ikke til nøytral. Arbeidsstrøm i PE er et alvorlig avvik."},{"option_text":"L og PE deler returstrøm likt","reason":"Fase og beskyttelsesjord deler ikke returstrøm i normal drift. Kun nøytral har den rollen. Denne distraktoren tester om kandidaten forstår at PE skal være strømløs i drift."},{"option_text":"PEN i hver stikkontakt","reason":"PEN er kombinert nøytral og beskyttelsesjord i inntak før splitt — den finnes ikke i hver stikkontakt. Etter hovedfordeling er det separate N- og PE-ledere."}],"rule":"Normal drift: fase inn → last → nøytral tilbake. PE = feilstrøm, ikke arbeidsstrøm.","exam_strategy":{"look_for":"Konseptspørsmål om lederroller i stikkontaktkabel. Kandidaten skal identifisere nøytral som returleder og avvise at PE eller PEN har den funksjonen i normal drift.","keywords":"«arbeidsstrøm tilbake», «normal drift», «3G2,5» og «nøytral/blå» peker mot riktig svar. «PE som retur» og «PEN i stikk» er røde flagg.","traps":"Beskyttelsesjord frister fordi den er «jordet» og knyttet til jordingsanlegg. PEN i stikk høres teknisk ut, men gjelder kun før splitt i TN-C-S.","elimination":"Steg 1: Spørsmålet handler om normal drift — ikke feil. Steg 2: Strikk PE og PEN som returleder. Steg 3: Strikk delt retur mellom fase og PE. Steg 4: Velg nøytral."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J21 (J21)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Brudd på TN-C-S — N og PE skal være adskilt etter splitt; jumper skaper uønsket arbeidsstrøm i PE og farlige feiltilstander

Hvorfor riktig svar er riktig
Etter at PEN er splittet i hovedfordeling, skal nøytral og beskyttelsesjord følge separate baner — de skal aldri kobles sammen igjen i underfordeling. En jumper mellom N-skinne og PE-skinne bryter TN-C-S-prinsippet, kan gi arbeidsstrøm i PE og skape farlige potensialer på rør og kapslinger ved nøytralfeil.

Hva konseptet betyr
TN-C-S: PEN fra nett → splitt i hovedtavle → separate N og PE ut i anlegget. Eneste tillatte N–PE-forbindelse er ved splittpunkt og hovedutjevning — ikke i underfordelinger. Jumper i garasje eller kjeller «for bedre jording» er klassisk montørfeil. Konsekvenser: uforutsigbar feilstrømfordeling, RCD kan feilutløse eller ikke utløse, potensial på ledende deler ved visse feiltyper.

Praktisk eksempel fra elektrikerfaget
Ved ombygging finner montøren bro mellom N-skinne og PE-skinne i garasjetavle. Selv om hovedtavle har korrekt splitt, gjør denne broen hele anlegget ugyldig med hensyn til NEK 400 kap. 54. Riktig handling: fjern jumper, sørg for at PE-skinne har egen forbindelse til hoved-PE, og verifiser kontinuitet.

⚠️ Typisk eksamensfelle
«Større tverrsnitt gjør det OK» og «påkrevd i underfordelinger» appellerer til praktisk erfaring — men ingen dimensjon eller plassering rettferdiggjør N–PE-gjenforening etter splitt.

Hvorfor de andre svarene er feil
• Tillatt hvis jumper er 6 mm² — 6 mm² eller annet tverrsnitt endrer ikke regelen. N–PE-forbindelse etter splitt er forbudt uansett lederstørrelse — det er et systemprinsipp, ikke et dimensjoneringsspørsmål.
• Påkrevd i alle underfordelinger — Underfordelinger skal ikke ha N–PE-jumper — tvert imot skal PE fortsette uavbrutt og adskilt fra N. Dette alternativet snur logikken helt.
• Kun problem i IT-system — Problemet er spesifikt for TN-systemer med splittet PEN — ikke begrenset til IT. I IT gjelder andre regler, men jumper etter TN-C-S-splitt er feil uansett.

Huskeregel
Etter splitt: N og PE adskilt — aldri jumper i underfordeling.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montøren kobler N-skinne til PE-skinne etter at hovedfordeling allerede har splittet PEN. Kandidaten skal gjenkjenne brudd på TN-C-S og konsekvenser for feilbeskyttelse.
• Ord som avslører riktig svar: «jumper N og PE», «etter splitt», «underfordeling» og «TN-C-S» i oppgaven. «Tillatt med 6 mm²» og «påkrevd i underfordelinger» avslører distraktorer.
• Distraktorer som ofte lurer: Tverrsnittsargumentet frister montører som tenker «tykk leder = tryggere jord». «Kun problem i IT» tester om kandidaten blander systemtyper.
• Slik eliminerer du feil svar: Steg 1: Etter splitt = N og PE aldri sammen. Steg 2: Strikk tverrsnitts-unntak og «påkrevd jumper». Steg 3: Strikk IT-begrensning. Steg 4: Velg brudd på TN-C-S med feilkonsekvenser.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J22","sort_in_lesson":6,"question_id":"J22","micro_lesson":{"correct_answer":"Brudd på TN-C-S — N og PE skal være adskilt etter splitt; jumper skaper uønsket arbeidsstrøm i PE og farlige feiltilstander","why_correct":"Etter at PEN er splittet i hovedfordeling, skal nøytral og beskyttelsesjord følge separate baner — de skal aldri kobles sammen igjen i underfordeling. En jumper mellom N-skinne og PE-skinne bryter TN-C-S-prinsippet, kan gi arbeidsstrøm i PE og skape farlige potensialer på rør og kapslinger ved nøytralfeil.","concept":"TN-C-S: PEN fra nett → splitt i hovedtavle → separate N og PE ut i anlegget. Eneste tillatte N–PE-forbindelse er ved splittpunkt og hovedutjevning — ikke i underfordelinger. Jumper i garasje eller kjeller «for bedre jording» er klassisk montørfeil. Konsekvenser: uforutsigbar feilstrømfordeling, RCD kan feilutløse eller ikke utløse, potensial på ledende deler ved visse feiltyper.","practical":"Ved ombygging finner montøren bro mellom N-skinne og PE-skinne i garasjetavle. Selv om hovedtavle har korrekt splitt, gjør denne broen hele anlegget ugyldig med hensyn til NEK 400 kap. 54. Riktig handling: fjern jumper, sørg for at PE-skinne har egen forbindelse til hoved-PE, og verifiser kontinuitet.","exam_trap":"«Større tverrsnitt gjør det OK» og «påkrevd i underfordelinger» appellerer til praktisk erfaring — men ingen dimensjon eller plassering rettferdiggjør N–PE-gjenforening etter splitt.","wrong_options":[{"option_text":"Tillatt hvis jumper er 6 mm²","reason":"6 mm² eller annet tverrsnitt endrer ikke regelen. N–PE-forbindelse etter splitt er forbudt uansett lederstørrelse — det er et systemprinsipp, ikke et dimensjoneringsspørsmål."},{"option_text":"Påkrevd i alle underfordelinger","reason":"Underfordelinger skal ikke ha N–PE-jumper — tvert imot skal PE fortsette uavbrutt og adskilt fra N. Dette alternativet snur logikken helt."},{"option_text":"Kun problem i IT-system","reason":"Problemet er spesifikt for TN-systemer med splittet PEN — ikke begrenset til IT. I IT gjelder andre regler, men jumper etter TN-C-S-splitt er feil uansett."}],"rule":"Etter splitt: N og PE adskilt — aldri jumper i underfordeling.","exam_strategy":{"look_for":"Scenario der montøren kobler N-skinne til PE-skinne etter at hovedfordeling allerede har splittet PEN. Kandidaten skal gjenkjenne brudd på TN-C-S og konsekvenser for feilbeskyttelse.","keywords":"«jumper N og PE», «etter splitt», «underfordeling» og «TN-C-S» i oppgaven. «Tillatt med 6 mm²» og «påkrevd i underfordelinger» avslører distraktorer.","traps":"Tverrsnittsargumentet frister montører som tenker «tykk leder = tryggere jord». «Kun problem i IT» tester om kandidaten blander systemtyper.","elimination":"Steg 1: Etter splitt = N og PE aldri sammen. Steg 2: Strikk tverrsnitts-unntak og «påkrevd jumper». Steg 3: Strikk IT-begrensning. Steg 4: Velg brudd på TN-C-S med feilkonsekvenser."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J22 (J22)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kombinert funksjon som både nøytral (arbeidsstrøm) og beskyttelsesjord (feilstrøm) — derfor strengere regler enn ren PE

Hvorfor riktig svar er riktig
Før splittpunkt i TN-C-S bærer PEN dobbelt ansvar: den fungerer som nøytral med planlagt returstrøm og som beskyttelsesjord ved feil. Derfor gjelder strengere krav til dimensjonering, kontinuitet og at lederen ikke brytes for «service» — splitt isolerer funksjonene til separate N og PE.

Hva konseptet betyr
PEN (Protective Earth Neutral) finnes fra nett/transformator til hovedfordeling. Normal drift: returstrøm som nøytral. Ved jordfeil: feilstrøm tilbake via samme leder. Merkes typisk blå med grønn/gul striper i Norge. Etter splitt har N kun arbeidsstrøm og PE kun feilstrøm — PEN skal ikke fortsette ut i installasjonen. PEN er et TN-begrep, ikke TT.

Praktisk eksempel fra elektrikerfaget
Montøren ser 4-leder inntak (L, L, L, PEN) i hovedtavle og forstår at grønn/gul-striper på blå leder betyr PEN — ikke ren PE. Ved splitt kobles PEN til både N-skinne og PE-skinne/hovedjordingsklemme. Feil: å fortsette PEN som enkeltleder ut til kurser etter tavle.

⚠️ Typisk eksamensfelle
«PEN = bare jord» eller «PEN = bare nøytral» — begge halve sannheter. PEN kombinerer begge funksjoner. «PEN bare i TT» forveksler systemtyper.

Hvorfor de andre svarene er feil
• Kun beskyttelsesjord — ingen arbeidsstrøm — PEN er ikke kun beskyttelsesjord — den bærer også normal returstrøm som nøytral. Ren PE etter splitt har ikke den doble rollen.
• Kun nøytral — PE er separat i inntak — I TN-C-S-inntak er PE ikke separat fra nøytral — de er kombinert i PEN til splittpunkt. Separat PE og N finnes først etter hovedfordeling.
• PEN brukes bare i TT-system — PEN er typisk for TN-systemer (TN-C, TN-C-S), ikke TT. TT har separat N og PE uten PEN fra nett.

Huskeregel
PEN før splitt = nøytral + beskyttelsesjord i én leder. Strengere regler enn ren PE.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om PEN-lederens karakteristikk før splitt i TN-C-S. Kandidaten skal beskrive dobbelt funksjon — ikke redusere PEN til kun jord eller kun nøytral.
• Ord som avslører riktig svar: «før splittpunkt», «PEN», «kombinert funksjon» og «arbeidsstrøm og feilstrøm» i riktig svar. «Kun beskyttelsesjord» og «PEN i TT» er feil.
• Distraktorer som ofte lurer: «Kun beskyttelsesjord» frister fordi PEN har «Earth» i navnet. «PE separat i inntak» forveksler TN-C-S med TN-S.
• Slik eliminerer du feil svar: Steg 1: PEN = dobbelt ansvar. Steg 2: Strikk «kun jord» og «kun nøytral». Steg 3: Strikk «PEN i TT». Steg 4: Velg kombinert funksjon.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J23","sort_in_lesson":7,"question_id":"J23","micro_lesson":{"correct_answer":"Kombinert funksjon som både nøytral (arbeidsstrøm) og beskyttelsesjord (feilstrøm) — derfor strengere regler enn ren PE","why_correct":"Før splittpunkt i TN-C-S bærer PEN dobbelt ansvar: den fungerer som nøytral med planlagt returstrøm og som beskyttelsesjord ved feil. Derfor gjelder strengere krav til dimensjonering, kontinuitet og at lederen ikke brytes for «service» — splitt isolerer funksjonene til separate N og PE.","concept":"PEN (Protective Earth Neutral) finnes fra nett/transformator til hovedfordeling. Normal drift: returstrøm som nøytral. Ved jordfeil: feilstrøm tilbake via samme leder. Merkes typisk blå med grønn/gul striper i Norge. Etter splitt har N kun arbeidsstrøm og PE kun feilstrøm — PEN skal ikke fortsette ut i installasjonen. PEN er et TN-begrep, ikke TT.","practical":"Montøren ser 4-leder inntak (L, L, L, PEN) i hovedtavle og forstår at grønn/gul-striper på blå leder betyr PEN — ikke ren PE. Ved splitt kobles PEN til både N-skinne og PE-skinne/hovedjordingsklemme. Feil: å fortsette PEN som enkeltleder ut til kurser etter tavle.","exam_trap":"«PEN = bare jord» eller «PEN = bare nøytral» — begge halve sannheter. PEN kombinerer begge funksjoner. «PEN bare i TT» forveksler systemtyper.","wrong_options":[{"option_text":"Kun beskyttelsesjord — ingen arbeidsstrøm","reason":"PEN er ikke kun beskyttelsesjord — den bærer også normal returstrøm som nøytral. Ren PE etter splitt har ikke den doble rollen."},{"option_text":"Kun nøytral — PE er separat i inntak","reason":"I TN-C-S-inntak er PE ikke separat fra nøytral — de er kombinert i PEN til splittpunkt. Separat PE og N finnes først etter hovedfordeling."},{"option_text":"PEN brukes bare i TT-system","reason":"PEN er typisk for TN-systemer (TN-C, TN-C-S), ikke TT. TT har separat N og PE uten PEN fra nett."}],"rule":"PEN før splitt = nøytral + beskyttelsesjord i én leder. Strengere regler enn ren PE.","exam_strategy":{"look_for":"Konseptspørsmål om PEN-lederens karakteristikk før splitt i TN-C-S. Kandidaten skal beskrive dobbelt funksjon — ikke redusere PEN til kun jord eller kun nøytral.","keywords":"«før splittpunkt», «PEN», «kombinert funksjon» og «arbeidsstrøm og feilstrøm» i riktig svar. «Kun beskyttelsesjord» og «PEN i TT» er feil.","traps":"«Kun beskyttelsesjord» frister fordi PEN har «Earth» i navnet. «PE separat i inntak» forveksler TN-C-S med TN-S.","elimination":"Steg 1: PEN = dobbelt ansvar. Steg 2: Strikk «kun jord» og «kun nøytral». Steg 3: Strikk «PEN i TT». Steg 4: Velg kombinert funksjon."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J23 (J23)';
  END IF;

  -- jording-potentialutjevning/pen-pe-n/J24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Følg dokumentasjon for splittpunkt — link/jumper skal håndteres slik at PEN splittes korrekt til N og PE; ikke la N og PE forbli sammen etter splitt unødig

Hvorfor riktig svar er riktig
Tavler leveres ofte med midlertidig forbindelse mellom N-skinne og PE-skinne for fabrikktest. Ved installasjon i TN-C-S bolig må montøren sikre korrekt splitt av PEN og håndtere linken slik at N og PE ikke forblir unødig sammen etter splittpunkt — i tråd med leverandørens dokumentasjon og NEK 400 kap. 54.

Hva konseptet betyr
Splittpunkt er hjertet i TN-C-S: PEN deles til N og PE ved hovedfordeling. Fabrikklink er ikke permanent løsning i ferdig anlegg — den må fjernes eller omkobles etter prosedyre. Hovedjordingsklemme kobler PE-skinne, jordleder fra elektrode og hovedutjevning. Å koble PEN direkte til jordelektrode uten N-skinne bryter systemet.

Praktisk eksempel fra elektrikerfaget
Montøren monterer ferdig koblet tavle og leser installasjonsveiledning: «Fjern removable link etter PEN er splittet og hovedutjevning er koblet.» Han splitter PEN, kobler jordleder til hovedjordingsklemme, og tar ut fabrikklinken. Glemmer han dette, har han i praksis PEN hele veien — klassisk feil ved tavleleveranser.

⚠️ Typisk eksamensfelle
«Fabrikktest overstyrer NEK» — leverandørens testoppsett gjelder ikke ferdig installasjon. «Fjern PE-skinne helt» er absurd, men tester om kandidaten forstår at begge skinner trengs etter splitt.

Hvorfor de andre svarene er feil
• La link sitte — fabrikktest overstyrer NEK — Fabrikktest er midlertidig — den overstyrer ikke NEK 400. Montøren har ansvar for korrekt splitt og endelig kobling ved ferdigstillelse etter FEL § 12.
• Fjern PE-skinne helt — PE-skinne skal ikke fjernes — den er nødvendig for beskyttelsesjord til alle kurser og utjevning. Kun fabrikklinken skal håndteres, ikke hele PE-systemet.
• Koble PEN direkte til jordelektrode uten N-skinne — PEN skal splittes til N og PE — ikke kobles direkte til jordelektrode uten N-skinne. Nøytral må forgrenes til kurser via N-skinne.

Huskeregel
Fabrikklink = midlertidig. Splitt PEN korrekt — N-skinne og PE-skinne adskilt etter tavle.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med ferdig koblet tavle og removable link. Kandidaten skal vite at montøren må sikre korrekt splitt — ikke la fabrikkoppsett stå uendret i TN-C-S.
• Ord som avslører riktig svar: «fabrikktest», «removable link», «splitt PEN» og «dokumentasjon» i oppgaven. «Fabrikktest overstyrer NEK» er klassisk distraktor.
• Distraktorer som ofte lurer: «La link sitte» frister fordi tavle «virker» ved test. «Fjern PE-skinne» og «PEN direkte til elektrode» er ekstreme alternativer som avslører feilforståelse.
• Slik eliminerer du feil svar: Steg 1: Fabrikklink er midlertidig. Steg 2: Strikk «fabrikktest overstyrer NEK». Steg 3: Strikk fjerne PE og direkte PEN–elektrode. Steg 4: Velg korrekt splitt etter dokumentasjon.

Teorikobling
PEN, PE og N — roller og splittpunkt (jording-potentialutjevning/pen-pe-n)
THEORY_JORDING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/pen-pe-n/J24","sort_in_lesson":8,"question_id":"J24","micro_lesson":{"correct_answer":"Følg dokumentasjon for splittpunkt — link/jumper skal håndteres slik at PEN splittes korrekt til N og PE; ikke la N og PE forbli sammen etter splitt unødig","why_correct":"Tavler leveres ofte med midlertidig forbindelse mellom N-skinne og PE-skinne for fabrikktest. Ved installasjon i TN-C-S bolig må montøren sikre korrekt splitt av PEN og håndtere linken slik at N og PE ikke forblir unødig sammen etter splittpunkt — i tråd med leverandørens dokumentasjon og NEK 400 kap. 54.","concept":"Splittpunkt er hjertet i TN-C-S: PEN deles til N og PE ved hovedfordeling. Fabrikklink er ikke permanent løsning i ferdig anlegg — den må fjernes eller omkobles etter prosedyre. Hovedjordingsklemme kobler PE-skinne, jordleder fra elektrode og hovedutjevning. Å koble PEN direkte til jordelektrode uten N-skinne bryter systemet.","practical":"Montøren monterer ferdig koblet tavle og leser installasjonsveiledning: «Fjern removable link etter PEN er splittet og hovedutjevning er koblet.» Han splitter PEN, kobler jordleder til hovedjordingsklemme, og tar ut fabrikklinken. Glemmer han dette, har han i praksis PEN hele veien — klassisk feil ved tavleleveranser.","exam_trap":"«Fabrikktest overstyrer NEK» — leverandørens testoppsett gjelder ikke ferdig installasjon. «Fjern PE-skinne helt» er absurd, men tester om kandidaten forstår at begge skinner trengs etter splitt.","wrong_options":[{"option_text":"La link sitte — fabrikktest overstyrer NEK","reason":"Fabrikktest er midlertidig — den overstyrer ikke NEK 400. Montøren har ansvar for korrekt splitt og endelig kobling ved ferdigstillelse etter FEL § 12."},{"option_text":"Fjern PE-skinne helt","reason":"PE-skinne skal ikke fjernes — den er nødvendig for beskyttelsesjord til alle kurser og utjevning. Kun fabrikklinken skal håndteres, ikke hele PE-systemet."},{"option_text":"Koble PEN direkte til jordelektrode uten N-skinne","reason":"PEN skal splittes til N og PE — ikke kobles direkte til jordelektrode uten N-skinne. Nøytral må forgrenes til kurser via N-skinne."}],"rule":"Fabrikklink = midlertidig. Splitt PEN korrekt — N-skinne og PE-skinne adskilt etter tavle.","exam_strategy":{"look_for":"Scenario med ferdig koblet tavle og removable link. Kandidaten skal vite at montøren må sikre korrekt splitt — ikke la fabrikkoppsett stå uendret i TN-C-S.","keywords":"«fabrikktest», «removable link», «splitt PEN» og «dokumentasjon» i oppgaven. «Fabrikktest overstyrer NEK» er klassisk distraktor.","traps":"«La link sitte» frister fordi tavle «virker» ved test. «Fjern PE-skinne» og «PEN direkte til elektrode» er ekstreme alternativer som avslører feilforståelse.","elimination":"Steg 1: Fabrikklink er midlertidig. Steg 2: Strikk «fabrikktest overstyrer NEK». Steg 3: Strikk fjerne PE og direkte PEN–elektrode. Steg 4: Velg korrekt splitt etter dokumentasjon."},"theory":{"lesson_slug":"jording-potentialutjevning/pen-pe-n","lesson_title":"PEN, PE og N — roller og splittpunkt","theory_ref":"THEORY_JORDING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/pen-pe-n/J24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/pen-pe-n/J24 (J24)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Hovedutjevning kobler hovedjordingsklemme til innkommende ledende deler (rør, konstruksjon) i bygg · Supplerende utjevning kobler lokalt i rom (f.eks. våtrom) mellom utstyr, rør og PE

Hvorfor riktig svar er riktig
Hovedutjevning binder hovedjordingsklemme til innkommende ledende deler i bygget — typisk metall vannrør, avløp og gass ved inntak. Supplerende utjevning kobler lokalt i rom som våtrom ledende deler bruker kan berøre samtidig — armatur, kar og rør — til utjevningspunkt som er koblet til PE-systemet.

Hva konseptet betyr
Potentialutjevning (bonding) sikrer lik potensial mellom ledende deler — ikke identisk med jording alene. Hovedutjevning ved inntak/tavle: byggets hovedledende strukturer og tjenester. Supplerende utjevning: tillegg der hovedutjevning alene ikke er nok — NEK 400-7-701 for våtrom. Supplerende utjevning erstatter ikke PE i kurser — den supplerer. Begge ender på PE/hovedjordingsklemme.

Praktisk eksempel fra elektrikerfaget
Ved ny enebolig kobler montøren hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør og metall avløp. I badet kobler han supplerende utjevning mellom dusjarmatur, badekar og tilgjengelige metallrør — alt via lokal utjevningsklemme tilbake til PE. To nivåer, ett jordingsanlegg.

⚠️ Typisk eksamensfelle
«Supplerende erstatter PE» — PE fra kurs til utstyr og utjevning mellom deler er begge nødvendige. «Kun industri/utendørs» blander plassering med funksjon.

Hvorfor de andre svarene er feil
• Hovedutjevning gjelder kun industri · supplerende kun utendørs — Hovedutjevning gjelder alle byggtyper med ledende inntak — ikke bare industri. Supplerende utjevning er typisk innendørs i våtrom, ikke «kun utendørs».
• Supplerende utjevning erstatter PE i kurser — Supplerende utjevning erstatter ikke PE i kurser. PE fører feilstrøm fra utstyr; utjevning binder ledende deler til hverandre og til PE — begge trengs.
• Begge er identiske — bare ulike navn — Hoved- og supplerende utjevning har ulike omfang og plassering — de er ikke bare ulike navn på det samme. Hoved = bygginngang, supplerende = lokalt i risikozoner.

Huskeregel
Hovedutjevning = inntak/bygg · Supplerende = våtrom/lokalt · Begge → PE.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Definisjonsspørsmål som skiller hovedutjevning og supplerende utjevning. Kandidaten skal plassere hoved ved inntak og supplerende i rom som bad — og vite at supplerende ikke erstatter PE.
• Ord som avslører riktig svar: «hovedjordingsklemme», «innkommende rør», «våtrom» og «lokal utjevning» i riktig svar. «Erstatter PE» og «identiske» er feil.
• Distraktorer som ofte lurer: «Erstatter PE» er vanligste feil — montører tror utjevning i bad gjør stikk-PE overflødig. Industri/utendørs-begrensning forveksler typisk plassering.
• Slik eliminerer du feil svar: Steg 1: To nivåer — hoved vs supplerende. Steg 2: Strikk «erstatter PE» og «identiske». Steg 3: Strikk feil plassering (kun industri/utendørs). Steg 4: Velg inntak vs våtrom.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J25","sort_in_lesson":1,"question_id":"J25","micro_lesson":{"correct_answer":"Hovedutjevning kobler hovedjordingsklemme til innkommende ledende deler (rør, konstruksjon) i bygg · Supplerende utjevning kobler lokalt i rom (f.eks. våtrom) mellom utstyr, rør og PE","why_correct":"Hovedutjevning binder hovedjordingsklemme til innkommende ledende deler i bygget — typisk metall vannrør, avløp og gass ved inntak. Supplerende utjevning kobler lokalt i rom som våtrom ledende deler bruker kan berøre samtidig — armatur, kar og rør — til utjevningspunkt som er koblet til PE-systemet.","concept":"Potentialutjevning (bonding) sikrer lik potensial mellom ledende deler — ikke identisk med jording alene. Hovedutjevning ved inntak/tavle: byggets hovedledende strukturer og tjenester. Supplerende utjevning: tillegg der hovedutjevning alene ikke er nok — NEK 400-7-701 for våtrom. Supplerende utjevning erstatter ikke PE i kurser — den supplerer. Begge ender på PE/hovedjordingsklemme.","practical":"Ved ny enebolig kobler montøren hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør og metall avløp. I badet kobler han supplerende utjevning mellom dusjarmatur, badekar og tilgjengelige metallrør — alt via lokal utjevningsklemme tilbake til PE. To nivåer, ett jordingsanlegg.","exam_trap":"«Supplerende erstatter PE» — PE fra kurs til utstyr og utjevning mellom deler er begge nødvendige. «Kun industri/utendørs» blander plassering med funksjon.","wrong_options":[{"option_text":"Hovedutjevning gjelder kun industri · supplerende kun utendørs","reason":"Hovedutjevning gjelder alle byggtyper med ledende inntak — ikke bare industri. Supplerende utjevning er typisk innendørs i våtrom, ikke «kun utendørs»."},{"option_text":"Supplerende utjevning erstatter PE i kurser","reason":"Supplerende utjevning erstatter ikke PE i kurser. PE fører feilstrøm fra utstyr; utjevning binder ledende deler til hverandre og til PE — begge trengs."},{"option_text":"Begge er identiske — bare ulike navn","reason":"Hoved- og supplerende utjevning har ulike omfang og plassering — de er ikke bare ulike navn på det samme. Hoved = bygginngang, supplerende = lokalt i risikozoner."}],"rule":"Hovedutjevning = inntak/bygg · Supplerende = våtrom/lokalt · Begge → PE.","exam_strategy":{"look_for":"Definisjonsspørsmål som skiller hovedutjevning og supplerende utjevning. Kandidaten skal plassere hoved ved inntak og supplerende i rom som bad — og vite at supplerende ikke erstatter PE.","keywords":"«hovedjordingsklemme», «innkommende rør», «våtrom» og «lokal utjevning» i riktig svar. «Erstatter PE» og «identiske» er feil.","traps":"«Erstatter PE» er vanligste feil — montører tror utjevning i bad gjør stikk-PE overflødig. Industri/utendørs-begrensning forveksler typisk plassering.","elimination":"Steg 1: To nivåer — hoved vs supplerende. Steg 2: Strikk «erstatter PE» og «identiske». Steg 3: Strikk feil plassering (kun industri/utendørs). Steg 4: Velg inntak vs våtrom."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J25 (J25)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Supplerende utjevning skal kobles til **hovedutjevning/PE-system** — lokal klemme alene uten forbindelse til hovedjordingsklemme er ufullstendig

Hvorfor riktig svar er riktig
Supplerende utjevning er del av det totale utjevningssystemet og må være koblet til hovedutjevning og PE-system via hovedjordingsklemme. En lokal utjevningsklemme i bad uten forbindelse tilbake til hovedjord gir isolert «øy» — den oppfyller ikke NEK 400-7-701 og NEK 400 kap. 54.

Hva konseptet betyr
Utjevningskjede: ledende deler i dusjsonen → supplerende utjevningsleder → utjevningsklemme → PE → hovedjordingsklemme → jordingsanlegg. 4 mm² grønn/gul er ofte riktig dimensjon for supplerende utjevning i våtrom — problemet er manglende tilknytning til hovedsystem, ikke tverrsnittet alene. RCD erstatter ikke utjevning — de løser ulike risikoer.

Praktisk eksempel fra elektrikerfaget
Montøren har koblet dusjarmatur, kar og vannrør til lokal klemme med 4 mm² — men glemt leder tilbake til PE-skinne i tavle. Ved verifikasjon måler han brudd i utjevningskjeden. Riktig: trekke utjevningsleder fra lokal klemme til PE/hovedjordingsklemme og dokumentere kontinuitet.

⚠️ Typisk eksamensfelle
«4 mm² er for stort» — dimensjon er sjelden hovedpoeng; manglende kobling til hovedsystem er avviket. «RCD gjør utjevning overflødig» er livsfarlig feilforståelse.

Hvorfor de andre svarene er feil
• 4 mm² er for stort — kun 1,5 mm² tillatt — 4 mm² er normalt akseptabelt for supplerende utjevning i våtrom — hovedavviket er manglende kobling til hovedjordingsklemme/PE, ikke at lederen er for tykk.
• Våtrom krever ingen utjevning når RCD finnes — RCD oppdager lekkasje/differanse — den erstatter ikke krav om potentialutjevning mellom ledende deler i våtrom. NEK 400-7-701 krever utjevning uavhengig av RCD.
• Kun avløpsrør skal utjevnes — ikke dusjarmatur — Utjevning gjelder ikke «kun avløpsrør» — dusjarmatur, badekar og tilgjengelige vannrør inngår typisk. Begrenset til avløp er feil forståelse av 7-701.

Huskeregel
Supplerende utjevning må kobles til hovedjordingsklemme — lokal klemme alene holder ikke.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario i nytt bad der supplerende utjevning er delvis utført men ikke koblet til hovedsystem. Kandidaten skal identifisere manglende forbindelse til PE/hovedjord — ikke dimensjon eller RCD-unntak.
• Ord som avslører riktig svar: «supplerende utjevningsklemme», «mangler kobling til PE/tavle» og «hovedutjevning» i oppgaven. «RCD erstatter utjevning» er distraktor.
• Distraktorer som ofte lurer: 4 mm² «for stort» tester dimensjonering uten grunnlag. «Kun avløpsrør» snevrer inn kravene feil.
• Slik eliminerer du feil svar: Steg 1: Supplerende må kobles til hovedsystem. Steg 2: Strikk tverrsnitts-distraktor. Steg 3: Strikk RCD-unntak og «kun avløp». Steg 4: Velg manglende tilknytning til hovedjord.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J26","sort_in_lesson":2,"question_id":"J26","micro_lesson":{"correct_answer":"Supplerende utjevning skal kobles til **hovedutjevning/PE-system** — lokal klemme alene uten forbindelse til hovedjordingsklemme er ufullstendig","why_correct":"Supplerende utjevning er del av det totale utjevningssystemet og må være koblet til hovedutjevning og PE-system via hovedjordingsklemme. En lokal utjevningsklemme i bad uten forbindelse tilbake til hovedjord gir isolert «øy» — den oppfyller ikke NEK 400-7-701 og NEK 400 kap. 54.","concept":"Utjevningskjede: ledende deler i dusjsonen → supplerende utjevningsleder → utjevningsklemme → PE → hovedjordingsklemme → jordingsanlegg. 4 mm² grønn/gul er ofte riktig dimensjon for supplerende utjevning i våtrom — problemet er manglende tilknytning til hovedsystem, ikke tverrsnittet alene. RCD erstatter ikke utjevning — de løser ulike risikoer.","practical":"Montøren har koblet dusjarmatur, kar og vannrør til lokal klemme med 4 mm² — men glemt leder tilbake til PE-skinne i tavle. Ved verifikasjon måler han brudd i utjevningskjeden. Riktig: trekke utjevningsleder fra lokal klemme til PE/hovedjordingsklemme og dokumentere kontinuitet.","exam_trap":"«4 mm² er for stort» — dimensjon er sjelden hovedpoeng; manglende kobling til hovedsystem er avviket. «RCD gjør utjevning overflødig» er livsfarlig feilforståelse.","wrong_options":[{"option_text":"4 mm² er for stort — kun 1,5 mm² tillatt","reason":"4 mm² er normalt akseptabelt for supplerende utjevning i våtrom — hovedavviket er manglende kobling til hovedjordingsklemme/PE, ikke at lederen er for tykk."},{"option_text":"Våtrom krever ingen utjevning når RCD finnes","reason":"RCD oppdager lekkasje/differanse — den erstatter ikke krav om potentialutjevning mellom ledende deler i våtrom. NEK 400-7-701 krever utjevning uavhengig av RCD."},{"option_text":"Kun avløpsrør skal utjevnes — ikke dusjarmatur","reason":"Utjevning gjelder ikke «kun avløpsrør» — dusjarmatur, badekar og tilgjengelige vannrør inngår typisk. Begrenset til avløp er feil forståelse av 7-701."}],"rule":"Supplerende utjevning må kobles til hovedjordingsklemme — lokal klemme alene holder ikke.","exam_strategy":{"look_for":"Scenario i nytt bad der supplerende utjevning er delvis utført men ikke koblet til hovedsystem. Kandidaten skal identifisere manglende forbindelse til PE/hovedjord — ikke dimensjon eller RCD-unntak.","keywords":"«supplerende utjevningsklemme», «mangler kobling til PE/tavle» og «hovedutjevning» i oppgaven. «RCD erstatter utjevning» er distraktor.","traps":"4 mm² «for stort» tester dimensjonering uten grunnlag. «Kun avløpsrør» snevrer inn kravene feil.","elimination":"Steg 1: Supplerende må kobles til hovedsystem. Steg 2: Strikk tverrsnitts-distraktor. Steg 3: Strikk RCD-unntak og «kun avløp». Steg 4: Velg manglende tilknytning til hovedjord."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J26 (J26)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør, og annet fast utstyr i sonen — koblet til utjevningsklemme

Hvorfor riktig svar er riktig
NEK 400-7-701 krever at ledende deler i dusjsonen som kan berøres samtidig, kobles med supplerende utjevning: dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør av metall, og annet fast utstyr i sonen — alt til utjevningsklemme koblet til PE.

Hva konseptet betyr
Våtrom: redusert kroppsimpedans gjør selv moderate potensialforskjeller farlige. Supplerende utjevning reduserer spenning mellom det du berører samtidig — f.eks. armatur og rør. Plastrør er normalt ikke ledende og utjevnes ikke. PE i stikk dekker utstyrets feilstrømvei — utjevning binder ledende deler i rommet. Fase- og nøytralledere i kursen er ikke utjevningsobjekter.

Praktisk eksempel fra elektrikerfaget
Montøren planlegger bad etter 7-701: identifiserer metall dusjarmatur med utjevningsklemme, innfelte blandebatterier med metallrør synlige, og gulvvarmeskjerm der relevant. Alt kobles til supplerende utjevningsklemme med grønn/gul leder til PE. Plast avløp utelates — det leder ikke strøm.

⚠️ Typisk eksamensfelle
«Alt rør skal utjevnes» uten å skille metall og plast. «Kun synlig PE i stikk» — utjevning gjelder ledende installasjonsdeler, ikke bare kursets beskyttelsesjord.

Hvorfor de andre svarene er feil
• Kun L og N i kursen — Fase- og nøytralledere i kursen er arbeidsledere — de er ikke objekter for supplerende utjevning. Utjevning gjelder ledende deler bruker kan berøre, koblet til PE.
• Kun synlige PE-ledere i stikk — ikke rør — Synlig PE i stikk dekker utstyrets jord — supplerende utjevning gjelder i tillegg rør, armatur og kar i dusjsonen. PE alene i stikk er ikke nok for full 7-701-etterlevelse.
• Kun plast avløpsrør — metall unntatt — Plast avløpsrør er normalt ikke ledende og skal ikke utjevnes. Metall avløp og vannrør skal — «kun plast» snur kravene.

Huskeregel
7-701 dusj: armatur, kar, metall rør og fast utstyr → supplerende utjevning. Plast rør unntatt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om hvilke deler som inngår i supplerende utjevning i dusjsonen. Kandidaten skal liste armatur, kar, metall rør — og skille fra plast og kursets L/N.
• Ord som avslører riktig svar: «dusjarmatur», «badekar», «vann- og avløpsrør», «utjevningsklemme» og «7-701» i riktig svar.
• Distraktorer som ofte lurer: «Alt rør» uten materialskille. «Kun PE i stikk» undervurderer romkrav. «Kun plast avløp» er direkte feil.
• Slik eliminerer du feil svar: Steg 1: Ledende deler i dusjsonen. Steg 2: Strikk L/N i kurs. Steg 3: Strikk «kun stikk-PE» og «kun plast». Steg 4: Velg armatur, kar og metall rør.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J27","sort_in_lesson":3,"question_id":"J27","micro_lesson":{"correct_answer":"Dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør, og annet fast utstyr i sonen — koblet til utjevningsklemme","why_correct":"NEK 400-7-701 krever at ledende deler i dusjsonen som kan berøres samtidig, kobles med supplerende utjevning: dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør av metall, og annet fast utstyr i sonen — alt til utjevningsklemme koblet til PE.","concept":"Våtrom: redusert kroppsimpedans gjør selv moderate potensialforskjeller farlige. Supplerende utjevning reduserer spenning mellom det du berører samtidig — f.eks. armatur og rør. Plastrør er normalt ikke ledende og utjevnes ikke. PE i stikk dekker utstyrets feilstrømvei — utjevning binder ledende deler i rommet. Fase- og nøytralledere i kursen er ikke utjevningsobjekter.","practical":"Montøren planlegger bad etter 7-701: identifiserer metall dusjarmatur med utjevningsklemme, innfelte blandebatterier med metallrør synlige, og gulvvarmeskjerm der relevant. Alt kobles til supplerende utjevningsklemme med grønn/gul leder til PE. Plast avløp utelates — det leder ikke strøm.","exam_trap":"«Alt rør skal utjevnes» uten å skille metall og plast. «Kun synlig PE i stikk» — utjevning gjelder ledende installasjonsdeler, ikke bare kursets beskyttelsesjord.","wrong_options":[{"option_text":"Kun L og N i kursen","reason":"Fase- og nøytralledere i kursen er arbeidsledere — de er ikke objekter for supplerende utjevning. Utjevning gjelder ledende deler bruker kan berøre, koblet til PE."},{"option_text":"Kun synlige PE-ledere i stikk — ikke rør","reason":"Synlig PE i stikk dekker utstyrets jord — supplerende utjevning gjelder i tillegg rør, armatur og kar i dusjsonen. PE alene i stikk er ikke nok for full 7-701-etterlevelse."},{"option_text":"Kun plast avløpsrør — metall unntatt","reason":"Plast avløpsrør er normalt ikke ledende og skal ikke utjevnes. Metall avløp og vannrør skal — «kun plast» snur kravene."}],"rule":"7-701 dusj: armatur, kar, metall rør og fast utstyr → supplerende utjevning. Plast rør unntatt.","exam_strategy":{"look_for":"Spørsmål om hvilke deler som inngår i supplerende utjevning i dusjsonen. Kandidaten skal liste armatur, kar, metall rør — og skille fra plast og kursets L/N.","keywords":"«dusjarmatur», «badekar», «vann- og avløpsrør», «utjevningsklemme» og «7-701» i riktig svar.","traps":"«Alt rør» uten materialskille. «Kun PE i stikk» undervurderer romkrav. «Kun plast avløp» er direkte feil.","elimination":"Steg 1: Ledende deler i dusjsonen. Steg 2: Strikk L/N i kurs. Steg 3: Strikk «kun stikk-PE» og «kun plast». Steg 4: Velg armatur, kar og metall rør."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J27 (J27)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning — «henger på flis» er ikke godkjent jordforbindelse

Hvorfor riktig svar er riktig
Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning med definert leder — «henger på flis» gir ikke dokumentert elektrisk forbindelse. Mekanisk feste via flis og mur er ikke godkjent jordforbindelse; potensialforskjell kan oppstå mellom armatur og andre ledende deler i våtrommet.

Hva konseptet betyr
Utjevningsklemme på armatur er produsentens signal om at utjevning kreves. NEK 400-7-701: ledende deler i våtrom skal ha felles potensial. Flis er isolerende — den leder ikke strøm pålitelig. Klasse II (dobbeltisolert) kan være uten PE-krav, men metallarmatur med utjevningsklemme er klasse I eller har utjevningskrav — ikke automatisk klasse II.

Praktisk eksempel fra elektrikerfaget
Eier vil spare kabel ved speil med integrert belysning i bad. Montøren ser utjevningsklemme på armatur og forklarer at grønn/gul utjevningsleder må føres til supplerende utjevningsklemme — uavhengig av at speilet henger på flisvegg. Verifiserer kontinuitet ved ferdigstillelse.

⚠️ Typisk eksamensfelle
«Flis er ledende nok» — flis og fugemasse er ikke dokumentert utjevning. «Klasse II alltid uten utjevning» — utjevningsklemme tilsier noe annet. «Utjevning kun for badekar» snevrer 7-701 feil.

Hvorfor de andre svarene er feil
• Flis er ledende nok — ekstra leder unødvendig — Fliser og fugemasse er ikke godkjent erstatning for utjevningsleder. Potensialutjevning krever definert, verifiserbar elektrisk forbindelse — ikke tilfeldig mekanisk kontakt.
• Speil med lys er klasse II — alltid uten utjevning — Klasse II har dobbelt/forsterket isolasjon uten PE-krav — men armatur med utjevningsklemme indikerer behov for utjevning. Ikke alle speil med lys er klasse II.
• Utjevning i våtrom gjelder kun badekar — Supplerende utjevning i våtrom gjelder alle relevante ledende deler i sonen — ikke bare badekar. Dusjarmatur og annet fast utstyr inngår.

Huskeregel
Utjevningsklemme = koble til supplerende utjevning. Flis/feste er ikke jordforbindelse.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der eier/montør vil droppe utjevningsleder til speil/armatur i bad. Kandidaten skal avvise «flis som jord» og kreve kobling til supplerende utjevning.
• Ord som avslører riktig svar: «utjevningsklemme», «henger på flis», «våtrom» og «ekstra jordleder» i oppgaven.
• Distraktorer som ofte lurer: Flis som leder frister fordi det «ser solid ut». Klasse II-unntak brukes feilaktig på utstyr med utjevningsklemme.
• Slik eliminerer du feil svar: Steg 1: Utjevningsklemme = krav. Steg 2: Strikk flis og klasse II-generalisering. Steg 3: Strikk «kun badekar». Steg 4: Velg kobling til supplerende utjevning.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J28","sort_in_lesson":4,"question_id":"J28","micro_lesson":{"correct_answer":"Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning — «henger på flis» er ikke godkjent jordforbindelse","why_correct":"Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning med definert leder — «henger på flis» gir ikke dokumentert elektrisk forbindelse. Mekanisk feste via flis og mur er ikke godkjent jordforbindelse; potensialforskjell kan oppstå mellom armatur og andre ledende deler i våtrommet.","concept":"Utjevningsklemme på armatur er produsentens signal om at utjevning kreves. NEK 400-7-701: ledende deler i våtrom skal ha felles potensial. Flis er isolerende — den leder ikke strøm pålitelig. Klasse II (dobbeltisolert) kan være uten PE-krav, men metallarmatur med utjevningsklemme er klasse I eller har utjevningskrav — ikke automatisk klasse II.","practical":"Eier vil spare kabel ved speil med integrert belysning i bad. Montøren ser utjevningsklemme på armatur og forklarer at grønn/gul utjevningsleder må føres til supplerende utjevningsklemme — uavhengig av at speilet henger på flisvegg. Verifiserer kontinuitet ved ferdigstillelse.","exam_trap":"«Flis er ledende nok» — flis og fugemasse er ikke dokumentert utjevning. «Klasse II alltid uten utjevning» — utjevningsklemme tilsier noe annet. «Utjevning kun for badekar» snevrer 7-701 feil.","wrong_options":[{"option_text":"Flis er ledende nok — ekstra leder unødvendig","reason":"Fliser og fugemasse er ikke godkjent erstatning for utjevningsleder. Potensialutjevning krever definert, verifiserbar elektrisk forbindelse — ikke tilfeldig mekanisk kontakt."},{"option_text":"Speil med lys er klasse II — alltid uten utjevning","reason":"Klasse II har dobbelt/forsterket isolasjon uten PE-krav — men armatur med utjevningsklemme indikerer behov for utjevning. Ikke alle speil med lys er klasse II."},{"option_text":"Utjevning i våtrom gjelder kun badekar","reason":"Supplerende utjevning i våtrom gjelder alle relevante ledende deler i sonen — ikke bare badekar. Dusjarmatur og annet fast utstyr inngår."}],"rule":"Utjevningsklemme = koble til supplerende utjevning. Flis/feste er ikke jordforbindelse.","exam_strategy":{"look_for":"Scenario der eier/montør vil droppe utjevningsleder til speil/armatur i bad. Kandidaten skal avvise «flis som jord» og kreve kobling til supplerende utjevning.","keywords":"«utjevningsklemme», «henger på flis», «våtrom» og «ekstra jordleder» i oppgaven.","traps":"Flis som leder frister fordi det «ser solid ut». Klasse II-unntak brukes feilaktig på utstyr med utjevningsklemme.","elimination":"Steg 1: Utjevningsklemme = krav. Steg 2: Strikk flis og klasse II-generalisering. Steg 3: Strikk «kun badekar». Steg 4: Velg kobling til supplerende utjevning."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J28 (J28)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Sikre felles potensial mellom eksterne ledende deler og anleggets PE — redusere spenning ved feil på inntak

Hvorfor riktig svar er riktig
Hovedutjevningsleder sikrer felles potensial mellom innkommende ledende tjenester — som metall vannrør — og anleggets PE/jordingsanlegg. Ved feil utenfor anlegget unngås farlig potensialforskjell inn i bygget mellom rør og jordet utstyr bruker kan berøre samtidig.

Hva konseptet betyr
Hovedutjevning (main protective bonding) ved inntak: kobler hovedjordingsklemme til ledende deler fra utenfor — vann, gass, varme (metall) der relevant. Formål: lik potensial ved feil, ikke å føre arbeidsstrøm. Vannrør kobles til PE/hovedjordingsklemme — aldri til N-skinne. Erstatter ikke hovedsikring — det er vern, ikke utjevning.

Praktisk eksempel fra elektrikerfaget
Ved ny enebolig kobler montøren 6 mm² (typisk) hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør rett etter vannmåler. Ved feil på nettsiden av inntak heves ikke røret til farlig potensial i forhold til vaskemaskinens kapsling — begge er utjevnet til samme jordingsanlegg.

⚠️ Typisk eksamensfelle
«Vannrør fører strøm» eller «koble til nøytral» — hovedutjevning er sikkerhetsforbindelse, ikke arbeidsleder. «Erstatter sikring» blander vern og utjevning.

Hvorfor de andre svarene er feil
• Føre arbeidsstrøm fra vannrør — Hovedutjevning fører ikke arbeidsstrøm fra vannrør — den sikrer felles potensial ved feil. Vannrør er ikke returleder for elektrisk last.
• Erstatte hovedsikring — Hovedutjevning erstatter ikke hovedsikring eller kursvern — den er beskyttelsestiltak mot potensialforskjell, ikke overstrømsvern.
• Koble vannrør direkte til N-skinne — Vannrør utjevnes til PE/hovedjordingsklemme — aldri til N-skinne. Kobling til nøytral ville blande arbeids- og beskyttelsessystem.

Huskeregel
Hovedutjevning: ledende inntak → hovedjordingsklemme. Potensialutjevning — ikke arbeidsstrøm.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om formål med hovedutjevningsleder til vannrør. Kandidaten skal velge felles potensial/redusert spenning ved feil — ikke strømføring eller vernerstatning.
• Ord som avslører riktig svar: «felles potensial», «hovedjordingsklemme», «innkommende vannrør» og «redusere spenning ved feil».
• Distraktorer som ofte lurer: Arbeidsstrøm i rør og nøytral-kobling er klassiske feil. «Erstatter sikring» tester blanding av kap. 43 og kap. 54.
• Slik eliminerer du feil svar: Steg 1: Utjevning = potensial, ikke strøm. Steg 2: Strikk arbeidsstrøm og N-kobling. Steg 3: Strikk sikringserstatning. Steg 4: Velg felles potensial med PE.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J29","sort_in_lesson":5,"question_id":"J29","micro_lesson":{"correct_answer":"Sikre felles potensial mellom eksterne ledende deler og anleggets PE — redusere spenning ved feil på inntak","why_correct":"Hovedutjevningsleder sikrer felles potensial mellom innkommende ledende tjenester — som metall vannrør — og anleggets PE/jordingsanlegg. Ved feil utenfor anlegget unngås farlig potensialforskjell inn i bygget mellom rør og jordet utstyr bruker kan berøre samtidig.","concept":"Hovedutjevning (main protective bonding) ved inntak: kobler hovedjordingsklemme til ledende deler fra utenfor — vann, gass, varme (metall) der relevant. Formål: lik potensial ved feil, ikke å føre arbeidsstrøm. Vannrør kobles til PE/hovedjordingsklemme — aldri til N-skinne. Erstatter ikke hovedsikring — det er vern, ikke utjevning.","practical":"Ved ny enebolig kobler montøren 6 mm² (typisk) hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør rett etter vannmåler. Ved feil på nettsiden av inntak heves ikke røret til farlig potensial i forhold til vaskemaskinens kapsling — begge er utjevnet til samme jordingsanlegg.","exam_trap":"«Vannrør fører strøm» eller «koble til nøytral» — hovedutjevning er sikkerhetsforbindelse, ikke arbeidsleder. «Erstatter sikring» blander vern og utjevning.","wrong_options":[{"option_text":"Føre arbeidsstrøm fra vannrør","reason":"Hovedutjevning fører ikke arbeidsstrøm fra vannrør — den sikrer felles potensial ved feil. Vannrør er ikke returleder for elektrisk last."},{"option_text":"Erstatte hovedsikring","reason":"Hovedutjevning erstatter ikke hovedsikring eller kursvern — den er beskyttelsestiltak mot potensialforskjell, ikke overstrømsvern."},{"option_text":"Koble vannrør direkte til N-skinne","reason":"Vannrør utjevnes til PE/hovedjordingsklemme — aldri til N-skinne. Kobling til nøytral ville blande arbeids- og beskyttelsessystem."}],"rule":"Hovedutjevning: ledende inntak → hovedjordingsklemme. Potensialutjevning — ikke arbeidsstrøm.","exam_strategy":{"look_for":"Konseptspørsmål om formål med hovedutjevningsleder til vannrør. Kandidaten skal velge felles potensial/redusert spenning ved feil — ikke strømføring eller vernerstatning.","keywords":"«felles potensial», «hovedjordingsklemme», «innkommende vannrør» og «redusere spenning ved feil».","traps":"Arbeidsstrøm i rør og nøytral-kobling er klassiske feil. «Erstatter sikring» tester blanding av kap. 43 og kap. 54.","elimination":"Steg 1: Utjevning = potensial, ikke strøm. Steg 2: Strikk arbeidsstrøm og N-kobling. Steg 3: Strikk sikringserstatning. Steg 4: Velg felles potensial med PE."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J29 (J29)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Plastrør er normalt ikke ledende — hovedutjevning til vann kan **bortfalle**; dokumenter endring; øvrig utjevning i våtrom gjelder fortsatt

Hvorfor riktig svar er riktig
Plastrør (PEX) er normalt ikke ledende — hovedutjevning til vanninntak kan da bortfalle fordi det ikke finnes ledende vannrør å utjevne. Montøren bør dokumentere endringen. Supplerende utjevning i våtrom for armatur, kar og metallrør gjelder fortsatt uavhengig av plast inntak.

Hva konseptet betyr
Hovedutjevning gjelder ledende deler — typisk metall vann-, gass- og avløpsrør ved inntak. Bytte til PEX fjerner det ledende inntaksobjektet. Det betyr ikke at all utjevning i huset kan fjernes — bad har egne 7-701-krav. Plastrør kobles ikke til nøytral — det er ikke en erstatning for PE. Obligatorisk 16 mm² til plast finnes ikke.

Praktisk eksempel fra elektrikerfaget
Ved renovering byttes kobber vannrør med PEX hele veien til vannmåler. Montøren vurderer om gammel hovedutjevningsklemme til vann kan fjernes — dokumenterer i rapport at inntak ikke lenger er ledende. I badet fortsetter han supplerende utjevning til dusjarmatur og synlige metallrør.

⚠️ Typisk eksamensfelle
«Rør = alltid utjevnes» — material må vurderes. «All utjevning kan fjernes» overgeneralisering fra ett plastinntak. «PEX til nøytral» er absurd men tester systemforståelse.

Hvorfor de andre svarene er feil
• Hovedutjevning til plastrør er obligatorisk med 16 mm² — Det finnes ikke krav om obligatorisk hovedutjevning til plastrør med 16 mm² — plast leder normalt ikke og utjevnes ikke.
• All utjevning i huset kan fjernes — At vanninntak blir plast fjerner ikke supplerende utjevning i våtrom eller andre ledende deler i bygget. «All utjevning» er feil generalisering.
• PEX krever kobling til N i stedet for PE — PEX kobles ikke til nøytral — plastrør er ikke en elektrisk leder. Utjevning skjer via PE, ikke nøytral.

Huskeregel
Hovedutjevning gjelder ledende inntak. Plast vann → ofte bortfall. Bad-utjevning gjelder uansett.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med bytte fra kobber til PEX vannrør. Kandidaten skal vurdere bortfall av hovedutjevning til vann, dokumentasjon, og at våtromsutjevning består.
• Ord som avslører riktig svar: «PEX/plast», «ikke ledende», «hovedutjevning bortfaller», «dokumenter» og «våtrom gjelder fortsatt».
• Distraktorer som ofte lurer: «Alltid utjevne rør» uten materialskille. «Fjern all utjevning» og «PEX til nøytral» er ekstreme distraktorer.
• Slik eliminerer du feil svar: Steg 1: Plast = ikke ledende inntak. Steg 2: Strikk obligatorisk plast-utjevning og «fjern alt». Steg 3: Strikk nøytral-kobling. Steg 4: Velg bortfall hovedutjevning vann + våtrom gjelder.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J30","sort_in_lesson":6,"question_id":"J30","micro_lesson":{"correct_answer":"Plastrør er normalt ikke ledende — hovedutjevning til vann kan **bortfalle**; dokumenter endring; øvrig utjevning i våtrom gjelder fortsatt","why_correct":"Plastrør (PEX) er normalt ikke ledende — hovedutjevning til vanninntak kan da bortfalle fordi det ikke finnes ledende vannrør å utjevne. Montøren bør dokumentere endringen. Supplerende utjevning i våtrom for armatur, kar og metallrør gjelder fortsatt uavhengig av plast inntak.","concept":"Hovedutjevning gjelder ledende deler — typisk metall vann-, gass- og avløpsrør ved inntak. Bytte til PEX fjerner det ledende inntaksobjektet. Det betyr ikke at all utjevning i huset kan fjernes — bad har egne 7-701-krav. Plastrør kobles ikke til nøytral — det er ikke en erstatning for PE. Obligatorisk 16 mm² til plast finnes ikke.","practical":"Ved renovering byttes kobber vannrør med PEX hele veien til vannmåler. Montøren vurderer om gammel hovedutjevningsklemme til vann kan fjernes — dokumenterer i rapport at inntak ikke lenger er ledende. I badet fortsetter han supplerende utjevning til dusjarmatur og synlige metallrør.","exam_trap":"«Rør = alltid utjevnes» — material må vurderes. «All utjevning kan fjernes» overgeneralisering fra ett plastinntak. «PEX til nøytral» er absurd men tester systemforståelse.","wrong_options":[{"option_text":"Hovedutjevning til plastrør er obligatorisk med 16 mm²","reason":"Det finnes ikke krav om obligatorisk hovedutjevning til plastrør med 16 mm² — plast leder normalt ikke og utjevnes ikke."},{"option_text":"All utjevning i huset kan fjernes","reason":"At vanninntak blir plast fjerner ikke supplerende utjevning i våtrom eller andre ledende deler i bygget. «All utjevning» er feil generalisering."},{"option_text":"PEX krever kobling til N i stedet for PE","reason":"PEX kobles ikke til nøytral — plastrør er ikke en elektrisk leder. Utjevning skjer via PE, ikke nøytral."}],"rule":"Hovedutjevning gjelder ledende inntak. Plast vann → ofte bortfall. Bad-utjevning gjelder uansett.","exam_strategy":{"look_for":"Scenario med bytte fra kobber til PEX vannrør. Kandidaten skal vurdere bortfall av hovedutjevning til vann, dokumentasjon, og at våtromsutjevning består.","keywords":"«PEX/plast», «ikke ledende», «hovedutjevning bortfaller», «dokumenter» og «våtrom gjelder fortsatt».","traps":"«Alltid utjevne rør» uten materialskille. «Fjern all utjevning» og «PEX til nøytral» er ekstreme distraktorer.","elimination":"Steg 1: Plast = ikke ledende inntak. Steg 2: Strikk obligatorisk plast-utjevning og «fjern alt». Steg 3: Strikk nøytral-kobling. Steg 4: Velg bortfall hovedutjevning vann + våtrom gjelder."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J30 (J30)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Lav spenning kan skyldes strøm i PE/utjevning under drift eller dårlig kontakt — utjevning skal gi **nær samme potensial**; undersøk koblinger og kontinuitet til hovedjord

Hvorfor riktig svar er riktig
I et korrekt utjevnet system skal samtidig berørbare deler ha nær samme potensial — 0,8 V mellom armatur og avløp som begge er koblet til samme klemme tyder på dårlig kontakt, løs kobling eller strøm i PE/utjevning under drift. Det utløser undersøkelse av klemmer, lederdimensjon og kontinuitet til hovedjord — ikke passiv aksept.

Hva konseptet betyr
Potentialutjevning skal minimere spenning mellom deler bruker berører samtidig. Selv «lave» volt i våtrom kan gi mer strøm gjennom kroppen pga. redusert hudmotstand. Målt spenning kan skyldes: dårlig klemme, delt strøm i utjevningsleder, induktiv/kapasitiv kopling, eller feil i koblingsskjema. 0,8 V er ikke automatisk «OK» uten kontekst — verifikasjon krever vurdering.

Praktisk eksempel fra elektrikerfaget
Elevarbeider måler 0,8 V mellom dusjarmatur og avløpsrør — begge skal være utjevnet. Han sjekker klemmene, strammer løse forbindelser, måler kontinuitet til hovedjordingsklemme og vurderer om strøm flyter i utjevningsleder under drift. Finner løs klemme og utbedrer — spenningen faller til nesten null.

⚠️ Typisk eksamensfelle
«0,8 V er alltid akseptabelt» — utjevning skal gi minimal forskjell; måling trigger sjekk. «Beviser at utjevning er unødvendig» snur logikken. «Koble avløp til fase» er livsfarlig distraktor.

Hvorfor de andre svarene er feil
• 0,8 V er alltid akseptabelt — ingen handling — 0,8 V er ikke automatisk akseptabelt mellom utjevnede deler i våtrom — det indikerer at noe bør undersøkes. Passiv aksept uten feilsøk er feil faglig praksis.
• Målingen beviser at utjevning er unødvendig — Målt potensialforskjell tyder på at utjevningen ikke fungerer optimalt — det beviser ikke at utjevning er overflødig, tvert imot at den bør forbedres.
• Koble avløp direkte til L for utjevning — Kobling av avløp til fase er livsfarlig og absurd — det løser ingen utjevningsproblem og skaper direkte berøringsfare.

Huskeregel
Utjevnet system = minimal potensialforskjell. Målt spenning → sjekk klemmer og kontinuitet til hovedjord.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med spenningsmåling mellom utjevnede deler i ferdig bad. Kandidaten skal tolke avvik som tegn på feil — ikke akseptere eller fjerne utjevning.
• Ord som avslører riktig svar: «0,8 V», «samme klemme», «utjevning», «undersøk koblinger» og «kontinuitet til hovedjord».
• Distraktorer som ofte lurer: «Alltid akseptabelt» frister kandidater som vil unngå arbeid. «Unødvendig utjevning» og fase-kobling er feil retning.
• Slik eliminerer du feil svar: Steg 1: Utjevnet = lav forskjell. Steg 2: 0,8 V → undersøk. Steg 3: Strikk «akseptabelt uten handling» og «fjern utjevning». Steg 4: Velg feilsøk av koblinger.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J31","sort_in_lesson":7,"question_id":"J31","micro_lesson":{"correct_answer":"Lav spenning kan skyldes strøm i PE/utjevning under drift eller dårlig kontakt — utjevning skal gi **nær samme potensial**; undersøk koblinger og kontinuitet til hovedjord","why_correct":"I et korrekt utjevnet system skal samtidig berørbare deler ha nær samme potensial — 0,8 V mellom armatur og avløp som begge er koblet til samme klemme tyder på dårlig kontakt, løs kobling eller strøm i PE/utjevning under drift. Det utløser undersøkelse av klemmer, lederdimensjon og kontinuitet til hovedjord — ikke passiv aksept.","concept":"Potentialutjevning skal minimere spenning mellom deler bruker berører samtidig. Selv «lave» volt i våtrom kan gi mer strøm gjennom kroppen pga. redusert hudmotstand. Målt spenning kan skyldes: dårlig klemme, delt strøm i utjevningsleder, induktiv/kapasitiv kopling, eller feil i koblingsskjema. 0,8 V er ikke automatisk «OK» uten kontekst — verifikasjon krever vurdering.","practical":"Elevarbeider måler 0,8 V mellom dusjarmatur og avløpsrør — begge skal være utjevnet. Han sjekker klemmene, strammer løse forbindelser, måler kontinuitet til hovedjordingsklemme og vurderer om strøm flyter i utjevningsleder under drift. Finner løs klemme og utbedrer — spenningen faller til nesten null.","exam_trap":"«0,8 V er alltid akseptabelt» — utjevning skal gi minimal forskjell; måling trigger sjekk. «Beviser at utjevning er unødvendig» snur logikken. «Koble avløp til fase» er livsfarlig distraktor.","wrong_options":[{"option_text":"0,8 V er alltid akseptabelt — ingen handling","reason":"0,8 V er ikke automatisk akseptabelt mellom utjevnede deler i våtrom — det indikerer at noe bør undersøkes. Passiv aksept uten feilsøk er feil faglig praksis."},{"option_text":"Målingen beviser at utjevning er unødvendig","reason":"Målt potensialforskjell tyder på at utjevningen ikke fungerer optimalt — det beviser ikke at utjevning er overflødig, tvert imot at den bør forbedres."},{"option_text":"Koble avløp direkte til L for utjevning","reason":"Kobling av avløp til fase er livsfarlig og absurd — det løser ingen utjevningsproblem og skaper direkte berøringsfare."}],"rule":"Utjevnet system = minimal potensialforskjell. Målt spenning → sjekk klemmer og kontinuitet til hovedjord.","exam_strategy":{"look_for":"Scenario med spenningsmåling mellom utjevnede deler i ferdig bad. Kandidaten skal tolke avvik som tegn på feil — ikke akseptere eller fjerne utjevning.","keywords":"«0,8 V», «samme klemme», «utjevning», «undersøk koblinger» og «kontinuitet til hovedjord».","traps":"«Alltid akseptabelt» frister kandidater som vil unngå arbeid. «Unødvendig utjevning» og fase-kobling er feil retning.","elimination":"Steg 1: Utjevnet = lav forskjell. Steg 2: 0,8 V → undersøk. Steg 3: Strikk «akseptabelt uten handling» og «fjern utjevning». Steg 4: Velg feilsøk av koblinger."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J31 (J31)';
  END IF;

  -- jording-potentialutjevning/potentialutjevning/J32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: NEK 400-7-701

Hvorfor riktig svar er riktig
NEK 400-7-701 er delstandarden for elektriske installasjoner i våtrom — badekar og dusj — med krav til soner, IP-grad, utjevning og tillatt utstyr. Dette er riktig regelverk for bad/dusj — ikke 7-722 (elbillading), ikke kap. 43 alene (overstrømsvern), og ikke FEL § 27 isolert.

Hva konseptet betyr
NEK 400:2022 del 7 har spesialinstallasjoner: 7-701 = våtrom, 7-722 = elbillading, 7-712 = solceller osv. Kap. 54 (jording/utjevning) gjelder generelt, men våtromsspesifikke soner og utjevningskrav står i 7-701. Kap. 43 = overstrømsvern. FEL § 20–21 krever sjokkbeskyttelse, men detaljkrav for bad finnes i NEK 400-7-701.

Praktisk eksempel fra elektrikerfaget
Montøren skal prosjektere nytt bad og slår opp NEK 400-7-701 for sone 0, 1 og 2, IP-krav på armaturer og krav til supplerende utjevning. Finner han 7-722, leser han krav for ladeboks — feil rom, feil norm. Kombinerer 7-701 med kap. 54 for utjevningsprinsipper.

⚠️ Typisk eksamensfelle
7-722 = elbillading i 2022-struktur — mange forveksler med våtrom fra eldre materiell. Kap. 43 frister fordi «vern» føles relevant. FEL alene gir ikke soneplan.

Hvorfor de andre svarene er feil
• NEK 400-7-722 — NEK 400-7-722 gjelder lading av elbil — ikke våtrom. I 2022-utgaven er dette en av de vanligste kapittelforvekslingene på ELE3030.
• NEK 400 kap. 43 alene — Kap. 43 dekker overstrømsvern og beskyttelse mot overlast — ikke våtromsoner, IP i dusj eller supplerende utjevning.
• FEL § 27 alene — FEL § 27 og generelle FEL-paragrafer krever forsvarlig anlegg, men spesifikke krav til bad/dusj (soner, IP, utjevning) står i NEK 400-7-701 — ikke FEL alene.

Huskeregel
Våtrom/bad/dusj → NEK 400-7-701. 722 = elbil. Kap. 43 = vern — ikke våtrom.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Navigasjonsoppgave: hvilket regelverk for våtrom? Kandidaten skal plassere bad/dusj i 7-701 og skille fra 7-722, kap. 43 og FEL isolert.
• Ord som avslører riktig svar: «våtrom», «soner», «utjevning», «IP» og «7-701» hører sammen. «722» og «kap. 43» er feil sted.
• Distraktorer som ofte lurer: 7-722 er sterkeste distraktor — sjekk alltid 2022-nummerering. Kap. 43 frister for alt «elektrisk sikkerhet».
• Slik eliminerer du feil svar: Steg 1: Våtrom = del 7. Steg 2: Strikk 722 (elbil). Steg 3: Strikk kap. 43 og FEL alene. Steg 4: Velg 7-701.

Teorikobling
Potentialutjevning og utjevningsledere (jording-potentialutjevning/potentialutjevning)
THEORY_JORDING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/potentialutjevning/J32","sort_in_lesson":8,"question_id":"J32","micro_lesson":{"correct_answer":"NEK 400-7-701","why_correct":"NEK 400-7-701 er delstandarden for elektriske installasjoner i våtrom — badekar og dusj — med krav til soner, IP-grad, utjevning og tillatt utstyr. Dette er riktig regelverk for bad/dusj — ikke 7-722 (elbillading), ikke kap. 43 alene (overstrømsvern), og ikke FEL § 27 isolert.","concept":"NEK 400:2022 del 7 har spesialinstallasjoner: 7-701 = våtrom, 7-722 = elbillading, 7-712 = solceller osv. Kap. 54 (jording/utjevning) gjelder generelt, men våtromsspesifikke soner og utjevningskrav står i 7-701. Kap. 43 = overstrømsvern. FEL § 20–21 krever sjokkbeskyttelse, men detaljkrav for bad finnes i NEK 400-7-701.","practical":"Montøren skal prosjektere nytt bad og slår opp NEK 400-7-701 for sone 0, 1 og 2, IP-krav på armaturer og krav til supplerende utjevning. Finner han 7-722, leser han krav for ladeboks — feil rom, feil norm. Kombinerer 7-701 med kap. 54 for utjevningsprinsipper.","exam_trap":"7-722 = elbillading i 2022-struktur — mange forveksler med våtrom fra eldre materiell. Kap. 43 frister fordi «vern» føles relevant. FEL alene gir ikke soneplan.","wrong_options":[{"option_text":"NEK 400-7-722","reason":"NEK 400-7-722 gjelder lading av elbil — ikke våtrom. I 2022-utgaven er dette en av de vanligste kapittelforvekslingene på ELE3030."},{"option_text":"NEK 400 kap. 43 alene","reason":"Kap. 43 dekker overstrømsvern og beskyttelse mot overlast — ikke våtromsoner, IP i dusj eller supplerende utjevning."},{"option_text":"FEL § 27 alene","reason":"FEL § 27 og generelle FEL-paragrafer krever forsvarlig anlegg, men spesifikke krav til bad/dusj (soner, IP, utjevning) står i NEK 400-7-701 — ikke FEL alene."}],"rule":"Våtrom/bad/dusj → NEK 400-7-701. 722 = elbil. Kap. 43 = vern — ikke våtrom.","exam_strategy":{"look_for":"Navigasjonsoppgave: hvilket regelverk for våtrom? Kandidaten skal plassere bad/dusj i 7-701 og skille fra 7-722, kap. 43 og FEL isolert.","keywords":"«våtrom», «soner», «utjevning», «IP» og «7-701» hører sammen. «722» og «kap. 43» er feil sted.","traps":"7-722 er sterkeste distraktor — sjekk alltid 2022-nummerering. Kap. 43 frister for alt «elektrisk sikkerhet».","elimination":"Steg 1: Våtrom = del 7. Steg 2: Strikk 722 (elbil). Steg 3: Strikk kap. 43 og FEL alene. Steg 4: Velg 7-701."},"theory":{"lesson_slug":"jording-potentialutjevning/potentialutjevning","lesson_title":"Potentialutjevning og utjevningsledere","theory_ref":"THEORY_JORDING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/potentialutjevning/J32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/potentialutjevning/J32 (J32)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Sentralt tilkoblingspunkt for PE-skinne, hovedutjevningsledere og jordingsleder til jordelektrode

Hvorfor riktig svar er riktig
Hovedjordingsklemme (HJK) er det sentrale tilkoblingspunktet i hovedfordeling der PE-skinne, hovedutjevningsledere og jordleder fra jordelektrode møtes. Det er knutepunktet for hele byggets jordings- og utjevningssystem — ikke nøytralskinne, ikke valgfri signalklemme, og ikke identisk med PEN-inntak.

Hva konseptet betyr
Komponenter i jordingskjede: jordelektrode → jordleder → hovedjordingsklemme → PE-skinne → PE til kurser og utjevning. HJK skiller seg fra N-skinne — nøytral forgrenes separat etter splitt. PEN-inntak er før splitt; HJK er etter splitt der PE-systemet samles. Signalkabler har ikke sikkerhetsfunksjon som HJK.

Praktisk eksempel fra elektrikerfaget
Montøren terminerer jordleder fra fundamentjordspyd på hovedjordingsklemme, kobler PE-skinne dit, og kobler hovedutjevning fra vannrør til samme klemme. N-skinne har egen bane — han forveksler ikke HJK med nøytralinjen «fordi begge er i tavle».

⚠️ Typisk eksamensfelle
«HJK = N-skinne» — de er nære hverandre fysisk, men helt forskjellig funksjon. «HJK = PEN-inntak» forveksler før og etter splitt.

Hvorfor de andre svarene er feil
• Klemme kun for N-ledere — Hovedjordingsklemme er for PE, jordleder og utjevning — ikke for nøytralledere. N-skinne har eget tilkoblingspunkt etter splitt.
• Valgfri klemme for signalkabler — HJK er obligatorisk knutepunkt for jordingsanlegg — ikke valgfri klemme for signalkabler. Sikkerhetsjording og signaljord skilles.
• Samme som PEN-inntak — ingen separat funksjon — PEN-inntak er kombinert leder før splitt. Hovedjordingsklemme er knutepunkt for PE-system etter splitt — de har ulike roller.

Huskeregel
HJK = knutepunkt: PE-skinne + jordleder + hovedutjevning. Ikke N-skinne.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Definisjonsspørsmål om hovedjordingsklemme i fordelingstavle. Kandidaten skal beskribe sentralt PE/utjevnings/jordingspunkt — ikke nøytral eller PEN.
• Ord som avslører riktig svar: «hovedjordingsklemme», «PE-skinne», «jordelektrode», «hovedutjevning» i riktig svar.
• Distraktorer som ofte lurer: N-skinne forveksling er #1 — begge i tavle. «PEN-inntak» tester splittforståelse.
• Slik eliminerer du feil svar: Steg 1: HJK = jordings/PE-knutepunkt. Steg 2: Strikk N-skinne og signalklemme. Steg 3: Strikk PEN-inntak. Steg 4: Velg PE + jordleder + utjevning.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J33","sort_in_lesson":1,"question_id":"J33","micro_lesson":{"correct_answer":"Sentralt tilkoblingspunkt for PE-skinne, hovedutjevningsledere og jordingsleder til jordelektrode","why_correct":"Hovedjordingsklemme (HJK) er det sentrale tilkoblingspunktet i hovedfordeling der PE-skinne, hovedutjevningsledere og jordleder fra jordelektrode møtes. Det er knutepunktet for hele byggets jordings- og utjevningssystem — ikke nøytralskinne, ikke valgfri signalklemme, og ikke identisk med PEN-inntak.","concept":"Komponenter i jordingskjede: jordelektrode → jordleder → hovedjordingsklemme → PE-skinne → PE til kurser og utjevning. HJK skiller seg fra N-skinne — nøytral forgrenes separat etter splitt. PEN-inntak er før splitt; HJK er etter splitt der PE-systemet samles. Signalkabler har ikke sikkerhetsfunksjon som HJK.","practical":"Montøren terminerer jordleder fra fundamentjordspyd på hovedjordingsklemme, kobler PE-skinne dit, og kobler hovedutjevning fra vannrør til samme klemme. N-skinne har egen bane — han forveksler ikke HJK med nøytralinjen «fordi begge er i tavle».","exam_trap":"«HJK = N-skinne» — de er nære hverandre fysisk, men helt forskjellig funksjon. «HJK = PEN-inntak» forveksler før og etter splitt.","wrong_options":[{"option_text":"Klemme kun for N-ledere","reason":"Hovedjordingsklemme er for PE, jordleder og utjevning — ikke for nøytralledere. N-skinne har eget tilkoblingspunkt etter splitt."},{"option_text":"Valgfri klemme for signalkabler","reason":"HJK er obligatorisk knutepunkt for jordingsanlegg — ikke valgfri klemme for signalkabler. Sikkerhetsjording og signaljord skilles."},{"option_text":"Samme som PEN-inntak — ingen separat funksjon","reason":"PEN-inntak er kombinert leder før splitt. Hovedjordingsklemme er knutepunkt for PE-system etter splitt — de har ulike roller."}],"rule":"HJK = knutepunkt: PE-skinne + jordleder + hovedutjevning. Ikke N-skinne.","exam_strategy":{"look_for":"Definisjonsspørsmål om hovedjordingsklemme i fordelingstavle. Kandidaten skal beskribe sentralt PE/utjevnings/jordingspunkt — ikke nøytral eller PEN.","keywords":"«hovedjordingsklemme», «PE-skinne», «jordelektrode», «hovedutjevning» i riktig svar.","traps":"N-skinne forveksling er #1 — begge i tavle. «PEN-inntak» tester splittforståelse.","elimination":"Steg 1: HJK = jordings/PE-knutepunkt. Steg 2: Strikk N-skinne og signalklemme. Steg 3: Strikk PEN-inntak. Steg 4: Velg PE + jordleder + utjevning."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J33 (J33)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: FEL § 12 krever kontroll og prøving — jordingsanlegg/PE-kontinuitet inngår i verifikasjon etter NEK 400-6, ikke bare funksjonstest av utstyr

Hvorfor riktig svar er riktig
FEL § 12 krever kontroll og prøving ved ferdigstillelse — jordingsanlegg, PE-kontinuitet og relevante målinger inngår i verifikasjon etter NEK 400-6, ikke bare isolasjon og RCD-funksjonstest. «RCD har testknapp» erstatter ikke full verifikasjon av jordings- og utjevningsanlegg.

Hva konseptet betyr
FEL § 12 = kontroll og prøving før idriftsettelse. NEK 400-6 spesifiserer: visuell inspeksjon, kontinuitet PE, isolasjon, funksjon RCD, loop impedance (Zs) der relevant, jordingsanlegg. Jordingsmotstand (RA) er særlig kritisk i TT, men jordingsanlegg verifiseres også i TN. Verifikasjon er installatørens leveranse — ikke bare eiers ansvar.

Praktisk eksempel fra elektrikerfaget
Montøren har målt isolasjon og testet RCD, men glemt PE-kontinuitet og Zs på stikkontaktkurs. Ved sluttkontroll avvises rapporten — han går tilbake, måler lav Ω PE-kontinuitet og loop impedance, og oppdaterer verifikasjonsrapport etter FEL § 12.

⚠️ Typisk eksamensfelle
«RCD-test er nok i bolig» — halv verifikasjon. «Jordingsmotstand bare TT» — jordingsanlegg verifiseres i TN også. «Verifikasjon er eiers ansvar» — installatør leverer dokumentert kontroll.

Hvorfor de andre svarene er feil
• Kun RCD-test er nok i bolig — RCD-test alene dekker ikke jordingsanlegg, PE-kontinuitet eller loop impedance. Testknapp bekrefter RCD-funksjon — ikke hele jordingsystemet.
• Jordingsmotstand måles bare i TT — aldri TN — Jordingsanlegg og PE-kontinuitet verifiseres i TN også — ikke bare TT. RA kan ha annen vekt, men jordingsanlegg er del av systemet.
• Verifikasjon er eiers ansvar — installatør leverer kun tavle — Installatør har ansvar for verifikasjon ved ferdigstillelse etter FEL § 12 — eier mottar dokumentasjon, men utførende skal kontrollere og prøve.

Huskeregel
FEL § 12 + NEK 400-6: full verifikasjon — PE-kontinuitet, jordingsanlegg, Zs — ikke bare RCD.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montøren har hoppet over jordingsrelaterte målinger. Kandidaten skal identifisere mangler i forhold til FEL § 12 og NEK 400-6.
• Ord som avslører riktig svar: «FEL § 12», «verifikasjon», «PE-kontinuitet», «jordingsanlegg» og «NEK 400-6».
• Distraktorer som ofte lurer: RCD alene frister fordi det er «enkel test». TT-begrensning på jordingsmotstand er halv sannhet.
• Slik eliminerer du feil svar: Steg 1: § 12 = full kontroll. Steg 2: Strikk «RCD nok» og «bare TT». Steg 3: Strikk «eiers ansvar». Steg 4: Velg jordingsanlegg/PE inngår.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J34","sort_in_lesson":2,"question_id":"J34","micro_lesson":{"correct_answer":"FEL § 12 krever kontroll og prøving — jordingsanlegg/PE-kontinuitet inngår i verifikasjon etter NEK 400-6, ikke bare funksjonstest av utstyr","why_correct":"FEL § 12 krever kontroll og prøving ved ferdigstillelse — jordingsanlegg, PE-kontinuitet og relevante målinger inngår i verifikasjon etter NEK 400-6, ikke bare isolasjon og RCD-funksjonstest. «RCD har testknapp» erstatter ikke full verifikasjon av jordings- og utjevningsanlegg.","concept":"FEL § 12 = kontroll og prøving før idriftsettelse. NEK 400-6 spesifiserer: visuell inspeksjon, kontinuitet PE, isolasjon, funksjon RCD, loop impedance (Zs) der relevant, jordingsanlegg. Jordingsmotstand (RA) er særlig kritisk i TT, men jordingsanlegg verifiseres også i TN. Verifikasjon er installatørens leveranse — ikke bare eiers ansvar.","practical":"Montøren har målt isolasjon og testet RCD, men glemt PE-kontinuitet og Zs på stikkontaktkurs. Ved sluttkontroll avvises rapporten — han går tilbake, måler lav Ω PE-kontinuitet og loop impedance, og oppdaterer verifikasjonsrapport etter FEL § 12.","exam_trap":"«RCD-test er nok i bolig» — halv verifikasjon. «Jordingsmotstand bare TT» — jordingsanlegg verifiseres i TN også. «Verifikasjon er eiers ansvar» — installatør leverer dokumentert kontroll.","wrong_options":[{"option_text":"Kun RCD-test er nok i bolig","reason":"RCD-test alene dekker ikke jordingsanlegg, PE-kontinuitet eller loop impedance. Testknapp bekrefter RCD-funksjon — ikke hele jordingsystemet."},{"option_text":"Jordingsmotstand måles bare i TT — aldri TN","reason":"Jordingsanlegg og PE-kontinuitet verifiseres i TN også — ikke bare TT. RA kan ha annen vekt, men jordingsanlegg er del av systemet."},{"option_text":"Verifikasjon er eiers ansvar — installatør leverer kun tavle","reason":"Installatør har ansvar for verifikasjon ved ferdigstillelse etter FEL § 12 — eier mottar dokumentasjon, men utførende skal kontrollere og prøve."}],"rule":"FEL § 12 + NEK 400-6: full verifikasjon — PE-kontinuitet, jordingsanlegg, Zs — ikke bare RCD.","exam_strategy":{"look_for":"Scenario der montøren har hoppet over jordingsrelaterte målinger. Kandidaten skal identifisere mangler i forhold til FEL § 12 og NEK 400-6.","keywords":"«FEL § 12», «verifikasjon», «PE-kontinuitet», «jordingsanlegg» og «NEK 400-6».","traps":"RCD alene frister fordi det er «enkel test». TT-begrensning på jordingsmotstand er halv sannhet.","elimination":"Steg 1: § 12 = full kontroll. Steg 2: Strikk «RCD nok» og «bare TT». Steg 3: Strikk «eiers ansvar». Steg 4: Velg jordingsanlegg/PE inngår."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J34 (J34)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Del av jordingsanlegget koblet til HJK — utjevning mot jord og supplement til jordingsanlegg; feilreturvei går primært via nett

Hvorfor riktig svar er riktig
Fundamentjordspyd eller jordelektrode i TN-C-S enebolig er del av jordingsanlegget koblet til hovedjordingsklemme — for utjevning mot jord og som supplement til jordingsanlegg. Feilreturvei ved jordfeil går primært via nettets jordede nøytral (PEN), ikke «bare» via lokal elektrode.

Hva konseptet betyr
TN-C-S: nett/transformator jord ─ PEN ─ splitt ─ PE ─ jordleder ─ jordelektrode. Elektroden bidrar til jordingsanlegg og potentialutjevning mot jord. Ved jordfeil i kapsling lukkes kretsen hovedsakelig via PE → PEN → transformator — jordspyd alene er ikke hovedreturvei. Elektrode kobles til PE/hovedjord — aldri til N-skinne. Ikke kun lynvern.

Praktisk eksempel fra elektrikerfaget
Montøren kobler jordleder fra fundamentjordspyd til hovedjordingsklemme i hovedtavle sammen med PE-skinne og hovedutjevning. Elevarbeider som sier «jordspyd er pynt i TN» får forklaring: det er del av jordingsanlegg, men feilstrøm returnerer via nett — ikke primært via spyd alene.

⚠️ Typisk eksamensfelle
«Jordspyd = all jordning» eller «jordspyd erstatter PEN» — motsatte feil. «Kun lynvern» og «koble til N» er direkte feil.

Hvorfor de andre svarene er feil
• Erstatning for PEN fra nettleverandør — Jordelektrode erstatter ikke PEN fra nettleverandør — PEN er feilreturvei i TN. Elektrode supplerer jordingsanlegg, den erstatter ikke nettjord.
• Kun lynvern — ingen kobling til PE — Fundamentjord er koblet til jordingsanlegg for feilbeskyttelse og utjevning — ikke «kun lynvern» uten kobling til PE.
• Kobles til N-skinne — ikke PE — Jordelektrode kobles til hovedjordingsklemme/PE — aldri til N-skinne. N og jordingsanlegg har adskilte funksjoner etter splitt.

Huskeregel
TN-C-S: jordspyd → HJK (utjevning/anlegg). Feilretur = primært via nett/PEN.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om jordelektrodes rolle i TN-C-S bolig. Kandidaten skal skille jordingsanlegg (elektrode) fra feilreturvei (nett/PEN).
• Ord som avslører riktig svar: «fundamentjordspyd», «hovedjordingsklemme», «feilreturvei via nett» og «supplement».
• Distraktorer som ofte lurer: «Erstatter PEN» og «kun lynvern» er motsatte feil. N-kobling forveksler jordings- og nøytralsystem.
• Slik eliminerer du feil svar: Steg 1: Elektrode = jordingsanlegg. Steg 2: Feilretur = nett. Steg 3: Strikk PEN-erstatning og N-kobling. Steg 4: Velg HJK + nett som hovedretur.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J35","sort_in_lesson":3,"question_id":"J35","micro_lesson":{"correct_answer":"Del av jordingsanlegget koblet til HJK — utjevning mot jord og supplement til jordingsanlegg; feilreturvei går primært via nett","why_correct":"Fundamentjordspyd eller jordelektrode i TN-C-S enebolig er del av jordingsanlegget koblet til hovedjordingsklemme — for utjevning mot jord og som supplement til jordingsanlegg. Feilreturvei ved jordfeil går primært via nettets jordede nøytral (PEN), ikke «bare» via lokal elektrode.","concept":"TN-C-S: nett/transformator jord ─ PEN ─ splitt ─ PE ─ jordleder ─ jordelektrode. Elektroden bidrar til jordingsanlegg og potentialutjevning mot jord. Ved jordfeil i kapsling lukkes kretsen hovedsakelig via PE → PEN → transformator — jordspyd alene er ikke hovedreturvei. Elektrode kobles til PE/hovedjord — aldri til N-skinne. Ikke kun lynvern.","practical":"Montøren kobler jordleder fra fundamentjordspyd til hovedjordingsklemme i hovedtavle sammen med PE-skinne og hovedutjevning. Elevarbeider som sier «jordspyd er pynt i TN» får forklaring: det er del av jordingsanlegg, men feilstrøm returnerer via nett — ikke primært via spyd alene.","exam_trap":"«Jordspyd = all jordning» eller «jordspyd erstatter PEN» — motsatte feil. «Kun lynvern» og «koble til N» er direkte feil.","wrong_options":[{"option_text":"Erstatning for PEN fra nettleverandør","reason":"Jordelektrode erstatter ikke PEN fra nettleverandør — PEN er feilreturvei i TN. Elektrode supplerer jordingsanlegg, den erstatter ikke nettjord."},{"option_text":"Kun lynvern — ingen kobling til PE","reason":"Fundamentjord er koblet til jordingsanlegg for feilbeskyttelse og utjevning — ikke «kun lynvern» uten kobling til PE."},{"option_text":"Kobles til N-skinne — ikke PE","reason":"Jordelektrode kobles til hovedjordingsklemme/PE — aldri til N-skinne. N og jordingsanlegg har adskilte funksjoner etter splitt."}],"rule":"TN-C-S: jordspyd → HJK (utjevning/anlegg). Feilretur = primært via nett/PEN.","exam_strategy":{"look_for":"Konseptspørsmål om jordelektrodes rolle i TN-C-S bolig. Kandidaten skal skille jordingsanlegg (elektrode) fra feilreturvei (nett/PEN).","keywords":"«fundamentjordspyd», «hovedjordingsklemme», «feilreturvei via nett» og «supplement».","traps":"«Erstatter PEN» og «kun lynvern» er motsatte feil. N-kobling forveksler jordings- og nøytralsystem.","elimination":"Steg 1: Elektrode = jordingsanlegg. Steg 2: Feilretur = nett. Steg 3: Strikk PEN-erstatning og N-kobling. Steg 4: Velg HJK + nett som hovedretur."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J35 (J35)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Høy nok feilstrøm til rask utløsning av B20 ved jordfeil — forutsatt at måling og kobling er korrekt; Zs dokumenteres ved verifikasjon

Hvorfor riktig svar er riktig
Med Zs = 1,2 Ω og 230 V gir omtrentlig feilstrøm If ≈ 192 A — det er tilstrekkelig for rask magnetisk utløsning av B20 (typisk krav ~5 × In = 100 A). Forutsatt korrekt måling og kobling, dokumenteres Zs ved verifikasjon som OK for automatisk utkobling ved jordfeil i TN-system.

Hva konseptet betyr
Loop impedance Zs = total impedans i feilløkke fase → feil → PE → tilbake. If ≈ U₀/Zs. For B20 ved 230 V: If ≈ 192 A >> 100 A (5 × 20 A) — rask utløsning. Zs gjelder TN — det er hovedparameter for vernutløsning, ikke «bare TT». RCD på annen kurs erstatter ikke Zs-krav på denne kursen. 192 A er ikke «for lavt» — det er høyt nok for B20.

Praktisk eksempel fra elektrikerfaget
Montøren måler Zs = 1,2 Ω ved komfyrkurs med B20. Han regner If ≈ 230/1,2 ≈ 192 A, sammenligner med magnetisk utløsning (~100 A for B20), og dokumenterer OK i verifikasjonsrapport. Hadde Zs vært 3 Ω, ville If ≈ 77 A — under utløsningsgrense for B20.

⚠️ Typisk eksamensfelle
«Zs bare i TT» — feil; Zs er hovedparameter i TN. «192 A for lavt — minimum 1000 A» blander kortslutningsstrøm med feilstrøm. «RCD på annen kurs» er irrelevant.

Hvorfor de andre svarene er feil
• Zs er irrelevant når RCD finnes på annen kurs — RCD på annen kurs endrer ikke Zs-krav for komfyrkursen med B20. Hver kurs vurderes for egen feilstrømvei og vernutløsning.
• 192 A er for lavt — alltid minimum 1000 A — 192 A er mer enn tilstrekkelig for B20 magnetisk utløsning (~100 A). Minimum 1000 A er ikke generelt krav for alle kurser — det avhenger av vern og Zs.
• Zs gjelder bare TT — målingen er meningsløs i TN — Loop impedance Zs er sentral i TN-system for verifikasjon av automatisk utkobling — målingen er meningsfull og ofte påkrevd, ikke «bare TT».

Huskeregel
If ≈ U/Zs. Lav Zs → høy If → rask vern. Zs dokumenteres ved verifikasjon i TN.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med Zs-måling, vern (B20) og enkel If-beregning. Kandidaten skal vurdere tilstrekkelig feilstrøm for rask utløsning — ikke avvise Zs i TN.
• Ord som avslører riktig svar: «Zs = 1,2 Ω», «B20», «If ≈ 192 A», «rask utløsning» og «TN-system».
• Distraktorer som ofte lurer: «Zs bare TT» er klassisk ELE3030-felle. «1000 A minimum» og «RCD på annen kurs» fanger kandidater uten Zs-forståelse.
• Slik eliminerer du feil svar: Steg 1: Regn If = U/Zs. Steg 2: Sammenlign med 5×In for B20. Steg 3: Strikk TT-begrensning og 1000 A-krav. Steg 4: Velg tilstrekkelig feilstrøm.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J36","sort_in_lesson":4,"question_id":"J36","micro_lesson":{"correct_answer":"Høy nok feilstrøm til rask utløsning av B20 ved jordfeil — forutsatt at måling og kobling er korrekt; Zs dokumenteres ved verifikasjon","why_correct":"Med Zs = 1,2 Ω og 230 V gir omtrentlig feilstrøm If ≈ 192 A — det er tilstrekkelig for rask magnetisk utløsning av B20 (typisk krav ~5 × In = 100 A). Forutsatt korrekt måling og kobling, dokumenteres Zs ved verifikasjon som OK for automatisk utkobling ved jordfeil i TN-system.","concept":"Loop impedance Zs = total impedans i feilløkke fase → feil → PE → tilbake. If ≈ U₀/Zs. For B20 ved 230 V: If ≈ 192 A >> 100 A (5 × 20 A) — rask utløsning. Zs gjelder TN — det er hovedparameter for vernutløsning, ikke «bare TT». RCD på annen kurs erstatter ikke Zs-krav på denne kursen. 192 A er ikke «for lavt» — det er høyt nok for B20.","practical":"Montøren måler Zs = 1,2 Ω ved komfyrkurs med B20. Han regner If ≈ 230/1,2 ≈ 192 A, sammenligner med magnetisk utløsning (~100 A for B20), og dokumenterer OK i verifikasjonsrapport. Hadde Zs vært 3 Ω, ville If ≈ 77 A — under utløsningsgrense for B20.","exam_trap":"«Zs bare i TT» — feil; Zs er hovedparameter i TN. «192 A for lavt — minimum 1000 A» blander kortslutningsstrøm med feilstrøm. «RCD på annen kurs» er irrelevant.","wrong_options":[{"option_text":"Zs er irrelevant når RCD finnes på annen kurs","reason":"RCD på annen kurs endrer ikke Zs-krav for komfyrkursen med B20. Hver kurs vurderes for egen feilstrømvei og vernutløsning."},{"option_text":"192 A er for lavt — alltid minimum 1000 A","reason":"192 A er mer enn tilstrekkelig for B20 magnetisk utløsning (~100 A). Minimum 1000 A er ikke generelt krav for alle kurser — det avhenger av vern og Zs."},{"option_text":"Zs gjelder bare TT — målingen er meningsløs i TN","reason":"Loop impedance Zs er sentral i TN-system for verifikasjon av automatisk utkobling — målingen er meningsfull og ofte påkrevd, ikke «bare TT»."}],"rule":"If ≈ U/Zs. Lav Zs → høy If → rask vern. Zs dokumenteres ved verifikasjon i TN.","exam_strategy":{"look_for":"Scenario med Zs-måling, vern (B20) og enkel If-beregning. Kandidaten skal vurdere tilstrekkelig feilstrøm for rask utløsning — ikke avvise Zs i TN.","keywords":"«Zs = 1,2 Ω», «B20», «If ≈ 192 A», «rask utløsning» og «TN-system».","traps":"«Zs bare TT» er klassisk ELE3030-felle. «1000 A minimum» og «RCD på annen kurs» fanger kandidater uten Zs-forståelse.","elimination":"Steg 1: Regn If = U/Zs. Steg 2: Sammenlign med 5×In for B20. Steg 3: Strikk TT-begrensning og 1000 A-krav. Steg 4: Velg tilstrekkelig feilstrøm."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J36 (J36)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Jordingsanlegg skal være intakt — korrosjon ved HJK/electrode svekker utjevning og kan øke Zs; utbedre og dokumentere

Hvorfor riktig svar er riktig
Jordingsanlegg skal være intakt uansett TN eller TT — korrosjon ved jordelektrode eller hovedjordingsklemme svekker utjevning og kan øke impedans i jordingskjeden. Selv om feilretur primært går via nett i TN-C-S, må electrode og klemmer vedlikeholdes, utbedres og dokumenteres — «nett-jord» er ikke unnskyldning for dårlig lokal jordingsanlegg.

Hva konseptet betyr
Jordingsanlegg er permanent sikkerhetsinstallasjon: jordelektrode, jordleder, hovedjordingsklemme. Korrosjon gir dårlig kontakt → høyere impedans → svekket utjevning mot jord og potensielt høyere Zs. FEL § 12 ved ny/endret installasjon krever forsvarlig tilstand. Fjerning av elektrode eller kobling til N er feil.

Praktisk eksempel fra elektrikerfaget
Montøren finner korrosjon på jordingsklemme ved fundamentjordspyd. PE-skinne i tavle er OK, men han utbedrer klemme og jordleder, måler RA eller kontinuitet, og dokumenterer i verifikasjonsrapport — ikke utelater reparasjon med henvisning til TN-inntak.

⚠️ Typisk eksamensfelle
«Korrosjon ufarlig i TN» — jordingsanlegg skal være intakt. «Fjern elektrode i TN» og «koble til N» er direkte feil tiltak.

Hvorfor de andre svarene er feil
• Korrosjon på jordelektrode er alltid ufarlig i TN — Korrosjon ved jordelektrode er ikke «alltid ufarlig» i TN — den svekker jordingsanlegget og skal utbedres. Nett-jord erstatter ikke lokal electrode vedlikehold.
• Fjern jordelektrode helt i TN — Jordelektrode skal ikke fjernes i TN — den er del av jordingsanlegget koblet til hovedjordingsklemme, selv om feilretur går via nett.
• Koble jordelektrode til N i stedet — Jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne. N-kobling ville være systemfeil.

Huskeregel
Jordingsanlegg intakt i TN og TT. Korrosjon → utbedre og dokumentere — ikke ignorere.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montøren vil utelate reparasjon av jordingsklemme «fordi TN har nettjord». Kandidaten skal avvise dette og kreve utbedring.
• Ord som avslører riktig svar: «korrosjon», «jordelektrode», «jordingsanlegg intakt», «utbedre» og «dokumentere».
• Distraktorer som ofte lurer: «Ufarlig i TN» er hoveddistraktor. «Fjern elektrode» og «koble til N» er ekstreme feil.
• Slik eliminerer du feil svar: Steg 1: Jordingsanlegg = alltid vedlikehold. Steg 2: Strikk «ufarlig i TN». Steg 3: Strikk fjerne elektrode og N-kobling. Steg 4: Velg utbedre og dokumentere.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J37","sort_in_lesson":5,"question_id":"J37","micro_lesson":{"correct_answer":"Jordingsanlegg skal være intakt — korrosjon ved HJK/electrode svekker utjevning og kan øke Zs; utbedre og dokumentere","why_correct":"Jordingsanlegg skal være intakt uansett TN eller TT — korrosjon ved jordelektrode eller hovedjordingsklemme svekker utjevning og kan øke impedans i jordingskjeden. Selv om feilretur primært går via nett i TN-C-S, må electrode og klemmer vedlikeholdes, utbedres og dokumenteres — «nett-jord» er ikke unnskyldning for dårlig lokal jordingsanlegg.","concept":"Jordingsanlegg er permanent sikkerhetsinstallasjon: jordelektrode, jordleder, hovedjordingsklemme. Korrosjon gir dårlig kontakt → høyere impedans → svekket utjevning mot jord og potensielt høyere Zs. FEL § 12 ved ny/endret installasjon krever forsvarlig tilstand. Fjerning av elektrode eller kobling til N er feil.","practical":"Montøren finner korrosjon på jordingsklemme ved fundamentjordspyd. PE-skinne i tavle er OK, men han utbedrer klemme og jordleder, måler RA eller kontinuitet, og dokumenterer i verifikasjonsrapport — ikke utelater reparasjon med henvisning til TN-inntak.","exam_trap":"«Korrosjon ufarlig i TN» — jordingsanlegg skal være intakt. «Fjern elektrode i TN» og «koble til N» er direkte feil tiltak.","wrong_options":[{"option_text":"Korrosjon på jordelektrode er alltid ufarlig i TN","reason":"Korrosjon ved jordelektrode er ikke «alltid ufarlig» i TN — den svekker jordingsanlegget og skal utbedres. Nett-jord erstatter ikke lokal electrode vedlikehold."},{"option_text":"Fjern jordelektrode helt i TN","reason":"Jordelektrode skal ikke fjernes i TN — den er del av jordingsanlegget koblet til hovedjordingsklemme, selv om feilretur går via nett."},{"option_text":"Koble jordelektrode til N i stedet","reason":"Jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne. N-kobling ville være systemfeil."}],"rule":"Jordingsanlegg intakt i TN og TT. Korrosjon → utbedre og dokumentere — ikke ignorere.","exam_strategy":{"look_for":"Scenario der montøren vil utelate reparasjon av jordingsklemme «fordi TN har nettjord». Kandidaten skal avvise dette og kreve utbedring.","keywords":"«korrosjon», «jordelektrode», «jordingsanlegg intakt», «utbedre» og «dokumentere».","traps":"«Ufarlig i TN» er hoveddistraktor. «Fjern elektrode» og «koble til N» er ekstreme feil.","elimination":"Steg 1: Jordingsanlegg = alltid vedlikehold. Steg 2: Strikk «ufarlig i TN». Steg 3: Strikk fjerne elektrode og N-kobling. Steg 4: Velg utbedre og dokumentere."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J37 (J37)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Motstand mellom electrode og jord — verifiserer at jordingsanlegget har tilstrekkelig kontakt med jord

Hvorfor riktig svar er riktig
Jordingsmotstand (RA) måler motstanden mellom jordelektrode og jord — den verifiserer at jordingsanlegget har tilstrekkelig elektrisk kontakt med jordmassen. Det skiller seg fra loop impedance (hele feilløkke), PE-kontinuitet (lav Ω leder) og isolasjon eller spenningsfall på nøytral.

Hva konseptet betyr
RA-måling (fall-of-potential e.l.) dokumenterer electrodekvalitet. Særlig kritisk i TT der lokal jord er feilreturvei. I TN supplerer RA total jordingsanlegg — feilretur går via nett, men electrode skal fortsatt ha god jordkontakt. Skille: RA = electrode↔jord · Zs = fase→feil→PE→tilbake · PE-kontinuitet = leder uavbrutt · L–N-motstand = arbeidskrets, ikke jord.

Praktisk eksempel fra elektrikerfaget
Montøren måler RA på hyttens jordspyd i TT-anlegg og dokumenterer f.eks. 80 Ω. I TN-bolig kan han måle RA som del av verifikasjon av jordingsanlegg — men vurderer loop impedance separat for vernutløsning. Han forveksler ikke RA med Zs eller PE-kontinuitet.

⚠️ Typisk eksamensfelle
Forveksle RA med Zs eller PE-kontinuitet — tre ulike målinger med ulike formål. «L–N under last» og «isolasjon PE–L» er feil måleobjekt.

Hvorfor de andre svarene er feil
• Motstand mellom L og N under last — Motstand mellom fase og nøytral under last er arbeidskrets/impedans — ikke jordingsmotstand. RA måler electrode mot jord, ikke L–N.
• Isolasjon mellom PE og L — Isolasjon mellom PE og fase er isolasjonsmåling — ikke jordingsmotstand. RA gjelder electrode og jordmasse.
• Spenningsfall på PEN i inntak — Spenningsfall på PEN i inntak er nett-/forbruksmåling — ikke RA. Jordingsmotstand er electrode-spesifikk.

Huskeregel
RA = electrode mot jord. Skille fra Zs (feilløkke) og PE-kontinuitet (leder).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Definisjonsspørsmål om hva jordingsmotstand RA måler. Kandidaten skal velge electrode–jord og skille fra Zs, kontinuitet og isolasjon.
• Ord som avslører riktig svar: «jordingsmotstand RA», «elektrode og jord», «tilstrekkelig kontakt med jord».
• Distraktorer som ofte lurer: L–N-motstand og isolasjon PE–L frister fordi de også er «ohm-målinger». PEN-spenningsfall er tredje distraktor.
• Slik eliminerer du feil svar: Steg 1: RA = electrode ↔ jord. Steg 2: Strikk L–N og isolasjon. Steg 3: Strikk PEN-spenningsfall. Steg 4: Velg electrode mot jordmasse.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J38","sort_in_lesson":6,"question_id":"J38","micro_lesson":{"correct_answer":"Motstand mellom electrode og jord — verifiserer at jordingsanlegget har tilstrekkelig kontakt med jord","why_correct":"Jordingsmotstand (RA) måler motstanden mellom jordelektrode og jord — den verifiserer at jordingsanlegget har tilstrekkelig elektrisk kontakt med jordmassen. Det skiller seg fra loop impedance (hele feilløkke), PE-kontinuitet (lav Ω leder) og isolasjon eller spenningsfall på nøytral.","concept":"RA-måling (fall-of-potential e.l.) dokumenterer electrodekvalitet. Særlig kritisk i TT der lokal jord er feilreturvei. I TN supplerer RA total jordingsanlegg — feilretur går via nett, men electrode skal fortsatt ha god jordkontakt. Skille: RA = electrode↔jord · Zs = fase→feil→PE→tilbake · PE-kontinuitet = leder uavbrutt · L–N-motstand = arbeidskrets, ikke jord.","practical":"Montøren måler RA på hyttens jordspyd i TT-anlegg og dokumenterer f.eks. 80 Ω. I TN-bolig kan han måle RA som del av verifikasjon av jordingsanlegg — men vurderer loop impedance separat for vernutløsning. Han forveksler ikke RA med Zs eller PE-kontinuitet.","exam_trap":"Forveksle RA med Zs eller PE-kontinuitet — tre ulike målinger med ulike formål. «L–N under last» og «isolasjon PE–L» er feil måleobjekt.","wrong_options":[{"option_text":"Motstand mellom L og N under last","reason":"Motstand mellom fase og nøytral under last er arbeidskrets/impedans — ikke jordingsmotstand. RA måler electrode mot jord, ikke L–N."},{"option_text":"Isolasjon mellom PE og L","reason":"Isolasjon mellom PE og fase er isolasjonsmåling — ikke jordingsmotstand. RA gjelder electrode og jordmasse."},{"option_text":"Spenningsfall på PEN i inntak","reason":"Spenningsfall på PEN i inntak er nett-/forbruksmåling — ikke RA. Jordingsmotstand er electrode-spesifikk."}],"rule":"RA = electrode mot jord. Skille fra Zs (feilløkke) og PE-kontinuitet (leder).","exam_strategy":{"look_for":"Definisjonsspørsmål om hva jordingsmotstand RA måler. Kandidaten skal velge electrode–jord og skille fra Zs, kontinuitet og isolasjon.","keywords":"«jordingsmotstand RA», «elektrode og jord», «tilstrekkelig kontakt med jord».","traps":"L–N-motstand og isolasjon PE–L frister fordi de også er «ohm-målinger». PEN-spenningsfall er tredje distraktor.","elimination":"Steg 1: RA = electrode ↔ jord. Steg 2: Strikk L–N og isolasjon. Steg 3: Strikk PEN-spenningsfall. Steg 4: Velg electrode mot jordmasse."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J38 (J38)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Garasje-PE skal føres fra hovedjordingsklemme — lokal electrode kan kobles som **supplement** til samme jordingsanlegg, ikke erstatte hoved-PE; unngå jordingsløkker og spenningsforskjell

Hvorfor riktig svar er riktig
Garasje-PE skal føres fra hovedjordingsklemme via definert jordleder — lokal jordelektrode kan kobles som supplement til samme jordingsanlegg for utjevning, men erstatter ikke hoved-PE. Koordinert tilkobling unngår jordingsløkker og spenningsforskjell mellom bygg — garasje skal ikke bli isolert TT uten grunn.

Hva konseptet betyr
Underbygg er del av samme TN-C-S-anlegg: PE fra hoved-HJK til garasje-PE-skinne. Lokal electrode kobles typisk til lokal PE/HJK for utjevning mot grunn — parallelt med hoved-PE, ikke i stedet for. Separat TT i garasje uten grunn er feil. PE fra hovedtavle er alltid nødvendig. Lokal electrode kobles aldri til N.

Praktisk eksempel fra elektrikerfaget
Montøren legger 16 mm² grønn/gul PE fra hovedjordingsklemme til garasjetavle og kobler i tillegg jordspyd i garasjefundament til lokal PE-skinne — begge del av samme jordingsanlegg. Han sørger for at det ikke oppstår spenningsforskjell mellom hovedhus og garasje ved feil.

⚠️ Typisk eksamensfelle
«Garasje = eget TT-system» uten grunn — eller «PE unødvendig med jordspyd». «Lokal electrode til N» er systemfeil.

Hvorfor de andre svarene er feil
• Garasje skal alltid ha helt separat TT-system — Garasje skal ikke automatisk ha helt separat TT-system når hovedtavle har TN-C-S — den skal være del av samme jordingsanlegg med PE fra hoved-HJK.
• Lokal electrode skal kobles til N i garasje — Lokal jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne i garasje. N og jordingsanlegg skal holdes adskilt.
• PE fra hovedtavle er unødvendig når garasje har jordspyd — PE fra hovedtavle er nødvendig for feilstrømvei og utjevning — lokal jordspyd supplerer, den erstatter ikke hoved-PE.

Huskeregel
Garasje = samme jordingsanlegg. PE fra hoved-HJK + lokal electrode som supplement.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med garasje-underfordeling, PE fra hoved og lokal jordelektrode. Kandidaten skal velge koordinert supplement — ikke separat TT eller N-kobling.
• Ord som avslører riktig svar: «PE fra hovedjordingsklemme», «supplement», «samme jordingsanlegg», «unngå jordingsløkker».
• Distraktorer som ofte lurer: «Alltid eget TT» og «PE unødvendig med spyd» er motsatte feil. N-kobling i garasje er klassisk felle.
• Slik eliminerer du feil svar: Steg 1: Garasje = del av hovedanlegg. Steg 2: PE fra hoved alltid. Steg 3: Strikk separat TT og «PE unødvendig». Steg 4: Velg supplement koordinert.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J39","sort_in_lesson":7,"question_id":"J39","micro_lesson":{"correct_answer":"Garasje-PE skal føres fra hovedjordingsklemme — lokal electrode kan kobles som **supplement** til samme jordingsanlegg, ikke erstatte hoved-PE; unngå jordingsløkker og spenningsforskjell","why_correct":"Garasje-PE skal føres fra hovedjordingsklemme via definert jordleder — lokal jordelektrode kan kobles som supplement til samme jordingsanlegg for utjevning, men erstatter ikke hoved-PE. Koordinert tilkobling unngår jordingsløkker og spenningsforskjell mellom bygg — garasje skal ikke bli isolert TT uten grunn.","concept":"Underbygg er del av samme TN-C-S-anlegg: PE fra hoved-HJK til garasje-PE-skinne. Lokal electrode kobles typisk til lokal PE/HJK for utjevning mot grunn — parallelt med hoved-PE, ikke i stedet for. Separat TT i garasje uten grunn er feil. PE fra hovedtavle er alltid nødvendig. Lokal electrode kobles aldri til N.","practical":"Montøren legger 16 mm² grønn/gul PE fra hovedjordingsklemme til garasjetavle og kobler i tillegg jordspyd i garasjefundament til lokal PE-skinne — begge del av samme jordingsanlegg. Han sørger for at det ikke oppstår spenningsforskjell mellom hovedhus og garasje ved feil.","exam_trap":"«Garasje = eget TT-system» uten grunn — eller «PE unødvendig med jordspyd». «Lokal electrode til N» er systemfeil.","wrong_options":[{"option_text":"Garasje skal alltid ha helt separat TT-system","reason":"Garasje skal ikke automatisk ha helt separat TT-system når hovedtavle har TN-C-S — den skal være del av samme jordingsanlegg med PE fra hoved-HJK."},{"option_text":"Lokal electrode skal kobles til N i garasje","reason":"Lokal jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne i garasje. N og jordingsanlegg skal holdes adskilt."},{"option_text":"PE fra hovedtavle er unødvendig når garasje har jordspyd","reason":"PE fra hovedtavle er nødvendig for feilstrømvei og utjevning — lokal jordspyd supplerer, den erstatter ikke hoved-PE."}],"rule":"Garasje = samme jordingsanlegg. PE fra hoved-HJK + lokal electrode som supplement.","exam_strategy":{"look_for":"Scenario med garasje-underfordeling, PE fra hoved og lokal jordelektrode. Kandidaten skal velge koordinert supplement — ikke separat TT eller N-kobling.","keywords":"«PE fra hovedjordingsklemme», «supplement», «samme jordingsanlegg», «unngå jordingsløkker».","traps":"«Alltid eget TT» og «PE unødvendig med spyd» er motsatte feil. N-kobling i garasje er klassisk felle.","elimination":"Steg 1: Garasje = del av hovedanlegg. Steg 2: PE fra hoved alltid. Steg 3: Strikk separat TT og «PE unødvendig». Steg 4: Velg supplement koordinert."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J39 (J39)';
  END IF;

  -- jording-potentialutjevning/jordingsanlegg/J40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PE kan brytes med bryter for service akkurat som N

Hvorfor riktig svar er riktig
Påstanden om at beskyttelsesjord kan brytes med bryter for service «akkurat som nøytral» er feil — PE skal være permanent til stede og aldri brytes for drift eller feilsøking. De andre påstandene er korrekte: PEN splittes i hovedfordeling, lav Zs er nødvendig for rask vernutløsning, og hovedutjevning kobler ledende inntak til hovedjordingsklemme.

Hva konseptet betyr
Type «finn feil påstand»-oppgave. PE: kontinuerlig, ubrytelig, ubyttelig — vern bryter fase (og ev. nøytral med 2-pol), aldri PE. Unntak finnes for spesialtilfeller med tydelig merking og sikkerhet — ikke generell «service-bryter». TN-C-S: splitt PEN → N + PE. Zs lav → høy If → rask MCB. Hovedutjevning: vannrør etc. → HJK.

Praktisk eksempel fra elektrikerfaget
Elevarbeider møter «smart» løsning med bryter i PE for «sikker feilsøking». Faglærer avviser: bryt fase med korrekt vern — PE skal aldri brytes. Ved eksamen: les alle påstander, identifiser den som bryter grunnregelen om ubrytelig PE.

⚠️ Typisk eksamensfelle
Ved «finn feil påstand» velger mange en korrekt påstand fordi de ikke leser «feil» i spørsmålet. PE-bryter høres «praktisk» ut — men er direkte forbudt som normal løsning.

Hvorfor de andre svarene er feil
• PEN splittes i hovedfordeling til N og PE — PEN splittes i hovedfordeling til separate nøytral og beskyttelsesjord — dette er korrekt TN-C-S-praksis, ikke feil påstand.
• Lav Zs er nødvendig for rask vernutløsning ved jordfeil — Lav loop impedance (Zs) er nødvendig for tilstrekkelig feilstrøm og rask vernutløsning ved jordfeil i TN — korrekt påstand.
• Hovedutjevning kobler ledende inntak (vannrør) til hovedjordingsklemme — Hovedutjevning kobler ledende inntak som vannrør til hovedjordingsklemme — korrekt beskrivelse av hovedutjevning.

Huskeregel
PE aldri brytes for service. Ved «finn feil»: les alle påstander — PE-bryter er feil.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Finn feil påstand» om TN-C-S jording. Kandidaten må lese «feil» i spørsmålet og identifisere PE-bryter som den uriktige — ikke velge en korrekt påstand.
• Ord som avslører riktig svar: «feil påstand», «PE brytes», «splitt PEN», «lav Zs», «hovedutjevning» — kun PE-bryter er feil.
• Distraktorer som ofte lurer: Velge korrekt påstand (splitt, Zs, hovedutjevning) fordi den «høres riktig ut» — spørsmålet ber om den som er FEIL.
• Slik eliminerer du feil svar: Steg 1: Les «feil påstand» to ganger. Steg 2: PE-bryter = grunnregelbrudd. Steg 3: Bekreft at splitt, Zs og hovedutjevning er korrekte. Steg 4: Velg PE kan brytes som service.

Teorikobling
Jordingsanlegg, jordelektrode og måling (teori) (jording-potentialutjevning/jordingsanlegg)
THEORY_JORDING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"jording-potentialutjevning","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"jording-potentialutjevning/jordingsanlegg/J40","sort_in_lesson":8,"question_id":"J40","micro_lesson":{"correct_answer":"PE kan brytes med bryter for service akkurat som N","why_correct":"Påstanden om at beskyttelsesjord kan brytes med bryter for service «akkurat som nøytral» er feil — PE skal være permanent til stede og aldri brytes for drift eller feilsøking. De andre påstandene er korrekte: PEN splittes i hovedfordeling, lav Zs er nødvendig for rask vernutløsning, og hovedutjevning kobler ledende inntak til hovedjordingsklemme.","concept":"Type «finn feil påstand»-oppgave. PE: kontinuerlig, ubrytelig, ubyttelig — vern bryter fase (og ev. nøytral med 2-pol), aldri PE. Unntak finnes for spesialtilfeller med tydelig merking og sikkerhet — ikke generell «service-bryter». TN-C-S: splitt PEN → N + PE. Zs lav → høy If → rask MCB. Hovedutjevning: vannrør etc. → HJK.","practical":"Elevarbeider møter «smart» løsning med bryter i PE for «sikker feilsøking». Faglærer avviser: bryt fase med korrekt vern — PE skal aldri brytes. Ved eksamen: les alle påstander, identifiser den som bryter grunnregelen om ubrytelig PE.","exam_trap":"Ved «finn feil påstand» velger mange en korrekt påstand fordi de ikke leser «feil» i spørsmålet. PE-bryter høres «praktisk» ut — men er direkte forbudt som normal løsning.","wrong_options":[{"option_text":"PEN splittes i hovedfordeling til N og PE","reason":"PEN splittes i hovedfordeling til separate nøytral og beskyttelsesjord — dette er korrekt TN-C-S-praksis, ikke feil påstand."},{"option_text":"Lav Zs er nødvendig for rask vernutløsning ved jordfeil","reason":"Lav loop impedance (Zs) er nødvendig for tilstrekkelig feilstrøm og rask vernutløsning ved jordfeil i TN — korrekt påstand."},{"option_text":"Hovedutjevning kobler ledende inntak (vannrør) til hovedjordingsklemme","reason":"Hovedutjevning kobler ledende inntak som vannrør til hovedjordingsklemme — korrekt beskrivelse av hovedutjevning."}],"rule":"PE aldri brytes for service. Ved «finn feil»: les alle påstander — PE-bryter er feil.","exam_strategy":{"look_for":"«Finn feil påstand» om TN-C-S jording. Kandidaten må lese «feil» i spørsmålet og identifisere PE-bryter som den uriktige — ikke velge en korrekt påstand.","keywords":"«feil påstand», «PE brytes», «splitt PEN», «lav Zs», «hovedutjevning» — kun PE-bryter er feil.","traps":"Velge korrekt påstand (splitt, Zs, hovedutjevning) fordi den «høres riktig ut» — spørsmålet ber om den som er FEIL.","elimination":"Steg 1: Les «feil påstand» to ganger. Steg 2: PE-bryter = grunnregelbrudd. Steg 3: Bekreft at splitt, Zs og hovedutjevning er korrekte. Steg 4: Velg PE kan brytes som service."},"theory":{"lesson_slug":"jording-potentialutjevning/jordingsanlegg","lesson_title":"Jordingsanlegg, jordelektrode og måling (teori)","theory_ref":"THEORY_JORDING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'jording-potentialutjevning/jordingsanlegg/J40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key jording-potentialutjevning/jordingsanlegg/J40 (J40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'jording-potentialutjevning'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v1
FROM public.questions
WHERE metadata->>'explanation_version' = '1.0.0'
  AND metadata->>'module_slug' = 'jording-potentialutjevning';
-- Expected: 40

SELECT metadata->>'seed_key' AS seed_key,
       LENGTH(explanation) AS explanation_len,
       metadata->>'explanation_version' AS ev
FROM public.questions
WHERE metadata->>'module_slug' = 'jording-potentialutjevning'
ORDER BY metadata->>'seed_key'
LIMIT 5;