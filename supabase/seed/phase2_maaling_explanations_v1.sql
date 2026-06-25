-- Phase 2 Måling micro-lesson explanations v2.0.0
-- Run AFTER phase2_maaling_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_MAALING_V2.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_maaling_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- maaling-feilsoking/multimeter-u-i-r/M01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Lav impedans i strøm-modus gir **kortslutning** over stikket — skade på meter og fare

Hvorfor riktig svar er riktig
Strømmodul (ampere) har svært lav indre impedans — multimeteret oppfører seg som en nærmest kortslutning når probene kobles parallelt over et spenningspunkt. Ved 230 V på stikkontakt betyr det at store strømmer kan flyte gjennom instrumentet og kursen samtidig. Dette kan ødelegge multimeteret, utløse vern, gi gnist og skadepersonfare. Spenning skal alltid måles i spenningsmodus med høy impedans og parallellkobling — aldri i strømmodul over et live punkt.

Hva konseptet betyr
Multimeterets modus bestemmer hvordan instrumentet kobles inn i kretsen. Spenning (U) måles parallelt — instrumentet «ser» potensialforskjell uten å belaste kretsen merkbart. Strøm (I) måles i serie — kretsen må brytes, og instrumentet har lav impedans slik at strømmen kan flyte gjennom det. Motstand (Ω) brukes på avspent krets. Feil modus er en av de vanligste årsakene til både målefeil og ulykker i praksis og på eksamen.

Praktisk eksempel fra elektrikerfaget
Lærlingen skal sjekke 230 V på stue-stikk. Riktig rutine: velg spenningsmodus AC, sett riktig måleområde (250 V eller auto), koble sort probe til N eller PE som referanse og rød til L — parallelt over stikket. Hadde han brukt strømmodul parallelt, ville vernet sannsynligvis løst umiddelbart og multimeteret tatt skade. Regelen «modus før probene» gjelder alltid.

⚠️ Typisk eksamensfelle
Kandidater velger «for høy avlesning som ser ut som 400 V» fordi de tror strømmodul «forsterker» spenning. Strømmodul parallelt gir kortslutning, ikke feil spenningsavlesning — faren er lav impedans og høy feilstrøm, ikke feil skala.

Hvorfor de andre svarene er feil
• Han måler for høy impedans og får 0 V — Strømmodul parallelt gir ikke «for høy impedans og 0 V» — tvert imot er impedansen ekstremt lav, noe som fører til kortslutningsstrøm, ikke nullavlesning.
• Spenning kan bare måles med spenningsprøver, aldri multimeter — Spenning kan absolutt måles med multimeter i riktig modus. Påstanden om at spenning «aldri» kan måles med multimeter er grunnleggende feil — spenningsprøver er et supplement ved avspenning, ikke erstatning for multimeter i U-modus.
• Strømmodul gir for høy reading som ser ut som 400 V — Strømmodul parallelt over 230 V gir ikke «for høy reading som ser ut som 400 V». Instrumentet er ikke designet for parallell spenningsmåling — det kortslutter, det viser ikke feil spenningsverdi.

Huskeregel
Modus før probene: U = parallelt/høy Z. I = serie/lav Z. Aldri strømmodul parallelt over spenning.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der noen kobler multimeter feil modus parallelt over live punkt. Kandidaten skal identifisere kortslutningsfaren ved lav impedans i strømmodul — ikke spenningsavlesningsfeil.
• Ord som avslører riktig svar: «A-modus», «parallelt over stikk», «lav impedans», «kortslutning», «modus før probene» peker mot kortslutningsfare.
• Distraktorer som ofte lurer: «0 V avlesning» og «400 V feil reading» forveksler strømmodul med spenningsmodus. «Kun spenningsprøver» blander avspenningsrutine med feilsøking av live spenning.
• Slik eliminerer du feil svar: Steg 1: Parallelt + strømmodul = kortslutning. Steg 2: Strikk spenningsavlesningsfeil. Steg 3: Strikk «aldri multimeter for spenning». Steg 4: Velg lav impedans → kortslutning og fare.

Teorikobling
Multimeter — spenning, strøm og motstand (maaling-feilsoking/multimeter-u-i-r)
THEORY_MAALING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M01","sort_in_lesson":1,"question_id":"M01","micro_lesson":{"correct_answer":"Lav impedans i strøm-modus gir **kortslutning** over stikket — skade på meter og fare","why_correct":"Strømmodul (ampere) har svært lav indre impedans — multimeteret oppfører seg som en nærmest kortslutning når probene kobles parallelt over et spenningspunkt. Ved 230 V på stikkontakt betyr det at store strømmer kan flyte gjennom instrumentet og kursen samtidig. Dette kan ødelegge multimeteret, utløse vern, gi gnist og skadepersonfare. Spenning skal alltid måles i spenningsmodus med høy impedans og parallellkobling — aldri i strømmodul over et live punkt.","concept":"Multimeterets modus bestemmer hvordan instrumentet kobles inn i kretsen. Spenning (U) måles parallelt — instrumentet «ser» potensialforskjell uten å belaste kretsen merkbart. Strøm (I) måles i serie — kretsen må brytes, og instrumentet har lav impedans slik at strømmen kan flyte gjennom det. Motstand (Ω) brukes på avspent krets. Feil modus er en av de vanligste årsakene til både målefeil og ulykker i praksis og på eksamen.","practical":"Lærlingen skal sjekke 230 V på stue-stikk. Riktig rutine: velg spenningsmodus AC, sett riktig måleområde (250 V eller auto), koble sort probe til N eller PE som referanse og rød til L — parallelt over stikket. Hadde han brukt strømmodul parallelt, ville vernet sannsynligvis løst umiddelbart og multimeteret tatt skade. Regelen «modus før probene» gjelder alltid.","exam_trap":"Kandidater velger «for høy avlesning som ser ut som 400 V» fordi de tror strømmodul «forsterker» spenning. Strømmodul parallelt gir kortslutning, ikke feil spenningsavlesning — faren er lav impedans og høy feilstrøm, ikke feil skala.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Han måler for høy impedans og får 0 V","reason":"Strømmodul parallelt gir ikke «for høy impedans og 0 V» — tvert imot er impedansen ekstremt lav, noe som fører til kortslutningsstrøm, ikke nullavlesning."},{"option_text":"Spenning kan bare måles med spenningsprøver, aldri multimeter","reason":"Spenning kan absolutt måles med multimeter i riktig modus. Påstanden om at spenning «aldri» kan måles med multimeter er grunnleggende feil — spenningsprøver er et supplement ved avspenning, ikke erstatning for multimeter i U-modus."},{"option_text":"Strømmodul gir for høy reading som ser ut som 400 V","reason":"Strømmodul parallelt over 230 V gir ikke «for høy reading som ser ut som 400 V». Instrumentet er ikke designet for parallell spenningsmåling — det kortslutter, det viser ikke feil spenningsverdi."}],"rule":"Modus før probene: U = parallelt/høy Z. I = serie/lav Z. Aldri strømmodul parallelt over spenning.","exam_strategy":{"look_for":"Scenario der noen kobler multimeter feil modus parallelt over live punkt. Kandidaten skal identifisere kortslutningsfaren ved lav impedans i strømmodul — ikke spenningsavlesningsfeil.","keywords":"«A-modus», «parallelt over stikk», «lav impedans», «kortslutning», «modus før probene» peker mot kortslutningsfare.","traps":"«0 V avlesning» og «400 V feil reading» forveksler strømmodul med spenningsmodus. «Kun spenningsprøver» blander avspenningsrutine med feilsøking av live spenning.","elimination":"Steg 1: Parallelt + strømmodul = kortslutning. Steg 2: Strikk spenningsavlesningsfeil. Steg 3: Strikk «aldri multimeter for spenning». Steg 4: Velg lav impedans → kortslutning og fare."},"theory":{"lesson_slug":"maaling-feilsoking/multimeter-u-i-r","lesson_title":"Multimeter — spenning, strøm og motstand","theory_ref":"THEORY_MAALING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/multimeter-u-i-r/M01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/multimeter-u-i-r/M01 (M01)';
  END IF;

  -- maaling-feilsoking/multimeter-u-i-r/M02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Koble til én og én last** med strømtang/multimeter — finn jordfeil eller defekt utstyr (eliminasjon)

Hvorfor riktig svar er riktig
Umiddelbar utløsning av B20 på tom kurs — uten tilkoblet last — tyder sterkt på feil i den faste installasjonen: isolasjonssvikt mot jord, kortslutning i kabel/boks, eller skjult defekt som gir feilstrøm ved spenningstilførsel. At det er 230 V L–N ved tavle bekrefter at forsyningen er OK; problemet sitter på kursen. Systematisk eliminasjon ved å koble til én og én kjent last avslører om feilen ligger i fast anlegg eller i spesifikt utstyr.

Hva konseptet betyr
Feilsøking av utløst vern krever skille mellom symptom (ingen strøm, vern ut) og årsak (kort, jordfeil, overlast). Tom kurs som ikke holder inn tyder på hard feil — ikke overlast. Bytte vern uten å finne årsak er symptombehandling og kan gi gjentatt utløsning eller oversere alvorlig installasjonsfeil. Eliminasjonsmetoden halverer problemrommet effektivt.

Praktisk eksempel fra elektrikerfaget
Montøren har bekreftet 0 V ved stikk og 230 V ved tavle. Neste steg: slå inn vern, observer umiddelbar utløsning, koble fra alt permanent tilkoblet. Deretter koble til én enkelt last om gangen — først en enkel lampe, deretter stikk med kjent godt utstyr — og observer når vern løser. Finner han feilen på tom kurs uten last, må han megge L–PE og sjekke kabel/bokser.

⚠️ Typisk eksamensfelle
«Bytt vernet — det er defekt» velges fordi umiddelbar utløsning «føles» som dårlig vern. Termisk eller magnetisk utløsning på defekt kurs er vernets korrekte respons — vernet er sannsynligvis OK.

Hvorfor de andre svarene er feil
• Bytt B20 — vernet er defekt — Umiddelbar utløsning på tom kurs er sjelden tegn på defekt vern alene. Vernet gjør jobben ved å beskytte mot underliggende feil — bytte uten feilsøk maskerer problemet.
• Mål **Zs** og regn ut kortslutningsstrøm — Zs-beregning og kortslutningsstrøm er jording/vern-dimensjonering — relevant senere, men ikke første steg når vern løser umiddelbart på tom kurs. Her må årsaken lokaliseres først.
• Oppgrader til B25 — kursen trenger mer kapasitet — Oppgradering til B25 løser ikke kortslutning eller jordfeil — det kan forverre situasjonen ved å tillate høyere feilstrøm før utløsning. Kapasitetsproblemer gir termisk utløsning over tid, ikke umiddelbart på tom kurs.

Huskeregel
Vern løser umiddelbart på tom kurs → feilsøk installasjon/last eliminasjon. Ikke bytt vern blindt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: vern løser umiddelbart, all last frakoblet, 230 V OK ved tavle. Kandidaten skal velge systematisk eliminasjon fremfor vernbytte eller dimensjonering.
• Ord som avslører riktig svar: «umiddelbar utløsning», «tom kurs», «230 V ved tavle», «eliminasjon», «én og én last» er fasitmarkører.
• Distraktorer som ofte lurer: «Defekt vern» og «oppgrader kapasitet» appellerer til hurtigløsning. Zs-beregning høres faglig ut men er feil modul/timing.
• Slik eliminerer du feil svar: Steg 1: Tom kurs + umiddelbar utløsning = hard feil, ikke overlast. Steg 2: Strikk vernbytte og B25. Steg 3: Strikk Zs som første steg. Steg 4: Velg eliminasjon med strømtang/multimeter.

Teorikobling
Multimeter — spenning, strøm og motstand (maaling-feilsoking/multimeter-u-i-r)
THEORY_MAALING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M02","sort_in_lesson":2,"question_id":"M02","micro_lesson":{"correct_answer":"**Koble til én og én last** med strømtang/multimeter — finn jordfeil eller defekt utstyr (eliminasjon)","why_correct":"Umiddelbar utløsning av B20 på tom kurs — uten tilkoblet last — tyder sterkt på feil i den faste installasjonen: isolasjonssvikt mot jord, kortslutning i kabel/boks, eller skjult defekt som gir feilstrøm ved spenningstilførsel. At det er 230 V L–N ved tavle bekrefter at forsyningen er OK; problemet sitter på kursen. Systematisk eliminasjon ved å koble til én og én kjent last avslører om feilen ligger i fast anlegg eller i spesifikt utstyr.","concept":"Feilsøking av utløst vern krever skille mellom symptom (ingen strøm, vern ut) og årsak (kort, jordfeil, overlast). Tom kurs som ikke holder inn tyder på hard feil — ikke overlast. Bytte vern uten å finne årsak er symptombehandling og kan gi gjentatt utløsning eller oversere alvorlig installasjonsfeil. Eliminasjonsmetoden halverer problemrommet effektivt.","practical":"Montøren har bekreftet 0 V ved stikk og 230 V ved tavle. Neste steg: slå inn vern, observer umiddelbar utløsning, koble fra alt permanent tilkoblet. Deretter koble til én enkelt last om gangen — først en enkel lampe, deretter stikk med kjent godt utstyr — og observer når vern løser. Finner han feilen på tom kurs uten last, må han megge L–PE og sjekke kabel/bokser.","exam_trap":"«Bytt vernet — det er defekt» velges fordi umiddelbar utløsning «føles» som dårlig vern. Termisk eller magnetisk utløsning på defekt kurs er vernets korrekte respons — vernet er sannsynligvis OK.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt B20 — vernet er defekt","reason":"Umiddelbar utløsning på tom kurs er sjelden tegn på defekt vern alene. Vernet gjør jobben ved å beskytte mot underliggende feil — bytte uten feilsøk maskerer problemet."},{"option_text":"Mål **Zs** og regn ut kortslutningsstrøm","reason":"Zs-beregning og kortslutningsstrøm er jording/vern-dimensjonering — relevant senere, men ikke første steg når vern løser umiddelbart på tom kurs. Her må årsaken lokaliseres først."},{"option_text":"Oppgrader til B25 — kursen trenger mer kapasitet","reason":"Oppgradering til B25 løser ikke kortslutning eller jordfeil — det kan forverre situasjonen ved å tillate høyere feilstrøm før utløsning. Kapasitetsproblemer gir termisk utløsning over tid, ikke umiddelbart på tom kurs."}],"rule":"Vern løser umiddelbart på tom kurs → feilsøk installasjon/last eliminasjon. Ikke bytt vern blindt.","exam_strategy":{"look_for":"Scenario: vern løser umiddelbart, all last frakoblet, 230 V OK ved tavle. Kandidaten skal velge systematisk eliminasjon fremfor vernbytte eller dimensjonering.","keywords":"«umiddelbar utløsning», «tom kurs», «230 V ved tavle», «eliminasjon», «én og én last» er fasitmarkører.","traps":"«Defekt vern» og «oppgrader kapasitet» appellerer til hurtigløsning. Zs-beregning høres faglig ut men er feil modul/timing.","elimination":"Steg 1: Tom kurs + umiddelbar utløsning = hard feil, ikke overlast. Steg 2: Strikk vernbytte og B25. Steg 3: Strikk Zs som første steg. Steg 4: Velg eliminasjon med strømtang/multimeter."},"theory":{"lesson_slug":"maaling-feilsoking/multimeter-u-i-r","lesson_title":"Multimeter — spenning, strøm og motstand","theory_ref":"THEORY_MAALING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/multimeter-u-i-r/M02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/multimeter-u-i-r/M02 (M02)';
  END IF;

  -- maaling-feilsoking/multimeter-u-i-r/M03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Løs eller brudd i nøytral** — N flyter ikke på referansepotensial

Hvorfor riktig svar er riktig
I frisk TN-installasjon skal N–PE være nær 0 V fordi nøytral og beskyttelsesjord er koblet til samme referansepotensial ved jordingspunkt. N–PE på 42 V med normal L–N (230 V) og nesten normal L–PE (228 V) tyder på at nøytralleder har høy impedans eller brudd — N «flyter» ikke på referansepotensial. Dette gir spenningsfall på nøytral under last, flimrende lys og dårlig varme i ovn — klassisk nøytralfeil.

Hva konseptet betyr
TN-spenningsmåling følger fast mønster: L–N ≈ 230 V, L–PE ≈ 230 V, N–PE ≈ 0 V. Forhøyet N–PE indikerer spenningsforskjell mellom nøytral og jordreferanse — typisk løs klemme, korroderet skrue eller brudd i N-leder et sted i kretsen. PE kan være intakt selv om N er feil — dette er ikke nødvendigvis jordingsbrudd.

Praktisk eksempel fra elektrikerfaget
Montøren måler alle tre kombinasjoner ved stikk og dokumenterer avviket. Han sjekker N-klemmer i stikk, bokser og tavle — ofte finnes løs forbindelse som gir høy impedans under last. Flimring og dårlig ovnvarme bekrefter at spenningsfall skjer når last trekker strøm gjennom dårlig N. Reparer N-lederbanen før du vurderer vern eller dimensjonering.

⚠️ Typisk eksamensfelle
«Brudd i PE» velges fordi N–PE er forhøyet og ordet «jord» trigger jordingsrefleks. L–PE ≈ 228 V tyder på at PE faktisk er til stede — det er N som ikke sitter på referanse.

Hvorfor de andre svarene er feil
• Frisk TN-installasjon — alt normalt — Frisk TN gir N–PE ≈ 0 V — ikke 42 V. Normal L–N alene er ikke nok til å konkludere «alt OK» når N–PE avviker kraftig.
• Brudd i PE — jordleder mangler — Brudd i PE ville typisk gi andre målebilder — blant annet høyere L–PE-avvik og sikkerhetsproblemer med berøringsspenning. Her er L–PE nesten normal; N–PE er problemet.
• For lite vern — må oppgraderes til B25 — For lite vern og oppgradering til B25 løser ikke nøytralfeil. Symptomene (flimring, dårlig varme) skyldes spenningsfall på N, ikke overlast på vern.

Huskeregel
TN: L–N ≈ L–PE ≈ 230 V, N–PE ≈ 0 V. Høy N–PE → mistenk løs/brudd i nøytral.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Tre-punkts spenningsmåling med flimring/varighetsproblemer. Kandidaten skal tolke N–PE-avvik som nøytralfeil — ikke frisk TN eller PE-brudd.
• Ord som avslører riktig svar: «N–PE = 42 V», «L–N normal», «flimrende lys», «ovn varmer dårlig», «nøytral flyter ikke» peker mot løs N.
• Distraktorer som ofte lurer: «Frisk TN» ignorerer N–PE. «PE-brudd» forveksles med N-problem. «Oppgrader vern» er irrelevant distraktor.
• Slik eliminerer du feil svar: Steg 1: Sjekk N–PE — 42 V er alvorlig avvik. Steg 2: L–PE OK → PE sannsynligvis intakt. Steg 3: Strikk frisk TN og vernbytte. Steg 4: Velg løs/brudd i nøytral.

Teorikobling
Multimeter — spenning, strøm og motstand (maaling-feilsoking/multimeter-u-i-r)
THEORY_MAALING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M03","sort_in_lesson":3,"question_id":"M03","micro_lesson":{"correct_answer":"**Løs eller brudd i nøytral** — N flyter ikke på referansepotensial","why_correct":"I frisk TN-installasjon skal N–PE være nær 0 V fordi nøytral og beskyttelsesjord er koblet til samme referansepotensial ved jordingspunkt. N–PE på 42 V med normal L–N (230 V) og nesten normal L–PE (228 V) tyder på at nøytralleder har høy impedans eller brudd — N «flyter» ikke på referansepotensial. Dette gir spenningsfall på nøytral under last, flimrende lys og dårlig varme i ovn — klassisk nøytralfeil.","concept":"TN-spenningsmåling følger fast mønster: L–N ≈ 230 V, L–PE ≈ 230 V, N–PE ≈ 0 V. Forhøyet N–PE indikerer spenningsforskjell mellom nøytral og jordreferanse — typisk løs klemme, korroderet skrue eller brudd i N-leder et sted i kretsen. PE kan være intakt selv om N er feil — dette er ikke nødvendigvis jordingsbrudd.","practical":"Montøren måler alle tre kombinasjoner ved stikk og dokumenterer avviket. Han sjekker N-klemmer i stikk, bokser og tavle — ofte finnes løs forbindelse som gir høy impedans under last. Flimring og dårlig ovnvarme bekrefter at spenningsfall skjer når last trekker strøm gjennom dårlig N. Reparer N-lederbanen før du vurderer vern eller dimensjonering.","exam_trap":"«Brudd i PE» velges fordi N–PE er forhøyet og ordet «jord» trigger jordingsrefleks. L–PE ≈ 228 V tyder på at PE faktisk er til stede — det er N som ikke sitter på referanse.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Frisk TN-installasjon — alt normalt","reason":"Frisk TN gir N–PE ≈ 0 V — ikke 42 V. Normal L–N alene er ikke nok til å konkludere «alt OK» når N–PE avviker kraftig."},{"option_text":"Brudd i PE — jordleder mangler","reason":"Brudd i PE ville typisk gi andre målebilder — blant annet høyere L–PE-avvik og sikkerhetsproblemer med berøringsspenning. Her er L–PE nesten normal; N–PE er problemet."},{"option_text":"For lite vern — må oppgraderes til B25","reason":"For lite vern og oppgradering til B25 løser ikke nøytralfeil. Symptomene (flimring, dårlig varme) skyldes spenningsfall på N, ikke overlast på vern."}],"rule":"TN: L–N ≈ L–PE ≈ 230 V, N–PE ≈ 0 V. Høy N–PE → mistenk løs/brudd i nøytral.","exam_strategy":{"look_for":"Tre-punkts spenningsmåling med flimring/varighetsproblemer. Kandidaten skal tolke N–PE-avvik som nøytralfeil — ikke frisk TN eller PE-brudd.","keywords":"«N–PE = 42 V», «L–N normal», «flimrende lys», «ovn varmer dårlig», «nøytral flyter ikke» peker mot løs N.","traps":"«Frisk TN» ignorerer N–PE. «PE-brudd» forveksles med N-problem. «Oppgrader vern» er irrelevant distraktor.","elimination":"Steg 1: Sjekk N–PE — 42 V er alvorlig avvik. Steg 2: L–PE OK → PE sannsynligvis intakt. Steg 3: Strikk frisk TN og vernbytte. Steg 4: Velg løs/brudd i nøytral."},"theory":{"lesson_slug":"maaling-feilsoking/multimeter-u-i-r","lesson_title":"Multimeter — spenning, strøm og motstand","theory_ref":"THEORY_MAALING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/multimeter-u-i-r/M03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/multimeter-u-i-r/M03 (M03)';
  END IF;

  -- maaling-feilsoking/multimeter-u-i-r/M04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Løs forbindelse** eller dårlig klemme i kurs — spenningsfall under last

Hvorfor riktig svar er riktig
Spenningsfall fra 218 V uten last til 195 V under last tyder på høy impedans i kursen — typisk løs klemme, korroderet skrue eller dårlig forbindelse i L eller N. Vernet står, så det er ikke kortslutning eller overstrøm som utløser vern. Kaffemaskinen «surler» og varmer dårlig fordi den får for lav spenning. Dette mønsteret — normal-ish spenning uten last, kraftig fall med last — er klassisk kontaktimpedans.

Hva konseptet betyr
Spenningsfall under last avslører impedansproblemer som ikke synes ved tomgangsmåling. Ohms lov: spenningsfall = I × R, der R er kontakt- eller ledermotstand. Multimeter uten last viser «nær normal» spenning fordi strømmen er minimal. Kombinert med strømmåling (strømtang) gir fullt bilde — høy I med lav U = høy R i kretsen.

Praktisk eksempel fra elektrikerfaget
Montøren måler spenning med og uten kaffemaskin tilkoblet, deretter strøm med tang på L. Høy strøm + lav spenning under last bekrefter impedansfeil. Han inspiserer klemmer i stikk, boks og tavle — ofte finner han varm, misfarget klemme. Etter utbedring måles spenning under last på nytt og dokumenteres.

⚠️ Typisk eksamensfelle
«Vern er for stort — bytt til B10» velges fordi kandidater tror all feil skyldes vern. B16 som står indikerer at vernet ikke ser overlast eller kort — problemet er spenningsfall, ikke verndimensjonering.

Hvorfor de andre svarene er feil
• Vern er for stort — bytt til B10 — Vern som står utelukker at «for stort vern» er problemet. Spenningsfall under last uten utløsning peker mot impedans, ikke feil In.
• Multimeter viser feil — bruk megger — Multimeteret viser konsistent mønster (218 → 195 V) — det er sannsynligvis riktig. Megger brukes på avspent kurs for isolasjon, ikke for å verifisere spenningsfall under last.
• RCD er for følsom — RCD-følsomhet gir utløsning ved jordfeil/lekkasje — ikke dårlig varme og surling uten RCD-tripping. Symptomene matcher spenningsfall, ikke jordfeilvern.

Huskeregel
Stort spenningsfall under last + vern står → mistenk løs klemme/forbindelse. Mål U og I sammen.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med spenningsfall ved belastning uten vernutløsning. Kandidaten skal koble mønsteret til høy impedans i kurs — ikke vern, megger eller RCD.
• Ord som avslører riktig svar: «218 V uten last», «195 V med last», «surler», «varmer dårlig», «spenningsfall under last» → løs forbindelse.
• Distraktorer som ofte lurer: Vernbytte og RCD distraksjoner. «Multimeter feil» uten grunn. Kandidater glemmer last-avhengig måling.
• Slik eliminerer du feil svar: Steg 1: Vern står → ikke overstrøm/kort. Steg 2: Spenningsfall under last → impedans. Steg 3: Strikk vern og RCD. Steg 4: Velg løs klemme/forbindelse.

Teorikobling
Multimeter — spenning, strøm og motstand (maaling-feilsoking/multimeter-u-i-r)
THEORY_MAALING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M04","sort_in_lesson":4,"question_id":"M04","micro_lesson":{"correct_answer":"**Løs forbindelse** eller dårlig klemme i kurs — spenningsfall under last","why_correct":"Spenningsfall fra 218 V uten last til 195 V under last tyder på høy impedans i kursen — typisk løs klemme, korroderet skrue eller dårlig forbindelse i L eller N. Vernet står, så det er ikke kortslutning eller overstrøm som utløser vern. Kaffemaskinen «surler» og varmer dårlig fordi den får for lav spenning. Dette mønsteret — normal-ish spenning uten last, kraftig fall med last — er klassisk kontaktimpedans.","concept":"Spenningsfall under last avslører impedansproblemer som ikke synes ved tomgangsmåling. Ohms lov: spenningsfall = I × R, der R er kontakt- eller ledermotstand. Multimeter uten last viser «nær normal» spenning fordi strømmen er minimal. Kombinert med strømmåling (strømtang) gir fullt bilde — høy I med lav U = høy R i kretsen.","practical":"Montøren måler spenning med og uten kaffemaskin tilkoblet, deretter strøm med tang på L. Høy strøm + lav spenning under last bekrefter impedansfeil. Han inspiserer klemmer i stikk, boks og tavle — ofte finner han varm, misfarget klemme. Etter utbedring måles spenning under last på nytt og dokumenteres.","exam_trap":"«Vern er for stort — bytt til B10» velges fordi kandidater tror all feil skyldes vern. B16 som står indikerer at vernet ikke ser overlast eller kort — problemet er spenningsfall, ikke verndimensjonering.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Vern er for stort — bytt til B10","reason":"Vern som står utelukker at «for stort vern» er problemet. Spenningsfall under last uten utløsning peker mot impedans, ikke feil In."},{"option_text":"Multimeter viser feil — bruk megger","reason":"Multimeteret viser konsistent mønster (218 → 195 V) — det er sannsynligvis riktig. Megger brukes på avspent kurs for isolasjon, ikke for å verifisere spenningsfall under last."},{"option_text":"RCD er for følsom","reason":"RCD-følsomhet gir utløsning ved jordfeil/lekkasje — ikke dårlig varme og surling uten RCD-tripping. Symptomene matcher spenningsfall, ikke jordfeilvern."}],"rule":"Stort spenningsfall under last + vern står → mistenk løs klemme/forbindelse. Mål U og I sammen.","exam_strategy":{"look_for":"Scenario med spenningsfall ved belastning uten vernutløsning. Kandidaten skal koble mønsteret til høy impedans i kurs — ikke vern, megger eller RCD.","keywords":"«218 V uten last», «195 V med last», «surler», «varmer dårlig», «spenningsfall under last» → løs forbindelse.","traps":"Vernbytte og RCD distraksjoner. «Multimeter feil» uten grunn. Kandidater glemmer last-avhengig måling.","elimination":"Steg 1: Vern står → ikke overstrøm/kort. Steg 2: Spenningsfall under last → impedans. Steg 3: Strikk vern og RCD. Steg 4: Velg løs klemme/forbindelse."},"theory":{"lesson_slug":"maaling-feilsoking/multimeter-u-i-r","lesson_title":"Multimeter — spenning, strøm og motstand","theory_ref":"THEORY_MAALING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/multimeter-u-i-r/M04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/multimeter-u-i-r/M04 (M04)';
  END IF;

  -- maaling-feilsoking/multimeter-u-i-r/M05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Multimeter 0 V er ikke tilstrekkelig** — **spenningsprøver på alt du skal røre** og vurder **felles N / indusert spenning** i anlegget

Hvorfor riktig svar er riktig
Null volt på avspent B16-kurs betyr at vernet er ut — ikke at alle farlige spenninger er borte. Nabokurs i samme tavle viser 85 V L–N uten last, noe som kan indikere indusert eller fantomspenning i felles anlegg. FSE krever fem-stegs avspenning med godkjente spenningsprøver på alle ledere og komponenter montøren skal røre. Multimeter alene erstatter ikke dette — særlig når scenarioet viser at «0 V» og «merkelig spenning i nabolag» kan forekomme samtidig.

Hva konseptet betyr
Sikker arbeidsrutine skiller observasjon (multimeter viser 0 V) fra verifisert spenningsløs tilstand. Indusert spenning fra nærliggende aktive kurser, kapasitiv kobling eller svak tilbakeføring kan gi villedende bilder. Kollegaens konklusjon «0 V = trygt» er falsk trygghet — akkurat det Phase 2 og ELE3030 tester sammen med L6 fantomspenning.

