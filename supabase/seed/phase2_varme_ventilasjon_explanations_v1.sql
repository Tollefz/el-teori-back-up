-- Phase 2 Varme og ventilasjon micro-lesson explanations v1 (source V2 · explanation_version 2.0.0)
-- Run AFTER phase2_varme_ventilasjon_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md (approved 20/20 PASS)
-- Regenerate: node scripts/generate_phase2_varme_ventilasjon_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- varme-ventilasjon/varmeprinsipper/VV01
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester forståelse av varmeoverføring og varmetap: hvorfor en panelovn på full effekt likevel kan gi kalde soner ved vindu, og at større watt alene ikke løser komfortproblemet.

Faglig forklaring
Panelovn varmer primært via konveksjon — varm luft stiger og sirkulerer i rommet. Vinduer har høyt varmetap: kald overflate, trekk og strålingskjøling mot glass gir kalde soner selv når lufttemperaturen midt i rommet er akseptabel. Ovnens plassering avgjør hvor varm luft leveres; sentral plassering langt fra vindu gir dårlig varmedekning ved yttervegg. Større effekt uten bedre plassering eller tilleggstiltak øker bare energiforbruket uten å fjerne kalde soner ved vinduet.

Hvorfor riktig svar er riktig
Riktig svar kobler konveksjon i luft med varmetap ved vindu og peker på plassering og tilleggstiltak fremfor bare større ovn. Ovnen gjør jobben den er designet for — varmer luft — men varmetap ved vindu skaper lokale kalde soner uavhengig av merkeeffekt. Montøren skal forklare fysikken og anbefale realistiske tiltak: bedre plassering, supplerende varme ved vindu, eller bygningsmessige grep — ikke bare «skru opp watt».

Praktisk montørperspektiv
Montøren befaring stue med 2000 W panelovn midt på vegg. Han måler ikke Ib først — han observerer plassering, vindusareal og klager. Han forklarer eier at ovnen varmer luft via konveksjon, men vinduet tapper varme raskere enn luften når den når glasset. Han anbefaler flytting nærmere kalde soner eller tilleggsvarme ved vindu, og eventuelt tettere vinduer — ikke automatisk større ovn.

⚠️ Typisk eksamensfelle
Kandidater velger større watt, varmepumpe med COP, eller gulvvarme som eneste løsning når spørsmålet handler om varmeoverføring og plassering. COP og kWh-regning er modulgrense — fokus er konveksjon versus varmetap ved vindu.

Forklaring av alle alternativer
• **Konveksjon varmer luft i rommet**, men **varmetap ved vindu** kan gi kalde soner — **større ovn alene** løser ikke uten **plassering** og eventuelle **tilleggstiltak** — **større ovn alene** løser ikke uten **plassering** og eventuelle **tilleggstiltak** — Treffer konveksjon, varmetap ved vindu og at større ovn alene ikke løser kalde soner uten plassering og tilleggstiltak.
• Bytt til **varmepumpe** — COP 4,2 gir alltid bedre komfort ved vindu — COP 4,2 gir alltid bedre komfort ved vindu — Varmepumpe og COP hører til annet pensum. Spørsmålet handler om panelovn, konveksjon og varmetap — ikke kuldekjøring eller effektivitetsberegning.
• **2000 W = 2000 kWh per dag** — ovnen er for liten til rommet — ovnen er for liten til rommet — 2000 W er effekt, ikke energi per dag. Watt og kilowattimer forveksles ofte — dette er modulgrense mot vekselstrøm-modulen, og sier ingenting om kalde soner ved vindu.
• **Gulvvarme** er eneste riktige varmeform i stue — panelovn er ulovlig — panelovn er ulovlig — Panelovn er ikke ulovlig i stue. Gulvvarme er ett alternativ blant flere — spørsmålet krever forklaring av varmeoverføring, ikke erstatning av hele varmesystemet.

Huskeregel
Konveksjon varmer luft — varmetap ved vindu gir kalde soner. Større watt alene ≠ bedre komfort.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Panelovn på full effekt, kalde vinduer, sentral plassering — fysikk og plassering, ikke større watt.
• Ord som avslører riktig svar: konveksjon, varmetap, vindu, plassering, tilleggstiltak
• Distraktorer som ofte lurer: COP/varmepumpe, W=kWh per dag, «gulvvarme eneste løsning»
• Slik eliminerer du feil svar: Steg 1: Er det varmeoverføring? Ja → konveksjon + varmetap. Steg 2: Strikk COP og kWh-regning. Steg 3: Strikk «ulovlig panelovn». Steg 4: Velg plassering og tilleggstiltak.

Teorikobling
Varmeprinsipper og energi i bygg (varme-ventilasjon/varmeprinsipper)
THEORY_VARME_VENTILASJON_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/varmeprinsipper/VV01","sort_in_lesson":1,"question_id":"VV01","micro_lesson":{"question_focus":"Scenarioet tester forståelse av varmeoverføring og varmetap: hvorfor en panelovn på full effekt likevel kan gi kalde soner ved vindu, og at større watt alene ikke løser komfortproblemet.","correct_answer":"**Konveksjon varmer luft i rommet**, men **varmetap ved vindu** kan gi kalde soner — **større ovn alene** løser ikke uten **plassering** og eventuelle **tilleggstiltak**","concept":"Panelovn varmer primært via konveksjon — varm luft stiger og sirkulerer i rommet. Vinduer har høyt varmetap: kald overflate, trekk og strålingskjøling mot glass gir kalde soner selv når lufttemperaturen midt i rommet er akseptabel. Ovnens plassering avgjør hvor varm luft leveres; sentral plassering langt fra vindu gir dårlig varmedekning ved yttervegg. Større effekt uten bedre plassering eller tilleggstiltak øker bare energiforbruket uten å fjerne kalde soner ved vinduet.","why_correct":"Riktig svar kobler konveksjon i luft med varmetap ved vindu og peker på plassering og tilleggstiltak fremfor bare større ovn. Ovnen gjør jobben den er designet for — varmer luft — men varmetap ved vindu skaper lokale kalde soner uavhengig av merkeeffekt. Montøren skal forklare fysikken og anbefale realistiske tiltak: bedre plassering, supplerende varme ved vindu, eller bygningsmessige grep — ikke bare «skru opp watt».","practical":"Montøren befaring stue med 2000 W panelovn midt på vegg. Han måler ikke Ib først — han observerer plassering, vindusareal og klager. Han forklarer eier at ovnen varmer luft via konveksjon, men vinduet tapper varme raskere enn luften når den når glasset. Han anbefaler flytting nærmere kalde soner eller tilleggsvarme ved vindu, og eventuelt tettere vinduer — ikke automatisk større ovn.","exam_trap":"Kandidater velger større watt, varmepumpe med COP, eller gulvvarme som eneste løsning når spørsmålet handler om varmeoverføring og plassering. COP og kWh-regning er modulgrense — fokus er konveksjon versus varmetap ved vindu.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Konveksjon varmer luft i rommet**, men **varmetap ved vindu** kan gi kalde soner — **større ovn alene** løser ikke uten **plassering** og eventuelle **tilleggstiltak**","is_correct":true,"reason":"**større ovn alene** løser ikke uten **plassering** og eventuelle **tilleggstiltak** — Treffer konveksjon, varmetap ved vindu og at større ovn alene ikke løser kalde soner uten plassering og tilleggstiltak."},{"option_text":"Bytt til **varmepumpe** — COP 4,2 gir alltid bedre komfort ved vindu","is_correct":false,"reason":"COP 4,2 gir alltid bedre komfort ved vindu — Varmepumpe og COP hører til annet pensum. Spørsmålet handler om panelovn, konveksjon og varmetap — ikke kuldekjøring eller effektivitetsberegning."},{"option_text":"**2000 W = 2000 kWh per dag** — ovnen er for liten til rommet","is_correct":false,"reason":"ovnen er for liten til rommet — 2000 W er effekt, ikke energi per dag. Watt og kilowattimer forveksles ofte — dette er modulgrense mot vekselstrøm-modulen, og sier ingenting om kalde soner ved vindu."},{"option_text":"**Gulvvarme** er eneste riktige varmeform i stue — panelovn er ulovlig","is_correct":false,"reason":"panelovn er ulovlig — Panelovn er ikke ulovlig i stue. Gulvvarme er ett alternativ blant flere — spørsmålet krever forklaring av varmeoverføring, ikke erstatning av hele varmesystemet."}],"wrong_options":[{"option_text":"Bytt til **varmepumpe** — COP 4,2 gir alltid bedre komfort ved vindu","is_correct":false,"reason":"COP 4,2 gir alltid bedre komfort ved vindu — Varmepumpe og COP hører til annet pensum. Spørsmålet handler om panelovn, konveksjon og varmetap — ikke kuldekjøring eller effektivitetsberegning."},{"option_text":"**2000 W = 2000 kWh per dag** — ovnen er for liten til rommet","is_correct":false,"reason":"ovnen er for liten til rommet — 2000 W er effekt, ikke energi per dag. Watt og kilowattimer forveksles ofte — dette er modulgrense mot vekselstrøm-modulen, og sier ingenting om kalde soner ved vindu."},{"option_text":"**Gulvvarme** er eneste riktige varmeform i stue — panelovn er ulovlig","is_correct":false,"reason":"panelovn er ulovlig — Panelovn er ikke ulovlig i stue. Gulvvarme er ett alternativ blant flere — spørsmålet krever forklaring av varmeoverføring, ikke erstatning av hele varmesystemet."}],"rule":"Konveksjon varmer luft — varmetap ved vindu gir kalde soner. Større watt alene ≠ bedre komfort.","exam_strategy":{"look_for":"Panelovn på full effekt, kalde vinduer, sentral plassering — fysikk og plassering, ikke større watt.","keywords":"konveksjon, varmetap, vindu, plassering, tilleggstiltak","traps":"COP/varmepumpe, W=kWh per dag, «gulvvarme eneste løsning»","elimination":"Steg 1: Er det varmeoverføring? Ja → konveksjon + varmetap. Steg 2: Strikk COP og kWh-regning. Steg 3: Strikk «ulovlig panelovn». Steg 4: Velg plassering og tilleggstiltak."},"theory":{"lesson_slug":"varme-ventilasjon/varmeprinsipper","lesson_title":"Varmeprinsipper og energi i bygg","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L1","competence_ref":"K06"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/varmeprinsipper/VV01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/varmeprinsipper/VV01 (VV01)';
  END IF;

  -- varme-ventilasjon/varmeprinsipper/VV02
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester energiøkonomi og fornuftig drift: åpen ytterdør gir stort varmetap mens panelovn går på full effekt — hva er riktig råd uten kWh-regning.

Faglig forklaring
Varmetap skjer raskt når ytterdør eller vindu står åpent — varm luft strømmer ut og kald luft strømmer inn. Panelovn på full effekt mot åpent varmetap er direkte energisløsing: ovnen jobber mot uendelig tap uten å oppnå komfort. K06 handler om å unngå unødvendig drift og kombinere fornuftig atferd med styring. Setpunkt og termostat kan redusere effekt når rommet er varmt nok, men grunnregelen er å stenge varmetap før man «skruer opp».

Hvorfor riktig svar er riktig
Riktig svar prioriterer å stenge dør/vindu og vurdere setpunkt og styring — unngå full varme samtidig som stort varmetap. Dette er K06-prinsippet om energiøkonomi uten regning: reduser tap og unødvendig drift før du bytter utstyr eller regner forbruk. Montøren skal gi praktisk råd eieren kan følge umiddelbart.

Praktisk montørperspektiv
Montøren besøker stue vinterkveld: ytterdør står åpen, 2000 W panelovn på maks. Han forklarer at varmen «forsvinner ut» fordi varmetapet er enormt — ovnen kan ikke vinne mot åpen dør. Han ber eier stenge dør, senke unødvendig effekt og sjekke termostatinnstillinger. Han anbefaler ikke varmepumpe eller kWh-kalkulator som første tiltak.

⚠️ Typisk eksamensfelle
Kandidater hopper til varmepumpe, kWh-regning eller gulvvarme når spørsmålet eksplisitt handler om atferd og varmetap. «Varmen forsvinner ut» er hint om infiltrasjon — løsningen er stenge tapet, ikke regne eller bytte system.

Forklaring av alle alternativer
• Bytt til **varmepumpe** — COP 4,2 gir bedre komfort i stue — COP 4,2 gir bedre komfort i stue — Varmepumpe og COP er modulgrense. Spørsmålet handler om åpen dør og panelovn på full effekt — løsningen er redusere varmetap, ikke bytte varmekilde.
• **Steng dør/vindu** og vurder **setpunkt og styring** — unngå **full varme samtidig som stort varmetap** (K06 prinsipp) — unngå **full varme samtidig som stort varmetap** (K06 prinsipp) — Adresserer varmetap direkte og anbefaler setpunkt/styring — K06 uten kWh-regning.
• Regn **kWh** for kvelden — da finner du riktig ovnstørrelse — da finner du riktig ovnstørrelse — kWh-regning for kvelden tilhører vekselstrøm-modulen. Spørsmålet tester komfort og fornuftig drift, ikke enhetsforveksling eller dimensjonering.
• **Gulvvarme** er eneste komfortable løsning i stue — Gulvvarme som eneste komfortløsning ignorerer at grunnproblemet er åpent varmetap. Ingen varmesystem vinner effektivt mot åpen ytterdør.

Huskeregel
Stort varmetap + full ovn = sløsing. Steng tapet først — deretter styring.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Åpen dør/vindu + full ovn + klage om kalde soner — atferd og varmetap, ikke regning.
• Ord som avslører riktig svar: steng dør, varmetap, setpunkt, styring, unngå full varme
• Distraktorer som ofte lurer: COP, kWh-regning, gulvvarme som eneste svar
• Slik eliminerer du feil svar: Steg 1: Er varmetapet åpenbart? Ja → steng først. Steg 2: Strikk regning og COP. Steg 3: Velg fornuftig drift og styring.

Teorikobling
Varmeprinsipper og energi i bygg (varme-ventilasjon/varmeprinsipper)
THEORY_VARME_VENTILASJON_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/varmeprinsipper/VV02","sort_in_lesson":2,"question_id":"VV02","micro_lesson":{"question_focus":"Scenarioet tester energiøkonomi og fornuftig drift: åpen ytterdør gir stort varmetap mens panelovn går på full effekt — hva er riktig råd uten kWh-regning.","correct_answer":"**Steng dør/vindu** og vurder **setpunkt og styring** — unngå **full varme samtidig som stort varmetap** (K06 prinsipp)","concept":"Varmetap skjer raskt når ytterdør eller vindu står åpent — varm luft strømmer ut og kald luft strømmer inn. Panelovn på full effekt mot åpent varmetap er direkte energisløsing: ovnen jobber mot uendelig tap uten å oppnå komfort. K06 handler om å unngå unødvendig drift og kombinere fornuftig atferd med styring. Setpunkt og termostat kan redusere effekt når rommet er varmt nok, men grunnregelen er å stenge varmetap før man «skruer opp».","why_correct":"Riktig svar prioriterer å stenge dør/vindu og vurdere setpunkt og styring — unngå full varme samtidig som stort varmetap. Dette er K06-prinsippet om energiøkonomi uten regning: reduser tap og unødvendig drift før du bytter utstyr eller regner forbruk. Montøren skal gi praktisk råd eieren kan følge umiddelbart.","practical":"Montøren besøker stue vinterkveld: ytterdør står åpen, 2000 W panelovn på maks. Han forklarer at varmen «forsvinner ut» fordi varmetapet er enormt — ovnen kan ikke vinne mot åpen dør. Han ber eier stenge dør, senke unødvendig effekt og sjekke termostatinnstillinger. Han anbefaler ikke varmepumpe eller kWh-kalkulator som første tiltak.","exam_trap":"Kandidater hopper til varmepumpe, kWh-regning eller gulvvarme når spørsmålet eksplisitt handler om atferd og varmetap. «Varmen forsvinner ut» er hint om infiltrasjon — løsningen er stenge tapet, ikke regne eller bytte system.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Bytt til **varmepumpe** — COP 4,2 gir bedre komfort i stue","is_correct":false,"reason":"COP 4,2 gir bedre komfort i stue — Varmepumpe og COP er modulgrense. Spørsmålet handler om åpen dør og panelovn på full effekt — løsningen er redusere varmetap, ikke bytte varmekilde."},{"option_text":"**Steng dør/vindu** og vurder **setpunkt og styring** — unngå **full varme samtidig som stort varmetap** (K06 prinsipp)","is_correct":true,"reason":"unngå **full varme samtidig som stort varmetap** (K06 prinsipp) — Adresserer varmetap direkte og anbefaler setpunkt/styring — K06 uten kWh-regning."},{"option_text":"Regn **kWh** for kvelden — da finner du riktig ovnstørrelse","is_correct":false,"reason":"da finner du riktig ovnstørrelse — kWh-regning for kvelden tilhører vekselstrøm-modulen. Spørsmålet tester komfort og fornuftig drift, ikke enhetsforveksling eller dimensjonering."},{"option_text":"**Gulvvarme** er eneste komfortable løsning i stue","is_correct":false,"reason":"Gulvvarme som eneste komfortløsning ignorerer at grunnproblemet er åpent varmetap. Ingen varmesystem vinner effektivt mot åpen ytterdør."}],"wrong_options":[{"option_text":"Bytt til **varmepumpe** — COP 4,2 gir bedre komfort i stue","is_correct":false,"reason":"COP 4,2 gir bedre komfort i stue — Varmepumpe og COP er modulgrense. Spørsmålet handler om åpen dør og panelovn på full effekt — løsningen er redusere varmetap, ikke bytte varmekilde."},{"option_text":"Regn **kWh** for kvelden — da finner du riktig ovnstørrelse","is_correct":false,"reason":"da finner du riktig ovnstørrelse — kWh-regning for kvelden tilhører vekselstrøm-modulen. Spørsmålet tester komfort og fornuftig drift, ikke enhetsforveksling eller dimensjonering."},{"option_text":"**Gulvvarme** er eneste komfortable løsning i stue","is_correct":false,"reason":"Gulvvarme som eneste komfortløsning ignorerer at grunnproblemet er åpent varmetap. Ingen varmesystem vinner effektivt mot åpen ytterdør."}],"rule":"Stort varmetap + full ovn = sløsing. Steng tapet først — deretter styring.","exam_strategy":{"look_for":"Åpen dør/vindu + full ovn + klage om kalde soner — atferd og varmetap, ikke regning.","keywords":"steng dør, varmetap, setpunkt, styring, unngå full varme","traps":"COP, kWh-regning, gulvvarme som eneste svar","elimination":"Steg 1: Er varmetapet åpenbart? Ja → steng først. Steg 2: Strikk regning og COP. Steg 3: Velg fornuftig drift og styring."},"theory":{"lesson_slug":"varme-ventilasjon/varmeprinsipper","lesson_title":"Varmeprinsipper og energi i bygg","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L1","competence_ref":"K06"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/varmeprinsipper/VV02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/varmeprinsipper/VV02 (VV02)';
  END IF;

  -- varme-ventilasjon/varmeprinsipper/VV03
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Spørsmålet tester om kandidaten kan skille varmeoverføringsmåter: gulvvarme via ledning versus panelovn via konveksjon i samme rom.

