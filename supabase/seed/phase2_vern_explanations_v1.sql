-- Phase 2 Vern micro-lesson explanations v1.0.0
-- Run AFTER phase2_vern_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_VERN_V2.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_vern_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- vern-selektivitet/vern-typer/V01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Velg **B** med riktig In etter Ib og Iz — C uten innrush-behov gir **senere magnetisk utløsning** ved samme If enn B

Hvorfor riktig svar er riktig
Belysningskurs med LED og stikk i soverom har moderat innrush — typisk boliglast uten dokumentert høy startstrøm. Karakteristikk B gir lavere magnetisk terskel (Im) enn C ved samme In, og utløser derfor raskere ved kortslutning. C20 «fordi det er mer robust» er feil forståelse: C er tilpasset innrush, ikke generelt «sterkere vern». Riktig prosedyre er B med In etter Ib og Iz ≥ In ≥ Ib.

Hva konseptet betyr
MCB-karakteristikker B, C og D beskriver magnetisk utløseterskel Im — ikke «kvalitet» på vernet. B: typisk 3–5 × In, bolig/generell last. C: 5–10 × In, moderat innrush. D: 10–20 × In, høy innrush (motor, transformator). Ved samme In og samme feilstrøm utløser høyere karakteristikk senere magnetisk — det er en avveining mellom nuisance tripping og kortslutningsbeskyttelse, ikke «bedre/dårligere» generelt.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer ny belysningskurs: beregner Ib etter planlagt last, velger kabel og In slik at Iz ≥ In ≥ Ib, og setter B16 (eller tilsvarende) — ikke C20 fordi kollegaen «alltid bruker C». Ved kortslutning i stikk skal vernet utløse raskt; unødvendig C kan gi tregere magnetisk utløsning og økt kabelrisiko.

⚠️ Typisk eksamensfelle
«C er mer robust enn B» er den vanligste distraktoren. Kandidater tror høyere karakteristikk = bedre beskyttelse — tvert imot kan C på ren boliglast gi senere kortslutningsutløsning. «D20 er standard bolig» og «karakteristikk er valgfritt» er også klassiske feil.

Hvorfor de andre svarene er feil
• C20 er alltid bedre — høyere In gir bedre beskyttelse — C20 er ikke «alltid bedre» — høyere In uten kabelkontroll bryter Iz ≥ In ≥ Ib, og C uten innrush-behov gir senere magnetisk utløsning. «Mer robust» forveksles med «tryggere generelt».
• D20 er standard boligvern når man er usikker — D20 er ikke standard boligvern — D er for høy innrush (motor, kompressor). På vanlig stikk/belysning er B normalt riktig; D gir for treg kortslutningsutløsning uten behov.
• Karakteristikk er valgfritt så lenge In ≥ Ib — Karakteristikk er ikke valgfritt — B/C/D avgjør når vernet utløser magnetisk vs. tåler startstrøm. In ≥ Ib alene er ikke nok; hele kjeden In, Iz, Ib og karakteristikk må koordineres.

Huskeregel
Bolig uten innrush → B. C/D kun ved dokumentert startstrøm. C ≠ «sterkere vern».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der kollega foreslår C eller D «for sikkerhet» på vanlig boliglast. Kandidaten skal velge B med riktig In og forklare at C gir senere magnetisk utløsning uten innrush-behov.
• Ord som avslører riktig svar: «LED og stikk», «moderat innrush», «B med riktig In», «senere magnetisk utløsning» og «Iz ≥ In ≥ Ib» peker mot riktig svar.
• Distraktorer som ofte lurer: «C mer robust» og «høyere In = bedre beskyttelse» er hovedfeller. D som «standard bolig» og «karakteristikk valgfritt» frister usikre kandidater.
• Slik eliminerer du feil svar: Steg 1: Vanlig boliglast uten spesiell innrush → B. Steg 2: Strikk «C alltid bedre» og D-standard. Steg 3: Strikk «karakteristikk valgfritt». Steg 4: Velg B + koordinering.

