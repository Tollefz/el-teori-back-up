-- Phase 2 Kretsskjema micro-lesson explanations v1.0.0
-- Run AFTER phase2_kretsskjema_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_KRETSSKJEMA_V1.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_kretsskjema_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- kretsskjemaer-symboler/enlinjeskjema/K01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Identifiser og bekreft K4 / B20** — vernet som hører til stikk-kursen, ikke nabo-kursen

Hvorfor riktig svar er riktig
Enlinjeskjemaet gir **kursidentitet**: K4/B20 er stikk-kursen, K5/B16 er belysning — begge kan hete «kjøkken» men er **separate logiske kurser** under ulike RCD-grupper. Vern som allerede står ut er avspente; montørens første oppgave er å **bekrefte at han jobber mot riktig kurs**, ikke å slå av nabo-kurs eller bytte felles RCD. Skjemaet svarer på **hvilken kurs**, ikke **hvor i rommet** stikket sitter.

Hva konseptet betyr
**Kursidentitet** er koblingen mellom romnavn, kursnummer, vern og RCD-hierarki. I bolig og næring splittes ofte **belysning og stikk** i samme rom på ulike kurser. Enlinjeskjema viser denne logikken grafisk — montøren leser hierarki og navn før han handler fysisk i tavle.

Praktisk eksempel fra elektrikerfaget
Montøren åpner tavlemappen, finner «Kjøkken stikk» = K4/B20 under RCD 1. Han peker ut fysisk B20, sammenligner med merking, og bekrefter at dette vernet står ut — dermed vet han at **hele K4** er berørt. Hadde han slått av K5/B16, ville belysningen blitt avspente uten å hjelpe stikk-feilsøkingen, og han risikerer å jobbe på feil kurs senere.

⚠️ Typisk eksamensfelle
«Slå av K5 — det er også kjøkken» appellerer til romnavn i stedet for **kursnavn på skjema**. Belysning og stikk er ofte **adskilte kurser** selv i samme rom — les kursidentitet, ikke bare rom.

Hvorfor de andre svarene er feil
• Slå av **K5 / B16** — det er også kjøkken — K5 er **belysningskursen**, ikke stikk-kursen. Romnavn «kjøkken» deles av to kurser; feil vern gir feil avspenning og forvirrer feilsøking.
• Bytt **RCD 1** — flere vern står ut — At flere vern står ut betyr ikke at RCD er defekt. Gruppevern kan stå ut individuelt; RCD-bytte uten å identifisere kurs er symptombehandling.
• Bruk **plantegning** for å finne hvor stikket sitter — Plantegning viser **plassering i bygg**, ikke **hvilken kurs/vern** som beskytter stikket. Den hjelper ikke som første skjemahandling her.

Huskeregel
Enlinje først: finn **kursnavn → kursnr. → vern** — ikke bare romnavn.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med flere kurser i samme rom og vern som står ut — oppgaven tester **kursidentitet**, ikke fysisk lokalisering.
• Ord som avslører riktig svar: «K4/B20», «stikk-kursen», «ikke nabo-kursen», «identifiser og bekreft» peker mot riktig vern.
• Distraktorer som ofte lurer: Romnavn («også kjøkken»), RCD-bytte ved flere utløste vern, plantegning som «tegning = skjema».
• Slik eliminerer du feil svar: Steg 1: Skille stikk (K4) fra belysning (K5). Steg 2: Strikk plantegning (hvor ≠ hvilken kurs). Steg 3: Strikk RCD-bytte uten diagnose. Steg 4: Velg identifiser riktig vern.

