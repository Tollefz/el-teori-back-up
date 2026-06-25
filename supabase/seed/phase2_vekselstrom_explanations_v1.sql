-- Phase 2 Vekselstrøm micro-lesson explanations v1 (source V2 · explanation_version 2.0.0)
-- Run AFTER phase2_vekselstrom_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_vekselstrom_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- vekselstrom-effekt/strom-spenning-effekt/VS01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **228 V er RMS (effektivverdi)** — det multimeteret viser ved nett · **325 V ≈ toppverdi** (√2 × RMS), ikke grunnlag for P = U × I

Hvorfor riktig svar er riktig
Norsk nett er vekselstrøm der spenningen svinger mellom pluss og minus rundt null. Multimeteret i AC-modus viser **effektivverdi (RMS)** — den spenningen som gir samme varmeeffekt som en tilsvarende likestrøm på en ren motstand. **228 V** er helt normalt når nominell verdi er 230 V. **325 V** er omtrent toppverdi (228 × √2 ≈ 322 V) og brukes **ikke** når montøren regner strøm eller effekt fra merkeplate. Læreboka viser begge for å forklare sinusbølgen, ikke fordi montøren skal dimensjonere med toppverdi.

Hva konseptet betyr
**RMS (Root Mean Square)** er standardmålet for AC-spenning og -strøm i installasjonsfaget. Det er verdien du leser på instrument, finner på merkeplater og bruker i **P = U × I** for resistiv last. Toppspensning beskriver kurvens maksimum — den er ca. 41 % høyere enn RMS — men den representerer ikke «den virkelige driftsspenningen» for effektberegning. Forståelsen skiller montører som regner riktig vern og kabel fra dem som blander teori om sinusbølge med praktisk dimensjonering.

Praktisk eksempel fra elektrikerfaget
Montøren feilsøker varmtvannsbereder og måler **227 V AC** L–N. Eier peker på lærebokdiagram med **320 V topp** og mener anlegget er «for svakt». Montøren forklarer at berederen er merket **230 V** nettopp fordi produsenten regner med RMS, og at **P = U × I** med 227 V gir korrekt effekt. Hadde han brukt 320 V i regningen, ville beregnet strøm blitt for lav og feil konklusjon om vern og kabel.

⚠️ Typisk eksamensfelle
Kandidater tror **325 V** er «den riktige» nettspenningen fordi den står i boka eller fordi den er høyere. Eksamen tester om du vet at **multimeter og merkeplate = RMS**, og at **√2 × RMS = topp** — aldri omvendt i P-regning.

Hvorfor de andre svarene er feil
• Ja — 325 V er driftsspenningen montøren skal regne med — Toppspensning brukes ikke i montørens effekt- og strømberegning; den er en teoretisk kurveverdi, ikke driftsspenning for P = U × I.
• 228 V betyr at anlegget er DC — DC har konstant spenning uten sinusbølge; 228 V AC L–N på stikk er normalt vekselstrømsnett, ikke batteri.
• RMS gjelder bare trefase — stikk er alltid toppverdi — RMS gjelder **all** AC-måling inkludert enfase stikk; stikk viser RMS, ikke toppverdi.

Huskeregel
Multimeter AC = **RMS** · topp ≈ **RMS × 1,41** — regn alltid med RMS.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål som sammenligner **målt verdi** med **høyere tall fra lærebok** — tenk RMS vs. topp.
• Ord som avslører riktig svar: «multimeter», «effektivverdi», «228 V», «325 V», «P = U × I» peker mot RMS-forklaring.
• Distraktorer som ofte lurer: At høyere tall (325) må være «mer korrekt»; at DC blandes inn; at RMS bare gjelder trefase.
• Slik eliminerer du feil svar: Steg 1: AC stikk = RMS-måling. Steg 2: 325 ≈ √2 × 230 — topp, ikke drift. Steg 3: Strikk DC-tolkning. Steg 4: Velg RMS-forklaringen.