Teorikobling
Overstrømsvern — typer og karakteristikker (vern-selektivitet/vern-typer)
THEORY_VERN_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V01","sort_in_lesson":1,"question_id":"V01","micro_lesson":{"correct_answer":"Velg **B** med riktig In etter Ib og Iz — C uten innrush-behov gir **senere magnetisk utløsning** ved samme If enn B","why_correct":"Belysningskurs med LED og stikk i soverom har moderat innrush — typisk boliglast uten dokumentert høy startstrøm. Karakteristikk B gir lavere magnetisk terskel (Im) enn C ved samme In, og utløser derfor raskere ved kortslutning. C20 «fordi det er mer robust» er feil forståelse: C er tilpasset innrush, ikke generelt «sterkere vern». Riktig prosedyre er B med In etter Ib og Iz ≥ In ≥ Ib.","concept":"MCB-karakteristikker B, C og D beskriver magnetisk utløseterskel Im — ikke «kvalitet» på vernet. B: typisk 3–5 × In, bolig/generell last. C: 5–10 × In, moderat innrush. D: 10–20 × In, høy innrush (motor, transformator). Ved samme In og samme feilstrøm utløser høyere karakteristikk senere magnetisk — det er en avveining mellom nuisance tripping og kortslutningsbeskyttelse, ikke «bedre/dårligere» generelt.","practical":"Montøren dimensjonerer ny belysningskurs: beregner Ib etter planlagt last, velger kabel og In slik at Iz ≥ In ≥ Ib, og setter B16 (eller tilsvarende) — ikke C20 fordi kollegaen «alltid bruker C». Ved kortslutning i stikk skal vernet utløse raskt; unødvendig C kan gi tregere magnetisk utløsning og økt kabelrisiko.","exam_trap":"«C er mer robust enn B» er den vanligste distraktoren. Kandidater tror høyere karakteristikk = bedre beskyttelse — tvert imot kan C på ren boliglast gi senere kortslutningsutløsning. «D20 er standard bolig» og «karakteristikk er valgfritt» er også klassiske feil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"C20 er alltid bedre — høyere In gir bedre beskyttelse","reason":"C20 er ikke «alltid bedre» — høyere In uten kabelkontroll bryter Iz ≥ In ≥ Ib, og C uten innrush-behov gir senere magnetisk utløsning. «Mer robust» forveksles med «tryggere generelt»."},{"option_text":"D20 er standard boligvern når man er usikker","reason":"D20 er ikke standard boligvern — D er for høy innrush (motor, kompressor). På vanlig stikk/belysning er B normalt riktig; D gir for treg kortslutningsutløsning uten behov."},{"option_text":"Karakteristikk er valgfritt så lenge In ≥ Ib","reason":"Karakteristikk er ikke valgfritt — B/C/D avgjør når vernet utløser magnetisk vs. tåler startstrøm. In ≥ Ib alene er ikke nok; hele kjeden In, Iz, Ib og karakteristikk må koordineres."}],"rule":"Bolig uten innrush → B. C/D kun ved dokumentert startstrøm. C ≠ «sterkere vern».","exam_strategy":{"look_for":"Scenario der kollega foreslår C eller D «for sikkerhet» på vanlig boliglast. Kandidaten skal velge B med riktig In og forklare at C gir senere magnetisk utløsning uten innrush-behov.","keywords":"«LED og stikk», «moderat innrush», «B med riktig In», «senere magnetisk utløsning» og «Iz ≥ In ≥ Ib» peker mot riktig svar.","traps":"«C mer robust» og «høyere In = bedre beskyttelse» er hovedfeller. D som «standard bolig» og «karakteristikk valgfritt» frister usikre kandidater.","elimination":"Steg 1: Vanlig boliglast uten spesiell innrush → B. Steg 2: Strikk «C alltid bedre» og D-standard. Steg 3: Strikk «karakteristikk valgfritt». Steg 4: Velg B + koordinering."},"theory":{"lesson_slug":"vern-selektivitet/vern-typer","lesson_title":"Overstrømsvern — typer og karakteristikker","theory_ref":"THEORY_VERN_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-typer/V01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-typer/V01 (V01)';
  END IF;

  -- vern-selektivitet/vern-typer/V02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Vurder **C** eller **D** etter produsent og last — ikke bare øke In uten Iz ≥ In ≥ Ib

Hvorfor riktig svar er riktig
Kompressor med startstrøm 7 × In kan utløse B-vern ved hver oppstart fordi B har lav magnetisk terskel (Im typisk 3–5 × In). Løsningen er riktig karakteristikk — C eller D etter produsent og last — ikke blindt større In uten å sjekke Iz ≥ In ≥ Ib. Å skru opp til B25 uten kabelkontroll kan gi In > Iz og ubeskyttet kabel ved overlast.

Hva konseptet betyr
Inrush og startstrøm krever høyere karakteristikk (C/D), ikke nødvendigvis høyere In. B16 som løser ved oppstart signaliserer at Im er for lav for startstrømmen — ikke at In er for lavt for drift. Karakteristikkendring (B → C/D) øker terskel for magnetisk utløsning ved kortvarig start uten å øke In. Blind In-økning uten Iz-sjekk er klassisk eksamensfelle fra L2.

Praktisk eksempel fra elektrikerfaget
Eier klager på at B16 løser ved kompressor-oppstart. Montøren leser merkeplate (7 × In), sjekker Ib og Iz på kabel, og vurderer C16 eller D16 etter produsent — ikke B25 «for margin». Han dokumenterer at 21 ≥ 16 ≥ Ib (typisk 2,5 mm²) fortsatt gjelder etter endring.

⚠️ Typisk eksamensfelle
«Skru opp In» er den vanligste feilresponsen på nuisance tripping. Kandidater glemmer karakteristikk og kabelkoordinering — de velger B25 uten Iz-sjekk eller D «på alt».

Hvorfor de andre svarene er feil
• Skru opp til B25 uten kabelkontroll — B25 uten kabelkontroll ignorerer Iz ≥ In ≥ Ib. Større In løser kanskje tripping, men In > Iz gir ubeskyttet kabel ved overlast — hovedfeil på eksamen.
• Bytt til D «for sikkerhets skyld» på all boliglast — D på all boliglast er feil generalisering. D er for svært høy innrush — vanlig stikk og belysning skal ha B. Motor/kompressor vurderes individuelt.
• Fjern vernet — kompressor har egen beskyttelse — Å fjerne vernet er ulovlig og farlig — «intern motorvern» erstatter ikke kursvern og kabelbeskyttelse. Vern skal koordineres med kabel, ikke fjernes.

Huskeregel
Tripping ved oppstart → vurder C/D, ikke bare større In. Alltid Iz ≥ In ≥ Ib.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Motorscenario med høy startstrøm og B-vern som løser ved oppstart. Kandidaten skal velge karakteristikkendring (C/D) med fortsatt kabelkoordinering.
• Ord som avslører riktig svar: «7 × In», «startstrøm», «C eller D etter produsent», «ikke bare øke In» og «Iz ≥ In ≥ Ib» er fasitmarkører.
• Distraktorer som ofte lurer: «Skru opp til B25» er hovedfellen. «D på all boliglast» og «fjern vernet» er absurde distraktorer som tester panikk.
• Slik eliminerer du feil svar: Steg 1: Startstrøm-problem → karakteristikk, ikke bare In. Steg 2: Strikk blind In-økning. Steg 3: Strikk D på alt og fjern vern. Steg 4: Velg C/D med kabelkontroll.

Teorikobling
Overstrømsvern — typer og karakteristikker (vern-selektivitet/vern-typer)
THEORY_VERN_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V02","sort_in_lesson":2,"question_id":"V02","micro_lesson":{"correct_answer":"Vurder **C** eller **D** etter produsent og last — ikke bare øke In uten Iz ≥ In ≥ Ib","why_correct":"Kompressor med startstrøm 7 × In kan utløse B-vern ved hver oppstart fordi B har lav magnetisk terskel (Im typisk 3–5 × In). Løsningen er riktig karakteristikk — C eller D etter produsent og last — ikke blindt større In uten å sjekke Iz ≥ In ≥ Ib. Å skru opp til B25 uten kabelkontroll kan gi In > Iz og ubeskyttet kabel ved overlast.","concept":"Inrush og startstrøm krever høyere karakteristikk (C/D), ikke nødvendigvis høyere In. B16 som løser ved oppstart signaliserer at Im er for lav for startstrømmen — ikke at In er for lavt for drift. Karakteristikkendring (B → C/D) øker terskel for magnetisk utløsning ved kortvarig start uten å øke In. Blind In-økning uten Iz-sjekk er klassisk eksamensfelle fra L2.","practical":"Eier klager på at B16 løser ved kompressor-oppstart. Montøren leser merkeplate (7 × In), sjekker Ib og Iz på kabel, og vurderer C16 eller D16 etter produsent — ikke B25 «for margin». Han dokumenterer at 21 ≥ 16 ≥ Ib (typisk 2,5 mm²) fortsatt gjelder etter endring.","exam_trap":"«Skru opp In» er den vanligste feilresponsen på nuisance tripping. Kandidater glemmer karakteristikk og kabelkoordinering — de velger B25 uten Iz-sjekk eller D «på alt».","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Skru opp til B25 uten kabelkontroll","reason":"B25 uten kabelkontroll ignorerer Iz ≥ In ≥ Ib. Større In løser kanskje tripping, men In > Iz gir ubeskyttet kabel ved overlast — hovedfeil på eksamen."},{"option_text":"Bytt til D «for sikkerhets skyld» på all boliglast","reason":"D på all boliglast er feil generalisering. D er for svært høy innrush — vanlig stikk og belysning skal ha B. Motor/kompressor vurderes individuelt."},{"option_text":"Fjern vernet — kompressor har egen beskyttelse","reason":"Å fjerne vernet er ulovlig og farlig — «intern motorvern» erstatter ikke kursvern og kabelbeskyttelse. Vern skal koordineres med kabel, ikke fjernes."}],"rule":"Tripping ved oppstart → vurder C/D, ikke bare større In. Alltid Iz ≥ In ≥ Ib.","exam_strategy":{"look_for":"Motorscenario med høy startstrøm og B-vern som løser ved oppstart. Kandidaten skal velge karakteristikkendring (C/D) med fortsatt kabelkoordinering.","keywords":"«7 × In», «startstrøm», «C eller D etter produsent», «ikke bare øke In» og «Iz ≥ In ≥ Ib» er fasitmarkører.","traps":"«Skru opp til B25» er hovedfellen. «D på all boliglast» og «fjern vernet» er absurde distraktorer som tester panikk.","elimination":"Steg 1: Startstrøm-problem → karakteristikk, ikke bare In. Steg 2: Strikk blind In-økning. Steg 3: Strikk D på alt og fjern vern. Steg 4: Velg C/D med kabelkontroll."},"theory":{"lesson_slug":"vern-selektivitet/vern-typer","lesson_title":"Overstrømsvern — typer og karakteristikker","theory_ref":"THEORY_VERN_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-typer/V02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-typer/V02 (V02)';
  END IF;

  -- vern-selektivitet/vern-typer/V03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Magnetisk utløseterskel — typisk 3–5 × In for B, høyere for C/D

Hvorfor riktig svar er riktig
Im er automatsikringens magnetiske utløseterskel — den avgjør når vernet utløser ved kortslutning (svært høy feilstrøm). Typisk 3–5 × In for B, høyere for C og D. Dette skilles fra Ik, som er kortslutningsstrømmen i anlegget ved feilpunktet — et anleggsbegrep, ikke vernparameter. På ELE3030 mister mange poeng fordi de bytter om Im og Ik i scenarioer om kortslutning og selektivitet.

Hva konseptet betyr
Symbolskille er kjernestoff ELE3030: In = nominell strøm (merking B16 → 16 A). Im = magnetisk utløser (kortslutning). Irn = termisk område (overlast). Ik = kortslutningsstrøm i installasjonen. Kandidater forveksler ofte Im og Ik — spørsmålet tester presis terminologi fra L1. Ib er belastning, Iz er kabel — ikke vernparametre. Karakteristikk B/C/D endrer Im-multiplikatoren, ikke In.

Praktisk eksempel fra elektrikerfaget
Montøren leser merking B16 og vet at magnetisk utløsning skjer typisk ved 48–80 A (3–5 × 16). Ved kortslutning i stikk måler han Ik med loop-tester — det er anleggets feilstrøm, ikke vernets Im. Dimensjonering: Ik ved kursfeil må nå gruppevernets Im for selektiv utløsning (L3).

⚠️ Typisk eksamensfelle
«Im = kortslutningsstrøm i anlegget» er den vanligste feilen — det er Ik. «Im = kabelens Iz» og «Im = belastning Ib» forveksler vern- og anleggssymboler.

Hvorfor de andre svarene er feil
• Kortslutningsstrøm i anlegget ved feilpunktet — Kortslutningsstrøm i anlegget er Ik — ikke Im. Im er vernets egen terskel for magnetisk utløsning, definert av karakteristikk og In. Denne distraktoren frister fordi spørsmålet handler om kortslutning.
• Kabelens strømtålighet etter tabell — Kabelens strømtålighet er Iz — tabellverdi etter installasjonsforhold. Im er vernparameter, ikke kabelparameter. Dimensjonering og vernutløsning er separate steg i kjeden.
• Belastningens driftsstrøm — Belastningens driftsstrøm er Ib — normal drift, ikke kortslutning. Im gjelder magnetisk utløser ved svært høy feilstrøm, typisk hundrevis av ampere.

Huskeregel
Im = vernets magnetiske terskel. Ik = anleggets kortslutningsstrøm. Ikke bytt symboler.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rent konseptspørsmål om hva Im betyr på MCB. Kandidaten skal skille Im (vern) fra Ik (anlegg), Ib (last) og Iz (kabel).
• Ord som avslører riktig svar: «magnetisk utløseterskel», «3–5 × In for B», «kortslutning» peker mot Im. «Kortslutningsstrøm i anlegget» peker feilaktig mot Ik.
• Distraktorer som ofte lurer: Ik og Im høres like ut — hovedfelle. Iz og Ib er også distraktorer som tester symbolforståelse.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet handler om vernparameter → Im. Steg 2: Strikk Ik (anlegg). Steg 3: Strikk Iz og Ib. Steg 4: Velg magnetisk utløseterskel.

Teorikobling
Overstrømsvern — typer og karakteristikker (vern-selektivitet/vern-typer)
THEORY_VERN_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V03","sort_in_lesson":3,"question_id":"V03","micro_lesson":{"correct_answer":"Magnetisk utløseterskel — typisk 3–5 × In for B, høyere for C/D","why_correct":"Im er automatsikringens magnetiske utløseterskel — den avgjør når vernet utløser ved kortslutning (svært høy feilstrøm). Typisk 3–5 × In for B, høyere for C og D. Dette skilles fra Ik, som er kortslutningsstrømmen i anlegget ved feilpunktet — et anleggsbegrep, ikke vernparameter. På ELE3030 mister mange poeng fordi de bytter om Im og Ik i scenarioer om kortslutning og selektivitet.","concept":"Symbolskille er kjernestoff ELE3030: In = nominell strøm (merking B16 → 16 A). Im = magnetisk utløser (kortslutning). Irn = termisk område (overlast). Ik = kortslutningsstrøm i installasjonen. Kandidater forveksler ofte Im og Ik — spørsmålet tester presis terminologi fra L1. Ib er belastning, Iz er kabel — ikke vernparametre. Karakteristikk B/C/D endrer Im-multiplikatoren, ikke In.","practical":"Montøren leser merking B16 og vet at magnetisk utløsning skjer typisk ved 48–80 A (3–5 × 16). Ved kortslutning i stikk måler han Ik med loop-tester — det er anleggets feilstrøm, ikke vernets Im. Dimensjonering: Ik ved kursfeil må nå gruppevernets Im for selektiv utløsning (L3).","exam_trap":"«Im = kortslutningsstrøm i anlegget» er den vanligste feilen — det er Ik. «Im = kabelens Iz» og «Im = belastning Ib» forveksler vern- og anleggssymboler.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kortslutningsstrøm i anlegget ved feilpunktet","reason":"Kortslutningsstrøm i anlegget er Ik — ikke Im. Im er vernets egen terskel for magnetisk utløsning, definert av karakteristikk og In. Denne distraktoren frister fordi spørsmålet handler om kortslutning."},{"option_text":"Kabelens strømtålighet etter tabell","reason":"Kabelens strømtålighet er Iz — tabellverdi etter installasjonsforhold. Im er vernparameter, ikke kabelparameter. Dimensjonering og vernutløsning er separate steg i kjeden."},{"option_text":"Belastningens driftsstrøm","reason":"Belastningens driftsstrøm er Ib — normal drift, ikke kortslutning. Im gjelder magnetisk utløser ved svært høy feilstrøm, typisk hundrevis av ampere."}],"rule":"Im = vernets magnetiske terskel. Ik = anleggets kortslutningsstrøm. Ikke bytt symboler.","exam_strategy":{"look_for":"Rent konseptspørsmål om hva Im betyr på MCB. Kandidaten skal skille Im (vern) fra Ik (anlegg), Ib (last) og Iz (kabel).","keywords":"«magnetisk utløseterskel», «3–5 × In for B», «kortslutning» peker mot Im. «Kortslutningsstrøm i anlegget» peker feilaktig mot Ik.","traps":"Ik og Im høres like ut — hovedfelle. Iz og Ib er også distraktorer som tester symbolforståelse.","elimination":"Steg 1: Spørsmålet handler om vernparameter → Im. Steg 2: Strikk Ik (anlegg). Steg 3: Strikk Iz og Ib. Steg 4: Velg magnetisk utløseterskel."},"theory":{"lesson_slug":"vern-selektivitet/vern-typer","lesson_title":"Overstrømsvern — typer og karakteristikker","theory_ref":"THEORY_VERN_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-typer/V03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-typer/V03 (V03)';
  END IF;

  -- vern-selektivitet/vern-typer/V04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Tregere magnetisk utløsning — kabel kan skades før vern utløser

Hvorfor riktig svar er riktig
D10 på vanlig stikkontaktkurs uten spesiell innrush gir høyest magnetisk terskel (Im typisk 10–20 × In). Ved kortslutning utløser D senere enn B — kabelen kan ta skade (overoppheting) før vernet kobler ut. Bolig = typisk B når ikke dokumentert innrush. D er for transformator, stor motor og kompressor — ikke stue-stikk.

Hva konseptet betyr
Kortslutningsbeskyttelse krever rask magnetisk utløsning. Høyere karakteristikk = høyere Im = tregere utløsning ved samme If. D10 tåler 100–200 A før magnetisk utløsning — lang tid med høy feilstrøm skader kabel og kan gi brann. «D for ekstra sikkerhet» er motsatt sannhet — det er mer toleranse for startstrøm, ikke bedre kortslutningsvern.

Praktisk eksempel fra elektrikerfaget
Montøren monterer stue-stikk med D10 «for sikkerhet». Ved kortslutning i stikkontakt merker han at vernet er tregt — kabel isolasjon lukter brent. Riktig valg hadde vært B16 (eller tilsvarende) etter Ib og Iz. D reserveres til kurser med dokumentert høy innrush.

⚠️ Typisk eksamensfelle
«D løser for raskt» og «D kan ikke brukes i bolig» er feil retning. Hovedrisiko er treg magnetisk utløsning — kabel skades før vern. «D10 har for lav In» forveksler In med karakteristikk.

Hvorfor de andre svarene er feil
• Vernet løser for raskt og gir nuisance tripping — D løser ikke for raskt — tvert imot for sent ved kortslutning uten innrush-behov. Nuisance tripping er B/C-problem ved oppstart, ikke D på stikk.
• D10 har for lav In til stikkontakter — D10 har ikke «for lav In» til stikk — problemet er karakteristikk D gir for høy Im, ikke at 10 A er for lite som In (dimensjoneres etter Ib).
• D-vern kan ikke brukes i bolig i det hele tatt — D-vern kan brukes i bolig der det er behov (motor, kompressor) — men ikke som standard på vanlig stikk uten innrush. Absolutt forbud er feil distraktor.

Huskeregel
Vanlig stikk uten innrush → B. D = treg kortslutningsutløsning uten behov = kabelrisiko.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med D-vern på vanlig stikk/belysning uten innrush. Kandidaten skal identifisere treg magnetisk utløsning og kabelrisiko ved kortslutning.
• Ord som avslører riktig svar: «D10 stikkontakt», «uten spesiell innrush», «tregere magnetisk utløsning», «kabel kan skades» er fasitmarkører.
• Distraktorer som ofte lurer: «Løser for raskt» snur risikoen. «For lav In» og «D forbudt i bolig» er distraktorer som avleder fra karakteristikk-logikk.
• Slik eliminerer du feil svar: Steg 1: D uten innrush → sen kortslutningsutløsning. Steg 2: Strikk «for raskt» og In-argument. Steg 3: Strikk absolutt boligforbud. Steg 4: Velg treg utløsning + kabelskade.

Teorikobling
Overstrømsvern — typer og karakteristikker (vern-selektivitet/vern-typer)
THEORY_VERN_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V04","sort_in_lesson":4,"question_id":"V04","micro_lesson":{"correct_answer":"Tregere magnetisk utløsning — kabel kan skades før vern utløser","why_correct":"D10 på vanlig stikkontaktkurs uten spesiell innrush gir høyest magnetisk terskel (Im typisk 10–20 × In). Ved kortslutning utløser D senere enn B — kabelen kan ta skade (overoppheting) før vernet kobler ut. Bolig = typisk B når ikke dokumentert innrush. D er for transformator, stor motor og kompressor — ikke stue-stikk.","concept":"Kortslutningsbeskyttelse krever rask magnetisk utløsning. Høyere karakteristikk = høyere Im = tregere utløsning ved samme If. D10 tåler 100–200 A før magnetisk utløsning — lang tid med høy feilstrøm skader kabel og kan gi brann. «D for ekstra sikkerhet» er motsatt sannhet — det er mer toleranse for startstrøm, ikke bedre kortslutningsvern.","practical":"Montøren monterer stue-stikk med D10 «for sikkerhet». Ved kortslutning i stikkontakt merker han at vernet er tregt — kabel isolasjon lukter brent. Riktig valg hadde vært B16 (eller tilsvarende) etter Ib og Iz. D reserveres til kurser med dokumentert høy innrush.","exam_trap":"«D løser for raskt» og «D kan ikke brukes i bolig» er feil retning. Hovedrisiko er treg magnetisk utløsning — kabel skades før vern. «D10 har for lav In» forveksler In med karakteristikk.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Vernet løser for raskt og gir nuisance tripping","reason":"D løser ikke for raskt — tvert imot for sent ved kortslutning uten innrush-behov. Nuisance tripping er B/C-problem ved oppstart, ikke D på stikk."},{"option_text":"D10 har for lav In til stikkontakter","reason":"D10 har ikke «for lav In» til stikk — problemet er karakteristikk D gir for høy Im, ikke at 10 A er for lite som In (dimensjoneres etter Ib)."},{"option_text":"D-vern kan ikke brukes i bolig i det hele tatt","reason":"D-vern kan brukes i bolig der det er behov (motor, kompressor) — men ikke som standard på vanlig stikk uten innrush. Absolutt forbud er feil distraktor."}],"rule":"Vanlig stikk uten innrush → B. D = treg kortslutningsutløsning uten behov = kabelrisiko.","exam_strategy":{"look_for":"Scenario med D-vern på vanlig stikk/belysning uten innrush. Kandidaten skal identifisere treg magnetisk utløsning og kabelrisiko ved kortslutning.","keywords":"«D10 stikkontakt», «uten spesiell innrush», «tregere magnetisk utløsning», «kabel kan skades» er fasitmarkører.","traps":"«Løser for raskt» snur risikoen. «For lav In» og «D forbudt i bolig» er distraktorer som avleder fra karakteristikk-logikk.","elimination":"Steg 1: D uten innrush → sen kortslutningsutløsning. Steg 2: Strikk «for raskt» og In-argument. Steg 3: Strikk absolutt boligforbud. Steg 4: Velg treg utløsning + kabelskade."},"theory":{"lesson_slug":"vern-selektivitet/vern-typer","lesson_title":"Overstrømsvern — typer og karakteristikker","theory_ref":"THEORY_VERN_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-typer/V04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-typer/V04 (V04)';
  END IF;

  -- vern-selektivitet/vern-typer/V05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Termisk utløser (bimetall) — sekunder til minutter

Hvorfor riktig svar er riktig
Overlast (f.eks. 18 A på B16 over tid) utløses av termisk utløser — bimetall som varmes opp over sekunder til minutter. Kortslutning utløses av magnetisk utløser på millisekunder. Eksamen tester at kandidaten skiller feiltype og utløsemekanisme — ikke bare «vernet løser» generelt.

Hva konseptet betyr
MCB har to utløsefunksjoner: termisk (Irn-område, typisk 1,13–1,45 × In over tid) for overlast, og magnetisk (Im, typisk 3–5 × In for B) for kortslutning. RCD måler differansestrøm — det er jordfeilvern, ikke overstrømsvern. Elektronisk overvåking uten utløsning finnes i avanserte vern, ikke standard MCB-overlast. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Kurs med B16 drives med 18 A i timevis — vernet løser etter minutter (termisk). Ved kortslutning i stikk løser det på millisekunder (magnetisk). Montøren feilsøker: langsom utløsning = overlast eller feil In; øyeblikkelig = kortslutning eller jordfeil (RCD).

⚠️ Typisk eksamensfelle
«Overlast = magnetisk» og «kortslutning = termisk» bytter mekanismer. «RCD ved overlast» forveksler verntyper.

Hvorfor de andre svarene er feil
• Magnetisk utløser — millisekunder — Magnetisk utløser reagerer på kortslutning (svært høy strøm) på millisekunder — ikke på moderat overlast over tid. 18 A på B16 er overlast, ikke kortslutning.
• RCD-differansemåling — RCD måler differanse mellom inn- og utgående strøm på L/N — det er jordfeilbeskyttelse, ikke overlastbeskyttelse. Overlast håndteres av MCB termisk.
• Elektronisk overvåking uten utløsning — Standard MCB har faktisk utløsning — termisk og magnetisk. «Elektronisk uten utløsning» beskriver ikke vanlig automatsikring ved overlast.

Huskeregel
Overlast = termisk (minutter). Kortslutning = magnetisk (ms). RCD = jordfeil.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om utløsemekanisme ved overlast. Kandidaten skal velge termisk bimetall — ikke magnetisk, RCD eller elektronisk uten utløsning.
• Ord som avslører riktig svar: «18 A på B16 over tid», «overlast», «termisk», «sekunder til minutter» og «bimetall» peker mot riktig svar.
• Distraktorer som ofte lurer: Magnetisk utløser frister fordi «vernet løser» — men tidsskalaen avslører feiltype. RCD er vanlig forveksling fra jordfeilmodulen.
• Slik eliminerer du feil svar: Steg 1: Moderat strøm over tid = overlast. Steg 2: Strikk magnetisk (kortslutning). Steg 3: Strikk RCD. Steg 4: Velg termisk bimetall.

Teorikobling
Overstrømsvern — typer og karakteristikker (vern-selektivitet/vern-typer)
THEORY_VERN_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V05","sort_in_lesson":5,"question_id":"V05","micro_lesson":{"correct_answer":"Termisk utløser (bimetall) — sekunder til minutter","why_correct":"Overlast (f.eks. 18 A på B16 over tid) utløses av termisk utløser — bimetall som varmes opp over sekunder til minutter. Kortslutning utløses av magnetisk utløser på millisekunder. Eksamen tester at kandidaten skiller feiltype og utløsemekanisme — ikke bare «vernet løser» generelt.","concept":"MCB har to utløsefunksjoner: termisk (Irn-område, typisk 1,13–1,45 × In over tid) for overlast, og magnetisk (Im, typisk 3–5 × In for B) for kortslutning. RCD måler differansestrøm — det er jordfeilvern, ikke overstrømsvern. Elektronisk overvåking uten utløsning finnes i avanserte vern, ikke standard MCB-overlast. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Kurs med B16 drives med 18 A i timevis — vernet løser etter minutter (termisk). Ved kortslutning i stikk løser det på millisekunder (magnetisk). Montøren feilsøker: langsom utløsning = overlast eller feil In; øyeblikkelig = kortslutning eller jordfeil (RCD).","exam_trap":"«Overlast = magnetisk» og «kortslutning = termisk» bytter mekanismer. «RCD ved overlast» forveksler verntyper.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Magnetisk utløser — millisekunder","reason":"Magnetisk utløser reagerer på kortslutning (svært høy strøm) på millisekunder — ikke på moderat overlast over tid. 18 A på B16 er overlast, ikke kortslutning."},{"option_text":"RCD-differansemåling","reason":"RCD måler differanse mellom inn- og utgående strøm på L/N — det er jordfeilbeskyttelse, ikke overlastbeskyttelse. Overlast håndteres av MCB termisk."},{"option_text":"Elektronisk overvåking uten utløsning","reason":"Standard MCB har faktisk utløsning — termisk og magnetisk. «Elektronisk uten utløsning» beskriver ikke vanlig automatsikring ved overlast."}],"rule":"Overlast = termisk (minutter). Kortslutning = magnetisk (ms). RCD = jordfeil.","exam_strategy":{"look_for":"Konseptspørsmål om utløsemekanisme ved overlast. Kandidaten skal velge termisk bimetall — ikke magnetisk, RCD eller elektronisk uten utløsning.","keywords":"«18 A på B16 over tid», «overlast», «termisk», «sekunder til minutter» og «bimetall» peker mot riktig svar.","traps":"Magnetisk utløser frister fordi «vernet løser» — men tidsskalaen avslører feiltype. RCD er vanlig forveksling fra jordfeilmodulen.","elimination":"Steg 1: Moderat strøm over tid = overlast. Steg 2: Strikk magnetisk (kortslutning). Steg 3: Strikk RCD. Steg 4: Velg termisk bimetall."},"theory":{"lesson_slug":"vern-selektivitet/vern-typer","lesson_title":"Overstrømsvern — typer og karakteristikker","theory_ref":"THEORY_VERN_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-typer/V05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-typer/V05 (V05)';
  END IF;

  -- vern-selektivitet/vern-typer/V06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Vurder **C10** (eller tilsvarende) etter produsent — fortsatt **Iz ≥ In ≥ Ib**

Hvorfor riktig svar er riktig
Ventilasjonsvifte med 4 × In startstrøm og B10 som løser ved oppstart krever karakteristikkendring — C10 (eller tilsvarende) etter produsent — ikke blind In-økning. Med Iz = 15 A og Ib ≈ 6 A oppfyller C10: 15 ≥ 10 ≥ 6. Løsningen er riktig kurve (B → C), ikke B16 uten videre sjekk.

Hva konseptet betyr
Scenario tester karakteristikkvalg integrert med koordinering. B10 har Im ≈ 30–50 A — startstrøm 4 × 10 = 40 A kan utløse magnetisk ved oppstart. C10 har høyere Im (5–10 × In). B16 løser kanskje tripping, men er unødvendig stor In hvis C10 holder — og B16 uten behov gir lavere overlastmargin. Fjern vern er aldri riktig.

Praktisk eksempel fra elektrikerfaget
Garasjevifte trippes av B10 ved hver start. Montøren sjekker merkeplate (4 × In), beregner Ib ≈ 6 A, bekrefter 1,5 mm² med Iz = 15 A, og bytter til C10 — ikke B16 «for margin» og ikke D32 «på alle garasjekurser». Dokumenterer koordinering i målerapport.

⚠️ Typisk eksamensfelle
«Øk til B16 uten sjekk» er hovedfellen — kandidater hopper over karakteristikk. «D32 på alle kurser» og «fjern vernet» er absurde distraktorer.

Hvorfor de andre svarene er feil
• Øk til B16 uten videre sjekk — mer margin løser problemet — B16 uten videre sjekk ignorerer at C10 kan være tilstrekkelig med lavere In og riktig karakteristikk. Blind In-økning er ikke førstevalg når karakteristikk er problemet.
• Bytt til D32 på alle garasjekurser — D32 på alle garasjekurser er feil generalisering — D er for svært høy innrush. Én vifte med 4 × In trenger typisk C, ikke D på hele garasjen.
• Fjern vernet — viften har intern motorvern — Intern motorvern erstatter ikke kursvern og kabelbeskyttelse. Fjern vern er ulovlig — kabel skal beskyttes mot overlast og kortslutning.

Huskeregel
Inrush på B → vurder C (eller D ved ekstrem start). C10: sjekk 15 ≥ 10 ≥ 6.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med moderat startstrøm (4 × In), B-vern som trippes, og oppgitte Ib/Iz. Kandidaten skal velge C10 med koordinering — ikke større B eller D generelt.
• Ord som avslører riktig svar: «4 × In», «B10 løser ved oppstart», «C10», «Iz ≥ In ≥ Ib» og «15 ≥ 10 ≥ 6» er fasitmarkører.
• Distraktorer som ofte lurer: B16 «mer margin» frister uten karakteristikkforståelse. D32 og fjern vern er panikk-distraktorer.
• Slik eliminerer du feil svar: Steg 1: Oppstart-tripping → karakteristikk. Steg 2: Sjekk tall: 15 ≥ 10 ≥ 6. Steg 3: Strikk B16 og D32. Steg 4: Velg C10.

Teorikobling
Overstrømsvern — typer og karakteristikker (vern-selektivitet/vern-typer)
THEORY_VERN_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V06","sort_in_lesson":6,"question_id":"V06","micro_lesson":{"correct_answer":"Vurder **C10** (eller tilsvarende) etter produsent — fortsatt **Iz ≥ In ≥ Ib**","why_correct":"Ventilasjonsvifte med 4 × In startstrøm og B10 som løser ved oppstart krever karakteristikkendring — C10 (eller tilsvarende) etter produsent — ikke blind In-økning. Med Iz = 15 A og Ib ≈ 6 A oppfyller C10: 15 ≥ 10 ≥ 6. Løsningen er riktig kurve (B → C), ikke B16 uten videre sjekk.","concept":"Scenario tester karakteristikkvalg integrert med koordinering. B10 har Im ≈ 30–50 A — startstrøm 4 × 10 = 40 A kan utløse magnetisk ved oppstart. C10 har høyere Im (5–10 × In). B16 løser kanskje tripping, men er unødvendig stor In hvis C10 holder — og B16 uten behov gir lavere overlastmargin. Fjern vern er aldri riktig.","practical":"Garasjevifte trippes av B10 ved hver start. Montøren sjekker merkeplate (4 × In), beregner Ib ≈ 6 A, bekrefter 1,5 mm² med Iz = 15 A, og bytter til C10 — ikke B16 «for margin» og ikke D32 «på alle garasjekurser». Dokumenterer koordinering i målerapport.","exam_trap":"«Øk til B16 uten sjekk» er hovedfellen — kandidater hopper over karakteristikk. «D32 på alle kurser» og «fjern vernet» er absurde distraktorer.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Øk til B16 uten videre sjekk — mer margin løser problemet","reason":"B16 uten videre sjekk ignorerer at C10 kan være tilstrekkelig med lavere In og riktig karakteristikk. Blind In-økning er ikke førstevalg når karakteristikk er problemet."},{"option_text":"Bytt til D32 på alle garasjekurser","reason":"D32 på alle garasjekurser er feil generalisering — D er for svært høy innrush. Én vifte med 4 × In trenger typisk C, ikke D på hele garasjen."},{"option_text":"Fjern vernet — viften har intern motorvern","reason":"Intern motorvern erstatter ikke kursvern og kabelbeskyttelse. Fjern vern er ulovlig — kabel skal beskyttes mot overlast og kortslutning."}],"rule":"Inrush på B → vurder C (eller D ved ekstrem start). C10: sjekk 15 ≥ 10 ≥ 6.","exam_strategy":{"look_for":"Scenario med moderat startstrøm (4 × In), B-vern som trippes, og oppgitte Ib/Iz. Kandidaten skal velge C10 med koordinering — ikke større B eller D generelt.","keywords":"«4 × In», «B10 løser ved oppstart», «C10», «Iz ≥ In ≥ Ib» og «15 ≥ 10 ≥ 6» er fasitmarkører.","traps":"B16 «mer margin» frister uten karakteristikkforståelse. D32 og fjern vern er panikk-distraktorer.","elimination":"Steg 1: Oppstart-tripping → karakteristikk. Steg 2: Sjekk tall: 15 ≥ 10 ≥ 6. Steg 3: Strikk B16 og D32. Steg 4: Velg C10."},"theory":{"lesson_slug":"vern-selektivitet/vern-typer","lesson_title":"Overstrømsvern — typer og karakteristikker","theory_ref":"THEORY_VERN_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-typer/V06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-typer/V06 (V06)';
  END IF;

  -- vern-selektivitet/vern-typer/V07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 5–10 × In

Hvorfor riktig svar er riktig
Karakteristikk C har typisk magnetisk utløseområde 5–10 × In etter IEC 60898. B har 3–5 × In, D har 10–20 × In. Området 1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im — det er en vanlig eksamensfelle å blande termisk og magnetisk. C20 utløser magnetisk typisk ved 100–200 A, mens B20 utløser ved 60–100 A.

Hva konseptet betyr
Tre karakteristikker — tre Im-områder: B (bolig) 3–5 × In, C (moderat innrush) 5–10 × In, D (høy innrush) 10–20 × In. Termisk område Irn (1,13–1,45 × In) beskriver når vernet utløser ved vedvarende overlast — langsomt, over minutter. Eksamen krever at kandidaten kan tabellen uten å blande symboler. Phase 2 presiserer at karakteristikkvalg påvirker kortslutningsbeskyttelse direkte.

Praktisk eksempel fra elektrikerfaget
Montøren tolker C20 på motor: magnetisk utløsning typisk ved 100–200 A (5–10 × 20). Han sammenligner med B20 (60–100 A) og forstår hvorfor C tåler høyere startstrøm — men også utløser senere ved kortslutning.

⚠️ Typisk eksamensfelle
«1,13–1,45 × In» er termisk område — kandidater velger D fordi det «høres teknisk riktig ut» som vernparameter. «3–5 × In» er B, «10–20 × In» er D.

Hvorfor de andre svarene er feil
• 3–5 × In — 3–5 × In er karakteristikk B — lavest magnetisk terskel, boligstandard. C ligger høyere og tåler mer startstrøm, men utløser senere ved kortslutning.
• 10–20 × In — 10–20 × In er karakteristikk D — høyest innrush-toleranse. C er mellom B og D — ikke det høyeste området.
• 1,13–1,45 × In — 1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im. Dette er den klassiske blandingen av utløseområder — tallet høres riktig ut fordi det er et ekte vernparameter.

Huskeregel
Magnetisk Im: B 3–5 · C 5–10 · D 10–20 (× In). 1,13–1,45 = termisk, ikke magnetisk.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rent konseptspørsmål om C-karakteristikkens magnetiske utløseområde. Kandidaten skal velge 5–10 × In og skille fra termisk område.
• Ord som avslører riktig svar: «karakteristikk C», «magnetisk utløseområde», «IEC 60898» og «5–10 × In» er fasitmarkører.
• Distraktorer som ofte lurer: Termisk område 1,13–1,45 frister fordi det er et ekte vernparameter — men feil type. B- og D-områdene er nabo-distraktorer.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet ber om magnetisk Im for C. Steg 2: Strikk termisk 1,13–1,45. Steg 3: Strikk B (3–5) og D (10–20). Steg 4: Velg 5–10 × In.

Teorikobling
Overstrømsvern — typer og karakteristikker (vern-selektivitet/vern-typer)
THEORY_VERN_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-typer/V07","sort_in_lesson":7,"question_id":"V07","micro_lesson":{"correct_answer":"5–10 × In","why_correct":"Karakteristikk C har typisk magnetisk utløseområde 5–10 × In etter IEC 60898. B har 3–5 × In, D har 10–20 × In. Området 1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im — det er en vanlig eksamensfelle å blande termisk og magnetisk. C20 utløser magnetisk typisk ved 100–200 A, mens B20 utløser ved 60–100 A.","concept":"Tre karakteristikker — tre Im-områder: B (bolig) 3–5 × In, C (moderat innrush) 5–10 × In, D (høy innrush) 10–20 × In. Termisk område Irn (1,13–1,45 × In) beskriver når vernet utløser ved vedvarende overlast — langsomt, over minutter. Eksamen krever at kandidaten kan tabellen uten å blande symboler. Phase 2 presiserer at karakteristikkvalg påvirker kortslutningsbeskyttelse direkte.","practical":"Montøren tolker C20 på motor: magnetisk utløsning typisk ved 100–200 A (5–10 × 20). Han sammenligner med B20 (60–100 A) og forstår hvorfor C tåler høyere startstrøm — men også utløser senere ved kortslutning.","exam_trap":"«1,13–1,45 × In» er termisk område — kandidater velger D fordi det «høres teknisk riktig ut» som vernparameter. «3–5 × In» er B, «10–20 × In» er D.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"3–5 × In","reason":"3–5 × In er karakteristikk B — lavest magnetisk terskel, boligstandard. C ligger høyere og tåler mer startstrøm, men utløser senere ved kortslutning."},{"option_text":"10–20 × In","reason":"10–20 × In er karakteristikk D — høyest innrush-toleranse. C er mellom B og D — ikke det høyeste området."},{"option_text":"1,13–1,45 × In","reason":"1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im. Dette er den klassiske blandingen av utløseområder — tallet høres riktig ut fordi det er et ekte vernparameter."}],"rule":"Magnetisk Im: B 3–5 · C 5–10 · D 10–20 (× In). 1,13–1,45 = termisk, ikke magnetisk.","exam_strategy":{"look_for":"Rent konseptspørsmål om C-karakteristikkens magnetiske utløseområde. Kandidaten skal velge 5–10 × In og skille fra termisk område.","keywords":"«karakteristikk C», «magnetisk utløseområde», «IEC 60898» og «5–10 × In» er fasitmarkører.","traps":"Termisk område 1,13–1,45 frister fordi det er et ekte vernparameter — men feil type. B- og D-områdene er nabo-distraktorer.","elimination":"Steg 1: Spørsmålet ber om magnetisk Im for C. Steg 2: Strikk termisk 1,13–1,45. Steg 3: Strikk B (3–5) og D (10–20). Steg 4: Velg 5–10 × In."},"theory":{"lesson_slug":"vern-selektivitet/vern-typer","lesson_title":"Overstrømsvern — typer og karakteristikker","theory_ref":"THEORY_VERN_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-typer/V07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-typer/V07 (V07)';
  END IF;

  -- vern-selektivitet/vern-koordinering/V08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ib ≈ 13 A · 21 ≥ 16 ≥ 13 — koordinering OK

Hvorfor riktig svar er riktig
Varmtvannsbereder 3000 W ved 230 V gir Ib = P/U = 3000/230 ≈ 13 A. Med B16 og 2,5 mm² (Iz = 21 A) oppfyller koordineringen: 21 ≥ 16 ≥ 13. Scenario tester anvendelse av Iz ≥ In ≥ Ib med tall — ikke tabelloppslag eller «B25 alltid på bereder».

Hva konseptet betyr
Dimensjoneringskjeden: først Ib (belastning), deretter In (vern) og Iz (kabel). Regelen Iz ≥ In ≥ Ib sikrer at vernet beskytter kabelen (In ≤ Iz) og tillater normal drift (In ≥ Ib). Bereder er resistiv last — cos φ ≈ 1 gir enkel P/U-beregning. NEK-modulen dekker tabeller; ELE3030 tester anvendelse.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer berederkurs: 3000 W → Ib ≈ 13 A, velger 2,5 mm² (Iz = 21 A), setter B16. Sjekker 21 ≥ 16 ≥ 13 og dokumenterer. Han setter ikke B25 «for margin» — det ville fortsatt være OK koordinering, men B16 er tilstrekkelig og gir bedre overlastbeskyttelse.

⚠️ Typisk eksamensfelle
«B25 alltid på bereder» og «3000 W = 3 A» er klassiske feil. «Iz = In er nok — Ib spiller ingen rolle» snur hele dimensjoneringskjeden.

Hvorfor de andre svarene er feil
• B16 er for lite — må alltid være B25 på bereder — B16 er ikke for lite — 21 ≥ 16 ≥ 13 er oppfylt. «Alltid B25 på bereder» er regel uten tall som ignorerer faktisk Ib og Iz.
• Iz = In er nok — Ib spiller ingen rolle — Ib er sentral i kjeden — In må være ≥ Ib for normal drift. Iz alene eller In alene er ikke tilstrekkelig; alle tre må koordineres.
• 3000 W krever 3 A — B16 er for stort — 3000 W ved 230 V er ca. 13 A, ikke 3 A. Feil regning (glemmer volt eller dividerer feil) er klassisk eksamensfelle.

Huskeregel
Ib = P/U. Sjekk Iz ≥ In ≥ Ib. Bereder ≈ 13 A → B16 på 2,5 mm² ofte OK.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med oppgitt effekt, spenning, kabel og vern. Kandidaten skal regne Ib og verifisere Iz ≥ In ≥ Ib — ikke gjette standardverdier.
• Ord som avslører riktig svar: «3000 W», «230 V», «Ib ≈ 13 A», «21 ≥ 16 ≥ 13» og «koordinering OK» er fasitmarkører.
• Distraktorer som ofte lurer: «Alltid B25» og feil P/U-regning er hovedfeller. «Ib irrelevant» snur dimensjoneringslogikken.
• Slik eliminerer du feil svar: Steg 1: Regn Ib = 3000/230 ≈ 13 A. Steg 2: Sjekk 21 ≥ 16 ≥ 13. Steg 3: Strikk B25-krav og 3 A-feil. Steg 4: Velg koordinering OK.

Teorikobling
Koordinering In, Iz og Ib (vern-selektivitet/vern-koordinering)
THEORY_VERN_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V08","sort_in_lesson":1,"question_id":"V08","micro_lesson":{"correct_answer":"Ib ≈ 13 A · 21 ≥ 16 ≥ 13 — koordinering OK","why_correct":"Varmtvannsbereder 3000 W ved 230 V gir Ib = P/U = 3000/230 ≈ 13 A. Med B16 og 2,5 mm² (Iz = 21 A) oppfyller koordineringen: 21 ≥ 16 ≥ 13. Scenario tester anvendelse av Iz ≥ In ≥ Ib med tall — ikke tabelloppslag eller «B25 alltid på bereder».","concept":"Dimensjoneringskjeden: først Ib (belastning), deretter In (vern) og Iz (kabel). Regelen Iz ≥ In ≥ Ib sikrer at vernet beskytter kabelen (In ≤ Iz) og tillater normal drift (In ≥ Ib). Bereder er resistiv last — cos φ ≈ 1 gir enkel P/U-beregning. NEK-modulen dekker tabeller; ELE3030 tester anvendelse.","practical":"Montøren dimensjonerer berederkurs: 3000 W → Ib ≈ 13 A, velger 2,5 mm² (Iz = 21 A), setter B16. Sjekker 21 ≥ 16 ≥ 13 og dokumenterer. Han setter ikke B25 «for margin» — det ville fortsatt være OK koordinering, men B16 er tilstrekkelig og gir bedre overlastbeskyttelse.","exam_trap":"«B25 alltid på bereder» og «3000 W = 3 A» er klassiske feil. «Iz = In er nok — Ib spiller ingen rolle» snur hele dimensjoneringskjeden.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B16 er for lite — må alltid være B25 på bereder","reason":"B16 er ikke for lite — 21 ≥ 16 ≥ 13 er oppfylt. «Alltid B25 på bereder» er regel uten tall som ignorerer faktisk Ib og Iz."},{"option_text":"Iz = In er nok — Ib spiller ingen rolle","reason":"Ib er sentral i kjeden — In må være ≥ Ib for normal drift. Iz alene eller In alene er ikke tilstrekkelig; alle tre må koordineres."},{"option_text":"3000 W krever 3 A — B16 er for stort","reason":"3000 W ved 230 V er ca. 13 A, ikke 3 A. Feil regning (glemmer volt eller dividerer feil) er klassisk eksamensfelle."}],"rule":"Ib = P/U. Sjekk Iz ≥ In ≥ Ib. Bereder ≈ 13 A → B16 på 2,5 mm² ofte OK.","exam_strategy":{"look_for":"Scenario med oppgitt effekt, spenning, kabel og vern. Kandidaten skal regne Ib og verifisere Iz ≥ In ≥ Ib — ikke gjette standardverdier.","keywords":"«3000 W», «230 V», «Ib ≈ 13 A», «21 ≥ 16 ≥ 13» og «koordinering OK» er fasitmarkører.","traps":"«Alltid B25» og feil P/U-regning er hovedfeller. «Ib irrelevant» snur dimensjoneringslogikken.","elimination":"Steg 1: Regn Ib = 3000/230 ≈ 13 A. Steg 2: Sjekk 21 ≥ 16 ≥ 13. Steg 3: Strikk B25-krav og 3 A-feil. Steg 4: Velg koordinering OK."},"theory":{"lesson_slug":"vern-selektivitet/vern-koordinering","lesson_title":"Koordinering In, Iz og Ib","theory_ref":"THEORY_VERN_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-koordinering/V08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-koordinering/V08 (V08)';
  END IF;

  -- vern-selektivitet/vern-koordinering/V09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast

Hvorfor riktig svar er riktig
B25 på kabel med Iz = 21 A gir In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast. Vernet tillater 25 A gjennom kabel som tåler 21 A — kabelen kan overopphetes mens vernet ikke utløser. «Større vern = tryggere» er klassisk eksamensfelle.

Hva konseptet betyr
In ≤ Iz er obligatorisk — vernet skal beskytte kabelen. In ≥ Ib sikrer normal drift. Kollegaens «margin» med B25 bryter In ≤ Iz. Riktig løsning: velg In ≤ Iz og In ≥ Ib — f.eks. B16 eller B20 på 2,5 mm² med Iz = 21 og Ib = 14. In = Ib er ikke krav — In kan være høyere enn Ib (men ≤ Iz).

Praktisk eksempel fra elektrikerfaget
Kurs Ib = 14 A, 2,5 mm² Iz = 21 A. Kollega setter B25. Montøren stopper prosjektet: 25 > 21 — kabel ubeskyttet. Riktig: B16 eller B20 (21 ≥ 20 ≥ 14). Eier får forklaring om at «større sikring» kan gi brannfare, ikke trygghet.

⚠️ Typisk eksamensfelle
«Større vern = tryggere» er hovedfellen. Kandidater velger B32 eller «In må lik Ib» i stedet for å se In > Iz.

Hvorfor de andre svarene er feil
• B25 er for lite — skulle vært B32 — B32 forsterker feilen — enda høyere In over Iz. Problemet er oversizing, ikke for lite vern.
• In må alltid være lik Ib — In må ikke være lik Ib — In skal være ≥ Ib og ≤ Iz. Likhet er unødvendig og forvirrer dimensjoneringskjeden.
• 2,5 mm² kan aldri brukes over 10 A — 2,5 mm² med Iz = 21 A kan brukes til 14 A og mer — tabellbegrensning «aldri over 10 A» er feil distraktor uten grunnlag i oppgaven.

Huskeregel
In ≤ Iz alltid. «Større vern = tryggere» er feil — In > Iz = kabelrisiko.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montør velger for stort vern «for margin». Kandidaten skal identifisere In > Iz som hovedfeil.
• Ord som avslører riktig svar: «B25», «Iz = 21 A», «In (25) > Iz (21)», «kabel ikke beskyttet» og «større vern = tryggere» er nøkkelord.
• Distraktorer som ofte lurer: Enda større vern (B32) frister. «In = Ib» og «2,5 mm² max 10 A» avleder fra hovedfeilen In > Iz.
• Slik eliminerer du feil svar: Steg 1: Sammenlign In og Iz — 25 > 21 = feil. Steg 2: Strikk større vern og In=Ib. Steg 3: Velg kabel ubeskyttet ved overlast.

Teorikobling
Koordinering In, Iz og Ib (vern-selektivitet/vern-koordinering)
THEORY_VERN_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V09","sort_in_lesson":2,"question_id":"V09","micro_lesson":{"correct_answer":"In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast","why_correct":"B25 på kabel med Iz = 21 A gir In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast. Vernet tillater 25 A gjennom kabel som tåler 21 A — kabelen kan overopphetes mens vernet ikke utløser. «Større vern = tryggere» er klassisk eksamensfelle.","concept":"In ≤ Iz er obligatorisk — vernet skal beskytte kabelen. In ≥ Ib sikrer normal drift. Kollegaens «margin» med B25 bryter In ≤ Iz. Riktig løsning: velg In ≤ Iz og In ≥ Ib — f.eks. B16 eller B20 på 2,5 mm² med Iz = 21 og Ib = 14. In = Ib er ikke krav — In kan være høyere enn Ib (men ≤ Iz).","practical":"Kurs Ib = 14 A, 2,5 mm² Iz = 21 A. Kollega setter B25. Montøren stopper prosjektet: 25 > 21 — kabel ubeskyttet. Riktig: B16 eller B20 (21 ≥ 20 ≥ 14). Eier får forklaring om at «større sikring» kan gi brannfare, ikke trygghet.","exam_trap":"«Større vern = tryggere» er hovedfellen. Kandidater velger B32 eller «In må lik Ib» i stedet for å se In > Iz.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B25 er for lite — skulle vært B32","reason":"B32 forsterker feilen — enda høyere In over Iz. Problemet er oversizing, ikke for lite vern."},{"option_text":"In må alltid være lik Ib","reason":"In må ikke være lik Ib — In skal være ≥ Ib og ≤ Iz. Likhet er unødvendig og forvirrer dimensjoneringskjeden."},{"option_text":"2,5 mm² kan aldri brukes over 10 A","reason":"2,5 mm² med Iz = 21 A kan brukes til 14 A og mer — tabellbegrensning «aldri over 10 A» er feil distraktor uten grunnlag i oppgaven."}],"rule":"In ≤ Iz alltid. «Større vern = tryggere» er feil — In > Iz = kabelrisiko.","exam_strategy":{"look_for":"Scenario der montør velger for stort vern «for margin». Kandidaten skal identifisere In > Iz som hovedfeil.","keywords":"«B25», «Iz = 21 A», «In (25) > Iz (21)», «kabel ikke beskyttet» og «større vern = tryggere» er nøkkelord.","traps":"Enda større vern (B32) frister. «In = Ib» og «2,5 mm² max 10 A» avleder fra hovedfeilen In > Iz.","elimination":"Steg 1: Sammenlign In og Iz — 25 > 21 = feil. Steg 2: Strikk større vern og In=Ib. Steg 3: Velg kabel ubeskyttet ved overlast."},"theory":{"lesson_slug":"vern-selektivitet/vern-koordinering","lesson_title":"Koordinering In, Iz og Ib","theory_ref":"THEORY_VERN_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-koordinering/V09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-koordinering/V09 (V09)';
  END IF;

  -- vern-selektivitet/vern-koordinering/V10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Nuisance tripping — In (10) < Ib (16), kursen kan ikke drives normalt

Hvorfor riktig svar er riktig
B10 med Ib = 16 A gir In (10) < Ib (16) — kursen kan ikke drives normalt. Vernet løser ved normal belastning (nuisance tripping / permanent utløsning). Dette er motsatt problem av In > Iz: for lite vern hindrer drift, for stort vern skader kabel.

Hva konseptet betyr
Hele kjeden Iz ≥ In ≥ Ib må oppfylles. In < Ib: utløsning ved normal last — kurset er ubrukelig. In > Iz: kabel ubeskyttet. In mellom Ib og Iz: koordinering OK. Komfyr Ib = 16 A krever minst In ≥ 16 (typisk B16 eller B20 med riktig Iz). B10 «mer konservativt» er feil — det er for lite, ikke tryggere.

Praktisk eksempel fra elektrikerfaget
Montøren setter B10 på komfyrkurs Ib = 16 A. Komfyren tripper vernet ved normal baking. Feilsøking: In < Ib — bytt til B16/B20 etter Iz. «Konservativt» betyr lavere In, ikke bedre beskyttelse når In < Ib.

⚠️ Typisk eksamensfelle
«B10 er mer konservativt = bedre» forveksler lav In med trygghet. Kandidater velger «kabel overopphetes» — det er In > Iz-scenario, ikke dette.

Hvorfor de andre svarene er feil
• Alt OK — B10 er mer konservativt — B10 er ikke «OK» eller «mer konservativt» når In < Ib — det hindrer normal drift. Konservativt vern har In nær Ib men ≤ Iz, ikke under Ib.
• Kabelen overopphetes fordi vernet er for lite — Kabel overoppheting ved for lite vern (In < Ib) skjer ikke — vernet løser ved normal last før kabel når fare. Overoppheting uten utløsning er In > Iz-problemet.
• Vernet løser aldri — det er ønskelig — Vernet som løser ved normal last er ikke «ønskelig» — det er feildimensionering. Kurset skal tåle Ib uten utløsning i normal drift.

Huskeregel
In ≥ Ib for normal drift. In < Ib = tripping ved normal last. In > Iz = kabelrisiko.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med In < Ib (B10 på 16 A last). Kandidaten skal velge nuisance tripping / kurset kan ikke drives — ikke kabeloveroppheting.
• Ord som avslører riktig svar: «B10», «Ib = 16 A», «In (10) < Ib (16)», «nuisance tripping» og «normal drift» peker mot riktig svar.
• Distraktorer som ofte lurer: «Mer konservativt = OK» og «kabel overopphetes» er feil retning. «Aldri løser» er motsatt av faktisk symptom.
• Slik eliminerer du feil svar: Steg 1: Sammenlign In og Ib — 10 < 16. Steg 2: Strikk kabeloveroppheting (det er In > Iz). Steg 3: Strikk «konservativt OK». Steg 4: Velg tripping ved normal last.

Teorikobling
Koordinering In, Iz og Ib (vern-selektivitet/vern-koordinering)
THEORY_VERN_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V10","sort_in_lesson":3,"question_id":"V10","micro_lesson":{"correct_answer":"Nuisance tripping — In (10) < Ib (16), kursen kan ikke drives normalt","why_correct":"B10 med Ib = 16 A gir In (10) < Ib (16) — kursen kan ikke drives normalt. Vernet løser ved normal belastning (nuisance tripping / permanent utløsning). Dette er motsatt problem av In > Iz: for lite vern hindrer drift, for stort vern skader kabel.","concept":"Hele kjeden Iz ≥ In ≥ Ib må oppfylles. In < Ib: utløsning ved normal last — kurset er ubrukelig. In > Iz: kabel ubeskyttet. In mellom Ib og Iz: koordinering OK. Komfyr Ib = 16 A krever minst In ≥ 16 (typisk B16 eller B20 med riktig Iz). B10 «mer konservativt» er feil — det er for lite, ikke tryggere.","practical":"Montøren setter B10 på komfyrkurs Ib = 16 A. Komfyren tripper vernet ved normal baking. Feilsøking: In < Ib — bytt til B16/B20 etter Iz. «Konservativt» betyr lavere In, ikke bedre beskyttelse når In < Ib.","exam_trap":"«B10 er mer konservativt = bedre» forveksler lav In med trygghet. Kandidater velger «kabel overopphetes» — det er In > Iz-scenario, ikke dette.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Alt OK — B10 er mer konservativt","reason":"B10 er ikke «OK» eller «mer konservativt» når In < Ib — det hindrer normal drift. Konservativt vern har In nær Ib men ≤ Iz, ikke under Ib."},{"option_text":"Kabelen overopphetes fordi vernet er for lite","reason":"Kabel overoppheting ved for lite vern (In < Ib) skjer ikke — vernet løser ved normal last før kabel når fare. Overoppheting uten utløsning er In > Iz-problemet."},{"option_text":"Vernet løser aldri — det er ønskelig","reason":"Vernet som løser ved normal last er ikke «ønskelig» — det er feildimensionering. Kurset skal tåle Ib uten utløsning i normal drift."}],"rule":"In ≥ Ib for normal drift. In < Ib = tripping ved normal last. In > Iz = kabelrisiko.","exam_strategy":{"look_for":"Scenario med In < Ib (B10 på 16 A last). Kandidaten skal velge nuisance tripping / kurset kan ikke drives — ikke kabeloveroppheting.","keywords":"«B10», «Ib = 16 A», «In (10) < Ib (16)», «nuisance tripping» og «normal drift» peker mot riktig svar.","traps":"«Mer konservativt = OK» og «kabel overopphetes» er feil retning. «Aldri løser» er motsatt av faktisk symptom.","elimination":"Steg 1: Sammenlign In og Ib — 10 < 16. Steg 2: Strikk kabeloveroppheting (det er In > Iz). Steg 3: Strikk «konservativt OK». Steg 4: Velg tripping ved normal last."},"theory":{"lesson_slug":"vern-selektivitet/vern-koordinering","lesson_title":"Koordinering In, Iz og Ib","theory_ref":"THEORY_VERN_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-koordinering/V10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-koordinering/V10 (V10)';
  END IF;

  -- vern-selektivitet/vern-koordinering/V11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Koordinering OK — 21 ≥ 16 ≥ 15

Hvorfor riktig svar er riktig
Med Ib = 15 A, In = 16 A (B16) og Iz = 21 A oppfyller koordineringen: 21 ≥ 16 ≥ 15. Alle tre ledd i kjeden er OK — montørens konklusjon er riktig. Scenario tester anvendelse med tall, ikke ren formel-recall.

Hva konseptet betyr
Iz ≥ In ≥ Ib er grunnregelen for overstrømsvern og kabel. In = 16 er minimalt over Ib = 15 — god margin for normal drift. In trenger ikke være lik Ib eller «B20 for margin» når 21 ≥ 16 ≥ 15 allerede oppfylt. Iz er aldri irrelevant når In ≥ Ib — begge ledd må sjekkes. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Etter montering verifiserer montøren: Ib = 15 A (beregnet), B16 montert, 2,5 mm² Iz = 21 A. Sjekkliste: 21 ≥ 16 ≥ 15 — OK. Han dokumenterer i målerapport uten å oppgradere unødvendig til B20.

⚠️ Typisk eksamensfelle
«In må være nøyaktig lik Ib» og «B20 kreves alltid som margin» er distraktorer når tall allerede stemmer. «Iz irrelevant» snur regelen.

Hvorfor de andre svarene er feil
• Feil — In må være nøyaktig lik Ib — In må ikke være lik Ib — In ≥ Ib er tilstrekkelig. 16 ≥ 15 oppfylt — nøyaktig likhet er unødvendig og feil krav.
• Feil — B20 kreves alltid som margin — B20 er ikke «alltid» påkrevd som margin når B16 allerede oppfyller Iz ≥ In ≥ Ib. Unødvendig oversizing kan gi dårligere overlastbeskyttelse.
• Feil — Iz er irrelevant når In ≥ Ib — Iz er sentral — In ≤ Iz er obligatorisk. «Irrelevant når In ≥ Ib» ignorerer kabelbeskyttelse helt.

Huskeregel
Sjekk alle tre: Iz ≥ In ≥ Ib. 21 ≥ 16 ≥ 15 = OK. In lik Ib er ikke krav.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Kontrollscenario med oppgitte Ib, In, Iz der alle tall stemmer. Kandidaten skal bekrefte koordinering OK — ikke introdusere falske krav.
• Ord som avslører riktig svar: «21 ≥ 16 ≥ 15», «koordinering OK», «alle tre ledd» og «anvendelse med tall» er fasitmarkører.
• Distraktorer som ofte lurer: In = Ib, B20-påkrevd og Iz irrelevant er distraktorer når regelen allerede er oppfylt.
• Slik eliminerer du feil svar: Steg 1: Regn/sjekk 21 ≥ 16 ≥ 15. Steg 2: Alle OK → konklusjon riktig. Steg 3: Strikk In=Ib og B20-krav. Steg 4: Velg koordinering OK.

Teorikobling
Koordinering In, Iz og Ib (vern-selektivitet/vern-koordinering)
THEORY_VERN_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V11","sort_in_lesson":4,"question_id":"V11","micro_lesson":{"correct_answer":"Koordinering OK — 21 ≥ 16 ≥ 15","why_correct":"Med Ib = 15 A, In = 16 A (B16) og Iz = 21 A oppfyller koordineringen: 21 ≥ 16 ≥ 15. Alle tre ledd i kjeden er OK — montørens konklusjon er riktig. Scenario tester anvendelse med tall, ikke ren formel-recall.","concept":"Iz ≥ In ≥ Ib er grunnregelen for overstrømsvern og kabel. In = 16 er minimalt over Ib = 15 — god margin for normal drift. In trenger ikke være lik Ib eller «B20 for margin» når 21 ≥ 16 ≥ 15 allerede oppfylt. Iz er aldri irrelevant når In ≥ Ib — begge ledd må sjekkes. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Etter montering verifiserer montøren: Ib = 15 A (beregnet), B16 montert, 2,5 mm² Iz = 21 A. Sjekkliste: 21 ≥ 16 ≥ 15 — OK. Han dokumenterer i målerapport uten å oppgradere unødvendig til B20.","exam_trap":"«In må være nøyaktig lik Ib» og «B20 kreves alltid som margin» er distraktorer når tall allerede stemmer. «Iz irrelevant» snur regelen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Feil — In må være nøyaktig lik Ib","reason":"In må ikke være lik Ib — In ≥ Ib er tilstrekkelig. 16 ≥ 15 oppfylt — nøyaktig likhet er unødvendig og feil krav."},{"option_text":"Feil — B20 kreves alltid som margin","reason":"B20 er ikke «alltid» påkrevd som margin når B16 allerede oppfyller Iz ≥ In ≥ Ib. Unødvendig oversizing kan gi dårligere overlastbeskyttelse."},{"option_text":"Feil — Iz er irrelevant når In ≥ Ib","reason":"Iz er sentral — In ≤ Iz er obligatorisk. «Irrelevant når In ≥ Ib» ignorerer kabelbeskyttelse helt."}],"rule":"Sjekk alle tre: Iz ≥ In ≥ Ib. 21 ≥ 16 ≥ 15 = OK. In lik Ib er ikke krav.","exam_strategy":{"look_for":"Kontrollscenario med oppgitte Ib, In, Iz der alle tall stemmer. Kandidaten skal bekrefte koordinering OK — ikke introdusere falske krav.","keywords":"«21 ≥ 16 ≥ 15», «koordinering OK», «alle tre ledd» og «anvendelse med tall» er fasitmarkører.","traps":"In = Ib, B20-påkrevd og Iz irrelevant er distraktorer når regelen allerede er oppfylt.","elimination":"Steg 1: Regn/sjekk 21 ≥ 16 ≥ 15. Steg 2: Alle OK → konklusjon riktig. Steg 3: Strikk In=Ib og B20-krav. Steg 4: Velg koordinering OK."},"theory":{"lesson_slug":"vern-selektivitet/vern-koordinering","lesson_title":"Koordinering In, Iz og Ib","theory_ref":"THEORY_VERN_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-koordinering/V11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-koordinering/V11 (V11)';
  END IF;

  -- vern-selektivitet/vern-koordinering/V12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: In (20) > Iz (15) — kabelen er ikke beskyttet forsvarlig

Hvorfor riktig svar er riktig
B20 på kurs med Ib = 12 A og 1,5 mm² (Iz = 15 A) gir In (20) > Iz (15) — den entydige hovedfeilen. Kabelen tåler 15 A, vernet tillater 20 A — ubeskyttet kabel ved overlast. «For sikkerhets skyld» med større vern er klassisk montør- og eksamensfeil.

Hva konseptet betyr
1,5 mm² med Iz = 15 A krever In ≤ 15. Ib = 12 A tilsier In ≥ 12 — f.eks. B13/B16 (hvis tilgjengelig) eller B16 hvis 16 ≤ 15? B16 ville gi 16 > 15 — også feil. Riktig: In ≤ 15 og ≥ 12, f.eks. B13 eller B15. B20 er klart overshot. Zs/Ia er egen sjekk (jording) — ikke blandet i samme svaralternativ her.

Praktisk eksempel fra elektrikerfaget
Montøren sier «B20 for sikkerhets skyld» på 1,5 mm² kurs. Faglig leder stopper: 20 > 15 — kabel ubeskyttet. Riktig: B13/B15 eller oppgradere kabel til 2,5 mm² før større In.

⚠️ Typisk eksamensfelle
«B20 for lite for fremtidig last» og «1,5 mm² krever B10» avleder fra hovedfeilen In > Iz. «12 mm² kabel» er absurd distraktor.

Hvorfor de andre svarene er feil
• B20 er for lite for fremtidig last — B20 er ikke «for lite» — det er for stort i forhold til Iz. Problemet er oversizing mot kabel, ikke underdimensionering.
• 1,5 mm² krever alltid B10 — 1,5 mm² krever ikke «alltid B10» — Iz = 15 A tillater In opp til 15 A. Feilen er B20 > 15, ikke kabeltype generelt.
• Ib = 12 A krever 12 mm² kabel — Ib = 12 A krever ikke 12 mm² — det er absurd distraktor som tester panikk. 1,5 mm² kan tåle 12 A med riktig In ≤ Iz.

Huskeregel
In > Iz = hovedfeil. «For sikkerhets skyld» med større vern kan gi kabelbrann.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario «B20 for sikkerhets skyld» med oppgitt Iz = 15 A. Kandidaten skal identifisere In (20) > Iz (15) som kritisk feil.
• Ord som avslører riktig svar: «B20», «Iz = 15 A», «In (20) > Iz (15)», «kabel ikke beskyttet» og «for sikkerhets skyld» er nøkkelord.
• Distraktorer som ofte lurer: «For lite for fremtid» og «alltid B10 på 1,5 mm²» avleder. «12 mm² kabel» er absurd — strikk umiddelbart.
• Slik eliminerer du feil svar: Steg 1: Sammenlign In og Iz — 20 > 15. Steg 2: Det er hovedfeilen. Steg 3: Strikk fremtid/mmk-absurd. Steg 4: Velg In > Iz.

Teorikobling
Koordinering In, Iz og Ib (vern-selektivitet/vern-koordinering)
THEORY_VERN_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V12","sort_in_lesson":5,"question_id":"V12","micro_lesson":{"correct_answer":"In (20) > Iz (15) — kabelen er ikke beskyttet forsvarlig","why_correct":"B20 på kurs med Ib = 12 A og 1,5 mm² (Iz = 15 A) gir In (20) > Iz (15) — den entydige hovedfeilen. Kabelen tåler 15 A, vernet tillater 20 A — ubeskyttet kabel ved overlast. «For sikkerhets skyld» med større vern er klassisk montør- og eksamensfeil.","concept":"1,5 mm² med Iz = 15 A krever In ≤ 15. Ib = 12 A tilsier In ≥ 12 — f.eks. B13/B16 (hvis tilgjengelig) eller B16 hvis 16 ≤ 15? B16 ville gi 16 > 15 — også feil. Riktig: In ≤ 15 og ≥ 12, f.eks. B13 eller B15. B20 er klart overshot. Zs/Ia er egen sjekk (jording) — ikke blandet i samme svaralternativ her.","practical":"Montøren sier «B20 for sikkerhets skyld» på 1,5 mm² kurs. Faglig leder stopper: 20 > 15 — kabel ubeskyttet. Riktig: B13/B15 eller oppgradere kabel til 2,5 mm² før større In.","exam_trap":"«B20 for lite for fremtidig last» og «1,5 mm² krever B10» avleder fra hovedfeilen In > Iz. «12 mm² kabel» er absurd distraktor.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B20 er for lite for fremtidig last","reason":"B20 er ikke «for lite» — det er for stort i forhold til Iz. Problemet er oversizing mot kabel, ikke underdimensionering."},{"option_text":"1,5 mm² krever alltid B10","reason":"1,5 mm² krever ikke «alltid B10» — Iz = 15 A tillater In opp til 15 A. Feilen er B20 > 15, ikke kabeltype generelt."},{"option_text":"Ib = 12 A krever 12 mm² kabel","reason":"Ib = 12 A krever ikke 12 mm² — det er absurd distraktor som tester panikk. 1,5 mm² kan tåle 12 A med riktig In ≤ Iz."}],"rule":"In > Iz = hovedfeil. «For sikkerhets skyld» med større vern kan gi kabelbrann.","exam_strategy":{"look_for":"Scenario «B20 for sikkerhets skyld» med oppgitt Iz = 15 A. Kandidaten skal identifisere In (20) > Iz (15) som kritisk feil.","keywords":"«B20», «Iz = 15 A», «In (20) > Iz (15)», «kabel ikke beskyttet» og «for sikkerhets skyld» er nøkkelord.","traps":"«For lite for fremtid» og «alltid B10 på 1,5 mm²» avleder. «12 mm² kabel» er absurd — strikk umiddelbart.","elimination":"Steg 1: Sammenlign In og Iz — 20 > 15. Steg 2: Det er hovedfeilen. Steg 3: Strikk fremtid/mmk-absurd. Steg 4: Velg In > Iz."},"theory":{"lesson_slug":"vern-selektivitet/vern-koordinering","lesson_title":"Koordinering In, Iz og Ib","theory_ref":"THEORY_VERN_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-koordinering/V12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-koordinering/V12 (V12)';
  END IF;

  -- vern-selektivitet/vern-koordinering/V13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Belastningens driftsstrøm — typisk P/U for resistiv last

Hvorfor riktig svar er riktig
Ib er belastningens driftsstrøm — typisk beregnet som P/U for resistiv last. In er vernets nominelle strøm (B16 → 16 A). Iz er kabelens strømtålighet etter tabell og installasjonsforhold. Eksamen tester at kandidaten regner Ib først — ikke hopper til In.

Hva konseptet betyr
Dimensjoneringskjeden starter med last: Ib = hvor mye strøm utstyret trekker i normal drift. Deretter velges In (vern) og kabel (Iz) slik at Iz ≥ In ≥ Ib. Ik er kortslutningsstrøm ved feilpunkt — anlegg, ikke last. Symbolforveksling Ib/In/Iz er topp 10-felle i vernmodulen. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer komfyr: effekt og spenning → Ib. Deretter kabel for Iz ≥ In ≥ Ib. Han sier ikke «B16 fordi komfyr» uten å beregne Ib — og forveksler ikke Ib med In på merking. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

⚠️ Typisk eksamensfelle
«Ib = vernets merking B16» forveksler Ib og In. «Ib = Iz tabell» og «Ib = Ik» er symbolfeil.

Hvorfor de andre svarene er feil
• Vernets nominelle strøm (merking B16 → 16 A) — Vernets nominelle strøm er In — merking B16 betyr In = 16 A, ikke Ib. Ib kommer fra belastningen.
• Kabelens strømtålighet etter tabell — Kabelens strømtålighet er Iz — tabellverdi, ikke belastning. Ib er hva lasten trenger, Iz er hva kabelen tåler.
• Kortslutningsstrøm ved feilpunktet — Kortslutningsstrøm ved feilpunkt er Ik — feilscenario, ikke normal driftsstrøm Ib.

Huskeregel
Ib = last (P/U). In = vern. Iz = kabel. Regn Ib først.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rent konseptspørsmål om hva Ib er i dimensjoneringskjeden. Kandidaten skal velge belastningens driftsstrøm.
• Ord som avslører riktig svar: «belastningens driftsstrøm», «P/U», «dimensjoneringskjede» og «regn Ib først» peker mot riktig svar.
• Distraktorer som ofte lurer: In (B16) frister fordi det er et tall i oppgaven. Iz og Ik er nabo-distraktorer.
• Slik eliminerer du feil svar: Steg 1: Ib = belastning. Steg 2: Strikk In (vern). Steg 3: Strikk Iz (kabel) og Ik (feil). Steg 4: Velg driftsstrøm P/U.

Teorikobling
Koordinering In, Iz og Ib (vern-selektivitet/vern-koordinering)
THEORY_VERN_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V13","sort_in_lesson":6,"question_id":"V13","micro_lesson":{"correct_answer":"Belastningens driftsstrøm — typisk P/U for resistiv last","why_correct":"Ib er belastningens driftsstrøm — typisk beregnet som P/U for resistiv last. In er vernets nominelle strøm (B16 → 16 A). Iz er kabelens strømtålighet etter tabell og installasjonsforhold. Eksamen tester at kandidaten regner Ib først — ikke hopper til In.","concept":"Dimensjoneringskjeden starter med last: Ib = hvor mye strøm utstyret trekker i normal drift. Deretter velges In (vern) og kabel (Iz) slik at Iz ≥ In ≥ Ib. Ik er kortslutningsstrøm ved feilpunkt — anlegg, ikke last. Symbolforveksling Ib/In/Iz er topp 10-felle i vernmodulen. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Montøren dimensjonerer komfyr: effekt og spenning → Ib. Deretter kabel for Iz ≥ In ≥ Ib. Han sier ikke «B16 fordi komfyr» uten å beregne Ib — og forveksler ikke Ib med In på merking. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.","exam_trap":"«Ib = vernets merking B16» forveksler Ib og In. «Ib = Iz tabell» og «Ib = Ik» er symbolfeil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Vernets nominelle strøm (merking B16 → 16 A)","reason":"Vernets nominelle strøm er In — merking B16 betyr In = 16 A, ikke Ib. Ib kommer fra belastningen."},{"option_text":"Kabelens strømtålighet etter tabell","reason":"Kabelens strømtålighet er Iz — tabellverdi, ikke belastning. Ib er hva lasten trenger, Iz er hva kabelen tåler."},{"option_text":"Kortslutningsstrøm ved feilpunktet","reason":"Kortslutningsstrøm ved feilpunkt er Ik — feilscenario, ikke normal driftsstrøm Ib."}],"rule":"Ib = last (P/U). In = vern. Iz = kabel. Regn Ib først.","exam_strategy":{"look_for":"Rent konseptspørsmål om hva Ib er i dimensjoneringskjeden. Kandidaten skal velge belastningens driftsstrøm.","keywords":"«belastningens driftsstrøm», «P/U», «dimensjoneringskjede» og «regn Ib først» peker mot riktig svar.","traps":"In (B16) frister fordi det er et tall i oppgaven. Iz og Ik er nabo-distraktorer.","elimination":"Steg 1: Ib = belastning. Steg 2: Strikk In (vern). Steg 3: Strikk Iz (kabel) og Ik (feil). Steg 4: Velg driftsstrøm P/U."},"theory":{"lesson_slug":"vern-selektivitet/vern-koordinering","lesson_title":"Koordinering In, Iz og Ib","theory_ref":"THEORY_VERN_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-koordinering/V13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-koordinering/V13 (V13)';
  END IF;

  -- vern-selektivitet/vern-koordinering/V14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 21 ≥ 20 ≥ 18 — koordinering er teknisk OK; B16 kan anbefales som margin

Hvorfor riktig svar er riktig
Med In = 20 A, Iz = 21 A og Ib = 18 A oppfyller koordineringen: 21 ≥ 20 ≥ 18 — teknisk OK. B16 kan anbefales som margin, men B20 er ikke feil etter regelen. Eksamensfelle er In > Iz — ikke «alt annet enn minste mulige vern».

Hva konseptet betyr
Presis forståelse etter teori v1.0.1: koordinering er matematisk regel, ikke «alltid velg lavest In». B20 med Ib = 18 gir smal margin (20 vs 18) men oppfyller krav. In = Ib er ikke påkrevd. B25 ville bryte Iz (21 ≥ 25 false). Montøren som sier «B20 er for stort» uten In > Iz har misforstått regelen.

Praktisk eksempel fra elektrikerfaget
Etter feilmontering verifiseres: B20, Iz = 21, Ib = 18. 21 ≥ 20 ≥ 18 — godkjent, men montøren anbefaler B16 for bedre overlastmargin. Feilen var ikke B20 — eventuelt annet (Zs, RCD) må sjekkes separat.

⚠️ Typisk eksamensfelle
«B20 alltid feil når Ib = 18» og «In må lik Ib» er distraktorer. «B25 er riktig» forveksler med In > Iz-scenario.

Hvorfor de andre svarene er feil
• Han har rett — B20 er alltid feil når Ib = 18 A — B20 er ikke «alltid feil» når 21 ≥ 20 ≥ 18 oppfylt — regelen er oppfylt. «For stort» uten In > Iz er feil vurdering.
• In må være nøyaktig lik Ib — In må ikke være nøyaktig lik Ib — In ≥ Ib er tilstrekkelig. 20 ≥ 18 oppfylt.
• Iz = 21 A betyr at B25 er riktig løsning — B25 ville gi In > Iz (25 > 21) — det er feil, ikke riktig løsning. Iz = 21 begrenser In til maks 21 A.

Huskeregel
21 ≥ 20 ≥ 18 = OK. Hovedfeil = In > Iz, ikke «B20 for stort» uten tall.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montør feilaktig sier B20 er for stort. Kandidaten skal verifisere Iz ≥ In ≥ Ib og konkludere teknisk OK.
• Ord som avslører riktig svar: «21 ≥ 20 ≥ 18», «koordinering teknisk OK», «B16 kan anbefales» og « ikke In > Iz» er fasitmarkører.
• Distraktorer som ofte lurer: «Alltid feil B20» og In=Ib frister. B25 som «riktig» er motsatt av regelen.
• Slik eliminerer du feil svar: Steg 1: Sjekk 21 ≥ 20 ≥ 18 — OK. Steg 2: Strikk «B20 alltid feil». Steg 3: Strikk B25. Steg 4: Velg koordinering OK.

Teorikobling
Koordinering In, Iz og Ib (vern-selektivitet/vern-koordinering)
THEORY_VERN_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-koordinering/V14","sort_in_lesson":7,"question_id":"V14","micro_lesson":{"correct_answer":"21 ≥ 20 ≥ 18 — koordinering er teknisk OK; B16 kan anbefales som margin","why_correct":"Med In = 20 A, Iz = 21 A og Ib = 18 A oppfyller koordineringen: 21 ≥ 20 ≥ 18 — teknisk OK. B16 kan anbefales som margin, men B20 er ikke feil etter regelen. Eksamensfelle er In > Iz — ikke «alt annet enn minste mulige vern».","concept":"Presis forståelse etter teori v1.0.1: koordinering er matematisk regel, ikke «alltid velg lavest In». B20 med Ib = 18 gir smal margin (20 vs 18) men oppfyller krav. In = Ib er ikke påkrevd. B25 ville bryte Iz (21 ≥ 25 false). Montøren som sier «B20 er for stort» uten In > Iz har misforstått regelen.","practical":"Etter feilmontering verifiseres: B20, Iz = 21, Ib = 18. 21 ≥ 20 ≥ 18 — godkjent, men montøren anbefaler B16 for bedre overlastmargin. Feilen var ikke B20 — eventuelt annet (Zs, RCD) må sjekkes separat.","exam_trap":"«B20 alltid feil når Ib = 18» og «In må lik Ib» er distraktorer. «B25 er riktig» forveksler med In > Iz-scenario.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Han har rett — B20 er alltid feil når Ib = 18 A","reason":"B20 er ikke «alltid feil» når 21 ≥ 20 ≥ 18 oppfylt — regelen er oppfylt. «For stort» uten In > Iz er feil vurdering."},{"option_text":"In må være nøyaktig lik Ib","reason":"In må ikke være nøyaktig lik Ib — In ≥ Ib er tilstrekkelig. 20 ≥ 18 oppfylt."},{"option_text":"Iz = 21 A betyr at B25 er riktig løsning","reason":"B25 ville gi In > Iz (25 > 21) — det er feil, ikke riktig løsning. Iz = 21 begrenser In til maks 21 A."}],"rule":"21 ≥ 20 ≥ 18 = OK. Hovedfeil = In > Iz, ikke «B20 for stort» uten tall.","exam_strategy":{"look_for":"Scenario der montør feilaktig sier B20 er for stort. Kandidaten skal verifisere Iz ≥ In ≥ Ib og konkludere teknisk OK.","keywords":"«21 ≥ 20 ≥ 18», «koordinering teknisk OK», «B16 kan anbefales» og « ikke In > Iz» er fasitmarkører.","traps":"«Alltid feil B20» og In=Ib frister. B25 som «riktig» er motsatt av regelen.","elimination":"Steg 1: Sjekk 21 ≥ 20 ≥ 18 — OK. Steg 2: Strikk «B20 alltid feil». Steg 3: Strikk B25. Steg 4: Velg koordinering OK."},"theory":{"lesson_slug":"vern-selektivitet/vern-koordinering","lesson_title":"Koordinering In, Iz og Ib","theory_ref":"THEORY_VERN_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-koordinering/V14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-koordinering/V14 (V14)';
  END IF;

  -- vern-selektivitet/selektivitet-grunnlag/V15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dårlig selektivitet — hovedvern løste i stedet for (eller sammen med) gruppevern

Hvorfor riktig svar er riktig
Lokal kortslutning på barnerom skal tas av B16 gruppevern — ikke hele leiligheten. «Alt mørkt ved liten feil» tyder på dårlig selektivitet: hovedvern B63 løste i stedet for (eller sammen med) gruppevern. Større hovedvern alene gir ikke automatisk selektivitet — koordinering av In, Im og tid må planlegges ved tavleprosjektering.

Hva konseptet betyr
Selektivitet = lokal feil → lokal utkobling. Strømselektivitet: kortslutningsstrøm ved kursfeil skal nå gruppevernets Im før hovedvernets Im. B63 over B16 er nødvendig, ikke tilstrekkelig — koordinering av In, Im og tid kreves. Selektivitet gjelder MCB-hierarki, ikke bare RCD (L4). Cascade (begge løser) er dårligere enn selektivt — brukeropplevelse og driftssikkerhet lider.

Praktisk eksempel fra elektrikerfaget
Leilighet mørkner totalt ved kortslutning i ett stikk. Montøren sjekker om både B63 og B16 løste (cascade) — da er selektivitet dårlig. Riktig opplegg: gruppevern tar feilen, hoved står. Han dokumenterer funn og anbefaler prosjektrevisjon — ikke større gruppevern eller «det må være slik».

⚠️ Typisk eksamensfelle
«B16 for lite — må B63 på kurs» og «kortslutning krever total utkobling» er feil. «Selektivitet bare RCD» ignorerer MCB-hierarki (L3).

Hvorfor de andre svarene er feil
• B16 er for lite — må være B63 på kurs — B63 på kurs er feil dimensjonering — gruppevern skal matche kurs, ikke hovedvern. Problemet er selektivitet, ikke for lite gruppevern. Større gruppe løser ikke cascade-problemet.
• Kortslutning krever alltid total utkobling — Kortslutning krever ikke total utkobling — ideelt skal lokal feil tas lokalt. Total mørklegging er symptom på dårlig selektivitet, ikke krav.
• Selektivitet gjelder bare RCD, ikke MCB — Selektivitet gjelder absolutt MCB-hierarki — ikke bare RCD. L3 handler om strøm/tid/energi mellom vern generelt; L4 utdyper RCD-hierarki.

Huskeregel
Lokal feil → gruppevern. «Alt mørkt» = selektivitetsproblem. Størrelse alene ≠ selektivitet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: liten feil, hele leilighet mørk. Kandidaten skal velge dårlig selektivitet — hoved løste i stedet for gruppe.
• Ord som avslører riktig svar: «hele leiligheten mørk», «gruppevern B16», «hovedvern B63», «selektivitet» og «lokal feil» er nøkkelord.
• Distraktorer som ofte lurer: Større gruppevern og total utkobling er distraktorer. «Bare RCD» blander L3 og L4.
• Slik eliminerer du feil svar: Steg 1: Lokal feil + total mørk = selektivitet. Steg 2: Strikk B63 på kurs og total utkobling. Steg 3: Strikk «bare RCD». Steg 4: Velg dårlig selektivitet.

Teorikobling
Selektivitet — grunnprinsipp (vern-selektivitet/selektivitet-grunnlag)
THEORY_VERN_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V15","sort_in_lesson":1,"question_id":"V15","micro_lesson":{"correct_answer":"Dårlig selektivitet — hovedvern løste i stedet for (eller sammen med) gruppevern","why_correct":"Lokal kortslutning på barnerom skal tas av B16 gruppevern — ikke hele leiligheten. «Alt mørkt ved liten feil» tyder på dårlig selektivitet: hovedvern B63 løste i stedet for (eller sammen med) gruppevern. Større hovedvern alene gir ikke automatisk selektivitet — koordinering av In, Im og tid må planlegges ved tavleprosjektering.","concept":"Selektivitet = lokal feil → lokal utkobling. Strømselektivitet: kortslutningsstrøm ved kursfeil skal nå gruppevernets Im før hovedvernets Im. B63 over B16 er nødvendig, ikke tilstrekkelig — koordinering av In, Im og tid kreves. Selektivitet gjelder MCB-hierarki, ikke bare RCD (L4). Cascade (begge løser) er dårligere enn selektivt — brukeropplevelse og driftssikkerhet lider.","practical":"Leilighet mørkner totalt ved kortslutning i ett stikk. Montøren sjekker om både B63 og B16 løste (cascade) — da er selektivitet dårlig. Riktig opplegg: gruppevern tar feilen, hoved står. Han dokumenterer funn og anbefaler prosjektrevisjon — ikke større gruppevern eller «det må være slik».","exam_trap":"«B16 for lite — må B63 på kurs» og «kortslutning krever total utkobling» er feil. «Selektivitet bare RCD» ignorerer MCB-hierarki (L3).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B16 er for lite — må være B63 på kurs","reason":"B63 på kurs er feil dimensjonering — gruppevern skal matche kurs, ikke hovedvern. Problemet er selektivitet, ikke for lite gruppevern. Større gruppe løser ikke cascade-problemet."},{"option_text":"Kortslutning krever alltid total utkobling","reason":"Kortslutning krever ikke total utkobling — ideelt skal lokal feil tas lokalt. Total mørklegging er symptom på dårlig selektivitet, ikke krav."},{"option_text":"Selektivitet gjelder bare RCD, ikke MCB","reason":"Selektivitet gjelder absolutt MCB-hierarki — ikke bare RCD. L3 handler om strøm/tid/energi mellom vern generelt; L4 utdyper RCD-hierarki."}],"rule":"Lokal feil → gruppevern. «Alt mørkt» = selektivitetsproblem. Størrelse alene ≠ selektivitet.","exam_strategy":{"look_for":"Scenario: liten feil, hele leilighet mørk. Kandidaten skal velge dårlig selektivitet — hoved løste i stedet for gruppe.","keywords":"«hele leiligheten mørk», «gruppevern B16», «hovedvern B63», «selektivitet» og «lokal feil» er nøkkelord.","traps":"Større gruppevern og total utkobling er distraktorer. «Bare RCD» blander L3 og L4.","elimination":"Steg 1: Lokal feil + total mørk = selektivitet. Steg 2: Strikk B63 på kurs og total utkobling. Steg 3: Strikk «bare RCD». Steg 4: Velg dårlig selektivitet."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-grunnlag","lesson_title":"Selektivitet — grunnprinsipp","theory_ref":"THEORY_VERN_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-grunnlag/V15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-grunnlag/V15 (V15)';
  END IF;

  -- vern-selektivitet/selektivitet-grunnlag/V16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Strøm · tid · energi

Hvorfor riktig svar er riktig
ELE3030 krever oversikt over tre selektivitetsmekanismer: strømselektivitet (In/Im-forskjell), tidsselektivitet (forsinket hovedvern) og energiselektivitet (industri, begrenset pensum). Spenning/strøm/effekt er fysikk — ikke selektivitetsbegreper. Ib/In/Iz er dimensjonering (L2), og 30/100/300 mA er RCD-nivåer (L4).

Hva konseptet betyr
Strømselektivitet: underordnet vern utløser ved lavere feilstrøm (mindre In/Im). Tidsselektivitet: hovedvern forsinket slik at gruppe rekker først (MCB eller RCD S-type). Energiselektivitet: fuse/vern koordinering i industri. 30/100/300 mA er RCD-nivåer — relatert, men ikke definisjonen av selektivitetsmekanismer generelt. Phase 2 skiller L3 (MCB) fra L4 (RCD) bevisst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Montøren planlegger tavle: B63 hoved, B16 grupper — strømselektivitet. 300 mA S-type hoved-RCD + 30 mA grupper — tidsselektivitet. I næring kan energiselektivitet med sikringer komme — bolig fokuserer på strøm og tid. Han bruker riktig begrep i rapport og muntlig eksamen.

⚠️ Typisk eksamensfelle
«Ib · In · Iz» er dimensjoneringskjede (L2), ikke selektivitet. «30/100/300 mA» er RCD-nivåer — frister fra P1 uten L3-kontekst.

Hvorfor de andre svarene er feil
• Spenning · strøm · effekt — Spenning, strøm og effekt er grunnleggende elektriske størrelser — ikke selektivitetsmekanismer mellom vern. De brukes i beregninger, men er ikke selve koordineringsgrepene.
• Ib · In · Iz — Ib, In og Iz er dimensjoneringskjede for kabel og vern — koordinering, ikke selektivitetsmekanismer mellom hierarkinivåer. Dette er L2-stoff.
• 30 mA · 100 mA · 300 mA — 30/100/300 mA er RCD-terskelnivåer — viktig i L4, men spørsmålet ber om generelle selektivitetsmekanismer (strøm, tid, energi) på oversiktsnivå.

Huskeregel
Selektivitet ELE3030: strøm · tid · energi. Ikke Ib/In/Iz eller RCD-mA alene.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om tre selektivitetsmekanismer på oversiktsnivå. Kandidaten skal velge strøm, tid, energi.
• Ord som avslører riktig svar: «tre mekanismer», «oversiktsnivå», «strømselektivitet», «tidsselektivitet», «energiselektivitet» er fasitmarkører.
• Distraktorer som ofte lurer: Ib/In/Iz frister fra L2. RCD mA-nivåer frister fra P1/L4.
• Slik eliminerer du feil svar: Steg 1: Selektivitet mellom vern → strøm/tid/energi. Steg 2: Strikk dimensjoneringskjede. Steg 3: Strikk RCD-nivåer som full definisjon. Steg 4: Velg B.

Teorikobling
Selektivitet — grunnprinsipp (vern-selektivitet/selektivitet-grunnlag)
THEORY_VERN_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V16","sort_in_lesson":2,"question_id":"V16","micro_lesson":{"correct_answer":"Strøm · tid · energi","why_correct":"ELE3030 krever oversikt over tre selektivitetsmekanismer: strømselektivitet (In/Im-forskjell), tidsselektivitet (forsinket hovedvern) og energiselektivitet (industri, begrenset pensum). Spenning/strøm/effekt er fysikk — ikke selektivitetsbegreper. Ib/In/Iz er dimensjonering (L2), og 30/100/300 mA er RCD-nivåer (L4).","concept":"Strømselektivitet: underordnet vern utløser ved lavere feilstrøm (mindre In/Im). Tidsselektivitet: hovedvern forsinket slik at gruppe rekker først (MCB eller RCD S-type). Energiselektivitet: fuse/vern koordinering i industri. 30/100/300 mA er RCD-nivåer — relatert, men ikke definisjonen av selektivitetsmekanismer generelt. Phase 2 skiller L3 (MCB) fra L4 (RCD) bevisst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Montøren planlegger tavle: B63 hoved, B16 grupper — strømselektivitet. 300 mA S-type hoved-RCD + 30 mA grupper — tidsselektivitet. I næring kan energiselektivitet med sikringer komme — bolig fokuserer på strøm og tid. Han bruker riktig begrep i rapport og muntlig eksamen.","exam_trap":"«Ib · In · Iz» er dimensjoneringskjede (L2), ikke selektivitet. «30/100/300 mA» er RCD-nivåer — frister fra P1 uten L3-kontekst.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Spenning · strøm · effekt","reason":"Spenning, strøm og effekt er grunnleggende elektriske størrelser — ikke selektivitetsmekanismer mellom vern. De brukes i beregninger, men er ikke selve koordineringsgrepene."},{"option_text":"Ib · In · Iz","reason":"Ib, In og Iz er dimensjoneringskjede for kabel og vern — koordinering, ikke selektivitetsmekanismer mellom hierarkinivåer. Dette er L2-stoff."},{"option_text":"30 mA · 100 mA · 300 mA","reason":"30/100/300 mA er RCD-terskelnivåer — viktig i L4, men spørsmålet ber om generelle selektivitetsmekanismer (strøm, tid, energi) på oversiktsnivå."}],"rule":"Selektivitet ELE3030: strøm · tid · energi. Ikke Ib/In/Iz eller RCD-mA alene.","exam_strategy":{"look_for":"Konseptspørsmål om tre selektivitetsmekanismer på oversiktsnivå. Kandidaten skal velge strøm, tid, energi.","keywords":"«tre mekanismer», «oversiktsnivå», «strømselektivitet», «tidsselektivitet», «energiselektivitet» er fasitmarkører.","traps":"Ib/In/Iz frister fra L2. RCD mA-nivåer frister fra P1/L4.","elimination":"Steg 1: Selektivitet mellom vern → strøm/tid/energi. Steg 2: Strikk dimensjoneringskjede. Steg 3: Strikk RCD-nivåer som full definisjon. Steg 4: Velg B."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-grunnlag","lesson_title":"Selektivitet — grunnprinsipp","theory_ref":"THEORY_VERN_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-grunnlag/V16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-grunnlag/V16 (V16)';
  END IF;

  -- vern-selektivitet/selektivitet-grunnlag/V17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feil — selektivitet krever bevisst koordinering (In, Im, tid) — størrelse alene er ikke garanti

Hvorfor riktig svar er riktig
Påstanden «automatisk selektivitet når hovedvern er større enn gruppevern» er feil. B63 over B16 er nødvendig, ikke tilstrekkelig — selektivitet krever bevisst koordinering av In, Im og tid ved tavleprosjektering. Størrelse alene er ikke garanti.

Hva konseptet betyr
Klassisk eksamensdistraktor: «større hoved = selektivt». Virkeligheten: kortslutningsstrøm må nå gruppevernets Im, tidsforsinkelse kan være nødvendig, og cascade (begge løser) er dårligere enn selektivt. Gjelder bolig og næring — ikke «bare RCD» eller «bare næring». På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Prosjekterende velger B63 hoved og B16 grupper — men sjekker også Ik ved kursfeil og Im-verdier, eventuelt tidsforsinkelse. Montøren installerer etter prosjekt — han antar ikke selektivitet «automatisk» fordi hoved er større. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

⚠️ Typisk eksamensfelle
«Alltid sant i bolig» frister fordi mange boliger har større hoved. «Sant bare RCD/næring» deler feil påstand i stedet for å avvise den.

Hvorfor de andre svarene er feil
• Alltid sant i bolig — Ikke alltid sant i bolig — mange boliger opplever cascade nettopp fordi størrelse alene ikke garanterer selektivitet.
• Sant bare for RCD — Selektivitet gjelder ikke bare RCD — MCB-hierarki har egne prinsipper. Påstanden er feil for MCB også.
• Sant bare i næring — Gjelder ikke «bare næring» — prinsippet om koordinering gjelder bolig og næring. Påstanden er generelt feil.

Huskeregel
Større hoved ≠ automatisk selektivt. Planlegg In, Im, tid bevisst.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Påstandsspørsmål om «automatisk selektivitet ved større hoved». Kandidaten skal avvise — koordinering kreves.
• Ord som avslører riktig svar: «størrelse alene ikke garanti», «bevisst koordinering», «In, Im, tid» og «nødvendig, ikke tilstrekkelig» er fasitmarkører.
• Distraktorer som ofte lurer: «Alltid sant i bolig» er hovedfellen. «Bare RCD» og «bare næring» deler feil logikk.
• Slik eliminerer du feil svar: Steg 1: Påstand = større = selektivt? Nei. Steg 2: Strikk «alltid sant». Steg 3: Strikk RCD/næring-unntak. Steg 4: Velg feil — koordinering kreves.

Teorikobling
Selektivitet — grunnprinsipp (vern-selektivitet/selektivitet-grunnlag)
THEORY_VERN_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V17","sort_in_lesson":3,"question_id":"V17","micro_lesson":{"correct_answer":"Feil — selektivitet krever bevisst koordinering (In, Im, tid) — størrelse alene er ikke garanti","why_correct":"Påstanden «automatisk selektivitet når hovedvern er større enn gruppevern» er feil. B63 over B16 er nødvendig, ikke tilstrekkelig — selektivitet krever bevisst koordinering av In, Im og tid ved tavleprosjektering. Størrelse alene er ikke garanti.","concept":"Klassisk eksamensdistraktor: «større hoved = selektivt». Virkeligheten: kortslutningsstrøm må nå gruppevernets Im, tidsforsinkelse kan være nødvendig, og cascade (begge løser) er dårligere enn selektivt. Gjelder bolig og næring — ikke «bare RCD» eller «bare næring». På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Prosjekterende velger B63 hoved og B16 grupper — men sjekker også Ik ved kursfeil og Im-verdier, eventuelt tidsforsinkelse. Montøren installerer etter prosjekt — han antar ikke selektivitet «automatisk» fordi hoved er større. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.","exam_trap":"«Alltid sant i bolig» frister fordi mange boliger har større hoved. «Sant bare RCD/næring» deler feil påstand i stedet for å avvise den.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Alltid sant i bolig","reason":"Ikke alltid sant i bolig — mange boliger opplever cascade nettopp fordi størrelse alene ikke garanterer selektivitet."},{"option_text":"Sant bare for RCD","reason":"Selektivitet gjelder ikke bare RCD — MCB-hierarki har egne prinsipper. Påstanden er feil for MCB også."},{"option_text":"Sant bare i næring","reason":"Gjelder ikke «bare næring» — prinsippet om koordinering gjelder bolig og næring. Påstanden er generelt feil."}],"rule":"Større hoved ≠ automatisk selektivt. Planlegg In, Im, tid bevisst.","exam_strategy":{"look_for":"Påstandsspørsmål om «automatisk selektivitet ved større hoved». Kandidaten skal avvise — koordinering kreves.","keywords":"«størrelse alene ikke garanti», «bevisst koordinering», «In, Im, tid» og «nødvendig, ikke tilstrekkelig» er fasitmarkører.","traps":"«Alltid sant i bolig» er hovedfellen. «Bare RCD» og «bare næring» deler feil logikk.","elimination":"Steg 1: Påstand = større = selektivt? Nei. Steg 2: Strikk «alltid sant». Steg 3: Strikk RCD/næring-unntak. Steg 4: Velg feil — koordinering kreves."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-grunnlag","lesson_title":"Selektivitet — grunnprinsipp","theory_ref":"THEORY_VERN_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-grunnlag/V17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-grunnlag/V17 (V17)';
  END IF;

  -- vern-selektivitet/selektivitet-grunnlag/V18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: B16 løser — hovedvern skal stå (forutsatt tilstrekkelig Ik for B16s Im)

Hvorfor riktig svar er riktig
Ved kortslutning på stuekurs med høy Ik skal B16 gruppevern løse — hovedvern B25 skal stå (forutsatt tilstrekkelig Ik for B16s Im). Strømselektivitet: feilstrøm ved kursfeil når gruppevernets Im før hovedvernets Im.

Hva konseptet betyr
Ideelt selektivt opplegg: lokal feil → lokal vern. B25 hoved har høyere Im enn B16 gruppe — ved kortslutning på stuekursen er If høy nok for B16, men hoved skal tåle kortslutning (Icn) uten å løse først. Full beregning er utover ELE3030 — prinsippet er eksamensnivå. «Hoved løser alltid først» er feil — nærmest nett ≠ først utløst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Stuekurs kortslutning — B16 løser, B25 står. Montøren bekrefter selektivitet ved inspeksjon: kun én kurs mørk. Hvis begge løste, er selektivitet dårlig — prosjekt må revideres. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

⚠️ Typisk eksamensfelle
«B25 løser først fordi nærmest nett» og «begge skal alltid løse» er feil. «Kortslutning ufarlig» er absurd.

Hvorfor de andre svarene er feil
• B25 løser alltid først fordi den er nærmest nett — Hovedvern løser ikke «alltid først» — selektivitet sikrer at gruppevern tar lokal feil. Nærmest nett er feil logikk.
• Begge skal alltid løse — Begge skal ikke alltid løse — cascade er dårligere enn selektivt. Ideelt: kun gruppevern.
• Ingen vern skal løse — kortslutning er ufarlig — Kortslutning er farlig — vern skal utløse raskt. «Ingen vern skal løse» er livsfarlig distraktor.

Huskeregel
Kortslutning på kurs → gruppevern løser. Hoved står ved selektivitet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med B25 hoved, B16 gruppe, kortslutning på gruppekurs. Kandidaten skal velge B16 løser, hoved står.
• Ord som avslører riktig svar: «B16 løser», «hovedvern skal stå», «strømselektivitet», «tilstrekkelig Ik for Im» er fasitmarkører.
• Distraktorer som ofte lurer: «Hoved først» og «begge løser» er hovedfeller. «Ufarlig kortslutning» er absurd.
• Slik eliminerer du feil svar: Steg 1: Feil på kurs → gruppevern. Steg 2: Strikk hoved først og begge løser. Steg 3: Strikk ufarlig. Steg 4: Velg B16 løser.

Teorikobling
Selektivitet — grunnprinsipp (vern-selektivitet/selektivitet-grunnlag)
THEORY_VERN_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V18","sort_in_lesson":4,"question_id":"V18","micro_lesson":{"correct_answer":"B16 løser — hovedvern skal stå (forutsatt tilstrekkelig Ik for B16s Im)","why_correct":"Ved kortslutning på stuekurs med høy Ik skal B16 gruppevern løse — hovedvern B25 skal stå (forutsatt tilstrekkelig Ik for B16s Im). Strømselektivitet: feilstrøm ved kursfeil når gruppevernets Im før hovedvernets Im.","concept":"Ideelt selektivt opplegg: lokal feil → lokal vern. B25 hoved har høyere Im enn B16 gruppe — ved kortslutning på stuekursen er If høy nok for B16, men hoved skal tåle kortslutning (Icn) uten å løse først. Full beregning er utover ELE3030 — prinsippet er eksamensnivå. «Hoved løser alltid først» er feil — nærmest nett ≠ først utløst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Stuekurs kortslutning — B16 løser, B25 står. Montøren bekrefter selektivitet ved inspeksjon: kun én kurs mørk. Hvis begge løste, er selektivitet dårlig — prosjekt må revideres. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.","exam_trap":"«B25 løser først fordi nærmest nett» og «begge skal alltid løse» er feil. «Kortslutning ufarlig» er absurd.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B25 løser alltid først fordi den er nærmest nett","reason":"Hovedvern løser ikke «alltid først» — selektivitet sikrer at gruppevern tar lokal feil. Nærmest nett er feil logikk."},{"option_text":"Begge skal alltid løse","reason":"Begge skal ikke alltid løse — cascade er dårligere enn selektivt. Ideelt: kun gruppevern."},{"option_text":"Ingen vern skal løse — kortslutning er ufarlig","reason":"Kortslutning er farlig — vern skal utløse raskt. «Ingen vern skal løse» er livsfarlig distraktor."}],"rule":"Kortslutning på kurs → gruppevern løser. Hoved står ved selektivitet.","exam_strategy":{"look_for":"Scenario med B25 hoved, B16 gruppe, kortslutning på gruppekurs. Kandidaten skal velge B16 løser, hoved står.","keywords":"«B16 løser», «hovedvern skal stå», «strømselektivitet», «tilstrekkelig Ik for Im» er fasitmarkører.","traps":"«Hoved først» og «begge løser» er hovedfeller. «Ufarlig kortslutning» er absurd.","elimination":"Steg 1: Feil på kurs → gruppevern. Steg 2: Strikk hoved først og begge løser. Steg 3: Strikk ufarlig. Steg 4: Velg B16 løser."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-grunnlag","lesson_title":"Selektivitet — grunnprinsipp","theory_ref":"THEORY_VERN_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-grunnlag/V18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-grunnlag/V18 (V18)';
  END IF;

  -- vern-selektivitet/selektivitet-grunnlag/V19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først

Hvorfor riktig svar er riktig
Tidsselektivitet betyr at oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først. Gjelder MCB med tidsforsinkelse og RCD S-type (L4). Skilles fra strømselektivitet (Im/In) og energiselektivitet.

Hva konseptet betyr
Tidsforsinkelse på hovedvern gir underordnet vern tid til å utløse ved samme feil. RCD type S (300 mA selektiv) er klassisk tidsselektivt hovedvern mot 30 mA grupper. «Vern utløser raskere jo høyere In» er feil. RCD måler differanse, ikke «tid siden sist utløsning» som hovedfunksjon. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Tavle med 300 mA S-type hoved-RCD og 30 mA gruppe-RCD: ved jordfeil på bad løser 30 mA umiddelbart — S-type venter. Montøren forstår at tidsselektivitet er planlagt grep, ikke tilfeldig. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

⚠️ Typisk eksamensfelle
«Høyere In = raskere utløsning» og «RCD måler tid siden utløsning» forveksler mekanismer. kWh-måler er absurd distraktor.

Hvorfor de andre svarene er feil
• Vern utløser raskere jo høyere In er — Høyere In gir ikke automatisk raskere utløsning — karakteristikk og Im avgjør kortslutningsutløsning. Tidsselektivitet handler om forsinkelse, ikke In-størrelse.
• RCD måler tid siden siste utløsning — RCD måler differansestrøm — ikke «tid siden siste utløsning» som hovedfunksjon. S-type har innebygd tidsforsinkelse, men det er ikke det samme som denne påstanden.
• Selektivitet måles i millisekunder på kWh-måler — Selektivitet måles ikke på kWh-måler — absurd distraktor. Tidsselektivitet er vernkoordinering, ikke energimåling.

Huskeregel
Tidsselektivitet = forsinket hovedvern → underordnet rekker først.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om definisjon av tidsselektivitet. Kandidaten skal velge forsinket oppstrøms utløsning.
• Ord som avslører riktig svar: «oppstrøms vern», «forsinket utløsning», «underordnet rekker først» og «tidsselektivitet» er fasitmarkører.
• Distraktorer som ofte lurer: In-størrelse og RCD-tid siden utløsning er distraktorer. kWh-måler er absurd — strikk raskt.
• Slik eliminerer du feil svar: Steg 1: Tid + selektivitet → forsinket hoved. Steg 2: Strikk In-raskere. Steg 3: Strikk RCD-tid og kWh. Steg 4: Velg forsinket oppstrøms.

Teorikobling
Selektivitet — grunnprinsipp (vern-selektivitet/selektivitet-grunnlag)
THEORY_VERN_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V19","sort_in_lesson":5,"question_id":"V19","micro_lesson":{"correct_answer":"Oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først","why_correct":"Tidsselektivitet betyr at oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først. Gjelder MCB med tidsforsinkelse og RCD S-type (L4). Skilles fra strømselektivitet (Im/In) og energiselektivitet.","concept":"Tidsforsinkelse på hovedvern gir underordnet vern tid til å utløse ved samme feil. RCD type S (300 mA selektiv) er klassisk tidsselektivt hovedvern mot 30 mA grupper. «Vern utløser raskere jo høyere In» er feil. RCD måler differanse, ikke «tid siden sist utløsning» som hovedfunksjon. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Tavle med 300 mA S-type hoved-RCD og 30 mA gruppe-RCD: ved jordfeil på bad løser 30 mA umiddelbart — S-type venter. Montøren forstår at tidsselektivitet er planlagt grep, ikke tilfeldig. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.","exam_trap":"«Høyere In = raskere utløsning» og «RCD måler tid siden utløsning» forveksler mekanismer. kWh-måler er absurd distraktor.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Vern utløser raskere jo høyere In er","reason":"Høyere In gir ikke automatisk raskere utløsning — karakteristikk og Im avgjør kortslutningsutløsning. Tidsselektivitet handler om forsinkelse, ikke In-størrelse."},{"option_text":"RCD måler tid siden siste utløsning","reason":"RCD måler differansestrøm — ikke «tid siden siste utløsning» som hovedfunksjon. S-type har innebygd tidsforsinkelse, men det er ikke det samme som denne påstanden."},{"option_text":"Selektivitet måles i millisekunder på kWh-måler","reason":"Selektivitet måles ikke på kWh-måler — absurd distraktor. Tidsselektivitet er vernkoordinering, ikke energimåling."}],"rule":"Tidsselektivitet = forsinket hovedvern → underordnet rekker først.","exam_strategy":{"look_for":"Konseptspørsmål om definisjon av tidsselektivitet. Kandidaten skal velge forsinket oppstrøms utløsning.","keywords":"«oppstrøms vern», «forsinket utløsning», «underordnet rekker først» og «tidsselektivitet» er fasitmarkører.","traps":"In-størrelse og RCD-tid siden utløsning er distraktorer. kWh-måler er absurd — strikk raskt.","elimination":"Steg 1: Tid + selektivitet → forsinket hoved. Steg 2: Strikk In-raskere. Steg 3: Strikk RCD-tid og kWh. Steg 4: Velg forsinket oppstrøms."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-grunnlag","lesson_title":"Selektivitet — grunnprinsipp","theory_ref":"THEORY_VERN_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-grunnlag/V19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-grunnlag/V19 (V19)';
  END IF;

  -- vern-selektivitet/selektivitet-grunnlag/V20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Nei — det er RCD-selektivitet; MCB-hierarki har egne prinsipper (L3 vs L4)

Hvorfor riktig svar er riktig
«Selektivitet = 30 mA før 300 mA» er RCD-selektivitet (L4) — ikke fullstendig definisjon av selektivitet generelt. MCB-hierarki har egne prinsipper: strømselektivitet (Im/In), tidsselektivitet og energiselektivitet (L3). Phase 2 skiller L3 og L4 bevisst.

Hva konseptet betyr
P1 introduserte 30/300 mA som eksempel. P2 går dypere: L3 = MCB/vern generelt, L4 = RCD-hierarki og S-type. Å redusere all selektivitet til RCD-nivåer er eksamensfelle. Selektivitet finnes absolutt i bolig — både MCB og RCD.

Praktisk eksempel fra elektrikerfaget
Montøren planlegger tavle: B63/B16-selektivitet (L3) og 300 mA S + 30 mA grupper (L4). Han blander ikke begrepene — MCB cascade og RCD-hierarki er relaterte, men ikke identiske definisjoner. Ved kursfeil på stue skal B16 løse uten at hoved tar alt; ved jordfeil på bad skal 30 mA gruppe løse før 300 mA S-type venter.

⚠️ Typisk eksamensfelle
«Selektivitet bare RCD» og «gjelder MCB og RCD identisk» er feil. «Finnes ikke i bolig» er absurd.

Hvorfor de andre svarene er feil
• Ja — selektivitet handler bare om RCD — Kandidaten husker «30 mA før 300 mA» fra intro og tror selektivitet kun handler om RCD. Montøren som kun planlegger RCD-hierarki uten B63/B16-koordinering får hele tavlen mørk ved én kursfeil — MCB-selektivitet (strøm/tid) er eget prinsipp, ikke bare RCD-nivåer.
• Ja — gjelder både MCB og RCD identisk — Kandidaten tror MCB og RCD følger identiske selektivitetsregler fordi begge er «vern». I praksis dimensjoneres B63/B16 etter Im og Ik, mens 30/300 mA RCD følger tids- og terskel-logikk — to relaterte, men ulike mekanismer som ikke kan slås sammen til én definisjon.
• Nei — selektivitet finnes ikke i bolig — Kandidaten mener selektivitet bare gjelder næring og industri. I vanlig boligtavle er B25 hoved + B16 grupper og 300 mA S + 30 mA grupper standard selektivt opplegg — påstanden om at det «ikke finnes i bolig» er grunnleggende feil og ville gi feil prosjektering.

Huskeregel
L3: MCB selektivitet (strøm/tid/energi). L4: RCD (30/300 mA, S-type). Ikke én definisjon.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Påstandsspørsmål om «30 mA før 300 mA» som full selektivitetsdefinisjon. Kandidaten skal avvise — MCB har egne prinsipper (L3 vs L4).
• Ord som avslører riktig svar: «RCD-selektivitet», «MCB-hierarki egne prinsipper», «L3 vs L4» og «ikke fullstendig definisjon» er fasitmarkører.
• Distraktorer som ofte lurer: «Bare RCD» og «identisk MCB/RCD» frister fra P1. «Finnes ikke bolig» er absurd.
• Slik eliminerer du feil svar: Steg 1: 30/300 = RCD-delsystem. Steg 2: MCB har L3-prinsipper. Steg 3: Strikk «bare RCD» og «identisk». Steg 4: Velg L3 vs L4.

Teorikobling
Selektivitet — grunnprinsipp (vern-selektivitet/selektivitet-grunnlag)
THEORY_VERN_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V20","sort_in_lesson":6,"question_id":"V20","micro_lesson":{"correct_answer":"Nei — det er RCD-selektivitet; MCB-hierarki har egne prinsipper (L3 vs L4)","why_correct":"«Selektivitet = 30 mA før 300 mA» er RCD-selektivitet (L4) — ikke fullstendig definisjon av selektivitet generelt. MCB-hierarki har egne prinsipper: strømselektivitet (Im/In), tidsselektivitet og energiselektivitet (L3). Phase 2 skiller L3 og L4 bevisst.","concept":"P1 introduserte 30/300 mA som eksempel. P2 går dypere: L3 = MCB/vern generelt, L4 = RCD-hierarki og S-type. Å redusere all selektivitet til RCD-nivåer er eksamensfelle. Selektivitet finnes absolutt i bolig — både MCB og RCD.","practical":"Montøren planlegger tavle: B63/B16-selektivitet (L3) og 300 mA S + 30 mA grupper (L4). Han blander ikke begrepene — MCB cascade og RCD-hierarki er relaterte, men ikke identiske definisjoner. Ved kursfeil på stue skal B16 løse uten at hoved tar alt; ved jordfeil på bad skal 30 mA gruppe løse før 300 mA S-type venter.","exam_trap":"«Selektivitet bare RCD» og «gjelder MCB og RCD identisk» er feil. «Finnes ikke i bolig» er absurd.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ja — selektivitet handler bare om RCD","reason":"Kandidaten husker «30 mA før 300 mA» fra intro og tror selektivitet kun handler om RCD. Montøren som kun planlegger RCD-hierarki uten B63/B16-koordinering får hele tavlen mørk ved én kursfeil — MCB-selektivitet (strøm/tid) er eget prinsipp, ikke bare RCD-nivåer."},{"option_text":"Ja — gjelder både MCB og RCD identisk","reason":"Kandidaten tror MCB og RCD følger identiske selektivitetsregler fordi begge er «vern». I praksis dimensjoneres B63/B16 etter Im og Ik, mens 30/300 mA RCD følger tids- og terskel-logikk — to relaterte, men ulike mekanismer som ikke kan slås sammen til én definisjon."},{"option_text":"Nei — selektivitet finnes ikke i bolig","reason":"Kandidaten mener selektivitet bare gjelder næring og industri. I vanlig boligtavle er B25 hoved + B16 grupper og 300 mA S + 30 mA grupper standard selektivt opplegg — påstanden om at det «ikke finnes i bolig» er grunnleggende feil og ville gi feil prosjektering."}],"rule":"L3: MCB selektivitet (strøm/tid/energi). L4: RCD (30/300 mA, S-type). Ikke én definisjon.","exam_strategy":{"look_for":"Påstandsspørsmål om «30 mA før 300 mA» som full selektivitetsdefinisjon. Kandidaten skal avvise — MCB har egne prinsipper (L3 vs L4).","keywords":"«RCD-selektivitet», «MCB-hierarki egne prinsipper», «L3 vs L4» og «ikke fullstendig definisjon» er fasitmarkører.","traps":"«Bare RCD» og «identisk MCB/RCD» frister fra P1. «Finnes ikke bolig» er absurd.","elimination":"Steg 1: 30/300 = RCD-delsystem. Steg 2: MCB har L3-prinsipper. Steg 3: Strikk «bare RCD» og «identisk». Steg 4: Velg L3 vs L4."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-grunnlag","lesson_title":"Selektivitet — grunnprinsipp","theory_ref":"THEORY_VERN_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-grunnlag/V20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-grunnlag/V20 (V20)';
  END IF;

  -- vern-selektivitet/selektivitet-grunnlag/V21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dårligere enn selektivt — ideelt skal gruppevern ta feilen alene; hoved skal tåle kortslutning (Icn)

Hvorfor riktig svar er riktig
Når både hovedvern og gruppevern løser ved kortslutning på én maskinkurs (cascade), er resultatet dårligere enn selektivt opplegg. Ideelt skal gruppevern ta lokal feil alene — hovedvern skal tåle kortslutning (Icn) uten å koble ut hele hallen. «Backup» er at hoved tåler feilen, ikke at alt mørklegges.

Hva konseptet betyr
Cascade = begge nivåer utløser — dårlig brukeropplevelse og unødvendig utkobling. Selektivt = kun gruppevern. Strømselektivitet krever koordinering av In, Im og Ik. Selektivitet er ikke ulovlig i næring — tvert imot ofte krav. RCD er ett verktøy — MCB-selektivitet er like viktig. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Eier klager: «Hele hallen mørk ved én maskinfeil.» Montøren finner B100 hoved og B25 gruppe begge utløst. Faglig vurdering: dårlig selektivitet — prosjekt bør revideres med riktig Im-koordinering eller tidsforsinkelse. Ikke «normalt backup».

⚠️ Typisk eksamensfelle
«Normalt og ønskelig backup» er hovedfellen — kandidater tror dobbel utløsning er «sikrere». «Selektivitet ulovlig næring» og «kun RCD» er distraktorer.

Hvorfor de andre svarene er feil
• Normalt og ønskelig backup — Cascade er ikke «normalt og ønskelig» — det er dårligere enn selektivt. Backup betyr hoved tåler feil, ikke at alt kobles ut.
• Selektivitet er ulovlig i næring — Selektivitet er ikke ulovlig i næring — hierarki gjelder bolig og næring. Cascade er uønsket, ikke påkrevd.
• Kun RCD kan gi selektivitet — RCD kan gi selektivitet, men MCB-hierarki har egne prinsipper — «kun RCD» ignorerer strømselektivitet mellom automater.

Huskeregel
Cascade = dårlig. Lokal feil → kun gruppevern. Hoved tåler (Icn).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Næringsscenario: lokal feil, hele hall mørk, begge vern utløst. Kandidaten skal velge dårligere enn selektivt — gruppe skal ta feilen alene.
• Ord som avslører riktig svar: «cascade», «gruppe + hoved løste», «hele hallen mørk», «gruppevern tar feilen alene» og «Icn» er nøkkelord.
• Distraktorer som ofte lurer: «Normalt backup» er hovedfellen. «Ulovlig næring» og «kun RCD» avleder.
• Slik eliminerer du feil svar: Steg 1: Begge løste = cascade = dårlig. Steg 2: Strikk «normalt backup». Steg 3: Strikk ulovlig/kun RCD. Steg 4: Velg dårligere enn selektivt.

Teorikobling
Selektivitet — grunnprinsipp (vern-selektivitet/selektivitet-grunnlag)
THEORY_VERN_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-grunnlag/V21","sort_in_lesson":7,"question_id":"V21","micro_lesson":{"correct_answer":"Dårligere enn selektivt — ideelt skal gruppevern ta feilen alene; hoved skal tåle kortslutning (Icn)","why_correct":"Når både hovedvern og gruppevern løser ved kortslutning på én maskinkurs (cascade), er resultatet dårligere enn selektivt opplegg. Ideelt skal gruppevern ta lokal feil alene — hovedvern skal tåle kortslutning (Icn) uten å koble ut hele hallen. «Backup» er at hoved tåler feilen, ikke at alt mørklegges.","concept":"Cascade = begge nivåer utløser — dårlig brukeropplevelse og unødvendig utkobling. Selektivt = kun gruppevern. Strømselektivitet krever koordinering av In, Im og Ik. Selektivitet er ikke ulovlig i næring — tvert imot ofte krav. RCD er ett verktøy — MCB-selektivitet er like viktig. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Eier klager: «Hele hallen mørk ved én maskinfeil.» Montøren finner B100 hoved og B25 gruppe begge utløst. Faglig vurdering: dårlig selektivitet — prosjekt bør revideres med riktig Im-koordinering eller tidsforsinkelse. Ikke «normalt backup».","exam_trap":"«Normalt og ønskelig backup» er hovedfellen — kandidater tror dobbel utløsning er «sikrere». «Selektivitet ulovlig næring» og «kun RCD» er distraktorer.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Normalt og ønskelig backup","reason":"Cascade er ikke «normalt og ønskelig» — det er dårligere enn selektivt. Backup betyr hoved tåler feil, ikke at alt kobles ut."},{"option_text":"Selektivitet er ulovlig i næring","reason":"Selektivitet er ikke ulovlig i næring — hierarki gjelder bolig og næring. Cascade er uønsket, ikke påkrevd."},{"option_text":"Kun RCD kan gi selektivitet","reason":"RCD kan gi selektivitet, men MCB-hierarki har egne prinsipper — «kun RCD» ignorerer strømselektivitet mellom automater."}],"rule":"Cascade = dårlig. Lokal feil → kun gruppevern. Hoved tåler (Icn).","exam_strategy":{"look_for":"Næringsscenario: lokal feil, hele hall mørk, begge vern utløst. Kandidaten skal velge dårligere enn selektivt — gruppe skal ta feilen alene.","keywords":"«cascade», «gruppe + hoved løste», «hele hallen mørk», «gruppevern tar feilen alene» og «Icn» er nøkkelord.","traps":"«Normalt backup» er hovedfellen. «Ulovlig næring» og «kun RCD» avleder.","elimination":"Steg 1: Begge løste = cascade = dårlig. Steg 2: Strikk «normalt backup». Steg 3: Strikk ulovlig/kun RCD. Steg 4: Velg dårligere enn selektivt."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-grunnlag","lesson_title":"Selektivitet — grunnprinsipp","theory_ref":"THEORY_VERN_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-grunnlag/V21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-grunnlag/V21 (V21)';
  END IF;

  -- vern-selektivitet/selektivitet-rcd/V22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 30 mA gruppe-RCD løser; type S venter (tidsselektivitet)

Hvorfor riktig svar er riktig
Ved jordfeil 25 mA på bad under 30 mA gruppe-RCD skal 30 mA gruppe-RCD løse umiddelbart — 300 mA type S hoved-RCD venter pga. tidsselektivitet. Tester S-type/tidsselektivitet, ikke bare P1 «30 mA før 300 mA»-intro.

Hva konseptet betyr
S-type (selektiv/tidsforsinket) hoved-RCD har forsinket utløsning — underordnet 30 mA rekker å koble ut først. Ved lokal jordfeil under gruppe-RCD skal ikke hoved ta hele boligen umiddelbart. 300 mA terskel gjelder hoved — ikke at «ingen løser under 300 mA» ved lokal feil. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Jordfeil på våtrom — kun bad mister strøm, resten av boligen står. Montøren bekrefter S-type hoved ikke løste — tidsselektivitet fungerer. Feilsøker badkurs, ikke hele inntak. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

⚠️ Typisk eksamensfelle
«Type S løser umiddelbart — hele boligen mørk» snur S-type logikk. «Ingen løser — under 300 mA» forveksler hovedterskel med gruppe.

Hvorfor de andre svarene er feil
• Type S løser umiddelbart — hele boligen mørk — Type S løser ikke umiddelbart ved lokal jordfeil under gruppe-RCD — den venter (tidsselektivitet). Umiddelbar hovedutløsning = dårlig selektivitet.
• Ingen løser — under 300 mA — Jordfeil 25 mA utløser typisk 30 mA gruppe-RCD — «ingen løser» er feil. Hoved ser ikke nødvendigvis lokal feil først.
• Begge deaktiveres permanent — RCD deaktiveres ikke permanent ved én utløsning — de resettes. Permanent deaktivering er feil forståelse.

Huskeregel
S-type hoved venter. 30 mA gruppe tar lokal jordfeil først.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: RCD-hierarki: 300 mA S-type hoved + 30 mA gruppe, jordfeil på bad. Kandidaten skal velge gruppe løser, S-type venter.
• Ord som avslører riktig svar: «300 mA type S», «30 mA gruppe», «tidsselektivitet», «underordnet kobler ut først» er fasitmarkører.
• Distraktorer som ofte lurer: S-type umiddelbar hovedutløsning og «under 300 mA ingen» er hovedfeller.
• Slik eliminerer du feil svar: Steg 1: Lokal jordfeil under 30 mA RCD → gruppe løser. Steg 2: S-type venter. Steg 3: Strikk hoved umiddelbart og ingen løser. Steg 4: Velg D.

Teorikobling
Selektivitet mellom RCD-er (vern-selektivitet/selektivitet-rcd)
THEORY_VERN_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V22","sort_in_lesson":1,"question_id":"V22","micro_lesson":{"correct_answer":"30 mA gruppe-RCD løser; type S venter (tidsselektivitet)","why_correct":"Ved jordfeil 25 mA på bad under 30 mA gruppe-RCD skal 30 mA gruppe-RCD løse umiddelbart — 300 mA type S hoved-RCD venter pga. tidsselektivitet. Tester S-type/tidsselektivitet, ikke bare P1 «30 mA før 300 mA»-intro.","concept":"S-type (selektiv/tidsforsinket) hoved-RCD har forsinket utløsning — underordnet 30 mA rekker å koble ut først. Ved lokal jordfeil under gruppe-RCD skal ikke hoved ta hele boligen umiddelbart. 300 mA terskel gjelder hoved — ikke at «ingen løser under 300 mA» ved lokal feil. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Jordfeil på våtrom — kun bad mister strøm, resten av boligen står. Montøren bekrefter S-type hoved ikke løste — tidsselektivitet fungerer. Feilsøker badkurs, ikke hele inntak. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.","exam_trap":"«Type S løser umiddelbart — hele boligen mørk» snur S-type logikk. «Ingen løser — under 300 mA» forveksler hovedterskel med gruppe.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Type S løser umiddelbart — hele boligen mørk","reason":"Type S løser ikke umiddelbart ved lokal jordfeil under gruppe-RCD — den venter (tidsselektivitet). Umiddelbar hovedutløsning = dårlig selektivitet."},{"option_text":"Ingen løser — under 300 mA","reason":"Jordfeil 25 mA utløser typisk 30 mA gruppe-RCD — «ingen løser» er feil. Hoved ser ikke nødvendigvis lokal feil først."},{"option_text":"Begge deaktiveres permanent","reason":"RCD deaktiveres ikke permanent ved én utløsning — de resettes. Permanent deaktivering er feil forståelse."}],"rule":"S-type hoved venter. 30 mA gruppe tar lokal jordfeil først.","exam_strategy":{"look_for":"RCD-hierarki: 300 mA S-type hoved + 30 mA gruppe, jordfeil på bad. Kandidaten skal velge gruppe løser, S-type venter.","keywords":"«300 mA type S», «30 mA gruppe», «tidsselektivitet», «underordnet kobler ut først» er fasitmarkører.","traps":"S-type umiddelbar hovedutløsning og «under 300 mA ingen» er hovedfeller.","elimination":"Steg 1: Lokal jordfeil under 30 mA RCD → gruppe løser. Steg 2: S-type venter. Steg 3: Strikk hoved umiddelbart og ingen løser. Steg 4: Velg D."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-rcd","lesson_title":"Selektivitet mellom RCD-er","theory_ref":"THEORY_VERN_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-rcd/V22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-rcd/V22 (V22)';
  END IF;

  -- vern-selektivitet/selektivitet-rcd/V23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feil RCD-hierarki — lokal jordfeil tas av hoved-RCD i stedet for gruppe-RCD

Hvorfor riktig svar er riktig
Hele boligen mister strøm ved jordfeil på vaskemaskin fordi kun 300 mA hoved-RCD finnes — ingen 30 mA gruppe-RCD foran vaskemaskinkursen. Lokal jordfeil tas av hoved-RCD i stedet for gruppe — feil RCD-hierarki/plassering.

Hva konseptet betyr
«Alt mørkt ved jordfeil» = typisk feil plassering eller manglende gruppe-RCD. 300 mA er brannvern/selektivitet mot hoved — ikke erstatning for 30 mA personvern på utsatte kurser. Skiller seg fra jording-modulens PE/PEN — her er vernhierarki. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Vaskemaskin jordfeil — hele huset mørk. Montøren ser 300 mA hoved uten 30 mA foran maskin. Løsning: RCBO 30 mA eller gruppe-RCD 30 mA foran vaskemaskin — ikke «bytt vaskemaskin alene». Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

⚠️ Typisk eksamensfelle
«Vaskemaskin defekt — ingen vern hjelper» og «300 mA for følsomt» avleder fra hierarki. «PEN gjennom RCD» er jording-tema.

Hvorfor de andre svarene er feil
• Vaskemaskinen er defekt — ingen vern kan hjelpe — Defekt maskin kan være årsak til jordfeil — men riktig RCD-hierarki begrenser utkobling til kurs. Vern kan gi selektiv utkobling.
• 300 mA er for følsomt — 300 mA er mindre følsomt enn 30 mA — problemet er manglende gruppe-RCD, ikke at 300 mA er «for følsomt».
• Selektivitet krever at PEN går gjennom RCD — Selektivitet krever ikke PEN gjennom RCD — det er jording-modulens fokus. Her er feil RCD-nivå/plassering.

Huskeregel
Lokal jordfeil → lokal RCD. Kun 300 mA hoved = hele huset mørk.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: jordfeil på én kurs, hele bolig mørk, kun 300 mA hoved. Kandidaten skal velge feil RCD-hierarki.
• Ord som avslører riktig svar: «hele boligen», «300 mA hoved», «ingen 30 mA foran», «feil hierarki» og «lokal jordfeil» er nøkkelord.
• Distraktorer som ofte lurer: Defekt maskin og «for følsomt» avleder. PEN/RCD er feil modul.
• Slik eliminerer du feil svar: Steg 1: Én kurs feil + helt mørk = manglende gruppe-RCD. Steg 2: Strikk defekt alene og følsomhet. Steg 3: Velg feil hierarki.

Teorikobling
Selektivitet mellom RCD-er (vern-selektivitet/selektivitet-rcd)
THEORY_VERN_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V23","sort_in_lesson":2,"question_id":"V23","micro_lesson":{"correct_answer":"Feil RCD-hierarki — lokal jordfeil tas av hoved-RCD i stedet for gruppe-RCD","why_correct":"Hele boligen mister strøm ved jordfeil på vaskemaskin fordi kun 300 mA hoved-RCD finnes — ingen 30 mA gruppe-RCD foran vaskemaskinkursen. Lokal jordfeil tas av hoved-RCD i stedet for gruppe — feil RCD-hierarki/plassering.","concept":"«Alt mørkt ved jordfeil» = typisk feil plassering eller manglende gruppe-RCD. 300 mA er brannvern/selektivitet mot hoved — ikke erstatning for 30 mA personvern på utsatte kurser. Skiller seg fra jording-modulens PE/PEN — her er vernhierarki. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Vaskemaskin jordfeil — hele huset mørk. Montøren ser 300 mA hoved uten 30 mA foran maskin. Løsning: RCBO 30 mA eller gruppe-RCD 30 mA foran vaskemaskin — ikke «bytt vaskemaskin alene». Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.","exam_trap":"«Vaskemaskin defekt — ingen vern hjelper» og «300 mA for følsomt» avleder fra hierarki. «PEN gjennom RCD» er jording-tema.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Vaskemaskinen er defekt — ingen vern kan hjelpe","reason":"Defekt maskin kan være årsak til jordfeil — men riktig RCD-hierarki begrenser utkobling til kurs. Vern kan gi selektiv utkobling."},{"option_text":"300 mA er for følsomt","reason":"300 mA er mindre følsomt enn 30 mA — problemet er manglende gruppe-RCD, ikke at 300 mA er «for følsomt»."},{"option_text":"Selektivitet krever at PEN går gjennom RCD","reason":"Selektivitet krever ikke PEN gjennom RCD — det er jording-modulens fokus. Her er feil RCD-nivå/plassering."}],"rule":"Lokal jordfeil → lokal RCD. Kun 300 mA hoved = hele huset mørk.","exam_strategy":{"look_for":"Scenario: jordfeil på én kurs, hele bolig mørk, kun 300 mA hoved. Kandidaten skal velge feil RCD-hierarki.","keywords":"«hele boligen», «300 mA hoved», «ingen 30 mA foran», «feil hierarki» og «lokal jordfeil» er nøkkelord.","traps":"Defekt maskin og «for følsomt» avleder. PEN/RCD er feil modul.","elimination":"Steg 1: Én kurs feil + helt mørk = manglende gruppe-RCD. Steg 2: Strikk defekt alene og følsomhet. Steg 3: Velg feil hierarki."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-rcd","lesson_title":"Selektivitet mellom RCD-er","theory_ref":"THEORY_VERN_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-rcd/V23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-rcd/V23 (V23)';
  END IF;

  -- vern-selektivitet/selektivitet-rcd/V24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD

Hvorfor riktig svar er riktig
S-type / tidsforsinket hoved-RCD gir tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD. Det er planlagt grep i vernhierarki (NEK 400-5-53 kap. 536), ikke energisparing eller erstatning for 30 mA på alle kurser.

Hva konseptet betyr
300 mA S-type ved inntak + 30 mA på grupper er standard selektivt opplegg. S-type venter typisk 150–500 ms — gruppe 30 mA utløser raskere. Erstatter ikke 30 mA der personvern kreves — supplerer hierarkiet. PE er fortsatt obligatorisk. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

Praktisk eksempel fra elektrikerfaget
Montøren monterer 300 mA S-type hoved og 30 mA på våtrom/stikk etter NEK. Ved jordfeil på bad: 30 mA løser, S-type står. Han dokumenterer hierarki i enlinjeskjema. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

⚠️ Typisk eksamensfelle
«Redusere energiforbruk» og «erstatte 30 mA på alle kurser» forveksler formål. «Unngå PE» er livsfarlig distraktor.

Hvorfor de andre svarene er feil
• Redusere energiforbruk — S-type reduserer ikke energiforbruk — den gir tidsforsinkelse for selektivitet. Formål er vernkoordinering, ikke økonomi.
• Erstatte 30 mA på alle kurser — S-type erstatter ikke 30 mA på kurser der personvern kreves — den koordinerer med 30 mA grupper, erstatter dem ikke.
• Unngå behov for PE — PE er obligatorisk uavhengig av RCD-type — S-type «unngår behov for PE» er farlig feil.

Huskeregel
S-type = tidsselektivitet. 30 mA grupper + 300 mA S hoved. PE fortsatt påkrevd.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om hovedformål med S-type hoved-RCD. Kandidaten skal velge tidsselektivitet for underordnet 30 mA.
• Ord som avslører riktig svar: «tidsselektivitet», «underordnet 30 mA rekker først», «S-type», «vernhierarki» er fasitmarkører.
• Distraktorer som ofte lurer: Energi, erstatte 30 mA og unngå PE er distraktorer — strikk livsfarlige og irrelevante.
• Slik eliminerer du feil svar: Steg 1: S-type → tid. Steg 2: Strikk energi og erstatte 30 mA. Steg 3: Strikk unngå PE. Steg 4: Velg tidsselektivitet.

Teorikobling
Selektivitet mellom RCD-er (vern-selektivitet/selektivitet-rcd)
THEORY_VERN_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V24","sort_in_lesson":3,"question_id":"V24","micro_lesson":{"correct_answer":"Tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD","why_correct":"S-type / tidsforsinket hoved-RCD gir tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD. Det er planlagt grep i vernhierarki (NEK 400-5-53 kap. 536), ikke energisparing eller erstatning for 30 mA på alle kurser.","concept":"300 mA S-type ved inntak + 30 mA på grupper er standard selektivt opplegg. S-type venter typisk 150–500 ms — gruppe 30 mA utløser raskere. Erstatter ikke 30 mA der personvern kreves — supplerer hierarkiet. PE er fortsatt obligatorisk. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.","practical":"Montøren monterer 300 mA S-type hoved og 30 mA på våtrom/stikk etter NEK. Ved jordfeil på bad: 30 mA løser, S-type står. Han dokumenterer hierarki i enlinjeskjema. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.","exam_trap":"«Redusere energiforbruk» og «erstatte 30 mA på alle kurser» forveksler formål. «Unngå PE» er livsfarlig distraktor.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Redusere energiforbruk","reason":"S-type reduserer ikke energiforbruk — den gir tidsforsinkelse for selektivitet. Formål er vernkoordinering, ikke økonomi."},{"option_text":"Erstatte 30 mA på alle kurser","reason":"S-type erstatter ikke 30 mA på kurser der personvern kreves — den koordinerer med 30 mA grupper, erstatter dem ikke."},{"option_text":"Unngå behov for PE","reason":"PE er obligatorisk uavhengig av RCD-type — S-type «unngår behov for PE» er farlig feil."}],"rule":"S-type = tidsselektivitet. 30 mA grupper + 300 mA S hoved. PE fortsatt påkrevd.","exam_strategy":{"look_for":"Konseptspørsmål om hovedformål med S-type hoved-RCD. Kandidaten skal velge tidsselektivitet for underordnet 30 mA.","keywords":"«tidsselektivitet», «underordnet 30 mA rekker først», «S-type», «vernhierarki» er fasitmarkører.","traps":"Energi, erstatte 30 mA og unngå PE er distraktorer — strikk livsfarlige og irrelevante.","elimination":"Steg 1: S-type → tid. Steg 2: Strikk energi og erstatte 30 mA. Steg 3: Strikk unngå PE. Steg 4: Velg tidsselektivitet."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-rcd","lesson_title":"Selektivitet mellom RCD-er","theory_ref":"THEORY_VERN_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-rcd/V24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-rcd/V24 (V24)';
  END IF;

  -- vern-selektivitet/selektivitet-rcd/V25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 300 mA hoved-RCD — feilen er oppstrøms gruppe-RCD-ene

Hvorfor riktig svar er riktig
Isolasjonssvikt på inntaksleder mellom 300 mA hoved-RCD og 30 mA gruppe-RCD-er plasserer feilen oppstrøms gruppe-RCD-ene. Jordfeilstrøm ~150 mA utløser primært 300 mA hoved-RCD — gruppe-RCD nedstrøms ser ikke denne feilen.

Hva konseptet betyr
Feilplassering avgjør hvilket vern som løser. Oppstrøms feil → hoved-RCD. Nedstrøms feil → gruppe-RCD. 150 mA > 30 mA terskel, men bad-RCD ser ikke inntaksfeil. Feil oppstrøms underordnet RCD → hoved tar feilen.

Praktisk eksempel fra elektrikerfaget
Jordfeil på inntak mellom hoved og gruppe-RCD — hoved 300 mA løser, hele boligen mørk. Montøren feilsøker inntaksleder og klemmer, ikke bad-RCD som «nærmest feilen». Enlinjeskjema viser at feilen sitter før alle 30 mA grupper.

⚠️ Typisk eksamensfelle
«30 mA bad tar 150 mA» — feilplassering. «150 mA under 300 mA ingen» ignorerer oppstrøms feil synlig for hoved.

Hvorfor de andre svarene er feil
• 30 mA gruppe-RCD på bad — Kandidaten ser 150 mA > 30 mA og velger bad-RCD fordi «høyere strøm utløser lavere terskel». Montøren som bytter bad-RCD ved inntaksfeil finner feilen igjen — gruppe-RCD er nedstrøms feilpunktet og ser ikke lekkasje på inntaket mellom hoved og grupper.
• RCBO på stue alene — Kandidaten tror RCBO på stue «beskytter hele huset» fordi den har både MCB og RCD. RCBO dekker kun sin egen kurs — isolasjonssvikt på inntak oppstrøms alle grupper når kun 300 mA hoved, som ser feilen før noen RCBO.
• Ingen — 150 mA er under 300 mA terskel alltid — Kandidaten sammenligner 150 mA med 300 mA terskel og konkluderer «under terskel = ingen utløsning». 150 mA er under 300 mA, men feilen er synlig for hoved-RCD i kjeden — montøren som utelater hoved feilsøker i feil ende av installasjonen.

Huskeregel
Feil oppstrøms gruppe-RCD → hoved-RCD. Feilplassering avgjør vern.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: feil på inntak mellom 300 mA hoved og 30 mA grupper. Kandidaten skal velge 300 mA hoved — feil oppstrøms grupper.
• Ord som avslører riktig svar: «oppstrøms gruppe-RCD», «inntaksleder», «300 mA hoved», «feilplassering» er nøkkelord.
• Distraktorer som ofte lurer: Gruppe-RCD på bad og «under 300 mA ingen» er hovedfeller.
• Slik eliminerer du feil svar: Steg 1: Tegn hierarki — feil mellom hoved og grupper. Steg 2: Oppstrøms feil → hoved. Steg 3: Strikk bad-RCD. Steg 4: Velg 300 mA hoved.

Teorikobling
Selektivitet mellom RCD-er (vern-selektivitet/selektivitet-rcd)
THEORY_VERN_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V25","sort_in_lesson":4,"question_id":"V25","micro_lesson":{"correct_answer":"300 mA hoved-RCD — feilen er oppstrøms gruppe-RCD-ene","why_correct":"Isolasjonssvikt på inntaksleder mellom 300 mA hoved-RCD og 30 mA gruppe-RCD-er plasserer feilen oppstrøms gruppe-RCD-ene. Jordfeilstrøm ~150 mA utløser primært 300 mA hoved-RCD — gruppe-RCD nedstrøms ser ikke denne feilen.","concept":"Feilplassering avgjør hvilket vern som løser. Oppstrøms feil → hoved-RCD. Nedstrøms feil → gruppe-RCD. 150 mA > 30 mA terskel, men bad-RCD ser ikke inntaksfeil. Feil oppstrøms underordnet RCD → hoved tar feilen.","practical":"Jordfeil på inntak mellom hoved og gruppe-RCD — hoved 300 mA løser, hele boligen mørk. Montøren feilsøker inntaksleder og klemmer, ikke bad-RCD som «nærmest feilen». Enlinjeskjema viser at feilen sitter før alle 30 mA grupper.","exam_trap":"«30 mA bad tar 150 mA» — feilplassering. «150 mA under 300 mA ingen» ignorerer oppstrøms feil synlig for hoved.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"30 mA gruppe-RCD på bad","reason":"Kandidaten ser 150 mA > 30 mA og velger bad-RCD fordi «høyere strøm utløser lavere terskel». Montøren som bytter bad-RCD ved inntaksfeil finner feilen igjen — gruppe-RCD er nedstrøms feilpunktet og ser ikke lekkasje på inntaket mellom hoved og grupper."},{"option_text":"RCBO på stue alene","reason":"Kandidaten tror RCBO på stue «beskytter hele huset» fordi den har både MCB og RCD. RCBO dekker kun sin egen kurs — isolasjonssvikt på inntak oppstrøms alle grupper når kun 300 mA hoved, som ser feilen før noen RCBO."},{"option_text":"Ingen — 150 mA er under 300 mA terskel alltid","reason":"Kandidaten sammenligner 150 mA med 300 mA terskel og konkluderer «under terskel = ingen utløsning». 150 mA er under 300 mA, men feilen er synlig for hoved-RCD i kjeden — montøren som utelater hoved feilsøker i feil ende av installasjonen."}],"rule":"Feil oppstrøms gruppe-RCD → hoved-RCD. Feilplassering avgjør vern.","exam_strategy":{"look_for":"Scenario: feil på inntak mellom 300 mA hoved og 30 mA grupper. Kandidaten skal velge 300 mA hoved — feil oppstrøms grupper.","keywords":"«oppstrøms gruppe-RCD», «inntaksleder», «300 mA hoved», «feilplassering» er nøkkelord.","traps":"Gruppe-RCD på bad og «under 300 mA ingen» er hovedfeller.","elimination":"Steg 1: Tegn hierarki — feil mellom hoved og grupper. Steg 2: Oppstrøms feil → hoved. Steg 3: Strikk bad-RCD. Steg 4: Velg 300 mA hoved."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-rcd","lesson_title":"Selektivitet mellom RCD-er","theory_ref":"THEORY_VERN_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-rcd/V25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-rcd/V25 (V25)';
  END IF;

  -- vern-selektivitet/selektivitet-rcd/V26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Personbeskyttelse mangler — 300 mA erstatter ikke 30 mA der det kreves

Hvorfor riktig svar er riktig
300 mA RCD som eneste jordfeilvern på utendørs stikk der NEK krever 30 mA personvern gir manglende personbeskyttelse. 300 mA erstatter ikke 30 mA der det kreves — uavhengig av «robusthet» eller intakt PE.

Hva konseptet betyr
IΔn-nivå: 30 mA = personvern (utsatte kurser, utendørs stikk etter NEK). 300 mA = brannvern/selektivitet mot hoved — grovere terskel. PE intakt erstatter ikke 30 mA der RCD kreves.

Praktisk eksempel fra elektrikerfaget
Montøren monterer utendørs stikk med kun 300 mA hoved — inspektør avviser ved sluttkontroll. Riktig: RCBO 30 mA B16 eller 30 mA gruppe-RCD foran utendørs kurs. PE alene gir ikke rask nok utkobling ved berøringsspenning på vått utendørs område.

⚠️ Typisk eksamensfelle
«300 mA mer robust» og «PE intakt = RCD valgfritt» er hovedfeller. «Selektivt nok alene» ignorerer personvernskrav.

Hvorfor de andre svarene er feil
• OK — 300 mA er mer robust — Kandidaten tror høyere mA-tall betyr «sterkere beskyttelse». 300 mA er grovere terskel — den utløser senere og ved høyere lekkasjestrøm. Montøren som velger 300 mA alene på utendørs stikk oppfyller ikke personvernskrav selv om vernet «tåler mer strøm».
• OK hvis PE er intakt — RCD er valgfritt — Kandidaten mener TN-system med intakt PE gjør RCD overflødig. PE og RCD supplerer hverandre — RCD gir rask utkobling ved farlig berøringsspenning som PE alene ikke forhindrer raskt nok. Inspektør avviser utendørs stikk uten 30 mA der NEK krever det.
• Selektivt nok med 300 mA alene — Kandidaten tror 300 mA alene er «selektivt nok» og dekker alt. Selektivitet handler om hvilket vern som løser — ikke om å erstatte 30 mA personvern. Utendørs stikk krever 30 mA uavhengig av at 300 mA hoved finnes oppstrøms.

Huskeregel
Utendørs stikk: 30 mA personvern. 300 mA erstatter ikke 30 mA der krav.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: kun 300 mA på utendørs stikk med NEK-krav 30 mA. Kandidaten skal velge manglende personbeskyttelse.
• Ord som avslører riktig svar: «utendørs stikk», «NEK krever 30 mA», «300 mA erstatter ikke», «personbeskyttelse mangler» er fasitmarkører.
• Distraktorer som ofte lurer: Robusthet, PE intakt og selektiv alene er distraktorer.
• Slik eliminerer du feil svar: Steg 1: NEK krever 30 mA utendørs. Steg 2: Kun 300 mA = feil. Steg 3: Strikk robust/PE-valgfritt. Steg 4: Velg personvern mangler.

Teorikobling
Selektivitet mellom RCD-er (vern-selektivitet/selektivitet-rcd)
THEORY_VERN_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V26","sort_in_lesson":5,"question_id":"V26","micro_lesson":{"correct_answer":"Personbeskyttelse mangler — 300 mA erstatter ikke 30 mA der det kreves","why_correct":"300 mA RCD som eneste jordfeilvern på utendørs stikk der NEK krever 30 mA personvern gir manglende personbeskyttelse. 300 mA erstatter ikke 30 mA der det kreves — uavhengig av «robusthet» eller intakt PE.","concept":"IΔn-nivå: 30 mA = personvern (utsatte kurser, utendørs stikk etter NEK). 300 mA = brannvern/selektivitet mot hoved — grovere terskel. PE intakt erstatter ikke 30 mA der RCD kreves.","practical":"Montøren monterer utendørs stikk med kun 300 mA hoved — inspektør avviser ved sluttkontroll. Riktig: RCBO 30 mA B16 eller 30 mA gruppe-RCD foran utendørs kurs. PE alene gir ikke rask nok utkobling ved berøringsspenning på vått utendørs område.","exam_trap":"«300 mA mer robust» og «PE intakt = RCD valgfritt» er hovedfeller. «Selektivt nok alene» ignorerer personvernskrav.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"OK — 300 mA er mer robust","reason":"Kandidaten tror høyere mA-tall betyr «sterkere beskyttelse». 300 mA er grovere terskel — den utløser senere og ved høyere lekkasjestrøm. Montøren som velger 300 mA alene på utendørs stikk oppfyller ikke personvernskrav selv om vernet «tåler mer strøm»."},{"option_text":"OK hvis PE er intakt — RCD er valgfritt","reason":"Kandidaten mener TN-system med intakt PE gjør RCD overflødig. PE og RCD supplerer hverandre — RCD gir rask utkobling ved farlig berøringsspenning som PE alene ikke forhindrer raskt nok. Inspektør avviser utendørs stikk uten 30 mA der NEK krever det."},{"option_text":"Selektivt nok med 300 mA alene","reason":"Kandidaten tror 300 mA alene er «selektivt nok» og dekker alt. Selektivitet handler om hvilket vern som løser — ikke om å erstatte 30 mA personvern. Utendørs stikk krever 30 mA uavhengig av at 300 mA hoved finnes oppstrøms."}],"rule":"Utendørs stikk: 30 mA personvern. 300 mA erstatter ikke 30 mA der krav.","exam_strategy":{"look_for":"Scenario: kun 300 mA på utendørs stikk med NEK-krav 30 mA. Kandidaten skal velge manglende personbeskyttelse.","keywords":"«utendørs stikk», «NEK krever 30 mA», «300 mA erstatter ikke», «personbeskyttelse mangler» er fasitmarkører.","traps":"Robusthet, PE intakt og selektiv alene er distraktorer.","elimination":"Steg 1: NEK krever 30 mA utendørs. Steg 2: Kun 300 mA = feil. Steg 3: Strikk robust/PE-valgfritt. Steg 4: Velg personvern mangler."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-rcd","lesson_title":"Selektivitet mellom RCD-er","theory_ref":"THEORY_VERN_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-rcd/V26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-rcd/V26 (V26)';
  END IF;

  -- vern-selektivitet/selektivitet-rcd/V27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Brudd på personbeskyttelse — 300 mA er ikke primær personvern på utsatte kurser

Hvorfor riktig svar er riktig
Kun 300 mA hoved-RCD på badekurs uten 30 mA der FEL/NEK krever personvern er brudd på personbeskyttelse. 300 mA er ikke primær personvern på utsatte kurser som våtrom — uavhengig av PE.

Hva konseptet betyr
Lovkrav 30 mA våtrom vs selektivitetsplanlegging 300 mA S hoved. V26 (utendørs) og V27 (våtrom) tester IΔn-nivå og krav — ikke jording-modulens PE-fokus.

Praktisk eksempel fra elektrikerfaget
Montøren monterer badekurs bak 300 mA hoved uten 30 mA — avvik ved sluttkontroll. Riktig: 30 mA RCBO eller gruppe-RCD foran bad, 300 mA S-type hoved for selektivitet. Faglig leder stopper montøren som sier «300 mA dekker badet fordi det er hoved-RCD».

⚠️ Typisk eksamensfelle
Identiske distraktorer som V26 — «300 mA robust», «PE intakt valgfritt», «selektivt nok alene».

Hvorfor de andre svarene er feil
• OK — 300 mA er mer robust — Kandidaten velger «300 mA er mer robust» og tror hoved-RCD automatisk dekker våtrom. 300 mA er for grov terskel for personvern i dusj/bad — montøren som utelater 30 mA på badekurs bryter personvernskrav uansett hoved-RCD.
• OK hvis PE er intakt — RCD er valgfritt — Kandidaten mener PE i våtrom gjør 30 mA RCD unødvendig. PE og 30 mA har ulike funksjoner — RCD oppdager farlig lekkasjestrøm raskt. Sluttkontroll avviser badekurs uten 30 mA selv med perfekt jordingsanlegg.
• Selektivt nok med 300 mA alene — Kandidaten tror 300 mA hoved alene gir «selektivt nok» opplegg på bad. Selektiv plan bruker 30 mA + 300 mA S sammen — ikke 300 mA alene på kurser der 30 mA personvern er påkrevd.

Huskeregel
Våtrom = 30 mA personvern. 300 mA hoved ≠ erstatning for 30 mA på bad.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: badekurs kun bak 300 mA hoved. Kandidaten skal velge brudd på personbeskyttelse.
• Ord som avslører riktig svar: «badekurs», «FEL/NEK 30 mA», «300 mA ikke personvern», «våtrom» er fasitmarkører.
• Distraktorer som ofte lurer: Samme distraktorer som V26 — les kravkontekst (våtrom vs utendørs).
• Slik eliminerer du feil svar: Steg 1: Våtrom krever 30 mA. Steg 2: Kun 300 mA = brudd. Steg 3: Strikk robust/PE/selektiv alene. Steg 4: Velg personbeskyttelse brudd.

Teorikobling
Selektivitet mellom RCD-er (vern-selektivitet/selektivitet-rcd)
THEORY_VERN_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V27","sort_in_lesson":6,"question_id":"V27","micro_lesson":{"correct_answer":"Brudd på personbeskyttelse — 300 mA er ikke primær personvern på utsatte kurser","why_correct":"Kun 300 mA hoved-RCD på badekurs uten 30 mA der FEL/NEK krever personvern er brudd på personbeskyttelse. 300 mA er ikke primær personvern på utsatte kurser som våtrom — uavhengig av PE.","concept":"Lovkrav 30 mA våtrom vs selektivitetsplanlegging 300 mA S hoved. V26 (utendørs) og V27 (våtrom) tester IΔn-nivå og krav — ikke jording-modulens PE-fokus.","practical":"Montøren monterer badekurs bak 300 mA hoved uten 30 mA — avvik ved sluttkontroll. Riktig: 30 mA RCBO eller gruppe-RCD foran bad, 300 mA S-type hoved for selektivitet. Faglig leder stopper montøren som sier «300 mA dekker badet fordi det er hoved-RCD».","exam_trap":"Identiske distraktorer som V26 — «300 mA robust», «PE intakt valgfritt», «selektivt nok alene».","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"OK — 300 mA er mer robust","reason":"Kandidaten velger «300 mA er mer robust» og tror hoved-RCD automatisk dekker våtrom. 300 mA er for grov terskel for personvern i dusj/bad — montøren som utelater 30 mA på badekurs bryter personvernskrav uansett hoved-RCD."},{"option_text":"OK hvis PE er intakt — RCD er valgfritt","reason":"Kandidaten mener PE i våtrom gjør 30 mA RCD unødvendig. PE og 30 mA har ulike funksjoner — RCD oppdager farlig lekkasjestrøm raskt. Sluttkontroll avviser badekurs uten 30 mA selv med perfekt jordingsanlegg."},{"option_text":"Selektivt nok med 300 mA alene","reason":"Kandidaten tror 300 mA hoved alene gir «selektivt nok» opplegg på bad. Selektiv plan bruker 30 mA + 300 mA S sammen — ikke 300 mA alene på kurser der 30 mA personvern er påkrevd."}],"rule":"Våtrom = 30 mA personvern. 300 mA hoved ≠ erstatning for 30 mA på bad.","exam_strategy":{"look_for":"Scenario: badekurs kun bak 300 mA hoved. Kandidaten skal velge brudd på personbeskyttelse.","keywords":"«badekurs», «FEL/NEK 30 mA», «300 mA ikke personvern», «våtrom» er fasitmarkører.","traps":"Samme distraktorer som V26 — les kravkontekst (våtrom vs utendørs).","elimination":"Steg 1: Våtrom krever 30 mA. Steg 2: Kun 300 mA = brudd. Steg 3: Strikk robust/PE/selektiv alene. Steg 4: Velg personbeskyttelse brudd."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-rcd","lesson_title":"Selektivitet mellom RCD-er","theory_ref":"THEORY_VERN_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-rcd/V27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-rcd/V27 (V27)';
  END IF;

  -- vern-selektivitet/selektivitet-rcd/V28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: RCBO på kurs + hoved krever fortsatt plan — selektivitet gjelder hele kjeden

Hvorfor riktig svar er riktig
RCBO 30 mA B16 på hver stikkontaktkurs eliminerer ikke behov for selektivitetsplan mot 300 mA hoved-RCD. RCBO = kombi MCB+RCD på kurs — hierarki mot hoved må fortsatt vurderes. «RCBO = ferdig plan» er eksamensfelle.

Hva konseptet betyr
RCBO forenkler kursnivå — men hoved-RCD og selektivitet (S-type, tidsforsinkelse) gjelder hele kjeden. RCBO erstatter ikke MCB alene — det kombinerer dem.

Praktisk eksempel fra elektrikerfaget
Montøren setter RCBO 30 mA på alle stikk og hopper over 300 mA S hoved — ved jordfeil kan feil konfigurasjon gi uønsket utkobling av hele boligen. Riktig: RCBO per kurs + 300 mA S hoved med dokumentert selektivitetsplan i enlinjeskjema.

⚠️ Typisk eksamensfelle
«RCBO eliminerer all RCD-koordinering» og «hoved-RCD alltid fjernes» er hovedfeller.

Hvorfor de andre svarene er feil
• RCBO eliminerer behov for all RCD-koordinering — Kandidaten tror RCBO «løser alt» fordi den kombinerer MCB og RCD på kurs. RCBO dekker kun sin kurs — hierarki mot 300 mA hoved gjelder fortsatt for brannvern og koordinering. Montøren som fjerner hoved-RCD uten vurdering kan bryte NEK-krav til brannbeskyttelse.
• Hoved-RCD skal alltid fjernes når RCBO brukes — Kandidaten mener RCBO gjør hoved-RCD overflødig i alle prosjekter. Noen prosjekter kan forenkle, men generelt kreves vurdering av brannvern og selektivitet — faglig leder avviser «alltid fjern hoved» som standard.
• RCBO erstatter behov for MCB — Kandidaten forveksler RCBO med ren MCB og tror RCBO ikke har overstrømsvern. RCBO integrerer MCB-funksjon — den erstatter ikke behovet for vern, den kombinerer MCB og RCD i én enhet per kurs.

Huskeregel
RCBO på kurs + plan mot hoved-RCD. RCBO ≠ ferdig selektivitetsplan.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: RCBO på alle kurser, montør mener 300 mA hoved unødvendig. Kandidaten skal avvise — selektivitet gjelder hele kjeden.
• Ord som avslører riktig svar: «RCBO + hoved krever plan», «selektivitet hele kjeden», «RCBO ≠ ferdig plan» er fasitmarkører.
• Distraktorer som ofte lurer: RCBO eliminerer koordinering og fjern hoved er hovedfeller.
• Slik eliminerer du feil svar: Steg 1: RCBO = kursnivå. Steg 2: Hoved-hierarki gjelder fortsatt. Steg 3: Strikk eliminerer koordinering. Steg 4: Velg plan fortsatt nødvendig.

Teorikobling
Selektivitet mellom RCD-er (vern-selektivitet/selektivitet-rcd)
THEORY_VERN_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/selektivitet-rcd/V28","sort_in_lesson":7,"question_id":"V28","micro_lesson":{"correct_answer":"RCBO på kurs + hoved krever fortsatt plan — selektivitet gjelder hele kjeden","why_correct":"RCBO 30 mA B16 på hver stikkontaktkurs eliminerer ikke behov for selektivitetsplan mot 300 mA hoved-RCD. RCBO = kombi MCB+RCD på kurs — hierarki mot hoved må fortsatt vurderes. «RCBO = ferdig plan» er eksamensfelle.","concept":"RCBO forenkler kursnivå — men hoved-RCD og selektivitet (S-type, tidsforsinkelse) gjelder hele kjeden. RCBO erstatter ikke MCB alene — det kombinerer dem.","practical":"Montøren setter RCBO 30 mA på alle stikk og hopper over 300 mA S hoved — ved jordfeil kan feil konfigurasjon gi uønsket utkobling av hele boligen. Riktig: RCBO per kurs + 300 mA S hoved med dokumentert selektivitetsplan i enlinjeskjema.","exam_trap":"«RCBO eliminerer all RCD-koordinering» og «hoved-RCD alltid fjernes» er hovedfeller.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"RCBO eliminerer behov for all RCD-koordinering","reason":"Kandidaten tror RCBO «løser alt» fordi den kombinerer MCB og RCD på kurs. RCBO dekker kun sin kurs — hierarki mot 300 mA hoved gjelder fortsatt for brannvern og koordinering. Montøren som fjerner hoved-RCD uten vurdering kan bryte NEK-krav til brannbeskyttelse."},{"option_text":"Hoved-RCD skal alltid fjernes når RCBO brukes","reason":"Kandidaten mener RCBO gjør hoved-RCD overflødig i alle prosjekter. Noen prosjekter kan forenkle, men generelt kreves vurdering av brannvern og selektivitet — faglig leder avviser «alltid fjern hoved» som standard."},{"option_text":"RCBO erstatter behov for MCB","reason":"Kandidaten forveksler RCBO med ren MCB og tror RCBO ikke har overstrømsvern. RCBO integrerer MCB-funksjon — den erstatter ikke behovet for vern, den kombinerer MCB og RCD i én enhet per kurs."}],"rule":"RCBO på kurs + plan mot hoved-RCD. RCBO ≠ ferdig selektivitetsplan.","exam_strategy":{"look_for":"Scenario: RCBO på alle kurser, montør mener 300 mA hoved unødvendig. Kandidaten skal avvise — selektivitet gjelder hele kjeden.","keywords":"«RCBO + hoved krever plan», «selektivitet hele kjeden», «RCBO ≠ ferdig plan» er fasitmarkører.","traps":"RCBO eliminerer koordinering og fjern hoved er hovedfeller.","elimination":"Steg 1: RCBO = kursnivå. Steg 2: Hoved-hierarki gjelder fortsatt. Steg 3: Strikk eliminerer koordinering. Steg 4: Velg plan fortsatt nødvendig."},"theory":{"lesson_slug":"vern-selektivitet/selektivitet-rcd","lesson_title":"Selektivitet mellom RCD-er","theory_ref":"THEORY_VERN_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/selektivitet-rcd/V28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/selektivitet-rcd/V28 (V28)';
  END IF;

  -- vern-selektivitet/hoved-gruppe/V29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: B16 gruppevern — feil er etter gruppevern på den kursen

Hvorfor riktig svar er riktig
Kortslutning mellom fase og nøytral i tavle rett etter B16 (på kurs-side av gruppevernet) skal tas av B16 gruppevern — feilen er etter gruppevern på den kursen. Hovedvern B63 beskytter hovedside/busser foran gruppevern.

Hva konseptet betyr
Feilplassering avgjør vern — L5-kjerne. «I tavle» er ikke automatisk hovedvern — se om feilen er før eller etter gruppevern på enlinjeskjema.

Praktisk eksempel fra elektrikerfaget
Montøren tegner enlinjeskjema: B63 → B16 → kabel → stikk. Kortslutning rett etter B16 = gruppevernets side. B16 løser — B63 står ved selektivitet. Kollegaen som bytter B63 «fordi feilen er i tavle» tar feil nivå.

⚠️ Typisk eksamensfelle
«Feil i tavle = hovedvern» uten presis plassering. «300 mA RCD alltid» forveksler verntyper.

Hvorfor de andre svarene er feil
• Hovedvern B63 — feil er i tavle — Kandidaten ser «i tavle» og velger automatisk hovedvern B63. Feilen er rett etter B16 på kurs-side — det er fortsatt den kursens gruppevern som skal løse. Montøren som feilsøker hoved ved klemmebrudd etter B16 mister tid og kan skade selektivitet.
• 300 mA RCD alltid — Kandidaten tror RCD alltid skal løse ved feil i tavle. RCD utløser ved jordfeil/differanse — L-N kortslutning tas av MCB (B16). Montøren som venter på RCD-utløsning ved kortslutning finner aldri riktig vern.
• Hovedbryter uten vernfunksjon — Kandidaten velger hovedbryter fordi den «styrer hele tavlen». Hovedbryter isolerer — den har ikke overstrømsvernfunksjon og utløser ikke ved kortslutning. Det er B16 som er vernet på kursen.

Huskeregel
Etter gruppevern på kurs → gruppevern løser. Før gruppevern → hoved.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Enlinjeskjema: kortslutning rett etter B16. Kandidaten skal velge B16 gruppevern — feil etter gruppe på kurs.
• Ord som avslører riktig svar: «rett etter B16», «kurs-side», «gruppevern», «feilplassering» er nøkkelord.
• Distraktorer som ofte lurer: «I tavle = hoved» og RCD for kortslutning er hovedfeller.
• Slik eliminerer du feil svar: Steg 1: Tegn posisjon — etter B16 = kurs. Steg 2: Strikk hoved og RCD. Steg 3: Velg B16.

Teorikobling
Hovedvern vs. gruppevern (vern-selektivitet/hoved-gruppe)
THEORY_VERN_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V29","sort_in_lesson":1,"question_id":"V29","micro_lesson":{"correct_answer":"B16 gruppevern — feil er etter gruppevern på den kursen","why_correct":"Kortslutning mellom fase og nøytral i tavle rett etter B16 (på kurs-side av gruppevernet) skal tas av B16 gruppevern — feilen er etter gruppevern på den kursen. Hovedvern B63 beskytter hovedside/busser foran gruppevern.","concept":"Feilplassering avgjør vern — L5-kjerne. «I tavle» er ikke automatisk hovedvern — se om feilen er før eller etter gruppevern på enlinjeskjema.","practical":"Montøren tegner enlinjeskjema: B63 → B16 → kabel → stikk. Kortslutning rett etter B16 = gruppevernets side. B16 løser — B63 står ved selektivitet. Kollegaen som bytter B63 «fordi feilen er i tavle» tar feil nivå.","exam_trap":"«Feil i tavle = hovedvern» uten presis plassering. «300 mA RCD alltid» forveksler verntyper.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Hovedvern B63 — feil er i tavle","reason":"Kandidaten ser «i tavle» og velger automatisk hovedvern B63. Feilen er rett etter B16 på kurs-side — det er fortsatt den kursens gruppevern som skal løse. Montøren som feilsøker hoved ved klemmebrudd etter B16 mister tid og kan skade selektivitet."},{"option_text":"300 mA RCD alltid","reason":"Kandidaten tror RCD alltid skal løse ved feil i tavle. RCD utløser ved jordfeil/differanse — L-N kortslutning tas av MCB (B16). Montøren som venter på RCD-utløsning ved kortslutning finner aldri riktig vern."},{"option_text":"Hovedbryter uten vernfunksjon","reason":"Kandidaten velger hovedbryter fordi den «styrer hele tavlen». Hovedbryter isolerer — den har ikke overstrømsvernfunksjon og utløser ikke ved kortslutning. Det er B16 som er vernet på kursen."}],"rule":"Etter gruppevern på kurs → gruppevern løser. Før gruppevern → hoved.","exam_strategy":{"look_for":"Enlinjeskjema: kortslutning rett etter B16. Kandidaten skal velge B16 gruppevern — feil etter gruppe på kurs.","keywords":"«rett etter B16», «kurs-side», «gruppevern», «feilplassering» er nøkkelord.","traps":"«I tavle = hoved» og RCD for kortslutning er hovedfeller.","elimination":"Steg 1: Tegn posisjon — etter B16 = kurs. Steg 2: Strikk hoved og RCD. Steg 3: Velg B16."},"theory":{"lesson_slug":"vern-selektivitet/hoved-gruppe","lesson_title":"Hovedvern vs. gruppevern","theory_ref":"THEORY_VERN_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/hoved-gruppe/V29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/hoved-gruppe/V29 (V29)';
  END IF;

  -- vern-selektivitet/hoved-gruppe/V30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: B20 kjøkken-gruppevern

Hvorfor riktig svar er riktig
Kortslutning i stikkontakt på kjøkken (nedstrøms kabel i vegg) skal ved ideal selektivitet løses av B20 kjøkken-gruppevern — feil på kurs, ikke i tavle foran gruppe. B63 hoved skal stå.

Hva konseptet betyr
Feil på kurs → gruppevern. L5 tester feilplassering, ikke P1-definisjon av hovedvern alene. «Kortslutning» endrer ikke hvilket nivå i hierarkiet som skal løse — feilplassering i forhold til gruppevern avgjør.

Praktisk eksempel fra elektrikerfaget
Kjøkkenstikk kortslutning — kun kjøkken mørk, resten av boligen har strøm. Montøren bekrefter B20 løste og B63 stod. Han feilsøker stikk og kabel i vegg — ikke bytter B63 «fordi kortslutning er alvorlig». Eier merker at komfyr og stue fortsatt har strøm — det bekrefter selektiv utkobling.

⚠️ Typisk eksamensfelle
«B63 hoved alltid ved kortslutning» uten feilplassering.

Hvorfor de andre svarene er feil
• B63 hovedvern — Kandidaten tror «kortslutning er alvorlig, derfor hovedvern». Alvorlighet endrer ikke feilplassering — feil i stikk nedstrøms B20 skal tas av B20 ved selektivitet. Montøren som bytter B63 gir unødvendig total utkobling ved hver stikkfeil.
• Hovedbryter isolasjon — Kandidaten velger hovedbryter fordi den «kobler ut alt». Hovedbryter er manuell isolering — den utløser ikke automatisk ved kortslutning. Det er B20 som er overstrømsvernet på kjøkkenkursen.
• Måleren i inntak — Kandidaten tror måleren «ser» feilen og kobler ut. Måleren har ingen vernfunksjon — den registrerer forbruk. Feilsøking starter ved B20 som vern for kjøkkenkursen.

Huskeregel
Feil i stikk på kurs → gruppevern (B20). Hoved står ved selektivitet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: kortslutning i kjøkkenstikk, B63 hoved + B20 kjøkken. Kandidaten skal velge B20.
• Ord som avslører riktig svar: «stikkontakt kjøkken», «nedstrøms kabel», «B20 gruppevern», «selektivitet» er fasitmarkører.
• Distraktorer som ofte lurer: Hoved alltid og hovedbryter/måler er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Feil på kurs utenfor tavle → gruppe. Steg 2: Strikk B63 og hovedbryter. Steg 3: Velg B20.

Teorikobling
Hovedvern vs. gruppevern (vern-selektivitet/hoved-gruppe)
THEORY_VERN_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V30","sort_in_lesson":2,"question_id":"V30","micro_lesson":{"correct_answer":"B20 kjøkken-gruppevern","why_correct":"Kortslutning i stikkontakt på kjøkken (nedstrøms kabel i vegg) skal ved ideal selektivitet løses av B20 kjøkken-gruppevern — feil på kurs, ikke i tavle foran gruppe. B63 hoved skal stå.","concept":"Feil på kurs → gruppevern. L5 tester feilplassering, ikke P1-definisjon av hovedvern alene. «Kortslutning» endrer ikke hvilket nivå i hierarkiet som skal løse — feilplassering i forhold til gruppevern avgjør.","practical":"Kjøkkenstikk kortslutning — kun kjøkken mørk, resten av boligen har strøm. Montøren bekrefter B20 løste og B63 stod. Han feilsøker stikk og kabel i vegg — ikke bytter B63 «fordi kortslutning er alvorlig». Eier merker at komfyr og stue fortsatt har strøm — det bekrefter selektiv utkobling.","exam_trap":"«B63 hoved alltid ved kortslutning» uten feilplassering.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B63 hovedvern","reason":"Kandidaten tror «kortslutning er alvorlig, derfor hovedvern». Alvorlighet endrer ikke feilplassering — feil i stikk nedstrøms B20 skal tas av B20 ved selektivitet. Montøren som bytter B63 gir unødvendig total utkobling ved hver stikkfeil."},{"option_text":"Hovedbryter isolasjon","reason":"Kandidaten velger hovedbryter fordi den «kobler ut alt». Hovedbryter er manuell isolering — den utløser ikke automatisk ved kortslutning. Det er B20 som er overstrømsvernet på kjøkkenkursen."},{"option_text":"Måleren i inntak","reason":"Kandidaten tror måleren «ser» feilen og kobler ut. Måleren har ingen vernfunksjon — den registrerer forbruk. Feilsøking starter ved B20 som vern for kjøkkenkursen."}],"rule":"Feil i stikk på kurs → gruppevern (B20). Hoved står ved selektivitet.","exam_strategy":{"look_for":"Scenario: kortslutning i kjøkkenstikk, B63 hoved + B20 kjøkken. Kandidaten skal velge B20.","keywords":"«stikkontakt kjøkken», «nedstrøms kabel», «B20 gruppevern», «selektivitet» er fasitmarkører.","traps":"Hoved alltid og hovedbryter/måler er distraktorer.","elimination":"Steg 1: Feil på kurs utenfor tavle → gruppe. Steg 2: Strikk B63 og hovedbryter. Steg 3: Velg B20."},"theory":{"lesson_slug":"vern-selektivitet/hoved-gruppe","lesson_title":"Hovedvern vs. gruppevern","theory_ref":"THEORY_VERN_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/hoved-gruppe/V30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/hoved-gruppe/V30 (V30)';
  END IF;

  -- vern-selektivitet/hoved-gruppe/V31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Hovedvern B63 — feilen er foran gruppevernet

Hvorfor riktig svar er riktig
Kortslutning L-N på samleskinne etter hovedvern B63, men før B20 kjøkken-gruppevern, skal primært løses av hovedvern B63 — feilen er foran gruppevernet på hovedside, ikke på kjøkkenkurs.

Hva konseptet betyr
L5 enlinjeskjema: hovedside (busser, samleskinne) vs kurs (nedstrøms gruppevern). «Nærmest uttak» er feil logikk — feilplassering i forhold til gruppevern avgjør. Samleskinne er hovedside selv om kjøkkenkurs er «nær» i plan.

Praktisk eksempel fra elektrikerfaget
Montøren feilsøker kortslutning på samleskinne — B63 løste, B20 stod. Hele tavle/kurser mister strøm via hoved — riktig for bussfeil. Kollegaen som vil bytte B20 «fordi kjøkken er nærmest» tar feil nivå og finner feilen igjen etter bytte.

⚠️ Typisk eksamensfelle
«B20 nærmest uttak» og «lavest In» er hovedfeller. RCD for L-N er feil verntype.

Hvorfor de andre svarene er feil
• B20 kjøkken — nærmest uttak — Kandidaten velger B20 kjøkken fordi «nærmest uttak» høres logisk ut. Feilen sitter på samleskinne før B20 — gruppevern beskytter nedstrøms kurs, ikke buss. Montøren som bytter B20 finner feilen igjen på hovedside.
• 30 mA RCD kjøkken — Kandidaten tror RCD løser ved kortslutning fordi «alt i tavle går via RCD». RCD utløser ved jordfeil — L-N kortslutning på samleskinne tas av MCB (B63 hoved), ikke RCD.
• Gruppevern med lavest In i tavlen — Kandidaten velger «lavest In i tavlen» som regel. Feilplassering avgjør vern — ikke minste In. B16 stue har lavere In enn B63, men feilen er foran alle grupper på hovedside.

Huskeregel
Feil på samleskinne før gruppevern → hovedvern B63.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Enlinjeskjema: L-N på samleskinne etter B63, før B20. Kandidaten skal velge B63 hoved.
• Ord som avslører riktig svar: «samleskinne», «før B20», «foran gruppevern», «hovedvern B63» er fasitmarkører.
• Distraktorer som ofte lurer: Nærmest uttak, RCD og lavest In er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Feil før gruppevern → hoved. Steg 2: Strikk B20 og RCD. Steg 3: Velg B63.

Teorikobling
Hovedvern vs. gruppevern (vern-selektivitet/hoved-gruppe)
THEORY_VERN_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V31","sort_in_lesson":3,"question_id":"V31","micro_lesson":{"correct_answer":"Hovedvern B63 — feilen er foran gruppevernet","why_correct":"Kortslutning L-N på samleskinne etter hovedvern B63, men før B20 kjøkken-gruppevern, skal primært løses av hovedvern B63 — feilen er foran gruppevernet på hovedside, ikke på kjøkkenkurs.","concept":"L5 enlinjeskjema: hovedside (busser, samleskinne) vs kurs (nedstrøms gruppevern). «Nærmest uttak» er feil logikk — feilplassering i forhold til gruppevern avgjør. Samleskinne er hovedside selv om kjøkkenkurs er «nær» i plan.","practical":"Montøren feilsøker kortslutning på samleskinne — B63 løste, B20 stod. Hele tavle/kurser mister strøm via hoved — riktig for bussfeil. Kollegaen som vil bytte B20 «fordi kjøkken er nærmest» tar feil nivå og finner feilen igjen etter bytte.","exam_trap":"«B20 nærmest uttak» og «lavest In» er hovedfeller. RCD for L-N er feil verntype.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"B20 kjøkken — nærmest uttak","reason":"Kandidaten velger B20 kjøkken fordi «nærmest uttak» høres logisk ut. Feilen sitter på samleskinne før B20 — gruppevern beskytter nedstrøms kurs, ikke buss. Montøren som bytter B20 finner feilen igjen på hovedside."},{"option_text":"30 mA RCD kjøkken","reason":"Kandidaten tror RCD løser ved kortslutning fordi «alt i tavle går via RCD». RCD utløser ved jordfeil — L-N kortslutning på samleskinne tas av MCB (B63 hoved), ikke RCD."},{"option_text":"Gruppevern med lavest In i tavlen","reason":"Kandidaten velger «lavest In i tavlen» som regel. Feilplassering avgjør vern — ikke minste In. B16 stue har lavere In enn B63, men feilen er foran alle grupper på hovedside."}],"rule":"Feil på samleskinne før gruppevern → hovedvern B63.","exam_strategy":{"look_for":"Enlinjeskjema: L-N på samleskinne etter B63, før B20. Kandidaten skal velge B63 hoved.","keywords":"«samleskinne», «før B20», «foran gruppevern», «hovedvern B63» er fasitmarkører.","traps":"Nærmest uttak, RCD og lavest In er distraktorer.","elimination":"Steg 1: Feil før gruppevern → hoved. Steg 2: Strikk B20 og RCD. Steg 3: Velg B63."},"theory":{"lesson_slug":"vern-selektivitet/hoved-gruppe","lesson_title":"Hovedvern vs. gruppevern","theory_ref":"THEORY_VERN_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/hoved-gruppe/V31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/hoved-gruppe/V31 (V31)';
  END IF;

  -- vern-selektivitet/hoved-gruppe/V32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Icn dimensjonert for forventet kortslutningsstrøm Ik i tavle

Hvorfor riktig svar er riktig
Hovedvern ved kortslutning i tavle må ha Icn (bryteevne) dimensjonert for forventet kortslutningsstrøm Ik i tavle — den skal kunne bryte feilstrømmen ved bussfeil. Zs/Ia gjelder rask utkobling på kurs (jording-modul), ikke hovedvernets bryteevne.

Hva konseptet betyr
Icn = kortslutningsbryteevne — vernet skal tåle og bryte Ik ved feil i tavle. In = sum av Ib er feil. Ik min via Zs per kurs er kursnivå.

Praktisk eksempel fra elektrikerfaget
Prosjekterende velger B63 med Icn ≥ Ik i tavle (f.eks. 6 kA). Montøren installerer etter prosjekt — han forveksler ikke Icn med Zs/Ia på enkeltkurser. Ved bussfeil skal hovedvern bryte, ikke «henge» med sveiset kontakt.

⚠️ Typisk eksamensfelle
«Ik min via Zs per kurs» og «In = sum Ib» forveksler Icn med kursdimensjonering.

Hvorfor de andre svarene er feil
• Ik min via Zs på hver enkeltkurs — Kandidaten blander jording-modul (Zs/Ia for rask utkobling på kurs) med hovedvernets bryteevne. Zs/Ia sier om B16 utløser raskt nok på stuekurs — Icn sier om B63 tåler å bryte kortslutning i tavle. Montøren som måler Zs på hovedside svarer på feil spørsmål.
• In = sum av alle Ib — Kandidaten summerer alle Ib og velger hoved In derfra. Hoved In velges etter lastfordeling og selektivitet — ikke enkel sum. Tavle med B63 + seks B16-kurser har ikke B63 = sum av alle Ib.
• Hovedvern trenger ikke bryte kortslutning — Kandidaten mener nettet «beskytter» og hovedvern ikke trenger bryte kortslutning. Hovedvern skal bryte feilstrøm ved bussfeil — utilstrekkelig Icn gir sveising og brannfare i tavle.

Huskeregel
Hovedvern Icn ≥ Ik i tavle. Zs/Ia = kursnivå (jording). Ikke bland begrep.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Konseptspørsmål om hovedvern bryteevne ved tavle-kortslutning. Kandidaten skal velge Icn dimensjonert for Ik i tavle.
• Ord som avslører riktig svar: «Icn», «bryteevne», «Ik i tavle», «kortslutning i tavle» er fasitmarkører.
• Distraktorer som ofte lurer: Zs/Ia, sum Ib og «trenger ikke bryte» er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Tavle kortslutning → Icn. Steg 2: Strikk Zs/Ia og sum Ib. Steg 3: Velg Icn ≥ Ik.

Teorikobling
Hovedvern vs. gruppevern (vern-selektivitet/hoved-gruppe)
THEORY_VERN_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V32","sort_in_lesson":4,"question_id":"V32","micro_lesson":{"correct_answer":"Icn dimensjonert for forventet kortslutningsstrøm Ik i tavle","why_correct":"Hovedvern ved kortslutning i tavle må ha Icn (bryteevne) dimensjonert for forventet kortslutningsstrøm Ik i tavle — den skal kunne bryte feilstrømmen ved bussfeil. Zs/Ia gjelder rask utkobling på kurs (jording-modul), ikke hovedvernets bryteevne.","concept":"Icn = kortslutningsbryteevne — vernet skal tåle og bryte Ik ved feil i tavle. In = sum av Ib er feil. Ik min via Zs per kurs er kursnivå.","practical":"Prosjekterende velger B63 med Icn ≥ Ik i tavle (f.eks. 6 kA). Montøren installerer etter prosjekt — han forveksler ikke Icn med Zs/Ia på enkeltkurser. Ved bussfeil skal hovedvern bryte, ikke «henge» med sveiset kontakt.","exam_trap":"«Ik min via Zs per kurs» og «In = sum Ib» forveksler Icn med kursdimensjonering.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ik min via Zs på hver enkeltkurs","reason":"Kandidaten blander jording-modul (Zs/Ia for rask utkobling på kurs) med hovedvernets bryteevne. Zs/Ia sier om B16 utløser raskt nok på stuekurs — Icn sier om B63 tåler å bryte kortslutning i tavle. Montøren som måler Zs på hovedside svarer på feil spørsmål."},{"option_text":"In = sum av alle Ib","reason":"Kandidaten summerer alle Ib og velger hoved In derfra. Hoved In velges etter lastfordeling og selektivitet — ikke enkel sum. Tavle med B63 + seks B16-kurser har ikke B63 = sum av alle Ib."},{"option_text":"Hovedvern trenger ikke bryte kortslutning","reason":"Kandidaten mener nettet «beskytter» og hovedvern ikke trenger bryte kortslutning. Hovedvern skal bryte feilstrøm ved bussfeil — utilstrekkelig Icn gir sveising og brannfare i tavle."}],"rule":"Hovedvern Icn ≥ Ik i tavle. Zs/Ia = kursnivå (jording). Ikke bland begrep.","exam_strategy":{"look_for":"Konseptspørsmål om hovedvern bryteevne ved tavle-kortslutning. Kandidaten skal velge Icn dimensjonert for Ik i tavle.","keywords":"«Icn», «bryteevne», «Ik i tavle», «kortslutning i tavle» er fasitmarkører.","traps":"Zs/Ia, sum Ib og «trenger ikke bryte» er distraktorer.","elimination":"Steg 1: Tavle kortslutning → Icn. Steg 2: Strikk Zs/Ia og sum Ib. Steg 3: Velg Icn ≥ Ik."},"theory":{"lesson_slug":"vern-selektivitet/hoved-gruppe","lesson_title":"Hovedvern vs. gruppevern","theory_ref":"THEORY_VERN_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/hoved-gruppe/V32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/hoved-gruppe/V32 (V32)';
  END IF;

  -- vern-selektivitet/hoved-gruppe/V33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil

Hvorfor riktig svar er riktig
Kortslutning på samleskinne/hovedside foran alle gruppevern skal utløse hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil. Gruppevern beskytter nedstrøms kurs, ikke hovedsiden eller samleskinne.

Hva konseptet betyr
Tabell feilplassering fra teori L5. Bussfeil = hovedvern. Kursfeil = gruppevern. «Nærmest» og «lavest In» er feil regler — tegn enlinjeskjema og finn feil foran eller etter gruppevern.

Praktisk eksempel fra elektrikerfaget
Kortslutning på samleskinne — B63 løser, alle grupper mister strøm. Montøren reparerer hovedside — ikke bytter B16 stue «fordi nærmest feilen». Gruppevern kan ikke selektivt beskytte buss foran seg; hele installasjonen mister strøm via hoved — forventet ved bussfeil.

⚠️ Typisk eksamensfelle
«B16 stue nærmest» og «ingen vern — buss beskyttet av nett» er hovedfeller.

Hvorfor de andre svarene er feil
• Gruppevern B16 for stue — nærmest feilen — Kandidaten velger B16 stue fordi det er «nærmest feilen» på samleskinne. B16 er gruppevern nedstrøms — feil på hovedside foran alle grupper tas av hovedvern. Montøren som bytter B16 finner kortslutningen fortsatt på buss.
• Ingen vern — buss er beskyttet av nett — Kandidaten tror nettet beskytter buss og vern er unødvendig. Buss-kortslutning skal utløse hovedvern — nett alene beskytter ikke installasjonens samleskinne mot termisk skade.
• Kun RCD 30 mA — Kandidaten velger 30 mA RCD fordi «jordfeilvern dekker alt». RCD utløser ved jordfeil — L-N kortslutning på samleskinne krever MCB (hovedvern), ikke RCD.

Huskeregel
Bussfeil foran gruppe → hovedvern. Gruppevern = nedstrøms kurs only.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: kortslutning samleskinne/hovedside. Kandidaten skal velge hovedvern — feil foran gruppe.
• Ord som avslører riktig svar: «samleskinne», «hovedside», «foran gruppevern», «hovedvern» er nøkkelord.
• Distraktorer som ofte lurer: Nærmest gruppe og nett-beskyttelse er hovedfeller.
• Slik eliminerer du feil svar: Steg 1: Feil foran alle grupper → hoved. Steg 2: Strikk B16 og nett. Steg 3: Velg hovedvern.

Teorikobling
Hovedvern vs. gruppevern (vern-selektivitet/hoved-gruppe)
THEORY_VERN_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V33","sort_in_lesson":5,"question_id":"V33","micro_lesson":{"correct_answer":"Hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil","why_correct":"Kortslutning på samleskinne/hovedside foran alle gruppevern skal utløse hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil. Gruppevern beskytter nedstrøms kurs, ikke hovedsiden eller samleskinne.","concept":"Tabell feilplassering fra teori L5. Bussfeil = hovedvern. Kursfeil = gruppevern. «Nærmest» og «lavest In» er feil regler — tegn enlinjeskjema og finn feil foran eller etter gruppevern.","practical":"Kortslutning på samleskinne — B63 løser, alle grupper mister strøm. Montøren reparerer hovedside — ikke bytter B16 stue «fordi nærmest feilen». Gruppevern kan ikke selektivt beskytte buss foran seg; hele installasjonen mister strøm via hoved — forventet ved bussfeil.","exam_trap":"«B16 stue nærmest» og «ingen vern — buss beskyttet av nett» er hovedfeller.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Gruppevern B16 for stue — nærmest feilen","reason":"Kandidaten velger B16 stue fordi det er «nærmest feilen» på samleskinne. B16 er gruppevern nedstrøms — feil på hovedside foran alle grupper tas av hovedvern. Montøren som bytter B16 finner kortslutningen fortsatt på buss."},{"option_text":"Ingen vern — buss er beskyttet av nett","reason":"Kandidaten tror nettet beskytter buss og vern er unødvendig. Buss-kortslutning skal utløse hovedvern — nett alene beskytter ikke installasjonens samleskinne mot termisk skade."},{"option_text":"Kun RCD 30 mA","reason":"Kandidaten velger 30 mA RCD fordi «jordfeilvern dekker alt». RCD utløser ved jordfeil — L-N kortslutning på samleskinne krever MCB (hovedvern), ikke RCD."}],"rule":"Bussfeil foran gruppe → hovedvern. Gruppevern = nedstrøms kurs only.","exam_strategy":{"look_for":"Scenario: kortslutning samleskinne/hovedside. Kandidaten skal velge hovedvern — feil foran gruppe.","keywords":"«samleskinne», «hovedside», «foran gruppevern», «hovedvern» er nøkkelord.","traps":"Nærmest gruppe og nett-beskyttelse er hovedfeller.","elimination":"Steg 1: Feil foran alle grupper → hoved. Steg 2: Strikk B16 og nett. Steg 3: Velg hovedvern."},"theory":{"lesson_slug":"vern-selektivitet/hoved-gruppe","lesson_title":"Hovedvern vs. gruppevern","theory_ref":"THEORY_VERN_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/hoved-gruppe/V33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/hoved-gruppe/V33 (V33)';
  END IF;

  -- vern-selektivitet/hoved-gruppe/V34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Selektivitet kreves på hvert nivå — gruppevern skal ta lokal feil

Hvorfor riktig svar er riktig
Underfordeling i næring: Hoved → UF hovedvern → Gruppevern — selektivitet kreves på hvert nivå. Gruppevern skal ta lokal maskinkurs-feil uten å koble ut hele bygget. Samme prinsipp som bolig, utvidet hierarki.

Hva konseptet betyr
Hierarki gjentas per nivå — ikke «selektivitet bare bolig» eller «ett vern nok». Underfordeling legger til nivå uten å fjerne behov for gruppevern på maskinkurser.

Praktisk eksempel fra elektrikerfaget
Næringsbygg med hoved, underfordeling og maskinkurser — montøren sjekker at lokal feil kun mørklegger én kurs. Ved feil på maskinkurs skal gruppevern i UF løse — ikke hoved i inntak som tar hele bygget. Eier i næring forventer at én maskinfeil ikke stopper hele produksjonen.

⚠️ Typisk eksamensfelle
«Selektivitet bare bolig» og «ett vern nok» er hovedfeller.

Hvorfor de andre svarene er feil
• Selektivitet trengs bare i bolig — Kandidaten tror selektivitet kun gjelder bolig fordi de har øvd mest på det. Næring har ofte strengere hierarki med hoved → UF → gruppe. Montøren som setter ett hovedvern uten gruppevern på maskinkurser får hele hallen mørk ved én feil.
• Kun ett vern i hele bygget er nok — Kandidaten mener «ett stort vern i inntak er enklere og nok». Lokal maskinfeil skal tas av gruppevern — ellers mørklegges hele bygget unødvendig. Dette er dårligere brukeropplevelse og dårligere selektivitet.
• Underfordeling fjerner behov for gruppevern — Kandidaten tror underfordeling erstatter gruppevern. UF legger til nivå — gruppevern på maskinkurser er fortsatt nødvendig for lokal feilbeskyttelse og selektivitet.

Huskeregel
Selektivitet på hvert nivå: hoved → UF → gruppe. Lokal feil → lokal vern.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Næringsscenario med underfordeling og maskinkurs. Kandidaten skal velge selektivitet på hvert nivå.
• Ord som avslører riktig svar: «underfordeling», «hvert nivå», «gruppevern lokal feil», «hierarki» er fasitmarkører.
• Distraktorer som ofte lurer: Bare bolig, ett vern og UF fjerner gruppe er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Hierarki = selektivitet per nivå. Steg 2: Strikk bolig-only og ett vern. Steg 3: Velg gruppe tar lokal feil.

Teorikobling
Hovedvern vs. gruppevern (vern-selektivitet/hoved-gruppe)
THEORY_VERN_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/hoved-gruppe/V34","sort_in_lesson":6,"question_id":"V34","micro_lesson":{"correct_answer":"Selektivitet kreves på hvert nivå — gruppevern skal ta lokal feil","why_correct":"Underfordeling i næring: Hoved → UF hovedvern → Gruppevern — selektivitet kreves på hvert nivå. Gruppevern skal ta lokal maskinkurs-feil uten å koble ut hele bygget. Samme prinsipp som bolig, utvidet hierarki.","concept":"Hierarki gjentas per nivå — ikke «selektivitet bare bolig» eller «ett vern nok». Underfordeling legger til nivå uten å fjerne behov for gruppevern på maskinkurser.","practical":"Næringsbygg med hoved, underfordeling og maskinkurser — montøren sjekker at lokal feil kun mørklegger én kurs. Ved feil på maskinkurs skal gruppevern i UF løse — ikke hoved i inntak som tar hele bygget. Eier i næring forventer at én maskinfeil ikke stopper hele produksjonen.","exam_trap":"«Selektivitet bare bolig» og «ett vern nok» er hovedfeller.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Selektivitet trengs bare i bolig","reason":"Kandidaten tror selektivitet kun gjelder bolig fordi de har øvd mest på det. Næring har ofte strengere hierarki med hoved → UF → gruppe. Montøren som setter ett hovedvern uten gruppevern på maskinkurser får hele hallen mørk ved én feil."},{"option_text":"Kun ett vern i hele bygget er nok","reason":"Kandidaten mener «ett stort vern i inntak er enklere og nok». Lokal maskinfeil skal tas av gruppevern — ellers mørklegges hele bygget unødvendig. Dette er dårligere brukeropplevelse og dårligere selektivitet."},{"option_text":"Underfordeling fjerner behov for gruppevern","reason":"Kandidaten tror underfordeling erstatter gruppevern. UF legger til nivå — gruppevern på maskinkurser er fortsatt nødvendig for lokal feilbeskyttelse og selektivitet."}],"rule":"Selektivitet på hvert nivå: hoved → UF → gruppe. Lokal feil → lokal vern.","exam_strategy":{"look_for":"Næringsscenario med underfordeling og maskinkurs. Kandidaten skal velge selektivitet på hvert nivå.","keywords":"«underfordeling», «hvert nivå», «gruppevern lokal feil», «hierarki» er fasitmarkører.","traps":"Bare bolig, ett vern og UF fjerner gruppe er distraktorer.","elimination":"Steg 1: Hierarki = selektivitet per nivå. Steg 2: Strikk bolig-only og ett vern. Steg 3: Velg gruppe tar lokal feil."},"theory":{"lesson_slug":"vern-selektivitet/hoved-gruppe","lesson_title":"Hovedvern vs. gruppevern","theory_ref":"THEORY_VERN_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/hoved-gruppe/V34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/hoved-gruppe/V34 (V34)';
  END IF;

  -- vern-selektivitet/vern-feil/V35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: In (25) > Iz (21) — kabel ubeskyttet; vern løser ikke ved 18 A overlast

Hvorfor riktig svar er riktig
C25 på 2,5 mm² (Iz = 21 A) med Ib = 18 A gir In (25) > Iz (21) — kabel ubeskyttet. Vern løser ikke ved 18 A overlast — varm luft i tavle tyder på kabeloveroppheting. Hovedfeil er In > Iz, ikke C-karakteristikk alene.

Hva konseptet betyr
Integrert L6-scenario: oversizing + feil karakteristikk. B20/B16 ville oppfylt 21 ≥ In ≥ 18. Hovedpoeng er In > Iz.

Praktisk eksempel fra elektrikerfaget
Eier klager varm tavle — montøren finner C25 på 2,5 mm², Ib = 18 A. 25 > 21 — kabel driven ved 18–21 A uten vernutløsning. Riktig: B16 eller B20 som oppfyller 21 ≥ In ≥ 18.

⚠️ Typisk eksamensfelle
«C alltid feil på bereder» og «C25 for lite — C32» avleder fra In > Iz.

Hvorfor de andre svarene er feil
• C-karakteristikk er alltid feil på bereder — Kandidaten fokuserer på C-karakteristikk og mener «C er alltid feil på bereder». Hovedfeilen er In (25) > Iz (21) — kabelen er ubeskyttet uansett karakteristikk. Montøren som bytter B→C uten å senke In løser ikke varmgang.
• Ib = 18 A krever 4 mm² minimum — Kandidaten tror Ib = 18 A krever 4 mm² automatisk. 2,5 mm² med Iz = 21 A holder for Ib = 18 A — problemet er vernet (In = 25), ikke kabeldimensjon. Unødvendig 4 mm² avleder fra In > Iz.
• C25 er for lite — skulle vært C32 — Kandidaten vil «løse» med større vern C32. Det forsterker In > Iz — kabelen blir enda mer ubeskyttet. Større vern er ikke tryggere når In > Iz.

Huskeregel
Varm tavle + In > Iz = kabel overopphetet. Sjekk 21 ≥ In ≥ Ib først.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: L6-scenario: C25, Iz = 21, Ib = 18, varm tavle. Kandidaten skal velge In > Iz som hovedfeil.
• Ord som avslører riktig svar: «In (25) > Iz (21)», «varm luft tavle», «kabel ubeskyttet» er nøkkelord.
• Distraktorer som ofte lurer: C-karakteristikk og 4 mm² avleder fra In > Iz.
• Slik eliminerer du feil svar: Steg 1: 25 > 21 = hovedfeil. Steg 2: Strikk C-alltid-feil og 4 mm². Steg 3: Velg kabel ubeskyttet.

Teorikobling
Feil vernvalg — konsekvenser og eksamen (vern-selektivitet/vern-feil)
THEORY_VERN_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V35","sort_in_lesson":1,"question_id":"V35","micro_lesson":{"correct_answer":"In (25) > Iz (21) — kabel ubeskyttet; vern løser ikke ved 18 A overlast","why_correct":"C25 på 2,5 mm² (Iz = 21 A) med Ib = 18 A gir In (25) > Iz (21) — kabel ubeskyttet. Vern løser ikke ved 18 A overlast — varm luft i tavle tyder på kabeloveroppheting. Hovedfeil er In > Iz, ikke C-karakteristikk alene.","concept":"Integrert L6-scenario: oversizing + feil karakteristikk. B20/B16 ville oppfylt 21 ≥ In ≥ 18. Hovedpoeng er In > Iz.","practical":"Eier klager varm tavle — montøren finner C25 på 2,5 mm², Ib = 18 A. 25 > 21 — kabel driven ved 18–21 A uten vernutløsning. Riktig: B16 eller B20 som oppfyller 21 ≥ In ≥ 18.","exam_trap":"«C alltid feil på bereder» og «C25 for lite — C32» avleder fra In > Iz.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"C-karakteristikk er alltid feil på bereder","reason":"Kandidaten fokuserer på C-karakteristikk og mener «C er alltid feil på bereder». Hovedfeilen er In (25) > Iz (21) — kabelen er ubeskyttet uansett karakteristikk. Montøren som bytter B→C uten å senke In løser ikke varmgang."},{"option_text":"Ib = 18 A krever 4 mm² minimum","reason":"Kandidaten tror Ib = 18 A krever 4 mm² automatisk. 2,5 mm² med Iz = 21 A holder for Ib = 18 A — problemet er vernet (In = 25), ikke kabeldimensjon. Unødvendig 4 mm² avleder fra In > Iz."},{"option_text":"C25 er for lite — skulle vært C32","reason":"Kandidaten vil «løse» med større vern C32. Det forsterker In > Iz — kabelen blir enda mer ubeskyttet. Større vern er ikke tryggere når In > Iz."}],"rule":"Varm tavle + In > Iz = kabel overopphetet. Sjekk 21 ≥ In ≥ Ib først.","exam_strategy":{"look_for":"L6-scenario: C25, Iz = 21, Ib = 18, varm tavle. Kandidaten skal velge In > Iz som hovedfeil.","keywords":"«In (25) > Iz (21)», «varm luft tavle», «kabel ubeskyttet» er nøkkelord.","traps":"C-karakteristikk og 4 mm² avleder fra In > Iz.","elimination":"Steg 1: 25 > 21 = hovedfeil. Steg 2: Strikk C-alltid-feil og 4 mm². Steg 3: Velg kabel ubeskyttet."},"theory":{"lesson_slug":"vern-selektivitet/vern-feil","lesson_title":"Feil vernvalg — konsekvenser og eksamen","theory_ref":"THEORY_VERN_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-feil/V35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-feil/V35 (V35)';
  END IF;

  -- vern-selektivitet/vern-feil/V36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Treg kortslutningsutløsning — feil karakteristikk uten innrush-behov

Hvorfor riktig svar er riktig
D20 på ren LED-belysning uten innrush gir treg kortslutningsutløsning — feil karakteristikk uten behov. D har Im 10–20 × In — kabel kan skades før vern ved kortslutning. «Ekstra sikkerhet» med D er motsatt sannhet.

Hva konseptet betyr
L6 gjentar L1-prinsipp: D uten innrush = sen magnetisk utløsning. D20 er ikke standard norske boliger — B er. «Sterkere vern» (høyere karakteristikk) kan gi tregere kortslutningsbeskyttelse, ikke bedre.

Praktisk eksempel fra elektrikerfaget
Montøren bytter D20 til B16 på LED-kurs etter kortslutningsincident — kabel skadet ved treg utløsning. Kollegaen valgte D «for ekstra sikkerhet», men høyere Im ga senere kortslutningsbeskyttelse — motsatt av intensjonen. LED har ingen innrush som tilsier D.

⚠️ Typisk eksamensfelle
«Raskere utløsning enn B20» og «nuisance tripping oppstart» snur D-logikk.

Hvorfor de andre svarene er feil
• Raskere utløsning enn B20 — Kandidaten tror D20 gir raskere utløsning enn B20 fordi D «er sterkere». D har høyere Im og utløser senere magnetisk — kabel kan skades før vern. Montøren som velger D på LED uten innrush øker kortslutningsrisiko.
• Nuisance tripping ved oppstart — Kandidaten forventer nuisance tripping ved oppstart — som på motor/kompressor. LED har lav innrush — tripping er ikke D-problemet her. Feilen er treg kortslutningsutløsning, ikke tripping ved oppstart.
• D20 er standard i norske boliger — Kandidaten mener D20 er «standard boligvern når man er usikker». B er standard for vanlig last i norske boliger — D er for dokumentert høy innrush (motor, kompressor).

Huskeregel
LED uten innrush → B. D = treg kortslutning uten behov.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: L6: D20 på LED «ekstra sikkerhet». Kandidaten skal velge treg kortslutningsutløsning.
• Ord som avslører riktig svar: «D20 LED», «uten innrush», «treg kortslutning», «feil karakteristikk» er fasitmarkører.
• Distraktorer som ofte lurer: Raskere enn B og nuisance tripping snur risiko.
• Slik eliminerer du feil svar: Steg 1: D uten innrush → sen kortslutning. Steg 2: Strikk raskere og tripping. Steg 3: Velg treg utløsning.

Teorikobling
Feil vernvalg — konsekvenser og eksamen (vern-selektivitet/vern-feil)
THEORY_VERN_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V36","sort_in_lesson":2,"question_id":"V36","micro_lesson":{"correct_answer":"Treg kortslutningsutløsning — feil karakteristikk uten innrush-behov","why_correct":"D20 på ren LED-belysning uten innrush gir treg kortslutningsutløsning — feil karakteristikk uten behov. D har Im 10–20 × In — kabel kan skades før vern ved kortslutning. «Ekstra sikkerhet» med D er motsatt sannhet.","concept":"L6 gjentar L1-prinsipp: D uten innrush = sen magnetisk utløsning. D20 er ikke standard norske boliger — B er. «Sterkere vern» (høyere karakteristikk) kan gi tregere kortslutningsbeskyttelse, ikke bedre.","practical":"Montøren bytter D20 til B16 på LED-kurs etter kortslutningsincident — kabel skadet ved treg utløsning. Kollegaen valgte D «for ekstra sikkerhet», men høyere Im ga senere kortslutningsbeskyttelse — motsatt av intensjonen. LED har ingen innrush som tilsier D.","exam_trap":"«Raskere utløsning enn B20» og «nuisance tripping oppstart» snur D-logikk.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Raskere utløsning enn B20","reason":"Kandidaten tror D20 gir raskere utløsning enn B20 fordi D «er sterkere». D har høyere Im og utløser senere magnetisk — kabel kan skades før vern. Montøren som velger D på LED uten innrush øker kortslutningsrisiko."},{"option_text":"Nuisance tripping ved oppstart","reason":"Kandidaten forventer nuisance tripping ved oppstart — som på motor/kompressor. LED har lav innrush — tripping er ikke D-problemet her. Feilen er treg kortslutningsutløsning, ikke tripping ved oppstart."},{"option_text":"D20 er standard i norske boliger","reason":"Kandidaten mener D20 er «standard boligvern når man er usikker». B er standard for vanlig last i norske boliger — D er for dokumentert høy innrush (motor, kompressor)."}],"rule":"LED uten innrush → B. D = treg kortslutning uten behov.","exam_strategy":{"look_for":"L6: D20 på LED «ekstra sikkerhet». Kandidaten skal velge treg kortslutningsutløsning.","keywords":"«D20 LED», «uten innrush», «treg kortslutning», «feil karakteristikk» er fasitmarkører.","traps":"Raskere enn B og nuisance tripping snur risiko.","elimination":"Steg 1: D uten innrush → sen kortslutning. Steg 2: Strikk raskere og tripping. Steg 3: Velg treg utløsning."},"theory":{"lesson_slug":"vern-selektivitet/vern-feil","lesson_title":"Feil vernvalg — konsekvenser og eksamen","theory_ref":"THEORY_VERN_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-feil/V36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-feil/V36 (V36)';
  END IF;

  -- vern-selektivitet/vern-feil/V37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Avklar feiltype — overlast · kortslutning · jordfeil — før vern byttes

Hvorfor riktig svar er riktig
Ved «sikringen løser hele tiden» skal første steg være avklare feiltype — overlast, kortslutning eller jordfeil — før vern byttes. L6 5-stegs sjekkliste: feiltype først. Tripping kan være jordfeil (RCD), ikke bare In for lavt.

Hva konseptet betyr
Symptom ≠ automatisk årsak. Bytte til større vern uten diagnose kan gi In > Iz. Ignorere karakteristikk og anta «for lite vern» er feil.

Praktisk eksempel fra elektrikerfaget
Vaskemaskin trippes — montøren starter sjekkliste: jordfeil? overlast? kortslutning? Finner jordfeil i stikk — utbedrer, bytter ikke blindt til B25. Kollegaen som «alltid skrur opp» maskerer jordfeil og kan gi In > Iz.

⚠️ Typisk eksamensfelle
«Bytt større vern umiddelbart» og «tripping = alltid for lite vern» er hovedfeller.

Hvorfor de andre svarene er feil
• Bytt til større vern umiddelbart — Kandidaten vil «fikse raskt» med større vern. Uten diagnose kan B25 gi In > Iz og maskere jordfeil som fortsatt er farlig. Montøren som skrur opp uten å finne jordfeil sender defekt anlegg tilbake til eier.
• Ignorer karakteristikk — kun In — Kandidaten ignorerer karakteristikk helt og fokuserer kun In. Karakteristikk er relevant etter feiltype er avklart — tripping ved oppstart kan være B vs C/D, ikke bare In. Men første steg er fortsatt feiltype, ikke karakteristikk alene.
• Anta at tripping alltid betyr for lite vern — Kandidaten antar tripping alltid betyr «for lite vern». Jordfeil, kortslutning og feil karakteristikk gir også tripping — større vern løser ikke jordfeil og kan forverre kabelbeskyttelse.

Huskeregel
Tripping → diagnose feiltype først. Deretter vern/karakteristikk.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: L6 sjekkliste-scenario: repeterende tripping. Kandidaten skal velge avklare feiltype før vernbytte.
• Ord som avslører riktig svar: «første steg», «overlast · kortslutning · jordfeil», «før vern byttes» er fasitmarkører.
• Distraktorer som ofte lurer: Større vern umiddelbart og «alltid for lite vern» er hovedfeller.
• Slik eliminerer du feil svar: Steg 1: Repeterende tripping → diagnose. Steg 2: Strikk større vern og for lite antagelse. Steg 3: Velg avklare feiltype.

Teorikobling
Feil vernvalg — konsekvenser og eksamen (vern-selektivitet/vern-feil)
THEORY_VERN_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V37","sort_in_lesson":3,"question_id":"V37","micro_lesson":{"correct_answer":"Avklar feiltype — overlast · kortslutning · jordfeil — før vern byttes","why_correct":"Ved «sikringen løser hele tiden» skal første steg være avklare feiltype — overlast, kortslutning eller jordfeil — før vern byttes. L6 5-stegs sjekkliste: feiltype først. Tripping kan være jordfeil (RCD), ikke bare In for lavt.","concept":"Symptom ≠ automatisk årsak. Bytte til større vern uten diagnose kan gi In > Iz. Ignorere karakteristikk og anta «for lite vern» er feil.","practical":"Vaskemaskin trippes — montøren starter sjekkliste: jordfeil? overlast? kortslutning? Finner jordfeil i stikk — utbedrer, bytter ikke blindt til B25. Kollegaen som «alltid skrur opp» maskerer jordfeil og kan gi In > Iz.","exam_trap":"«Bytt større vern umiddelbart» og «tripping = alltid for lite vern» er hovedfeller.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Bytt til større vern umiddelbart","reason":"Kandidaten vil «fikse raskt» med større vern. Uten diagnose kan B25 gi In > Iz og maskere jordfeil som fortsatt er farlig. Montøren som skrur opp uten å finne jordfeil sender defekt anlegg tilbake til eier."},{"option_text":"Ignorer karakteristikk — kun In","reason":"Kandidaten ignorerer karakteristikk helt og fokuserer kun In. Karakteristikk er relevant etter feiltype er avklart — tripping ved oppstart kan være B vs C/D, ikke bare In. Men første steg er fortsatt feiltype, ikke karakteristikk alene."},{"option_text":"Anta at tripping alltid betyr for lite vern","reason":"Kandidaten antar tripping alltid betyr «for lite vern». Jordfeil, kortslutning og feil karakteristikk gir også tripping — større vern løser ikke jordfeil og kan forverre kabelbeskyttelse."}],"rule":"Tripping → diagnose feiltype først. Deretter vern/karakteristikk.","exam_strategy":{"look_for":"L6 sjekkliste-scenario: repeterende tripping. Kandidaten skal velge avklare feiltype før vernbytte.","keywords":"«første steg», «overlast · kortslutning · jordfeil», «før vern byttes» er fasitmarkører.","traps":"Større vern umiddelbart og «alltid for lite vern» er hovedfeller.","elimination":"Steg 1: Repeterende tripping → diagnose. Steg 2: Strikk større vern og for lite antagelse. Steg 3: Velg avklare feiltype."},"theory":{"lesson_slug":"vern-selektivitet/vern-feil","lesson_title":"Feil vernvalg — konsekvenser og eksamen","theory_ref":"THEORY_VERN_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-feil/V37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-feil/V37 (V37)';
  END IF;

  -- vern-selektivitet/vern-feil/V38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: «Større vern er alltid tryggere»

Hvorfor riktig svar er riktig
«Større vern er alltid tryggere» er typisk eksamensdistraktor — oversizing gir In > Iz og dårlig kabelbeskyttelse. A, B og C er korrekte påstander: Iz ≥ In ≥ Ib, lokal feil via gruppevern, 30 mA og 300 mA har ulikt formål.

Hva konseptet betyr
L6 topp 10-felle: større vern = tryggere. Riktige påstander brukes som distraktorer i «hvilken er distraktor»-oppgaver.

Praktisk eksempel fra elektrikerfaget
Montøren avviser kollega som «alltid bruker størst mulig vern» — forklarer at B25 på 2,5 mm² (Iz = 21 A) gir In > Iz og varm kabel. Korrekte regler (A, B, C) høres viktige ut, men oppgaven ber om den vanlige feilpåstanden.

⚠️ Typisk eksamensfelle
Kandidater velger A, B eller C fordi de «høres viktige ut» — oppgaven ber om distraktoren.

Hvorfor du ikke velger de andre (korrekte påstander)
• Iz ≥ In ≥ Ib må oppfylles — Kandidaten velger Iz ≥ In ≥ Ib fordi det «høres viktig ut» — men det er en korrekt regel, ikke eksamensdistraktoren. Oppgaven ber om den typiske feilpåstanden «større vern = tryggere», ikke en korrekt koordineringsregel.
• Lokal feil bør tas av gruppevern — Kandidaten velger «lokal feil via gruppevern» fordi selektivitet er et nøkkelord — men det er korrekt prinsipp, ikke distraktoren. Montøren som kan denne regelen har lært riktig — oppgaven tester om du skiller korrekt regel fra vanlig feilgeneraliserering.
• 30 mA og 300 mA har ulikt formål — Kandidaten velger «30 mA og 300 mA ulikt formål» fordi RCD er sentralt — men det er korrekt faglig påstand. Distraktoren er oversizing: «større vern er alltid tryggere» gir In > Iz og dårlig kabelbeskyttelse.

Huskeregel
Distraktor: «større vern = tryggere». Riktig: Iz ≥ In ≥ Ib.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om typisk eksamensdistraktor. Kandidaten skal velge «større vern alltid tryggere».
• Ord som avslører riktig svar: «eksamensdistraktor», «større vern alltid tryggere», «oversizing In > Iz» er fasitmarkører.
• Distraktorer som ofte lurer: A, B, C er korrekte — velg D som eneste feil generell påstand.
• Slik eliminerer du feil svar: Steg 1: Les «distraktor». Steg 2: A, B, C korrekte — strikk. Steg 3: Velg D.

Teorikobling
Feil vernvalg — konsekvenser og eksamen (vern-selektivitet/vern-feil)
THEORY_VERN_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V38","sort_in_lesson":4,"question_id":"V38","micro_lesson":{"correct_answer":"«Større vern er alltid tryggere»","why_correct":"«Større vern er alltid tryggere» er typisk eksamensdistraktor — oversizing gir In > Iz og dårlig kabelbeskyttelse. A, B og C er korrekte påstander: Iz ≥ In ≥ Ib, lokal feil via gruppevern, 30 mA og 300 mA har ulikt formål.","concept":"L6 topp 10-felle: større vern = tryggere. Riktige påstander brukes som distraktorer i «hvilken er distraktor»-oppgaver.","practical":"Montøren avviser kollega som «alltid bruker størst mulig vern» — forklarer at B25 på 2,5 mm² (Iz = 21 A) gir In > Iz og varm kabel. Korrekte regler (A, B, C) høres viktige ut, men oppgaven ber om den vanlige feilpåstanden.","exam_trap":"Kandidater velger A, B eller C fordi de «høres viktige ut» — oppgaven ber om distraktoren.","wrong_section_title":"Hvorfor du ikke velger de andre (korrekte påstander)","wrong_options":[{"option_text":"Iz ≥ In ≥ Ib må oppfylles","reason":"Kandidaten velger Iz ≥ In ≥ Ib fordi det «høres viktig ut» — men det er en korrekt regel, ikke eksamensdistraktoren. Oppgaven ber om den typiske feilpåstanden «større vern = tryggere», ikke en korrekt koordineringsregel."},{"option_text":"Lokal feil bør tas av gruppevern","reason":"Kandidaten velger «lokal feil via gruppevern» fordi selektivitet er et nøkkelord — men det er korrekt prinsipp, ikke distraktoren. Montøren som kan denne regelen har lært riktig — oppgaven tester om du skiller korrekt regel fra vanlig feilgeneraliserering."},{"option_text":"30 mA og 300 mA har ulikt formål","reason":"Kandidaten velger «30 mA og 300 mA ulikt formål» fordi RCD er sentralt — men det er korrekt faglig påstand. Distraktoren er oversizing: «større vern er alltid tryggere» gir In > Iz og dårlig kabelbeskyttelse."}],"rule":"Distraktor: «større vern = tryggere». Riktig: Iz ≥ In ≥ Ib.","exam_strategy":{"look_for":"Spørsmål om typisk eksamensdistraktor. Kandidaten skal velge «større vern alltid tryggere».","keywords":"«eksamensdistraktor», «større vern alltid tryggere», «oversizing In > Iz» er fasitmarkører.","traps":"A, B, C er korrekte — velg D som eneste feil generell påstand.","elimination":"Steg 1: Les «distraktor». Steg 2: A, B, C korrekte — strikk. Steg 3: Velg D."},"theory":{"lesson_slug":"vern-selektivitet/vern-feil","lesson_title":"Feil vernvalg — konsekvenser og eksamen","theory_ref":"THEORY_VERN_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-feil/V38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-feil/V38 (V38)';
  END IF;

  -- vern-selektivitet/vern-feil/V39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Vern skal prøves — funksjon, ikke bare visuell inspeksjon; måling der relevant

Hvorfor riktig svar er riktig
FEL § 12 krever verifikasjon — vern skal prøves for funksjon, ikke bare visuell inspeksjon og RCD testknapp. Måling der relevant (loop, isolasjon) inngår. Testknapp alene dekker ikke vernutløsning og koordinering i praksis.

Hva konseptet betyr
§ 12 verifikasjon vs § 9. Vernfunksjon: test av utløsning, koordinering der mulig. RCD testknapp sjekker RCD — ikke MCB overlast/magnetisk. Full verifikasjon dokumenterer at anlegget er trygt i drift, ikke bare visuelt OK.

Praktisk eksempel fra elektrikerfaget
Montøren etter FEL § 12: visuell inspeksjon, RCD testknapp, funksjonstest av vern, relevante målinger — dokumenterer alt i målerapport. Inspektør avviser «kun testknapp» fordi MCB-utløsning og koordinering ikke er verifisert. Testknapp bekrefter RCD — ikke at B16 utløser ved overlast.

⚠️ Typisk eksamensfelle
«Testknapp er nok» og «§ 12 kun dokumentasjon» er hovedfeller.

Hvorfor de andre svarene er feil
• Ingenting — testknapp er nok — Kandidaten tror RCD testknapp dekker all verifikasjon fordi «RCD er det viktigste». Testknapp sjekker RCD-funksjon — ikke MCB overlast/magnetisk utløsning eller selektivitet. Montøren som hopper over vernfunksjonstest leverer ufullstendig § 12-dokumentasjon.
• § 12 krever kun dokumentasjon uten måling — Kandidaten mener § 12 kun krever papir uten måling. FEL § 12 krever at vern prøves og relevante målinger utføres — ikke bare skjema fylt ut. Inspektør avviser anlegg uten funksjonstest.
• Verifikasjon er valgfritt i bolig — Kandidaten tror verifikasjon er valgfritt i bolig. FEL § 12 gjelder ved ny installasjon/endring — verifikasjon er ikke valgfritt. Montøren som utelater funksjonstest bryter krav uansett bolig/næring.

Huskeregel
§ 12: vern prøves + måling der relevant. Testknapp ≠ full verifikasjon.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: kun RCD testknapp, mangler vern/koordinering-test. Kandidaten skal velge funksjonstest + måling.
• Ord som avslører riktig svar: «FEL § 12», «vern prøves», «funksjon», «måling der relevant» er fasitmarkører.
• Distraktorer som ofte lurer: Testknapp nok, kun dokumentasjon og valgfritt bolig er distraktorer.
• Slik eliminerer du feil svar: Steg 1: § 12 = full verifikasjon. Steg 2: Strikk testknapp alene. Steg 3: Velg funksjon + måling.

Teorikobling
Feil vernvalg — konsekvenser og eksamen (vern-selektivitet/vern-feil)
THEORY_VERN_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V39","sort_in_lesson":5,"question_id":"V39","micro_lesson":{"correct_answer":"Vern skal prøves — funksjon, ikke bare visuell inspeksjon; måling der relevant","why_correct":"FEL § 12 krever verifikasjon — vern skal prøves for funksjon, ikke bare visuell inspeksjon og RCD testknapp. Måling der relevant (loop, isolasjon) inngår. Testknapp alene dekker ikke vernutløsning og koordinering i praksis.","concept":"§ 12 verifikasjon vs § 9. Vernfunksjon: test av utløsning, koordinering der mulig. RCD testknapp sjekker RCD — ikke MCB overlast/magnetisk. Full verifikasjon dokumenterer at anlegget er trygt i drift, ikke bare visuelt OK.","practical":"Montøren etter FEL § 12: visuell inspeksjon, RCD testknapp, funksjonstest av vern, relevante målinger — dokumenterer alt i målerapport. Inspektør avviser «kun testknapp» fordi MCB-utløsning og koordinering ikke er verifisert. Testknapp bekrefter RCD — ikke at B16 utløser ved overlast.","exam_trap":"«Testknapp er nok» og «§ 12 kun dokumentasjon» er hovedfeller.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ingenting — testknapp er nok","reason":"Kandidaten tror RCD testknapp dekker all verifikasjon fordi «RCD er det viktigste». Testknapp sjekker RCD-funksjon — ikke MCB overlast/magnetisk utløsning eller selektivitet. Montøren som hopper over vernfunksjonstest leverer ufullstendig § 12-dokumentasjon."},{"option_text":"§ 12 krever kun dokumentasjon uten måling","reason":"Kandidaten mener § 12 kun krever papir uten måling. FEL § 12 krever at vern prøves og relevante målinger utføres — ikke bare skjema fylt ut. Inspektør avviser anlegg uten funksjonstest."},{"option_text":"Verifikasjon er valgfritt i bolig","reason":"Kandidaten tror verifikasjon er valgfritt i bolig. FEL § 12 gjelder ved ny installasjon/endring — verifikasjon er ikke valgfritt. Montøren som utelater funksjonstest bryter krav uansett bolig/næring."}],"rule":"§ 12: vern prøves + måling der relevant. Testknapp ≠ full verifikasjon.","exam_strategy":{"look_for":"Scenario: kun RCD testknapp, mangler vern/koordinering-test. Kandidaten skal velge funksjonstest + måling.","keywords":"«FEL § 12», «vern prøves», «funksjon», «måling der relevant» er fasitmarkører.","traps":"Testknapp nok, kun dokumentasjon og valgfritt bolig er distraktorer.","elimination":"Steg 1: § 12 = full verifikasjon. Steg 2: Strikk testknapp alene. Steg 3: Velg funksjon + måling."},"theory":{"lesson_slug":"vern-selektivitet/vern-feil","lesson_title":"Feil vernvalg — konsekvenser og eksamen","theory_ref":"THEORY_VERN_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-feil/V39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-feil/V39 (V39)';
  END IF;

  -- vern-selektivitet/vern-feil/V40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 300 mA RCD på våtrom erstatter 30 mA personvern

Hvorfor riktig svar er riktig
Påstand C er feil: 300 mA RCD på våtrom erstatter ikke 30 mA personvern der det kreves. A, B og D er korrekte: motor 8×In kan tripping B → vurder C/D; In > Iz gir kabelrisiko; «automatisk selektivitet» uten koordinering er upålitelig.

Hva konseptet betyr
Integrert «hvilken er feil»-oppgave L6 — kombinerer L1–L5. 300 mA vs 30 mA er gjentatt tema.

Praktisk eksempel fra elektrikerfaget
Fire montører diskuterer — faglig leder peker på C som feil: bad krever 30 mA uavhengig av 300 mA hoved. A, B og D er korrekte faglige uttalelser som lærlingen må skille fra den ene feil påstanden.

⚠️ Typisk eksamensfelle
Kandidater velger A eller B — oppgaven ber om den feil påstanden C om 300 mA på våtrom.

Hvorfor du ikke velger de andre (korrekte påstander)
• B16 på motor med 8 × In start kan gi tripping — vurder C/D — Kandidaten velger A fordi motor/startstrøm er et kjent tema — men A er korrekt faglig råd (B kan tripping ved 8×In, vurder C/D). Oppgaven ber om den feil påstanden, ikke en korrekt motorvurdering.
• In > Iz på 2,5 mm² gir kabelrisiko — Kandidaten velger B fordi In > Iz er klassisk eksamensfelle — men B er korrekt. Feilpåstanden er C om 300 mA på våtrom. Montøren som kan In > Iz har lært L2 — oppgaven tester integrert vurdering av flere uttalelser.
• «Automatisk selektivitet» uten koordinering er upålitelig — Kandidaten velger D fordi selektivitet krever koordinering — men D er korrekt. «Automatisk selektivitet uten plan» er upålitelig. C om 300 mA våtrom er den eneste feil påstanden i diskusjonen.

Huskeregel
300 mA erstatter aldri 30 mA på våtrom. Finn feil påstand i integrert oppgave.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvilken påstand er feil» med fire montøruttalelser. Kandidaten skal velge C — 300 mA erstatter ikke 30 mA personvern.
• Ord som avslører riktig svar: «300 mA våtrom», «erstatter ikke 30 mA», «hvilken er feil» er fasitmarkører.
• Distraktorer som ofte lurer: A, B, D er korrekte — ikke velg dem. C er eneste feil.
• Slik eliminerer du feil svar: Steg 1: Evaluer hver påstand. Steg 2: A, B, D korrekte. Steg 3: C feil om 300 mA våtrom. Steg 4: Velg C.

Teorikobling
Feil vernvalg — konsekvenser og eksamen (vern-selektivitet/vern-feil)
THEORY_VERN_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"vern-selektivitet","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"vern-selektivitet/vern-feil/V40","sort_in_lesson":6,"question_id":"V40","micro_lesson":{"correct_answer":"300 mA RCD på våtrom erstatter 30 mA personvern","why_correct":"Påstand C er feil: 300 mA RCD på våtrom erstatter ikke 30 mA personvern der det kreves. A, B og D er korrekte: motor 8×In kan tripping B → vurder C/D; In > Iz gir kabelrisiko; «automatisk selektivitet» uten koordinering er upålitelig.","concept":"Integrert «hvilken er feil»-oppgave L6 — kombinerer L1–L5. 300 mA vs 30 mA er gjentatt tema.","practical":"Fire montører diskuterer — faglig leder peker på C som feil: bad krever 30 mA uavhengig av 300 mA hoved. A, B og D er korrekte faglige uttalelser som lærlingen må skille fra den ene feil påstanden.","exam_trap":"Kandidater velger A eller B — oppgaven ber om den feil påstanden C om 300 mA på våtrom.","wrong_section_title":"Hvorfor du ikke velger de andre (korrekte påstander)","wrong_options":[{"option_text":"B16 på motor med 8 × In start kan gi tripping — vurder C/D","reason":"Kandidaten velger A fordi motor/startstrøm er et kjent tema — men A er korrekt faglig råd (B kan tripping ved 8×In, vurder C/D). Oppgaven ber om den feil påstanden, ikke en korrekt motorvurdering."},{"option_text":"In > Iz på 2,5 mm² gir kabelrisiko","reason":"Kandidaten velger B fordi In > Iz er klassisk eksamensfelle — men B er korrekt. Feilpåstanden er C om 300 mA på våtrom. Montøren som kan In > Iz har lært L2 — oppgaven tester integrert vurdering av flere uttalelser."},{"option_text":"«Automatisk selektivitet» uten koordinering er upålitelig","reason":"Kandidaten velger D fordi selektivitet krever koordinering — men D er korrekt. «Automatisk selektivitet uten plan» er upålitelig. C om 300 mA våtrom er den eneste feil påstanden i diskusjonen."}],"rule":"300 mA erstatter aldri 30 mA på våtrom. Finn feil påstand i integrert oppgave.","exam_strategy":{"look_for":"«Hvilken påstand er feil» med fire montøruttalelser. Kandidaten skal velge C — 300 mA erstatter ikke 30 mA personvern.","keywords":"«300 mA våtrom», «erstatter ikke 30 mA», «hvilken er feil» er fasitmarkører.","traps":"A, B, D er korrekte — ikke velg dem. C er eneste feil.","elimination":"Steg 1: Evaluer hver påstand. Steg 2: A, B, D korrekte. Steg 3: C feil om 300 mA våtrom. Steg 4: Velg C."},"theory":{"lesson_slug":"vern-selektivitet/vern-feil","lesson_title":"Feil vernvalg — konsekvenser og eksamen","theory_ref":"THEORY_VERN_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'vern-selektivitet/vern-feil/V40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key vern-selektivitet/vern-feil/V40 (V40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'vern-selektivitet'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v1
FROM public.questions
WHERE metadata->>'explanation_version' = '1.0.0'
  AND metadata->>'module_slug' = 'vern-selektivitet';
-- Expected: 40