Teorikobling
Enlinjeskjema (kretsskjemaer-symboler/enlinjeskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K01","sort_in_lesson":1,"question_id":"K01","micro_lesson":{"correct_answer":"**Identifiser og bekreft K4 / B20** — vernet som hører til stikk-kursen, ikke nabo-kursen","why_correct":"Enlinjeskjemaet gir **kursidentitet**: K4/B20 er stikk-kursen, K5/B16 er belysning — begge kan hete «kjøkken» men er **separate logiske kurser** under ulike RCD-grupper. Vern som allerede står ut er avspente; montørens første oppgave er å **bekrefte at han jobber mot riktig kurs**, ikke å slå av nabo-kurs eller bytte felles RCD. Skjemaet svarer på **hvilken kurs**, ikke **hvor i rommet** stikket sitter.","concept":"**Kursidentitet** er koblingen mellom romnavn, kursnummer, vern og RCD-hierarki. I bolig og næring splittes ofte **belysning og stikk** i samme rom på ulike kurser. Enlinjeskjema viser denne logikken grafisk — montøren leser hierarki og navn før han handler fysisk i tavle.","practical":"Montøren åpner tavlemappen, finner «Kjøkken stikk» = K4/B20 under RCD 1. Han peker ut fysisk B20, sammenligner med merking, og bekrefter at dette vernet står ut — dermed vet han at **hele K4** er berørt. Hadde han slått av K5/B16, ville belysningen blitt avspente uten å hjelpe stikk-feilsøkingen, og han risikerer å jobbe på feil kurs senere.","exam_trap":"«Slå av K5 — det er også kjøkken» appellerer til romnavn i stedet for **kursnavn på skjema**. Belysning og stikk er ofte **adskilte kurser** selv i samme rom — les kursidentitet, ikke bare rom.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Slå av **K5 / B16** — det er også kjøkken","reason":"K5 er **belysningskursen**, ikke stikk-kursen. Romnavn «kjøkken» deles av to kurser; feil vern gir feil avspenning og forvirrer feilsøking."},{"option_text":"Bytt **RCD 1** — flere vern står ut","reason":"At flere vern står ut betyr ikke at RCD er defekt. Gruppevern kan stå ut individuelt; RCD-bytte uten å identifisere kurs er symptombehandling."},{"option_text":"Bruk **plantegning** for å finne hvor stikket sitter","reason":"Plantegning viser **plassering i bygg**, ikke **hvilken kurs/vern** som beskytter stikket. Den hjelper ikke som første skjemahandling her."}],"rule":"Enlinje først: finn **kursnavn → kursnr. → vern** — ikke bare romnavn.","exam_strategy":{"look_for":"Scenario med flere kurser i samme rom og vern som står ut — oppgaven tester **kursidentitet**, ikke fysisk lokalisering.","keywords":"«K4/B20», «stikk-kursen», «ikke nabo-kursen», «identifiser og bekreft» peker mot riktig vern.","traps":"Romnavn («også kjøkken»), RCD-bytte ved flere utløste vern, plantegning som «tegning = skjema».","elimination":"Steg 1: Skille stikk (K4) fra belysning (K5). Steg 2: Strikk plantegning (hvor ≠ hvilken kurs). Steg 3: Strikk RCD-bytte uten diagnose. Steg 4: Velg identifiser riktig vern."},"theory":{"lesson_slug":"kretsskjemaer-symboler/enlinjeskjema","lesson_title":"Enlinjeskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/enlinjeskjema/K01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/enlinjeskjema/K01 (K01)';
  END IF;

  -- kretsskjemaer-symboler/enlinjeskjema/K02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Enlinjeskjema**

Hvorfor riktig svar er riktig
Oppgaven spør om **elektrisk kursoversikt**: hvilke kurser som finnes, vern-hierarki og hovedstrømvei fra inntak. Enlinjeskjema er nettopp **oversiktstegningen** for hovedstrøm — den viser grafisk hvordan inntak, hovedvern, RCD og gruppevern kobler til hver enkelt kurs. Plantegning og kursfortegnelse er nyttige, men plantegning viser **hvor** i bygget, og kursfortegnelse er **tabelloppslag** som supplerer — ikke primær grafisk oversikt over elektrisk logikk.

Hva konseptet betyr
**Dokumentvalg** handler om å matche spørsmålstype med riktig tegning. Enlinjeskjema er montørens **kart over anleggets elektriske struktur** — én linje per kurs med symboler for vern og last. Ved planlegging av tavleutvidelse trenger du denne oversikten først for å vite hva som allerede finnes og hvor nye kurser kan kobles inn i hierarkiet.

Praktisk eksempel fra elektrikerfaget
Montøren skal legge til ny kurs til garasje. Han åpner enlinjeskjema og ser: inntak → hoved-RCD → fire gruppevern → eksisterende kurser. Han identifiserer ledig plass under RCD 2 og ser at garasje ikke finnes. Kursfortegnelse bekrefter kursnumre, men **planleggingsgrunnlaget** var enlinjen som viste hierarkiet. Plantegning viste garasjens plassering i bygget — ikke hvordan den skal kobles elektrisk.

⚠️ Typisk eksamensfelle
Kandidater velger **plantegning** fordi «det er en tegning» og oppgaven nevner flere dokumenter. Plantegning svarer på **hvor** — enlinjeskjema svarer på **hva er koblet til hva** elektrisk.

Hvorfor de andre svarene er feil
• Plantegning — Viser **fysisk plassering** av stikk, lamper og rom i bygget — ikke vern-hierarki eller hovedstrømvei fra inntak.
• Prisoverslag fra entreprenør — Økonomisk dokument uten teknisk elektrisk innhold — irrelevant for kursoversikt og planlegging av tavle.
• Intern HMS-sjekkliste — Bedriftsinternt sikkerhetsdokument — erstatter ikke installasjonstegning og gir ingen elektrisk kursoversikt.

Huskeregel
Kursoversikt og vern-hierarki → **enlinjeskjema**. Plantegning = hvor · enlinje = hva.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om **hvilke kurser**, **vern-hierarki** eller **hovedstrømvei** — alltid tenk enlinjeskjema.
• Ord som avslører riktig svar: «elektrisk kursoversikt», «vern-hierarki», «hovedstrømvei fra inntak», «planlegge gruppefordeling».
• Distraktorer som ofte lurer: Plantegning (tegning ≠ kretsskjema), pris og HMS (ikke teknisk innhold).
• Slik eliminerer du feil svar: Steg 1: Elektrisk logikk eller fysisk plassering? Steg 2: Elektrisk → enlinje. Steg 3: Strikk pris og HMS. Steg 4: Strikk plantegning ved kursoversikt.

Teorikobling
Enlinjeskjema (kretsskjemaer-symboler/enlinjeskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K02","sort_in_lesson":2,"question_id":"K02","micro_lesson":{"correct_answer":"**Enlinjeskjema**","why_correct":"Oppgaven spør om **elektrisk kursoversikt**: hvilke kurser som finnes, vern-hierarki og hovedstrømvei fra inntak. Enlinjeskjema er nettopp **oversiktstegningen** for hovedstrøm — den viser grafisk hvordan inntak, hovedvern, RCD og gruppevern kobler til hver enkelt kurs. Plantegning og kursfortegnelse er nyttige, men plantegning viser **hvor** i bygget, og kursfortegnelse er **tabelloppslag** som supplerer — ikke primær grafisk oversikt over elektrisk logikk.","concept":"**Dokumentvalg** handler om å matche spørsmålstype med riktig tegning. Enlinjeskjema er montørens **kart over anleggets elektriske struktur** — én linje per kurs med symboler for vern og last. Ved planlegging av tavleutvidelse trenger du denne oversikten først for å vite hva som allerede finnes og hvor nye kurser kan kobles inn i hierarkiet.","practical":"Montøren skal legge til ny kurs til garasje. Han åpner enlinjeskjema og ser: inntak → hoved-RCD → fire gruppevern → eksisterende kurser. Han identifiserer ledig plass under RCD 2 og ser at garasje ikke finnes. Kursfortegnelse bekrefter kursnumre, men **planleggingsgrunnlaget** var enlinjen som viste hierarkiet. Plantegning viste garasjens plassering i bygget — ikke hvordan den skal kobles elektrisk.","exam_trap":"Kandidater velger **plantegning** fordi «det er en tegning» og oppgaven nevner flere dokumenter. Plantegning svarer på **hvor** — enlinjeskjema svarer på **hva er koblet til hva** elektrisk.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Plantegning","reason":"Viser **fysisk plassering** av stikk, lamper og rom i bygget — ikke vern-hierarki eller hovedstrømvei fra inntak."},{"option_text":"Prisoverslag fra entreprenør","reason":"Økonomisk dokument uten teknisk elektrisk innhold — irrelevant for kursoversikt og planlegging av tavle."},{"option_text":"Intern HMS-sjekkliste","reason":"Bedriftsinternt sikkerhetsdokument — erstatter ikke installasjonstegning og gir ingen elektrisk kursoversikt."}],"rule":"Kursoversikt og vern-hierarki → **enlinjeskjema**. Plantegning = hvor · enlinje = hva.","exam_strategy":{"look_for":"Spørsmål om **hvilke kurser**, **vern-hierarki** eller **hovedstrømvei** — alltid tenk enlinjeskjema.","keywords":"«elektrisk kursoversikt», «vern-hierarki», «hovedstrømvei fra inntak», «planlegge gruppefordeling».","traps":"Plantegning (tegning ≠ kretsskjema), pris og HMS (ikke teknisk innhold).","elimination":"Steg 1: Elektrisk logikk eller fysisk plassering? Steg 2: Elektrisk → enlinje. Steg 3: Strikk pris og HMS. Steg 4: Strikk plantegning ved kursoversikt."},"theory":{"lesson_slug":"kretsskjemaer-symboler/enlinjeskjema","lesson_title":"Enlinjeskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L1","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/enlinjeskjema/K02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/enlinjeskjema/K02 (K02)';
  END IF;

  -- kretsskjemaer-symboler/enlinjeskjema/K03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Elektrisk logikk og kursidentitet** på tegning er det viktige — fysisk rekkefølge på skinne **matcher ikke alltid** papiret

Hvorfor riktig svar er riktig
Enlinjeskjema viser **elektrisk hierarki og kobling** — hvilke kurser som tilhører hvilket vern og RCD — ikke nødvendigvis **fysisk plassering** på DIN-skinne. At B16 og B20 står i omvendt rekkefølge fysisk, mens kursnavn, vern og hierarki stemmer, er **vanlig i felt**. Det viktige er at montøren kan identifisere riktig kurs via merking og dokumentasjon — ikke at venstre–høyre på papir speiler tavlen.

Hva konseptet betyr
**Enlinje vs. virkelig tavle** er et grunnleggende skille i Phase 2. Tegningen er et **abstrakt kart** over elektrisk logikk; tavlen er **fysisk utførelse** som kan avvike i rekkefølge, men skal stemme i **kursidentitet** (navn, nummer, vern, RCD-gruppe). Ved tvil bruker montøren merking, kursfortegnelse og måling — ikke antatt venstre–høyre-korrespondanse.

Praktisk eksempel fra elektrikerfaget
Lærlingen peker på B20 og sier «dette er kjøkken fordi det står til venstre på tegningen». Montøren viser at merking sier «K4 Kjøkken / B20» og kursfortegnelsen bekrefter — uansett fysisk plassering på skinne. Service fortsetter med riktig kurs identifisert. Hadde lærlingen insistert på tegningsrekkefølge, hadde han risikert å slå av feil vern.

⚠️ Typisk eksamensfelle
«Tavlen er feil — rekkefølge skal alltid følge tegningen» appellerer til rigid tolkning. Eksamen tester forståelse av at **elektrisk logikk** trumfer **fysisk rekkefølge** når hierarki ellers stemmer.

Hvorfor de andre svarene er feil
• Tavlen er feil — rekkefølge skal alltid følge tegningen venstre–høyre — Fysisk rekkefølge på skinne **matcher ikke alltid** papiret — dette alene gjør ikke tavlen «feil» når kursidentitet stemmer.
• Enlinjeskjema er ugyldig når rekkefølge avviker — Skjemaet er fortsatt gyldig dokumentasjon — avvik i fysisk rekkefølge er normalt og krever ikke ugyldiggjøring.
• Montøren må tegne nytt skjema før service — Nytt skjema er unødvendig når hierarki og kursidentitet stemmer — merking og bekreftelse er tilstrekkelig for service.

Huskeregel
Enlinje = **elektrisk logikk**, ikke fysisk skinnerekkefølge. Kursidentitet før venstre–høyre.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der fysisk tavle og tegning **avviker i rekkefølge** men hierarki stemmer — riktig svar aksepterer dette.
• Ord som avslører riktig svar: «elektrisk logikk», «kursidentitet», «matcher ikke alltid papiret».
• Distraktorer som ofte lurer: «Tavlen er feil», «skjema ugyldig», «må tegne nytt» — for rigid reaksjon på harmløst avvik.
• Slik eliminerer du feil svar: Steg 1: Stemmer kursnavn/vern/RCD? Ja. Steg 2: Kun rekkefølge avviker? Normalt. Steg 3: Velg logikk over plassering.

Teorikobling
Enlinjeskjema (kretsskjemaer-symboler/enlinjeskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K03","sort_in_lesson":3,"question_id":"K03","micro_lesson":{"correct_answer":"**Elektrisk logikk og kursidentitet** på tegning er det viktige — fysisk rekkefølge på skinne **matcher ikke alltid** papiret","why_correct":"Enlinjeskjema viser **elektrisk hierarki og kobling** — hvilke kurser som tilhører hvilket vern og RCD — ikke nødvendigvis **fysisk plassering** på DIN-skinne. At B16 og B20 står i omvendt rekkefølge fysisk, mens kursnavn, vern og hierarki stemmer, er **vanlig i felt**. Det viktige er at montøren kan identifisere riktig kurs via merking og dokumentasjon — ikke at venstre–høyre på papir speiler tavlen.","concept":"**Enlinje vs. virkelig tavle** er et grunnleggende skille i Phase 2. Tegningen er et **abstrakt kart** over elektrisk logikk; tavlen er **fysisk utførelse** som kan avvike i rekkefølge, men skal stemme i **kursidentitet** (navn, nummer, vern, RCD-gruppe). Ved tvil bruker montøren merking, kursfortegnelse og måling — ikke antatt venstre–høyre-korrespondanse.","practical":"Lærlingen peker på B20 og sier «dette er kjøkken fordi det står til venstre på tegningen». Montøren viser at merking sier «K4 Kjøkken / B20» og kursfortegnelsen bekrefter — uansett fysisk plassering på skinne. Service fortsetter med riktig kurs identifisert. Hadde lærlingen insistert på tegningsrekkefølge, hadde han risikert å slå av feil vern.","exam_trap":"«Tavlen er feil — rekkefølge skal alltid følge tegningen» appellerer til rigid tolkning. Eksamen tester forståelse av at **elektrisk logikk** trumfer **fysisk rekkefølge** når hierarki ellers stemmer.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Tavlen er feil — rekkefølge skal alltid følge tegningen venstre–høyre","reason":"Fysisk rekkefølge på skinne **matcher ikke alltid** papiret — dette alene gjør ikke tavlen «feil» når kursidentitet stemmer."},{"option_text":"Enlinjeskjema er ugyldig når rekkefølge avviker","reason":"Skjemaet er fortsatt gyldig dokumentasjon — avvik i fysisk rekkefølge er normalt og krever ikke ugyldiggjøring."},{"option_text":"Montøren må tegne nytt skjema før service","reason":"Nytt skjema er unødvendig når hierarki og kursidentitet stemmer — merking og bekreftelse er tilstrekkelig for service."}],"rule":"Enlinje = **elektrisk logikk**, ikke fysisk skinnerekkefølge. Kursidentitet før venstre–høyre.","exam_strategy":{"look_for":"Scenario der fysisk tavle og tegning **avviker i rekkefølge** men hierarki stemmer — riktig svar aksepterer dette.","keywords":"«elektrisk logikk», «kursidentitet», «matcher ikke alltid papiret».","traps":"«Tavlen er feil», «skjema ugyldig», «må tegne nytt» — for rigid reaksjon på harmløst avvik.","elimination":"Steg 1: Stemmer kursnavn/vern/RCD? Ja. Steg 2: Kun rekkefølge avviker? Normalt. Steg 3: Velg logikk over plassering."},"theory":{"lesson_slug":"kretsskjemaer-symboler/enlinjeskjema","lesson_title":"Enlinjeskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/enlinjeskjema/K03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/enlinjeskjema/K03 (K03)';
  END IF;

  -- kretsskjemaer-symboler/enlinjeskjema/K04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Koblingsskjema**

Hvorfor riktig svar er riktig
Spørsmålet handler om **klemmedetalj** — hvilken klemme N og PE skal på for et nytt stikk. Enlinjeskjema viser **oversikt per kurs** (vern, kabel, lasttype), men sjelden klemme-for-klemme. Koblingsskjema er tegningstypen for **detaljert kobling** mellom komponenter — der montøren finner N-klemme, PE-klemme og faseklemme på stikkontakten.

Hva konseptet betyr
Phase 2 skiller **oversikt** fra **detalj**. Enlinjeskjema = «hvilken kurs og vern». Koblingsskjema = «hvordan kobles komponentene». Kursfortegnelse = tabelloppslag. Samsvarserklæring = FEL-erklæring uten teknisk koblingsplan. Montøren må velge dokument etter **detaljnivå** spørsmålet krever.

Praktisk eksempel fra elektrikerfaget
Montøren har funnet riktig kurs på enlinje (K7 Stue stikk / B16). Nå skal han montere stikk i veggboks. Han slår opp koblingsskjema: L til L-klemme, N til N-klemme, PE til PE-symbol på stikk — ikke blandet. Enlinje ga ham kursen; koblingsskjema gir **monteringsdetaljen**.

⚠️ Typisk eksamensfelle
Velge **enlinjeskjema alene** fordi det er «hovedskjemaet». Enlinje viser oversikt — **klemme-spørsmål** krever koblingsskjema.

Hvorfor de andre svarene er feil
• Enlinjeskjema alene — Viser kursoversikt og vern — **ikke** detaljert klemmeinformasjon for N og PE på enkelt stikk.
• Kursfortegnelse alene — Tabell med kursnr., vern, kabel og rom — ingen klemmedetalj for montering.
• Samsvarserklæring — Juridisk erklæring om at anlegg oppfyller FEL — **ingen teknisk koblingsplan** for stikk-klemmer.

Huskeregel
Klemme og koblingsdetalj → **koblingsskjema**. Kursoversikt → enlinje.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvilken klemme», «N og PE», «detaljert kobling» → koblingsskjema.
• Ord som avslører riktig svar: «klemme», «N og PE», «kobling mellom komponenter», «nytt stikk».
• Distraktorer som ofte lurer: Enlinjeskjema (oversikt ≠ detalj), kursfortegnelse (tabell), samsvarserklæring (FEL ≠ tegning).
• Slik eliminerer du feil svar: Steg 1: Oversikt eller klemme? Klemme. Steg 2: Strikk enlinje og kursfortegnelse. Steg 3: Velg koblingsskjema.

Teorikobling
Enlinjeskjema (kretsskjemaer-symboler/enlinjeskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K04","sort_in_lesson":4,"question_id":"K04","micro_lesson":{"correct_answer":"**Koblingsskjema**","why_correct":"Spørsmålet handler om **klemmedetalj** — hvilken klemme N og PE skal på for et nytt stikk. Enlinjeskjema viser **oversikt per kurs** (vern, kabel, lasttype), men sjelden klemme-for-klemme. Koblingsskjema er tegningstypen for **detaljert kobling** mellom komponenter — der montøren finner N-klemme, PE-klemme og faseklemme på stikkontakten.","concept":"Phase 2 skiller **oversikt** fra **detalj**. Enlinjeskjema = «hvilken kurs og vern». Koblingsskjema = «hvordan kobles komponentene». Kursfortegnelse = tabelloppslag. Samsvarserklæring = FEL-erklæring uten teknisk koblingsplan. Montøren må velge dokument etter **detaljnivå** spørsmålet krever.","practical":"Montøren har funnet riktig kurs på enlinje (K7 Stue stikk / B16). Nå skal han montere stikk i veggboks. Han slår opp koblingsskjema: L til L-klemme, N til N-klemme, PE til PE-symbol på stikk — ikke blandet. Enlinje ga ham kursen; koblingsskjema gir **monteringsdetaljen**.","exam_trap":"Velge **enlinjeskjema alene** fordi det er «hovedskjemaet». Enlinje viser oversikt — **klemme-spørsmål** krever koblingsskjema.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Enlinjeskjema alene","reason":"Viser kursoversikt og vern — **ikke** detaljert klemmeinformasjon for N og PE på enkelt stikk."},{"option_text":"Kursfortegnelse alene","reason":"Tabell med kursnr., vern, kabel og rom — ingen klemmedetalj for montering."},{"option_text":"Samsvarserklæring","reason":"Juridisk erklæring om at anlegg oppfyller FEL — **ingen teknisk koblingsplan** for stikk-klemmer."}],"rule":"Klemme og koblingsdetalj → **koblingsskjema**. Kursoversikt → enlinje.","exam_strategy":{"look_for":"«Hvilken klemme», «N og PE», «detaljert kobling» → koblingsskjema.","keywords":"«klemme», «N og PE», «kobling mellom komponenter», «nytt stikk».","traps":"Enlinjeskjema (oversikt ≠ detalj), kursfortegnelse (tabell), samsvarserklæring (FEL ≠ tegning).","elimination":"Steg 1: Oversikt eller klemme? Klemme. Steg 2: Strikk enlinje og kursfortegnelse. Steg 3: Velg koblingsskjema."},"theory":{"lesson_slug":"kretsskjemaer-symboler/enlinjeskjema","lesson_title":"Enlinjeskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L1","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/enlinjeskjema/K04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/enlinjeskjema/K04 (K04)';
  END IF;

  -- kretsskjemaer-symboler/enlinjeskjema/K05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Bad og vaskerom** tilhører samme RCD-gruppe og er **spenningsløse** — kjøkken/stue kan fortsatt ha strøm

Hvorfor riktig svar er riktig
Enlinjeskjema viser at **RCD 1** beskytter **både** K3 Bad og K4 Vaskerom. Når RCD 1 står ut, er **alle kurser under den RCD-en** deaktiverte — begge soner er spenningsløse. RCD 2 dekker kjøkken og stue separat og er **ikke** berørt. Montøren kan konkludere **omfang** av feilen fra hierarkiet uten å anta at hele huset er ute.

Hva konseptet betyr
**RCD-hierarki** definerer hvilke kurser som deles. En RCD utløst betyr at **spenning er frakoblet** for alle kurser den beskytter — uavhengig av om individuelle MCB står **inne** (håndtak på). MCB «inne» betyr ikke at kursen har spenning når overordnet RCD står ut. Les **hierarki**, ikke bare enkeltvern.

Praktisk eksempel fra elektrikerfaget
Eier sier «bad og vaskerom er mørke, men kjøkken virker». Montøren leser enlinje: RCD 1 = Bad + Vaskerom, RCD 2 = Kjøkken + Stue. RCD 1 står ut — begge våtrom er spenningsløse, kjøkken OK. Han feilsøker innen RCD 1-gruppen — frakobler vaskemaskin, sjekker isolasjon — uten å røre kjøkken-kurser under RCD 2.

⚠️ Typisk eksamensfelle
«Kun Bad er berørt» — kandidater ser **ett romnavn** og glemmer at **vaskerom deler samme RCD**. «Alle kurser ute» overgenererer fra én RCD utløst.

Hvorfor de andre svarene er feil
• Kun **Bad** er berørt — vaskerom har eget RCD — Skjemaet viser **begge** under RCD 1 — vaskerom har **ikke** eget RCD i dette hierarkiet.
• Alle kurser i huset er ute — Kun RCD 1 er utløst — RCD 2 (kjøkken/stue) er **uendret** og kan fortsatt ha strøm.
• **B16 på Bad** har løst ut — RCD er uendret — RCD 1 **står ut** — det er RCD-nivået som er utløst/deaktiverende, ikke bare ett gruppevern isolert uten RCD-påvirkning.

Huskeregel
RCD ut → **alle kurser under den RCD** er spenningsløse. Les hierarki, ikke bare ett rom.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: RCD ut + flere kurser under samme RCD + andre soner OK.
• Ord som avslører riktig svar: «samme RCD-gruppe», «spenningsløse», «kjøkken/stue kan fortsatt ha strøm».
• Distraktorer som ofte lurer: Kun ett rom berørt, hele huset ute, MCB alene uten RCD-kontekst.
• Slik eliminerer du feil svar: Steg 1: Hva dekker RCD 1? Bad + vaskerom. Steg 2: RCD 2 separat? Ja. Steg 3: Velg delvis omfang.

Teorikobling
Enlinjeskjema (kretsskjemaer-symboler/enlinjeskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K05","sort_in_lesson":5,"question_id":"K05","micro_lesson":{"correct_answer":"**Bad og vaskerom** tilhører samme RCD-gruppe og er **spenningsløse** — kjøkken/stue kan fortsatt ha strøm","why_correct":"Enlinjeskjema viser at **RCD 1** beskytter **både** K3 Bad og K4 Vaskerom. Når RCD 1 står ut, er **alle kurser under den RCD-en** deaktiverte — begge soner er spenningsløse. RCD 2 dekker kjøkken og stue separat og er **ikke** berørt. Montøren kan konkludere **omfang** av feilen fra hierarkiet uten å anta at hele huset er ute.","concept":"**RCD-hierarki** definerer hvilke kurser som deles. En RCD utløst betyr at **spenning er frakoblet** for alle kurser den beskytter — uavhengig av om individuelle MCB står **inne** (håndtak på). MCB «inne» betyr ikke at kursen har spenning når overordnet RCD står ut. Les **hierarki**, ikke bare enkeltvern.","practical":"Eier sier «bad og vaskerom er mørke, men kjøkken virker». Montøren leser enlinje: RCD 1 = Bad + Vaskerom, RCD 2 = Kjøkken + Stue. RCD 1 står ut — begge våtrom er spenningsløse, kjøkken OK. Han feilsøker innen RCD 1-gruppen — frakobler vaskemaskin, sjekker isolasjon — uten å røre kjøkken-kurser under RCD 2.","exam_trap":"«Kun Bad er berørt» — kandidater ser **ett romnavn** og glemmer at **vaskerom deler samme RCD**. «Alle kurser ute» overgenererer fra én RCD utløst.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kun **Bad** er berørt — vaskerom har eget RCD","reason":"Skjemaet viser **begge** under RCD 1 — vaskerom har **ikke** eget RCD i dette hierarkiet."},{"option_text":"Alle kurser i huset er ute","reason":"Kun RCD 1 er utløst — RCD 2 (kjøkken/stue) er **uendret** og kan fortsatt ha strøm."},{"option_text":"**B16 på Bad** har løst ut — RCD er uendret","reason":"RCD 1 **står ut** — det er RCD-nivået som er utløst/deaktiverende, ikke bare ett gruppevern isolert uten RCD-påvirkning."}],"rule":"RCD ut → **alle kurser under den RCD** er spenningsløse. Les hierarki, ikke bare ett rom.","exam_strategy":{"look_for":"RCD ut + flere kurser under samme RCD + andre soner OK.","keywords":"«samme RCD-gruppe», «spenningsløse», «kjøkken/stue kan fortsatt ha strøm».","traps":"Kun ett rom berørt, hele huset ute, MCB alene uten RCD-kontekst.","elimination":"Steg 1: Hva dekker RCD 1? Bad + vaskerom. Steg 2: RCD 2 separat? Ja. Steg 3: Velg delvis omfang."},"theory":{"lesson_slug":"kretsskjemaer-symboler/enlinjeskjema","lesson_title":"Enlinjeskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/enlinjeskjema/K05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/enlinjeskjema/K05 (K05)';
  END IF;

  -- kretsskjemaer-symboler/enlinjeskjema/K06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Slå opp kursnavn «Garasje»** i kursfortegnelse/enlinje → identifiser **kursnr. og vern** → bekreft mot merking/tavle før avspenning

Hvorfor riktig svar er riktig
Uleselig merking krever **dokumentbasert kursidentifikasjon** før avspenning. Montøren slår opp «Garasje» i kursfortegnelse og enlinjeskjema, finner kursnummer og vern (f.eks. K8 / B16), og **bekrefter fysisk** i tavle før han slår av. Dette er riktig FSE-tilnærming: finn riktig kurs via dokumentasjon — ikke gjett basert på plassering eller tilfeldig måling uten plan.

Hva konseptet betyr
**Kursidentifikasjon** kobler romnavn → kursnr. → vern via dokumentasjon. Kursfortegnelse gir rask tabelloppslag; enlinjeskjema bekrefter hierarki. Merking i tavle **skal** matche papir — falmet merking er et dokumentasjons-/merkingsproblem som løses **etter** riktig kurs er funnet via skjema, ikke ved gjetting.

Praktisk eksempel fra elektrikerfaget
Montøren åpner tavlemappen, finner i kursfortegnelse: K8 Garasje / B16. Enlinje bekrefter K8 under RCD 2. Han teller vern fra venstre, finner B16 med falmet merking, bekrefter med eier at ledningen går mot garasje, slår av og spenningsprøver. Etter jobb anbefaler han **oppdatert merking** — «K8 Garasje / B16».

⚠️ Typisk eksamensfelle
«Slå av nederste vern — garasje er ofte sist» — **fysisk plassering** er upålitelig. Garasje kan være hvor som helst i tavlen.

Hvorfor de andre svarene er feil
• Slå av **nederste vern** i tavlen — garasje er ofte sist — **Gjetting** basert på antatt plassering — farlig og faglig feil når dokumentasjon finnes.
• Måle alle kurser med multimeter uten skjema — Måling uten plan er tidkrevende og ustrukturert — skjema finnes og skal brukes **først** for å identifisere riktig kurs.
• Be eier tegne **ny plantegning** først — Plantegning viser **hvor garasjen sitter** — ikke **hvilken kurs/vern** — og er irrelevant som første steg når kursfortegnelse finnes.

Huskeregel
Uleselig merking → **kursfortegnelse + enlinje** → bekreft i tavle → deretter avspenn.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Falmet merking + dokumentasjon tilgjengelig → skjemaførst identifikasjon.
• Ord som avslører riktig svar: «slå opp kursnavn», «identifiser kursnr. og vern», «bekreft mot merking/tavle».
• Distraktorer som ofte lurer: Nederste vern, måling uten plan, plantegning.
• Slik eliminerer du feil svar: Steg 1: Dokumentasjon finnes? Bruk den. Steg 2: Strikk gjetting og vilkårlig måling. Steg 4: Velg oppslag → identifiser → bekreft.

Teorikobling
Enlinjeskjema (kretsskjemaer-symboler/enlinjeskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K06","sort_in_lesson":6,"question_id":"K06","micro_lesson":{"correct_answer":"**Slå opp kursnavn «Garasje»** i kursfortegnelse/enlinje → identifiser **kursnr. og vern** → bekreft mot merking/tavle før avspenning","why_correct":"Uleselig merking krever **dokumentbasert kursidentifikasjon** før avspenning. Montøren slår opp «Garasje» i kursfortegnelse og enlinjeskjema, finner kursnummer og vern (f.eks. K8 / B16), og **bekrefter fysisk** i tavle før han slår av. Dette er riktig FSE-tilnærming: finn riktig kurs via dokumentasjon — ikke gjett basert på plassering eller tilfeldig måling uten plan.","concept":"**Kursidentifikasjon** kobler romnavn → kursnr. → vern via dokumentasjon. Kursfortegnelse gir rask tabelloppslag; enlinjeskjema bekrefter hierarki. Merking i tavle **skal** matche papir — falmet merking er et dokumentasjons-/merkingsproblem som løses **etter** riktig kurs er funnet via skjema, ikke ved gjetting.","practical":"Montøren åpner tavlemappen, finner i kursfortegnelse: K8 Garasje / B16. Enlinje bekrefter K8 under RCD 2. Han teller vern fra venstre, finner B16 med falmet merking, bekrefter med eier at ledningen går mot garasje, slår av og spenningsprøver. Etter jobb anbefaler han **oppdatert merking** — «K8 Garasje / B16».","exam_trap":"«Slå av nederste vern — garasje er ofte sist» — **fysisk plassering** er upålitelig. Garasje kan være hvor som helst i tavlen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Slå av **nederste vern** i tavlen — garasje er ofte sist","reason":"**Gjetting** basert på antatt plassering — farlig og faglig feil når dokumentasjon finnes."},{"option_text":"Måle alle kurser med multimeter uten skjema","reason":"Måling uten plan er tidkrevende og ustrukturert — skjema finnes og skal brukes **først** for å identifisere riktig kurs."},{"option_text":"Be eier tegne **ny plantegning** først","reason":"Plantegning viser **hvor garasjen sitter** — ikke **hvilken kurs/vern** — og er irrelevant som første steg når kursfortegnelse finnes."}],"rule":"Uleselig merking → **kursfortegnelse + enlinje** → bekreft i tavle → deretter avspenn.","exam_strategy":{"look_for":"Falmet merking + dokumentasjon tilgjengelig → skjemaførst identifikasjon.","keywords":"«slå opp kursnavn», «identifiser kursnr. og vern», «bekreft mot merking/tavle».","traps":"Nederste vern, måling uten plan, plantegning.","elimination":"Steg 1: Dokumentasjon finnes? Bruk den. Steg 2: Strikk gjetting og vilkårlig måling. Steg 4: Velg oppslag → identifiser → bekreft."},"theory":{"lesson_slug":"kretsskjemaer-symboler/enlinjeskjema","lesson_title":"Enlinjeskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/enlinjeskjema/K06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/enlinjeskjema/K06 (K06)';
  END IF;

  -- kretsskjemaer-symboler/enlinjeskjema/K07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: De **supplerer** hverandre — grafisk oversikt og tabelloppslag

Hvorfor riktig svar er riktig
Enlinjeskjema og kursfortegnelse har **ulike roller** som **komplementerer** hverandre. Enlinje gir **grafisk oversikt** over vern-hierarki og hovedstrømvei. Kursfortegnelse gir **tabelloppslag** med kursnr., navn, vern, kabel og rom — rask referanse i felt. Ingen av dem **erstatter** den andre fullt ut; begge hører i en komplett dokumentasjonspakke sammen med samsvarserklæring.

Hva konseptet betyr
**Dokumentasjonspakke** består av flere tegningstyper med ulike formål. Enlinje svarer på «hvordan henger vern og kurser sammen grafisk?». Kursfortegnelse svarer på «hva er K3 — vern, kabel, rom?» i tabellform. Samsvarserklæring er **FEL-dokument** — eget formål, ikke erstatning for teknisk tegning.

Praktisk eksempel fra elektrikerfaget
Montøren feilsøker stue-stikk. Kursfortegnelse sier raskt: K5 Stue stikk / B20 / 3G2,5. Enlinje viser at K5 er under RCD 2 sammen med stue-belysning — viktig ved RCD-problemer. Begge dokumenter ga **ulik nyttig informasjon**; ingen alene ga fullt bilde.

⚠️ Typisk eksamensfelle
«Enlinjeskjema erstatter kursfortegnelse» — kandidater tror **ett dokument** dekker alt. Eksamen tester at du kjenner **supplerende roller**.

Hvorfor de andre svarene er feil
• Enlinjeskjema **erstatter** kursfortegnelse fullt ut — Enlinje gir **ikke** samme rask tabelloppslag — kursfortegnelse har **egne fordeler** som tabell.
• Kursfortegnelse **erstatter** behovet for enlinjeskjema — Tabellen viser **ikke** grafisk vern-hierarki og hovedstrømvei — enlinje er nødvendig for oversikt.
• Bare **samsvarserklæring** trengs ved overlevering — Samsvarserklæring er **FEL-erklæring** — **ikke** erstatning for teknisk kursoversikt (enlinje + kursfortegnelse).

Huskeregel
Enlinje = grafikk · kursfortegnelse = tabell · **supplerer** — erstatter ikke.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Påstand om **forholdet** mellom dokumenttyper — se etter «supplerer», ikke «erstatter».
• Ord som avslører riktig svar: «supplerer», «grafisk oversikt og tabelloppslag».
• Distraktorer som ofte lurer: «Erstatter fullt ut», «bare samsvar holder».
• Slik eliminerer du feil svar: Steg 1: Erstattelse eller supplement? Steg 2: Strikk absolutte «erstatter». Steg 3: Velg supplerer.

Teorikobling
Enlinjeskjema (kretsskjemaer-symboler/enlinjeskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/enlinjeskjema/K07","sort_in_lesson":7,"question_id":"K07","micro_lesson":{"correct_answer":"De **supplerer** hverandre — grafisk oversikt og tabelloppslag","why_correct":"Enlinjeskjema og kursfortegnelse har **ulike roller** som **komplementerer** hverandre. Enlinje gir **grafisk oversikt** over vern-hierarki og hovedstrømvei. Kursfortegnelse gir **tabelloppslag** med kursnr., navn, vern, kabel og rom — rask referanse i felt. Ingen av dem **erstatter** den andre fullt ut; begge hører i en komplett dokumentasjonspakke sammen med samsvarserklæring.","concept":"**Dokumentasjonspakke** består av flere tegningstyper med ulike formål. Enlinje svarer på «hvordan henger vern og kurser sammen grafisk?». Kursfortegnelse svarer på «hva er K3 — vern, kabel, rom?» i tabellform. Samsvarserklæring er **FEL-dokument** — eget formål, ikke erstatning for teknisk tegning.","practical":"Montøren feilsøker stue-stikk. Kursfortegnelse sier raskt: K5 Stue stikk / B20 / 3G2,5. Enlinje viser at K5 er under RCD 2 sammen med stue-belysning — viktig ved RCD-problemer. Begge dokumenter ga **ulik nyttig informasjon**; ingen alene ga fullt bilde.","exam_trap":"«Enlinjeskjema erstatter kursfortegnelse» — kandidater tror **ett dokument** dekker alt. Eksamen tester at du kjenner **supplerende roller**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Enlinjeskjema **erstatter** kursfortegnelse fullt ut","reason":"Enlinje gir **ikke** samme rask tabelloppslag — kursfortegnelse har **egne fordeler** som tabell."},{"option_text":"Kursfortegnelse **erstatter** behovet for enlinjeskjema","reason":"Tabellen viser **ikke** grafisk vern-hierarki og hovedstrømvei — enlinje er nødvendig for oversikt."},{"option_text":"Bare **samsvarserklæring** trengs ved overlevering","reason":"Samsvarserklæring er **FEL-erklæring** — **ikke** erstatning for teknisk kursoversikt (enlinje + kursfortegnelse)."}],"rule":"Enlinje = grafikk · kursfortegnelse = tabell · **supplerer** — erstatter ikke.","exam_strategy":{"look_for":"Påstand om **forholdet** mellom dokumenttyper — se etter «supplerer», ikke «erstatter».","keywords":"«supplerer», «grafisk oversikt og tabelloppslag».","traps":"«Erstatter fullt ut», «bare samsvar holder».","elimination":"Steg 1: Erstattelse eller supplement? Steg 2: Strikk absolutte «erstatter». Steg 3: Velg supplerer."},"theory":{"lesson_slug":"kretsskjemaer-symboler/enlinjeskjema","lesson_title":"Enlinjeskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L1","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/enlinjeskjema/K07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/enlinjeskjema/K07 (K07)';
  END IF;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ufullstendig pakke** — eier trenger **teknisk kursoversikt** (enlinje + kursfortegnelse) for service og sikkerhet, ikke bare samsvarserklæring

Hvorfor riktig svar er riktig
Samsvarserklæring bekrefter at installasjonen oppfyller **FEL-krav** — men den er **ikke** teknisk kursoversikt. Eier og neste montør trenger **enlinjeskjema og kursfortegnelse** for å vite hvilke kurser, vern og kabler som finnes — kritisk for **service og sikker avspenning**. Montørens påstand om at «resten finner neste montør» er **faglig uforsvarlig** — dokumentasjon er anleggets «minne».

Hva konseptet betyr
**Dokumentasjonspakke** skiller **juridisk erklæring** (samsvarserklæring) fra **teknisk innhold** (enlinje, kursfortegnelse, målerapport). K05 krever **sporbarhet** — hva er bygget, verifisert og merket. Uten teknisk kursoversikt blir fremtidig service **gjetting** med risiko for feil kurs og live arbeid.

Praktisk eksempel fra elektrikerfaget
Eier ringer ny montør tre år senere: «stikk på bad virker ikke». Montøren finner samsvarserklæring, men **ingen enlinje** — han vet ikke hvilket vern som er bad-kursen. Han må feilsøke blindt eller spore kabler. Med enlinje og kursfortegnelse hadde han identifisert K6 Bad / B16 på minutter.

⚠️ Typisk eksamensfelle
«Montøren har rett — samsvarserklæring dekker alt» — kandidater tror **FEL-dokument** = **full teknisk dokumentasjon**. Samsvar og tegning er **ulike roller**.

Hvorfor de andre svarene er feil
• Montøren har rett — samsvarserklæring dekker alt — Samsvarserklæring **dekker ikke** teknisk kursoversikt — eier mangler **enlinje og kursfortegnelse**.
• **Kursfortegnelse alene** holder hvis merking i tavle er OK — Kursfortegnelse **alene** gir ikke grafisk vern-hierarki — **enlinje trengs også** for komplett pakke.
• Plantegning **erstatter** kursfortegnelse for bad — Plantegning viser **romplassering** — **ikke** vern, kabel og kursnummer — erstatter ikke kursfortegnelse.

Huskeregel
Overlevering = samsvar **pluss** enlinje **pluss** kursfortegnelse — ikke «bare samsvar».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med **manglende teknisk dokumentasjon** men samsvar signert — pakken er ufullstendig.
• Ord som avslører riktig svar: «ufullstendig pakke», «teknisk kursoversikt», «enlinje + kursfortegnelse».
• Distraktorer som ofte lurer: Samsvar alene, kursfortegnelse alene, plantegning som erstatning.
• Slik eliminerer du feil svar: Steg 1: Hva mangler? Enlinje + kursfortegnelse. Steg 2: Strikk «samsvar dekker alt». Steg 3: Velg ufullstendig pakke.

Teorikobling
Kursfortegnelse og dokumentasjon (kretsskjemaer-symboler/kursfortegnelse-dokumentasjon)
THEORY_KRETSSKJEMA_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K08","sort_in_lesson":1,"question_id":"K08","micro_lesson":{"correct_answer":"**Ufullstendig pakke** — eier trenger **teknisk kursoversikt** (enlinje + kursfortegnelse) for service og sikkerhet, ikke bare samsvarserklæring","why_correct":"Samsvarserklæring bekrefter at installasjonen oppfyller **FEL-krav** — men den er **ikke** teknisk kursoversikt. Eier og neste montør trenger **enlinjeskjema og kursfortegnelse** for å vite hvilke kurser, vern og kabler som finnes — kritisk for **service og sikker avspenning**. Montørens påstand om at «resten finner neste montør» er **faglig uforsvarlig** — dokumentasjon er anleggets «minne».","concept":"**Dokumentasjonspakke** skiller **juridisk erklæring** (samsvarserklæring) fra **teknisk innhold** (enlinje, kursfortegnelse, målerapport). K05 krever **sporbarhet** — hva er bygget, verifisert og merket. Uten teknisk kursoversikt blir fremtidig service **gjetting** med risiko for feil kurs og live arbeid.","practical":"Eier ringer ny montør tre år senere: «stikk på bad virker ikke». Montøren finner samsvarserklæring, men **ingen enlinje** — han vet ikke hvilket vern som er bad-kursen. Han må feilsøke blindt eller spore kabler. Med enlinje og kursfortegnelse hadde han identifisert K6 Bad / B16 på minutter.","exam_trap":"«Montøren har rett — samsvarserklæring dekker alt» — kandidater tror **FEL-dokument** = **full teknisk dokumentasjon**. Samsvar og tegning er **ulike roller**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Montøren har rett — samsvarserklæring dekker alt","reason":"Samsvarserklæring **dekker ikke** teknisk kursoversikt — eier mangler **enlinje og kursfortegnelse**."},{"option_text":"**Kursfortegnelse alene** holder hvis merking i tavle er OK","reason":"Kursfortegnelse **alene** gir ikke grafisk vern-hierarki — **enlinje trengs også** for komplett pakke."},{"option_text":"Plantegning **erstatter** kursfortegnelse for bad","reason":"Plantegning viser **romplassering** — **ikke** vern, kabel og kursnummer — erstatter ikke kursfortegnelse."}],"rule":"Overlevering = samsvar **pluss** enlinje **pluss** kursfortegnelse — ikke «bare samsvar».","exam_strategy":{"look_for":"Scenario med **manglende teknisk dokumentasjon** men samsvar signert — pakken er ufullstendig.","keywords":"«ufullstendig pakke», «teknisk kursoversikt», «enlinje + kursfortegnelse».","traps":"Samsvar alene, kursfortegnelse alene, plantegning som erstatning.","elimination":"Steg 1: Hva mangler? Enlinje + kursfortegnelse. Steg 2: Strikk «samsvar dekker alt». Steg 3: Velg ufullstendig pakke."},"theory":{"lesson_slug":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon","lesson_title":"Kursfortegnelse og dokumentasjon","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K08 (K08)';
  END IF;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Merking i tavle følger ikke dokumentasjon** — oppdater merking eller dokumentasjon før service; ikke gjett kurs

Hvorfor riktig svar er riktig
Kursfortegnelse og enlinjeskjema **stemmer overens** (K2 = Kjøkken / B20), men fysisk merking sier «K2 Stue». Dette er **dokumentasjonsavvik** — merking i tavle følger ikke papir. Montøren skal **ikke gjette** basert på feil merking; han må **oppdatere merking eller dokumentasjon** slik at de stemmer, og identifisere riktig kurs via **enlinje/kursfortegnelse** — ikke tavlemerking alene.

Hva konseptet betyr
**Merking i tavle** er del av dokumentasjonspakken og skal **matche** kursfortegnelse og enlinjeskjema. Avvik skaper **farlig forvirring** ved avspenning — montør kan slå av «Stue» når kursen faktisk er «Kjøkken». K05 krever **sporbar og konsistent** merking gjennom hele anleggets livsløp.

Praktisk eksempel fra elektrikerfaget
Montøren ser «K2 Stue» på vern, men kursfortegnelse sier K2 = Kjøkken. Han stoler på **dokumentasjonen** (to kilder enige), bekrefter ved å måle at kursen går til kjøkkenstikk, og **oppdaterer merking** til «K2 Kjøkken / B20». Neste montør unngår feil avspenning.

⚠️ Typisk eksamensfelle
«Kursfortegnelsen er alltid feil når merking avviker» — kandidater antar **papir er feil** og merking riktig. Når **enlinje og kursfortegnelse stemmer**, er merking **sannsynligvis** feil.

Hvorfor de andre svarene er feil
• Kursfortegnelsen er alltid feil når merking avviker — To dokumenter (kursfortegnelse + enlinje) **stemmer** — det er **merkingen** som sannsynligvis er feil, ikke begge papirer.
• Stue og kjøkken er alltid samme kurs — Stue og kjøkken er **ofte separate kurser** — absolutt påstand er feil.
• Slå av **alle vern** i tavlen — Unødvendig og uprofesjonelt — identifiser **riktig kurs** via dokumentasjon, ikke total avspenning.

Huskeregel
Merking, kursfortegnelse og enlinje **skal stemme** — ved avvik: oppdater, ikke gjett.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Avvik mellom tavlemerking og **to enige dokumenter** — merking er problemet.
• Ord som avslører riktig svar: «merking følger ikke dokumentasjon», «oppdater merking eller dokumentasjon», «ikke gjett».
• Distraktorer som ofte lurer: Papir alltid feil, slå av alle vern, stue=kjøkken alltid.
• Slik eliminerer du feil svar: Steg 1: Stemmer enlinje og kursfortegnelse? Ja. Steg 2: Merking avviker → merking feil. Steg 3: Velg oppdater, ikke gjett.

Teorikobling
Kursfortegnelse og dokumentasjon (kretsskjemaer-symboler/kursfortegnelse-dokumentasjon)
THEORY_KRETSSKJEMA_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K09","sort_in_lesson":2,"question_id":"K09","micro_lesson":{"correct_answer":"**Merking i tavle følger ikke dokumentasjon** — oppdater merking eller dokumentasjon før service; ikke gjett kurs","why_correct":"Kursfortegnelse og enlinjeskjema **stemmer overens** (K2 = Kjøkken / B20), men fysisk merking sier «K2 Stue». Dette er **dokumentasjonsavvik** — merking i tavle følger ikke papir. Montøren skal **ikke gjette** basert på feil merking; han må **oppdatere merking eller dokumentasjon** slik at de stemmer, og identifisere riktig kurs via **enlinje/kursfortegnelse** — ikke tavlemerking alene.","concept":"**Merking i tavle** er del av dokumentasjonspakken og skal **matche** kursfortegnelse og enlinjeskjema. Avvik skaper **farlig forvirring** ved avspenning — montør kan slå av «Stue» når kursen faktisk er «Kjøkken». K05 krever **sporbar og konsistent** merking gjennom hele anleggets livsløp.","practical":"Montøren ser «K2 Stue» på vern, men kursfortegnelse sier K2 = Kjøkken. Han stoler på **dokumentasjonen** (to kilder enige), bekrefter ved å måle at kursen går til kjøkkenstikk, og **oppdaterer merking** til «K2 Kjøkken / B20». Neste montør unngår feil avspenning.","exam_trap":"«Kursfortegnelsen er alltid feil når merking avviker» — kandidater antar **papir er feil** og merking riktig. Når **enlinje og kursfortegnelse stemmer**, er merking **sannsynligvis** feil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kursfortegnelsen er alltid feil når merking avviker","reason":"To dokumenter (kursfortegnelse + enlinje) **stemmer** — det er **merkingen** som sannsynligvis er feil, ikke begge papirer."},{"option_text":"Stue og kjøkken er alltid samme kurs","reason":"Stue og kjøkken er **ofte separate kurser** — absolutt påstand er feil."},{"option_text":"Slå av **alle vern** i tavlen","reason":"Unødvendig og uprofesjonelt — identifiser **riktig kurs** via dokumentasjon, ikke total avspenning."}],"rule":"Merking, kursfortegnelse og enlinje **skal stemme** — ved avvik: oppdater, ikke gjett.","exam_strategy":{"look_for":"Avvik mellom tavlemerking og **to enige dokumenter** — merking er problemet.","keywords":"«merking følger ikke dokumentasjon», «oppdater merking eller dokumentasjon», «ikke gjett».","traps":"Papir alltid feil, slå av alle vern, stue=kjøkken alltid.","elimination":"Steg 1: Stemmer enlinje og kursfortegnelse? Ja. Steg 2: Merking avviker → merking feil. Steg 3: Velg oppdater, ikke gjett."},"theory":{"lesson_slug":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon","lesson_title":"Kursfortegnelse og dokumentasjon","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K09 (K09)';
  END IF;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kursfortegnelse**

Hvorfor riktig svar er riktig
Kursfortegnelse er **tabellformatet** i dokumentasjonspakken — kolonner for kursnummer, kursnavn, vern, kabeltype og rom gir **rask oppslag** i felt. Enlinjeskjema er **grafisk** oversikt; plantegning viser **fysisk plassering**. Oppgaven beskriver **nøyaktig** kursfortegnelsens struktur.

Hva konseptet betyr
**Dokumenttype-gjenkjenning** er grunnleggende K08-kompetanse. Kursfortegnelse supplerer enlinjeskjema med **tabellbasert referanse** — montøren finner «K3 Bad / B16 / 3G2,5» uten å lese hele grafiske hierarkiet. Samsvarserklæring og arbeidstidsliste har **helt andre formål**.

Praktisk eksempel fra elektrikerfaget
Montøren trenger kabeltype for K5 Stue. Kursfortegnelse: K5, Stue stikk, B20, 3G2,5, Stue — alt på **én rad**. Raskere enn å følge enlinje grafisk. Enlinje bekrefter at K5 er under RCD 2 — begge dokumenter brukt, ulikt format.

⚠️ Typisk eksamensfelle
Velge **plantegning** fordi den også kan ha «lister» — plantegning er **romtegning**, ikke kurs-tabell med vern og kabel.

Hvorfor de andre svarene er feil
• Samsvarserklæring — **Erklæringsdokument** om FEL-krav oppfylt — **ingen tabell** med kursnr., vern og kabel per kurs.
• Plantegning — Viser **fysisk plassering** av utstyr i rom — **ikke** systematisk tabell med vern og kabeltype per kurs.
• Arbeidstidsliste — **Administrativt** arbeidsdokument — ingen teknisk kursinformasjon.

Huskeregel
Tabell med kursnr., vern, kabel, rom → **kursfortegnelse**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Tabell», «kolonner», «kursnr., vern, kabel» → kursfortegnelse.
• Ord som avslører riktig svar: «tabell», «kursnr.», «kursnavn», «vern», «kabeltype», «rom».
• Distraktorer som ofte lurer: Plantegning, samsvarserklæring (dokument ≠ tabell).
• Slik eliminerer du feil svar: Steg 1: Tabellformat? → kursfortegnelse. Steg 2: Strikk plantegning og samsvar.

Teorikobling
Kursfortegnelse og dokumentasjon (kretsskjemaer-symboler/kursfortegnelse-dokumentasjon)
THEORY_KRETSSKJEMA_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K10","sort_in_lesson":3,"question_id":"K10","micro_lesson":{"correct_answer":"**Kursfortegnelse**","why_correct":"Kursfortegnelse er **tabellformatet** i dokumentasjonspakken — kolonner for kursnummer, kursnavn, vern, kabeltype og rom gir **rask oppslag** i felt. Enlinjeskjema er **grafisk** oversikt; plantegning viser **fysisk plassering**. Oppgaven beskriver **nøyaktig** kursfortegnelsens struktur.","concept":"**Dokumenttype-gjenkjenning** er grunnleggende K08-kompetanse. Kursfortegnelse supplerer enlinjeskjema med **tabellbasert referanse** — montøren finner «K3 Bad / B16 / 3G2,5» uten å lese hele grafiske hierarkiet. Samsvarserklæring og arbeidstidsliste har **helt andre formål**.","practical":"Montøren trenger kabeltype for K5 Stue. Kursfortegnelse: K5, Stue stikk, B20, 3G2,5, Stue — alt på **én rad**. Raskere enn å følge enlinje grafisk. Enlinje bekrefter at K5 er under RCD 2 — begge dokumenter brukt, ulikt format.","exam_trap":"Velge **plantegning** fordi den også kan ha «lister» — plantegning er **romtegning**, ikke kurs-tabell med vern og kabel.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Samsvarserklæring","reason":"**Erklæringsdokument** om FEL-krav oppfylt — **ingen tabell** med kursnr., vern og kabel per kurs."},{"option_text":"Plantegning","reason":"Viser **fysisk plassering** av utstyr i rom — **ikke** systematisk tabell med vern og kabeltype per kurs."},{"option_text":"Arbeidstidsliste","reason":"**Administrativt** arbeidsdokument — ingen teknisk kursinformasjon."}],"rule":"Tabell med kursnr., vern, kabel, rom → **kursfortegnelse**.","exam_strategy":{"look_for":"«Tabell», «kolonner», «kursnr., vern, kabel» → kursfortegnelse.","keywords":"«tabell», «kursnr.», «kursnavn», «vern», «kabeltype», «rom».","traps":"Plantegning, samsvarserklæring (dokument ≠ tabell).","elimination":"Steg 1: Tabellformat? → kursfortegnelse. Steg 2: Strikk plantegning og samsvar."},"theory":{"lesson_slug":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon","lesson_title":"Kursfortegnelse og dokumentasjon","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K10 (K10)';
  END IF;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Enlinjeskjema, kursfortegnelse og merking i tavle** — konsistent med nytt kurs «Garasje»

Hvorfor riktig svar er riktig
Ved **endring** av anlegget skal **teknisk dokumentasjon og fysisk merking** følge det som er bygget. Ny garasjekurs krever oppdatert **enlinjeskjema** (grafisk hierarki), **kursfortegnelse** (tabell med K8 Garasje / B16) og **merking i tavle** som matcher — alle tre **konsistente**. Kvittering, muntlig OK og intern HMS dekker ikke **sporbar kobling** kurs ↔ vern for eier og neste montør.

Hva konseptet betyr
**K05 dokumentasjon** krever at endringer **reflekteres** i papir og merking. Anlegget skal kunne **identifiseres og kontrolleres** etter endring — ikke bare «virke nå». Revidert samsvarserklæring kan kreves ved omfang, men **minimum** er synkronisert enlinje, kursfortegnelse og merking.

Praktisk eksempel fra elektrikerfaget
Montøren legger garasjekurs K8 / B16. Han oppdaterer enlinje med ny gren, legger rad i kursfortegnelse, merker vern «K8 Garasje / B16» i tavle, og leverer revidert dokumentasjon til eier. Tre år senere finner service-montøren riktig vern på sekunder.

⚠️ Typisk eksamensfelle
«Kun kvittering» eller «intern HMS» — kandidater undervurderer **teknisk dokumentasjon** som eier trenger, ikke bare bedriftens internkontroll.

Hvorfor de andre svarene er feil
• Kun kvittering fra materialhandelen — Kvittering dokumenterer **innkjøp** — **ingen** kurs/vern-informasjon for fremtidig service.
• Bare muntlig «alt OK» til eier — **Ingen sporbarhet** — bryter K05-krav om dokumentert utførelse.
• Kun **intern HMS-sjekkliste** i bedriften — Internkontroll er **bedriftsinternt** — **erstatter ikke** installasjonstegning til eier.

Huskeregel
Ny kurs → oppdater **enlinje + kursfortegnelse + merking** — alle tre konsistente.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Ny kurs lagt» + «papirer i orden» → teknisk dokumentasjon og merking.
• Ord som avslører riktig svar: «enlinjeskjema, kursfortegnelse og merking», «konsistent med nytt kurs».
• Distraktorer som ofte lurer: Kvittering, muntlig OK, intern HMS.
• Slik eliminerer du feil svar: Steg 1: Eier trenger teknisk sporbarhet. Steg 2: Strikk kvittering og HMS. Steg 3: Velg tre dokumentelementer.

Teorikobling
Kursfortegnelse og dokumentasjon (kretsskjemaer-symboler/kursfortegnelse-dokumentasjon)
THEORY_KRETSSKJEMA_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K11","sort_in_lesson":4,"question_id":"K11","micro_lesson":{"correct_answer":"**Enlinjeskjema, kursfortegnelse og merking i tavle** — konsistent med nytt kurs «Garasje»","why_correct":"Ved **endring** av anlegget skal **teknisk dokumentasjon og fysisk merking** følge det som er bygget. Ny garasjekurs krever oppdatert **enlinjeskjema** (grafisk hierarki), **kursfortegnelse** (tabell med K8 Garasje / B16) og **merking i tavle** som matcher — alle tre **konsistente**. Kvittering, muntlig OK og intern HMS dekker ikke **sporbar kobling** kurs ↔ vern for eier og neste montør.","concept":"**K05 dokumentasjon** krever at endringer **reflekteres** i papir og merking. Anlegget skal kunne **identifiseres og kontrolleres** etter endring — ikke bare «virke nå». Revidert samsvarserklæring kan kreves ved omfang, men **minimum** er synkronisert enlinje, kursfortegnelse og merking.","practical":"Montøren legger garasjekurs K8 / B16. Han oppdaterer enlinje med ny gren, legger rad i kursfortegnelse, merker vern «K8 Garasje / B16» i tavle, og leverer revidert dokumentasjon til eier. Tre år senere finner service-montøren riktig vern på sekunder.","exam_trap":"«Kun kvittering» eller «intern HMS» — kandidater undervurderer **teknisk dokumentasjon** som eier trenger, ikke bare bedriftens internkontroll.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kun kvittering fra materialhandelen","reason":"Kvittering dokumenterer **innkjøp** — **ingen** kurs/vern-informasjon for fremtidig service."},{"option_text":"Bare muntlig «alt OK» til eier","reason":"**Ingen sporbarhet** — bryter K05-krav om dokumentert utførelse."},{"option_text":"Kun **intern HMS-sjekkliste** i bedriften","reason":"Internkontroll er **bedriftsinternt** — **erstatter ikke** installasjonstegning til eier."}],"rule":"Ny kurs → oppdater **enlinje + kursfortegnelse + merking** — alle tre konsistente.","exam_strategy":{"look_for":"«Ny kurs lagt» + «papirer i orden» → teknisk dokumentasjon og merking.","keywords":"«enlinjeskjema, kursfortegnelse og merking», «konsistent med nytt kurs».","traps":"Kvittering, muntlig OK, intern HMS.","elimination":"Steg 1: Eier trenger teknisk sporbarhet. Steg 2: Strikk kvittering og HMS. Steg 3: Velg tre dokumentelementer."},"theory":{"lesson_slug":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon","lesson_title":"Kursfortegnelse og dokumentasjon","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K11 (K11)';
  END IF;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Dokumentasjon av måleresultater** etter kontroll — bevis på verifikasjon, ikke kursoversikt

Hvorfor riktig svar er riktig
Målerapport eller verifikasjonsprotokoll dokumenterer **resultater** fra kontroll — isolasjon, RCD-test, kontinuitet PE, osv. Den er **bevis på verifikasjon** etter FEL § 12, men **ikke** kursoversikt. Enlinjeskjema og kursfortegnelse viser **hva som er bygget**; målerapport viser **at det er testet og OK** (eller avvik funnet).

Hva konseptet betyr
**Dokumentasjonspakke** har **ulike roller**. Tegninger = struktur og kobling. Målerapport = **verifikasjonsresultater**. Samsvarserklæring = erklæring om krav oppfylt. Kandidaten må skille **hva som er bygget** fra **hva som er målt** — begge hører i pakken, ulikt formål.

Praktisk eksempel fra elektrikerfaget
Etter nytt bad leverer montøren: enlinje, kursfortegnelse, **målerapport** (isolasjon >1 MΩ, RCD 30 mA OK, PE kontinuitet OK), og samsvarserklæring. Forsikring spør om **måleresultater** — målerapporten svarer. Enlinje viser **ikke** isolasjonstall.

⚠️ Typisk eksamensfelle
«Erstatning for enlinjeskjema» — kandidater tror **målerapport dekker alt**. Måling og tegning er **supplerende**, ikke utbyttbare.

Hvorfor de andre svarene er feil
• Erstatning for enlinjeskjema — Målerapport **erstatter ikke** kursoversikt — den dokumenterer **testresultater**, ikke vern-hierarki.
• Plantegning over rom — Målerapport er **ikke** romtegning — den inneholder **måleverdier** og testprotokoll.
• Prisoverslag — **Økonomisk** dokument — ingen måleresultater eller verifikasjon.

Huskeregel
Målerapport = **resultater etter kontroll** · enlinje = **hva er bygget**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Målerapport», «verifikasjonsprotokoll» → testresultater, ikke tegning.
• Ord som avslører riktig svar: «måleresultater», «bevis på verifikasjon», «ikke kursoversikt».
• Distraktorer som ofte lurer: Erstatning for enlinje, plantegning, pris.
• Slik eliminerer du feil svar: Steg 1: Måling eller tegning? Måling. Steg 2: Strikk enlinje-erstatning. Steg 3: Velg verifikasjonsdokument.

Teorikobling
Kursfortegnelse og dokumentasjon (kretsskjemaer-symboler/kursfortegnelse-dokumentasjon)
THEORY_KRETSSKJEMA_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K12","sort_in_lesson":5,"question_id":"K12","micro_lesson":{"correct_answer":"**Dokumentasjon av måleresultater** etter kontroll — bevis på verifikasjon, ikke kursoversikt","why_correct":"Målerapport eller verifikasjonsprotokoll dokumenterer **resultater** fra kontroll — isolasjon, RCD-test, kontinuitet PE, osv. Den er **bevis på verifikasjon** etter FEL § 12, men **ikke** kursoversikt. Enlinjeskjema og kursfortegnelse viser **hva som er bygget**; målerapport viser **at det er testet og OK** (eller avvik funnet).","concept":"**Dokumentasjonspakke** har **ulike roller**. Tegninger = struktur og kobling. Målerapport = **verifikasjonsresultater**. Samsvarserklæring = erklæring om krav oppfylt. Kandidaten må skille **hva som er bygget** fra **hva som er målt** — begge hører i pakken, ulikt formål.","practical":"Etter nytt bad leverer montøren: enlinje, kursfortegnelse, **målerapport** (isolasjon >1 MΩ, RCD 30 mA OK, PE kontinuitet OK), og samsvarserklæring. Forsikring spør om **måleresultater** — målerapporten svarer. Enlinje viser **ikke** isolasjonstall.","exam_trap":"«Erstatning for enlinjeskjema» — kandidater tror **målerapport dekker alt**. Måling og tegning er **supplerende**, ikke utbyttbare.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Erstatning for enlinjeskjema","reason":"Målerapport **erstatter ikke** kursoversikt — den dokumenterer **testresultater**, ikke vern-hierarki."},{"option_text":"Plantegning over rom","reason":"Målerapport er **ikke** romtegning — den inneholder **måleverdier** og testprotokoll."},{"option_text":"Prisoverslag","reason":"**Økonomisk** dokument — ingen måleresultater eller verifikasjon."}],"rule":"Målerapport = **resultater etter kontroll** · enlinje = **hva er bygget**.","exam_strategy":{"look_for":"«Målerapport», «verifikasjonsprotokoll» → testresultater, ikke tegning.","keywords":"«måleresultater», «bevis på verifikasjon», «ikke kursoversikt».","traps":"Erstatning for enlinje, plantegning, pris.","elimination":"Steg 1: Måling eller tegning? Måling. Steg 2: Strikk enlinje-erstatning. Steg 3: Velg verifikasjonsdokument."},"theory":{"lesson_slug":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon","lesson_title":"Kursfortegnelse og dokumentasjon","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K12 (K12)';
  END IF;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **FEL-relevant dokumentasjonspakke** til eier: bl.a. enlinje, kursfortegnelse, samsvarserklæring — intern HMS **erstatter ikke** installasjonstegning

Hvorfor riktig svar er riktig
**Internkontroll** (bedriftens HMS-sjekkliste) er **bedriftsinternt** — eier trenger **FEL-relevant overleveringsdokumentasjon**: enlinjeskjema, kursfortegnelse, samsvarserklæring og ev. målerapport. Eier skal kunne bruke dokumentasjonen ved **fremtidig service** — intern HMS gir **ingen teknisk kursoversikt** for ekstern montør.

Hva konseptet betyr
**Internkontroll ≠ overleveringsdokumentasjon**. Bedriften dokumenterer egen prosess internt; eier får **installasjonstegning og FEL-dokumenter**. K05/K08 krever at eier kan **identifisere og kontrollere** anlegget — ikke bare vite at bedriften hadde «sjekkliste OK».

Praktisk eksempel fra elektrikerfaget
Etter totalrenovering får eier kun HMS-sjekkliste. Ny montør ringer: «Hvilket vern er kjøkken?» — eier har **ingen enlinje**. Montøren må kartlegge hele tavlen manuelt. Riktig overlevering hadde inkludert **full FEL-pakke** til eier.

⚠️ Typisk eksamensfelle
«Ingenting — internkontroll er nok» — kandidater blander **bedriftsinternt** med **eiers dokumentasjonsbehov**.

Hvorfor de andre svarene er feil
• Ingenting — internkontroll er nok for eier — Internkontroll **dekker ikke** eiers behov for **teknisk kursoversikt** ved service.
• Bare plantegning fra arkitekt — Plantegning **mangler** vern, kabel og elektrisk hierarki — **utilstrekkelig** alene etter totalrenovering.
• Zs-beregning for hele anlegget — Zs hører **jording-modulen** — **ikke** erstatning for installasjonstegning og FEL-pakke.

Huskeregel
Eier får **FEL-pakke** (enlinje, kursfortegnelse, samsvar) — intern HMS er **bedriftsinternt**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Intern HMS som eneste papir til eier» → mangler FEL-relevant pakke.
• Ord som avslører riktig svar: «FEL-relevant dokumentasjonspakke», «intern HMS erstatter ikke installasjonstegning».
• Distraktorer som ofte lurer: Internkontroll nok, plantegning alene, Zs-beregning.
• Slik eliminerer du feil svar: Steg 1: Hvem er dokumentet for? Eier. Steg 2: Intern HMS? Nei. Steg 3: Velg FEL-pakke.

Teorikobling
Kursfortegnelse og dokumentasjon (kretsskjemaer-symboler/kursfortegnelse-dokumentasjon)
THEORY_KRETSSKJEMA_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K13","sort_in_lesson":6,"question_id":"K13","micro_lesson":{"correct_answer":"**FEL-relevant dokumentasjonspakke** til eier: bl.a. enlinje, kursfortegnelse, samsvarserklæring — intern HMS **erstatter ikke** installasjonstegning","why_correct":"**Internkontroll** (bedriftens HMS-sjekkliste) er **bedriftsinternt** — eier trenger **FEL-relevant overleveringsdokumentasjon**: enlinjeskjema, kursfortegnelse, samsvarserklæring og ev. målerapport. Eier skal kunne bruke dokumentasjonen ved **fremtidig service** — intern HMS gir **ingen teknisk kursoversikt** for ekstern montør.","concept":"**Internkontroll ≠ overleveringsdokumentasjon**. Bedriften dokumenterer egen prosess internt; eier får **installasjonstegning og FEL-dokumenter**. K05/K08 krever at eier kan **identifisere og kontrollere** anlegget — ikke bare vite at bedriften hadde «sjekkliste OK».","practical":"Etter totalrenovering får eier kun HMS-sjekkliste. Ny montør ringer: «Hvilket vern er kjøkken?» — eier har **ingen enlinje**. Montøren må kartlegge hele tavlen manuelt. Riktig overlevering hadde inkludert **full FEL-pakke** til eier.","exam_trap":"«Ingenting — internkontroll er nok» — kandidater blander **bedriftsinternt** med **eiers dokumentasjonsbehov**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ingenting — internkontroll er nok for eier","reason":"Internkontroll **dekker ikke** eiers behov for **teknisk kursoversikt** ved service."},{"option_text":"Bare plantegning fra arkitekt","reason":"Plantegning **mangler** vern, kabel og elektrisk hierarki — **utilstrekkelig** alene etter totalrenovering."},{"option_text":"Zs-beregning for hele anlegget","reason":"Zs hører **jording-modulen** — **ikke** erstatning for installasjonstegning og FEL-pakke."}],"rule":"Eier får **FEL-pakke** (enlinje, kursfortegnelse, samsvar) — intern HMS er **bedriftsinternt**.","exam_strategy":{"look_for":"«Intern HMS som eneste papir til eier» → mangler FEL-relevant pakke.","keywords":"«FEL-relevant dokumentasjonspakke», «intern HMS erstatter ikke installasjonstegning».","traps":"Internkontroll nok, plantegning alene, Zs-beregning.","elimination":"Steg 1: Hvem er dokumentet for? Eier. Steg 2: Intern HMS? Nei. Steg 3: Velg FEL-pakke."},"theory":{"lesson_slug":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon","lesson_title":"Kursfortegnelse og dokumentasjon","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K13 (K13)';
  END IF;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Enlinjeskjema** (ev. supplert med kursfortegnelse)

Hvorfor riktig svar er riktig
Spørsmålet er **hvilken kurs/vern** som beskytter soverom — det er **kursidentitet**, ikke romplassering. Plantegning viser **hvor** stikk og lamper sitter, men **ikke** vern-hierarki. Enlinjeskjema viser hvilket gruppevern og RCD soverom-kursen tilhører; kursfortegnelse gir **rask tabellbekreftelse**.

Hva konseptet betyr
**Plantegning vs. kretsskjema** er en av de vanligste eksamensfallene. Plantegning = **K08 plassering i bygg**. Enlinjeskjema = **elektrisk logikk og vern**. Zs og In/Iz hører **jording- og vern-modulene** — modulgrense når oppgaven er dokumentvalg for kursidentitet.

Praktisk eksempel fra elektrikerfaget
Montøren har plantegning med stikk i soverom. Han trenger vern for avspenning — slår opp enlinje: «K9 Soverom stikk / B16» under RCD 2. Kursfortegnelse bekrefter. Plantegning hjalp ham **finne rommet**, enlinje ga **vernidentitet**.

⚠️ Typisk eksamensfelle
**Plantegning alene** — «det er en tegning med stikk» appellerer til impulssvar. Oppgaven spør om **vern**, ikke **plassering**.

Hvorfor de andre svarene er feil
• Plantegning alene — Viser **hvor** utstyr sitter — **ikke** hvilket vern som beskytter kursen.
• Jordingsberegning Zs — Zs hører **jording-modulen** — brukes ved verifikasjon av beskyttelsesmetode, **ikke** for å finne vern på kurs.
• Vern-tabell In/Iz for B-karakteristikk — In/Iz og karakteristikk hører **vern-modulen** — **dimensjonering**, ikke kursidentifikasjon.

Huskeregel
Hvilket **vern** for kurs? → **enlinjeskjema** (+ kursfortegnelse). Plantegning = hvor.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Verifisere hvilket vern» + plantegning nevnt som distraktor.
• Ord som avslører riktig svar: «enlinjeskjema», «kursfortegnelse», «vern som beskytter».
• Distraktorer som ofte lurer: Plantegning, Zs, In/Iz-tabell (feil modul).
• Slik eliminerer du feil svar: Steg 1: Vern eller plassering? Vern. Steg 2: Strikk plantegning. Steg 3: Strikk Zs og In/Iz. Steg 4: Velg enlinje.

Teorikobling
Kursfortegnelse og dokumentasjon (kretsskjemaer-symboler/kursfortegnelse-dokumentasjon)
THEORY_KRETSSKJEMA_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K14","sort_in_lesson":7,"question_id":"K14","micro_lesson":{"correct_answer":"**Enlinjeskjema** (ev. supplert med kursfortegnelse)","why_correct":"Spørsmålet er **hvilken kurs/vern** som beskytter soverom — det er **kursidentitet**, ikke romplassering. Plantegning viser **hvor** stikk og lamper sitter, men **ikke** vern-hierarki. Enlinjeskjema viser hvilket gruppevern og RCD soverom-kursen tilhører; kursfortegnelse gir **rask tabellbekreftelse**.","concept":"**Plantegning vs. kretsskjema** er en av de vanligste eksamensfallene. Plantegning = **K08 plassering i bygg**. Enlinjeskjema = **elektrisk logikk og vern**. Zs og In/Iz hører **jording- og vern-modulene** — modulgrense når oppgaven er dokumentvalg for kursidentitet.","practical":"Montøren har plantegning med stikk i soverom. Han trenger vern for avspenning — slår opp enlinje: «K9 Soverom stikk / B16» under RCD 2. Kursfortegnelse bekrefter. Plantegning hjalp ham **finne rommet**, enlinje ga **vernidentitet**.","exam_trap":"**Plantegning alene** — «det er en tegning med stikk» appellerer til impulssvar. Oppgaven spør om **vern**, ikke **plassering**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Plantegning alene","reason":"Viser **hvor** utstyr sitter — **ikke** hvilket vern som beskytter kursen."},{"option_text":"Jordingsberegning Zs","reason":"Zs hører **jording-modulen** — brukes ved verifikasjon av beskyttelsesmetode, **ikke** for å finne vern på kurs."},{"option_text":"Vern-tabell In/Iz for B-karakteristikk","reason":"In/Iz og karakteristikk hører **vern-modulen** — **dimensjonering**, ikke kursidentifikasjon."}],"rule":"Hvilket **vern** for kurs? → **enlinjeskjema** (+ kursfortegnelse). Plantegning = hvor.","exam_strategy":{"look_for":"«Verifisere hvilket vern» + plantegning nevnt som distraktor.","keywords":"«enlinjeskjema», «kursfortegnelse», «vern som beskytter».","traps":"Plantegning, Zs, In/Iz-tabell (feil modul).","elimination":"Steg 1: Vern eller plassering? Vern. Steg 2: Strikk plantegning. Steg 3: Strikk Zs og In/Iz. Steg 4: Velg enlinje."},"theory":{"lesson_slug":"kretsskjemaer-symboler/kursfortegnelse-dokumentasjon","lesson_title":"Kursfortegnelse og dokumentasjon","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/kursfortegnelse-dokumentasjon/K14 (K14)';
  END IF;

  -- kretsskjemaer-symboler/elektriske-symboler/K15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Jordfeilautomat (RCD)** — les **funksjon og merking**, ikke bare ikonform

Hvorfor riktig svar er riktig
Eldre tegninger kan ha **avvikende symbol** — ikonet ligner automatsikring (MCB), men **notatet** sier «30 mA» og «RCD». Dette er **jordfeilvern**, ikke overstrømsvern alene. Montøren bestiller **jordfeilautomat (RCD)** basert på **funksjon og merking** — ikke bare visuell likhet med MCB-symbol. Feil komponent gir **feil beskyttelse**.

Hva konseptet betyr
**Symbolforståelse** inkluderer å lese **tekst, In, 30 mA og kontekst** — ikke bare ikonform. NEK EN 60617 standardiserer symboler, men eldre skjema avviker. **MCB ≠ RCD**: MCB beskytter mot overstrøm; RCD beskytter mot jordfeil/differansestrøm. Phase 2 L3 tester **praktisk symbollesing**, ikke verndimensjonering.

Praktisk eksempel fra elektrikerfaget
Montøren ser MCB-lignende symbol med «30 mA RCD» i notat. Han bestiller **2-pol 40A 30 mA RCD** — ikke B16 MCB. Hadde han bestilt MCB, hadde kursen mistet jordfeilbeskyttelse — alvorlig sikkerhetsbrudd.

⚠️ Typisk eksamensfelle
Velge **B16 MCB** fordi symbolet «så likt ut» — **ikonform alene** er utilstrekkelig når merking sier RCD og 30 mA.

Hvorfor de andre svarene er feil
• B16 MCB uten jordfeilfunksjon — MCB gir **overstrømsbeskyttelse** — **ikke** jordfeilfunksjon som **30 mA RCD** krever.
• Hovedsikring gG — gG-sikring er **hoved/inntak-nivå** — **ikke** erstatning for RCD med 30 mA i kursbeskyttelse.
• PLS-modul — PLS hører **industri/automasjon** — **utenfor** bolig-symboloppgave og irrelevant for RCD-bytte.

Huskeregel
30 mA + RCD i notat → **jordfeilautomat** — les funksjon, ikke bare ikon.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Eldre symbol + **30 mA / RCD** i tekst → RCD, ikke MCB.
• Ord som avslører riktig svar: «30 mA», «RCD», «funksjon og merking», «ikke bare ikonform».
• Distraktorer som ofte lurer: MCB (likt ikon), gG (sikring), PLS (industri).
• Slik eliminerer du feil svar: Steg 1: Les notat/merking. Steg 2: 30 mA = RCD. Steg 3: Strikk MCB og PLS.

Teorikobling
Elektriske symboler (kretsskjemaer-symboler/elektriske-symboler)
THEORY_KRETSSKJEMA_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K15","sort_in_lesson":1,"question_id":"K15","micro_lesson":{"correct_answer":"**Jordfeilautomat (RCD)** — les **funksjon og merking**, ikke bare ikonform","why_correct":"Eldre tegninger kan ha **avvikende symbol** — ikonet ligner automatsikring (MCB), men **notatet** sier «30 mA» og «RCD». Dette er **jordfeilvern**, ikke overstrømsvern alene. Montøren bestiller **jordfeilautomat (RCD)** basert på **funksjon og merking** — ikke bare visuell likhet med MCB-symbol. Feil komponent gir **feil beskyttelse**.","concept":"**Symbolforståelse** inkluderer å lese **tekst, In, 30 mA og kontekst** — ikke bare ikonform. NEK EN 60617 standardiserer symboler, men eldre skjema avviker. **MCB ≠ RCD**: MCB beskytter mot overstrøm; RCD beskytter mot jordfeil/differansestrøm. Phase 2 L3 tester **praktisk symbollesing**, ikke verndimensjonering.","practical":"Montøren ser MCB-lignende symbol med «30 mA RCD» i notat. Han bestiller **2-pol 40A 30 mA RCD** — ikke B16 MCB. Hadde han bestilt MCB, hadde kursen mistet jordfeilbeskyttelse — alvorlig sikkerhetsbrudd.","exam_trap":"Velge **B16 MCB** fordi symbolet «så likt ut» — **ikonform alene** er utilstrekkelig når merking sier RCD og 30 mA.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B16 MCB uten jordfeilfunksjon","reason":"MCB gir **overstrømsbeskyttelse** — **ikke** jordfeilfunksjon som **30 mA RCD** krever."},{"option_text":"Hovedsikring gG","reason":"gG-sikring er **hoved/inntak-nivå** — **ikke** erstatning for RCD med 30 mA i kursbeskyttelse."},{"option_text":"PLS-modul","reason":"PLS hører **industri/automasjon** — **utenfor** bolig-symboloppgave og irrelevant for RCD-bytte."}],"rule":"30 mA + RCD i notat → **jordfeilautomat** — les funksjon, ikke bare ikon.","exam_strategy":{"look_for":"Eldre symbol + **30 mA / RCD** i tekst → RCD, ikke MCB.","keywords":"«30 mA», «RCD», «funksjon og merking», «ikke bare ikonform».","traps":"MCB (likt ikon), gG (sikring), PLS (industri).","elimination":"Steg 1: Les notat/merking. Steg 2: 30 mA = RCD. Steg 3: Strikk MCB og PLS."},"theory":{"lesson_slug":"kretsskjemaer-symboler/elektriske-symboler","lesson_title":"Elektriske symboler","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/elektriske-symboler/K15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/elektriske-symboler/K15 (K15)';
  END IF;

  -- kretsskjemaer-symboler/elektriske-symboler/K16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ingen elektrisk forbindelse** ved krysset — kobling krever **nodeprikk** eller tydelig T

Hvorfor riktig svar er riktig
I koblingsskjema betyr **kryss uten nodeprikk** normalt at ledere **ikke** er elektrisk forbundet — de «passerer forbi» hverandre uten kontakt. **Nodeprikk** (fylt sirkel/punkt) eller **tydelig T-kobling** markerer **felles punkt** der strøm kan deles. Dette er **standard tegneregler** — klassisk eksamensfelle å anta kobling ved ethvert kryss.

Hva konseptet betyr
**Forbindelsessymboler** skiller **koblet punkt** fra **ukoblet kryss**. Phase 1 introduserte strømvei; Phase 2 tester **tegningslesing**. Feil tolkning gir feil forståelse av **hvor strøm går** — montøren kan tro parallelle grener der det ikke finnes forbindelse, eller motsatt.

Praktisk eksempel fra elektrikerfaget
Lærlingen ser to linjer kryss på koblingsskjema og sier «her er de koblet». Montøren peker: **ingen nodeprikk** — linjene krysser bare visuelt. Forbindelse finnes **lenger ned** der nodeprikk er tegnet. Lærlingen unngår feil feilsøk på «felles punkt» som ikke eksisterer.

⚠️ Typisk eksamensfelle
«Ledere er **alltid** koblet ved kryss» — absolutt påstand som **ignorerer** nodeprikk-regelen — en av de vanligste symbolfeilene på ELE3030.

Hvorfor de andre svarene er feil
• Ledere er **alltid** koblet ved kryss — **Feil tegneregler** — kryss **uten** nodeprikk betyr normalt **ingen** elektrisk forbindelse.
• Det er alltid **PE-forbindelse** — Kryss uten nodeprikk **impliserer ikke** PE — PE merkes **eksplisitt** med PE-symbol eller jordtegn.
• **Parallell kurs** er opprettet — Parallell kobling krever **felles tilknytningspunkt** (node) — **ikke** bare visuelt kryss uten prikk.

Huskeregel
**Nodeprikk** = koblet · **Kryss uten prikk** = ikke koblet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Kryss uten nodeprikk» → ingen elektrisk forbindelse.
• Ord som avslører riktig svar: «ingen elektrisk forbindelse», «nodeprikk», «tydelig T».
• Distraktorer som ofte lurer: Alltid koblet, PE, parallell uten node.
• Slik eliminerer du feil svar: Steg 1: Nodeprikk tegnet? Nei. Steg 2: Velg ingen forbindelse. Steg 3: Strikk «alltid koblet».

Teorikobling
Elektriske symboler (kretsskjemaer-symboler/elektriske-symboler)
THEORY_KRETSSKJEMA_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K16","sort_in_lesson":2,"question_id":"K16","micro_lesson":{"correct_answer":"**Ingen elektrisk forbindelse** ved krysset — kobling krever **nodeprikk** eller tydelig T","why_correct":"I koblingsskjema betyr **kryss uten nodeprikk** normalt at ledere **ikke** er elektrisk forbundet — de «passerer forbi» hverandre uten kontakt. **Nodeprikk** (fylt sirkel/punkt) eller **tydelig T-kobling** markerer **felles punkt** der strøm kan deles. Dette er **standard tegneregler** — klassisk eksamensfelle å anta kobling ved ethvert kryss.","concept":"**Forbindelsessymboler** skiller **koblet punkt** fra **ukoblet kryss**. Phase 1 introduserte strømvei; Phase 2 tester **tegningslesing**. Feil tolkning gir feil forståelse av **hvor strøm går** — montøren kan tro parallelle grener der det ikke finnes forbindelse, eller motsatt.","practical":"Lærlingen ser to linjer kryss på koblingsskjema og sier «her er de koblet». Montøren peker: **ingen nodeprikk** — linjene krysser bare visuelt. Forbindelse finnes **lenger ned** der nodeprikk er tegnet. Lærlingen unngår feil feilsøk på «felles punkt» som ikke eksisterer.","exam_trap":"«Ledere er **alltid** koblet ved kryss» — absolutt påstand som **ignorerer** nodeprikk-regelen — en av de vanligste symbolfeilene på ELE3030.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ledere er **alltid** koblet ved kryss","reason":"**Feil tegneregler** — kryss **uten** nodeprikk betyr normalt **ingen** elektrisk forbindelse."},{"option_text":"Det er alltid **PE-forbindelse**","reason":"Kryss uten nodeprikk **impliserer ikke** PE — PE merkes **eksplisitt** med PE-symbol eller jordtegn."},{"option_text":"**Parallell kurs** er opprettet","reason":"Parallell kobling krever **felles tilknytningspunkt** (node) — **ikke** bare visuelt kryss uten prikk."}],"rule":"**Nodeprikk** = koblet · **Kryss uten prikk** = ikke koblet.","exam_strategy":{"look_for":"«Kryss uten nodeprikk» → ingen elektrisk forbindelse.","keywords":"«ingen elektrisk forbindelse», «nodeprikk», «tydelig T».","traps":"Alltid koblet, PE, parallell uten node.","elimination":"Steg 1: Nodeprikk tegnet? Nei. Steg 2: Velg ingen forbindelse. Steg 3: Strikk «alltid koblet»."},"theory":{"lesson_slug":"kretsskjemaer-symboler/elektriske-symboler","lesson_title":"Elektriske symboler","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/elektriske-symboler/K16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/elektriske-symboler/K16 (K16)';
  END IF;

  -- kretsskjemaer-symboler/elektriske-symboler/K17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Lampen får ikke strøm** — bryter i serie bryter strømveien

Hvorfor riktig svar er riktig
Symbolrekken **L → bryter → lampe → N** viser **serie-kobling**: strøm må flyte gjennom bryteren for å nå lampen. **Åpen bryter** = brutt strømvei — lampen får **ingen strøm** og lyser ikke. PE er **separat beskyttelsesjord** — den leder **ikke** arbeidsstrøm til lampen under normal drift.

Hva konseptet betyr
**Strømvei på tegning** følger symbolrekken. Bryter **i serie** med last **kontrollerer** om lasten får spenning. Phase 1 lærte L → last → N; Phase 2 tester **lesing av symbolrekke** inkludert bryter. N leder **returstrøm**, ikke «forbi» åpen bryter i serie.

Praktisk eksempel fra elektrikerfaget
Montøren feilsøker lampe som ikke lyser. Koblingsskjema viser bryter i serie — han finner bryter **åpen** (eller defekt). Han lukker bryter eller bytter den — lampen lyser. PE var korrekt koblet, men **irrelevant** for om lampen får arbeidsstrøm.

⚠️ Typisk eksamensfelle
«Lampen lyser via PE» eller «N leder strøm forbi bryter» — kandidater forveksler **PE** og **N** sin rolle, eller tror nøytral «omgår» serie-bryter.

Hvorfor de andre svarene er feil
• Lampen lyser via PE — PE er **beskyttelsesjord** — leder **ikke** normal arbeidsstrøm til lampen — **feil strømvei-forståelse**.
• Lampen lyser — N leder strøm forbi bryter — I **serie** må strøm gjennom bryter — N er **retur**, ikke bypass rundt åpen bryter.
• Vern i tavle må stå ut for at lampen slukker — **Lokal bryter** i serie kan slå av lampen **uavhengig** av vern i tavle — vern står normalt **inne**.

Huskeregel
Serie: L → bryter → lampe → N. **Åpen bryter** = ingen strøm til lampe.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Symbolrekke med bryter i serie + «bryter åpen» → lampen av.
• Ord som avslører riktig svar: «bryter i serie bryter strømveien», «får ikke strøm».
• Distraktorer som ofte lurer: PE som strømvei, N bypass, vern må ut.
• Slik eliminerer du feil svar: Steg 1: Serie? Ja. Steg 2: Bryter åpen? Brutt vei. Steg 3: Velg ingen strøm.

Teorikobling
Elektriske symboler (kretsskjemaer-symboler/elektriske-symboler)
THEORY_KRETSSKJEMA_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K17","sort_in_lesson":3,"question_id":"K17","micro_lesson":{"correct_answer":"**Lampen får ikke strøm** — bryter i serie bryter strømveien","why_correct":"Symbolrekken **L → bryter → lampe → N** viser **serie-kobling**: strøm må flyte gjennom bryteren for å nå lampen. **Åpen bryter** = brutt strømvei — lampen får **ingen strøm** og lyser ikke. PE er **separat beskyttelsesjord** — den leder **ikke** arbeidsstrøm til lampen under normal drift.","concept":"**Strømvei på tegning** følger symbolrekken. Bryter **i serie** med last **kontrollerer** om lasten får spenning. Phase 1 lærte L → last → N; Phase 2 tester **lesing av symbolrekke** inkludert bryter. N leder **returstrøm**, ikke «forbi» åpen bryter i serie.","practical":"Montøren feilsøker lampe som ikke lyser. Koblingsskjema viser bryter i serie — han finner bryter **åpen** (eller defekt). Han lukker bryter eller bytter den — lampen lyser. PE var korrekt koblet, men **irrelevant** for om lampen får arbeidsstrøm.","exam_trap":"«Lampen lyser via PE» eller «N leder strøm forbi bryter» — kandidater forveksler **PE** og **N** sin rolle, eller tror nøytral «omgår» serie-bryter.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Lampen lyser via PE","reason":"PE er **beskyttelsesjord** — leder **ikke** normal arbeidsstrøm til lampen — **feil strømvei-forståelse**."},{"option_text":"Lampen lyser — N leder strøm forbi bryter","reason":"I **serie** må strøm gjennom bryter — N er **retur**, ikke bypass rundt åpen bryter."},{"option_text":"Vern i tavle må stå ut for at lampen slukker","reason":"**Lokal bryter** i serie kan slå av lampen **uavhengig** av vern i tavle — vern står normalt **inne**."}],"rule":"Serie: L → bryter → lampe → N. **Åpen bryter** = ingen strøm til lampe.","exam_strategy":{"look_for":"Symbolrekke med bryter i serie + «bryter åpen» → lampen av.","keywords":"«bryter i serie bryter strømveien», «får ikke strøm».","traps":"PE som strømvei, N bypass, vern må ut.","elimination":"Steg 1: Serie? Ja. Steg 2: Bryter åpen? Brutt vei. Steg 3: Velg ingen strøm."},"theory":{"lesson_slug":"kretsskjemaer-symboler/elektriske-symboler","lesson_title":"Elektriske symboler","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/elektriske-symboler/K17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/elektriske-symboler/K17 (K17)';
  END IF;

  -- kretsskjemaer-symboler/elektriske-symboler/K18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Forvekslet MCB- og RCD-symbol/funksjon** — ulike vern med ulike formål

Hvorfor riktig svar er riktig
Enlinjeskjema viste at kursen skal ha **RCD-beskyttelse**, men montøren valgte **MCB** fordi symbolet lignet. **MCB** (automatsikring) beskytter mot **overstrøm**; **RCD** (jordfeilautomat) beskytter mot **jordfeil/differansestrøm**. De har **ulike formål** og **ulike symboler** — forveksling gir **feil beskyttelse** selv om fysisk størrelse kan ligne.

Hva konseptet betyr
**Symbol → fysisk komponent** krever forståelse av **funksjon**, ikke bare utseende. L3 kombinerer grunnlagssymboler og vern-symboler nettopp fordi denne forvekslingen er **vanlig i felt og på eksamen**. Ib og Zs hører **vern/jording-moduler** — ikke denne symboloppgaven.

Praktisk eksempel fra elektrikerfaget
Montøren skulle bytte defekt vern på bad-kurs. Enlinje viste RCD 30 mA — han monterte B16 MCB «for det så likt ut». Kursen mistet jordfeilbeskyttelse. Riktig: bestille og montere **tilsvarende RCD** etter merking og enlinje.

⚠️ Typisk eksamensfelle
«Han skulle regnet Ib» eller «målt Zs» — høres faglig ut, men oppgaven tester **symbolforståelse**, ikke dimensjonering.

Hvorfor de andre svarene er feil
• Enlinjeskjema trengs aldri ved komponentbytte — Enlinje **skal** brukes ved komponentbytte for å bekrefte **riktig verntype** — påstanden er feil.
• Han skulle regnet **Ib** først — Ib-beregning hører **vern-dimensjonering** — **ikke** kjernen i denne symbolforvekslings-oppgaven.
• Han skulle målt **Zs** før bytte — Zs hører **jording-modulen** — **irrelevant** for MCB vs. RCD-forveksling.

Huskeregel
**MCB ≠ RCD** — overstrøm vs. jordfeil. Les enlinje og symbol **før** bytte.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Så likt ut» + enlinje sier RCD → symbolforveksling.
• Ord som avslører riktig svar: «forvekslet MCB- og RCD-symbol/funksjon», «ulike formål».
• Distraktorer som ofte lurer: Ib, Zs (feil modul), «enlinje unødvendig».
• Slik eliminerer du feil svar: Steg 1: Symbol/feil komponent? Ja. Steg 2: Strikk Ib/Zs. Steg 3: Velg MCB/RCD-forveksling.

Teorikobling
Elektriske symboler (kretsskjemaer-symboler/elektriske-symboler)
THEORY_KRETSSKJEMA_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K18","sort_in_lesson":4,"question_id":"K18","micro_lesson":{"correct_answer":"**Forvekslet MCB- og RCD-symbol/funksjon** — ulike vern med ulike formål","why_correct":"Enlinjeskjema viste at kursen skal ha **RCD-beskyttelse**, men montøren valgte **MCB** fordi symbolet lignet. **MCB** (automatsikring) beskytter mot **overstrøm**; **RCD** (jordfeilautomat) beskytter mot **jordfeil/differansestrøm**. De har **ulike formål** og **ulike symboler** — forveksling gir **feil beskyttelse** selv om fysisk størrelse kan ligne.","concept":"**Symbol → fysisk komponent** krever forståelse av **funksjon**, ikke bare utseende. L3 kombinerer grunnlagssymboler og vern-symboler nettopp fordi denne forvekslingen er **vanlig i felt og på eksamen**. Ib og Zs hører **vern/jording-moduler** — ikke denne symboloppgaven.","practical":"Montøren skulle bytte defekt vern på bad-kurs. Enlinje viste RCD 30 mA — han monterte B16 MCB «for det så likt ut». Kursen mistet jordfeilbeskyttelse. Riktig: bestille og montere **tilsvarende RCD** etter merking og enlinje.","exam_trap":"«Han skulle regnet Ib» eller «målt Zs» — høres faglig ut, men oppgaven tester **symbolforståelse**, ikke dimensjonering.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Enlinjeskjema trengs aldri ved komponentbytte","reason":"Enlinje **skal** brukes ved komponentbytte for å bekrefte **riktig verntype** — påstanden er feil."},{"option_text":"Han skulle regnet **Ib** først","reason":"Ib-beregning hører **vern-dimensjonering** — **ikke** kjernen i denne symbolforvekslings-oppgaven."},{"option_text":"Han skulle målt **Zs** før bytte","reason":"Zs hører **jording-modulen** — **irrelevant** for MCB vs. RCD-forveksling."}],"rule":"**MCB ≠ RCD** — overstrøm vs. jordfeil. Les enlinje og symbol **før** bytte.","exam_strategy":{"look_for":"«Så likt ut» + enlinje sier RCD → symbolforveksling.","keywords":"«forvekslet MCB- og RCD-symbol/funksjon», «ulike formål».","traps":"Ib, Zs (feil modul), «enlinje unødvendig».","elimination":"Steg 1: Symbol/feil komponent? Ja. Steg 2: Strikk Ib/Zs. Steg 3: Velg MCB/RCD-forveksling."},"theory":{"lesson_slug":"kretsskjemaer-symboler/elektriske-symboler","lesson_title":"Elektriske symboler","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/elektriske-symboler/K18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/elektriske-symboler/K18 (K18)';
  END IF;

  -- kretsskjemaer-symboler/elektriske-symboler/K19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **PE gir feilstrømvei** til jord — skal kobles til jordterminal, **ikke** byttes med N

Hvorfor riktig svar er riktig
**PE (beskyttelsesjord)** skal være med på koblingsskjema fordi den viser **feilstrømvei til jord** — ved isolasjonssvikt i klasse I-utstyr leder PE feilstrøm trygt bort slik at vern kan utløse. Montøren skal koble PE til **jordterminal** på stikk — **aldri** bytte PE og N. Symbol L/N/PE på tegning guider **riktig klemme**.

Hva konseptet betyr
**L, N og PE** har **ulike roller** i koblingsskjema. L = fase, N = nøytral retur, PE = beskyttelse — **ikke** strømførende under normal drift. Klasse I-stikk **krever** PE for sikkerhet. Dyp Zs-beregning hører jording-modulen; her testes **symbol → riktig klemme** og **funksjon**.

Praktisk eksempel fra elektrikerfaget
Lærlingen kobler stikk: L og N OK, men kobler **grønn/gul kabel til N-klemme** «for det var ledig». Montøren stopper: PE skal til **PE-terminal** — koblingsskjema viste tydelig PE-symbol til jordklemme. Feilkobling gir **farlig** anlegg uten feilstrømvei.

⚠️ Typisk eksamensfelle
«PE er reserve fase» eller «PE erstatter RCD» — kandidater forveksler **PEs beskyttelsesrolle** med strømføring eller vern.

Hvorfor de andre svarene er feil
• PE er valgfritt i bolig — PE er **påkrevd** for **klasse I-stikk** — **ikke** valgfritt.
• PE er **reserve fase** ved høy last — PE er **ikke** reserve fase — den leder **feilstrøm**, ikke arbeidsstrøm ved overlast.
• PE erstatter RCD — PE og RCD har **ulike funksjoner** — PE alene **erstatter ikke** jordfeilvern (RCD).

Huskeregel
PE = **feilstrømvei til jord** · koble til jordterminal · **aldri** bytt med N.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvorfor PE på skjema» → feilstrømvei, riktig klemme.
• Ord som avslører riktig svar: «feilstrømvei», «jordterminal», «ikke byttes med N».
• Distraktorer som ofte lurer: Valgfritt, reserve fase, erstatter RCD.
• Slik eliminerer du feil svar: Steg 1: PE = beskyttelse. Steg 2: Strikk strømføring/RCD-erstatning. Steg 3: Velg feilstrømvei.

Teorikobling
Elektriske symboler (kretsskjemaer-symboler/elektriske-symboler)
THEORY_KRETSSKJEMA_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K19","sort_in_lesson":5,"question_id":"K19","micro_lesson":{"correct_answer":"**PE gir feilstrømvei** til jord — skal kobles til jordterminal, **ikke** byttes med N","why_correct":"**PE (beskyttelsesjord)** skal være med på koblingsskjema fordi den viser **feilstrømvei til jord** — ved isolasjonssvikt i klasse I-utstyr leder PE feilstrøm trygt bort slik at vern kan utløse. Montøren skal koble PE til **jordterminal** på stikk — **aldri** bytte PE og N. Symbol L/N/PE på tegning guider **riktig klemme**.","concept":"**L, N og PE** har **ulike roller** i koblingsskjema. L = fase, N = nøytral retur, PE = beskyttelse — **ikke** strømførende under normal drift. Klasse I-stikk **krever** PE for sikkerhet. Dyp Zs-beregning hører jording-modulen; her testes **symbol → riktig klemme** og **funksjon**.","practical":"Lærlingen kobler stikk: L og N OK, men kobler **grønn/gul kabel til N-klemme** «for det var ledig». Montøren stopper: PE skal til **PE-terminal** — koblingsskjema viste tydelig PE-symbol til jordklemme. Feilkobling gir **farlig** anlegg uten feilstrømvei.","exam_trap":"«PE er reserve fase» eller «PE erstatter RCD» — kandidater forveksler **PEs beskyttelsesrolle** med strømføring eller vern.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"PE er valgfritt i bolig","reason":"PE er **påkrevd** for **klasse I-stikk** — **ikke** valgfritt."},{"option_text":"PE er **reserve fase** ved høy last","reason":"PE er **ikke** reserve fase — den leder **feilstrøm**, ikke arbeidsstrøm ved overlast."},{"option_text":"PE erstatter RCD","reason":"PE og RCD har **ulike funksjoner** — PE alene **erstatter ikke** jordfeilvern (RCD)."}],"rule":"PE = **feilstrømvei til jord** · koble til jordterminal · **aldri** bytt med N.","exam_strategy":{"look_for":"«Hvorfor PE på skjema» → feilstrømvei, riktig klemme.","keywords":"«feilstrømvei», «jordterminal», «ikke byttes med N».","traps":"Valgfritt, reserve fase, erstatter RCD.","elimination":"Steg 1: PE = beskyttelse. Steg 2: Strikk strømføring/RCD-erstatning. Steg 3: Velg feilstrømvei."},"theory":{"lesson_slug":"kretsskjemaer-symboler/elektriske-symboler","lesson_title":"Elektriske symboler","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/elektriske-symboler/K19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/elektriske-symboler/K19 (K19)';
  END IF;

  -- kretsskjemaer-symboler/elektriske-symboler/K20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Avviser industridistraktor** — oppgaven er enkel bolig/næring, ikke motorstyring

Hvorfor riktig svar er riktig
ELE3030-modulen `kretsskjemaer-symboler` dekker **bolig og næring** — stikk, lampe, bryter, enkel vern. **Motorstarter, star-delta, PLS og frekvensomformer** er **industridistraktorer** utenfor modulscope. Kandidaten **avviser** slike alternativer og velger svar innen **enkel bolig/næring-symbolikk**.

Hva konseptet betyr
**Modulgrense** er eksplisitt i Phase 2: ingen motorstyring, PLS eller star-delta. Eksamen bruker **industrial-looking distraktorer** for å teste om kandidaten holder seg til **pensum**. Symboloppgaven handler om **stikk/lampe/bryter** — ikke maskinstyring.

Praktisk eksempel fra elektrikerfaget
Kandidaten leser bolig-scenario med stikk og lampe. Ett alternativ nevner **star-delta motorstarter** — hun eliminerer det umiddelbart: «Dette er bolig, ikke motoranlegg.» Hun velger svar om **serie bryter–lampe** eller tilsvarende innen pensum.

⚠️ Typisk eksamensfelle
«Velger motorstarter — garasje har ofte motor» — kandidater **overgenererer** fra garasje/port til **industrinivå** utenfor ELE3030.

Hvorfor de andre svarene er feil
• Velger motorstarter — garasje har ofte motor — Garasjeport kan ha motor, men **motorstarter/star-delta** er **utenfor** bolig/næring-pensum på denne modulen — **industridistraktor**.
• Velger **PLS-trinn** — moderne bolig — PLS er **industri/automasjon** — **ikke** standard bolig-symboloppgave.
• Velger **frekvensomformer** — VFD er **industri/motorstyring** — **utenfor** modulscope for enkel bolig-scenario.

Huskeregel
Bolig-scenario → **stikk/lampe/bryter** · avvis **motor/PLS/VFD/star-delta**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Bolig-scenario + industri-alternativ → **eliminer industridistraktor**.
• Ord som avslører riktig svar: «avviser industridistraktor», «enkel bolig/næring», «ikke motorstyring».
• Distraktorer som ofte lurer: Motorstarter, PLS, frekvensomformer (høres «moderne» ut).
• Slik eliminerer du feil svar: Steg 1: Bolig eller industri? Bolig. Steg 2: Motor/PLS/VFD? Eliminer. Steg 3: Velg pensum-innen svar.

Teorikobling
Elektriske symboler (kretsskjemaer-symboler/elektriske-symboler)
THEORY_KRETSSKJEMA_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K20","sort_in_lesson":6,"question_id":"K20","micro_lesson":{"correct_answer":"**Avviser industridistraktor** — oppgaven er enkel bolig/næring, ikke motorstyring","why_correct":"ELE3030-modulen `kretsskjemaer-symboler` dekker **bolig og næring** — stikk, lampe, bryter, enkel vern. **Motorstarter, star-delta, PLS og frekvensomformer** er **industridistraktorer** utenfor modulscope. Kandidaten **avviser** slike alternativer og velger svar innen **enkel bolig/næring-symbolikk**.","concept":"**Modulgrense** er eksplisitt i Phase 2: ingen motorstyring, PLS eller star-delta. Eksamen bruker **industrial-looking distraktorer** for å teste om kandidaten holder seg til **pensum**. Symboloppgaven handler om **stikk/lampe/bryter** — ikke maskinstyring.","practical":"Kandidaten leser bolig-scenario med stikk og lampe. Ett alternativ nevner **star-delta motorstarter** — hun eliminerer det umiddelbart: «Dette er bolig, ikke motoranlegg.» Hun velger svar om **serie bryter–lampe** eller tilsvarende innen pensum.","exam_trap":"«Velger motorstarter — garasje har ofte motor» — kandidater **overgenererer** fra garasje/port til **industrinivå** utenfor ELE3030.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Velger motorstarter — garasje har ofte motor","reason":"Garasjeport kan ha motor, men **motorstarter/star-delta** er **utenfor** bolig/næring-pensum på denne modulen — **industridistraktor**."},{"option_text":"Velger **PLS-trinn** — moderne bolig","reason":"PLS er **industri/automasjon** — **ikke** standard bolig-symboloppgave."},{"option_text":"Velger **frekvensomformer**","reason":"VFD er **industri/motorstyring** — **utenfor** modulscope for enkel bolig-scenario."}],"rule":"Bolig-scenario → **stikk/lampe/bryter** · avvis **motor/PLS/VFD/star-delta**.","exam_strategy":{"look_for":"Bolig-scenario + industri-alternativ → **eliminer industridistraktor**.","keywords":"«avviser industridistraktor», «enkel bolig/næring», «ikke motorstyring».","traps":"Motorstarter, PLS, frekvensomformer (høres «moderne» ut).","elimination":"Steg 1: Bolig eller industri? Bolig. Steg 2: Motor/PLS/VFD? Eliminer. Steg 3: Velg pensum-innen svar."},"theory":{"lesson_slug":"kretsskjemaer-symboler/elektriske-symboler","lesson_title":"Elektriske symboler","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/elektriske-symboler/K20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/elektriske-symboler/K20 (K20)';
  END IF;

  -- kretsskjemaer-symboler/elektriske-symboler/K21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Parallelt** på samme kurs — begge får spenning fra B20

Hvorfor riktig svar er riktig
Enlinjeskjemaet viser **én kurslinje** fra B20 som **grener** til to stikk-symboler — dette er standard tegning for **parallellkobling** på samme gruppevern. Begge uttak får **samme fasespenning** (typisk 230 V L–N) fra B20 når vernet står inne. Grenen på enlinje betyr at stikkene deler **samme kursidentitet** (K-nr., vern, kabel) — ikke at de er koblet i serie slik at ett uttak må «passe strøm» til det andre. Dette er normal praksis i bolig: flere stikk på én kurs for å dekke et rom.

Hva konseptet betyr
**Parallell vs. serie** på enlinjeskjema leses ut fra **hvordan symboler henger på kursgrenen**. Parallell = flere laster koblet til **samme spenningspunkt** langs kursen. Serie = laster i **samme strømvei** — uvanlig for stikk i bolig fordi spenningen ville deles og feilsøking blir vanskelig. Enlinje viser **logisk kobling**, ikke nødvendigvis fysisk rekkefølge i vegg — montøren tolker **gren-struktur**, ikke romstørrelse.

Praktisk eksempel fra elektrikerfaget
Montøren skal legge til tredje stikk på stue-kurs K6/B20. Enlinje viser to eksisterende stikk **parallelt** på samme gren — han kobler nytt stikk **på samme kurs** i siste skjøteboks, ikke i serie mellom eksisterende uttak. Hadde stikkene vært i serie, ville det andre uttaket mistet spenning når første var brutt — det observeres aldri i normal boliginstallasjon.

⚠️ Typisk eksamensfelle
«Serie — det andre stikket virker bare når første er i bruk» — kandidater tenker **julelys i serie** eller **gammel juletrekontakt**, ikke standard stikk-kurs. Enlinje med **én B20 og to grener** = parallell.

Hvorfor de andre svarene er feil
• Serie — det andre stikket virker bare når første er i bruk — Serie-kobling av stikk i bolig er **praktisk uvanlig** og gir **spenningsfall** mellom uttak; enlinje med **felles gren fra ett vern** tegner **parallell**, ikke serie.
• Hvert stikk har eget hovedvern på enlinje — Enlinjen viser **ett B20** for begge stikk — de deler **samme gruppevern**, ikke egne hovedvern per uttak.
• Stikk kobles kun via styrestrømsskjema — Stikk på **kraftkurs** vises på **enlinjeskjema**; styrestrømsskjema gjelder **bryterlogikk og spoler**, ikke grunnleggende stikk-parallellkobling.

Huskeregel
Én kurs, flere grener på enlinje → **parallelt** · serie-stikk = unntak, ikke standard bolig.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Én B20, to stikk-symboler på samme gren → parallellkobling.
• Ord som avslører riktig svar: «parallelt», «samme kurs», «begge får spenning fra B20».
• Distraktorer som ofte lurer: Serie (julelys-logikk), eget vern per stikk, styreskjema for kraft.
• Slik eliminerer du feil svar: Steg 1: Hvor mange vern? Ett B20. Steg 2: Gren-struktur? Parallell. Steg 3: Strikk serie og styreskjema.

Teorikobling
Elektriske symboler (kretsskjemaer-symboler/elektriske-symboler)
THEORY_KRETSSKJEMA_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/elektriske-symboler/K21","sort_in_lesson":7,"question_id":"K21","micro_lesson":{"correct_answer":"**Parallelt** på samme kurs — begge får spenning fra B20","why_correct":"Enlinjeskjemaet viser **én kurslinje** fra B20 som **grener** til to stikk-symboler — dette er standard tegning for **parallellkobling** på samme gruppevern. Begge uttak får **samme fasespenning** (typisk 230 V L–N) fra B20 når vernet står inne. Grenen på enlinje betyr at stikkene deler **samme kursidentitet** (K-nr., vern, kabel) — ikke at de er koblet i serie slik at ett uttak må «passe strøm» til det andre. Dette er normal praksis i bolig: flere stikk på én kurs for å dekke et rom.","concept":"**Parallell vs. serie** på enlinjeskjema leses ut fra **hvordan symboler henger på kursgrenen**. Parallell = flere laster koblet til **samme spenningspunkt** langs kursen. Serie = laster i **samme strømvei** — uvanlig for stikk i bolig fordi spenningen ville deles og feilsøking blir vanskelig. Enlinje viser **logisk kobling**, ikke nødvendigvis fysisk rekkefølge i vegg — montøren tolker **gren-struktur**, ikke romstørrelse.","practical":"Montøren skal legge til tredje stikk på stue-kurs K6/B20. Enlinje viser to eksisterende stikk **parallelt** på samme gren — han kobler nytt stikk **på samme kurs** i siste skjøteboks, ikke i serie mellom eksisterende uttak. Hadde stikkene vært i serie, ville det andre uttaket mistet spenning når første var brutt — det observeres aldri i normal boliginstallasjon.","exam_trap":"«Serie — det andre stikket virker bare når første er i bruk» — kandidater tenker **julelys i serie** eller **gammel juletrekontakt**, ikke standard stikk-kurs. Enlinje med **én B20 og to grener** = parallell.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Serie — det andre stikket virker bare når første er i bruk","reason":"Serie-kobling av stikk i bolig er **praktisk uvanlig** og gir **spenningsfall** mellom uttak; enlinje med **felles gren fra ett vern** tegner **parallell**, ikke serie."},{"option_text":"Hvert stikk har eget hovedvern på enlinje","reason":"Enlinjen viser **ett B20** for begge stikk — de deler **samme gruppevern**, ikke egne hovedvern per uttak."},{"option_text":"Stikk kobles kun via styrestrømsskjema","reason":"Stikk på **kraftkurs** vises på **enlinjeskjema**; styrestrømsskjema gjelder **bryterlogikk og spoler**, ikke grunnleggende stikk-parallellkobling."}],"rule":"Én kurs, flere grener på enlinje → **parallelt** · serie-stikk = unntak, ikke standard bolig.","exam_strategy":{"look_for":"Én B20, to stikk-symboler på samme gren → parallellkobling.","keywords":"«parallelt», «samme kurs», «begge får spenning fra B20».","traps":"Serie (julelys-logikk), eget vern per stikk, styreskjema for kraft.","elimination":"Steg 1: Hvor mange vern? Ett B20. Steg 2: Gren-struktur? Parallell. Steg 3: Strikk serie og styreskjema."},"theory":{"lesson_slug":"kretsskjemaer-symboler/elektriske-symboler","lesson_title":"Elektriske symboler","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/elektriske-symboler/K21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/elektriske-symboler/K21 (K21)';
  END IF;

  -- kretsskjemaer-symboler/styrestromsskjema/K22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Styrestrømsskjema / detaljkobling** — trappbrytere og trappautomat

Hvorfor riktig svar er riktig
Symptombildet er **klassisk kraft OK, styre feil**: B16 står inne, det er **230 V ved tavle** på kursen, men lampen lyser ikke. Enlinjeskjema bekrefter at kurs «Trappelys felles» **finnes og er spenningssatt** — neste steg er å finne **hvor strømveien brytes i styrelederen**. Trappelys styres av **trappbrytere og trappautomat** (endevender-logikk) — dette vises i **styrestrømsskjema** eller **detaljkobling**, ikke i enlinje alene. Bytte B16 uten diagnose er feil når vern og spenning allerede er OK.

Hva konseptet betyr
**Kraft vs. styre** er L4-kjerne: enlinjeskjema viser **kurs, vern og hovedstrøm** til last; styrestrømsskjema viser **bryterkrets, trappautomat, spoler og kontakter** som **slår lasten av/på**. Når vern er inne og spenning finnes ved tavle, men last ikke virker, ligger feilen typisk **nedstrøms i styre** — brutt leder, defekt bryter, feil trappautomat eller løs kobling i trappesjakten.

Praktisk eksempel fra elektrikerfaget
Montøren måler 230 V på B16 utgang — trappelys mørkt. Enlinje sier «Trappelys felles K11/B16». Han åpner **styrestrømsskjema** i tavlemappen: trappbryter etasje 1 og 3, trappautomat i sikringsskap. Han finner **defekt trappautomat** — bytter den, lys virker. B16 var aldri problemet; dokumentvalg styrte feilsøkingen.

⚠️ Typisk eksamensfelle
«Plantegning for å finne trapp» — plantegning hjelper **fysisk lokalisering**, men løser ikke **hvorfor kurs med spenning ikke lyser**. «Bytt B16» (implisitt i blind vern-bytte) når vern står inne og spenning er OK.

Hvorfor de andre svarene er feil
• Plantegning for å finne trapp — Plantegning viser **hvor trappen er i bygget** — **ikke** bryterkobling, trappautomat eller styrelogikk for trappelys.
• Prisliste for nye lamper — Prisliste er **innkjøpsdokument** — gir **ingen** teknisk feilsøkingsinformasjon om styrekrets.
• Zs-tabell for kursen — Zs-beregning hører **jording-modulen** — brukes ved **verifikasjon av beskyttelsesmetode**, ikke ved valg av dokument for trappbryter-feilsøking.

Huskeregel
Vern inne + spenning ved tavle + ingen lys → **styrestrømsskjema** · ikke bytt vern blindt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Kraft OK (vern inne, 230 V) + last virker ikke → styre-dokument.
• Ord som avslører riktig svar: «trappbrytere», «trappautomat», «styrestrømsskjema», «detaljkobling».
• Distraktorer som ofte lurer: Plantegning (hvor ≠ hvorfor), Zs (feil modul), prisliste.
• Slik eliminerer du feil svar: Steg 1: Spenning ved tavle? Ja. Steg 2: Vern ute? Nei. Steg 3: Tenk styre → velg styreskjema.

Teorikobling
Styrestrømsskjema (kretsskjemaer-symboler/styrestromsskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K22","sort_in_lesson":1,"question_id":"K22","micro_lesson":{"correct_answer":"**Styrestrømsskjema / detaljkobling** — trappbrytere og trappautomat","why_correct":"Symptombildet er **klassisk kraft OK, styre feil**: B16 står inne, det er **230 V ved tavle** på kursen, men lampen lyser ikke. Enlinjeskjema bekrefter at kurs «Trappelys felles» **finnes og er spenningssatt** — neste steg er å finne **hvor strømveien brytes i styrelederen**. Trappelys styres av **trappbrytere og trappautomat** (endevender-logikk) — dette vises i **styrestrømsskjema** eller **detaljkobling**, ikke i enlinje alene. Bytte B16 uten diagnose er feil når vern og spenning allerede er OK.","concept":"**Kraft vs. styre** er L4-kjerne: enlinjeskjema viser **kurs, vern og hovedstrøm** til last; styrestrømsskjema viser **bryterkrets, trappautomat, spoler og kontakter** som **slår lasten av/på**. Når vern er inne og spenning finnes ved tavle, men last ikke virker, ligger feilen typisk **nedstrøms i styre** — brutt leder, defekt bryter, feil trappautomat eller løs kobling i trappesjakten.","practical":"Montøren måler 230 V på B16 utgang — trappelys mørkt. Enlinje sier «Trappelys felles K11/B16». Han åpner **styrestrømsskjema** i tavlemappen: trappbryter etasje 1 og 3, trappautomat i sikringsskap. Han finner **defekt trappautomat** — bytter den, lys virker. B16 var aldri problemet; dokumentvalg styrte feilsøkingen.","exam_trap":"«Plantegning for å finne trapp» — plantegning hjelper **fysisk lokalisering**, men løser ikke **hvorfor kurs med spenning ikke lyser**. «Bytt B16» (implisitt i blind vern-bytte) når vern står inne og spenning er OK.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Plantegning for å finne trapp","reason":"Plantegning viser **hvor trappen er i bygget** — **ikke** bryterkobling, trappautomat eller styrelogikk for trappelys."},{"option_text":"Prisliste for nye lamper","reason":"Prisliste er **innkjøpsdokument** — gir **ingen** teknisk feilsøkingsinformasjon om styrekrets."},{"option_text":"Zs-tabell for kursen","reason":"Zs-beregning hører **jording-modulen** — brukes ved **verifikasjon av beskyttelsesmetode**, ikke ved valg av dokument for trappbryter-feilsøking."}],"rule":"Vern inne + spenning ved tavle + ingen lys → **styrestrømsskjema** · ikke bytt vern blindt.","exam_strategy":{"look_for":"Kraft OK (vern inne, 230 V) + last virker ikke → styre-dokument.","keywords":"«trappbrytere», «trappautomat», «styrestrømsskjema», «detaljkobling».","traps":"Plantegning (hvor ≠ hvorfor), Zs (feil modul), prisliste.","elimination":"Steg 1: Spenning ved tavle? Ja. Steg 2: Vern ute? Nei. Steg 3: Tenk styre → velg styreskjema."},"theory":{"lesson_slug":"kretsskjemaer-symboler/styrestromsskjema","lesson_title":"Styrestrømsskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/styrestromsskjema/K22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/styrestromsskjema/K22 (K22)';
  END IF;

  -- kretsskjemaer-symboler/styrestromsskjema/K23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Styrekrets** — trykkknapp, ledning eller ringespole — **ikke** hovedstrøm-vern i tavle

Hvorfor riktig svar er riktig
Dørklokke består av **trykkknapp (sender)** og **ringespole (mottaker)** koblet via **styreledere** — ofte lavspenning eller enkel 230 V styre avhengig av type. Oppgaven sier **intakt vern og spenning ved tavle** på ringespole-kurs — hovedstrøm til kursen er **OK**. Ingen lyd ved trykk peker mot **brudd eller feil i styreleder, knapp eller spole** — ikke hoved-RCD, star-delta eller motorstrøm. Dørklokke er **ikke motoranlegg** — industridistraktorer er utenfor pensum.

Hva konseptet betyr
**Styrekrets for enkel funksjon** (dørklokke, ringeklokke) skiller **signal/aktivering** fra **kraftforsyning**. Enlinje kan vise at kurs finnes; feilsøking går **langs styreleder** fra tavle/koblingsboks til knapp og spole. Montøren sjekker **kontinuitet, kobling og komponent** — ikke dimensjonering av motor eller bytte av hoved-RCD uten grunn.

Praktisk eksempel fra elektrikerfaget
Eier trykker dørklokke — ingen lyd. Montøren bekrefter vern inne og spenning på ringespole-kurs i tavle. Han sporer **styreleder** fra koblingsboks til utendørs knapp og ringespole — finner **brudd i kabel** i vegg ved inngangsdør. Reparerer leder — klokke ringer. Hoved-RCD og star-delta var aldri relevant.

⚠️ Typisk eksamensfelle
«Bytt hoved-RCD» ved **lokal funksjonsfeil** med OK vern — overdiagnostisering. «Star-delta» og «motorstrøm» høres faglig ut men er **motor-distraktorer** for enkel dørklokke.

Hvorfor de andre svarene er feil
• Bytt hoved-RCD for hele huset — Vern er **intakt** og spenning finnes — **ingen grunn** til RCD-bytte for hele huset ved **lokal dørklokke-feil**.
• Dimensjoner **star-delta** for ringespole — Star-delta er **motorstart** — dørklokke har **ringespole**, ikke trefasemotor — **industridistraktor**.
• Regn **motorstrøm** for klokke — Dørklokke er **ikke motorlast** — motorstrømberegning er **irrelevant** og utenfor bolig/næring-pensum for denne oppgaven.

Huskeregel
Dørklokke + vern OK + ingen lyd → **styrekrets** (knapp, leder, spole) · avvis motor/RCD-distraktorer.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Enkel funksjon + kraft OK → styrekomponenter.
• Ord som avslører riktig svar: «styrekrets», «trykkknapp», «ringespole», «ikke hovedstrøm-vern».
• Distraktorer som ofte lurer: Hoved-RCD, star-delta, motorstrøm (industri).
• Slik eliminerer du feil svar: Steg 1: Motor? Nei. Steg 2: Vern OK? Ja. Steg 3: Eliminer RCD/motor. Steg 4: Velg styrekrets.

Teorikobling
Styrestrømsskjema (kretsskjemaer-symboler/styrestromsskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K23","sort_in_lesson":2,"question_id":"K23","micro_lesson":{"correct_answer":"**Styrekrets** — trykkknapp, ledning eller ringespole — **ikke** hovedstrøm-vern i tavle","why_correct":"Dørklokke består av **trykkknapp (sender)** og **ringespole (mottaker)** koblet via **styreledere** — ofte lavspenning eller enkel 230 V styre avhengig av type. Oppgaven sier **intakt vern og spenning ved tavle** på ringespole-kurs — hovedstrøm til kursen er **OK**. Ingen lyd ved trykk peker mot **brudd eller feil i styreleder, knapp eller spole** — ikke hoved-RCD, star-delta eller motorstrøm. Dørklokke er **ikke motoranlegg** — industridistraktorer er utenfor pensum.","concept":"**Styrekrets for enkel funksjon** (dørklokke, ringeklokke) skiller **signal/aktivering** fra **kraftforsyning**. Enlinje kan vise at kurs finnes; feilsøking går **langs styreleder** fra tavle/koblingsboks til knapp og spole. Montøren sjekker **kontinuitet, kobling og komponent** — ikke dimensjonering av motor eller bytte av hoved-RCD uten grunn.","practical":"Eier trykker dørklokke — ingen lyd. Montøren bekrefter vern inne og spenning på ringespole-kurs i tavle. Han sporer **styreleder** fra koblingsboks til utendørs knapp og ringespole — finner **brudd i kabel** i vegg ved inngangsdør. Reparerer leder — klokke ringer. Hoved-RCD og star-delta var aldri relevant.","exam_trap":"«Bytt hoved-RCD» ved **lokal funksjonsfeil** med OK vern — overdiagnostisering. «Star-delta» og «motorstrøm» høres faglig ut men er **motor-distraktorer** for enkel dørklokke.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt hoved-RCD for hele huset","reason":"Vern er **intakt** og spenning finnes — **ingen grunn** til RCD-bytte for hele huset ved **lokal dørklokke-feil**."},{"option_text":"Dimensjoner **star-delta** for ringespole","reason":"Star-delta er **motorstart** — dørklokke har **ringespole**, ikke trefasemotor — **industridistraktor**."},{"option_text":"Regn **motorstrøm** for klokke","reason":"Dørklokke er **ikke motorlast** — motorstrømberegning er **irrelevant** og utenfor bolig/næring-pensum for denne oppgaven."}],"rule":"Dørklokke + vern OK + ingen lyd → **styrekrets** (knapp, leder, spole) · avvis motor/RCD-distraktorer.","exam_strategy":{"look_for":"Enkel funksjon + kraft OK → styrekomponenter.","keywords":"«styrekrets», «trykkknapp», «ringespole», «ikke hovedstrøm-vern».","traps":"Hoved-RCD, star-delta, motorstrøm (industri).","elimination":"Steg 1: Motor? Nei. Steg 2: Vern OK? Ja. Steg 3: Eliminer RCD/motor. Steg 4: Velg styrekrets."},"theory":{"lesson_slug":"kretsskjemaer-symboler/styrestromsskjema","lesson_title":"Styrestrømsskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/styrestromsskjema/K23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/styrestromsskjema/K23 (K23)';
  END IF;

  -- kretsskjemaer-symboler/styrestromsskjema/K24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Styrestrømsskjema** / detaljkobling

Hvorfor riktig svar er riktig
**Trappelys-logikk** (to trappbrytere styrer ett lys) er **styrelogikk** — hvordan bryter A og B kobles for **endevender-funksjon** (slå av/på fra begge etasjer). Enlinjeskjema viser at kurs «Trappelys» **finnes** med vern og hovedstrøm — men **ikke** hvordan de to bryterne er koblet. **Styrestrømsskjema** eller **detaljkobling** viser **bryterkobling, trappautomat og lederforbindelser** — dette er riktig dokument for spørsmålet «hvordan trappbryter A og B kobles».

Hva konseptet betyr
**Dokumentvalg-tabell L4:** Enlinje = kursoversikt · Styre = bryterlogikk · Koblingsskjema = klemmer · Kursfortegnelse = tabell · Samsvar = erklæring. Trappbryter-kobling er **typisk L4-innhold** — montøren må skille «finnes kursen» (enlinje) fra «hvordan styres den» (styreskjema).

Praktisk eksempel fra elektrikerfaget
Lærlingen skal feilsøke trappelys der én bryter ikke virker. Enlinje sier K11 Trappelys/B16 — det hjelper **kursidentitet**. Han slår opp **styrestrømsskjema**: ser at bryter etasje 2 er koblet feil til **felles leder** i stedet for trappautomat — retter kobling. Enlinje alene viste aldri bryterdetalj.

⚠️ Typisk eksamensfelle
**Enlinjeskjema alene** — «det er jo trappelys på enlinje» — enlinje viser **kurs**, ikke **to-bryter-logikk**. Kursfortegnelse gir tabell, ikke koblingsskjema.

Hvorfor de andre svarene er feil
• Enlinjeskjema alene — Enlinje viser **kurs og vern** — **ikke** detaljert **bryterkobling** for trappelys-logikk.
• Kursfortegnelse alene — Kursfortegnelse er **tabell** (nr, vern, kabel, rom) — **ingen** bryterdiagram eller trappautomat-kobling.
• Samsvarserklæring — Samsvarserklæring er **FEL-erklæring** om krav oppfylt — **ikke** teknisk tegning med bryterkobling.

Huskeregel
Trappbryter-kobling → **styrestrømsskjema** · enlinje = kurs finnes, ikke hvordan brytere kobles.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvordan brytere kobles» → styre, ikke enlinje.
• Ord som avslører riktig svar: «styrestrømsskjema», «detaljkobling», «bryterkoblingen».
• Distraktorer som ofte lurer: Enlinje (kurs ≠ styre), kursfortegnelse (tabell), samsvar (erklæring).
• Slik eliminerer du feil svar: Steg 1: Bryterlogikk? Ja. Steg 2: Strikk enlinje og tabell. Steg 3: Velg styreskjema.

Teorikobling
Styrestrømsskjema (kretsskjemaer-symboler/styrestromsskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K24","sort_in_lesson":3,"question_id":"K24","micro_lesson":{"correct_answer":"**Styrestrømsskjema** / detaljkobling","why_correct":"**Trappelys-logikk** (to trappbrytere styrer ett lys) er **styrelogikk** — hvordan bryter A og B kobles for **endevender-funksjon** (slå av/på fra begge etasjer). Enlinjeskjema viser at kurs «Trappelys» **finnes** med vern og hovedstrøm — men **ikke** hvordan de to bryterne er koblet. **Styrestrømsskjema** eller **detaljkobling** viser **bryterkobling, trappautomat og lederforbindelser** — dette er riktig dokument for spørsmålet «hvordan trappbryter A og B kobles».","concept":"**Dokumentvalg-tabell L4:** Enlinje = kursoversikt · Styre = bryterlogikk · Koblingsskjema = klemmer · Kursfortegnelse = tabell · Samsvar = erklæring. Trappbryter-kobling er **typisk L4-innhold** — montøren må skille «finnes kursen» (enlinje) fra «hvordan styres den» (styreskjema).","practical":"Lærlingen skal feilsøke trappelys der én bryter ikke virker. Enlinje sier K11 Trappelys/B16 — det hjelper **kursidentitet**. Han slår opp **styrestrømsskjema**: ser at bryter etasje 2 er koblet feil til **felles leder** i stedet for trappautomat — retter kobling. Enlinje alene viste aldri bryterdetalj.","exam_trap":"**Enlinjeskjema alene** — «det er jo trappelys på enlinje» — enlinje viser **kurs**, ikke **to-bryter-logikk**. Kursfortegnelse gir tabell, ikke koblingsskjema.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Enlinjeskjema alene","reason":"Enlinje viser **kurs og vern** — **ikke** detaljert **bryterkobling** for trappelys-logikk."},{"option_text":"Kursfortegnelse alene","reason":"Kursfortegnelse er **tabell** (nr, vern, kabel, rom) — **ingen** bryterdiagram eller trappautomat-kobling."},{"option_text":"Samsvarserklæring","reason":"Samsvarserklæring er **FEL-erklæring** om krav oppfylt — **ikke** teknisk tegning med bryterkobling."}],"rule":"Trappbryter-kobling → **styrestrømsskjema** · enlinje = kurs finnes, ikke hvordan brytere kobles.","exam_strategy":{"look_for":"«Hvordan brytere kobles» → styre, ikke enlinje.","keywords":"«styrestrømsskjema», «detaljkobling», «bryterkoblingen».","traps":"Enlinje (kurs ≠ styre), kursfortegnelse (tabell), samsvar (erklæring).","elimination":"Steg 1: Bryterlogikk? Ja. Steg 2: Strikk enlinje og tabell. Steg 3: Velg styreskjema."},"theory":{"lesson_slug":"kretsskjemaer-symboler/styrestromsskjema","lesson_title":"Styrestrømsskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L4","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/styrestromsskjema/K24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/styrestromsskjema/K24 (K24)';
  END IF;

  -- kretsskjemaer-symboler/styrestromsskjema/K25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Feil distraktor** — enkel bolig trappelys: **styre/bryter/trappautomat**, ikke motorstyring

Hvorfor riktig svar er riktig
Trappelys i **bolig/blokk** er **enkel belysning** styrt av **bryter, trappautomat eller trappelys-logikk** — ikke motor drevet med **frekvensomformer (VFD)**. «Installer frekvensomformer» er **industridistraktor** — høres teknisk ut, men er **utenfor ELE3030 bolig/næring-pensum** og løser ikke scenarioet «vern står, lys virker ikke» (typisk **styre-feil**). Riktig spor: **styrestrømsskjema**, trappautomat, bryter — modulgrense L4.

Hva konseptet betyr
**Modulgrense** i Phase 2: avvis **motor/PLS/VFD/star-delta** i enkle bolig-scenarioer. Eksamen bruker **industrial-looking svar** for å teste om kandidaten holder seg til pensum. Trappelys + vern inne = tenk **styre**, ikke **motorstyring**.

Praktisk eksempel fra elektrikerfaget
Kandidaten leser «trappelys virker ikke, vern står». Ett alternativ: «installer frekvensomformer» — hun eliminerer: «Dette er bolig trappelys, ikke motorpumpe.» Hun velger svar om **trappautomat eller styreskjema** — riktig modulforståelse.

⚠️ Typisk eksamensfelle
«Riktig — trapp trenger alltid VFD» eller «PLS er standard i bolig» — kandidater velger **«moderne» industri-svar** under tidspress uten å lese scenario (enkel bolig).

Hvorfor de andre svarene er feil
• Riktig — trapp trenger alltid VFD — Trappelys i bolig er **belysning**, ikke **motor med hastighetsstyring** — VFD er **feil distraktor**.
• Riktig — star-delta er minimum — Star-delta er **motorstart** — **irrelevant** for trappelys i bolig.
• Riktig — PLS er standard i bolig — PLS er **industri/automasjon** — **ikke** standard for enkel trappelys i bolig-pensum.

Huskeregel
Bolig trappelys → **styre/bryter/trappautomat** · avvis **VFD/PLS/star-delta**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Enkel bolig-scenario + motor/VFD/PLS-alternativ → eliminer.
• Ord som avslører riktig svar: «feil distraktor», «ikke motorstyring», «styre/bryter/trappautomat».
• Distraktorer som ofte lurer: VFD, star-delta, PLS (høres «proft» ut).
• Slik eliminerer du feil svar: Steg 1: Bolig trappelys? Ja. Steg 2: Motor? Nei. Steg 3: Eliminer VFD/PLS/star-delta. Steg 4: Velg feil distraktor-vurdering.

Teorikobling
Styrestrømsskjema (kretsskjemaer-symboler/styrestromsskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K25","sort_in_lesson":4,"question_id":"K25","micro_lesson":{"correct_answer":"**Feil distraktor** — enkel bolig trappelys: **styre/bryter/trappautomat**, ikke motorstyring","why_correct":"Trappelys i **bolig/blokk** er **enkel belysning** styrt av **bryter, trappautomat eller trappelys-logikk** — ikke motor drevet med **frekvensomformer (VFD)**. «Installer frekvensomformer» er **industridistraktor** — høres teknisk ut, men er **utenfor ELE3030 bolig/næring-pensum** og løser ikke scenarioet «vern står, lys virker ikke» (typisk **styre-feil**). Riktig spor: **styrestrømsskjema**, trappautomat, bryter — modulgrense L4.","concept":"**Modulgrense** i Phase 2: avvis **motor/PLS/VFD/star-delta** i enkle bolig-scenarioer. Eksamen bruker **industrial-looking svar** for å teste om kandidaten holder seg til pensum. Trappelys + vern inne = tenk **styre**, ikke **motorstyring**.","practical":"Kandidaten leser «trappelys virker ikke, vern står». Ett alternativ: «installer frekvensomformer» — hun eliminerer: «Dette er bolig trappelys, ikke motorpumpe.» Hun velger svar om **trappautomat eller styreskjema** — riktig modulforståelse.","exam_trap":"«Riktig — trapp trenger alltid VFD» eller «PLS er standard i bolig» — kandidater velger **«moderne» industri-svar** under tidspress uten å lese scenario (enkel bolig).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Riktig — trapp trenger alltid VFD","reason":"Trappelys i bolig er **belysning**, ikke **motor med hastighetsstyring** — VFD er **feil distraktor**."},{"option_text":"Riktig — star-delta er minimum","reason":"Star-delta er **motorstart** — **irrelevant** for trappelys i bolig."},{"option_text":"Riktig — PLS er standard i bolig","reason":"PLS er **industri/automasjon** — **ikke** standard for enkel trappelys i bolig-pensum."}],"rule":"Bolig trappelys → **styre/bryter/trappautomat** · avvis **VFD/PLS/star-delta**.","exam_strategy":{"look_for":"Enkel bolig-scenario + motor/VFD/PLS-alternativ → eliminer.","keywords":"«feil distraktor», «ikke motorstyring», «styre/bryter/trappautomat».","traps":"VFD, star-delta, PLS (høres «proft» ut).","elimination":"Steg 1: Bolig trappelys? Ja. Steg 2: Motor? Nei. Steg 3: Eliminer VFD/PLS/star-delta. Steg 4: Velg feil distraktor-vurdering."},"theory":{"lesson_slug":"kretsskjemaer-symboler/styrestromsskjema","lesson_title":"Styrestrømsskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L4","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/styrestromsskjema/K25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/styrestromsskjema/K25 (K25)';
  END IF;

  -- kretsskjemaer-symboler/styrestromsskjema/K26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **«Hvilke kurser finnes i tavle og hvilket vern beskytter dem?»**

Hvorfor riktig svar er riktig
Enlinjeskjema er **oversiktstegning** for **kursoversikt og vern-hierarki** — inntak → hovedvern → RCD → gruppevern → kurser. Spørsmålet «hvilke kurser finnes og hvilket vern beskytter dem» er **kjernebruk** av enlinje. De andre spørsmålene handler om **bryterkobling** (styre), **klemmer** (koblingsskjema) eller **spole aktivering** (styre) — **ikke** enlinje.

Hva konseptet betyr
**Dokumentvalg-tabell:** Enlinje = kurs og vern · Styre = bryter/spole · Koblingsskjema = klemmer · Kursfortegnelse = tabell. L4 lærer å **matche spørsmålstype med dokument** — dette er ren **dokumentvalg-oppgave** uten scenario.

Praktisk eksempel fra elektrikerfaget
Ny montør i næringsbygg spør: «Hva finnes i tavle?» — ansvarlig peker på **enlinjeskjema**: «Her ser du alle kurser og vern.» Spør han «hvordan trappbryterne kobles», peker ansvarlig på **styreskjema** — ikke enlinje.

⚠️ Typisk eksamensfelle
Velge «Hvordan trappbryter A og B kobles» fordi trappelys **nevnes ofte** — det er **styre**, ikke enlinje. «Hvilken klemme får N» = koblingsskjema.

Hvorfor de andre svarene er feil
• «Hvordan trappbryter A og B kobles?» — Bryterkobling er **styrelogikk** — vises i **styrestrømsskjema**, ikke enlinjeskjema.
• «Hvilken klemme får N på stikk 3?» — Klemmedetalj er **koblingsskjema** — enlinje viser **ikke** individuelle klemmer.
• «Hvilken spole aktiverer ringespolen?» — Spole og aktivering er **styrekrets** — **styrestrømsskjema**, ikke enlinje.

Huskeregel
Kurser + vern → **enlinje** · bryter/spole → **styre** · klemme → **koblingsskjema**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Passer best til enlinje» → kursoversikt/vern.
• Ord som avslører riktig svar: «hvilke kurser», «hvilket vern beskytter».
• Distraktorer som ofte lurer: Trappbryter, klemme, spole (styre/kobling).
• Slik eliminerer du feil svar: Steg 1: Kursoversikt? Velg kurser+vern. Steg 2: Strikk bryter, klemme, spole.

Teorikobling
Styrestrømsskjema (kretsskjemaer-symboler/styrestromsskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K26","sort_in_lesson":5,"question_id":"K26","micro_lesson":{"correct_answer":"**«Hvilke kurser finnes i tavle og hvilket vern beskytter dem?»**","why_correct":"Enlinjeskjema er **oversiktstegning** for **kursoversikt og vern-hierarki** — inntak → hovedvern → RCD → gruppevern → kurser. Spørsmålet «hvilke kurser finnes og hvilket vern beskytter dem» er **kjernebruk** av enlinje. De andre spørsmålene handler om **bryterkobling** (styre), **klemmer** (koblingsskjema) eller **spole aktivering** (styre) — **ikke** enlinje.","concept":"**Dokumentvalg-tabell:** Enlinje = kurs og vern · Styre = bryter/spole · Koblingsskjema = klemmer · Kursfortegnelse = tabell. L4 lærer å **matche spørsmålstype med dokument** — dette er ren **dokumentvalg-oppgave** uten scenario.","practical":"Ny montør i næringsbygg spør: «Hva finnes i tavle?» — ansvarlig peker på **enlinjeskjema**: «Her ser du alle kurser og vern.» Spør han «hvordan trappbryterne kobles», peker ansvarlig på **styreskjema** — ikke enlinje.","exam_trap":"Velge «Hvordan trappbryter A og B kobles» fordi trappelys **nevnes ofte** — det er **styre**, ikke enlinje. «Hvilken klemme får N» = koblingsskjema.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"«Hvordan trappbryter A og B kobles?»","reason":"Bryterkobling er **styrelogikk** — vises i **styrestrømsskjema**, ikke enlinjeskjema."},{"option_text":"«Hvilken klemme får N på stikk 3?»","reason":"Klemmedetalj er **koblingsskjema** — enlinje viser **ikke** individuelle klemmer."},{"option_text":"«Hvilken spole aktiverer ringespolen?»","reason":"Spole og aktivering er **styrekrets** — **styrestrømsskjema**, ikke enlinje."}],"rule":"Kurser + vern → **enlinje** · bryter/spole → **styre** · klemme → **koblingsskjema**.","exam_strategy":{"look_for":"«Passer best til enlinje» → kursoversikt/vern.","keywords":"«hvilke kurser», «hvilket vern beskytter».","traps":"Trappbryter, klemme, spole (styre/kobling).","elimination":"Steg 1: Kursoversikt? Velg kurser+vern. Steg 2: Strikk bryter, klemme, spole."},"theory":{"lesson_slug":"kretsskjemaer-symboler/styrestromsskjema","lesson_title":"Styrestrømsskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L4","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/styrestromsskjema/K26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/styrestromsskjema/K26 (K26)';
  END IF;

  -- kretsskjemaer-symboler/styrestromsskjema/K27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Styrestrømsskjema** — fotocelle, spole og kontakt — kraftkurs kan være OK

Hvorfor riktig svar er riktig
Utelys med **fotocelle og kontaktor/spole** har **kraftkurs** (B16 på enlinje) og **styrelogikk** (fotocelle aktiverer spole → kontakt slutter kraft til armatur). Vern står inne — **kraftkurs er sannsynligvis OK**; lyset kommer ikke fordi **styre ikke aktiverer kontaktoren** (defekt fotocelle, spole, kontakt eller styreleder). **Styrestrømsskjema** viser fotocelle, spole, kontakt og kobling — riktig dokument etter enlinje bekreftet kurs.

Hva konseptet betyr
**Kontaktor/spole** = klassisk **styre aktiverer kraft**. Enlinje bekrefter **kurs og vern**; styreskjema viser **hvordan fotocelle tenner spole om kvelden**. Zs og Iz hører **jording og vern-moduler** — dimensjonering, ikke feilsøk av fotocelle-logikk.

Praktisk eksempel fra elektrikerfaget
Utelys virker ikke om kvelden — vern B16 inne. Montøren leser enlinje: Utebelysning/B16 OK. **Styrestrømsskjema** viser fotocelle → spole → kontakt. Han måler spole — **ingen aktivering**; bytter **defekt fotocelle**. Kraftkurs var aldri problemet.

⚠️ Typisk eksamensfelle
**Iz-tabell** eller **Zs** — dimensjoneringsverktøy når oppgaven er **dokumentvalg for fotocelle/kontaktor**. Prisliste gir ingen teknisk feilsøking.

Hvorfor de andre svarene er feil
• Bare i **prisliste** for armatur — Prisliste er **innkjøp** — viser **ikke** fotocelle, spole eller kontaktorkobling.
• Jordingsberegning Zs — Zs hører **jording-modulen** — **ikke** dokument for styrelogikk ved fotocelle.
• Iz-tabell for kabeldimensjon — Iz og kabeldimensjon hører **vern-modulen** — **irrelevant** når vern står og spørsmålet er **hvor finne styreskjema**.

Huskeregel
Fotocelle + kontaktor + vern inne → **styrestrømsskjema** · enlinje bekreftet kraft.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Kontaktor/spole + vern inne → styre-dokument.
• Ord som avslører riktig svar: «styrestrømsskjema», «fotocelle, spole og kontakt», «kraftkurs kan være OK».
• Distraktorer som ofte lurer: Prisliste, Zs, Iz (feil modul).
• Slik eliminerer du feil svar: Steg 1: Spole/kontaktor? Styre. Steg 2: Strikk dimensjonering. Steg 3: Velg styreskjema.

Teorikobling
Styrestrømsskjema (kretsskjemaer-symboler/styrestromsskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K27","sort_in_lesson":6,"question_id":"K27","micro_lesson":{"correct_answer":"**Styrestrømsskjema** — fotocelle, spole og kontakt — kraftkurs kan være OK","why_correct":"Utelys med **fotocelle og kontaktor/spole** har **kraftkurs** (B16 på enlinje) og **styrelogikk** (fotocelle aktiverer spole → kontakt slutter kraft til armatur). Vern står inne — **kraftkurs er sannsynligvis OK**; lyset kommer ikke fordi **styre ikke aktiverer kontaktoren** (defekt fotocelle, spole, kontakt eller styreleder). **Styrestrømsskjema** viser fotocelle, spole, kontakt og kobling — riktig dokument etter enlinje bekreftet kurs.","concept":"**Kontaktor/spole** = klassisk **styre aktiverer kraft**. Enlinje bekrefter **kurs og vern**; styreskjema viser **hvordan fotocelle tenner spole om kvelden**. Zs og Iz hører **jording og vern-moduler** — dimensjonering, ikke feilsøk av fotocelle-logikk.","practical":"Utelys virker ikke om kvelden — vern B16 inne. Montøren leser enlinje: Utebelysning/B16 OK. **Styrestrømsskjema** viser fotocelle → spole → kontakt. Han måler spole — **ingen aktivering**; bytter **defekt fotocelle**. Kraftkurs var aldri problemet.","exam_trap":"**Iz-tabell** eller **Zs** — dimensjoneringsverktøy når oppgaven er **dokumentvalg for fotocelle/kontaktor**. Prisliste gir ingen teknisk feilsøking.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bare i **prisliste** for armatur","reason":"Prisliste er **innkjøp** — viser **ikke** fotocelle, spole eller kontaktorkobling."},{"option_text":"Jordingsberegning Zs","reason":"Zs hører **jording-modulen** — **ikke** dokument for styrelogikk ved fotocelle."},{"option_text":"Iz-tabell for kabeldimensjon","reason":"Iz og kabeldimensjon hører **vern-modulen** — **irrelevant** når vern står og spørsmålet er **hvor finne styreskjema**."}],"rule":"Fotocelle + kontaktor + vern inne → **styrestrømsskjema** · enlinje bekreftet kraft.","exam_strategy":{"look_for":"Kontaktor/spole + vern inne → styre-dokument.","keywords":"«styrestrømsskjema», «fotocelle, spole og kontakt», «kraftkurs kan være OK».","traps":"Prisliste, Zs, Iz (feil modul).","elimination":"Steg 1: Spole/kontaktor? Styre. Steg 2: Strikk dimensjonering. Steg 3: Velg styreskjema."},"theory":{"lesson_slug":"kretsskjemaer-symboler/styrestromsskjema","lesson_title":"Styrestrømsskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/styrestromsskjema/K27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/styrestromsskjema/K27 (K27)';
  END IF;

  -- kretsskjemaer-symboler/styrestromsskjema/K28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Feil** — mange enkle installasjoner har **230 V bryterstyrt** styre; styreskjema kan fortsatt være nødvendig

Hvorfor riktig svar er riktig
Påstanden «all styrestrøm i bolig er 24 V» er **for snever**. Mange enkle boliginstallasjoner har **230 V bryterstyrt** styre — bryter i fase leder til lampe, trappautomat, enkel dørklokke osv. **SELV/PELV** (f.eks. 24 V) brukes i enkelte løsninger, men er **ikke universalregel** for all bolig. **Styreskjema** kan **fortsatt være nødvendig** for service — trappelys-logikk, fotocelle/kontaktor — uavhengig av spenningsnivå. Enlinje **erstatter ikke** styre-detaljer.

Hva konseptet betyr
**Styrestrøm i bolig** varierer: **230 V direkte bryterstyring** er vanlig og enkel; **24 V/SELV** finnes i dørklokker, ringeanlegg og moderne løsninger med egne regler. L4 lærer at **styreskjema ikke er «valgfritt overalt»** — montøren leser det når **bryterlogikk, spole eller trappautomat** skal feilsøkes eller endres.

Praktisk eksempel fra elektrikerfaget
Lærlingen nekter å lese styreskjema «fordi alt er 24 V». Montøren viser **trappelys** med **230 V trappautomat** i skap — feilsøking krever **styreskjema**. I annet prosjekt er dørklokke 8 V SELV — likevel finnes **detaljkobling** for knapp og spole. Generell påstand om 24 V alene er **feil**.

⚠️ Typisk eksamensfelle
«24 V er alltid brukt i Norge» — **absolutt påstand** som ignorerer **230 V bryterstyrt** standard. «Styre finnes bare i industri» — trappelys og fotocelle er bolig.

Hvorfor de andre svarene er feil
• Riktig — 24 V er alltid brukt i Norge — **Feil** — **230 V bryterstyrt** styre er **svært vanlig** i enkel bolig — ikke «alltid 24 V».
• Riktig — styre finnes bare i industri — Bolig har **trappelys, dørklokke, fotocelle** — alt **styre** — **ikke** bare industri.
• Riktig — enlinjeskjema erstatter alltid styre — Enlinje viser **kraftkurs** — **erstatter ikke** bryterlogikk og trappautomat vist i **styreskjema**.

Huskeregel
Bolig styre ≠ alltid 24 V · **230 V bryter** er vanlig · les **styreskjema** ved behov.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Absolutt påstand («all», «alltid», «bare industri») → ofte feil.
• Ord som avslører riktig svar: «230 V bryterstyrt», «styreskjema kan fortsatt være nødvendig», «feil».
• Distraktorer som ofte lurer: 24 V alltid, industri-bare, enlinje erstatter styre.
• Slik eliminerer du feil svar: Steg 1: Absolutt? Mistenkelig. Steg 2: 230 V bryter i bolig? Ja. Steg 3: Velg «feil»-alternativet.

Teorikobling
Styrestrømsskjema (kretsskjemaer-symboler/styrestromsskjema)
THEORY_KRETSSKJEMA_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/styrestromsskjema/K28","sort_in_lesson":7,"question_id":"K28","micro_lesson":{"correct_answer":"**Feil** — mange enkle installasjoner har **230 V bryterstyrt** styre; styreskjema kan fortsatt være nødvendig","why_correct":"Påstanden «all styrestrøm i bolig er 24 V» er **for snever**. Mange enkle boliginstallasjoner har **230 V bryterstyrt** styre — bryter i fase leder til lampe, trappautomat, enkel dørklokke osv. **SELV/PELV** (f.eks. 24 V) brukes i enkelte løsninger, men er **ikke universalregel** for all bolig. **Styreskjema** kan **fortsatt være nødvendig** for service — trappelys-logikk, fotocelle/kontaktor — uavhengig av spenningsnivå. Enlinje **erstatter ikke** styre-detaljer.","concept":"**Styrestrøm i bolig** varierer: **230 V direkte bryterstyring** er vanlig og enkel; **24 V/SELV** finnes i dørklokker, ringeanlegg og moderne løsninger med egne regler. L4 lærer at **styreskjema ikke er «valgfritt overalt»** — montøren leser det når **bryterlogikk, spole eller trappautomat** skal feilsøkes eller endres.","practical":"Lærlingen nekter å lese styreskjema «fordi alt er 24 V». Montøren viser **trappelys** med **230 V trappautomat** i skap — feilsøking krever **styreskjema**. I annet prosjekt er dørklokke 8 V SELV — likevel finnes **detaljkobling** for knapp og spole. Generell påstand om 24 V alene er **feil**.","exam_trap":"«24 V er alltid brukt i Norge» — **absolutt påstand** som ignorerer **230 V bryterstyrt** standard. «Styre finnes bare i industri» — trappelys og fotocelle er bolig.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Riktig — 24 V er alltid brukt i Norge","reason":"**Feil** — **230 V bryterstyrt** styre er **svært vanlig** i enkel bolig — ikke «alltid 24 V»."},{"option_text":"Riktig — styre finnes bare i industri","reason":"Bolig har **trappelys, dørklokke, fotocelle** — alt **styre** — **ikke** bare industri."},{"option_text":"Riktig — enlinjeskjema erstatter alltid styre","reason":"Enlinje viser **kraftkurs** — **erstatter ikke** bryterlogikk og trappautomat vist i **styreskjema**."}],"rule":"Bolig styre ≠ alltid 24 V · **230 V bryter** er vanlig · les **styreskjema** ved behov.","exam_strategy":{"look_for":"Absolutt påstand («all», «alltid», «bare industri») → ofte feil.","keywords":"«230 V bryterstyrt», «styreskjema kan fortsatt være nødvendig», «feil».","traps":"24 V alltid, industri-bare, enlinje erstatter styre.","elimination":"Steg 1: Absolutt? Mistenkelig. Steg 2: 230 V bryter i bolig? Ja. Steg 3: Velg «feil»-alternativet."},"theory":{"lesson_slug":"kretsskjemaer-symboler/styrestromsskjema","lesson_title":"Styrestrømsskjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L4","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/styrestromsskjema/K28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/styrestromsskjema/K28 (K28)';
  END IF;

  -- kretsskjemaer-symboler/feilsoking-skjema/K29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Les enlinje** — hvilke kurser **RCD 1** dekker; eliminer feil på felles gruppe før komponentbytte

Hvorfor riktig svar er riktig
**RCD 1 står ut** betyr at alle kurser **under den RCD-en** er deaktiverte — bad og vaskerom er spenningsløse selv om **gruppevern kan stå inne** (MCB håndtak inne betyr ikke at kurs har spenning når RCD er utløst). Kjøkken virker fordi det ligger **under annen RCD**. Første steg er **skjemaførst**: les enlinje for å bekrefte **hvilke kurser RCD 1 dekker**, og planlegg **eliminering** (f.eks. frakoble last) **før** RCD-bytte. Umiddelbar RCD-bytte uten diagnose er symptombehandling.

Hva konseptet betyr
**Feilsøking med skjema L5** kombinerer **L1 RCD-hierarki** med **systematisk eliminasjon**. Enlinje avslører **felles RCD-gruppe** — feil på én kurs kan utløse RCD og gi **flere rom spenningsløse**. Montøren bruker skjema for å **forstå omfang** og **prioritere**, ikke hoppe til komponentbytte eller tilfeldig meggering.

Praktisk eksempel fra elektrikerfaget
RCD 1 ut — bad og vaskerom mørkt, kjøkken OK. Montøren leser enlinje: RCD 1 dekker K3 Bad/B12 og K4 Vaskerom/B16. Han **frakobler vaskemaskin** på vaskerom (neste steg K34), slår inn RCD — holder. Skjemaet styrte **hvor** han skulle lete, ikke kjøkken «nærmest tavle».

⚠️ Typisk eksamensfelle
«Bytt RCD 1 umiddelbart» — RCD kan være **OK** og reagere på **jordfeil på last**. «Start med kjøkken» — kjøkken er **ikke** på RCD 1 når det **virker**. «Megger hele huset uten plan» — måling uten skjemagrunnlag.

Hvorfor de andre svarene er feil
• Bytt **RCD 1** umiddelbart — RCD utløses av **jordfeil/lekkasje** — bytte uten å **identifisere og eliminere feil last** gir **samme utløsning** igjen.
• Start med **stikk på kjøkken** — nærmest tavle — Kjøkken **virker** og er sannsynligvis **under annen RCD** — **irrelevant** for RCD 1-feilsøking.
• Megger **hele huset** uten plan — Meggering uten **skjemabasert plan** er **ineffektivt** og kan **mislede** — måling-prosedyre krever **vitende hvilke kurser** som hører sammen (måling-modul).

Huskeregel
RCD ut + flere kurser ute → **les enlinje** (hva dekker RCD?) · eliminer før bytte.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: RCD ut + delvis hus OK → les hierarki på enlinje.
• Ord som avslører riktig svar: «les enlinje», «RCD 1 dekker», «eliminer feil», «før komponentbytte».
• Distraktorer som ofte lurer: Bytt RCD, kjøkken (virker), megger uten plan.
• Slik eliminerer du feil svar: Steg 1: Delvis OK? Les RCD-gruppe. Steg 2: Strikk RCD-bytte og kjøkken. Steg 3: Velg les enlinje.

Teorikobling
Feilsøking ved hjelp av skjema (kretsskjemaer-symboler/feilsoking-skjema)
THEORY_KRETSSKJEMA_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K29","sort_in_lesson":1,"question_id":"K29","micro_lesson":{"correct_answer":"**Les enlinje** — hvilke kurser **RCD 1** dekker; eliminer feil på felles gruppe før komponentbytte","why_correct":"**RCD 1 står ut** betyr at alle kurser **under den RCD-en** er deaktiverte — bad og vaskerom er spenningsløse selv om **gruppevern kan stå inne** (MCB håndtak inne betyr ikke at kurs har spenning når RCD er utløst). Kjøkken virker fordi det ligger **under annen RCD**. Første steg er **skjemaførst**: les enlinje for å bekrefte **hvilke kurser RCD 1 dekker**, og planlegg **eliminering** (f.eks. frakoble last) **før** RCD-bytte. Umiddelbar RCD-bytte uten diagnose er symptombehandling.","concept":"**Feilsøking med skjema L5** kombinerer **L1 RCD-hierarki** med **systematisk eliminasjon**. Enlinje avslører **felles RCD-gruppe** — feil på én kurs kan utløse RCD og gi **flere rom spenningsløse**. Montøren bruker skjema for å **forstå omfang** og **prioritere**, ikke hoppe til komponentbytte eller tilfeldig meggering.","practical":"RCD 1 ut — bad og vaskerom mørkt, kjøkken OK. Montøren leser enlinje: RCD 1 dekker K3 Bad/B12 og K4 Vaskerom/B16. Han **frakobler vaskemaskin** på vaskerom (neste steg K34), slår inn RCD — holder. Skjemaet styrte **hvor** han skulle lete, ikke kjøkken «nærmest tavle».","exam_trap":"«Bytt RCD 1 umiddelbart» — RCD kan være **OK** og reagere på **jordfeil på last**. «Start med kjøkken» — kjøkken er **ikke** på RCD 1 når det **virker**. «Megger hele huset uten plan» — måling uten skjemagrunnlag.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt **RCD 1** umiddelbart","reason":"RCD utløses av **jordfeil/lekkasje** — bytte uten å **identifisere og eliminere feil last** gir **samme utløsning** igjen."},{"option_text":"Start med **stikk på kjøkken** — nærmest tavle","reason":"Kjøkken **virker** og er sannsynligvis **under annen RCD** — **irrelevant** for RCD 1-feilsøking."},{"option_text":"Megger **hele huset** uten plan","reason":"Meggering uten **skjemabasert plan** er **ineffektivt** og kan **mislede** — måling-prosedyre krever **vitende hvilke kurser** som hører sammen (måling-modul)."}],"rule":"RCD ut + flere kurser ute → **les enlinje** (hva dekker RCD?) · eliminer før bytte.","exam_strategy":{"look_for":"RCD ut + delvis hus OK → les hierarki på enlinje.","keywords":"«les enlinje», «RCD 1 dekker», «eliminer feil», «før komponentbytte».","traps":"Bytt RCD, kjøkken (virker), megger uten plan.","elimination":"Steg 1: Delvis OK? Les RCD-gruppe. Steg 2: Strikk RCD-bytte og kjøkken. Steg 3: Velg les enlinje."},"theory":{"lesson_slug":"kretsskjemaer-symboler/feilsoking-skjema","lesson_title":"Feilsøking ved hjelp av skjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/feilsoking-skjema/K29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/feilsoking-skjema/K29 (K29)';
  END IF;

  -- kretsskjemaer-symboler/feilsoking-skjema/K30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Hoved/inntak på enlinje** — start **øverst** i hierarki, ikke nederst på bad

Hvorfor riktig svar er riktig
**Hele huset mørkt** = **bredt symptom** — noe **øverst i hierarkiet** er avspente. Enlinjeskjema viser **hovedvern/inntak står ut** — det forklarer **alle kurser ute**. Feilsøking starter **øverst**: hovedvern, inntak, eventuell hovedsikring — **ikke** bad-RCD nederst i hierarkiet. Eiers antagelse om «bad-RCD» stemmer ikke med **total mørke** og **hovedvern ut** på skjema.

Hva konseptet betyr
**Hierarkisk feilsøking L5:** Symptom **bredde** bestemmer **startpunkt**. Hovedvern ut → alt ute. Enkelt RCD ut → **delvis** ute. Montøren leser enlinje **top-down** — ikke hoppe til romnivå (bad) når **hele anlegget** er berørt.

Praktisk eksempel fra elektrikerfaget
Hele huset mørkt — eier sier «bad-RCD». Montøren åpner enlinje: **hovedbryter står ut**. Han resetter hovedvern — det **løser ut igjen** → leter etter **kortslutning eller overlast før hovedvern**, ikke bytter bad-RCD. Skjemaet ga **riktig startnivå**.

⚠️ Typisk eksamensfelle
«Bytt 30 mA RCD på bad» — **lokal løsning** på **globalt symptom**. Selektivitetsberegning når oppgaven er **hierarki og dokumentlesing**.

Hvorfor de andre svarene er feil
• Bytt **30 mA RCD på bad** først — **Hele huset** mørkt peker **ikke** mot **isolert bad-RCD** — start **øverst** i hierarki.
• Plantegning for soverom — Plantegning hjelper **romplassering** — **løser ikke** hvorfor **alt** er avspente når **hovedvern står ut**.
• Regn **selektivitet** mellom B16 og B20 — Selektivitet er **vern-dimensjonering** — **irrelevant** når **hovedvern/inntak** er problemet.

Huskeregel
Alt ute → start **øverst** (hoved/inntak) · delvis ute → les **RCD/gruppe**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hele huset» + hovedvern ut → top-down.
• Ord som avslører riktig svar: «hoved/inntak», «øverst i hierarki», «ikke nederst på bad».
• Distraktorer som ofte lurer: Bad-RCD, plantegning, selektivitet.
• Slik eliminerer du feil svar: Steg 1: Alt ute? Ja. Steg 2: Hovedvern? Sjekk først. Steg 3: Strikk bad-RCD.

Teorikobling
Feilsøking ved hjelp av skjema (kretsskjemaer-symboler/feilsoking-skjema)
THEORY_KRETSSKJEMA_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K30","sort_in_lesson":2,"question_id":"K30","micro_lesson":{"correct_answer":"**Hoved/inntak på enlinje** — start **øverst** i hierarki, ikke nederst på bad","why_correct":"**Hele huset mørkt** = **bredt symptom** — noe **øverst i hierarkiet** er avspente. Enlinjeskjema viser **hovedvern/inntak står ut** — det forklarer **alle kurser ute**. Feilsøking starter **øverst**: hovedvern, inntak, eventuell hovedsikring — **ikke** bad-RCD nederst i hierarkiet. Eiers antagelse om «bad-RCD» stemmer ikke med **total mørke** og **hovedvern ut** på skjema.","concept":"**Hierarkisk feilsøking L5:** Symptom **bredde** bestemmer **startpunkt**. Hovedvern ut → alt ute. Enkelt RCD ut → **delvis** ute. Montøren leser enlinje **top-down** — ikke hoppe til romnivå (bad) når **hele anlegget** er berørt.","practical":"Hele huset mørkt — eier sier «bad-RCD». Montøren åpner enlinje: **hovedbryter står ut**. Han resetter hovedvern — det **løser ut igjen** → leter etter **kortslutning eller overlast før hovedvern**, ikke bytter bad-RCD. Skjemaet ga **riktig startnivå**.","exam_trap":"«Bytt 30 mA RCD på bad» — **lokal løsning** på **globalt symptom**. Selektivitetsberegning når oppgaven er **hierarki og dokumentlesing**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt **30 mA RCD på bad** først","reason":"**Hele huset** mørkt peker **ikke** mot **isolert bad-RCD** — start **øverst** i hierarki."},{"option_text":"Plantegning for soverom","reason":"Plantegning hjelper **romplassering** — **løser ikke** hvorfor **alt** er avspente når **hovedvern står ut**."},{"option_text":"Regn **selektivitet** mellom B16 og B20","reason":"Selektivitet er **vern-dimensjonering** — **irrelevant** når **hovedvern/inntak** er problemet."}],"rule":"Alt ute → start **øverst** (hoved/inntak) · delvis ute → les **RCD/gruppe**.","exam_strategy":{"look_for":"«Hele huset» + hovedvern ut → top-down.","keywords":"«hoved/inntak», «øverst i hierarki», «ikke nederst på bad».","traps":"Bad-RCD, plantegning, selektivitet.","elimination":"Steg 1: Alt ute? Ja. Steg 2: Hovedvern? Sjekk først. Steg 3: Strikk bad-RCD."},"theory":{"lesson_slug":"kretsskjemaer-symboler/feilsoking-skjema","lesson_title":"Feilsøking ved hjelp av skjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/feilsoking-skjema/K30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/feilsoking-skjema/K30 (K30)';
  END IF;

  -- kretsskjemaer-symboler/feilsoking-skjema/K31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Lys og stikk kan være separate kurser** — les enlinje for **to vern**, ikke én

Hvorfor riktig svar er riktig
**Ett rom, to symptomer** (lampe OK, stikk død) tyder på **to ulike kurser** — typisk **belysning og stikk splittet** i bolig selv i samme rom. Enlinjeskjema viser ofte «Soverom belysning» = K8/B10 og «Soverom stikk» = K9/B16 under **ulike vern eller RCD**. Montøren skal **ikke anta felles vern** — han leser enlinje for **to kursidentiteter** og identifiserer **stikk-kursen** spesifikt.

Hva konseptet betyr
**Logisk kurs vs. fysisk rom** — enlinje viser **elektrisk logikk**, ikke romgrenser. K01/K05 lærte det samme for kjøkken. L5 bruker symptomet **delvis funksjon i rom** til å **avlede splittet kurs** før fysisk feilsøking.

Praktisk eksempel fra elektrikerfaget
Soverom: taklampe lyser, stikk død. Montøren leser enlinje — **K9 Soverom stikk/B16** står ut, **K8 Belysning/B10** inne. Han jobber mot **B16**, ikke belysningsvernet. Hadde han antatt «ett vern per rom», hadde han slått av feil kurs.

⚠️ Typisk eksamensfelle
«Samme vern må alltid dekke lys og stikk» — **romlogikk** feil. «Plantegning viser vern» — plantegning viser **hvor**, ikke **hvilken kurs**.

Hvorfor de andre svarene er feil
• Samme vern må alltid dekke lys og stikk i samme rom — Bolig **splitter ofte** belysning og stikk — **ikke** alltid samme vern per rom.
• Plantegning viser hvilket vern som skal av — Plantegning viser **plassering** — **ikke** vernidentitet — bruk **enlinje**.
• Må alltid bytte RCD — Symptom (stikk død, lys OK) peker mot **gruppevern/kurs**, ikke **automatisk RCD-bytte** uten diagnose.

Huskeregel
Lys OK + stikk død i samme rom → **to kurser** · les enlinje for **stikk-vern**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Delvis funksjon i rom → splittet kurs.
• Ord som avslører riktig svar: «separate kurser», «to vern», «les enlinje».
• Distraktorer som ofte lurer: Samme vern per rom, plantegning, RCD-bytte.
• Slik eliminerer du feil svar: Steg 1: Delvis OK? Tenk to kurser. Steg 2: Strikk plantegning. Steg 3: Velg separate kurser.

Teorikobling
Feilsøking ved hjelp av skjema (kretsskjemaer-symboler/feilsoking-skjema)
THEORY_KRETSSKJEMA_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K31","sort_in_lesson":3,"question_id":"K31","micro_lesson":{"correct_answer":"**Lys og stikk kan være separate kurser** — les enlinje for **to vern**, ikke én","why_correct":"**Ett rom, to symptomer** (lampe OK, stikk død) tyder på **to ulike kurser** — typisk **belysning og stikk splittet** i bolig selv i samme rom. Enlinjeskjema viser ofte «Soverom belysning» = K8/B10 og «Soverom stikk» = K9/B16 under **ulike vern eller RCD**. Montøren skal **ikke anta felles vern** — han leser enlinje for **to kursidentiteter** og identifiserer **stikk-kursen** spesifikt.","concept":"**Logisk kurs vs. fysisk rom** — enlinje viser **elektrisk logikk**, ikke romgrenser. K01/K05 lærte det samme for kjøkken. L5 bruker symptomet **delvis funksjon i rom** til å **avlede splittet kurs** før fysisk feilsøking.","practical":"Soverom: taklampe lyser, stikk død. Montøren leser enlinje — **K9 Soverom stikk/B16** står ut, **K8 Belysning/B10** inne. Han jobber mot **B16**, ikke belysningsvernet. Hadde han antatt «ett vern per rom», hadde han slått av feil kurs.","exam_trap":"«Samme vern må alltid dekke lys og stikk» — **romlogikk** feil. «Plantegning viser vern» — plantegning viser **hvor**, ikke **hvilken kurs**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Samme vern må alltid dekke lys og stikk i samme rom","reason":"Bolig **splitter ofte** belysning og stikk — **ikke** alltid samme vern per rom."},{"option_text":"Plantegning viser hvilket vern som skal av","reason":"Plantegning viser **plassering** — **ikke** vernidentitet — bruk **enlinje**."},{"option_text":"Må alltid bytte RCD","reason":"Symptom (stikk død, lys OK) peker mot **gruppevern/kurs**, ikke **automatisk RCD-bytte** uten diagnose."}],"rule":"Lys OK + stikk død i samme rom → **to kurser** · les enlinje for **stikk-vern**.","exam_strategy":{"look_for":"Delvis funksjon i rom → splittet kurs.","keywords":"«separate kurser», «to vern», «les enlinje».","traps":"Samme vern per rom, plantegning, RCD-bytte.","elimination":"Steg 1: Delvis OK? Tenk to kurser. Steg 2: Strikk plantegning. Steg 3: Velg separate kurser."},"theory":{"lesson_slug":"kretsskjemaer-symboler/feilsoking-skjema","lesson_title":"Feilsøking ved hjelp av skjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/feilsoking-skjema/K31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/feilsoking-skjema/K31 (K31)';
  END IF;

  -- kretsskjemaer-symboler/feilsoking-skjema/K32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Slå opp enlinje/kursfortegnelse først** — bekreft riktig kurs og hierarki; unngå å bytte feil vern eller overse felles RCD-problem

Hvorfor riktig svar er riktig
Dokumentasjon i **tavlemappen** skal brukes **før** handling. Enlinje og kursfortegnelse gir **kursidentitet, vern-hierarki og RCD-grupper** — montøren unngår å bytte **feil vern**, overse at **RCD** er egentlig problem, eller jobbe på **nabo-kurs**. «Bytt vern fordi det står ut» uten skjema er **symptombehandling** — typisk feltfeil i L5/L6 top 10. Skjema **supplerer** måling/FSE — **erstatter ikke** spenningsprøver.

Hva konseptet betyr
**Skjemaførst-feilsøking** reduserer **feil kurs, feil diagnose og unødvendig komponentbytte**. K05 krever **sporbar og forsvarlig** arbeid — les det som finnes **før** fysisk inngrep. Hastighet uten skjema koster ofte **dobbelt arbeid** og **sikkerhetsrisiko**.

Praktisk eksempel fra elektrikerfaget
Vern står ut — kollega sier «bytt den». Montøren leser enlinje: vernet tilhører **K4**, men **RCD 1** står også ut — feilen er **jordfeil på vaskerom**, ikke defekt B16. Bytte B16 alene hadde **ikke løst** problemet. Skjema først sparte feilbytte.

⚠️ Typisk eksamensfelle
«Bytt vern uten skjema — raskere» — appellerer til **hast**, ignorerer **dokumentasjon tilgjengelig**. «Skjema erstatter spenningsprøver» — **farlig misforståelse** av FSE.

Hvorfor de andre svarene er feil
• Bytt vern uten skjema — raskere — **Raskere** kan gi **feil vern, oversett RCD-problem** og **bryte K05** — dokumentasjon finnes i tavlemappen.
• Skjema **erstatter** spenningsprøver — ikke mål — Skjema viser **hva du skal slå av** — **ikke** at det er trygt uten **spenningsprøver** etter avspenning (FSE).
• Kun plantegning er nødvendig — Plantegning gir **ikke** kurs/vern-hierarki — **utilstrekkelig** for død kurs.

Huskeregel
Tavlemappen finnes → **enlinje/kursfortegnelse først** · skjema + måling, ikke skjema **eller** måling alene feil.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Dokumentasjon i tavlemappen» + «bytt vern» distraktor → les skjema først.
• Ord som avslører riktig svar: «slå opp enlinje/kursfortegnelse», «bekreft riktig kurs», «unngå feil vern».
• Distraktorer som ofte lurer: Bytt uten skjema, skjema erstatter måling, plantegning alene.
• Slik eliminerer du feil svar: Steg 1: Dokument finnes? Les det. Steg 2: Strikk «raskere uten skjema». Steg 3: Velg slå opp først.

Teorikobling
Feilsøking ved hjelp av skjema (kretsskjemaer-symboler/feilsoking-skjema)
THEORY_KRETSSKJEMA_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K32","sort_in_lesson":4,"question_id":"K32","micro_lesson":{"correct_answer":"**Slå opp enlinje/kursfortegnelse først** — bekreft riktig kurs og hierarki; unngå å bytte feil vern eller overse felles RCD-problem","why_correct":"Dokumentasjon i **tavlemappen** skal brukes **før** handling. Enlinje og kursfortegnelse gir **kursidentitet, vern-hierarki og RCD-grupper** — montøren unngår å bytte **feil vern**, overse at **RCD** er egentlig problem, eller jobbe på **nabo-kurs**. «Bytt vern fordi det står ut» uten skjema er **symptombehandling** — typisk feltfeil i L5/L6 top 10. Skjema **supplerer** måling/FSE — **erstatter ikke** spenningsprøver.","concept":"**Skjemaførst-feilsøking** reduserer **feil kurs, feil diagnose og unødvendig komponentbytte**. K05 krever **sporbar og forsvarlig** arbeid — les det som finnes **før** fysisk inngrep. Hastighet uten skjema koster ofte **dobbelt arbeid** og **sikkerhetsrisiko**.","practical":"Vern står ut — kollega sier «bytt den». Montøren leser enlinje: vernet tilhører **K4**, men **RCD 1** står også ut — feilen er **jordfeil på vaskerom**, ikke defekt B16. Bytte B16 alene hadde **ikke løst** problemet. Skjema først sparte feilbytte.","exam_trap":"«Bytt vern uten skjema — raskere» — appellerer til **hast**, ignorerer **dokumentasjon tilgjengelig**. «Skjema erstatter spenningsprøver» — **farlig misforståelse** av FSE.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt vern uten skjema — raskere","reason":"**Raskere** kan gi **feil vern, oversett RCD-problem** og **bryte K05** — dokumentasjon finnes i tavlemappen."},{"option_text":"Skjema **erstatter** spenningsprøver — ikke mål","reason":"Skjema viser **hva du skal slå av** — **ikke** at det er trygt uten **spenningsprøver** etter avspenning (FSE)."},{"option_text":"Kun plantegning er nødvendig","reason":"Plantegning gir **ikke** kurs/vern-hierarki — **utilstrekkelig** for død kurs."}],"rule":"Tavlemappen finnes → **enlinje/kursfortegnelse først** · skjema + måling, ikke skjema **eller** måling alene feil.","exam_strategy":{"look_for":"«Dokumentasjon i tavlemappen» + «bytt vern» distraktor → les skjema først.","keywords":"«slå opp enlinje/kursfortegnelse», «bekreft riktig kurs», «unngå feil vern».","traps":"Bytt uten skjema, skjema erstatter måling, plantegning alene.","elimination":"Steg 1: Dokument finnes? Les det. Steg 2: Strikk «raskere uten skjema». Steg 3: Velg slå opp først."},"theory":{"lesson_slug":"kretsskjemaer-symboler/feilsoking-skjema","lesson_title":"Feilsøking ved hjelp av skjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/feilsoking-skjema/K32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/feilsoking-skjema/K32 (K32)';
  END IF;

  -- kretsskjemaer-symboler/feilsoking-skjema/K33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Skjema først** (finn kurs/vern) → **avspenning og måling** etterpå — skjema og måling **supplerer** hverandre

Hvorfor riktig svar er riktig
**Skjema og måling har ulike roller**: skjema viser **hvilken kurs og vern** som skal avspennes og hva som hører sammen i hierarkiet; **måling og spenningsprøver** (FSE) bekrefter at det er **trygt å arbeide**. Rekkefølgen er **skjemaførst → avspenning → spenningsprøver/måling** — de **supplerer** hverandre. Skjema **gjør ikke** spenningsprøver unødvendige og **erstatter ikke** FSE.

Hva konseptet betyr
**Modulgrense L5 vs. måling-modul:** Kretsskjema-modulen lærer **dokumentbruk og logikk**; måling-modulen eier **prosedyrer**. Kandidaten må forstå **kombinasjonen** — ikke velge «enten skjema eller måling» eller tro skjema alene er nok for sikkerhet.

Praktisk eksempel fra elektrikerfaget
Montøren leser enlinje — finner K6/B16 for garasje. Han slår av B16 og **låser**. Før han rører klemme: **spenningsprøver** — bekrefter spenningsløs. Skjema ga **riktig vern**; måling ga **sikkerhet**. Hoppet han over spenningsprøver, brøt han FSE selv med «riktig» skjema.

⚠️ Typisk eksamensfelle
«Skjema gjør spenningsprøver unødvendige» — **farlig** og **feil**. «Måling uten skjema alltid best når dokument finnes» — ignorerer **tilgjengelig dokumentasjon**.

Hvorfor de andre svarene er feil
• Skjema gjør **spenningsprøver unødvendige** — **Feil og farlig** — FSE krever **verifisering** etter avspenning — skjema **erstatter ikke** spenningsprøver.
• Skjema **erstatter** FSE — FSE er **lov og sikkerhetskrav** — skjema er **teknisk hjelpemiddel** — **kan ikke erstatte** FSE.
• Måling uten skjema er alltid best når dokument finnes — Når **dokument finnes**, skal det **brukes først** — deretter måling — **ikke** hoppe over skjema.

Huskeregel
**Skjema først** → avspenning → **spenningsprøver/måling** · supplerer, erstatter ikke.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Skjema og måling» → supplerer, rekkefølge.
• Ord som avslører riktig svar: «skjema først», «supplerer», «avspenning og måling etterpå».
• Distraktorer som ofte lurer: Spenningsprøver unødvendige, erstatter FSE, måling uten skjema alltid best.
• Slik eliminerer du feil svar: Steg 1: Erstatter? Nei → strikk unødvendig/FSE-erstatning. Steg 2: Velg supplerer-rekkefølge.

Teorikobling
Feilsøking ved hjelp av skjema (kretsskjemaer-symboler/feilsoking-skjema)
THEORY_KRETSSKJEMA_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K33","sort_in_lesson":5,"question_id":"K33","micro_lesson":{"correct_answer":"**Skjema først** (finn kurs/vern) → **avspenning og måling** etterpå — skjema og måling **supplerer** hverandre","why_correct":"**Skjema og måling har ulike roller**: skjema viser **hvilken kurs og vern** som skal avspennes og hva som hører sammen i hierarkiet; **måling og spenningsprøver** (FSE) bekrefter at det er **trygt å arbeide**. Rekkefølgen er **skjemaførst → avspenning → spenningsprøver/måling** — de **supplerer** hverandre. Skjema **gjør ikke** spenningsprøver unødvendige og **erstatter ikke** FSE.","concept":"**Modulgrense L5 vs. måling-modul:** Kretsskjema-modulen lærer **dokumentbruk og logikk**; måling-modulen eier **prosedyrer**. Kandidaten må forstå **kombinasjonen** — ikke velge «enten skjema eller måling» eller tro skjema alene er nok for sikkerhet.","practical":"Montøren leser enlinje — finner K6/B16 for garasje. Han slår av B16 og **låser**. Før han rører klemme: **spenningsprøver** — bekrefter spenningsløs. Skjema ga **riktig vern**; måling ga **sikkerhet**. Hoppet han over spenningsprøver, brøt han FSE selv med «riktig» skjema.","exam_trap":"«Skjema gjør spenningsprøver unødvendige» — **farlig** og **feil**. «Måling uten skjema alltid best når dokument finnes» — ignorerer **tilgjengelig dokumentasjon**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Skjema gjør **spenningsprøver unødvendige**","reason":"**Feil og farlig** — FSE krever **verifisering** etter avspenning — skjema **erstatter ikke** spenningsprøver."},{"option_text":"Skjema **erstatter** FSE","reason":"FSE er **lov og sikkerhetskrav** — skjema er **teknisk hjelpemiddel** — **kan ikke erstatte** FSE."},{"option_text":"Måling uten skjema er alltid best når dokument finnes","reason":"Når **dokument finnes**, skal det **brukes først** — deretter måling — **ikke** hoppe over skjema."}],"rule":"**Skjema først** → avspenning → **spenningsprøver/måling** · supplerer, erstatter ikke.","exam_strategy":{"look_for":"«Skjema og måling» → supplerer, rekkefølge.","keywords":"«skjema først», «supplerer», «avspenning og måling etterpå».","traps":"Spenningsprøver unødvendige, erstatter FSE, måling uten skjema alltid best.","elimination":"Steg 1: Erstatter? Nei → strikk unødvendig/FSE-erstatning. Steg 2: Velg supplerer-rekkefølge."},"theory":{"lesson_slug":"kretsskjemaer-symboler/feilsoking-skjema","lesson_title":"Feilsøking ved hjelp av skjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/feilsoking-skjema/K33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/feilsoking-skjema/K33 (K33)';
  END IF;

  -- kretsskjemaer-symboler/feilsoking-skjema/K34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Feil sannsynligvis på maskin eller stikk** — dokumenter funn; deretter **måling/reparasjon** på aktuell kurs (måling-modul)

Hvorfor riktig svar er riktig
**Skjemabasert eliminasjon** fungerte: kursfortegnelse + enlinje viste **vaskemaskin på vaskerom-kurs** under RCD 1. Frakobling → RCD **holder** = **sterk indikasjon** på jordfeil i **maskin eller tilhørende stikk**, ikke defekt RCD. Neste steg: **dokumentere funn** (K05), deretter **måling/reparasjon** på aktuell kurs — målemetode hører måling-modul, men **diagnose via skjema** testes her.

Hva konseptet betyr
**Eliminasjonsmetode L5:** Koble fra dokumentert last → test vern → konkluder. Montøren skal **ikke** bytte RCD når den **holder etter eliminasjon**, og **ikke** ignorere at skjema+kursfortegnelse **ledet** til riktig test. **Dokumentasjon av funn** er del av faglig arbeid — ikke bare muntlig til eier.

Praktisk eksempel fra elektrikerfaget
RCD 1 ut — montøren leser kursfortegnelse, frakobler vaskemaskin, RCD holder. Han **noterer i serviceprotokoll**: «Jordfeil eliminert ved frakobling vaskemaskin K4.» Eier får **anbefaling reparasjon/måling** av maskin og stikk — RCD byttes ikke unødvendig.

⚠️ Typisk eksamensfelle
«Bytt RCD 1 — defekt» når RCD **holder etter frakobling** — RCD gjorde **jobben**. «Ignorer skjema — tilfeldig» — eliminasjon var **planlagt** via dokumentasjon.

Hvorfor de andre svarene er feil
• Bytt RCD 1 — den er defekt — RCD **holder** etter frakobling av last — **RCD er sannsynligvis OK** — feil på **maskin/stikk**.
• Oppdater bare muntlig til eier — papir unødvendig — K05 krever **dokumentert funn** ved service — **muntlig alene** er **ufullstendig**.
• Ignorer skjema — maskin var tilfeldig — Frakobling var **bevisst** basert på **kursfortegnelse** — **ikke** tilfeldig — skjema **styrte** eliminasjonen.

Huskeregel
RCD holder etter frakobling dokumentert last → feil på **last** · dokumenter · mål/reparer.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Eliminering vellykket → feil på last, dokumenter, reparer.
• Ord som avslører riktig svar: «maskin eller stikk», «dokumenter funn», «måling/reparasjon».
• Distraktorer som ofte lurer: Bytt RCD, muntlig alene, ignorer skjema.
• Slik eliminerer du feil svar: Steg 1: RCD holder? Ikke bytt RCD. Steg 2: Dokumenter. Steg 3: Velg maskin/stikk.

Teorikobling
Feilsøking ved hjelp av skjema (kretsskjemaer-symboler/feilsoking-skjema)
THEORY_KRETSSKJEMA_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/feilsoking-skjema/K34","sort_in_lesson":6,"question_id":"K34","micro_lesson":{"correct_answer":"**Feil sannsynligvis på maskin eller stikk** — dokumenter funn; deretter **måling/reparasjon** på aktuell kurs (måling-modul)","why_correct":"**Skjemabasert eliminasjon** fungerte: kursfortegnelse + enlinje viste **vaskemaskin på vaskerom-kurs** under RCD 1. Frakobling → RCD **holder** = **sterk indikasjon** på jordfeil i **maskin eller tilhørende stikk**, ikke defekt RCD. Neste steg: **dokumentere funn** (K05), deretter **måling/reparasjon** på aktuell kurs — målemetode hører måling-modul, men **diagnose via skjema** testes her.","concept":"**Eliminasjonsmetode L5:** Koble fra dokumentert last → test vern → konkluder. Montøren skal **ikke** bytte RCD når den **holder etter eliminasjon**, og **ikke** ignorere at skjema+kursfortegnelse **ledet** til riktig test. **Dokumentasjon av funn** er del av faglig arbeid — ikke bare muntlig til eier.","practical":"RCD 1 ut — montøren leser kursfortegnelse, frakobler vaskemaskin, RCD holder. Han **noterer i serviceprotokoll**: «Jordfeil eliminert ved frakobling vaskemaskin K4.» Eier får **anbefaling reparasjon/måling** av maskin og stikk — RCD byttes ikke unødvendig.","exam_trap":"«Bytt RCD 1 — defekt» når RCD **holder etter frakobling** — RCD gjorde **jobben**. «Ignorer skjema — tilfeldig» — eliminasjon var **planlagt** via dokumentasjon.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt RCD 1 — den er defekt","reason":"RCD **holder** etter frakobling av last — **RCD er sannsynligvis OK** — feil på **maskin/stikk**."},{"option_text":"Oppdater bare muntlig til eier — papir unødvendig","reason":"K05 krever **dokumentert funn** ved service — **muntlig alene** er **ufullstendig**."},{"option_text":"Ignorer skjema — maskin var tilfeldig","reason":"Frakobling var **bevisst** basert på **kursfortegnelse** — **ikke** tilfeldig — skjema **styrte** eliminasjonen."}],"rule":"RCD holder etter frakobling dokumentert last → feil på **last** · dokumenter · mål/reparer.","exam_strategy":{"look_for":"Eliminering vellykket → feil på last, dokumenter, reparer.","keywords":"«maskin eller stikk», «dokumenter funn», «måling/reparasjon».","traps":"Bytt RCD, muntlig alene, ignorer skjema.","elimination":"Steg 1: RCD holder? Ikke bytt RCD. Steg 2: Dokumenter. Steg 3: Velg maskin/stikk."},"theory":{"lesson_slug":"kretsskjemaer-symboler/feilsoking-skjema","lesson_title":"Feilsøking ved hjelp av skjema","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/feilsoking-skjema/K34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/feilsoking-skjema/K34 (K34)';
  END IF;

  -- kretsskjemaer-symboler/tegning-eksamen/K35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **«Samsvarserklæring viser detaljert kobling klemme for klemme»**

Hvorfor riktig svar er riktig
Oppgaven er **type 6 — finn feil påstand**. Samsvarserklæring er **FEL-erklæring** om at installasjonen oppfyller krav — den er **ikke** teknisk tegning med **klemme-for-klemme-kobling**. Detaljert kobling ligger i **koblingsskjema** og suppleres av enlinje/kursfortegnelse. De tre andre påstandene er **korrekte** beskrivelser av dokumenttyper — derfor er samsvar-påstanden den **feil** som skal velges som riktig svar (fordi oppgaven spør om FEIL påstand).

Hva konseptet betyr
**Dokumenttype-skill L6** tester at kandidaten skiller **erklæring** (samsvar) fra **tegning** (enlinje, kobling, plantegning) og **tabell** (kursfortegnelse). Klassisk eksamensoppgave — les **hva hvert dokument inneholder**, ikke bare at «alt er papir».

Praktisk eksempel fra elektrikerfaget
Eier spør: «Kan jeg se hvordan stikk er koblet?» Montøren viser **koblingsskjema** — ikke samsvarserklæring. Samsvar sier **at** anlegget er forskriftsmessig — **ikke hvordan** hver klemme er koblet. Eksamen tester samme skille.

⚠️ Typisk eksamensfelle
Velge en av de **korrekte** påstandene (enlinje, kursfortegnelse, plantegning) fordi de «høres riktige ut» — oppgaven spør om **FEIL** påstand, ikke **riktig**.

Hvorfor de andre svarene er feil
• Enlinjeskjema viser **elektrisk kursoversikt** — Dette er **korrekt** påstand — **ikke** svaret når oppgaven spør om **FEIL** påstand.
• Kursfortegnelse er **tabell** med vern og kabel — Dette er **korrekt** — kursfortegnelse **er** tabelloppslag — **ikke** den feil påstanden.
• Plantegning viser **fysisk plassering** — Dette er **korrekt** — plantegning = **hvor** i bygget — **ikke** feil påstand i denne oppgaven.

Huskeregel
Samsvar = **erklæring** · kobling klemme-for-klemme = **koblingsskjema** · «finn FEIL» = velg den som **ikke** stemmer.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvilken påstand er FEIL» → eliminer korrekte, velg feil.
• Ord som avslører riktig svar: «samsvarserklæring», «klemme for klemme» — feil kombinasjon.
• Distraktorer som ofte lurer: Korrekte påstander om enlinje/plantegning (ser riktige ut).
• Slik eliminerer du feil svar: Steg 1: FEIL påstand? Ja. Steg 2: Samsvar = erklæring, ikke kobling. Steg 3: Velg samsvar/klemme-påstanden.

Teorikobling
Eksamensoppgaver og typiske feil (kretsskjemaer-symboler/tegning-eksamen)
THEORY_KRETSSKJEMA_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K35","sort_in_lesson":1,"question_id":"K35","micro_lesson":{"correct_answer":"**«Samsvarserklæring viser detaljert kobling klemme for klemme»**","why_correct":"Oppgaven er **type 6 — finn feil påstand**. Samsvarserklæring er **FEL-erklæring** om at installasjonen oppfyller krav — den er **ikke** teknisk tegning med **klemme-for-klemme-kobling**. Detaljert kobling ligger i **koblingsskjema** og suppleres av enlinje/kursfortegnelse. De tre andre påstandene er **korrekte** beskrivelser av dokumenttyper — derfor er samsvar-påstanden den **feil** som skal velges som riktig svar (fordi oppgaven spør om FEIL påstand).","concept":"**Dokumenttype-skill L6** tester at kandidaten skiller **erklæring** (samsvar) fra **tegning** (enlinje, kobling, plantegning) og **tabell** (kursfortegnelse). Klassisk eksamensoppgave — les **hva hvert dokument inneholder**, ikke bare at «alt er papir».","practical":"Eier spør: «Kan jeg se hvordan stikk er koblet?» Montøren viser **koblingsskjema** — ikke samsvarserklæring. Samsvar sier **at** anlegget er forskriftsmessig — **ikke hvordan** hver klemme er koblet. Eksamen tester samme skille.","exam_trap":"Velge en av de **korrekte** påstandene (enlinje, kursfortegnelse, plantegning) fordi de «høres riktige ut» — oppgaven spør om **FEIL** påstand, ikke **riktig**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Enlinjeskjema viser **elektrisk kursoversikt**","reason":"Dette er **korrekt** påstand — **ikke** svaret når oppgaven spør om **FEIL** påstand."},{"option_text":"Kursfortegnelse er **tabell** med vern og kabel","reason":"Dette er **korrekt** — kursfortegnelse **er** tabelloppslag — **ikke** den feil påstanden."},{"option_text":"Plantegning viser **fysisk plassering**","reason":"Dette er **korrekt** — plantegning = **hvor** i bygget — **ikke** feil påstand i denne oppgaven."}],"rule":"Samsvar = **erklæring** · kobling klemme-for-klemme = **koblingsskjema** · «finn FEIL» = velg den som **ikke** stemmer.","exam_strategy":{"look_for":"«Hvilken påstand er FEIL» → eliminer korrekte, velg feil.","keywords":"«samsvarserklæring», «klemme for klemme» — feil kombinasjon.","traps":"Korrekte påstander om enlinje/plantegning (ser riktige ut).","elimination":"Steg 1: FEIL påstand? Ja. Steg 2: Samsvar = erklæring, ikke kobling. Steg 3: Velg samsvar/klemme-påstanden."},"theory":{"lesson_slug":"kretsskjemaer-symboler/tegning-eksamen","lesson_title":"Eksamensoppgaver og typiske feil","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/tegning-eksamen/K35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/tegning-eksamen/K35 (K35)';
  END IF;

  -- kretsskjemaer-symboler/tegning-eksamen/K36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Jordingsmotstand Zs** — når spørsmålet er **dokumenttype/tegning**

Hvorfor riktig svar er riktig
Oppgaven handler om **dokumenttype/tegning** — hvilket **skjema** montøren skal bruke. **Jordingsmotstand Zs** er **beregning/måling** fra **jording-modulen** — ikke et **installasjonstegning-dokument**. L6 sjekkliste steg 4: **eliminer feil modul** først. Enlinje, koblingsskjema og styrestrømsskjema er **alle gyldige tegningstyper** i kretsskjema-pensum — Zs er **ikke** dokumentvalg for «hvilken tegning».

Hva konseptet betyr
**Modulgrense L6** — kandidaten må skille **tegning** (kretsskjema-modul) fra **beregning** (jording, vern, måling). Zs, jordelektrode, TN/TT-dybde hører **annen modul**. Ved dokumentoppgaver: eliminer **beregning/måling**-svar **først**.

Praktisk eksempel fra elektrikerfaget
Eksamen: «Hvilket dokument for kursidentitet?» Kandidaten ser **Zs** som alternativ — eliminerer umiddelbart: «Zs er jording-beregning, ikke tegning.» Hun velger mellom enlinje, kobling og styre etter **spørsmålstype**.

⚠️ Typisk eksamensfelle
Velge **enlinjeskjema** som «distraktor» — det er **ofte riktig svar**, ikke distraktor. Zs **høres faglig** ut og lurer kandidater som ikke sjekker **modul**.

Hvorfor de andre svarene er feil
• Enlinjeskjema — Dette er **gyldig tegning** i kretsskjema-modulen — **ikke** typisk distraktor ved dokumentoppgaver — kan være **riktig svar**.
• Koblingsskjema — Gyldig **tegningstype** for klemmedetalj — **ikke** feil modul-distraktor som Zs.
• Styrestrømsskjema — Gyldig **tegning** for bryterlogikk — **innenfor** kretsskjema-pensum — **ikke** elimineres som Zs.

Huskeregel
Dokumentoppgave → eliminer **Zs/beregning/måling** først · deretter velg riktig **tegningstype**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvilket dokument» → tenk tegning · Zs = feil modul.
• Ord som avslører riktig svar: «Jordingsmotstand Zs», «dokumenttype/tegning», «elimineres først».
• Distraktorer som ofte lurer: Zs høres faglig · enlinje er ofte riktig, ikke distraktor.
• Slik eliminerer du feil svar: Steg 1: Tegning eller beregning? Steg 2: Zs → eliminer. Steg 3: Velg Zs som distraktor.

Teorikobling
Eksamensoppgaver og typiske feil (kretsskjemaer-symboler/tegning-eksamen)
THEORY_KRETSSKJEMA_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K36","sort_in_lesson":2,"question_id":"K36","micro_lesson":{"correct_answer":"**Jordingsmotstand Zs** — når spørsmålet er **dokumenttype/tegning**","why_correct":"Oppgaven handler om **dokumenttype/tegning** — hvilket **skjema** montøren skal bruke. **Jordingsmotstand Zs** er **beregning/måling** fra **jording-modulen** — ikke et **installasjonstegning-dokument**. L6 sjekkliste steg 4: **eliminer feil modul** først. Enlinje, koblingsskjema og styrestrømsskjema er **alle gyldige tegningstyper** i kretsskjema-pensum — Zs er **ikke** dokumentvalg for «hvilken tegning».","concept":"**Modulgrense L6** — kandidaten må skille **tegning** (kretsskjema-modul) fra **beregning** (jording, vern, måling). Zs, jordelektrode, TN/TT-dybde hører **annen modul**. Ved dokumentoppgaver: eliminer **beregning/måling**-svar **først**.","practical":"Eksamen: «Hvilket dokument for kursidentitet?» Kandidaten ser **Zs** som alternativ — eliminerer umiddelbart: «Zs er jording-beregning, ikke tegning.» Hun velger mellom enlinje, kobling og styre etter **spørsmålstype**.","exam_trap":"Velge **enlinjeskjema** som «distraktor» — det er **ofte riktig svar**, ikke distraktor. Zs **høres faglig** ut og lurer kandidater som ikke sjekker **modul**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Enlinjeskjema","reason":"Dette er **gyldig tegning** i kretsskjema-modulen — **ikke** typisk distraktor ved dokumentoppgaver — kan være **riktig svar**."},{"option_text":"Koblingsskjema","reason":"Gyldig **tegningstype** for klemmedetalj — **ikke** feil modul-distraktor som Zs."},{"option_text":"Styrestrømsskjema","reason":"Gyldig **tegning** for bryterlogikk — **innenfor** kretsskjema-pensum — **ikke** elimineres som Zs."}],"rule":"Dokumentoppgave → eliminer **Zs/beregning/måling** først · deretter velg riktig **tegningstype**.","exam_strategy":{"look_for":"«Hvilket dokument» → tenk tegning · Zs = feil modul.","keywords":"«Jordingsmotstand Zs», «dokumenttype/tegning», «elimineres først».","traps":"Zs høres faglig · enlinje er ofte riktig, ikke distraktor.","elimination":"Steg 1: Tegning eller beregning? Steg 2: Zs → eliminer. Steg 3: Velg Zs som distraktor."},"theory":{"lesson_slug":"kretsskjemaer-symboler/tegning-eksamen","lesson_title":"Eksamensoppgaver og typiske feil","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/tegning-eksamen/K36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/tegning-eksamen/K36 (K36)';
  END IF;

  -- kretsskjemaer-symboler/tegning-eksamen/K37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Plantegning viser hvor** — ikke **elektrisk hierarki**; velg **enlinjeskjema**

Hvorfor riktig svar er riktig
**Top 10 feil #1 L6:** «Tegning = kretsskjema» — kandidaten velger **plantegning** fordi det er **en tegning**, men oppgaven spør om **oversikt over vern og kurser** = **elektrisk hierarki**. Dette er **enlinjeskjema** sitt formål. Plantegning viser **hvor** stikk og armaturer sitter i bygget — **ikke** inntak → vern → kurs-struktur. Feilen er **impulssvar under tidspress** uten å lese **spørsmålstype**.

Hva konseptet betyr
**Spørsmålstype først L6-sjekkliste:** Kursoversikt/vern → enlinje · Plassering → plantegning · Klemme → koblingsskjema. «Det er en tegning» er **utilstrekkelig** — må velge **riktig tegningstype**.

Praktisk eksempel fra elektrikerfaget
Ny montør i næringsbygg får plantegning fra arkitekt — ser stikk tegnet inn, men **ingen vern**. Han ber om **enlinjeskjema** fra installatør — der ser han alle kurser og B-vern. Plantegning alene ga **ikke** tavleoversikt.

⚠️ Typisk eksamensfelle
«Plantegning er alltid riktig for alt» — **absolutt påstand**. «Enlinjeskjema viser romplassering» — **omvendt** feil (enlinje = elektrisk, ikke rom).

Hvorfor de andre svarene er feil
• Plantegning er **alltid riktig** for alt — Plantegning er **riktig for plassering** — **ikke** for **vern og kursoversikt** — **for bred** påstand.
• Enlinjeskjema viser romplassering — Enlinje viser **elektrisk hierarki** — **ikke** primært romplassering — **feil** dokumentbeskrivelse.
• Prisoverslag er bedre — Prisoverslag er **økonomi** — **ingen** teknisk kursoversikt — **irrelevant**.

Huskeregel
Vern og kurser → **enlinjeskjema** · «det er en tegning» ≠ riktig tegning.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Vern og kurser» + plantegning distraktor → enlinje.
• Ord som avslører riktig svar: «elektrisk hierarki», «plantegning viser hvor», «velg enlinjeskjema».
• Distraktorer som ofte lurer: Plantegning (tegning ≠ kretsskjema), prisoverslag.
• Slik eliminerer du feil svar: Steg 1: Vern/kurser? Enlinje. Steg 2: Strikk plantegning. Steg 3: Velg plantegning-feilen.

Teorikobling
Eksamensoppgaver og typiske feil (kretsskjemaer-symboler/tegning-eksamen)
THEORY_KRETSSKJEMA_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K37","sort_in_lesson":3,"question_id":"K37","micro_lesson":{"correct_answer":"**Plantegning viser hvor** — ikke **elektrisk hierarki**; velg **enlinjeskjema**","why_correct":"**Top 10 feil #1 L6:** «Tegning = kretsskjema» — kandidaten velger **plantegning** fordi det er **en tegning**, men oppgaven spør om **oversikt over vern og kurser** = **elektrisk hierarki**. Dette er **enlinjeskjema** sitt formål. Plantegning viser **hvor** stikk og armaturer sitter i bygget — **ikke** inntak → vern → kurs-struktur. Feilen er **impulssvar under tidspress** uten å lese **spørsmålstype**.","concept":"**Spørsmålstype først L6-sjekkliste:** Kursoversikt/vern → enlinje · Plassering → plantegning · Klemme → koblingsskjema. «Det er en tegning» er **utilstrekkelig** — må velge **riktig tegningstype**.","practical":"Ny montør i næringsbygg får plantegning fra arkitekt — ser stikk tegnet inn, men **ingen vern**. Han ber om **enlinjeskjema** fra installatør — der ser han alle kurser og B-vern. Plantegning alene ga **ikke** tavleoversikt.","exam_trap":"«Plantegning er alltid riktig for alt» — **absolutt påstand**. «Enlinjeskjema viser romplassering» — **omvendt** feil (enlinje = elektrisk, ikke rom).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Plantegning er **alltid riktig** for alt","reason":"Plantegning er **riktig for plassering** — **ikke** for **vern og kursoversikt** — **for bred** påstand."},{"option_text":"Enlinjeskjema viser romplassering","reason":"Enlinje viser **elektrisk hierarki** — **ikke** primært romplassering — **feil** dokumentbeskrivelse."},{"option_text":"Prisoverslag er bedre","reason":"Prisoverslag er **økonomi** — **ingen** teknisk kursoversikt — **irrelevant**."}],"rule":"Vern og kurser → **enlinjeskjema** · «det er en tegning» ≠ riktig tegning.","exam_strategy":{"look_for":"«Vern og kurser» + plantegning distraktor → enlinje.","keywords":"«elektrisk hierarki», «plantegning viser hvor», «velg enlinjeskjema».","traps":"Plantegning (tegning ≠ kretsskjema), prisoverslag.","elimination":"Steg 1: Vern/kurser? Enlinje. Steg 2: Strikk plantegning. Steg 3: Velg plantegning-feilen."},"theory":{"lesson_slug":"kretsskjemaer-symboler/tegning-eksamen","lesson_title":"Eksamensoppgaver og typiske feil","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/tegning-eksamen/K37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/tegning-eksamen/K37 (K37)';
  END IF;

  -- kretsskjemaer-symboler/tegning-eksamen/K38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **B/C/D-karakteristikk og In/Iz-valg**

Hvorfor riktig svar er riktig
**Vern-selektivitet og dimensjonering** — B/C/D-karakteristikk, In (vern mærkestrøm) og Iz (ledertålig strøm) — eies av **vern-modulen**. Kretsskjema-modulen kan **lese In på tegning** og forstå **symbol for MCB/RCD**, men **dimensjonere og velge karakteristikk** er **utenfor** kretsskjema-pensum. Modulgrense-tabell L6.

Hva konseptet betyr
**Modulinndeling ELE3030** — kandidaten må vite **hva kretsskjema dekker** (tegningstyper, dokumentvalg, symbollesing) vs. **vern** (dimensjonering) vs. **jording** (Zs). K38 er ren **modulgrense-oppgave**.

Praktisk eksempel fra elektrikerfaget
Lærlingen spør: «Skal jeg regne Iz for B16 på enlinje?» — lærer: «Enlinje **viser** B16 — **dimensjonering** gjør du i vern-modulen. Her lærer du **lese** tegningen.» Eksamen tester samme grense.

⚠️ Typisk eksamensfelle
Velge **symbol for RCD** — det **hører til L3** kretsskjema. In/Iz **høres også faglig ut** — riktig svar for **annen modul**.

Hvorfor de andre svarene er feil
• Enlinjeskjema vs. plantegning — Dette er **kjerne** kretsskjema-modulen — **ikke** annen modul.
• Symbol for RCD — **Symbolforståelse L3** — **innenfor** kretsskjema-pensum.
• Kursfortegnelse ved overlevering — **Dokumentasjon L2** — **innenfor** kretsskjema-modulen.

Huskeregel
In/Iz, B/C/D-karakteristikk → **vern-modul** · kretsskjema = **lese tegning**, ikke dimensjonere.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Annen modul» → vern, jording, måling — ikke tegning.
• Ord som avslører riktig svar: «B/C/D-karakteristikk», «In/Iz-valg».
• Distraktorer som ofte lurer: Enlinje vs plantegning (innenfor pensum), RCD-symbol (L3).
• Slik eliminerer du feil svar: Steg 1: Dimensjonering? Vern-modul. Steg 2: Velg In/Iz/karakteristikk.

Teorikobling
Eksamensoppgaver og typiske feil (kretsskjemaer-symboler/tegning-eksamen)
THEORY_KRETSSKJEMA_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K38","sort_in_lesson":4,"question_id":"K38","micro_lesson":{"correct_answer":"**B/C/D-karakteristikk og In/Iz-valg**","why_correct":"**Vern-selektivitet og dimensjonering** — B/C/D-karakteristikk, In (vern mærkestrøm) og Iz (ledertålig strøm) — eies av **vern-modulen**. Kretsskjema-modulen kan **lese In på tegning** og forstå **symbol for MCB/RCD**, men **dimensjonere og velge karakteristikk** er **utenfor** kretsskjema-pensum. Modulgrense-tabell L6.","concept":"**Modulinndeling ELE3030** — kandidaten må vite **hva kretsskjema dekker** (tegningstyper, dokumentvalg, symbollesing) vs. **vern** (dimensjonering) vs. **jording** (Zs). K38 er ren **modulgrense-oppgave**.","practical":"Lærlingen spør: «Skal jeg regne Iz for B16 på enlinje?» — lærer: «Enlinje **viser** B16 — **dimensjonering** gjør du i vern-modulen. Her lærer du **lese** tegningen.» Eksamen tester samme grense.","exam_trap":"Velge **symbol for RCD** — det **hører til L3** kretsskjema. In/Iz **høres også faglig ut** — riktig svar for **annen modul**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Enlinjeskjema vs. plantegning","reason":"Dette er **kjerne** kretsskjema-modulen — **ikke** annen modul."},{"option_text":"Symbol for RCD","reason":"**Symbolforståelse L3** — **innenfor** kretsskjema-pensum."},{"option_text":"Kursfortegnelse ved overlevering","reason":"**Dokumentasjon L2** — **innenfor** kretsskjema-modulen."}],"rule":"In/Iz, B/C/D-karakteristikk → **vern-modul** · kretsskjema = **lese tegning**, ikke dimensjonere.","exam_strategy":{"look_for":"«Annen modul» → vern, jording, måling — ikke tegning.","keywords":"«B/C/D-karakteristikk», «In/Iz-valg».","traps":"Enlinje vs plantegning (innenfor pensum), RCD-symbol (L3).","elimination":"Steg 1: Dimensjonering? Vern-modul. Steg 2: Velg In/Iz/karakteristikk."},"theory":{"lesson_slug":"kretsskjemaer-symboler/tegning-eksamen","lesson_title":"Eksamensoppgaver og typiske feil","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/tegning-eksamen/K38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/tegning-eksamen/K38 (K38)';
  END IF;

  -- kretsskjemaer-symboler/tegning-eksamen/K39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Dokumenter reparasjon og verifikasjon** — serviceprotokoll / oppdater merking ved behov (K05, FEL § 12)

Hvorfor riktig svar er riktig
Feil **funnet og utbedret** + **målt OK** er **ikke ferdig faglig** uten **dokumentasjon**. K05 og FEL § 12 krever **sporbarhet**: serviceprotokoll, notat om funn (løs klemme), verifikasjon og ev. **oppdatert merking/dokumentasjon** ved behov. Enlinje **identifiserte kurs** — reparasjon og måling **verifiserte** — **papir** fullfører **L5/L6-kjeden**. Kjøre videre uten papir er **ufullstendig faglig arbeid**.

Hva konseptet betyr
**Skjema + reparasjon + måling + dokumentasjon** — fire ledd i service. Kretsskjema-modulen stopper ikke ved «det virker» — **dokumentasjonsplikt** testes. Verifikasjonsdetaljer (hvilken måling) hører måling/NEK-moduler — her: **plikten til å dokumentere**.

Praktisk eksempel fra elektrikerfaget
Montøren strammer løs klemme på K4/B20 identifisert via enlinje — måler OK. Han fyller **serviceprotokoll**: dato, kurs, funn, tiltak, måleresultat. Eier har **spor** ved neste service. Uten protokoll: «Hva ble gjort i fjor?» — **ukjent**.

⚠️ Typisk eksamensfelle
«Ingenting — feil er fikset» — **symptom løst ≠ faglig ferdig**. «Bytt hoved-RCD» — **unødvendig** etter løs klemme.

Hvorfor de andre svarene er feil
• Ingenting — feil er fikset — **Feil funnet ≠ ferdig** uten **dokumentert reparasjon og verifikasjon** (K05).
• Bytt alltid hoved-RCD etter reparasjon — **Ingen generell regel** om RCD-bytte etter **løs klemme** — **symptombehandling** uten grunn.
• Tegn ny **plantegning** for huset — Plantegning **endres ikke** ved **løs klemme i tavle** — **irrelevant** dokumentasjon her.

Huskeregel
Reparert + målt OK → **dokumenter** (serviceprotokoll) · ikke kjør videre uten papir.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Kjører videre uten papir» → dokumentasjon mangler.
• Ord som avslører riktig svar: «dokumenter reparasjon», «serviceprotokoll», «K05», «FEL § 12».
• Distraktorer som ofte lurer: Ingenting mangler, bytt RCD, ny plantegning.
• Slik eliminerer du feil svar: Steg 1: Fikset? Ja. Steg 2: Dokumentert? Nei → velg dokumenter.

Teorikobling
Eksamensoppgaver og typiske feil (kretsskjemaer-symboler/tegning-eksamen)
THEORY_KRETSSKJEMA_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K39","sort_in_lesson":5,"question_id":"K39","micro_lesson":{"correct_answer":"**Dokumenter reparasjon og verifikasjon** — serviceprotokoll / oppdater merking ved behov (K05, FEL § 12)","why_correct":"Feil **funnet og utbedret** + **målt OK** er **ikke ferdig faglig** uten **dokumentasjon**. K05 og FEL § 12 krever **sporbarhet**: serviceprotokoll, notat om funn (løs klemme), verifikasjon og ev. **oppdatert merking/dokumentasjon** ved behov. Enlinje **identifiserte kurs** — reparasjon og måling **verifiserte** — **papir** fullfører **L5/L6-kjeden**. Kjøre videre uten papir er **ufullstendig faglig arbeid**.","concept":"**Skjema + reparasjon + måling + dokumentasjon** — fire ledd i service. Kretsskjema-modulen stopper ikke ved «det virker» — **dokumentasjonsplikt** testes. Verifikasjonsdetaljer (hvilken måling) hører måling/NEK-moduler — her: **plikten til å dokumentere**.","practical":"Montøren strammer løs klemme på K4/B20 identifisert via enlinje — måler OK. Han fyller **serviceprotokoll**: dato, kurs, funn, tiltak, måleresultat. Eier har **spor** ved neste service. Uten protokoll: «Hva ble gjort i fjor?» — **ukjent**.","exam_trap":"«Ingenting — feil er fikset» — **symptom løst ≠ faglig ferdig**. «Bytt hoved-RCD» — **unødvendig** etter løs klemme.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ingenting — feil er fikset","reason":"**Feil funnet ≠ ferdig** uten **dokumentert reparasjon og verifikasjon** (K05)."},{"option_text":"Bytt alltid hoved-RCD etter reparasjon","reason":"**Ingen generell regel** om RCD-bytte etter **løs klemme** — **symptombehandling** uten grunn."},{"option_text":"Tegn ny **plantegning** for huset","reason":"Plantegning **endres ikke** ved **løs klemme i tavle** — **irrelevant** dokumentasjon her."}],"rule":"Reparert + målt OK → **dokumenter** (serviceprotokoll) · ikke kjør videre uten papir.","exam_strategy":{"look_for":"«Kjører videre uten papir» → dokumentasjon mangler.","keywords":"«dokumenter reparasjon», «serviceprotokoll», «K05», «FEL § 12».","traps":"Ingenting mangler, bytt RCD, ny plantegning.","elimination":"Steg 1: Fikset? Ja. Steg 2: Dokumentert? Nei → velg dokumenter."},"theory":{"lesson_slug":"kretsskjemaer-symboler/tegning-eksamen","lesson_title":"Eksamensoppgaver og typiske feil","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/tegning-eksamen/K39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/tegning-eksamen/K39 (K39)';
  END IF;

  -- kretsskjemaer-symboler/tegning-eksamen/K40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Styrestrømsskjema** → feilsøk bryter/trappautomat — **ikke** bytt vern blindt

Hvorfor riktig svar er riktig
**Sammensatt L6-scenario** kombinerer **symptom + dokument + handling**. Trappelys mørkt, **vern inne**, **230 V ved tavle** = **kraft OK, styre feil** (L4/L5). Riktig kombinasjon: **styrestrømsskjema** for bryter/trappautomat, **feilsøk styre** — **ikke** bytt vern blindt. Plantegning finner **trapp** fysisk, løser ikke **hvorfor** lys ikke lyser. Zs/jordelektrode = **jording-modul** — irrelevant. «Bytt B16» = symptombehandling når vern og spenning er OK.

Hva konseptet betyr
L6 **top 10** og **sammensatte oppgaver** tester **hele kjeden**: les symptom → velg dokument → riktig handling. K40 binder **L4 styre** med **L5 feilsøking** og **L6 eksamensstrategi** — eliminer feil modul og feil handling.

Praktisk eksempel fra elektrikerfaget
Trappelys ute — B16 inne, 230 V ved tavle. Montøren åpner **styrestrømsskjema**, finner **defekt trappautomat**, bytter den — lys OK. Hadde han byttet B16 eller bare funnet trappen på plantegning, hadde han **kastet tid** og komponenter.

⚠️ Typisk eksamensfelle
«Bytt B16 — alltid løser trapp» — **absolutt påstand** ignorert **230 V ved tavle**. «Plantegning → ferdig» — **lokalisering ≠ reparasjon**. Zs/jordelektrode — **feil modul**.

Hvorfor de andre svarene er feil
• Plantegning → finn trapp → ferdig — Plantegning **lokaliserer trapp** — **løser ikke** trappelys-feil når **spenning finnes** — **ufullstendig** handling.
• Bytt B16 → alltid løser trapp — Vern **inne** og **230 V ved tavle** — **B16 er sannsynligvis OK** — blindt vern-bytte er **feil**.
• Regn Zs → deretter jordelektrode — Zs og jordelektrode hører **jording-modulen** — **irrelevant** for trappelys med **OK spenning ved tavle**.

Huskeregel
Trapp + vern inne + 230 V → **styreskjema + feilsøk styre** · eliminer vern-bytte og jording.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Sammensatt: symptom (kraft OK) + beste dokument+handling.
• Ord som avslører riktig svar: «styrestrømsskjema», «bryter/trappautomat», «ikke bytt vern blindt».
• Distraktorer som ofte lurer: Plantegning ferdig, bytt B16, Zs/jordelektrode.
• Slik eliminerer du feil svar: Steg 1: 230 V + vern inne? Styre. Steg 2: Strikk vern-bytte og Zs. Steg 3: Velg styreskjema + feilsøk.

Teorikobling
Eksamensoppgaver og typiske feil (kretsskjemaer-symboler/tegning-eksamen)
THEORY_KRETSSKJEMA_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"kretsskjemaer-symboler","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"kretsskjemaer-symboler/tegning-eksamen/K40","sort_in_lesson":6,"question_id":"K40","micro_lesson":{"correct_answer":"**Styrestrømsskjema** → feilsøk bryter/trappautomat — **ikke** bytt vern blindt","why_correct":"**Sammensatt L6-scenario** kombinerer **symptom + dokument + handling**. Trappelys mørkt, **vern inne**, **230 V ved tavle** = **kraft OK, styre feil** (L4/L5). Riktig kombinasjon: **styrestrømsskjema** for bryter/trappautomat, **feilsøk styre** — **ikke** bytt vern blindt. Plantegning finner **trapp** fysisk, løser ikke **hvorfor** lys ikke lyser. Zs/jordelektrode = **jording-modul** — irrelevant. «Bytt B16» = symptombehandling når vern og spenning er OK.","concept":"L6 **top 10** og **sammensatte oppgaver** tester **hele kjeden**: les symptom → velg dokument → riktig handling. K40 binder **L4 styre** med **L5 feilsøking** og **L6 eksamensstrategi** — eliminer feil modul og feil handling.","practical":"Trappelys ute — B16 inne, 230 V ved tavle. Montøren åpner **styrestrømsskjema**, finner **defekt trappautomat**, bytter den — lys OK. Hadde han byttet B16 eller bare funnet trappen på plantegning, hadde han **kastet tid** og komponenter.","exam_trap":"«Bytt B16 — alltid løser trapp» — **absolutt påstand** ignorert **230 V ved tavle**. «Plantegning → ferdig» — **lokalisering ≠ reparasjon**. Zs/jordelektrode — **feil modul**.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Plantegning → finn trapp → ferdig","reason":"Plantegning **lokaliserer trapp** — **løser ikke** trappelys-feil når **spenning finnes** — **ufullstendig** handling."},{"option_text":"Bytt B16 → alltid løser trapp","reason":"Vern **inne** og **230 V ved tavle** — **B16 er sannsynligvis OK** — blindt vern-bytte er **feil**."},{"option_text":"Regn Zs → deretter jordelektrode","reason":"Zs og jordelektrode hører **jording-modulen** — **irrelevant** for trappelys med **OK spenning ved tavle**."}],"rule":"Trapp + vern inne + 230 V → **styreskjema + feilsøk styre** · eliminer vern-bytte og jording.","exam_strategy":{"look_for":"Sammensatt: symptom (kraft OK) + beste dokument+handling.","keywords":"«styrestrømsskjema», «bryter/trappautomat», «ikke bytt vern blindt».","traps":"Plantegning ferdig, bytt B16, Zs/jordelektrode.","elimination":"Steg 1: 230 V + vern inne? Styre. Steg 2: Strikk vern-bytte og Zs. Steg 3: Velg styreskjema + feilsøk."},"theory":{"lesson_slug":"kretsskjemaer-symboler/tegning-eksamen","lesson_title":"Eksamensoppgaver og typiske feil","theory_ref":"THEORY_KRETSSKJEMA_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'kretsskjemaer-symboler/tegning-eksamen/K40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key kretsskjemaer-symboler/tegning-eksamen/K40 (K40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'kretsskjemaer-symboler'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v1
FROM public.questions
WHERE metadata->>'explanation_version' = '1.0.0'
  AND metadata->>'module_slug' = 'kretsskjemaer-symboler';
-- Expected: 40