Faglig forklaring
Tre varmeoverføringsmåter: ledning gjennom fast materiale, konveksjon via bevegelig luft/væske, og stråling som elektromagnetiske bølger mot flater og personer. Gulvvarme overfører varme fra varmekabel gjennom såle og flis til føttene — primært ledning. Panelovn varmer luft som stiger og sirkulerer — dominerende konveksjon. Infrarød panelovn bruker stråling, men vanlig panelovn er konveksjonsdominert. Forskjellen forklarer hvorfor gulvvarme føles annerledes enn veggovn.

Hvorfor riktig svar er riktig
Riktig svar skiller ledning (gulvvarme gjennom gulv/såle) fra konveksjon (panelovn i luft). Dette er kjernestoff L1 med felt-eksempler montøren møter daglig. Kunden opplever varme annerledes fordi varmen leveres via ulike fysikk — ikke fordi effekten er forskjellig.

Praktisk montørperspektiv
Kunde spør hvorfor gulvvarme føles «mykere» enn panelovn. Montøren forklarer at gulvvarme varmer via ledning gjennom flis og såle — varme kommer fra under føttene. Panelovn varmer luft som stiger, gir rask lufttemperatur men kalde gulv. Han unngår COP eller watt-diskusjon — fokus er varmeoverføring.

⚠️ Typisk eksamensfelle
Kandidater tror gulvvarme varmer med stråling som infrarød ovn, eller at begge bruker kun konveksjon. COP-distraktor tester modulgrense — varmepumpe har ingenting med varmeoverføringsmåte å gjøre.

Forklaring av alle alternativer
• Gulvvarme varmer **primært med stråling** som infrarød panelovn — Gulvvarme er ikke primært stråling — den overfører varme via ledning gjennom gulv og såle. Stråling er typisk for infrarød panelovn, ikke standard gulvvarme.
• Begge bruker **kun konveksjon** — ingen forskjell — ingen forskjell — Begge systemer er ikke identiske. Panelovn dominerer konveksjon; gulvvarme dominerer ledning — det er nettopp forskjellen kunden opplever.
• **Gulvvarme overfører varme primært via ledning** gjennom gulv/såle; **panelovn** dominerer **konveksjon** i luft — Korrekt skille ledning (gulvvarme) og konveksjon (panelovn) med felt-eksempler.
• Varmepumpens **COP** avgjør om gulvet blir varmt — Varmepumpens COP avgør energieffektivitet av varmekilden, ikke hvordan varme overføres til rommet via gulv versus ovn.

Huskeregel
Gulvvarme = ledning · Panelovn = konveksjon · Infrarød = stråling.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Sammenligning gulvvarme vs panelovn — varmeoverføringsmåter, ikke effekt eller COP.
• Ord som avslører riktig svar: ledning, konveksjon, gulv, såle, luft, panelovn
• Distraktorer som ofte lurer: «begge konveksjon», stråling for gulvvarme, COP
• Slik eliminerer du feil svar: Steg 1: Gulvvarme → ledning gjennom materiale. Steg 2: Panelovn → konveksjon i luft. Steg 3: Strikk COP og «ingen forskjell».

Teorikobling
Varmeprinsipper og energi i bygg (varme-ventilasjon/varmeprinsipper)
THEORY_VARME_VENTILASJON_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/varmeprinsipper/VV03","sort_in_lesson":3,"question_id":"VV03","micro_lesson":{"question_focus":"Spørsmålet tester om kandidaten kan skille varmeoverføringsmåter: gulvvarme via ledning versus panelovn via konveksjon i samme rom.","correct_answer":"**Gulvvarme overfører varme primært via ledning** gjennom gulv/såle; **panelovn** dominerer **konveksjon** i luft","concept":"Tre varmeoverføringsmåter: ledning gjennom fast materiale, konveksjon via bevegelig luft/væske, og stråling som elektromagnetiske bølger mot flater og personer. Gulvvarme overfører varme fra varmekabel gjennom såle og flis til føttene — primært ledning. Panelovn varmer luft som stiger og sirkulerer — dominerende konveksjon. Infrarød panelovn bruker stråling, men vanlig panelovn er konveksjonsdominert. Forskjellen forklarer hvorfor gulvvarme føles annerledes enn veggovn.","why_correct":"Riktig svar skiller ledning (gulvvarme gjennom gulv/såle) fra konveksjon (panelovn i luft). Dette er kjernestoff L1 med felt-eksempler montøren møter daglig. Kunden opplever varme annerledes fordi varmen leveres via ulike fysikk — ikke fordi effekten er forskjellig.","practical":"Kunde spør hvorfor gulvvarme føles «mykere» enn panelovn. Montøren forklarer at gulvvarme varmer via ledning gjennom flis og såle — varme kommer fra under føttene. Panelovn varmer luft som stiger, gir rask lufttemperatur men kalde gulv. Han unngår COP eller watt-diskusjon — fokus er varmeoverføring.","exam_trap":"Kandidater tror gulvvarme varmer med stråling som infrarød ovn, eller at begge bruker kun konveksjon. COP-distraktor tester modulgrense — varmepumpe har ingenting med varmeoverføringsmåte å gjøre.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Gulvvarme varmer **primært med stråling** som infrarød panelovn","is_correct":false,"reason":"Gulvvarme er ikke primært stråling — den overfører varme via ledning gjennom gulv og såle. Stråling er typisk for infrarød panelovn, ikke standard gulvvarme."},{"option_text":"Begge bruker **kun konveksjon** — ingen forskjell","is_correct":false,"reason":"ingen forskjell — Begge systemer er ikke identiske. Panelovn dominerer konveksjon; gulvvarme dominerer ledning — det er nettopp forskjellen kunden opplever."},{"option_text":"**Gulvvarme overfører varme primært via ledning** gjennom gulv/såle; **panelovn** dominerer **konveksjon** i luft","is_correct":true,"reason":"Korrekt skille ledning (gulvvarme) og konveksjon (panelovn) med felt-eksempler."},{"option_text":"Varmepumpens **COP** avgjør om gulvet blir varmt","is_correct":false,"reason":"Varmepumpens COP avgør energieffektivitet av varmekilden, ikke hvordan varme overføres til rommet via gulv versus ovn."}],"wrong_options":[{"option_text":"Gulvvarme varmer **primært med stråling** som infrarød panelovn","is_correct":false,"reason":"Gulvvarme er ikke primært stråling — den overfører varme via ledning gjennom gulv og såle. Stråling er typisk for infrarød panelovn, ikke standard gulvvarme."},{"option_text":"Begge bruker **kun konveksjon** — ingen forskjell","is_correct":false,"reason":"ingen forskjell — Begge systemer er ikke identiske. Panelovn dominerer konveksjon; gulvvarme dominerer ledning — det er nettopp forskjellen kunden opplever."},{"option_text":"Varmepumpens **COP** avgjør om gulvet blir varmt","is_correct":false,"reason":"Varmepumpens COP avgør energieffektivitet av varmekilden, ikke hvordan varme overføres til rommet via gulv versus ovn."}],"rule":"Gulvvarme = ledning · Panelovn = konveksjon · Infrarød = stråling.","exam_strategy":{"look_for":"Sammenligning gulvvarme vs panelovn — varmeoverføringsmåter, ikke effekt eller COP.","keywords":"ledning, konveksjon, gulv, såle, luft, panelovn","traps":"«begge konveksjon», stråling for gulvvarme, COP","elimination":"Steg 1: Gulvvarme → ledning gjennom materiale. Steg 2: Panelovn → konveksjon i luft. Steg 3: Strikk COP og «ingen forskjell»."},"theory":{"lesson_slug":"varme-ventilasjon/varmeprinsipper","lesson_title":"Varmeprinsipper og energi i bygg","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L1","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/varmeprinsipper/VV03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/varmeprinsipper/VV03 (VV03)';
  END IF;

  -- varme-ventilasjon/elektrisk-oppvarming/VV04
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester brannsikkerhet ved panelovn: for liten avstand til brennbart materiale (gardin) — montørens prioritet er fysisk sikkerhet, ikke dimensjonering.

Faglig forklaring
Panelovn produserer høy overflatetemperatur og varm luft som stiger. Produsentkrav og NEK 400 stiller krav til fri avstand til brennbart materiale — typisk minimum 30 cm til gardin, møbler og lignende. Gardin 15 cm fra ovnstoppen som nesten berører ovnen er alvorlig brannrisiko uansett hvor lenge det «har gått slik». K05 krever at montøren prioriterer sikkerhet og informerer eier om risiko og korrekt plassering.

Hvorfor riktig svar er riktig
Riktig svar krever økt avstand til brennbart / flytting av ovn eller gardin — brannsikkerhet og produsentkrav. Dette er montørens faglige plikt ved befaring: stoppe farlig drift og anbefale utbedring umiddelbart. Watt, Ib og KNX er irrelevante når fysisk brannfare er identifisert.

Praktisk montørperspektiv
Montøren ser gardin nesten berørende 2000 W panelovn. Han dokumenterer funn, informerer eier om brannfare og anbefaler flytte gardin eller ovn til produsentens minsteavstand. Han utfører ikke annet arbeid før sikkerhetsrisiko er adressert — uansett at eier sier det har gått i årevis.

⚠️ Typisk eksamensfelle
Kandidater velger Ib-beregning, lavere watt eller KNX når scenarioet eksplisitt beskriver brannfare ved avstand. Lavere watt fjerner ikke brannrisiko ved kontakt med brennbart materiale.

Forklaring av alle alternativer
• Regn **Ib** — kanskje B10 er nok — kanskje B10 er nok — Ib-beregning og B10 er dimensjonering fra installasjon/vern-modulen — irrelevant når gardin nesten berører ovnen. Brannsikkerhet kommer først.
• Bytt til **500 W** — da er avstanden ufarlig — da er avstanden ufarlig — Lavere watt gjør ikke 15 cm avstand til gardin trygg. Brannrisiko ved brennbart materiale avhenger av temperatur og avstand — ikke bare merkeeffekt.
• Anbefal **KNX-styring** for sikker drift — KNX-styring løser ikke fysisk brannfare. Smart styring erstatter ikke krav til fri avstand til gardin og møbler.
• **Øk avstand til brennbart** / flytt ovn eller gardin — **K05 brannsikkerhet** og produsentkrav — **K05 brannsikkerhet** og produsentkrav — Prioriterer brannsikkerhet og produsentkrav for avstand til brennbart — K05.

Huskeregel
Panelovn + brennbart = avstand etter produsent. Brannsikkerhet før dimensjonering.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Gardin nær ovn, liten avstand, «gått i årevis» — brannsikkerhet og avstand.
• Ord som avslører riktig svar: avstand, brennbart, gardin, flytt, produsentkrav, brann
• Distraktorer som ofte lurer: Ib-regning, lavere watt, KNX
• Slik eliminerer du feil svar: Steg 1: Er det brannfare? Ja → avstand/flytting. Steg 2: Strikk Ib og KNX. Steg 3: Strikk «lavere watt løser det».

Teorikobling
Elektrisk oppvarming — panelovn, varmekabel og gulvvarme (varme-ventilasjon/elektrisk-oppvarming)
THEORY_VARME_VENTILASJON_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV04","sort_in_lesson":1,"question_id":"VV04","micro_lesson":{"question_focus":"Scenarioet tester brannsikkerhet ved panelovn: for liten avstand til brennbart materiale (gardin) — montørens prioritet er fysisk sikkerhet, ikke dimensjonering.","correct_answer":"**Øk avstand til brennbart** / flytt ovn eller gardin — **K05 brannsikkerhet** og produsentkrav","concept":"Panelovn produserer høy overflatetemperatur og varm luft som stiger. Produsentkrav og NEK 400 stiller krav til fri avstand til brennbart materiale — typisk minimum 30 cm til gardin, møbler og lignende. Gardin 15 cm fra ovnstoppen som nesten berører ovnen er alvorlig brannrisiko uansett hvor lenge det «har gått slik». K05 krever at montøren prioriterer sikkerhet og informerer eier om risiko og korrekt plassering.","why_correct":"Riktig svar krever økt avstand til brennbart / flytting av ovn eller gardin — brannsikkerhet og produsentkrav. Dette er montørens faglige plikt ved befaring: stoppe farlig drift og anbefale utbedring umiddelbart. Watt, Ib og KNX er irrelevante når fysisk brannfare er identifisert.","practical":"Montøren ser gardin nesten berørende 2000 W panelovn. Han dokumenterer funn, informerer eier om brannfare og anbefaler flytte gardin eller ovn til produsentens minsteavstand. Han utfører ikke annet arbeid før sikkerhetsrisiko er adressert — uansett at eier sier det har gått i årevis.","exam_trap":"Kandidater velger Ib-beregning, lavere watt eller KNX når scenarioet eksplisitt beskriver brannfare ved avstand. Lavere watt fjerner ikke brannrisiko ved kontakt med brennbart materiale.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Regn **Ib** — kanskje B10 er nok","is_correct":false,"reason":"kanskje B10 er nok — Ib-beregning og B10 er dimensjonering fra installasjon/vern-modulen — irrelevant når gardin nesten berører ovnen. Brannsikkerhet kommer først."},{"option_text":"Bytt til **500 W** — da er avstanden ufarlig","is_correct":false,"reason":"da er avstanden ufarlig — Lavere watt gjør ikke 15 cm avstand til gardin trygg. Brannrisiko ved brennbart materiale avhenger av temperatur og avstand — ikke bare merkeeffekt."},{"option_text":"Anbefal **KNX-styring** for sikker drift","is_correct":false,"reason":"KNX-styring løser ikke fysisk brannfare. Smart styring erstatter ikke krav til fri avstand til gardin og møbler."},{"option_text":"**Øk avstand til brennbart** / flytt ovn eller gardin — **K05 brannsikkerhet** og produsentkrav","is_correct":true,"reason":"**K05 brannsikkerhet** og produsentkrav — Prioriterer brannsikkerhet og produsentkrav for avstand til brennbart — K05."}],"wrong_options":[{"option_text":"Regn **Ib** — kanskje B10 er nok","is_correct":false,"reason":"kanskje B10 er nok — Ib-beregning og B10 er dimensjonering fra installasjon/vern-modulen — irrelevant når gardin nesten berører ovnen. Brannsikkerhet kommer først."},{"option_text":"Bytt til **500 W** — da er avstanden ufarlig","is_correct":false,"reason":"da er avstanden ufarlig — Lavere watt gjør ikke 15 cm avstand til gardin trygg. Brannrisiko ved brennbart materiale avhenger av temperatur og avstand — ikke bare merkeeffekt."},{"option_text":"Anbefal **KNX-styring** for sikker drift","is_correct":false,"reason":"KNX-styring løser ikke fysisk brannfare. Smart styring erstatter ikke krav til fri avstand til gardin og møbler."}],"rule":"Panelovn + brennbart = avstand etter produsent. Brannsikkerhet før dimensjonering.","exam_strategy":{"look_for":"Gardin nær ovn, liten avstand, «gått i årevis» — brannsikkerhet og avstand.","keywords":"avstand, brennbart, gardin, flytt, produsentkrav, brann","traps":"Ib-regning, lavere watt, KNX","elimination":"Steg 1: Er det brannfare? Ja → avstand/flytting. Steg 2: Strikk Ib og KNX. Steg 3: Strikk «lavere watt løser det»."},"theory":{"lesson_slug":"varme-ventilasjon/elektrisk-oppvarming","lesson_title":"Elektrisk oppvarming — panelovn, varmekabel og gulvvarme","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L2","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/elektrisk-oppvarming/VV04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/elektrisk-oppvarming/VV04 (VV04)';
  END IF;

  -- varme-ventilasjon/elektrisk-oppvarming/VV05
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester regler for varmekabel: klipping og uautorisert skjøting er forbudt uten produsentgodkjenning og NEK 400-7-712.

Faglig forklaring
Varmekabel er fabrikklaget med bestemt lengde og motstand. Klipping endrer elektriske egenskaper og kan skape hotspots, brannfare og garantitap. Skjøting krever produsentgodkjent metode og ofte spesialboks — vanlig koblingsboks uten godkjenning er ikke tillatt. NEK 400-7-712 regulerer varmekabel i gulv og frostbeskyttelse. Montøren må følge produsent og norm — ikke «tilpasse» kabelen på stedet.

Hvorfor riktig svar er riktig
Riktig svar sier klipping/skjøting kun etter produsent og NEK 400-7-712 — lærlingens handling er feil. Dette er klassisk K05-feil på prøve: kreativ tilpasning av varmekabel uten faglig grunnlag. Riktig løsning er bestille riktig lengde eller bruke godkjent skjøtesystem.

Praktisk montørperspektiv
Lærling klipper varmekabel og skjøter i vanlig boks. Montøren stopper arbeidet, forklarer at kabelen ikke kan klippes vilkårlig, og bestiller riktig lengde eller produsentgodkjent skjøt. Han dokumenterer avvik og sikrer at feil kabel ikke legges i gulv.

⚠️ Typisk eksamensfelle
Kandidater godtar IP44-boks eller Ib-regning etter kortere kabel — dette endrer ikke at uautorisert klipping er forbudt. «Termostat unødvendig» er også feil — gulvvarme krever regulering.

Forklaring av alle alternativer
• **Feil** — **skjøting/klipping** av varmekabel **kun etter produsent og NEK 400-7-712** — **skjøting/klipping** av varmekabel **kun etter produsent og NEK 400-7-712** — Klipping og uautorisert skjøting er forbudt — kun etter produsent og NEK 400-7-712.
• OK hvis koblingsboksen er IP44 — IP44 beskytter mot fukt i boks — det gjør ikke uautorisert skjøting tillatt. Godkjenning handler om produsentmetode og norm, ikke bare kapslingsklasse.
• OK hvis du **regner Ib på nytt** etter kortere kabel — Ib-regning etter kortere kabel er modulgrense og løser ikke at klipping i seg selv er forbudt uten godkjenning.
• Gulvvarme trenger **ikke termostat** når kabelen er kort — Gulvvarme krever termostat med gulvføler — kortere kabel endrer ikke dette kravet. Regulering er nødvendig uansett lengde.

Huskeregel
Varmekabel klippes ikke vilkårlig — følg produsent og NEK 400-7-712.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Klipping, skjøting, vanlig koblingsboks — varmekabelregler, ikke dimensjonering.
• Ord som avslører riktig svar: klipping, skjøting, produsent, NEK 400-7-712, feil
• Distraktorer som ofte lurer: IP44 OK, Ib på nytt, termostat unødvendig
• Slik eliminerer du feil svar: Steg 1: Klipping uten godkjenning? Feil. Steg 2: Strikk IP44 og Ib. Steg 3: Velg produsent/norm-krav.

