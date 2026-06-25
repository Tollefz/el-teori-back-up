-- Phase 2 NEK 400 micro-lesson explanations v1.0.0
-- Run AFTER phase2_nek400_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_NEK400_V2.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_nek400_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- nek-400-normer/fel-nek-forhold/N01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: NEK 400

Hvorfor riktig svar er riktig
I regelverkshierarkiet for norske lavspenningsanlegg ligger NEK 400 direkte under FEL som standard metode for hvordan kravene oppfylles. Forskriften (FEL) sier hva som skal være oppfylt; normen viser den forventede tekniske veien. Montørens valg av kabel, vern og utførelse skjer innenfor denne rammen — internkontroll er bedriftens system for å etterleve regelverket, ikke selve metoden.

Hva konseptet betyr
Regelverkshierarkiet for lavspenning følger typisk denne kjeden: FEL (juridisk krav) → NEK 400 (norm/metode) → montørens prosjekterings- og utførelsesvalg → internkontroll (bedriftens etterlevelsessystem). NEK 400 er ikke lov, men er via FEL § 10 den normale metoden for å vise at installasjonen er forsvarlig. El-tilsynsloven ligger over FEL i lovhierarkiet; CE-merking alene dokumenterer produkt, ikke hele anlegget.

Praktisk eksempel fra elektrikerfaget
En ny montør spør på jobb: «Hva følger vi egentlig — bedriftens sjekkliste eller noe annet?» Den erfarne kollegaen svarer: «FEL er loven, NEK 400 er boka vi dimensjonerer og monterer etter, og internkontroll er hvordan vi dokumenterer at vi faktisk gjorde det.» I praksis betyr det at kabelvalg og verndimensjonering må kunne forsvares med NEK 400 — ikke bare med «slik har vi alltid gjort».

⚠️ Typisk eksamensfelle
Mange velger internkontroll fordi det høres «offisielt» ut i bedriften, eller CE-merking fordi produkter alltid har det. Internkontroll er bedriftens system — ikke standardmetoden under FEL. CE gjelder produkt, ikke hele installasjonen.

Hvorfor de andre svarene er feil
• Internkontroll — Internkontroll er bedriftens rutiner, skjemaer og opplæring for å etterleve regelverket. Den erstatter ikke NEK 400 som teknisk metode — den skal sikre at NEK og FEL faktisk følges i praksis.
• El-tilsynsloven — El-tilsynsloven er overordnet lov som gir hjemmel for FEL og tilsyn. Den er ikke «laget rett under FEL» som standard metode for teknisk utførelse — det er NEK 400.
• Produktdeklarasjon (CE-merking alene) — CE-merking dokumenterer at et produkt oppfyller relevante EU-krav ved salg. Det erstatter ikke NEK 400 som metode for prosjektering, utførelse og verifikasjon av hele anlegget.

Huskeregel
FEL = krav. NEK 400 = metode under FEL. Internkontroll = bedriftens etterlevelse — ikke normen.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Hierarki-oppgave der spørsmålet ber om hva som kommer «directly under FEL» som standard metode. Kandidaten skal skille juridisk forskrift (FEL), teknisk norm (NEK 400), bedriftssystem (internkontroll) og produktdokumentasjon (CE).
• Ord som avslører riktig svar: «under FEL», «standard metode», «hvordan kravene oppfylles» og «NEK 400» peker mot riktig svar. Internkontroll nevnes ofte som distraktor fordi det er viktig i bedriften — men det er ikke normen.
• Distraktorer som ofte lurer: Internkontroll frister fordi montøren møter det daglig. CE-merking frister fordi alt utstyr har det. El-tilsynsloven høres «offisielt» ut, men ligger over FEL — ikke som metode under.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet handler om metode under FEL — ikke lov over eller bedriftssystem. Steg 2: Strikk internkontroll (bedrift, ikke norm). Steg 3: Strikk CE (produkt). Steg 4: Strikk el-tilsynsloven (over FEL). Steg 5: NEK 400 er standard metode.

Teorikobling
FEL og NEK 400 — forhold og hierarki (nek-400-normer/fel-nek-forhold)
THEORY_NEK400_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N01","sort_in_lesson":1,"question_id":"N01","micro_lesson":{"correct_answer":"NEK 400","why_correct":"I regelverkshierarkiet for norske lavspenningsanlegg ligger NEK 400 direkte under FEL som standard metode for hvordan kravene oppfylles. Forskriften (FEL) sier hva som skal være oppfylt; normen viser den forventede tekniske veien. Montørens valg av kabel, vern og utførelse skjer innenfor denne rammen — internkontroll er bedriftens system for å etterleve regelverket, ikke selve metoden.","concept":"Regelverkshierarkiet for lavspenning følger typisk denne kjeden: FEL (juridisk krav) → NEK 400 (norm/metode) → montørens prosjekterings- og utførelsesvalg → internkontroll (bedriftens etterlevelsessystem). NEK 400 er ikke lov, men er via FEL § 10 den normale metoden for å vise at installasjonen er forsvarlig. El-tilsynsloven ligger over FEL i lovhierarkiet; CE-merking alene dokumenterer produkt, ikke hele anlegget.","practical":"En ny montør spør på jobb: «Hva følger vi egentlig — bedriftens sjekkliste eller noe annet?» Den erfarne kollegaen svarer: «FEL er loven, NEK 400 er boka vi dimensjonerer og monterer etter, og internkontroll er hvordan vi dokumenterer at vi faktisk gjorde det.» I praksis betyr det at kabelvalg og verndimensjonering må kunne forsvares med NEK 400 — ikke bare med «slik har vi alltid gjort».","exam_trap":"Mange velger internkontroll fordi det høres «offisielt» ut i bedriften, eller CE-merking fordi produkter alltid har det. Internkontroll er bedriftens system — ikke standardmetoden under FEL. CE gjelder produkt, ikke hele installasjonen.","wrong_options":[{"option_text":"Internkontroll","reason":"Internkontroll er bedriftens rutiner, skjemaer og opplæring for å etterleve regelverket. Den erstatter ikke NEK 400 som teknisk metode — den skal sikre at NEK og FEL faktisk følges i praksis."},{"option_text":"El-tilsynsloven","reason":"El-tilsynsloven er overordnet lov som gir hjemmel for FEL og tilsyn. Den er ikke «laget rett under FEL» som standard metode for teknisk utførelse — det er NEK 400."},{"option_text":"Produktdeklarasjon (CE-merking alene)","reason":"CE-merking dokumenterer at et produkt oppfyller relevante EU-krav ved salg. Det erstatter ikke NEK 400 som metode for prosjektering, utførelse og verifikasjon av hele anlegget."}],"rule":"FEL = krav. NEK 400 = metode under FEL. Internkontroll = bedriftens etterlevelse — ikke normen.","exam_strategy":{"look_for":"Hierarki-oppgave der spørsmålet ber om hva som kommer «directly under FEL» som standard metode. Kandidaten skal skille juridisk forskrift (FEL), teknisk norm (NEK 400), bedriftssystem (internkontroll) og produktdokumentasjon (CE).","keywords":"«under FEL», «standard metode», «hvordan kravene oppfylles» og «NEK 400» peker mot riktig svar. Internkontroll nevnes ofte som distraktor fordi det er viktig i bedriften — men det er ikke normen.","traps":"Internkontroll frister fordi montøren møter det daglig. CE-merking frister fordi alt utstyr har det. El-tilsynsloven høres «offisielt» ut, men ligger over FEL — ikke som metode under.","elimination":"Steg 1: Spørsmålet handler om metode under FEL — ikke lov over eller bedriftssystem. Steg 2: Strikk internkontroll (bedrift, ikke norm). Steg 3: Strikk CE (produkt). Steg 4: Strikk el-tilsynsloven (over FEL). Steg 5: NEK 400 er standard metode."},"theory":{"lesson_slug":"nek-400-normer/fel-nek-forhold","lesson_title":"FEL og NEK 400 — forhold og hierarki","theory_ref":"THEORY_NEK400_PHASE2.md § L1","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/fel-nek-forhold/N01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/fel-nek-forhold/N01 (N01)';
  END IF;

  -- nek-400-normer/fel-nek-forhold/N02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dimensjonering må dokumenteres med tabelloppslag etter NEK 400 — forlegning og omgivelsestemperatur avgjør Iz

Hvorfor riktig svar er riktig
Dimensjonering av kurs til garasje kan aldri baseres på «vi har alltid brukt 2,5 mm² og B16». FEL § 23 krever forsvarlig vern, og NEK 400 kap. 52 med Tillegg 52B viser strømtåligheten Iz for valgt kabel og forlegning. Omgivelsestemperatur, referansemetode og eventuell gruppering avgjør hva kabelen faktisk tåler — og vernet må dimensjoneres etter Ib og Iz, ikke etter vane.

Hva konseptet betyr
Iz er maksimal strøm kabelen tåler etter tabell og forlegning. Ib er belastningens strøm (P/U). In er vernets nominelle strøm. Kravet er Iz ≥ In ≥ Ib. Tabelloppslag i NEK 400 Tillegg 52B avhenger av tverrsnitt, isolasjon, referansemetode (A/B/C/D) og derating. «Alltid 2,5 mm²» ignorerer last, forlegning og vern — og er ikke et regelverksargument.

Praktisk eksempel fra elektrikerfaget
Montøren skal legge kurs til garasje med varmekabler og arbeidslys. Kollegaen foreslår 2,5 mm² og B16 «som alltid». Montøren regner Ib for planlagt last, slår opp Iz for kabel i plastrør i kald garasje (ref. B), og ser at B16 kan være for stort hvis Iz etter derating er lavere — eller for lite hvis lasten er høy. Han dokumenterer valget i kursfortegnelsen med henvisning til tabell.

⚠️ Typisk eksamensfelle
«Alltid 2,5 mm²» og «garasje er kald» er erfaringsargumenter som ofte velges fordi de høres praktiske ut. Eksamen tester at du kan forsvare dimensjonering med tabelloppslag — ikke med kollegaens vane eller at FEL «ikke krever dokumentasjon» på enkle jobber.

Hvorfor de andre svarene er feil
• Kollegaen har rett fordi garasje alltid er kald og kabelen tåler mer — At garasje ofte er kaldere enn stue endrer ikke kravet om tabelloppslag. Kaldere omgivelse kan gi høyere Iz, men du må fortsatt dokumentere valget — ikke anta at «kald = alltid OK».
• FEL krever ikke dokumentasjon når det er en enkel garasjekurs — FEL krever forsvarlig vern og dokumentasjon også på «enkle» kurser. Garasjekurs er ikke unntatt dimensjoneringskrav — NEK 400 gjelder fullt ut.
• Bedriftens rutine «alltid 2,5 mm²» overstyrer NEK 400 hvis den er eldre enn normen — Bedriftens rutine kan være strengere enn normen, men kan aldri erstatte NEK 400 som grunnlag. En eldre intern rutine «alltid 2,5 mm²» overstyrer ikke tabellkravene.

Huskeregel
Aldri «alltid 2,5 mm²». Slå opp Iz i kap. 52 / Tillegg 52B — sjekk Iz ≥ In ≥ Ib.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der erfaring («alltid 2,5 mm² og B16») settes opp mot regelverk. Kandidaten skal velge tabellbasert dimensjonering med forlegning og omgivelsestemperatur — ikke vane, unntak eller bedriftsrutine.
• Ord som avslører riktig svar: «tabelloppslag», «NEK 400», «forlegning», «omgivelsestemperatur» og «Iz» i riktig alternativ avslører fasit. «Alltid 2,5 mm²» i distraktorene er et rødt flagg.
• Distraktorer som ofte lurer: «Garasje er kald» appellerer til praktisk erfaring. «FEL krever ikke dokumentasjon» er feil på alle nivåer. «Bedriftsrutine overstyrer» høres autoritativt ut — men normen gjelder.
• Slik eliminerer du feil svar: Steg 1: Finn ordet «alltid» — det er sjelden riktig i dimensjonering. Steg 2: Strikk kollegaens vane og garasje-unntak. Steg 3: Strikk FEL-unntak og bedriftsrutine. Steg 4: Velg tabelloppslag med Iz.

Teorikobling
FEL og NEK 400 — forhold og hierarki (nek-400-normer/fel-nek-forhold)
THEORY_NEK400_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/fel-nek-forhold/N02","sort_in_lesson":2,"question_id":"N02","micro_lesson":{"correct_answer":"Dimensjonering må dokumenteres med tabelloppslag etter NEK 400 — forlegning og omgivelsestemperatur avgjør Iz","why_correct":"Dimensjonering av kurs til garasje kan aldri baseres på «vi har alltid brukt 2,5 mm² og B16». FEL § 23 krever forsvarlig vern, og NEK 400 kap. 52 med Tillegg 52B viser strømtåligheten Iz for valgt kabel og forlegning. Omgivelsestemperatur, referansemetode og eventuell gruppering avgjør hva kabelen faktisk tåler — og vernet må dimensjoneres etter Ib og Iz, ikke etter vane.","concept":"Iz er maksimal strøm kabelen tåler etter tabell og forlegning. Ib er belastningens strøm (P/U). In er vernets nominelle strøm. Kravet er Iz ≥ In ≥ Ib. Tabelloppslag i NEK 400 Tillegg 52B avhenger av tverrsnitt, isolasjon, referansemetode (A/B/C/D) og derating. «Alltid 2,5 mm²» ignorerer last, forlegning og vern — og er ikke et regelverksargument.","practical":"Montøren skal legge kurs til garasje med varmekabler og arbeidslys. Kollegaen foreslår 2,5 mm² og B16 «som alltid». Montøren regner Ib for planlagt last, slår opp Iz for kabel i plastrør i kald garasje (ref. B), og ser at B16 kan være for stort hvis Iz etter derating er lavere — eller for lite hvis lasten er høy. Han dokumenterer valget i kursfortegnelsen med henvisning til tabell.","exam_trap":"«Alltid 2,5 mm²» og «garasje er kald» er erfaringsargumenter som ofte velges fordi de høres praktiske ut. Eksamen tester at du kan forsvare dimensjonering med tabelloppslag — ikke med kollegaens vane eller at FEL «ikke krever dokumentasjon» på enkle jobber.","wrong_options":[{"option_text":"Kollegaen har rett fordi garasje alltid er kald og kabelen tåler mer","reason":"At garasje ofte er kaldere enn stue endrer ikke kravet om tabelloppslag. Kaldere omgivelse kan gi høyere Iz, men du må fortsatt dokumentere valget — ikke anta at «kald = alltid OK»."},{"option_text":"FEL krever ikke dokumentasjon når det er en enkel garasjekurs","reason":"FEL krever forsvarlig vern og dokumentasjon også på «enkle» kurser. Garasjekurs er ikke unntatt dimensjoneringskrav — NEK 400 gjelder fullt ut."},{"option_text":"Bedriftens rutine «alltid 2,5 mm²» overstyrer NEK 400 hvis den er eldre enn normen","reason":"Bedriftens rutine kan være strengere enn normen, men kan aldri erstatte NEK 400 som grunnlag. En eldre intern rutine «alltid 2,5 mm²» overstyrer ikke tabellkravene."}],"rule":"Aldri «alltid 2,5 mm²». Slå opp Iz i kap. 52 / Tillegg 52B — sjekk Iz ≥ In ≥ Ib.","exam_strategy":{"look_for":"Scenario der erfaring («alltid 2,5 mm² og B16») settes opp mot regelverk. Kandidaten skal velge tabellbasert dimensjonering med forlegning og omgivelsestemperatur — ikke vane, unntak eller bedriftsrutine.","keywords":"«tabelloppslag», «NEK 400», «forlegning», «omgivelsestemperatur» og «Iz» i riktig alternativ avslører fasit. «Alltid 2,5 mm²» i distraktorene er et rødt flagg.","traps":"«Garasje er kald» appellerer til praktisk erfaring. «FEL krever ikke dokumentasjon» er feil på alle nivåer. «Bedriftsrutine overstyrer» høres autoritativt ut — men normen gjelder.","elimination":"Steg 1: Finn ordet «alltid» — det er sjelden riktig i dimensjonering. Steg 2: Strikk kollegaens vane og garasje-unntak. Steg 3: Strikk FEL-unntak og bedriftsrutine. Steg 4: Velg tabelloppslag med Iz."},"theory":{"lesson_slug":"nek-400-normer/fel-nek-forhold","lesson_title":"FEL og NEK 400 — forhold og hierarki","theory_ref":"THEORY_NEK400_PHASE2.md § L1","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/fel-nek-forhold/N02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/fel-nek-forhold/N02 (N02)';
  END IF;

  -- nek-400-normer/fel-nek-forhold/N03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Installasjon etter NEK 400 oppfyller normalt FEL; avvik krever dokumentert tilsvarende sikkerhet

Hvorfor riktig svar er riktig
FEL § 10 slår fast at installasjon etter NEK 400 normalt oppfyller forskriftens krav — NEK er altså den forventede metoden, ikke et frivillig tillegg. Velger du en annen løsning, må du dokumentere at den gir tilsvarende sikkerhet. Dette er kjernen i forholdet mellom FEL og norm: NEK er standardveien; avvik er mulig, men krever bevis — ikke bare muntlig preferanse.

Hva konseptet betyr
FEL § 10 knytter teknisk etterlevelse til NEK 400 som normal metode for lavspenningsinstallasjoner. Formuleringen «normalt oppfyller» betyr at du ikke trenger egen risikovurdering for hver standardløsning i normen — du følger NEK. Avvik (annet vern, annen kabel, annen forlegning) er tillatt dersom tilsvarende sikkerhet dokumenteres skriftlig. § 10 overfører ikke krav til internkontrollforskriften — den peker på NEK.

Praktisk eksempel fra elektrikerfaget
Prosjekterende velger en løsning som avviker fra NEK 400-tabell for kort kurs i industri. Før montøren starter, må avviket være dokumentert med beregning som viser tilsvarende sikkerhet — ellers kan verken montør eller kontrollør forsvare jobben ved tilsyn. Standard jobb uten avvik: følg NEK 400 og du er «inne» via § 10.

⚠️ Typisk eksamensfelle
Alternativet «NEK er valgfritt» forveksler § 10 med full frihet. Normen er ikke tvangslov, men er den normale metoden — avvik uten dokumentasjon er ikke «tillatt løsning», det er et regelbrudd.

Hvorfor de andre svarene er feil
• NEK 400 er valgfritt fordi § 10 tillater alle løsninger uten dokumentasjon — § 10 tillater ikke «alle løsninger uten dokumentasjon». Avvik fra NEK krever dokumentert tilsvarende sikkerhet — muntlig preferanse eller «vi har gjort det før» holder ikke.
• § 10 sier at kun NEK 400:2010 er gyldig metode — § 10 viser til gjeldende NEK 400 — ikke en fast utgave fra 2010. Normen oppdateres; FEL peker på NEK som metode, ikke én historisk utgave alene.
• § 10 overfører FEL-krav til internkontrollforskriften — § 10 overfører ikke FEL-krav til internkontrollforskriften. Internkontroll er bedriftens system; § 10 handler om teknisk metode via NEK 400.

Huskeregel
§ 10: NEK 400 = normal metode. Avvik OK — men kun med dokumentert tilsvarende sikkerhet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Paragraf-spørsmål om FEL § 10 og NEK 400. Kandidaten skal kjenne «normalt oppfyllelse» vs «valgfritt uten krav». Eksamen tester presis forståelse av avviksregelen.
• Ord som avslører riktig svar: «normalt oppfyller», «NEK 400», «avvik» og «dokumentert tilsvarende sikkerhet» hører sammen i riktig svar. «Valgfritt uten dokumentasjon» er motsigelse til § 10.
• Distraktorer som ofte lurer: «Valgfritt» frister fordi NEK teknisk sett ikke er lov. «Kun 2010-utgave» tester om kandidaten har hørt om eldre versjoner. «Overfører til internkontroll» blander to ulike begreper.
• Slik eliminerer du feil svar: Steg 1: § 10 handler om NEK som metode — finn det i alternativene. Steg 2: Strikk «valgfritt uten dokumentasjon». Steg 3: Strikk fast utgaveår og internkontroll. Steg 4: Velg normal metode + dokumentert avvik.

Teorikobling
FEL og NEK 400 — forhold og hierarki (nek-400-normer/fel-nek-forhold)
THEORY_NEK400_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N03","sort_in_lesson":3,"question_id":"N03","micro_lesson":{"correct_answer":"Installasjon etter NEK 400 oppfyller normalt FEL; avvik krever dokumentert tilsvarende sikkerhet","why_correct":"FEL § 10 slår fast at installasjon etter NEK 400 normalt oppfyller forskriftens krav — NEK er altså den forventede metoden, ikke et frivillig tillegg. Velger du en annen løsning, må du dokumentere at den gir tilsvarende sikkerhet. Dette er kjernen i forholdet mellom FEL og norm: NEK er standardveien; avvik er mulig, men krever bevis — ikke bare muntlig preferanse.","concept":"FEL § 10 knytter teknisk etterlevelse til NEK 400 som normal metode for lavspenningsinstallasjoner. Formuleringen «normalt oppfyller» betyr at du ikke trenger egen risikovurdering for hver standardløsning i normen — du følger NEK. Avvik (annet vern, annen kabel, annen forlegning) er tillatt dersom tilsvarende sikkerhet dokumenteres skriftlig. § 10 overfører ikke krav til internkontrollforskriften — den peker på NEK.","practical":"Prosjekterende velger en løsning som avviker fra NEK 400-tabell for kort kurs i industri. Før montøren starter, må avviket være dokumentert med beregning som viser tilsvarende sikkerhet — ellers kan verken montør eller kontrollør forsvare jobben ved tilsyn. Standard jobb uten avvik: følg NEK 400 og du er «inne» via § 10.","exam_trap":"Alternativet «NEK er valgfritt» forveksler § 10 med full frihet. Normen er ikke tvangslov, men er den normale metoden — avvik uten dokumentasjon er ikke «tillatt løsning», det er et regelbrudd.","wrong_options":[{"option_text":"NEK 400 er valgfritt fordi § 10 tillater alle løsninger uten dokumentasjon","reason":"§ 10 tillater ikke «alle løsninger uten dokumentasjon». Avvik fra NEK krever dokumentert tilsvarende sikkerhet — muntlig preferanse eller «vi har gjort det før» holder ikke."},{"option_text":"§ 10 sier at kun NEK 400:2010 er gyldig metode","reason":"§ 10 viser til gjeldende NEK 400 — ikke en fast utgave fra 2010. Normen oppdateres; FEL peker på NEK som metode, ikke én historisk utgave alene."},{"option_text":"§ 10 overfører FEL-krav til internkontrollforskriften","reason":"§ 10 overfører ikke FEL-krav til internkontrollforskriften. Internkontroll er bedriftens system; § 10 handler om teknisk metode via NEK 400."}],"rule":"§ 10: NEK 400 = normal metode. Avvik OK — men kun med dokumentert tilsvarende sikkerhet.","exam_strategy":{"look_for":"Paragraf-spørsmål om FEL § 10 og NEK 400. Kandidaten skal kjenne «normalt oppfyllelse» vs «valgfritt uten krav». Eksamen tester presis forståelse av avviksregelen.","keywords":"«normalt oppfyller», «NEK 400», «avvik» og «dokumentert tilsvarende sikkerhet» hører sammen i riktig svar. «Valgfritt uten dokumentasjon» er motsigelse til § 10.","traps":"«Valgfritt» frister fordi NEK teknisk sett ikke er lov. «Kun 2010-utgave» tester om kandidaten har hørt om eldre versjoner. «Overfører til internkontroll» blander to ulike begreper.","elimination":"Steg 1: § 10 handler om NEK som metode — finn det i alternativene. Steg 2: Strikk «valgfritt uten dokumentasjon». Steg 3: Strikk fast utgaveår og internkontroll. Steg 4: Velg normal metode + dokumentert avvik."},"theory":{"lesson_slug":"nek-400-normer/fel-nek-forhold","lesson_title":"FEL og NEK 400 — forhold og hierarki","theory_ref":"THEORY_NEK400_PHASE2.md § L1","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/fel-nek-forhold/N03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/fel-nek-forhold/N03 (N03)';
  END IF;

  -- nek-400-normer/fel-nek-forhold/N04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Internkontroll er bedriftens system for å etterleve regelverket — den erstatter ikke FEL-krav

Hvorfor riktig svar er riktig
Internkontroll er bedriftens eget system for å sikre at FEL, NEK 400 og interne rutiner faktisk følges i praksis — gjennom opplæring, sjekklister, avvikshåndtering og dokumentasjon. Det erstatter ikke FEL-kravene: forskriften gjelder uansett om bedriften har papirer eller ikke. Internkontroll kan være strengere enn minimum, men aldri slappere enn det FEL og NEK krever.

Hva konseptet betyr
Internkontroll (internkontrollforskriften) er et arbeidsgiveransvar for systematisk HMS og etterlevelse. I elektrobransjen inkluderer det rutiner for risikovurdering, opplæring, dokumentasjon og oppfølging — men selve tekniske krav kommer fra FEL og NEK 400. Samsvarserklæring til eier etter FEL § 12 er et konkret leveransekrav ved ferdigstillelse — det er ikke det samme som bedriftens internkontrollsystem.

Praktisk eksempel fra elektrikerfaget
Bedriften har fin internkontroll med egne skjemaer for kursfortegnelse og verifikasjon. Likevel kan anlegget fail tilsyn hvis kabeldimensjonering bryter NEK 400 — fordi internkontroll ikke «erstatter» normen, den skal fange opp brudd før leveranse. Montøren må kunne forsvare tekniske valg med NEK, ikke bare med «vi har skjema for det».

⚠️ Typisk eksamensfelle
Kandidater tror internkontroll «er det samme som» samsvarserklæring, eller at det «gjelder bare høyspenning/industri». Internkontroll er generelt arbeidsgiveransvar — men det endrer ikke hva FEL krever teknisk.

Hvorfor de andre svarene er feil
• Internkontroll er det samme som samsvarserklæring til eier — Samsvarserklæring er et konkret dokument til anleggseier ved ferdigstillelse etter FEL § 12. Internkontroll er bedriftens løpende system — de er relatert, men ikke identiske.
• Internkontroll gjelder bare høyspenning og ikke bolig — Internkontroll gjelder alle arbeidsplasser med ansatte, inkludert boliginstallasjon. Det er ikke begrenset til høyspenning — FEL gjelder lavspenning fullt ut.
• Internkontroll tillater lavere sikkerhet enn FEL hvis risiko vurderes lav — Internkontroll tillater aldri lavere sikkerhet enn FEL — uansett risikovurdering. Du kan ha strengere rutiner, aldri slappere enn forskriften.

Huskeregel
Internkontroll = hvordan bedriften etterlever. FEL + NEK = hva som skal oppfylles.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Definisjonsoppgave som skiller internkontroll (bedriftssystem) fra FEL (juridisk krav) og samsvarserklæring (leveranse). Kandidaten skal vite at internkontroll støtter etterlevelse — ikke erstatter den.
• Ord som avslører riktig svar: «bedriftens system», «etterleve regelverket», «erstatter ikke FEL» i riktig alternativ er nøkkelformuleringer. «Samsvarserklæring» og «lavere sikkerhet» i distraktorene avslører feil.
• Distraktorer som ofte lurer: Samsvarserklæring forveksles ofte med internkontroll fordi begge handler om dokumentasjon. «Bare høyspenning» og «lavere sikkerhet ved lav risiko» er klassiske feilfortellinger.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet handler om internkontroll vs FEL/NEK. Steg 2: Strikk «samme som samsvarserklæring». Steg 3: Strikk «bare høyspenning» og «lavere sikkerhet». Steg 4: Velg bedriftssystem som ikke erstatter FEL.

Teorikobling
FEL og NEK 400 — forhold og hierarki (nek-400-normer/fel-nek-forhold)
THEORY_NEK400_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N04","sort_in_lesson":4,"question_id":"N04","micro_lesson":{"correct_answer":"Internkontroll er bedriftens system for å etterleve regelverket — den erstatter ikke FEL-krav","why_correct":"Internkontroll er bedriftens eget system for å sikre at FEL, NEK 400 og interne rutiner faktisk følges i praksis — gjennom opplæring, sjekklister, avvikshåndtering og dokumentasjon. Det erstatter ikke FEL-kravene: forskriften gjelder uansett om bedriften har papirer eller ikke. Internkontroll kan være strengere enn minimum, men aldri slappere enn det FEL og NEK krever.","concept":"Internkontroll (internkontrollforskriften) er et arbeidsgiveransvar for systematisk HMS og etterlevelse. I elektrobransjen inkluderer det rutiner for risikovurdering, opplæring, dokumentasjon og oppfølging — men selve tekniske krav kommer fra FEL og NEK 400. Samsvarserklæring til eier etter FEL § 12 er et konkret leveransekrav ved ferdigstillelse — det er ikke det samme som bedriftens internkontrollsystem.","practical":"Bedriften har fin internkontroll med egne skjemaer for kursfortegnelse og verifikasjon. Likevel kan anlegget fail tilsyn hvis kabeldimensjonering bryter NEK 400 — fordi internkontroll ikke «erstatter» normen, den skal fange opp brudd før leveranse. Montøren må kunne forsvare tekniske valg med NEK, ikke bare med «vi har skjema for det».","exam_trap":"Kandidater tror internkontroll «er det samme som» samsvarserklæring, eller at det «gjelder bare høyspenning/industri». Internkontroll er generelt arbeidsgiveransvar — men det endrer ikke hva FEL krever teknisk.","wrong_options":[{"option_text":"Internkontroll er det samme som samsvarserklæring til eier","reason":"Samsvarserklæring er et konkret dokument til anleggseier ved ferdigstillelse etter FEL § 12. Internkontroll er bedriftens løpende system — de er relatert, men ikke identiske."},{"option_text":"Internkontroll gjelder bare høyspenning og ikke bolig","reason":"Internkontroll gjelder alle arbeidsplasser med ansatte, inkludert boliginstallasjon. Det er ikke begrenset til høyspenning — FEL gjelder lavspenning fullt ut."},{"option_text":"Internkontroll tillater lavere sikkerhet enn FEL hvis risiko vurderes lav","reason":"Internkontroll tillater aldri lavere sikkerhet enn FEL — uansett risikovurdering. Du kan ha strengere rutiner, aldri slappere enn forskriften."}],"rule":"Internkontroll = hvordan bedriften etterlever. FEL + NEK = hva som skal oppfylles.","exam_strategy":{"look_for":"Definisjonsoppgave som skiller internkontroll (bedriftssystem) fra FEL (juridisk krav) og samsvarserklæring (leveranse). Kandidaten skal vite at internkontroll støtter etterlevelse — ikke erstatter den.","keywords":"«bedriftens system», «etterleve regelverket», «erstatter ikke FEL» i riktig alternativ er nøkkelformuleringer. «Samsvarserklæring» og «lavere sikkerhet» i distraktorene avslører feil.","traps":"Samsvarserklæring forveksles ofte med internkontroll fordi begge handler om dokumentasjon. «Bare høyspenning» og «lavere sikkerhet ved lav risiko» er klassiske feilfortellinger.","elimination":"Steg 1: Spørsmålet handler om internkontroll vs FEL/NEK. Steg 2: Strikk «samme som samsvarserklæring». Steg 3: Strikk «bare høyspenning» og «lavere sikkerhet». Steg 4: Velg bedriftssystem som ikke erstatter FEL."},"theory":{"lesson_slug":"nek-400-normer/fel-nek-forhold","lesson_title":"FEL og NEK 400 — forhold og hierarki","theory_ref":"THEORY_NEK400_PHASE2.md § L1","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/fel-nek-forhold/N04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/fel-nek-forhold/N04 (N04)';
  END IF;

  -- nek-400-normer/fel-nek-forhold/N05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: NEK 400 er standard metode for FEL-oppfyllelse; avvik krever dokumentert tilsvarende sikkerhet — «slik vi alltid gjør» er ikke nok alene