Teorikobling
Strøm, spenning og effekt (vekselstrom-effekt/strom-spenning-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS01","sort_in_lesson":1,"question_id":"VS01","micro_lesson":{"correct_answer":"**228 V er RMS (effektivverdi)** — det multimeteret viser ved nett · **325 V ≈ toppverdi** (√2 × RMS), ikke grunnlag for P = U × I","why_correct":"Norsk nett er vekselstrøm der spenningen svinger mellom pluss og minus rundt null. Multimeteret i AC-modus viser **effektivverdi (RMS)** — den spenningen som gir samme varmeeffekt som en tilsvarende likestrøm på en ren motstand. **228 V** er helt normalt når nominell verdi er 230 V. **325 V** er omtrent toppverdi (228 × √2 ≈ 322 V) og brukes **ikke** når montøren regner strøm eller effekt fra merkeplate. Læreboka viser begge for å forklare sinusbølgen, ikke fordi montøren skal dimensjonere med toppverdi.","concept":"**RMS (Root Mean Square)** er standardmålet for AC-spenning og -strøm i installasjonsfaget. Det er verdien du leser på instrument, finner på merkeplater og bruker i **P = U × I** for resistiv last. Toppspensning beskriver kurvens maksimum — den er ca. 41 % høyere enn RMS — men den representerer ikke «den virkelige driftsspenningen» for effektberegning. Forståelsen skiller montører som regner riktig vern og kabel fra dem som blander teori om sinusbølge med praktisk dimensjonering.","practical":"Montøren feilsøker varmtvannsbereder og måler **227 V AC** L–N. Eier peker på lærebokdiagram med **320 V topp** og mener anlegget er «for svakt». Montøren forklarer at berederen er merket **230 V** nettopp fordi produsenten regner med RMS, og at **P = U × I** med 227 V gir korrekt effekt. Hadde han brukt 320 V i regningen, ville beregnet strøm blitt for lav og feil konklusjon om vern og kabel.","exam_trap":"Kandidater tror **325 V** er «den riktige» nettspenningen fordi den står i boka eller fordi den er høyere. Eksamen tester om du vet at **multimeter og merkeplate = RMS**, og at **√2 × RMS = topp** — aldri omvendt i P-regning.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ja — 325 V er driftsspenningen montøren skal regne med","reason":"Toppspensning brukes ikke i montørens effekt- og strømberegning; den er en teoretisk kurveverdi, ikke driftsspenning for P = U × I."},{"option_text":"228 V betyr at anlegget er DC","reason":"DC har konstant spenning uten sinusbølge; 228 V AC L–N på stikk er normalt vekselstrømsnett, ikke batteri."},{"option_text":"RMS gjelder bare trefase — stikk er alltid toppverdi","reason":"RMS gjelder **all** AC-måling inkludert enfase stikk; stikk viser RMS, ikke toppverdi."}],"rule":"Multimeter AC = **RMS** · topp ≈ **RMS × 1,41** — regn alltid med RMS.","exam_strategy":{"look_for":"Spørsmål som sammenligner **målt verdi** med **høyere tall fra lærebok** — tenk RMS vs. topp.","keywords":"«multimeter», «effektivverdi», «228 V», «325 V», «P = U × I» peker mot RMS-forklaring.","traps":"At høyere tall (325) må være «mer korrekt»; at DC blandes inn; at RMS bare gjelder trefase.","elimination":"Steg 1: AC stikk = RMS-måling. Steg 2: 325 ≈ √2 × 230 — topp, ikke drift. Steg 3: Strikk DC-tolkning. Steg 4: Velg RMS-forklaringen."},"theory":{"lesson_slug":"vekselstrom-effekt/strom-spenning-effekt","lesson_title":"Strøm, spenning og effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/strom-spenning-effekt/VS01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/strom-spenning-effekt/VS01 (VS01)';
  END IF;

  -- vekselstrom-effekt/strom-spenning-effekt/VS02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **I ≈ 12,0 A** — **B16** er riktig In-nivå for dedikert kurs (Ib ≈ 2750/230)

Hvorfor riktig svar er riktig
For resistiv AC-last med cos φ = 1 gjelder **I = P / U**. Med **2750 W** og **230 V** blir Ib = 2750 / 230 ≈ **12,0 A**. Dette er belastningsstrømmen lasten trekker under normal drift. **B16** har nominell strøm **In = 16 A**, som er høyere enn 12,0 A — riktig utgangspunkt for dedikert kurs uten annen last. Oppgaven tester **AC-effektregning**, ikke vernkarakteristikk (B/C-kurver) eller Iz-tabell — men grunnleggende sammenheng mellom effekt, spenning og strøm.

Hva konseptet betyr
**Belastningsstrøm (Ib)** er strømmen en last trekker fra nettet ved merket spenning og effekt. For ren varmelast er beregningen enkel: del effekt på spenning. Montøren bruker dette til å vurdere om eksisterende vern tåler lasten, om ny kurs trengs, og om merkeplate stemmer med planlagt installasjon. Speilovn på bad er typisk **dedikert høyeffektlast** som krever egen kurs — feil strømberegning gir feil vernvalg og potensielt overlast.

Praktisk eksempel fra elektrikerfaget
Elektriker installerer ny **2750 W speilovn** på bad. Han leser merkeplate, regner **12 A**, og legger **egen 1,5 mm² kurs med B16** fra tavle til ovn — ikke deler med stikk på samme vern. Lærlingen foreslår B13 fordi «det er bare bad», men montøren viser at 12 A overstiger B13s **In = 13 A** uten ønskelig margin, og at B16 er standardvalg for denne effektklassen.

⚠️ Typisk eksamensfelle
Kandidater regner feil desimal (f.eks. 2750/230 = 9,5) eller velger **for lite vern** (B10/B13) fordi de glemmer at **In må være større enn Ib**, ikke bare «i nærheten».

Hvorfor de andre svarene er feil
• I ≈ 6,5 A — B10 holder — 6,5 A tilsvarer ca. 1500 W, ikke 2750 W; regnestykket er matematisk feil for denne lasten.
• I ≈ 9,5 A — B13 er nok — 9,5 A gir ca. 2185 W ved 230 V; det dekker ikke 2750 W, og B13 (13 A) ville være for stramt selv om tallet var riktig.
• I ≈ 17,5 A — krever B20 — 17,5 A tilsvarer ca. 4000 W; speilovnen er 2750 W og trenger ikke B20 for Ib alene.

Huskeregel
Resistiv AC: **I = P / U** — speilovn 2750 W → ca. **12 A** → tenk **B16**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Merkeplate med **W og V AC**, cos φ = 1, spørsmål om **strøm og vern-nivå**.
• Ord som avslører riktig svar: «2750 W», «230 V AC», «cos φ = 1», «dedikert kurs» — rene P/U-oppgaver.
• Distraktorer som ofte lurer: For lave strømverdier (6,5/9,5 A); for høy vern (B20) uten regning.
• Slik eliminerer du feil svar: Regn 2750/230 ≈ 12. Sammenlign med In på vern. Strikk alt under 11 A og over 15 A uten regning.

Teorikobling
Strøm, spenning og effekt (vekselstrom-effekt/strom-spenning-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS02","sort_in_lesson":2,"question_id":"VS02","micro_lesson":{"correct_answer":"**I ≈ 12,0 A** — **B16** er riktig In-nivå for dedikert kurs (Ib ≈ 2750/230)","why_correct":"For resistiv AC-last med cos φ = 1 gjelder **I = P / U**. Med **2750 W** og **230 V** blir Ib = 2750 / 230 ≈ **12,0 A**. Dette er belastningsstrømmen lasten trekker under normal drift. **B16** har nominell strøm **In = 16 A**, som er høyere enn 12,0 A — riktig utgangspunkt for dedikert kurs uten annen last. Oppgaven tester **AC-effektregning**, ikke vernkarakteristikk (B/C-kurver) eller Iz-tabell — men grunnleggende sammenheng mellom effekt, spenning og strøm.","concept":"**Belastningsstrøm (Ib)** er strømmen en last trekker fra nettet ved merket spenning og effekt. For ren varmelast er beregningen enkel: del effekt på spenning. Montøren bruker dette til å vurdere om eksisterende vern tåler lasten, om ny kurs trengs, og om merkeplate stemmer med planlagt installasjon. Speilovn på bad er typisk **dedikert høyeffektlast** som krever egen kurs — feil strømberegning gir feil vernvalg og potensielt overlast.","practical":"Elektriker installerer ny **2750 W speilovn** på bad. Han leser merkeplate, regner **12 A**, og legger **egen 1,5 mm² kurs med B16** fra tavle til ovn — ikke deler med stikk på samme vern. Lærlingen foreslår B13 fordi «det er bare bad», men montøren viser at 12 A overstiger B13s **In = 13 A** uten ønskelig margin, og at B16 er standardvalg for denne effektklassen.","exam_trap":"Kandidater regner feil desimal (f.eks. 2750/230 = 9,5) eller velger **for lite vern** (B10/B13) fordi de glemmer at **In må være større enn Ib**, ikke bare «i nærheten».","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"I ≈ 6,5 A — B10 holder","reason":"6,5 A tilsvarer ca. 1500 W, ikke 2750 W; regnestykket er matematisk feil for denne lasten."},{"option_text":"I ≈ 9,5 A — B13 er nok","reason":"9,5 A gir ca. 2185 W ved 230 V; det dekker ikke 2750 W, og B13 (13 A) ville være for stramt selv om tallet var riktig."},{"option_text":"I ≈ 17,5 A — krever B20","reason":"17,5 A tilsvarer ca. 4000 W; speilovnen er 2750 W og trenger ikke B20 for Ib alene."}],"rule":"Resistiv AC: **I = P / U** — speilovn 2750 W → ca. **12 A** → tenk **B16**.","exam_strategy":{"look_for":"Merkeplate med **W og V AC**, cos φ = 1, spørsmål om **strøm og vern-nivå**.","keywords":"«2750 W», «230 V AC», «cos φ = 1», «dedikert kurs» — rene P/U-oppgaver.","traps":"For lave strømverdier (6,5/9,5 A); for høy vern (B20) uten regning.","elimination":"Regn 2750/230 ≈ 12. Sammenlign med In på vern. Strikk alt under 11 A og over 15 A uten regning."},"theory":{"lesson_slug":"vekselstrom-effekt/strom-spenning-effekt","lesson_title":"Strøm, spenning og effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/strom-spenning-effekt/VS02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/strom-spenning-effekt/VS02 (VS02)';
  END IF;

  -- vekselstrom-effekt/strom-spenning-effekt/VS03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **230 V nett er AC (50 Hz)** · **24 V batteri/solcelle er DC** — **ulike felt, ulike formler/kontekst** for sikker jobb

Hvorfor riktig svar er riktig
**230 V fordelingsnett** er vekselstrøm med **50 Hz** — spenning og strøm skifter retning, og multimeteret må stå i **AC-modus**. **24 V solcelle/batteri** er likestrøm — konstant polaritet, **DC-modus** på måler, og helt andre sikkerhetsrutiner (lavere spenning, men likevel riktig avkobling). Ohms lov gjelder begge, men **konteksten** er ulik: nett krever vern, jord, FSE for lavspenning; styring krever riktig polaritet, sikring i DC-krets. Lærlingens påstand om «samme regler» overser dette grunnleggende skillet.

Hva konseptet betyr
**AC vs. DC** er første klassifisering montøren gjør i felt. Vekselstrøm dominerer i norske installasjoner fordi nettet er AC — enkelt å transformere, drive motorer og fordele energi. Likestrøm finnes i styring, sol, batteri og elektronikk. Samme symbol **V** (volt) skjuler at **målemetode, farevurdering og typiske formler** (med cos φ, RMS, frekvens) gjelder ulikt. På ELE3030 skal kandidaten **gjenkjenne felt** før regning.

Praktisk eksempel fra elektrikerfaget
Montøren kobler **230 V varmekabel** i bad og **24 V DC reléstyring** fra solcelle inverter samme dag. For varmekabel: AC-modus, L–N, vern av, FSE rutiner for 230 V. For styring: DC-modus, polaritet, egen DC-sikring — **aldri** måle 230 V AC med DC-innstilling. Lærlingen som «bruker samme regler» risikerer feil måling og undervurderer 230 V nett som **hovedfarer** i oppdraget.

⚠️ Typisk eksamensfelle
«Ohms lov er identisk» — sant som formel, men **distraktoren** skjuler at oppgaven tester **felt og sikker kontekst**, ikke ren algebra. Eksamen vil ofte ha **12 V/24 V DC** som distraktor når scenario er **stikkontakt**.

Hvorfor de andre svarene er feil
• Ja — Ohms lov er identisk uten hensyn til AC/DC — Formelen U = I × R gjelder, men **måling, sikkerhet og effektformler** (RMS, cos φ) er ikke «identiske regler» i montasje.
• 24 V er farligere enn 230 V fordi det er likstrøm — Farlighet avhenger av spenning, strøm, kroppsmotstand og forhold — 230 V AC nett er **langt mer kritisk** i installasjonsfaget enn 24 V styring.
• Styrespenning kan måles med samme **P = U × I** uten å lese merkeplate — Merkeplate og systemtype (AC/DC) må alltid avklares før måling og regning; blind P = UI uten kontekst er faglig feil.

Huskeregel
**Stikk = AC 230 V** · **Batteri/sol = DC** — les system før regning.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med **to ulike system** (nett vs. batteri) — oppgaven tester klassifisering, ikke regning.
• Ord som avslører riktig svar: «230 V AC», «50 Hz», «24 V DC», «solcelle», «samme dag» — ulik kontekst.
• Distraktorer som ofte lurer: «Ohms lov identisk» (delvis sant, feil svar); DC farligere enn AC uten kontekst.
• Slik eliminerer du feil svar: Steg 1: Hvilke system? Steg 2: AC nett vs. DC styring. Steg 3: Strikk ren formel-svar uten felt. Steg 4: Velg svar med begge systemtyper nevnt.

Teorikobling
Strøm, spenning og effekt (vekselstrom-effekt/strom-spenning-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS03","sort_in_lesson":3,"question_id":"VS03","micro_lesson":{"correct_answer":"**230 V nett er AC (50 Hz)** · **24 V batteri/solcelle er DC** — **ulike felt, ulike formler/kontekst** for sikker jobb","why_correct":"**230 V fordelingsnett** er vekselstrøm med **50 Hz** — spenning og strøm skifter retning, og multimeteret må stå i **AC-modus**. **24 V solcelle/batteri** er likestrøm — konstant polaritet, **DC-modus** på måler, og helt andre sikkerhetsrutiner (lavere spenning, men likevel riktig avkobling). Ohms lov gjelder begge, men **konteksten** er ulik: nett krever vern, jord, FSE for lavspenning; styring krever riktig polaritet, sikring i DC-krets. Lærlingens påstand om «samme regler» overser dette grunnleggende skillet.","concept":"**AC vs. DC** er første klassifisering montøren gjør i felt. Vekselstrøm dominerer i norske installasjoner fordi nettet er AC — enkelt å transformere, drive motorer og fordele energi. Likestrøm finnes i styring, sol, batteri og elektronikk. Samme symbol **V** (volt) skjuler at **målemetode, farevurdering og typiske formler** (med cos φ, RMS, frekvens) gjelder ulikt. På ELE3030 skal kandidaten **gjenkjenne felt** før regning.","practical":"Montøren kobler **230 V varmekabel** i bad og **24 V DC reléstyring** fra solcelle inverter samme dag. For varmekabel: AC-modus, L–N, vern av, FSE rutiner for 230 V. For styring: DC-modus, polaritet, egen DC-sikring — **aldri** måle 230 V AC med DC-innstilling. Lærlingen som «bruker samme regler» risikerer feil måling og undervurderer 230 V nett som **hovedfarer** i oppdraget.","exam_trap":"«Ohms lov er identisk» — sant som formel, men **distraktoren** skjuler at oppgaven tester **felt og sikker kontekst**, ikke ren algebra. Eksamen vil ofte ha **12 V/24 V DC** som distraktor når scenario er **stikkontakt**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ja — Ohms lov er identisk uten hensyn til AC/DC","reason":"Formelen U = I × R gjelder, men **måling, sikkerhet og effektformler** (RMS, cos φ) er ikke «identiske regler» i montasje."},{"option_text":"24 V er farligere enn 230 V fordi det er likstrøm","reason":"Farlighet avhenger av spenning, strøm, kroppsmotstand og forhold — 230 V AC nett er **langt mer kritisk** i installasjonsfaget enn 24 V styring."},{"option_text":"Styrespenning kan måles med samme **P = U × I** uten å lese merkeplate","reason":"Merkeplate og systemtype (AC/DC) må alltid avklares før måling og regning; blind P = UI uten kontekst er faglig feil."}],"rule":"**Stikk = AC 230 V** · **Batteri/sol = DC** — les system før regning.","exam_strategy":{"look_for":"Scenario med **to ulike system** (nett vs. batteri) — oppgaven tester klassifisering, ikke regning.","keywords":"«230 V AC», «50 Hz», «24 V DC», «solcelle», «samme dag» — ulik kontekst.","traps":"«Ohms lov identisk» (delvis sant, feil svar); DC farligere enn AC uten kontekst.","elimination":"Steg 1: Hvilke system? Steg 2: AC nett vs. DC styring. Steg 3: Strikk ren formel-svar uten felt. Steg 4: Velg svar med begge systemtyper nevnt."},"theory":{"lesson_slug":"vekselstrom-effekt/strom-spenning-effekt","lesson_title":"Strøm, spenning og effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/strom-spenning-effekt/VS03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/strom-spenning-effekt/VS03 (VS03)';
  END IF;

  -- vekselstrom-effekt/strom-spenning-effekt/VS04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **P ≈ 2736 W** (228 × 12) — noe under merkeplate pga. målt U

Hvorfor riktig svar er riktig
For **resistiv varmelast** (varmtvannsbereder) er cos φ ≈ **1**, og **P = U × I** med **RMS-verdier** gir øyeblikks effekt. **228 V × 12 A = 2736 W** — noe lavere enn merkeplate **3000 W** fordi merkeplate forutsetter **230 V nominelt**, mens målt spenning er 228 V. Dette er normal variasjon i nett og ikke tegn på feil formel. Montøren bruker **målte verdier** for å vurdere faktisk drift, ikke bare merkeplate.

Hva konseptet betyr
**Effektberegning fra måling** kobler instrumentavlesning til fysisk ytelse. Varmtvannsbereder omdanner elektrisk effekt nesten 100 % til varme — cos φ er irrelevant i praksis (≈ 1). Når U er litt under nominelt, faller P proporsjonalt fordi motstanden i elementet er fast og I følger U. Forståelsen skiller **merkeplate (nominell)** fra **målt drift (faktisk)** — viktig ved feilsøking og energivurdering.

Praktisk eksempel fra elektrikerfaget
Service på **3000 W bereder**: montøren klemmer tangamperemeter og måler **228 V** og **12 A** samtidig. Han regner **2736 W** og konkluderer at berederen yter normalt — avviket fra 3000 W skyldes nettspenning, ikke defekt element. Eier som forventer «alltid 3000 W» får forklaring om nominell vs. målt verdi. Feilaktig å insistere på 3000 W uansett måling ville skjult reell diagnose.

⚠️ Typisk eksamensfelle
Kandidater velger **P = 3000 W uansett måling** fordi merkeplate «bestemmer» effekten, eller krever **cos φ** på ren varmelast der cos φ ≈ 1.

Hvorfor de andre svarene er feil
• P = 3000 W uansett måling — Merkeplate er nominell referanse; **målt U og I** gir faktisk effekt under drift, som kan avvike noe.
• P = 228 / 12 ≈ 19 W — Dette deler spenning på strøm i stedet for å multiplisere; P = U × I, ikke U / I.
• P kan ikke beregnes uten cos φ på varmebereder — Varmebereder er resistiv last med cos φ ≈ 1; P = U × I er fullt gyldig uten ekstra cos φ-ledd.

Huskeregel
Varmebereder/ovn: **P = U × I** med målt RMS — cos φ ≈ 1.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Målte **U og I** gitt, varmelast — multipliser, ikke slå opp merkeplate blindt.
• Ord som avslører riktig svar: «varmtvannsbereder», «228 V AC», «12 A», «beregnet effekt».
• Distraktorer som ofte lurer: Merkeplate over måling; cos φ på ren varme; U/I i stedet for U×I.
• Slik eliminerer du feil svar: Regn 228 × 12. Strikk 19 W (feil operasjon). Strikk cos φ-krav på ovn. Sammenlign med 3000 W som nominell, ikke målt.

Teorikobling
Strøm, spenning og effekt (vekselstrom-effekt/strom-spenning-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS04","sort_in_lesson":4,"question_id":"VS04","micro_lesson":{"correct_answer":"**P ≈ 2736 W** (228 × 12) — noe under merkeplate pga. målt U","why_correct":"For **resistiv varmelast** (varmtvannsbereder) er cos φ ≈ **1**, og **P = U × I** med **RMS-verdier** gir øyeblikks effekt. **228 V × 12 A = 2736 W** — noe lavere enn merkeplate **3000 W** fordi merkeplate forutsetter **230 V nominelt**, mens målt spenning er 228 V. Dette er normal variasjon i nett og ikke tegn på feil formel. Montøren bruker **målte verdier** for å vurdere faktisk drift, ikke bare merkeplate.","concept":"**Effektberegning fra måling** kobler instrumentavlesning til fysisk ytelse. Varmtvannsbereder omdanner elektrisk effekt nesten 100 % til varme — cos φ er irrelevant i praksis (≈ 1). Når U er litt under nominelt, faller P proporsjonalt fordi motstanden i elementet er fast og I følger U. Forståelsen skiller **merkeplate (nominell)** fra **målt drift (faktisk)** — viktig ved feilsøking og energivurdering.","practical":"Service på **3000 W bereder**: montøren klemmer tangamperemeter og måler **228 V** og **12 A** samtidig. Han regner **2736 W** og konkluderer at berederen yter normalt — avviket fra 3000 W skyldes nettspenning, ikke defekt element. Eier som forventer «alltid 3000 W» får forklaring om nominell vs. målt verdi. Feilaktig å insistere på 3000 W uansett måling ville skjult reell diagnose.","exam_trap":"Kandidater velger **P = 3000 W uansett måling** fordi merkeplate «bestemmer» effekten, eller krever **cos φ** på ren varmelast der cos φ ≈ 1.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"P = 3000 W uansett måling","reason":"Merkeplate er nominell referanse; **målt U og I** gir faktisk effekt under drift, som kan avvike noe."},{"option_text":"P = 228 / 12 ≈ 19 W","reason":"Dette deler spenning på strøm i stedet for å multiplisere; P = U × I, ikke U / I."},{"option_text":"P kan ikke beregnes uten cos φ på varmebereder","reason":"Varmebereder er resistiv last med cos φ ≈ 1; P = U × I er fullt gyldig uten ekstra cos φ-ledd."}],"rule":"Varmebereder/ovn: **P = U × I** med målt RMS — cos φ ≈ 1.","exam_strategy":{"look_for":"Målte **U og I** gitt, varmelast — multipliser, ikke slå opp merkeplate blindt.","keywords":"«varmtvannsbereder», «228 V AC», «12 A», «beregnet effekt».","traps":"Merkeplate over måling; cos φ på ren varme; U/I i stedet for U×I.","elimination":"Regn 228 × 12. Strikk 19 W (feil operasjon). Strikk cos φ-krav på ovn. Sammenlign med 3000 W som nominell, ikke målt."},"theory":{"lesson_slug":"vekselstrom-effekt/strom-spenning-effekt","lesson_title":"Strøm, spenning og effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/strom-spenning-effekt/VS04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/strom-spenning-effekt/VS04 (VS04)';
  END IF;

  -- vekselstrom-effekt/strom-spenning-effekt/VS05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **I ≈ 8,7 A** — **OK** på B16 alene (Ib under In = 16 A)

Hvorfor riktig svar er riktig
**2 kW = 2000 W** resistiv varmefolie på **230 V AC** gir Ib = 2000 / 230 ≈ **8,7 A**. **B16** har **In = 16 A**, som er betydelig høyere enn 8,7 A — lasten kan drives på **egen B16** uten annen stor last på kursen. cos φ = 1 bekrefter enkel P/U-regning. Oppgaven er typisk bad/gulvvarme-vurdering der montøren raskt sjekker om dedikert kurs holder.

Hva konseptet betyr
**Lastvurdering mot vern (Ib vs. In)** er grunnleggende dimensjonering på oversikt: belastningsstrøm må være **under** vernets nominelle strøm med fornuftig margin. Varmefolie er ren resistiv last — enkel å beregne. Feil her gir enten unødvendig tykk kurs og stort vern, eller farlig overlast på for lite vern. Dette er K05-kjerne: **riktig vurdering av strøm og belastning**.

Praktisk eksempel fra elektrikerfaget
Renovering bad: **2000 W varmefolie** skal på egen kurs fra tavle. Montøren regner **8,7 A**, velger **B16 og 1,5 mm²** som standard bad-kurs, og dokumenterer at det er god margin. Eier spør om B10 holder «siden det er under 10 A» — montøren forklarer at B10 (10 A) er for stramt (8,7 A + margin + fremtid), mens B16 er riktig praksis for varmekurs.

⚠️ Typisk eksamensfelle
Kandidater bruker **400 V trefase** på **enfase varmefolie 230 V**, eller regner **17 A** ved å doble/feil dele effekten.

Hvorfor de andre svarene er feil
• I ≈ 17 A — B16 er for lite — 17 A tilsvarer ca. 3900 W ved 230 V; 2 kW gir ca. halvparten — regnestykket er feil.
• I ≈ 4,3 A — B10 er nok — 4,3 A tilsvarer ca. 1000 W; varmefolien er 2000 W, dobbelt så høy effekt.
• Må regne med 400 V fordi anlegget er trefase — Varmefolie på **230 V AC enfase** bruker **L–N 230 V**, ikke 400 V L–L; trefase i fordeling betyr ikke at hver enfase-last bruker 400 V.

Huskeregel
2 kW på 230 V ≈ **8,7 A** — godt innenfor **B16 (16 A)**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: kW-varmelast, **230 V enfase**, cos φ = 1, **B16** — ren Ib/In-vurdering.
• Ord som avslører riktig svar: «2 kW», «egen B16», «ingen annen last», «230 V AC».
• Distraktorer som ofte lurer: 400 V trefase på enfase last; for høy/lav strøm uten regning.
• Slik eliminerer du feil svar: Regn 2000/230 ≈ 8,7. Strikk 400 V (enfase last). Strikk 17 A og 4,3 A. Velg OK på B16.

Teorikobling
Strøm, spenning og effekt (vekselstrom-effekt/strom-spenning-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS05","sort_in_lesson":5,"question_id":"VS05","micro_lesson":{"correct_answer":"**I ≈ 8,7 A** — **OK** på B16 alene (Ib under In = 16 A)","why_correct":"**2 kW = 2000 W** resistiv varmefolie på **230 V AC** gir Ib = 2000 / 230 ≈ **8,7 A**. **B16** har **In = 16 A**, som er betydelig høyere enn 8,7 A — lasten kan drives på **egen B16** uten annen stor last på kursen. cos φ = 1 bekrefter enkel P/U-regning. Oppgaven er typisk bad/gulvvarme-vurdering der montøren raskt sjekker om dedikert kurs holder.","concept":"**Lastvurdering mot vern (Ib vs. In)** er grunnleggende dimensjonering på oversikt: belastningsstrøm må være **under** vernets nominelle strøm med fornuftig margin. Varmefolie er ren resistiv last — enkel å beregne. Feil her gir enten unødvendig tykk kurs og stort vern, eller farlig overlast på for lite vern. Dette er K05-kjerne: **riktig vurdering av strøm og belastning**.","practical":"Renovering bad: **2000 W varmefolie** skal på egen kurs fra tavle. Montøren regner **8,7 A**, velger **B16 og 1,5 mm²** som standard bad-kurs, og dokumenterer at det er god margin. Eier spør om B10 holder «siden det er under 10 A» — montøren forklarer at B10 (10 A) er for stramt (8,7 A + margin + fremtid), mens B16 er riktig praksis for varmekurs.","exam_trap":"Kandidater bruker **400 V trefase** på **enfase varmefolie 230 V**, eller regner **17 A** ved å doble/feil dele effekten.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"I ≈ 17 A — B16 er for lite","reason":"17 A tilsvarer ca. 3900 W ved 230 V; 2 kW gir ca. halvparten — regnestykket er feil."},{"option_text":"I ≈ 4,3 A — B10 er nok","reason":"4,3 A tilsvarer ca. 1000 W; varmefolien er 2000 W, dobbelt så høy effekt."},{"option_text":"Må regne med 400 V fordi anlegget er trefase","reason":"Varmefolie på **230 V AC enfase** bruker **L–N 230 V**, ikke 400 V L–L; trefase i fordeling betyr ikke at hver enfase-last bruker 400 V."}],"rule":"2 kW på 230 V ≈ **8,7 A** — godt innenfor **B16 (16 A)**.","exam_strategy":{"look_for":"kW-varmelast, **230 V enfase**, cos φ = 1, **B16** — ren Ib/In-vurdering.","keywords":"«2 kW», «egen B16», «ingen annen last», «230 V AC».","traps":"400 V trefase på enfase last; for høy/lav strøm uten regning.","elimination":"Regn 2000/230 ≈ 8,7. Strikk 400 V (enfase last). Strikk 17 A og 4,3 A. Velg OK på B16."},"theory":{"lesson_slug":"vekselstrom-effekt/strom-spenning-effekt","lesson_title":"Strøm, spenning og effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/strom-spenning-effekt/VS05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/strom-spenning-effekt/VS05 (VS05)';
  END IF;

  -- vekselstrom-effekt/strom-spenning-effekt/VS06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **0,02 s** (20 ms)

Hvorfor riktig svar er riktig
**Perioden T** er tiden én full sinusbølge bruker — fra null via topp, null, bunn og tilbake. Formelen **T = 1 / f** gir T = 1 / 50 = **0,02 s**, altså **20 millisekunder**. Norsk nett har **50 sykluser per sekund**, ikke 50 sekunder per syklus. Dette er grunnleggende AC-forståelse som skiller frekvens (Hz) fra periode (s).

Hva konseptet betyr
**Frekvens (f)** måler hvor mange fullstendige sykluser per sekund — **Hz = 1/s**. **Periode (T)** er den inverse: hvor lang tid én syklus tar. For montøren forklarer 50 Hz at nettet «skifter retning» 100 ganger per sekund (50 full sykluser), men i resistiv last oppleves det som jevn varme og lys uten flimring (med normal armatur). Forståelse hindrer blanding av **Hz med A (ampere)** eller **V (volt)**.

Praktisk eksempel fra elektrikerfaget
Lærling spør hvorfor **50 Hz** står på merkeplate sammen med 230 V. Montøren forklarer at nettet leverer vekselstrøm som gjentar seg hver **20 ms**, og at motorer og transformatorer er dimensjonert for denne frekvensen. Ved feilsøking av «flimrende lys» tenker montøren frekvens/styring — ikke periode 50 s, som ville vært absurd langsomt nett.

⚠️ Typisk eksamensfelle
Kandidater tror **50 Hz** betyr **50 sekunder** per syklus, eller velger **0,05 s** (1/20) ved å forveksle tall. Husk: **T = 1/f**, ikke f/T.

Hvorfor de andre svarene er feil
• 0,50 s — Tilsvarer 2 Hz (1/0,5); norsk nett er 50 Hz, ikke 2 Hz.
• 0,05 s — Tilsvarer 20 Hz (1/0,05); matematisk feil for 50 Hz.
• 50 s — Dette blander **frekvensverdi (50)** direkte inn som periode uten å invertere; én syklus tar 1/50 s, ikke 50 s.

Huskeregel
**T = 1/f** · 50 Hz → **T = 0,02 s (20 ms)**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «50 Hz» og spørsmål om **periode** — inverter frekvensen.
• Ord som avslører riktig svar: «perioden T», «én full sinussyklus», «50 Hz».
• Distraktorer som ofte lurer: 50 s (bruker tallet 50 feil); 0,05 og 0,50 (feil brøk).
• Slik eliminerer du feil svar: Regn 1/50 = 0,02. Strikk alt som gir annen frekvens (2 Hz, 20 Hz). Velg 20 ms.

Teorikobling
Strøm, spenning og effekt (vekselstrom-effekt/strom-spenning-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS06","sort_in_lesson":6,"question_id":"VS06","micro_lesson":{"correct_answer":"**0,02 s** (20 ms)","why_correct":"**Perioden T** er tiden én full sinusbølge bruker — fra null via topp, null, bunn og tilbake. Formelen **T = 1 / f** gir T = 1 / 50 = **0,02 s**, altså **20 millisekunder**. Norsk nett har **50 sykluser per sekund**, ikke 50 sekunder per syklus. Dette er grunnleggende AC-forståelse som skiller frekvens (Hz) fra periode (s).","concept":"**Frekvens (f)** måler hvor mange fullstendige sykluser per sekund — **Hz = 1/s**. **Periode (T)** er den inverse: hvor lang tid én syklus tar. For montøren forklarer 50 Hz at nettet «skifter retning» 100 ganger per sekund (50 full sykluser), men i resistiv last oppleves det som jevn varme og lys uten flimring (med normal armatur). Forståelse hindrer blanding av **Hz med A (ampere)** eller **V (volt)**.","practical":"Lærling spør hvorfor **50 Hz** står på merkeplate sammen med 230 V. Montøren forklarer at nettet leverer vekselstrøm som gjentar seg hver **20 ms**, og at motorer og transformatorer er dimensjonert for denne frekvensen. Ved feilsøking av «flimrende lys» tenker montøren frekvens/styring — ikke periode 50 s, som ville vært absurd langsomt nett.","exam_trap":"Kandidater tror **50 Hz** betyr **50 sekunder** per syklus, eller velger **0,05 s** (1/20) ved å forveksle tall. Husk: **T = 1/f**, ikke f/T.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"0,50 s","reason":"Tilsvarer 2 Hz (1/0,5); norsk nett er 50 Hz, ikke 2 Hz."},{"option_text":"0,05 s","reason":"Tilsvarer 20 Hz (1/0,05); matematisk feil for 50 Hz."},{"option_text":"50 s","reason":"Dette blander **frekvensverdi (50)** direkte inn som periode uten å invertere; én syklus tar 1/50 s, ikke 50 s."}],"rule":"**T = 1/f** · 50 Hz → **T = 0,02 s (20 ms)**.","exam_strategy":{"look_for":"«50 Hz» og spørsmål om **periode** — inverter frekvensen.","keywords":"«perioden T», «én full sinussyklus», «50 Hz».","traps":"50 s (bruker tallet 50 feil); 0,05 og 0,50 (feil brøk).","elimination":"Regn 1/50 = 0,02. Strikk alt som gir annen frekvens (2 Hz, 20 Hz). Velg 20 ms."},"theory":{"lesson_slug":"vekselstrom-effekt/strom-spenning-effekt","lesson_title":"Strøm, spenning og effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/strom-spenning-effekt/VS06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/strom-spenning-effekt/VS06 (VS06)';
  END IF;

  -- vekselstrom-effekt/strom-spenning-effekt/VS07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **P ≈ U × I** med **RMS-verdier** av U og I

Hvorfor riktig svar er riktig
For **ren motstand** (ovn, varmekabel, glødtråd) er spenning og strøm i fase, og **effektivverdiene (RMS)** av U og I kan brukes direkte i **P = U × I**. Dette gir gjennomsnittlig aktiv effekt — det varmen du faktisk får. Det gjelder **vekselstrøm** likevel som likestrøm for denne lasttypen, fordi RMS allerede «oversetter» sinusbølgen til en praktisk verdi. cos φ ≈ 1, så ingen ekstra faktor trengs.

Hva konseptet betyr
**Resistiv AC-last** omdanner elektrisk energi til varme uten vesentlig magnetisk lagring. Montøren møter dette daglig: panelovner, beredere, varmekabler. **RMS-grunnlaget** betyr at multimeterets 230 V og tangens 10 A gir P ≈ 2300 W — uten å tenke på toppverdi eller retningsskifte. Dette er broen mellom AC-teori og praktisk dimensjonering som Phase 2 bygger på Phase 1.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer **gulvvarmekabel 1500 W** på 230 V: I = 1500/230 ≈ 6,5 A, cos φ = 1 antatt. Han bruker **RMS-måling** på ferdig anlegg for å verifisere — ikke toppverdi 325 V. Lærling som tror «effekten er null halve tiden» får forklaring om at varmeintegrasjon over sinusbølgen gir jevn avgivelse ved RMS-regning.

⚠️ Typisk eksamensfelle
«P = U × I gjelder bare DC» — Phase 1-nivå feil; på ELE3030 skal kandidaten vite at **RMS gjør P = UI gyldig for resistiv AC**.

Hvorfor de andre svarene er feil
• P = U × I gjelder bare likestrøm — For resistiv AC med RMS er P = U × I fullt gyldig; det er standard montørregning for ovner.
• Toppspensning skal brukes i P-beregning — Toppspensning (~325 V) brukes ikke i effektberegning; RMS (230 V) er grunnlaget.
• 50 Hz betyr at effekten er null halve tiden — Spenning passerer null, men **effekt (varme)** i resistiv last er ikke «av halve tiden» slik brukeren opplever det; RMS-modellen gir riktig gjennomsnittlig P.

Huskeregel
Resistiv AC: **P = U × I med RMS** — cos φ ≈ 1, ikke toppverdi.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «resistiv AC-last», «ovn», «varmekabel», «P = U × I».
• Ord som avslører riktig svar: «RMS», «effektivverdi», «cos φ ≈ 1».
• Distraktorer som ofte lurer: «bare DC»; toppverdi 325 V; «null halve tiden».
• Slik eliminerer du feil svar: Resistiv AC + RMS → P ≈ U × I uten ekstra faktor.

Teorikobling
Strøm, spenning og effekt (vekselstrom-effekt/strom-spenning-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/strom-spenning-effekt/VS07","sort_in_lesson":7,"question_id":"VS07","micro_lesson":{"correct_answer":"**P ≈ U × I** med **RMS-verdier** av U og I","why_correct":"For **ren motstand** (ovn, varmekabel, glødtråd) er spenning og strøm i fase, og **effektivverdiene (RMS)** av U og I kan brukes direkte i **P = U × I**. Dette gir gjennomsnittlig aktiv effekt — det varmen du faktisk får. Det gjelder **vekselstrøm** likevel som likestrøm for denne lasttypen, fordi RMS allerede «oversetter» sinusbølgen til en praktisk verdi. cos φ ≈ 1, så ingen ekstra faktor trengs.","concept":"**Resistiv AC-last** omdanner elektrisk energi til varme uten vesentlig magnetisk lagring. Montøren møter dette daglig: panelovner, beredere, varmekabler. **RMS-grunnlaget** betyr at multimeterets 230 V og tangens 10 A gir P ≈ 2300 W — uten å tenke på toppverdi eller retningsskifte. Dette er broen mellom AC-teori og praktisk dimensjonering som Phase 2 bygger på Phase 1.","practical":"Montøren dimensjonerer **gulvvarmekabel 1500 W** på 230 V: I = 1500/230 ≈ 6,5 A, cos φ = 1 antatt. Han bruker **RMS-måling** på ferdig anlegg for å verifisere — ikke toppverdi 325 V. Lærling som tror «effekten er null halve tiden» får forklaring om at varmeintegrasjon over sinusbølgen gir jevn avgivelse ved RMS-regning.","exam_trap":"«P = U × I gjelder bare DC» — Phase 1-nivå feil; på ELE3030 skal kandidaten vite at **RMS gjør P = UI gyldig for resistiv AC**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"P = U × I gjelder bare likestrøm","reason":"For resistiv AC med RMS er P = U × I fullt gyldig; det er standard montørregning for ovner."},{"option_text":"Toppspensning skal brukes i P-beregning","reason":"Toppspensning (~325 V) brukes ikke i effektberegning; RMS (230 V) er grunnlaget."},{"option_text":"50 Hz betyr at effekten er null halve tiden","reason":"Spenning passerer null, men **effekt (varme)** i resistiv last er ikke «av halve tiden» slik brukeren opplever det; RMS-modellen gir riktig gjennomsnittlig P."}],"rule":"Resistiv AC: **P = U × I med RMS** — cos φ ≈ 1, ikke toppverdi.","exam_strategy":{"look_for":"«resistiv AC-last», «ovn», «varmekabel», «P = U × I».","keywords":"«RMS», «effektivverdi», «cos φ ≈ 1».","traps":"«bare DC»; toppverdi 325 V; «null halve tiden».","elimination":"Resistiv AC + RMS → P ≈ U × I uten ekstra faktor."},"theory":{"lesson_slug":"vekselstrom-effekt/strom-spenning-effekt","lesson_title":"Strøm, spenning og effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/strom-spenning-effekt/VS07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/strom-spenning-effekt/VS07 (VS07)';
  END IF;

  -- vekselstrom-effekt/ohms-lov-praksis/VS08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Spenningsfall i kurs** — ovn trolig OK · sjekk kabeldimensjon og klemmer

Hvorfor riktig svar er riktig
**230 V ved tavle** og **218 V ved ovn** under samme last tyder på **spenningsfall** i kabel og tilkoblinger — typisk ved **lang kurs (25 m)** og **1,5 mm²**. Strøm **12,4 A** og beregnet P ≈ 2700 W stemmer med redusert spenning ved ovn, mens **merkeplate-R ≈ 17,6 Ω** (fra U²/P) er **fast referanse** for elementet. Ovnen er sannsynligvis **OK**; problemet er **kretsen**, ikke nødvendigvis defekt varmeelement. Neste steg: sjekk dimensjon, klemmer og spenningsfall — ikke bytte ovn uten grunn.

Hva konseptet betyr
**Spenningsfall** oppstår når strøm går gjennom motstand i kabel, skruer og kontakter — spenningen ved last blir lavere enn ved kilden. Symptom: «ovn varmer dårlig» med normal tavle-spenning. Ohms lov kobler lavere U ved fast R til lavere I og P. Montøren skiller **lastfeil** fra **installasjonsfeil** ved å sammenligne målepunkter under **last**, ikke ulastet.

Praktisk eksempel fra elektrikerfaget
Garasjeoppdrag: eier klager på **svak varme** fra 3000 W ovn. Montøren måler **230 V ved tavle** og **218 V ved ovn** med ovn på. Han regner spenningsfall **12 V** over 25 m 1,5 mm², sjekker **løse klemmer** i garasjeboksen og vurderer **oppgradering til 2,5 mm²** ved neste rehab — ikke umiddelbar ovnbytte. Jordingstest (N–PE) er irrelevant som **første** forklaring her.

⚠️ Typisk eksamensfelle
Kandidater konkluderer **defekt ovn** ved lav U ved last, eller **løs nøytral** uten scenario-tegn — spenningsfall er standard ELE3030-mønster når **tavle-U er normal** og **ovn-U er lavere**.

Hvorfor de andre svarene er feil
• Ovnen har intern feil — bytt umiddelbart — Målt I og P stemmer med spenningsfall ved fast element-R; bytte ovn uten å sjekke kurs er forhastet.
• 218 V beviser løs nøytral — start med N–PE (jording-modul) — Løs nøytral gir andre symptomer (ustabil spenning); her er mønsteret klassisk **spenningsfall under last** med normal tavle-U.
• R = 218/12,4 er riktig merkeplate-R for all fremtidig regning — Merkeplate-R beregnes fra **nominell U og P** (U²/P), ikke målt U under spenningsfall; 218/12,4 ≈ 17,6 er tilfeldig lik, men metoden er feil for referanse-R.

Huskeregel
Normal tavle-U + lav ovn-U under last = **spenningsfall** — sjekk kabel og klemmer først.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: To målepunkter (tavle vs. last), **lang kurs**, symptom «svak ytelse».
• Ord som avslører riktig svar: «U ved tavle 230 V», «U ved ovn 218 V», «25 m», «1,5 mm²».
• Distraktorer som ofte lurer: Bytt ovn; løs nøytral; feil R-beregning fra målt U.
• Slik eliminerer du feil svar: Tavle OK + ovn lav = fall i kurs. Strikk jord som første svar. Velg kabel/klemme-diagnose.

Teorikobling
Ohms lov i praksis (vekselstrom-effekt/ohms-lov-praksis)
THEORY_VEKSELSTROM_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS08","sort_in_lesson":1,"question_id":"VS08","micro_lesson":{"correct_answer":"**Spenningsfall i kurs** — ovn trolig OK · sjekk kabeldimensjon og klemmer","why_correct":"**230 V ved tavle** og **218 V ved ovn** under samme last tyder på **spenningsfall** i kabel og tilkoblinger — typisk ved **lang kurs (25 m)** og **1,5 mm²**. Strøm **12,4 A** og beregnet P ≈ 2700 W stemmer med redusert spenning ved ovn, mens **merkeplate-R ≈ 17,6 Ω** (fra U²/P) er **fast referanse** for elementet. Ovnen er sannsynligvis **OK**; problemet er **kretsen**, ikke nødvendigvis defekt varmeelement. Neste steg: sjekk dimensjon, klemmer og spenningsfall — ikke bytte ovn uten grunn.","concept":"**Spenningsfall** oppstår når strøm går gjennom motstand i kabel, skruer og kontakter — spenningen ved last blir lavere enn ved kilden. Symptom: «ovn varmer dårlig» med normal tavle-spenning. Ohms lov kobler lavere U ved fast R til lavere I og P. Montøren skiller **lastfeil** fra **installasjonsfeil** ved å sammenligne målepunkter under **last**, ikke ulastet.","practical":"Garasjeoppdrag: eier klager på **svak varme** fra 3000 W ovn. Montøren måler **230 V ved tavle** og **218 V ved ovn** med ovn på. Han regner spenningsfall **12 V** over 25 m 1,5 mm², sjekker **løse klemmer** i garasjeboksen og vurderer **oppgradering til 2,5 mm²** ved neste rehab — ikke umiddelbar ovnbytte. Jordingstest (N–PE) er irrelevant som **første** forklaring her.","exam_trap":"Kandidater konkluderer **defekt ovn** ved lav U ved last, eller **løs nøytral** uten scenario-tegn — spenningsfall er standard ELE3030-mønster når **tavle-U er normal** og **ovn-U er lavere**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ovnen har intern feil — bytt umiddelbart","reason":"Målt I og P stemmer med spenningsfall ved fast element-R; bytte ovn uten å sjekke kurs er forhastet."},{"option_text":"218 V beviser løs nøytral — start med N–PE (jording-modul)","reason":"Løs nøytral gir andre symptomer (ustabil spenning); her er mønsteret klassisk **spenningsfall under last** med normal tavle-U."},{"option_text":"R = 218/12,4 er riktig merkeplate-R for all fremtidig regning","reason":"Merkeplate-R beregnes fra **nominell U og P** (U²/P), ikke målt U under spenningsfall; 218/12,4 ≈ 17,6 er tilfeldig lik, men metoden er feil for referanse-R."}],"rule":"Normal tavle-U + lav ovn-U under last = **spenningsfall** — sjekk kabel og klemmer først.","exam_strategy":{"look_for":"To målepunkter (tavle vs. last), **lang kurs**, symptom «svak ytelse».","keywords":"«U ved tavle 230 V», «U ved ovn 218 V», «25 m», «1,5 mm²».","traps":"Bytt ovn; løs nøytral; feil R-beregning fra målt U.","elimination":"Tavle OK + ovn lav = fall i kurs. Strikk jord som første svar. Velg kabel/klemme-diagnose."},"theory":{"lesson_slug":"vekselstrom-effekt/ohms-lov-praksis","lesson_title":"Ohms lov i praksis","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/ohms-lov-praksis/VS08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/ohms-lov-praksis/VS08 (VS08)';
  END IF;

  -- vekselstrom-effekt/ohms-lov-praksis/VS09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **I ≈ 9,1 A** · **P ≈ 1910 W**

Hvorfor riktig svar er riktig
**Merkeplate-R = 23,0 Ω** er **fast** for varmeelementet (R = U²/P = 230²/2300). Ved målt **U = 210 V** under drift: **I = U / R = 210 / 23 ≈ 9,1 A**. **P = U × I = 210 × 9,1 ≈ 1910 W** (eller P = U²/R). Begge er **lavere** enn nominell 2300 W fordi spenningen ved ovn er redusert — typisk **spenningsfall**. Montøren bruker **merkeplate-R**, ikke R = U/I fra en enkelt måling under fall.

Hva konseptet betyr
Når spenning faller i kursen, endres **I og P** proporsjonalt for resistiv last med **konstant R**. Merkeplate gir nominell referanse ved 230 V; feltmåling ved 210 V viser **faktisk ytelse**. Dette er sentral Ohm-anvendelse i Phase 2: ikke anta at merkeplate-P alltid gjelder uansett målt U.

Praktisk eksempel fra elektrikerfaget
Feilsøking hybel: **2300 W ovn** gir dårlig varme. Montøren måler **210 V** ved ovn, regner **I = 9,1 A** og **P ≈ 1910 W** — ca. 17 % tap. Han dokumenterer spenningsfall og anbefaler tykkere kabel, ikke ny ovn. Lærling som sier «merkeplate sier 2300 W så P = 2300 W» overser Ohms sammenheng.

⚠️ Typisk eksamensfelle
Velge **I = 10 A, P = 2300 W** (nominell verdi) når oppgaven **eksplisitt gir målt U = 210 V** og fast R fra merkeplate.

Hvorfor de andre svarene er feil
• I = 10 A · P = 2300 W — Dette er nominell drift ved 230 V; målt 210 V gir lavere I og P.
• I = 210/230 = 0,91 A — Dette deler spenninger i stedet for å bruke Ohm (I = U/R); enhetsløs feil regning.
• I = 23 A · P = 4410 W — 23 A tilsvarer ikke R = 23 Ω ved 210 V (I skulle være 9,1 A); P er absurd høy.

Huskeregel
Fast **R fra merkeplate**: **I = U_målt / R** · **P = U × I**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **R gitt** fra merkeplate + **målt U** — regn I og P, ikke nominell P.
• Ord som avslører riktig svar: «R = 23,0 Ω», «U = 210 V under drift», «I og P».
• Distraktorer som ofte lurer: Nominell 10 A/2300 W; 210/230; 23 A (forveksler R med I).
• Slik eliminerer du feil svar: I = 210/23 ≈ 9,1. P ≈ 1910. Strikk nominell og 0,91 A.

Teorikobling
Ohms lov i praksis (vekselstrom-effekt/ohms-lov-praksis)
THEORY_VEKSELSTROM_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS09","sort_in_lesson":2,"question_id":"VS09","micro_lesson":{"correct_answer":"**I ≈ 9,1 A** · **P ≈ 1910 W**","why_correct":"**Merkeplate-R = 23,0 Ω** er **fast** for varmeelementet (R = U²/P = 230²/2300). Ved målt **U = 210 V** under drift: **I = U / R = 210 / 23 ≈ 9,1 A**. **P = U × I = 210 × 9,1 ≈ 1910 W** (eller P = U²/R). Begge er **lavere** enn nominell 2300 W fordi spenningen ved ovn er redusert — typisk **spenningsfall**. Montøren bruker **merkeplate-R**, ikke R = U/I fra en enkelt måling under fall.","concept":"Når spenning faller i kursen, endres **I og P** proporsjonalt for resistiv last med **konstant R**. Merkeplate gir nominell referanse ved 230 V; feltmåling ved 210 V viser **faktisk ytelse**. Dette er sentral Ohm-anvendelse i Phase 2: ikke anta at merkeplate-P alltid gjelder uansett målt U.","practical":"Feilsøking hybel: **2300 W ovn** gir dårlig varme. Montøren måler **210 V** ved ovn, regner **I = 9,1 A** og **P ≈ 1910 W** — ca. 17 % tap. Han dokumenterer spenningsfall og anbefaler tykkere kabel, ikke ny ovn. Lærling som sier «merkeplate sier 2300 W så P = 2300 W» overser Ohms sammenheng.","exam_trap":"Velge **I = 10 A, P = 2300 W** (nominell verdi) når oppgaven **eksplisitt gir målt U = 210 V** og fast R fra merkeplate.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"I = 10 A · P = 2300 W","reason":"Dette er nominell drift ved 230 V; målt 210 V gir lavere I og P."},{"option_text":"I = 210/230 = 0,91 A","reason":"Dette deler spenninger i stedet for å bruke Ohm (I = U/R); enhetsløs feil regning."},{"option_text":"I = 23 A · P = 4410 W","reason":"23 A tilsvarer ikke R = 23 Ω ved 210 V (I skulle være 9,1 A); P er absurd høy."}],"rule":"Fast **R fra merkeplate**: **I = U_målt / R** · **P = U × I**.","exam_strategy":{"look_for":"**R gitt** fra merkeplate + **målt U** — regn I og P, ikke nominell P.","keywords":"«R = 23,0 Ω», «U = 210 V under drift», «I og P».","traps":"Nominell 10 A/2300 W; 210/230; 23 A (forveksler R med I).","elimination":"I = 210/23 ≈ 9,1. P ≈ 1910. Strikk nominell og 0,91 A."},"theory":{"lesson_slug":"vekselstrom-effekt/ohms-lov-praksis","lesson_title":"Ohms lov i praksis","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/ohms-lov-praksis/VS09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/ohms-lov-praksis/VS09 (VS09)';
  END IF;

  -- vekselstrom-effekt/ohms-lov-praksis/VS10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Måle under last** når symptom er «svak varme»

Hvorfor riktig svar er riktig
**Ulastet spenning 230 V** viser at kilden **kan** levere normal spenning uten belastning — det **skjuler** spenningsfall i kabel og kontakter. Symptom **«svak varme»** betyr at last **trekker strøm** — da må spenning måles **under full ovnlast** for å se faktisk U ved ovn (212 V). Dette er standard feilsøkingsprosedyre i Ohm-modulen: **mål der problemet oppstår, under last**.

Hva konseptet betyr
Spenningsfall er et **lastfenomen** — uten strøm er det minimalt fall. Montøren som kun måler ulastet, får «alt OK» og feildiagnostiserer lasten. **Måle under last** avdekker kabeldimensjon, dårlige klemmer og lang kurs. Zs og jordingsberegning er **annen modul**; AC vs. DC er irrelevant når symptom er AC-ovn.

Praktisk eksempel fra elektrikerfaget
Eier ringer: «Ovnen er dårlig.» Forrige montør målte **230 V ulastet** og avsluttet. Ny montør setter ovn på **full**, måler **212 V** og **11,5 A**, finner **spenningsfall** i 30 m 1,5 mm² kurs og strammer **klemmer** i distribusjonsboks. Feilen var **prosedyre**, ikke multimeter-modus eller Zs.

⚠️ Typisk eksamensfelle
Tro at **230 V ulastet** «beviser» OK anlegg når oppgaven sier **212 V under last** — eksamen tester **målemetode**, ikke jordingsregning.

Hvorfor de andre svarene er feil
• Måle DC i stedet for AC — Ovn på 230 V nett krever **AC-måling**; DC-modus gir feil eller meningsløs avlesning — løser ikke «svak varme».
• Måle kun strøm — spenning er irrelevant — Strøm alene uten spenning ved last gir ufullstendig bilde; **U under last** er nøkkel for spenningsfall.
• Regne Zs før spenning (jording-modul) — Zs hører til **vernutløsning/jording** — ikke første steg ved symptom svak varme og normal ulastet U.

Huskeregel
«Svak varme» → mål **U (og I) under last** — ulastet U skjuler spenningsfall.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **Ulastet 230 V** vs. **212 V under last**, symptom varme — prosedyre-spørsmål.
• Ord som avslører riktig svar: «uten last», «under full ovnlast», «svak varme».
• Distraktorer som ofte lurer: DC-modus; Zs først; strøm alene.
• Slik eliminerer du feil svar: Symptom under last = mål under last. Strikk jord/Zs og DC. Velg last-måling.

Teorikobling
Ohms lov i praksis (vekselstrom-effekt/ohms-lov-praksis)
THEORY_VEKSELSTROM_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS10","sort_in_lesson":3,"question_id":"VS10","micro_lesson":{"correct_answer":"**Måle under last** når symptom er «svak varme»","why_correct":"**Ulastet spenning 230 V** viser at kilden **kan** levere normal spenning uten belastning — det **skjuler** spenningsfall i kabel og kontakter. Symptom **«svak varme»** betyr at last **trekker strøm** — da må spenning måles **under full ovnlast** for å se faktisk U ved ovn (212 V). Dette er standard feilsøkingsprosedyre i Ohm-modulen: **mål der problemet oppstår, under last**.","concept":"Spenningsfall er et **lastfenomen** — uten strøm er det minimalt fall. Montøren som kun måler ulastet, får «alt OK» og feildiagnostiserer lasten. **Måle under last** avdekker kabeldimensjon, dårlige klemmer og lang kurs. Zs og jordingsberegning er **annen modul**; AC vs. DC er irrelevant når symptom er AC-ovn.","practical":"Eier ringer: «Ovnen er dårlig.» Forrige montør målte **230 V ulastet** og avsluttet. Ny montør setter ovn på **full**, måler **212 V** og **11,5 A**, finner **spenningsfall** i 30 m 1,5 mm² kurs og strammer **klemmer** i distribusjonsboks. Feilen var **prosedyre**, ikke multimeter-modus eller Zs.","exam_trap":"Tro at **230 V ulastet** «beviser» OK anlegg når oppgaven sier **212 V under last** — eksamen tester **målemetode**, ikke jordingsregning.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Måle DC i stedet for AC","reason":"Ovn på 230 V nett krever **AC-måling**; DC-modus gir feil eller meningsløs avlesning — løser ikke «svak varme»."},{"option_text":"Måle kun strøm — spenning er irrelevant","reason":"Strøm alene uten spenning ved last gir ufullstendig bilde; **U under last** er nøkkel for spenningsfall."},{"option_text":"Regne Zs før spenning (jording-modul)","reason":"Zs hører til **vernutløsning/jording** — ikke første steg ved symptom svak varme og normal ulastet U."}],"rule":"«Svak varme» → mål **U (og I) under last** — ulastet U skjuler spenningsfall.","exam_strategy":{"look_for":"**Ulastet 230 V** vs. **212 V under last**, symptom varme — prosedyre-spørsmål.","keywords":"«uten last», «under full ovnlast», «svak varme».","traps":"DC-modus; Zs først; strøm alene.","elimination":"Symptom under last = mål under last. Strikk jord/Zs og DC. Velg last-måling."},"theory":{"lesson_slug":"vekselstrom-effekt/ohms-lov-praksis","lesson_title":"Ohms lov i praksis","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/ohms-lov-praksis/VS10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/ohms-lov-praksis/VS10 (VS10)';
  END IF;

  -- vekselstrom-effekt/ohms-lov-praksis/VS11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **I blir svært høy (I = U/R)** — **vern skal løse raskt** · jobb avspente

Hvorfor riktig svar er riktig
**R ≈ 0,2 Ω** mellom L og N med **U ≈ 230 V** gir **I = U/R ≈ 230/0,2 = 1150 A** teoretisk — ekstrem **kortslutningsstrøm** (begrenset av nettimpedans i praksis, men fortsatt farlig). Dette er **feiltilstand** (kort, varm kabel, feiltilkobling), ikke god isolasjon. **Vern skal løse raskt**; montøren jobber **avspente** etter sikker avkobling. Ohms lov konsekvens: **lav R → høy I**.

Hva konseptet betyr
Motstand mellom L og N under normalt frakoblet last skal være **svært høy** (MΩ) — lav Ω-verdi indikerer **kortslutning** eller alvorlig feil. Montøren kobler dette til **vern utløsning** (detaljer i vern-modul) og **FSE**: aldri jobb live på slik feil. P = U × I blir enorm inntil vern bryter.

Praktisk eksempel fra elektrikerfaget
Etter vannskade måler montøren **0,3 Ω** L–N på kjøkkenkurs med alt frakoblet. Han **slår av hovedsikring**, informerer eier om **kortslutningsfare**, finner **vann i stikk** og isolerer kursen. Vern hadde **løst ut** — han bytter ikke vern blindt uten å finne feilkilden. Lærling som tror «lav R er bra» får alvorlig sikkerhetskorreksjon.

⚠️ Typisk eksamensfelle
Forveksle **lav R mellom L–N** (kort) med **høy isolasjonsmotstand** — «lav ohm = bra» gjelder **isolasjon L–PE**, ikke L–N under feil.

Hvorfor de andre svarene er feil
• I ≈ 0 A — lav R er bra isolasjon — 0,2 Ω er **ikke** isolasjon — det er nær kortslutning; I blir høy, ikke null.
• Vern løser aldri ved lav R — Tvert imot — **lav R gir høy I** som nettopp **skal** utløse vern raskt.
• P = 0 W uansett — Med U ≈ 230 V og lav R er P = U × I **svært høy** inntil krets brytes — ikke null.

Huskeregel
**L–N R nær 0 Ω** = kortslutning → **høy I** → vern ut · **jobb avspente**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **R i Ω** (ikke MΩ) mellom L–N + 230 V — kortslutningsbilde.
• Ord som avslører riktig svar: «0,2 Ω», «L og N», «230 V», «I = U/R».
• Distraktorer som ofte lurer: Lav R = bra; vern løser ikke; P = 0.
• Slik eliminerer du feil svar: Regn I = U/R → høy. Lav R L–N er feil. Velg vern + avspent jobb.

Teorikobling
Ohms lov i praksis (vekselstrom-effekt/ohms-lov-praksis)
THEORY_VEKSELSTROM_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS11","sort_in_lesson":4,"question_id":"VS11","micro_lesson":{"correct_answer":"**I blir svært høy (I = U/R)** — **vern skal løse raskt** · jobb avspente","why_correct":"**R ≈ 0,2 Ω** mellom L og N med **U ≈ 230 V** gir **I = U/R ≈ 230/0,2 = 1150 A** teoretisk — ekstrem **kortslutningsstrøm** (begrenset av nettimpedans i praksis, men fortsatt farlig). Dette er **feiltilstand** (kort, varm kabel, feiltilkobling), ikke god isolasjon. **Vern skal løse raskt**; montøren jobber **avspente** etter sikker avkobling. Ohms lov konsekvens: **lav R → høy I**.","concept":"Motstand mellom L og N under normalt frakoblet last skal være **svært høy** (MΩ) — lav Ω-verdi indikerer **kortslutning** eller alvorlig feil. Montøren kobler dette til **vern utløsning** (detaljer i vern-modul) og **FSE**: aldri jobb live på slik feil. P = U × I blir enorm inntil vern bryter.","practical":"Etter vannskade måler montøren **0,3 Ω** L–N på kjøkkenkurs med alt frakoblet. Han **slår av hovedsikring**, informerer eier om **kortslutningsfare**, finner **vann i stikk** og isolerer kursen. Vern hadde **løst ut** — han bytter ikke vern blindt uten å finne feilkilden. Lærling som tror «lav R er bra» får alvorlig sikkerhetskorreksjon.","exam_trap":"Forveksle **lav R mellom L–N** (kort) med **høy isolasjonsmotstand** — «lav ohm = bra» gjelder **isolasjon L–PE**, ikke L–N under feil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"I ≈ 0 A — lav R er bra isolasjon","reason":"0,2 Ω er **ikke** isolasjon — det er nær kortslutning; I blir høy, ikke null."},{"option_text":"Vern løser aldri ved lav R","reason":"Tvert imot — **lav R gir høy I** som nettopp **skal** utløse vern raskt."},{"option_text":"P = 0 W uansett","reason":"Med U ≈ 230 V og lav R er P = U × I **svært høy** inntil krets brytes — ikke null."}],"rule":"**L–N R nær 0 Ω** = kortslutning → **høy I** → vern ut · **jobb avspente**.","exam_strategy":{"look_for":"**R i Ω** (ikke MΩ) mellom L–N + 230 V — kortslutningsbilde.","keywords":"«0,2 Ω», «L og N», «230 V», «I = U/R».","traps":"Lav R = bra; vern løser ikke; P = 0.","elimination":"Regn I = U/R → høy. Lav R L–N er feil. Velg vern + avspent jobb."},"theory":{"lesson_slug":"vekselstrom-effekt/ohms-lov-praksis","lesson_title":"Ohms lov i praksis","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/ohms-lov-praksis/VS11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/ohms-lov-praksis/VS11 (VS11)';
  END IF;

  -- vekselstrom-effekt/ohms-lov-praksis/VS12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Samme U (≈230 V) over hver** · **total I er sum** av greinstrømmer

Hvorfor riktig svar er riktig
Stikkontakter og kurser i bolig er **parallellkoblet** til samme fase og nøytral. Det betyr at **hver ovn får omtrent samme spenning** — ca. **230 V L–N** — uavhengig av om én eller to er på. Strømmen derimot **summeres** i tilførselsledningen: hvis ovn A trekker 10 A og ovn B 8 A, blir **total Ib ≈ 18 A** i kursen til tavlen. Dette er grunnleggende feltforståelse montøren bruker før vern og kabel dimensjoneres — ikke avansert serie/parallell-regning, men riktig bilde av hvordan boliginstallasjon fungerer.

Hva konseptet betyr
I **parallellkrets** har alle greiner **samme spenning** over seg, mens **total strøm** er summen av greinstrømmene. I **seriekrets** er strømmen lik overalt, men spenningen deles. Boligstikk er nesten alltid parallell — derfor kan du plugge inn flere apparater uten at spenningen halveres. Feil forståelse her gir feil dimensjonering: montøren tror kanskje «to ovner deler 230 V» og undervurderer total strøm, eller tror strømmen er lik i begge uten å summere.

Praktisk eksempel fra elektrikerfaget
Garasje med **to panelovner** på samme **B16-kurs**. Montøren leser merkeplater: **2000 W + 1500 W** ved 230 V. Han regner **Ib ≈ 8,7 A + 6,5 A ≈ 15,2 A** — under B16, men med liten margin. Hadde han trodd spenningen deles til 115 V per ovn, ville han regnet feil strøm og kanskje lagt **for mange ovner** på kursen. Eier som plugger begge i samtidig uten å vite det, kan utløse vern — montøren må forklare at **strømmen summeres**, ikke spenningen.

⚠️ Typisk eksamensfelle
Kandidater forveksler **serie** og **parallell** — tror to laster på samme stikk-kurs får **delt spenning (115 V)** eller at **strømmen alltid er lik** i begge greiner. Eksamen tester om du vet at **stikk = parallell = samme U, sum I**.

Hvorfor de andre svarene er feil
• Strømmen er lik i begge ovner alltid — Strømmen er lik bare i **serie**; i parallell avhenger greinstrøm av hver ovns effekt og motstand, og total I er summen.
• Spenningen deles — hver får 115 V — Dette beskriver **serie-kobling**, ikke parallell stikk på samme 230 V kurs.
• Kun serie-kobling brukes i boligstikk — Boliginstallasjon bruker **parallell** til forsyning; serie er unntak (f.eks. julelys-kjeder), ikke standard stikk.

Huskeregel
Parallell på samme kurs: **samme U** · **I_total = I₁ + I₂ + …**

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «To laster», «samme kurs», «parallell», «stikk» — tenk parallellkobling.
• Ord som avslører riktig svar: «230 V kurs», «begge på», «sum av greinstrømmer».
• Distraktorer som ofte lurer: Delt spenning (serie-logikk); lik strøm; at serie er standard i bolig.
• Slik eliminerer du feil svar: Steg 1: Stikk = parallell. Steg 2: U lik over hver. Steg 3: I summeres. Strikk serie-tolkninger.

Teorikobling
Ohms lov i praksis (vekselstrom-effekt/ohms-lov-praksis)
THEORY_VEKSELSTROM_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS12","sort_in_lesson":5,"question_id":"VS12","micro_lesson":{"correct_answer":"**Samme U (≈230 V) over hver** · **total I er sum** av greinstrømmer","why_correct":"Stikkontakter og kurser i bolig er **parallellkoblet** til samme fase og nøytral. Det betyr at **hver ovn får omtrent samme spenning** — ca. **230 V L–N** — uavhengig av om én eller to er på. Strømmen derimot **summeres** i tilførselsledningen: hvis ovn A trekker 10 A og ovn B 8 A, blir **total Ib ≈ 18 A** i kursen til tavlen. Dette er grunnleggende feltforståelse montøren bruker før vern og kabel dimensjoneres — ikke avansert serie/parallell-regning, men riktig bilde av hvordan boliginstallasjon fungerer.","concept":"I **parallellkrets** har alle greiner **samme spenning** over seg, mens **total strøm** er summen av greinstrømmene. I **seriekrets** er strømmen lik overalt, men spenningen deles. Boligstikk er nesten alltid parallell — derfor kan du plugge inn flere apparater uten at spenningen halveres. Feil forståelse her gir feil dimensjonering: montøren tror kanskje «to ovner deler 230 V» og undervurderer total strøm, eller tror strømmen er lik i begge uten å summere.","practical":"Garasje med **to panelovner** på samme **B16-kurs**. Montøren leser merkeplater: **2000 W + 1500 W** ved 230 V. Han regner **Ib ≈ 8,7 A + 6,5 A ≈ 15,2 A** — under B16, men med liten margin. Hadde han trodd spenningen deles til 115 V per ovn, ville han regnet feil strøm og kanskje lagt **for mange ovner** på kursen. Eier som plugger begge i samtidig uten å vite det, kan utløse vern — montøren må forklare at **strømmen summeres**, ikke spenningen.","exam_trap":"Kandidater forveksler **serie** og **parallell** — tror to laster på samme stikk-kurs får **delt spenning (115 V)** eller at **strømmen alltid er lik** i begge greiner. Eksamen tester om du vet at **stikk = parallell = samme U, sum I**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Strømmen er lik i begge ovner alltid","reason":"Strømmen er lik bare i **serie**; i parallell avhenger greinstrøm av hver ovns effekt og motstand, og total I er summen."},{"option_text":"Spenningen deles — hver får 115 V","reason":"Dette beskriver **serie-kobling**, ikke parallell stikk på samme 230 V kurs."},{"option_text":"Kun serie-kobling brukes i boligstikk","reason":"Boliginstallasjon bruker **parallell** til forsyning; serie er unntak (f.eks. julelys-kjeder), ikke standard stikk."}],"rule":"Parallell på samme kurs: **samme U** · **I_total = I₁ + I₂ + …**","exam_strategy":{"look_for":"«To laster», «samme kurs», «parallell», «stikk» — tenk parallellkobling.","keywords":"«230 V kurs», «begge på», «sum av greinstrømmer».","traps":"Delt spenning (serie-logikk); lik strøm; at serie er standard i bolig.","elimination":"Steg 1: Stikk = parallell. Steg 2: U lik over hver. Steg 3: I summeres. Strikk serie-tolkninger."},"theory":{"lesson_slug":"vekselstrom-effekt/ohms-lov-praksis","lesson_title":"Ohms lov i praksis","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/ohms-lov-praksis/VS12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/ohms-lov-praksis/VS12 (VS12)';
  END IF;

  -- vekselstrom-effekt/ohms-lov-praksis/VS13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **R = U² / P**

Hvorfor riktig svar er riktig
For resistiv AC-last med cos φ = 1 gjelder **P = U² / R**. Omformet blir **R = U² / P**. Med **230 V** og f.eks. **2300 W** fra merkeplate: R = 230² / 2300 = **23 Ω**. Dette er **referansemotstand** for varmeelementet ved nominell drift — montøren bruker den i spenningsfall-beregninger og feilsøking når målt U avviker. Formelen kommer direkte fra Ohms lov kombinert med effektformel, ikke fra tilfeldig måling uten kontekst.

Hva konseptet betyr
**Merkeplate-R** er en **beregnet konstant** som beskriver hvordan en resistiv last oppfører seg ved merket spenning og effekt. Den brukes når montøren skal finne **I eller P ved annen spenning** (spenningsfall), eller verifisere at målt R stemmer med forventet verdi. Det skiller seg fra å måle R med ohmmeter på frakoblet element — her regner montøren fra **P og U på merkeplate** som standard arbeidsverktøy i Phase 2.

Praktisk eksempel fra elektrikerfaget
Montøren feilsøker **2750 W speilovn** (230 V, cos φ = 1). Merkeplate-R = 230²/2750 ≈ **19,2 Ω**. Ved målt **210 V** ved ovn regner han **I = 210/19,2 ≈ 10,9 A** og **P ≈ 2290 W** — ovnen er OK, kursen har spenningsfall. Lærling som foreslår **R = P/U** (ca. 12 Ω) blander effekt og motstand og får feil I ved redusert spenning.

⚠️ Typisk eksamensfelle
Kandidater velger **R = P/U** (det gir strøm ved cos φ = 1, ikke motstand) eller **R = U × I** uten å ha målt I — eller tar med **√3** uten trefase-kontekst.

Hvorfor de andre svarene er feil
• R = P / U — P/U gir **strøm I** ved cos φ = 1, ikke motstand R.
• R = U × I uten måling — U × I gir effekt (P), ikke R; I er ukjent uten måling eller beregning.
• R = √3 × U / P — √3 hører til **trefase**, ikke enfase merkeplate med cos φ = 1.

Huskeregel
Enfase resistiv merkeplate: **R = U² / P** — bruk nominell U og P.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Finn R fra merkeplate», «230 V, P watt, cos φ = 1» — resistiv enfase.
• Ord som avslører riktig svar: «merkeplate», «cos φ = 1», «R» — tenk P = U²/R.
• Distraktorer som ofte lurer: P/U (strøm); U×I; √3 uten trefase.
• Slik eliminerer du feil svar: cos φ = 1 + merkeplate → R = U²/P. Strikk √3 og P/U.

Teorikobling
Ohms lov i praksis (vekselstrom-effekt/ohms-lov-praksis)
THEORY_VEKSELSTROM_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS13","sort_in_lesson":6,"question_id":"VS13","micro_lesson":{"correct_answer":"**R = U² / P**","why_correct":"For resistiv AC-last med cos φ = 1 gjelder **P = U² / R**. Omformet blir **R = U² / P**. Med **230 V** og f.eks. **2300 W** fra merkeplate: R = 230² / 2300 = **23 Ω**. Dette er **referansemotstand** for varmeelementet ved nominell drift — montøren bruker den i spenningsfall-beregninger og feilsøking når målt U avviker. Formelen kommer direkte fra Ohms lov kombinert med effektformel, ikke fra tilfeldig måling uten kontekst.","concept":"**Merkeplate-R** er en **beregnet konstant** som beskriver hvordan en resistiv last oppfører seg ved merket spenning og effekt. Den brukes når montøren skal finne **I eller P ved annen spenning** (spenningsfall), eller verifisere at målt R stemmer med forventet verdi. Det skiller seg fra å måle R med ohmmeter på frakoblet element — her regner montøren fra **P og U på merkeplate** som standard arbeidsverktøy i Phase 2.","practical":"Montøren feilsøker **2750 W speilovn** (230 V, cos φ = 1). Merkeplate-R = 230²/2750 ≈ **19,2 Ω**. Ved målt **210 V** ved ovn regner han **I = 210/19,2 ≈ 10,9 A** og **P ≈ 2290 W** — ovnen er OK, kursen har spenningsfall. Lærling som foreslår **R = P/U** (ca. 12 Ω) blander effekt og motstand og får feil I ved redusert spenning.","exam_trap":"Kandidater velger **R = P/U** (det gir strøm ved cos φ = 1, ikke motstand) eller **R = U × I** uten å ha målt I — eller tar med **√3** uten trefase-kontekst.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"R = P / U","reason":"P/U gir **strøm I** ved cos φ = 1, ikke motstand R."},{"option_text":"R = U × I uten måling","reason":"U × I gir effekt (P), ikke R; I er ukjent uten måling eller beregning."},{"option_text":"R = √3 × U / P","reason":"√3 hører til **trefase**, ikke enfase merkeplate med cos φ = 1."}],"rule":"Enfase resistiv merkeplate: **R = U² / P** — bruk nominell U og P.","exam_strategy":{"look_for":"«Finn R fra merkeplate», «230 V, P watt, cos φ = 1» — resistiv enfase.","keywords":"«merkeplate», «cos φ = 1», «R» — tenk P = U²/R.","traps":"P/U (strøm); U×I; √3 uten trefase.","elimination":"cos φ = 1 + merkeplate → R = U²/P. Strikk √3 og P/U."},"theory":{"lesson_slug":"vekselstrom-effekt/ohms-lov-praksis","lesson_title":"Ohms lov i praksis","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/ohms-lov-praksis/VS13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/ohms-lov-praksis/VS13 (VS13)';
  END IF;

  -- vekselstrom-effekt/ohms-lov-praksis/VS14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **P faller** (P = U²/R eller P = U × I)

Hvorfor riktig svar er riktig
Varmeelement har **fast R** (ca. konstant over temperaturområde). Når **U synker** fra 230 V til 210 V, følger **I = U/R** og **P = U²/R** (eller P = U × I) — begge **faller**. Eksempel: R = 23 Ω gir ved 230 V ca. 2300 W, ved 210 V ca. **1910 W**. Merkeplate-P gjelder ved **nominell spenning**, ikke automatisk ved lavere målt U. Symptom i felt: «ovnen varmer dårlig» ved spenningsfall i kurs.

Hva konseptet betyr
For **resistiv last** er P proporsjonal med **U²** når R er konstant — halvering av U gir omtrent **kvart P**. Montøren kobler dette til **spenningsfall-diagnostikk**: lav U ved ovn betyr ikke nødvendigvis defekt element, men redusert ytelse. cos φ = 1 for ren varmelast gjør regningen enkel; poenget er **Ohms sammenheng**, ikke reaktiv effekt.

Praktisk eksempel fra elektrikerfaget
Eier klager på **svak varme** fra garasjeovn. Montøren måler **210 V** ved ovn (230 V ved tavle). Med **R = 17,6 Ω** fra merkeplate regner han **P ≈ 2500 W** i stedet for 3000 W — ovnen er **underdimensjonert i ytelse** pga. kurs, ikke ødelagt. Han anbefaler tykkere kabel, ikke ny ovn. Lærling som sier «merkeplate sier 3000 W så P er uendret» misforstår sammenhengen mellom U, R og P.

⚠️ Typisk eksamensfelle
Tro at **merkeplate-P alltid gjelder** uansett målt spenning, eller at **lavere U gir høyere P** — motsatt av Ohms lov ved fast R.

Hvorfor de andre svarene er feil
• P uendret — merkeplate bestemmer — Merkeplate angir P ved **nominell U**; ved lavere U faller faktisk P for fast R.
• P stiger fordi U synker — Ved fast R gir lavere U **lavere I og P**, ikke høyere.
• P kan ikke endres uten cos φ — Resistiv varmelast (cos φ = 1) endrer P direkte med U; cos φ er irrelevant for denne rene varmeovn-situasjonen.

Huskeregel
Fast R + lavere U → **lavere I og P** · symptom: svakere varme.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Fast R», «U faller», «hva skjer med P» — Ohm ved variert spenning.
• Ord som avslører riktig svar: «230 V til 210 V», «merkeplate-R», «varmeovn».
• Distraktorer som ofte lurer: Merkeplate-P uansett U; P stiger ved lavere U; cos φ som unnskyldning.
• Slik eliminerer du feil svar: Fast R + lavere U = lavere P. Strikk «uendret» og «stiger».

Teorikobling
Ohms lov i praksis (vekselstrom-effekt/ohms-lov-praksis)
THEORY_VEKSELSTROM_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/ohms-lov-praksis/VS14","sort_in_lesson":7,"question_id":"VS14","micro_lesson":{"correct_answer":"**P faller** (P = U²/R eller P = U × I)","why_correct":"Varmeelement har **fast R** (ca. konstant over temperaturområde). Når **U synker** fra 230 V til 210 V, følger **I = U/R** og **P = U²/R** (eller P = U × I) — begge **faller**. Eksempel: R = 23 Ω gir ved 230 V ca. 2300 W, ved 210 V ca. **1910 W**. Merkeplate-P gjelder ved **nominell spenning**, ikke automatisk ved lavere målt U. Symptom i felt: «ovnen varmer dårlig» ved spenningsfall i kurs.","concept":"For **resistiv last** er P proporsjonal med **U²** når R er konstant — halvering av U gir omtrent **kvart P**. Montøren kobler dette til **spenningsfall-diagnostikk**: lav U ved ovn betyr ikke nødvendigvis defekt element, men redusert ytelse. cos φ = 1 for ren varmelast gjør regningen enkel; poenget er **Ohms sammenheng**, ikke reaktiv effekt.","practical":"Eier klager på **svak varme** fra garasjeovn. Montøren måler **210 V** ved ovn (230 V ved tavle). Med **R = 17,6 Ω** fra merkeplate regner han **P ≈ 2500 W** i stedet for 3000 W — ovnen er **underdimensjonert i ytelse** pga. kurs, ikke ødelagt. Han anbefaler tykkere kabel, ikke ny ovn. Lærling som sier «merkeplate sier 3000 W så P er uendret» misforstår sammenhengen mellom U, R og P.","exam_trap":"Tro at **merkeplate-P alltid gjelder** uansett målt spenning, eller at **lavere U gir høyere P** — motsatt av Ohms lov ved fast R.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"P uendret — merkeplate bestemmer","reason":"Merkeplate angir P ved **nominell U**; ved lavere U faller faktisk P for fast R."},{"option_text":"P stiger fordi U synker","reason":"Ved fast R gir lavere U **lavere I og P**, ikke høyere."},{"option_text":"P kan ikke endres uten cos φ","reason":"Resistiv varmelast (cos φ = 1) endrer P direkte med U; cos φ er irrelevant for denne rene varmeovn-situasjonen."}],"rule":"Fast R + lavere U → **lavere I og P** · symptom: svakere varme.","exam_strategy":{"look_for":"«Fast R», «U faller», «hva skjer med P» — Ohm ved variert spenning.","keywords":"«230 V til 210 V», «merkeplate-R», «varmeovn».","traps":"Merkeplate-P uansett U; P stiger ved lavere U; cos φ som unnskyldning.","elimination":"Fast R + lavere U = lavere P. Strikk «uendret» og «stiger»."},"theory":{"lesson_slug":"vekselstrom-effekt/ohms-lov-praksis","lesson_title":"Ohms lov i praksis","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/ohms-lov-praksis/VS14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/ohms-lov-praksis/VS14 (VS14)';
  END IF;

  -- vekselstrom-effekt/effekt-energi-virkningsgrad/VS15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 11,0 A** — **OK** mot B16 (8,7 + 2,0 + 0,3 A)

Hvorfor riktig svar er riktig
Resistive laster med cos φ = 1: **I = P/U**. Ovn: 2000/230 ≈ **8,7 A**. LED: 60/230 ≈ **0,3 A**. Motor/vifte med cos φ = 0,85: **I = P/(U × cos φ) = 400/(230 × 0,85) ≈ 2,0 A**. **Total Ib ≈ 8,7 + 2,0 + 0,3 = 11,0 A** — under **B16 (In = 16 A)**. Feil å summere bare P og dele på U når vifte har cos φ < 1 — da undervurderes motorstrøm.

Hva konseptet betyr
**Samtidig belastning** på én kurs krever at montøren **summerer greinstrømmer**, ikke bare effekt uten cos φ. Resistiv last: I = P/U. Motorlast: I = P/(U × cos φ). Dette er grunnleggende **AC-dimensjonering** i Phase 2 — nødvendig når garasje har både ovn og avtrekk.

Praktisk eksempel fra elektrikerfaget
Elektriker dimensjonerer **garasje B16** med ovn, vifte og lys. Han regner **11 A total** og velger **B16** med akseptabel margin. Lærling summerer **2460 W / 230 = 10,7 A** uten cos φ på vifte — nesten OK her, men ved lavere cos φ blir feilen kritisk. Montøren dokumenterer samtidighetsantakl i rapport til eier.

⚠️ Typisk eksamensfelle
**Sum P/U uten cos φ** på motor, eller **telle bare største last** (8,7 A) og ignorere vifte og lys — undervurderer Ib.

Hvorfor de andre svarene er feil
• 8,7 A — kun ovn teller — Vifte og LED bidrar med ca. 2,3 A til; total blir 11 A, ikke 8,7 A.
• 10,3 A — sum P / U uten cos φ — 2460/230 ≈ 10,7 A ignorerer at vifte trenger høyere I ved cos φ = 0,85; riktig er 11,0 A.
• 14,5 A — over B16 — Matematisk feil; korrekt sum med cos φ gir ca. 11 A, ikke 14,5 A.

Huskeregel
Sum Ib på kurs: **resistiv I = P/U** + **motor I = P/(U×cos φ)** — summer greinene.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Tabell med **blandet last**, cos φ varierer — regn hver grein, summer I.
• Ord som avslører riktig svar: «samtidig drift», «cos φ = 0,85», «B16», «Ib».
• Distraktorer som ofte lurer: Kun ovn; sum P/U; overdrevet høy strøm.
• Slik eliminerer du feil svar: Regn ovn 8,7 + vifte 2,0 + LED 0,3 ≈ 11. Sammenlign med B16. Velg 11 A-svaret.

Teorikobling
Effekt, energi og virkningsgrad (vekselstrom-effekt/effekt-energi-virkningsgrad)
THEORY_VEKSELSTROM_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS15","sort_in_lesson":1,"question_id":"VS15","micro_lesson":{"correct_answer":"**≈ 11,0 A** — **OK** mot B16 (8,7 + 2,0 + 0,3 A)","why_correct":"Resistive laster med cos φ = 1: **I = P/U**. Ovn: 2000/230 ≈ **8,7 A**. LED: 60/230 ≈ **0,3 A**. Motor/vifte med cos φ = 0,85: **I = P/(U × cos φ) = 400/(230 × 0,85) ≈ 2,0 A**. **Total Ib ≈ 8,7 + 2,0 + 0,3 = 11,0 A** — under **B16 (In = 16 A)**. Feil å summere bare P og dele på U når vifte har cos φ < 1 — da undervurderes motorstrøm.","concept":"**Samtidig belastning** på én kurs krever at montøren **summerer greinstrømmer**, ikke bare effekt uten cos φ. Resistiv last: I = P/U. Motorlast: I = P/(U × cos φ). Dette er grunnleggende **AC-dimensjonering** i Phase 2 — nødvendig når garasje har både ovn og avtrekk.","practical":"Elektriker dimensjonerer **garasje B16** med ovn, vifte og lys. Han regner **11 A total** og velger **B16** med akseptabel margin. Lærling summerer **2460 W / 230 = 10,7 A** uten cos φ på vifte — nesten OK her, men ved lavere cos φ blir feilen kritisk. Montøren dokumenterer samtidighetsantakl i rapport til eier.","exam_trap":"**Sum P/U uten cos φ** på motor, eller **telle bare største last** (8,7 A) og ignorere vifte og lys — undervurderer Ib.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"8,7 A — kun ovn teller","reason":"Vifte og LED bidrar med ca. 2,3 A til; total blir 11 A, ikke 8,7 A."},{"option_text":"10,3 A — sum P / U uten cos φ","reason":"2460/230 ≈ 10,7 A ignorerer at vifte trenger høyere I ved cos φ = 0,85; riktig er 11,0 A."},{"option_text":"14,5 A — over B16","reason":"Matematisk feil; korrekt sum med cos φ gir ca. 11 A, ikke 14,5 A."}],"rule":"Sum Ib på kurs: **resistiv I = P/U** + **motor I = P/(U×cos φ)** — summer greinene.","exam_strategy":{"look_for":"Tabell med **blandet last**, cos φ varierer — regn hver grein, summer I.","keywords":"«samtidig drift», «cos φ = 0,85», «B16», «Ib».","traps":"Kun ovn; sum P/U; overdrevet høy strøm.","elimination":"Regn ovn 8,7 + vifte 2,0 + LED 0,3 ≈ 11. Sammenlign med B16. Velg 11 A-svaret."},"theory":{"lesson_slug":"vekselstrom-effekt/effekt-energi-virkningsgrad","lesson_title":"Effekt, energi og virkningsgrad","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/effekt-energi-virkningsgrad/VS15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/effekt-energi-virkningsgrad/VS15 (VS15)';
  END IF;

  -- vekselstrom-effekt/effekt-energi-virkningsgrad/VS16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **5 kWh/dag** (2,5 kW × 2 h)

Hvorfor riktig svar er riktig
**Energi = effekt × tid**: **E = P × t**. Med **P = 2,5 kW** og **t = 2 h** blir **E = 2,5 × 2 = 5 kWh per dag**. Enheten **kWh** er energi (kW × timer), ikke effekt. Montøren skiller **W/kW** (effekt) fra **kWh** (energi over tid) — sentralt for strømregning og K06.

Hva konseptet betyr
**Effekt (P)** sier hvor mye som brukes **nå**. **Energi (E)** sier **totalt forbruk over tid**. Strømregningen fakturerer **kWh**. Bereder som står på 2,5 kW i 2 timer daglig bruker 5 kWh — Phase 2 legger AC-kontekst til Phase 1-formelen.

Praktisk eksempel fra elektrikerfaget
Eier spør om **kostnad for bereder**. Montøren leser **2,5 kW**, estimerer **2 t/dag** → **5 kWh/dag** → ca. **150 kWh/mnd**. Lærling svarer «2,5 kWh» og blir korrigert: det er effekt uten tid. Montøren viser at lavere effekt eller kortere tid reduserer kWh.

⚠️ Typisk eksamensfelle
Blande **kW og kWh** — velge **2,5 kWh** (glemmer tid), **5 kW/dag** (effekt), eller **2500 kWh** (W ikke omregnet til kW).

Hvorfor de andre svarene er feil
• 2,5 kWh/dag — Bare effekt uten å multiplisere med 2 timer; energi krever **P × t**.
• 5 kW/dag — kW er **effekt**, ikke energi; riktig enhet er kWh.
• 2500 kWh/dag — 2500 W er ikke omregnet til **2,5 kW**; absurd for boligbereder.

Huskeregel
**E = P × t** · **kW × h = kWh** — sjekk enheter.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **kW** + **timer** → **kWh**.
• Ord som avslører riktig svar: «2,5 kW», «2 timer per dag», «energiforbruk».
• Distraktorer som ofte lurer: Glemme tid; kW i stedet for kWh; W vs kW.
• Slik eliminerer du feil svar: Multipliser kW × h. Enhet = kWh.

Teorikobling
Effekt, energi og virkningsgrad (vekselstrom-effekt/effekt-energi-virkningsgrad)
THEORY_VEKSELSTROM_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS16","sort_in_lesson":2,"question_id":"VS16","micro_lesson":{"correct_answer":"**5 kWh/dag** (2,5 kW × 2 h)","why_correct":"**Energi = effekt × tid**: **E = P × t**. Med **P = 2,5 kW** og **t = 2 h** blir **E = 2,5 × 2 = 5 kWh per dag**. Enheten **kWh** er energi (kW × timer), ikke effekt. Montøren skiller **W/kW** (effekt) fra **kWh** (energi over tid) — sentralt for strømregning og K06.","concept":"**Effekt (P)** sier hvor mye som brukes **nå**. **Energi (E)** sier **totalt forbruk over tid**. Strømregningen fakturerer **kWh**. Bereder som står på 2,5 kW i 2 timer daglig bruker 5 kWh — Phase 2 legger AC-kontekst til Phase 1-formelen.","practical":"Eier spør om **kostnad for bereder**. Montøren leser **2,5 kW**, estimerer **2 t/dag** → **5 kWh/dag** → ca. **150 kWh/mnd**. Lærling svarer «2,5 kWh» og blir korrigert: det er effekt uten tid. Montøren viser at lavere effekt eller kortere tid reduserer kWh.","exam_trap":"Blande **kW og kWh** — velge **2,5 kWh** (glemmer tid), **5 kW/dag** (effekt), eller **2500 kWh** (W ikke omregnet til kW).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"2,5 kWh/dag","reason":"Bare effekt uten å multiplisere med 2 timer; energi krever **P × t**."},{"option_text":"5 kW/dag","reason":"kW er **effekt**, ikke energi; riktig enhet er kWh."},{"option_text":"2500 kWh/dag","reason":"2500 W er ikke omregnet til **2,5 kW**; absurd for boligbereder."}],"rule":"**E = P × t** · **kW × h = kWh** — sjekk enheter.","exam_strategy":{"look_for":"**kW** + **timer** → **kWh**.","keywords":"«2,5 kW», «2 timer per dag», «energiforbruk».","traps":"Glemme tid; kW i stedet for kWh; W vs kW.","elimination":"Multipliser kW × h. Enhet = kWh."},"theory":{"lesson_slug":"vekselstrom-effekt/effekt-energi-virkningsgrad","lesson_title":"Effekt, energi og virkningsgrad","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L3","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/effekt-energi-virkningsgrad/VS16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/effekt-energi-virkningsgrad/VS16 (VS16)';
  END IF;

  -- vekselstrom-effekt/effekt-energi-virkningsgrad/VS17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **375 W** (0,75 × 500)

Hvorfor riktig svar er riktig
**Virkningsgrad η = P_ut / P_in**. Med **η = 0,75** og **P_in = 500 W**: **P_ut = 0,75 × 500 = 375 W**. Merkeplate **500 W** er **tilført elektrisk effekt**, ikke mekanisk luftflytting. Resten går til varme og tap i motor.

Hva konseptet betyr
**Motor-virkningsgrad** beskriver andel elektrisk effekt som blir **nyttig mekanisk arbeid**. Montøren skiller dette fra **energieffektivitet** (LED vs glød, K06) som handler om lavere P for samme tjeneste.

Praktisk eksempel fra elektrikerfaget
Kjøkkenventilasjon: montøren forklarer at **500 W inntak** med **η = 75 %** gir ca. **375 W** mekanisk. Ved strømregning brukes **P_in**. Lærling som tror merkeplate = ut-effekt dimensjonerer feil varme i kapsling.

⚠️ Typisk eksamensfelle
Tro **merkeplate = P_ut**, regne **P_in/η** (625 W), eller velge **75 W** uten regning.

Hvorfor de andre svarene er feil
• 500 W — merkeplate er alltid ut — For motor er merkeplate ofte **P_in**; P_ut = 375 W.
• 625 W — P_in/η er feil retning — mer ut enn inn er umulig.
• 75 W — 75 er prosent, ikke watt.

Huskeregel
Motor: **P_ut = η × P_in**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «η», «P_in», «mekanisk nyttig effekt».
• Ord som avslører riktig svar: «motor», «75 %» — multipliser inn med η.
• Distraktorer som ofte lurer: Merkeplate = ut; invertert η.
• Slik eliminerer du feil svar: P_ut = 0,75 × 500 = 375.

Teorikobling
Effekt, energi og virkningsgrad (vekselstrom-effekt/effekt-energi-virkningsgrad)
THEORY_VEKSELSTROM_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS17","sort_in_lesson":3,"question_id":"VS17","micro_lesson":{"correct_answer":"**375 W** (0,75 × 500)","why_correct":"**Virkningsgrad η = P_ut / P_in**. Med **η = 0,75** og **P_in = 500 W**: **P_ut = 0,75 × 500 = 375 W**. Merkeplate **500 W** er **tilført elektrisk effekt**, ikke mekanisk luftflytting. Resten går til varme og tap i motor.","concept":"**Motor-virkningsgrad** beskriver andel elektrisk effekt som blir **nyttig mekanisk arbeid**. Montøren skiller dette fra **energieffektivitet** (LED vs glød, K06) som handler om lavere P for samme tjeneste.","practical":"Kjøkkenventilasjon: montøren forklarer at **500 W inntak** med **η = 75 %** gir ca. **375 W** mekanisk. Ved strømregning brukes **P_in**. Lærling som tror merkeplate = ut-effekt dimensjonerer feil varme i kapsling.","exam_trap":"Tro **merkeplate = P_ut**, regne **P_in/η** (625 W), eller velge **75 W** uten regning.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"500 W — merkeplate er alltid ut","reason":"For motor er merkeplate ofte **P_in**; P_ut = 375 W."},{"option_text":"625 W","reason":"P_in/η er feil retning — mer ut enn inn er umulig."},{"option_text":"75 W","reason":"75 er prosent, ikke watt."}],"rule":"Motor: **P_ut = η × P_in**.","exam_strategy":{"look_for":"«η», «P_in», «mekanisk nyttig effekt».","keywords":"«motor», «75 %» — multipliser inn med η.","traps":"Merkeplate = ut; invertert η.","elimination":"P_ut = 0,75 × 500 = 375."},"theory":{"lesson_slug":"vekselstrom-effekt/effekt-energi-virkningsgrad","lesson_title":"Effekt, energi og virkningsgrad","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L3","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/effekt-energi-virkningsgrad/VS17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/effekt-energi-virkningsgrad/VS17 (VS17)';
  END IF;

  -- vekselstrom-effekt/effekt-energi-virkningsgrad/VS18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Erstatt 60 W glød med 10 W LED** der lux-behovet dekkes

Hvorfor riktig svar er riktig
**K06 energieffektivitet** handler om å levere **samme tjeneste med lavere energiforbruk** — ikke om større vern eller mer varme. Når eier vil **senke strømregningen** med **uendret bruktid per dag**, må **P (watt)** ned. **60 W glødlampe → 10 W LED** som dekker samme lux-behov sparer **50 W kontinuerlig** i alle timer lyset er på. Over en måned blir det **merkbar reduksjon i kWh** uten at eier endrer vaner. Dette er produktvalg og rådgivning — ikke kursendring uten lastendring.

Hva konseptet betyr
**Energieffektivitet (K06)** skiller seg fra **virkningsgrad η** (motor) og fra **vern-dimensjonering** (In/Ib). Montøren rådgir eier om **lavenergiprodukter** der lux, komfort eller funksjon holdes — lavere **P** over **samme tid t** gir lavere **E = P × t (kWh)**. Strømregningen fakturerer energi over tid, ikke bare effekt «akkurat nå». Derfor er **LED-erstatning** riktig K06-svar, mens «skru opp ovn kortere» ofte øker peak-effekt uten garantert lavere total energi.

Praktisk eksempel fra elektrikerfaget
Montøren befaring stue: eier klager på **høy strømregning**, men vil beholde **5 timer kveldslys** som i dag. Rommet har **12×60 W glødspotter** = **720 W** i 5 h/dag ≈ **3,6 kWh/dag** bare i lys. Montøren foreslår **10 W LED** med tilsvarende lux — **120 W** totalt ≈ **0,6 kWh/dag**, altså **3 kWh spart per dag**. Han forklarer at **B16 → B20** ikke senker regningen uten lavere last, og at **høyere termostat på panelovn** øker forbruket. Lærlingen noterer: K06 = **lavere P, samme tjeneste, samme tid**.

⚠️ Typisk eksamensfelle
Kandidater velger **vernbytte (B20)** eller **høyere termostat** — det endrer ikke kWh når last og tid er like. ELE3030 tester om du skiller **energieffektivitet** fra **sikkerhetsmargin på vern** og fra **varmere rom = mer energi**.

Hvorfor de andre svarene er feil
• Øk termostat på panelovn — Mer varme → mer kWh.
• Bytt B16 til B20 «for sikkerhet» — Endrer ikke forbruk uten lastendring.
• Skru opp effekt på varmeovn for kortere tid — Ofte samme/høyere kWh; øker Ib.

Huskeregel
Senke kWh: **lavere P × samme tid** — velg effektivere produkter (LED vs glød).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Senke strømregning», «K06», «samme bruktid», «energieffektivitet».
• Ord som avslører riktig svar: «LED vs glød», «lavere P», «samme lux/tjeneste».
• Distraktorer som ofte lurer: Vernbytte uten lastendring; mer varme; «kortere tid med høyere effekt».
• Slik eliminerer du feil svar: K06 + uendret tid → lavere P. LED erstatter glød når lux dekkes.

Teorikobling
Effekt, energi og virkningsgrad (vekselstrom-effekt/effekt-energi-virkningsgrad)
THEORY_VEKSELSTROM_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS18","sort_in_lesson":4,"question_id":"VS18","micro_lesson":{"correct_answer":"**Erstatt 60 W glød med 10 W LED** der lux-behovet dekkes","why_correct":"**K06 energieffektivitet** handler om å levere **samme tjeneste med lavere energiforbruk** — ikke om større vern eller mer varme. Når eier vil **senke strømregningen** med **uendret bruktid per dag**, må **P (watt)** ned. **60 W glødlampe → 10 W LED** som dekker samme lux-behov sparer **50 W kontinuerlig** i alle timer lyset er på. Over en måned blir det **merkbar reduksjon i kWh** uten at eier endrer vaner. Dette er produktvalg og rådgivning — ikke kursendring uten lastendring.","concept":"**Energieffektivitet (K06)** skiller seg fra **virkningsgrad η** (motor) og fra **vern-dimensjonering** (In/Ib). Montøren rådgir eier om **lavenergiprodukter** der lux, komfort eller funksjon holdes — lavere **P** over **samme tid t** gir lavere **E = P × t (kWh)**. Strømregningen fakturerer energi over tid, ikke bare effekt «akkurat nå». Derfor er **LED-erstatning** riktig K06-svar, mens «skru opp ovn kortere» ofte øker peak-effekt uten garantert lavere total energi.","practical":"Montøren befaring stue: eier klager på **høy strømregning**, men vil beholde **5 timer kveldslys** som i dag. Rommet har **12×60 W glødspotter** = **720 W** i 5 h/dag ≈ **3,6 kWh/dag** bare i lys. Montøren foreslår **10 W LED** med tilsvarende lux — **120 W** totalt ≈ **0,6 kWh/dag**, altså **3 kWh spart per dag**. Han forklarer at **B16 → B20** ikke senker regningen uten lavere last, og at **høyere termostat på panelovn** øker forbruket. Lærlingen noterer: K06 = **lavere P, samme tjeneste, samme tid**.","exam_trap":"Kandidater velger **vernbytte (B20)** eller **høyere termostat** — det endrer ikke kWh når last og tid er like. ELE3030 tester om du skiller **energieffektivitet** fra **sikkerhetsmargin på vern** og fra **varmere rom = mer energi**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Øk termostat på panelovn","reason":"Mer varme → mer kWh."},{"option_text":"Bytt B16 til B20 «for sikkerhet»","reason":"Endrer ikke forbruk uten lastendring."},{"option_text":"Skru opp effekt på varmeovn for kortere tid","reason":"Ofte samme/høyere kWh; øker Ib."}],"rule":"Senke kWh: **lavere P × samme tid** — velg effektivere produkter (LED vs glød).","exam_strategy":{"look_for":"«Senke strømregning», «K06», «samme bruktid», «energieffektivitet».","keywords":"«LED vs glød», «lavere P», «samme lux/tjeneste».","traps":"Vernbytte uten lastendring; mer varme; «kortere tid med høyere effekt».","elimination":"K06 + uendret tid → lavere P. LED erstatter glød når lux dekkes."},"theory":{"lesson_slug":"vekselstrom-effekt/effekt-energi-virkningsgrad","lesson_title":"Effekt, energi og virkningsgrad","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L3","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/effekt-energi-virkningsgrad/VS18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/effekt-energi-virkningsgrad/VS18 (VS18)';
  END IF;

  -- vekselstrom-effekt/effekt-energi-virkningsgrad/VS19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 17,8 A** — **under B20** men **liten margin** · informer eier

Hvorfor riktig svar er riktig
Sum **P = 2200 + 900 + 1000 = 4100 W**. Med cos φ = 1: **Ib = 4100/230 ≈ 17,8 A**. **B20** har **In = 20 A** — teknisk under grense, men **liten margin** ved samtidig bruk. Montøren **informerer eier** om ikke å kjøre alt samtidig uten å vite det, eller vurderer oppdeling.

Hva konseptet betyr
**Kjøkkenkurser** dimensjoneres for **realistisk samtidighet** — vannkoker + micro + kaffe er klassisk høybelastning. Montøren regner **sum Ib**, sammenligner med **In**, og vurderer **margin** — ikke bare «under grense = alltid OK».

Praktisk eksempel fra elektrikerfaget
Nytt kjøkken: montøren legger **B20 dedikert** med **4100 W samtidig** i dokumentasjon. Ved befaring viser han eier at **17,8 A** er nær **20 A** — kort overlast kan utløse vern. Anbefaler **separate kurser** for komfyr vs. småapparater ved rehab.

⚠️ Typisk eksamensfelle
Velge **13 A** (regner feil sum), **21,7 A** (5000 W-feil), eller «akkurat på grensen» uten **informer eier**-nyansen.

Hvorfor de andre svarene er feil
• 13,0 A — OK med stor margin — Tilsvarer ca. 3000 W, ikke 4100 W sum.
• 21,7 A — over B20 — 21,7 A = 5000 W; oppgaven har 4100 W → 17,8 A.
• 17,8 A — akkurat på grensen uten margin — 17,8 < 20 A; riktig svar inkluderer **liten margin** og **informere eier**.

Huskeregel
Kjøkken sum: **Ib = ΣP / U** (cos φ = 1) — sjekk margin mot **In**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Flere apparater, **samtidig**, **B20** — sum og margin.
• Ord som avslører riktig svar: «4100 W», «17,8 A», «liten margin».
• Distraktorer som ofte lurer: Feil sum; 5000 W-tall; «på grensen» uten eier-info.
• Slik eliminerer du feil svar: 4100/230 ≈ 17,8. Under 20 A med liten margin.

Teorikobling
Effekt, energi og virkningsgrad (vekselstrom-effekt/effekt-energi-virkningsgrad)
THEORY_VEKSELSTROM_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS19","sort_in_lesson":5,"question_id":"VS19","micro_lesson":{"correct_answer":"**≈ 17,8 A** — **under B20** men **liten margin** · informer eier","why_correct":"Sum **P = 2200 + 900 + 1000 = 4100 W**. Med cos φ = 1: **Ib = 4100/230 ≈ 17,8 A**. **B20** har **In = 20 A** — teknisk under grense, men **liten margin** ved samtidig bruk. Montøren **informerer eier** om ikke å kjøre alt samtidig uten å vite det, eller vurderer oppdeling.","concept":"**Kjøkkenkurser** dimensjoneres for **realistisk samtidighet** — vannkoker + micro + kaffe er klassisk høybelastning. Montøren regner **sum Ib**, sammenligner med **In**, og vurderer **margin** — ikke bare «under grense = alltid OK».","practical":"Nytt kjøkken: montøren legger **B20 dedikert** med **4100 W samtidig** i dokumentasjon. Ved befaring viser han eier at **17,8 A** er nær **20 A** — kort overlast kan utløse vern. Anbefaler **separate kurser** for komfyr vs. småapparater ved rehab.","exam_trap":"Velge **13 A** (regner feil sum), **21,7 A** (5000 W-feil), eller «akkurat på grensen» uten **informer eier**-nyansen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"13,0 A — OK med stor margin","reason":"Tilsvarer ca. 3000 W, ikke 4100 W sum."},{"option_text":"21,7 A — over B20","reason":"21,7 A = 5000 W; oppgaven har 4100 W → 17,8 A."},{"option_text":"17,8 A — akkurat på grensen uten margin","reason":"17,8 < 20 A; riktig svar inkluderer **liten margin** og **informere eier**."}],"rule":"Kjøkken sum: **Ib = ΣP / U** (cos φ = 1) — sjekk margin mot **In**.","exam_strategy":{"look_for":"Flere apparater, **samtidig**, **B20** — sum og margin.","keywords":"«4100 W», «17,8 A», «liten margin».","traps":"Feil sum; 5000 W-tall; «på grensen» uten eier-info.","elimination":"4100/230 ≈ 17,8. Under 20 A med liten margin."},"theory":{"lesson_slug":"vekselstrom-effekt/effekt-energi-virkningsgrad","lesson_title":"Effekt, energi og virkningsgrad","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/effekt-energi-virkningsgrad/VS19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/effekt-energi-virkningsgrad/VS19 (VS19)';
  END IF;

  -- vekselstrom-effekt/effekt-energi-virkningsgrad/VS20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **6,3 kWh** (1,8 kW × 3,5 h)

Hvorfor riktig svar er riktig
**E = P × t = 1,8 kW × 3,5 h = 6,3 kWh**. Panelovn er allerede i **kW** på merkeplate — multipliser med **timer** for energi. cos φ = 1 for ren varme; AC-kontekst endrer ikke energiformelen.

Hva konseptet betyr
**kWh** måler **energi brukt over tid**, ikke momentan effekt. Montøren omregner for eier som spør om «hvor mye strøm gikk med» — ofte mener de **kWh på regningen**, ikke ampere.

Praktisk eksempel fra elektrikerfaget
Kontor med **1,8 kW panelovn** på **3,5 h** en kald dag. Montøren svarer **6,3 kWh** og sammenligner med **daglig snitt** for å vurdere om termostat er for høy. Lærling sier «1,8 kWh» — blander effekt og energi.

⚠️ Typisk eksamensfelle
**1,8 kWh** (glemmer tid), **5,4 kWh** (rundet 3,5 h til 3), **6300 kWh** (kW vs W).

Hvorfor de andre svarene er feil
• 1,8 kWh — effekt og energi er det samme — Effekt uten tid; energi krever **× timer**.
• 6300 kWh — watt ble ikke omregnet til kilowatt — 1,8 kW, ikke 1800 W direkte × h uten enhetssjekk gir absurd tall.
• 5,4 kWh — regnet 1,8 × 3 timer uten desimal — 1,8 × 3 = 5,4; oppgaven sier **3,5 timer**.

Huskeregel
**kWh = kW × timer** — bruk desimal tid (3,5 h).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **kW** + **timer** (desimal) → kWh.
• Ord som avslører riktig svar: «1,8 kW», «3,5 timer», «energi».
• Distraktorer som ofte lurer: Effekt = energi; avrundet tid; W-feil.
• Slik eliminerer du feil svar: 1,8 × 3,5 = 6,3 kWh.

Teorikobling
Effekt, energi og virkningsgrad (vekselstrom-effekt/effekt-energi-virkningsgrad)
THEORY_VEKSELSTROM_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS20","sort_in_lesson":6,"question_id":"VS20","micro_lesson":{"correct_answer":"**6,3 kWh** (1,8 kW × 3,5 h)","why_correct":"**E = P × t = 1,8 kW × 3,5 h = 6,3 kWh**. Panelovn er allerede i **kW** på merkeplate — multipliser med **timer** for energi. cos φ = 1 for ren varme; AC-kontekst endrer ikke energiformelen.","concept":"**kWh** måler **energi brukt over tid**, ikke momentan effekt. Montøren omregner for eier som spør om «hvor mye strøm gikk med» — ofte mener de **kWh på regningen**, ikke ampere.","practical":"Kontor med **1,8 kW panelovn** på **3,5 h** en kald dag. Montøren svarer **6,3 kWh** og sammenligner med **daglig snitt** for å vurdere om termostat er for høy. Lærling sier «1,8 kWh» — blander effekt og energi.","exam_trap":"**1,8 kWh** (glemmer tid), **5,4 kWh** (rundet 3,5 h til 3), **6300 kWh** (kW vs W).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"1,8 kWh — effekt og energi er det samme","reason":"Effekt uten tid; energi krever **× timer**."},{"option_text":"6300 kWh — watt ble ikke omregnet til kilowatt","reason":"1,8 kW, ikke 1800 W direkte × h uten enhetssjekk gir absurd tall."},{"option_text":"5,4 kWh — regnet 1,8 × 3 timer uten desimal","reason":"1,8 × 3 = 5,4; oppgaven sier **3,5 timer**."}],"rule":"**kWh = kW × timer** — bruk desimal tid (3,5 h).","exam_strategy":{"look_for":"**kW** + **timer** (desimal) → kWh.","keywords":"«1,8 kW», «3,5 timer», «energi».","traps":"Effekt = energi; avrundet tid; W-feil.","elimination":"1,8 × 3,5 = 6,3 kWh."},"theory":{"lesson_slug":"vekselstrom-effekt/effekt-energi-virkningsgrad","lesson_title":"Effekt, energi og virkningsgrad","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L3","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/effekt-energi-virkningsgrad/VS20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/effekt-energi-virkningsgrad/VS20 (VS20)';
  END IF;

  -- vekselstrom-effekt/effekt-energi-virkningsgrad/VS21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **η = P_ut / P_in**

Hvorfor riktig svar er riktig
**Virkningsgrad** for motor defineres som **forholdet mellom nyttig mekanisk effekt ut og elektrisk effekt inn**: **η = P_ut / P_in**. Verdi mellom 0 og 1 (eller 0–100 %). **P_ut** er det viften/pumpen leverer; **P_in** er det nettet må levere.

Hva konseptet betyr
η beskriver **tap i motor** — varme, friksjon, magnetiske tap. Montøren bruker det ved tolkning av merkeplate og ved sammenligning av motorer. **Ikke** det samme som **lumen/W** (lys) eller **kWh/mnd** (forbruk over tid).

Praktisk eksempel fra elektrikerfaget
Ved valg av **avtrekksvifte** sammenligner montøren to modeller: samme **P_in**, ulik **η** — høyere η gir mer luft for samme strømregning. Lærling blander med **LED lumen/W** — annet fagbegrep (K06 lys, ikke motor-η).

⚠️ Typisk eksamensfelle
**η = P_in/P_ut** (invertert), eller velge **lumen/W** eller **kWh** — feil begrep.

Hvorfor de andre svarene er feil
• Lysutbytte i lumen per watt — Gjelder **belysning**, ikke motor-virkningsgrad.
• η = P_in / P_ut — Invertert; η kan ikke overstige 1 for normal motor.
• η = kWh per måned — Forbruk over tid, ikke virkningsgrad.

Huskeregel
Motor-η: **ut delt inn** — **η = P_ut / P_in**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «motor», «virkningsgrad η» — definisjon.
• Ord som avslører riktig svar: «P_ut», «P_in» — ut/inn.
• Distraktorer som ofte lurer: Invertert forhold; lys; kWh.
• Slik eliminerer du feil svar: Motor → η = P_ut/P_in.

Teorikobling
Effekt, energi og virkningsgrad (vekselstrom-effekt/effekt-energi-virkningsgrad)
THEORY_VEKSELSTROM_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"vekselstrom-effekt/effekt-energi-virkningsgrad/VS21","sort_in_lesson":7,"question_id":"VS21","micro_lesson":{"correct_answer":"**η = P_ut / P_in**","why_correct":"**Virkningsgrad** for motor defineres som **forholdet mellom nyttig mekanisk effekt ut og elektrisk effekt inn**: **η = P_ut / P_in**. Verdi mellom 0 og 1 (eller 0–100 %). **P_ut** er det viften/pumpen leverer; **P_in** er det nettet må levere.","concept":"η beskriver **tap i motor** — varme, friksjon, magnetiske tap. Montøren bruker det ved tolkning av merkeplate og ved sammenligning av motorer. **Ikke** det samme som **lumen/W** (lys) eller **kWh/mnd** (forbruk over tid).","practical":"Ved valg av **avtrekksvifte** sammenligner montøren to modeller: samme **P_in**, ulik **η** — høyere η gir mer luft for samme strømregning. Lærling blander med **LED lumen/W** — annet fagbegrep (K06 lys, ikke motor-η).","exam_trap":"**η = P_in/P_ut** (invertert), eller velge **lumen/W** eller **kWh** — feil begrep.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Lysutbytte i lumen per watt","reason":"Gjelder **belysning**, ikke motor-virkningsgrad."},{"option_text":"η = P_in / P_ut","reason":"Invertert; η kan ikke overstige 1 for normal motor."},{"option_text":"η = kWh per måned","reason":"Forbruk over tid, ikke virkningsgrad."}],"rule":"Motor-η: **ut delt inn** — **η = P_ut / P_in**.","exam_strategy":{"look_for":"«motor», «virkningsgrad η» — definisjon.","keywords":"«P_ut», «P_in» — ut/inn.","traps":"Invertert forhold; lys; kWh.","elimination":"Motor → η = P_ut/P_in."},"theory":{"lesson_slug":"vekselstrom-effekt/effekt-energi-virkningsgrad","lesson_title":"Effekt, energi og virkningsgrad","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L3","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/effekt-energi-virkningsgrad/VS21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/effekt-energi-virkningsgrad/VS21 (VS21)';
  END IF;

  -- vekselstrom-effekt/enfase-trefase/VS22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 15,9 A** (11000 / (1,73 × 400))

Hvorfor riktig svar er riktig
Trefase aktiv effekt: **I = P / (√3 × U_L-L × cos φ)**. Med **P = 11 000 W**, **U = 400 V L–L**, **cos φ ≈ 1**: **I = 11000 / (1,73 × 400) ≈ 15,9 A** per fase. **230 V** i nevneren (47,8 A) er klassisk **enfase-feil** på trefase merkeplate.

Hva konseptet betyr
**400 V 3~** betyr **tre faser** mellom **L1–L2–L3** med **400 V L–L** — ikke 230 V stikk. Strømmen **deles** over tre faser via √3, så fase-strøm blir **lavere** enn tilsvarende enfase ved samme effekt. Montøren leser merkeplate **3~** før formelvalg.

Praktisk eksempel fra elektrikerfaget
Ny **11 kW komfyr** til **400 V 3~**. Montøren regner **≈ 16 A** og velger **3-pol vern** i riktig størrelse — ikke **B50** som lærlingen foreslo med 230 V-regning. Kabel og vern dimensjoneres fra **korrekt fase-strøm**.

⚠️ Typisk eksamensfelle
**I = P/230** på **400 V 3~** merkeplate → **47,8 A** — dobbelt feil (enfase + feil U).

Hvorfor de andre svarene er feil
• 47,8 A — 11000/230; bruker **230 V enfase** på **400 V trefase**.
• 27,5 A — 11000/400 uten **√3**; undervurderer ikke trefasefordeling korrekt.
• 11 A — Tall fra **11 kW** uten regning; ikke fase-strøm.

Huskeregel
**400 V 3~**: **I = P / (1,73 × 400 × cos φ)**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «400 V 3~», «kW» — trefaseformel med √3.
• Ord som avslører riktig svar: «3~», «400 V», «fase-strøm».
• Distraktorer som ofte lurer: 230 V; uten √3; 11 A.
• Slik eliminerer du feil svar: 11000/(1,73×400) ≈ 15,9 A.

Teorikobling
Enfase og trefase (vekselstrom-effekt/enfase-trefase)
THEORY_VEKSELSTROM_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS22","sort_in_lesson":1,"question_id":"VS22","micro_lesson":{"correct_answer":"**≈ 15,9 A** (11000 / (1,73 × 400))","why_correct":"Trefase aktiv effekt: **I = P / (√3 × U_L-L × cos φ)**. Med **P = 11 000 W**, **U = 400 V L–L**, **cos φ ≈ 1**: **I = 11000 / (1,73 × 400) ≈ 15,9 A** per fase. **230 V** i nevneren (47,8 A) er klassisk **enfase-feil** på trefase merkeplate.","concept":"**400 V 3~** betyr **tre faser** mellom **L1–L2–L3** med **400 V L–L** — ikke 230 V stikk. Strømmen **deles** over tre faser via √3, så fase-strøm blir **lavere** enn tilsvarende enfase ved samme effekt. Montøren leser merkeplate **3~** før formelvalg.","practical":"Ny **11 kW komfyr** til **400 V 3~**. Montøren regner **≈ 16 A** og velger **3-pol vern** i riktig størrelse — ikke **B50** som lærlingen foreslo med 230 V-regning. Kabel og vern dimensjoneres fra **korrekt fase-strøm**.","exam_trap":"**I = P/230** på **400 V 3~** merkeplate → **47,8 A** — dobbelt feil (enfase + feil U).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"47,8 A","reason":"11000/230; bruker **230 V enfase** på **400 V trefase**."},{"option_text":"27,5 A","reason":"11000/400 uten **√3**; undervurderer ikke trefasefordeling korrekt."},{"option_text":"11 A","reason":"Tall fra **11 kW** uten regning; ikke fase-strøm."}],"rule":"**400 V 3~**: **I = P / (1,73 × 400 × cos φ)**.","exam_strategy":{"look_for":"«400 V 3~», «kW» — trefaseformel med √3.","keywords":"«3~», «400 V», «fase-strøm».","traps":"230 V; uten √3; 11 A.","elimination":"11000/(1,73×400) ≈ 15,9 A."},"theory":{"lesson_slug":"vekselstrom-effekt/enfase-trefase","lesson_title":"Enfase og trefase","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/enfase-trefase/VS22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/enfase-trefase/VS22 (VS22)';
  END IF;

  -- vekselstrom-effekt/enfase-trefase/VS23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Feil spenning** — skal bruke **400 V L–L** og **√3** i trefaseformel

Hvorfor riktig svar er riktig
**400 V 3~** krever **I = P/(√3 × U_L-L × cos φ) ≈ 15,9 A** — ikke **P/230**. Lærlingen behandler trefase komfyr som **enfase stikk**, får **47,8 A** og **feil B50** — i virkelighet **ca. 16 A** og helt annen vernvurdering.

Hva konseptet betyr
**Merkeplate er kontrakt** for formelvalg: **230 V 1~** vs **400 V 3~** avgjør om √3 og hvilken spenning. Feil tolkning gir **overdimensjonert vern og kabel** (dyrt) eller motsatt **undervurdering** i andre tilfeller.

Praktisk eksempel fra elektrikerfaget
Montøren retter lærling: «**3~ og 400 V** — da er det **15,9 A**, ikke 48 A. B50 er absurd for 11 kW komfyr.» Dokumenterer riktig Ib i samsvarsbrev. Eier sparer unødig tykk kabel hvis feilen oppdages tidlig.

⚠️ Typisk eksamensfelle
**230 V på alt** — ELE3030 tester om du leser **3~** og **400 V** før regning.

Hvorfor de andre svarene er feil
• cos φ må være 0,8 — cos φ endrer tallet, men **hovedfeilen** er **230 V uten √3** på trefase.
• 11 kW er for lite for trefase — 11 kW er normalt for komfyr **400 V 3~**.
• √3 skal **multipliseres med U**, ikke brukes som spenning — Halv-riktig meta; oppgaven spør om **feil spenning + trefaseformel**, ikke isolert √3-regel.

Huskeregel
Se merkeplate: **3~ + 400 V** → **√3** og **400 V L–L** — aldri 230 V alene.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Lærling-feil med **230** på **400 V 3~** — identifiser spenningsfeil.
• Ord som avslører riktig svar: «400 V 3~», «47,8 A», «B50» — feil kategori.
• Distraktorer som ofte lurer: cos φ-snarvei; «for lite kW».
• Slik eliminerer du feil svar: Hovedfeil = 230 V på trefase. Velg 400 V + √3.

Teorikobling
Enfase og trefase (vekselstrom-effekt/enfase-trefase)
THEORY_VEKSELSTROM_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS23","sort_in_lesson":2,"question_id":"VS23","micro_lesson":{"correct_answer":"**Feil spenning** — skal bruke **400 V L–L** og **√3** i trefaseformel","why_correct":"**400 V 3~** krever **I = P/(√3 × U_L-L × cos φ) ≈ 15,9 A** — ikke **P/230**. Lærlingen behandler trefase komfyr som **enfase stikk**, får **47,8 A** og **feil B50** — i virkelighet **ca. 16 A** og helt annen vernvurdering.","concept":"**Merkeplate er kontrakt** for formelvalg: **230 V 1~** vs **400 V 3~** avgjør om √3 og hvilken spenning. Feil tolkning gir **overdimensjonert vern og kabel** (dyrt) eller motsatt **undervurdering** i andre tilfeller.","practical":"Montøren retter lærling: «**3~ og 400 V** — da er det **15,9 A**, ikke 48 A. B50 er absurd for 11 kW komfyr.» Dokumenterer riktig Ib i samsvarsbrev. Eier sparer unødig tykk kabel hvis feilen oppdages tidlig.","exam_trap":"**230 V på alt** — ELE3030 tester om du leser **3~** og **400 V** før regning.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"cos φ må være 0,8","reason":"cos φ endrer tallet, men **hovedfeilen** er **230 V uten √3** på trefase."},{"option_text":"11 kW er for lite for trefase","reason":"11 kW er normalt for komfyr **400 V 3~**."},{"option_text":"√3 skal **multipliseres med U**, ikke brukes som spenning","reason":"Halv-riktig meta; oppgaven spør om **feil spenning + trefaseformel**, ikke isolert √3-regel."}],"rule":"Se merkeplate: **3~ + 400 V** → **√3** og **400 V L–L** — aldri 230 V alene.","exam_strategy":{"look_for":"Lærling-feil med **230** på **400 V 3~** — identifiser spenningsfeil.","keywords":"«400 V 3~», «47,8 A», «B50» — feil kategori.","traps":"cos φ-snarvei; «for lite kW».","elimination":"Hovedfeil = 230 V på trefase. Velg 400 V + √3."},"theory":{"lesson_slug":"vekselstrom-effekt/enfase-trefase","lesson_title":"Enfase og trefase","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/enfase-trefase/VS23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/enfase-trefase/VS23 (VS23)';
  END IF;

  -- vekselstrom-effekt/enfase-trefase/VS24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 21,7 A** (5000/230)

Hvorfor riktig svar er riktig
Enfase resistiv: **I = P/U = 5000/230 ≈ 21,7 A**. **5000 W** på **230 V L–N** er **høy belastning** — krever **B25 eller dedikert kurs**, ikke standard B16. Oppgaven tester **ren enfase I-beregning** før vern/Iz-detaljer i andre moduler.

Hva konseptet betyr
**Enfase 230 V** bruker **P/U** uten √3. **5 kW** er typisk **garasje/boligovn** som **ikke** kan deles med annen stor last på **B16**. Montøren kjenner **typiske Ib-grenser** for standard vern.

Praktisk eksempel fra elektrikerfaget
**5000 W garasjeovn** på **230 V**: montøren regner **21,7 A**, legger **egen kurs B25** (eller B32 avhengig av tabell) — ikke **B16** med annen last. Lærling som svarer **15,9 A** har brukt trefaseformel på enfase.

⚠️ Typisk eksamensfelle
**√3** på **enfase 230 V**, eller **32 A uten regning**.

Hvorfor de andre svarene er feil
• 4,3 A — Trefase 3000 W-nivå; feil kategori for 5000 W enfase.
• 15,9 A — 11 kW trefase-resultat; ikke enfase 5 kW.
• 32 A uten regning — Gjetning; riktig regning gir 21,7 A.

Huskeregel
Enfase cos φ = 1: **I = P/U** — 5 kW @ 230 V ≈ **22 A**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «230 V», «enfase», «5000 W» — P/U.
• Ord som avslører riktig svar: «panelovn», «230 V», ingen «3~».
• Distraktorer som ofte lurer: Trefase-tall; gjetning 32 A.
• Slik eliminerer du feil svar: 5000/230 ≈ 21,7 A.

Teorikobling
Enfase og trefase (vekselstrom-effekt/enfase-trefase)
THEORY_VEKSELSTROM_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS24","sort_in_lesson":3,"question_id":"VS24","micro_lesson":{"correct_answer":"**≈ 21,7 A** (5000/230)","why_correct":"Enfase resistiv: **I = P/U = 5000/230 ≈ 21,7 A**. **5000 W** på **230 V L–N** er **høy belastning** — krever **B25 eller dedikert kurs**, ikke standard B16. Oppgaven tester **ren enfase I-beregning** før vern/Iz-detaljer i andre moduler.","concept":"**Enfase 230 V** bruker **P/U** uten √3. **5 kW** er typisk **garasje/boligovn** som **ikke** kan deles med annen stor last på **B16**. Montøren kjenner **typiske Ib-grenser** for standard vern.","practical":"**5000 W garasjeovn** på **230 V**: montøren regner **21,7 A**, legger **egen kurs B25** (eller B32 avhengig av tabell) — ikke **B16** med annen last. Lærling som svarer **15,9 A** har brukt trefaseformel på enfase.","exam_trap":"**√3** på **enfase 230 V**, eller **32 A uten regning**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"4,3 A","reason":"Trefase 3000 W-nivå; feil kategori for 5000 W enfase."},{"option_text":"15,9 A","reason":"11 kW trefase-resultat; ikke enfase 5 kW."},{"option_text":"32 A uten regning","reason":"Gjetning; riktig regning gir 21,7 A."}],"rule":"Enfase cos φ = 1: **I = P/U** — 5 kW @ 230 V ≈ **22 A**.","exam_strategy":{"look_for":"«230 V», «enfase», «5000 W» — P/U.","keywords":"«panelovn», «230 V», ingen «3~».","traps":"Trefase-tall; gjetning 32 A.","elimination":"5000/230 ≈ 21,7 A."},"theory":{"lesson_slug":"vekselstrom-effekt/enfase-trefase","lesson_title":"Enfase og trefase","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/enfase-trefase/VS24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/enfase-trefase/VS24 (VS24)';
  END IF;

  -- vekselstrom-effekt/enfase-trefase/VS25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Enfase ≈ 13,0 A** · **Trefase ≈ 4,3 A** per fase

Hvorfor riktig svar er riktig
**Enfase:** 3000/230 ≈ **13,0 A** i én leder. **Trefase:** 3000/(1,73×400) ≈ **4,3 A per fase**. **Samme P** — **lavere fase-strøm på trefase** fordi effekten fordeles over tre faser med √3-sammenheng.

Hva konseptet betyr
Sammenligning viser **hvorfor industri og store laster bruker trefase** — mindre strøm per leder ved samme effekt. Montøren forstår at **3000 W på 230 V** belaster **én fase** tungt, mens **400 V 3~** sprer lasten.

Praktisk eksempel fra elektrikerfaget
Verksted vurderer **3 kW maskin**: enfase krever **13 A** fra **én fase** i tavle; trefase **4,3 A per fase** — lettere for balanse og kabel. Montøren forklarer eier **hvorfor 400 V 3~** er valgt på ny maskin.

⚠️ Typisk eksamensfelle
**Bytte om** enfase/trefase-tall, eller tro **trefase alltid gir høyere I**.

Hvorfor de andre svarene er feil
• Begge gir 13 A — Trefase gir **4,3 A**, ikke 13 A.
• Trefase gir høyere I alltid — Motsatt ved samme P; trefase gir **lavere fase-strøm**.
• Enfase ≈ 4,3 A · trefase ≈ 13 A — **Byttet om** — klassisk distraktor.

Huskeregel
Samme P: **enfase høyere I** · **trefase lavere I per fase** (√3).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **Sammenligning** 230 V vs 400 V 3~ — regn begge.
• Ord som avslører riktig svar: «3000 W», «per fase», «L–L».
• Distraktorer som ofte lurer: Byttet om; «alltid høyere».
• Slik eliminerer du feil svar: 3000/230≈13; 3000/(1,73×400)≈4,3.

Teorikobling
Enfase og trefase (vekselstrom-effekt/enfase-trefase)
THEORY_VEKSELSTROM_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS25","sort_in_lesson":4,"question_id":"VS25","micro_lesson":{"correct_answer":"**Enfase ≈ 13,0 A** · **Trefase ≈ 4,3 A** per fase","why_correct":"**Enfase:** 3000/230 ≈ **13,0 A** i én leder. **Trefase:** 3000/(1,73×400) ≈ **4,3 A per fase**. **Samme P** — **lavere fase-strøm på trefase** fordi effekten fordeles over tre faser med √3-sammenheng.","concept":"Sammenligning viser **hvorfor industri og store laster bruker trefase** — mindre strøm per leder ved samme effekt. Montøren forstår at **3000 W på 230 V** belaster **én fase** tungt, mens **400 V 3~** sprer lasten.","practical":"Verksted vurderer **3 kW maskin**: enfase krever **13 A** fra **én fase** i tavle; trefase **4,3 A per fase** — lettere for balanse og kabel. Montøren forklarer eier **hvorfor 400 V 3~** er valgt på ny maskin.","exam_trap":"**Bytte om** enfase/trefase-tall, eller tro **trefase alltid gir høyere I**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Begge gir 13 A","reason":"Trefase gir **4,3 A**, ikke 13 A."},{"option_text":"Trefase gir høyere I alltid","reason":"Motsatt ved samme P; trefase gir **lavere fase-strøm**."},{"option_text":"Enfase ≈ 4,3 A · trefase ≈ 13 A","reason":"**Byttet om** — klassisk distraktor."}],"rule":"Samme P: **enfase høyere I** · **trefase lavere I per fase** (√3).","exam_strategy":{"look_for":"**Sammenligning** 230 V vs 400 V 3~ — regn begge.","keywords":"«3000 W», «per fase», «L–L».","traps":"Byttet om; «alltid høyere».","elimination":"3000/230≈13; 3000/(1,73×400)≈4,3."},"theory":{"lesson_slug":"vekselstrom-effekt/enfase-trefase","lesson_title":"Enfase og trefase","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/enfase-trefase/VS25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/enfase-trefase/VS25 (VS25)';
  END IF;

  -- vekselstrom-effekt/enfase-trefase/VS26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **L–N ≈ 230 V AC**

Hvorfor riktig svar er riktig
**Enfase stikk** i bolig er **L + N** med **ca. 230 V AC** mellom **L–N**. Dette er spenningen i **P = U × I** og **I = P/U** for stikk-last. **400 V L–L** er **mellom faser** i trefase — ikke stikk. **N–PE** og **L–PE Zs** hører til **jording/måling** — ikke grunnleggende Ib for stikk.

Hva konseptet betyr
Riktig **målepunkt** sikrer riktig **dimensjonering**. Montøren som måler **400 V** på stikk (hvis mulig feiltilkobling) eller bruker **jordingsmål** for strømberegning blander **moduler**. Stikk-last = **230 V L–N enfase**.

Praktisk eksempel fra elektrikerfaget
Montøren skal beregne **Ib for 2000 W stikkovn**: bruker **230 V L–N** → **8,7 A**. Lærling måler **L–L** i feil trinn og får **400 V** — feil kontekst. **N–PE** brukes ved **jordfeil-feilsøking**, ikke P/U på ovn.

⚠️ Typisk eksamensfelle
**400 V på stikk** eller **Zs/N–PE** når oppgaven er **enfase stikk-last**.

Hvorfor de andre svarene er feil
• L–L **400 V** — Trefase spenning; **stikk er enfase L–N ~230 V**.
• L–PE jordingsberegning — Zs/jording — annen modul.
• N–PE for å finne Ib — N–PE gir **ikke Ib**; strøm kommer fra **P/U** med **L–N**.

Huskeregel
Stikk = **L–N ≈ 230 V AC** for P og I.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «stikkontakt», «enfase», «stikk-last».
• Ord som avslører riktig svar: «230 V», «L–N», «stue stikk».
• Distraktorer som ofte lurer: 400 V; jord/Zs; N–PE.
• Slik eliminerer du feil svar: Enfase stikk → L–N 230 V.

Teorikobling
Enfase og trefase (vekselstrom-effekt/enfase-trefase)
THEORY_VEKSELSTROM_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS26","sort_in_lesson":5,"question_id":"VS26","micro_lesson":{"correct_answer":"**L–N ≈ 230 V AC**","why_correct":"**Enfase stikk** i bolig er **L + N** med **ca. 230 V AC** mellom **L–N**. Dette er spenningen i **P = U × I** og **I = P/U** for stikk-last. **400 V L–L** er **mellom faser** i trefase — ikke stikk. **N–PE** og **L–PE Zs** hører til **jording/måling** — ikke grunnleggende Ib for stikk.","concept":"Riktig **målepunkt** sikrer riktig **dimensjonering**. Montøren som måler **400 V** på stikk (hvis mulig feiltilkobling) eller bruker **jordingsmål** for strømberegning blander **moduler**. Stikk-last = **230 V L–N enfase**.","practical":"Montøren skal beregne **Ib for 2000 W stikkovn**: bruker **230 V L–N** → **8,7 A**. Lærling måler **L–L** i feil trinn og får **400 V** — feil kontekst. **N–PE** brukes ved **jordfeil-feilsøking**, ikke P/U på ovn.","exam_trap":"**400 V på stikk** eller **Zs/N–PE** når oppgaven er **enfase stikk-last**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"L–L **400 V**","reason":"Trefase spenning; **stikk er enfase L–N ~230 V**."},{"option_text":"L–PE jordingsberegning","reason":"Zs/jording — annen modul."},{"option_text":"N–PE for å finne Ib","reason":"N–PE gir **ikke Ib**; strøm kommer fra **P/U** med **L–N**."}],"rule":"Stikk = **L–N ≈ 230 V AC** for P og I.","exam_strategy":{"look_for":"«stikkontakt», «enfase», «stikk-last».","keywords":"«230 V», «L–N», «stue stikk».","traps":"400 V; jord/Zs; N–PE.","elimination":"Enfase stikk → L–N 230 V."},"theory":{"lesson_slug":"vekselstrom-effekt/enfase-trefase","lesson_title":"Enfase og trefase","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/enfase-trefase/VS26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/enfase-trefase/VS26 (VS26)';
  END IF;

  -- vekselstrom-effekt/enfase-trefase/VS27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **P = √3 × U_L-L × I × cos φ**

Hvorfor riktig svar er riktig
Standard **trefase aktiv effekt** (symmetrisk): **P = √3 × U_L-L × I × cos φ**, der **U** er **spenning linje–linje (400 V)** og **I** er **fase-/linjestrøm**. **P = 3×U×I** uten definisjon av U (fase vs linje) er tvetydig/feil på ELE3030. **cos φ** må være med for motorlast.

Hva konseptet betyr
Formelen kobler **400 V nett**, **fase-strøm** og **aktiv effekt** for dimensjonering. Montøren gjenkjenner den fra merkeplate **3~** og bruker **1,73** som √3. Uten cos φ for motor gir feil P og Ib.

Praktisk eksempel fra elektrikerfaget
**Kompressor 400 V 3~**: montøren leser **I** og **cos φ**, regner **P** eller omvendt med **√3 × 400**. Lærling bruker **P = 400 × I** uten √3 og cos φ — feil for alt unntatt ren resistiv tilfeldighet.

⚠️ Typisk eksamensfelle
**P = 3UI** uten L–L, **P = UI/√3** (invertert), **uten cos φ** på motor.

Hvorfor de andre svarene er feil
• P = 3 × U × I — Mangler **√3** og klar **U_L-L**-definisjon; feil standardformel.
• P = U × I / √3 — **Invertert** — gir for lav P.
• P = 400 × I (uten cos φ) — Mangler **√3** og **cos φ**; ufullstendig.

Huskeregel
Trefase P: **√3 × U_L-L × I × cos φ** — U er **400 V L–L**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «symmetrisk trefase», «aktiv effekt», «ELE3030».
• Ord som avslører riktig svar: «√3», «U_L-L», «cos φ».
• Distraktorer som ofte lurer: 3UI; delt på √3; uten cos φ.
• Slik eliminerer du feil svar: Velg formel med **√3 × U_L-L × I × cos φ**.

Teorikobling
Enfase og trefase (vekselstrom-effekt/enfase-trefase)
THEORY_VEKSELSTROM_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS27","sort_in_lesson":6,"question_id":"VS27","micro_lesson":{"correct_answer":"**P = √3 × U_L-L × I × cos φ**","why_correct":"Standard **trefase aktiv effekt** (symmetrisk): **P = √3 × U_L-L × I × cos φ**, der **U** er **spenning linje–linje (400 V)** og **I** er **fase-/linjestrøm**. **P = 3×U×I** uten definisjon av U (fase vs linje) er tvetydig/feil på ELE3030. **cos φ** må være med for motorlast.","concept":"Formelen kobler **400 V nett**, **fase-strøm** og **aktiv effekt** for dimensjonering. Montøren gjenkjenner den fra merkeplate **3~** og bruker **1,73** som √3. Uten cos φ for motor gir feil P og Ib.","practical":"**Kompressor 400 V 3~**: montøren leser **I** og **cos φ**, regner **P** eller omvendt med **√3 × 400**. Lærling bruker **P = 400 × I** uten √3 og cos φ — feil for alt unntatt ren resistiv tilfeldighet.","exam_trap":"**P = 3UI** uten L–L, **P = UI/√3** (invertert), **uten cos φ** på motor.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"P = 3 × U × I","reason":"Mangler **√3** og klar **U_L-L**-definisjon; feil standardformel."},{"option_text":"P = U × I / √3","reason":"**Invertert** — gir for lav P."},{"option_text":"P = 400 × I (uten cos φ)","reason":"Mangler **√3** og **cos φ**; ufullstendig."}],"rule":"Trefase P: **√3 × U_L-L × I × cos φ** — U er **400 V L–L**.","exam_strategy":{"look_for":"«symmetrisk trefase», «aktiv effekt», «ELE3030».","keywords":"«√3», «U_L-L», «cos φ».","traps":"3UI; delt på √3; uten cos φ.","elimination":"Velg formel med **√3 × U_L-L × I × cos φ**."},"theory":{"lesson_slug":"vekselstrom-effekt/enfase-trefase","lesson_title":"Enfase og trefase","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/enfase-trefase/VS27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/enfase-trefase/VS27 (VS27)';
  END IF;

  -- vekselstrom-effekt/enfase-trefase/VS28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 1,73**

Hvorfor riktig svar er riktig
**√3 ≈ 1,732** avrundes til **1,73** i all **trefase-regning** på ELE3030 — i **I = P/(√3×U×cos φ)** og **P = √3×U×I×cos φ** når **U** er **linje–linje (L–L)** og **P** er **total aktiv effekt**. Konstanten kommer fra geometrien i et symmetrisk trefasesystem, ikke fra «tre faser = tallet 3». **1,41 ≈ √2** brukes til **RMS–topp** på enfase AC (230 V → ~325 V), **ikke** i trefase strøm- og effektformler. Montøren må ha **1,73** i hode eller på formelark — det er standard avrunding på sensor.

Hva konseptet betyr
**√3** oppstår fordi de tre fasene er **120°** forskjøvet — summen av tre sinusbølger gir annen forbindelse mellom **fase-strøm**, **linje-spenning** og **total effekt** enn i enfase. Montøren trenger ikke utlede beviset, men **må skille √3 (trefase) fra √2 (RMS/topp)** og fra distraktoren **3,0** («tre faser»). Feil konstant gir **feil Ib** — og dermed feil vern- og kabelvurdering på **400 V 3~**-utstyr som komfyr, kompressor og varmepumpe.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer **11 kW komfyr, 400 V 3~**, cos φ ≈ 1: **I = 11000 / (1,73 × 400) ≈ 15,9 A** per fase — han bruker **1,73**, ikke **1,41** fra RMS-topp og ikke **11000/230**. Lærling som regner **47,8 A** har brukt **enfase-spenning** på **trefase merkeplate** — klassisk felt- og eksamen-feil. Ved **5500 W motor 400 V 3~, cos φ 0,85** blir nevneren **1,73 × 400 × 0,85 ≈ 588** og **I ≈ 9,4 A** — igjen med **√3 ≈ 1,73**.

⚠️ Typisk eksamensfelle
**√2 (1,41)** fra RMS-topp brukes i trefase — gir systematisk feil strøm. Like feil: **3,0** fordi oppgaven sier «tre faser», eller **2,00** uten faglig grunn. Sensor forventer **1,73** når formelen inneholder **√3**.

Hvorfor de andre svarene er feil
• 1,41 — **√2** — RMS/topp AC, ikke trefase.
• 2,00 — Ingen standard rolle i disse formlene.
• 3,00 — «Tre faser» ≠ tallet 3 i formelen; **√3 ≈ 1,73**.

Huskeregel
Trefase: **√3 ≈ 1,73** · RMS-topp: **√2 ≈ 1,41** — ikke bytt om.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «√3 avrundet», «ELE3030», «trefase», «400 V 3~», formel med **√3**.
• Ord som avslører riktig svar: «1,73»; distraktor **1,41** (= √2) og **3,00** (= «tre faser»-feil).
• Distraktorer som ofte lurer: √2 fra enfase RMS; tallet 3; tilfeldig 2,00.
• Slik eliminerer du feil svar: Trefase i formel → **1,73**. Enfase RMS-topp → **1,41** — annet spørsmål.

Teorikobling
Enfase og trefase (vekselstrom-effekt/enfase-trefase)
THEORY_VEKSELSTROM_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/enfase-trefase/VS28","sort_in_lesson":7,"question_id":"VS28","micro_lesson":{"correct_answer":"**≈ 1,73**","why_correct":"**√3 ≈ 1,732** avrundes til **1,73** i all **trefase-regning** på ELE3030 — i **I = P/(√3×U×cos φ)** og **P = √3×U×I×cos φ** når **U** er **linje–linje (L–L)** og **P** er **total aktiv effekt**. Konstanten kommer fra geometrien i et symmetrisk trefasesystem, ikke fra «tre faser = tallet 3». **1,41 ≈ √2** brukes til **RMS–topp** på enfase AC (230 V → ~325 V), **ikke** i trefase strøm- og effektformler. Montøren må ha **1,73** i hode eller på formelark — det er standard avrunding på sensor.","concept":"**√3** oppstår fordi de tre fasene er **120°** forskjøvet — summen av tre sinusbølger gir annen forbindelse mellom **fase-strøm**, **linje-spenning** og **total effekt** enn i enfase. Montøren trenger ikke utlede beviset, men **må skille √3 (trefase) fra √2 (RMS/topp)** og fra distraktoren **3,0** («tre faser»). Feil konstant gir **feil Ib** — og dermed feil vern- og kabelvurdering på **400 V 3~**-utstyr som komfyr, kompressor og varmepumpe.","practical":"Montøren dimensjonerer **11 kW komfyr, 400 V 3~**, cos φ ≈ 1: **I = 11000 / (1,73 × 400) ≈ 15,9 A** per fase — han bruker **1,73**, ikke **1,41** fra RMS-topp og ikke **11000/230**. Lærling som regner **47,8 A** har brukt **enfase-spenning** på **trefase merkeplate** — klassisk felt- og eksamen-feil. Ved **5500 W motor 400 V 3~, cos φ 0,85** blir nevneren **1,73 × 400 × 0,85 ≈ 588** og **I ≈ 9,4 A** — igjen med **√3 ≈ 1,73**.","exam_trap":"**√2 (1,41)** fra RMS-topp brukes i trefase — gir systematisk feil strøm. Like feil: **3,0** fordi oppgaven sier «tre faser», eller **2,00** uten faglig grunn. Sensor forventer **1,73** når formelen inneholder **√3**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"1,41","reason":"**√2** — RMS/topp AC, ikke trefase."},{"option_text":"2,00","reason":"Ingen standard rolle i disse formlene."},{"option_text":"3,00","reason":"«Tre faser» ≠ tallet 3 i formelen; **√3 ≈ 1,73**."}],"rule":"Trefase: **√3 ≈ 1,73** · RMS-topp: **√2 ≈ 1,41** — ikke bytt om.","exam_strategy":{"look_for":"«√3 avrundet», «ELE3030», «trefase», «400 V 3~», formel med **√3**.","keywords":"«1,73»; distraktor **1,41** (= √2) og **3,00** (= «tre faser»-feil).","traps":"√2 fra enfase RMS; tallet 3; tilfeldig 2,00.","elimination":"Trefase i formel → **1,73**. Enfase RMS-topp → **1,41** — annet spørsmål."},"theory":{"lesson_slug":"vekselstrom-effekt/enfase-trefase","lesson_title":"Enfase og trefase","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/enfase-trefase/VS28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/enfase-trefase/VS28 (VS28)';
  END IF;

  -- vekselstrom-effekt/cos-fi-reaktiv-effekt/VS29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 8,2 A** (1500 / (230 × 0,8))

Hvorfor riktig svar er riktig
Motor/vifte: **I = P / (U × cos φ) = 1500 / (230 × 0,8) ≈ 8,2 A**. **P/U uten cos φ** gir **6,5 A** — **undervurdering** som kan gi for lite vern og overlast. cos φ = 0,8 betyr at **tilsynelatende effekt S** er høyere enn **P** for samme strømbehov.

Hva konseptet betyr
**cos φ** kobler **aktiv effekt P** (det som gjør arbeid) til **strøm I**. Lavere cos φ → **høyere I** ved samme P. Montøren **må lese cos φ** på merkeplate for motorer og ventilasjon — ikke anta 1,0.

Praktisk eksempel fra elektrikerfaget
Kjøkken **1500 W vifte**, cos φ **0,8**: montøren dimensjonerer for **8,2 A**, ikke **6,5 A**. Ved **B10** (10 A) er margin liten — vurder **B13/B16**. Lærling som ignorerer cos φ risikerer **varmt vern** ved drift.

⚠️ Typisk eksamensfelle
**I = P/U** på motor — **6,5 A** distraktor er bevisst feil.

Hvorfor de andre svarene er feil
• 6,5 A (P/U uten cos φ) — Glemmer cos φ; undervurderer med ca. 26 %.
• 10,0 A — Overdimensjon uten regningsgrunnlag fra oppgaven.
• 4,1 A — Halvering/feil; ikke 1500/(230×0,8).

Huskeregel
Motor Ib: **I = P / (U × cos φ)** — aldri P/U alene.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «cos φ = 0,8», motor/vifte, **P og U gitt**.
• Ord som avslører riktig svar: «1500 W», «0,8» — del på **U×cos φ**.
• Distraktorer som ofte lurer: 6,5 A uten cos φ.
• Slik eliminerer du feil svar: 1500/(230×0,8) ≈ 8,2 A.

Teorikobling
Cos φ og reaktiv effekt (vekselstrom-effekt/cos-fi-reaktiv-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS29","sort_in_lesson":1,"question_id":"VS29","micro_lesson":{"correct_answer":"**≈ 8,2 A** (1500 / (230 × 0,8))","why_correct":"Motor/vifte: **I = P / (U × cos φ) = 1500 / (230 × 0,8) ≈ 8,2 A**. **P/U uten cos φ** gir **6,5 A** — **undervurdering** som kan gi for lite vern og overlast. cos φ = 0,8 betyr at **tilsynelatende effekt S** er høyere enn **P** for samme strømbehov.","concept":"**cos φ** kobler **aktiv effekt P** (det som gjør arbeid) til **strøm I**. Lavere cos φ → **høyere I** ved samme P. Montøren **må lese cos φ** på merkeplate for motorer og ventilasjon — ikke anta 1,0.","practical":"Kjøkken **1500 W vifte**, cos φ **0,8**: montøren dimensjonerer for **8,2 A**, ikke **6,5 A**. Ved **B10** (10 A) er margin liten — vurder **B13/B16**. Lærling som ignorerer cos φ risikerer **varmt vern** ved drift.","exam_trap":"**I = P/U** på motor — **6,5 A** distraktor er bevisst feil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"6,5 A (P/U uten cos φ)","reason":"Glemmer cos φ; undervurderer med ca. 26 %."},{"option_text":"10,0 A","reason":"Overdimensjon uten regningsgrunnlag fra oppgaven."},{"option_text":"4,1 A","reason":"Halvering/feil; ikke 1500/(230×0,8)."}],"rule":"Motor Ib: **I = P / (U × cos φ)** — aldri P/U alene.","exam_strategy":{"look_for":"«cos φ = 0,8», motor/vifte, **P og U gitt**.","keywords":"«1500 W», «0,8» — del på **U×cos φ**.","traps":"6,5 A uten cos φ.","elimination":"1500/(230×0,8) ≈ 8,2 A."},"theory":{"lesson_slug":"vekselstrom-effekt/cos-fi-reaktiv-effekt","lesson_title":"Cos φ og reaktiv effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/cos-fi-reaktiv-effekt/VS29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/cos-fi-reaktiv-effekt/VS29 (VS29)';
  END IF;

  -- vekselstrom-effekt/cos-fi-reaktiv-effekt/VS30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Motoren** (I ≈ 13,3 A vs. ovn ≈ 10,0 A)

Hvorfor riktig svar er riktig
Ovn: **I = 2300/230 = 10,0 A**. Motor: **I = 2300/(230×0,75) ≈ 13,3 A**. **Samme P**, men **lavere cos φ** på motor → **høyere I**. Dette er ren **Ib-formel** — ikke avansert Q-regning nødvendig for sammenligning.

Hva konseptet betyr
**cos φ** påvirker **strøm** ved samme aktiv effekt. Montøren forstår at **2300 W motor** trenger **tykkere kabel/ større vern** enn **2300 W ovn** — viktig ved valg av **samme kurs** (feil!).

Praktisk eksempel fra elektrikerfaget
Garage med **2300 W ovn** og **2300 W kompressor** (cos φ 0,75): montøren summerer **10 + 13,3 ≈ 23,3 A**, ikke **20 A** som «samme effekt»-intuisjon tilsier. Separate kurser anbefales.

⚠️ Typisk eksamensfelle
«**Samme P = samme I**» — ignorerer cos φ.

Hvorfor de andre svarene er feil
• Ovnen — Ovn har **lavere I** (10 A) ved cos φ = 1.
• Lik strøm — samme P — Feil; cos φ skiller dem.
• Kan ikke sammenlignes uten Q-regning — **I = P/(U×cos φ)** er nok her.

Huskeregel
Samme P: **lavere cos φ → høyere I**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: To laster, **samme P**, **ulik cos φ** — sammenlign I.
• Ord som avslører riktig svar: «0,75» vs «1,0», «høyest strøm».
• Distraktorer som ofte lurer: Samme P = samme I.
• Slik eliminerer du feil svar: Regn begge I; motor høyest.

Teorikobling
Cos φ og reaktiv effekt (vekselstrom-effekt/cos-fi-reaktiv-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS30","sort_in_lesson":2,"question_id":"VS30","micro_lesson":{"correct_answer":"**Motoren** (I ≈ 13,3 A vs. ovn ≈ 10,0 A)","why_correct":"Ovn: **I = 2300/230 = 10,0 A**. Motor: **I = 2300/(230×0,75) ≈ 13,3 A**. **Samme P**, men **lavere cos φ** på motor → **høyere I**. Dette er ren **Ib-formel** — ikke avansert Q-regning nødvendig for sammenligning.","concept":"**cos φ** påvirker **strøm** ved samme aktiv effekt. Montøren forstår at **2300 W motor** trenger **tykkere kabel/ større vern** enn **2300 W ovn** — viktig ved valg av **samme kurs** (feil!).","practical":"Garage med **2300 W ovn** og **2300 W kompressor** (cos φ 0,75): montøren summerer **10 + 13,3 ≈ 23,3 A**, ikke **20 A** som «samme effekt»-intuisjon tilsier. Separate kurser anbefales.","exam_trap":"«**Samme P = samme I**» — ignorerer cos φ.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ovnen","reason":"Ovn har **lavere I** (10 A) ved cos φ = 1."},{"option_text":"Lik strøm — samme P","reason":"Feil; cos φ skiller dem."},{"option_text":"Kan ikke sammenlignes uten Q-regning","reason":"**I = P/(U×cos φ)** er nok her."}],"rule":"Samme P: **lavere cos φ → høyere I**.","exam_strategy":{"look_for":"To laster, **samme P**, **ulik cos φ** — sammenlign I.","keywords":"«0,75» vs «1,0», «høyest strøm».","traps":"Samme P = samme I.","elimination":"Regn begge I; motor høyest."},"theory":{"lesson_slug":"vekselstrom-effekt/cos-fi-reaktiv-effekt","lesson_title":"Cos φ og reaktiv effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/cos-fi-reaktiv-effekt/VS30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/cos-fi-reaktiv-effekt/VS30 (VS30)';
  END IF;

  -- vekselstrom-effekt/cos-fi-reaktiv-effekt/VS31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **≈ 0,87** (P/S = 2000/2300)

Hvorfor riktig svar er riktig
**S = U × I = 230 × 10 = 2300 VA**. **cos φ = P/S = 2000/2300 ≈ 0,87**. Aktiv effekt **P** er mindre enn **S** fordi lasten har **reaktiv komponent** — typisk motor eller spole, ikke ren ovn.

Hva konseptet betyr
**cos φ** måler **hvor mye av S som er aktiv P**. Ved **cos φ = 1** ville **P = 2300 W**. Målt **2000 W** viser **cos φ < 1**. Montøren bruker **P, U, I** fra felt til å estimere cos φ ved feilsøking.

Praktisk eksempel fra elektrikerfaget
Verksted **230 V motor**: clamp **I = 10 A**, wattmeter **P = 2000 W**. Montøren regner **cos φ ≈ 0,87** — akseptabelt for mange motorer. Ved **cos φ = 0,5** (distraktor) ville **P = 1150 W** — stemmer ikke med måling.

⚠️ Typisk eksamensfelle
**cos φ = 1** fordi **U og I** er kjent — glemmer at **P < U×I**.

Hvorfor de andre svarene er feil
• 1,00 — Krever **P = 2300 W**; oppgaven har **2000 W**.
• 0,50 — P/S = 0,5 → P = 1150 W; stemmer ikke.
• 0,75 — P/S = 0,75 → P = 1725 W; for lavt.

Huskeregel
**cos φ = P / (U × I)** — regn **S = UI** først.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **P, U, I** gitt — finn cos φ.
• Ord som avslører riktig svar: «2000 W», «10 A», «230 V».
• Distraktorer som ofte lurer: cos φ = 1 automatisk.
• Slik eliminerer du feil svar: S = 2300; 2000/2300 ≈ 0,87.

Teorikobling
Cos φ og reaktiv effekt (vekselstrom-effekt/cos-fi-reaktiv-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS31","sort_in_lesson":3,"question_id":"VS31","micro_lesson":{"correct_answer":"**≈ 0,87** (P/S = 2000/2300)","why_correct":"**S = U × I = 230 × 10 = 2300 VA**. **cos φ = P/S = 2000/2300 ≈ 0,87**. Aktiv effekt **P** er mindre enn **S** fordi lasten har **reaktiv komponent** — typisk motor eller spole, ikke ren ovn.","concept":"**cos φ** måler **hvor mye av S som er aktiv P**. Ved **cos φ = 1** ville **P = 2300 W**. Målt **2000 W** viser **cos φ < 1**. Montøren bruker **P, U, I** fra felt til å estimere cos φ ved feilsøking.","practical":"Verksted **230 V motor**: clamp **I = 10 A**, wattmeter **P = 2000 W**. Montøren regner **cos φ ≈ 0,87** — akseptabelt for mange motorer. Ved **cos φ = 0,5** (distraktor) ville **P = 1150 W** — stemmer ikke med måling.","exam_trap":"**cos φ = 1** fordi **U og I** er kjent — glemmer at **P < U×I**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"1,00","reason":"Krever **P = 2300 W**; oppgaven har **2000 W**."},{"option_text":"0,50","reason":"P/S = 0,5 → P = 1150 W; stemmer ikke."},{"option_text":"0,75","reason":"P/S = 0,75 → P = 1725 W; for lavt."}],"rule":"**cos φ = P / (U × I)** — regn **S = UI** først.","exam_strategy":{"look_for":"**P, U, I** gitt — finn cos φ.","keywords":"«2000 W», «10 A», «230 V».","traps":"cos φ = 1 automatisk.","elimination":"S = 2300; 2000/2300 ≈ 0,87."},"theory":{"lesson_slug":"vekselstrom-effekt/cos-fi-reaktiv-effekt","lesson_title":"Cos φ og reaktiv effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/cos-fi-reaktiv-effekt/VS31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/cos-fi-reaktiv-effekt/VS31 (VS31)';
  END IF;

  -- vekselstrom-effekt/cos-fi-reaktiv-effekt/VS32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ib er undervurdert** — reell I ≈ 4000/(230×0,85) ≈ **20,5 A**, ikke ≈ 17,4 A

Hvorfor riktig svar er riktig
**P/U** med cos φ = 1 antatt: **4000/230 ≈ 17,4 A**. **Riktig motor**: **4000/(230×0,85) ≈ 20,5 A** — **ca. 3 A høyere**. **B16 (16 A)** eller **B20** valgt på 17,4 A er **for lite** — vern kan løse ved drift, kabel varmes.

Hva konseptet betyr
**Anta cos φ = 1 på motor** er **klassisk dimensjoneringsfeil**. Reell strøm følger **cos φ på merkeplate**. Montøren leser **alltid cos φ** for motor/kompressor — kondensatorbank er utenfor pensum, men **riktig Ib-regning** er ikke.

Praktisk eksempel fra elektrikerfaget
Garage **4000 W kompressor**, cos φ **0,85**: montøren oppdager **B16** valgt med **17,4 A-beregning**. Oppgraderer til **B25** etter **20,5 A** reell Ib. Eier informeres om **startstrøm** (utover ren regning) i praksis.

⚠️ Typisk eksamensfelle
Tro beregning er **«konservativ»** eller at **cos φ ikke påvirker Ib** — motsatt for motor.

Hvorfor de andre svarene er feil
• Beregningen er alltid konservativ — trygg margin — **Undervurdering** er **ikke** konservativ — det er **farlig**.
• Strømmen blir lavere enn beregnet — Reell I er **høyere** når cos φ < 1 brukes riktig.
• cos φ påvirker ikke Ib på motor — **Direkte feil** — cos φ er i **I = P/(U×cos φ)**.

Huskeregel
Motor/kompressor: **aldri anta cos φ = 1** uten merkeplate.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Dimensjonert med P/U», «kompressor», **cos φ gitt**.
• Ord som avslører riktig svar: «undervurdert», «20,5 A vs 17,4 A».
• Distraktorer som ofte lurer: Konservativ; cos φ irrelevant.
• Slik eliminerer du feil svar: Regn med cos φ 0,85 → høyere I → undervurdert.

Teorikobling
Cos φ og reaktiv effekt (vekselstrom-effekt/cos-fi-reaktiv-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS32","sort_in_lesson":4,"question_id":"VS32","micro_lesson":{"correct_answer":"**Ib er undervurdert** — reell I ≈ 4000/(230×0,85) ≈ **20,5 A**, ikke ≈ 17,4 A","why_correct":"**P/U** med cos φ = 1 antatt: **4000/230 ≈ 17,4 A**. **Riktig motor**: **4000/(230×0,85) ≈ 20,5 A** — **ca. 3 A høyere**. **B16 (16 A)** eller **B20** valgt på 17,4 A er **for lite** — vern kan løse ved drift, kabel varmes.","concept":"**Anta cos φ = 1 på motor** er **klassisk dimensjoneringsfeil**. Reell strøm følger **cos φ på merkeplate**. Montøren leser **alltid cos φ** for motor/kompressor — kondensatorbank er utenfor pensum, men **riktig Ib-regning** er ikke.","practical":"Garage **4000 W kompressor**, cos φ **0,85**: montøren oppdager **B16** valgt med **17,4 A-beregning**. Oppgraderer til **B25** etter **20,5 A** reell Ib. Eier informeres om **startstrøm** (utover ren regning) i praksis.","exam_trap":"Tro beregning er **«konservativ»** eller at **cos φ ikke påvirker Ib** — motsatt for motor.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Beregningen er alltid konservativ — trygg margin","reason":"**Undervurdering** er **ikke** konservativ — det er **farlig**."},{"option_text":"Strømmen blir lavere enn beregnet","reason":"Reell I er **høyere** når cos φ < 1 brukes riktig."},{"option_text":"cos φ påvirker ikke Ib på motor","reason":"**Direkte feil** — cos φ er i **I = P/(U×cos φ)**."}],"rule":"Motor/kompressor: **aldri anta cos φ = 1** uten merkeplate.","exam_strategy":{"look_for":"«Dimensjonert med P/U», «kompressor», **cos φ gitt**.","keywords":"«undervurdert», «20,5 A vs 17,4 A».","traps":"Konservativ; cos φ irrelevant.","elimination":"Regn med cos φ 0,85 → høyere I → undervurdert."},"theory":{"lesson_slug":"vekselstrom-effekt/cos-fi-reaktiv-effekt","lesson_title":"Cos φ og reaktiv effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/cos-fi-reaktiv-effekt/VS32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/cos-fi-reaktiv-effekt/VS32 (VS32)';
  END IF;

  -- vekselstrom-effekt/cos-fi-reaktiv-effekt/VS33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **S = U × I** (VA)

Hvorfor riktig svar er riktig
Enfase **tilsynelatende effekt**: **S = U × I**, enhet **VA** (volt-ampere). **Aktiv effekt**: **P = S × cos φ** (watt). **S = P × cos φ** er **feil** — inverterer forholdet. Montøren skiller **VA** og **W** på merkeplate og måler.

Hva konseptet betyr
**S** beskriver **total «strømleveranse»** fra nett — både aktiv og reaktiv del. **P** er den delen som blir **nyttig arbeid/varme**. Uten **S** kan man ikke finne **cos φ = P/S**. Eksamen tester **enheter**: VA vs W vs kWh.

Praktisk eksempel fra elektrikerfaget
Motor **U = 230 V**, **I = 10 A**: montøren regner **S = 2300 VA**. Med **P = 2000 W** blir **cos φ = 2000/2300**. Lærling som sier **S = P × cos φ** får **1600** — feil størrelsesorden og enhet.

⚠️ Typisk eksamensfelle
**S = P × cos φ** eller **kWh/time** — feil formel/enhet.

Hvorfor de andre svarene er feil
• S = P × cos φ — Feil; riktig er **P = S × cos φ**.
• S = Q / U — Ikke standard definisjon for S på dette nivået.
• S = kWh per time — kWh/time ≈ **kW (P)**, ikke **S i VA**.

Huskeregel
Enfase: **S = U × I (VA)** · **P = S × cos φ (W)**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Definisjon **S**, **enfase**, **enhet VA**.
• Ord som avslører riktig svar: «tilsynelatende effekt», «VA».
• Distraktorer som ofte lurer: P×cos φ; kWh.
• Slik eliminerer du feil svar: S = UI → velg VA-svaret.

Teorikobling
Cos φ og reaktiv effekt (vekselstrom-effekt/cos-fi-reaktiv-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS33","sort_in_lesson":5,"question_id":"VS33","micro_lesson":{"correct_answer":"**S = U × I** (VA)","why_correct":"Enfase **tilsynelatende effekt**: **S = U × I**, enhet **VA** (volt-ampere). **Aktiv effekt**: **P = S × cos φ** (watt). **S = P × cos φ** er **feil** — inverterer forholdet. Montøren skiller **VA** og **W** på merkeplate og måler.","concept":"**S** beskriver **total «strømleveranse»** fra nett — både aktiv og reaktiv del. **P** er den delen som blir **nyttig arbeid/varme**. Uten **S** kan man ikke finne **cos φ = P/S**. Eksamen tester **enheter**: VA vs W vs kWh.","practical":"Motor **U = 230 V**, **I = 10 A**: montøren regner **S = 2300 VA**. Med **P = 2000 W** blir **cos φ = 2000/2300**. Lærling som sier **S = P × cos φ** får **1600** — feil størrelsesorden og enhet.","exam_trap":"**S = P × cos φ** eller **kWh/time** — feil formel/enhet.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"S = P × cos φ","reason":"Feil; riktig er **P = S × cos φ**."},{"option_text":"S = Q / U","reason":"Ikke standard definisjon for S på dette nivået."},{"option_text":"S = kWh per time","reason":"kWh/time ≈ **kW (P)**, ikke **S i VA**."}],"rule":"Enfase: **S = U × I (VA)** · **P = S × cos φ (W)**.","exam_strategy":{"look_for":"Definisjon **S**, **enfase**, **enhet VA**.","keywords":"«tilsynelatende effekt», «VA».","traps":"P×cos φ; kWh.","elimination":"S = UI → velg VA-svaret."},"theory":{"lesson_slug":"vekselstrom-effekt/cos-fi-reaktiv-effekt","lesson_title":"Cos φ og reaktiv effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/cos-fi-reaktiv-effekt/VS33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/cos-fi-reaktiv-effekt/VS33 (VS33)';
  END IF;

  -- vekselstrom-effekt/cos-fi-reaktiv-effekt/VS34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **kWh forbruk følger aktiv effekt P** — Q påvirker **I/S**, ikke kWh direkte

Hvorfor riktig svar er riktig
**Strømregning (kWh)** måler **aktiv energi** over tid — **E = P × t**. **Reaktiv effekt Q** påvirker **strøm I** og **S = UI**, men **faktureres ikke som kWh** på standard husstandsmåler (simplified pensum). **cos φ nær 1** er mål — **cos φ = 0** er teoretisk ekstrem distraktor.

Hva konseptet betyr
Montøren skiller **hva strømselskapet fakturerer** (kWh fra **P**) fra **høyere strøm** pga. **Q** (dimensjonering, varme i kabel). Motor med lav cos φ kan ha **høy I** uten proporsjonalt høyere **kWh** — avhenger av **P**, ikke Q alene.

Praktisk eksempel fra elektrikerfaget
Garage **kompressor** med **cos φ 0,85**: montøren dimensjonerer kabel for **høy I**, forklarer eier at **kWh** følger **faktisk P (watt)** på wattmeter — **Q** er grunn til at **sikring** må dimensjoneres for **I**, ikke bare P/U.

⚠️ Typisk eksamensfelle
Tro **Q vises som kWh** på måler, eller **cos φ = 0** er best.

Hvorfor de andre svarene er feil
• Q vises direkte på strømmåleren som kWh — Standard måler viser **kWh (aktiv energi)**, ikke Q direkte.
• cos φ = 0 er målet for alle anlegg — **cos φ nær 1** er effektivt; 0 er teoretisk, ikke mål.
• Q erstatter P i P = U × I — **P = U × I × cos φ** (aktiv); Q er **separat** reaktiv komponent.

Huskeregel
**kWh følger P** · **Q driver I/S** — dimensjoner for **I**, regn kWh på **P**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **Q vs kWh** — hva påvirker hva.
• Ord som avslører riktig svar: «strømregning», «kWh», «reaktiv».
• Distraktorer som ofte lurer: Q = kWh; cos φ = 0 mål.
• Slik eliminerer du feil svar: kWh = P×t; Q påvirker I, ikke kWh direkte.

Teorikobling
Cos φ og reaktiv effekt (vekselstrom-effekt/cos-fi-reaktiv-effekt)
THEORY_VEKSELSTROM_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/cos-fi-reaktiv-effekt/VS34","sort_in_lesson":6,"question_id":"VS34","micro_lesson":{"correct_answer":"**kWh forbruk følger aktiv effekt P** — Q påvirker **I/S**, ikke kWh direkte","why_correct":"**Strømregning (kWh)** måler **aktiv energi** over tid — **E = P × t**. **Reaktiv effekt Q** påvirker **strøm I** og **S = UI**, men **faktureres ikke som kWh** på standard husstandsmåler (simplified pensum). **cos φ nær 1** er mål — **cos φ = 0** er teoretisk ekstrem distraktor.","concept":"Montøren skiller **hva strømselskapet fakturerer** (kWh fra **P**) fra **høyere strøm** pga. **Q** (dimensjonering, varme i kabel). Motor med lav cos φ kan ha **høy I** uten proporsjonalt høyere **kWh** — avhenger av **P**, ikke Q alene.","practical":"Garage **kompressor** med **cos φ 0,85**: montøren dimensjonerer kabel for **høy I**, forklarer eier at **kWh** følger **faktisk P (watt)** på wattmeter — **Q** er grunn til at **sikring** må dimensjoneres for **I**, ikke bare P/U.","exam_trap":"Tro **Q vises som kWh** på måler, eller **cos φ = 0** er best.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Q vises direkte på strømmåleren som kWh","reason":"Standard måler viser **kWh (aktiv energi)**, ikke Q direkte."},{"option_text":"cos φ = 0 er målet for alle anlegg","reason":"**cos φ nær 1** er effektivt; 0 er teoretisk, ikke mål."},{"option_text":"Q erstatter P i P = U × I","reason":"**P = U × I × cos φ** (aktiv); Q er **separat** reaktiv komponent."}],"rule":"**kWh følger P** · **Q driver I/S** — dimensjoner for **I**, regn kWh på **P**.","exam_strategy":{"look_for":"**Q vs kWh** — hva påvirker hva.","keywords":"«strømregning», «kWh», «reaktiv».","traps":"Q = kWh; cos φ = 0 mål.","elimination":"kWh = P×t; Q påvirker I, ikke kWh direkte."},"theory":{"lesson_slug":"vekselstrom-effekt/cos-fi-reaktiv-effekt","lesson_title":"Cos φ og reaktiv effekt","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/cos-fi-reaktiv-effekt/VS34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/cos-fi-reaktiv-effekt/VS34 (VS34)';
  END IF;

  -- vekselstrom-effekt/eksamen-feil/VS35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **I ≈ 9,4 A** — **B16 OK** for Ib (sjekk startstrøm/Iz i praksis — utenfor ren regning)

Hvorfor riktig svar er riktig
**Trefase kompressor** på **400 V L–L** med **cos φ = 0,85** krever full formel: **I = P / (√3 × U × cos φ)**. Med **P = 5500 W**, **U = 400 V** og **√3 ≈ 1,73** blir nevneren 1,73 × 400 × 0,85 ≈ **588**, og **I ≈ 5500/588 ≈ 9,4 A**. **B16 (In = 16 A)** har god margin over **Ib ≈ 9,4 A** for normal drift. Klassisk distraktor **5500/230 ≈ 23,9 A** bruker **feil spenning** (enfase stikk i stedet for trefase L–L). Oppgaven er **ELE3030-nivå**: ren **Ib-regning** — **startstrøm (inrush)** og **Iz-tabell** nevnes som **felt utover ren regning**, ikke som grunn til å velge B25 uten tall.

Hva konseptet betyr
Integrert **eksamensoppgave** kombinerer **trefase**, **cos φ < 1** og **vern-vurdering (Ib vs. In)**. Montøren må **lese merkeplate** (400 V 3~) før regning, bruke **√3** og **cos φ**, og sammenligne **Ib** med **In** — uten å hoppe til **Iz** eller industridimensjonering. Modulen eier **formel og oversikt**; vern-modulen eier **utløsningstid, inrush og koordinering** i dybde.

Praktisk eksempel fra elektrikerfaget
Verksted får ny **5500 W skruekompressor**, merkeplate **400 V 3~, cos φ 0,85**. Montøren regner **9,4 A**, sjekker **eksisterende 3-pol B16** — **OK for Ib** ved normal drift. Han noterer i rapport: «Ved oppstart kan **inrush** kort overstige Ib — vernkarakteristikk vurderes ved behov (vern-modul).» Lærling som regner **5500/230** og krever **B25** har **feil systemspenning** og overdimensjonerer unødig.

⚠️ Typisk eksamensfelle
**5500/230 ≈ 23,9 A** på **400 V trefase**-oppgave — sensor bruker dette som distraktor; eller **15,9 A** ved å glemme **cos φ 0,85**.

Hvorfor de andre svarene er feil
• I ≈ 23,9 A — B16 for lite — **230 V enfase-feil** på trefase kompressor.
• I ≈ 15,9 A — cos φ irrelevant — 11 kW/1,73×400 uten cos φ; feil effekt og ignorerer cos φ 0,85.
• I ≈ 6,5 A — B16 stort nok — For lavt; P/U uten √3 og cos φ.

Huskeregel
**400 V 3~ motor**: **I = P/(1,73×400×cos φ)** — sjekk **In** mot Ib.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: **400 V 3~**, **cos φ**, **B16** — full trefaseformel.
• Ord som avslører riktig svar: «5500 W», «0,85», «3~».
• Distraktorer som ofte lurer: 230 V; uten cos φ.
• Slik eliminerer du feil svar: 5500/(1,73×400×0,85) ≈ 9,4 A → B16 OK.

Teorikobling
Typiske eksamensoppgaver og feil (vekselstrom-effekt/eksamen-feil)
THEORY_VEKSELSTROM_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS35","sort_in_lesson":1,"question_id":"VS35","micro_lesson":{"correct_answer":"**I ≈ 9,4 A** — **B16 OK** for Ib (sjekk startstrøm/Iz i praksis — utenfor ren regning)","why_correct":"**Trefase kompressor** på **400 V L–L** med **cos φ = 0,85** krever full formel: **I = P / (√3 × U × cos φ)**. Med **P = 5500 W**, **U = 400 V** og **√3 ≈ 1,73** blir nevneren 1,73 × 400 × 0,85 ≈ **588**, og **I ≈ 5500/588 ≈ 9,4 A**. **B16 (In = 16 A)** har god margin over **Ib ≈ 9,4 A** for normal drift. Klassisk distraktor **5500/230 ≈ 23,9 A** bruker **feil spenning** (enfase stikk i stedet for trefase L–L). Oppgaven er **ELE3030-nivå**: ren **Ib-regning** — **startstrøm (inrush)** og **Iz-tabell** nevnes som **felt utover ren regning**, ikke som grunn til å velge B25 uten tall.","concept":"Integrert **eksamensoppgave** kombinerer **trefase**, **cos φ < 1** og **vern-vurdering (Ib vs. In)**. Montøren må **lese merkeplate** (400 V 3~) før regning, bruke **√3** og **cos φ**, og sammenligne **Ib** med **In** — uten å hoppe til **Iz** eller industridimensjonering. Modulen eier **formel og oversikt**; vern-modulen eier **utløsningstid, inrush og koordinering** i dybde.","practical":"Verksted får ny **5500 W skruekompressor**, merkeplate **400 V 3~, cos φ 0,85**. Montøren regner **9,4 A**, sjekker **eksisterende 3-pol B16** — **OK for Ib** ved normal drift. Han noterer i rapport: «Ved oppstart kan **inrush** kort overstige Ib — vernkarakteristikk vurderes ved behov (vern-modul).» Lærling som regner **5500/230** og krever **B25** har **feil systemspenning** og overdimensjonerer unødig.","exam_trap":"**5500/230 ≈ 23,9 A** på **400 V trefase**-oppgave — sensor bruker dette som distraktor; eller **15,9 A** ved å glemme **cos φ 0,85**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"I ≈ 23,9 A — B16 for lite","reason":"**230 V enfase-feil** på trefase kompressor."},{"option_text":"I ≈ 15,9 A — cos φ irrelevant","reason":"11 kW/1,73×400 uten cos φ; feil effekt og ignorerer cos φ 0,85."},{"option_text":"I ≈ 6,5 A — B16 stort nok","reason":"For lavt; P/U uten √3 og cos φ."}],"rule":"**400 V 3~ motor**: **I = P/(1,73×400×cos φ)** — sjekk **In** mot Ib.","exam_strategy":{"look_for":"**400 V 3~**, **cos φ**, **B16** — full trefaseformel.","keywords":"«5500 W», «0,85», «3~».","traps":"230 V; uten cos φ.","elimination":"5500/(1,73×400×0,85) ≈ 9,4 A → B16 OK."},"theory":{"lesson_slug":"vekselstrom-effekt/eksamen-feil","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/eksamen-feil/VS35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/eksamen-feil/VS35 (VS35)';
  END IF;

  -- vekselstrom-effekt/eksamen-feil/VS36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **AC eller DC?** (nett vs. batteri)

Hvorfor riktig svar er riktig
**5-stegs sjekkliste** (L6): **(1) AC eller DC?** → **(2) enfase eller trefase?** → **(3) cos φ?** → **(4) riktig formel** → **(5) enheter**. Før du regner **√3** eller **Iz**, må du vite om det er **AC nett** eller **DC batteri/solcelle** — ulike formler og sikkerhetskontekst.

Hva konseptet betyr
Eksamen tester **prosedyre**, ikke bare regning. **Steg 1** unngår **DC-formler på AC-motor** og omvendt. **Iz-tabell** = NEK/kabel-modul · **enlinje** = kretsskjema-modul — kommer **etter** systemtype er avklart.

Praktisk eksempel fra elektrikerfaget
Lærling får oppgave med **230 V motor**: montøren spør «**AC eller DC?**» først — merkeplate **230 V AC** → enfase AC-formler. Hadde det vært **24 V DC styring**, ville **√3 og cos φ** vært feil spor.

⚠️ Typisk eksamensfelle
Hoppe til **√3** eller **Iz** uten **AC/DC** og **enfase/trefase** — feil rekkefølge.

Hvorfor de andre svarene er feil
• Regn √3 umiddelbart — Steg 2–3 mangler; **230 V motor** kan være **enfase** uten √3.
• Slå opp Iz-tabell — **NEK/kabel** — ikke steg 1 i vekselstrøm-sjekkliste.
• Tegn enlinjeskjema — **Kretsskjema-modul** — ikke første steg for «finn I».

Huskeregel
Sjekkliste: **AC/DC → 1~/3~ → cos φ → formel → enheter**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «**steg 1**», «**5-stegs sjekkliste**», «finn I».
• Ord som avslører riktig svar: «AC eller DC» — alltid først.
• Distraktorer som ofte lurer: √3; Iz; enlinje.
• Slik eliminerer du feil svar: Steg 1 = systemtype AC/DC.

Teorikobling
Typiske eksamensoppgaver og feil (vekselstrom-effekt/eksamen-feil)
THEORY_VEKSELSTROM_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS36","sort_in_lesson":2,"question_id":"VS36","micro_lesson":{"correct_answer":"**AC eller DC?** (nett vs. batteri)","why_correct":"**5-stegs sjekkliste** (L6): **(1) AC eller DC?** → **(2) enfase eller trefase?** → **(3) cos φ?** → **(4) riktig formel** → **(5) enheter**. Før du regner **√3** eller **Iz**, må du vite om det er **AC nett** eller **DC batteri/solcelle** — ulike formler og sikkerhetskontekst.","concept":"Eksamen tester **prosedyre**, ikke bare regning. **Steg 1** unngår **DC-formler på AC-motor** og omvendt. **Iz-tabell** = NEK/kabel-modul · **enlinje** = kretsskjema-modul — kommer **etter** systemtype er avklart.","practical":"Lærling får oppgave med **230 V motor**: montøren spør «**AC eller DC?**» først — merkeplate **230 V AC** → enfase AC-formler. Hadde det vært **24 V DC styring**, ville **√3 og cos φ** vært feil spor.","exam_trap":"Hoppe til **√3** eller **Iz** uten **AC/DC** og **enfase/trefase** — feil rekkefølge.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Regn √3 umiddelbart","reason":"Steg 2–3 mangler; **230 V motor** kan være **enfase** uten √3."},{"option_text":"Slå opp Iz-tabell","reason":"**NEK/kabel** — ikke steg 1 i vekselstrøm-sjekkliste."},{"option_text":"Tegn enlinjeskjema","reason":"**Kretsskjema-modul** — ikke første steg for «finn I»."}],"rule":"Sjekkliste: **AC/DC → 1~/3~ → cos φ → formel → enheter**.","exam_strategy":{"look_for":"«**steg 1**», «**5-stegs sjekkliste**», «finn I».","keywords":"«AC eller DC» — alltid først.","traps":"√3; Iz; enlinje.","elimination":"Steg 1 = systemtype AC/DC."},"theory":{"lesson_slug":"vekselstrom-effekt/eksamen-feil","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/eksamen-feil/VS36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/eksamen-feil/VS36 (VS36)';
  END IF;

  -- vekselstrom-effekt/eksamen-feil/VS37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Dette hører primært til jording/vern-modulen** — ikke kjernen i vekselstrøm

Hvorfor riktig svar er riktig
**Zs (loop impedance)**, **Ik**, **utløsningstid** og **vern mot jordfeil** hører til **jording/vern-modulen**. Vekselstrøm-modulen kan **peke** dit (f.eks. «sjekk Zs i vern-modul»), men **eier ikke** Zs-beregningen på ELE3030. Modulgrense-forståelse unngår **tidssløsing på feil pensum**.

Hva konseptet betyr
ELE3030 er **modulært**. Montøren vet **hva vekselstrøm dekker**: **P, I, U, cos φ, √3, kWh, η intro** — ikke **full jordfeil-beregning**. Eksamen kan teste om kandidaten **gjenkjenner** tema utenfor kjerne.

Praktisk eksempel fra elektrikerfaget
Teorilærling blir spurt om **Zs ved endepunkt**: svarer «**det lærer vi i jording/vern** — her regner vi **Ib** fra merkeplate». Viser **moduldisiplin** — ikke avviser viktigheten av Zs, men **plasserer** det riktig.

⚠️ Typisk eksamensfelle
Prøve **Zs = U/I fra last** eller **blande √3/P×cos φ** — improvisert feilformel.

Hvorfor de andre svarene er feil
• Zs = U/I fra lasten — Feil fysikk og feil modul; Zs er **impedans i feilsløyfe**, ikke last U/I.
• Zs = √3 × U × I — Meningsløs kombinasjon; ingen Zs-definisjon.
• Zs = P × cos φ — Blander effekt og impedans.

Huskeregel
**Zs, Ik, utløsning** → **jording/vern-modul** — ikke vekselstrøm-kjerne.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «**Zs**», «**modulgrense**», «ikke kjernen».
• Ord som avslører riktig svar: «jording/vern-modulen».
• Distraktorer som ofte lurer: Improviserte formler med U/I eller √3.
• Slik eliminerer du feil svar: Zs → jording/vern — pek til riktig modul.

Teorikobling
Typiske eksamensoppgaver og feil (vekselstrom-effekt/eksamen-feil)
THEORY_VEKSELSTROM_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS37","sort_in_lesson":3,"question_id":"VS37","micro_lesson":{"correct_answer":"**Dette hører primært til jording/vern-modulen** — ikke kjernen i vekselstrøm","why_correct":"**Zs (loop impedance)**, **Ik**, **utløsningstid** og **vern mot jordfeil** hører til **jording/vern-modulen**. Vekselstrøm-modulen kan **peke** dit (f.eks. «sjekk Zs i vern-modul»), men **eier ikke** Zs-beregningen på ELE3030. Modulgrense-forståelse unngår **tidssløsing på feil pensum**.","concept":"ELE3030 er **modulært**. Montøren vet **hva vekselstrøm dekker**: **P, I, U, cos φ, √3, kWh, η intro** — ikke **full jordfeil-beregning**. Eksamen kan teste om kandidaten **gjenkjenner** tema utenfor kjerne.","practical":"Teorilærling blir spurt om **Zs ved endepunkt**: svarer «**det lærer vi i jording/vern** — her regner vi **Ib** fra merkeplate». Viser **moduldisiplin** — ikke avviser viktigheten av Zs, men **plasserer** det riktig.","exam_trap":"Prøve **Zs = U/I fra last** eller **blande √3/P×cos φ** — improvisert feilformel.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Zs = U/I fra lasten","reason":"Feil fysikk og feil modul; Zs er **impedans i feilsløyfe**, ikke last U/I."},{"option_text":"Zs = √3 × U × I","reason":"Meningsløs kombinasjon; ingen Zs-definisjon."},{"option_text":"Zs = P × cos φ","reason":"Blander effekt og impedans."}],"rule":"**Zs, Ik, utløsning** → **jording/vern-modul** — ikke vekselstrøm-kjerne.","exam_strategy":{"look_for":"«**Zs**», «**modulgrense**», «ikke kjernen».","keywords":"«jording/vern-modulen».","traps":"Improviserte formler med U/I eller √3.","elimination":"Zs → jording/vern — pek til riktig modul."},"theory":{"lesson_slug":"vekselstrom-effekt/eksamen-feil","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/eksamen-feil/VS37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/eksamen-feil/VS37 (VS37)';
  END IF;

  -- vekselstrom-effekt/eksamen-feil/VS38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **cos φ nær 1 er effektivt** — **0 er teoretisk ekstrem**, ikke mål

Hvorfor riktig svar er riktig
**cos φ = 1** betyr **all S er aktiv P** — mest effektivt. **cos φ = 0** betyr **ingen aktiv effekt** (teoretisk ren reaktiv last) — **ikke mål** for installasjon. **cos φ nær 1** reduserer **unødvendig strøm** og **S**. Distraktoren «cos φ = 0 gir lavest strøm» er **logisk felle** — ved cos φ = 0 er **P = 0**, ikke «best anlegg».

Hva konseptet betyr
Montøren forstår **cos φ som effektivitetsmål**, ikke «null er best». **Motor** har **cos φ < 1** pga. magnetisering, men **nær 1** er ønskelig. Eksamen bruker **cos φ = 0** som **bevisst distraktor** (teori P2-5).

Praktisk eksempel fra elektrikerfaget
Eier spør om **cos φ på regninga**: montøren forklarer at **høy cos φ (nær 1)** betyr **mindre «sløsing»** i strøm — **ikke** at null er ideal. **Kondensatorbank** er utenfor pensum, men **målet** er forstått.

⚠️ Typisk eksamensfelle
**«cos φ = 0 er best»** — høres «teknisk» ut med «ingen reaktiv strøm», men er **feil mål**.

Hvorfor de andre svarene er feil
• Ja — ingen reaktiv strøm — Ingen reaktiv strøm ved cos φ = 0, men **ingen nyttig P heller** — ikke «best».
• cos φ = 0 er standard for norske boliger — Boliger har **blandet last** med cos φ **varierende**, typisk **mot 1** for varme, **<1** for motor — aldri **0** som standard.
• cos φ gjelder bare trefase — **cos φ gjelder enfase og trefase** AC.

Huskeregel
**cos φ nær 1 = effektivt** · **cos φ = 0 = teori, ikke mål**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «**cos φ = 0** best» — distraktor — tenk **mål nær 1**.
• Ord som avslører riktig svar: «teoretisk ekstrem», «nær 1 effektivt».
• Distraktorer som ofte lurer: «ingen reaktiv strøm = best».
• Slik eliminerer du feil svar: Mål = nær 1, ikke 0.

Teorikobling
Typiske eksamensoppgaver og feil (vekselstrom-effekt/eksamen-feil)
THEORY_VEKSELSTROM_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS38","sort_in_lesson":4,"question_id":"VS38","micro_lesson":{"correct_answer":"**cos φ nær 1 er effektivt** — **0 er teoretisk ekstrem**, ikke mål","why_correct":"**cos φ = 1** betyr **all S er aktiv P** — mest effektivt. **cos φ = 0** betyr **ingen aktiv effekt** (teoretisk ren reaktiv last) — **ikke mål** for installasjon. **cos φ nær 1** reduserer **unødvendig strøm** og **S**. Distraktoren «cos φ = 0 gir lavest strøm» er **logisk felle** — ved cos φ = 0 er **P = 0**, ikke «best anlegg».","concept":"Montøren forstår **cos φ som effektivitetsmål**, ikke «null er best». **Motor** har **cos φ < 1** pga. magnetisering, men **nær 1** er ønskelig. Eksamen bruker **cos φ = 0** som **bevisst distraktor** (teori P2-5).","practical":"Eier spør om **cos φ på regninga**: montøren forklarer at **høy cos φ (nær 1)** betyr **mindre «sløsing»** i strøm — **ikke** at null er ideal. **Kondensatorbank** er utenfor pensum, men **målet** er forstått.","exam_trap":"**«cos φ = 0 er best»** — høres «teknisk» ut med «ingen reaktiv strøm», men er **feil mål**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ja — ingen reaktiv strøm","reason":"Ingen reaktiv strøm ved cos φ = 0, men **ingen nyttig P heller** — ikke «best»."},{"option_text":"cos φ = 0 er standard for norske boliger","reason":"Boliger har **blandet last** med cos φ **varierende**, typisk **mot 1** for varme, **<1** for motor — aldri **0** som standard."},{"option_text":"cos φ gjelder bare trefase","reason":"**cos φ gjelder enfase og trefase** AC."}],"rule":"**cos φ nær 1 = effektivt** · **cos φ = 0 = teori, ikke mål**.","exam_strategy":{"look_for":"«**cos φ = 0** best» — distraktor — tenk **mål nær 1**.","keywords":"«teoretisk ekstrem», «nær 1 effektivt».","traps":"«ingen reaktiv strøm = best».","elimination":"Mål = nær 1, ikke 0."},"theory":{"lesson_slug":"vekselstrom-effekt/eksamen-feil","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/eksamen-feil/VS38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/eksamen-feil/VS38 (VS38)';
  END IF;

  -- vekselstrom-effekt/eksamen-feil/VS39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ib ≈ 21,7 A** — **over B16** (5000/230) · egen kurs nødvendig

Hvorfor riktig svar er riktig
Sum **P = 3000 + 2000 = 5000 W**. cos φ = 1: **Ib = 5000/230 ≈ 21,7 A**. **B16 (In = 16 A)** er **overskredet** — **egen kurs** eller **fjern tilleggsvarme** nødvendig. Klassisk **eksamen-feil** i felt: eier «kobler på» uten å summere **Ib**.

Hva konseptet betyr
**Samme kurs = sum Ib** ved samtidig drift. Montøren vurderer **tilleggslast** mot **In**, ikke bare «hver for seg under B16». **3000 W alene** ≈ **13 A** — OK; **+2000 W** → **21,7 A** — **ikke OK**.

Praktisk eksempel fra elektrikerfaget
Hybel: **bereder 3000 W** på **B16**. Eier installerer **2000 W panelovn** på samme kurs. Montøren måler **overlast**, regner **21,7 A**, **flytter ovn til egen kurs B16**. Dokumenterer **Ib-sum** i eiers brukerveiledning.

⚠️ Typisk eksamensfelle
Regne **bare bereder (13 A)** eller **17,4 A** uten full sum — **ikke se 5000 W total**.

Hvorfor de andre svarene er feil
• Ib ≈ 8,7 A — fortsatt OK — 2000 W alene; ignorerer **3000 W bereder**.
• Ib ≈ 13 A — OK med margin — Kun **bereder**; tilleggsvarme **ikke** inkludert.
• Ib ≈ 17,4 A — grenseverdi OK — 4000 W sum; oppgaven har **5000 W** → **21,7 A**.

Huskeregel
Tillegg på **samme kurs**: **sum alle P** → **Ib** → sammenlign **In**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «**allerede** bereder» + «**tillegg**» — **sum**.
• Ord som avslører riktig svar: «5000 W», «21,7 A», «over B16».
• Distraktorer som ofte lurer: Enkeltlast-tall; 4000 W sum.
• Slik eliminerer du feil svar: 5000/230 ≈ 21,7 > 16 → egen kurs.

Teorikobling
Typiske eksamensoppgaver og feil (vekselstrom-effekt/eksamen-feil)
THEORY_VEKSELSTROM_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS39","sort_in_lesson":5,"question_id":"VS39","micro_lesson":{"correct_answer":"**Ib ≈ 21,7 A** — **over B16** (5000/230) · egen kurs nødvendig","why_correct":"Sum **P = 3000 + 2000 = 5000 W**. cos φ = 1: **Ib = 5000/230 ≈ 21,7 A**. **B16 (In = 16 A)** er **overskredet** — **egen kurs** eller **fjern tilleggsvarme** nødvendig. Klassisk **eksamen-feil** i felt: eier «kobler på» uten å summere **Ib**.","concept":"**Samme kurs = sum Ib** ved samtidig drift. Montøren vurderer **tilleggslast** mot **In**, ikke bare «hver for seg under B16». **3000 W alene** ≈ **13 A** — OK; **+2000 W** → **21,7 A** — **ikke OK**.","practical":"Hybel: **bereder 3000 W** på **B16**. Eier installerer **2000 W panelovn** på samme kurs. Montøren måler **overlast**, regner **21,7 A**, **flytter ovn til egen kurs B16**. Dokumenterer **Ib-sum** i eiers brukerveiledning.","exam_trap":"Regne **bare bereder (13 A)** eller **17,4 A** uten full sum — **ikke se 5000 W total**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ib ≈ 8,7 A — fortsatt OK","reason":"2000 W alene; ignorerer **3000 W bereder**."},{"option_text":"Ib ≈ 13 A — OK med margin","reason":"Kun **bereder**; tilleggsvarme **ikke** inkludert."},{"option_text":"Ib ≈ 17,4 A — grenseverdi OK","reason":"4000 W sum; oppgaven har **5000 W** → **21,7 A**."}],"rule":"Tillegg på **samme kurs**: **sum alle P** → **Ib** → sammenlign **In**.","exam_strategy":{"look_for":"«**allerede** bereder» + «**tillegg**» — **sum**.","keywords":"«5000 W», «21,7 A», «over B16».","traps":"Enkeltlast-tall; 4000 W sum.","elimination":"5000/230 ≈ 21,7 > 16 → egen kurs."},"theory":{"lesson_slug":"vekselstrom-effekt/eksamen-feil","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/eksamen-feil/VS39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/eksamen-feil/VS39 (VS39)';
  END IF;

  -- vekselstrom-effekt/eksamen-feil/VS40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Transformatorberegning og star-delta-motor**

Hvorfor riktig svar er riktig
**Modulen `vekselstrom-effekt`** dekker **AC-effekt, enfase/trefase intro, √3, cos φ intro, kWh, virkningsgrad η og typiske regne- og feilscenarier** på ELE3030-nivå. **Transformatorberegning** (omsetning, tap, dimensjonering) og **star-delta (Y/Δ) motortilkobling** (dreiemoment, start, omkobling) ligger **utenfor kjerne** — de hører til **elkraft/industri** og utdypes senere. **P = U × I × cos φ**, **spenningsfall med Ohm**, og **kWh fra P × t** er **eksplisitt innhold** i L1–L6 og derfor **ikke** riktig svar på «utenfor kjerne».

Hva konseptet betyr
**Modulscope** hjelper kandidaten **fokusere pensum** og **gjenkjenne distraktorer** som ser «elektriske» ut men tilhører **annen modul eller høyere utdanning**. Teori v1.0.1 lister **transformator og star-delta** som **eksplisitt utenfor** — viktig for **eksamensforberedelse** slik at tid brukes på **√3, cos φ, Ib og kWh**, ikke industridypdykk montøren ikke skal mestre på ELE3030.

Praktisk eksempel fra elektrikerfaget
Lærling leser **star-delta** i lærebok og spør montøren: «Er dette pensum til teoriprøven?» Montøren svarer: «**ELE3030 vekselstrøm** — lær **230 vs. 400 V**, **√3** og **cos φ** først; **transformator og Y/Δ** kommer senere i utdanningen. På jobb leser du **merkeplate** og regner **Ib** — du kobler ikke om motor delta uten spesialkurs.» Montøren peker på **moduloversikt** i teoriheftet for å unngå overstudering.

⚠️ Typisk eksamensfelle
Tro **alt AC-relatert** er i modulen — **star-delta** og **transformator** er **scope-grense**; distraktorer lister **kjerne-tema** (P, kWh, spenningsfall) for å teste om du kan **skille innhold fra utvidelse**.

Hvorfor de andre svarene er feil
• P = U × I × cos φ — **Kjerne** i modulen (L5).
• Spenningsfall med Ohms lov — **Kjerne** (L2).
• kWh fra P × t — **Kjerne** (L3).

Huskeregel
**Utenfor kjerne:** **transformator** · **star-delta** — **innenfor:** P, I, U, √3, cos φ, kWh, spenningsfall.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «**utenfor** modulens **kjerne**» — scope-spørsmål.
• Ord som avslører riktig svar: «transformator», «star-delta».
• Distraktorer som ofte lurer: Pensum-tema listet som innhold (P, kWh, spenningsfall).
• Slik eliminerer du feil svar: Velg det som **ikke** står i modulens L1–L6 kjerne — transformator/YΔ.

Teorikobling
Typiske eksamensoppgaver og feil (vekselstrom-effekt/eksamen-feil)
THEORY_VEKSELSTROM_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vekselstrom-effekt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vekselstrom-effekt/eksamen-feil/VS40","sort_in_lesson":6,"question_id":"VS40","micro_lesson":{"correct_answer":"**Transformatorberegning og star-delta-motor**","why_correct":"**Modulen `vekselstrom-effekt`** dekker **AC-effekt, enfase/trefase intro, √3, cos φ intro, kWh, virkningsgrad η og typiske regne- og feilscenarier** på ELE3030-nivå. **Transformatorberegning** (omsetning, tap, dimensjonering) og **star-delta (Y/Δ) motortilkobling** (dreiemoment, start, omkobling) ligger **utenfor kjerne** — de hører til **elkraft/industri** og utdypes senere. **P = U × I × cos φ**, **spenningsfall med Ohm**, og **kWh fra P × t** er **eksplisitt innhold** i L1–L6 og derfor **ikke** riktig svar på «utenfor kjerne».","concept":"**Modulscope** hjelper kandidaten **fokusere pensum** og **gjenkjenne distraktorer** som ser «elektriske» ut men tilhører **annen modul eller høyere utdanning**. Teori v1.0.1 lister **transformator og star-delta** som **eksplisitt utenfor** — viktig for **eksamensforberedelse** slik at tid brukes på **√3, cos φ, Ib og kWh**, ikke industridypdykk montøren ikke skal mestre på ELE3030.","practical":"Lærling leser **star-delta** i lærebok og spør montøren: «Er dette pensum til teoriprøven?» Montøren svarer: «**ELE3030 vekselstrøm** — lær **230 vs. 400 V**, **√3** og **cos φ** først; **transformator og Y/Δ** kommer senere i utdanningen. På jobb leser du **merkeplate** og regner **Ib** — du kobler ikke om motor delta uten spesialkurs.» Montøren peker på **moduloversikt** i teoriheftet for å unngå overstudering.","exam_trap":"Tro **alt AC-relatert** er i modulen — **star-delta** og **transformator** er **scope-grense**; distraktorer lister **kjerne-tema** (P, kWh, spenningsfall) for å teste om du kan **skille innhold fra utvidelse**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"P = U × I × cos φ","reason":"**Kjerne** i modulen (L5)."},{"option_text":"Spenningsfall med Ohms lov","reason":"**Kjerne** (L2)."},{"option_text":"kWh fra P × t","reason":"**Kjerne** (L3)."}],"rule":"**Utenfor kjerne:** **transformator** · **star-delta** — **innenfor:** P, I, U, √3, cos φ, kWh, spenningsfall.","exam_strategy":{"look_for":"«**utenfor** modulens **kjerne**» — scope-spørsmål.","keywords":"«transformator», «star-delta».","traps":"Pensum-tema listet som innhold (P, kWh, spenningsfall).","elimination":"Velg det som **ikke** står i modulens L1–L6 kjerne — transformator/YΔ."},"theory":{"lesson_slug":"vekselstrom-effekt/eksamen-feil","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VEKSELSTROM_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vekselstrom-effekt/eksamen-feil/VS40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vekselstrom-effekt/eksamen-feil/VS40 (VS40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'vekselstrom-effekt'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v2
FROM public.questions
WHERE metadata->>'explanation_version' = '2.0.0'
  AND metadata->>'module_slug' = 'vekselstrom-effekt';
-- Expected: 40