Teorikobling
Elektrisk oppvarming — panelovn, varmekabel og gulvvarme (varme-ventilasjon/elektrisk-oppvarming)
THEORY_VARME_VENTILASJON_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV05","sort_in_lesson":2,"question_id":"VV05","micro_lesson":{"question_focus":"Scenarioet tester regler for varmekabel: klipping og uautorisert skjøting er forbudt uten produsentgodkjenning og NEK 400-7-712.","correct_answer":"**Feil** — **skjøting/klipping** av varmekabel **kun etter produsent og NEK 400-7-712**","concept":"Varmekabel er fabrikklaget med bestemt lengde og motstand. Klipping endrer elektriske egenskaper og kan skape hotspots, brannfare og garantitap. Skjøting krever produsentgodkjent metode og ofte spesialboks — vanlig koblingsboks uten godkjenning er ikke tillatt. NEK 400-7-712 regulerer varmekabel i gulv og frostbeskyttelse. Montøren må følge produsent og norm — ikke «tilpasse» kabelen på stedet.","why_correct":"Riktig svar sier klipping/skjøting kun etter produsent og NEK 400-7-712 — lærlingens handling er feil. Dette er klassisk K05-feil på prøve: kreativ tilpasning av varmekabel uten faglig grunnlag. Riktig løsning er bestille riktig lengde eller bruke godkjent skjøtesystem.","practical":"Lærling klipper varmekabel og skjøter i vanlig boks. Montøren stopper arbeidet, forklarer at kabelen ikke kan klippes vilkårlig, og bestiller riktig lengde eller produsentgodkjent skjøt. Han dokumenterer avvik og sikrer at feil kabel ikke legges i gulv.","exam_trap":"Kandidater godtar IP44-boks eller Ib-regning etter kortere kabel — dette endrer ikke at uautorisert klipping er forbudt. «Termostat unødvendig» er også feil — gulvvarme krever regulering.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Feil** — **skjøting/klipping** av varmekabel **kun etter produsent og NEK 400-7-712**","is_correct":true,"reason":"**skjøting/klipping** av varmekabel **kun etter produsent og NEK 400-7-712** — Klipping og uautorisert skjøting er forbudt — kun etter produsent og NEK 400-7-712."},{"option_text":"OK hvis koblingsboksen er IP44","is_correct":false,"reason":"IP44 beskytter mot fukt i boks — det gjør ikke uautorisert skjøting tillatt. Godkjenning handler om produsentmetode og norm, ikke bare kapslingsklasse."},{"option_text":"OK hvis du **regner Ib på nytt** etter kortere kabel","is_correct":false,"reason":"Ib-regning etter kortere kabel er modulgrense og løser ikke at klipping i seg selv er forbudt uten godkjenning."},{"option_text":"Gulvvarme trenger **ikke termostat** når kabelen er kort","is_correct":false,"reason":"Gulvvarme krever termostat med gulvføler — kortere kabel endrer ikke dette kravet. Regulering er nødvendig uansett lengde."}],"wrong_options":[{"option_text":"OK hvis koblingsboksen er IP44","is_correct":false,"reason":"IP44 beskytter mot fukt i boks — det gjør ikke uautorisert skjøting tillatt. Godkjenning handler om produsentmetode og norm, ikke bare kapslingsklasse."},{"option_text":"OK hvis du **regner Ib på nytt** etter kortere kabel","is_correct":false,"reason":"Ib-regning etter kortere kabel er modulgrense og løser ikke at klipping i seg selv er forbudt uten godkjenning."},{"option_text":"Gulvvarme trenger **ikke termostat** når kabelen er kort","is_correct":false,"reason":"Gulvvarme krever termostat med gulvføler — kortere kabel endrer ikke dette kravet. Regulering er nødvendig uansett lengde."}],"rule":"Varmekabel klippes ikke vilkårlig — følg produsent og NEK 400-7-712.","exam_strategy":{"look_for":"Klipping, skjøting, vanlig koblingsboks — varmekabelregler, ikke dimensjonering.","keywords":"klipping, skjøting, produsent, NEK 400-7-712, feil","traps":"IP44 OK, Ib på nytt, termostat unødvendig","elimination":"Steg 1: Klipping uten godkjenning? Feil. Steg 2: Strikk IP44 og Ib. Steg 3: Velg produsent/norm-krav."},"theory":{"lesson_slug":"varme-ventilasjon/elektrisk-oppvarming","lesson_title":"Elektrisk oppvarming — panelovn, varmekabel og gulvvarme","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L2","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/elektrisk-oppvarming/VV05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/elektrisk-oppvarming/VV05 (VV05)';
  END IF;

  -- varme-ventilasjon/elektrisk-oppvarming/VV06
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet skiller frostbeskyttelse (varmekabel på rør) fra romoppvarming — frostkabel krever egen frosttermostat, ikke romtermostat fra stue.

Faglig forklaring
Varmekabel på vannrør i uoppvarmet kjeller er frostbeskyttelse — den skal holde rørtemperaturen over frysepunktet, ikke varme rommet. Frosttermostat (rørtemp) aktiverer kabelen ved lav rørtemperatur uavhengig av stuetemperatur. Romtermostat i stue styrer romoppvarming og har ingen sammenheng med rørtemp i kjeller. Gulvvarme med gulvføler er et tredje system — feil kobling gir enten unødvendig drift eller frostskade.

Hvorfor riktig svar er riktig
Riktig svar krever egen frosttermostat (rørtemp) — frostbeskyttelse er ikke romoppvarming. K05 handler om å velge og koble riktig styring til riktig formål. Kobling til stuens romtermostat gir frostskade om vinteren når stua er varm men kjelleren er kald.

Praktisk montørperspektiv
Montøren planlegger frostkabel på vannrør i kjeller. Eier vil spare kostnad med stuens termostat. Montøren installerer egen frosttermostat på røret, kobler kabelen riktig og dokumenterer at systemet er frostbeskyttelse — ikke del av romoppvarming.

⚠️ Typisk eksamensfelle
Kandidater tror én termostat styrer alt, eller kobler frostkabel til gulvføler i gang. Avtrekkskanal-dimensjonering er VVS-distraktor — irrelevant for frostkabel.

Forklaring av alle alternativer
• Romtermostat i stue styrer **alle** varmekabler i huset — Romtermostat i stue styrer stuens oppvarming — den registrerer ikke rørtemp i kjeller og kan la frostkabel være av når rør fryser.
• **Egen frosttermostat** (rørtemp) — **frostbeskyttelse** er **ikke** romoppvarming — **frostbeskyttelse** er **ikke** romoppvarming — Frostbeskyttelse krever egen frosttermostat (rørtemp) — ikke romtermostat fra stue.
• Dette er **gulvvarme** — koble til gulvføler i gangen — koble til gulvføler i gangen — Gulvvarme med gulvføler er romoppvarming — helt annet system enn frostkabel på rør. Feil kobling gir feil funksjon.
• Dimensjoner **avtrekkskanal** for kjelleren først — Avtrekkskanaldimensjonering er VVS og modulgrense — ikke relevant for valg av termostat til frostkabel.

Huskeregel
Frostkabel på rør = frosttermostat. Romtermostat styrer rom — ikke rør.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Varmekabel på rør, kjeller, stuens termostat — frostbeskyttelse vs romoppvarming.
• Ord som avslører riktig svar: frosttermostat, rørtemp, frostbeskyttelse, ikke romoppvarming
• Distraktorer som ofte lurer: én termostat for alt, gulvføler, kanaldimensjonering
• Slik eliminerer du feil svar: Steg 1: Hva er formålet? Frostbeskyttelse → frosttermostat. Steg 2: Strikk romtermostat og gulvvarme. Steg 3: Strikk VVS.

Teorikobling
Elektrisk oppvarming — panelovn, varmekabel og gulvvarme (varme-ventilasjon/elektrisk-oppvarming)
THEORY_VARME_VENTILASJON_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV06","sort_in_lesson":3,"question_id":"VV06","micro_lesson":{"question_focus":"Scenarioet skiller frostbeskyttelse (varmekabel på rør) fra romoppvarming — frostkabel krever egen frosttermostat, ikke romtermostat fra stue.","correct_answer":"**Egen frosttermostat** (rørtemp) — **frostbeskyttelse** er **ikke** romoppvarming","concept":"Varmekabel på vannrør i uoppvarmet kjeller er frostbeskyttelse — den skal holde rørtemperaturen over frysepunktet, ikke varme rommet. Frosttermostat (rørtemp) aktiverer kabelen ved lav rørtemperatur uavhengig av stuetemperatur. Romtermostat i stue styrer romoppvarming og har ingen sammenheng med rørtemp i kjeller. Gulvvarme med gulvføler er et tredje system — feil kobling gir enten unødvendig drift eller frostskade.","why_correct":"Riktig svar krever egen frosttermostat (rørtemp) — frostbeskyttelse er ikke romoppvarming. K05 handler om å velge og koble riktig styring til riktig formål. Kobling til stuens romtermostat gir frostskade om vinteren når stua er varm men kjelleren er kald.","practical":"Montøren planlegger frostkabel på vannrør i kjeller. Eier vil spare kostnad med stuens termostat. Montøren installerer egen frosttermostat på røret, kobler kabelen riktig og dokumenterer at systemet er frostbeskyttelse — ikke del av romoppvarming.","exam_trap":"Kandidater tror én termostat styrer alt, eller kobler frostkabel til gulvføler i gang. Avtrekkskanal-dimensjonering er VVS-distraktor — irrelevant for frostkabel.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Romtermostat i stue styrer **alle** varmekabler i huset","is_correct":false,"reason":"Romtermostat i stue styrer stuens oppvarming — den registrerer ikke rørtemp i kjeller og kan la frostkabel være av når rør fryser."},{"option_text":"**Egen frosttermostat** (rørtemp) — **frostbeskyttelse** er **ikke** romoppvarming","is_correct":true,"reason":"**frostbeskyttelse** er **ikke** romoppvarming — Frostbeskyttelse krever egen frosttermostat (rørtemp) — ikke romtermostat fra stue."},{"option_text":"Dette er **gulvvarme** — koble til gulvføler i gangen","is_correct":false,"reason":"koble til gulvføler i gangen — Gulvvarme med gulvføler er romoppvarming — helt annet system enn frostkabel på rør. Feil kobling gir feil funksjon."},{"option_text":"Dimensjoner **avtrekkskanal** for kjelleren først","is_correct":false,"reason":"Avtrekkskanaldimensjonering er VVS og modulgrense — ikke relevant for valg av termostat til frostkabel."}],"wrong_options":[{"option_text":"Romtermostat i stue styrer **alle** varmekabler i huset","is_correct":false,"reason":"Romtermostat i stue styrer stuens oppvarming — den registrerer ikke rørtemp i kjeller og kan la frostkabel være av når rør fryser."},{"option_text":"Dette er **gulvvarme** — koble til gulvføler i gangen","is_correct":false,"reason":"koble til gulvføler i gangen — Gulvvarme med gulvføler er romoppvarming — helt annet system enn frostkabel på rør. Feil kobling gir feil funksjon."},{"option_text":"Dimensjoner **avtrekkskanal** for kjelleren først","is_correct":false,"reason":"Avtrekkskanaldimensjonering er VVS og modulgrense — ikke relevant for valg av termostat til frostkabel."}],"rule":"Frostkabel på rør = frosttermostat. Romtermostat styrer rom — ikke rør.","exam_strategy":{"look_for":"Varmekabel på rør, kjeller, stuens termostat — frostbeskyttelse vs romoppvarming.","keywords":"frosttermostat, rørtemp, frostbeskyttelse, ikke romoppvarming","traps":"én termostat for alt, gulvføler, kanaldimensjonering","elimination":"Steg 1: Hva er formålet? Frostbeskyttelse → frosttermostat. Steg 2: Strikk romtermostat og gulvvarme. Steg 3: Strikk VVS."},"theory":{"lesson_slug":"varme-ventilasjon/elektrisk-oppvarming","lesson_title":"Elektrisk oppvarming — panelovn, varmekabel og gulvvarme","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L2","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/elektrisk-oppvarming/VV06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/elektrisk-oppvarming/VV06 (VV06)';
  END IF;

  -- varme-ventilasjon/elektrisk-oppvarming/VV07
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester typisk korrekt gulvvarmesystem i bad: varmekabel, termostat med gulvføler og egnet såle/isolasjon.

Faglig forklaring
Gulvvarme under flis i bad består av varmekabel (eller mat), termostat med gulvføler for å begrense gulvtemperatur, egnet sålemasse og isolasjon under for å lede varme oppover. Termostat er ikke valgfritt — den regulerer både komfort og sikkerhet mot overoppheting. Dimensjonering av kurs og Ib tilhører installasjon-modulen — varme-ventilasjon eier systemforståelsen. Panelovn under servant og DALI-gateway er feil løsninger for våtromsgulv.

Hvorfor riktig svar er riktig
Riktig svar beskriver varmekabel + termostat med gulvføler + egnet såle/isolasjon — standard korrekt system montøren planlegger. K05 krever forståelse av hele kjeden, ikke bare kabel i gulv. Gulvføler begrenser gulvtemp og gir trygg drift i våtrom.

Praktisk montørperspektiv
Montøren planlegger nytt bad med gulvvarme. Han spesifiserer varmekabel etter produsent, termostat med gulvføler, isolasjon under gulv og såle egnet for flis. Han peker dimensjonering av kurs til installasjon-modulen og dokumenterer systemtype og effekt.

⚠️ Typisk eksamensfelle
Kandidater velger varmekabel alene uten termostat, panelovn under servant, eller DALI-gateway. «Enklere» løsninger som panelovn i våtrom er feil for gulvvarme-scenario.

Forklaring av alle alternativer
• Varmekabel alene — termostat er valgfritt — termostat er valgfritt** — Varmekabel alene uten termostat gir uregulert drift — risiko for overoppheting og høyt forbruk. Termostat med gulvføler er standard, ikke valgfritt.
• **Panelovn** under servant — enklere enn gulv — enklere enn gulv — Panelovn under servant er ikke gulvvarme under flis — spørsmålet handler om planlegging av gulvvarmesystem i bad.
• **Varmekabel + termostat med gulvføler + egnet såle/isolasjon** (dimensjonering av kurs → annen modul) — Typisk korrekt system: varmekabel, termostat med gulvføler, egnet såle/isolasjon.
• **DALI-gateway** styrer gulvtemp standard i våtrom — DALI-gateway styrer belysning — ikke gulvtemperatur. KNX/DALI er modulgrense for denne modulen.

Huskeregel
Gulvvarme bad = kabel + termostat/gulvføler + såle/isolasjon.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Nytt bad, gulvvarme under flis — komplett system, ikke enkeltdeler.
• Ord som avslører riktig svar: varmekabel, termostat, gulvføler, såle, isolasjon
• Distraktorer som ofte lurer: kabel alene, panelovn, DALI
• Slik eliminerer du feil svar: Steg 1: Gulvvarme → kabel + regulering. Steg 2: Strikk panelovn og DALI. Steg 3: Velg komplett system.

Teorikobling
Elektrisk oppvarming — panelovn, varmekabel og gulvvarme (varme-ventilasjon/elektrisk-oppvarming)
THEORY_VARME_VENTILASJON_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV07","sort_in_lesson":4,"question_id":"VV07","micro_lesson":{"question_focus":"Scenarioet tester typisk korrekt gulvvarmesystem i bad: varmekabel, termostat med gulvføler og egnet såle/isolasjon.","correct_answer":"**Varmekabel + termostat med gulvføler + egnet såle/isolasjon** (dimensjonering av kurs → annen modul)","concept":"Gulvvarme under flis i bad består av varmekabel (eller mat), termostat med gulvføler for å begrense gulvtemperatur, egnet sålemasse og isolasjon under for å lede varme oppover. Termostat er ikke valgfritt — den regulerer både komfort og sikkerhet mot overoppheting. Dimensjonering av kurs og Ib tilhører installasjon-modulen — varme-ventilasjon eier systemforståelsen. Panelovn under servant og DALI-gateway er feil løsninger for våtromsgulv.","why_correct":"Riktig svar beskriver varmekabel + termostat med gulvføler + egnet såle/isolasjon — standard korrekt system montøren planlegger. K05 krever forståelse av hele kjeden, ikke bare kabel i gulv. Gulvføler begrenser gulvtemp og gir trygg drift i våtrom.","practical":"Montøren planlegger nytt bad med gulvvarme. Han spesifiserer varmekabel etter produsent, termostat med gulvføler, isolasjon under gulv og såle egnet for flis. Han peker dimensjonering av kurs til installasjon-modulen og dokumenterer systemtype og effekt.","exam_trap":"Kandidater velger varmekabel alene uten termostat, panelovn under servant, eller DALI-gateway. «Enklere» løsninger som panelovn i våtrom er feil for gulvvarme-scenario.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Varmekabel alene — termostat er valgfritt","is_correct":false,"reason":"termostat er valgfritt** — Varmekabel alene uten termostat gir uregulert drift — risiko for overoppheting og høyt forbruk. Termostat med gulvføler er standard, ikke valgfritt."},{"option_text":"**Panelovn** under servant — enklere enn gulv","is_correct":false,"reason":"enklere enn gulv — Panelovn under servant er ikke gulvvarme under flis — spørsmålet handler om planlegging av gulvvarmesystem i bad."},{"option_text":"**Varmekabel + termostat med gulvføler + egnet såle/isolasjon** (dimensjonering av kurs → annen modul)","is_correct":true,"reason":"Typisk korrekt system: varmekabel, termostat med gulvføler, egnet såle/isolasjon."},{"option_text":"**DALI-gateway** styrer gulvtemp standard i våtrom","is_correct":false,"reason":"DALI-gateway styrer belysning — ikke gulvtemperatur. KNX/DALI er modulgrense for denne modulen."}],"wrong_options":[{"option_text":"Varmekabel alene — termostat er valgfritt","is_correct":false,"reason":"termostat er valgfritt** — Varmekabel alene uten termostat gir uregulert drift — risiko for overoppheting og høyt forbruk. Termostat med gulvføler er standard, ikke valgfritt."},{"option_text":"**Panelovn** under servant — enklere enn gulv","is_correct":false,"reason":"enklere enn gulv — Panelovn under servant er ikke gulvvarme under flis — spørsmålet handler om planlegging av gulvvarmesystem i bad."},{"option_text":"**DALI-gateway** styrer gulvtemp standard i våtrom","is_correct":false,"reason":"DALI-gateway styrer belysning — ikke gulvtemperatur. KNX/DALI er modulgrense for denne modulen."}],"rule":"Gulvvarme bad = kabel + termostat/gulvføler + såle/isolasjon.","exam_strategy":{"look_for":"Nytt bad, gulvvarme under flis — komplett system, ikke enkeltdeler.","keywords":"varmekabel, termostat, gulvføler, såle, isolasjon","traps":"kabel alene, panelovn, DALI","elimination":"Steg 1: Gulvvarme → kabel + regulering. Steg 2: Strikk panelovn og DALI. Steg 3: Velg komplett system."},"theory":{"lesson_slug":"varme-ventilasjon/elektrisk-oppvarming","lesson_title":"Elektrisk oppvarming — panelovn, varmekabel og gulvvarme","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L2","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/elektrisk-oppvarming/VV07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/elektrisk-oppvarming/VV07 (VV07)';
  END IF;

  -- varme-ventilasjon/elektrisk-oppvarming/VV08
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester modulgrense: ved dokumentasjon av varmeanlegg er prioritet systemtype, termostat/føler og effekt — ikke Ib-beregning som hovedoppgave.