Hvorfor riktig svar er riktig
Byggherren ber om å «droppe NEK 400» til fordel for erfaring — det er et *forhandlingsscenario*, ikke et unntak i regelverket. Montøren må svare at NEK 400 er standard metode for FEL-oppfyllelse (§ 10), og at «slik vi gjør på andre jobber» ikke erstatter normen. Muntlig OK fra eier endrer ikke kravet om forsvarlig installasjon og dokumentasjon ved ferdigstillelse (§ 12).

Hva konseptet betyr
Dette spørsmålet tester *kommunikasjon med eier*, ikke paragrafteksten i § 10 ord for ord (se N03). Kjernen: erfaring og vanlig praksis er nyttig, men har ingen juridisk status alene. NEK gjelder både prosjektering og utførelse. Avvik fra NEK krever dokumentert tilsvarende sikkerhet — ikke «vi har gjort det før».

Praktisk eksempel fra elektrikerfaget
Byggherre på enebolig vil spare tid: «Kan vi droppe papirer og gjøre som nabohuset?» Montøren svarer at dimensjonering følger NEK 400-tabell, verifikasjon følger § 12 og NEK 400-6, og at erfaring fra nabohuset kan *informere* valg — men ikke *erstatte* normen. Han tilbyr kursfortegnelse og samsvarserklæring, ikke bare muntlig «det er greit».

⚠️ Typisk eksamensfelle
«Vanlig praksis når eier godkjenner» høres realistisk ut i bransjen — men spørsmålet handler om hva montøren svarer *faglig*, ikke hva som forhandles på byggeplass.

Hvorfor de andre svarene er feil
• Ja, vanlig praksis i bransjen erstatter normen når eier godkjenner muntlig — Muntlig godkjenning fra eier endrer ikke FEL-krav. Eier kan velge hvem som utfører, men ikke fritak fra forsvarlig installasjon etter normen eller dokumentert avvik.
• NEK 400 gjelder bare prosjektering, ikke utførelse — NEK 400 gjelder fullt ut for utførelse — ikke bare prosjektering. Montøren dimensjonerer vern, velger forlegning og verifiserer etter NEK 400-6.
• FEL krever kun at anlegget ser pent ut — metode er valgfri — FEL krever langt mer enn estetikk — vern, jording, dokumentasjon og verifikasjon er obligatorisk. «Metode er valgfri» motsier § 10.

Huskeregel
Eier kan velge montør — ikke fritak fra NEK. «Slik vi alltid gjør» erstatter ikke normen.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Dialog med byggherre/eier som vil droppe normen. Skill dette fra N03 (hva § 10 *sier*) og N06 (dokumentert avvik ved tabell).
• Ord som avslører riktig svar: «droppe NEK 400», «slik vi alltid gjør», «standard metode», «dokumentert tilsvarende sikkerhet».
• Distraktorer som ofte lurer: «Vanlig praksis erstatter normen», «bare prosjektering», «ser pent ut» — alle avviker fra FEL/NEK.
• Slik eliminerer du feil svar: Først: finnes «vanlig praksis» eller «muntlig godkjenning»? Da er svaret feil. Velg alternativet som holder NEK som metode og avviser erfaring alene.

Teorikobling
FEL og NEK 400 — forhold og hierarki (nek-400-normer/fel-nek-forhold)
THEORY_NEK400_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N05","sort_in_lesson":5,"question_id":"N05","micro_lesson":{"correct_answer":"NEK 400 er standard metode for FEL-oppfyllelse; avvik krever dokumentert tilsvarende sikkerhet — «slik vi alltid gjør» er ikke nok alene","why_correct":"Byggherren ber om å «droppe NEK 400» til fordel for erfaring — det er et *forhandlingsscenario*, ikke et unntak i regelverket. Montøren må svare at NEK 400 er standard metode for FEL-oppfyllelse (§ 10), og at «slik vi gjør på andre jobber» ikke erstatter normen. Muntlig OK fra eier endrer ikke kravet om forsvarlig installasjon og dokumentasjon ved ferdigstillelse (§ 12).","concept":"Dette spørsmålet tester *kommunikasjon med eier*, ikke paragrafteksten i § 10 ord for ord (se N03). Kjernen: erfaring og vanlig praksis er nyttig, men har ingen juridisk status alene. NEK gjelder både prosjektering og utførelse. Avvik fra NEK krever dokumentert tilsvarende sikkerhet — ikke «vi har gjort det før».","practical":"Byggherre på enebolig vil spare tid: «Kan vi droppe papirer og gjøre som nabohuset?» Montøren svarer at dimensjonering følger NEK 400-tabell, verifikasjon følger § 12 og NEK 400-6, og at erfaring fra nabohuset kan *informere* valg — men ikke *erstatte* normen. Han tilbyr kursfortegnelse og samsvarserklæring, ikke bare muntlig «det er greit».","exam_trap":"«Vanlig praksis når eier godkjenner» høres realistisk ut i bransjen — men spørsmålet handler om hva montøren svarer *faglig*, ikke hva som forhandles på byggeplass.","wrong_options":[{"option_text":"Ja, vanlig praksis i bransjen erstatter normen når eier godkjenner muntlig","reason":"Muntlig godkjenning fra eier endrer ikke FEL-krav. Eier kan velge hvem som utfører, men ikke fritak fra forsvarlig installasjon etter normen eller dokumentert avvik."},{"option_text":"NEK 400 gjelder bare prosjektering, ikke utførelse","reason":"NEK 400 gjelder fullt ut for utførelse — ikke bare prosjektering. Montøren dimensjonerer vern, velger forlegning og verifiserer etter NEK 400-6."},{"option_text":"FEL krever kun at anlegget ser pent ut — metode er valgfri","reason":"FEL krever langt mer enn estetikk — vern, jording, dokumentasjon og verifikasjon er obligatorisk. «Metode er valgfri» motsier § 10."}],"rule":"Eier kan velge montør — ikke fritak fra NEK. «Slik vi alltid gjør» erstatter ikke normen.","exam_strategy":{"look_for":"Dialog med byggherre/eier som vil droppe normen. Skill dette fra N03 (hva § 10 *sier*) og N06 (dokumentert avvik ved tabell).","keywords":"«droppe NEK 400», «slik vi alltid gjør», «standard metode», «dokumentert tilsvarende sikkerhet».","traps":"«Vanlig praksis erstatter normen», «bare prosjektering», «ser pent ut» — alle avviker fra FEL/NEK.","elimination":"Først: finnes «vanlig praksis» eller «muntlig godkjenning»? Da er svaret feil. Velg alternativet som holder NEK som metode og avviser erfaring alene."},"theory":{"lesson_slug":"nek-400-normer/fel-nek-forhold","lesson_title":"FEL og NEK 400 — forhold og hierarki","theory_ref":"THEORY_NEK400_PHASE2.md § L1","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/fel-nek-forhold/N05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/fel-nek-forhold/N05 (N05)';
  END IF;

  -- nek-400-normer/fel-nek-forhold/N06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Dokumentasjon som viser tilsvarende sikkerhet som ved NEK-metoden

Hvorfor riktig svar er riktig
Prosjekterende velger kabel utenfor NEK-tabell — da gjelder *avviksregelen* i FEL § 10: dokumentert tilsvarende sikkerhet. Dette er ikke det samme som N03 (generell § 10-tekst) eller N05 (eier vil droppe normen). Her må avviket bevises skriftlig med beregninger — ikke muntlig OK eller lavere pris.

Hva konseptet betyr
§ 10-avvik dekker når tabell-løsning ikke passer (kort kurs, spesiell forlegning, industri). «Tilsvarende sikkerhet» = dokumentert at brann-, sjokk- og feilfunksjonsrisiko ikke er høyere enn ved NEK-metode. Dette er *prosjekteringsdokumentasjon* — skille fra § 12 *verifikasjon* ved ferdigstillelse (N16).

Praktisk eksempel fra elektrikerfaget
Prosjekterende velger 4 mm² der tabellen antyder 6 mm² fordi kursen er kort. Han arkiverer Iz-beregning, spenningfall og verntid i avviksnotat *før* montøren monterer. Montøren finner notatet i prosjektmappen — uten papirer stopper han jobben. Dette er ikke «billigere løsning», det er dokumentert avvik.

⚠️ Typisk eksamensfelle
Forveksle § 10 avvik (dokumentasjon ved prosjektering) med § 12 (måling ved overlevering) — eller tro muntlig godkjenning fra byggherre er nok.

Hvorfor de andre svarene er feil
• Muntlig godkjenning fra byggherre — Muntlig godkjenning fra byggherre dokumenterer ikke tilsvarende sikkerhet. § 10 krever skriftlig, faglig begrunnelse — ikke avtale om å spare penger.
• Ingenting — § 10 gir fritt valg uten dokumentasjon — § 10 gir ikke fritt valg uten dokumentasjon. Avvik er mulig, men da med bevis — standard NEK-metode krever ingen egen risikovurdering.
• At avviket er billigere enn tabell-løsningen — At avviket er billigere er irrelevant for § 10. Sikkerhetsnivået skal være tilsvarende — økonomi er ikke dokumentasjon.

Huskeregel
Tabellavvik? § 10 krever skriftlig bevis — ikke muntlig OK, pris eller «fritt valg».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om *hva som kreves* når tabell avvikes — ikke generell § 10 (N03) eller eier-dialog (N05).
• Ord som avslører riktig svar: «avviker fra tabell», «dokumentasjon», «tilsvarende sikkerhet», «NEK-metoden».
• Distraktorer som ofte lurer: Muntlig godkjenning, «fritt valg uten dokumentasjon», billigere løsning — ingen er § 10-avvik.
• Slik eliminerer du feil svar: Eliminer alt uten «dokumentert tilsvarende sikkerhet». Pris og muntlig avtale er distraktorer.

Teorikobling
FEL og NEK 400 — forhold og hierarki (nek-400-normer/fel-nek-forhold)
THEORY_NEK400_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/fel-nek-forhold/N06","sort_in_lesson":6,"question_id":"N06","micro_lesson":{"correct_answer":"Dokumentasjon som viser tilsvarende sikkerhet som ved NEK-metoden","why_correct":"Prosjekterende velger kabel utenfor NEK-tabell — da gjelder *avviksregelen* i FEL § 10: dokumentert tilsvarende sikkerhet. Dette er ikke det samme som N03 (generell § 10-tekst) eller N05 (eier vil droppe normen). Her må avviket bevises skriftlig med beregninger — ikke muntlig OK eller lavere pris.","concept":"§ 10-avvik dekker når tabell-løsning ikke passer (kort kurs, spesiell forlegning, industri). «Tilsvarende sikkerhet» = dokumentert at brann-, sjokk- og feilfunksjonsrisiko ikke er høyere enn ved NEK-metode. Dette er *prosjekteringsdokumentasjon* — skille fra § 12 *verifikasjon* ved ferdigstillelse (N16).","practical":"Prosjekterende velger 4 mm² der tabellen antyder 6 mm² fordi kursen er kort. Han arkiverer Iz-beregning, spenningfall og verntid i avviksnotat *før* montøren monterer. Montøren finner notatet i prosjektmappen — uten papirer stopper han jobben. Dette er ikke «billigere løsning», det er dokumentert avvik.","exam_trap":"Forveksle § 10 avvik (dokumentasjon ved prosjektering) med § 12 (måling ved overlevering) — eller tro muntlig godkjenning fra byggherre er nok.","wrong_options":[{"option_text":"Muntlig godkjenning fra byggherre","reason":"Muntlig godkjenning fra byggherre dokumenterer ikke tilsvarende sikkerhet. § 10 krever skriftlig, faglig begrunnelse — ikke avtale om å spare penger."},{"option_text":"Ingenting — § 10 gir fritt valg uten dokumentasjon","reason":"§ 10 gir ikke fritt valg uten dokumentasjon. Avvik er mulig, men da med bevis — standard NEK-metode krever ingen egen risikovurdering."},{"option_text":"At avviket er billigere enn tabell-løsningen","reason":"At avviket er billigere er irrelevant for § 10. Sikkerhetsnivået skal være tilsvarende — økonomi er ikke dokumentasjon."}],"rule":"Tabellavvik? § 10 krever skriftlig bevis — ikke muntlig OK, pris eller «fritt valg».","exam_strategy":{"look_for":"Spørsmål om *hva som kreves* når tabell avvikes — ikke generell § 10 (N03) eller eier-dialog (N05).","keywords":"«avviker fra tabell», «dokumentasjon», «tilsvarende sikkerhet», «NEK-metoden».","traps":"Muntlig godkjenning, «fritt valg uten dokumentasjon», billigere løsning — ingen er § 10-avvik.","elimination":"Eliminer alt uten «dokumentert tilsvarende sikkerhet». Pris og muntlig avtale er distraktorer."},"theory":{"lesson_slug":"nek-400-normer/fel-nek-forhold","lesson_title":"FEL og NEK 400 — forhold og hierarki","theory_ref":"THEORY_NEK400_PHASE2.md § L1","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/fel-nek-forhold/N06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/fel-nek-forhold/N06 (N06)';
  END IF;

  -- nek-400-normer/nek-struktur/N07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: NEK 400-7-701

Hvorfor riktig svar er riktig
Krav til våtrom — badekar, dusj og soner — finnes i NEK 400-7-701 i 2022-strukturen. Dette er delstandard for spesielle rom med økt risiko for elektrisk sjokk. NEK 400-7-722 gjelder elbillading, ikke våtrom — en vanlig forveksling etter omnummerering i 2022-utgaven.

Hva konseptet betyr
NEK 400:2022 er delt i hoveddeler: del 4 (sikkerhet), del 5 (utstyr og forlegning), del 6 (verifikasjon), del 7 (spesielle installasjoner). Del 7 har underdeler: 7-701 = våtrom/bad, 7-722 = elbillading, 7-712 = solceller osv. Kap. 43 i hoveddelen handler om overstrømsvern — ikke våtromsoner. NEK 400-6 = verifikasjon.

Praktisk eksempel fra elektrikerfaget
Montøren skal montere downlight i dusjsonen og slår opp NEK 400-7-701 for soner, IP-krav og tillatt utstyr i sone 1 og 2. Finner han feil delstandard (7-722), får han krav for ladeboks — helt feil kontekst. Riktig delstandard sparer feil produktvalg og avslag ved kontroll.

⚠️ Typisk eksamensfelle
7-722 = elbillading i 2022-struktur, men eldre utgaver brukte andre nummer. På ELE3030 med 2022: 701 = bad, 722 = elbil. Kap. 43 frister fordi «vern» føles relevant — men våtrom er del 7.

Hvorfor de andre svarene er feil
• NEK 400-7-722 — NEK 400-7-722 gjelder lading av elbil — ikke våtrom. I 2022-utgaven er dette en av de vanligste kapittelforvekslingene på eksamen.
• NEK 400 kap. 43 — Kap. 43 dekker overstrømsvern og beskyttelse mot overlast — ikke våtromsoner, IP i dusj eller equipotential bonding i bad.
• NEK 400-6 — NEK 400-6 dekker verifikasjon og prøving — viktig ved ferdigstillelse av bad, men ikke der krav til våtromsoner står.

Huskeregel
701 = våtrom/bad. 722 = elbillading (2022). Ikke forveksl — sjekk del 7-nummer.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Navigasjonsoppgave i NEK 400:2022-struktur. Kandidaten skal plassere våtrom i del 7-701 og skille fra 7-722 (elbil) og kap. 43 (vern).
• Ord som avslører riktig svar: «våtrom», «badekar og dusj» → 7-701. «722» og «kap. 43» i distraktorene er feil sted. «400-6» = verifikasjon, ikke romkrav.
• Distraktorer som ofte lurer: 7-722 frister sterkt — mange har hørt «722» knyttet til våtrom fra eldre materiell. Kap. 43 frister fordi alt «elektrisk» kan føles der.
• Slik eliminerer du feil svar: Steg 1: Våtrom = del 7, ikke hoveddel kap. 43. Steg 2: Strikk 722 (elbil i 2022). Steg 3: Strikk 400-6. Steg 4: Velg 7-701.

Teorikobling
NEK 400 — struktur og kapitteloversikt (nek-400-normer/nek-struktur)
THEORY_NEK400_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N07","sort_in_lesson":1,"question_id":"N07","micro_lesson":{"correct_answer":"NEK 400-7-701","why_correct":"Krav til våtrom — badekar, dusj og soner — finnes i NEK 400-7-701 i 2022-strukturen. Dette er delstandard for spesielle rom med økt risiko for elektrisk sjokk. NEK 400-7-722 gjelder elbillading, ikke våtrom — en vanlig forveksling etter omnummerering i 2022-utgaven.","concept":"NEK 400:2022 er delt i hoveddeler: del 4 (sikkerhet), del 5 (utstyr og forlegning), del 6 (verifikasjon), del 7 (spesielle installasjoner). Del 7 har underdeler: 7-701 = våtrom/bad, 7-722 = elbillading, 7-712 = solceller osv. Kap. 43 i hoveddelen handler om overstrømsvern — ikke våtromsoner. NEK 400-6 = verifikasjon.","practical":"Montøren skal montere downlight i dusjsonen og slår opp NEK 400-7-701 for soner, IP-krav og tillatt utstyr i sone 1 og 2. Finner han feil delstandard (7-722), får han krav for ladeboks — helt feil kontekst. Riktig delstandard sparer feil produktvalg og avslag ved kontroll.","exam_trap":"7-722 = elbillading i 2022-struktur, men eldre utgaver brukte andre nummer. På ELE3030 med 2022: 701 = bad, 722 = elbil. Kap. 43 frister fordi «vern» føles relevant — men våtrom er del 7.","wrong_options":[{"option_text":"NEK 400-7-722","reason":"NEK 400-7-722 gjelder lading av elbil — ikke våtrom. I 2022-utgaven er dette en av de vanligste kapittelforvekslingene på eksamen."},{"option_text":"NEK 400 kap. 43","reason":"Kap. 43 dekker overstrømsvern og beskyttelse mot overlast — ikke våtromsoner, IP i dusj eller equipotential bonding i bad."},{"option_text":"NEK 400-6","reason":"NEK 400-6 dekker verifikasjon og prøving — viktig ved ferdigstillelse av bad, men ikke der krav til våtromsoner står."}],"rule":"701 = våtrom/bad. 722 = elbillading (2022). Ikke forveksl — sjekk del 7-nummer.","exam_strategy":{"look_for":"Navigasjonsoppgave i NEK 400:2022-struktur. Kandidaten skal plassere våtrom i del 7-701 og skille fra 7-722 (elbil) og kap. 43 (vern).","keywords":"«våtrom», «badekar og dusj» → 7-701. «722» og «kap. 43» i distraktorene er feil sted. «400-6» = verifikasjon, ikke romkrav.","traps":"7-722 frister sterkt — mange har hørt «722» knyttet til våtrom fra eldre materiell. Kap. 43 frister fordi alt «elektrisk» kan føles der.","elimination":"Steg 1: Våtrom = del 7, ikke hoveddel kap. 43. Steg 2: Strikk 722 (elbil i 2022). Steg 3: Strikk 400-6. Steg 4: Velg 7-701."},"theory":{"lesson_slug":"nek-400-normer/nek-struktur","lesson_title":"NEK 400 — struktur og kapitteloversikt","theory_ref":"THEORY_NEK400_PHASE2.md § L2","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-struktur/N07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-struktur/N07 (N07)';
  END IF;

  -- nek-400-normer/nek-struktur/N08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: NEK 400 kap. 52 / Tillegg 52B

Hvorfor riktig svar er riktig
Strømtålighet Iz for kabel slår du normalt opp i NEK 400 kap. 52 sammen med Tillegg 52B — der finnes tabeller for ulike tverrsnitt, isolasjonstyper og referansemetoder. Kap. 43 handler om vern, kap. 41 om beskyttelse mot elektrisk sjokk, og 7-701 om våtrom — ingen av disse erstatter tabelloppslag for Iz.

Hva konseptet betyr
Kap. 52 i NEK 400-5 dekker valg og dimensjonering av ledningssystemer. Tillegg 52B inneholder strømtålighetstabeller (Iz) for kobberkabler med ulike forlegningsmetoder (A, B, C, D osv.). Prosessen er: velg referansemetode → slå opp grunn-Iz → derate ved behov → bruk i Iz ≥ In ≥ Ib. Kap. 43 = overstrømsvern; kap. 41 = RCD og beskyttelsestiltak.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer kurs med 3G2,5 mm² i plastrør i vegg. Han åpner Tillegg 52B, finner referansemetode B, leser Iz ≈ 21 A for 2,5 mm² — og velger vern med In ≤ Iz og In ≥ Ib. Slår han feil sted (kap. 43), finner han vernregler — ikke kabelens strømtålighet.

⚠️ Typisk eksamensfelle
«Alt om kabel i kap. 43» — mange forveksler vern (43) med kabeldimensjonering (52). Eksamen tester kapittelnavigasjon; 52/52B er fasit for Iz-tabell.

Hvorfor de andre svarene er feil
• NEK 400 kap. 43 — Kap. 43 dekker overstrømsvern og koordinering — ikke strømtålighetstabeller for kabler. Vern dimensjoneres etter Ib og Iz, men Iz finnes i kap. 52.
• NEK 400 kap. 41 — Kap. 41 dekker beskyttelse mot elektrisk sjokk (RCD, SELV osv.) — ikke kabelens termiske strømtålighet.
• NEK 400-7-701 — NEK 400-7-701 er våtrom — irrelevant for generelt Iz-oppslag med mindre spesielle forhold i bad soner inngår.

Huskeregel
Iz-tabell? Kap. 52 og Tillegg 52B. Kap. 43 = vern — ikke kabelstrøm.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Kapittelnavigasjon: hvor finner du Iz? Kandidaten skal kjenne 52/52B for kabel og skille fra 43 (vern), 41 (sjokk) og 7-701 (våtrom).
• Ord som avslører riktig svar: «strømtålighet Iz», «kap. 52», «Tillegg 52B» i riktig alternativ. «Kap. 43» er den klassiske feilen i distraktoren om B20/2,5 mm².
• Distraktorer som ofte lurer: Kap. 43 er #1 distraktor — «vern og kabel henger sammen» i montørens hode, men tabellen står et annet sted.
• Slik eliminerer du feil svar: Steg 1: Iz = kabel = kap. 52. Steg 2: Strikk 43 (vern). Steg 3: Strikk 41 og 7-701. Steg 4: Velg 52 / Tillegg 52B.

Teorikobling
NEK 400 — struktur og kapitteloversikt (nek-400-normer/nek-struktur)
THEORY_NEK400_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N08","sort_in_lesson":2,"question_id":"N08","micro_lesson":{"correct_answer":"NEK 400 kap. 52 / Tillegg 52B","why_correct":"Strømtålighet Iz for kabel slår du normalt opp i NEK 400 kap. 52 sammen med Tillegg 52B — der finnes tabeller for ulike tverrsnitt, isolasjonstyper og referansemetoder. Kap. 43 handler om vern, kap. 41 om beskyttelse mot elektrisk sjokk, og 7-701 om våtrom — ingen av disse erstatter tabelloppslag for Iz.","concept":"Kap. 52 i NEK 400-5 dekker valg og dimensjonering av ledningssystemer. Tillegg 52B inneholder strømtålighetstabeller (Iz) for kobberkabler med ulike forlegningsmetoder (A, B, C, D osv.). Prosessen er: velg referansemetode → slå opp grunn-Iz → derate ved behov → bruk i Iz ≥ In ≥ Ib. Kap. 43 = overstrømsvern; kap. 41 = RCD og beskyttelsestiltak.","practical":"Montøren dimensjonerer kurs med 3G2,5 mm² i plastrør i vegg. Han åpner Tillegg 52B, finner referansemetode B, leser Iz ≈ 21 A for 2,5 mm² — og velger vern med In ≤ Iz og In ≥ Ib. Slår han feil sted (kap. 43), finner han vernregler — ikke kabelens strømtålighet.","exam_trap":"«Alt om kabel i kap. 43» — mange forveksler vern (43) med kabeldimensjonering (52). Eksamen tester kapittelnavigasjon; 52/52B er fasit for Iz-tabell.","wrong_options":[{"option_text":"NEK 400 kap. 43","reason":"Kap. 43 dekker overstrømsvern og koordinering — ikke strømtålighetstabeller for kabler. Vern dimensjoneres etter Ib og Iz, men Iz finnes i kap. 52."},{"option_text":"NEK 400 kap. 41","reason":"Kap. 41 dekker beskyttelse mot elektrisk sjokk (RCD, SELV osv.) — ikke kabelens termiske strømtålighet."},{"option_text":"NEK 400-7-701","reason":"NEK 400-7-701 er våtrom — irrelevant for generelt Iz-oppslag med mindre spesielle forhold i bad soner inngår."}],"rule":"Iz-tabell? Kap. 52 og Tillegg 52B. Kap. 43 = vern — ikke kabelstrøm.","exam_strategy":{"look_for":"Kapittelnavigasjon: hvor finner du Iz? Kandidaten skal kjenne 52/52B for kabel og skille fra 43 (vern), 41 (sjokk) og 7-701 (våtrom).","keywords":"«strømtålighet Iz», «kap. 52», «Tillegg 52B» i riktig alternativ. «Kap. 43» er den klassiske feilen i distraktoren om B20/2,5 mm².","traps":"Kap. 43 er #1 distraktor — «vern og kabel henger sammen» i montørens hode, men tabellen står et annet sted.","elimination":"Steg 1: Iz = kabel = kap. 52. Steg 2: Strikk 43 (vern). Steg 3: Strikk 41 og 7-701. Steg 4: Velg 52 / Tillegg 52B."},"theory":{"lesson_slug":"nek-400-normer/nek-struktur","lesson_title":"NEK 400 — struktur og kapitteloversikt","theory_ref":"THEORY_NEK400_PHASE2.md § L2","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-struktur/N08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-struktur/N08 (N08)';
  END IF;

  -- nek-400-normer/nek-struktur/N09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kap. 54 (NEK 400-5)

Hvorfor riktig svar er riktig
Jording og beskyttelsesledere (PE) er regulert i NEK 400 kap. 54, som inngår i NEK 400-5 (utstyr og forlegning). Her finnes krav til jordleder, equipotential bonding, jordingsarrangement og dimensjonering av PE. Kap. 52 handler om ledningssystemer generelt og Iz-tabeller — kap. 41 om sjokkvern, og 400-6 om verifikasjon.

Hva konseptet betyr
Kap. 54 dekker jordingsanlegg og beskyttelsesledere: valg av jordingsform (TN, TT, IT), PEN/PE/N-ledere, jordingsmotstand og tilkobling av utstyr. PE skal føre feilstrøm ved jordfeil og holde berørbare deler på samme potensial. Dette er grunnlaget for jordfeilvern (RCD) i kap. 41. Verifikasjon av PE-kontinuitet skjer ved ferdigstillelse (NEK 400-6).

Praktisk eksempel fra elektrikerfaget
Montøren terminerer jordleder i stikkontakt og måler PE-kontinuitet med lavohm-meter før overlevering. Reglene for minimum tverrsnitt og terminering finner han i kap. 54 — ikke i Iz-tabellen i 52B. Manglende eller for tynn PE gir avslag ved kontroll selv om faseleder er riktig dimensjonert.

⚠️ Typisk eksamensfelle
Kap. 52 frister fordi «ledere» ligger der — men PE/jording har eget kapittel (54). Kap. 41 handler om RCD, ikke jordlederens dimensjonering.

Hvorfor de andre svarene er feil
• Kap. 52 — Kap. 52 dekker ledningssystemer og Iz-tabeller — PE er der, men jordingskrav og jordingsanlegg er systematisk behandlet i kap. 54.
• Kap. 41 — Kap. 41 dekker beskyttelse mot elektrisk sjokk via RCD og andre tiltak — ikke hovedreglene for jordingsanlegg og PE-dimensjonering.
• NEK 400-6 — NEK 400-6 dekker verifikasjon — du tester PE-kontinuitet der, men kravene til jording står i kap. 54.

Huskeregel
Jording og PE → kap. 54. Iz-tabell → kap. 52. Sjokkvern (RCD) → kap. 41.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Kapitteloppgave om jording/PE. Kandidaten skal plassere kap. 54 og skille fra 52 (Iz), 41 (RCD) og 400-6 (test).
• Ord som avslører riktig svar: «jording», «beskyttelsesledere», «PE», «kap. 54» i riktig alternativ. «Kap. 52» er nærmest, men feil for jordingsanlegg som tema.
• Distraktorer som ofte lurer: Kap. 52 frister fordi alt om «ledere» føles der. 400-6 frister fordi montøren tester PE — men kravene står i 54.
• Slik eliminerer du feil svar: Steg 1: PE/jording = 54. Steg 2: Strikk 52 (Iz-tabell). Steg 3: Strikk 41 (RCD). Steg 4: Strikk 400-6 (test, ikke krav). Steg 5: Velg kap. 54.

Teorikobling
NEK 400 — struktur og kapitteloversikt (nek-400-normer/nek-struktur)
THEORY_NEK400_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N09","sort_in_lesson":3,"question_id":"N09","micro_lesson":{"correct_answer":"Kap. 54 (NEK 400-5)","why_correct":"Jording og beskyttelsesledere (PE) er regulert i NEK 400 kap. 54, som inngår i NEK 400-5 (utstyr og forlegning). Her finnes krav til jordleder, equipotential bonding, jordingsarrangement og dimensjonering av PE. Kap. 52 handler om ledningssystemer generelt og Iz-tabeller — kap. 41 om sjokkvern, og 400-6 om verifikasjon.","concept":"Kap. 54 dekker jordingsanlegg og beskyttelsesledere: valg av jordingsform (TN, TT, IT), PEN/PE/N-ledere, jordingsmotstand og tilkobling av utstyr. PE skal føre feilstrøm ved jordfeil og holde berørbare deler på samme potensial. Dette er grunnlaget for jordfeilvern (RCD) i kap. 41. Verifikasjon av PE-kontinuitet skjer ved ferdigstillelse (NEK 400-6).","practical":"Montøren terminerer jordleder i stikkontakt og måler PE-kontinuitet med lavohm-meter før overlevering. Reglene for minimum tverrsnitt og terminering finner han i kap. 54 — ikke i Iz-tabellen i 52B. Manglende eller for tynn PE gir avslag ved kontroll selv om faseleder er riktig dimensjonert.","exam_trap":"Kap. 52 frister fordi «ledere» ligger der — men PE/jording har eget kapittel (54). Kap. 41 handler om RCD, ikke jordlederens dimensjonering.","wrong_options":[{"option_text":"Kap. 52","reason":"Kap. 52 dekker ledningssystemer og Iz-tabeller — PE er der, men jordingskrav og jordingsanlegg er systematisk behandlet i kap. 54."},{"option_text":"Kap. 41","reason":"Kap. 41 dekker beskyttelse mot elektrisk sjokk via RCD og andre tiltak — ikke hovedreglene for jordingsanlegg og PE-dimensjonering."},{"option_text":"NEK 400-6","reason":"NEK 400-6 dekker verifikasjon — du tester PE-kontinuitet der, men kravene til jording står i kap. 54."}],"rule":"Jording og PE → kap. 54. Iz-tabell → kap. 52. Sjokkvern (RCD) → kap. 41.","exam_strategy":{"look_for":"Kapitteloppgave om jording/PE. Kandidaten skal plassere kap. 54 og skille fra 52 (Iz), 41 (RCD) og 400-6 (test).","keywords":"«jording», «beskyttelsesledere», «PE», «kap. 54» i riktig alternativ. «Kap. 52» er nærmest, men feil for jordingsanlegg som tema.","traps":"Kap. 52 frister fordi alt om «ledere» føles der. 400-6 frister fordi montøren tester PE — men kravene står i 54.","elimination":"Steg 1: PE/jording = 54. Steg 2: Strikk 52 (Iz-tabell). Steg 3: Strikk 41 (RCD). Steg 4: Strikk 400-6 (test, ikke krav). Steg 5: Velg kap. 54."},"theory":{"lesson_slug":"nek-400-normer/nek-struktur","lesson_title":"NEK 400 — struktur og kapitteloversikt","theory_ref":"THEORY_NEK400_PHASE2.md § L2","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-struktur/N09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-struktur/N09 (N09)';
  END IF;

  -- nek-400-normer/nek-struktur/N10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Krav til ytre påvirkning (IP, fukt, UV) i NEK 400-5 kap. 512/522 — og jordfeilvern etter kap. 41