Praktisk eksempel fra elektrikerfaget
Montøren har slått av B16 og målt 0 V på stikk. Før demontering: spenningsprøver på L, N og PE i arbeidsområdet, sjekk at nabokurser ikke gir farlig tilbakekobling via felles N, dokumenter avspenning og sperr mot re-innkobling. 85 V på nabokurs uten last er advarsel om at anlegget kan ha indusert spenning — ikke grønt lys for å hoppe over FSE.

⚠️ Typisk eksamensfelle
«Kollegaen har rett — 0 V = trygt» er hovedfellen fordi det føles praktisk. Eksamen kombinerer ofte 0 V med hint om villedende spenning — kandidaten må velge spenningsprøver, ikke kollegaens snarvei.

Hvorfor de andre svarene er feil
• Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V — 0 V på én kurs etter utløst vern garanterer ikke trygt arbeid. Nabokurs med 85 V uten last viser at multimeter alene kan vile — FSE krever spenningsprøver.
• Mål strøm i serie på kursen — det bekrefter avspenning — Strømmåling i serie krever strømføring og bekrefter ikke avspenning — det er feil metode og potensielt farlig som «trygghetstest».
• Megger 500 V på avspente kurs erstatter spenningsprøver — Megger med høy testspenning er for isolasjonsmåling på avspent kurs — aldri erstatning for spenningsprøver ved arbeidsforberedelse.

Huskeregel
0 V på multimeter ≠ trygt. Spenningsprøver på alt du skal røre — vurder felles N og nabolag.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med utløst vern + 0 V + villedende spenning i nabolag. Kandidaten skal velge FSE-rutine med spenningsprøver — ikke kollegaens konklusjon.
• Ord som avslører riktig svar: «spenningsprøver», «FSE», «0 V ikke tilstrekkelig», «indusert spenning», «felles N», «85 V nabokurs» peker mot riktig svar.
• Distraktorer som ofte lurer: «0 V = trygt» og «kollegaen har rett» er hovedfeller. Strøm i serie og megger som avspenningsbekreftelse er absurde.
• Slik eliminerer du feil svar: Steg 1: Arbeid på anlegg → FSE. Steg 2: 0 V + 85 V nabo → multimeter alene utilstrekkelig. Steg 3: Strikk strøm i serie og megger som erstatning. Steg 4: Velg spenningsprøver på alt du skal røre.

Teorikobling
Multimeter — spenning, strøm og motstand (maaling-feilsoking/multimeter-u-i-r)
THEORY_MAALING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M05","sort_in_lesson":5,"question_id":"M05","micro_lesson":{"correct_answer":"**Multimeter 0 V er ikke tilstrekkelig** — **spenningsprøver på alt du skal røre** og vurder **felles N / indusert spenning** i anlegget","why_correct":"Null volt på avspent B16-kurs betyr at vernet er ut — ikke at alle farlige spenninger er borte. Nabokurs i samme tavle viser 85 V L–N uten last, noe som kan indikere indusert eller fantomspenning i felles anlegg. FSE krever fem-stegs avspenning med godkjente spenningsprøver på alle ledere og komponenter montøren skal røre. Multimeter alene erstatter ikke dette — særlig når scenarioet viser at «0 V» og «merkelig spenning i nabolag» kan forekomme samtidig.","concept":"Sikker arbeidsrutine skiller observasjon (multimeter viser 0 V) fra verifisert spenningsløs tilstand. Indusert spenning fra nærliggende aktive kurser, kapasitiv kobling eller svak tilbakeføring kan gi villedende bilder. Kollegaens konklusjon «0 V = trygt» er falsk trygghet — akkurat det Phase 2 og ELE3030 tester sammen med L6 fantomspenning.","practical":"Montøren har slått av B16 og målt 0 V på stikk. Før demontering: spenningsprøver på L, N og PE i arbeidsområdet, sjekk at nabokurser ikke gir farlig tilbakekobling via felles N, dokumenter avspenning og sperr mot re-innkobling. 85 V på nabokurs uten last er advarsel om at anlegget kan ha indusert spenning — ikke grønt lys for å hoppe over FSE.","exam_trap":"«Kollegaen har rett — 0 V = trygt» er hovedfellen fordi det føles praktisk. Eksamen kombinerer ofte 0 V med hint om villedende spenning — kandidaten må velge spenningsprøver, ikke kollegaens snarvei.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V","reason":"0 V på én kurs etter utløst vern garanterer ikke trygt arbeid. Nabokurs med 85 V uten last viser at multimeter alene kan vile — FSE krever spenningsprøver."},{"option_text":"Mål strøm i serie på kursen — det bekrefter avspenning","reason":"Strømmåling i serie krever strømføring og bekrefter ikke avspenning — det er feil metode og potensielt farlig som «trygghetstest»."},{"option_text":"Megger 500 V på avspente kurs erstatter spenningsprøver","reason":"Megger med høy testspenning er for isolasjonsmåling på avspent kurs — aldri erstatning for spenningsprøver ved arbeidsforberedelse."}],"rule":"0 V på multimeter ≠ trygt. Spenningsprøver på alt du skal røre — vurder felles N og nabolag.","exam_strategy":{"look_for":"Scenario med utløst vern + 0 V + villedende spenning i nabolag. Kandidaten skal velge FSE-rutine med spenningsprøver — ikke kollegaens konklusjon.","keywords":"«spenningsprøver», «FSE», «0 V ikke tilstrekkelig», «indusert spenning», «felles N», «85 V nabokurs» peker mot riktig svar.","traps":"«0 V = trygt» og «kollegaen har rett» er hovedfeller. Strøm i serie og megger som avspenningsbekreftelse er absurde.","elimination":"Steg 1: Arbeid på anlegg → FSE. Steg 2: 0 V + 85 V nabo → multimeter alene utilstrekkelig. Steg 3: Strikk strøm i serie og megger som erstatning. Steg 4: Velg spenningsprøver på alt du skal røre."},"theory":{"lesson_slug":"maaling-feilsoking/multimeter-u-i-r","lesson_title":"Multimeter — spenning, strøm og motstand","theory_ref":"THEORY_MAALING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/multimeter-u-i-r/M05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/multimeter-u-i-r/M05 (M05)';
  END IF;

  -- maaling-feilsoking/multimeter-u-i-r/M06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Utilstrekkelig CAT** — tavle krever typisk **CAT III** (eller høyere)

Hvorfor riktig svar er riktig
Overvoltageskategori (CAT) angir transienter og energi ved målepunktet — ikke bare nominell spenning. Hovedfordeling er CAT III (eller høyere) fordi kortslutningsstrømmer og overspenninger fra nett kan nå målepunktet direkte. CAT II 250 V er typisk for stikkontakt og enkeltutstyr — utilstrekkelig for tavlemåling ved 230/400 V inntak. Feil kategori kan gi katastrofal instrumentfeil og personskade.

Hva konseptet betyr
CAT-hierarki: CAT IV (inntak/nett) > CAT III (fast installasjon/tavle) > CAT II (stikk/last) > CAT I (beskyttet elektronikk). Målepunktets plassering i anlegget bestemmer krav — ikke hvor du «føler» det er trygt. Transienter ved bryting av kortslutning i tavle kan være langt høyere enn 230 V nominelt. Instrumentets CAT-merking er en sikkerhetsgrense, ikke anbefaling.

Praktisk eksempel fra elektrikerfaget
Montøren skal feilsøke i hovedfordeling og finner CAT II 250 V multimeter i bilen. Riktig: hent CAT III/IV-instrument fra verksted, eller utsett feilsøking til riktig utstyr er tilgjengelig. Å «bare måle raskt» med feil kategori er uakseptabel risiko — transienter varer kort, men konsekvensene er alvorlige.

⚠️ Typisk eksamensfelle
«CAT II er nok — det er bare 230 V» forveksler nominell spenning med transientenergi. Tavle er ikke stikk — målepunkt bestemmer kategori.

Hvorfor de andre svarene er feil
• CAT II er nok — det er bare 230 V — 230 V nominelt i tavle betyr ikke CAT II er tilstrekkelig. Tavle er nærmere nett og har høyere transientnivå — typisk CAT III minimum.
• Bruk instrumentet raskt — transienter varer millisekunder — At transienter varer millisekunder gjør dem ikke harmløse — nettopp kortvarige høyenergihendelser er det CAT-merkingen beskytter mot.
• Stikk er CAT II, derfor tavle også — Stikkontakt er CAT II, men tavle er et annet målepunkt i anleggshierarkiet. Du kan ikke «nedgradere» kategori fordi spenningen ser lik ut.

Huskeregel
Målepunkt bestemmer CAT: tavle/inntak = CAT III+. Stikk = CAT II. Nominell U alene avgjør ikke.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montøren har feil CAT-instrument for tavlemåling. Kandidaten skal vurdere utilstrekkelig kategori — ikke nominell spenning alene.
• Ord som avslører riktig svar: «hovedfordeling», «CAT II 250 V», «tavle krever CAT III», «målepunkt bestemmer CAT», «transienter» er nøkkelord.
• Distraktorer som ofte lurer: «Bare 230 V» og «stikk er CAT II derfor tavle også» er klassiske feil. «Rask måling» undervurderer transientfare.
• Slik eliminerer du feil svar: Steg 1: Målepunkt = tavle → CAT III+. Steg 2: Instrument = CAT II → utilstrekkelig. Steg 3: Strikk nominell spenning-argumenter. Steg 4: Velg utilstrekkelig CAT.