Faglig forklaring
Varme-ventilasjon-modulen eier forståelse av varmesystemer, styring og dokumentasjon på oversiktsnivå. Dimensjonering (Ib, sum watt → kurs) tilhører installasjon og vekselstrøm. K08 krever at montøren dokumenterer hva som er installert: systemtype (panelovn, gulvvarme), effekt, termostat/føler-type. Lærlingen som starter med «tåler 10 A kurs?» hopper over modulens pensum og inn i annen modul.

Hvorfor riktig svar er riktig
Riktig svar prioriterer identifisere systemtype, termostat/føler og dokumentere effekt og type — dimensjonering pekes til installasjon/vekselstrøm. Dette er modulgrense-eksempel: quiz i varme-ventilasjon tester systemforståelse og K08-dokumentasjon, ikke Ib-regning.

Praktisk montørperspektiv
Lærling dokumenterer hytte med panelovn og gulvvarme. Formann retter: først noter systemtype, effekt (2000 W + 500 W), termostat med gulvføler på bad, enkel termostat på stue. Deretter pekes Ib-beregning til riktig modul — ikke som første steg i varme-ventilasjon-dokumentasjon.

⚠️ Typisk eksamensfelle
Kandidater velger full Ib-beregning, COP eller kanaldimensjonering når spørsmålet eksplisitt spør om pensum-prioritet for varme-ventilasjon. Alle tre er modulgrense-distraktorer.

Forklaring av alle alternativer
• Full **Ib-beregning** — det er hovedoppgaven — det er hovedoppgaven — Full Ib-beregning er hovedoppgave i installasjon/vekselstrøm — ikke varme-ventilasjon-pensum ved dokumentasjon av systemtype.
• **COP** på varmepumpe før du ser anlegget — COP på varmepumpe er utenfor modulen og irrelevant når anlegget er panelovn og gulvvarme.
• **Dimensjon avtrekkskanal 125 mm** for hytta — Avtrekkskanaldimensjonering er VVS — ikke elektrikerens hovedoppgave i varme-ventilasjon ved dokumentasjon av varme.
• **Identifiser systemtype**, **termostat/føler** og **dokumenter effekt og type** — **dimensjonering** pekes til `installasjon` / `vekselstrom-effekt` — **dimensjonering** pekes til `installasjon` / `vekselstrom-effekt` — Modulgrense: dokumenter systemtype, termostat/føler og effekt — dimensjonering til annen modul.

Huskeregel
Varme-ventilasjon = system og dokumentasjon. Ib/COP/kanal = annen modul.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: «Prioritet for pensum», dokumentasjon, panelovn + gulvvarme — modulgrense.
• Ord som avslører riktig svar: systemtype, termostat, føler, dokumenter, effekt, dimensjonering pekes bort
• Distraktorer som ofte lurer: Ib-beregning, COP, kanaldimensjonering
• Slik eliminerer du feil svar: Steg 1: Hvilken modul? Varme-ventilasjon → system/dokumentasjon. Steg 2: Strikk Ib, COP, kanal. Steg 3: Velg identifiser og dokumenter.