Hvorfor riktig svar er riktig
Utendørs stikk på terrasse krever mer enn riktig kabeltverrsnitt fra kap. 52. NEK 400-5 kap. 512 og 522 regulerer ytre påvirkninger — IP-grad, fukt, UV, mekanisk belastning — for utstyr og ledningssystemer. I tillegg kreves jordfeilvern etter kap. 41 og FEL § 21 for stikkontakter. Kabel alene dekker ikke det fulle kravbildet.

Hva konseptet betyr
Kap. 512 (utstyr) og 522 (ledningssystemer) i NEK 400-5 klassifiserer ytre påvirkninger og krever egnet IP, materiale og forlegning for omgivelsen. Utendørs terrasse = fukt, regn, frost, ofte RCD 30 mA. Kap. 41 spesifiserer når jordfeilvern kreves. Kap. 52 gir Iz — men IP og miljø er parallellt krav, ikke valgfritt «extra».

Praktisk eksempel fra elektrikerfaget
Montøren velger stikk med minst IP44 for terrasse, kabel merket for utendørs bruk, og monterer bak RCD 30 mA i tavle. Han har allerede funnet 2,5 mm² med Iz ≥ In — men legger til IP-sjekk og RCD før han borer. Uten dette risikerer han korrosion, fuktinntrengning og manglende sjokkvern.

⚠️ Typisk eksamensfelle
«Kun større tverrsnitt» og «IP er valgfritt utendørs» — kandidater som nettopp har lært Iz fokuserer bare på kap. 52. Terrasse krever IP + RCD; kap. 43 dekker ikke ytre påvirkning.

Hvorfor de andre svarene er feil
• Kun større tverrsnitt — IP er valgfritt utendørs — Større tverrsnitt løser overoppheting — ikke fukt, regn eller manglende jordfeilvern. IP er obligatorisk der ytre påvirkning krever det — ikke valgfritt utendørs.
• Alt utendørs står i kap. 43 — Kap. 43 handler om overstrømsvern — ikke IP-grad, UV-bestandighet eller valg av utendørs stikk.
• Terrasse er unntatt FEL fordi det er privat — Terrasse er ikke unntatt FEL — private anlegg omfattes fullt ut, inkludert utendørs stikk og RCD-krav.

Huskeregel
Utendørs: Iz fra kap. 52 + IP fra 512/522 + RCD fra kap. 41. Kabel alene er ikke nok.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montøren har Iz, men mangler miljøkrav. Kandidaten skal identifisere IP (512/522) og RCD (kap. 41) som det som mangler — ikke større kabel eller kap. 43.
• Ord som avslører riktig svar: «IP», «fukt», «UV», «512/522», «jordfeilvern», «kap. 41» i riktig alternativ. «Kun tverrsnitt» og «IP valgfritt» avslører feil.
• Distraktorer som ofte lurer: Større tverrsnitt frister etter Iz-oppgaver. Kap. 43 frister for «vern». «Privat unntatt FEL» er absurd, men velges av usikre kandidater.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet sier Iz er funnet — hva mangler? Steg 2: Strikk «kun tverrsnitt». Steg 3: Strikk kap. 43 og FEL-unntak. Steg 4: Velg IP + RCD.

Teorikobling
NEK 400 — struktur og kapitteloversikt (nek-400-normer/nek-struktur)
THEORY_NEK400_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N10","sort_in_lesson":4,"question_id":"N10","micro_lesson":{"correct_answer":"Krav til ytre påvirkning (IP, fukt, UV) i NEK 400-5 kap. 512/522 — og jordfeilvern etter kap. 41","why_correct":"Utendørs stikk på terrasse krever mer enn riktig kabeltverrsnitt fra kap. 52. NEK 400-5 kap. 512 og 522 regulerer ytre påvirkninger — IP-grad, fukt, UV, mekanisk belastning — for utstyr og ledningssystemer. I tillegg kreves jordfeilvern etter kap. 41 og FEL § 21 for stikkontakter. Kabel alene dekker ikke det fulle kravbildet.","concept":"Kap. 512 (utstyr) og 522 (ledningssystemer) i NEK 400-5 klassifiserer ytre påvirkninger og krever egnet IP, materiale og forlegning for omgivelsen. Utendørs terrasse = fukt, regn, frost, ofte RCD 30 mA. Kap. 41 spesifiserer når jordfeilvern kreves. Kap. 52 gir Iz — men IP og miljø er parallellt krav, ikke valgfritt «extra».","practical":"Montøren velger stikk med minst IP44 for terrasse, kabel merket for utendørs bruk, og monterer bak RCD 30 mA i tavle. Han har allerede funnet 2,5 mm² med Iz ≥ In — men legger til IP-sjekk og RCD før han borer. Uten dette risikerer han korrosion, fuktinntrengning og manglende sjokkvern.","exam_trap":"«Kun større tverrsnitt» og «IP er valgfritt utendørs» — kandidater som nettopp har lært Iz fokuserer bare på kap. 52. Terrasse krever IP + RCD; kap. 43 dekker ikke ytre påvirkning.","wrong_options":[{"option_text":"Kun større tverrsnitt — IP er valgfritt utendørs","reason":"Større tverrsnitt løser overoppheting — ikke fukt, regn eller manglende jordfeilvern. IP er obligatorisk der ytre påvirkning krever det — ikke valgfritt utendørs."},{"option_text":"Alt utendørs står i kap. 43","reason":"Kap. 43 handler om overstrømsvern — ikke IP-grad, UV-bestandighet eller valg av utendørs stikk."},{"option_text":"Terrasse er unntatt FEL fordi det er privat","reason":"Terrasse er ikke unntatt FEL — private anlegg omfattes fullt ut, inkludert utendørs stikk og RCD-krav."}],"rule":"Utendørs: Iz fra kap. 52 + IP fra 512/522 + RCD fra kap. 41. Kabel alene er ikke nok.","exam_strategy":{"look_for":"Scenario der montøren har Iz, men mangler miljøkrav. Kandidaten skal identifisere IP (512/522) og RCD (kap. 41) som det som mangler — ikke større kabel eller kap. 43.","keywords":"«IP», «fukt», «UV», «512/522», «jordfeilvern», «kap. 41» i riktig alternativ. «Kun tverrsnitt» og «IP valgfritt» avslører feil.","traps":"Større tverrsnitt frister etter Iz-oppgaver. Kap. 43 frister for «vern». «Privat unntatt FEL» er absurd, men velges av usikre kandidater.","elimination":"Steg 1: Spørsmålet sier Iz er funnet — hva mangler? Steg 2: Strikk «kun tverrsnitt». Steg 3: Strikk kap. 43 og FEL-unntak. Steg 4: Velg IP + RCD."},"theory":{"lesson_slug":"nek-400-normer/nek-struktur","lesson_title":"NEK 400 — struktur og kapitteloversikt","theory_ref":"THEORY_NEK400_PHASE2.md § L2","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-struktur/N10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-struktur/N10 (N10)';
  END IF;

  -- nek-400-normer/nek-struktur/N11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Verifikasjon og prøving av installasjon

Hvorfor riktig svar er riktig
NEK 400-6 dekker verifikasjon og prøving av elektriske installasjoner — altså hva som skal kontrolleres og måles ved ferdigstillelse og etter endringer. Dette kobles direkte til FEL § 12, som krever kontroll før anlegget tas i bruk. 400-6 er ikke våtrom, solceller eller nettform — det er «testboka» for installatøren.

Hva konseptet betyr
NEK 400-6 (2022) erstatter eldre betegnelser som «NEK 400-61». Den spesifiserer visuell inspeksjon, målinger (isolasjon, jordingsmotstand, RCD, loop impedance der relevant) og dokumentasjon av resultater. Verifikasjon ved ferdigstillelse er installatørens plikt etter FEL § 12 — periodisk elkontroll (NEK 405) er noe annet. Del 7-701 = våtrom; 7-712 = solceller.

Praktisk eksempel fra elektrikerfaget
Et nytt anlegg er ferdig koblet. Montøren følger NEK 400-6: visuell sjekk, isolasjonsmåling, PE-kontinuitet, RCD-test, og fyller ut målerapport som legges ved samsvarserklæringen. Uten 400-6 som referanse vet han ikke hvilke målinger som kreves — «det ser bra ut» er ikke verifikasjon.

⚠️ Typisk eksamensfelle
400-6 forveksles med våtrom (7-701) eller solceller fordi «6» og «7-xx» ligger tett i strukturen. Husk: 400-6 = verifikasjon for hele installasjonen.

Hvorfor de andre svarene er feil
• Våtrom og dusjsoner — Våtrom og dusjsoner finnes i NEK 400-7-701 — ikke i del 6 som handler om prøving og måling.
• Solcelleanlegg — Solcelleanlegg har egen delstandard (7-712) — 400-6 er generell verifikasjon, ikke solcelle-spesifikk prosjektering.
• Valg av nettform og jordingssystem — Valg av nettform og jordingssystem er kap. 54 og systemprosjektering — ikke verifikasjonsdelen 400-6.

Huskeregel
NEK 400-6 = verifikasjon og prøving. Kobles til FEL § 12 ved ferdigstillelse.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Hva dekker NEK 400-6? Ren navigasjon — skille verifikasjon (del 6) fra våtrom (7-701), sol (7-712) og jording (kap. 54).
• Ord som avslører riktig svar: «verifikasjon», «prøving», «400-6» i riktig alternativ. «Våtrom», «solcelle», «nettform» i distraktorene peker feil sted.
• Distraktorer som ofte lurer: 7-701 frister fordi «bad» er kjent. Solceller er aktuelt tema, men feil del. «400-61» er utdatert — 400-6 er 2022-betegnelsen.
• Slik eliminerer du feil svar: Steg 1: 400-6 = sjekk «verifikasjon» i spørsmålet. Steg 2: Strikk våtrom og sol. Steg 3: Strikk nettform. Steg 4: Velg verifikasjon og prøving.

Teorikobling
NEK 400 — struktur og kapitteloversikt (nek-400-normer/nek-struktur)
THEORY_NEK400_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/nek-struktur/N11","sort_in_lesson":5,"question_id":"N11","micro_lesson":{"correct_answer":"Verifikasjon og prøving av installasjon","why_correct":"NEK 400-6 dekker verifikasjon og prøving av elektriske installasjoner — altså hva som skal kontrolleres og måles ved ferdigstillelse og etter endringer. Dette kobles direkte til FEL § 12, som krever kontroll før anlegget tas i bruk. 400-6 er ikke våtrom, solceller eller nettform — det er «testboka» for installatøren.","concept":"NEK 400-6 (2022) erstatter eldre betegnelser som «NEK 400-61». Den spesifiserer visuell inspeksjon, målinger (isolasjon, jordingsmotstand, RCD, loop impedance der relevant) og dokumentasjon av resultater. Verifikasjon ved ferdigstillelse er installatørens plikt etter FEL § 12 — periodisk elkontroll (NEK 405) er noe annet. Del 7-701 = våtrom; 7-712 = solceller.","practical":"Et nytt anlegg er ferdig koblet. Montøren følger NEK 400-6: visuell sjekk, isolasjonsmåling, PE-kontinuitet, RCD-test, og fyller ut målerapport som legges ved samsvarserklæringen. Uten 400-6 som referanse vet han ikke hvilke målinger som kreves — «det ser bra ut» er ikke verifikasjon.","exam_trap":"400-6 forveksles med våtrom (7-701) eller solceller fordi «6» og «7-xx» ligger tett i strukturen. Husk: 400-6 = verifikasjon for hele installasjonen.","wrong_options":[{"option_text":"Våtrom og dusjsoner","reason":"Våtrom og dusjsoner finnes i NEK 400-7-701 — ikke i del 6 som handler om prøving og måling."},{"option_text":"Solcelleanlegg","reason":"Solcelleanlegg har egen delstandard (7-712) — 400-6 er generell verifikasjon, ikke solcelle-spesifikk prosjektering."},{"option_text":"Valg av nettform og jordingssystem","reason":"Valg av nettform og jordingssystem er kap. 54 og systemprosjektering — ikke verifikasjonsdelen 400-6."}],"rule":"NEK 400-6 = verifikasjon og prøving. Kobles til FEL § 12 ved ferdigstillelse.","exam_strategy":{"look_for":"Hva dekker NEK 400-6? Ren navigasjon — skille verifikasjon (del 6) fra våtrom (7-701), sol (7-712) og jording (kap. 54).","keywords":"«verifikasjon», «prøving», «400-6» i riktig alternativ. «Våtrom», «solcelle», «nettform» i distraktorene peker feil sted.","traps":"7-701 frister fordi «bad» er kjent. Solceller er aktuelt tema, men feil del. «400-61» er utdatert — 400-6 er 2022-betegnelsen.","elimination":"Steg 1: 400-6 = sjekk «verifikasjon» i spørsmålet. Steg 2: Strikk våtrom og sol. Steg 3: Strikk nettform. Steg 4: Velg verifikasjon og prøving."},"theory":{"lesson_slug":"nek-400-normer/nek-struktur","lesson_title":"NEK 400 — struktur og kapitteloversikt","theory_ref":"THEORY_NEK400_PHASE2.md § L2","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-struktur/N11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-struktur/N11 (N11)';
  END IF;

  -- nek-400-normer/nek-struktur/N12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Lading av elbil finnes i NEK 400-7-722 — 7-701 gjelder våtrom

Hvorfor riktig svar er riktig
Lading av elbil i carport reguleres av NEK 400-7-722 — ikke 7-701. Del 7-701 gjelder våtrom (bad og dusj). I NEK 400:2022 ble elbillading omnummerert til 722, som erstatter eldre forveksling der våtrom hadde andre nummer. Montøren må slå opp riktig delstandard for ladeboks, kabel, RCD og beskyttelse.

Hva konseptet betyr
NEK 400 del 7 dekker spesielle installasjoner med egne krav utover hovednormen. 7-701: våtromsoner, IP, bonding. 7-722: elbillading — mode, kabeldimensjon, RCD-type, overspenningsvern og kommunikasjon. Produktmanual alene dekker ikke hele installasjonen; normen + FEL gjelder. Carport er ikke unntatt NEK 400.

Praktisk eksempel fra elektrikerfaget
Montøren skal sette opp 11 kW ladeboks i carport. Han åpner NEK 400-7-722 for krav til dedikert kurs, RCD (typisk Type A eller B avhengig av lader), kabeldimensjon og markering. Slår han opp 7-701, finner han dusjsoner — helt feil produkt- og vernvalg.

⚠️ Typisk eksamensfelle
701 vs 722 — eldre lærebøker og muntlig overlevering sier ofte feil nummer. På ELE3030 med 2022: 701 = bad, 722 = elbil. «7-701 dekker begge» er aktivt feil.

Hvorfor de andre svarene er feil
• Lading krever ingen norm — kun produktmanual — Elbillading krever norm — NEK 400-7-722 og FEL. Produktmanual er supplement, ikke erstatning for installasjonskrav.
• 7-701 dekker både bad og elbil — 7-701 dekker våtrom — ikke elbillading. Bad og ladeboks har helt ulike risikoprofiler og krav.
• Carport er unntatt NEK 400 — Carport er en del av installasjonen og omfattes fullt av NEK 400 — ingen generelt unntak for «utendørs carport».

Huskeregel
Elbillading → 7-722. Våtrom → 7-701. Ikke bytt om i 2022-strukturen.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: feil delstandard for elbillading. Kandidaten skal korrigere 7-701 → 7-722 og avvise «kun manual» og «carport unntatt».
• Ord som avslører riktig svar: «ladeboks», «elbil», «7-722» i riktig alternativ. «7-701» i spørsmålet er feilen montøren gjorde — fasit peker på 722.
• Distraktorer som ofte lurer: 7-701 i oppgaveteksten frister til å velge C («dekker begge»). «Kun produktmanual» appellerer til plug-and-play-ladere.
• Slik eliminerer du feil svar: Steg 1: Elbil = 722, ikke 701. Steg 2: Strikk «kun manual». Steg 3: Strikk «701 dekker begge». Steg 4: Strikk carport-unntak. Steg 5: Velg 7-722.

Teorikobling
NEK 400 — struktur og kapitteloversikt (nek-400-normer/nek-struktur)
THEORY_NEK400_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-struktur/N12","sort_in_lesson":6,"question_id":"N12","micro_lesson":{"correct_answer":"Lading av elbil finnes i NEK 400-7-722 — 7-701 gjelder våtrom","why_correct":"Lading av elbil i carport reguleres av NEK 400-7-722 — ikke 7-701. Del 7-701 gjelder våtrom (bad og dusj). I NEK 400:2022 ble elbillading omnummerert til 722, som erstatter eldre forveksling der våtrom hadde andre nummer. Montøren må slå opp riktig delstandard for ladeboks, kabel, RCD og beskyttelse.","concept":"NEK 400 del 7 dekker spesielle installasjoner med egne krav utover hovednormen. 7-701: våtromsoner, IP, bonding. 7-722: elbillading — mode, kabeldimensjon, RCD-type, overspenningsvern og kommunikasjon. Produktmanual alene dekker ikke hele installasjonen; normen + FEL gjelder. Carport er ikke unntatt NEK 400.","practical":"Montøren skal sette opp 11 kW ladeboks i carport. Han åpner NEK 400-7-722 for krav til dedikert kurs, RCD (typisk Type A eller B avhengig av lader), kabeldimensjon og markering. Slår han opp 7-701, finner han dusjsoner — helt feil produkt- og vernvalg.","exam_trap":"701 vs 722 — eldre lærebøker og muntlig overlevering sier ofte feil nummer. På ELE3030 med 2022: 701 = bad, 722 = elbil. «7-701 dekker begge» er aktivt feil.","wrong_options":[{"option_text":"Lading krever ingen norm — kun produktmanual","reason":"Elbillading krever norm — NEK 400-7-722 og FEL. Produktmanual er supplement, ikke erstatning for installasjonskrav."},{"option_text":"7-701 dekker både bad og elbil","reason":"7-701 dekker våtrom — ikke elbillading. Bad og ladeboks har helt ulike risikoprofiler og krav."},{"option_text":"Carport er unntatt NEK 400","reason":"Carport er en del av installasjonen og omfattes fullt av NEK 400 — ingen generelt unntak for «utendørs carport»."}],"rule":"Elbillading → 7-722. Våtrom → 7-701. Ikke bytt om i 2022-strukturen.","exam_strategy":{"look_for":"Scenario: feil delstandard for elbillading. Kandidaten skal korrigere 7-701 → 7-722 og avvise «kun manual» og «carport unntatt».","keywords":"«ladeboks», «elbil», «7-722» i riktig alternativ. «7-701» i spørsmålet er feilen montøren gjorde — fasit peker på 722.","traps":"7-701 i oppgaveteksten frister til å velge C («dekker begge»). «Kun produktmanual» appellerer til plug-and-play-ladere.","elimination":"Steg 1: Elbil = 722, ikke 701. Steg 2: Strikk «kun manual». Steg 3: Strikk «701 dekker begge». Steg 4: Strikk carport-unntak. Steg 5: Velg 7-722."},"theory":{"lesson_slug":"nek-400-normer/nek-struktur","lesson_title":"NEK 400 — struktur og kapitteloversikt","theory_ref":"THEORY_NEK400_PHASE2.md § L2","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-struktur/N12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-struktur/N12 (N12)';
  END IF;

  -- nek-400-normer/normkrav-praksis/N13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: FEL § 12

Hvorfor riktig svar er riktig
FEL § 12 krever at elektriske anlegg kontrolleres og prøves før de tas i bruk — og at det utstedes samsvarserklæring med dokumentasjon. Dette er det juridiske grunnlaget for verifikasjon ved ferdigstillelse og endring. § 9 handler om ansvar (hvem), § 10 om NEK som metode, og § 27 om spenningsfall — ikke selve kontrollplikten.

Hva konseptet betyr
§ 12 stiller krav til kontroll, prøving og erklæring ved nytt anlegg og ved endringer. NEK 400-6 supplerer med teknisk innhold for hva som skal testes. Samsvarserklæringen attesterer at anlegget er kontrollert i henhold til regelverket. § 9 definerer hvem som har ansvar for etterlevelse og vedlikehold — eier, prosjekterende, utførende — men ikke detaljene i kontrollplikten.

Praktisk eksempel fra elektrikerfaget
Nytt boliganlegg er ferdig. Den utførende firmaet må gjennomføre målinger etter NEK 400-6 og utstede samsvarserklæring før eier tar anlegget i bruk. Uten § 12-oppfyllelse er anlegget juridisk ikke klart — uansett at «strømmen går».

⚠️ Typisk eksamensfelle
§ 9 og § 12 forveksles konstant — § 9 = ansvar, § 12 = kontroll/prøving. § 10 frister fordi NEK nevnes ofte sammen med verifikasjon.

Hvorfor de andre svarene er feil
• FEL § 9 — § 9 handler om ansvar — hvem forskriften retter seg mot og hvem som skal sørge for etterlevelse. Verifikasjonskravet står i § 12.
• FEL § 10 — § 10 knytter NEK 400 som metode — den sier ikke at kontroll skal utføres før bruk; det er § 12.
• FEL § 27 — § 27 regulerer spenningsfall i forbrukerens anlegg — ikke kontroll og prøving ved ferdigstillelse.

Huskeregel
§ 9 = ansvar (hvem). § 12 = kontroll og prøving (hva må gjøres). Ikke bytt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: FEL-paragrafoppgave: hvilken paragraf krever kontroll før bruk? Skille § 12 (kontroll) fra § 9 (ansvar), § 10 (NEK-metode), § 27 (spenningsfall).
• Ord som avslører riktig svar: «kontroll og prøving», «før nytt anlegg tas i bruk» → § 12. «Ansvar» peker feil mot § 9.
• Distraktorer som ofte lurer: § 9 er #1 distraktor — «ansvar for kontroll» høres riktig ut, men paragrafen definerer roller, ikke kontrollinnholdet.
• Slik eliminerer du feil svar: Steg 1: «Kontroll før bruk» = § 12. Steg 2: Strikk § 9 (ansvar). Steg 3: Strikk § 10 og § 27. Steg 4: Velg § 12.

Teorikobling
Normkrav i praksis — hva er obligatorisk? (nek-400-normer/normkrav-praksis)
THEORY_NEK400_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N13","sort_in_lesson":1,"question_id":"N13","micro_lesson":{"correct_answer":"FEL § 12","why_correct":"FEL § 12 krever at elektriske anlegg kontrolleres og prøves før de tas i bruk — og at det utstedes samsvarserklæring med dokumentasjon. Dette er det juridiske grunnlaget for verifikasjon ved ferdigstillelse og endring. § 9 handler om ansvar (hvem), § 10 om NEK som metode, og § 27 om spenningsfall — ikke selve kontrollplikten.","concept":"§ 12 stiller krav til kontroll, prøving og erklæring ved nytt anlegg og ved endringer. NEK 400-6 supplerer med teknisk innhold for hva som skal testes. Samsvarserklæringen attesterer at anlegget er kontrollert i henhold til regelverket. § 9 definerer hvem som har ansvar for etterlevelse og vedlikehold — eier, prosjekterende, utførende — men ikke detaljene i kontrollplikten.","practical":"Nytt boliganlegg er ferdig. Den utførende firmaet må gjennomføre målinger etter NEK 400-6 og utstede samsvarserklæring før eier tar anlegget i bruk. Uten § 12-oppfyllelse er anlegget juridisk ikke klart — uansett at «strømmen går».","exam_trap":"§ 9 og § 12 forveksles konstant — § 9 = ansvar, § 12 = kontroll/prøving. § 10 frister fordi NEK nevnes ofte sammen med verifikasjon.","wrong_options":[{"option_text":"FEL § 9","reason":"§ 9 handler om ansvar — hvem forskriften retter seg mot og hvem som skal sørge for etterlevelse. Verifikasjonskravet står i § 12."},{"option_text":"FEL § 10","reason":"§ 10 knytter NEK 400 som metode — den sier ikke at kontroll skal utføres før bruk; det er § 12."},{"option_text":"FEL § 27","reason":"§ 27 regulerer spenningsfall i forbrukerens anlegg — ikke kontroll og prøving ved ferdigstillelse."}],"rule":"§ 9 = ansvar (hvem). § 12 = kontroll og prøving (hva må gjøres). Ikke bytt.","exam_strategy":{"look_for":"FEL-paragrafoppgave: hvilken paragraf krever kontroll før bruk? Skille § 12 (kontroll) fra § 9 (ansvar), § 10 (NEK-metode), § 27 (spenningsfall).","keywords":"«kontroll og prøving», «før nytt anlegg tas i bruk» → § 12. «Ansvar» peker feil mot § 9.","traps":"§ 9 er #1 distraktor — «ansvar for kontroll» høres riktig ut, men paragrafen definerer roller, ikke kontrollinnholdet.","elimination":"Steg 1: «Kontroll før bruk» = § 12. Steg 2: Strikk § 9 (ansvar). Steg 3: Strikk § 10 og § 27. Steg 4: Velg § 12."},"theory":{"lesson_slug":"nek-400-normer/normkrav-praksis","lesson_title":"Normkrav i praksis — hva er obligatorisk?","theory_ref":"THEORY_NEK400_PHASE2.md § L3","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/normkrav-praksis/N13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/normkrav-praksis/N13 (N13)';
  END IF;

  -- nek-400-normer/normkrav-praksis/N14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ansvar — hvem forskriften retter seg mot (eier, prosjekterende, utførende)

Hvorfor riktig svar er riktig
FEL § 9 handler primært om ansvar — hvem forskriften retter seg mot, og hvem som skal sørge for at kravene etterleves og at anlegget vedlikeholdes forsvarlig. Det definerer roller for eier, bruker, prosjekterende og utførende. Verifikasjon, isolasjonsmåling og spenningsfall har egne paragrafer (§ 12, § 27 osv.).

Hva konseptet betyr
§ 9 er «ansvarsparagraffen» i FEL: eier har hovedansvar for anlegget, utførende har ansvar for arbeid utført etter regelverket, prosjekterende for prosjekteringsgrunnlag. Den sier ikke hvilke målinger som skal gjøres — det kommer i § 12 med NEK 400-6. Dispensasjon fra NEK 400 følger § 10-regler, ikke § 9.

Praktisk eksempel fra elektrikerfaget
Ved tvist etter brann i el-anlegg spør tilsyn «hvem hadde ansvar for vedlikehold?» — det er § 9-spørsmål. Montøren som utførte arbeid har ansvar for at jobben var forskriftsmessig; eier har ansvar for anlegget over tid. Målekrav ved ferdigstillelse finnes i § 12 — ikke § 9.

⚠️ Typisk eksamensfelle
§ 9 vs § 12 — kandidater velger § 12 når spørsmålet handler om ansvar, eller § 9 når det handler om kontroll. Les nøyaktig: «ansvar» = § 9, «kontroll/prøving» = § 12.

Hvorfor de andre svarene er feil
• Krav til isolasjonsmåling ved ferdigstillelse — Krav til isolasjonsmåling ved ferdigstillelse følger § 12 og NEK 400-6 — ikke § 9 som handler om hvem som har ansvar.
• Tillatt spenningsfall i forbrukerens anlegg — Spenningsfall er regulert i FEL § 27 med NEK 400-beregning — det er et teknisk krav, ikke ansvarsfordeling.
• Dispensasjon fra NEK 400 — Dispensasjon fra NEK 400 følger § 10 (avvik med dokumentert sikkerhet) — § 9 definerer ikke dispensasjonsprosedyre.

Huskeregel
§ 9 = hvem har ansvar. § 12 = kontroll. § 27 = spenningsfall. Les paragrafen spørsmålet peker på.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Hva handler § 9 om? Kandidaten skal identifisere ansvar/roller og skille fra § 12 (kontroll), § 27 (spenningsfall) og § 10 (NEK/avvik).
• Ord som avslører riktig svar: «ansvar», «eier, prosjekterende, utførende» i riktig alternativ. «Isolasjonsmåling» og «spenningsfall» peker til andre paragrafer.
• Distraktorer som ofte lurer: § 12 frister fordi verifikasjon er «viktigere» i montørens hverdag. § 27 frister ved dimensjoneringsoppgaver.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet sier «primært om» — finn hovedtema. Steg 2: «Ansvar» → § 9. Steg 3: Strikk måling (§ 12), spenningsfall (§ 27), dispensasjon (§ 10). Steg 4: Velg ansvar.

Teorikobling
Normkrav i praksis — hva er obligatorisk? (nek-400-normer/normkrav-praksis)
THEORY_NEK400_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N14","sort_in_lesson":2,"question_id":"N14","micro_lesson":{"correct_answer":"Ansvar — hvem forskriften retter seg mot (eier, prosjekterende, utførende)","why_correct":"FEL § 9 handler primært om ansvar — hvem forskriften retter seg mot, og hvem som skal sørge for at kravene etterleves og at anlegget vedlikeholdes forsvarlig. Det definerer roller for eier, bruker, prosjekterende og utførende. Verifikasjon, isolasjonsmåling og spenningsfall har egne paragrafer (§ 12, § 27 osv.).","concept":"§ 9 er «ansvarsparagraffen» i FEL: eier har hovedansvar for anlegget, utførende har ansvar for arbeid utført etter regelverket, prosjekterende for prosjekteringsgrunnlag. Den sier ikke hvilke målinger som skal gjøres — det kommer i § 12 med NEK 400-6. Dispensasjon fra NEK 400 følger § 10-regler, ikke § 9.","practical":"Ved tvist etter brann i el-anlegg spør tilsyn «hvem hadde ansvar for vedlikehold?» — det er § 9-spørsmål. Montøren som utførte arbeid har ansvar for at jobben var forskriftsmessig; eier har ansvar for anlegget over tid. Målekrav ved ferdigstillelse finnes i § 12 — ikke § 9.","exam_trap":"§ 9 vs § 12 — kandidater velger § 12 når spørsmålet handler om ansvar, eller § 9 når det handler om kontroll. Les nøyaktig: «ansvar» = § 9, «kontroll/prøving» = § 12.","wrong_options":[{"option_text":"Krav til isolasjonsmåling ved ferdigstillelse","reason":"Krav til isolasjonsmåling ved ferdigstillelse følger § 12 og NEK 400-6 — ikke § 9 som handler om hvem som har ansvar."},{"option_text":"Tillatt spenningsfall i forbrukerens anlegg","reason":"Spenningsfall er regulert i FEL § 27 med NEK 400-beregning — det er et teknisk krav, ikke ansvarsfordeling."},{"option_text":"Dispensasjon fra NEK 400","reason":"Dispensasjon fra NEK 400 følger § 10 (avvik med dokumentert sikkerhet) — § 9 definerer ikke dispensasjonsprosedyre."}],"rule":"§ 9 = hvem har ansvar. § 12 = kontroll. § 27 = spenningsfall. Les paragrafen spørsmålet peker på.","exam_strategy":{"look_for":"Hva handler § 9 om? Kandidaten skal identifisere ansvar/roller og skille fra § 12 (kontroll), § 27 (spenningsfall) og § 10 (NEK/avvik).","keywords":"«ansvar», «eier, prosjekterende, utførende» i riktig alternativ. «Isolasjonsmåling» og «spenningsfall» peker til andre paragrafer.","traps":"§ 12 frister fordi verifikasjon er «viktigere» i montørens hverdag. § 27 frister ved dimensjoneringsoppgaver.","elimination":"Steg 1: Spørsmålet sier «primært om» — finn hovedtema. Steg 2: «Ansvar» → § 9. Steg 3: Strikk måling (§ 12), spenningsfall (§ 27), dispensasjon (§ 10). Steg 4: Velg ansvar."},"theory":{"lesson_slug":"nek-400-normer/normkrav-praksis","lesson_title":"Normkrav i praksis — hva er obligatorisk?","theory_ref":"THEORY_NEK400_PHASE2.md § L3","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/normkrav-praksis/N14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/normkrav-praksis/N14 (N14)';
  END IF;

  -- nek-400-normer/normkrav-praksis/N15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Anbefaling — avvik kan være mulig med begrunnelse; eksamen tester ofte minimum = «skal»