Teorikobling
Multimeter — spenning, strøm og motstand (maaling-feilsoking/multimeter-u-i-r)
THEORY_MAALING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M06","sort_in_lesson":6,"question_id":"M06","micro_lesson":{"correct_answer":"**Utilstrekkelig CAT** — tavle krever typisk **CAT III** (eller høyere)","why_correct":"Overvoltageskategori (CAT) angir transienter og energi ved målepunktet — ikke bare nominell spenning. Hovedfordeling er CAT III (eller høyere) fordi kortslutningsstrømmer og overspenninger fra nett kan nå målepunktet direkte. CAT II 250 V er typisk for stikkontakt og enkeltutstyr — utilstrekkelig for tavlemåling ved 230/400 V inntak. Feil kategori kan gi katastrofal instrumentfeil og personskade.","concept":"CAT-hierarki: CAT IV (inntak/nett) > CAT III (fast installasjon/tavle) > CAT II (stikk/last) > CAT I (beskyttet elektronikk). Målepunktets plassering i anlegget bestemmer krav — ikke hvor du «føler» det er trygt. Transienter ved bryting av kortslutning i tavle kan være langt høyere enn 230 V nominelt. Instrumentets CAT-merking er en sikkerhetsgrense, ikke anbefaling.","practical":"Montøren skal feilsøke i hovedfordeling og finner CAT II 250 V multimeter i bilen. Riktig: hent CAT III/IV-instrument fra verksted, eller utsett feilsøking til riktig utstyr er tilgjengelig. Å «bare måle raskt» med feil kategori er uakseptabel risiko — transienter varer kort, men konsekvensene er alvorlige.","exam_trap":"«CAT II er nok — det er bare 230 V» forveksler nominell spenning med transientenergi. Tavle er ikke stikk — målepunkt bestemmer kategori.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"CAT II er nok — det er bare 230 V","reason":"230 V nominelt i tavle betyr ikke CAT II er tilstrekkelig. Tavle er nærmere nett og har høyere transientnivå — typisk CAT III minimum."},{"option_text":"Bruk instrumentet raskt — transienter varer millisekunder","reason":"At transienter varer millisekunder gjør dem ikke harmløse — nettopp kortvarige høyenergihendelser er det CAT-merkingen beskytter mot."},{"option_text":"Stikk er CAT II, derfor tavle også","reason":"Stikkontakt er CAT II, men tavle er et annet målepunkt i anleggshierarkiet. Du kan ikke «nedgradere» kategori fordi spenningen ser lik ut."}],"rule":"Målepunkt bestemmer CAT: tavle/inntak = CAT III+. Stikk = CAT II. Nominell U alene avgjør ikke.","exam_strategy":{"look_for":"Scenario der montøren har feil CAT-instrument for tavlemåling. Kandidaten skal vurdere utilstrekkelig kategori — ikke nominell spenning alene.","keywords":"«hovedfordeling», «CAT II 250 V», «tavle krever CAT III», «målepunkt bestemmer CAT», «transienter» er nøkkelord.","traps":"«Bare 230 V» og «stikk er CAT II derfor tavle også» er klassiske feil. «Rask måling» undervurderer transientfare.","elimination":"Steg 1: Målepunkt = tavle → CAT III+. Steg 2: Instrument = CAT II → utilstrekkelig. Steg 3: Strikk nominell spenning-argumenter. Steg 4: Velg utilstrekkelig CAT."},"theory":{"lesson_slug":"maaling-feilsoking/multimeter-u-i-r","lesson_title":"Multimeter — spenning, strøm og motstand","theory_ref":"THEORY_MAALING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/multimeter-u-i-r/M06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/multimeter-u-i-r/M06 (M06)';
  END IF;

  -- maaling-feilsoking/multimeter-u-i-r/M07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Parallelt** — **U-modus** mellom L og N (eller L og PE som referanse)

Hvorfor riktig svar er riktig
Spenning måles parallelt i spenningsmodus (U-modus) mellom to punkter — typisk L og N, eller L og PE som referanse. Multimeteret kobles inn med høy impedans uten å belaste kretsen. Serie-kobling er for strømmåling og krever brudd i kretsen. Ω-modus på live kurs er meningsløst og feil. Strømtang måler strøm, ikke spenning direkte.

Hva konseptet betyr
Grunnleggende måleprinsipper: U parallelt, I i serie, R på avspent krets. Ved live måling av spenning i tavle velges AC-spenningsmodus, korrekt område, og probene mellom fase og referanse (N eller PE). PE som referanse kan brukes når N er utilgjengelig, men L–N er standard. Feil koblingsmetode gir enten farlig feil eller meningsløse resultater.

Praktisk eksempel fra elektrikerfaget
Montøren skal bekrefte 230 V på L med vern inne. Han velger U-modus AC, setter probene parallelt: rød på L-klemme, sort på N-klemme (eller PE). Avlesning skal være ca. 230 V. Serie-kobling ville kreve å bryte kursen og er feil for spenning. Tang rundt L og N samtidig måler ikke spenning.

⚠️ Typisk eksamensfelle
«Serie — bryt krets og led strøm gjennom meter» forveksler spennings- og strømmåling. Dette er den vanligste grunnleggende feilen på eksamen.

Hvorfor de andre svarene er feil
• **Serie** — bryt krets og led strøm gjennom meter — bryt krets og led strøm gjennom meter** — Serie-kobling er strømmåling — kretsen må brytes og strømmen ledes gjennom instrumentet. Spenning måles parallelt uten å bryte kursen.
• Ω-modus mellom L og N med kurs live — Ω-modus på live kurs mellom L og N gir ikke meningsfull motstandsmåling og kan være farlig/misvisende. Motstand måles på avspent krets.
• Tang rundt L og N samtidig — Strømtang rundt L og N samtidig kansellerer magnetfeltet og måler ikke spenning. Tang er for strøm i én leder — multimeter U-modus er for spenning.

Huskeregel
Spenning = U-modus, parallelt, L–N (eller L–PE). Serie = strøm. Ω = avspent.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om korrekt multimeterkobling for spenningsmåling i tavle med vern inne. Kandidaten skal velge parallell U-modus.
• Ord som avslører riktig svar: «parallelt», «U-modus», «L og N», «spenning måles parallelt» er fasitmarkører.
• Distraktorer som ofte lurer: Serie-kobling er hovedfellen. Ω live og tang på L+N er distraktorer som tester grunnleggende forståelse.
• Slik eliminerer du feil svar: Steg 1: Oppgaven = måle spenning → parallelt. Steg 2: Strikk serie og Ω live. Steg 3: Strikk tang. Steg 4: Velg U-modus parallelt L–N.

Teorikobling
Multimeter — spenning, strøm og motstand (maaling-feilsoking/multimeter-u-i-r)
THEORY_MAALING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/multimeter-u-i-r/M07","sort_in_lesson":7,"question_id":"M07","micro_lesson":{"correct_answer":"**Parallelt** — **U-modus** mellom L og N (eller L og PE som referanse)","why_correct":"Spenning måles parallelt i spenningsmodus (U-modus) mellom to punkter — typisk L og N, eller L og PE som referanse. Multimeteret kobles inn med høy impedans uten å belaste kretsen. Serie-kobling er for strømmåling og krever brudd i kretsen. Ω-modus på live kurs er meningsløst og feil. Strømtang måler strøm, ikke spenning direkte.","concept":"Grunnleggende måleprinsipper: U parallelt, I i serie, R på avspent krets. Ved live måling av spenning i tavle velges AC-spenningsmodus, korrekt område, og probene mellom fase og referanse (N eller PE). PE som referanse kan brukes når N er utilgjengelig, men L–N er standard. Feil koblingsmetode gir enten farlig feil eller meningsløse resultater.","practical":"Montøren skal bekrefte 230 V på L med vern inne. Han velger U-modus AC, setter probene parallelt: rød på L-klemme, sort på N-klemme (eller PE). Avlesning skal være ca. 230 V. Serie-kobling ville kreve å bryte kursen og er feil for spenning. Tang rundt L og N samtidig måler ikke spenning.","exam_trap":"«Serie — bryt krets og led strøm gjennom meter» forveksler spennings- og strømmåling. Dette er den vanligste grunnleggende feilen på eksamen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"**Serie** — bryt krets og led strøm gjennom meter","reason":"bryt krets og led strøm gjennom meter** — Serie-kobling er strømmåling — kretsen må brytes og strømmen ledes gjennom instrumentet. Spenning måles parallelt uten å bryte kursen."},{"option_text":"Ω-modus mellom L og N med kurs live","reason":"Ω-modus på live kurs mellom L og N gir ikke meningsfull motstandsmåling og kan være farlig/misvisende. Motstand måles på avspent krets."},{"option_text":"Tang rundt L og N samtidig","reason":"Strømtang rundt L og N samtidig kansellerer magnetfeltet og måler ikke spenning. Tang er for strøm i én leder — multimeter U-modus er for spenning."}],"rule":"Spenning = U-modus, parallelt, L–N (eller L–PE). Serie = strøm. Ω = avspent.","exam_strategy":{"look_for":"Spørsmål om korrekt multimeterkobling for spenningsmåling i tavle med vern inne. Kandidaten skal velge parallell U-modus.","keywords":"«parallelt», «U-modus», «L og N», «spenning måles parallelt» er fasitmarkører.","traps":"Serie-kobling er hovedfellen. Ω live og tang på L+N er distraktorer som tester grunnleggende forståelse.","elimination":"Steg 1: Oppgaven = måle spenning → parallelt. Steg 2: Strikk serie og Ω live. Steg 3: Strikk tang. Steg 4: Velg U-modus parallelt L–N."},"theory":{"lesson_slug":"maaling-feilsoking/multimeter-u-i-r","lesson_title":"Multimeter — spenning, strøm og motstand","theory_ref":"THEORY_MAALING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/multimeter-u-i-r/M07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/multimeter-u-i-r/M07 (M07)';
  END IF;

  -- maaling-feilsoking/stromtang-belastning/M08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kun én strømførende leder** (typisk L) skal gjennom tangen — L+N kansellerer magnetfeltet

Hvorfor riktig svar er riktig
Strømtang måler magnetfeltet fra strøm i én enkelt leder. Når både L og N føres gjennom tangen, bærer de like store strømmer i motsatt retning — feltene kansellerer og avlesningen blir ca. 0 A. Dette betyr ikke «ingen forbruk», men feil målemetode. Kun én strømførende leder — typisk L — skal gjennom tangens klemme.

Hva konseptet betyr
Strømtang (clamp meter) bruker induksjon til ikke-invasiv strømmåling. Enleder-prinsippet: tangen «ser» nettostrømmen i lederen den omslutter. I TN-system flyter samme strøm i L og N — begge gjennom tang gir null netto felt. Dette er grunnleggende feltteori som ofte testes med «0 A»-scenario som felle.

Praktisk eksempel fra elektrikerfaget
Lærlingen skal måle komfyrforbruk. Han klemmer tangen kun rundt L-leder i kabelen (eller enkeltleder i tavle) og får faktisk strømavlesning. Hadde han inkludert N, ville han konkludert feilaktig at kursen er død. Ved tvil: sammenlign med multimeter-strømmåling i serie på avspent kurs for kalibrering av forståelse.

⚠️ Typisk eksamensfelle
«0 A betyr kursen er død» er klassisk feiltolkning. Kandidater glemmer kansellering og velger feil konklusjon i stedet for å gjenkjenne målefeilen.

Hvorfor de andre svarene er feil
• Tang måler bare DC — komfyr er AC — Strømtang måler AC-strøm i komfyrkurs uten problem — komfyr er AC-last. Feilen er kobling (L+N), ikke AC vs. DC.
• 0 A betyr alltid at vern er utløst — 0 A ved feil kobling betyr ikke at vern er utløst — det betyr at feltene kansellerer. Vernstatus må sjekkes separat.
• Han skulle brukt Ω-modus i stedet — Ω-modus erstatter ikke strømtang for belastningsmåling i drift. Spørsmålet handler om tang-feil, ikke instrumentbytte til motstand.

Huskeregel
Strømtang: kun én leder (L eller N) gjennom klemme. L+N sammen = ~0 A alltid.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der tang gir 0 A på aktiv kurs fordi hele kabelen (L+N) er klemmed. Kandidaten skal identifisere kansellering — ikke død kurs.
• Ord som avslører riktig svar: «hele kabelen L+N», «kansellerer magnetfelt», «kun én strømførende leder», «0 A feiltolkning» peker mot riktig svar.
• Distraktorer som ofte lurer: «Kursen er død» er hovedfellen. AC/DC og vernutløst er irrelevante distraktorer.
• Slik eliminerer du feil svar: Steg 1: L+N i tang → felt ≈ 0. Steg 2: Strikk «død kurs» og «vern ut». Steg 3: Strikk AC/DC og Ω. Steg 4: Velg kansellering pga. feil klemme.

Teorikobling
Strømtang og belastningsmåling (maaling-feilsoking/stromtang-belastning)
THEORY_MAALING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M08","sort_in_lesson":1,"question_id":"M08","micro_lesson":{"correct_answer":"**Kun én strømførende leder** (typisk L) skal gjennom tangen — L+N kansellerer magnetfeltet","why_correct":"Strømtang måler magnetfeltet fra strøm i én enkelt leder. Når både L og N føres gjennom tangen, bærer de like store strømmer i motsatt retning — feltene kansellerer og avlesningen blir ca. 0 A. Dette betyr ikke «ingen forbruk», men feil målemetode. Kun én strømførende leder — typisk L — skal gjennom tangens klemme.","concept":"Strømtang (clamp meter) bruker induksjon til ikke-invasiv strømmåling. Enleder-prinsippet: tangen «ser» nettostrømmen i lederen den omslutter. I TN-system flyter samme strøm i L og N — begge gjennom tang gir null netto felt. Dette er grunnleggende feltteori som ofte testes med «0 A»-scenario som felle.","practical":"Lærlingen skal måle komfyrforbruk. Han klemmer tangen kun rundt L-leder i kabelen (eller enkeltleder i tavle) og får faktisk strømavlesning. Hadde han inkludert N, ville han konkludert feilaktig at kursen er død. Ved tvil: sammenlign med multimeter-strømmåling i serie på avspent kurs for kalibrering av forståelse.","exam_trap":"«0 A betyr kursen er død» er klassisk feiltolkning. Kandidater glemmer kansellering og velger feil konklusjon i stedet for å gjenkjenne målefeilen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Tang måler bare DC — komfyr er AC","reason":"Strømtang måler AC-strøm i komfyrkurs uten problem — komfyr er AC-last. Feilen er kobling (L+N), ikke AC vs. DC."},{"option_text":"0 A betyr alltid at vern er utløst","reason":"0 A ved feil kobling betyr ikke at vern er utløst — det betyr at feltene kansellerer. Vernstatus må sjekkes separat."},{"option_text":"Han skulle brukt Ω-modus i stedet","reason":"Ω-modus erstatter ikke strømtang for belastningsmåling i drift. Spørsmålet handler om tang-feil, ikke instrumentbytte til motstand."}],"rule":"Strømtang: kun én leder (L eller N) gjennom klemme. L+N sammen = ~0 A alltid.","exam_strategy":{"look_for":"Scenario der tang gir 0 A på aktiv kurs fordi hele kabelen (L+N) er klemmed. Kandidaten skal identifisere kansellering — ikke død kurs.","keywords":"«hele kabelen L+N», «kansellerer magnetfelt», «kun én strømførende leder», «0 A feiltolkning» peker mot riktig svar.","traps":"«Kursen er død» er hovedfellen. AC/DC og vernutløst er irrelevante distraktorer.","elimination":"Steg 1: L+N i tang → felt ≈ 0. Steg 2: Strikk «død kurs» og «vern ut». Steg 3: Strikk AC/DC og Ω. Steg 4: Velg kansellering pga. feil klemme."},"theory":{"lesson_slug":"maaling-feilsoking/stromtang-belastning","lesson_title":"Strømtang og belastningsmåling","theory_ref":"THEORY_MAALING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/stromtang-belastning/M08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/stromtang-belastning/M08 (M08)';
  END IF;

  -- maaling-feilsoking/stromtang-belastning/M09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Overlast nær In** — termisk utløsning over tid; vurder fordeling av last eller kursdimensjonering

Hvorfor riktig svar er riktig
28 A steady-state på B32 (In = 32 A) ved daglig utløsning kl. 11:30 tyder på termisk overlast nær vernets nominelle strøm over lang tid. Morgentimer med lavere last holder fordi kursen er under termisk grense da. Lunsjtidspunktet matcher økt belastning i næringskjøkken — komfyr, varmebenker, oppvask. Vernet gjør jobben ved termisk utløsning — det er sannsynligvis ikke defekt.

Hva konseptet betyr
Automatisk vern har to utløsningsmekanismer: magnetisk (instantan ved høy kortslutningsstrøm) og termisk (vedvarende overlast over tid). Termisk utløsning skjer når Ib nærmer seg eller overstiger In over lengre perioder. Strømtang dokumenterer faktisk belastning — sammenlign med In før du bytter vern. Tidspunkt og mønster er viktige feilsøkingsledetråder.

Praktisk eksempel fra elektrikerfaget
Montøren dokumenterer 28 A kl. 11:00 med tang på L. Han kartlegger tilkoblet utstyr i næringskjøkken og vurderer fordeling av last eller oppgradering av kursdimensjonering. Bytte B32 uten belastningsanalyse løser ikke overlast — nytt vern vil også løse. Eventuelt flytte del last til annen kurs.

⚠️ Typisk eksamensfelle
«Defekt B32 — bytt vern» velges fordi daglig utløsning «føles» som dårlig vern. Målt 28 A på 32 A-vern ved kjent tidspunkt peker mot overlast, ikke defekt.

Hvorfor de andre svarene er feil
• Defekt B32 — bytt vern — Defekt vern er mindre sannsynlig når målt strøm (28 A) forklarer termisk utløsning på B32. Vernet reagerer korrekt på overlast.
• Kortslutning — kall brannvesen — Kortslutning gir umiddelbar magnetisk utløsning — ikke daglig termisk mønster kl. 11:30. 28 A steady-state er ikke kortslutningsnivå.
• Jordfeil — mål megger først — Jordfeil gir typisk RCD-utløsning, ikke B32 termisk mønster. Megger er relevant ved RCD-tripping, ikke som første tolkning av termisk vernutløsning.

Huskeregel
Termisk utløsning + målt I nær In → overlast. Dokumenter I med tang før vernbytte.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: vern løser daglig på fast tidspunkt, tang viser høy steady-state strøm nær In. Kandidaten skal velge overlast — ikke defekt vern eller kortslutning.
• Ord som avslører riktig svar: «28 A på B32», «kl. 11:30», «steady-state», «termisk utløsning», «overlast nær In» er fasitmarkører.
• Distraktorer som ofte lurer: «Defekt vern» og «kortslutning» er klassiske feil. Jordfeil/megger er feil feiltype for termisk mønster.
• Slik eliminerer du feil svar: Steg 1: Tidspunkt + gjentakelse → belastningsmønster. Steg 2: 28 A/32 A → nær overlast. Steg 3: Strikk defekt vern og kortslutning. Steg 4: Velg overlast/fordeling.

Teorikobling
Strømtang og belastningsmåling (maaling-feilsoking/stromtang-belastning)
THEORY_MAALING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M09","sort_in_lesson":2,"question_id":"M09","micro_lesson":{"correct_answer":"**Overlast nær In** — termisk utløsning over tid; vurder fordeling av last eller kursdimensjonering","why_correct":"28 A steady-state på B32 (In = 32 A) ved daglig utløsning kl. 11:30 tyder på termisk overlast nær vernets nominelle strøm over lang tid. Morgentimer med lavere last holder fordi kursen er under termisk grense da. Lunsjtidspunktet matcher økt belastning i næringskjøkken — komfyr, varmebenker, oppvask. Vernet gjør jobben ved termisk utløsning — det er sannsynligvis ikke defekt.","concept":"Automatisk vern har to utløsningsmekanismer: magnetisk (instantan ved høy kortslutningsstrøm) og termisk (vedvarende overlast over tid). Termisk utløsning skjer når Ib nærmer seg eller overstiger In over lengre perioder. Strømtang dokumenterer faktisk belastning — sammenlign med In før du bytter vern. Tidspunkt og mønster er viktige feilsøkingsledetråder.","practical":"Montøren dokumenterer 28 A kl. 11:00 med tang på L. Han kartlegger tilkoblet utstyr i næringskjøkken og vurderer fordeling av last eller oppgradering av kursdimensjonering. Bytte B32 uten belastningsanalyse løser ikke overlast — nytt vern vil også løse. Eventuelt flytte del last til annen kurs.","exam_trap":"«Defekt B32 — bytt vern» velges fordi daglig utløsning «føles» som dårlig vern. Målt 28 A på 32 A-vern ved kjent tidspunkt peker mot overlast, ikke defekt.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Defekt B32 — bytt vern","reason":"Defekt vern er mindre sannsynlig når målt strøm (28 A) forklarer termisk utløsning på B32. Vernet reagerer korrekt på overlast."},{"option_text":"Kortslutning — kall brannvesen","reason":"Kortslutning gir umiddelbar magnetisk utløsning — ikke daglig termisk mønster kl. 11:30. 28 A steady-state er ikke kortslutningsnivå."},{"option_text":"Jordfeil — mål megger først","reason":"Jordfeil gir typisk RCD-utløsning, ikke B32 termisk mønster. Megger er relevant ved RCD-tripping, ikke som første tolkning av termisk vernutløsning."}],"rule":"Termisk utløsning + målt I nær In → overlast. Dokumenter I med tang før vernbytte.","exam_strategy":{"look_for":"Scenario: vern løser daglig på fast tidspunkt, tang viser høy steady-state strøm nær In. Kandidaten skal velge overlast — ikke defekt vern eller kortslutning.","keywords":"«28 A på B32», «kl. 11:30», «steady-state», «termisk utløsning», «overlast nær In» er fasitmarkører.","traps":"«Defekt vern» og «kortslutning» er klassiske feil. Jordfeil/megger er feil feiltype for termisk mønster.","elimination":"Steg 1: Tidspunkt + gjentakelse → belastningsmønster. Steg 2: 28 A/32 A → nær overlast. Steg 3: Strikk defekt vern og kortslutning. Steg 4: Velg overlast/fordeling."},"theory":{"lesson_slug":"maaling-feilsoking/stromtang-belastning","lesson_title":"Strømtang og belastningsmåling","theory_ref":"THEORY_MAALING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/stromtang-belastning/M09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/stromtang-belastning/M09 (M09)';
  END IF;

  -- maaling-feilsoking/stromtang-belastning/M10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kortvarig høy strøm ved start (inrush)** vs. **langvarig Ib > In** — vurder karakteristikk/vern (henvisning vern-modul), ikke bare «for mye strøm»

Hvorfor riktig svar er riktig
Kompressor gir kortvarig inrush (oppstartstrøm) på ca. 90 A i under ett sekund, deretter normal drift på 12 A. Vern som løser kun ved oppstart tyder på at magnetisk utløsningskarakteristikk reagerer på inrush — ikke vedvarende overlast. Overlast gir langvarig Ib > In uten kortvarig spike. Mønsteret skiller seg: inrush = sekunder/brøkdeler, overlast = minutter/timer.

Hva konseptet betyr
Motor og kompressor har høy startstrøm pga. magnetiseringsbehov og mekanisk motstand. Vernets B/C/D-karakteristikk bestemmer tåleverdig inrush — dette hører hjemme i vern-modulen, men feilsøkeren må gjenkjenne mønsteret. Strømtang dokumenterer tidsprofil: kort spike vs. vedvarende høy strøm. Feildiagnose «overlast» ved inrush fører til feil tiltak.

Praktisk eksempel fra elektrikerfaget
Montøren dokumenterer strømprofil med tang: 90 A i <1 s, deretter 12 A. Han sammenligner med kompressorens merkeplate (startstrøm/In) og vurdér om vernkarakteristikk matcher lasten. Løsning kan være annen karakteristikk, soft-start, eller større vern etter produsent/analyse — ikke blindt «mer kapasitet» uten måling.

⚠️ Typisk eksamensfelle
«Overlast gir også kortvarig 90 A — identisk» forveksler inrush med termisk overlast. Overlast bygger seg opp over tid — den gir ikke typisk 90 A i under ett sekund ved hver oppstart.

Hvorfor de andre svarene er feil
• Overlast gir også kortvarig 90 A — identisk — Overlast og inrush er ikke identiske. Overlast er vedvarende høy strøm over tid — inrush er kortvarig oppstartsfenomen som normaliserer seg raskt.
• Kompressor trenger alltid større vern uten måling — Større vern uten måling og vurdering av karakteristikk er symptombehandling. Først dokumenter mønster, deretter vurder løsning med produsentdata.
• Tang kan ikke brukes på motor — Strømtang brukes utmerket på motor/kompressor for å dokumentere startstrøm. Påstanden om at tang «ikke kan brukes» er grunnleggende feil.

Huskeregel
Kortvarig høy I ved start = inrush. Vedvarende Ib > In = overlast. Dokumenter tidsprofil.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: vern løser kun ved oppstart, tang viser kort 90 A spike deretter 12 A. Kandidaten skal skille inrush fra overlast.
• Ord som avslører riktig svar: «under ett sekund», «90 A deretter 12 A», «inrush vs. overlast», «kortvarig vs. langvarig» er nøkkelord.
• Distraktorer som ofte lurer: «Identisk med overlast» er hovedfellen. «Alltid større vern» og «tang kan ikke brukes» er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Løser ved oppstart + kort spike → inrush. Steg 2: 12 A drift → normal last. Steg 3: Strikk «identisk overlast». Steg 4: Velg inrush vs. vedvarende overlast.

Teorikobling
Strømtang og belastningsmåling (maaling-feilsoking/stromtang-belastning)
THEORY_MAALING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M10","sort_in_lesson":3,"question_id":"M10","micro_lesson":{"correct_answer":"**Kortvarig høy strøm ved start (inrush)** vs. **langvarig Ib > In** — vurder karakteristikk/vern (henvisning vern-modul), ikke bare «for mye strøm»","why_correct":"Kompressor gir kortvarig inrush (oppstartstrøm) på ca. 90 A i under ett sekund, deretter normal drift på 12 A. Vern som løser kun ved oppstart tyder på at magnetisk utløsningskarakteristikk reagerer på inrush — ikke vedvarende overlast. Overlast gir langvarig Ib > In uten kortvarig spike. Mønsteret skiller seg: inrush = sekunder/brøkdeler, overlast = minutter/timer.","concept":"Motor og kompressor har høy startstrøm pga. magnetiseringsbehov og mekanisk motstand. Vernets B/C/D-karakteristikk bestemmer tåleverdig inrush — dette hører hjemme i vern-modulen, men feilsøkeren må gjenkjenne mønsteret. Strømtang dokumenterer tidsprofil: kort spike vs. vedvarende høy strøm. Feildiagnose «overlast» ved inrush fører til feil tiltak.","practical":"Montøren dokumenterer strømprofil med tang: 90 A i <1 s, deretter 12 A. Han sammenligner med kompressorens merkeplate (startstrøm/In) og vurdér om vernkarakteristikk matcher lasten. Løsning kan være annen karakteristikk, soft-start, eller større vern etter produsent/analyse — ikke blindt «mer kapasitet» uten måling.","exam_trap":"«Overlast gir også kortvarig 90 A — identisk» forveksler inrush med termisk overlast. Overlast bygger seg opp over tid — den gir ikke typisk 90 A i under ett sekund ved hver oppstart.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Overlast gir også kortvarig 90 A — identisk","reason":"Overlast og inrush er ikke identiske. Overlast er vedvarende høy strøm over tid — inrush er kortvarig oppstartsfenomen som normaliserer seg raskt."},{"option_text":"Kompressor trenger alltid større vern uten måling","reason":"Større vern uten måling og vurdering av karakteristikk er symptombehandling. Først dokumenter mønster, deretter vurder løsning med produsentdata."},{"option_text":"Tang kan ikke brukes på motor","reason":"Strømtang brukes utmerket på motor/kompressor for å dokumentere startstrøm. Påstanden om at tang «ikke kan brukes» er grunnleggende feil."}],"rule":"Kortvarig høy I ved start = inrush. Vedvarende Ib > In = overlast. Dokumenter tidsprofil.","exam_strategy":{"look_for":"Scenario: vern løser kun ved oppstart, tang viser kort 90 A spike deretter 12 A. Kandidaten skal skille inrush fra overlast.","keywords":"«under ett sekund», «90 A deretter 12 A», «inrush vs. overlast», «kortvarig vs. langvarig» er nøkkelord.","traps":"«Identisk med overlast» er hovedfellen. «Alltid større vern» og «tang kan ikke brukes» er distraktorer.","elimination":"Steg 1: Løser ved oppstart + kort spike → inrush. Steg 2: 12 A drift → normal last. Steg 3: Strikk «identisk overlast». Steg 4: Velg inrush vs. vedvarende overlast."},"theory":{"lesson_slug":"maaling-feilsoking/stromtang-belastning","lesson_title":"Strømtang og belastningsmåling","theory_ref":"THEORY_MAALING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/stromtang-belastning/M10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/stromtang-belastning/M10 (M10)';
  END IF;

  -- maaling-feilsoking/stromtang-belastning/M11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 13,5 A** — innen B16, men lite margin; lang drift nær In kan gi termisk utløsning

Hvorfor riktig svar er riktig
Total effekt 2300 W + 800 W = 3100 W. Ved 230 V gir P = U × I, altså I ≈ 3100/230 ≈ 13,5 A. B16 har In = 16 A, så beregnet strøm er innenfor vernet — men med lite margin ved samtidig drift. Langvarig bruk nær In kan gi termisk utløsning. Dette er et klassisk eksempel på hvorfor beregning og strømtang supplerer hverandre i feilsøking.

Hva konseptet betyr
Enkel effektberegning for resistiv last: I = P/U. For B16-kurs er 13,5 A «lovlig» men tett mot grensen — særlig med samtidighet og termisk akkumulering. Feilsøking krever sammenligning av beregnet Ib med In og eventuelt målt strøm. cos φ er nær 1 for ovn og vannkoker — tabelloppslag er unødvendig for grov vurdering her.

Praktisk eksempel fra elektrikerfaget
Montøren beregner 13,5 A og bekrefter med strømtang ved samtidig bruk. Eier bør informeres om lite margin — vurder fordeling av last (flytt vannkoker til annen kurs) eller oppgradering hvis termisk utløsning oppstår. Dokumenter beregning i feilsøkingsnotat.

⚠️ Typisk eksamensfelle
«3 A — ingen problem» kommer fra grov feilberegning (kanskje bare 800 W eller feil divisjon). «32 A kortslutning» overdriver kraftig. Eksamen tester enkel P/U-beregning.

Hvorfor de andre svarene er feil
• 3 A — ingen problem — 3 A er grovt feil — 3100 W/230 V er ca. 13,5 A, ikke 3 A. Kandidaten har enten regnet feil effekt eller brukt feil formel.
• 32 A — umiddelbar kortslutning — 32 A umiddelbar kortslutning er absurd for 3100 W last. Dette er normal forbrukslast, ikke kortslutningsnivå.
• Kan ikke beregnes uten cos φ-tabell fra NEK 400 — cos φ-tabell er unødvendig for ovn og vannkoker — disse har cos φ ≈ 1. Grunnleggende I = P/U er tilstrekkelig for approximativ vurdering.

Huskeregel
I ≈ P/U for resistiv last. Sammenlign Ib med In. 13,5 A på B16 = innenfor, lite margin.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Beregningscenario med to laster på samme kurs. Kandidaten skal regne I ≈ 13,5 A og vurdere margin mot B16.
• Ord som avslører riktig svar: «2300 W + 800 W», «≈ 13,5 A», «innen B16», «lite margin», «I = P/U» er fasitmarkører.
• Distraktorer som ofte lurer: Feil beregning (3 A) og absurd kortslutning (32 A) er distraktorer. cos φ-tabell høres faglig ut men er unødvendig.
• Slik eliminerer du feil svar: Steg 1: Regn 3100/230 ≈ 13,5 A. Steg 2: Sammenlign med B16 (16 A). Steg 3: Strikk 3 A og 32 A. Steg 4: Velg ≈13,5 A med lite margin.

Teorikobling
Strømtang og belastningsmåling (maaling-feilsoking/stromtang-belastning)
THEORY_MAALING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M11","sort_in_lesson":4,"question_id":"M11","micro_lesson":{"correct_answer":"**≈ 13,5 A** — innen B16, men lite margin; lang drift nær In kan gi termisk utløsning","why_correct":"Total effekt 2300 W + 800 W = 3100 W. Ved 230 V gir P = U × I, altså I ≈ 3100/230 ≈ 13,5 A. B16 har In = 16 A, så beregnet strøm er innenfor vernet — men med lite margin ved samtidig drift. Langvarig bruk nær In kan gi termisk utløsning. Dette er et klassisk eksempel på hvorfor beregning og strømtang supplerer hverandre i feilsøking.","concept":"Enkel effektberegning for resistiv last: I = P/U. For B16-kurs er 13,5 A «lovlig» men tett mot grensen — særlig med samtidighet og termisk akkumulering. Feilsøking krever sammenligning av beregnet Ib med In og eventuelt målt strøm. cos φ er nær 1 for ovn og vannkoker — tabelloppslag er unødvendig for grov vurdering her.","practical":"Montøren beregner 13,5 A og bekrefter med strømtang ved samtidig bruk. Eier bør informeres om lite margin — vurder fordeling av last (flytt vannkoker til annen kurs) eller oppgradering hvis termisk utløsning oppstår. Dokumenter beregning i feilsøkingsnotat.","exam_trap":"«3 A — ingen problem» kommer fra grov feilberegning (kanskje bare 800 W eller feil divisjon). «32 A kortslutning» overdriver kraftig. Eksamen tester enkel P/U-beregning.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"3 A — ingen problem","reason":"3 A er grovt feil — 3100 W/230 V er ca. 13,5 A, ikke 3 A. Kandidaten har enten regnet feil effekt eller brukt feil formel."},{"option_text":"32 A — umiddelbar kortslutning","reason":"32 A umiddelbar kortslutning er absurd for 3100 W last. Dette er normal forbrukslast, ikke kortslutningsnivå."},{"option_text":"Kan ikke beregnes uten cos φ-tabell fra NEK 400","reason":"cos φ-tabell er unødvendig for ovn og vannkoker — disse har cos φ ≈ 1. Grunnleggende I = P/U er tilstrekkelig for approximativ vurdering."}],"rule":"I ≈ P/U for resistiv last. Sammenlign Ib med In. 13,5 A på B16 = innenfor, lite margin.","exam_strategy":{"look_for":"Beregningscenario med to laster på samme kurs. Kandidaten skal regne I ≈ 13,5 A og vurdere margin mot B16.","keywords":"«2300 W + 800 W», «≈ 13,5 A», «innen B16», «lite margin», «I = P/U» er fasitmarkører.","traps":"Feil beregning (3 A) og absurd kortslutning (32 A) er distraktorer. cos φ-tabell høres faglig ut men er unødvendig.","elimination":"Steg 1: Regn 3100/230 ≈ 13,5 A. Steg 2: Sammenlign med B16 (16 A). Steg 3: Strikk 3 A og 32 A. Steg 4: Velg ≈13,5 A med lite margin."},"theory":{"lesson_slug":"maaling-feilsoking/stromtang-belastning","lesson_title":"Strømtang og belastningsmåling","theory_ref":"THEORY_MAALING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/stromtang-belastning/M11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/stromtang-belastning/M11 (M11)';
  END IF;

  -- maaling-feilsoking/stromtang-belastning/M12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kombiner U og I** — mål spenning **under samme last** som strømmen ble målt med

Hvorfor riktig svar er riktig
Multimeter viser 230 V L–N uten last — det avslører ikke spenningsfall under belastning. Strømtang viser 0,8 A med lys på, høyere enn forventet for «bare LED». For å bekrefte delvis kort eller løs klemme må spenning måles under samme last som strømmen ble målt med. Da avslører spenningsfall (U synker når I er høy) impedansfeil i kursen.

Hva konseptet betyr
Kombinert U- og I-måling gir fullt feilsøkingsbilde. Tomgangsspenning kan være normal selv med dårlig forbindelse — lasten trekker strøm og spenningen faller. Dette er grunnleggende feilsøkingsprinsipp: mål under samme driftsforhold. Delvis kort eller løs klemme gir unormalt høy strøm for liten last og synlig spenningsfall.

Praktisk eksempel fra elektrikerfaget
Montøren slår på belysningen, klemmer tang på L (0,8 A), og måler samtidig L–N med multimeter. Synker spenningen til f.eks. 200 V under 0,8 A, bekreftes impedansfeil. Han inspiserer klemmer og bokser. Bytte pærer uten måling ville ikke avdekket installasjonsfeil.

⚠️ Typisk eksamensfelle
«Bytt alle LED-pærer før måling» er symptombehandling uten diagnose. Eksamen tester kombinert U+I-metode — ikke utstyrbytte som første steg.

Hvorfor de andre svarene er feil
• Bytt alle LED-pærer før måling — Bytte pærer uten måling under last hopper over feilsøking. Problemet kan sitte i installasjonen — ikke i pærene.
• Mål isolasjon med multimeter Ω live — Ω-modus på live kurs er feil og farlig. Isolasjon og impedans under last krever spenning- og strømmåling — ikke motstandsmodul live.
• Regn Zs — jording-modulen — Zs-beregning er jording-modulens tema — ikke første steg for flimring med målt strøm og normal tomgangsspenning.

Huskeregel
Flimring + normal U uten last → mål U under samme last som I. Spenningsfall avslører impedansfeil.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: normal tomgangsspenning, unormal strøm med last, flimring. Kandidaten skal velge kombinert U+I under samme last.
• Ord som avslører riktig svar: «kombiner U og I», «under samme last», «spenningsfall», «impedansfeil» peker mot riktig svar.
• Distraktorer som ofte lurer: Pærebytte og Ω live er feil. Zs-beregning er feil modul.
• Slik eliminerer du feil svar: Steg 1: U OK uten last, I høy med last → mål U under last. Steg 2: Strikk pærebytte og Ω live. Steg 3: Strikk Zs. Steg 4: Velg kombinert U+I.

Teorikobling
Strømtang og belastningsmåling (maaling-feilsoking/stromtang-belastning)
THEORY_MAALING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M12","sort_in_lesson":5,"question_id":"M12","micro_lesson":{"correct_answer":"**Kombiner U og I** — mål spenning **under samme last** som strømmen ble målt med","why_correct":"Multimeter viser 230 V L–N uten last — det avslører ikke spenningsfall under belastning. Strømtang viser 0,8 A med lys på, høyere enn forventet for «bare LED». For å bekrefte delvis kort eller løs klemme må spenning måles under samme last som strømmen ble målt med. Da avslører spenningsfall (U synker når I er høy) impedansfeil i kursen.","concept":"Kombinert U- og I-måling gir fullt feilsøkingsbilde. Tomgangsspenning kan være normal selv med dårlig forbindelse — lasten trekker strøm og spenningen faller. Dette er grunnleggende feilsøkingsprinsipp: mål under samme driftsforhold. Delvis kort eller løs klemme gir unormalt høy strøm for liten last og synlig spenningsfall.","practical":"Montøren slår på belysningen, klemmer tang på L (0,8 A), og måler samtidig L–N med multimeter. Synker spenningen til f.eks. 200 V under 0,8 A, bekreftes impedansfeil. Han inspiserer klemmer og bokser. Bytte pærer uten måling ville ikke avdekket installasjonsfeil.","exam_trap":"«Bytt alle LED-pærer før måling» er symptombehandling uten diagnose. Eksamen tester kombinert U+I-metode — ikke utstyrbytte som første steg.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt alle LED-pærer før måling","reason":"Bytte pærer uten måling under last hopper over feilsøking. Problemet kan sitte i installasjonen — ikke i pærene."},{"option_text":"Mål isolasjon med multimeter Ω live","reason":"Ω-modus på live kurs er feil og farlig. Isolasjon og impedans under last krever spenning- og strømmåling — ikke motstandsmodul live."},{"option_text":"Regn Zs — jording-modulen","reason":"Zs-beregning er jording-modulens tema — ikke første steg for flimring med målt strøm og normal tomgangsspenning."}],"rule":"Flimring + normal U uten last → mål U under samme last som I. Spenningsfall avslører impedansfeil.","exam_strategy":{"look_for":"Scenario: normal tomgangsspenning, unormal strøm med last, flimring. Kandidaten skal velge kombinert U+I under samme last.","keywords":"«kombiner U og I», «under samme last», «spenningsfall», «impedansfeil» peker mot riktig svar.","traps":"Pærebytte og Ω live er feil. Zs-beregning er feil modul.","elimination":"Steg 1: U OK uten last, I høy med last → mål U under last. Steg 2: Strikk pærebytte og Ω live. Steg 3: Strikk Zs. Steg 4: Velg kombinert U+I."},"theory":{"lesson_slug":"maaling-feilsoking/stromtang-belastning","lesson_title":"Strømtang og belastningsmåling","theory_ref":"THEORY_MAALING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/stromtang-belastning/M12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/stromtang-belastning/M12 (M12)';
  END IF;

  -- maaling-feilsoking/stromtang-belastning/M13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Feil metode** — jordfeil diagnostiseres med **megger/isolasjon** og **PE-kontinuitet**, ikke tang på PE

Hvorfor riktig svar er riktig
Strømtang på PE-leder er feil metode for RCD-feildiagnose. PE skal normalt ikke bære driftstrøm — tang der gir lite meningsfull informasjon om jordfeil. RCD-utløsning diagnostiseres med isolasjonsmåling (megger L–PE, N–PE), PE-kontinuitet og eliminasjon av last — ikke strømmåling på beskyttelsesjord.

Hva konseptet betyr
Hvert instrument har definert bruksområde. Strømtang måler strøm i strømførende leder under drift (typisk L). Jordfeil lekkasje avsløres av isolasjonssvikt mellom fase/nøytral og jord — målt med megger på avspent kurs. PE-kontinuitet måles med lav Ω. Å blande disse metodene gir feil diagnose og kan være farlig.

Praktisk eksempel fra elektrikerfaget
Montøren ser at kollegaen har RCD 30 mA utløst. Riktig rutine: frakoble last, megge L–PE og N–PE på avspent kurs, mål PE-kontinuitet, eliminer utstyr én og én. Tang på PE gir ingen valid jordfeilstrøm — PE er referanse, ikke feilbane for normal drift.

⚠️ Typisk eksamensfelle
«God idé — PE bærer feilstrøm» forveksler feilstrøm ved jordfeil (som går L→kapsling→PE) med planlagt driftstrøm i PE. PE skal ikke bære strøm i normal drift.

Hvorfor de andre svarene er feil
• God idé — PE bærer feilstrøm — PE bærer ikke feilstrøm som rutinemåling — ved jordfeil er det feilbanen, men tang på PE er ikke standard diagnosemetode. Isolasjon og eliminasjon er riktig.
• Tang på L+N+PE gir sum av feilstrøm — Tang på L+N+PE gir ikke «sum av feilstrøm» — det kansellerer og gir meningsløse resultater. Feil kobling uansett.
• RCD-tripping krever Zs-måling først — RCD-tripping krever ikke Zs-måling som første steg — isolasjon og PE-kontinuitet er mer direkte. Zs er jording-modulens dimensjonering.

Huskeregel
RCD-feil → megger/isolasjon + PE-kontinuitet + eliminasjon. Ikke tang på PE.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der kollega bruker strømtang på PE for RCD-diagnose. Kandidaten skal avvise metoden og peke mot isolasjon/kontinuitet.
• Ord som avslører riktig svar: «feil metode», «megger/isolasjon», «PE-kontinuitet», «ikke tang på PE» er fasitmarkører.
• Distraktorer som ofte lurer: «PE bærer feilstrøm» og «L+N+PE sum» appellerer til feil forståelse av PE-funksjon.
• Slik eliminerer du feil svar: Steg 1: RCD trippet → isolasjon + eliminasjon. Steg 2: Tang på PE → feil. Steg 3: Strikk «PE bærer feilstrøm». Steg 4: Velg megger/isolasjon.

Teorikobling
Strømtang og belastningsmåling (maaling-feilsoking/stromtang-belastning)
THEORY_MAALING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M13","sort_in_lesson":6,"question_id":"M13","micro_lesson":{"correct_answer":"**Feil metode** — jordfeil diagnostiseres med **megger/isolasjon** og **PE-kontinuitet**, ikke tang på PE","why_correct":"Strømtang på PE-leder er feil metode for RCD-feildiagnose. PE skal normalt ikke bære driftstrøm — tang der gir lite meningsfull informasjon om jordfeil. RCD-utløsning diagnostiseres med isolasjonsmåling (megger L–PE, N–PE), PE-kontinuitet og eliminasjon av last — ikke strømmåling på beskyttelsesjord.","concept":"Hvert instrument har definert bruksområde. Strømtang måler strøm i strømførende leder under drift (typisk L). Jordfeil lekkasje avsløres av isolasjonssvikt mellom fase/nøytral og jord — målt med megger på avspent kurs. PE-kontinuitet måles med lav Ω. Å blande disse metodene gir feil diagnose og kan være farlig.","practical":"Montøren ser at kollegaen har RCD 30 mA utløst. Riktig rutine: frakoble last, megge L–PE og N–PE på avspent kurs, mål PE-kontinuitet, eliminer utstyr én og én. Tang på PE gir ingen valid jordfeilstrøm — PE er referanse, ikke feilbane for normal drift.","exam_trap":"«God idé — PE bærer feilstrøm» forveksler feilstrøm ved jordfeil (som går L→kapsling→PE) med planlagt driftstrøm i PE. PE skal ikke bære strøm i normal drift.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"God idé — PE bærer feilstrøm","reason":"PE bærer ikke feilstrøm som rutinemåling — ved jordfeil er det feilbanen, men tang på PE er ikke standard diagnosemetode. Isolasjon og eliminasjon er riktig."},{"option_text":"Tang på L+N+PE gir sum av feilstrøm","reason":"Tang på L+N+PE gir ikke «sum av feilstrøm» — det kansellerer og gir meningsløse resultater. Feil kobling uansett."},{"option_text":"RCD-tripping krever Zs-måling først","reason":"RCD-tripping krever ikke Zs-måling som første steg — isolasjon og PE-kontinuitet er mer direkte. Zs er jording-modulens dimensjonering."}],"rule":"RCD-feil → megger/isolasjon + PE-kontinuitet + eliminasjon. Ikke tang på PE.","exam_strategy":{"look_for":"Scenario der kollega bruker strømtang på PE for RCD-diagnose. Kandidaten skal avvise metoden og peke mot isolasjon/kontinuitet.","keywords":"«feil metode», «megger/isolasjon», «PE-kontinuitet», «ikke tang på PE» er fasitmarkører.","traps":"«PE bærer feilstrøm» og «L+N+PE sum» appellerer til feil forståelse av PE-funksjon.","elimination":"Steg 1: RCD trippet → isolasjon + eliminasjon. Steg 2: Tang på PE → feil. Steg 3: Strikk «PE bærer feilstrøm». Steg 4: Velg megger/isolasjon."},"theory":{"lesson_slug":"maaling-feilsoking/stromtang-belastning","lesson_title":"Strømtang og belastningsmåling","theory_ref":"THEORY_MAALING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/stromtang-belastning/M13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/stromtang-belastning/M13 (M13)';
  END IF;

  -- maaling-feilsoking/stromtang-belastning/M14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Strømtang på L** — måler **≈28 A** uten seriebrudd; grunnlag for overlast-vurdering

Hvorfor riktig svar er riktig
Kunden krever at kursen forblir i drift — montøren må dokumentere steady-state strøm uten å bryte kretsen. Strømtang på L gir ca. 28 A uten seriebrudd, som kan sammenlignes med In = 32 A for overlast-hypotese. Dette kobler direkte til M09 (lunsj-tripping) og M31 (tripping etter tid): målt I nær In over tid gir termisk utløsning. Serie multimeter stopper produksjon; megger og Ω-modus måler ikke driftsstrøm.

Hva konseptet betyr
Instrumentvalg i feilsøking avhenger av symptom, kontekst og om kretsen må være intakt. Overlast feilsøkes med dokumentert målt I — ikke generelt «tang vs multimeter». Tavle-kontekst med produksjon pågår gjør non-invasiv tang til riktig valg. Jordfeil og spenning er andre feiltyper med andre instrumenter.

Praktisk eksempel fra elektrikerfaget
Kl. 11:10 klemmer montøren tangen rundt L i tavle på B32-kursen. Avlesning 28 A steady-state noteres i driftslogg sammen med klokkeslett og tilkoblet utstyr. Han sammenligner med In = 32 A og vurderer fordeling av last — uten å stenge kjøkkenet. Serie multimeter ville krevd brudd og stoppet produksjon unødvendig.

⚠️ Typisk eksamensfelle
«Multimeter i serie» velges fordi kandidater kjenner strømmåling med multimeter — men det krever kretsbrudd og stopper produksjon, i strid med scenarioets krav.

Hvorfor de andre svarene er feil
• Multimeter 10 A-stikk **i serie** — krever brudd i kretsen og stopper produksjon — Serie multimeter krever brudd i kretsen og stopper produksjon — motsatt av kundens krav og feil metode for steady-state dokumentasjon i drift.
• Megger **L–PE** på live kurs — jordfeildiagnose, ikke belastning — Megger L–PE på live kurs er jordfeildiagnose — ikke belastningsmåling. Feil feiltype og feil instrument for overlast-hypotese.
• Ω-modus **L–N live** — gir spenning, ikke driftsstrøm — Ω-modus L–N live gir ikke driftsstrøm — det er feil modus for å dokumentere I. Spenning og motstand erstatter ikke strømtang for belastning.

Huskeregel
Overlast i drift → strømtang på L uten seriebrudd. Dokumenter målt I mot In.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: B32 lunsj-tripping + kurs må forbli aktiv + dokumentere I. Kandidaten skal velge strømtang non-invasiv.
• Ord som avslører riktig svar: «steady-state I», «uten seriebrudd», «≈28 A», «In = 32 A», «produksjon pågår», «overlast-hypotese» er fasitmarkører.
• Distraktorer som ofte lurer: Multimeter serie høres riktig ut for strøm, men stopper produksjon. Megger og Ω-modus er feil feiltype.
• Slik eliminerer du feil svar: Steg 1: Dokumentere I i drift → tang. Steg 2: Produksjon pågår → ikke seriebrudd. Steg 3: Strikk megger og Ω. Steg 4: Velg strømtang på L.

Teorikobling
Strømtang og belastningsmåling (maaling-feilsoking/stromtang-belastning)
THEORY_MAALING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/stromtang-belastning/M14","sort_in_lesson":7,"question_id":"M14","micro_lesson":{"correct_answer":"**Strømtang på L** — måler **≈28 A** uten seriebrudd; grunnlag for overlast-vurdering","why_correct":"Kunden krever at kursen forblir i drift — montøren må dokumentere steady-state strøm uten å bryte kretsen. Strømtang på L gir ca. 28 A uten seriebrudd, som kan sammenlignes med In = 32 A for overlast-hypotese. Dette kobler direkte til M09 (lunsj-tripping) og M31 (tripping etter tid): målt I nær In over tid gir termisk utløsning. Serie multimeter stopper produksjon; megger og Ω-modus måler ikke driftsstrøm.","concept":"Instrumentvalg i feilsøking avhenger av symptom, kontekst og om kretsen må være intakt. Overlast feilsøkes med dokumentert målt I — ikke generelt «tang vs multimeter». Tavle-kontekst med produksjon pågår gjør non-invasiv tang til riktig valg. Jordfeil og spenning er andre feiltyper med andre instrumenter.","practical":"Kl. 11:10 klemmer montøren tangen rundt L i tavle på B32-kursen. Avlesning 28 A steady-state noteres i driftslogg sammen med klokkeslett og tilkoblet utstyr. Han sammenligner med In = 32 A og vurderer fordeling av last — uten å stenge kjøkkenet. Serie multimeter ville krevd brudd og stoppet produksjon unødvendig.","exam_trap":"«Multimeter i serie» velges fordi kandidater kjenner strømmåling med multimeter — men det krever kretsbrudd og stopper produksjon, i strid med scenarioets krav.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Multimeter 10 A-stikk **i serie** — krever brudd i kretsen og stopper produksjon","reason":"Serie multimeter krever brudd i kretsen og stopper produksjon — motsatt av kundens krav og feil metode for steady-state dokumentasjon i drift."},{"option_text":"Megger **L–PE** på live kurs — jordfeildiagnose, ikke belastning","reason":"Megger L–PE på live kurs er jordfeildiagnose — ikke belastningsmåling. Feil feiltype og feil instrument for overlast-hypotese."},{"option_text":"Ω-modus **L–N live** — gir spenning, ikke driftsstrøm","reason":"Ω-modus L–N live gir ikke driftsstrøm — det er feil modus for å dokumentere I. Spenning og motstand erstatter ikke strømtang for belastning."}],"rule":"Overlast i drift → strømtang på L uten seriebrudd. Dokumenter målt I mot In.","exam_strategy":{"look_for":"B32 lunsj-tripping + kurs må forbli aktiv + dokumentere I. Kandidaten skal velge strømtang non-invasiv.","keywords":"«steady-state I», «uten seriebrudd», «≈28 A», «In = 32 A», «produksjon pågår», «overlast-hypotese» er fasitmarkører.","traps":"Multimeter serie høres riktig ut for strøm, men stopper produksjon. Megger og Ω-modus er feil feiltype.","elimination":"Steg 1: Dokumentere I i drift → tang. Steg 2: Produksjon pågår → ikke seriebrudd. Steg 3: Strikk megger og Ω. Steg 4: Velg strømtang på L."},"theory":{"lesson_slug":"maaling-feilsoking/stromtang-belastning","lesson_title":"Strømtang og belastningsmåling","theory_ref":"THEORY_MAALING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/stromtang-belastning/M14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/stromtang-belastning/M14 (M14)';
  END IF;

  -- maaling-feilsoking/kontinuitet-pe/M15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Brudd/løs PE** — skal være **<< 1 Ω**; reparer før bruk

Hvorfor riktig svar er riktig
PE-kontinuitet stikk til tavle skal være svært lav motstand — typisk << 1 Ω, ofte under 0,5 Ω avhengig av lengde og tverrsnitt. 8 Ω indikerer brudd, løs klemme eller korrosjon i PE-banen. Svak støt på vaskemaskin uten RCD-utløsning er mulig ved høy PE-impedans — feilstrøm finner dårlig vei. Reparer PE før bruk.

Hva konseptet betyr
PE-kontinuitet verifiserer uavbrutt beskyttelsesleder fra utstyrspunkt tilbake til PE-skinne. Lav R er krav — ikke «høy MΩ» som isolasjon. RCD utløser ved differanse L/N — den erstatter ikke PE. Dårlig PE gir dårlig feilbeskyttelse og potensial for berøringsspenning på kapsling uten rask utløsning.

Praktisk eksempel fra elektrikerfaget
Montøren måler 8 Ω på avspent kurs og finner løs PE-klemme i stikk. Han utbedrer, måler på nytt (f.eks. 0,2 Ω), dokumenterer i protokoll. Vaskemaskin skal ikke brukes før PE er OK. Isolasjon er separat måling — PE-kontinuitet må være lav først.

⚠️ Typisk eksamensfelle
«8 Ω er OK — RCD ville løst ved feil» undervurderer PE-krav. RCD og PE utfyller hverandre — dårlig PE gir dårlig beskyttelse uansett RCD.

Hvorfor de andre svarene er feil
• 8 Ω er OK — RCD ville løst ved feil — 8 Ω er langt fra OK for PE-kontinuitet. Krav er << 1 Ω — ikke «RCD tar resten». Svak støt uten tripping bekrefter problemet.
• Mål **isolasjon** — PE er irrelevant — PE er irrelevant** — Isolasjon er relevant som tillegg, men 8 Ω PE-kontinuitet er allerede kritisk funn — PE er ikke «irrelevant» her.
• Bytt RCD til 10 mA — Bytte RCD til 10 mA løser ikke brudd i PE — det er feil tiltak som maskerer grunnleggende sikkerhetsfeil.

Huskeregel
PE-kontinuitet << 1 Ω. 8 Ω = brudd/løs PE → reparer før bruk.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: svak støt, RCD ikke utløst, PE-kontinuitet 8 Ω. Kandidaten skal konkludere brudd/løs PE.
• Ord som avslører riktig svar: «8 Ω», «<< 1 Ω», «brudd/løs PE», «svak støt», «reparer før bruk» peker mot riktig svar.
• Distraktorer som ofte lurer: «8 Ω OK» og «bytt RCD» er klassiske feil. «PE irrelevant» ignorerer måleresultat.
• Slik eliminerer du feil svar: Steg 1: PE 8 Ω → alvorlig avvik. Steg 2: Strikk «OK» og RCD-byttet. Steg 3: Strikk «PE irrelevant». Steg 4: Velg brudd/løs PE.

Teorikobling
Kontinuitetsmåling og PE-kontroll (maaling-feilsoking/kontinuitet-pe)
THEORY_MAALING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M15","sort_in_lesson":1,"question_id":"M15","micro_lesson":{"correct_answer":"**Brudd/løs PE** — skal være **<< 1 Ω**; reparer før bruk","why_correct":"PE-kontinuitet stikk til tavle skal være svært lav motstand — typisk << 1 Ω, ofte under 0,5 Ω avhengig av lengde og tverrsnitt. 8 Ω indikerer brudd, løs klemme eller korrosjon i PE-banen. Svak støt på vaskemaskin uten RCD-utløsning er mulig ved høy PE-impedans — feilstrøm finner dårlig vei. Reparer PE før bruk.","concept":"PE-kontinuitet verifiserer uavbrutt beskyttelsesleder fra utstyrspunkt tilbake til PE-skinne. Lav R er krav — ikke «høy MΩ» som isolasjon. RCD utløser ved differanse L/N — den erstatter ikke PE. Dårlig PE gir dårlig feilbeskyttelse og potensial for berøringsspenning på kapsling uten rask utløsning.","practical":"Montøren måler 8 Ω på avspent kurs og finner løs PE-klemme i stikk. Han utbedrer, måler på nytt (f.eks. 0,2 Ω), dokumenterer i protokoll. Vaskemaskin skal ikke brukes før PE er OK. Isolasjon er separat måling — PE-kontinuitet må være lav først.","exam_trap":"«8 Ω er OK — RCD ville løst ved feil» undervurderer PE-krav. RCD og PE utfyller hverandre — dårlig PE gir dårlig beskyttelse uansett RCD.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"8 Ω er OK — RCD ville løst ved feil","reason":"8 Ω er langt fra OK for PE-kontinuitet. Krav er << 1 Ω — ikke «RCD tar resten». Svak støt uten tripping bekrefter problemet."},{"option_text":"Mål **isolasjon** — PE er irrelevant","reason":"PE er irrelevant** — Isolasjon er relevant som tillegg, men 8 Ω PE-kontinuitet er allerede kritisk funn — PE er ikke «irrelevant» her."},{"option_text":"Bytt RCD til 10 mA","reason":"Bytte RCD til 10 mA løser ikke brudd i PE — det er feil tiltak som maskerer grunnleggende sikkerhetsfeil."}],"rule":"PE-kontinuitet << 1 Ω. 8 Ω = brudd/løs PE → reparer før bruk.","exam_strategy":{"look_for":"Scenario: svak støt, RCD ikke utløst, PE-kontinuitet 8 Ω. Kandidaten skal konkludere brudd/løs PE.","keywords":"«8 Ω», «<< 1 Ω», «brudd/løs PE», «svak støt», «reparer før bruk» peker mot riktig svar.","traps":"«8 Ω OK» og «bytt RCD» er klassiske feil. «PE irrelevant» ignorerer måleresultat.","elimination":"Steg 1: PE 8 Ω → alvorlig avvik. Steg 2: Strikk «OK» og RCD-byttet. Steg 3: Strikk «PE irrelevant». Steg 4: Velg brudd/løs PE."},"theory":{"lesson_slug":"maaling-feilsoking/kontinuitet-pe","lesson_title":"Kontinuitetsmåling og PE-kontroll","theory_ref":"THEORY_MAALING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/kontinuitet-pe/M15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/kontinuitet-pe/M15 (M15)';
  END IF;

  -- maaling-feilsoking/kontinuitet-pe/M16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kontinuitet = lav Ω (≈ 0)** · **Isolasjon = høy MΩ** — han har målt feil størrelse for «PE OK»

Hvorfor riktig svar er riktig
Lærlingen har målt isolasjon (høy MΩ mellom L og PE) og kalt det «PE-kontinuitet». Kontinuitet krever lav Ω mellom PE-punkter — typisk pip eller tall under 1 Ω. Isolasjon og kontinuitet har motsatte forventninger: høy MΩ = god isolasjon, lav Ω = uavbrutt leder. Han har målt feil størrelse for det han skulle verifisere.

Hva konseptet betyr
To grunnleggende måletyper: kontinuitet (leder hel? → lav R) og isolasjon (lekkasje? → høy R). Megger L–PE gir isolasjon — ikke bevis for uavbrutt PE-leder. PE kan være brutt og L–PE kan fortsatt vise høy MΩ hvis fase ikke når bruddet. Kontinuitet måles mellom PE-punkter med lavspennings ohmmeter/pip.

Praktisk eksempel fra elektrikerfaget
Ved sluttkontroll skal montøren måle PE-kontinuitet stikk–tavle med ohmmeter (f.eks. 0,15 Ω) og isolasjon L–PE med megger (f.eks. >1 MΩ) — to separate målinger, to separate kriterier. Lærlingen må lære forskjellen før protokoll signeres.

⚠️ Typisk eksamensfelle
«PE skal ha høy MΩ — han har rett» forveksler isolasjon med kontinuitet. Høy MΩ på L–PE er god isolasjon — ikke PE-kontinuitet.

Hvorfor de andre svarene er feil
• 50 MΩ er for lavt — bytt kabel — 50 MΩ isolasjon sier ingenting om at PE-leder er uavbrutt. 50 MΩ er god isolasjon — feil måletype for «PE OK» som kontinuitet.
• PE skal ha **høy MΩ** — han har rett — han har rett** — PE skal ha lav Ω for kontinuitet — ikke høy MΩ. Påstanden om at høy MΩ bekrefter «utmerket jord» som kontinuitet er grunnleggende feil.
• PE måles med tang i drift — Tang i drift måler strøm — ikke PE-kontinuitet. Kontinuitet krever ohmmeter på avspent krets mellom PE-punkter.

Huskeregel
Kontinuitet = lav Ω (PE–PE). Isolasjon = høy MΩ (L–PE). Ikke bytt om.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der noen kaller megger L–PE «PE-kontinuitet» med høy MΩ. Kandidaten skal identifisere måletype-forveksling.
• Ord som avslører riktig svar: «kontinuitet = lav Ω», «isolasjon = høy MΩ», «målt feil størrelse», «50 MΩ ≠ kontinuitet» er fasitmarkører.
• Distraktorer som ofte lurer: «Høy MΩ = utmerket jord» er hovedfellen. «For lavt 50 MΩ» og «tang i drift» er distraktorer.
• Slik eliminerer du feil svar: Steg 1: 50 MΩ = isolasjon, ikke kontinuitet. Steg 2: Strikk «PE skal ha høy MΩ». Steg 3: Strikk «for lavt» og tang. Steg 4: Velg måletype-forveksling.

Teorikobling
Kontinuitetsmåling og PE-kontroll (maaling-feilsoking/kontinuitet-pe)
THEORY_MAALING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M16","sort_in_lesson":2,"question_id":"M16","micro_lesson":{"correct_answer":"**Kontinuitet = lav Ω (≈ 0)** · **Isolasjon = høy MΩ** — han har målt feil størrelse for «PE OK»","why_correct":"Lærlingen har målt isolasjon (høy MΩ mellom L og PE) og kalt det «PE-kontinuitet». Kontinuitet krever lav Ω mellom PE-punkter — typisk pip eller tall under 1 Ω. Isolasjon og kontinuitet har motsatte forventninger: høy MΩ = god isolasjon, lav Ω = uavbrutt leder. Han har målt feil størrelse for det han skulle verifisere.","concept":"To grunnleggende måletyper: kontinuitet (leder hel? → lav R) og isolasjon (lekkasje? → høy R). Megger L–PE gir isolasjon — ikke bevis for uavbrutt PE-leder. PE kan være brutt og L–PE kan fortsatt vise høy MΩ hvis fase ikke når bruddet. Kontinuitet måles mellom PE-punkter med lavspennings ohmmeter/pip.","practical":"Ved sluttkontroll skal montøren måle PE-kontinuitet stikk–tavle med ohmmeter (f.eks. 0,15 Ω) og isolasjon L–PE med megger (f.eks. >1 MΩ) — to separate målinger, to separate kriterier. Lærlingen må lære forskjellen før protokoll signeres.","exam_trap":"«PE skal ha høy MΩ — han har rett» forveksler isolasjon med kontinuitet. Høy MΩ på L–PE er god isolasjon — ikke PE-kontinuitet.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"50 MΩ er for lavt — bytt kabel","reason":"50 MΩ isolasjon sier ingenting om at PE-leder er uavbrutt. 50 MΩ er god isolasjon — feil måletype for «PE OK» som kontinuitet."},{"option_text":"PE skal ha **høy MΩ** — han har rett","reason":"han har rett** — PE skal ha lav Ω for kontinuitet — ikke høy MΩ. Påstanden om at høy MΩ bekrefter «utmerket jord» som kontinuitet er grunnleggende feil."},{"option_text":"PE måles med tang i drift","reason":"Tang i drift måler strøm — ikke PE-kontinuitet. Kontinuitet krever ohmmeter på avspent krets mellom PE-punkter."}],"rule":"Kontinuitet = lav Ω (PE–PE). Isolasjon = høy MΩ (L–PE). Ikke bytt om.","exam_strategy":{"look_for":"Scenario der noen kaller megger L–PE «PE-kontinuitet» med høy MΩ. Kandidaten skal identifisere måletype-forveksling.","keywords":"«kontinuitet = lav Ω», «isolasjon = høy MΩ», «målt feil størrelse», «50 MΩ ≠ kontinuitet» er fasitmarkører.","traps":"«Høy MΩ = utmerket jord» er hovedfellen. «For lavt 50 MΩ» og «tang i drift» er distraktorer.","elimination":"Steg 1: 50 MΩ = isolasjon, ikke kontinuitet. Steg 2: Strikk «PE skal ha høy MΩ». Steg 3: Strikk «for lavt» og tang. Steg 4: Velg måletype-forveksling."},"theory":{"lesson_slug":"maaling-feilsoking/kontinuitet-pe","lesson_title":"Kontinuitetsmåling og PE-kontroll","theory_ref":"THEORY_MAALING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/kontinuitet-pe/M16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/kontinuitet-pe/M16 (M16)';
  END IF;

  -- maaling-feilsoking/kontinuitet-pe/M17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kontinuitet (lav Ω)** mellom utjevningspunkt og **PE/ hovedjord** — avspent kurs

Hvorfor riktig svar er riktig
Utjevningsforbindelser i våtrom kobler ledende deler (rør, kummer, armatur) til jordnett for lik potensial. Dette verifiseres med kontinuitetsmåling — lav Ω mellom utjevningspunkt og PE/hovedjord — på avspent kurs. Spenning L–N sier ingenting om utjevning. Zs er feilsløkke for utkobling — annet mål.

Hva konseptet betyr
Utjevning er supplementær beskyttelse i våtrom — alle ledende deler skal ha definert forbindelse til PE. Målemetode: ohmmeter mellom utjevningsklemme og PE-skinne/hovedjord. Krav er lav impedans. Jording-modulen dekker Zs-teori — denne modulen eier målemetoden i praksis.

Praktisk eksempel fra elektrikerfaget
Inspektør på nytt våtrom ber om dokumentasjon. Montøren måler f.eks. 0,08 Ω mellom rørutjevningspunkt og PE-skinne med ohmmeter, noterer i verifikasjonsrapport. Ikke megger live, ikke spenning L–N som «bevis».

⚠️ Typisk eksamensfelle
«Zs ved stikk — full jording-modul» velges fordi «jord» trigger Zs-refleks. Utjevning verifiseres med kontinuitet — Zs er dimensjonering av feilsløkke, ikke utjevningsdokumentasjon.

Hvorfor de andre svarene er feil
• **Spenning L–N** ved stikk — Spenning L–N ved stikk bekrefter forsyning — ikke at rør/kummer er koblet til jordnett via utjevningsforbindelse.
• Zs ved stikk — full jording-modul — Zs måler total feilsløkkeimpedans for utkobling — ikke punkt-til-punkt utjevning. Feil modul og feil måleformål.
• Megger 500 V på live armatur — Megger 500 V på live armatur er farlig og feil. Utjevning måles med kontinuitet på avspent kurs.

Huskeregel
Utjevning våtrom → kontinuitet lav Ω til PE/hovedjord. Avspent. Ikke Zs, ikke spenning.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om dokumentere utjevningsforbindelser i våtrom. Kandidaten skal velge kontinuitet lav Ω til PE.
• Ord som avslører riktig svar: «utjevningsforbindelser», «kontinuitet lav Ω», «PE/hovedjord», «avspent kurs» er fasitmarkører.
• Distraktorer som ofte lurer: Zs og spenning L–N er klassiske feil. Megger live er farlig distraktor.
• Slik eliminerer du feil svar: Steg 1: Utjevning = lik potensial via PE → kontinuitet. Steg 2: Strikk Zs og spenning. Steg 3: Strikk megger live. Steg 4: Velg kontinuitet lav Ω.

Teorikobling
Kontinuitetsmåling og PE-kontroll (maaling-feilsoking/kontinuitet-pe)
THEORY_MAALING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M17","sort_in_lesson":3,"question_id":"M17","micro_lesson":{"correct_answer":"**Kontinuitet (lav Ω)** mellom utjevningspunkt og **PE/ hovedjord** — avspent kurs","why_correct":"Utjevningsforbindelser i våtrom kobler ledende deler (rør, kummer, armatur) til jordnett for lik potensial. Dette verifiseres med kontinuitetsmåling — lav Ω mellom utjevningspunkt og PE/hovedjord — på avspent kurs. Spenning L–N sier ingenting om utjevning. Zs er feilsløkke for utkobling — annet mål.","concept":"Utjevning er supplementær beskyttelse i våtrom — alle ledende deler skal ha definert forbindelse til PE. Målemetode: ohmmeter mellom utjevningsklemme og PE-skinne/hovedjord. Krav er lav impedans. Jording-modulen dekker Zs-teori — denne modulen eier målemetoden i praksis.","practical":"Inspektør på nytt våtrom ber om dokumentasjon. Montøren måler f.eks. 0,08 Ω mellom rørutjevningspunkt og PE-skinne med ohmmeter, noterer i verifikasjonsrapport. Ikke megger live, ikke spenning L–N som «bevis».","exam_trap":"«Zs ved stikk — full jording-modul» velges fordi «jord» trigger Zs-refleks. Utjevning verifiseres med kontinuitet — Zs er dimensjonering av feilsløkke, ikke utjevningsdokumentasjon.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"**Spenning L–N** ved stikk","reason":"Spenning L–N ved stikk bekrefter forsyning — ikke at rør/kummer er koblet til jordnett via utjevningsforbindelse."},{"option_text":"Zs ved stikk — full jording-modul","reason":"Zs måler total feilsløkkeimpedans for utkobling — ikke punkt-til-punkt utjevning. Feil modul og feil måleformål."},{"option_text":"Megger 500 V på live armatur","reason":"Megger 500 V på live armatur er farlig og feil. Utjevning måles med kontinuitet på avspent kurs."}],"rule":"Utjevning våtrom → kontinuitet lav Ω til PE/hovedjord. Avspent. Ikke Zs, ikke spenning.","exam_strategy":{"look_for":"Spørsmål om dokumentere utjevningsforbindelser i våtrom. Kandidaten skal velge kontinuitet lav Ω til PE.","keywords":"«utjevningsforbindelser», «kontinuitet lav Ω», «PE/hovedjord», «avspent kurs» er fasitmarkører.","traps":"Zs og spenning L–N er klassiske feil. Megger live er farlig distraktor.","elimination":"Steg 1: Utjevning = lik potensial via PE → kontinuitet. Steg 2: Strikk Zs og spenning. Steg 3: Strikk megger live. Steg 4: Velg kontinuitet lav Ω."},"theory":{"lesson_slug":"maaling-feilsoking/kontinuitet-pe","lesson_title":"Kontinuitetsmåling og PE-kontroll","theory_ref":"THEORY_MAALING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/kontinuitet-pe/M17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/kontinuitet-pe/M17 (M17)';
  END IF;

  -- maaling-feilsoking/kontinuitet-pe/M18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Målt Ω-verdi** (f.eks. 0,15 Ω) — pip er rask sjekk, ikke verifikasjonsdokumentasjon alene

Hvorfor riktig svar er riktig
Pip på multimeter i kontinuitetsmodus er rask felt-sjekk — nyttig for montør, men utilstrekkelig for verifikasjonsdokumentasjon etter FEL § 12. Protokoll krever dokumenterte tall, f.eks. 0,15 Ω mellom PE stikk og PE tavle. Pip alene gir ingen sporbarhet, ingen sammenligning med krav, og ingen revisjon.

Hva konseptet betyr
FEL og NEK 400-6 krever dokumenterte måleresultater ved verifikasjon. Kontinuitetsmodus med pip er binær (under/ over terskel) — ikke erstatning for numerisk Ω-verdi. Profesjonell praksis: mål, noter tall, sammenlign med krav/retningslinjer. Pip kan brukes som forhåndssjekk før formell måling.

Praktisk eksempel fra elektrikerfaget
Montøren hører pip, men tar deretter ohmmeter-måling og skriver «0,15 Ω» i protokoll. Inspektør godkjenner tall — ikke «pip = OK». Ved avvik (f.eks. 2 Ω) dokumenteres avvik og utbedring før signering.

⚠️ Typisk eksamensfelle
«Pip = OK — ingen tall nødvendig» appellerer til hurtig feltpraksis. Eksamen tester FEL-dokumentasjonskrav — pip er supplement, ikke protokoll.

Hvorfor de andre svarene er feil
• «Pip = OK» — ingen tall nødvendig — Pip alene oppfyller ikke verifikasjonsdokumentasjon. FEL § 12 krever måleresultater — ikke bare lydsignal.
• «PE finnes» — uten verdi — «PE finnes» uten verdi gir ingen sporbarhet eller sammenligning med krav. Verifikasjon krever tall.
• Spenning L–PE = 230 V — Spenning L–PE = 230 V bekrefter fase-til-jord spenning i TN — ikke PE-kontinuitet eller dokumentasjon av lav Ω.

Huskeregel
Verifikasjon: dokumenter målt Ω-verdi. Pip = rask sjekk, ikke protokoll alene.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montør vil dokumentere «pip = OK» uten tall. Kandidaten skal velge numerisk Ω-dokumentasjon.
• Ord som avslører riktig svar: «målt Ω-verdi», «pip er rask sjekk», «FEL § 12», «dokumenterte måleresultater» er fasitmarkører.
• Distraktorer som ofte lurer: «Pip = OK alene» er hovedfellen. «PE finnes uten verdi» og spenning L–PE er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Protokoll krever tall → Ω-verdi. Steg 2: Strikk pip alene og «PE finnes». Steg 3: Strikk spenning. Steg 4: Velg målt Ω dokumentert.

Teorikobling
Kontinuitetsmåling og PE-kontroll (maaling-feilsoking/kontinuitet-pe)
THEORY_MAALING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M18","sort_in_lesson":4,"question_id":"M18","micro_lesson":{"correct_answer":"**Målt Ω-verdi** (f.eks. 0,15 Ω) — pip er rask sjekk, ikke verifikasjonsdokumentasjon alene","why_correct":"Pip på multimeter i kontinuitetsmodus er rask felt-sjekk — nyttig for montør, men utilstrekkelig for verifikasjonsdokumentasjon etter FEL § 12. Protokoll krever dokumenterte tall, f.eks. 0,15 Ω mellom PE stikk og PE tavle. Pip alene gir ingen sporbarhet, ingen sammenligning med krav, og ingen revisjon.","concept":"FEL og NEK 400-6 krever dokumenterte måleresultater ved verifikasjon. Kontinuitetsmodus med pip er binær (under/ over terskel) — ikke erstatning for numerisk Ω-verdi. Profesjonell praksis: mål, noter tall, sammenlign med krav/retningslinjer. Pip kan brukes som forhåndssjekk før formell måling.","practical":"Montøren hører pip, men tar deretter ohmmeter-måling og skriver «0,15 Ω» i protokoll. Inspektør godkjenner tall — ikke «pip = OK». Ved avvik (f.eks. 2 Ω) dokumenteres avvik og utbedring før signering.","exam_trap":"«Pip = OK — ingen tall nødvendig» appellerer til hurtig feltpraksis. Eksamen tester FEL-dokumentasjonskrav — pip er supplement, ikke protokoll.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"«Pip = OK» — ingen tall nødvendig","reason":"Pip alene oppfyller ikke verifikasjonsdokumentasjon. FEL § 12 krever måleresultater — ikke bare lydsignal."},{"option_text":"«PE finnes» — uten verdi","reason":"«PE finnes» uten verdi gir ingen sporbarhet eller sammenligning med krav. Verifikasjon krever tall."},{"option_text":"Spenning L–PE = 230 V","reason":"Spenning L–PE = 230 V bekrefter fase-til-jord spenning i TN — ikke PE-kontinuitet eller dokumentasjon av lav Ω."}],"rule":"Verifikasjon: dokumenter målt Ω-verdi. Pip = rask sjekk, ikke protokoll alene.","exam_strategy":{"look_for":"Scenario der montør vil dokumentere «pip = OK» uten tall. Kandidaten skal velge numerisk Ω-dokumentasjon.","keywords":"«målt Ω-verdi», «pip er rask sjekk», «FEL § 12», «dokumenterte måleresultater» er fasitmarkører.","traps":"«Pip = OK alene» er hovedfellen. «PE finnes uten verdi» og spenning L–PE er distraktorer.","elimination":"Steg 1: Protokoll krever tall → Ω-verdi. Steg 2: Strikk pip alene og «PE finnes». Steg 3: Strikk spenning. Steg 4: Velg målt Ω dokumentert."},"theory":{"lesson_slug":"maaling-feilsoking/kontinuitet-pe","lesson_title":"Kontinuitetsmåling og PE-kontroll","theory_ref":"THEORY_MAALING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/kontinuitet-pe/M18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/kontinuitet-pe/M18 (M18)';
  END IF;

  -- maaling-feilsoking/kontinuitet-pe/M19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Aldri — **avspent, låst, spenningsprøver** før megger; live test er farlig og feil

Hvorfor riktig svar er riktig
Megger bruker høy testspenning (typisk 500 V DC) og skal kun brukes på avspent, verifisert spenningsløs krets etter FSE-rutine. Live meggering er livsfarlig — testspenning på 230 V AC gir kortslutning, skade på instrument og person, og ugyldige resultater. Hansker erstatter ikke avspenning.

Hva konseptet betyr
Isolasjonsmåling krever at kretsen er spenningsløs: slå av, lås, spenningsprøver, deretter megger. PPE beskytter ved uhell — det er ikke tillatelse til å megge live. Megger på live gir meningsløse resultater fordi nettspenning interfererer. Phase 2 skiller «megger finnes» (P1) fra «megger brukes riktig» (P2).

Praktisk eksempel fra elektrikerfaget
Kollegaen foreslår live meggering — montøren avviser, slår av kurs, verifiserer med spenningsprøver, låser, deretter megger L–PE og N–PE. Dokumenterer MΩ-verdier i protokoll. Ingen PPE gjør live megger akseptabelt.

⚠️ Typisk eksamensfelle
«OK med PPE klasse 00» og «megger på live er standard» appellerer til «jeg har verneutstyr». PPE er siste forsvar — avspenning er obligatorisk.

Hvorfor de andre svarene er feil
• OK med PPE klasse 00 — PPE klasse 00 beskytter ikke mot live meggering med 500 V testspenning på 230 V AC-anlegg. Avspenning er obligatorisk — hansker er ikke løsning.
• Megger på live er standard for PE-kontinuitet — Megger på live er aldri standard for PE-kontinuitet eller isolasjon. Det er farlig og gir ugyldige resultater.
• Bare L–N trenger avspenning — Bare L–N trenger ikke avspenning er absurd — all meggering krever avspent krets. Alle ledere skal verifiseres spenningsløse.

Huskeregel
Megger = avspent + låst + spenningsprøver. Aldri live. PPE erstatter ikke avspenning.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der kollega vil megge live «med hansker». Kandidaten skal avvise — avspenning obligatorisk.
• Ord som avslører riktig svar: «aldri live megger», «avspent låst spenningsprøver», «farlig og feil», «500 V testspenning» er fasitmarkører.
• Distraktorer som ofte lurer: PPE og «standard live megger» er klassiske feil. «Bare L–N» er absurd.
• Slik eliminerer du feil svar: Steg 1: Megger + live = farlig. Steg 2: Strikk PPE og «standard live». Steg 3: Strikk «bare L–N». Steg 4: Velg aldri — avspenning først.

Teorikobling
Kontinuitetsmåling og PE-kontroll (maaling-feilsoking/kontinuitet-pe)
THEORY_MAALING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M19","sort_in_lesson":5,"question_id":"M19","micro_lesson":{"correct_answer":"Aldri — **avspent, låst, spenningsprøver** før megger; live test er farlig og feil","why_correct":"Megger bruker høy testspenning (typisk 500 V DC) og skal kun brukes på avspent, verifisert spenningsløs krets etter FSE-rutine. Live meggering er livsfarlig — testspenning på 230 V AC gir kortslutning, skade på instrument og person, og ugyldige resultater. Hansker erstatter ikke avspenning.","concept":"Isolasjonsmåling krever at kretsen er spenningsløs: slå av, lås, spenningsprøver, deretter megger. PPE beskytter ved uhell — det er ikke tillatelse til å megge live. Megger på live gir meningsløse resultater fordi nettspenning interfererer. Phase 2 skiller «megger finnes» (P1) fra «megger brukes riktig» (P2).","practical":"Kollegaen foreslår live meggering — montøren avviser, slår av kurs, verifiserer med spenningsprøver, låser, deretter megger L–PE og N–PE. Dokumenterer MΩ-verdier i protokoll. Ingen PPE gjør live megger akseptabelt.","exam_trap":"«OK med PPE klasse 00» og «megger på live er standard» appellerer til «jeg har verneutstyr». PPE er siste forsvar — avspenning er obligatorisk.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"OK med PPE klasse 00","reason":"PPE klasse 00 beskytter ikke mot live meggering med 500 V testspenning på 230 V AC-anlegg. Avspenning er obligatorisk — hansker er ikke løsning."},{"option_text":"Megger på live er standard for PE-kontinuitet","reason":"Megger på live er aldri standard for PE-kontinuitet eller isolasjon. Det er farlig og gir ugyldige resultater."},{"option_text":"Bare L–N trenger avspenning","reason":"Bare L–N trenger ikke avspenning er absurd — all meggering krever avspent krets. Alle ledere skal verifiseres spenningsløse."}],"rule":"Megger = avspent + låst + spenningsprøver. Aldri live. PPE erstatter ikke avspenning.","exam_strategy":{"look_for":"Scenario der kollega vil megge live «med hansker». Kandidaten skal avvise — avspenning obligatorisk.","keywords":"«aldri live megger», «avspent låst spenningsprøver», «farlig og feil», «500 V testspenning» er fasitmarkører.","traps":"PPE og «standard live megger» er klassiske feil. «Bare L–N» er absurd.","elimination":"Steg 1: Megger + live = farlig. Steg 2: Strikk PPE og «standard live». Steg 3: Strikk «bare L–N». Steg 4: Velg aldri — avspenning først."},"theory":{"lesson_slug":"maaling-feilsoking/kontinuitet-pe","lesson_title":"Kontinuitetsmåling og PE-kontroll","theory_ref":"THEORY_MAALING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/kontinuitet-pe/M19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/kontinuitet-pe/M19 (M19)';
  END IF;

  -- maaling-feilsoking/kontinuitet-pe/M20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Feil kobling i stikk** — f.eks. **N og PE byttet** eller PE på feil klemme

Hvorfor riktig svar er riktig
Etter stikkbytte på bad trippes RCD ved hårføner. L–N OK, PE-kontinuitet 0,3 Ω (OK), men megger L–PE = 0,8 MΩ (lav). Lav L–PE isolasjon etter eget arbeid tyder sterkt på feilkobling i stikk — typisk N og PE byttet eller PE på feil klemme. PE-kontinuitet kan være OK mens isolasjon avslører feil kobling.

Hva konseptet betyr
Etter endringsarbeid på stikk skal både kontinuitet og isolasjon verifiseres. Feil kobling gir ofte: normal spenning L–N (apparent OK), OK PE-kontinuitet (PE-leder finnes), men lav L–PE isolasjon og RCD-tripping ved belastning. Hårføner alene som årsak er mindre sannsynlig rett etter montørens stikkarbeid.

Praktisk eksempel fra elektrikerfaget
Montøren åpner stikk, finner N og PE byttet på klemmene, retter kobling, megger på nytt (>1 MΩ L–PE), tester RCD med hårføner. Dokumenterer i protokoll. Ikke skyld på utstyr uten å sjekke eget arbeid først.

⚠️ Typisk eksamensfelle
«Defekt hårføner alene» velges fordi hårføner er i scenarioet. Timing etter stikkbytte + lav L–PE peker mot installasjonsfeil — ikke tilfeldig utstyr.

Hvorfor de andre svarene er feil
• Defekt hårføner alene — ingen installasjonsfeil — Defekt hårføner alene er mulig, men rett etter stikkbytte med lav L–PE isolasjon er feilkobling mer sannsynlig. Sjekk eget arbeid først.
• RCD for følsom — RCD «for følsom» er sjelden årsak når isolasjon L–PE er 0,8 MΩ — det er faktisk lekkasje/feil, ikke følsomhetsproblem.
• Zs for høy — beregn i jording-modul — Zs for høy er jording-modulens dimensjonering — ikke første forklaring på RCD-tripping etter stikkarbeid med lav L–PE.

Huskeregel
RCD etter stikkarbeid + lav L–PE → sjekk kobling (N/PE byttet). Kontinuitet alene holder ikke.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: RCD etter stikkbytte, OK PE-kontinuitet, lav L–PE. Kandidaten skal mistenke feilkobling — ikke utstyr alene.
• Ord som avslører riktig svar: «etter stikkbytte», «lav L–PE 0,8 MΩ», «N og PE byttet», «feil kobling i stikk» er fasitmarkører.
• Distraktorer som ofte lurer: «Defekt hårføner» og «RCD for følsom» er klassiske feil. Zs er feil modul.
• Slik eliminerer du feil svar: Steg 1: Etter eget arbeid + lav L–PE → kobling. Steg 2: Strikk hårføner alene og RCD-følsom. Steg 3: Strikk Zs. Steg 4: Velg feilkobling N/PE.

Teorikobling
Kontinuitetsmåling og PE-kontroll (maaling-feilsoking/kontinuitet-pe)
THEORY_MAALING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M20","sort_in_lesson":6,"question_id":"M20","micro_lesson":{"correct_answer":"**Feil kobling i stikk** — f.eks. **N og PE byttet** eller PE på feil klemme","why_correct":"Etter stikkbytte på bad trippes RCD ved hårføner. L–N OK, PE-kontinuitet 0,3 Ω (OK), men megger L–PE = 0,8 MΩ (lav). Lav L–PE isolasjon etter eget arbeid tyder sterkt på feilkobling i stikk — typisk N og PE byttet eller PE på feil klemme. PE-kontinuitet kan være OK mens isolasjon avslører feil kobling.","concept":"Etter endringsarbeid på stikk skal både kontinuitet og isolasjon verifiseres. Feil kobling gir ofte: normal spenning L–N (apparent OK), OK PE-kontinuitet (PE-leder finnes), men lav L–PE isolasjon og RCD-tripping ved belastning. Hårføner alene som årsak er mindre sannsynlig rett etter montørens stikkarbeid.","practical":"Montøren åpner stikk, finner N og PE byttet på klemmene, retter kobling, megger på nytt (>1 MΩ L–PE), tester RCD med hårføner. Dokumenterer i protokoll. Ikke skyld på utstyr uten å sjekke eget arbeid først.","exam_trap":"«Defekt hårføner alene» velges fordi hårføner er i scenarioet. Timing etter stikkbytte + lav L–PE peker mot installasjonsfeil — ikke tilfeldig utstyr.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Defekt hårføner alene — ingen installasjonsfeil","reason":"Defekt hårføner alene er mulig, men rett etter stikkbytte med lav L–PE isolasjon er feilkobling mer sannsynlig. Sjekk eget arbeid først."},{"option_text":"RCD for følsom","reason":"RCD «for følsom» er sjelden årsak når isolasjon L–PE er 0,8 MΩ — det er faktisk lekkasje/feil, ikke følsomhetsproblem."},{"option_text":"Zs for høy — beregn i jording-modul","reason":"Zs for høy er jording-modulens dimensjonering — ikke første forklaring på RCD-tripping etter stikkarbeid med lav L–PE."}],"rule":"RCD etter stikkarbeid + lav L–PE → sjekk kobling (N/PE byttet). Kontinuitet alene holder ikke.","exam_strategy":{"look_for":"Scenario: RCD etter stikkbytte, OK PE-kontinuitet, lav L–PE. Kandidaten skal mistenke feilkobling — ikke utstyr alene.","keywords":"«etter stikkbytte», «lav L–PE 0,8 MΩ», «N og PE byttet», «feil kobling i stikk» er fasitmarkører.","traps":"«Defekt hårføner» og «RCD for følsom» er klassiske feil. Zs er feil modul.","elimination":"Steg 1: Etter eget arbeid + lav L–PE → kobling. Steg 2: Strikk hårføner alene og RCD-følsom. Steg 3: Strikk Zs. Steg 4: Velg feilkobling N/PE."},"theory":{"lesson_slug":"maaling-feilsoking/kontinuitet-pe","lesson_title":"Kontinuitetsmåling og PE-kontroll","theory_ref":"THEORY_MAALING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/kontinuitet-pe/M20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/kontinuitet-pe/M20 (M20)';
  END IF;

  -- maaling-feilsoking/kontinuitet-pe/M21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kontinuitet** = uavbrutt PE **punkt-til-punkt** · **Zs** = **total feilsløkke** for utkobling — ulike mål (jording-modul dekker Zs-teori)

Hvorfor riktig svar er riktig
PE-kontinuitet 0,2 Ω og Zs 1,8 Ω måler ulike ting. Kontinuitet verifiserer uavbrutt PE-leder punkt-til-punkt (stikk–tavle) med lav impedans. Zs er total impedans i feilsløyfen (fase → feil → PE → tilbake til kilde) og avgjør om vern utløser ved jordfeil. Begge er «jordrelatert», men de svarer på forskjellige spørsmål — ikke samme måling.

Hva konseptet betyr
Modulgrense i El-Teori: måling-modulen eier kontinuitet som feilsøkingsverktøy; jording-modulen eier Zs-teori og dimensjonering. Kontinuitet kan være OK (0,2 Ω) mens Zs er for høy (1,8 Ω) hvis resten av feilsløyfen er svak. Å blande begrepene gir feil diagnose og feil tiltak ved verifikasjon.

Praktisk eksempel fra elektrikerfaget
Lærlingen måler 0,2 Ω PE-kontinuitet og tror jobben er ferdig. Montøren forklarer at Zs også må måles for å bekrefte rask utkobling — to separate målinger, to separate kriterier i protokoll. Kontinuitet med multimeter/pip; Zs med loop impedance meter etter metode.

⚠️ Typisk eksamensfelle
«Han har rett — begge er jordingsmotstand» forveksler PE-kontinuitet med loop impedance. Zs inkluderer hele feilsløyfen — ikke bare PE-leder mellom to punkter.

Hvorfor de andre svarene er feil
• Han har rett — begge er jordingsmotstand — Kontinuitet og Zs er ikke «det samme». 0,2 Ω punkt-til-punkt PE er ikke 1,8 Ω feilsløkke — ulike måleformål og ulike instrumenter/metoder.
• Zs måles med multimeter pip — Zs måles ikke med multimeter pip — det krever loop impedance meter eller beregnet metode. Pip er for kontinuitet.
• Kontinuitet krever megger 500 V — Kontinuitet krever ikke megger 500 V — det er isolasjon. Kontinuitet = lavspennings ohmmeter mellom PE-punkter.

Huskeregel
Kontinuitet = PE punkt-til-punkt (lav Ω). Zs = total feilsløkke. Ulike mål.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål som sammenligner PE-kontinuitet og Zs. Kandidaten skal skille punkt-til-punkt leder vs. total feilsløkke.
• Ord som avslører riktig svar: «kontinuitet punkt-til-punkt», «Zs total feilsløkke», «ulike mål», «jording-modul dekker Zs» er fasitmarkører.
• Distraktorer som ofte lurer: «Begge er jordingsmotstand» er hovedfellen. «Zs med pip» og «kontinuitet med megger» forveksler instrumenter.
• Slik eliminerer du feil svar: Steg 1: 0,2 Ω vs 1,8 Ω → ulike størrelser og formål. Steg 2: Strikk «samme måling». Steg 3: Strikk pip for Zs og megger for kontinuitet. Steg 4: Velg ulike mål.

Teorikobling
Kontinuitetsmåling og PE-kontroll (maaling-feilsoking/kontinuitet-pe)
THEORY_MAALING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/kontinuitet-pe/M21","sort_in_lesson":7,"question_id":"M21","micro_lesson":{"correct_answer":"**Kontinuitet** = uavbrutt PE **punkt-til-punkt** · **Zs** = **total feilsløkke** for utkobling — ulike mål (jording-modul dekker Zs-teori)","why_correct":"PE-kontinuitet 0,2 Ω og Zs 1,8 Ω måler ulike ting. Kontinuitet verifiserer uavbrutt PE-leder punkt-til-punkt (stikk–tavle) med lav impedans. Zs er total impedans i feilsløyfen (fase → feil → PE → tilbake til kilde) og avgjør om vern utløser ved jordfeil. Begge er «jordrelatert», men de svarer på forskjellige spørsmål — ikke samme måling.","concept":"Modulgrense i El-Teori: måling-modulen eier kontinuitet som feilsøkingsverktøy; jording-modulen eier Zs-teori og dimensjonering. Kontinuitet kan være OK (0,2 Ω) mens Zs er for høy (1,8 Ω) hvis resten av feilsløyfen er svak. Å blande begrepene gir feil diagnose og feil tiltak ved verifikasjon.","practical":"Lærlingen måler 0,2 Ω PE-kontinuitet og tror jobben er ferdig. Montøren forklarer at Zs også må måles for å bekrefte rask utkobling — to separate målinger, to separate kriterier i protokoll. Kontinuitet med multimeter/pip; Zs med loop impedance meter etter metode.","exam_trap":"«Han har rett — begge er jordingsmotstand» forveksler PE-kontinuitet med loop impedance. Zs inkluderer hele feilsløyfen — ikke bare PE-leder mellom to punkter.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Han har rett — begge er jordingsmotstand","reason":"Kontinuitet og Zs er ikke «det samme». 0,2 Ω punkt-til-punkt PE er ikke 1,8 Ω feilsløkke — ulike måleformål og ulike instrumenter/metoder."},{"option_text":"Zs måles med multimeter pip","reason":"Zs måles ikke med multimeter pip — det krever loop impedance meter eller beregnet metode. Pip er for kontinuitet."},{"option_text":"Kontinuitet krever megger 500 V","reason":"Kontinuitet krever ikke megger 500 V — det er isolasjon. Kontinuitet = lavspennings ohmmeter mellom PE-punkter."}],"rule":"Kontinuitet = PE punkt-til-punkt (lav Ω). Zs = total feilsløkke. Ulike mål.","exam_strategy":{"look_for":"Konseptspørsmål som sammenligner PE-kontinuitet og Zs. Kandidaten skal skille punkt-til-punkt leder vs. total feilsløkke.","keywords":"«kontinuitet punkt-til-punkt», «Zs total feilsløkke», «ulike mål», «jording-modul dekker Zs» er fasitmarkører.","traps":"«Begge er jordingsmotstand» er hovedfellen. «Zs med pip» og «kontinuitet med megger» forveksler instrumenter.","elimination":"Steg 1: 0,2 Ω vs 1,8 Ω → ulike størrelser og formål. Steg 2: Strikk «samme måling». Steg 3: Strikk pip for Zs og megger for kontinuitet. Steg 4: Velg ulike mål."},"theory":{"lesson_slug":"maaling-feilsoking/kontinuitet-pe","lesson_title":"Kontinuitetsmåling og PE-kontroll","theory_ref":"THEORY_MAALING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/kontinuitet-pe/M21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/kontinuitet-pe/M21 (M21)';
  END IF;

  -- maaling-feilsoking/isolasjon-feilsoking/M22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Feilsøk utelys/boks** — fukt og **L–PE lekkasje**; reparer og **mål på nytt**

Hvorfor riktig svar er riktig
RCD utløser ved regn, tørt inne, utelys-kurs mistenkt. Avspent: L–PE = 0,4 MΩ (lav), L–N = 18 MΩ (OK). Lav L–PE med normal L–N peker mot lekkasje fra fase til jord — typisk fukt i utendørs boks, armatur eller kabel. Neste steg er feilsøk utelys, reparasjon og ny isolasjonsmåling — ikke reset uten å finne lekkasje.

Hva konseptet betyr
Isolasjonsmåling avgrenser feil: L–PE lav + L–N OK = feil mot jord, ikke kort mellom fase og nøytral. Fukt utendørs gir klassisk sesong-/væravhengig RCD-utløsning. Reset uten utbedring gir gjentatt tripping og uadressert sikkerhetsrisiko.

Praktisk eksempel fra elektrikerfaget
Montøren inspiserer utelys-armatur og boks, finner fukt/inngress, tørker og utbedrer tetning. Megger på nytt til L–PE ≥ krav (typisk ≥1 MΩ). Reset RCD og observer over flere regndager. Dokumenter i feilsøkingsrapport.

⚠️ Typisk eksamensfelle
«Reset RCD og observer» velges som enkel løsning. Regn + lav L–PE krever fysisk feilsøk — reset maskerer lekkasje.

Hvorfor de andre svarene er feil
• Reset RCD og observer — Reset uten å finne og utbedre lekkasje gir gjentatt tripping og etterlater jordfeil uadressert.
• Bytt RCD — den er gammel — Bytte RCD uten å finne fukt/lekkasje løser ikke isolasjonssvikten — ny RCD vil også trippe.
• Øk vern til B20 — Øke vern til B20 løser ikke jordfeil/isolasjonssvikt — feil vern-type og feil tiltak for RCD-problem.

Huskeregel
Regn + lav L–PE + OK L–N → feilsøk utendørs fukt/lekkasje. Reparer, megger på nytt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: RCD ved regn, utelys mistenkt, lav L–PE. Kandidaten skal velge feilsøk utendørs — ikke reset eller RCD-byttet.
• Ord som avslører riktig svar: «L–PE 0,4 MΩ», «L–N 18 MΩ OK», «fukt utelys», «reparer og mål på nytt» er fasitmarkører.
• Distraktorer som ofte lurer: Reset og RCD-byttet er klassiske feil. Vernoppgradering er irrelevant for jordfeil.
• Slik eliminerer du feil svar: Steg 1: Lav L–PE + regn → lekkasje mot jord. Steg 2: L–N OK → avgrenset til L–PE. Steg 3: Strikk reset og RCD-byttet. Steg 4: Velg feilsøk utelys.

Teorikobling
Isolasjonsmåling og feilsøking (maaling-feilsoking/isolasjon-feilsoking)
THEORY_MAALING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M22","sort_in_lesson":1,"question_id":"M22","micro_lesson":{"correct_answer":"**Feilsøk utelys/boks** — fukt og **L–PE lekkasje**; reparer og **mål på nytt**","why_correct":"RCD utløser ved regn, tørt inne, utelys-kurs mistenkt. Avspent: L–PE = 0,4 MΩ (lav), L–N = 18 MΩ (OK). Lav L–PE med normal L–N peker mot lekkasje fra fase til jord — typisk fukt i utendørs boks, armatur eller kabel. Neste steg er feilsøk utelys, reparasjon og ny isolasjonsmåling — ikke reset uten å finne lekkasje.","concept":"Isolasjonsmåling avgrenser feil: L–PE lav + L–N OK = feil mot jord, ikke kort mellom fase og nøytral. Fukt utendørs gir klassisk sesong-/væravhengig RCD-utløsning. Reset uten utbedring gir gjentatt tripping og uadressert sikkerhetsrisiko.","practical":"Montøren inspiserer utelys-armatur og boks, finner fukt/inngress, tørker og utbedrer tetning. Megger på nytt til L–PE ≥ krav (typisk ≥1 MΩ). Reset RCD og observer over flere regndager. Dokumenter i feilsøkingsrapport.","exam_trap":"«Reset RCD og observer» velges som enkel løsning. Regn + lav L–PE krever fysisk feilsøk — reset maskerer lekkasje.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Reset RCD og observer","reason":"Reset uten å finne og utbedre lekkasje gir gjentatt tripping og etterlater jordfeil uadressert."},{"option_text":"Bytt RCD — den er gammel","reason":"Bytte RCD uten å finne fukt/lekkasje løser ikke isolasjonssvikten — ny RCD vil også trippe."},{"option_text":"Øk vern til B20","reason":"Øke vern til B20 løser ikke jordfeil/isolasjonssvikt — feil vern-type og feil tiltak for RCD-problem."}],"rule":"Regn + lav L–PE + OK L–N → feilsøk utendørs fukt/lekkasje. Reparer, megger på nytt.","exam_strategy":{"look_for":"Scenario: RCD ved regn, utelys mistenkt, lav L–PE. Kandidaten skal velge feilsøk utendørs — ikke reset eller RCD-byttet.","keywords":"«L–PE 0,4 MΩ», «L–N 18 MΩ OK», «fukt utelys», «reparer og mål på nytt» er fasitmarkører.","traps":"Reset og RCD-byttet er klassiske feil. Vernoppgradering er irrelevant for jordfeil.","elimination":"Steg 1: Lav L–PE + regn → lekkasje mot jord. Steg 2: L–N OK → avgrenset til L–PE. Steg 3: Strikk reset og RCD-byttet. Steg 4: Velg feilsøk utelys."},"theory":{"lesson_slug":"maaling-feilsoking/isolasjon-feilsoking","lesson_title":"Isolasjonsmåling og feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/isolasjon-feilsoking/M22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/isolasjon-feilsoking/M22 (M22)';
  END IF;

  -- maaling-feilsoking/isolasjon-feilsoking/M23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Tilkoblet elektronikk ga falskt lav MΩ** — frakoble før megger; **OK etter riktig prosedyre**

Hvorfor riktig svar er riktig
Første måling med TV og ruter tilkoblet ga 0,35 MΩ — under oppgitt minimum 1 MΩ. Etter avspenning og frakobling av elektronikk: 22 MΩ, godt over kravet. Tilkoblet elektronikk kan gi villedende lav isolasjon pga. parallellbaner i utstyr — ikke permanent jordfeil i installasjonen. Riktig konklusjon: frakoble elektronikk før megger; kursen er OK etter riktig prosedyre.

Hva konseptet betyr
Isolasjonsmåling krever at kursen er avspent og fri for komponenter som kan gi feilavlesning eller ta skade. Phase 2 tester tolking av motstridende måleresultater — ikke bare regelen «frakoble elektronikk» som isolert prosedyresteg. Sammenligning før/etter frakobling er diagnostisk verktøy.

Praktisk eksempel fra elektrikerfaget
Eier presser på tidsbesparelse. Montøren forklarer at 0,35 MΩ med elektronikk tilkoblet er upålitelig, frakobler TV og ruter, megger på nytt og får 22 MΩ. Protokoll signeres — eier informeres om at «rask megger med alt på» gir feil konklusjon og kan ødelegge utstyr.

⚠️ Typisk eksamensfelle
«Permanent jordfeil — ikke idriftsett» velges fordi 0,35 MΩ er under minimum — uten å vurdere at elektronikk kan gi falskt lav verdi. Eksamen tester tolking, ikke bare grenseverdi.

Hvorfor de andre svarene er feil
• Kursen har **permanent jordfeil** — ikke idriftsett — 22 MΩ etter frakobling viser at installasjonen oppfyller krav — 0,35 MΩ med elektronikk på var villedende, ikke permanent jordfeil.
• Multimeter Ω gir samme svar — megger er unødvendig — Multimeter Ω gir ikke samme resultat som megger med høy testspenning — det avslører ikke samme isolasjonssvikt og er ikke erstatning.
• 0,35 MΩ er akseptabelt i bolig når elektronikk står på — 0,35 MΩ under oppgitt 1 MΩ minimum er aldri akseptabelt — uansett elektronikk. Riktig prosedyre er frakoble og måle på nytt.

Huskeregel
Lav MΩ med elektronikk på → mål på nytt avspent uten elektronikk før konklusjon.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: To måleresultater: 0,35 MΩ med elektronikk, 22 MΩ uten. Kandidaten skal tolke falskt lav verdi — ikke permanent feil.
• Ord som avslører riktig svar: «falskt lav MΩ», «elektronikk frakoblet», «22 MΩ OK», «frakoble før megger», «tolking» er fasitmarkører.
• Distraktorer som ofte lurer: «Permanent jordfeil» ved første lav verdi uten å se andre måling. «Akseptabelt med elektronikk på» under oppgitt minimum.
• Slik eliminerer du feil svar: Steg 1: To målinger — sammenlign kontekst. Steg 2: 22 MΩ uten elektronikk → OK. Steg 3: Strikk permanent jordfeil. Steg 4: Velg falskt lav med elektronikk på.

Teorikobling
Isolasjonsmåling og feilsøking (maaling-feilsoking/isolasjon-feilsoking)
THEORY_MAALING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M23","sort_in_lesson":2,"question_id":"M23","micro_lesson":{"correct_answer":"**Tilkoblet elektronikk ga falskt lav MΩ** — frakoble før megger; **OK etter riktig prosedyre**","why_correct":"Første måling med TV og ruter tilkoblet ga 0,35 MΩ — under oppgitt minimum 1 MΩ. Etter avspenning og frakobling av elektronikk: 22 MΩ, godt over kravet. Tilkoblet elektronikk kan gi villedende lav isolasjon pga. parallellbaner i utstyr — ikke permanent jordfeil i installasjonen. Riktig konklusjon: frakoble elektronikk før megger; kursen er OK etter riktig prosedyre.","concept":"Isolasjonsmåling krever at kursen er avspent og fri for komponenter som kan gi feilavlesning eller ta skade. Phase 2 tester tolking av motstridende måleresultater — ikke bare regelen «frakoble elektronikk» som isolert prosedyresteg. Sammenligning før/etter frakobling er diagnostisk verktøy.","practical":"Eier presser på tidsbesparelse. Montøren forklarer at 0,35 MΩ med elektronikk tilkoblet er upålitelig, frakobler TV og ruter, megger på nytt og får 22 MΩ. Protokoll signeres — eier informeres om at «rask megger med alt på» gir feil konklusjon og kan ødelegge utstyr.","exam_trap":"«Permanent jordfeil — ikke idriftsett» velges fordi 0,35 MΩ er under minimum — uten å vurdere at elektronikk kan gi falskt lav verdi. Eksamen tester tolking, ikke bare grenseverdi.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kursen har **permanent jordfeil** — ikke idriftsett","reason":"22 MΩ etter frakobling viser at installasjonen oppfyller krav — 0,35 MΩ med elektronikk på var villedende, ikke permanent jordfeil."},{"option_text":"Multimeter Ω gir samme svar — megger er unødvendig","reason":"Multimeter Ω gir ikke samme resultat som megger med høy testspenning — det avslører ikke samme isolasjonssvikt og er ikke erstatning."},{"option_text":"0,35 MΩ er akseptabelt i bolig når elektronikk står på","reason":"0,35 MΩ under oppgitt 1 MΩ minimum er aldri akseptabelt — uansett elektronikk. Riktig prosedyre er frakoble og måle på nytt."}],"rule":"Lav MΩ med elektronikk på → mål på nytt avspent uten elektronikk før konklusjon.","exam_strategy":{"look_for":"To måleresultater: 0,35 MΩ med elektronikk, 22 MΩ uten. Kandidaten skal tolke falskt lav verdi — ikke permanent feil.","keywords":"«falskt lav MΩ», «elektronikk frakoblet», «22 MΩ OK», «frakoble før megger», «tolking» er fasitmarkører.","traps":"«Permanent jordfeil» ved første lav verdi uten å se andre måling. «Akseptabelt med elektronikk på» under oppgitt minimum.","elimination":"Steg 1: To målinger — sammenlign kontekst. Steg 2: 22 MΩ uten elektronikk → OK. Steg 3: Strikk permanent jordfeil. Steg 4: Velg falskt lav med elektronikk på."},"theory":{"lesson_slug":"maaling-feilsoking/isolasjon-feilsoking","lesson_title":"Isolasjonsmåling og feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/isolasjon-feilsoking/M23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/isolasjon-feilsoking/M23 (M23)';
  END IF;

  -- maaling-feilsoking/isolasjon-feilsoking/M24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **L–PE og N–PE** — alle kombinasjoner skal måles ved verifikasjon/feilsøking

Hvorfor riktig svar er riktig
Sluttkontroll med kun L–N = 8 MΩ gir ufullstendig bilde. Feil kan sitte i L–PE eller N–PE uten at L–N avslører det. Verifikasjon og feilsøking krever alle relevante kombinasjoner: L–N, L–PE og N–PE — dokumentert i protokoll. Inspektør avviser korrekt fordi måleprogrammet er ufullstendig.

Hva konseptet betyr
Isolasjonsmåling er systematisk: hver lederkombinasjon testes mot jord og hverandre. L–N OK alene utelukker ikke L–PE lekkasje (jordfeil) eller N–PE feil. NEK 400-6 og FEL § 12 forutsetter full serie ved verifikasjon.

Praktisk eksempel fra elektrikerfaget
Montøren supplerer med L–PE og N–PE. Finner kanskje L–PE = 0,5 MΩ som forklarer RCD-problemer — noe L–N alene ikke viste. Full protokoll signeres først når alle kombinasjoner er OK.

⚠️ Typisk eksamensfelle
«8 MΩ er for høyt» forveksler verdi med ufullstendighet. 8 MΩ kan være OK for L–N — problemet er manglende L–PE og N–PE.

Hvorfor de andre svarene er feil
• Han skulle brukt spenning L–N live — Spenning L–N live er ikke isolasjonsverifikasjon — det er feil metode og farlig som erstatning for megger på avspent kurs.
• 8 MΩ er for høyt — 8 MΩ L–N er ikke «for høyt» — det er typisk god isolasjon. Inspektøren avviser pga. ufullstendig måleprogram, ikke for høy verdi.
• Kun Zs gjenstår — Zs kan gjenstå som eget steg, men det umiddelbare mangler er L–PE og N–PE — ikke Zs som erstatning for full isolasjonsserie.

Huskeregel
Isolasjon: mål L–N + L–PE + N–PE. L–N alene = ufullstendig protokoll.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: montør har kun L–N i protokoll, inspektør avviser. Kandidaten skal identifisere manglende L–PE og N–PE.
• Ord som avslører riktig svar: «L–PE og N–PE mangler», «alle kombinasjoner», «ufullstendig protokoll», «verifikasjon» er fasitmarkører.
• Distraktorer som ofte lurer: «8 MΩ for høyt» misforstår avvisningen. Spenning live og «kun Zs» er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Kun L–N målt → ufullstendig. Steg 2: Strikk «for høyt» og spenning live. Steg 3: Strikk Zs som erstatning. Steg 4: Velg manglende L–PE og N–PE.

Teorikobling
Isolasjonsmåling og feilsøking (maaling-feilsoking/isolasjon-feilsoking)
THEORY_MAALING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M24","sort_in_lesson":3,"question_id":"M24","micro_lesson":{"correct_answer":"**L–PE og N–PE** — alle kombinasjoner skal måles ved verifikasjon/feilsøking","why_correct":"Sluttkontroll med kun L–N = 8 MΩ gir ufullstendig bilde. Feil kan sitte i L–PE eller N–PE uten at L–N avslører det. Verifikasjon og feilsøking krever alle relevante kombinasjoner: L–N, L–PE og N–PE — dokumentert i protokoll. Inspektør avviser korrekt fordi måleprogrammet er ufullstendig.","concept":"Isolasjonsmåling er systematisk: hver lederkombinasjon testes mot jord og hverandre. L–N OK alene utelukker ikke L–PE lekkasje (jordfeil) eller N–PE feil. NEK 400-6 og FEL § 12 forutsetter full serie ved verifikasjon.","practical":"Montøren supplerer med L–PE og N–PE. Finner kanskje L–PE = 0,5 MΩ som forklarer RCD-problemer — noe L–N alene ikke viste. Full protokoll signeres først når alle kombinasjoner er OK.","exam_trap":"«8 MΩ er for høyt» forveksler verdi med ufullstendighet. 8 MΩ kan være OK for L–N — problemet er manglende L–PE og N–PE.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Han skulle brukt spenning L–N live","reason":"Spenning L–N live er ikke isolasjonsverifikasjon — det er feil metode og farlig som erstatning for megger på avspent kurs."},{"option_text":"8 MΩ er for høyt","reason":"8 MΩ L–N er ikke «for høyt» — det er typisk god isolasjon. Inspektøren avviser pga. ufullstendig måleprogram, ikke for høy verdi."},{"option_text":"Kun Zs gjenstår","reason":"Zs kan gjenstå som eget steg, men det umiddelbare mangler er L–PE og N–PE — ikke Zs som erstatning for full isolasjonsserie."}],"rule":"Isolasjon: mål L–N + L–PE + N–PE. L–N alene = ufullstendig protokoll.","exam_strategy":{"look_for":"Scenario: montør har kun L–N i protokoll, inspektør avviser. Kandidaten skal identifisere manglende L–PE og N–PE.","keywords":"«L–PE og N–PE mangler», «alle kombinasjoner», «ufullstendig protokoll», «verifikasjon» er fasitmarkører.","traps":"«8 MΩ for høyt» misforstår avvisningen. Spenning live og «kun Zs» er distraktorer.","elimination":"Steg 1: Kun L–N målt → ufullstendig. Steg 2: Strikk «for høyt» og spenning live. Steg 3: Strikk Zs som erstatning. Steg 4: Velg manglende L–PE og N–PE."},"theory":{"lesson_slug":"maaling-feilsoking/isolasjon-feilsoking","lesson_title":"Isolasjonsmåling og feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/isolasjon-feilsoking/M24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/isolasjon-feilsoking/M24 (M24)';
  END IF;

  -- maaling-feilsoking/isolasjon-feilsoking/M25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ikke idriftsett** — **reparer, tørk, megger på nytt** til krav oppfylt

Hvorfor riktig svar er riktig
L–PE = 0,3 MΩ er under minimumskrav ≥ 1 MΩ. Under minimum betyr feil — fukt, skade, klemme eller degradering. Eier kan ikke få strøm «til helgen» uten forsvarlig anlegg. Riktig: reparer, tørk, megger på nytt til krav oppfylt — deretter idriftsettelse med dokumentasjon.

Hva konseptet betyr
FEL § 12 krever at anlegg er forsvarlig og verifisert. Isolasjonskrav er absolutte minimumsgrenser — «nær nok» er ikke akseptabelt. Garasje med fukt/kondens kan gi midlertidig lav isolasjon som krever utbedring, ikke unntak.

Praktisk eksempel fra elektrikerfaget
Montøren finner fukt i boks, tørker og varmer, utbedrer tetning, megger på nytt til f.eks. 5 MΩ L–PE. Først da idriftsetter han og signerer protokoll. Eier informeres om forsinkelse — sikkerhet går foran deadline.

⚠️ Typisk eksamensfelle
«Idriftsett — 0,3 MΩ er nok for garasje» appellerer til kundepress og «garasje er mindre kritisk». Krav gjelder uansett romtype.

Hvorfor de andre svarene er feil
• Idriftsett — 0,3 MΩ er nok for garasje — 0,3 MΩ under 1 MΩ minimum er aldri «nok» — verken for garasje eller bolig. Idriftsettelse er ulovlig/uforsvarlig.
• Bytt RCD — da holder det — Bytte RCD løser ikke lav isolasjon — lekkasje forblir og RCD vil trippe eller verre: feil forblir uadressert.
• Legg til extra PE — da slipper du megger — Extra PE uten å utbedre isolasjonssvikt løser ikke 0,3 MΩ — og «slippe megger» er brudd på verifikasjon.

Huskeregel
Isolasjon under minimum → ikke idriftsett. Reparer, megger på nytt til krav oppfylt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: 0,3 MΩ vs ≥1 MΩ krav, eier vil ha strøm raskt. Kandidaten skal velge utbedring før idriftsettelse.
• Ord som avslører riktig svar: «under minimum», «ikke idriftsett», «reparer tørk megger på nytt», «FEL § 12 forsvarlig» er fasitmarkører.
• Distraktorer som ofte lurer: «Nok for garasje» og RCD-byttet er klassiske feil under kundepress.
• Slik eliminerer du feil svar: Steg 1: 0,3 < 1 MΩ → feil. Steg 2: Strikk idriftsett og RCD-byttet. Steg 3: Strikk extra PE uten megger. Steg 4: Velg reparer og mål på nytt.

Teorikobling
Isolasjonsmåling og feilsøking (maaling-feilsoking/isolasjon-feilsoking)
THEORY_MAALING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M25","sort_in_lesson":4,"question_id":"M25","micro_lesson":{"correct_answer":"**Ikke idriftsett** — **reparer, tørk, megger på nytt** til krav oppfylt","why_correct":"L–PE = 0,3 MΩ er under minimumskrav ≥ 1 MΩ. Under minimum betyr feil — fukt, skade, klemme eller degradering. Eier kan ikke få strøm «til helgen» uten forsvarlig anlegg. Riktig: reparer, tørk, megger på nytt til krav oppfylt — deretter idriftsettelse med dokumentasjon.","concept":"FEL § 12 krever at anlegg er forsvarlig og verifisert. Isolasjonskrav er absolutte minimumsgrenser — «nær nok» er ikke akseptabelt. Garasje med fukt/kondens kan gi midlertidig lav isolasjon som krever utbedring, ikke unntak.","practical":"Montøren finner fukt i boks, tørker og varmer, utbedrer tetning, megger på nytt til f.eks. 5 MΩ L–PE. Først da idriftsetter han og signerer protokoll. Eier informeres om forsinkelse — sikkerhet går foran deadline.","exam_trap":"«Idriftsett — 0,3 MΩ er nok for garasje» appellerer til kundepress og «garasje er mindre kritisk». Krav gjelder uansett romtype.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Idriftsett — 0,3 MΩ er nok for garasje","reason":"0,3 MΩ under 1 MΩ minimum er aldri «nok» — verken for garasje eller bolig. Idriftsettelse er ulovlig/uforsvarlig."},{"option_text":"Bytt RCD — da holder det","reason":"Bytte RCD løser ikke lav isolasjon — lekkasje forblir og RCD vil trippe eller verre: feil forblir uadressert."},{"option_text":"Legg til extra PE — da slipper du megger","reason":"Extra PE uten å utbedre isolasjonssvikt løser ikke 0,3 MΩ — og «slippe megger» er brudd på verifikasjon."}],"rule":"Isolasjon under minimum → ikke idriftsett. Reparer, megger på nytt til krav oppfylt.","exam_strategy":{"look_for":"Scenario: 0,3 MΩ vs ≥1 MΩ krav, eier vil ha strøm raskt. Kandidaten skal velge utbedring før idriftsettelse.","keywords":"«under minimum», «ikke idriftsett», «reparer tørk megger på nytt», «FEL § 12 forsvarlig» er fasitmarkører.","traps":"«Nok for garasje» og RCD-byttet er klassiske feil under kundepress.","elimination":"Steg 1: 0,3 < 1 MΩ → feil. Steg 2: Strikk idriftsett og RCD-byttet. Steg 3: Strikk extra PE uten megger. Steg 4: Velg reparer og mål på nytt."},"theory":{"lesson_slug":"maaling-feilsoking/isolasjon-feilsoking","lesson_title":"Isolasjonsmåling og feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/isolasjon-feilsoking/M25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/isolasjon-feilsoking/M25 (M25)';
  END IF;

  -- maaling-feilsoking/isolasjon-feilsoking/M26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Defekt utstyr (lampe A)** eller tilkobling — eliminasjon lokaliserte feilen

Hvorfor riktig svar er riktig
RCD trippes på stuekurs. Ved tavle med alle stikk frakoblet: L–PE = 25 MΩ OK. Koble til lampe A → tripping. Lampe B → OK. Eliminasjon lokaliserte feilen til lampe A (eller dens tilkobling) — ikke fast installasjon i vegg eller defekt RCD.

Hva konseptet betyr
Systematisk eliminasjon halverer problemrommet. God isolasjon ved tavle uten last utelukker fast installasjon som primær årsak. Feil ved én spesifikk last peker mot utstyr eller stikk den er koblet til. Dette er kjernemetode i L5 feilsøking.

Praktisk eksempel fra elektrikerfaget
Montøren kobler fra lampe A, inspiserer ledning og stikk, finner kanskje skade i lampeledning eller feil i stikk A er koblet til. Utbedrer eller kasserer lampe A. Reset RCD, test med lampe B og andre laster. Dokumenterer eliminasjonslogg.

⚠️ Typisk eksamensfelle
«Feil i fast installasjon i vegg» ignorerer eliminasjonsresultatet. 25 MΩ ved tavle + feil kun med lampe A peker mot utstyr — ikke kabel i vegg.

Hvorfor de andre svarene er feil
• Feil i **fast installasjon** i vegg — Fast installasjon i vegg er usannsynlig når isolasjon ved tavle er OK og kun én last gir tripping.
• Defekt **RCD** — bytt — bytt** — Defekt RCD er usannsynlig når én lampe konsekvent gir tripping og annen lampe ikke — RCD reagerer korrekt på feil.
• Zs for høy i hele boligen — Zs for høy i hele boligen forklarer ikke selektiv tripping med lampe A alene — eliminasjon peker mot lokal utstyr/feil.

Huskeregel
Eliminasjon: OK ved tavle + feil med én last → defekt utstyr/tilkobling.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: RCD, OK isolasjon ved tavle, tripping kun med lampe A. Kandidaten skal velge defekt utstyr via eliminasjon.
• Ord som avslører riktig svar: «eliminasjon», «lampe A tripping lampe B OK», «25 MΩ ved tavle», «defekt utstyr» er fasitmarkører.
• Distraktorer som ofte lurer: «Fast installasjon i vegg» og «defekt RCD» ignorerer eliminasjonsdata.
• Slik eliminerer du feil svar: Steg 1: OK ved tavle uten last → installasjon sannsynligvis OK. Steg 2: Kun lampe A → utstyr. Steg 3: Strikk vegg og RCD. Steg 4: Velg defekt utstyr/tilkobling.

Teorikobling
Isolasjonsmåling og feilsøking (maaling-feilsoking/isolasjon-feilsoking)
THEORY_MAALING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M26","sort_in_lesson":5,"question_id":"M26","micro_lesson":{"correct_answer":"**Defekt utstyr (lampe A)** eller tilkobling — eliminasjon lokaliserte feilen","why_correct":"RCD trippes på stuekurs. Ved tavle med alle stikk frakoblet: L–PE = 25 MΩ OK. Koble til lampe A → tripping. Lampe B → OK. Eliminasjon lokaliserte feilen til lampe A (eller dens tilkobling) — ikke fast installasjon i vegg eller defekt RCD.","concept":"Systematisk eliminasjon halverer problemrommet. God isolasjon ved tavle uten last utelukker fast installasjon som primær årsak. Feil ved én spesifikk last peker mot utstyr eller stikk den er koblet til. Dette er kjernemetode i L5 feilsøking.","practical":"Montøren kobler fra lampe A, inspiserer ledning og stikk, finner kanskje skade i lampeledning eller feil i stikk A er koblet til. Utbedrer eller kasserer lampe A. Reset RCD, test med lampe B og andre laster. Dokumenterer eliminasjonslogg.","exam_trap":"«Feil i fast installasjon i vegg» ignorerer eliminasjonsresultatet. 25 MΩ ved tavle + feil kun med lampe A peker mot utstyr — ikke kabel i vegg.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Feil i **fast installasjon** i vegg","reason":"Fast installasjon i vegg er usannsynlig når isolasjon ved tavle er OK og kun én last gir tripping."},{"option_text":"Defekt **RCD** — bytt","reason":"bytt** — Defekt RCD er usannsynlig når én lampe konsekvent gir tripping og annen lampe ikke — RCD reagerer korrekt på feil."},{"option_text":"Zs for høy i hele boligen","reason":"Zs for høy i hele boligen forklarer ikke selektiv tripping med lampe A alene — eliminasjon peker mot lokal utstyr/feil."}],"rule":"Eliminasjon: OK ved tavle + feil med én last → defekt utstyr/tilkobling.","exam_strategy":{"look_for":"Scenario: RCD, OK isolasjon ved tavle, tripping kun med lampe A. Kandidaten skal velge defekt utstyr via eliminasjon.","keywords":"«eliminasjon», «lampe A tripping lampe B OK», «25 MΩ ved tavle», «defekt utstyr» er fasitmarkører.","traps":"«Fast installasjon i vegg» og «defekt RCD» ignorerer eliminasjonsdata.","elimination":"Steg 1: OK ved tavle uten last → installasjon sannsynligvis OK. Steg 2: Kun lampe A → utstyr. Steg 3: Strikk vegg og RCD. Steg 4: Velg defekt utstyr/tilkobling."},"theory":{"lesson_slug":"maaling-feilsoking/isolasjon-feilsoking","lesson_title":"Isolasjonsmåling og feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/isolasjon-feilsoking/M26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/isolasjon-feilsoking/M26 (M26)';
  END IF;

  -- maaling-feilsoking/isolasjon-feilsoking/M27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Fukt/kondens** påvirker isolasjon — feilsøk varme/kabel/boks, ikke bare reset

Hvorfor riktig svar er riktig
RCD trippes bare om vinteren i kald garasje. L–PE varierer 0,6–1,2 MΩ med temperatur tyder på fukt/kondens som påvirker isolasjon — ikke følsom RCD eller «høy MΩ = jordfeil». Intermittent sesongfeil krever feilsøk av varme/kabel/boks — ikke blind reset eller RCD-byttet.

Hva konseptet betyr
Isolasjon er temperatur- og fuktavhengig. Kondens på kald kabel/boks i uisolert garasje gir midlertidig lav L–PE som trigger RCD. Variasjon 0,6–1,2 MΩ er rødt flagg — ikke «OK fordi noen ganger over 1 MΩ». Feilsøk fysisk tilstand, forbedre tetning/varme.

Praktisk eksempel fra elektrikerfaget
Montøren inspiserer garasje-boks og kabelinngang, finner kondens, installerer varme/kappe eller flytter boks, tørker og megger ved kald temperatur til stabil OK. Dokumenterer sesongtest. Ikke bytt til 300 mA RCD for å «løse» problemet.

⚠️ Typisk eksamensfelle
«RCD for følsom — bytt til 300 mA» maskerer isolasjonssvikt og svekker personbeskyttelse drastisk.

Hvorfor de andre svarene er feil
• RCD er for følsom — bytt til 300 mA — 300 mA RCD reduserer personbeskyttelse — løser ikke fukt/kondens og er feil tiltak for intermittent jordfeil i garasje.
• Høy MΩ betyr jordfeil — Høy MΩ betyr god isolasjon — ikke jordfeil. Variasjon ned til 0,6 MΩ om vinteren er problemet, ikke «høy MΩ».
• Vern B16 er for lite — B16 for lite er irrelevant for RCD-tripping pga. isolasjon — dette er jordfeil/lekkasje, ikke overlast.

Huskeregel
Sesong-RCD + variabel L–PE → fukt/kondens. Feilsøk fysisk — ikke bytt RCD blindt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: vinter-RCD i garasje, L–PE varierer med temperatur. Kandidaten skal velge fukt/kondens-feilsøk.
• Ord som avslører riktig svar: «vinteren kald garasje», «L–PE varierer 0,6–1,2 MΩ», «fukt/kondens», «intermittent» er fasitmarkører.
• Distraktorer som ofte lurer: «RCD for følsom 300 mA» er hovedfellen. «Høy MΩ = jordfeil» og B16 er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Sesong + variabel isolasjon → fukt. Steg 2: Strikk RCD 300 mA og B16. Steg 3: Strikk «høy MΩ = jordfeil». Steg 4: Velg fukt/kondens-feilsøk.

Teorikobling
Isolasjonsmåling og feilsøking (maaling-feilsoking/isolasjon-feilsoking)
THEORY_MAALING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M27","sort_in_lesson":6,"question_id":"M27","micro_lesson":{"correct_answer":"**Fukt/kondens** påvirker isolasjon — feilsøk varme/kabel/boks, ikke bare reset","why_correct":"RCD trippes bare om vinteren i kald garasje. L–PE varierer 0,6–1,2 MΩ med temperatur tyder på fukt/kondens som påvirker isolasjon — ikke følsom RCD eller «høy MΩ = jordfeil». Intermittent sesongfeil krever feilsøk av varme/kabel/boks — ikke blind reset eller RCD-byttet.","concept":"Isolasjon er temperatur- og fuktavhengig. Kondens på kald kabel/boks i uisolert garasje gir midlertidig lav L–PE som trigger RCD. Variasjon 0,6–1,2 MΩ er rødt flagg — ikke «OK fordi noen ganger over 1 MΩ». Feilsøk fysisk tilstand, forbedre tetning/varme.","practical":"Montøren inspiserer garasje-boks og kabelinngang, finner kondens, installerer varme/kappe eller flytter boks, tørker og megger ved kald temperatur til stabil OK. Dokumenterer sesongtest. Ikke bytt til 300 mA RCD for å «løse» problemet.","exam_trap":"«RCD for følsom — bytt til 300 mA» maskerer isolasjonssvikt og svekker personbeskyttelse drastisk.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"RCD er for følsom — bytt til 300 mA","reason":"300 mA RCD reduserer personbeskyttelse — løser ikke fukt/kondens og er feil tiltak for intermittent jordfeil i garasje."},{"option_text":"Høy MΩ betyr jordfeil","reason":"Høy MΩ betyr god isolasjon — ikke jordfeil. Variasjon ned til 0,6 MΩ om vinteren er problemet, ikke «høy MΩ»."},{"option_text":"Vern B16 er for lite","reason":"B16 for lite er irrelevant for RCD-tripping pga. isolasjon — dette er jordfeil/lekkasje, ikke overlast."}],"rule":"Sesong-RCD + variabel L–PE → fukt/kondens. Feilsøk fysisk — ikke bytt RCD blindt.","exam_strategy":{"look_for":"Scenario: vinter-RCD i garasje, L–PE varierer med temperatur. Kandidaten skal velge fukt/kondens-feilsøk.","keywords":"«vinteren kald garasje», «L–PE varierer 0,6–1,2 MΩ», «fukt/kondens», «intermittent» er fasitmarkører.","traps":"«RCD for følsom 300 mA» er hovedfellen. «Høy MΩ = jordfeil» og B16 er distraktorer.","elimination":"Steg 1: Sesong + variabel isolasjon → fukt. Steg 2: Strikk RCD 300 mA og B16. Steg 3: Strikk «høy MΩ = jordfeil». Steg 4: Velg fukt/kondens-feilsøk."},"theory":{"lesson_slug":"maaling-feilsoking/isolasjon-feilsoking","lesson_title":"Isolasjonsmåling og feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/isolasjon-feilsoking/M27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/isolasjon-feilsoking/M27 (M27)';
  END IF;

  -- maaling-feilsoking/isolasjon-feilsoking/M28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Inspektør** — **megger** med **høy testspenning** avslører **svak isolasjon** multimeter ikke ser

Hvorfor riktig svar er riktig
Multimeter i Ω viser 2 MΩ mellom L og PE på avspent kurs — kollegaen sier «bra, ingen megger nødvendig». Inspektør krever megger med rette: megger 500 V DC avslører svak isolasjon som lavspennings ohmmeter ikke ser. Verifikasjon og feilsøking krever riktig instrument — ikke «good enough» multimeter.

Hva konseptet betyr
Testspenning bestemmer følsomhet. Multimeter Ω bruker typisk noen volt — tåler ikke avdekke fuktighet, kondens eller marginal isolasjon. Megger 500 V er standard for isolasjonsverifikasjon. 2 MΩ på multimeter kan skjule 0,5 MΩ på megger — under krav.

Praktisk eksempel fra elektrikerfaget
Montøren henter megger, megger L–PE og finner kanskje 0,4 MΩ — under krav. Utbedrer, megger på nytt til OK. Inspektør godkjenner megger-resultat — ikke multimeter 2 MΩ alene.

⚠️ Typisk eksamensfelle
«Multimeter er nok» sparer tid men gir falsk trygghet. Eksamen tester instrumentvalg — megger vs. multimeter for isolasjon.

Hvorfor de andre svarene er feil
• Kollegaen — multimeter er nok — Multimeter lav testspenning er ikke tilstrekkelig for verifikasjons-isolasjon — megger kreves.
• Begge — samme måling — De er ikke «samme måling» — testspenning og følsomhet er fundamentalt forskjellige.
• Ingen — kun visuell inspeksjon gjelder — Kun visuell inspeksjon erstatter ikke isolasjonsmåling — absurd distraktor.

Huskeregel
Isolasjonsverifikasjon → megger 500 V. Multimeter Ω avslører ikke svak isolasjon.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: multimeter 2 MΩ vs. inspektør krever megger. Kandidaten skal støtte inspektør — riktig instrument for isolasjon.
• Ord som avslører riktig svar: «megger høy testspenning», «multimeter lav spenning», «svak isolasjon multimeter ikke ser», «verifikasjon» er fasitmarkører.
• Distraktorer som ofte lurer: «Multimeter nok» og «samme måling» er klassiske feil.
• Slik eliminerer du feil svar: Steg 1: Verifikasjon isolasjon → megger. Steg 2: Strikk multimeter alene og «samme måling». Steg 3: Strikk visuell alene. Steg 4: Velg inspektør har rett.

Teorikobling
Isolasjonsmåling og feilsøking (maaling-feilsoking/isolasjon-feilsoking)
THEORY_MAALING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/isolasjon-feilsoking/M28","sort_in_lesson":7,"question_id":"M28","micro_lesson":{"correct_answer":"**Inspektør** — **megger** med **høy testspenning** avslører **svak isolasjon** multimeter ikke ser","why_correct":"Multimeter i Ω viser 2 MΩ mellom L og PE på avspent kurs — kollegaen sier «bra, ingen megger nødvendig». Inspektør krever megger med rette: megger 500 V DC avslører svak isolasjon som lavspennings ohmmeter ikke ser. Verifikasjon og feilsøking krever riktig instrument — ikke «good enough» multimeter.","concept":"Testspenning bestemmer følsomhet. Multimeter Ω bruker typisk noen volt — tåler ikke avdekke fuktighet, kondens eller marginal isolasjon. Megger 500 V er standard for isolasjonsverifikasjon. 2 MΩ på multimeter kan skjule 0,5 MΩ på megger — under krav.","practical":"Montøren henter megger, megger L–PE og finner kanskje 0,4 MΩ — under krav. Utbedrer, megger på nytt til OK. Inspektør godkjenner megger-resultat — ikke multimeter 2 MΩ alene.","exam_trap":"«Multimeter er nok» sparer tid men gir falsk trygghet. Eksamen tester instrumentvalg — megger vs. multimeter for isolasjon.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kollegaen — multimeter er nok","reason":"Multimeter lav testspenning er ikke tilstrekkelig for verifikasjons-isolasjon — megger kreves."},{"option_text":"Begge — samme måling","reason":"De er ikke «samme måling» — testspenning og følsomhet er fundamentalt forskjellige."},{"option_text":"Ingen — kun visuell inspeksjon gjelder","reason":"Kun visuell inspeksjon erstatter ikke isolasjonsmåling — absurd distraktor."}],"rule":"Isolasjonsverifikasjon → megger 500 V. Multimeter Ω avslører ikke svak isolasjon.","exam_strategy":{"look_for":"Scenario: multimeter 2 MΩ vs. inspektør krever megger. Kandidaten skal støtte inspektør — riktig instrument for isolasjon.","keywords":"«megger høy testspenning», «multimeter lav spenning», «svak isolasjon multimeter ikke ser», «verifikasjon» er fasitmarkører.","traps":"«Multimeter nok» og «samme måling» er klassiske feil.","elimination":"Steg 1: Verifikasjon isolasjon → megger. Steg 2: Strikk multimeter alene og «samme måling». Steg 3: Strikk visuell alene. Steg 4: Velg inspektør har rett."},"theory":{"lesson_slug":"maaling-feilsoking/isolasjon-feilsoking","lesson_title":"Isolasjonsmåling og feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/isolasjon-feilsoking/M28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/isolasjon-feilsoking/M28 (M28)';
  END IF;

  -- maaling-feilsoking/systematisk-feilsoking/M29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Tavle + enlinjeskjema** — avgrense **felles nivå** vs. lokal kurs; deretter **hypotese → måling**

Hvorfor riktig svar er riktig
Hele kontorfløy mister strøm, kantine (egen kurs) har strøm, felles RCD/hoved for kontor står ut. Symptomet sitter på felles nivå — ikke enkelt kontorrom. Feilsøking starter ved tavle og enlinjeskjema for å avgrense hierarki: hva deles, hva er separat. Deretter hypotese → måling systematisk.

Hva konseptet betyr
Systematisk feilsøking følger anleggets struktur. Kantine OK + kontorfløy ute tyder på felles beskyttelse/forsyning for kontor — ikke tilfeldig rom. Enlinjeskjema viser kurs hierarki. Feilsøk der symptommet oppstår i hierarkiet — deretter nedover.

Praktisk eksempel fra elektrikerfaget
Montøren åpner hovedtavle, leser enlinjeskjema, ser at kontorfløy går via felles RCD som står ut. Kantine har egen kurs før RCD. Han feilsøker kurser bak utløst RCD med eliminasjon — ikke tilfeldig rom eller Zs på hvert kontor som første steg.

⚠️ Typisk eksamensfelle
«Feilsøk enkelt kontorrom tilfeldig» ignorerer hierarki. Symptom på felles nivå krever tavle-start — ikke rom-lotteri.

Hvorfor de andre svarene er feil
• Feilsøk **enkelt kontorrom** tilfeldig — Tilfeldig enkeltrom ignorerer at hele fløy er ute og kantine OK — feil nivå i hierarkiet.
• Mål **Zs** på hvert kontor — Zs på hvert kontor er jording-modul dimensjonering — ikke første steg ved felles RCD ut.
• Bytt alle gruppevern — Bytte alle gruppevern uten diagnose er symptombehandling og dyrt — finn årsak først.

Huskeregel
Symptom på felles nivå → start tavle + enlinjeskjema. Hypotese → måling.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: hele fløy ute, annen kurs OK, felles RCD ut. Kandidaten skal velge tavle/hierarki-start.
• Ord som avslører riktig svar: «tavle + enlinjeskjema», «felles nivå vs lokal kurs», «hypotese → måling», «kantine egen kurs OK» er fasitmarkører.
• Distraktorer som ofte lurer: Tilfeldig rom, Zs på hvert kontor, og vernbytte er klassiske feil.
• Slik eliminerer du feil svar: Steg 1: Hele fløy + felles RCD → felles nivå. Steg 2: Kantine OK → avgrenset. Steg 3: Strikk tilfeldig rom og Zs. Steg 4: Velg tavle + skjema.

Teorikobling
Systematisk feilsøking (maaling-feilsoking/systematisk-feilsoking)
THEORY_MAALING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M29","sort_in_lesson":1,"question_id":"M29","micro_lesson":{"correct_answer":"**Tavle + enlinjeskjema** — avgrense **felles nivå** vs. lokal kurs; deretter **hypotese → måling**","why_correct":"Hele kontorfløy mister strøm, kantine (egen kurs) har strøm, felles RCD/hoved for kontor står ut. Symptomet sitter på felles nivå — ikke enkelt kontorrom. Feilsøking starter ved tavle og enlinjeskjema for å avgrense hierarki: hva deles, hva er separat. Deretter hypotese → måling systematisk.","concept":"Systematisk feilsøking følger anleggets struktur. Kantine OK + kontorfløy ute tyder på felles beskyttelse/forsyning for kontor — ikke tilfeldig rom. Enlinjeskjema viser kurs hierarki. Feilsøk der symptommet oppstår i hierarkiet — deretter nedover.","practical":"Montøren åpner hovedtavle, leser enlinjeskjema, ser at kontorfløy går via felles RCD som står ut. Kantine har egen kurs før RCD. Han feilsøker kurser bak utløst RCD med eliminasjon — ikke tilfeldig rom eller Zs på hvert kontor som første steg.","exam_trap":"«Feilsøk enkelt kontorrom tilfeldig» ignorerer hierarki. Symptom på felles nivå krever tavle-start — ikke rom-lotteri.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Feilsøk **enkelt kontorrom** tilfeldig","reason":"Tilfeldig enkeltrom ignorerer at hele fløy er ute og kantine OK — feil nivå i hierarkiet."},{"option_text":"Mål **Zs** på hvert kontor","reason":"Zs på hvert kontor er jording-modul dimensjonering — ikke første steg ved felles RCD ut."},{"option_text":"Bytt alle gruppevern","reason":"Bytte alle gruppevern uten diagnose er symptombehandling og dyrt — finn årsak først."}],"rule":"Symptom på felles nivå → start tavle + enlinjeskjema. Hypotese → måling.","exam_strategy":{"look_for":"Scenario: hele fløy ute, annen kurs OK, felles RCD ut. Kandidaten skal velge tavle/hierarki-start.","keywords":"«tavle + enlinjeskjema», «felles nivå vs lokal kurs», «hypotese → måling», «kantine egen kurs OK» er fasitmarkører.","traps":"Tilfeldig rom, Zs på hvert kontor, og vernbytte er klassiske feil.","elimination":"Steg 1: Hele fløy + felles RCD → felles nivå. Steg 2: Kantine OK → avgrenset. Steg 3: Strikk tilfeldig rom og Zs. Steg 4: Velg tavle + skjema."},"theory":{"lesson_slug":"maaling-feilsoking/systematisk-feilsoking","lesson_title":"Systematisk feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/systematisk-feilsoking/M29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/systematisk-feilsoking/M29 (M29)';
  END IF;

  -- maaling-feilsoking/systematisk-feilsoking/M30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Eliminer utstyr** + **megger L–PE** / **PE-kontinuitet** — bekreft jordfeil/isolasjon før komponentbytte

Hvorfor riktig svar er riktig
RCD 30 mA utløser ved vaskemaskin. Første handling: eliminer utstyr (frakoble vaskemaskin, test andre laster) og megger L–PE / PE-kontinuitet — bekreft jordfeil/isolasjon før komponentbytte. Bytte RCD, reset eller skru opp vern er symptombehandling uten diagnose.

Hva konseptet betyr
L5-tabell for RCD-utløsning: megger/PE og eliminasjon først — ikke reset eller bytte RCD. Symptom ≠ defekt RCD. Vaskemaskin kan ha lekkasje, eller installasjon kan ha feil — måling avgjør.

Praktisk eksempel fra elektrikerfaget
Montøren frakobler vaskemaskin. RCD holder → vaskemaskin mistenkt. Megger vaskemaskin og kurs L–PE. Finner lekkasje i maskin eller feil i stikk. Utbedrer, reset, funksjonstest. RCD byttes kun hvis måling bekrefter defekt RCD etter eliminering.

⚠️ Typisk eksamensfelle
«Bytt RCD» og «reset og se om det holder» er hurtigløsninger som maskerer jordfeil.

Hvorfor de andre svarene er feil
• Bytt RCD — Bytte RCD uten feilsøk løser ikke lekkasje i vaskemaskin eller installasjon — ny RCD vil også trippe.
• Reset og «se om det holder» — Reset uten feilsøk er farlig — gjentatt tripping og uadressert jordfeil.
• Skru opp vern — Skru opp vern løser ikke RCD-problem — feil vern-type og farlig tiltak.

Huskeregel
RCD utløser → eliminer utstyr + megger L–PE + PE-kontinuitet. Ikke bytt RCD først.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: RCD ved vaskemaskin, spør om første handling. Kandidaten skal velge eliminasjon + isolasjon/PE — ikke reset eller RCD-byttet.
• Ord som avslører riktig svar: «eliminer utstyr», «megger L–PE», «PE-kontinuitet», «før komponentbytte», «symptom ≠ defekt RCD» er fasitmarkører.
• Distraktorer som ofte lurer: RCD-byttet, reset, og vernoppgradering er klassiske feil.
• Slik eliminerer du feil svar: Steg 1: RCD trippet → finn årsak. Steg 2: Strikk bytt RCD og reset. Steg 3: Strikk skru opp vern. Steg 4: Velg eliminasjon + megger/PE.

Teorikobling
Systematisk feilsøking (maaling-feilsoking/systematisk-feilsoking)
THEORY_MAALING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M30","sort_in_lesson":2,"question_id":"M30","micro_lesson":{"correct_answer":"**Eliminer utstyr** + **megger L–PE** / **PE-kontinuitet** — bekreft jordfeil/isolasjon før komponentbytte","why_correct":"RCD 30 mA utløser ved vaskemaskin. Første handling: eliminer utstyr (frakoble vaskemaskin, test andre laster) og megger L–PE / PE-kontinuitet — bekreft jordfeil/isolasjon før komponentbytte. Bytte RCD, reset eller skru opp vern er symptombehandling uten diagnose.","concept":"L5-tabell for RCD-utløsning: megger/PE og eliminasjon først — ikke reset eller bytte RCD. Symptom ≠ defekt RCD. Vaskemaskin kan ha lekkasje, eller installasjon kan ha feil — måling avgjør.","practical":"Montøren frakobler vaskemaskin. RCD holder → vaskemaskin mistenkt. Megger vaskemaskin og kurs L–PE. Finner lekkasje i maskin eller feil i stikk. Utbedrer, reset, funksjonstest. RCD byttes kun hvis måling bekrefter defekt RCD etter eliminering.","exam_trap":"«Bytt RCD» og «reset og se om det holder» er hurtigløsninger som maskerer jordfeil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt RCD","reason":"Bytte RCD uten feilsøk løser ikke lekkasje i vaskemaskin eller installasjon — ny RCD vil også trippe."},{"option_text":"Reset og «se om det holder»","reason":"Reset uten feilsøk er farlig — gjentatt tripping og uadressert jordfeil."},{"option_text":"Skru opp vern","reason":"Skru opp vern løser ikke RCD-problem — feil vern-type og farlig tiltak."}],"rule":"RCD utløser → eliminer utstyr + megger L–PE + PE-kontinuitet. Ikke bytt RCD først.","exam_strategy":{"look_for":"Scenario: RCD ved vaskemaskin, spør om første handling. Kandidaten skal velge eliminasjon + isolasjon/PE — ikke reset eller RCD-byttet.","keywords":"«eliminer utstyr», «megger L–PE», «PE-kontinuitet», «før komponentbytte», «symptom ≠ defekt RCD» er fasitmarkører.","traps":"RCD-byttet, reset, og vernoppgradering er klassiske feil.","elimination":"Steg 1: RCD trippet → finn årsak. Steg 2: Strikk bytt RCD og reset. Steg 3: Strikk skru opp vern. Steg 4: Velg eliminasjon + megger/PE."},"theory":{"lesson_slug":"maaling-feilsoking/systematisk-feilsoking","lesson_title":"Systematisk feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/systematisk-feilsoking/M30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/systematisk-feilsoking/M30 (M30)';
  END IF;

  -- maaling-feilsoking/systematisk-feilsoking/M31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Strømtang på L** — bekreft **vedvarende høy I** nær/over **In** (overlast)

Hvorfor riktig svar er riktig
B16 løser etter 20–30 minutter med ovn og varmeovn — ikke umiddelbart. Dette tyder på termisk overlast: vedvarende Ib nær eller over In over tid. Første målevalg: strømtang på L for å bekrefte vedvarende høy strøm. Megger L–PE og Zs er feil første steg for termisk mønster.

Hva konseptet betyr
Tidsprofil skiller feiltyper: umiddelbart = kort/jordfeil; etter 20–30 min = termisk overlast. Strømmåling dokumenterer faktisk Ib vs. In. To ovner på B16 kan gi 13–16 A+ vedvarende — termisk akkumulering utløser vern.

Praktisk eksempel fra elektrikerfaget
Montøren klemmer tang på L med begge ovner på, leser f.eks. 15,5 A over 20 min, dokumenterer. Anbefaler fordeling av last eller oppgradering. Megger er irrelevant når mønsteret er termisk overlast.

⚠️ Typisk eksamensfelle
«Megger L–PE» velges fordi «feilsøk = megger». Termisk utløsning etter tid krever strømmåling — ikke isolasjon som første steg.

Hvorfor de andre svarene er feil
• Megger L–PE — Megger L–PE er for jordfeil/isolasjon — ikke termisk overlast etter 20–30 min med kjente varmelaster.
• Zs-beregning — Zs-beregning er jording-modul — ikke første målevalg for termisk vernutløsning.
• Bytt til B25 umiddelbart — Bytt til B25 uten å måle og bekrefte overlast er symptombehandling — må Ib først.

Huskeregel
Vern løser etter tid → termisk overlast. Første måling: strømtang Ib vs. In.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: B16 etter 20–30 min med ovner, ikke umiddelbart. Kandidaten skal velge strømtang som første måling.
• Ord som avslører riktig svar: «20–30 minutter», «termisk overlast», «strømtang på L», «vedvarende høy I nær In» er fasitmarkører.
• Distraktorer som ofte lurer: Megger, Zs, og B25 er feil for termisk tidsmønster.
• Slik eliminerer du feil svar: Steg 1: Etter tid + ovner → termisk. Steg 2: Strikk megger og Zs. Steg 3: Strikk B25 uten måling. Steg 4: Velg strømtang.

Teorikobling
Systematisk feilsøking (maaling-feilsoking/systematisk-feilsoking)
THEORY_MAALING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M31","sort_in_lesson":3,"question_id":"M31","micro_lesson":{"correct_answer":"**Strømtang på L** — bekreft **vedvarende høy I** nær/over **In** (overlast)","why_correct":"B16 løser etter 20–30 minutter med ovn og varmeovn — ikke umiddelbart. Dette tyder på termisk overlast: vedvarende Ib nær eller over In over tid. Første målevalg: strømtang på L for å bekrefte vedvarende høy strøm. Megger L–PE og Zs er feil første steg for termisk mønster.","concept":"Tidsprofil skiller feiltyper: umiddelbart = kort/jordfeil; etter 20–30 min = termisk overlast. Strømmåling dokumenterer faktisk Ib vs. In. To ovner på B16 kan gi 13–16 A+ vedvarende — termisk akkumulering utløser vern.","practical":"Montøren klemmer tang på L med begge ovner på, leser f.eks. 15,5 A over 20 min, dokumenterer. Anbefaler fordeling av last eller oppgradering. Megger er irrelevant når mønsteret er termisk overlast.","exam_trap":"«Megger L–PE» velges fordi «feilsøk = megger». Termisk utløsning etter tid krever strømmåling — ikke isolasjon som første steg.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Megger L–PE","reason":"Megger L–PE er for jordfeil/isolasjon — ikke termisk overlast etter 20–30 min med kjente varmelaster."},{"option_text":"Zs-beregning","reason":"Zs-beregning er jording-modul — ikke første målevalg for termisk vernutløsning."},{"option_text":"Bytt til B25 umiddelbart","reason":"Bytt til B25 uten å måle og bekrefte overlast er symptombehandling — må Ib først."}],"rule":"Vern løser etter tid → termisk overlast. Første måling: strømtang Ib vs. In.","exam_strategy":{"look_for":"Scenario: B16 etter 20–30 min med ovner, ikke umiddelbart. Kandidaten skal velge strømtang som første måling.","keywords":"«20–30 minutter», «termisk overlast», «strømtang på L», «vedvarende høy I nær In» er fasitmarkører.","traps":"Megger, Zs, og B25 er feil for termisk tidsmønster.","elimination":"Steg 1: Etter tid + ovner → termisk. Steg 2: Strikk megger og Zs. Steg 3: Strikk B25 uten måling. Steg 4: Velg strømtang."},"theory":{"lesson_slug":"maaling-feilsoking/systematisk-feilsoking","lesson_title":"Systematisk feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/systematisk-feilsoking/M31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/systematisk-feilsoking/M31 (M31)';
  END IF;

  -- maaling-feilsoking/systematisk-feilsoking/M32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Relevante målinger på nytt** (kontinuitet, ev. isolasjon) + **funksjonstest** — dokumentert

Hvorfor riktig svar er riktig
Etter reparert løs PE-klemme krever FEL § 12 relevante målinger på nytt — kontinuitet, eventuelt isolasjon — pluss funksjonstest, dokumentert. «Fikset» på SMS eller RCD testknapp alene oppfyller ikke verifikasjon etter reparasjon. Måling bekrefter at tiltaket løste problemet.

Hva konseptet betyr
Reparasjon uten re-verifikasjon er uprofesjonelt og ulovlig. FEL krever at endringer og reparasjoner verifiseres. PE-klemme utbedret → mål PE-kontinuitet på nytt (skal være << 1 Ω), test at «prikk» er borte, dokumenter i rapport.

Praktisk eksempel fra elektrikerfaget
Montøren strammer PE-klemme, måler 0,12 Ω stikk–tavle, tester berøring med spenningssatt kurs (forsvarlig metode) eller isolasjon, signerer protokoll. Eier får dokumentert rapport — ikke SMS.

⚠️ Typisk eksamensfelle
«RCD testknapp alene» og «ingen kontroll ved reparasjon» undervurderer FEL § 12. Testknapp sjekker RCD — ikke PE-kontinuitet etter reparasjon.

Hvorfor de andre svarene er feil
• Kun «fikset» på SMS — SMS «fikset» uten måledokumentasjon oppfyller ikke FEL § 12 verifikasjonskrav.
• RCD testknapp alene — RCD testknapp verifiserer RCD-funksjon — ikke PE-kontinuitet etter reparert klemme.
• Ingen kontroll ved reparasjon — Ingen kontroll ved reparasjon er direkte brudd på FEL — alltid re-mål etter utbedring.

Huskeregel
Etter reparasjon: mål på nytt (kontinuitet/isolasjon) + funksjonstest + dokumenter.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: PE-klemme reparert etter «prikk». Kandidaten skal velge re-måling dokumentert — ikke SMS eller testknapp alene.
• Ord som avslører riktig svar: «FEL § 12», «målinger på nytt», «kontinuitet ev. isolasjon», «funksjonstest dokumentert» er fasitmarkører.
• Distraktorer som ofte lurer: SMS, RCD testknapp alene, og «ingen kontroll» er klassiske feil.
• Slik eliminerer du feil svar: Steg 1: Reparasjon → re-verifiser. Steg 2: Strikk SMS og testknapp alene. Steg 3: Strikk «ingen kontroll». Steg 4: Velg mål på nytt + dokumenter.

Teorikobling
Systematisk feilsøking (maaling-feilsoking/systematisk-feilsoking)
THEORY_MAALING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M32","sort_in_lesson":4,"question_id":"M32","micro_lesson":{"correct_answer":"**Relevante målinger på nytt** (kontinuitet, ev. isolasjon) + **funksjonstest** — dokumentert","why_correct":"Etter reparert løs PE-klemme krever FEL § 12 relevante målinger på nytt — kontinuitet, eventuelt isolasjon — pluss funksjonstest, dokumentert. «Fikset» på SMS eller RCD testknapp alene oppfyller ikke verifikasjon etter reparasjon. Måling bekrefter at tiltaket løste problemet.","concept":"Reparasjon uten re-verifikasjon er uprofesjonelt og ulovlig. FEL krever at endringer og reparasjoner verifiseres. PE-klemme utbedret → mål PE-kontinuitet på nytt (skal være << 1 Ω), test at «prikk» er borte, dokumenter i rapport.","practical":"Montøren strammer PE-klemme, måler 0,12 Ω stikk–tavle, tester berøring med spenningssatt kurs (forsvarlig metode) eller isolasjon, signerer protokoll. Eier får dokumentert rapport — ikke SMS.","exam_trap":"«RCD testknapp alene» og «ingen kontroll ved reparasjon» undervurderer FEL § 12. Testknapp sjekker RCD — ikke PE-kontinuitet etter reparasjon.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kun «fikset» på SMS","reason":"SMS «fikset» uten måledokumentasjon oppfyller ikke FEL § 12 verifikasjonskrav."},{"option_text":"RCD testknapp alene","reason":"RCD testknapp verifiserer RCD-funksjon — ikke PE-kontinuitet etter reparert klemme."},{"option_text":"Ingen kontroll ved reparasjon","reason":"Ingen kontroll ved reparasjon er direkte brudd på FEL — alltid re-mål etter utbedring."}],"rule":"Etter reparasjon: mål på nytt (kontinuitet/isolasjon) + funksjonstest + dokumenter.","exam_strategy":{"look_for":"Scenario: PE-klemme reparert etter «prikk». Kandidaten skal velge re-måling dokumentert — ikke SMS eller testknapp alene.","keywords":"«FEL § 12», «målinger på nytt», «kontinuitet ev. isolasjon», «funksjonstest dokumentert» er fasitmarkører.","traps":"SMS, RCD testknapp alene, og «ingen kontroll» er klassiske feil.","elimination":"Steg 1: Reparasjon → re-verifiser. Steg 2: Strikk SMS og testknapp alene. Steg 3: Strikk «ingen kontroll». Steg 4: Velg mål på nytt + dokumenter."},"theory":{"lesson_slug":"maaling-feilsoking/systematisk-feilsoking","lesson_title":"Systematisk feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/systematisk-feilsoking/M32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/systematisk-feilsoking/M32 (M32)';
  END IF;

  -- maaling-feilsoking/systematisk-feilsoking/M33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Halvering/eliminasjon** — innsnevret feil til **2 aktive kurser**

Hvorfor riktig svar er riktig
RCD med 8 kurser tripper. Frakoble 4 kurser → RCD holder. Frakoble 2 til av de gjenværende → tripper igjen. Dette er halvering/eliminasjon — problemrommet innsnevret til 2 aktive kurser blant de 4 som var tilkoblet. Systematisk metode — ikke tilfeldig prøving.

Hva konseptet betyr
Eliminasjon (halvering) er kjernemetode i L5: del problemsettet, observer, halver igjen til én kurs gjenstår. 8 → 4 OK → 4 mistenkt → 2 av → 2 aktive kurser igjen som bærer feil. Effektiv og dokumenterbar feilsøking.

Praktisk eksempel fra elektrikerfaget
Montøren dokumenterer hvilke 4 kurser som var frakoblet første gang, hvilke 2 som ble frakoblet andre gang. Feilsøker de 2 gjenværende aktive med megger og inspeksjon til feil lokaliseres på én kurs.

⚠️ Typisk eksamensfelle
«Tilfeldig prøving uten metode» undervurderer den systematiske halveringen som faktisk ble utført.

Hvorfor de andre svarene er feil
• Tilfeldig prøving uten metode — Frakobling i halveringsmønster med observasjon av RCD-status er definert eliminasjon — ikke tilfeldig.
• Ødelagt RCD ved testing — RCD tåler normal eliminasjon — testing ødelegger ikke vern med mindre det er defekt (usannsynlig når mønster er konsistent).
• Full Zs-kontroll nødvendig først — Full Zs-kontroll før eliminasjon er unødvendig tidsbruk — eliminasjon lokaliserer kurs først.

Huskeregel
RCD + flere kurser → halver/eliminer til én kurs. Dokumenter hvert steg.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: RCD, 8 kurser, halveringsmønster beskrevet. Kandidaten skal gjenkjenne eliminasjon — innsnevret til 2 kurser.
• Ord som avslører riktig svar: «halvering/eliminasjon», «4 frakoblet holder», «2 til av tripper», «innsnevret til 2 kurser» er fasitmarkører.
• Distraktorer som ofte lurer: «Tilfeldig prøving» og «ødelagt RCD» undervurderer metoden.
• Slik eliminerer du feil svar: Steg 1: Systematisk frakobling + observasjon = eliminasjon. Steg 2: Strikk «tilfeldig». Steg 3: Strikk Zs først. Steg 4: Velg halvering til 2 kurser.

Teorikobling
Systematisk feilsøking (maaling-feilsoking/systematisk-feilsoking)
THEORY_MAALING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M33","sort_in_lesson":5,"question_id":"M33","micro_lesson":{"correct_answer":"**Halvering/eliminasjon** — innsnevret feil til **2 aktive kurser**","why_correct":"RCD med 8 kurser tripper. Frakoble 4 kurser → RCD holder. Frakoble 2 til av de gjenværende → tripper igjen. Dette er halvering/eliminasjon — problemrommet innsnevret til 2 aktive kurser blant de 4 som var tilkoblet. Systematisk metode — ikke tilfeldig prøving.","concept":"Eliminasjon (halvering) er kjernemetode i L5: del problemsettet, observer, halver igjen til én kurs gjenstår. 8 → 4 OK → 4 mistenkt → 2 av → 2 aktive kurser igjen som bærer feil. Effektiv og dokumenterbar feilsøking.","practical":"Montøren dokumenterer hvilke 4 kurser som var frakoblet første gang, hvilke 2 som ble frakoblet andre gang. Feilsøker de 2 gjenværende aktive med megger og inspeksjon til feil lokaliseres på én kurs.","exam_trap":"«Tilfeldig prøving uten metode» undervurderer den systematiske halveringen som faktisk ble utført.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Tilfeldig prøving uten metode","reason":"Frakobling i halveringsmønster med observasjon av RCD-status er definert eliminasjon — ikke tilfeldig."},{"option_text":"Ødelagt RCD ved testing","reason":"RCD tåler normal eliminasjon — testing ødelegger ikke vern med mindre det er defekt (usannsynlig når mønster er konsistent)."},{"option_text":"Full Zs-kontroll nødvendig først","reason":"Full Zs-kontroll før eliminasjon er unødvendig tidsbruk — eliminasjon lokaliserer kurs først."}],"rule":"RCD + flere kurser → halver/eliminer til én kurs. Dokumenter hvert steg.","exam_strategy":{"look_for":"Scenario: RCD, 8 kurser, halveringsmønster beskrevet. Kandidaten skal gjenkjenne eliminasjon — innsnevret til 2 kurser.","keywords":"«halvering/eliminasjon», «4 frakoblet holder», «2 til av tripper», «innsnevret til 2 kurser» er fasitmarkører.","traps":"«Tilfeldig prøving» og «ødelagt RCD» undervurderer metoden.","elimination":"Steg 1: Systematisk frakobling + observasjon = eliminasjon. Steg 2: Strikk «tilfeldig». Steg 3: Strikk Zs først. Steg 4: Velg halvering til 2 kurser."},"theory":{"lesson_slug":"maaling-feilsoking/systematisk-feilsoking","lesson_title":"Systematisk feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/systematisk-feilsoking/M33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/systematisk-feilsoking/M33 (M33)';
  END IF;

  -- maaling-feilsoking/systematisk-feilsoking/M34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Megger L–PE / PE-kontinuitet** — umiddelbar utløsning **uten last** tyder **kort/jordfeil**, ikke overlast

Hvorfor riktig svar er riktig
Utløst B16 er observasjon (symptom) — ikke diagnose. 230 V L–N ved tavle bekrefter forsyning til kurs; ingen last tilkoblet; vern løser umiddelbart ved innkobling. Dette mønsteret tyder på hard feil (kortslutning, jordfeil, isolasjonssvikt) — ikke overlast som typisk gir termisk utløsning etter tid med last. Første målevalg: megger L–PE og PE-kontinuitet — ikke strømtang for overlast eller blindt vernbytte.

Hva konseptet betyr
Systematisk feilsøking kobler symptom til målevalg. Umiddelbar utløsning uten last skiller seg fra M31 (tripping etter 20–30 min med ovn). Symptom ≠ årsak — men på eksamen testes det via konkret målehandling, ikke bare meta-definisjon. L5-tabell: hard feil → isolasjon/PE, ikke tang.

Praktisk eksempel fra elektrikerfaget
Montøren bekrefter 230 V ved tavle og at kabel er OK. Ingen last på soveromskurs. Ved innkobling løser B16 umiddelbart. Han velger avspenning, megger L–PE og PE-kontinuitet — finner kanskje 0,2 MΩ L–PE eller brudd i PE. Strømtang ville vært feil første steg uten tilkoblet last som gir overlast.

⚠️ Typisk eksamensfelle
«Strømtang på L — finn overlast» velges fordi tripping «føles» som overlast — men umiddelbar utløsning uten last peker mot kort/jordfeil, ikke termisk overlast.

Hvorfor de andre svarene er feil
• Strømtang på L — finn **overlast** (typisk ved tripping **etter tid**) — Strømtang for overlast er feil når vern løser umiddelbart uten last — overlast gir typisk tripping etter tid med last på (jf. M31).
• Bytt B16 — vernet er defekt — Bytte B16 uten måling er symptombehandling — vernet reagerer sannsynligvis korrekt på underliggende kort/jordfeil.
• Reset og «se om det holder» — symptom er «løst» — Reset uten feilsøk behandler observasjon som løsning — vern vil sannsynligvis løse igjen umiddelbart.

Huskeregel
Umiddelbar utløsning uten last → megger/PE — ikke overlast-tang. Symptom ≠ årsak.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: B16 ut, ingen last, umiddelbar utløsning, 230 V ved tavle. Kandidaten skal velge megger/PE — ikke tang eller reset.
• Ord som avslører riktig svar: «umiddelbart uten last», «kort/jordfeil», «megger L–PE», «PE-kontinuitet», «ikke overlast» er fasitmarkører.
• Distraktorer som ofte lurer: Strømtang/overlast og «bytt vern» er klassiske feil. Reset uten feilsøk er symptombehandling.
• Slik eliminerer du feil svar: Steg 1: Umiddelbart + ingen last → hard feil. Steg 2: Strikk overlast-tang. Steg 3: Strikk vernbytte og reset. Steg 4: Velg megger/PE.

Teorikobling
Systematisk feilsøking (maaling-feilsoking/systematisk-feilsoking)
THEORY_MAALING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/systematisk-feilsoking/M34","sort_in_lesson":6,"question_id":"M34","micro_lesson":{"correct_answer":"**Megger L–PE / PE-kontinuitet** — umiddelbar utløsning **uten last** tyder **kort/jordfeil**, ikke overlast","why_correct":"Utløst B16 er observasjon (symptom) — ikke diagnose. 230 V L–N ved tavle bekrefter forsyning til kurs; ingen last tilkoblet; vern løser umiddelbart ved innkobling. Dette mønsteret tyder på hard feil (kortslutning, jordfeil, isolasjonssvikt) — ikke overlast som typisk gir termisk utløsning etter tid med last. Første målevalg: megger L–PE og PE-kontinuitet — ikke strømtang for overlast eller blindt vernbytte.","concept":"Systematisk feilsøking kobler symptom til målevalg. Umiddelbar utløsning uten last skiller seg fra M31 (tripping etter 20–30 min med ovn). Symptom ≠ årsak — men på eksamen testes det via konkret målehandling, ikke bare meta-definisjon. L5-tabell: hard feil → isolasjon/PE, ikke tang.","practical":"Montøren bekrefter 230 V ved tavle og at kabel er OK. Ingen last på soveromskurs. Ved innkobling løser B16 umiddelbart. Han velger avspenning, megger L–PE og PE-kontinuitet — finner kanskje 0,2 MΩ L–PE eller brudd i PE. Strømtang ville vært feil første steg uten tilkoblet last som gir overlast.","exam_trap":"«Strømtang på L — finn overlast» velges fordi tripping «føles» som overlast — men umiddelbar utløsning uten last peker mot kort/jordfeil, ikke termisk overlast.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Strømtang på L — finn **overlast** (typisk ved tripping **etter tid**)","reason":"Strømtang for overlast er feil når vern løser umiddelbart uten last — overlast gir typisk tripping etter tid med last på (jf. M31)."},{"option_text":"Bytt B16 — vernet er defekt","reason":"Bytte B16 uten måling er symptombehandling — vernet reagerer sannsynligvis korrekt på underliggende kort/jordfeil."},{"option_text":"Reset og «se om det holder» — symptom er «løst»","reason":"Reset uten feilsøk behandler observasjon som løsning — vern vil sannsynligvis løse igjen umiddelbart."}],"rule":"Umiddelbar utløsning uten last → megger/PE — ikke overlast-tang. Symptom ≠ årsak.","exam_strategy":{"look_for":"B16 ut, ingen last, umiddelbar utløsning, 230 V ved tavle. Kandidaten skal velge megger/PE — ikke tang eller reset.","keywords":"«umiddelbart uten last», «kort/jordfeil», «megger L–PE», «PE-kontinuitet», «ikke overlast» er fasitmarkører.","traps":"Strømtang/overlast og «bytt vern» er klassiske feil. Reset uten feilsøk er symptombehandling.","elimination":"Steg 1: Umiddelbart + ingen last → hard feil. Steg 2: Strikk overlast-tang. Steg 3: Strikk vernbytte og reset. Steg 4: Velg megger/PE."},"theory":{"lesson_slug":"maaling-feilsoking/systematisk-feilsoking","lesson_title":"Systematisk feilsøking","theory_ref":"THEORY_MAALING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/systematisk-feilsoking/M34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/systematisk-feilsoking/M34 (M34)';
  END IF;

  -- maaling-feilsoking/malefeil-eksamen/M35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **230 V L–N sier ingenting om PE-kobling/isolasjon** — mål **PE-kontinuitet** og **megger L–PE** etter stikkarbeid

Hvorfor riktig svar er riktig
Montøren viser 230 V L–N etter stikkbytte på bad og sier «anlegget er OK». Faglig mangler: spenning L–N sier ingenting om PE-kobling eller isolasjon. Etter stikkarbeid skal PE-kontinuitet og megger L–PE verifiseres — klassisk NEK 400-6 / ELE3030-krav. RCD-tripping med hårføner bekrefter at noe mangler.

Hva konseptet betyr
Spenning alene ≠ verifisert installasjon. Stikkarbeid kan gi feilkobling (N/PE byttet) med normal L–N. Full verifikasjon etter endring: kontinuitet PE, isolasjon L–PE/N–PE, funksjonstest RCD. L6 integrert scenario — typisk eksamensfelle.

Praktisk eksempel fra elektrikerfaget
Montøren måler PE-kontinuitet stikk–tavle og megger L–PE. Finner feilkobling, retter, dokumenterer. Hårføner-test uten tripping. 230 V L–N alene var utilstrekkelig «bevis».

⚠️ Typisk eksamensfelle
«230 V L–N beviser full NEK 400-6-verifikasjon» er den vanligste feilen — spenning er ett av mange målepunkter.

Hvorfor de andre svarene er feil
• 230 V L–N beviser full **NEK 400-6**-verifikasjon — 230 V L–N alene oppfyller ikke NEK 400-6 verifikasjon — kontinuitet og isolasjon kreves etter stikkarbeid.
• Han skulle målt Zs — Zs er jording-modul — relevant som eget steg, men umiddelbar mangler etter stikkarbeid er PE/isolasjon, ikke Zs alene.
• RCD testknapp er nok dokumentasjon — RCD testknapp er ett funksjonstest-element — erstatter ikke PE-kontinuitet og isolasjon etter endringsarbeid.

Huskeregel
Etter stikkarbeid: PE-kontinuitet + megger L–PE. 230 V L–N alene holder ikke.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: stikkbytte bad, RCD tripping, montør viser bare L–N. Kandidaten skal identifisere manglende PE/isolasjon-verifikasjon.
• Ord som avslører riktig svar: «230 V L–N sier ingenting om PE/isolasjon», «PE-kontinuitet + megger L–PE», «etter stikkarbeid» er fasitmarkører.
• Distraktorer som ofte lurer: «L–N = full verifikasjon» er hovedfellen. Zs og testknapp alene er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Stikkarbeid + RCD tripping → mer enn L–N. Steg 2: Strikk «L–N = full verifikasjon». Steg 3: Strikk Zs/testknapp alene. Steg 4: Velg PE + isolasjon.

Teorikobling
Målefeil og eksamensfeller (maaling-feilsoking/malefeil-eksamen)
THEORY_MAALING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M35","sort_in_lesson":1,"question_id":"M35","micro_lesson":{"correct_answer":"**230 V L–N sier ingenting om PE-kobling/isolasjon** — mål **PE-kontinuitet** og **megger L–PE** etter stikkarbeid","why_correct":"Montøren viser 230 V L–N etter stikkbytte på bad og sier «anlegget er OK». Faglig mangler: spenning L–N sier ingenting om PE-kobling eller isolasjon. Etter stikkarbeid skal PE-kontinuitet og megger L–PE verifiseres — klassisk NEK 400-6 / ELE3030-krav. RCD-tripping med hårføner bekrefter at noe mangler.","concept":"Spenning alene ≠ verifisert installasjon. Stikkarbeid kan gi feilkobling (N/PE byttet) med normal L–N. Full verifikasjon etter endring: kontinuitet PE, isolasjon L–PE/N–PE, funksjonstest RCD. L6 integrert scenario — typisk eksamensfelle.","practical":"Montøren måler PE-kontinuitet stikk–tavle og megger L–PE. Finner feilkobling, retter, dokumenterer. Hårføner-test uten tripping. 230 V L–N alene var utilstrekkelig «bevis».","exam_trap":"«230 V L–N beviser full NEK 400-6-verifikasjon» er den vanligste feilen — spenning er ett av mange målepunkter.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"230 V L–N beviser full **NEK 400-6**-verifikasjon","reason":"230 V L–N alene oppfyller ikke NEK 400-6 verifikasjon — kontinuitet og isolasjon kreves etter stikkarbeid."},{"option_text":"Han skulle målt Zs","reason":"Zs er jording-modul — relevant som eget steg, men umiddelbar mangler etter stikkarbeid er PE/isolasjon, ikke Zs alene."},{"option_text":"RCD testknapp er nok dokumentasjon","reason":"RCD testknapp er ett funksjonstest-element — erstatter ikke PE-kontinuitet og isolasjon etter endringsarbeid."}],"rule":"Etter stikkarbeid: PE-kontinuitet + megger L–PE. 230 V L–N alene holder ikke.","exam_strategy":{"look_for":"Scenario: stikkbytte bad, RCD tripping, montør viser bare L–N. Kandidaten skal identifisere manglende PE/isolasjon-verifikasjon.","keywords":"«230 V L–N sier ingenting om PE/isolasjon», «PE-kontinuitet + megger L–PE», «etter stikkarbeid» er fasitmarkører.","traps":"«L–N = full verifikasjon» er hovedfellen. Zs og testknapp alene er distraktorer.","elimination":"Steg 1: Stikkarbeid + RCD tripping → mer enn L–N. Steg 2: Strikk «L–N = full verifikasjon». Steg 3: Strikk Zs/testknapp alene. Steg 4: Velg PE + isolasjon."},"theory":{"lesson_slug":"maaling-feilsoking/malefeil-eksamen","lesson_title":"Målefeil og eksamensfeller","theory_ref":"THEORY_MAALING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/malefeil-eksamen/M35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/malefeil-eksamen/M35 (M35)';
  END IF;

  -- maaling-feilsoking/malefeil-eksamen/M36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Megger på live sparer tid** — alltid tillatt med hansker

Hvorfor riktig svar er riktig
Spørsmålet ber om hvilken påstand som er FEIL. «Megger på live sparer tid — alltid tillatt med hansker» er livsfarlig og faglig absurd. Megger krever avspent krets. De andre påstandene er korrekte: tang kun L, megger avspent, 0 V krever spenningsprøver.

Hva konseptet betyr
L6 «finn feil påstand» tester sikkerhetsgrunnlag. Megger live = brudd på FSE og meningsløse resultater. Hansker er ikke tillatelse. Dette er topp 10 målefeil på eksamen.

Praktisk eksempel fra elektrikerfaget
Kandidaten skal raskt eliminere tre korrekte påstander og velge den livsfarlige. I praksis: alltid avspenning før megger — ingen unntak for «hansker».

⚠️ Typisk eksamensfelle
Kandidater leser for fort og velger en «riktig» påstand i stedet for den feilaktige. Spørsmålet ber eksplisitt om FEIL påstand.

Hvorfor de andre svarene er feil
• Tang rundt **kun L** gir riktig I — Tang rundt kun L gir riktig strøm — dette er korrekt påstand, ikke den feilaktige.
• Megger krever **avspent** krets — Megger krever avspent krets — korrekt påstand.
• 0 V på multimeter krever **spenningsprøver** før inngrep — 0 V på multimeter krever spenningsprøver før inngrep — korrekt FSE-påstand.

Huskeregel
Finn feil påstand: megger live = alltid feil. Les «hvilken er FEIL» nøye.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Fire påstander, spør hvilken er FEIL. Kandidaten skal velge megger-live-påstanden.
• Ord som avslører riktig svar: «hvilken er feil», «megger på live», «alltid tillatt med hansker», «L6 topp 10» er markører.
• Distraktorer som ofte lurer: Velge riktig påstand (tang, avspent, spenningsprøver) fordi man leser for fort.
• Slik eliminerer du feil svar: Steg 1: Les «FEIL» i oppgaven. Steg 2: Megger live = absurd. Steg 3: Strikk de tre korrekte påstandene om tang, avspenning og spenningsprøver. Steg 4: Velg megger live-påstanden.

Teorikobling
Målefeil og eksamensfeller (maaling-feilsoking/malefeil-eksamen)
THEORY_MAALING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M36","sort_in_lesson":2,"question_id":"M36","micro_lesson":{"correct_answer":"**Megger på live sparer tid** — alltid tillatt med hansker","why_correct":"Spørsmålet ber om hvilken påstand som er FEIL. «Megger på live sparer tid — alltid tillatt med hansker» er livsfarlig og faglig absurd. Megger krever avspent krets. De andre påstandene er korrekte: tang kun L, megger avspent, 0 V krever spenningsprøver.","concept":"L6 «finn feil påstand» tester sikkerhetsgrunnlag. Megger live = brudd på FSE og meningsløse resultater. Hansker er ikke tillatelse. Dette er topp 10 målefeil på eksamen.","practical":"Kandidaten skal raskt eliminere tre korrekte påstander og velge den livsfarlige. I praksis: alltid avspenning før megger — ingen unntak for «hansker».","exam_trap":"Kandidater leser for fort og velger en «riktig» påstand i stedet for den feilaktige. Spørsmålet ber eksplisitt om FEIL påstand.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Tang rundt **kun L** gir riktig I","reason":"Tang rundt kun L gir riktig strøm — dette er korrekt påstand, ikke den feilaktige."},{"option_text":"Megger krever **avspent** krets","reason":"Megger krever avspent krets — korrekt påstand."},{"option_text":"0 V på multimeter krever **spenningsprøver** før inngrep","reason":"0 V på multimeter krever spenningsprøver før inngrep — korrekt FSE-påstand."}],"rule":"Finn feil påstand: megger live = alltid feil. Les «hvilken er FEIL» nøye.","exam_strategy":{"look_for":"Fire påstander, spør hvilken er FEIL. Kandidaten skal velge megger-live-påstanden.","keywords":"«hvilken er feil», «megger på live», «alltid tillatt med hansker», «L6 topp 10» er markører.","traps":"Velge riktig påstand (tang, avspent, spenningsprøver) fordi man leser for fort.","elimination":"Steg 1: Les «FEIL» i oppgaven. Steg 2: Megger live = absurd. Steg 3: Strikk de tre korrekte påstandene om tang, avspenning og spenningsprøver. Steg 4: Velg megger live-påstanden."},"theory":{"lesson_slug":"maaling-feilsoking/malefeil-eksamen","lesson_title":"Målefeil og eksamensfeller","theory_ref":"THEORY_MAALING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/malefeil-eksamen/M36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/malefeil-eksamen/M36 (M36)';
  END IF;

  -- maaling-feilsoking/malefeil-eksamen/M37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Fantom-/indusert spenning** ved **åpen eller høyimpedans nøytral** — test under last og sjekk **N–PE**

Hvorfor riktig svar er riktig
90 V L–N uten last som faller til 0 V under liten last tyder på fantom-/indusert spenning ved åpen eller høyimpedans nøytral. Kapasitiv kobling kan gi «villedende» spenning uten fungerende krets. Test under last og sjekk N–PE avslører nøytralfeil — spenning alene ≠ fungerende forsyning.

Hva konseptet betyr
Høyimpedans N gir spenningsdeling og indusert spenning som forsvinner når last trekker strøm og «laster ned» kretsen. N–PE forhøyet bekrefter nøytralproblem. Ingen vern utløst fordi strømmen er minimal — men kretsen er ikke brukbar.

Praktisk eksempel fra elektrikerfaget
Montøren kobler liten last (lampe), ser spenning falle til 0 V, måler N–PE (f.eks. 50 V+). Finner løs N-klemme i boks. Etter reparasjon: 230 V L–N med og uten last, N–PE ≈ 0 V.

⚠️ Typisk eksamensfelle
«Normal variasjon i nett» og «defekt multimeter» undervurderer klassisk fantomspenning ved åpen N.

Hvorfor de andre svarene er feil
• Normal variasjon i nett — 90 V → 0 V under liten last er ikke normal nettvariasjon — det tyder på åpen/høyimpedans N.
• Defekt multimeter — Konsistent mønster (90 V uten last, 0 V med last) er sannsynligvis riktig multimeter — ikke defekt instrument.
• For lav Zs — For lav Zs er jording-tema — ikke forklaring på fantomspenning uten last.

Huskeregel
Villedende U uten last + fall med last → sjekk N–PE, mistenk åpen N.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: 90 V uten last, 0 V med liten last, ingen vern ut. Kandidaten skal velge fantomspenning/åpen N.
• Ord som avslører riktig svar: «fantom/indusert spenning», «åpen høyimpedans nøytral», «test under last», «N–PE» er fasitmarkører.
• Distraktorer som ofte lurer: Nettvariasjon og defekt multimeter er klassiske feil.
• Slik eliminerer du feil svar: Steg 1: U uten last, 0 med last → ikke ekte forsyning. Steg 2: Strikk nettvariasjon og defekt meter. Steg 3: Strikk Zs. Steg 4: Velg fantomspenning/åpen N.

Teorikobling
Målefeil og eksamensfeller (maaling-feilsoking/malefeil-eksamen)
THEORY_MAALING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M37","sort_in_lesson":3,"question_id":"M37","micro_lesson":{"correct_answer":"**Fantom-/indusert spenning** ved **åpen eller høyimpedans nøytral** — test under last og sjekk **N–PE**","why_correct":"90 V L–N uten last som faller til 0 V under liten last tyder på fantom-/indusert spenning ved åpen eller høyimpedans nøytral. Kapasitiv kobling kan gi «villedende» spenning uten fungerende krets. Test under last og sjekk N–PE avslører nøytralfeil — spenning alene ≠ fungerende forsyning.","concept":"Høyimpedans N gir spenningsdeling og indusert spenning som forsvinner når last trekker strøm og «laster ned» kretsen. N–PE forhøyet bekrefter nøytralproblem. Ingen vern utløst fordi strømmen er minimal — men kretsen er ikke brukbar.","practical":"Montøren kobler liten last (lampe), ser spenning falle til 0 V, måler N–PE (f.eks. 50 V+). Finner løs N-klemme i boks. Etter reparasjon: 230 V L–N med og uten last, N–PE ≈ 0 V.","exam_trap":"«Normal variasjon i nett» og «defekt multimeter» undervurderer klassisk fantomspenning ved åpen N.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Normal variasjon i nett","reason":"90 V → 0 V under liten last er ikke normal nettvariasjon — det tyder på åpen/høyimpedans N."},{"option_text":"Defekt multimeter","reason":"Konsistent mønster (90 V uten last, 0 V med last) er sannsynligvis riktig multimeter — ikke defekt instrument."},{"option_text":"For lav Zs","reason":"For lav Zs er jording-tema — ikke forklaring på fantomspenning uten last."}],"rule":"Villedende U uten last + fall med last → sjekk N–PE, mistenk åpen N.","exam_strategy":{"look_for":"Scenario: 90 V uten last, 0 V med liten last, ingen vern ut. Kandidaten skal velge fantomspenning/åpen N.","keywords":"«fantom/indusert spenning», «åpen høyimpedans nøytral», «test under last», «N–PE» er fasitmarkører.","traps":"Nettvariasjon og defekt multimeter er klassiske feil.","elimination":"Steg 1: U uten last, 0 med last → ikke ekte forsyning. Steg 2: Strikk nettvariasjon og defekt meter. Steg 3: Strikk Zs. Steg 4: Velg fantomspenning/åpen N."},"theory":{"lesson_slug":"maaling-feilsoking/malefeil-eksamen","lesson_title":"Målefeil og eksamensfeller","theory_ref":"THEORY_MAALING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/malefeil-eksamen/M37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/malefeil-eksamen/M37 (M37)';
  END IF;

  -- maaling-feilsoking/malefeil-eksamen/M38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Reset uten feilsøk er **farlig** — **finn årsak** med **isolasjon/PE/eliminasjon** først

Hvorfor riktig svar er riktig
Reset uten feilsøk er farlig — gjentatt tripping, uadressert jordfeil og brannrisiko. RCD indikerer feil som må finnes med isolasjon, PE-kontinuitet og eliminasjon før normal drift gjenopptas. Kundepress endrer ikke faglig plikt.

Hva konseptet betyr
L6 #8: reset uten feilsøk er eksamensfelle og praksisfelle. RCD er indikator — ikke «bare reset og glem». Jordfeil kan eskalere. FEL krever forsvarlig anlegg — reset maskerer feil.

Praktisk eksempel fra elektrikerfaget
Montøren forklarer eier at reset uten diagnose er uakseptabelt, feilsøker med megger og eliminasjon, utbedrer feil, deretter reset og funksjonstest. Dokumenterer — selv under tidspress.

⚠️ Typisk eksamensfelle
«Reset 3 ganger — da holder det statistisk» og «bytt RCD — raskere» appellerer til tidspress — begge er feil.

Hvorfor de andre svarene er feil
• Reset er nok — RCD er selvtestet — Reset alene er aldri nok — RCD testknapp er selvtest av vern, ikke feilsøk av jordfeil.
• Reset 3 ganger — da holder det statistisk — Gjentatt reset uten feilsøk er farlig — statistikk erstatter ikke diagnose.
• Bytt RCD — raskere enn feilsøk — Bytte RCD er raskere men løser ikke lekkasje — ny RCD vil også trippe.

Huskeregel
RCD trippet → finn årsak (isolasjon/PE/eliminasjon) før reset. Aldri reset alene under press.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: eier vil bare resette under tidspress. Kandidaten skal avvise reset uten feilsøk.
• Ord som avslører riktig svar: «reset uten feilsøk farlig», «finn årsak», «isolasjon/PE/eliminasjon», «L6 #8» er fasitmarkører.
• Distraktorer som ofte lurer: Reset 3 ganger og RCD-byttet for hastighet er klassiske feil.
• Slik eliminerer du feil svar: Steg 1: Tripping = feil finnes. Steg 2: Strikk reset alene og «3 ganger». Steg 3: Strikk RCD-byttet for hastighet. Steg 4: Velg feilsøk først.

Teorikobling
Målefeil og eksamensfeller (maaling-feilsoking/malefeil-eksamen)
THEORY_MAALING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M38","sort_in_lesson":4,"question_id":"M38","micro_lesson":{"correct_answer":"Reset uten feilsøk er **farlig** — **finn årsak** med **isolasjon/PE/eliminasjon** først","why_correct":"Reset uten feilsøk er farlig — gjentatt tripping, uadressert jordfeil og brannrisiko. RCD indikerer feil som må finnes med isolasjon, PE-kontinuitet og eliminasjon før normal drift gjenopptas. Kundepress endrer ikke faglig plikt.","concept":"L6 #8: reset uten feilsøk er eksamensfelle og praksisfelle. RCD er indikator — ikke «bare reset og glem». Jordfeil kan eskalere. FEL krever forsvarlig anlegg — reset maskerer feil.","practical":"Montøren forklarer eier at reset uten diagnose er uakseptabelt, feilsøker med megger og eliminasjon, utbedrer feil, deretter reset og funksjonstest. Dokumenterer — selv under tidspress.","exam_trap":"«Reset 3 ganger — da holder det statistisk» og «bytt RCD — raskere» appellerer til tidspress — begge er feil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Reset er nok — RCD er selvtestet","reason":"Reset alene er aldri nok — RCD testknapp er selvtest av vern, ikke feilsøk av jordfeil."},{"option_text":"Reset 3 ganger — da holder det statistisk","reason":"Gjentatt reset uten feilsøk er farlig — statistikk erstatter ikke diagnose."},{"option_text":"Bytt RCD — raskere enn feilsøk","reason":"Bytte RCD er raskere men løser ikke lekkasje — ny RCD vil også trippe."}],"rule":"RCD trippet → finn årsak (isolasjon/PE/eliminasjon) før reset. Aldri reset alene under press.","exam_strategy":{"look_for":"Scenario: eier vil bare resette under tidspress. Kandidaten skal avvise reset uten feilsøk.","keywords":"«reset uten feilsøk farlig», «finn årsak», «isolasjon/PE/eliminasjon», «L6 #8» er fasitmarkører.","traps":"Reset 3 ganger og RCD-byttet for hastighet er klassiske feil.","elimination":"Steg 1: Tripping = feil finnes. Steg 2: Strikk reset alene og «3 ganger». Steg 3: Strikk RCD-byttet for hastighet. Steg 4: Velg feilsøk først."},"theory":{"lesson_slug":"maaling-feilsoking/malefeil-eksamen","lesson_title":"Målefeil og eksamensfeller","theory_ref":"THEORY_MAALING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/malefeil-eksamen/M38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/malefeil-eksamen/M38 (M38)';
  END IF;

  -- maaling-feilsoking/malefeil-eksamen/M39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Regn Zs og sammenlign med tabell 41A** — jording/vern-dimensjonering, ikke første feilsøkingssteg her

Hvorfor riktig svar er riktig
Eksamensspørsmål om tripping på kjøkkenkurs — hvilken første handling hører IKKE hjemme i måling/feilsøking-modulen. «Regn Zs og sammenlign med tabell 41A» er jording/vern-dimensjonering — ikke standard første feilsøkingssteg her. Strømtang, megger L–PE og PE-kontinuitet er modulens kjerneverktøy ved praktisk feilsøking.

Hva konseptet betyr
Modulgrense L6: Zs-tabell og B/C/D-valg hører til jording/vern-modul. Feilsøking starter med symptom, instrumentvalg (tang, megger, kontinuitet), eliminasjon — ikke loop impedance-beregning som første steg ved tripping.

Praktisk eksempel fra elektrikerfaget
Ved kjøkken-tripping starter montøren med strømtang for overlast, megger ved RCD-tripping og PE-kontinuitet ved «prikk». Zs kan måles senere i verifikasjon — ikke som første feilsøkingshandling i denne modulens kontekst.

⚠️ Typisk eksamensfelle
Zs høres faglig ut og velges fordi «jord» er i temaet — men modulgrense ekskluderer det som første steg her.

Hvorfor de andre svarene er feil
• Strømtang for overlast — Strømtang for overlast er riktig første handling i modulen — ikke «hører ikke hjemme».
• Megger L–PE ved RCD-tripping — Megger L–PE ved RCD-tripping er kjernemetode — hører hjemme.
• PE-kontinuitet ved «prikk» — PE-kontinuitet ved «prikk» er modulens tema — hører hjemme.

Huskeregel
Modulgrense: Zs-tabell = jording/vern. Feilsøking her = tang/megger/PE/eliminasjon.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spør hvilken handling IKKE hører hjemme — modulgrense mot Zs-beregning.
• Ord som avslører riktig svar: «hører ikke hjemme», «regn Zs tabell 41A», «jording/vern-dimensjonering», «modulgrense L6» er markører.
• Distraktorer som ofte lurer: Velge tang/megger/PE fordi de høres riktige ut — spørsmålet ber om unntaket.
• Slik eliminerer du feil svar: Steg 1: «IKKE hjemme» = finn jording-modul-tema. Steg 2: Zs-tabell = jording. Steg 3: Tang, megger, PE = denne modulen. Steg 4: Velg Zs-beregning.

Teorikobling
Målefeil og eksamensfeller (maaling-feilsoking/malefeil-eksamen)
THEORY_MAALING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M39","sort_in_lesson":5,"question_id":"M39","micro_lesson":{"correct_answer":"**Regn Zs og sammenlign med tabell 41A** — jording/vern-dimensjonering, ikke første feilsøkingssteg her","why_correct":"Eksamensspørsmål om tripping på kjøkkenkurs — hvilken første handling hører IKKE hjemme i måling/feilsøking-modulen. «Regn Zs og sammenlign med tabell 41A» er jording/vern-dimensjonering — ikke standard første feilsøkingssteg her. Strømtang, megger L–PE og PE-kontinuitet er modulens kjerneverktøy ved praktisk feilsøking.","concept":"Modulgrense L6: Zs-tabell og B/C/D-valg hører til jording/vern-modul. Feilsøking starter med symptom, instrumentvalg (tang, megger, kontinuitet), eliminasjon — ikke loop impedance-beregning som første steg ved tripping.","practical":"Ved kjøkken-tripping starter montøren med strømtang for overlast, megger ved RCD-tripping og PE-kontinuitet ved «prikk». Zs kan måles senere i verifikasjon — ikke som første feilsøkingshandling i denne modulens kontekst.","exam_trap":"Zs høres faglig ut og velges fordi «jord» er i temaet — men modulgrense ekskluderer det som første steg her.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Strømtang for overlast","reason":"Strømtang for overlast er riktig første handling i modulen — ikke «hører ikke hjemme»."},{"option_text":"Megger L–PE ved RCD-tripping","reason":"Megger L–PE ved RCD-tripping er kjernemetode — hører hjemme."},{"option_text":"PE-kontinuitet ved «prikk»","reason":"PE-kontinuitet ved «prikk» er modulens tema — hører hjemme."}],"rule":"Modulgrense: Zs-tabell = jording/vern. Feilsøking her = tang/megger/PE/eliminasjon.","exam_strategy":{"look_for":"Spør hvilken handling IKKE hører hjemme — modulgrense mot Zs-beregning.","keywords":"«hører ikke hjemme», «regn Zs tabell 41A», «jording/vern-dimensjonering», «modulgrense L6» er markører.","traps":"Velge tang/megger/PE fordi de høres riktige ut — spørsmålet ber om unntaket.","elimination":"Steg 1: «IKKE hjemme» = finn jording-modul-tema. Steg 2: Zs-tabell = jording. Steg 3: Tang, megger, PE = denne modulen. Steg 4: Velg Zs-beregning."},"theory":{"lesson_slug":"maaling-feilsoking/malefeil-eksamen","lesson_title":"Målefeil og eksamensfeller","theory_ref":"THEORY_MAALING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/malefeil-eksamen/M39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/malefeil-eksamen/M39 (M39)';
  END IF;

  -- maaling-feilsoking/malefeil-eksamen/M40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Symptom → instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter**

Hvorfor riktig svar er riktig
Under tidspress på eksamen: beste rekkefølge før probene settes på ukjent feil i tavle er systematikk — symptom → riktig instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter. L6 fem-stegs sjekkliste slår gjetting og tilfeldig måling.

Hva konseptet betyr
Eksamen tester prosess, ikke bare enkeltmåling. Ukjent feil krever: forstå symptom, velg instrument, vurder sikkerhet (CAT III for tavle, avspenning ved inngrep), deretter mål med dokumentasjon. Megger live, vernbytte først, og tilfeldig måling er farlige/feil.

Praktisk eksempel fra elektrikerfaget
Kandidaten leser scenario, identifiserer symptom (f.eks. vern ut), velger U-modus for spenning eller tang for strøm avhengig av hypotese, sjekker CAT III, noterer verdier. Ved inngrep: avspenning og spenningsprøver først.

⚠️ Typisk eksamensfelle
«Mål alt tilfeldig — tid spart» og «start med megger live» er feller under tidspress — systematikk er raskere på eksamen.

Hvorfor de andre svarene er feil
• Mål alt tilfeldig — tid spart — Tilfeldig måling gir kaos og farlige feil — systematikk er effektiv under tidspress.
• Start med megger live — Megger live i tavle er livsfarlig — aldri startpunkt.
• Bytt vern først — så mål — Bytt vern først uten diagnose er symptombehandling — feil rekkefølge.

Huskeregel
Eksamen/tavle: symptom → instrument → sikkerhet (CAT/avspenning) → mål og noter.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om beste målerutine-rekkefølge under tidspress i tavle. Kandidaten skal velge L6 systematikk.
• Ord som avslører riktig svar: «symptom → instrument → sikkerhet → mål og noter», «5-stegs sjekkliste», «CAT avspenning», «systematikk» er fasitmarkører.
• Distraktorer som ofte lurer: Tilfeldig måling, megger live, og vernbytte først er klassiske feil under tidspress.
• Slik eliminerer du feil svar: Steg 1: Tavle + ukjent feil → systematikk. Steg 2: Strikk tilfeldig og megger live. Steg 3: Strikk vernbytte først. Steg 4: Velg symptom-instrument-sikkerhet-mål.

Teorikobling
Målefeil og eksamensfeller (maaling-feilsoking/malefeil-eksamen)
THEORY_MAALING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"maaling-feilsoking","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"maaling-feilsoking/malefeil-eksamen/M40","sort_in_lesson":6,"question_id":"M40","micro_lesson":{"correct_answer":"**Symptom → instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter**","why_correct":"Under tidspress på eksamen: beste rekkefølge før probene settes på ukjent feil i tavle er systematikk — symptom → riktig instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter. L6 fem-stegs sjekkliste slår gjetting og tilfeldig måling.","concept":"Eksamen tester prosess, ikke bare enkeltmåling. Ukjent feil krever: forstå symptom, velg instrument, vurder sikkerhet (CAT III for tavle, avspenning ved inngrep), deretter mål med dokumentasjon. Megger live, vernbytte først, og tilfeldig måling er farlige/feil.","practical":"Kandidaten leser scenario, identifiserer symptom (f.eks. vern ut), velger U-modus for spenning eller tang for strøm avhengig av hypotese, sjekker CAT III, noterer verdier. Ved inngrep: avspenning og spenningsprøver først.","exam_trap":"«Mål alt tilfeldig — tid spart» og «start med megger live» er feller under tidspress — systematikk er raskere på eksamen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Mål alt tilfeldig — tid spart","reason":"Tilfeldig måling gir kaos og farlige feil — systematikk er effektiv under tidspress."},{"option_text":"Start med megger live","reason":"Megger live i tavle er livsfarlig — aldri startpunkt."},{"option_text":"Bytt vern først — så mål","reason":"Bytt vern først uten diagnose er symptombehandling — feil rekkefølge."}],"rule":"Eksamen/tavle: symptom → instrument → sikkerhet (CAT/avspenning) → mål og noter.","exam_strategy":{"look_for":"Spørsmål om beste målerutine-rekkefølge under tidspress i tavle. Kandidaten skal velge L6 systematikk.","keywords":"«symptom → instrument → sikkerhet → mål og noter», «5-stegs sjekkliste», «CAT avspenning», «systematikk» er fasitmarkører.","traps":"Tilfeldig måling, megger live, og vernbytte først er klassiske feil under tidspress.","elimination":"Steg 1: Tavle + ukjent feil → systematikk. Steg 2: Strikk tilfeldig og megger live. Steg 3: Strikk vernbytte først. Steg 4: Velg symptom-instrument-sikkerhet-mål."},"theory":{"lesson_slug":"maaling-feilsoking/malefeil-eksamen","lesson_title":"Målefeil og eksamensfeller","theory_ref":"THEORY_MAALING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'maaling-feilsoking/malefeil-eksamen/M40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key maaling-feilsoking/malefeil-eksamen/M40 (M40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'maaling-feilsoking'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v1
FROM public.questions
WHERE metadata->>'explanation_version' = '2.0.0'
  AND metadata->>'module_slug' = 'maaling-feilsoking';
-- Expected: 40