Teorikobling
Elektrisk oppvarming — panelovn, varmekabel og gulvvarme (varme-ventilasjon/elektrisk-oppvarming)
THEORY_VARME_VENTILASJON_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"varme-ventilasjon/elektrisk-oppvarming/VV08","sort_in_lesson":5,"question_id":"VV08","micro_lesson":{"question_focus":"Scenarioet tester modulgrense: ved dokumentasjon av varmeanlegg er prioritet systemtype, termostat/føler og effekt — ikke Ib-beregning som hovedoppgave.","correct_answer":"**Identifiser systemtype**, **termostat/føler** og **dokumenter effekt og type** — **dimensjonering** pekes til `installasjon` / `vekselstrom-effekt`","concept":"Varme-ventilasjon-modulen eier forståelse av varmesystemer, styring og dokumentasjon på oversiktsnivå. Dimensjonering (Ib, sum watt → kurs) tilhører installasjon og vekselstrøm. K08 krever at montøren dokumenterer hva som er installert: systemtype (panelovn, gulvvarme), effekt, termostat/føler-type. Lærlingen som starter med «tåler 10 A kurs?» hopper over modulens pensum og inn i annen modul.","why_correct":"Riktig svar prioriterer identifisere systemtype, termostat/føler og dokumentere effekt og type — dimensjonering pekes til installasjon/vekselstrøm. Dette er modulgrense-eksempel: quiz i varme-ventilasjon tester systemforståelse og K08-dokumentasjon, ikke Ib-regning.","practical":"Lærling dokumenterer hytte med panelovn og gulvvarme. Formann retter: først noter systemtype, effekt (2000 W + 500 W), termostat med gulvføler på bad, enkel termostat på stue. Deretter pekes Ib-beregning til riktig modul — ikke som første steg i varme-ventilasjon-dokumentasjon.","exam_trap":"Kandidater velger full Ib-beregning, COP eller kanaldimensjonering når spørsmålet eksplisitt spør om pensum-prioritet for varme-ventilasjon. Alle tre er modulgrense-distraktorer.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Full **Ib-beregning** — det er hovedoppgaven","is_correct":false,"reason":"det er hovedoppgaven — Full Ib-beregning er hovedoppgave i installasjon/vekselstrøm — ikke varme-ventilasjon-pensum ved dokumentasjon av systemtype."},{"option_text":"**COP** på varmepumpe før du ser anlegget","is_correct":false,"reason":"COP på varmepumpe er utenfor modulen og irrelevant når anlegget er panelovn og gulvvarme."},{"option_text":"**Dimensjon avtrekkskanal 125 mm** for hytta","is_correct":false,"reason":"Avtrekkskanaldimensjonering er VVS — ikke elektrikerens hovedoppgave i varme-ventilasjon ved dokumentasjon av varme."},{"option_text":"**Identifiser systemtype**, **termostat/føler** og **dokumenter effekt og type** — **dimensjonering** pekes til `installasjon` / `vekselstrom-effekt`","is_correct":true,"reason":"**dimensjonering** pekes til `installasjon` / `vekselstrom-effekt` — Modulgrense: dokumenter systemtype, termostat/føler og effekt — dimensjonering til annen modul."}],"wrong_options":[{"option_text":"Full **Ib-beregning** — det er hovedoppgaven","is_correct":false,"reason":"det er hovedoppgaven — Full Ib-beregning er hovedoppgave i installasjon/vekselstrøm — ikke varme-ventilasjon-pensum ved dokumentasjon av systemtype."},{"option_text":"**COP** på varmepumpe før du ser anlegget","is_correct":false,"reason":"COP på varmepumpe er utenfor modulen og irrelevant når anlegget er panelovn og gulvvarme."},{"option_text":"**Dimensjon avtrekkskanal 125 mm** for hytta","is_correct":false,"reason":"Avtrekkskanaldimensjonering er VVS — ikke elektrikerens hovedoppgave i varme-ventilasjon ved dokumentasjon av varme."}],"rule":"Varme-ventilasjon = system og dokumentasjon. Ib/COP/kanal = annen modul.","exam_strategy":{"look_for":"«Prioritet for pensum», dokumentasjon, panelovn + gulvvarme — modulgrense.","keywords":"systemtype, termostat, føler, dokumenter, effekt, dimensjonering pekes bort","traps":"Ib-beregning, COP, kanaldimensjonering","elimination":"Steg 1: Hvilken modul? Varme-ventilasjon → system/dokumentasjon. Steg 2: Strikk Ib, COP, kanal. Steg 3: Velg identifiser og dokumenter."},"theory":{"lesson_slug":"varme-ventilasjon/elektrisk-oppvarming","lesson_title":"Elektrisk oppvarming — panelovn, varmekabel og gulvvarme","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L2","competence_ref":"K08"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/elektrisk-oppvarming/VV08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/elektrisk-oppvarming/VV08 (VV08)';
  END IF;

  -- varme-ventilasjon/ventilasjon-grunnlag/VV09
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester elektrikerens relevante tiltak ved fukt/mugg på bad uten mekanisk avtrekk: mekanisk avtrekk og tilluftvei.

Faglig forklaring
Bad produserer mye fukt ved dusj og vask. Uten mekanisk avtrekk står fukt igjen — kondens på speil og mugg i hjørner. Elektrikerens tiltak er installere/koble mekanisk avtrekksvifte riktig, sikre tilluft via ventil eller spalte. Fukt må transporteres ut — varme alene løser ikke fuktproblemet. Luftmengdeberegning i m³/h er VVS; varmepumpe-COP er modulgrense.

Hvorfor riktig svar er riktig
Riktig svar anbefaler mekanisk avtrekk koblet riktig og tilluft via ventil/spalte — fukt ut. K05 krever at montøren kjenner sammenhengen ventilasjon–inneklima og kan foreslå riktig elektro-tiltak. Avtrekk alene uten tilluftvei gir dårlig funksjon — begge deler trengs.

Praktisk montørperspektiv
Montøren befaring bad med kondens og mugg, lite vindu, ingen vifte. Han anbefaler mekanisk avtrekksvifte med fuktstyring eller tidsprogram, sikrer tilluft via dørspalte eller ventil, og kobler vifte etter norm. Han regner ikke m³/h — det er VVS.

⚠️ Typisk eksamensfelle
Kandidater velger m³/h-beregning, varmepumpe uten avtrekk, eller «tilluft unødvendig». Fukt krever avtrekk og luftvei — COP fjerner ikke fukt uten mekanisk ventilasjon.

Forklaring av alle alternativer
• **Mekanisk avtrekk** (vifte) koblet riktig — **fukt ut**; **tilluft** via ventil/spalte — **fukt ut**; **tilluft** via ventil/spalte — Mekanisk avtrekk + tilluftvei er montørens relevante tiltak mot fukt og dårlig inneklima.
• Regn **luftmengde 120 m³/h** med tabell — det er elektrikerens jobb — det er elektrikerens jobb — Luftmengdeberegning i m³/h er VVS-prosjektering — ikke elektrikerens standardoppgave på pensum-nivå i denne modulen.
• **Varmepumpe** med høy **COP** fjerner fukt uten avtrekk — Varmepumpe med høy COP varmer luft men fjerner ikke fukt uten avtrekk. Fuktproblemet krever mekanisk ventilasjon.
• **Tilluft er unødvendig** når avtrekk er kraftig nok — Tilluft er nødvendig for at avtrekk skal fungere — uten tilluftvei blir avtrekk ineffektivt og kan skape undertrykk.

Huskeregel
Fukt på bad → mekanisk avtrekk + tilluftvei. Varme alene fjerner ikke fukt.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Kondens, mugg, bad uten vifte — avtrekk og inneklima, elektriker-tiltak.
• Ord som avslører riktig svar: mekanisk avtrekk, tilluft, fukt ut, vifte
• Distraktorer som ofte lurer: m³/h-regning, varmepumpe, tilluft unødvendig
• Slik eliminerer du feil svar: Steg 1: Fuktproblem → avtrekk. Steg 2: Strikk regning og COP. Steg 3: Velg vifte + tilluft.

Teorikobling
Ventilasjon — tilluft, avtrekk og inneklima (varme-ventilasjon/ventilasjon-grunnlag)
THEORY_VARME_VENTILASJON_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/ventilasjon-grunnlag/VV09","sort_in_lesson":1,"question_id":"VV09","micro_lesson":{"question_focus":"Scenarioet tester elektrikerens relevante tiltak ved fukt/mugg på bad uten mekanisk avtrekk: mekanisk avtrekk og tilluftvei.","correct_answer":"**Mekanisk avtrekk** (vifte) koblet riktig — **fukt ut**; **tilluft** via ventil/spalte","concept":"Bad produserer mye fukt ved dusj og vask. Uten mekanisk avtrekk står fukt igjen — kondens på speil og mugg i hjørner. Elektrikerens tiltak er installere/koble mekanisk avtrekksvifte riktig, sikre tilluft via ventil eller spalte. Fukt må transporteres ut — varme alene løser ikke fuktproblemet. Luftmengdeberegning i m³/h er VVS; varmepumpe-COP er modulgrense.","why_correct":"Riktig svar anbefaler mekanisk avtrekk koblet riktig og tilluft via ventil/spalte — fukt ut. K05 krever at montøren kjenner sammenhengen ventilasjon–inneklima og kan foreslå riktig elektro-tiltak. Avtrekk alene uten tilluftvei gir dårlig funksjon — begge deler trengs.","practical":"Montøren befaring bad med kondens og mugg, lite vindu, ingen vifte. Han anbefaler mekanisk avtrekksvifte med fuktstyring eller tidsprogram, sikrer tilluft via dørspalte eller ventil, og kobler vifte etter norm. Han regner ikke m³/h — det er VVS.","exam_trap":"Kandidater velger m³/h-beregning, varmepumpe uten avtrekk, eller «tilluft unødvendig». Fukt krever avtrekk og luftvei — COP fjerner ikke fukt uten mekanisk ventilasjon.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Mekanisk avtrekk** (vifte) koblet riktig — **fukt ut**; **tilluft** via ventil/spalte","is_correct":true,"reason":"**fukt ut**; **tilluft** via ventil/spalte — Mekanisk avtrekk + tilluftvei er montørens relevante tiltak mot fukt og dårlig inneklima."},{"option_text":"Regn **luftmengde 120 m³/h** med tabell — det er elektrikerens jobb","is_correct":false,"reason":"det er elektrikerens jobb — Luftmengdeberegning i m³/h er VVS-prosjektering — ikke elektrikerens standardoppgave på pensum-nivå i denne modulen."},{"option_text":"**Varmepumpe** med høy **COP** fjerner fukt uten avtrekk","is_correct":false,"reason":"Varmepumpe med høy COP varmer luft men fjerner ikke fukt uten avtrekk. Fuktproblemet krever mekanisk ventilasjon."},{"option_text":"**Tilluft er unødvendig** når avtrekk er kraftig nok","is_correct":false,"reason":"Tilluft er nødvendig for at avtrekk skal fungere — uten tilluftvei blir avtrekk ineffektivt og kan skape undertrykk."}],"wrong_options":[{"option_text":"Regn **luftmengde 120 m³/h** med tabell — det er elektrikerens jobb","is_correct":false,"reason":"det er elektrikerens jobb — Luftmengdeberegning i m³/h er VVS-prosjektering — ikke elektrikerens standardoppgave på pensum-nivå i denne modulen."},{"option_text":"**Varmepumpe** med høy **COP** fjerner fukt uten avtrekk","is_correct":false,"reason":"Varmepumpe med høy COP varmer luft men fjerner ikke fukt uten avtrekk. Fuktproblemet krever mekanisk ventilasjon."},{"option_text":"**Tilluft er unødvendig** når avtrekk er kraftig nok","is_correct":false,"reason":"Tilluft er nødvendig for at avtrekk skal fungere — uten tilluftvei blir avtrekk ineffektivt og kan skape undertrykk."}],"rule":"Fukt på bad → mekanisk avtrekk + tilluftvei. Varme alene fjerner ikke fukt.","exam_strategy":{"look_for":"Kondens, mugg, bad uten vifte — avtrekk og inneklima, elektriker-tiltak.","keywords":"mekanisk avtrekk, tilluft, fukt ut, vifte","traps":"m³/h-regning, varmepumpe, tilluft unødvendig","elimination":"Steg 1: Fuktproblem → avtrekk. Steg 2: Strikk regning og COP. Steg 3: Velg vifte + tilluft."},"theory":{"lesson_slug":"varme-ventilasjon/ventilasjon-grunnlag","lesson_title":"Ventilasjon — tilluft, avtrekk og inneklima","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L3","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/ventilasjon-grunnlag/VV09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/ventilasjon-grunnlag/VV09 (VV09)';
  END IF;

  -- varme-ventilasjon/ventilasjon-grunnlag/VV10
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester definisjon av balansert ventilasjon og rollefordeling: tilluft og avtrekk koordinert, elektriker kobler aggregat.

Faglig forklaring
Balansert ventilasjon betyr at tilluft og avtrekk er planlagt og koordinert — ikke tilfeldig via sprekker. Boligaggregat med varmegjenvinning leverer filtrert tilluft og tar ut avtrekksluft kontrollert. Elektriker kobler aggregat, motorer og styring; VVS dimensjonerer kanaler og luftmengder. Kun avtrekksvifte på bad uten tilluftsplan er ikke balansert. KNX og m³/h-dimensjonering er modulgrense.

Hvorfor riktig svar er riktig
Riktig svar beskriver tilluft og avtrekk koordinert med elektriker som kobler aggregat — luftmengde er VVS. K06 forståelse av balansert system uten å regne kanaler. Dette er pensum-nivå definisjon montøren møter i ny bolig.

Praktisk montørperspektiv
Ny bolig med boligaggregat. Montøren kobler aggregat, sikring, styring og koordinerer med VVS om ferdigstillelse. Han dimensjonerer ikke kanalnett — han forstår at balansert betyr tilluft + avtrekk planlagt sammen.

⚠️ Typisk eksamensfelle
Kandidater tror kun avtrekk på bad er nok, eller at elektriker dimensjonerer m³/h. KNX-bus som standard er modulgrense-distraktor.

Forklaring av alle alternativer
• **Kun avtrekksvifte** på bad — resten ordner seg via sprekker — resten ordner seg via sprekker — Kun avtrekksvifte på bad uten planlagt tilluft er ikke balansert ventilasjon — resten «ordner seg ikke» via sprekker på pensum-nivå.
• **Tilluft og avtrekk koordinert** — elektriker kobler aggregat; **luftmengde** er VVS — elektriker kobler aggregat; **luftmengde** er VVS — Balansert = tilluft og avtrekk koordinert; elektriker kobler, VVS dimensjonerer luftmengde.
• **KNX-bus** styrer all ventilasjon — standard i bolig — standard i bolig — KNX-bus styrer ikke standard boligventilasjon — modulgrense. Enkel termostat og viftebryter er normalt pensum.
• Elektriker **dimensjonerer kanalnett** i **m³/h** etter TEK17-tabell — Elektriker dimensjonerer ikke kanalnett i m³/h — det er VVS. Modulgrense testes eksplisitt.

Huskeregel
Balansert = tilluft + avtrekk planlagt. Elektriker kobler — VVS dimensjonerer luft.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Boligaggregat, varmegjenvinning, balansert — definisjon og rollefordeling.
• Ord som avslører riktig svar: tilluft, avtrekk, koordinert, aggregat, VVS luftmengde
• Distraktorer som ofte lurer: kun avtrekk, KNX, m³/h dimensjonering
• Slik eliminerer du feil svar: Steg 1: Balansert → begge retninger. Steg 2: Strikk KNX og m³/h. Steg 3: Velg koordinert + rollefordeling.

Teorikobling
Ventilasjon — tilluft, avtrekk og inneklima (varme-ventilasjon/ventilasjon-grunnlag)
THEORY_VARME_VENTILASJON_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/ventilasjon-grunnlag/VV10","sort_in_lesson":2,"question_id":"VV10","micro_lesson":{"question_focus":"Scenarioet tester definisjon av balansert ventilasjon og rollefordeling: tilluft og avtrekk koordinert, elektriker kobler aggregat.","correct_answer":"**Tilluft og avtrekk koordinert** — elektriker kobler aggregat; **luftmengde** er VVS","concept":"Balansert ventilasjon betyr at tilluft og avtrekk er planlagt og koordinert — ikke tilfeldig via sprekker. Boligaggregat med varmegjenvinning leverer filtrert tilluft og tar ut avtrekksluft kontrollert. Elektriker kobler aggregat, motorer og styring; VVS dimensjonerer kanaler og luftmengder. Kun avtrekksvifte på bad uten tilluftsplan er ikke balansert. KNX og m³/h-dimensjonering er modulgrense.","why_correct":"Riktig svar beskriver tilluft og avtrekk koordinert med elektriker som kobler aggregat — luftmengde er VVS. K06 forståelse av balansert system uten å regne kanaler. Dette er pensum-nivå definisjon montøren møter i ny bolig.","practical":"Ny bolig med boligaggregat. Montøren kobler aggregat, sikring, styring og koordinerer med VVS om ferdigstillelse. Han dimensjonerer ikke kanalnett — han forstår at balansert betyr tilluft + avtrekk planlagt sammen.","exam_trap":"Kandidater tror kun avtrekk på bad er nok, eller at elektriker dimensjonerer m³/h. KNX-bus som standard er modulgrense-distraktor.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Kun avtrekksvifte** på bad — resten ordner seg via sprekker","is_correct":false,"reason":"resten ordner seg via sprekker — Kun avtrekksvifte på bad uten planlagt tilluft er ikke balansert ventilasjon — resten «ordner seg ikke» via sprekker på pensum-nivå."},{"option_text":"**Tilluft og avtrekk koordinert** — elektriker kobler aggregat; **luftmengde** er VVS","is_correct":true,"reason":"elektriker kobler aggregat; **luftmengde** er VVS — Balansert = tilluft og avtrekk koordinert; elektriker kobler, VVS dimensjonerer luftmengde."},{"option_text":"**KNX-bus** styrer all ventilasjon — standard i bolig","is_correct":false,"reason":"standard i bolig — KNX-bus styrer ikke standard boligventilasjon — modulgrense. Enkel termostat og viftebryter er normalt pensum."},{"option_text":"Elektriker **dimensjonerer kanalnett** i **m³/h** etter TEK17-tabell","is_correct":false,"reason":"Elektriker dimensjonerer ikke kanalnett i m³/h — det er VVS. Modulgrense testes eksplisitt."}],"wrong_options":[{"option_text":"**Kun avtrekksvifte** på bad — resten ordner seg via sprekker","is_correct":false,"reason":"resten ordner seg via sprekker — Kun avtrekksvifte på bad uten planlagt tilluft er ikke balansert ventilasjon — resten «ordner seg ikke» via sprekker på pensum-nivå."},{"option_text":"**KNX-bus** styrer all ventilasjon — standard i bolig","is_correct":false,"reason":"standard i bolig — KNX-bus styrer ikke standard boligventilasjon — modulgrense. Enkel termostat og viftebryter er normalt pensum."},{"option_text":"Elektriker **dimensjonerer kanalnett** i **m³/h** etter TEK17-tabell","is_correct":false,"reason":"Elektriker dimensjonerer ikke kanalnett i m³/h — det er VVS. Modulgrense testes eksplisitt."}],"rule":"Balansert = tilluft + avtrekk planlagt. Elektriker kobler — VVS dimensjonerer luft.","exam_strategy":{"look_for":"Boligaggregat, varmegjenvinning, balansert — definisjon og rollefordeling.","keywords":"tilluft, avtrekk, koordinert, aggregat, VVS luftmengde","traps":"kun avtrekk, KNX, m³/h dimensjonering","elimination":"Steg 1: Balansert → begge retninger. Steg 2: Strikk KNX og m³/h. Steg 3: Velg koordinert + rollefordeling."},"theory":{"lesson_slug":"varme-ventilasjon/ventilasjon-grunnlag","lesson_title":"Ventilasjon — tilluft, avtrekk og inneklima","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L3","competence_ref":"K06"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/ventilasjon-grunnlag/VV10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/ventilasjon-grunnlag/VV10 (VV10)';
  END IF;

  -- varme-ventilasjon/ventilasjon-grunnlag/VV11
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Spørsmålet skiller varmegjenvinner fra varmepumpe — to ulike systemer med ulike prinsipper, uten COP-beregning.

Faglig forklaring
Varmegjenvinner overfører varme fra avtrekksluft til tilluft via varmeveksler — gjenbruker energi som ellers ville gått ut. Varmepumpe bruker kuldekjøringssyklus for å hente varme fra uteluft, grunn eller avtrekk — annet prinsipp og annet system. Varmegjenvinner reduserer varmetap via avtrekk, men slår ikke av behov for oppvarming helt. COP og SCOP tilhører varmepumpe-pensum utenfor denne modulen.

Hvorfor riktig svar er riktig
Riktig svar forklarer at varmegjenvinner overfører varme fra avtrekksluft til tilluft, mens varmepumpe er annet system — modulgrense på ELE3030. K06 forståelse uten beregning. Eierens forveksling er vanlig i felt og på eksamen.

Praktisk montørperspektiv
Eier spør om varmegjenvinner er det samme som varmepumpe på tak. Montøren forklarer enkelt: gjenvinner tar varme fra luft som går ut og gir den til luft som kommer inn — som et varmeveksler-system i ventilasjonen. Varmepumpe er separat anlegg. Han unngår COP-diskusjon.

⚠️ Typisk eksamensfelle
Kandidater sier ja og nevner COP, eller tror gjenvinner eliminerer all oppvarming. Begge er feil — prinsippforskjell og modulgrense.

Forklaring av alle alternativer
• Ja — begge har **COP** som må regnes — begge har **COP** som må regnes — Varmegjenvinner har ikke COP som varmepumpe — det er varmeveksling i ventilasjonsanlegg, ikke kuldekjøringssyklus.
• Ja — begge **kjører kuldekjøring** om vinteren — begge har **COP** som må regnes — Varmegjenvinner har ikke COP som varmepumpe — det er varmeveksling i ventilasjonsanlegg, ikke kuldekjøringssyklus.
• **Nei — varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030 — varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030 — Varmegjenvinner = varme fra avtrekk til tilluft. Varmepumpe = annet system — modulgrense.
• Nei — varmegjenvinner **slår av** behov for oppvarming helt — varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030 — Varmegjenvinner = varme fra avtrekk til tilluft. Varmepumpe = annet system — modulgrense.

Huskeregel
Gjenvinner = avtrekk → tilluft. Varmepumpe = annet system. Ikke forveksle.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: «Er det det samme?» varmegjenvinner vs varmepumpe — prinsipp og modulgrense.
• Ord som avslører riktig svar: avtrekksluft, tilluft, varmeveksler, annet system, modulgrense
• Distraktorer som ofte lurer: COP, kuldekjøring, «slår av oppvarming»
• Slik eliminerer du feil svar: Steg 1: Gjenvinner → luft-til-luft veksling. Steg 2: Strikk COP og kuldekjøring. Steg 3: Velg prinsippforskjell.

Teorikobling
Ventilasjon — tilluft, avtrekk og inneklima (varme-ventilasjon/ventilasjon-grunnlag)
THEORY_VARME_VENTILASJON_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/ventilasjon-grunnlag/VV11","sort_in_lesson":3,"question_id":"VV11","micro_lesson":{"question_focus":"Spørsmålet skiller varmegjenvinner fra varmepumpe — to ulike systemer med ulike prinsipper, uten COP-beregning.","correct_answer":"**Nei — varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030","concept":"Varmegjenvinner overfører varme fra avtrekksluft til tilluft via varmeveksler — gjenbruker energi som ellers ville gått ut. Varmepumpe bruker kuldekjøringssyklus for å hente varme fra uteluft, grunn eller avtrekk — annet prinsipp og annet system. Varmegjenvinner reduserer varmetap via avtrekk, men slår ikke av behov for oppvarming helt. COP og SCOP tilhører varmepumpe-pensum utenfor denne modulen.","why_correct":"Riktig svar forklarer at varmegjenvinner overfører varme fra avtrekksluft til tilluft, mens varmepumpe er annet system — modulgrense på ELE3030. K06 forståelse uten beregning. Eierens forveksling er vanlig i felt og på eksamen.","practical":"Eier spør om varmegjenvinner er det samme som varmepumpe på tak. Montøren forklarer enkelt: gjenvinner tar varme fra luft som går ut og gir den til luft som kommer inn — som et varmeveksler-system i ventilasjonen. Varmepumpe er separat anlegg. Han unngår COP-diskusjon.","exam_trap":"Kandidater sier ja og nevner COP, eller tror gjenvinner eliminerer all oppvarming. Begge er feil — prinsippforskjell og modulgrense.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Ja — begge har **COP** som må regnes","is_correct":false,"reason":"begge har **COP** som må regnes — Varmegjenvinner har ikke COP som varmepumpe — det er varmeveksling i ventilasjonsanlegg, ikke kuldekjøringssyklus."},{"option_text":"Ja — begge **kjører kuldekjøring** om vinteren","is_correct":false,"reason":"begge har **COP** som må regnes — Varmegjenvinner har ikke COP som varmepumpe — det er varmeveksling i ventilasjonsanlegg, ikke kuldekjøringssyklus."},{"option_text":"**Nei — varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030","is_correct":true,"reason":"varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030 — Varmegjenvinner = varme fra avtrekk til tilluft. Varmepumpe = annet system — modulgrense."},{"option_text":"Nei — varmegjenvinner **slår av** behov for oppvarming helt","is_correct":false,"reason":"varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030 — Varmegjenvinner = varme fra avtrekk til tilluft. Varmepumpe = annet system — modulgrense."}],"wrong_options":[{"option_text":"Ja — begge har **COP** som må regnes","is_correct":false,"reason":"begge har **COP** som må regnes — Varmegjenvinner har ikke COP som varmepumpe — det er varmeveksling i ventilasjonsanlegg, ikke kuldekjøringssyklus."},{"option_text":"Ja — begge **kjører kuldekjøring** om vinteren","is_correct":false,"reason":"begge har **COP** som må regnes — Varmegjenvinner har ikke COP som varmepumpe — det er varmeveksling i ventilasjonsanlegg, ikke kuldekjøringssyklus."},{"option_text":"Nei — varmegjenvinner **slår av** behov for oppvarming helt","is_correct":false,"reason":"varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030 — Varmegjenvinner = varme fra avtrekk til tilluft. Varmepumpe = annet system — modulgrense."}],"rule":"Gjenvinner = avtrekk → tilluft. Varmepumpe = annet system. Ikke forveksle.","exam_strategy":{"look_for":"«Er det det samme?» varmegjenvinner vs varmepumpe — prinsipp og modulgrense.","keywords":"avtrekksluft, tilluft, varmeveksler, annet system, modulgrense","traps":"COP, kuldekjøring, «slår av oppvarming»","elimination":"Steg 1: Gjenvinner → luft-til-luft veksling. Steg 2: Strikk COP og kuldekjøring. Steg 3: Velg prinsippforskjell."},"theory":{"lesson_slug":"varme-ventilasjon/ventilasjon-grunnlag","lesson_title":"Ventilasjon — tilluft, avtrekk og inneklima","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L3","competence_ref":"K06"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/ventilasjon-grunnlag/VV11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/ventilasjon-grunnlag/VV11 (VV11)';
  END IF;

  -- varme-ventilasjon/styring-og-regulering/VV12
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester gulvføler versus romføler: gulv for varmt med kun veggtermostat — sannsynlig årsak er manglende gulvbegrensning.

Faglig forklaring
Gulvvarme reguleres best med gulvføler som begrenser maks gulvtemperatur og gir jevn komfort. Romføler alene måler lufttemperatur — når luften er OK kan gulvet fortsatt bli for varmt fordi ledning fortsetter å varme såle/flis. Termostat med kun romføler er ofte utilstrekkelig for gulvvarme i bad. Gulvføler/begrensning er standard i typisk korrekt løsning.

Hvorfor riktig svar er riktig
Riktig svar peker på manglende gulvføler/begrensning — romføler alene er ofte utilstrekkelig. K05 feildiagnose: eier klager gulv for varmt, luft OK — dette matcher overregulering via gulv uten gulvtemp-begrensning. Høyere watt eller KNX løser ikke grunnproblemet.

Praktisk montørperspektiv
Montøren sjekker bad med gulvvarme: veggtermostat uten gulvføler, gulv føles hett, luft 21 °C. Han anbefaler termostat med gulvføler eller ettermontering av gulvsensor, justerer setpunkt og begrensning. Han bytter ikke til høyere watt-kabel.

⚠️ Typisk eksamensfelle
Kandidater velger høyere watt, KNX-scene eller kWh-besparelse når symptomet er gulv for varmt med romføler alene — klassisk L4-oppgave.

Forklaring av alle alternativer
• Bytt til **høyere watt** kabel — mer effekt jevner ut — mer effekt jevner ut — Høyere watt forverrer problemet — mer effekt gir varmere gulv. Symptomet krever bedre regulering, ikke mer effekt.
• **KNX-scene** «bad komfort» løser reguleringen — KNX-scene er modulgrense og løser ikke manglende gulvføler i enkel termostatløsning.
• Regn **kWh-besparelse** med lavere setpunkt — da blir gulvet kaldere — da blir gulvet kaldere — kWh-besparelse via lavere setpunkt kan gjøre luften kaldere uten å løse at gulvet overopphetes — feil diagnose.
• **Gulvføler/begrensning mangler** — **romføler alene** er **ofte utilstrekkelig** for gulvvarme — **romføler alene** er **ofte utilstrekkelig** for gulvvarme — Manglende gulvføler/begrensning — romføler alene utilstrekkelig for gulvvarme.

Huskeregel
Gulvvarme → termostat med gulvføler. Romføler alene gir ofte for varmt gulv.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Gulv for varmt, luft OK, kun romtermostat — gulvføler mangler.
• Ord som avslører riktig svar: gulvføler, begrensning, romføler, utilstrekkelig, gulv for varmt
• Distraktorer som ofte lurer: høyere watt, KNX, kWh-regning
• Slik eliminerer du feil svar: Steg 1: Symptom gulv vs luft → sjekk følertype. Steg 2: Strikk watt og KNX. Steg 3: Velg gulvføler.

Teorikobling
Styring, termostat og energiøkonomi (varme-ventilasjon/styring-og-regulering)
THEORY_VARME_VENTILASJON_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/styring-og-regulering/VV12","sort_in_lesson":1,"question_id":"VV12","micro_lesson":{"question_focus":"Scenarioet tester gulvføler versus romføler: gulv for varmt med kun veggtermostat — sannsynlig årsak er manglende gulvbegrensning.","correct_answer":"**Gulvføler/begrensning mangler** — **romføler alene** er **ofte utilstrekkelig** for gulvvarme","concept":"Gulvvarme reguleres best med gulvføler som begrenser maks gulvtemperatur og gir jevn komfort. Romføler alene måler lufttemperatur — når luften er OK kan gulvet fortsatt bli for varmt fordi ledning fortsetter å varme såle/flis. Termostat med kun romføler er ofte utilstrekkelig for gulvvarme i bad. Gulvføler/begrensning er standard i typisk korrekt løsning.","why_correct":"Riktig svar peker på manglende gulvføler/begrensning — romføler alene er ofte utilstrekkelig. K05 feildiagnose: eier klager gulv for varmt, luft OK — dette matcher overregulering via gulv uten gulvtemp-begrensning. Høyere watt eller KNX løser ikke grunnproblemet.","practical":"Montøren sjekker bad med gulvvarme: veggtermostat uten gulvføler, gulv føles hett, luft 21 °C. Han anbefaler termostat med gulvføler eller ettermontering av gulvsensor, justerer setpunkt og begrensning. Han bytter ikke til høyere watt-kabel.","exam_trap":"Kandidater velger høyere watt, KNX-scene eller kWh-besparelse når symptomet er gulv for varmt med romføler alene — klassisk L4-oppgave.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Bytt til **høyere watt** kabel — mer effekt jevner ut","is_correct":false,"reason":"mer effekt jevner ut — Høyere watt forverrer problemet — mer effekt gir varmere gulv. Symptomet krever bedre regulering, ikke mer effekt."},{"option_text":"**KNX-scene** «bad komfort» løser reguleringen","is_correct":false,"reason":"KNX-scene er modulgrense og løser ikke manglende gulvføler i enkel termostatløsning."},{"option_text":"Regn **kWh-besparelse** med lavere setpunkt — da blir gulvet kaldere","is_correct":false,"reason":"da blir gulvet kaldere — kWh-besparelse via lavere setpunkt kan gjøre luften kaldere uten å løse at gulvet overopphetes — feil diagnose."},{"option_text":"**Gulvføler/begrensning mangler** — **romføler alene** er **ofte utilstrekkelig** for gulvvarme","is_correct":true,"reason":"**romføler alene** er **ofte utilstrekkelig** for gulvvarme — Manglende gulvføler/begrensning — romføler alene utilstrekkelig for gulvvarme."}],"wrong_options":[{"option_text":"Bytt til **høyere watt** kabel — mer effekt jevner ut","is_correct":false,"reason":"mer effekt jevner ut — Høyere watt forverrer problemet — mer effekt gir varmere gulv. Symptomet krever bedre regulering, ikke mer effekt."},{"option_text":"**KNX-scene** «bad komfort» løser reguleringen","is_correct":false,"reason":"KNX-scene er modulgrense og løser ikke manglende gulvføler i enkel termostatløsning."},{"option_text":"Regn **kWh-besparelse** med lavere setpunkt — da blir gulvet kaldere","is_correct":false,"reason":"da blir gulvet kaldere — kWh-besparelse via lavere setpunkt kan gjøre luften kaldere uten å løse at gulvet overopphetes — feil diagnose."}],"rule":"Gulvvarme → termostat med gulvføler. Romføler alene gir ofte for varmt gulv.","exam_strategy":{"look_for":"Gulv for varmt, luft OK, kun romtermostat — gulvføler mangler.","keywords":"gulvføler, begrensning, romføler, utilstrekkelig, gulv for varmt","traps":"høyere watt, KNX, kWh-regning","elimination":"Steg 1: Symptom gulv vs luft → sjekk følertype. Steg 2: Strikk watt og KNX. Steg 3: Velg gulvføler."},"theory":{"lesson_slug":"varme-ventilasjon/styring-og-regulering","lesson_title":"Styring, termostat og energiøkonomi","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L4","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/styring-og-regulering/VV12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/styring-og-regulering/VV12 (VV12)';
  END IF;

  -- varme-ventilasjon/styring-og-regulering/VV13
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester K06 energiøkonomi for hytte: programmerbar termostat med natt-/bortesenkning uten å fryse innbo.

Faglig forklaring
Hytta står tom store deler av uken — full oppvarming 24/7 er unødvendig energibruk. Programmerbar termostat med bortemodus (f.eks. 15 °C borte, 21 °C ved ankomst) reduserer timer med full effekt uten frostskade på innbo. K06 handler om smartere styring, ikke bare lavere watt eller merkebytte. KNX/DALI er modulgrense; høyere setpunkt sparer aldri energi.

Hvorfor riktig svar er riktig
Riktig svar anbefaler programmerbar termostat med natt-/bortesenkning — K06-kjerne uten regning. Færre timer med høy effekt gir lavere forbruk mens innbo beskyttes mot frost. Bytte merke uten endre innstillinger endrer ingenting.

Praktisk montørperspektiv
Montøren installerer programmerbar termostat på hytte med panelovn og gulvvarme. Han setter bortemodus 15 °C og komfort 21 °C ved ankomst fredag. Eier sparer strøm uten å rive ut isolasjon eller regne kWh.

⚠️ Typisk eksamensfelle
Kandidater velger merkebytte, KNX eller høyere setpunkt. «Jevnere temperatur sparer» er vanlig misforståelse — høyere setpunkt øker forbruk.

Forklaring av alle alternativer
• **Programmerbar termostat** med **natt-/bortesenkning** (f.eks. 15 °C borte, 21 °C ved ankomst) — Programmerbar termostat med bortesenkning — K06 styring uten frost på innbo.
• Bytt **merke** på panelovn uten å endre innstillinger — Bytte merke uten endre innstillinger gir samme drift og samme forbruk — løser ikke tom hytte-problemet.
• Installer **KNX/DALI** for hele hytta — KNX/DALI er modulgrense — enkel programmerbar termostat er pensum og tilstrekkelig for hytte.
• **Høyere setpunkt** om vinteren — jevnere temperatur sparer alltid energi — jevnere temperatur sparer alltid energi — Høyere setpunkt om vinteren øker energiforbruk — det sparer ikke. K06 krever lavere unødvendig drift.

Huskeregel
Tom hytte → bortesenkning. Styring sparer — ikke bare lavere watt.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Hytta tom, spare strøm, ikke fryse — programmerbar termostat/bortemodus.
• Ord som avslører riktig svar: programmerbar, bortesenkning, natt, setpunkt, ankomst
• Distraktorer som ofte lurer: merkebytte, KNX, høyere setpunkt
• Slik eliminerer du feil svar: Steg 1: Tom bygg → senk når unødvendig. Steg 2: Strikk KNX og høyere temp. Steg 3: Velg tidsprogram.

Teorikobling
Styring, termostat og energiøkonomi (varme-ventilasjon/styring-og-regulering)
THEORY_VARME_VENTILASJON_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/styring-og-regulering/VV13","sort_in_lesson":2,"question_id":"VV13","micro_lesson":{"question_focus":"Scenarioet tester K06 energiøkonomi for hytte: programmerbar termostat med natt-/bortesenkning uten å fryse innbo.","correct_answer":"**Programmerbar termostat** med **natt-/bortesenkning** (f.eks. 15 °C borte, 21 °C ved ankomst)","concept":"Hytta står tom store deler av uken — full oppvarming 24/7 er unødvendig energibruk. Programmerbar termostat med bortemodus (f.eks. 15 °C borte, 21 °C ved ankomst) reduserer timer med full effekt uten frostskade på innbo. K06 handler om smartere styring, ikke bare lavere watt eller merkebytte. KNX/DALI er modulgrense; høyere setpunkt sparer aldri energi.","why_correct":"Riktig svar anbefaler programmerbar termostat med natt-/bortesenkning — K06-kjerne uten regning. Færre timer med høy effekt gir lavere forbruk mens innbo beskyttes mot frost. Bytte merke uten endre innstillinger endrer ingenting.","practical":"Montøren installerer programmerbar termostat på hytte med panelovn og gulvvarme. Han setter bortemodus 15 °C og komfort 21 °C ved ankomst fredag. Eier sparer strøm uten å rive ut isolasjon eller regne kWh.","exam_trap":"Kandidater velger merkebytte, KNX eller høyere setpunkt. «Jevnere temperatur sparer» er vanlig misforståelse — høyere setpunkt øker forbruk.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Programmerbar termostat** med **natt-/bortesenkning** (f.eks. 15 °C borte, 21 °C ved ankomst)","is_correct":true,"reason":"Programmerbar termostat med bortesenkning — K06 styring uten frost på innbo."},{"option_text":"Bytt **merke** på panelovn uten å endre innstillinger","is_correct":false,"reason":"Bytte merke uten endre innstillinger gir samme drift og samme forbruk — løser ikke tom hytte-problemet."},{"option_text":"Installer **KNX/DALI** for hele hytta","is_correct":false,"reason":"KNX/DALI er modulgrense — enkel programmerbar termostat er pensum og tilstrekkelig for hytte."},{"option_text":"**Høyere setpunkt** om vinteren — jevnere temperatur sparer alltid energi","is_correct":false,"reason":"jevnere temperatur sparer alltid energi — Høyere setpunkt om vinteren øker energiforbruk — det sparer ikke. K06 krever lavere unødvendig drift."}],"wrong_options":[{"option_text":"Bytt **merke** på panelovn uten å endre innstillinger","is_correct":false,"reason":"Bytte merke uten endre innstillinger gir samme drift og samme forbruk — løser ikke tom hytte-problemet."},{"option_text":"Installer **KNX/DALI** for hele hytta","is_correct":false,"reason":"KNX/DALI er modulgrense — enkel programmerbar termostat er pensum og tilstrekkelig for hytte."},{"option_text":"**Høyere setpunkt** om vinteren — jevnere temperatur sparer alltid energi","is_correct":false,"reason":"jevnere temperatur sparer alltid energi — Høyere setpunkt om vinteren øker energiforbruk — det sparer ikke. K06 krever lavere unødvendig drift."}],"rule":"Tom hytte → bortesenkning. Styring sparer — ikke bare lavere watt.","exam_strategy":{"look_for":"Hytta tom, spare strøm, ikke fryse — programmerbar termostat/bortemodus.","keywords":"programmerbar, bortesenkning, natt, setpunkt, ankomst","traps":"merkebytte, KNX, høyere setpunkt","elimination":"Steg 1: Tom bygg → senk når unødvendig. Steg 2: Strikk KNX og høyere temp. Steg 3: Velg tidsprogram."},"theory":{"lesson_slug":"varme-ventilasjon/styring-og-regulering","lesson_title":"Styring, termostat og energiøkonomi","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L4","competence_ref":"K06"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/styring-og-regulering/VV13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/styring-og-regulering/VV13 (VV13)';
  END IF;

  -- varme-ventilasjon/styring-og-regulering/VV14
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester natt senking i bolig: gammel termostat uten klokke holder 22 °C hele døgnet — anbefaling er programmerbar termostat med natt senking.

Faglig forklaring
Konstant 22 °C hele døgnet gir unødvendig oppvarming om natten når husstanden sover og komfortkrav er lavere. Programmerbar termostat med natt senking (lavere setpunkt natt) reduserer timer med full effekt — K06 uten kWh-regning. Skilt fra VV02 (varmetap/atferd) og VV13 (hytte bortemodus). Lavere watt på ovn endrer ikke at termostaten holder 22 °C døgnet rundt.

Hvorfor riktig svar er riktig
Riktig svar anbefaler programmerbar termostat med natt senking — lavere setpunkt når husstanden sover. Dette adresserer eierens klage (for varmt om natten) og spareønske uten å fryse om morgenen. Styring, ikke større/l mindre ovn.

Praktisk montørperspektiv
Montøren bytter gammel termostat uten klokke med programmerbar modell. Han setter 22 °C dag/kveld og 18–19 °C natt, forklarer at ovnen slipper å gå fullt når soverommet ikke trenger maks komfort. Han regner ikke ukeforbruk i kWh.

⚠️ Typisk eksamensfelle
Kandidater velger lavere watt ovn, kWh-regning eller KNX. «Lavere watt = mindre strøm automatisk» er feil når termostaten holder samme setpunkt.

Forklaring av alle alternativer
• Bytt til **lavere watt** panelovn — da brukes mindre strøm automatisk — da brukes mindre strøm automatisk — Lavere watt panelovn brukes fortsatt fullt til setpunkt nås — termostat uten klokke holder 22 °C uansett watt. Styring er løsningen.
• **Programmerbar termostat med natt senking** (lavere setpunkt når husstanden sover) — Programmerbar termostat med natt senking — K06 via styring i bolig.
• Regn **kWh** for ukeforbruk og sammenlign ovnmerker — kWh-regning for ukeforbruk er modulgrense — spørsmålet handler om natt senking, ikke regning.
• **KNX/DALI** er eneste løsning for temperaturstyring i bolig — KNX/DALI er ikke eneste løsning — enkel programmerbar termostat er normalt pensum i bolig.

Huskeregel
22 °C døgnet rundt = sløsing. Natt senking via programmerbar termostat.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Gammel termostat, 22 °C hele døgnet, for varmt om natten — natt senking.
• Ord som avslører riktig svar: programmerbar, natt senking, klokke, setpunkt, sover
• Distraktorer som ofte lurer: lavere watt, kWh, KNX eneste
• Slik eliminerer du feil svar: Steg 1: Konstant temp → tidsprogram. Steg 2: Strikk watt og regning. Steg 3: Velg natt senking.

Teorikobling
Styring, termostat og energiøkonomi (varme-ventilasjon/styring-og-regulering)
THEORY_VARME_VENTILASJON_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/styring-og-regulering/VV14","sort_in_lesson":3,"question_id":"VV14","micro_lesson":{"question_focus":"Scenarioet tester natt senking i bolig: gammel termostat uten klokke holder 22 °C hele døgnet — anbefaling er programmerbar termostat med natt senking.","correct_answer":"**Programmerbar termostat med natt senking** (lavere setpunkt når husstanden sover)","concept":"Konstant 22 °C hele døgnet gir unødvendig oppvarming om natten når husstanden sover og komfortkrav er lavere. Programmerbar termostat med natt senking (lavere setpunkt natt) reduserer timer med full effekt — K06 uten kWh-regning. Skilt fra VV02 (varmetap/atferd) og VV13 (hytte bortemodus). Lavere watt på ovn endrer ikke at termostaten holder 22 °C døgnet rundt.","why_correct":"Riktig svar anbefaler programmerbar termostat med natt senking — lavere setpunkt når husstanden sover. Dette adresserer eierens klage (for varmt om natten) og spareønske uten å fryse om morgenen. Styring, ikke større/l mindre ovn.","practical":"Montøren bytter gammel termostat uten klokke med programmerbar modell. Han setter 22 °C dag/kveld og 18–19 °C natt, forklarer at ovnen slipper å gå fullt når soverommet ikke trenger maks komfort. Han regner ikke ukeforbruk i kWh.","exam_trap":"Kandidater velger lavere watt ovn, kWh-regning eller KNX. «Lavere watt = mindre strøm automatisk» er feil når termostaten holder samme setpunkt.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Bytt til **lavere watt** panelovn — da brukes mindre strøm automatisk","is_correct":false,"reason":"da brukes mindre strøm automatisk — Lavere watt panelovn brukes fortsatt fullt til setpunkt nås — termostat uten klokke holder 22 °C uansett watt. Styring er løsningen."},{"option_text":"**Programmerbar termostat med natt senking** (lavere setpunkt når husstanden sover)","is_correct":true,"reason":"Programmerbar termostat med natt senking — K06 via styring i bolig."},{"option_text":"Regn **kWh** for ukeforbruk og sammenlign ovnmerker","is_correct":false,"reason":"kWh-regning for ukeforbruk er modulgrense — spørsmålet handler om natt senking, ikke regning."},{"option_text":"**KNX/DALI** er eneste løsning for temperaturstyring i bolig","is_correct":false,"reason":"KNX/DALI er ikke eneste løsning — enkel programmerbar termostat er normalt pensum i bolig."}],"wrong_options":[{"option_text":"Bytt til **lavere watt** panelovn — da brukes mindre strøm automatisk","is_correct":false,"reason":"da brukes mindre strøm automatisk — Lavere watt panelovn brukes fortsatt fullt til setpunkt nås — termostat uten klokke holder 22 °C uansett watt. Styring er løsningen."},{"option_text":"Regn **kWh** for ukeforbruk og sammenlign ovnmerker","is_correct":false,"reason":"kWh-regning for ukeforbruk er modulgrense — spørsmålet handler om natt senking, ikke regning."},{"option_text":"**KNX/DALI** er eneste løsning for temperaturstyring i bolig","is_correct":false,"reason":"KNX/DALI er ikke eneste løsning — enkel programmerbar termostat er normalt pensum i bolig."}],"rule":"22 °C døgnet rundt = sløsing. Natt senking via programmerbar termostat.","exam_strategy":{"look_for":"Gammel termostat, 22 °C hele døgnet, for varmt om natten — natt senking.","keywords":"programmerbar, natt senking, klokke, setpunkt, sover","traps":"lavere watt, kWh, KNX eneste","elimination":"Steg 1: Konstant temp → tidsprogram. Steg 2: Strikk watt og regning. Steg 3: Velg natt senking."},"theory":{"lesson_slug":"varme-ventilasjon/styring-og-regulering","lesson_title":"Styring, termostat og energiøkonomi","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L4","competence_ref":"K06"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/styring-og-regulering/VV14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/styring-og-regulering/VV14 (VV14)';
  END IF;

  -- varme-ventilasjon/styring-og-regulering/VV15
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Eksamensspørsmål-stil: påstand om KNX-termostat som standard i hytte — riktig svar er at enkel termostat er normalt pensum, KNX er modulgrense.

Faglig forklaring
ELE3030 varme-ventilasjon dekker enkel termostat, viftebryter, gulvføler og tidsur — ikke KNX, DALI eller bus-systemer. KNX-termostat i hytte er mulig i praksis, men ikke påkrevd i TEK17 og ikke pensum. DALI styrer belysning, ikke gulvvarme som standard. Modulgrense-distraktorer testes for å eliminere feil svar.

Hvorfor riktig svar er riktig
Riktig svar sier nei — enkel termostat og viftebryter er normalt pensum; KNX/DALI er modulgrense. K05 forståelse av hva montøren faktisk møter og installerer på ELE3030-nivå, ikke avansert automasjon.

Praktisk montørperspektiv
Montøren installerer enkel termostat og viftebryter på hytte — standard løsning. KNX tilbys ikke som «påkrevd» og er utenfor pensum. Han dokumenterer enkel styring.

⚠️ Typisk eksamensfelle
Kandidater tror KNX er påkrevd i TEK17 eller at DALI styrer gulvvarme. Bus-programmering for panelovn er modulgrense.

Forklaring av alle alternativer
• Ja — **KNX** er **påkrevd** i TEK17 for bolig — **KNX** er **påkrevd** i TEK17 for bolig — KNX er ikke påkrevd i TEK17 for bolig — distraktor som tester modulgrense.
• Ja — **DALI** styrer **gulvvarme** som standard — **KNX** er **påkrevd** i TEK17 for bolig — KNX er ikke påkrevd i TEK17 for bolig — distraktor som tester modulgrense.
• **Nei — enkel termostat og viftebryter er normalt pensum**; **KNX/DALI** er **modulgrense** — enkel termostat og viftebryter er normalt pensum**; **KNX/DALI** er **modulgrense** — Enkel termostat er pensum — KNX/DALI er modulgrense, ikke standard krav.
• Montør må **alltid** programmere **bus** for panelovn — Montør må ikke alltid programmere bus for panelovn — enkel termostat er normalt.

Huskeregel
Pensum = enkel termostat/vifte. KNX/DALI = modulgrense.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: «KNX standard», «påkrevd», «utdatert enkel» — modulgrense eliminering.
• Ord som avslører riktig svar: enkel termostat, normalt pensum, modulgrense, ikke påkrevd
• Distraktorer som ofte lurer: TEK17 KNX, DALI gulvvarme, bus alltid
• Slik eliminerer du feil svar: Steg 1: Er KNX pensum? Nei → modulgrense. Steg 2: Strikk TEK17 og DALI. Steg 3: Velg enkel styring.

Teorikobling
Styring, termostat og energiøkonomi (varme-ventilasjon/styring-og-regulering)
THEORY_VARME_VENTILASJON_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/styring-og-regulering/VV15","sort_in_lesson":4,"question_id":"VV15","micro_lesson":{"question_focus":"Eksamensspørsmål-stil: påstand om KNX-termostat som standard i hytte — riktig svar er at enkel termostat er normalt pensum, KNX er modulgrense.","correct_answer":"**Nei — enkel termostat og viftebryter er normalt pensum**; **KNX/DALI** er **modulgrense**","concept":"ELE3030 varme-ventilasjon dekker enkel termostat, viftebryter, gulvføler og tidsur — ikke KNX, DALI eller bus-systemer. KNX-termostat i hytte er mulig i praksis, men ikke påkrevd i TEK17 og ikke pensum. DALI styrer belysning, ikke gulvvarme som standard. Modulgrense-distraktorer testes for å eliminere feil svar.","why_correct":"Riktig svar sier nei — enkel termostat og viftebryter er normalt pensum; KNX/DALI er modulgrense. K05 forståelse av hva montøren faktisk møter og installerer på ELE3030-nivå, ikke avansert automasjon.","practical":"Montøren installerer enkel termostat og viftebryter på hytte — standard løsning. KNX tilbys ikke som «påkrevd» og er utenfor pensum. Han dokumenterer enkel styring.","exam_trap":"Kandidater tror KNX er påkrevd i TEK17 eller at DALI styrer gulvvarme. Bus-programmering for panelovn er modulgrense.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Ja — **KNX** er **påkrevd** i TEK17 for bolig","is_correct":false,"reason":"**KNX** er **påkrevd** i TEK17 for bolig — KNX er ikke påkrevd i TEK17 for bolig — distraktor som tester modulgrense."},{"option_text":"Ja — **DALI** styrer **gulvvarme** som standard","is_correct":false,"reason":"**KNX** er **påkrevd** i TEK17 for bolig — KNX er ikke påkrevd i TEK17 for bolig — distraktor som tester modulgrense."},{"option_text":"**Nei — enkel termostat og viftebryter er normalt pensum**; **KNX/DALI** er **modulgrense**","is_correct":true,"reason":"enkel termostat og viftebryter er normalt pensum**; **KNX/DALI** er **modulgrense** — Enkel termostat er pensum — KNX/DALI er modulgrense, ikke standard krav."},{"option_text":"Montør må **alltid** programmere **bus** for panelovn","is_correct":false,"reason":"Montør må ikke alltid programmere bus for panelovn — enkel termostat er normalt."}],"wrong_options":[{"option_text":"Ja — **KNX** er **påkrevd** i TEK17 for bolig","is_correct":false,"reason":"**KNX** er **påkrevd** i TEK17 for bolig — KNX er ikke påkrevd i TEK17 for bolig — distraktor som tester modulgrense."},{"option_text":"Ja — **DALI** styrer **gulvvarme** som standard","is_correct":false,"reason":"**KNX** er **påkrevd** i TEK17 for bolig — KNX er ikke påkrevd i TEK17 for bolig — distraktor som tester modulgrense."},{"option_text":"Montør må **alltid** programmere **bus** for panelovn","is_correct":false,"reason":"Montør må ikke alltid programmere bus for panelovn — enkel termostat er normalt."}],"rule":"Pensum = enkel termostat/vifte. KNX/DALI = modulgrense.","exam_strategy":{"look_for":"«KNX standard», «påkrevd», «utdatert enkel» — modulgrense eliminering.","keywords":"enkel termostat, normalt pensum, modulgrense, ikke påkrevd","traps":"TEK17 KNX, DALI gulvvarme, bus alltid","elimination":"Steg 1: Er KNX pensum? Nei → modulgrense. Steg 2: Strikk TEK17 og DALI. Steg 3: Velg enkel styring."},"theory":{"lesson_slug":"varme-ventilasjon/styring-og-regulering","lesson_title":"Styring, termostat og energiøkonomi","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L4","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/styring-og-regulering/VV15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/styring-og-regulering/VV15 (VV15)';
  END IF;

  -- varme-ventilasjon/feilsoking-varme-ventilasjon/VV16
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Feilsøking gulvvarme: setpunkt 20 °C, romføler 22 °C, ingen call for varme — første vurdering er normal regulering, ikke kabelbrudd.

Faglig forklaring
Termostat sammenligner setpunkt med romtemperatur. Når romtemp (22 °C) er over setpunkt (20 °C), er det ingen behov for tilført varme — systemet regulerer korrekt av. Eier opplever «virker ikke» kan skyldes forventning om varmere gulv, feil følerplassering eller tidsprogram — ikke nødvendigvis kabelbrudd. Systematisk feilsøking: les termostat, sjekk føler og program før kostbar utskifting.

Hvorfor riktig svar er riktig
Riktig svar sier termostat har oppnådd setpunkt — normal regulering; sjekk tidsprogram/føler før kabelbytte. K05 systematisk feilsøking: symptom (ingen varme) forklares av reguleringslogikk, ikke automatisk kabelbrudd.

Praktisk montørperspektiv
Montøren leser termostat: setpunkt 20, rom 22, ingen call. Han forklarer eier at systemet ikke skal varme når rommet er varmere enn ønsket. Han sjekker tidsprogram, følerplassering og gulvføler før han bestiller nytt gulv.

⚠️ Typisk eksamensfelle
Kandidater velger kabelbrudd, Ib-regning eller varmepumpe når romtemp over setpunkt er oppgitt — klassisk L5-felle.

Forklaring av alle alternativer
• **Kabelbrudd** — bestill nytt gulv med en gang — bestill nytt gulv med en gang — Kabelbrudd uten videre sjekk er forhastet når termostat viser romtemp over setpunkt — ingen call for varme er forventet oppførsel.
• **Ib for liten** — regn dimensjonering på nytt — regn dimensjonering på nytt — Ib-regning er modulgrense og svarer ikke på hvorfor termostaten ikke kaller for varme.
• **Varmepumpe defekt** — henvis til VVS — henvis til VVS — Varmepumpe er irrelevant for elektrisk gulvvarme-feilsøking — feil system.
• **Termostat har oppnådd setpunkt** — **normal regulering**; sjekk **tidsprogram/føler** før utskifting av kabel — **normal regulering**; sjekk **tidsprogram/føler** før utskifting av kabel — Romtemp over setpunkt → normal regulering. Sjekk program/føler før kabelbytte.

Huskeregel
Romtemp > setpunkt → ingen varme. Sjekk termostat før kabel.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: «Virker ikke», setpunkt 20, rom 22, ingen call — regulering før kabel.
• Ord som avslører riktig svar: oppnådd setpunkt, romføler, normal regulering, tidsprogram, føler
• Distraktorer som ofte lurer: kabelbrudd med en gang, Ib, varmepumpe
• Slik eliminerer du feil svar: Steg 1: Les termostat. Rom > setpunkt? Normal av. Steg 2: Strikk kabel og Ib. Steg 3: Sjekk program/føler.

Teorikobling
Feilsøking i varme- og ventilasjonsinstallasjoner (varme-ventilasjon/feilsoking-varme-ventilasjon)
THEORY_VARME_VENTILASJON_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/feilsoking-varme-ventilasjon/VV16","sort_in_lesson":1,"question_id":"VV16","micro_lesson":{"question_focus":"Feilsøking gulvvarme: setpunkt 20 °C, romføler 22 °C, ingen call for varme — første vurdering er normal regulering, ikke kabelbrudd.","correct_answer":"**Termostat har oppnådd setpunkt** — **normal regulering**; sjekk **tidsprogram/føler** før utskifting av kabel","concept":"Termostat sammenligner setpunkt med romtemperatur. Når romtemp (22 °C) er over setpunkt (20 °C), er det ingen behov for tilført varme — systemet regulerer korrekt av. Eier opplever «virker ikke» kan skyldes forventning om varmere gulv, feil følerplassering eller tidsprogram — ikke nødvendigvis kabelbrudd. Systematisk feilsøking: les termostat, sjekk føler og program før kostbar utskifting.","why_correct":"Riktig svar sier termostat har oppnådd setpunkt — normal regulering; sjekk tidsprogram/føler før kabelbytte. K05 systematisk feilsøking: symptom (ingen varme) forklares av reguleringslogikk, ikke automatisk kabelbrudd.","practical":"Montøren leser termostat: setpunkt 20, rom 22, ingen call. Han forklarer eier at systemet ikke skal varme når rommet er varmere enn ønsket. Han sjekker tidsprogram, følerplassering og gulvføler før han bestiller nytt gulv.","exam_trap":"Kandidater velger kabelbrudd, Ib-regning eller varmepumpe når romtemp over setpunkt er oppgitt — klassisk L5-felle.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Kabelbrudd** — bestill nytt gulv med en gang","is_correct":false,"reason":"bestill nytt gulv med en gang — Kabelbrudd uten videre sjekk er forhastet når termostat viser romtemp over setpunkt — ingen call for varme er forventet oppførsel."},{"option_text":"**Ib for liten** — regn dimensjonering på nytt","is_correct":false,"reason":"regn dimensjonering på nytt — Ib-regning er modulgrense og svarer ikke på hvorfor termostaten ikke kaller for varme."},{"option_text":"**Varmepumpe defekt** — henvis til VVS","is_correct":false,"reason":"henvis til VVS — Varmepumpe er irrelevant for elektrisk gulvvarme-feilsøking — feil system."},{"option_text":"**Termostat har oppnådd setpunkt** — **normal regulering**; sjekk **tidsprogram/føler** før utskifting av kabel","is_correct":true,"reason":"**normal regulering**; sjekk **tidsprogram/føler** før utskifting av kabel — Romtemp over setpunkt → normal regulering. Sjekk program/føler før kabelbytte."}],"wrong_options":[{"option_text":"**Kabelbrudd** — bestill nytt gulv med en gang","is_correct":false,"reason":"bestill nytt gulv med en gang — Kabelbrudd uten videre sjekk er forhastet når termostat viser romtemp over setpunkt — ingen call for varme er forventet oppførsel."},{"option_text":"**Ib for liten** — regn dimensjonering på nytt","is_correct":false,"reason":"regn dimensjonering på nytt — Ib-regning er modulgrense og svarer ikke på hvorfor termostaten ikke kaller for varme."},{"option_text":"**Varmepumpe defekt** — henvis til VVS","is_correct":false,"reason":"henvis til VVS — Varmepumpe er irrelevant for elektrisk gulvvarme-feilsøking — feil system."}],"rule":"Romtemp > setpunkt → ingen varme. Sjekk termostat før kabel.","exam_strategy":{"look_for":"«Virker ikke», setpunkt 20, rom 22, ingen call — regulering før kabel.","keywords":"oppnådd setpunkt, romføler, normal regulering, tidsprogram, føler","traps":"kabelbrudd med en gang, Ib, varmepumpe","elimination":"Steg 1: Les termostat. Rom > setpunkt? Normal av. Steg 2: Strikk kabel og Ib. Steg 3: Sjekk program/føler."},"theory":{"lesson_slug":"varme-ventilasjon/feilsoking-varme-ventilasjon","lesson_title":"Feilsøking i varme- og ventilasjonsinstallasjoner","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L5","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/feilsoking-varme-ventilasjon/VV16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/feilsoking-varme-ventilasjon/VV16 (VV16)';
  END IF;

  -- varme-ventilasjon/feilsoking-varme-ventilasjon/VV17
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Scenarioet tester RCD-trip ved gulvvarme: montøren skal stoppe, dokumentere funn og vurdere isolasjonsfeil — ikke bytte RCD alene.

Faglig forklaring
Jordfeilbryter som løser ut ved påslag av gulvvarme indikerer lekkasjestrøm — sannsynlig isolasjonsfeil i kabel, skade eller fukt. Å bytte til høyere mA-verdi (30 mA → 300 mA) fjerner symptomet uten å løse faren — ulovlig og farlig. K08 krever dokumentasjon av funn før utbedring. Isolasjonsmåling etter prosedyre tilhører måling-modul, men montøren skal initiere og dokumentere.

Hvorfor riktig svar er riktig
Riktig svar: stopp arbeid, dokumenter funn og mistenkt isolasjonsfeil, mål isolasjon etter prosedyre — ikke bytt RCD alene. K08 dokumentasjon + K05 sikkerhet. Symptom→årsak, ikke symptom→maskering.

Praktisk montørperspektiv
RCD tripper ved gulvvarme på bad. Montøren stopper, noterer symptom i rapport, avviser «bytt til 30 mA»-forslag fra forrige montør, planlegger isolasjonsmåling etter maaling-feilsoking-prosedyre. Han dokumenterer funn før utbedring.

⚠️ Typisk eksamensfelle
Kandidater velger bytte RCD til 300 mA, cos φ-regning eller kanaldimensjonering — farlig feil som maskerer isolasjonsfeil.

Forklaring av alle alternativer
• **Stopp arbeid** — **dokumenter funn** og mistenkt **isolasjonsfeil** i kabel/fukt; **mål isolasjon** etter prosedyre — **ikke** «bytt RCD» alene — **dokumenter funn** og mistenkt **isolasjonsfeil** i kabel/fukt; **mål isolasjon** etter prosedyre — **ikke** «bytt RCD» alene — Stopp, dokumenter, mistenk isolasjonsfeil — mål isolasjon. Ikke bytt RCD alene.
• Bytt RCD til **300 mA** — da er problemet borte — da er problemet borte — Bytte RCD til 300 mA maskerer isolasjonsfeil og reduserer personvern — farlig og feil løsning.
• Regn **cos φ** på varmekabel — feil effektfaktor — feil effektfaktor — cos φ på varmekabel er modulgrense og løser ikke RCD-trip ved isolasjonsfeil.
• **Dimensjon avtrekkskanal** — fukt kommer fra dårlig ventilasjon — fukt kommer fra dårlig ventilasjon — Avtrekkskanaldimensjonering adresserer ikke elektrisk isolasjonsfeil i varmekabel — feil fagområde.

Huskeregel
RCD tripper → mistenk isolasjon. Dokumenter — ikke svekk vern.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: RCD tripper, gulvvarme på, «bytt RCD» — dokumenter isolasjonsfeil.
• Ord som avslører riktig svar: stopp, dokumenter, isolasjonsfeil, mål isolasjon, ikke bytt RCD
• Distraktorer som ofte lurer: 300 mA RCD, cos φ, kanal
• Slik eliminerer du feil svar: Steg 1: RCD-trip → isolasjon. Steg 2: Strikk RCD-bytte og VVS. Steg 3: Velg stopp og dokumenter.

Teorikobling
Feilsøking i varme- og ventilasjonsinstallasjoner (varme-ventilasjon/feilsoking-varme-ventilasjon)
THEORY_VARME_VENTILASJON_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"varme-ventilasjon/feilsoking-varme-ventilasjon/VV17","sort_in_lesson":2,"question_id":"VV17","micro_lesson":{"question_focus":"Scenarioet tester RCD-trip ved gulvvarme: montøren skal stoppe, dokumentere funn og vurdere isolasjonsfeil — ikke bytte RCD alene.","correct_answer":"**Stopp arbeid** — **dokumenter funn** og mistenkt **isolasjonsfeil** i kabel/fukt; **mål isolasjon** etter prosedyre — **ikke** «bytt RCD» alene","concept":"Jordfeilbryter som løser ut ved påslag av gulvvarme indikerer lekkasjestrøm — sannsynlig isolasjonsfeil i kabel, skade eller fukt. Å bytte til høyere mA-verdi (30 mA → 300 mA) fjerner symptomet uten å løse faren — ulovlig og farlig. K08 krever dokumentasjon av funn før utbedring. Isolasjonsmåling etter prosedyre tilhører måling-modul, men montøren skal initiere og dokumentere.","why_correct":"Riktig svar: stopp arbeid, dokumenter funn og mistenkt isolasjonsfeil, mål isolasjon etter prosedyre — ikke bytt RCD alene. K08 dokumentasjon + K05 sikkerhet. Symptom→årsak, ikke symptom→maskering.","practical":"RCD tripper ved gulvvarme på bad. Montøren stopper, noterer symptom i rapport, avviser «bytt til 30 mA»-forslag fra forrige montør, planlegger isolasjonsmåling etter maaling-feilsoking-prosedyre. Han dokumenterer funn før utbedring.","exam_trap":"Kandidater velger bytte RCD til 300 mA, cos φ-regning eller kanaldimensjonering — farlig feil som maskerer isolasjonsfeil.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Stopp arbeid** — **dokumenter funn** og mistenkt **isolasjonsfeil** i kabel/fukt; **mål isolasjon** etter prosedyre — **ikke** «bytt RCD» alene","is_correct":true,"reason":"**dokumenter funn** og mistenkt **isolasjonsfeil** i kabel/fukt; **mål isolasjon** etter prosedyre — **ikke** «bytt RCD» alene — Stopp, dokumenter, mistenk isolasjonsfeil — mål isolasjon. Ikke bytt RCD alene."},{"option_text":"Bytt RCD til **300 mA** — da er problemet borte","is_correct":false,"reason":"da er problemet borte — Bytte RCD til 300 mA maskerer isolasjonsfeil og reduserer personvern — farlig og feil løsning."},{"option_text":"Regn **cos φ** på varmekabel — feil effektfaktor","is_correct":false,"reason":"feil effektfaktor — cos φ på varmekabel er modulgrense og løser ikke RCD-trip ved isolasjonsfeil."},{"option_text":"**Dimensjon avtrekkskanal** — fukt kommer fra dårlig ventilasjon","is_correct":false,"reason":"fukt kommer fra dårlig ventilasjon — Avtrekkskanaldimensjonering adresserer ikke elektrisk isolasjonsfeil i varmekabel — feil fagområde."}],"wrong_options":[{"option_text":"Bytt RCD til **300 mA** — da er problemet borte","is_correct":false,"reason":"da er problemet borte — Bytte RCD til 300 mA maskerer isolasjonsfeil og reduserer personvern — farlig og feil løsning."},{"option_text":"Regn **cos φ** på varmekabel — feil effektfaktor","is_correct":false,"reason":"feil effektfaktor — cos φ på varmekabel er modulgrense og løser ikke RCD-trip ved isolasjonsfeil."},{"option_text":"**Dimensjon avtrekkskanal** — fukt kommer fra dårlig ventilasjon","is_correct":false,"reason":"fukt kommer fra dårlig ventilasjon — Avtrekkskanaldimensjonering adresserer ikke elektrisk isolasjonsfeil i varmekabel — feil fagområde."}],"rule":"RCD tripper → mistenk isolasjon. Dokumenter — ikke svekk vern.","exam_strategy":{"look_for":"RCD tripper, gulvvarme på, «bytt RCD» — dokumenter isolasjonsfeil.","keywords":"stopp, dokumenter, isolasjonsfeil, mål isolasjon, ikke bytt RCD","traps":"300 mA RCD, cos φ, kanal","elimination":"Steg 1: RCD-trip → isolasjon. Steg 2: Strikk RCD-bytte og VVS. Steg 3: Velg stopp og dokumenter."},"theory":{"lesson_slug":"varme-ventilasjon/feilsoking-varme-ventilasjon","lesson_title":"Feilsøking i varme- og ventilasjonsinstallasjoner","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L5","competence_ref":"K08"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/feilsoking-varme-ventilasjon/VV17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/feilsoking-varme-ventilasjon/VV17 (VV17)';
  END IF;

  -- varme-ventilasjon/feilsoking-varme-ventilasjon/VV18
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Feilsøking stille bad-vifte: første elektriske steg er sjekke sikring, bryter og spenning — systematisk før viftebytte.

Faglig forklaring
Stille avtrekksvifte kan skyldes ingen spenning, utløst sikring, feil bryter, løs kobling eller defekt motor. Systematisk feilsøking starter med strømforsyning: sikring, bryter, spenning til motor. m³/h-måling er VVS; COP og KNX er modulgrense. Eiers syn at «luftskifte ikke trengs» endrer ikke at montøren feilsøker elektrisk når vifte er installert.

Hvorfor riktig svar er riktig
Riktig svar: sjekk sikring, bryter og spenning — systematisk før viftebytte. K05 symptom → spenning → styring. Bytte vifte uten å sjekke strømforsyning er ineffektivt og dyrt.

Praktisk montørperspektiv
Bad-vifte stille. Montøren sjekker sikring i tavle, bryter på vegg, spenning ved motor/klemme. Han finner kanskje utløst sikring eller feil bryter — ikke defekt vifte. Han måler ikke m³/h.

⚠️ Typisk eksamensfelle
Kandidater hopper til m³/h, COP eller KNX-reset når spørsmålet spør om første elektriske steg.

Forklaring av alle alternativer
• Mål **m³/h** med anemometer — elektriker-standard — elektriker-standard — m³/h med anemometer er VVS/feil modul — første steg for elektriker er strømforsyning.
• **Sjekk sikring, bryter og spenning** til motor — **systematisk** før du bytter vifte — **systematisk** før du bytter vifte — Systematisk: sikring, bryter, spenning — før viftebytte.
• **COP** på ventilasjonsaggregat må være feil — COP på ventilasjonsaggregat er modulgrense og irrelevant for enkel bad-vifte.
• **KNX-gateway** må resettes — KNX-gateway reset er modulgrense — bad-vifte har typisk enkel bryter, ikke bus.

Huskeregel
Stille vifte → sjekk strøm først. Sikring, bryter, spenning.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Stille vifte, feilsøk elektrisk, første steg — spenning før bytte.
• Ord som avslører riktig svar: sikring, bryter, spenning, systematisk, motor
• Distraktorer som ofte lurer: m³/h, COP, KNX
• Slik eliminerer du feil svar: Steg 1: Elektrisk feilsøking → strøm. Steg 2: Strikk VVS og bus. Steg 3: Velg sikring/bryter/spenning.

Teorikobling
Feilsøking i varme- og ventilasjonsinstallasjoner (varme-ventilasjon/feilsoking-varme-ventilasjon)
THEORY_VARME_VENTILASJON_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"varme-ventilasjon/feilsoking-varme-ventilasjon/VV18","sort_in_lesson":3,"question_id":"VV18","micro_lesson":{"question_focus":"Feilsøking stille bad-vifte: første elektriske steg er sjekke sikring, bryter og spenning — systematisk før viftebytte.","correct_answer":"**Sjekk sikring, bryter og spenning** til motor — **systematisk** før du bytter vifte","concept":"Stille avtrekksvifte kan skyldes ingen spenning, utløst sikring, feil bryter, løs kobling eller defekt motor. Systematisk feilsøking starter med strømforsyning: sikring, bryter, spenning til motor. m³/h-måling er VVS; COP og KNX er modulgrense. Eiers syn at «luftskifte ikke trengs» endrer ikke at montøren feilsøker elektrisk når vifte er installert.","why_correct":"Riktig svar: sjekk sikring, bryter og spenning — systematisk før viftebytte. K05 symptom → spenning → styring. Bytte vifte uten å sjekke strømforsyning er ineffektivt og dyrt.","practical":"Bad-vifte stille. Montøren sjekker sikring i tavle, bryter på vegg, spenning ved motor/klemme. Han finner kanskje utløst sikring eller feil bryter — ikke defekt vifte. Han måler ikke m³/h.","exam_trap":"Kandidater hopper til m³/h, COP eller KNX-reset når spørsmålet spør om første elektriske steg.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"Mål **m³/h** med anemometer — elektriker-standard","is_correct":false,"reason":"elektriker-standard — m³/h med anemometer er VVS/feil modul — første steg for elektriker er strømforsyning."},{"option_text":"**Sjekk sikring, bryter og spenning** til motor — **systematisk** før du bytter vifte","is_correct":true,"reason":"**systematisk** før du bytter vifte — Systematisk: sikring, bryter, spenning — før viftebytte."},{"option_text":"**COP** på ventilasjonsaggregat må være feil","is_correct":false,"reason":"COP på ventilasjonsaggregat er modulgrense og irrelevant for enkel bad-vifte."},{"option_text":"**KNX-gateway** må resettes","is_correct":false,"reason":"KNX-gateway reset er modulgrense — bad-vifte har typisk enkel bryter, ikke bus."}],"wrong_options":[{"option_text":"Mål **m³/h** med anemometer — elektriker-standard","is_correct":false,"reason":"elektriker-standard — m³/h med anemometer er VVS/feil modul — første steg for elektriker er strømforsyning."},{"option_text":"**COP** på ventilasjonsaggregat må være feil","is_correct":false,"reason":"COP på ventilasjonsaggregat er modulgrense og irrelevant for enkel bad-vifte."},{"option_text":"**KNX-gateway** må resettes","is_correct":false,"reason":"KNX-gateway reset er modulgrense — bad-vifte har typisk enkel bryter, ikke bus."}],"rule":"Stille vifte → sjekk strøm først. Sikring, bryter, spenning.","exam_strategy":{"look_for":"Stille vifte, feilsøk elektrisk, første steg — spenning før bytte.","keywords":"sikring, bryter, spenning, systematisk, motor","traps":"m³/h, COP, KNX","elimination":"Steg 1: Elektrisk feilsøking → strøm. Steg 2: Strikk VVS og bus. Steg 3: Velg sikring/bryter/spenning."},"theory":{"lesson_slug":"varme-ventilasjon/feilsoking-varme-ventilasjon","lesson_title":"Feilsøking i varme- og ventilasjonsinstallasjoner","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L5","competence_ref":"K05"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/feilsoking-varme-ventilasjon/VV18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/feilsoking-varme-ventilasjon/VV18 (VV18)';
  END IF;

  -- varme-ventilasjon/eksamen-feil-varme/VV19
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
«Hvilken påstand er feil?» — feil påstand er at elektriker dimensjonerer luftmengde i m³/h for boligaggregat.

Faglig forklaring
Varmegjenvinning reduserer varmetap via avtrekksluft — riktig prinsipp. Gulvvarme i bad krever typisk termostat med gulvføler — riktig. Balansert ventilasjon har både tilluft og avtrekk — riktig. Elektriker dimensjonerer ikke luftmengde i m³/h — det er VVS. Klassisk L6 «feil påstand»-oppgave som tester modulgrense.

Hvorfor riktig svar er riktig
Riktig svar er påstand C — den er feil. Elektriker kobler aggregat og forstår prinsipper, men m³/h-dimensjonering tilhører VVS. A, B og D er korrekte prinsipper som distraktorer hvis kandidaten leter feil.

Praktisk montørperspektiv
Montøren kobler boligaggregat og koordinerer med VVS som har dimensjonert luftmengder. Han regner ikke m³/h selv — han kjenner modulgrensen.

⚠️ Typisk eksamensfelle
Kandidater velger A, B eller D som «feil» fordi de høres «for absolutte» ut — men C er den faktisk feil påstanden om rollefordeling.

Forklaring av alle alternativer
• **Varmegjenvinning** kan redusere varmetap via **avtrekksluft** — Varmegjenvinning kan redusere varmetap via avtrekksluft — dette er riktig prinsipp, ikke feil påstand.
• **Gulvvarme** i bad krever i **typisk løsning** **termostat med gulvføler** — Gulvvarme i bad krever typisk termostat med gulvføler — riktig standardløsning, ikke feil.
• **Elektriker dimensjonerer alltid luftmengde i m³/h** for **boligaggregat** — Feil påstand: elektriker dimensjonerer m³/h — det er VVS.
• **Balansert ventilasjon** har **både tilluft og avtrekk** — Balansert ventilasjon har både tilluft og avtrekk — korrekt definisjon, ikke feil påstand.

Huskeregel
m³/h = VVS. Elektriker kobler — dimensjonerer ikke luftmengde.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: «Hvilken påstand er feil?» — modulgrense m³/h og rollefordeling.
• Ord som avslører riktig svar: feil påstand, m³/h, VVS, elektriker kobler
• Distraktorer som ofte lurer: velge riktig prinsipp som «feil» fordi det høres absolutt ut
• Slik eliminerer du feil svar: Steg 1: Les alle fire. Steg 2: Hvilken bryter modulgrense? m³/h = VVS. Steg 3: Velg påstanden om at elektriker dimensjonerer alltid luftmengde i m³/h for boligaggregat.

Teorikobling
Typiske eksamensoppgaver og feil (varme-ventilasjon/eksamen-feil-varme)
THEORY_VARME_VENTILASJON_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/eksamen-feil-varme/VV19","sort_in_lesson":1,"question_id":"VV19","micro_lesson":{"question_focus":"«Hvilken påstand er feil?» — feil påstand er at elektriker dimensjonerer luftmengde i m³/h for boligaggregat.","correct_answer":"**Elektriker dimensjonerer alltid luftmengde i m³/h** for **boligaggregat**","concept":"Varmegjenvinning reduserer varmetap via avtrekksluft — riktig prinsipp. Gulvvarme i bad krever typisk termostat med gulvføler — riktig. Balansert ventilasjon har både tilluft og avtrekk — riktig. Elektriker dimensjonerer ikke luftmengde i m³/h — det er VVS. Klassisk L6 «feil påstand»-oppgave som tester modulgrense.","why_correct":"Riktig svar er påstand C — den er feil. Elektriker kobler aggregat og forstår prinsipper, men m³/h-dimensjonering tilhører VVS. A, B og D er korrekte prinsipper som distraktorer hvis kandidaten leter feil.","practical":"Montøren kobler boligaggregat og koordinerer med VVS som har dimensjonert luftmengder. Han regner ikke m³/h selv — han kjenner modulgrensen.","exam_trap":"Kandidater velger A, B eller D som «feil» fordi de høres «for absolutte» ut — men C er den faktisk feil påstanden om rollefordeling.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**Varmegjenvinning** kan redusere varmetap via **avtrekksluft**","is_correct":false,"reason":"Varmegjenvinning kan redusere varmetap via avtrekksluft — dette er riktig prinsipp, ikke feil påstand."},{"option_text":"**Gulvvarme** i bad krever i **typisk løsning** **termostat med gulvføler**","is_correct":false,"reason":"Gulvvarme i bad krever typisk termostat med gulvføler — riktig standardløsning, ikke feil."},{"option_text":"**Elektriker dimensjonerer alltid luftmengde i m³/h** for **boligaggregat**","is_correct":true,"reason":"Feil påstand: elektriker dimensjonerer m³/h — det er VVS."},{"option_text":"**Balansert ventilasjon** har **både tilluft og avtrekk**","is_correct":false,"reason":"Balansert ventilasjon har både tilluft og avtrekk — korrekt definisjon, ikke feil påstand."}],"wrong_options":[{"option_text":"**Varmegjenvinning** kan redusere varmetap via **avtrekksluft**","is_correct":false,"reason":"Varmegjenvinning kan redusere varmetap via avtrekksluft — dette er riktig prinsipp, ikke feil påstand."},{"option_text":"**Gulvvarme** i bad krever i **typisk løsning** **termostat med gulvføler**","is_correct":false,"reason":"Gulvvarme i bad krever typisk termostat med gulvføler — riktig standardløsning, ikke feil."},{"option_text":"**Balansert ventilasjon** har **både tilluft og avtrekk**","is_correct":false,"reason":"Balansert ventilasjon har både tilluft og avtrekk — korrekt definisjon, ikke feil påstand."}],"rule":"m³/h = VVS. Elektriker kobler — dimensjonerer ikke luftmengde.","exam_strategy":{"look_for":"«Hvilken påstand er feil?» — modulgrense m³/h og rollefordeling.","keywords":"feil påstand, m³/h, VVS, elektriker kobler","traps":"velge riktig prinsipp som «feil» fordi det høres absolutt ut","elimination":"Steg 1: Les alle fire. Steg 2: Hvilken bryter modulgrense? m³/h = VVS. Steg 3: Velg påstanden om at elektriker dimensjonerer alltid luftmengde i m³/h for boligaggregat."},"theory":{"lesson_slug":"varme-ventilasjon/eksamen-feil-varme","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L6","competence_ref":"K06"},"inverted_question":true}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/eksamen-feil-varme/VV19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/eksamen-feil-varme/VV19 (VV19)';
  END IF;

  -- varme-ventilasjon/eksamen-feil-varme/VV20
  UPDATE public.questions q
  SET
    explanation = 'Spørsmål
Integrert bad-scenario: gulvvarme, avtrekksvifte, gulvføler — best K06-tiltak uten regning er tidsprogram på gulvvarme og vifte ved behov, ikke max drift 24/7.

Faglig forklaring
Lavt forbruk og godt inneklima krever smart drift: gulvvarme med tidsprogram (ikke max 24/7), avtrekksvifte ved fukt/behov (ikke konstant). Termostat med gulvføler regulerer temp; tidsprogram reduserer unødvendige timer. KNX, kanalberegning og varmepumpe-COP er modulgrense-distraktorer. Integrert L6-scenario binder L2–L5-prinsipper.

Hvorfor riktig svar er riktig
Riktig svar: tidsprogram på gulvvarme + avtrekksvifte ved behov/fukt — ikke max drift 24/7. K06 energiøkonomi og inneklima uten regning. Dokumentasjon (K08) ved utførelse er god praksis, men MCQ-fasit peker på driftstiltak.

Praktisk montørperspektiv
Montøren setter tidsprogram på gulvvarme (senk natt), kobler vifte med fukt- eller tidsstyring, justerer gulvføler. Eier får lavere forbruk og mindre fukt — uten KNX eller kanalberegning.

⚠️ Typisk eksamensfelle
Kandidater velger KNX, kanal 160 mm eller varmepumpe COP — alle modulgrense når spørsmålet spør om best K06-tiltak for integrert bad.

Forklaring av alle alternativer
• **KNX-programmering** er påkrevd — KNX-programmering er ikke påkrevd — modulgrense. Enkel tidsprogram og fuktstyring er pensum.
• **Regn kanal 160 mm** og trykkfall — Kanal 160 mm og trykkfall er VVS — ikke K06-tiltak for elektriker i integrert bad-scenario.
• **Varmepumpe COP 3,5** før panelovn — Varmepumpe COP er modulgrense — scenarioet har gulvvarme og avtrekksvifte, ikke varmepumpevalg.
• **Tidsprogram på gulvvarme** + **avtrekksvifte ved behov/fukt** — ikke **max drift 24/7** — ikke **max drift 24/7** — Tidsprogram gulvvarme + vifte ved behov — K06 uten max drift 24/7.

Huskeregel
Bad: tidsprogram varme + vifte ved fukt. Ikke max 24/7.

Hvordan tenke på prøven
• Hva kandidaten bør se etter: Integrert bad, lavt forbruk, inneklima — tidsprogram og behovsstyring.
• Ord som avslører riktig svar: tidsprogram, avtrekksvifte, fukt, ikke max 24/7, K06
• Distraktorer som ofte lurer: KNX, kanal, varmepumpe COP
• Slik eliminerer du feil svar: Steg 1: K06 uten regning → styring. Steg 2: Strikk KNX, kanal, COP. Steg 3: Velg tidsprogram + vifte ved behov.

Teorikobling
Typiske eksamensoppgaver og feil (varme-ventilasjon/eksamen-feil-varme)
THEORY_VARME_VENTILASJON_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"varme-ventilasjon","content_version":"1.0.2","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"varme-ventilasjon/eksamen-feil-varme/VV20","sort_in_lesson":2,"question_id":"VV20","micro_lesson":{"question_focus":"Integrert bad-scenario: gulvvarme, avtrekksvifte, gulvføler — best K06-tiltak uten regning er tidsprogram på gulvvarme og vifte ved behov, ikke max drift 24/7.","correct_answer":"**Tidsprogram på gulvvarme** + **avtrekksvifte ved behov/fukt** — ikke **max drift 24/7**","concept":"Lavt forbruk og godt inneklima krever smart drift: gulvvarme med tidsprogram (ikke max 24/7), avtrekksvifte ved fukt/behov (ikke konstant). Termostat med gulvføler regulerer temp; tidsprogram reduserer unødvendige timer. KNX, kanalberegning og varmepumpe-COP er modulgrense-distraktorer. Integrert L6-scenario binder L2–L5-prinsipper.","why_correct":"Riktig svar: tidsprogram på gulvvarme + avtrekksvifte ved behov/fukt — ikke max drift 24/7. K06 energiøkonomi og inneklima uten regning. Dokumentasjon (K08) ved utførelse er god praksis, men MCQ-fasit peker på driftstiltak.","practical":"Montøren setter tidsprogram på gulvvarme (senk natt), kobler vifte med fukt- eller tidsstyring, justerer gulvføler. Eier får lavere forbruk og mindre fukt — uten KNX eller kanalberegning.","exam_trap":"Kandidater velger KNX, kanal 160 mm eller varmepumpe COP — alle modulgrense når spørsmålet spør om best K06-tiltak for integrert bad.","options_section_title":"Forklaring av alle alternativer","all_options":[{"option_text":"**KNX-programmering** er påkrevd","is_correct":false,"reason":"KNX-programmering er ikke påkrevd — modulgrense. Enkel tidsprogram og fuktstyring er pensum."},{"option_text":"**Regn kanal 160 mm** og trykkfall","is_correct":false,"reason":"Kanal 160 mm og trykkfall er VVS — ikke K06-tiltak for elektriker i integrert bad-scenario."},{"option_text":"**Varmepumpe COP 3,5** før panelovn","is_correct":false,"reason":"Varmepumpe COP er modulgrense — scenarioet har gulvvarme og avtrekksvifte, ikke varmepumpevalg."},{"option_text":"**Tidsprogram på gulvvarme** + **avtrekksvifte ved behov/fukt** — ikke **max drift 24/7**","is_correct":true,"reason":"ikke **max drift 24/7** — Tidsprogram gulvvarme + vifte ved behov — K06 uten max drift 24/7."}],"wrong_options":[{"option_text":"**KNX-programmering** er påkrevd","is_correct":false,"reason":"KNX-programmering er ikke påkrevd — modulgrense. Enkel tidsprogram og fuktstyring er pensum."},{"option_text":"**Regn kanal 160 mm** og trykkfall","is_correct":false,"reason":"Kanal 160 mm og trykkfall er VVS — ikke K06-tiltak for elektriker i integrert bad-scenario."},{"option_text":"**Varmepumpe COP 3,5** før panelovn","is_correct":false,"reason":"Varmepumpe COP er modulgrense — scenarioet har gulvvarme og avtrekksvifte, ikke varmepumpevalg."}],"rule":"Bad: tidsprogram varme + vifte ved fukt. Ikke max 24/7.","exam_strategy":{"look_for":"Integrert bad, lavt forbruk, inneklima — tidsprogram og behovsstyring.","keywords":"tidsprogram, avtrekksvifte, fukt, ikke max 24/7, K06","traps":"KNX, kanal, varmepumpe COP","elimination":"Steg 1: K06 uten regning → styring. Steg 2: Strikk KNX, kanal, COP. Steg 3: Velg tidsprogram + vifte ved behov."},"theory":{"lesson_slug":"varme-ventilasjon/eksamen-feil-varme","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VARME_VENTILASJON_PHASE2.md § L6","competence_ref":"K06"},"inverted_question":false}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'varme-ventilasjon/eksamen-feil-varme/VV20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key varme-ventilasjon/eksamen-feil-varme/VV20 (VV20)';
  END IF;

  IF total_updated <> 20 THEN
    RAISE WARNING 'Expected 20 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'varme-ventilasjon'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 20

SELECT COUNT(*) AS explanation_v2
FROM public.questions
WHERE metadata->>'explanation_version' = '2.0.0'
  AND metadata->>'module_slug' = 'varme-ventilasjon';
-- Expected: 20