Hvorfor riktig svar er riktig
I NEK 400-tekst betyr «bør» en anbefaling — god praksis som avviker fra, men avvik er mulig med faglig begrunnelse. «Skal» er obligatorisk minimum i normen og det eksamen primært tester. Kandidaten må skille presist: oppfyller du alle «skal»-krav, er du minimum innenfor; «bør» er ofte ekstra sikkerhet eller best practice.

Hva konseptet betyr
NEK 400 bruker normativ språk etter NS-EN praksis: «skal» = krav (obligatorisk for samsvar med normen), «bør» = anbefaling (sterkt ønsket, avvik mulig), «kan» = tillatt alternativ. I FEL er «skal» juridisk bindende. På ELE3030: når oppgaven spør hva som er obligatorisk, leter du etter «skal» — ikke «bør».

Praktisk eksempel fra elektrikerfaget
Normen sier du «bør» merke kurser tydeligere enn minimum — montøren gjør det fordi det er god praksis, selv om «skal»-kravet er enklere. Ved tvil i prosjektering velger montøren alltid «skal»-nivået for å være sikker på samsvar. Eksaminator tester om du kjenner skillet — ikke om du kjenner hver «bør»-setning utenat.

⚠️ Typisk eksamensfelle
«Bør» tolkes som juridisk plikt — kandidater tror anbefaling er lov. Motsatt: noen tror «bør» betyr forbudt. Riktig: anbefaling med mulig begrunnet avvik.

Hvorfor de andre svarene er feil
• Det samme som juridisk plikt i FEL — «Bør» i NEK er ikke det samme som «skal» i FEL. Normens «skal» er obligatorisk for normen; FELs «skal» er juridisk — «bør» er svakere enn begge.
• Forbudt praksis — «Bør» er ikke forbudt praksis — det er anbefalt praksis. Forbudt ville vært formulert som «skal ikke» eller « må ikke».
• Kun relevant for høyspenning — «Bør» og «skal» gjelder i hele NEK 400 for lavspenning — ikke bare høyspenning.

Huskeregel
NEK: «skal» = krav. «bør» = anbefaling. Eksamen tester minimum — følg «skal».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Språkoppgave om normativt språk i NEK 400. Kandidaten skal definere «bør» og skille fra «skal» (obligatorisk) og FEL (juridisk).
• Ord som avslører riktig svar: «bør», «anbefaling», «skal» som kontrast i riktig alternativ. «Juridisk plikt» og «forbudt» i distraktorene er feiltolkninger.
• Distraktorer som ofte lurer: «Samme som FEL» frister fordi alt «høres bindende» ut. «Forbudt» er motsatt feil. «Kun høyspenning» er irrelevant avgrensning.
• Slik eliminerer du feil svar: Steg 1: Definer «bør» = anbefaling. Steg 2: Strikk «juridisk plikt» og «forbudt». Steg 3: Strikk «kun høyspenning». Steg 4: Velg anbefaling med mulig avvik.

Teorikobling
Normkrav i praksis — hva er obligatorisk? (nek-400-normer/normkrav-praksis)
THEORY_NEK400_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N15","sort_in_lesson":3,"question_id":"N15","micro_lesson":{"correct_answer":"Anbefaling — avvik kan være mulig med begrunnelse; eksamen tester ofte minimum = «skal»","why_correct":"I NEK 400-tekst betyr «bør» en anbefaling — god praksis som avviker fra, men avvik er mulig med faglig begrunnelse. «Skal» er obligatorisk minimum i normen og det eksamen primært tester. Kandidaten må skille presist: oppfyller du alle «skal»-krav, er du minimum innenfor; «bør» er ofte ekstra sikkerhet eller best practice.","concept":"NEK 400 bruker normativ språk etter NS-EN praksis: «skal» = krav (obligatorisk for samsvar med normen), «bør» = anbefaling (sterkt ønsket, avvik mulig), «kan» = tillatt alternativ. I FEL er «skal» juridisk bindende. På ELE3030: når oppgaven spør hva som er obligatorisk, leter du etter «skal» — ikke «bør».","practical":"Normen sier du «bør» merke kurser tydeligere enn minimum — montøren gjør det fordi det er god praksis, selv om «skal»-kravet er enklere. Ved tvil i prosjektering velger montøren alltid «skal»-nivået for å være sikker på samsvar. Eksaminator tester om du kjenner skillet — ikke om du kjenner hver «bør»-setning utenat.","exam_trap":"«Bør» tolkes som juridisk plikt — kandidater tror anbefaling er lov. Motsatt: noen tror «bør» betyr forbudt. Riktig: anbefaling med mulig begrunnet avvik.","wrong_options":[{"option_text":"Det samme som juridisk plikt i FEL","reason":"«Bør» i NEK er ikke det samme som «skal» i FEL. Normens «skal» er obligatorisk for normen; FELs «skal» er juridisk — «bør» er svakere enn begge."},{"option_text":"Forbudt praksis","reason":"«Bør» er ikke forbudt praksis — det er anbefalt praksis. Forbudt ville vært formulert som «skal ikke» eller « må ikke»."},{"option_text":"Kun relevant for høyspenning","reason":"«Bør» og «skal» gjelder i hele NEK 400 for lavspenning — ikke bare høyspenning."}],"rule":"NEK: «skal» = krav. «bør» = anbefaling. Eksamen tester minimum — følg «skal».","exam_strategy":{"look_for":"Språkoppgave om normativt språk i NEK 400. Kandidaten skal definere «bør» og skille fra «skal» (obligatorisk) og FEL (juridisk).","keywords":"«bør», «anbefaling», «skal» som kontrast i riktig alternativ. «Juridisk plikt» og «forbudt» i distraktorene er feiltolkninger.","traps":"«Samme som FEL» frister fordi alt «høres bindende» ut. «Forbudt» er motsatt feil. «Kun høyspenning» er irrelevant avgrensning.","elimination":"Steg 1: Definer «bør» = anbefaling. Steg 2: Strikk «juridisk plikt» og «forbudt». Steg 3: Strikk «kun høyspenning». Steg 4: Velg anbefaling med mulig avvik."},"theory":{"lesson_slug":"nek-400-normer/normkrav-praksis","lesson_title":"Normkrav i praksis — hva er obligatorisk?","theory_ref":"THEORY_NEK400_PHASE2.md § L3","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/normkrav-praksis/N15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/normkrav-praksis/N15 (N15)';
  END IF;

  -- nek-400-normer/normkrav-praksis/N16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Måling (isolasjon, PE-kontinuitet, RCD-funksjon), oppdatert dokumentasjon og samsvarserklæring etter FEL § 12

Hvorfor riktig svar er riktig
Før overlevering av nytt bad krever FEL § 12 kontroll og prøving — isolasjon, PE-kontinuitet, RCD-funksjon og annet etter NEK 400-6. Det skal utstedes samsvarserklæring og oppdateres dokumentasjon (kursfortegnelse, risiko vurdert). At RCD har testknapp og «ser bra ut» er ingen erstatning for målinger og formell erklæring.

Hva konseptet betyr
Verifikasjon ved ferdigstillelse er en plikt, ikke valgfri kvalitetssjekk. NEK 400-6 spesifiserer testmetoder og akseptkriterier. Samsvarserklæring attesterer at anlegget er kontrollert — den går til eier. Internkontrollskjema i bedriften er supplement for arbeidsgiver, men erstatter ikke § 12-leveransen til eier.

Praktisk eksempel fra elektrikerfaget
Montøren fullfører bad med nye kurser, RCD og downlights. Han måler isolasjon mellom fase og jord, sjekker PE kontinuitet til alle punkter, trykker RCD-testknapp og dokumenterer utløsningstid. Deretter fyller han samsvarserklæring og oppdaterer kursfortegnelse i sikringsskapet — før kunden tar badet i bruk.

⚠️ Typisk eksamensfelle
«RCD har testknapp — da er vi ferdige» er klassisk. Testknapp er ikke full verifikasjon. «Internkontrollskjema erstatter erklæring» forveksler bedrift og eier.

Hvorfor de andre svarene er feil
• Kun muntlig bekreftelse til kunde — Muntlig bekreftelse til kunde oppfyller ikke FEL § 12. Skriftlig samsvarserklæring og måleresultater kreves.
• Ingenting — nytt utstyr trenger ikke verifikasjon — Nytt utstyr og nye kurser krever verifikasjon — «nytt trenger ikke kontroll» er direkte feil.
• Kun internkontrollskjema i bedriften — ikke til eier — Internkontrollskjema dokumenterer bedriftens prosess internt — eier skal ha samsvarserklæring og relevant dokumentasjon etter § 12.

Huskeregel
Ferdig bad? § 12: måle, dokumentere, samsvarserklæring. «Ser bra ut» + testknapp er ikke nok.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: montøren vil avslutte uten måling. Kandidaten skal velge § 12-krav (måling, dokumentasjon, samsvarserklæring) — ikke muntlig OK eller kun internkontroll.
• Ord som avslører riktig svar: «måling», «isolasjon», «PE-kontinuitet», «RCD-funksjon», «samsvarserklæring», «§ 12» i riktig alternativ.
• Distraktorer som ofte lurer: RCD testknapp frister — den er én test, ikke full pakke. Internkontroll vs samsvarserklæring forveksles ofte.
• Slik eliminerer du feil svar: Steg 1: «Ser bra ut» = feil — finn måling. Steg 2: Strikk muntlig og «trenger ikke verifikasjon». Steg 3: Strikk kun internkontroll. Steg 4: Velg § 12-pakken.

Teorikobling
Normkrav i praksis — hva er obligatorisk? (nek-400-normer/normkrav-praksis)
THEORY_NEK400_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N16","sort_in_lesson":4,"question_id":"N16","micro_lesson":{"correct_answer":"Måling (isolasjon, PE-kontinuitet, RCD-funksjon), oppdatert dokumentasjon og samsvarserklæring etter FEL § 12","why_correct":"Før overlevering av nytt bad krever FEL § 12 kontroll og prøving — isolasjon, PE-kontinuitet, RCD-funksjon og annet etter NEK 400-6. Det skal utstedes samsvarserklæring og oppdateres dokumentasjon (kursfortegnelse, risiko vurdert). At RCD har testknapp og «ser bra ut» er ingen erstatning for målinger og formell erklæring.","concept":"Verifikasjon ved ferdigstillelse er en plikt, ikke valgfri kvalitetssjekk. NEK 400-6 spesifiserer testmetoder og akseptkriterier. Samsvarserklæring attesterer at anlegget er kontrollert — den går til eier. Internkontrollskjema i bedriften er supplement for arbeidsgiver, men erstatter ikke § 12-leveransen til eier.","practical":"Montøren fullfører bad med nye kurser, RCD og downlights. Han måler isolasjon mellom fase og jord, sjekker PE kontinuitet til alle punkter, trykker RCD-testknapp og dokumenterer utløsningstid. Deretter fyller han samsvarserklæring og oppdaterer kursfortegnelse i sikringsskapet — før kunden tar badet i bruk.","exam_trap":"«RCD har testknapp — da er vi ferdige» er klassisk. Testknapp er ikke full verifikasjon. «Internkontrollskjema erstatter erklæring» forveksler bedrift og eier.","wrong_options":[{"option_text":"Kun muntlig bekreftelse til kunde","reason":"Muntlig bekreftelse til kunde oppfyller ikke FEL § 12. Skriftlig samsvarserklæring og måleresultater kreves."},{"option_text":"Ingenting — nytt utstyr trenger ikke verifikasjon","reason":"Nytt utstyr og nye kurser krever verifikasjon — «nytt trenger ikke kontroll» er direkte feil."},{"option_text":"Kun internkontrollskjema i bedriften — ikke til eier","reason":"Internkontrollskjema dokumenterer bedriftens prosess internt — eier skal ha samsvarserklæring og relevant dokumentasjon etter § 12."}],"rule":"Ferdig bad? § 12: måle, dokumentere, samsvarserklæring. «Ser bra ut» + testknapp er ikke nok.","exam_strategy":{"look_for":"Scenario: montøren vil avslutte uten måling. Kandidaten skal velge § 12-krav (måling, dokumentasjon, samsvarserklæring) — ikke muntlig OK eller kun internkontroll.","keywords":"«måling», «isolasjon», «PE-kontinuitet», «RCD-funksjon», «samsvarserklæring», «§ 12» i riktig alternativ.","traps":"RCD testknapp frister — den er én test, ikke full pakke. Internkontroll vs samsvarserklæring forveksles ofte.","elimination":"Steg 1: «Ser bra ut» = feil — finn måling. Steg 2: Strikk muntlig og «trenger ikke verifikasjon». Steg 3: Strikk kun internkontroll. Steg 4: Velg § 12-pakken."},"theory":{"lesson_slug":"nek-400-normer/normkrav-praksis","lesson_title":"Normkrav i praksis — hva er obligatorisk?","theory_ref":"THEORY_NEK400_PHASE2.md § L3","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/normkrav-praksis/N16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/normkrav-praksis/N16 (N16)';
  END IF;

  -- nek-400-normer/normkrav-praksis/N17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ferdigstillelse: FEL § 12 og NEK 400-6 · Periodisk kontroll: NEK 405 (eiers ansvar over tid)

Hvorfor riktig svar er riktig
Verifikasjon ved ferdigstillelse følger FEL § 12 og NEK 400-6 — utføres av installatør ved nytt anlegg eller endring, med samsvarserklæring. Periodisk elkontroll følger NEK 405 og er eiers ansvar over tid for eksisterende anlegg. Det er ulikt tidspunkt, formål, ansvarlig part og dokumentasjon — ikke samme kontroll to ganger.

Hva konseptet betyr
Ferdigstillelse/endring: installatør verifiserer at nytt arbeid oppfyller regelverket (§ 12 + 400-6). Periodisk kontroll: eier (eller engasjert kontrollør) vurderer om eksisterende anlegg fortsatt er forsvarlig (NEK 405) — typisk ved eierskapsskifte, leie, eller jevnlig i næring. NEK 405 erstatter ikke samsvarserklæring; den kommer senere i anleggets livsløp.

Praktisk eksempel fra elektrikerfaget
Montøren leverer nytt anlegg med samsvarserklæring og målerapport (§ 12). Ti år senere selger eier huset — kjøper ber om elkontroll etter NEK 405. Det er eiers løpende ansvar, ikke installatørens opprinnelige leveranse. To ulike dokumenter, to ulike tidspunkter.

⚠️ Typisk eksamensfelle
«Elkontroll erstatter samsvarserklæring» — mange tror periodisk kontroll «tar over». Verifikasjon ved ferdigstillelse kan ikke hoppes over fordi «bolig får elkontroll ved salg senere».

Hvorfor de andre svarene er feil
• Det er samme dokument og samme frekvens — Det er ikke samme dokument eller frekvens — samsvarserklæring ved ferdigstillelse vs elkontrollrapport periodisk.
• Elkontroll erstatter samsvarserklæring — Elkontroll erstatter ikke samsvarserklæring — den supplerer over anleggets levetid. Begge kan være nødvendige, men til ulike tidspunkter.
• Verifikasjon er kun for industri — bolig er unntatt — Verifikasjon gjelder alle anlegg inkludert bolig — ikke «kun industri».

Huskeregel
Ferdigstillelse: § 12 + NEK 400-6. Periodisk: NEK 405 (eier). Ikke bytt om.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Skill mellom ferdigstillelse og periodisk kontroll. Kandidaten skal pare § 12/400-6 med installatør og NEK 405 med eier over tid.
• Ord som avslører riktig svar: «ferdigstillelse», «§ 12», «400-6» vs «periodisk», «NEK 405», «eiers ansvar» i riktig alternativ.
• Distraktorer som ofte lurer: «Samme dokument» og «elkontroll erstatter erklæring» er vanlige feil. «Kun industri» avviser bolig unødvendig.
• Slik eliminerer du feil svar: Steg 1: To tidspunkter — nytt vs eksisterende. Steg 2: Strikk «samme dokument». Steg 3: Strikk «erstatter». Steg 4: Velg § 12/400-6 vs NEK 405.

Teorikobling
Normkrav i praksis — hva er obligatorisk? (nek-400-normer/normkrav-praksis)
THEORY_NEK400_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N17","sort_in_lesson":5,"question_id":"N17","micro_lesson":{"correct_answer":"Ferdigstillelse: FEL § 12 og NEK 400-6 · Periodisk kontroll: NEK 405 (eiers ansvar over tid)","why_correct":"Verifikasjon ved ferdigstillelse følger FEL § 12 og NEK 400-6 — utføres av installatør ved nytt anlegg eller endring, med samsvarserklæring. Periodisk elkontroll følger NEK 405 og er eiers ansvar over tid for eksisterende anlegg. Det er ulikt tidspunkt, formål, ansvarlig part og dokumentasjon — ikke samme kontroll to ganger.","concept":"Ferdigstillelse/endring: installatør verifiserer at nytt arbeid oppfyller regelverket (§ 12 + 400-6). Periodisk kontroll: eier (eller engasjert kontrollør) vurderer om eksisterende anlegg fortsatt er forsvarlig (NEK 405) — typisk ved eierskapsskifte, leie, eller jevnlig i næring. NEK 405 erstatter ikke samsvarserklæring; den kommer senere i anleggets livsløp.","practical":"Montøren leverer nytt anlegg med samsvarserklæring og målerapport (§ 12). Ti år senere selger eier huset — kjøper ber om elkontroll etter NEK 405. Det er eiers løpende ansvar, ikke installatørens opprinnelige leveranse. To ulike dokumenter, to ulike tidspunkter.","exam_trap":"«Elkontroll erstatter samsvarserklæring» — mange tror periodisk kontroll «tar over». Verifikasjon ved ferdigstillelse kan ikke hoppes over fordi «bolig får elkontroll ved salg senere».","wrong_options":[{"option_text":"Det er samme dokument og samme frekvens","reason":"Det er ikke samme dokument eller frekvens — samsvarserklæring ved ferdigstillelse vs elkontrollrapport periodisk."},{"option_text":"Elkontroll erstatter samsvarserklæring","reason":"Elkontroll erstatter ikke samsvarserklæring — den supplerer over anleggets levetid. Begge kan være nødvendige, men til ulike tidspunkter."},{"option_text":"Verifikasjon er kun for industri — bolig er unntatt","reason":"Verifikasjon gjelder alle anlegg inkludert bolig — ikke «kun industri»."}],"rule":"Ferdigstillelse: § 12 + NEK 400-6. Periodisk: NEK 405 (eier). Ikke bytt om.","exam_strategy":{"look_for":"Skill mellom ferdigstillelse og periodisk kontroll. Kandidaten skal pare § 12/400-6 med installatør og NEK 405 med eier over tid.","keywords":"«ferdigstillelse», «§ 12», «400-6» vs «periodisk», «NEK 405», «eiers ansvar» i riktig alternativ.","traps":"«Samme dokument» og «elkontroll erstatter erklæring» er vanlige feil. «Kun industri» avviser bolig unødvendig.","elimination":"Steg 1: To tidspunkter — nytt vs eksisterende. Steg 2: Strikk «samme dokument». Steg 3: Strikk «erstatter». Steg 4: Velg § 12/400-6 vs NEK 405."},"theory":{"lesson_slug":"nek-400-normer/normkrav-praksis","lesson_title":"Normkrav i praksis — hva er obligatorisk?","theory_ref":"THEORY_NEK400_PHASE2.md § L3","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/normkrav-praksis/N17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/normkrav-praksis/N17 (N17)';
  END IF;

  -- nek-400-normer/normkrav-praksis/N18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ja — FEL § 12 krever kontroll ved endring; ingen generelt unntak for «små» jobber

Hvorfor riktig svar er riktig
FEL § 12 krever kontroll ved endring av anlegg — også når montøren bare bytter én stikkontakt på eksisterende kurs. Det finnes ikke noe generelt unntak for «små jobber» basert på varighet eller omfang. Omfanget av kontroll kan tilpasses etter NEK 400-6, men plikten til å kontrollere og dokumentere finnes.

Hva konseptet betyr
§ 12 gjelder både nytt anlegg og endringer. «Liten jobb» er et praktisk argument montører bruker, men ikke et FEL-unntak. Minimum kan være visuell inspeksjon, kontroll av berørt del, PE og RCD der relevant — men noe skal gjøres og dokumenteres. Unntak finnes for spesifikke situasoner i regelverket — ikke generelt for «under én time».

Praktisk eksempel fra elektrikerfaget
Montøren bytter defekt stikk i stue — 15 minutters jobb. Han inspiserer terminering, sjekker at jord er koblet, tester RCD-kurs med testknapp og noterer i service rapport / oppdaterer dokumentasjon hos eier. Han sier ikke «for liten jobb — ingen papirer» — fordi § 12 gjelder.

⚠️ Typisk eksamensfelle
«Små jobber unntatt» er kanskje den vanligste feilen i praksis og på eksamen. Tid, pris og enkelthet endrer ikke § 12.

Hvorfor de andre svarene er feil
• Nei — endring under én time er unntatt — Det finnes ikke FEL-unntak for endringer under én time. Varighet er irrelevant for kontrollplikten.
• Nei — kun nye anlegg omfattes — § 12 omfatter også endringer — ikke bare nye anlegg. «Kun nye anlegg» er direkte feil.
• Kun hvis kunden betaler ekstra for måling — Kontroll er ikke betinget av at kunden betaler ekstra — det er lovpålagt ved endring, uavhengig av prising.

Huskeregel
§ 12 gjelder ved endring — ingen «liten jobb»-unntak. Kontroller og dokumenter.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: «liten jobb» — stikk byttes. Kandidaten skal avvise tids-/omfangsunntak og velge § 12-kontroll ved endring.
• Ord som avslører riktig svar: «§ 12», «endring», «ingen generelt unntak», «små jobber» som avkreftelse i riktig alternativ.
• Distraktorer som ofte lurer: «Under én time» og «kun nye anlegg» er empatiske distraktorer. «Kunden betaler ekstra» kommersialiserer en lovplikt.
• Slik eliminerer du feil svar: Steg 1: Endring = § 12. Steg 2: Strikk tidsunntak. Steg 3: Strikk «kun nye». Steg 4: Strikk betalingsbetingelse. Steg 5: Velg ja med § 12.

Teorikobling
Normkrav i praksis — hva er obligatorisk? (nek-400-normer/normkrav-praksis)
THEORY_NEK400_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/normkrav-praksis/N18","sort_in_lesson":6,"question_id":"N18","micro_lesson":{"correct_answer":"Ja — FEL § 12 krever kontroll ved endring; ingen generelt unntak for «små» jobber","why_correct":"FEL § 12 krever kontroll ved endring av anlegg — også når montøren bare bytter én stikkontakt på eksisterende kurs. Det finnes ikke noe generelt unntak for «små jobber» basert på varighet eller omfang. Omfanget av kontroll kan tilpasses etter NEK 400-6, men plikten til å kontrollere og dokumentere finnes.","concept":"§ 12 gjelder både nytt anlegg og endringer. «Liten jobb» er et praktisk argument montører bruker, men ikke et FEL-unntak. Minimum kan være visuell inspeksjon, kontroll av berørt del, PE og RCD der relevant — men noe skal gjøres og dokumenteres. Unntak finnes for spesifikke situasoner i regelverket — ikke generelt for «under én time».","practical":"Montøren bytter defekt stikk i stue — 15 minutters jobb. Han inspiserer terminering, sjekker at jord er koblet, tester RCD-kurs med testknapp og noterer i service rapport / oppdaterer dokumentasjon hos eier. Han sier ikke «for liten jobb — ingen papirer» — fordi § 12 gjelder.","exam_trap":"«Små jobber unntatt» er kanskje den vanligste feilen i praksis og på eksamen. Tid, pris og enkelthet endrer ikke § 12.","wrong_options":[{"option_text":"Nei — endring under én time er unntatt","reason":"Det finnes ikke FEL-unntak for endringer under én time. Varighet er irrelevant for kontrollplikten."},{"option_text":"Nei — kun nye anlegg omfattes","reason":"§ 12 omfatter også endringer — ikke bare nye anlegg. «Kun nye anlegg» er direkte feil."},{"option_text":"Kun hvis kunden betaler ekstra for måling","reason":"Kontroll er ikke betinget av at kunden betaler ekstra — det er lovpålagt ved endring, uavhengig av prising."}],"rule":"§ 12 gjelder ved endring — ingen «liten jobb»-unntak. Kontroller og dokumenter.","exam_strategy":{"look_for":"Scenario: «liten jobb» — stikk byttes. Kandidaten skal avvise tids-/omfangsunntak og velge § 12-kontroll ved endring.","keywords":"«§ 12», «endring», «ingen generelt unntak», «små jobber» som avkreftelse i riktig alternativ.","traps":"«Under én time» og «kun nye anlegg» er empatiske distraktorer. «Kunden betaler ekstra» kommersialiserer en lovplikt.","elimination":"Steg 1: Endring = § 12. Steg 2: Strikk tidsunntak. Steg 3: Strikk «kun nye». Steg 4: Strikk betalingsbetingelse. Steg 5: Velg ja med § 12."},"theory":{"lesson_slug":"nek-400-normer/normkrav-praksis","lesson_title":"Normkrav i praksis — hva er obligatorisk?","theory_ref":"THEORY_NEK400_PHASE2.md § L3","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/normkrav-praksis/N18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/normkrav-praksis/N18 (N18)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ib ≈ 10 A · In = 10 A — dimensjonering OK for vern mot last (Iz må fortsatt kontrolleres)

Hvorfor riktig svar er riktig
Oppvaskmaskin 2300 W ved 230 V gir Ib = P/U = 2300/230 = 10 A. B10 har In = 10 A, som oppfyller In ≥ Ib for vern mot overlast. Dimensjoneringen er altså OK for forholdet mellom last og vern — men Iz for kabelen må fortsatt kontrolleres separat (Iz ≥ In). Oppgaven tester Ib/In, ikke hele kjeden.

Hva konseptet betyr
Ib er belastningens strøm under normal drift. In er vernets nominelle strøm. For vern mot overlast kreves Ib ≤ In. Iz er kabelens strømtålighet etter tabell — krav: Iz ≥ In ≥ Ib. Effektformel: Ib = P/U for resistiv last ved cos φ ≈ 1. B10 betyr In = 10 A; B16 ville også fungert for vern mot denne lasten, men oppgaven spør om B10 spesifikt.

Praktisk eksempel fra elektrikerfaget
Montøren kobler oppvaskmaskin på dedikert kurs med B10 og 1,5 mm² (Iz tilstrekkelig for 10 A). Han regner Ib = 2300/230 = 10 A, bekrefter In = 10 A ≥ Ib, og slår opp Iz ≥ 10 A i 52B. Alt OK — han dokumenterer i kursfortegnelsen.

⚠️ Typisk eksamensfelle
Ib = 2300 A (glemmer å dele på U) eller In = 230 V (forveksler spenning med strøm). «B16 må alltid på kjøkken» er vane, ikke regel — B10 holder når Ib = 10 A.

Hvorfor de andre svarene er feil
• Ib = 2300 A — B10 er for lite — Ib = 2300 A er regnefeil — du må dele effekt på spenning: 2300 W / 230 V = 10 A, ikke 2300 A.
• In = 230 V — automat er feil type — In er strøm i ampere, ikke spenning i volt. 230 V er nettspenningen — B10 har In = 10 A.
• Ib ≈ 10 A — B16 må alltid brukes på kjøkken — Det finnes ikke krav om «alltid B16 på kjøkken». Vern dimensjoneres etter Ib og Iz — B10 er OK når Ib = 10 A og Iz ≥ 10 A.

Huskeregel
Ib = P/U. Sjekk In ≥ Ib for vern — og Iz ≥ In for kabel. Ikke forveksl A og V.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Regneoppgave Ib/In: 2300 W, 230 V, B10. Kandidaten skal regne Ib = 10 A, se In = 10 A ≥ Ib, og merke at Iz fortsatt må sjekkes.
• Ord som avslører riktig svar: «Ib ≈ 10 A», «In = 10 A», «B10 OK», «Iz må fortsatt kontrolleres» i riktig alternativ. 2300 A og 230 V som In er feil.
• Distraktorer som ofte lurer: 2300 A er klassisk enhetsfeil. In = 230 V forveksler spenning og strøm. B16-vane fanger kandidater som ikke regner.
• Slik eliminerer du feil svar: Steg 1: Ib = 2300/230 = 10 A. Steg 2: B10 → In = 10 A. Steg 3: In ≥ Ib? Ja. Steg 4: Strikk 2300 A og 230 V. Steg 5: Strikk «alltid B16». Steg 6: Velg alternativet «Ib ≈ 10 A · In = 10 A — dimensjonering OK for vern mot la…».

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N19","sort_in_lesson":1,"question_id":"N19","micro_lesson":{"correct_answer":"Ib ≈ 10 A · In = 10 A — dimensjonering OK for vern mot last (Iz må fortsatt kontrolleres)","why_correct":"Oppvaskmaskin 2300 W ved 230 V gir Ib = P/U = 2300/230 = 10 A. B10 har In = 10 A, som oppfyller In ≥ Ib for vern mot overlast. Dimensjoneringen er altså OK for forholdet mellom last og vern — men Iz for kabelen må fortsatt kontrolleres separat (Iz ≥ In). Oppgaven tester Ib/In, ikke hele kjeden.","concept":"Ib er belastningens strøm under normal drift. In er vernets nominelle strøm. For vern mot overlast kreves Ib ≤ In. Iz er kabelens strømtålighet etter tabell — krav: Iz ≥ In ≥ Ib. Effektformel: Ib = P/U for resistiv last ved cos φ ≈ 1. B10 betyr In = 10 A; B16 ville også fungert for vern mot denne lasten, men oppgaven spør om B10 spesifikt.","practical":"Montøren kobler oppvaskmaskin på dedikert kurs med B10 og 1,5 mm² (Iz tilstrekkelig for 10 A). Han regner Ib = 2300/230 = 10 A, bekrefter In = 10 A ≥ Ib, og slår opp Iz ≥ 10 A i 52B. Alt OK — han dokumenterer i kursfortegnelsen.","exam_trap":"Ib = 2300 A (glemmer å dele på U) eller In = 230 V (forveksler spenning med strøm). «B16 må alltid på kjøkken» er vane, ikke regel — B10 holder når Ib = 10 A.","wrong_options":[{"option_text":"Ib = 2300 A — B10 er for lite","reason":"Ib = 2300 A er regnefeil — du må dele effekt på spenning: 2300 W / 230 V = 10 A, ikke 2300 A."},{"option_text":"In = 230 V — automat er feil type","reason":"In er strøm i ampere, ikke spenning i volt. 230 V er nettspenningen — B10 har In = 10 A."},{"option_text":"Ib ≈ 10 A — B16 må alltid brukes på kjøkken","reason":"Det finnes ikke krav om «alltid B16 på kjøkken». Vern dimensjoneres etter Ib og Iz — B10 er OK når Ib = 10 A og Iz ≥ 10 A."}],"rule":"Ib = P/U. Sjekk In ≥ Ib for vern — og Iz ≥ In for kabel. Ikke forveksl A og V.","exam_strategy":{"look_for":"Regneoppgave Ib/In: 2300 W, 230 V, B10. Kandidaten skal regne Ib = 10 A, se In = 10 A ≥ Ib, og merke at Iz fortsatt må sjekkes.","keywords":"«Ib ≈ 10 A», «In = 10 A», «B10 OK», «Iz må fortsatt kontrolleres» i riktig alternativ. 2300 A og 230 V som In er feil.","traps":"2300 A er klassisk enhetsfeil. In = 230 V forveksler spenning og strøm. B16-vane fanger kandidater som ikke regner.","elimination":"Steg 1: Ib = 2300/230 = 10 A. Steg 2: B10 → In = 10 A. Steg 3: In ≥ Ib? Ja. Steg 4: Strikk 2300 A og 230 V. Steg 5: Strikk «alltid B16». Steg 6: Velg alternativet «Ib ≈ 10 A · In = 10 A — dimensjonering OK for vern mot la…»."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N19 (N19)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ib ≈ 21,7 A > In (20 A) — vern er for lite for lasten; dessuten må Ib ≤ In oppfylles

Hvorfor riktig svar er riktig
Panelovn 5000 W ved 230 V gir Ib = 5000/230 ≈ 21,7 A. Kursen har B20 med In = 20 A — altså In < Ib. Vernet er underdimensjonert for lasten og vil løse ut ved normal drift eller risikerer permanent overbelastning. Kravet Ib ≤ In er brutt. Kabel 2,5 mm² med Iz ≈ 21 A hadde teoretisk passet In = 20 A — men vernet er for lite for 21,7 A last.

Hva konseptet betyr
Full dimensjoneringssjekk: Ib = P/U, deretter Ib ≤ In ≤ Iz (equivalently Iz ≥ In ≥ Ib). Her: Ib ≈ 21,7 A, In = 20 A, Iz ≈ 21 A. Iz ≥ In er oppfylt, men In ≥ Ib er ikke — vern for lite. Løsning: høyere In (f.eks. B25) med bekreftet Iz ≥ 25 A (større kabel eller annen forlegning), eller redusere last. «Det holder litt over» er ikke forsvarlig.

Praktisk eksempel fra elektrikerfaget
Montøren skal koble 5 kW panelovn på eksisterende kurs B20/2,5 mm². Han regner Ib ≈ 21,7 A, ser at In = 20 A < Ib, og konkluderer med oppgradering: B25 + 4 mm² (Iz ≈ 28 A) eller egen kurs dimensjonert riktig. Han skrur ikke opp uten beregning — og setter ikke B32 med 2,5 mm² (Iz-brudd).

⚠️ Typisk eksamensfelle
«B20 er riktig når Iz er 21 A» — kandidater sjekker bare Iz ≥ In og glemmer Ib ≤ In. 5000 A er effekt-tall uten deling på U. «Panelovn krever aldri egen kurs» er praksis, ikke regel.

Hvorfor de andre svarene er feil
• B20 er alltid riktig når Iz er 21 A — B20 med Iz = 21 A oppfyller Iz ≥ In — men Ib ≈ 21,7 A > In = 20 A. Vern er for lite for lasten; Iz alene er ikke nok.
• 5000 W tilsvarer 5000 A — 5000 W er effekt — strømmen er 5000/230 ≈ 21,7 A, ikke 5000 A. Enhetsforveksling.
• Panelovn krever aldri egen kurs — Panelovn kan kreve egen kurs etter plan og last — «aldri egen kurs» er ikke regelverksargument og løser ikke In < Ib.

Huskeregel
Regn Ib = P/U. Sjekk Ib ≤ In og Iz ≥ In. Her: 21,7 A > 20 A — vern for lite.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario: 5000 W, B20, Iz 21 A. Kandidaten skal regne Ib ≈ 21,7 A, se In < Ib, og identifisere vern som hovedproblem — ikke bare Iz ≥ In.
• Ord som avslører riktig svar: «Ib ≈ 21,7 A», «In 20 A», «vern for lite», «Ib ≤ In» i riktig alternativ. «B20 OK når Iz 21» er klassisk felle.
• Distraktorer som ofte lurer: Iz ≥ In alene (riktig alternativ) er halv sjekk. 5000 A er tall-feil. Egen kurs-diskusjon distrakter fra In vs Ib.
• Slik eliminerer du feil svar: Steg 1: Ib = 5000/230 ≈ 21,7 A. Steg 2: In = 20 A < Ib — feil. Steg 3: Strikk «B20 OK pga Iz». Steg 4: Strikk 5000 A. Steg 5: Velg vern for lite.

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N20","sort_in_lesson":2,"question_id":"N20","micro_lesson":{"correct_answer":"Ib ≈ 21,7 A > In (20 A) — vern er for lite for lasten; dessuten må Ib ≤ In oppfylles","why_correct":"Panelovn 5000 W ved 230 V gir Ib = 5000/230 ≈ 21,7 A. Kursen har B20 med In = 20 A — altså In < Ib. Vernet er underdimensjonert for lasten og vil løse ut ved normal drift eller risikerer permanent overbelastning. Kravet Ib ≤ In er brutt. Kabel 2,5 mm² med Iz ≈ 21 A hadde teoretisk passet In = 20 A — men vernet er for lite for 21,7 A last.","concept":"Full dimensjoneringssjekk: Ib = P/U, deretter Ib ≤ In ≤ Iz (equivalently Iz ≥ In ≥ Ib). Her: Ib ≈ 21,7 A, In = 20 A, Iz ≈ 21 A. Iz ≥ In er oppfylt, men In ≥ Ib er ikke — vern for lite. Løsning: høyere In (f.eks. B25) med bekreftet Iz ≥ 25 A (større kabel eller annen forlegning), eller redusere last. «Det holder litt over» er ikke forsvarlig.","practical":"Montøren skal koble 5 kW panelovn på eksisterende kurs B20/2,5 mm². Han regner Ib ≈ 21,7 A, ser at In = 20 A < Ib, og konkluderer med oppgradering: B25 + 4 mm² (Iz ≈ 28 A) eller egen kurs dimensjonert riktig. Han skrur ikke opp uten beregning — og setter ikke B32 med 2,5 mm² (Iz-brudd).","exam_trap":"«B20 er riktig når Iz er 21 A» — kandidater sjekker bare Iz ≥ In og glemmer Ib ≤ In. 5000 A er effekt-tall uten deling på U. «Panelovn krever aldri egen kurs» er praksis, ikke regel.","wrong_options":[{"option_text":"B20 er alltid riktig når Iz er 21 A","reason":"B20 med Iz = 21 A oppfyller Iz ≥ In — men Ib ≈ 21,7 A > In = 20 A. Vern er for lite for lasten; Iz alene er ikke nok."},{"option_text":"5000 W tilsvarer 5000 A","reason":"5000 W er effekt — strømmen er 5000/230 ≈ 21,7 A, ikke 5000 A. Enhetsforveksling."},{"option_text":"Panelovn krever aldri egen kurs","reason":"Panelovn kan kreve egen kurs etter plan og last — «aldri egen kurs» er ikke regelverksargument og løser ikke In < Ib."}],"rule":"Regn Ib = P/U. Sjekk Ib ≤ In og Iz ≥ In. Her: 21,7 A > 20 A — vern for lite.","exam_strategy":{"look_for":"Scenario: 5000 W, B20, Iz 21 A. Kandidaten skal regne Ib ≈ 21,7 A, se In < Ib, og identifisere vern som hovedproblem — ikke bare Iz ≥ In.","keywords":"«Ib ≈ 21,7 A», «In 20 A», «vern for lite», «Ib ≤ In» i riktig alternativ. «B20 OK når Iz 21» er klassisk felle.","traps":"Iz ≥ In alene (riktig alternativ) er halv sjekk. 5000 A er tall-feil. Egen kurs-diskusjon distrakter fra In vs Ib.","elimination":"Steg 1: Ib = 5000/230 ≈ 21,7 A. Steg 2: In = 20 A < Ib — feil. Steg 3: Strikk «B20 OK pga Iz». Steg 4: Strikk 5000 A. Steg 5: Velg vern for lite."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N20 (N20)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ib ≈ 30 A — B32 har In > Iz (21 A): kabelen beskyttes ikke forsvarlig (brudd på Iz ≥ In)

Hvorfor riktig svar er riktig
Kjøkkenovnen på 6900 W ved 230 V trekker Ib ≈ 30 A (6900 ÷ 230). Montøren har satt B32, som gir In = 32 A. Kabelen 3G2,5 mm² i rør har Iz ≈ 21 A. Her brytes det grunnleggende kravet Iz ≥ In: vernets nominelle strøm (32 A) er høyere enn kabelens strømtålighet (21 A). Automaten vil derfor ikke løse ut før kabelen er overbelastet og overopphetet. «For sikkerhets skyld» med større vern er nettopp det motsatte av sikker dimensjonering — det fjerner kabelbeskyttelsen.

Hva konseptet betyr
Dimensjonering av kurser følger kjeden Iz ≥ In ≥ Ib. Ib er belastningens strøm, In er vernets nominelle strøm, og Iz er maksimal strøm kabelen tåler etter tabell og forlegning. Alle tre ledd må oppfylles. Når In overstiger Iz, er kabelen ikke beskyttet forsvarlig — uansett hvor «trygt» det føles å velge et større vern. NEK 400 kap. 52 og tabelloppslag i Tillegg 52B/52C er grunnlaget for Iz.

Praktisk eksempel fra elektrikerfaget
Montøren skal montere kjøkkenovn og finner at eksisterende kurs har 3G2,5 mm² og B32. Han beregner Ib = 6900/230 ≈ 30 A og ser at In (32 A) > Iz (21 A). Riktig løsning er enten større kabel (f.eks. 4 mm² med Iz ≈ 28 A og B25, eller 6 mm² med B32) eller dedikert kurs med korrekt dimensjonering — ikke å beholde B32 på 2,5 mm².

⚠️ Typisk eksamensfelle
Mange tror større vern = tryggere installasjon. Spørsmålet tester om du ser at B32 på tynn kabel fjerner beskyttelsen. riktig alternativ (Ib ≈ 3 A) er absurd regnefeil. riktig alternativ og C avviser grunnleggende tabelloppslag.

Hvorfor de andre svarene er feil
• B32 er alltid riktig på kjøkken — B32 er ikke «alltid riktig på kjøkken». Kjøkken har ofte høy effekt, men vern og kabel må dimensjoneres etter Ib og Iz — ikke etter romtype. Her er B32 for stort i forhold til kabelens Iz.
• Ovner krever aldri tabelloppslag — Ovner krever absolutt tabelloppslag og beregning av Ib. Effekt i watt må omregnes til ampere, og Iz må dokumenteres for valgt forlegning.
• Ib ≈ 3 A — B32 er for stort — Ib ≈ 3 A er grovt feil regning (6900/230 ≈ 30 A, ikke 3). Selv med riktig Ib ville B32 på 2,5 mm² være feil pga. Iz ≥ In-bruddet.

Huskeregel
Sjekk alltid Iz ≥ In ≥ Ib. Hvis In > Iz, er kabelen ikke beskyttet — uansett rom eller «sikkerhetsmargin» i vernvalg.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med høy effekt (ovn/bereder), tynn kabel og «generøst» vern. Kandidaten skal regne Ib, sammenligne med In og Iz, og identifisere brudd på Iz ≥ In. Eksamen tester om du ser at større vern kan være farligere.
• Ord som avslører riktig svar: «B32», «3G2,5 mm²», «Iz ≈ 21 A», «6900 W» og «kabelen beskyttes ikke» peker mot riktig svar. Regnestykket Ib = P/U og kravet Iz ≥ In er nøkkelen.
• Distraktorer som ofte lurer: Større vern frister som «sikkerhets skyld». Feil Ib-beregning (3 A) distraherer. «B32 er alltid riktig på kjøkken» utnytter praksis uten normgrunnlag.
• Slik eliminerer du feil svar: Steg 1: Regn Ib = 6900/230 ≈ 30 A. Steg 2: In = 32 A (B32). Steg 3: Sammenlign In (32) med Iz (21) — In > Iz → kabel ikke beskyttet. Steg 4: Velg alternativet «Ib ≈ 30 A — B32 har In > Iz (21 A): kabelen beskyttes ikk…».

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N21","sort_in_lesson":3,"question_id":"N21","micro_lesson":{"correct_answer":"Ib ≈ 30 A — B32 har In > Iz (21 A): kabelen beskyttes ikke forsvarlig (brudd på Iz ≥ In)","why_correct":"Kjøkkenovnen på 6900 W ved 230 V trekker Ib ≈ 30 A (6900 ÷ 230). Montøren har satt B32, som gir In = 32 A. Kabelen 3G2,5 mm² i rør har Iz ≈ 21 A. Her brytes det grunnleggende kravet Iz ≥ In: vernets nominelle strøm (32 A) er høyere enn kabelens strømtålighet (21 A). Automaten vil derfor ikke løse ut før kabelen er overbelastet og overopphetet. «For sikkerhets skyld» med større vern er nettopp det motsatte av sikker dimensjonering — det fjerner kabelbeskyttelsen.","concept":"Dimensjonering av kurser følger kjeden Iz ≥ In ≥ Ib. Ib er belastningens strøm, In er vernets nominelle strøm, og Iz er maksimal strøm kabelen tåler etter tabell og forlegning. Alle tre ledd må oppfylles. Når In overstiger Iz, er kabelen ikke beskyttet forsvarlig — uansett hvor «trygt» det føles å velge et større vern. NEK 400 kap. 52 og tabelloppslag i Tillegg 52B/52C er grunnlaget for Iz.","practical":"Montøren skal montere kjøkkenovn og finner at eksisterende kurs har 3G2,5 mm² og B32. Han beregner Ib = 6900/230 ≈ 30 A og ser at In (32 A) > Iz (21 A). Riktig løsning er enten større kabel (f.eks. 4 mm² med Iz ≈ 28 A og B25, eller 6 mm² med B32) eller dedikert kurs med korrekt dimensjonering — ikke å beholde B32 på 2,5 mm².","exam_trap":"Mange tror større vern = tryggere installasjon. Spørsmålet tester om du ser at B32 på tynn kabel fjerner beskyttelsen. riktig alternativ (Ib ≈ 3 A) er absurd regnefeil. riktig alternativ og C avviser grunnleggende tabelloppslag.","wrong_options":[{"option_text":"B32 er alltid riktig på kjøkken","reason":"B32 er ikke «alltid riktig på kjøkken». Kjøkken har ofte høy effekt, men vern og kabel må dimensjoneres etter Ib og Iz — ikke etter romtype. Her er B32 for stort i forhold til kabelens Iz."},{"option_text":"Ovner krever aldri tabelloppslag","reason":"Ovner krever absolutt tabelloppslag og beregning av Ib. Effekt i watt må omregnes til ampere, og Iz må dokumenteres for valgt forlegning."},{"option_text":"Ib ≈ 3 A — B32 er for stort","reason":"Ib ≈ 3 A er grovt feil regning (6900/230 ≈ 30 A, ikke 3). Selv med riktig Ib ville B32 på 2,5 mm² være feil pga. Iz ≥ In-bruddet."}],"rule":"Sjekk alltid Iz ≥ In ≥ Ib. Hvis In > Iz, er kabelen ikke beskyttet — uansett rom eller «sikkerhetsmargin» i vernvalg.","exam_strategy":{"look_for":"Scenario med høy effekt (ovn/bereder), tynn kabel og «generøst» vern. Kandidaten skal regne Ib, sammenligne med In og Iz, og identifisere brudd på Iz ≥ In. Eksamen tester om du ser at større vern kan være farligere.","keywords":"«B32», «3G2,5 mm²», «Iz ≈ 21 A», «6900 W» og «kabelen beskyttes ikke» peker mot riktig svar. Regnestykket Ib = P/U og kravet Iz ≥ In er nøkkelen.","traps":"Større vern frister som «sikkerhets skyld». Feil Ib-beregning (3 A) distraherer. «B32 er alltid riktig på kjøkken» utnytter praksis uten normgrunnlag.","elimination":"Steg 1: Regn Ib = 6900/230 ≈ 30 A. Steg 2: In = 32 A (B32). Steg 3: Sammenlign In (32) med Iz (21) — In > Iz → kabel ikke beskyttet. Steg 4: Velg alternativet «Ib ≈ 30 A — B32 har In > Iz (21 A): kabelen beskyttes ikk…»."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N21 (N21)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ib ≈ 16,5 A > In (16 A) — vern er for lite selv om Iz ≥ In er oppfylt

Hvorfor riktig svar er riktig
Montøren har sjekket Iz ≥ In (21 ≥ 16) og konkludert OK, men glemt det tredje leddet: In ≥ Ib. Lasten på 3800 W ved 230 V gir Ib = 3800/230 ≈ 16,5 A. Det er høyere enn B16s In = 16 A. Vernet er altså for lite — det vil løse ut ved normal drift eller være permanent overbelastet. Iz ≥ In alene er aldri tilstrekkelig; hele kjeden Iz ≥ In ≥ Ib må oppfylles.

Hva konseptet betyr
Strømdimensjonering har tre symboler: Ib (belastning), In (vern) og Iz (kabel). Rekkefølgen i kravet er logisk: kabelen må tåle vernet (Iz ≥ In), og vernet må tåle lasten (In ≥ Ib). Eksamen tester ofte at kandidater stopper etter to ledd. 3800 W er typisk vaskemaskin eller oppvaskmaskin — rett under eller over B16-grensen.

Praktisk eksempel fra elektrikerfaget
Montøren kobler 3800 W last på eksisterende kurs med B16 og 2,5 mm². Han må regne Ib ≈ 16,5 A og se at B16 er marginalt for lite. Løsning: B20 med bekreftet Iz ≥ 20, eller redusere last, eller dedikert kurs. Å kun sjekke Iz ≥ In er en klassisk feil i felt og på eksamen.

⚠️ Typisk eksamensfelle
«Iz ≥ In er oppfylt, derfor OK» — det er akkurat det montøren i oppgaven gjør feil. Eksamen vil at du skal fullføre sjekken med Ib. riktig alternativ (Iz = Ib) og D (B16 kan aldri med 2,5 mm²) er absolutte påstander som er feil.

Hvorfor de andre svarene er feil
• Iz må alltid være lik Ib — Iz må ikke være lik Ib. Iz er kabelens maksimale strøm, Ib er faktisk belastning. De møtes sjelden — det viktige er Iz ≥ In ≥ Ib.
• 3800 W krever 400 V anlegg — 3800 W ved 230 V er helt normalt i et 230 V enfaset anlegg. Det krever ikke 400 V — det krever riktig Ib-beregning og vern.
• B16 kan aldri brukes med 2,5 mm² — B16 med 2,5 mm² kan være riktig når Ib ≤ 16 A og Iz ≥ 16 A. Problemet her er at Ib (16,5 A) overstiger In (16 A), ikke kombinasjonen i seg selv.

Huskeregel
Full sjekk: regn Ib = P/U, finn In fra vernet, finn Iz fra tabell. Alle tre: Iz ≥ In ≥ Ib.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Oppgave der én del av kjeden ser OK ut (Iz ≥ In), men last er gitt i watt. Kandidaten må regne Ib og oppdage In < Ib. Dette er en av de vanligste NEK 400-typene på teoriprøven.
• Ord som avslører riktig svar: «3800 W», «B16», «sjekker kun Iz ≥ In», «Ib ≈ 16,5 A» og «vern er for lite» leder til riktig svar.
• Distraktorer som ofte lurer: Stoppe etter Iz ≥ In. Tro at 3800 W krever 400 V. Absolutte regler om B16 og 2,5 mm².
• Slik eliminerer du feil svar: Steg 1: Ib = 3800/230 ≈ 16,5 A. Steg 2: In = 16 A. Steg 3: 16,5 > 16 → vern for lite. Steg 4: Iz ≥ In alene er ikke nok. Steg 5: Velg alternativet «Ib ≈ 16,5 A > In (16 A) — vern er for lite selv om Iz ≥ I…».

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N22","sort_in_lesson":4,"question_id":"N22","micro_lesson":{"correct_answer":"Ib ≈ 16,5 A > In (16 A) — vern er for lite selv om Iz ≥ In er oppfylt","why_correct":"Montøren har sjekket Iz ≥ In (21 ≥ 16) og konkludert OK, men glemt det tredje leddet: In ≥ Ib. Lasten på 3800 W ved 230 V gir Ib = 3800/230 ≈ 16,5 A. Det er høyere enn B16s In = 16 A. Vernet er altså for lite — det vil løse ut ved normal drift eller være permanent overbelastet. Iz ≥ In alene er aldri tilstrekkelig; hele kjeden Iz ≥ In ≥ Ib må oppfylles.","concept":"Strømdimensjonering har tre symboler: Ib (belastning), In (vern) og Iz (kabel). Rekkefølgen i kravet er logisk: kabelen må tåle vernet (Iz ≥ In), og vernet må tåle lasten (In ≥ Ib). Eksamen tester ofte at kandidater stopper etter to ledd. 3800 W er typisk vaskemaskin eller oppvaskmaskin — rett under eller over B16-grensen.","practical":"Montøren kobler 3800 W last på eksisterende kurs med B16 og 2,5 mm². Han må regne Ib ≈ 16,5 A og se at B16 er marginalt for lite. Løsning: B20 med bekreftet Iz ≥ 20, eller redusere last, eller dedikert kurs. Å kun sjekke Iz ≥ In er en klassisk feil i felt og på eksamen.","exam_trap":"«Iz ≥ In er oppfylt, derfor OK» — det er akkurat det montøren i oppgaven gjør feil. Eksamen vil at du skal fullføre sjekken med Ib. riktig alternativ (Iz = Ib) og D (B16 kan aldri med 2,5 mm²) er absolutte påstander som er feil.","wrong_options":[{"option_text":"Iz må alltid være lik Ib","reason":"Iz må ikke være lik Ib. Iz er kabelens maksimale strøm, Ib er faktisk belastning. De møtes sjelden — det viktige er Iz ≥ In ≥ Ib."},{"option_text":"3800 W krever 400 V anlegg","reason":"3800 W ved 230 V er helt normalt i et 230 V enfaset anlegg. Det krever ikke 400 V — det krever riktig Ib-beregning og vern."},{"option_text":"B16 kan aldri brukes med 2,5 mm²","reason":"B16 med 2,5 mm² kan være riktig når Ib ≤ 16 A og Iz ≥ 16 A. Problemet her er at Ib (16,5 A) overstiger In (16 A), ikke kombinasjonen i seg selv."}],"rule":"Full sjekk: regn Ib = P/U, finn In fra vernet, finn Iz fra tabell. Alle tre: Iz ≥ In ≥ Ib.","exam_strategy":{"look_for":"Oppgave der én del av kjeden ser OK ut (Iz ≥ In), men last er gitt i watt. Kandidaten må regne Ib og oppdage In < Ib. Dette er en av de vanligste NEK 400-typene på teoriprøven.","keywords":"«3800 W», «B16», «sjekker kun Iz ≥ In», «Ib ≈ 16,5 A» og «vern er for lite» leder til riktig svar.","traps":"Stoppe etter Iz ≥ In. Tro at 3800 W krever 400 V. Absolutte regler om B16 og 2,5 mm².","elimination":"Steg 1: Ib = 3800/230 ≈ 16,5 A. Steg 2: In = 16 A. Steg 3: 16,5 > 16 → vern for lite. Steg 4: Iz ≥ In alene er ikke nok. Steg 5: Velg alternativet «Ib ≈ 16,5 A > In (16 A) — vern er for lite selv om Iz ≥ I…»."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N22 (N22)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ib ≈ 20 A > In (16 A) — vern for lite; krev høyere In og bekreft Iz, eller dedikert kurs med riktig dimensjonering

Hvorfor riktig svar er riktig
El-kjelen 4600 W gir Ib = 20 A — *eksakt* på grensen for B16 (In = 16 A). Her feiler **In ≥ Ib** (16 < 20), ikke Iz ≥ In (21 ≥ 16 er OK). Skill dette fra N20 (panelovn 21,7 A > 20 A) og N22 (montøren sjekker bare Iz ≥ In og glemmer Ib). N23 tester *presis watt-tall* som gir heltall 20 A.

Hva konseptet betyr
4600 W / 230 V = 20,0 A — et typisk «kjele-tall» på eksamen. Kabel 2,5 mm² (Iz ≈ 21 A) kan tåle B20, men B16 er for lite. B-karakteristikk endrer ikke kravet Iz ≥ In ≥ Ib. «Det holder kortvarig» er ikke forsvarlig dimensjonering.

Praktisk eksempel fra elektrikerfaget
Montøren kobler el-kjele og regner 20 A. Eksisterende B16 løser ut ved full effekt. Han bytter til B20 (med Iz ≥ 20 bekreftet) eller legger dedikert kurs — og noterer i kursfortegnelsen. Han sier ikke «16 A går nesten».

⚠️ Typisk eksamensfelle
Tro «B16 dekker opptil 20 A» — In = 16 A nominelt. Forveksle med N22 der feilen er *glemt Ib* etter Iz-sjekk.

Hvorfor de andre svarene er feil
• B16 dekker alltid opptil 20 A last — B16 har In = 16 A nominelt. Den «dekker» ikke 20 A last — vernet er for lite når Ib = 20 A.
• 4600 W = 4600 A — 4600 W er effekt i watt, ikke ampere. Ib = P/U = 4600/230 ≈ 20 A. Enhetsforveksling er klassisk felle.
• Iz er irrelevant når vern er B- karakteristikk — B-karakteristikk endrer ikke kravet Iz ≥ In ≥ Ib. Iz er alltid relevant for kabelbeskyttelse.

Huskeregel
4600 W ≈ 20 A. B16 = 16 A — vern for lite. Oppgrader In og bekreft Iz ≥ In.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Kjele med 4600 W — regn Ib = 20 A. Sammenlign med N20 (høyere watt, annen feil) og N22 (3800 W, glemt Ib).
• Ord som avslører riktig svar: «4600 W», «20 A», «B16», «vern for lite», «høyere In med bekreftet Iz».
• Distraktorer som ofte lurer: «B16 dekker 20 A», watt = ampere, «Iz irrelevant pga. B-karakteristikk».
• Slik eliminerer du feil svar: Regn Ib = 4600/230 = 20 A. In = 16 A < 20 A → vern for lite. Velg alternativet som krever høyere In og bekreftet Iz.

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N23","sort_in_lesson":5,"question_id":"N23","micro_lesson":{"correct_answer":"Ib ≈ 20 A > In (16 A) — vern for lite; krev høyere In og bekreft Iz, eller dedikert kurs med riktig dimensjonering","why_correct":"El-kjelen 4600 W gir Ib = 20 A — *eksakt* på grensen for B16 (In = 16 A). Her feiler **In ≥ Ib** (16 < 20), ikke Iz ≥ In (21 ≥ 16 er OK). Skill dette fra N20 (panelovn 21,7 A > 20 A) og N22 (montøren sjekker bare Iz ≥ In og glemmer Ib). N23 tester *presis watt-tall* som gir heltall 20 A.","concept":"4600 W / 230 V = 20,0 A — et typisk «kjele-tall» på eksamen. Kabel 2,5 mm² (Iz ≈ 21 A) kan tåle B20, men B16 er for lite. B-karakteristikk endrer ikke kravet Iz ≥ In ≥ Ib. «Det holder kortvarig» er ikke forsvarlig dimensjonering.","practical":"Montøren kobler el-kjele og regner 20 A. Eksisterende B16 løser ut ved full effekt. Han bytter til B20 (med Iz ≥ 20 bekreftet) eller legger dedikert kurs — og noterer i kursfortegnelsen. Han sier ikke «16 A går nesten».","exam_trap":"Tro «B16 dekker opptil 20 A» — In = 16 A nominelt. Forveksle med N22 der feilen er *glemt Ib* etter Iz-sjekk.","wrong_options":[{"option_text":"B16 dekker alltid opptil 20 A last","reason":"B16 har In = 16 A nominelt. Den «dekker» ikke 20 A last — vernet er for lite når Ib = 20 A."},{"option_text":"4600 W = 4600 A","reason":"4600 W er effekt i watt, ikke ampere. Ib = P/U = 4600/230 ≈ 20 A. Enhetsforveksling er klassisk felle."},{"option_text":"Iz er irrelevant når vern er B- karakteristikk","reason":"B-karakteristikk endrer ikke kravet Iz ≥ In ≥ Ib. Iz er alltid relevant for kabelbeskyttelse."}],"rule":"4600 W ≈ 20 A. B16 = 16 A — vern for lite. Oppgrader In og bekreft Iz ≥ In.","exam_strategy":{"look_for":"Kjele med 4600 W — regn Ib = 20 A. Sammenlign med N20 (høyere watt, annen feil) og N22 (3800 W, glemt Ib).","keywords":"«4600 W», «20 A», «B16», «vern for lite», «høyere In med bekreftet Iz».","traps":"«B16 dekker 20 A», watt = ampere, «Iz irrelevant pga. B-karakteristikk».","elimination":"Regn Ib = 4600/230 = 20 A. In = 16 A < 20 A → vern for lite. Velg alternativet som krever høyere In og bekreftet Iz."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N23 (N23)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 3G6 mm² og vern In ≥ 32 A (f.eks. B32) — Ib ≈ 31,3 A, Iz ≈ 36 A ≥ 32 A

Hvorfor riktig svar er riktig
Varmtvannsbereder 7200 W ved 230 V gir Ib = 7200/230 ≈ 31,3 A. Med veiledende Iz: 2,5 mm² ≈ 21 A, 4 mm² ≈ 28 A — ingen av disse tåler In ≥ Ib. 6 mm² gir Iz ≈ 36 A, og B32 (In = 32 A) oppfyller Iz ≥ In ≥ Ib (36 ≥ 32 ≥ 31,3). riktig alternativ (4 mm² + B25) feiler fordi Iz 28 A < Ib 31,3 A hvis In settes tilstrekkelig høyt, og B25 alene dekker ikke 31,3 A last.

Hva konseptet betyr
Høyeffektberedere krever ofte 6 mm² og B32 i bolig. Dimensjoneringsprosessen: P → Ib → velg In ≥ Ib → velg kabel med Iz ≥ In. Tabellverdier 2,5/4/6 mm² er veiledende for ref. B i denne modulen. 7200 W er over typisk 5500 W-bereder og krever tykkere kabel.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer ny berederkurs: regner 31,3 A, velger 3G6 mm² i plastrør ref. B, setter B32, dokumenterer Iz fra tabell og sjekker spenningfall på lang kurs. Han installerer ikke 2,5 mm² «som resten av huset».

⚠️ Typisk eksamensfelle
Velge 4 mm² + B25 fordi «det ser stort nok ut». 28 A Iz og 25 A In er under 31,3 A Ib. Beholde 2,5 mm² med B32 (N21-type feil) er riktig alternativ.

Hvorfor de andre svarene er feil
• Behold 3G2,5 mm² og sett B32 — 3G2,5 mm² med B32 gir In > Iz — kabel beskyttes ikke. Samme feil som «større vern uten større kabel».
• Behold 3G2,5 mm² og B16 — B16 på 2,5 mm² gir både In < Ib og utilstrekkelig Iz for 7200 W — dobbelt feil.
• 3G4 mm² og B25 — tilstrekkelig for 7200 W — 4 mm² (Iz ≈ 28 A) og B25 dekker ikke Ib ≈ 31,3 A. Trenger 6 mm² og høyere In.

Huskeregel
Høy effekt → regn Ib først. Velg kabel og vern slik at Iz ≥ In ≥ Ib. For 7200 W: typisk 6 mm² + B32.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Bereder-scenario med watt og tabellverdier for 2,5/4/6 mm². Kandidaten må regne Ib ≈ 31 A og eliminere for tynne kabler og feil vern.
• Ord som avslører riktig svar: «7200 W», «31,3 A», «3G6», «B32», «Iz ≈ 36 A» og tabellverdier i oppgaven leder til riktig svar.
• Distraktorer som ofte lurer: 4 mm² ser «nesten» riktig ut. B32 på 2,5 mm². Glemme Ib-beregning.
• Slik eliminerer du feil svar: Steg 1: Ib = 7200/230 ≈ 31,3 A. Steg 2: 2,5 mm² (21 A) og 4 mm² (28 A) holder ikke. Steg 3: 6 mm² (36 A) + B32 oppfyller kjeden. Steg 4: Velg alternativet «3G6 mm² og vern In ≥ 32 A (f.eks. B32) — Ib ≈ 31,3 A, Iz …».

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N24","sort_in_lesson":6,"question_id":"N24","micro_lesson":{"correct_answer":"3G6 mm² og vern In ≥ 32 A (f.eks. B32) — Ib ≈ 31,3 A, Iz ≈ 36 A ≥ 32 A","why_correct":"Varmtvannsbereder 7200 W ved 230 V gir Ib = 7200/230 ≈ 31,3 A. Med veiledende Iz: 2,5 mm² ≈ 21 A, 4 mm² ≈ 28 A — ingen av disse tåler In ≥ Ib. 6 mm² gir Iz ≈ 36 A, og B32 (In = 32 A) oppfyller Iz ≥ In ≥ Ib (36 ≥ 32 ≥ 31,3). riktig alternativ (4 mm² + B25) feiler fordi Iz 28 A < Ib 31,3 A hvis In settes tilstrekkelig høyt, og B25 alene dekker ikke 31,3 A last.","concept":"Høyeffektberedere krever ofte 6 mm² og B32 i bolig. Dimensjoneringsprosessen: P → Ib → velg In ≥ Ib → velg kabel med Iz ≥ In. Tabellverdier 2,5/4/6 mm² er veiledende for ref. B i denne modulen. 7200 W er over typisk 5500 W-bereder og krever tykkere kabel.","practical":"Montøren dimensjonerer ny berederkurs: regner 31,3 A, velger 3G6 mm² i plastrør ref. B, setter B32, dokumenterer Iz fra tabell og sjekker spenningfall på lang kurs. Han installerer ikke 2,5 mm² «som resten av huset».","exam_trap":"Velge 4 mm² + B25 fordi «det ser stort nok ut». 28 A Iz og 25 A In er under 31,3 A Ib. Beholde 2,5 mm² med B32 (N21-type feil) er riktig alternativ.","wrong_options":[{"option_text":"Behold 3G2,5 mm² og sett B32","reason":"3G2,5 mm² med B32 gir In > Iz — kabel beskyttes ikke. Samme feil som «større vern uten større kabel»."},{"option_text":"Behold 3G2,5 mm² og B16","reason":"B16 på 2,5 mm² gir både In < Ib og utilstrekkelig Iz for 7200 W — dobbelt feil."},{"option_text":"3G4 mm² og B25 — tilstrekkelig for 7200 W","reason":"4 mm² (Iz ≈ 28 A) og B25 dekker ikke Ib ≈ 31,3 A. Trenger 6 mm² og høyere In."}],"rule":"Høy effekt → regn Ib først. Velg kabel og vern slik at Iz ≥ In ≥ Ib. For 7200 W: typisk 6 mm² + B32.","exam_strategy":{"look_for":"Bereder-scenario med watt og tabellverdier for 2,5/4/6 mm². Kandidaten må regne Ib ≈ 31 A og eliminere for tynne kabler og feil vern.","keywords":"«7200 W», «31,3 A», «3G6», «B32», «Iz ≈ 36 A» og tabellverdier i oppgaven leder til riktig svar.","traps":"4 mm² ser «nesten» riktig ut. B32 på 2,5 mm². Glemme Ib-beregning.","elimination":"Steg 1: Ib = 7200/230 ≈ 31,3 A. Steg 2: 2,5 mm² (21 A) og 4 mm² (28 A) holder ikke. Steg 3: 6 mm² (36 A) + B32 oppfyller kjeden. Steg 4: Velg alternativet «3G6 mm² og vern In ≥ 32 A (f.eks. B32) — Ib ≈ 31,3 A, Iz …»."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N24 (N24)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Maksimal strøm kabelen tåler etter tabell og forlegning

Hvorfor riktig svar er riktig
Iz er symbolet for strømtålighet — den maksimale strømmen en kabel kan føre kontinuerlig under gitte forutsetninger (tverrsnitt, isolasjon, materiale, forlegning, temperatur og gruppering). Den hentes fra tabeller i NEK 400 Tillegg 52B/52C etter valgt referansemetode, og justeres med deratingfaktorer til effektiv Iz. Iz er altså kabelens «tak», ikke lastens strøm (Ib) eller vernets nominelle strøm (In).

Hva konseptet betyr
De tre sentrale symbolene i kap. 52: Ib = belastningsstrøm (fra P/U), In = vernets nominelle strøm (fra merking B16, C20 osv.), Iz = kabelens tillatte strøm etter tabell og forlegning. Forveksling av disse er eksamensfelle #1 i strømdimensjonering. Iz avhenger av hvor kabelen er lagt — samme 2,5 mm² har ulik Iz i rør, i vegg og klamret.

Praktisk eksempel fra elektrikerfaget
Montøren slår opp 3G2,5 mm² i plastrør ref. B i tabell og finner Iz ≈ 21 A. Han bruker dette i sjekken Iz ≥ In ≥ Ib — ikke Ib eller In som Iz. Ved gruppering multipliserer han med faktor for effektiv Iz.

⚠️ Typisk eksamensfelle
Velge Ib (belastning) eller In (vern) som definisjon av Iz. Kortslutningsstrøm (riktig alternativ) er helt annet begrep fra kap. 43/transformator.

Hvorfor de andre svarene er feil
• Belastningens strøm — Belastningens strøm er Ib, ikke Iz. Ib beregnes fra forbrukerens effekt, Iz fra kabeltabell.
• Vernets nominelle strøm — Vernets nominelle strøm er In. Iz beskriver kabelen, ikke vernet — selv om kravet kobler dem (Iz ≥ In).
• Kortslutningsstrøm i transformator — Kortslutningsstrøm i transformator er beregning for kortslutningsbeskyttelse, ikke symbol Iz for kabel strømtålighet.

Huskeregel
Husk: Ib = last, In = vern, Iz = kabel (tabell + forlegning). Iz ≥ In ≥ Ib.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Ren definisjonsoppgave om symboler i kabeldimensjonering. Kandidaten skal skille Ib, In og Iz uten regning.
• Ord som avslører riktig svar: «Iz», «kabeldimensjonering», «tabell og forlegning», «maksimal strøm kabelen tåler».
• Distraktorer som ofte lurer: Ib og In høres «elektriske» ut og frister. Kortslutningsstrøm virker faglig for den som har hørt om Ik.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet spør om Iz. Steg 2: Strikk Ib (belastning) og In (vern). Steg 3: Strikk kortslutningsstrøm. Steg 4: Velg alternativet «Maksimal strøm kabelen tåler etter tabell og forlegning» — kabel etter tabell.

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N25","sort_in_lesson":7,"question_id":"N25","micro_lesson":{"correct_answer":"Maksimal strøm kabelen tåler etter tabell og forlegning","why_correct":"Iz er symbolet for strømtålighet — den maksimale strømmen en kabel kan føre kontinuerlig under gitte forutsetninger (tverrsnitt, isolasjon, materiale, forlegning, temperatur og gruppering). Den hentes fra tabeller i NEK 400 Tillegg 52B/52C etter valgt referansemetode, og justeres med deratingfaktorer til effektiv Iz. Iz er altså kabelens «tak», ikke lastens strøm (Ib) eller vernets nominelle strøm (In).","concept":"De tre sentrale symbolene i kap. 52: Ib = belastningsstrøm (fra P/U), In = vernets nominelle strøm (fra merking B16, C20 osv.), Iz = kabelens tillatte strøm etter tabell og forlegning. Forveksling av disse er eksamensfelle #1 i strømdimensjonering. Iz avhenger av hvor kabelen er lagt — samme 2,5 mm² har ulik Iz i rør, i vegg og klamret.","practical":"Montøren slår opp 3G2,5 mm² i plastrør ref. B i tabell og finner Iz ≈ 21 A. Han bruker dette i sjekken Iz ≥ In ≥ Ib — ikke Ib eller In som Iz. Ved gruppering multipliserer han med faktor for effektiv Iz.","exam_trap":"Velge Ib (belastning) eller In (vern) som definisjon av Iz. Kortslutningsstrøm (riktig alternativ) er helt annet begrep fra kap. 43/transformator.","wrong_options":[{"option_text":"Belastningens strøm","reason":"Belastningens strøm er Ib, ikke Iz. Ib beregnes fra forbrukerens effekt, Iz fra kabeltabell."},{"option_text":"Vernets nominelle strøm","reason":"Vernets nominelle strøm er In. Iz beskriver kabelen, ikke vernet — selv om kravet kobler dem (Iz ≥ In)."},{"option_text":"Kortslutningsstrøm i transformator","reason":"Kortslutningsstrøm i transformator er beregning for kortslutningsbeskyttelse, ikke symbol Iz for kabel strømtålighet."}],"rule":"Husk: Ib = last, In = vern, Iz = kabel (tabell + forlegning). Iz ≥ In ≥ Ib.","exam_strategy":{"look_for":"Ren definisjonsoppgave om symboler i kabeldimensjonering. Kandidaten skal skille Ib, In og Iz uten regning.","keywords":"«Iz», «kabeldimensjonering», «tabell og forlegning», «maksimal strøm kabelen tåler».","traps":"Ib og In høres «elektriske» ut og frister. Kortslutningsstrøm virker faglig for den som har hørt om Ik.","elimination":"Steg 1: Spørsmålet spør om Iz. Steg 2: Strikk Ib (belastning) og In (vern). Steg 3: Strikk kortslutningsstrøm. Steg 4: Velg alternativet «Maksimal strøm kabelen tåler etter tabell og forlegning» — kabel etter tabell."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N25 (N25)';
  END IF;

  -- nek-400-normer/tabelloppslag-iz/N26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ja — Ib 22 A ≤ In 25 A og Iz 28 A ≥ In 25 A (Iz ≥ In ≥ Ib oppfylt)

Hvorfor riktig svar er riktig
Med Ib = 22 A, In = 25 A (B25) og Iz ≈ 28 A (3G4 mm² i rør) oppfylles kjeden: Ib 22 ≤ In 25 ≤ Iz 28, altså Iz ≥ In ≥ Ib. Dimensjoneringen er OK for strømføring. Dette er et «positivt» scenario som tester om kandidaten kan bekrefte riktig dimensjonering — ikke bare finne feil.

Hva konseptet betyr
Et korrekt dimensjonert kurs har alltid tre ledd på plass. 4 mm² i rør ref. B med Iz ≈ 28 A tåler B25 når lasten er 22 A. Marginen (28 vs. 25 vs. 22) er sunn. Eksamen bruker også slike «alt OK»-oppgaver for å fange kandidater som leter etter feil overalt.

Praktisk eksempel fra elektrikerfaget
Montøren verifiserer garasjekurs: 22 A last, B25, 4 mm², Iz 28 A fra tabell. Han noterer OK i kontrollskjema og går videre til spenningfall og vernkoordinering. Alt er innenfor.

⚠️ Typisk eksamensfelle
Tro at B25 «krever 6 mm²» (absolutt regel, feil) eller at Ib må være lik In. Noen velger «Nei» fordi de forventer alltid en feil i scenariooppgaver.

Hvorfor de andre svarene er feil
• Nei — B25 krever alltid 6 mm² — B25 krever ikke alltid 6 mm². Det avhenger av Iz for valgt forlegning — her tåler 4 mm² B25 med margin.
• Nei — Ib må alltid være lik In — Ib må ikke være lik In. Kravet er In ≥ Ib, ikke likhet. 22 ≤ 25 er OK.
• Ja — In spiller ingen rolle når Iz er stor nok — In spiller sentral rolle — det er leddet mellom kabel (Iz) og last (Ib). Å ignorere In er feil.

Huskeregel
Sjekk alle tre: Iz ≥ In ≥ Ib. Hvis alle oppfylt, er strømdimensjoneringen OK (spenningfall er separat sjekk).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med alle tre tall oppgitt (Ib, In, Iz). Kandidaten skal verifisere kjeden — her er svaret «Ja, OK».
• Ord som avslører riktig svar: «Ib 22 A», «In 25 A», «Iz 28 A», «Iz ≥ In ≥ Ib oppfylt» peker mot riktig svar.
• Distraktorer som ofte lurer: Leter etter feil som ikke finnes. Absolutte regler om tverrsnitt vs. vern.
• Slik eliminerer du feil svar: Steg 1: 22 ≤ 25? Ja. Steg 2: 25 ≤ 28? Ja. Steg 3: Iz ≥ In ≥ Ib oppfylt. Steg 4: Velg alternativet «Ja — Ib 22 A ≤ In 25 A og Iz 28 A ≥ In 25 A (Iz ≥ In ≥ Ib…» — dimensjonering OK.

Teorikobling
Tabelloppslag — strømtålighet Iz (intro) (nek-400-normer/tabelloppslag-iz)
THEORY_NEK400_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/tabelloppslag-iz/N26","sort_in_lesson":8,"question_id":"N26","micro_lesson":{"correct_answer":"Ja — Ib 22 A ≤ In 25 A og Iz 28 A ≥ In 25 A (Iz ≥ In ≥ Ib oppfylt)","why_correct":"Med Ib = 22 A, In = 25 A (B25) og Iz ≈ 28 A (3G4 mm² i rør) oppfylles kjeden: Ib 22 ≤ In 25 ≤ Iz 28, altså Iz ≥ In ≥ Ib. Dimensjoneringen er OK for strømføring. Dette er et «positivt» scenario som tester om kandidaten kan bekrefte riktig dimensjonering — ikke bare finne feil.","concept":"Et korrekt dimensjonert kurs har alltid tre ledd på plass. 4 mm² i rør ref. B med Iz ≈ 28 A tåler B25 når lasten er 22 A. Marginen (28 vs. 25 vs. 22) er sunn. Eksamen bruker også slike «alt OK»-oppgaver for å fange kandidater som leter etter feil overalt.","practical":"Montøren verifiserer garasjekurs: 22 A last, B25, 4 mm², Iz 28 A fra tabell. Han noterer OK i kontrollskjema og går videre til spenningfall og vernkoordinering. Alt er innenfor.","exam_trap":"Tro at B25 «krever 6 mm²» (absolutt regel, feil) eller at Ib må være lik In. Noen velger «Nei» fordi de forventer alltid en feil i scenariooppgaver.","wrong_options":[{"option_text":"Nei — B25 krever alltid 6 mm²","reason":"B25 krever ikke alltid 6 mm². Det avhenger av Iz for valgt forlegning — her tåler 4 mm² B25 med margin."},{"option_text":"Nei — Ib må alltid være lik In","reason":"Ib må ikke være lik In. Kravet er In ≥ Ib, ikke likhet. 22 ≤ 25 er OK."},{"option_text":"Ja — In spiller ingen rolle når Iz er stor nok","reason":"In spiller sentral rolle — det er leddet mellom kabel (Iz) og last (Ib). Å ignorere In er feil."}],"rule":"Sjekk alle tre: Iz ≥ In ≥ Ib. Hvis alle oppfylt, er strømdimensjoneringen OK (spenningfall er separat sjekk).","exam_strategy":{"look_for":"Scenario med alle tre tall oppgitt (Ib, In, Iz). Kandidaten skal verifisere kjeden — her er svaret «Ja, OK».","keywords":"«Ib 22 A», «In 25 A», «Iz 28 A», «Iz ≥ In ≥ Ib oppfylt» peker mot riktig svar.","traps":"Leter etter feil som ikke finnes. Absolutte regler om tverrsnitt vs. vern.","elimination":"Steg 1: 22 ≤ 25? Ja. Steg 2: 25 ≤ 28? Ja. Steg 3: Iz ≥ In ≥ Ib oppfylt. Steg 4: Velg alternativet «Ja — Ib 22 A ≤ In 25 A og Iz 28 A ≥ In 25 A (Iz ≥ In ≥ Ib…» — dimensjonering OK."},"theory":{"lesson_slug":"nek-400-normer/tabelloppslag-iz","lesson_title":"Tabelloppslag — strømtålighet Iz (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L4","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/tabelloppslag-iz/N26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/tabelloppslag-iz/N26 (N26)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Metode A — innebygd i isolert vegg / over isolasjon

Hvorfor riktig svar er riktig
Referansemetode A — kabel innebygd i isolert vegg eller lagt over isolasjon — gir dårligst varmeavledning blant A, B og C. Derfor normalt lavest Iz for samme tverrsnitt. Metode B (i rør i vegg) har bedre avledning enn A. Metode C (klamret i fri luft) har best avledning og høyest Iz. Eksamen sammenligner A/B/C; metode D (jord) har egen tabell og inngår ikke i denne sammenligningen.

Hva konseptet betyr
Referansemetoder i NEK 400 beskriver hvordan kabelen er lagt, og bestemmer hvilken tabellkolonne og hvilken grunn-Iz som gjelder. Dårlig varmeavledning → lavere tillatt strøm. Bolig med etterisolerte vegger og kabler i isolasjon (typisk loft/tak) er ofte metode A — ikke B «bare fordi det er rør».

Praktisk eksempel fra elektrikerfaget
Montøren legger kabel i isolert takhelling og må bruke ref. A i tabelloppslag — ikke ref. B fra vana «rør i vegg». Feil metode gir for høy Iz og for optimistisk dimensjonering.

⚠️ Typisk eksamensfelle
Tro metode A gir høyest Iz (riktig alternativ) eller at A/B/C alltid er like. «Rør = B» oversimplifiserer — rør i isolert konstruksjon kan være A.

Hvorfor de andre svarene er feil
• Metode B — i rør i vegg — Metode B (rør i vegg) gir normalt høyere Iz enn A fordi varmeavledningen er bedre enn innebygd i isolasjon.
• Metode C — klamret i fri luft — Metode C gir typisk høyest Iz blant A/B/C — klamret i fri luft avleder varme best.
• A, B og C gir alltid identisk Iz — A, B og C gir ikke identisk Iz. Forlegning påvirker strømtålighet vesentlig.

Huskeregel
Dårligst kjøling = lavest Iz: A (isolert) < B (rør) < C (klamret/fri luft) for samme kabel.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Sammenligning av referansemetoder A, B, C for samme tverrsnitt. Kandidaten skal vite hvilken som gir lavest Iz.
• Ord som avslører riktig svar: «lavest Iz», «metode A», «innebygd isolert vegg», «over isolasjon».
• Distraktorer som ofte lurer: Bytte A og C. Tro alle metoder er like. Blande inn metode D.
• Slik eliminerer du feil svar: Steg 1: Dårligst varmeavledning? Innebygd i isolasjon (A). Steg 2: Strikk alternativer som strider mot regelverket (høyere Iz). Steg 3: Strikk alternativer som strider mot regelverket (identisk). Steg 4: Velg alternativet «Metode A — innebygd i isolert vegg / over isolasjon».

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N27","sort_in_lesson":1,"question_id":"N27","micro_lesson":{"correct_answer":"Metode A — innebygd i isolert vegg / over isolasjon","why_correct":"Referansemetode A — kabel innebygd i isolert vegg eller lagt over isolasjon — gir dårligst varmeavledning blant A, B og C. Derfor normalt lavest Iz for samme tverrsnitt. Metode B (i rør i vegg) har bedre avledning enn A. Metode C (klamret i fri luft) har best avledning og høyest Iz. Eksamen sammenligner A/B/C; metode D (jord) har egen tabell og inngår ikke i denne sammenligningen.","concept":"Referansemetoder i NEK 400 beskriver hvordan kabelen er lagt, og bestemmer hvilken tabellkolonne og hvilken grunn-Iz som gjelder. Dårlig varmeavledning → lavere tillatt strøm. Bolig med etterisolerte vegger og kabler i isolasjon (typisk loft/tak) er ofte metode A — ikke B «bare fordi det er rør».","practical":"Montøren legger kabel i isolert takhelling og må bruke ref. A i tabelloppslag — ikke ref. B fra vana «rør i vegg». Feil metode gir for høy Iz og for optimistisk dimensjonering.","exam_trap":"Tro metode A gir høyest Iz (riktig alternativ) eller at A/B/C alltid er like. «Rør = B» oversimplifiserer — rør i isolert konstruksjon kan være A.","wrong_options":[{"option_text":"Metode B — i rør i vegg","reason":"Metode B (rør i vegg) gir normalt høyere Iz enn A fordi varmeavledningen er bedre enn innebygd i isolasjon."},{"option_text":"Metode C — klamret i fri luft","reason":"Metode C gir typisk høyest Iz blant A/B/C — klamret i fri luft avleder varme best."},{"option_text":"A, B og C gir alltid identisk Iz","reason":"A, B og C gir ikke identisk Iz. Forlegning påvirker strømtålighet vesentlig."}],"rule":"Dårligst kjøling = lavest Iz: A (isolert) < B (rør) < C (klamret/fri luft) for samme kabel.","exam_strategy":{"look_for":"Sammenligning av referansemetoder A, B, C for samme tverrsnitt. Kandidaten skal vite hvilken som gir lavest Iz.","keywords":"«lavest Iz», «metode A», «innebygd isolert vegg», «over isolasjon».","traps":"Bytte A og C. Tro alle metoder er like. Blande inn metode D.","elimination":"Steg 1: Dårligst varmeavledning? Innebygd i isolasjon (A). Steg 2: Strikk alternativer som strider mot regelverket (høyere Iz). Steg 3: Strikk alternativer som strider mot regelverket (identisk). Steg 4: Velg alternativet «Metode A — innebygd i isolert vegg / over isolasjon»."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N27 (N27)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Effektiv Iz = tabell-Iz × alle relevante faktorer (gruppering, temperatur osv.)

Hvorfor riktig svar er riktig
Effektiv Iz = tabell-Iz × alle relevante faktorer (gruppering, temperatur osv.). Eksempel: 21 A × 0,65 = 13,7 A — samme tall som i grupperingsscenarioet, men her spørsmålet tester *formelen*, ikke konsekvensen for B16 (se N29).

Hva konseptet betyr
Dette er definisjonsoppgaven for derating. Fem steg: sted → referansemetode → tabell-Iz → multipliser faktorer → bruk i Iz ≥ In ≥ Ib. Addisjon er feil; In × Ib er meningsløs. Derating gjelder lavspenning i bolig og næring — ikke «bare høyspenning».

Praktisk eksempel fra elektrikerfaget
Montøren slår opp grunn-Iz 21 A for 2,5 mm². Gruppering 0,65 og temperatur 0,87 i teknisk rom: effektiv Iz = 21 × 0,65 × 0,87 ≈ 11,9 A. Han bruker *det* tallet i dimensjonering — ikke 21 A fra tabell alene.

⚠️ Typisk eksamensfelle
Addere faktorer i stedet for å multiplisere — eller tro effektiv Iz = In × Ib.

Hvorfor de andre svarene er feil
• Effektiv Iz = tabell-Iz + gruppering — Man multipliserer tabell-Iz med faktorer (f.eks. 0,65), ikke adderer. Addisjon gir feil resultat.
• Derating gjelder bare høyspenning — Derating gjelder absolutt lavspenningsinstallasjoner i bolig og næring — ikke bare høyspenning.
• Effektiv Iz = In × Ib — Effektiv Iz = In × Ib er ikke en gyldig formel. Iz kommer fra kabel og tabell, ikke produkt av vern og last.

Huskeregel
Effektiv Iz = tabell-Iz × gruppering × temperatur × … — multipliser, aldri adder.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Ren formelspørsmål om effektiv Iz — ikke grupperingsscenario (N29) eller temperatur ute (N34).
• Ord som avslører riktig svar: «effektiv Iz», «tabell-Iz ×», «gruppering, temperatur», «multipliser».
• Distraktorer som ofte lurer: Addisjon, «kun høyspenning», In × Ib.
• Slik eliminerer du feil svar: Riktig svar inneholder multiplikasjon av tabellverdi med faktorer. Alt med addisjon eller In×Ib er feil.

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N28","sort_in_lesson":2,"question_id":"N28","micro_lesson":{"correct_answer":"Effektiv Iz = tabell-Iz × alle relevante faktorer (gruppering, temperatur osv.)","why_correct":"Effektiv Iz = tabell-Iz × alle relevante faktorer (gruppering, temperatur osv.). Eksempel: 21 A × 0,65 = 13,7 A — samme tall som i grupperingsscenarioet, men her spørsmålet tester *formelen*, ikke konsekvensen for B16 (se N29).","concept":"Dette er definisjonsoppgaven for derating. Fem steg: sted → referansemetode → tabell-Iz → multipliser faktorer → bruk i Iz ≥ In ≥ Ib. Addisjon er feil; In × Ib er meningsløs. Derating gjelder lavspenning i bolig og næring — ikke «bare høyspenning».","practical":"Montøren slår opp grunn-Iz 21 A for 2,5 mm². Gruppering 0,65 og temperatur 0,87 i teknisk rom: effektiv Iz = 21 × 0,65 × 0,87 ≈ 11,9 A. Han bruker *det* tallet i dimensjonering — ikke 21 A fra tabell alene.","exam_trap":"Addere faktorer i stedet for å multiplisere — eller tro effektiv Iz = In × Ib.","wrong_options":[{"option_text":"Effektiv Iz = tabell-Iz + gruppering","reason":"Man multipliserer tabell-Iz med faktorer (f.eks. 0,65), ikke adderer. Addisjon gir feil resultat."},{"option_text":"Derating gjelder bare høyspenning","reason":"Derating gjelder absolutt lavspenningsinstallasjoner i bolig og næring — ikke bare høyspenning."},{"option_text":"Effektiv Iz = In × Ib","reason":"Effektiv Iz = In × Ib er ikke en gyldig formel. Iz kommer fra kabel og tabell, ikke produkt av vern og last."}],"rule":"Effektiv Iz = tabell-Iz × gruppering × temperatur × … — multipliser, aldri adder.","exam_strategy":{"look_for":"Ren formelspørsmål om effektiv Iz — ikke grupperingsscenario (N29) eller temperatur ute (N34).","keywords":"«effektiv Iz», «tabell-Iz ×», «gruppering, temperatur», «multipliser».","traps":"Addisjon, «kun høyspenning», In × Ib.","elimination":"Riktig svar inneholder multiplikasjon av tabellverdi med faktorer. Alt med addisjon eller In×Ib er feil."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N28 (N28)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: B16 (In = 16 A) > effektiv Iz — vern er for stort; kabel beskyttes ikke forsvarlig i gruppen

Hvorfor riktig svar er riktig
Fire 3G2,5 mm²-kurser i samme stålrør gir grupperingsfaktor ≈ 0,65. Effektiv Iz = 21 × 0,65 ≈ 13,7 A. B16 har In = 16 A, som er høyere enn effektiv Iz (13,7 A). Da er In > Iz — kabelen beskyttes ikke forsvarlig i gruppen. B16 er for stort (alternativet sier «for stort» i betydningen at vernet tillater mer strøm enn kabelen tåler i denne føringen).

Hva konseptet betyr
Gruppering reduserer Iz fordi flere belastede kabler deler samme varmeavgivelse i begrenset rom (rør, kabelstige). Jo flere kabler, jo lavere faktor. Eksamen tester konsekvens: vern dimensjonert for enkeltkabel alene (B16 for 2,5 mm²) kan være feil i gruppe.

Praktisk eksempel fra elektrikerfaget
Montøren skal legge fire kurser i ett rør og oppdager effektiv Iz ≈ 13,7 A. Han bytter til B10/B13 der det passer, fordeler på flere rør, eller øker tverrsnitt — han beholder ikke B16 på alle uten ny beregning.

⚠️ Typisk eksamensfelle
«2,5 mm² tåler alltid 16 A» uten gruppering. Tro gruppering øker Iz (riktig alternativ) eller bare gjelder industri .

Hvorfor de andre svarene er feil
• B16 er alltid OK fordi hver kurs er 2,5 mm² — B16 er ikke alltid OK for 2,5 mm² når gruppering reduserer effektiv Iz under 16 A.
• Gruppering gjelder bare industri — Gruppering gjelder i bolig og næring — ikke bare industri. Fire kurser i stålrør er typisk næring/bolig.
• Effektiv Iz blir høyere med flere kabler — Flere kabler i samme føring reduserer effektiv Iz — de øker den ikke.

Huskeregel
Ved gruppering: regn effektiv Iz først. Hvis In > effektiv Iz, er vernet for stort og kabelen underbeskyttet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med flere kabler i samme rør, grupperingsfaktor oppgitt, B16 på alle. Kandidaten regner effektiv Iz og sammenligner med In.
• Ord som avslører riktig svar: «grupperingsfaktor 0,65», «13,7 A», «B16», «In > effektiv Iz».
• Distraktorer som ofte lurer: Enkeltkabel-Iz uten derating. Tro B16 alltid OK for 2,5 mm².
• Slik eliminerer du feil svar: Steg 1: 21 × 0,65 ≈ 13,7 A. Steg 2: In = 16 A > 13,7 A. Steg 3: Kabel ikke beskyttet i gruppe. Steg 4: Velg alternativet «B16 (In = 16 A) > effektiv Iz — vern er for stort; kabel …».

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N29","sort_in_lesson":3,"question_id":"N29","micro_lesson":{"correct_answer":"B16 (In = 16 A) > effektiv Iz — vern er for stort; kabel beskyttes ikke forsvarlig i gruppen","why_correct":"Fire 3G2,5 mm²-kurser i samme stålrør gir grupperingsfaktor ≈ 0,65. Effektiv Iz = 21 × 0,65 ≈ 13,7 A. B16 har In = 16 A, som er høyere enn effektiv Iz (13,7 A). Da er In > Iz — kabelen beskyttes ikke forsvarlig i gruppen. B16 er for stort (alternativet sier «for stort» i betydningen at vernet tillater mer strøm enn kabelen tåler i denne føringen).","concept":"Gruppering reduserer Iz fordi flere belastede kabler deler samme varmeavgivelse i begrenset rom (rør, kabelstige). Jo flere kabler, jo lavere faktor. Eksamen tester konsekvens: vern dimensjonert for enkeltkabel alene (B16 for 2,5 mm²) kan være feil i gruppe.","practical":"Montøren skal legge fire kurser i ett rør og oppdager effektiv Iz ≈ 13,7 A. Han bytter til B10/B13 der det passer, fordeler på flere rør, eller øker tverrsnitt — han beholder ikke B16 på alle uten ny beregning.","exam_trap":"«2,5 mm² tåler alltid 16 A» uten gruppering. Tro gruppering øker Iz (riktig alternativ) eller bare gjelder industri .","wrong_options":[{"option_text":"B16 er alltid OK fordi hver kurs er 2,5 mm²","reason":"B16 er ikke alltid OK for 2,5 mm² når gruppering reduserer effektiv Iz under 16 A."},{"option_text":"Gruppering gjelder bare industri","reason":"Gruppering gjelder i bolig og næring — ikke bare industri. Fire kurser i stålrør er typisk næring/bolig."},{"option_text":"Effektiv Iz blir høyere med flere kabler","reason":"Flere kabler i samme føring reduserer effektiv Iz — de øker den ikke."}],"rule":"Ved gruppering: regn effektiv Iz først. Hvis In > effektiv Iz, er vernet for stort og kabelen underbeskyttet.","exam_strategy":{"look_for":"Scenario med flere kabler i samme rør, grupperingsfaktor oppgitt, B16 på alle. Kandidaten regner effektiv Iz og sammenligner med In.","keywords":"«grupperingsfaktor 0,65», «13,7 A», «B16», «In > effektiv Iz».","traps":"Enkeltkabel-Iz uten derating. Tro B16 alltid OK for 2,5 mm².","elimination":"Steg 1: 21 × 0,65 ≈ 13,7 A. Steg 2: In = 16 A > 13,7 A. Steg 3: Kabel ikke beskyttet i gruppe. Steg 4: Velg alternativet «B16 (In = 16 A) > effektiv Iz — vern er for stort; kabel …»."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N29 (N29)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feil referansemetode — innebygd i isolasjon gir lavere Iz enn ref. B; dimensjonering kan være for optimistisk

Hvorfor riktig svar er riktig
Kabel lagt i isolert tak er referansemetode A (innebygd i/isolert konstruksjon), ikke B (rør i vegg). Montøren som bruker Iz ≈ 21 A fra ref. B tar for høy Iz — metode A gir lavere Iz for samme 2,5 mm². Dimensjoneringen blir for optimistisk: vern og kabel kan være for svake for faktisk varmeavledning.

Hva konseptet betyr
Referansemetode bestemmes av den faktiske forlegningen, ikke av «rør» alene. Rør lagt i isolert takhelling er fortsatt dårlig varmeavledning → metode A. Eksamensfelle: «rør = alltid B». Riktig metode → riktig tabell-Iz → riktig In.

Praktisk eksempel fra elektrikerfaget
Montøren etterisolrerer loft og legger plastrør i isolasjon. Han slår opp ref. A, finner lavere Iz enn 21 A, og dimensjonerer vern deretter — kanskje B13 i stedet for B16 hvis effektiv Iz krever det.

⚠️ Typisk eksamensfelle
Anta tak = referansemetode C uten grunn, eller at 2,5 mm² har samme Iz overalt. Tro metode A gir høyere Iz enn B — det er motsatt.

Hvorfor de andre svarene er feil
• Tak er alltid ref. C — Tak er ikke «alltid» ref. C. Isolert tak med kabel innebygd i isolasjon er typisk ref. A.
• 2,5 mm² har samme Iz uansett — 2,5 mm² har ulik Iz avhengig av referansemetode og derating — aldri «samme overalt».
• Metode A gir høyere Iz enn B — Metode A gir lavere Iz enn B, ikke høyere — dårligere varmeavledning.

Huskeregel
Bestem referansemetode fra faktisk forlegning: isolert konstruksjon → A, ikke B-tabell «av vane».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montøren bruker feil tabell (ref. B) for isolert tak. Kandidaten skal kjenne A vs. B og konsekvens for Iz.
• Ord som avslører riktig svar: «isolert tak», «ref. metode A», «feil referansemetode», «lavere Iz enn ref. B».
• Distraktorer som ofte lurer: Tak = C. Rør = alltid B. Samme Iz uansett.
• Slik eliminerer du feil svar: Steg 1: Isolert tak → ref. A. Steg 2: A gir lavere Iz enn B. Steg 3: Feil tabell → for optimistisk dimensjonering. Steg 4: Velg alternativet «Feil referansemetode — innebygd i isolasjon gir lavere Iz…».

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N30","sort_in_lesson":4,"question_id":"N30","micro_lesson":{"correct_answer":"Feil referansemetode — innebygd i isolasjon gir lavere Iz enn ref. B; dimensjonering kan være for optimistisk","why_correct":"Kabel lagt i isolert tak er referansemetode A (innebygd i/isolert konstruksjon), ikke B (rør i vegg). Montøren som bruker Iz ≈ 21 A fra ref. B tar for høy Iz — metode A gir lavere Iz for samme 2,5 mm². Dimensjoneringen blir for optimistisk: vern og kabel kan være for svake for faktisk varmeavledning.","concept":"Referansemetode bestemmes av den faktiske forlegningen, ikke av «rør» alene. Rør lagt i isolert takhelling er fortsatt dårlig varmeavledning → metode A. Eksamensfelle: «rør = alltid B». Riktig metode → riktig tabell-Iz → riktig In.","practical":"Montøren etterisolrerer loft og legger plastrør i isolasjon. Han slår opp ref. A, finner lavere Iz enn 21 A, og dimensjonerer vern deretter — kanskje B13 i stedet for B16 hvis effektiv Iz krever det.","exam_trap":"Anta tak = referansemetode C uten grunn, eller at 2,5 mm² har samme Iz overalt. Tro metode A gir høyere Iz enn B — det er motsatt.","wrong_options":[{"option_text":"Tak er alltid ref. C","reason":"Tak er ikke «alltid» ref. C. Isolert tak med kabel innebygd i isolasjon er typisk ref. A."},{"option_text":"2,5 mm² har samme Iz uansett","reason":"2,5 mm² har ulik Iz avhengig av referansemetode og derating — aldri «samme overalt»."},{"option_text":"Metode A gir høyere Iz enn B","reason":"Metode A gir lavere Iz enn B, ikke høyere — dårligere varmeavledning."}],"rule":"Bestem referansemetode fra faktisk forlegning: isolert konstruksjon → A, ikke B-tabell «av vane».","exam_strategy":{"look_for":"Scenario der montøren bruker feil tabell (ref. B) for isolert tak. Kandidaten skal kjenne A vs. B og konsekvens for Iz.","keywords":"«isolert tak», «ref. metode A», «feil referansemetode», «lavere Iz enn ref. B».","traps":"Tak = C. Rør = alltid B. Samme Iz uansett.","elimination":"Steg 1: Isolert tak → ref. A. Steg 2: A gir lavere Iz enn B. Steg 3: Feil tabell → for optimistisk dimensjonering. Steg 4: Velg alternativet «Feil referansemetode — innebygd i isolasjon gir lavere Iz…»."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N30 (N30)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Gruppering av kabler i samme føring og høy omgivelsestemperatur

Hvorfor riktig svar er riktig
To faktorer som typisk *reduserer* tabell-Iz: gruppering i samme føring og høy omgivelsestemperatur. Dette er *listeoppgave* — identifiser miljøfaktorer, ikke regn scenario (N29/N34). B-karakteristikk og jordet TN-system endrer ikke kabelens tabell-Iz.

Hva konseptet betyr
Derating kommer fra *kabelens omgivelser*: flere kabler deler varme (gruppering), høy omgivelsestemperatur (loft, sol, lukket boks). Lav last og kurslengde påvirker spenningfall — ikke Iz direkte. PE-farge og 230 V nett er irrelevant for tabelloppslag.

Praktisk eksempel fra elektrikerfaget
I teknisk rom med 40 °C legger montøren fem kabler i ett rør. Han slår opp både grupperingsfaktor (52B/52C) og temperaturfaktor, multipliserer på grunn-Iz 21 A, og får kanskje ~11 A effektiv Iz — langt under «2,5 mm² = 16 A»-regelen uten derating.

⚠️ Typisk eksamensfelle
Velge «B-karakteristikk og jordet system» — høres faglig, men gjelder vern, ikke kabelens Iz.

Hvorfor de andre svarene er feil
• Lav last og kort kurslengde — Lav last og kort kurslengde påvirker spenningfall og energiforbruk, ikke tabell-Iz for strømtålighet.
• Grønn/gul PE-farge og 230 V nett — PE-farge og 230 V er standard i Norge, men endrer ikke Iz fra tabelloppslag.
• B-karakteristikk og jordet system — B-karakteristikk og jordet TN-system er valg om vern og system — ikke deratingfaktorer for kabel Iz.

Huskeregel
Iz-reduserere: gruppering + høy omgivelsestemperatur. Vernstype og PE-farge er distraktorer.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvilke to faktorer reduserer Iz» — liste, ikke scenario. Skille fra N29 (gruppering i praksis) og N34 (sol/temp).
• Ord som avslører riktig svar: «gruppering», «omgivelsestemperatur», «reduserer Iz».
• Distraktorer som ofte lurer: B-karakteristikk, jordet system, PE-farge, kurslengde — ingen endrer tabell-Iz direkte.
• Slik eliminerer du feil svar: Velg alternativet med gruppering og temperatur. Alt om verntype eller nettform er feil.

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N31","sort_in_lesson":5,"question_id":"N31","micro_lesson":{"correct_answer":"Gruppering av kabler i samme føring og høy omgivelsestemperatur","why_correct":"To faktorer som typisk *reduserer* tabell-Iz: gruppering i samme føring og høy omgivelsestemperatur. Dette er *listeoppgave* — identifiser miljøfaktorer, ikke regn scenario (N29/N34). B-karakteristikk og jordet TN-system endrer ikke kabelens tabell-Iz.","concept":"Derating kommer fra *kabelens omgivelser*: flere kabler deler varme (gruppering), høy omgivelsestemperatur (loft, sol, lukket boks). Lav last og kurslengde påvirker spenningfall — ikke Iz direkte. PE-farge og 230 V nett er irrelevant for tabelloppslag.","practical":"I teknisk rom med 40 °C legger montøren fem kabler i ett rør. Han slår opp både grupperingsfaktor (52B/52C) og temperaturfaktor, multipliserer på grunn-Iz 21 A, og får kanskje ~11 A effektiv Iz — langt under «2,5 mm² = 16 A»-regelen uten derating.","exam_trap":"Velge «B-karakteristikk og jordet system» — høres faglig, men gjelder vern, ikke kabelens Iz.","wrong_options":[{"option_text":"Lav last og kort kurslengde","reason":"Lav last og kort kurslengde påvirker spenningfall og energiforbruk, ikke tabell-Iz for strømtålighet."},{"option_text":"Grønn/gul PE-farge og 230 V nett","reason":"PE-farge og 230 V er standard i Norge, men endrer ikke Iz fra tabelloppslag."},{"option_text":"B-karakteristikk og jordet system","reason":"B-karakteristikk og jordet TN-system er valg om vern og system — ikke deratingfaktorer for kabel Iz."}],"rule":"Iz-reduserere: gruppering + høy omgivelsestemperatur. Vernstype og PE-farge er distraktorer.","exam_strategy":{"look_for":"«Hvilke to faktorer reduserer Iz» — liste, ikke scenario. Skille fra N29 (gruppering i praksis) og N34 (sol/temp).","keywords":"«gruppering», «omgivelsestemperatur», «reduserer Iz».","traps":"B-karakteristikk, jordet system, PE-farge, kurslengde — ingen endrer tabell-Iz direkte.","elimination":"Velg alternativet med gruppering og temperatur. Alt om verntype eller nettform er feil."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N31 (N31)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ref. C gir normalt høyere Iz enn ref. B for samme tverrsnitt

Hvorfor riktig svar er riktig
Klamret på betong (referansemetode C) gir normalt *høyere* Iz enn kabel i plastrør i vegg (ref. B) — samme tverrsnitt. Dette er *C vs. B*, ikke «lavest Iz» (N27) eller feil tabellvalg (N30). Bedre varmeavledning → høyere tillatt strøm.

Hva konseptet betyr
Referansemetode C utnytter god kontakt med omgivelsen (betong, fri luft). Ref. B i rør har begrenset sirkulasjon. Montøren i teknisk rom kan få høyere Iz ved C — men må fortsatt sjekke Iz ≥ In ≥ Ib. «Samme kabel overalt» finnes ikke.

Praktisk eksempel fra elektrikerfaget
Montøren klamrer 3G2,5 mm² på betong i kjeller (ref. C) og slår opp høyere Iz enn kollegaen med samme kabel i rør i stuevegg (ref. B). Han dokumenterer valgt referansemetode — ikke antar «2,5 mm² = 21 A» overalt.

⚠️ Typisk eksamensfelle
Tro ref. C gir *lavere* Iz «fordi veggen er tykk» — det er motsatt. Ikke forveksle med N27 (A er lavest blant A/B/C).

Hvorfor de andre svarene er feil
• Ref. C og B gir alltid identisk Iz — Ref. C og B gir ikke identisk Iz — varmeavledning er forskjellig.
• Ref. C gir lavere Iz fordi veggen er tykk — Tykk vegg reduserer ikke Iz for ref. C — klamret på betong gir bedre avledning, høyere Iz.
• Referansemetode påvirker ikke Iz — Referansemetode påvirker Iz direkte — det er hele poenget med metode A/B/C/D.

Huskeregel
C (klamret) > B (rør) for Iz — samme tverrsnitt. N27 handler om lavest; N32 om C vs. B.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Direkte sammenligning ref. C (klamret betong) vs. ref. B (rør i vegg) — samme tverrsnitt.
• Ord som avslører riktig svar: «klamret betong», «referansemetode C», «høyere Iz enn ref. B».
• Distraktorer som ofte lurer: Identisk Iz, «C lavere pga. vegg», «metode spiller ingen rolle».
• Slik eliminerer du feil svar: Klamret på betong = bedre kjøling enn rør → høyere Iz. Velg alternativet som sier C > B.

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N32","sort_in_lesson":6,"question_id":"N32","micro_lesson":{"correct_answer":"Ref. C gir normalt høyere Iz enn ref. B for samme tverrsnitt","why_correct":"Klamret på betong (referansemetode C) gir normalt *høyere* Iz enn kabel i plastrør i vegg (ref. B) — samme tverrsnitt. Dette er *C vs. B*, ikke «lavest Iz» (N27) eller feil tabellvalg (N30). Bedre varmeavledning → høyere tillatt strøm.","concept":"Referansemetode C utnytter god kontakt med omgivelsen (betong, fri luft). Ref. B i rør har begrenset sirkulasjon. Montøren i teknisk rom kan få høyere Iz ved C — men må fortsatt sjekke Iz ≥ In ≥ Ib. «Samme kabel overalt» finnes ikke.","practical":"Montøren klamrer 3G2,5 mm² på betong i kjeller (ref. C) og slår opp høyere Iz enn kollegaen med samme kabel i rør i stuevegg (ref. B). Han dokumenterer valgt referansemetode — ikke antar «2,5 mm² = 21 A» overalt.","exam_trap":"Tro ref. C gir *lavere* Iz «fordi veggen er tykk» — det er motsatt. Ikke forveksle med N27 (A er lavest blant A/B/C).","wrong_options":[{"option_text":"Ref. C og B gir alltid identisk Iz","reason":"Ref. C og B gir ikke identisk Iz — varmeavledning er forskjellig."},{"option_text":"Ref. C gir lavere Iz fordi veggen er tykk","reason":"Tykk vegg reduserer ikke Iz for ref. C — klamret på betong gir bedre avledning, høyere Iz."},{"option_text":"Referansemetode påvirker ikke Iz","reason":"Referansemetode påvirker Iz direkte — det er hele poenget med metode A/B/C/D."}],"rule":"C (klamret) > B (rør) for Iz — samme tverrsnitt. N27 handler om lavest; N32 om C vs. B.","exam_strategy":{"look_for":"Direkte sammenligning ref. C (klamret betong) vs. ref. B (rør i vegg) — samme tverrsnitt.","keywords":"«klamret betong», «referansemetode C», «høyere Iz enn ref. B».","traps":"Identisk Iz, «C lavere pga. vegg», «metode spiller ingen rolle».","elimination":"Klamret på betong = bedre kjøling enn rør → høyere Iz. Velg alternativet som sier C > B."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N32 (N32)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Grupperingsfaktor fra Tillegg 52B/52C — effektiv Iz reduseres; sjekk Iz ≥ In for alle kurser i gruppen

Hvorfor riktig svar er riktig
Fem kabler i samme rør (2 eksisterende + 3 nye) utløser grupperingsfaktor — *mer ekstremt* enn fire kabler i N29. Montøren må beregne effektiv Iz for *alle* kurser i gruppen og sjekke Iz ≥ In — ikke anta 2,5 mm² = 16 A. «Mater én rør til» uten derating er brannrisiko.

Hva konseptet betyr
N33 vs. N29: flere kabler → lavere grupperingsfaktor → lavere effektiv Iz. Hovedsikring dimensjonerer ikke enkeltkurser. Spenningfall er separat sjekk. Dette er *næringsbygg*-scenario med eksisterende installasjon — ny vinkel: utvidelse, ikke grønt felt.

Praktisk eksempel fra elektrikerfaget
Montøren i næringsbygg mater tre nye 2,5 mm²-kurser i rør med to belastede kurser. Han teller fem kabler totalt, slår opp grupperingsfaktor i Tillegg 52B/52C, regner effektiv Iz per kurs, og vurderer om B16 fortsatt er forsvarlig — ofte må han legge ekstra rør eller øke tverrsnitt.

⚠️ Typisk eksamensfelle
«2,5 mm² tåler 16 A uansett» — ignorerer at fem kabler reduserer Iz kraftigere enn fire (N29).

Hvorfor de andre svarene er feil
• Ingenting — 2,5 mm² tåler 16 A uansett antall kabler — 2,5 mm² tåler ikke 16 A uansett antall kabler i samme rør — gruppering reduserer effektiv Iz.
• Kun spenningfall — gruppering er valgfritt — Spenningfall er separat sjekk. Gruppering er obligatorisk vurdering, ikke valgfritt.
• Bare hovedsikringen trenger dimensjonering — Hovedsikring dimensjonerer ikke enkeltkurser — hver kurs trenger Iz ≥ In ≥ Ib.

Huskeregel
Fem kabler i én føring → grupperingsfaktor → effektiv Iz → sjekk *hver* kurs, ikke bare hovedsikring.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Næringsbygg: *fem* kabler totalt i eksisterende rør — mer ekstremt enn N29 (fire kabler).
• Ord som avslører riktig svar: «fem kabler», «tre nye + to eksisterende», «grupperingsfaktor», «Tillegg 52B/52C», «effektiv Iz».
• Distraktorer som ofte lurer: «2,5 mm² = 16 A alltid», kun spenningfall, bare hovedsikring.
• Slik eliminerer du feil svar: Tell kabler: fem → gruppering obligatorisk. Velg alternativet om grupperingsfaktor og per-kurs Iz ≥ In.

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N33","sort_in_lesson":7,"question_id":"N33","micro_lesson":{"correct_answer":"Grupperingsfaktor fra Tillegg 52B/52C — effektiv Iz reduseres; sjekk Iz ≥ In for alle kurser i gruppen","why_correct":"Fem kabler i samme rør (2 eksisterende + 3 nye) utløser grupperingsfaktor — *mer ekstremt* enn fire kabler i N29. Montøren må beregne effektiv Iz for *alle* kurser i gruppen og sjekke Iz ≥ In — ikke anta 2,5 mm² = 16 A. «Mater én rør til» uten derating er brannrisiko.","concept":"N33 vs. N29: flere kabler → lavere grupperingsfaktor → lavere effektiv Iz. Hovedsikring dimensjonerer ikke enkeltkurser. Spenningfall er separat sjekk. Dette er *næringsbygg*-scenario med eksisterende installasjon — ny vinkel: utvidelse, ikke grønt felt.","practical":"Montøren i næringsbygg mater tre nye 2,5 mm²-kurser i rør med to belastede kurser. Han teller fem kabler totalt, slår opp grupperingsfaktor i Tillegg 52B/52C, regner effektiv Iz per kurs, og vurderer om B16 fortsatt er forsvarlig — ofte må han legge ekstra rør eller øke tverrsnitt.","exam_trap":"«2,5 mm² tåler 16 A uansett» — ignorerer at fem kabler reduserer Iz kraftigere enn fire (N29).","wrong_options":[{"option_text":"Ingenting — 2,5 mm² tåler 16 A uansett antall kabler","reason":"2,5 mm² tåler ikke 16 A uansett antall kabler i samme rør — gruppering reduserer effektiv Iz."},{"option_text":"Kun spenningfall — gruppering er valgfritt","reason":"Spenningfall er separat sjekk. Gruppering er obligatorisk vurdering, ikke valgfritt."},{"option_text":"Bare hovedsikringen trenger dimensjonering","reason":"Hovedsikring dimensjonerer ikke enkeltkurser — hver kurs trenger Iz ≥ In ≥ Ib."}],"rule":"Fem kabler i én føring → grupperingsfaktor → effektiv Iz → sjekk *hver* kurs, ikke bare hovedsikring.","exam_strategy":{"look_for":"Næringsbygg: *fem* kabler totalt i eksisterende rør — mer ekstremt enn N29 (fire kabler).","keywords":"«fem kabler», «tre nye + to eksisterende», «grupperingsfaktor», «Tillegg 52B/52C», «effektiv Iz».","traps":"«2,5 mm² = 16 A alltid», kun spenningfall, bare hovedsikring.","elimination":"Tell kabler: fem → gruppering obligatorisk. Velg alternativet om grupperingsfaktor og per-kurs Iz ≥ In."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N33 (N33)';
  END IF;

  -- nek-400-normer/forlegning-faktorer/N34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Sol og lukket kapsling gir høyere temperatur → lavere effektiv Iz enn tabellverdi — dimensjonering for lav

Hvorfor riktig svar er riktig
Utendørs kabel i lukket plastboks på sørvegg med direkte sol gir høyere omgivelsestemperatur enn tabell for 25 °C innendørs. Effektiv Iz blir lavere enn tabellverdien — dimensjonering basert på innendørs tabell er for optimistisk. Sol og kapsling er temperaturderating, ikke bare IP eller UV.

Hva konseptet betyr
NEK 400 kap. 512/522 dekker ytre påvirkninger inkl. temperatur. Utendørs ≠ automatisk bedre kjøling — lukket boks i sol kan bli varmere enn innendørs. Montøren må bruke temperaturkorreksjon og eventuelt lavere In eller større tverrsnitt.

Praktisk eksempel fra elektrikerfaget
Montøren monterer boks på sørvegg og velger kabel/vern etter forhøyet omgivelsestemperatur (f.eks. 40–50 °C i boks), ikke 25 °C standard. Han vurderer også IP og UV-bestandighet — men Iz-korreksjon er kritisk for brannsikkerhet.

⚠️ Typisk eksamensfelle
«Utendørs gir alltid bedre kjøling» eller at sol kun påvirker IP . UV alene er relevant for isolasjon, men løser ikke overoppheting.

Hvorfor de andre svarene er feil
• Utendørs gir alltid bedre kjøling — Utendørs i lukket boks i sol kan gi dårligere kjøling enn innendørs — høyere temperatur, lavere Iz.
• Sol påvirker kun IP — ikke Iz — Sol påvirker omgivelsestemperatur og dermed Iz — ikke bare IP-grad.
• Kun UV-bestandighet er relevant — UV-bestandighet beskytter isolasjon mot sollys over tid, men overstyrer ikke behov for temperaturderating av Iz.

Huskeregel
Utendørs + sol + lukket kapsling → høy temperatur → lavere effektiv Iz enn innendørs tabell.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario utendørs med sol og lukket boks; montøren bruker innendørs 25 °C-tabell. Risiko = for lav Iz.
• Ord som avslører riktig svar: «sol», «lukket plastboks», «høyere temperatur», «lavere effektiv Iz».
• Distraktorer som ofte lurer: Utendørs = bedre kjøling. Kun IP. Kun UV.
• Slik eliminerer du feil svar: Steg 1: Sol + lukket boks = høy temp. Steg 2: Lavere Iz enn tabell. Steg 3: Dimensjonering for lav. Steg 4: Velg alternativet «Sol og lukket kapsling gir høyere temperatur → lavere eff…».

Teorikobling
Forlegning og derating (intro) (nek-400-normer/forlegning-faktorer)
THEORY_NEK400_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/forlegning-faktorer/N34","sort_in_lesson":8,"question_id":"N34","micro_lesson":{"correct_answer":"Sol og lukket kapsling gir høyere temperatur → lavere effektiv Iz enn tabellverdi — dimensjonering for lav","why_correct":"Utendørs kabel i lukket plastboks på sørvegg med direkte sol gir høyere omgivelsestemperatur enn tabell for 25 °C innendørs. Effektiv Iz blir lavere enn tabellverdien — dimensjonering basert på innendørs tabell er for optimistisk. Sol og kapsling er temperaturderating, ikke bare IP eller UV.","concept":"NEK 400 kap. 512/522 dekker ytre påvirkninger inkl. temperatur. Utendørs ≠ automatisk bedre kjøling — lukket boks i sol kan bli varmere enn innendørs. Montøren må bruke temperaturkorreksjon og eventuelt lavere In eller større tverrsnitt.","practical":"Montøren monterer boks på sørvegg og velger kabel/vern etter forhøyet omgivelsestemperatur (f.eks. 40–50 °C i boks), ikke 25 °C standard. Han vurderer også IP og UV-bestandighet — men Iz-korreksjon er kritisk for brannsikkerhet.","exam_trap":"«Utendørs gir alltid bedre kjøling» eller at sol kun påvirker IP . UV alene er relevant for isolasjon, men løser ikke overoppheting.","wrong_options":[{"option_text":"Utendørs gir alltid bedre kjøling","reason":"Utendørs i lukket boks i sol kan gi dårligere kjøling enn innendørs — høyere temperatur, lavere Iz."},{"option_text":"Sol påvirker kun IP — ikke Iz","reason":"Sol påvirker omgivelsestemperatur og dermed Iz — ikke bare IP-grad."},{"option_text":"Kun UV-bestandighet er relevant","reason":"UV-bestandighet beskytter isolasjon mot sollys over tid, men overstyrer ikke behov for temperaturderating av Iz."}],"rule":"Utendørs + sol + lukket kapsling → høy temperatur → lavere effektiv Iz enn innendørs tabell.","exam_strategy":{"look_for":"Scenario utendørs med sol og lukket boks; montøren bruker innendørs 25 °C-tabell. Risiko = for lav Iz.","keywords":"«sol», «lukket plastboks», «høyere temperatur», «lavere effektiv Iz».","traps":"Utendørs = bedre kjøling. Kun IP. Kun UV.","elimination":"Steg 1: Sol + lukket boks = høy temp. Steg 2: Lavere Iz enn tabell. Steg 3: Dimensjonering for lav. Steg 4: Velg alternativet «Sol og lukket kapsling gir høyere temperatur → lavere eff…»."},"theory":{"lesson_slug":"nek-400-normer/forlegning-faktorer","lesson_title":"Forlegning og derating (intro)","theory_ref":"THEORY_NEK400_PHASE2.md § L5","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/forlegning-faktorer/N34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/forlegning-faktorer/N34 (N34)';
  END IF;

  -- nek-400-normer/nek-eksamen/N35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: NEK 400 er norsk lov på lik linje med straffeloven

Hvorfor riktig svar er riktig
Påstanden i riktig alternativ er feil: NEK 400 er ikke norsk lov på lik linje med straffeloven. NEK 400 er en norm (NEK/EN) som viser anerkjent metode for å oppfylle krav i Forskrift om elektriske lavspenningsanlegg (FEL). FEL er forskrift og juridisk bindende. NEK er referansenorm som praksis bygger på — avvik krever dokumentert tilsvarende sikkerhet.

Hva konseptet betyr
Hierarki: FEL (forskrift/lov) → NEK 400 (norm/metode) → prosjektering/utførelse/verifikasjon. Eksamensfelle #1 i NEK-modulen: «NEK = lov». Straffeloven er helt irrelevant for normstatus — det er en bevisst absurd sammenligning i riktig alternativ.

Praktisk eksempel fra elektrikerfaget
Montøren følger NEK 400 i daglig arbeid fordi det er anerkjent metode under FEL, ikke fordi NEK er straffelov. Ved avvik dokumenterer han tilsvarende sikkerhet. Inspektør sjekker mot FEL og refererer til NEK.

⚠️ Typisk eksamensfelle
Spørsmålet spør hvilken påstand som er FEIL — Velg alternativet «NEK 400 er norsk lov på lik linje med straffeloven». Mange velger feilaktig B, C eller D fordi de er sanne påstander om NEK.

Hvorfor de andre svarene er feil
• NEK 400 er norm som viser hvordan FEL oppfylles — Dette er riktig: NEK 400 viser hvordan FEL oppfylles — derfor er B en sann påstand, ikke «feil».
• Avvik fra NEK krever dokumentert tilsvarende sikkerhet — Riktig: avvik fra NEK krever dokumentert tilsvarende sikkerhet — sann påstand.
• NEK 400 brukes ved prosjektering, utførelse og verifikasjon — Riktig: NEK brukes ved prosjektering, utførelse og verifikasjon — sann påstand.

Huskeregel
NEK 400 = norm, FEL = forskrift. NEK er ikke lov som straffeloven. Spørsmål om «feil påstand».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Negativ formulering: «hvilken påstand er feil». Kandidaten må skille sann NEK-forståelse fra overdrevet «NEK = lov».
• Ord som avslører riktig svar: «feil påstand», «ikke lov», «straffeloven», «norm som viser hvordan FEL oppfylles» — A er feil, B/C/D er sanne.
• Distraktorer som ofte lurer: Velge en sann påstand (B/C/D) når spørsmålet ber om den feilaktige. Tro NEK har samme juridiske status som lov.
• Slik eliminerer du feil svar: Steg 1: Les «feil». Steg 2: alternativet om NEK som straffelov er feil — det er feil. Steg 3: de andre alternativene beskriver NEK korrekt. Steg 4: Velg alternativet «NEK 400 er norsk lov på lik linje med straffeloven».

Teorikobling
NEK 400 på teoriprøven — typiske oppgavetyper (nek-400-normer/nek-eksamen)
THEORY_NEK400_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/nek-eksamen/N35","sort_in_lesson":1,"question_id":"N35","micro_lesson":{"correct_answer":"NEK 400 er norsk lov på lik linje med straffeloven","why_correct":"Påstanden i riktig alternativ er feil: NEK 400 er ikke norsk lov på lik linje med straffeloven. NEK 400 er en norm (NEK/EN) som viser anerkjent metode for å oppfylle krav i Forskrift om elektriske lavspenningsanlegg (FEL). FEL er forskrift og juridisk bindende. NEK er referansenorm som praksis bygger på — avvik krever dokumentert tilsvarende sikkerhet.","concept":"Hierarki: FEL (forskrift/lov) → NEK 400 (norm/metode) → prosjektering/utførelse/verifikasjon. Eksamensfelle #1 i NEK-modulen: «NEK = lov». Straffeloven er helt irrelevant for normstatus — det er en bevisst absurd sammenligning i riktig alternativ.","practical":"Montøren følger NEK 400 i daglig arbeid fordi det er anerkjent metode under FEL, ikke fordi NEK er straffelov. Ved avvik dokumenterer han tilsvarende sikkerhet. Inspektør sjekker mot FEL og refererer til NEK.","exam_trap":"Spørsmålet spør hvilken påstand som er FEIL — Velg alternativet «NEK 400 er norsk lov på lik linje med straffeloven». Mange velger feilaktig B, C eller D fordi de er sanne påstander om NEK.","wrong_options":[{"option_text":"NEK 400 er norm som viser hvordan FEL oppfylles","reason":"Dette er riktig: NEK 400 viser hvordan FEL oppfylles — derfor er B en sann påstand, ikke «feil»."},{"option_text":"Avvik fra NEK krever dokumentert tilsvarende sikkerhet","reason":"Riktig: avvik fra NEK krever dokumentert tilsvarende sikkerhet — sann påstand."},{"option_text":"NEK 400 brukes ved prosjektering, utførelse og verifikasjon","reason":"Riktig: NEK brukes ved prosjektering, utførelse og verifikasjon — sann påstand."}],"rule":"NEK 400 = norm, FEL = forskrift. NEK er ikke lov som straffeloven. Spørsmål om «feil påstand».","exam_strategy":{"look_for":"Negativ formulering: «hvilken påstand er feil». Kandidaten må skille sann NEK-forståelse fra overdrevet «NEK = lov».","keywords":"«feil påstand», «ikke lov», «straffeloven», «norm som viser hvordan FEL oppfylles» — A er feil, B/C/D er sanne.","traps":"Velge en sann påstand (B/C/D) når spørsmålet ber om den feilaktige. Tro NEK har samme juridiske status som lov.","elimination":"Steg 1: Les «feil». Steg 2: alternativet om NEK som straffelov er feil — det er feil. Steg 3: de andre alternativene beskriver NEK korrekt. Steg 4: Velg alternativet «NEK 400 er norsk lov på lik linje med straffeloven»."},"theory":{"lesson_slug":"nek-400-normer/nek-eksamen","lesson_title":"NEK 400 på teoriprøven — typiske oppgavetyper","theory_ref":"THEORY_NEK400_PHASE2.md § L6","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-eksamen/N35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-eksamen/N35 (N35)';
  END IF;

  -- nek-400-normer/nek-eksamen/N36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Årsak til utløsning er ikke funnet — høyere In maskerer feil/overlast; løs feil, ikke skru opp vern blindt

Hvorfor riktig svar er riktig
Hovedproblemet er at montøren hevet In fra B10 til B20 uten å finne årsaken til utløsning. Ib ved normal drift er 12–14 A — under B10 (10 A) tyder utløsning på feil, kortvarig overlast, defekt apparat eller feil kobling, ikke nødvendigvis for lite vern. Å «skru opp» vernet maskerer problemet. Iz ≥ In (21 ≥ 20) kan være oppfylt, men prosessen bryter god vernpraksis og FEL § 23-intensjon om forsvarlig anlegg.

Hva konseptet betyr
Vern skal dimensjoneres riktig — ikke brukes som «quick fix». Symptombehandling med større vern kan føre til at kabelen utsettes for langvarig overlast nær 20 A uten at vernet beskytter optimalt, og den underliggende feilen forblir. Eksamen tester profesjonell holdning, ikke bare Iz-tall.

Praktisk eksempel fra elektrikerfaget
Montøren skal finne hvorfor B10 løste ut: måle Ib, sjekke vaskemaskin, lekkasjestrøm, løse kontakter. Han bytter ikke blindt til B20. Hvis 14 A er normal drift, er B10 faktisk for lite og B16 kan være riktig — men etter bevis, ikke uten årsakssøk.

⚠️ Typisk eksamensfelle
Fokusere på «2,5 mm² tåler aldri 20 A» (B — for absolutt) eller «B20 alltid riktig» . FEL krever ikke B10 på alle stikk .

Hvorfor de andre svarene er feil
• 2,5 mm² tåler aldri 20 A under noen omstendighet — 2,5 mm² med Iz ≈ 21 A kan teknisk tåle B20 (Iz ≥ In). Problemet er prosess, ikke at 20 A er umulig på 2,5 mm².
• B20 er alltid riktig på vaskemaskin — B20 er ikke alltid riktig — avhenger av Ib og årsak til utløsning. Blind oppgradering er feil.
• FEL krever B10 på alle stikkontakter — FEL krever ikke B10 på alle stikkontakter — dimensjonering følger last og norm.

Huskeregel
Finn årsak før du endrer vern. Ikke masker feil med høyere In uten dokumentert grunnlag.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Etisk/prosess-scenario: vern byttet uten feilsøking. Kandidaten skal identifisere årsakssøk som hovedproblem.
• Ord som avslører riktig svar: «slår ut sikringen», «byttet B10 til B20», «uten årsakssøk», «maskerer feil».
• Distraktorer som ofte lurer: Fokus på tall (2,5 mm² vs. 20 A). Absolutte vernregler. FEL § om B10.
• Slik eliminerer du feil svar: Steg 1: Symptom = utløsning. Steg 2: Handling = skru opp vern uten diagnose. Steg 3: Hovedfeil = prosess. Steg 4: Velg alternativet «Årsak til utløsning er ikke funnet — høyere In maskerer f…».

Teorikobling
NEK 400 på teoriprøven — typiske oppgavetyper (nek-400-normer/nek-eksamen)
THEORY_NEK400_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N36","sort_in_lesson":2,"question_id":"N36","micro_lesson":{"correct_answer":"Årsak til utløsning er ikke funnet — høyere In maskerer feil/overlast; løs feil, ikke skru opp vern blindt","why_correct":"Hovedproblemet er at montøren hevet In fra B10 til B20 uten å finne årsaken til utløsning. Ib ved normal drift er 12–14 A — under B10 (10 A) tyder utløsning på feil, kortvarig overlast, defekt apparat eller feil kobling, ikke nødvendigvis for lite vern. Å «skru opp» vernet maskerer problemet. Iz ≥ In (21 ≥ 20) kan være oppfylt, men prosessen bryter god vernpraksis og FEL § 23-intensjon om forsvarlig anlegg.","concept":"Vern skal dimensjoneres riktig — ikke brukes som «quick fix». Symptombehandling med større vern kan føre til at kabelen utsettes for langvarig overlast nær 20 A uten at vernet beskytter optimalt, og den underliggende feilen forblir. Eksamen tester profesjonell holdning, ikke bare Iz-tall.","practical":"Montøren skal finne hvorfor B10 løste ut: måle Ib, sjekke vaskemaskin, lekkasjestrøm, løse kontakter. Han bytter ikke blindt til B20. Hvis 14 A er normal drift, er B10 faktisk for lite og B16 kan være riktig — men etter bevis, ikke uten årsakssøk.","exam_trap":"Fokusere på «2,5 mm² tåler aldri 20 A» (B — for absolutt) eller «B20 alltid riktig» . FEL krever ikke B10 på alle stikk .","wrong_options":[{"option_text":"2,5 mm² tåler aldri 20 A under noen omstendighet","reason":"2,5 mm² med Iz ≈ 21 A kan teknisk tåle B20 (Iz ≥ In). Problemet er prosess, ikke at 20 A er umulig på 2,5 mm²."},{"option_text":"B20 er alltid riktig på vaskemaskin","reason":"B20 er ikke alltid riktig — avhenger av Ib og årsak til utløsning. Blind oppgradering er feil."},{"option_text":"FEL krever B10 på alle stikkontakter","reason":"FEL krever ikke B10 på alle stikkontakter — dimensjonering følger last og norm."}],"rule":"Finn årsak før du endrer vern. Ikke masker feil med høyere In uten dokumentert grunnlag.","exam_strategy":{"look_for":"Etisk/prosess-scenario: vern byttet uten feilsøking. Kandidaten skal identifisere årsakssøk som hovedproblem.","keywords":"«slår ut sikringen», «byttet B10 til B20», «uten årsakssøk», «maskerer feil».","traps":"Fokus på tall (2,5 mm² vs. 20 A). Absolutte vernregler. FEL § om B10.","elimination":"Steg 1: Symptom = utløsning. Steg 2: Handling = skru opp vern uten diagnose. Steg 3: Hovedfeil = prosess. Steg 4: Velg alternativet «Årsak til utløsning er ikke funnet — høyere In maskerer f…»."},"theory":{"lesson_slug":"nek-400-normer/nek-eksamen","lesson_title":"NEK 400 på teoriprøven — typiske oppgavetyper","theory_ref":"THEORY_NEK400_PHASE2.md § L6","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-eksamen/N36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-eksamen/N36 (N36)';
  END IF;

  -- nek-400-normer/nek-eksamen/N37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Brudd på FEL § 12 — kontroll, dokumentasjon og erklæring kreves før bruk

Hvorfor riktig svar er riktig
FEL § 12 krever at elektriske anlegg skal kontrolleres, dokumenteres og erklæres før idriftsettelse. Muntlig «alt fungerer» uten målerapport og samsvarserklæring er brudd på forskriften. Eier skal ha dokumentasjon. Internkontroll i bedriften erstatter ikke overlevering til eier. NEK 400-6 beskriver hva som testes — FEL sier at det skal gjøres og dokumenteres.

Hva konseptet betyr
Verifikasjon er juridisk plikt (FEL), ikke valgfri god praksis. Samsvarserklæring, måleresultater og kontroll omfatter isolasjon, kontinuitet, polaritet, RCD der aktuelt osv. Type 5-oppgave på eksamen: scenario + riktig regelverkshjemmel.

Praktisk eksempel fra elektrikerfaget
Montøren fullfører boliginstallasjon, utfører målinger per NEK 400-6, fyller ut samsvarserklæring og overleverer til eier. Muntlig OK alene holder ikke ved tilsyn eller forsikringssak.

⚠️ Typisk eksamensfelle
Tro små boliger (< 50 m²) er unntatt eller at internkontroll erstatter eierdokumentasjon . NEK 400-6 alene uten FEL er halv sannhet.

Hvorfor de andre svarene er feil
• OK i bolig under 50 m² — Boligstørrelse fritar ikke for FEL § 12 krav om kontroll og dokumentasjon før bruk.
• Internkontrollskjema i bedriften erstatter overlevering til eier — Internkontroll er bedriftens system — den erstatter ikke samsvarserklæring til anleggseier.
• Verifikasjon er NEK 400-6 alene — FEL har ingen krav — NEK 400-6 sier hvordan verifiseres — FEL § 12 sier at det skal gjøres og dokumenteres. Begge gjelder.

Huskeregel
Ferdig anlegg → kontroll + dokumentasjon + samsvarserklæring (FEL § 12) før bruk.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Overleveringsscenario uten dokumentasjon. Kandidaten kjenner FEL § 12 som juridisk krav.
• Ord som avslører riktig svar: «muntlig alt fungerer», «samsvarserklæring», «FEL § 12», «kontroll og dokumentasjon».
• Distraktorer som ofte lurer: Små boliger unntatt. Internkontroll = nok. Bare NEK 400-6.
• Slik eliminerer du feil svar: Steg 1: Ingen dokumentasjon ved overlevering. Steg 2: FEL § 12 krever kontroll/erklæring. Steg 3: Velg alternativet «Brudd på FEL § 12 — kontroll, dokumentasjon og erklæring …».

Teorikobling
NEK 400 på teoriprøven — typiske oppgavetyper (nek-400-normer/nek-eksamen)
THEORY_NEK400_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K01","seed_key":"nek-400-normer/nek-eksamen/N37","sort_in_lesson":3,"question_id":"N37","micro_lesson":{"correct_answer":"Brudd på FEL § 12 — kontroll, dokumentasjon og erklæring kreves før bruk","why_correct":"FEL § 12 krever at elektriske anlegg skal kontrolleres, dokumenteres og erklæres før idriftsettelse. Muntlig «alt fungerer» uten målerapport og samsvarserklæring er brudd på forskriften. Eier skal ha dokumentasjon. Internkontroll i bedriften erstatter ikke overlevering til eier. NEK 400-6 beskriver hva som testes — FEL sier at det skal gjøres og dokumenteres.","concept":"Verifikasjon er juridisk plikt (FEL), ikke valgfri god praksis. Samsvarserklæring, måleresultater og kontroll omfatter isolasjon, kontinuitet, polaritet, RCD der aktuelt osv. Type 5-oppgave på eksamen: scenario + riktig regelverkshjemmel.","practical":"Montøren fullfører boliginstallasjon, utfører målinger per NEK 400-6, fyller ut samsvarserklæring og overleverer til eier. Muntlig OK alene holder ikke ved tilsyn eller forsikringssak.","exam_trap":"Tro små boliger (< 50 m²) er unntatt eller at internkontroll erstatter eierdokumentasjon . NEK 400-6 alene uten FEL er halv sannhet.","wrong_options":[{"option_text":"OK i bolig under 50 m²","reason":"Boligstørrelse fritar ikke for FEL § 12 krav om kontroll og dokumentasjon før bruk."},{"option_text":"Internkontrollskjema i bedriften erstatter overlevering til eier","reason":"Internkontroll er bedriftens system — den erstatter ikke samsvarserklæring til anleggseier."},{"option_text":"Verifikasjon er NEK 400-6 alene — FEL har ingen krav","reason":"NEK 400-6 sier hvordan verifiseres — FEL § 12 sier at det skal gjøres og dokumenteres. Begge gjelder."}],"rule":"Ferdig anlegg → kontroll + dokumentasjon + samsvarserklæring (FEL § 12) før bruk.","exam_strategy":{"look_for":"Overleveringsscenario uten dokumentasjon. Kandidaten kjenner FEL § 12 som juridisk krav.","keywords":"«muntlig alt fungerer», «samsvarserklæring», «FEL § 12», «kontroll og dokumentasjon».","traps":"Små boliger unntatt. Internkontroll = nok. Bare NEK 400-6.","elimination":"Steg 1: Ingen dokumentasjon ved overlevering. Steg 2: FEL § 12 krever kontroll/erklæring. Steg 3: Velg alternativet «Brudd på FEL § 12 — kontroll, dokumentasjon og erklæring …»."},"theory":{"lesson_slug":"nek-400-normer/nek-eksamen","lesson_title":"NEK 400 på teoriprøven — typiske oppgavetyper","theory_ref":"THEORY_NEK400_PHASE2.md § L6","competence_ref":"K01"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-eksamen/N37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-eksamen/N37 (N37)';
  END IF;

  -- nek-400-normer/nek-eksamen/N38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: NEK 400-5 kap. 512 / 522

Hvorfor riktig svar er riktig
Krav til IP-grad (ingress protection) og ytre påvirkninger for utstyr og ledningssystemer finnes i NEK 400-5 kapittel 512 (utstyr) og 522 (ledningssystemer). Dette er del 5 av normen — valg av utstyr og installasjonsmetoder med hensyn til miljø. Kap. 43 handler om beskyttelse mot elektrisk sjokk m.m., ikke primært IP-tabeller. NEK 400-7-722 er elbillading. FEL § 27 gjelder spenningfall, ikke IP.

Hva konseptet betyr
NEK 400 er delt i deler (-1 til -7). Del 5 (512/522) dekker utstyr og ledningssystemers egnethet for omgivelser — IP, fukt, støv, mekanisk påkjenning. Montøren slår opp riktig del når eksamen spør «hvor finner du …».

Praktisk eksempel fra elektrikerfaget
Montøren velger stikkontakt IP44 for bad og IP65 for utendørs boks — grunnlaget ligger i NEK 400-5 kap. 512 for utstyr og 522 for hvordan ledningssystemet beskyttes.

⚠️ Typisk eksamensfelle
Velge «kun kap. 43» (generell beskyttelse) eller 722 (elbil) eller FEL § 27 (spenningfall).

Hvorfor de andre svarene er feil
• Kun i NEK 400 kap. 43 — Kap. 43 dekker beskyttelsestiltak generelt, ikke primært IP-grad og ytre påvirkning for utstyr/ledning i del 5.
• NEK 400-7-722 — NEK 400-7-722 gjelder elbillading — ikke generell IP for utstyr og ledningssystemer.
• FEL § 27 — FEL § 27 regulerer spenningfall i forbrukerens anlegg — ikke IP-klassifisering.

Huskeregel
IP og ytre påvirkning → NEK 400-5 kap. 512 (utstyr) og 522 (ledningssystemer).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Normstruktur-spørsmål: hvor i NEK 400:2022 finnes IP og ytre påvirkning. Kandidaten kjenner del 5 kap. 512/522.
• Ord som avslører riktig svar: «IP-grad», «ytre påvirkninger», «NEK 400-5», «kap. 512 / 522».
• Distraktorer som ofte lurer: Kap. 43. 722 elbil. FEL § 27 spenningfall.
• Slik eliminerer du feil svar: Steg 1: IP = del 5. Steg 2: 512 utstyr, 522 ledning. Steg 3: Strikk alternativer som strider mot regelverket, C, D. Steg 4: Velg alternativet «NEK 400-5 kap. 512 / 522».

Teorikobling
NEK 400 på teoriprøven — typiske oppgavetyper (nek-400-normer/nek-eksamen)
THEORY_NEK400_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N38","sort_in_lesson":4,"question_id":"N38","micro_lesson":{"correct_answer":"NEK 400-5 kap. 512 / 522","why_correct":"Krav til IP-grad (ingress protection) og ytre påvirkninger for utstyr og ledningssystemer finnes i NEK 400-5 kapittel 512 (utstyr) og 522 (ledningssystemer). Dette er del 5 av normen — valg av utstyr og installasjonsmetoder med hensyn til miljø. Kap. 43 handler om beskyttelse mot elektrisk sjokk m.m., ikke primært IP-tabeller. NEK 400-7-722 er elbillading. FEL § 27 gjelder spenningfall, ikke IP.","concept":"NEK 400 er delt i deler (-1 til -7). Del 5 (512/522) dekker utstyr og ledningssystemers egnethet for omgivelser — IP, fukt, støv, mekanisk påkjenning. Montøren slår opp riktig del når eksamen spør «hvor finner du …».","practical":"Montøren velger stikkontakt IP44 for bad og IP65 for utendørs boks — grunnlaget ligger i NEK 400-5 kap. 512 for utstyr og 522 for hvordan ledningssystemet beskyttes.","exam_trap":"Velge «kun kap. 43» (generell beskyttelse) eller 722 (elbil) eller FEL § 27 (spenningfall).","wrong_options":[{"option_text":"Kun i NEK 400 kap. 43","reason":"Kap. 43 dekker beskyttelsestiltak generelt, ikke primært IP-grad og ytre påvirkning for utstyr/ledning i del 5."},{"option_text":"NEK 400-7-722","reason":"NEK 400-7-722 gjelder elbillading — ikke generell IP for utstyr og ledningssystemer."},{"option_text":"FEL § 27","reason":"FEL § 27 regulerer spenningfall i forbrukerens anlegg — ikke IP-klassifisering."}],"rule":"IP og ytre påvirkning → NEK 400-5 kap. 512 (utstyr) og 522 (ledningssystemer).","exam_strategy":{"look_for":"Normstruktur-spørsmål: hvor i NEK 400:2022 finnes IP og ytre påvirkning. Kandidaten kjenner del 5 kap. 512/522.","keywords":"«IP-grad», «ytre påvirkninger», «NEK 400-5», «kap. 512 / 522».","traps":"Kap. 43. 722 elbil. FEL § 27 spenningfall.","elimination":"Steg 1: IP = del 5. Steg 2: 512 utstyr, 522 ledning. Steg 3: Strikk alternativer som strider mot regelverket, C, D. Steg 4: Velg alternativet «NEK 400-5 kap. 512 / 522»."},"theory":{"lesson_slug":"nek-400-normer/nek-eksamen","lesson_title":"NEK 400 på teoriprøven — typiske oppgavetyper","theory_ref":"THEORY_NEK400_PHASE2.md § L6","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-eksamen/N38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-eksamen/N38 (N38)';
  END IF;

  -- nek-400-normer/nek-eksamen/N39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: In = 25 A > Iz ≈ 21 A — kabel beskyttes ikke forsvarlig

Hvorfor riktig svar er riktig
Bereder 5500 W ved 230 V gir Ib ≈ 5500/230 ≈ 23,9 A. B25 gir In = 25 A. Kabel 3G2,5 mm² i plastrør har Iz ≈ 21 A. Her er In (25 A) > Iz (21 A) — kravet Iz ≥ In er brutt. Kabelen beskyttes ikke forsvarlig selv om Ib ≤ In. riktig alternativ (B25 for lite) er feil fordi Ib ≈ 24 A < In 25 A — vernet er stort nok for lasten, men for stort for kabelen.

Hva konseptet betyr
Klassisk eksamensoppgave: fokus på Iz ≥ In, ikke bare In ≥ Ib. Montøren kan ha tenkt «bereder trenger kraftig vern» uten å sjekke kabel. Løsning: større kabel (4 mm², Iz ≈ 28 A) med B25, eller lavere In med bekreftet Iz ≥ In og tilstrekkelig In ≥ Ib.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer berederkurs: regner 24 A, ser at B25 på 2,5 mm² gir In > Iz. Han oppgraderer til 4 mm² eller velger B20 hvis Iz og Ib tillater — dokumenterer kjeden.

⚠️ Typisk eksamensfelle
Velge B fordi «24 A trenger mer enn B20» — ignorerer at hovedbruddet er In > Iz. riktig alternativ (alltid 6 mm²) er for absolutt.

Hvorfor de andre svarene er feil
• Ib ≈ 24 A — B25 er for lite vern — Ib ≈ 24 A er under In 25 A — vernet er ikke «for lite» for lasten. Hovedavviket er In > Iz, ikke In < Ib.
• 5500 W krever alltid 6 mm² uten unntak — 5500 W krever ikke alltid 6 mm² — 4 mm² kan holde med riktig In når Iz ≥ In ≥ Ib oppfylles.
• B25 kan aldri brukes på bereder — B25 kan brukes på bereder med tilstrekkelig kabeltverrsnitt — problemet er 2,5 mm² med B25.

Huskeregel
Sjekk Iz ≥ In først ved «for stort vern»-scenario. In > Iz = kabel underbeskyttet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Bereder + 2,5 mm² + høyt vern (B25). Kandidaten regner Ib og sammenligner In med Iz.
• Ord som avslører riktig svar: «5500 W», «B25», «Iz ≈ 21 A», «In > Iz», «kabel beskyttes ikke».
• Distraktorer som ofte lurer: Tro B25 er for lite vern . Alltid 6 mm² . B25 aldri på bereder .
• Slik eliminerer du feil svar: Steg 1: Ib ≈ 24 A. Steg 2: In = 25 A ≥ Ib OK. Steg 3: Iz = 21 A < In 25 A — brudd. Steg 4: Velg alternativet «In = 25 A > Iz ≈ 21 A — kabel beskyttes ikke forsvarlig».

Teorikobling
NEK 400 på teoriprøven — typiske oppgavetyper (nek-400-normer/nek-eksamen)
THEORY_NEK400_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N39","sort_in_lesson":5,"question_id":"N39","micro_lesson":{"correct_answer":"In = 25 A > Iz ≈ 21 A — kabel beskyttes ikke forsvarlig","why_correct":"Bereder 5500 W ved 230 V gir Ib ≈ 5500/230 ≈ 23,9 A. B25 gir In = 25 A. Kabel 3G2,5 mm² i plastrør har Iz ≈ 21 A. Her er In (25 A) > Iz (21 A) — kravet Iz ≥ In er brutt. Kabelen beskyttes ikke forsvarlig selv om Ib ≤ In. riktig alternativ (B25 for lite) er feil fordi Ib ≈ 24 A < In 25 A — vernet er stort nok for lasten, men for stort for kabelen.","concept":"Klassisk eksamensoppgave: fokus på Iz ≥ In, ikke bare In ≥ Ib. Montøren kan ha tenkt «bereder trenger kraftig vern» uten å sjekke kabel. Løsning: større kabel (4 mm², Iz ≈ 28 A) med B25, eller lavere In med bekreftet Iz ≥ In og tilstrekkelig In ≥ Ib.","practical":"Montøren dimensjonerer berederkurs: regner 24 A, ser at B25 på 2,5 mm² gir In > Iz. Han oppgraderer til 4 mm² eller velger B20 hvis Iz og Ib tillater — dokumenterer kjeden.","exam_trap":"Velge B fordi «24 A trenger mer enn B20» — ignorerer at hovedbruddet er In > Iz. riktig alternativ (alltid 6 mm²) er for absolutt.","wrong_options":[{"option_text":"Ib ≈ 24 A — B25 er for lite vern","reason":"Ib ≈ 24 A er under In 25 A — vernet er ikke «for lite» for lasten. Hovedavviket er In > Iz, ikke In < Ib."},{"option_text":"5500 W krever alltid 6 mm² uten unntak","reason":"5500 W krever ikke alltid 6 mm² — 4 mm² kan holde med riktig In når Iz ≥ In ≥ Ib oppfylles."},{"option_text":"B25 kan aldri brukes på bereder","reason":"B25 kan brukes på bereder med tilstrekkelig kabeltverrsnitt — problemet er 2,5 mm² med B25."}],"rule":"Sjekk Iz ≥ In først ved «for stort vern»-scenario. In > Iz = kabel underbeskyttet.","exam_strategy":{"look_for":"Bereder + 2,5 mm² + høyt vern (B25). Kandidaten regner Ib og sammenligner In med Iz.","keywords":"«5500 W», «B25», «Iz ≈ 21 A», «In > Iz», «kabel beskyttes ikke».","traps":"Tro B25 er for lite vern . Alltid 6 mm² . B25 aldri på bereder .","elimination":"Steg 1: Ib ≈ 24 A. Steg 2: In = 25 A ≥ Ib OK. Steg 3: Iz = 21 A < In 25 A — brudd. Steg 4: Velg alternativet «In = 25 A > Iz ≈ 21 A — kabel beskyttes ikke forsvarlig»."},"theory":{"lesson_slug":"nek-400-normer/nek-eksamen","lesson_title":"NEK 400 på teoriprøven — typiske oppgavetyper","theory_ref":"THEORY_NEK400_PHASE2.md § L6","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-eksamen/N39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-eksamen/N39 (N39)';
  END IF;

  -- nek-400-normer/nek-eksamen/N40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: FEL § 27 — supplert av NEK 400 kap. 52 / beregning

Hvorfor riktig svar er riktig
Krav om spenningfall i forbrukerens anlegg følger Forskrift om elektriske lavspenningsanlegg (FEL) § 27. NEK 400 kap. 52 og tilhørende beregninger supplerer med metode og grenseverdier (typisk 3 % for belysning, 5 % for andre forbrukere fra hovedfordeling). Strømdimensjonering (Iz ≥ In ≥ Ib) og spenningfall er to separate sjekker — begge må oppfylles.

Hva konseptet betyr
Topp 10-felle i modulen: spenningfall glemt. Lang kurs (45 m garasje) kan ha OK Iz men for høyt spenningfall. FEL § 27 er forskriftshjemmel; NEK gir beregning. § 9, internkontroll og «valgfritt i bolig» er feil spor.

Praktisk eksempel fra elektrikerfaget
Montøren dimensjonerer 45 m kurs til garasje: beregner Ib og Iz, deretter spenningfall ΔU = f(I, L, S, materiale). Hvis over grense, øker han tverrsnitt eller reduserer lengde — selv om Iz-kjeden var OK.

⚠️ Typisk eksamensfelle
Tro spenningfall er valgfritt i bolig eller finnes kun i internkontroll . FEL § 9 handler om andre forhold — ikke spenningfall som § 27.

Hvorfor de andre svarene er feil
• FEL § 9 — FEL § 9 omhandler ikke spenningfall i forbrukerens anlegg — § 27 er riktig hjemmel.
• Internkontrollforskriften alene — Internkontrollforskriften alene dekker ikke spenningfallkrav — FEL § 27 + NEK beregning gjelder.
• Ingen krav — spenningfall er valgfritt i bolig — Spenningfall er ikke valgfritt i bolig — det er lovkrav med normativ beregning.

Huskeregel
To sjekker: (1) Iz ≥ In ≥ Ib, (2) spenningfall FEL § 27 + NEK kap. 52. Lang kurs → alltid regn ΔU.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario med lang kurs der Ib og Iz er OK, men spenningfall glemt. Spørsmål om regelverkshjemmel for spenningfall.
• Ord som avslører riktig svar: «spenningfall», «FEL § 27», «NEK 400 kap. 52», «45 m garasje».
• Distraktorer som ofte lurer: FEL § 9. Kun internkontroll. Valgfritt i bolig.
• Slik eliminerer du feil svar: Steg 1: Spenningfall = egen sjekk ved siden av Iz. Steg 2: FEL § 27 er hjemmel. Steg 3: NEK kap. 52 beregning. Steg 4: Velg alternativet «FEL § 27 — supplert av NEK 400 kap. 52 / beregning».

Teorikobling
NEK 400 på teoriprøven — typiske oppgavetyper (nek-400-normer/nek-eksamen)
THEORY_NEK400_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"nek-400-normer","content_version":"1.0.0","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K02","seed_key":"nek-400-normer/nek-eksamen/N40","sort_in_lesson":6,"question_id":"N40","micro_lesson":{"correct_answer":"FEL § 27 — supplert av NEK 400 kap. 52 / beregning","why_correct":"Krav om spenningfall i forbrukerens anlegg følger Forskrift om elektriske lavspenningsanlegg (FEL) § 27. NEK 400 kap. 52 og tilhørende beregninger supplerer med metode og grenseverdier (typisk 3 % for belysning, 5 % for andre forbrukere fra hovedfordeling). Strømdimensjonering (Iz ≥ In ≥ Ib) og spenningfall er to separate sjekker — begge må oppfylles.","concept":"Topp 10-felle i modulen: spenningfall glemt. Lang kurs (45 m garasje) kan ha OK Iz men for høyt spenningfall. FEL § 27 er forskriftshjemmel; NEK gir beregning. § 9, internkontroll og «valgfritt i bolig» er feil spor.","practical":"Montøren dimensjonerer 45 m kurs til garasje: beregner Ib og Iz, deretter spenningfall ΔU = f(I, L, S, materiale). Hvis over grense, øker han tverrsnitt eller reduserer lengde — selv om Iz-kjeden var OK.","exam_trap":"Tro spenningfall er valgfritt i bolig eller finnes kun i internkontroll . FEL § 9 handler om andre forhold — ikke spenningfall som § 27.","wrong_options":[{"option_text":"FEL § 9","reason":"FEL § 9 omhandler ikke spenningfall i forbrukerens anlegg — § 27 er riktig hjemmel."},{"option_text":"Internkontrollforskriften alene","reason":"Internkontrollforskriften alene dekker ikke spenningfallkrav — FEL § 27 + NEK beregning gjelder."},{"option_text":"Ingen krav — spenningfall er valgfritt i bolig","reason":"Spenningfall er ikke valgfritt i bolig — det er lovkrav med normativ beregning."}],"rule":"To sjekker: (1) Iz ≥ In ≥ Ib, (2) spenningfall FEL § 27 + NEK kap. 52. Lang kurs → alltid regn ΔU.","exam_strategy":{"look_for":"Scenario med lang kurs der Ib og Iz er OK, men spenningfall glemt. Spørsmål om regelverkshjemmel for spenningfall.","keywords":"«spenningfall», «FEL § 27», «NEK 400 kap. 52», «45 m garasje».","traps":"FEL § 9. Kun internkontroll. Valgfritt i bolig.","elimination":"Steg 1: Spenningfall = egen sjekk ved siden av Iz. Steg 2: FEL § 27 er hjemmel. Steg 3: NEK kap. 52 beregning. Steg 4: Velg alternativet «FEL § 27 — supplert av NEK 400 kap. 52 / beregning»."},"theory":{"lesson_slug":"nek-400-normer/nek-eksamen","lesson_title":"NEK 400 på teoriprøven — typiske oppgavetyper","theory_ref":"THEORY_NEK400_PHASE2.md § L6","competence_ref":"K02"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'nek-400-normer/nek-eksamen/N40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key nek-400-normer/nek-eksamen/N40 (N40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'nek-400-normer'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v1
FROM public.questions
WHERE metadata->>'explanation_version' = '1.0.0'
  AND metadata->>'module_slug' = 'nek-400-normer';
-- Expected: 40

SELECT metadata->>'seed_key' AS seed_key,
       LENGTH(explanation) AS explanation_len,
       metadata->>'explanation_version' AS ev
FROM public.questions
WHERE metadata->>'module_slug' = 'nek-400-normer'
ORDER BY metadata->>'seed_key'
LIMIT 5;