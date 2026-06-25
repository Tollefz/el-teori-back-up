-- Phase 2 Belysning micro-lesson explanations v1 (source V2 · explanation_version 2.0.0)
-- Run AFTER phase2_belysning_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_BELYSNING_V2.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_belysning_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- belysning/lys-grunnbegreper/BL01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Sammenlign lumen (lm) og lm/W** — LED kan gi **nok opplevd lys** til **langt lavere watt**

Hva spørsmålet tester
Scenarioet tester om kandidaten kan forklare LED-erstatning uten å falle tilbake på watt som eneste målestokk. Kunden ser 50 W mot 5 W og konkluderer med mørkere rom — en klassisk misforståelse fra glødepæretiden. Riktig faglig svar sammenligner lumen per armatur og lm/W mellom teknologier, og erkjenner at lavere total lm kan fortsatt oppleves tilstrekkelig når effektiviteten er høy og optikken er bedre. Spørsmålet skiller belysningsmodulens begreper fra energiregning i vekselstrøm.

Faglig forklaring
Lumen beskriver total lysmengde fra kilden, mens lm/W beskriver hvor mye lys du får per watt — nøkkeltall for energieffektiv drift. Halogen GU10 ligger typisk rundt 12–15 lm/W, mens moderne LED ofte ligger langt høyere. Lavere watt på merkeplate betyr derfor ikke automatisk utilstrekkelig belysning; det betyr at teknologien er mer effektiv. Montøren sammenligner lm per punkt, vurderer strålevinkel og plassering, og forklarer at summen lm kan være lavere enn før uten at rommet nødvendigvis oppleves mørkere.

Praktisk montørscenario
Montøren åpner emballasje og merkeplater for begge armaturtypene og viser eieren tallene side om side: halogen ~750 lm ved 50 W mot LED ~500 lm ved 5 W. Han forklarer at LED gir omtrent ti ganger mer lys per watt, og at fem punkter à 500 lm kan gi jevn stuebelysning med betydelig lavere effekt. Han nevner at dimmerkompatibilitet og eventuell justering av antall punkter hører til produktvalg — ikke kWh-regning på stedet.

⚠️ Typisk eksamensfelle
Kandidater velger alternativet om at lavere watt alltid gir mørkere rom, fordi stemmen «5 W er jo ingenting» føles intuitivt riktig. Eksamen tester nettopp dette skillet: watt er effekt, lumen er lysmengde, og lm/W er effektivitet — tre ulike størrelser som ikke kan byttes om.

Hvorfor de andre alternativene er feil
• 5 W gir alltid mindre lys — hun må beholde halogen — Lavere watt betyr lavere effektforbruk, ikke automatisk for lite lys. Halogen kan ha høyere lm per punkt, men LED kan gi tilstrekkelig opplevd lys med langt lavere watt når lm/W er høy.
• Watt er det eneste som teller på merkeplate — Merkeplate viser watt, lumen, kelvin og ofte Ra — watt alene sier ingenting om hvor lyst rommet blir. Sammenligning krever lm og lm/W, ikke bare effekt.
• Halogen er alltid lysere fordi den bruker mer strøm — Mer strøm gir ikke automatisk mer opplevd lys når teknologien skifter. LED kan levere sammenlignbar eller bedre belysning ved brøkdelen av watt når lm og optikk er riktig valgt.

Huskeregel
Watt = strøm · lm = lysmengde · lm/W = effektivitet. Sammenlign lm, ikke bare W.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der kunden sammenligner gammel og ny watt uten å se på lumen. Kandidaten skal peke på lm og lm/W som riktig forklaring.
• Ord som avslører riktig svar: «lumen», «lm/W», «lavere watt men nok lys» og «sammenlign lm» er fasitmarkører i belysningsmodulen.
• Distraktorer som ofte lurer: «Watt alene avgjør» og «mer strøm = mer lys» er Phase 1-feil som eksamen gjentar bevisst.
• Slik eliminerer du feil svar: Steg 1: Er det watt-sammenligning uten lm? Steg 2: Strikk «alltid mørkere ved lavere W». Steg 3: Velg lm/lm/W-forklaring.

Teorikobling
Lysmengde, lumen, lux, candela, kelvin (belysning/lys-grunnbegreper)
THEORY_BELYSNING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lys-grunnbegreper/BL01","sort_in_lesson":1,"question_id":"BL01","micro_lesson":{"correct_answer":"**Sammenlign lumen (lm) og lm/W** — LED kan gi **nok opplevd lys** til **langt lavere watt**","why_correct":"Scenarioet tester om kandidaten kan forklare LED-erstatning uten å falle tilbake på watt som eneste målestokk. Kunden ser 50 W mot 5 W og konkluderer med mørkere rom — en klassisk misforståelse fra glødepæretiden. Riktig faglig svar sammenligner lumen per armatur og lm/W mellom teknologier, og erkjenner at lavere total lm kan fortsatt oppleves tilstrekkelig når effektiviteten er høy og optikken er bedre. Spørsmålet skiller belysningsmodulens begreper fra energiregning i vekselstrøm.","concept":"Lumen beskriver total lysmengde fra kilden, mens lm/W beskriver hvor mye lys du får per watt — nøkkeltall for energieffektiv drift. Halogen GU10 ligger typisk rundt 12–15 lm/W, mens moderne LED ofte ligger langt høyere. Lavere watt på merkeplate betyr derfor ikke automatisk utilstrekkelig belysning; det betyr at teknologien er mer effektiv. Montøren sammenligner lm per punkt, vurderer strålevinkel og plassering, og forklarer at summen lm kan være lavere enn før uten at rommet nødvendigvis oppleves mørkere.","practical":"Montøren åpner emballasje og merkeplater for begge armaturtypene og viser eieren tallene side om side: halogen ~750 lm ved 50 W mot LED ~500 lm ved 5 W. Han forklarer at LED gir omtrent ti ganger mer lys per watt, og at fem punkter à 500 lm kan gi jevn stuebelysning med betydelig lavere effekt. Han nevner at dimmerkompatibilitet og eventuell justering av antall punkter hører til produktvalg — ikke kWh-regning på stedet.","exam_trap":"Kandidater velger alternativet om at lavere watt alltid gir mørkere rom, fordi stemmen «5 W er jo ingenting» føles intuitivt riktig. Eksamen tester nettopp dette skillet: watt er effekt, lumen er lysmengde, og lm/W er effektivitet — tre ulike størrelser som ikke kan byttes om.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"5 W gir alltid mindre lys — hun må beholde halogen","reason":"Lavere watt betyr lavere effektforbruk, ikke automatisk for lite lys. Halogen kan ha høyere lm per punkt, men LED kan gi tilstrekkelig opplevd lys med langt lavere watt når lm/W er høy."},{"option_text":"Watt er det eneste som teller på merkeplate","reason":"Merkeplate viser watt, lumen, kelvin og ofte Ra — watt alene sier ingenting om hvor lyst rommet blir. Sammenligning krever lm og lm/W, ikke bare effekt."},{"option_text":"Halogen er alltid lysere fordi den bruker mer strøm","reason":"Mer strøm gir ikke automatisk mer opplevd lys når teknologien skifter. LED kan levere sammenlignbar eller bedre belysning ved brøkdelen av watt når lm og optikk er riktig valgt."}],"rule":"Watt = strøm · lm = lysmengde · lm/W = effektivitet. Sammenlign lm, ikke bare W.","exam_strategy":{"look_for":"Scenario der kunden sammenligner gammel og ny watt uten å se på lumen. Kandidaten skal peke på lm og lm/W som riktig forklaring.","keywords":"«lumen», «lm/W», «lavere watt men nok lys» og «sammenlign lm» er fasitmarkører i belysningsmodulen.","traps":"«Watt alene avgjør» og «mer strøm = mer lys» er Phase 1-feil som eksamen gjentar bevisst.","elimination":"Steg 1: Er det watt-sammenligning uten lm? Steg 2: Strikk «alltid mørkere ved lavere W». Steg 3: Velg lm/lm/W-forklaring."},"theory":{"lesson_slug":"belysning/lys-grunnbegreper","lesson_title":"Lysmengde, lumen, lux, candela, kelvin","theory_ref":"THEORY_BELYSNING_PHASE2.md § L1","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lys-grunnbegreper/BL01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lys-grunnbegreper/BL01 (BL01)';
  END IF;

  -- belysning/lys-grunnbegreper/BL02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Lux på benken** avhenger av **plassering og avstand** — lm fra kilden gir **ulike lux** på flaten

Hva spørsmålet tester
Spørsmålet tester skillet mellom lumen på armaturen og lux på arbeidsflaten. En kraftig downlight midt i tak over en lang benk gir ofte skygge der montøren står — ikke fordi lm-tallet er lavt, men fordi lyset kommer bak brukeren og avstanden til flaten er stor. Kandidaten skal forstå at samme kilde gir ulik belysningsstyrke avhengig av hvor lyset plasseres og hvor langt unna arbeidsflaten er.

Faglig forklaring
Lumen er total lysflux fra kilden — uavhengig av hvor i rommet du står. Lux er lumen per kvadratmeter på en bestemt flate, og avhenger av avstand, vinkel og hvor mye av lyset som faktisk treffer flaten. Downlight montert midt i tak over fire meter benk gir høyere lux rett under lampen enn ved benkens ende, og kroppen kan kaste skygge. Mer watt uten bedre plassering løser ikke grunnproblemet — det er et lux- og plasseringsproblem, ikke bare lm-mangel.

Praktisk montørscenario
Montøren inspiserer monteringen og ser at eneste punkt er sentrert i tak, langt fra der eieren hakker grønnsaker. Han forklarer at 800 lm er riktig tall for kilden, men at benken trenger enten armaturer nærmere arbeidsflaten — for eksempel under overskap — eller flere punkter rett over benksonen. Han foreslår lokal arbeidsbelysning i stedet for å skru opp watt på generell takbelysning.

⚠️ Typisk eksamensfelle
Kandidater tror «kraftig lampe» automatisk gir nok lux overalt, eller at lux er et tall som står på esken som lumen. De velger watt-løsningen i stedet for å se at plassering avgjør resultatet på flaten.

Hvorfor de andre alternativene er feil
• 800 lm er for lite — bare watt kan løse det — 800 lm er et høyt tall for én downlight; problemet er sannsynligvis plassering og avstand, ikke at lumen alene er for lavt. Mer watt uten riktig plassering endrer ikke skygge bak brukeren.
• Lux står på esken — lampen er feil merket — Lux måles på flaten der du jobber, ikke som hovedtall på emballasje. Merkeplate viser typisk lm fra kilden; lux er resultatet av montering og avstand.
• Candela og lux er det samme — Candela beskriver lysstyrke i en bestemt retning; lux er belysningsstyrke på en flate. De måler ulike ting og kan ikke byttes om i dette scenarioet.

Huskeregel
lm = fra kilden · lx = på flaten. Plassering avgir om benken blir lys nok.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Kraftig lm» kombinert med mørk arbeidsflate — da er lux og plassering svaret, ikke mer watt.
• Ord som avslører riktig svar: «lux på benken», «plassering», «avstand» og «ulike lux fra samme lm» peker mot riktig alternativ.
• Distraktorer som ofte lurer: «Bare watt» og «lux på esken» er klassiske L1-feller som flytter fokus fra flaten til merkeplaten.
• Slik eliminerer du feil svar: Steg 1: lm er gitt og høyt — da er det ikke lm-mangel. Steg 2: Strikk watt og eske-lux. Steg 3: Velg plassering og avstand.

Teorikobling
Lysmengde, lumen, lux, candela, kelvin (belysning/lys-grunnbegreper)
THEORY_BELYSNING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL02","sort_in_lesson":2,"question_id":"BL02","micro_lesson":{"correct_answer":"**Lux på benken** avhenger av **plassering og avstand** — lm fra kilden gir **ulike lux** på flaten","why_correct":"Spørsmålet tester skillet mellom lumen på armaturen og lux på arbeidsflaten. En kraftig downlight midt i tak over en lang benk gir ofte skygge der montøren står — ikke fordi lm-tallet er lavt, men fordi lyset kommer bak brukeren og avstanden til flaten er stor. Kandidaten skal forstå at samme kilde gir ulik belysningsstyrke avhengig av hvor lyset plasseres og hvor langt unna arbeidsflaten er.","concept":"Lumen er total lysflux fra kilden — uavhengig av hvor i rommet du står. Lux er lumen per kvadratmeter på en bestemt flate, og avhenger av avstand, vinkel og hvor mye av lyset som faktisk treffer flaten. Downlight montert midt i tak over fire meter benk gir høyere lux rett under lampen enn ved benkens ende, og kroppen kan kaste skygge. Mer watt uten bedre plassering løser ikke grunnproblemet — det er et lux- og plasseringsproblem, ikke bare lm-mangel.","practical":"Montøren inspiserer monteringen og ser at eneste punkt er sentrert i tak, langt fra der eieren hakker grønnsaker. Han forklarer at 800 lm er riktig tall for kilden, men at benken trenger enten armaturer nærmere arbeidsflaten — for eksempel under overskap — eller flere punkter rett over benksonen. Han foreslår lokal arbeidsbelysning i stedet for å skru opp watt på generell takbelysning.","exam_trap":"Kandidater tror «kraftig lampe» automatisk gir nok lux overalt, eller at lux er et tall som står på esken som lumen. De velger watt-løsningen i stedet for å se at plassering avgjør resultatet på flaten.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"800 lm er for lite — bare watt kan løse det","reason":"800 lm er et høyt tall for én downlight; problemet er sannsynligvis plassering og avstand, ikke at lumen alene er for lavt. Mer watt uten riktig plassering endrer ikke skygge bak brukeren."},{"option_text":"Lux står på esken — lampen er feil merket","reason":"Lux måles på flaten der du jobber, ikke som hovedtall på emballasje. Merkeplate viser typisk lm fra kilden; lux er resultatet av montering og avstand."},{"option_text":"Candela og lux er det samme","reason":"Candela beskriver lysstyrke i en bestemt retning; lux er belysningsstyrke på en flate. De måler ulike ting og kan ikke byttes om i dette scenarioet."}],"rule":"lm = fra kilden · lx = på flaten. Plassering avgir om benken blir lys nok.","exam_strategy":{"look_for":"«Kraftig lm» kombinert med mørk arbeidsflate — da er lux og plassering svaret, ikke mer watt.","keywords":"«lux på benken», «plassering», «avstand» og «ulike lux fra samme lm» peker mot riktig alternativ.","traps":"«Bare watt» og «lux på esken» er klassiske L1-feller som flytter fokus fra flaten til merkeplaten.","elimination":"Steg 1: lm er gitt og høyt — da er det ikke lm-mangel. Steg 2: Strikk watt og eske-lux. Steg 3: Velg plassering og avstand."},"theory":{"lesson_slug":"belysning/lys-grunnbegreper","lesson_title":"Lysmengde, lumen, lux, candela, kelvin","theory_ref":"THEORY_BELYSNING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lys-grunnbegreper/BL02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lys-grunnbegreper/BL02 (BL02)';
  END IF;

  -- belysning/lys-grunnbegreper/BL03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Lavere kelvin (ca. 2700–3000 K)** — «varmt lys» er **fargetemperatur**, ikke lav watt

Hva spørsmålet tester
Kunden ber om «varmt lys» i soverom — en typisk formulering som peker mot fargetemperatur, ikke effekt. Selgeren foreslår 4000 K, som er nøytralt/kjøligere og passer dårlig til koselig soverom. Kandidaten skal kjenne at kelvin beskriver fargen på hvitt lys, og at varmt hvitt ligger rundt 2700–3000 K i boligkontekst.

Faglig forklaring
Kelvin (K) angir opplevd farge på hvitt lys: lav K gir varmt, gult hvitt; høy K gir kjøligere, blåere hvitt. Watt angir effektforbruk — en 8 W LED kan leveres i både 2700 K og 4000 K. Når kunden sier «varmt og koselig», skal montøren anbefale lav kelvin, uavhengig av watt. 4000 K er mer typisk kontor og kjøkken der man vil ha skarpere, nøytralt lys — ikke soverom der avslapning og kos står i fokus.

Praktisk montørscenario
Montøren ser at selgeren har valgt riktig effektklasse, men feil fargetemperatur. Han foreslår 2700 K eller 3000 K LED med tilsvarende lumen, og forklarer at «varmt» handler om hvordan lyset oppleves — som glødelys — ikke om å velge lavest watt. Han kan vise produktark der samme watt finnes i flere K-varianter, så kunden forstår at de bytter farge, ikke bare strøm.

⚠️ Typisk eksamensfelle
Kandidater tror «varmt lys» betyr lav watt eller at kelvin må «matche» watt for at lampen skal virke. De velger 4000 K fordi det «høres moderne ut», uten å knytte K til kundens ord «koselig».

Hvorfor de andre alternativene er feil
• 4000 K er alltid best i bolig — 4000 K er nøytralt og passer mange rom, men ikke når kunden eksplisitt vil ha varmt lys i soverom. Romtype og ønsket atmosfære avgjør K — ikke én standard for hele boligen.
• Varmt lys oppnås ved å velge lavest mulig watt — Lav watt reduserer forbruk og kan redusere lysmengde, men endrer ikke fargetemperaturen. Varmt opplevd lys kommer fra lav K, ikke fra lav effekt alene.
• Kelvin må matche watt for at lampen skal virke — Kelvin og watt er uavhengige spesifikasjoner på produktet. Armaturen virker uansett kombinasjon; montøren velger K etter rom og oppgave.

Huskeregel
«Varmt lys» → lav K (2700–3000). Kelvin er farge — ikke watt.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Kundens ord «varmt», «koselig», «gult lys» kombinert med feil K i forslaget.
• Ord som avslører riktig svar: «fargetemperatur», «2700–3000 K» og «varmt lys er K, ikke watt» er direkte fasitmarkører.
• Distraktorer som ofte lurer: «Lav watt = varmt» og «4000 K alltid best» er vanlige feil som blander effektivitet med fargeopplevelse.
• Slik eliminerer du feil svar: Steg 1: Hva mener kunden med «varmt»? Steg 2: Strikk watt og «K må matche W». Steg 3: Velg lavere kelvin.

Teorikobling
Lysmengde, lumen, lux, candela, kelvin (belysning/lys-grunnbegreper)
THEORY_BELYSNING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL03","sort_in_lesson":3,"question_id":"BL03","micro_lesson":{"correct_answer":"**Lavere kelvin (ca. 2700–3000 K)** — «varmt lys» er **fargetemperatur**, ikke lav watt","why_correct":"Kunden ber om «varmt lys» i soverom — en typisk formulering som peker mot fargetemperatur, ikke effekt. Selgeren foreslår 4000 K, som er nøytralt/kjøligere og passer dårlig til koselig soverom. Kandidaten skal kjenne at kelvin beskriver fargen på hvitt lys, og at varmt hvitt ligger rundt 2700–3000 K i boligkontekst.","concept":"Kelvin (K) angir opplevd farge på hvitt lys: lav K gir varmt, gult hvitt; høy K gir kjøligere, blåere hvitt. Watt angir effektforbruk — en 8 W LED kan leveres i både 2700 K og 4000 K. Når kunden sier «varmt og koselig», skal montøren anbefale lav kelvin, uavhengig av watt. 4000 K er mer typisk kontor og kjøkken der man vil ha skarpere, nøytralt lys — ikke soverom der avslapning og kos står i fokus.","practical":"Montøren ser at selgeren har valgt riktig effektklasse, men feil fargetemperatur. Han foreslår 2700 K eller 3000 K LED med tilsvarende lumen, og forklarer at «varmt» handler om hvordan lyset oppleves — som glødelys — ikke om å velge lavest watt. Han kan vise produktark der samme watt finnes i flere K-varianter, så kunden forstår at de bytter farge, ikke bare strøm.","exam_trap":"Kandidater tror «varmt lys» betyr lav watt eller at kelvin må «matche» watt for at lampen skal virke. De velger 4000 K fordi det «høres moderne ut», uten å knytte K til kundens ord «koselig».","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"4000 K er alltid best i bolig","reason":"4000 K er nøytralt og passer mange rom, men ikke når kunden eksplisitt vil ha varmt lys i soverom. Romtype og ønsket atmosfære avgjør K — ikke én standard for hele boligen."},{"option_text":"Varmt lys oppnås ved å velge lavest mulig watt","reason":"Lav watt reduserer forbruk og kan redusere lysmengde, men endrer ikke fargetemperaturen. Varmt opplevd lys kommer fra lav K, ikke fra lav effekt alene."},{"option_text":"Kelvin må matche watt for at lampen skal virke","reason":"Kelvin og watt er uavhengige spesifikasjoner på produktet. Armaturen virker uansett kombinasjon; montøren velger K etter rom og oppgave."}],"rule":"«Varmt lys» → lav K (2700–3000). Kelvin er farge — ikke watt.","exam_strategy":{"look_for":"Kundens ord «varmt», «koselig», «gult lys» kombinert med feil K i forslaget.","keywords":"«fargetemperatur», «2700–3000 K» og «varmt lys er K, ikke watt» er direkte fasitmarkører.","traps":"«Lav watt = varmt» og «4000 K alltid best» er vanlige feil som blander effektivitet med fargeopplevelse.","elimination":"Steg 1: Hva mener kunden med «varmt»? Steg 2: Strikk watt og «K må matche W». Steg 3: Velg lavere kelvin."},"theory":{"lesson_slug":"belysning/lys-grunnbegreper","lesson_title":"Lysmengde, lumen, lux, candela, kelvin","theory_ref":"THEORY_BELYSNING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lys-grunnbegreper/BL03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lys-grunnbegreper/BL03 (BL03)';
  END IF;

  -- belysning/lys-grunnbegreper/BL04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Candela (cd)**

Hva spørsmålet tester
Spørsmålet tester om kandidaten kan identifisere riktig fotometrisk begrep for lysstyrke i en bestemt retning — typisk for spotlights og accentbelysning. Butikken beskriver smal stråle med høy styrke i sentrum, som er candela-logikk, ikke total flux fra kilden eller lux på en tilfeldig flate.

Faglig forklaring
Candela måler lysstyrke i retning — hvor «skarpt» lyset stråler i spotten. Lumen er total lysmengde fra kilden uansett retning. Lux er hvor lyst det er på en flate, avhengig av avstand og vinkel. lm/W er effektivitet. En smal spot kan ha høy candela i sentrum selv med moderat total lumen, fordi lyset er konsentrert i én retning — akkurat det butikken trenger for å fremheve et maleri uten å flode hele veggen med jevn belysning.

Praktisk montørscenario
Montøren velger armatur merket med både lumen og strålevinkel — for eksempel 1000 lm og 24°. Han forklarer til butikkeier at smal vinkel gir høy lysstyrke mot maleriet, mens bred flood ville spre lyset og gi lavere effekt på motivet. Candela er begrepet han bruker når han sammenligner to spots med samme watt men ulik optikk.

⚠️ Typisk eksamensfelle
Kandidater velger lumen fordi det er det vanligste tallet på emballasje, eller lux fordi det «høres ut som styrke på veggen». De glemmer at «styrke i retning» er candela-definisjonen — særlig ved spot og accent.

Hvorfor de andre alternativene er feil
• Lumen — Lumen er total lysflux fra kilden, ikke styrke i én retning. To armaturer med samme lm kan ha svært ulik candela avhengig av optikk og strålevinkel.
• Lux — Lux er belysningsstyrke på en flate — resultat av kilde, avstand og vinkel. Spørsmålet spør om styrke i retning fra kilden, ikke målt nivå på maleriet.
• lm/W — lm/W beskriver energieffektivitet — hvor mye lys per watt — og har ingenting med retningsstyrke å gjøre.

Huskeregel
cd = retning · lm = total fra kilde · lx = på flaten.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Spot», «smal strålevinkel», «styrke i retning» — da er det candela.
• Ord som avslører riktig svar: «retning», «spot», «strålevinkel» og «sentrum» peker mot cd, ikke lm eller lx.
• Distraktorer som ofte lurer: Lumen er det mest synlige tallet på produkt — men retning krever cd. lm/W er K06-effektivitet, ikke optikk.
• Slik eliminerer du feil svar: Steg 1: Er det total flux, flate eller retning? Steg 2: Retning → candela. Steg 3: Strikk lm/W som effektivitet.

Teorikobling
Lysmengde, lumen, lux, candela, kelvin (belysning/lys-grunnbegreper)
THEORY_BELYSNING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL04","sort_in_lesson":4,"question_id":"BL04","micro_lesson":{"correct_answer":"**Candela (cd)**","why_correct":"Spørsmålet tester om kandidaten kan identifisere riktig fotometrisk begrep for lysstyrke i en bestemt retning — typisk for spotlights og accentbelysning. Butikken beskriver smal stråle med høy styrke i sentrum, som er candela-logikk, ikke total flux fra kilden eller lux på en tilfeldig flate.","concept":"Candela måler lysstyrke i retning — hvor «skarpt» lyset stråler i spotten. Lumen er total lysmengde fra kilden uansett retning. Lux er hvor lyst det er på en flate, avhengig av avstand og vinkel. lm/W er effektivitet. En smal spot kan ha høy candela i sentrum selv med moderat total lumen, fordi lyset er konsentrert i én retning — akkurat det butikken trenger for å fremheve et maleri uten å flode hele veggen med jevn belysning.","practical":"Montøren velger armatur merket med både lumen og strålevinkel — for eksempel 1000 lm og 24°. Han forklarer til butikkeier at smal vinkel gir høy lysstyrke mot maleriet, mens bred flood ville spre lyset og gi lavere effekt på motivet. Candela er begrepet han bruker når han sammenligner to spots med samme watt men ulik optikk.","exam_trap":"Kandidater velger lumen fordi det er det vanligste tallet på emballasje, eller lux fordi det «høres ut som styrke på veggen». De glemmer at «styrke i retning» er candela-definisjonen — særlig ved spot og accent.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Lumen","reason":"Lumen er total lysflux fra kilden, ikke styrke i én retning. To armaturer med samme lm kan ha svært ulik candela avhengig av optikk og strålevinkel."},{"option_text":"Lux","reason":"Lux er belysningsstyrke på en flate — resultat av kilde, avstand og vinkel. Spørsmålet spør om styrke i retning fra kilden, ikke målt nivå på maleriet."},{"option_text":"lm/W","reason":"lm/W beskriver energieffektivitet — hvor mye lys per watt — og har ingenting med retningsstyrke å gjøre."}],"rule":"cd = retning · lm = total fra kilde · lx = på flaten.","exam_strategy":{"look_for":"«Spot», «smal strålevinkel», «styrke i retning» — da er det candela.","keywords":"«retning», «spot», «strålevinkel» og «sentrum» peker mot cd, ikke lm eller lx.","traps":"Lumen er det mest synlige tallet på produkt — men retning krever cd. lm/W er K06-effektivitet, ikke optikk.","elimination":"Steg 1: Er det total flux, flate eller retning? Steg 2: Retning → candela. Steg 3: Strikk lm/W som effektivitet."},"theory":{"lesson_slug":"belysning/lys-grunnbegreper","lesson_title":"Lysmengde, lumen, lux, candela, kelvin","theory_ref":"THEORY_BELYSNING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lys-grunnbegreper/BL04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lys-grunnbegreper/BL04 (BL04)';
  END IF;

  -- belysning/lys-grunnbegreper/BL05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Lav Ra (CRI)** — dårlig **fargegjengivelse** selv om lux/lm er OK

Hva spørsmålet tester
Butikken har nok lysmengde — høy lm — men fargene på klær ser feil ut. Dette tester forståelsen av Ra (CRI) som fargegjengivelsesindeks, separat fra lumen og lux. Kandidaten skal se at fargekritisk handel krever høyere Ra, typisk 80+ og gjerne 90+, ikke bare «nok watt» eller «nok lm».

Faglig forklaring
Ra beskriver hvor naturtig farger gjengis under lyset sammenlignet med referanselys. Lav Ra — for eksempel 70 — kan gjøre at tekstiler, hud og merchandise ser grått eller «flatt» ut selv når lux på gulvet er tilstrekkelig. Kelvin påvirker fargetone, men Ra handler om gjengivelseskvalitet. I klesbutikk er dette K05 produktvalg: velg armatur med høy lm og høy Ra, ikke bare billigste LED med høy lm alene.

Praktisk montørscenario
Montøren sjekker produktdatablad og ser Ra 70 på installerte paneler. Han anbefaler erstatning eller supplement med Ra 90+ i salgsareal der farge er kritisk, og forklarer til butikksjef at «lyst nok» og «riktige farger» er to ulike krav. Han dokumenterer Ra og kelvin i tilbud slik at reklamasjon kan knyttes til spesifikasjon, ikke bare opplevd mørkhet.

⚠️ Typisk eksamensfelle
Kandidater velger «for lav watt» fordi de tror mer strøm løser alt, eller tror Ra måles i watt. De overser at klagen handler om fargegjengivelse — et eget begrep i L1.

Hvorfor de andre alternativene er feil
• For lav watt — Klagen sier lyset er lyst nok; lm er høy. Problemet er fargegjengivelse, ikke effekt eller lysmengde. Mer watt uten bedre Ra løser ikke grå farger.
• For høy kelvin alene kan aldri påvirke farge — Kelvin påvirker opplevd varme/kjølighet i hvitt lys. Påstanden om at kelvin «aldri» påvirker farge er for absolutt og adresserer ikke Ra 70 som hovedårsak i stemmen.
• Ra måles i watt — Ra er dimensjonsløs indeks for fargegjengivelse, typisk 0–100 — ikke watt. Dette er grunnleggende definisjonsfeil.

Huskeregel
Nok lm ≠ riktige farger. Fargekritisk → sjekk Ra, gjerne 80–90+.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Lyst nok» + «farger ser feil ut» + Ra-tall i stem — da er CRI/ Ra svaret.
• Ord som avslører riktig svar: «Ra», «CRI», «fargegjengivelse» og «grå farger tross nok lm» peker mot riktig alternativ.
• Distraktorer som ofte lurer: «Mer watt» er standardfeil når lm allerede er OK. «Ra i watt» tester om kandidaten kjenner enheten.
• Slik eliminerer du feil svar: Steg 1: Er lm/lux OK? Steg 2: Klage om farge → Ra. Steg 3: Strikk watt og feil enhet.

Teorikobling
Lysmengde, lumen, lux, candela, kelvin (belysning/lys-grunnbegreper)
THEORY_BELYSNING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL05","sort_in_lesson":5,"question_id":"BL05","micro_lesson":{"correct_answer":"**Lav Ra (CRI)** — dårlig **fargegjengivelse** selv om lux/lm er OK","why_correct":"Butikken har nok lysmengde — høy lm — men fargene på klær ser feil ut. Dette tester forståelsen av Ra (CRI) som fargegjengivelsesindeks, separat fra lumen og lux. Kandidaten skal se at fargekritisk handel krever høyere Ra, typisk 80+ og gjerne 90+, ikke bare «nok watt» eller «nok lm».","concept":"Ra beskriver hvor naturtig farger gjengis under lyset sammenlignet med referanselys. Lav Ra — for eksempel 70 — kan gjøre at tekstiler, hud og merchandise ser grått eller «flatt» ut selv når lux på gulvet er tilstrekkelig. Kelvin påvirker fargetone, men Ra handler om gjengivelseskvalitet. I klesbutikk er dette K05 produktvalg: velg armatur med høy lm og høy Ra, ikke bare billigste LED med høy lm alene.","practical":"Montøren sjekker produktdatablad og ser Ra 70 på installerte paneler. Han anbefaler erstatning eller supplement med Ra 90+ i salgsareal der farge er kritisk, og forklarer til butikksjef at «lyst nok» og «riktige farger» er to ulike krav. Han dokumenterer Ra og kelvin i tilbud slik at reklamasjon kan knyttes til spesifikasjon, ikke bare opplevd mørkhet.","exam_trap":"Kandidater velger «for lav watt» fordi de tror mer strøm løser alt, eller tror Ra måles i watt. De overser at klagen handler om fargegjengivelse — et eget begrep i L1.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"For lav watt","reason":"Klagen sier lyset er lyst nok; lm er høy. Problemet er fargegjengivelse, ikke effekt eller lysmengde. Mer watt uten bedre Ra løser ikke grå farger."},{"option_text":"For høy kelvin alene kan aldri påvirke farge","reason":"Kelvin påvirker opplevd varme/kjølighet i hvitt lys. Påstanden om at kelvin «aldri» påvirker farge er for absolutt og adresserer ikke Ra 70 som hovedårsak i stemmen."},{"option_text":"Ra måles i watt","reason":"Ra er dimensjonsløs indeks for fargegjengivelse, typisk 0–100 — ikke watt. Dette er grunnleggende definisjonsfeil."}],"rule":"Nok lm ≠ riktige farger. Fargekritisk → sjekk Ra, gjerne 80–90+.","exam_strategy":{"look_for":"«Lyst nok» + «farger ser feil ut» + Ra-tall i stem — da er CRI/ Ra svaret.","keywords":"«Ra», «CRI», «fargegjengivelse» og «grå farger tross nok lm» peker mot riktig alternativ.","traps":"«Mer watt» er standardfeil når lm allerede er OK. «Ra i watt» tester om kandidaten kjenner enheten.","elimination":"Steg 1: Er lm/lux OK? Steg 2: Klage om farge → Ra. Steg 3: Strikk watt og feil enhet."},"theory":{"lesson_slug":"belysning/lys-grunnbegreper","lesson_title":"Lysmengde, lumen, lux, candela, kelvin","theory_ref":"THEORY_BELYSNING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lys-grunnbegreper/BL05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lys-grunnbegreper/BL05 (BL05)';
  END IF;

  -- belysning/lys-grunnbegreper/BL06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Lux er belysningsstyrke på en flate** (lm/m²) — resultat av kilde og plassering

Hva spørsmålet tester
Dette er et definisjonsspørsmål som tester grunnleggende skille mellom lumen og lux — kjernen i L1. Kandidaten skal vite at lux måles på flaten der arbeidet skjer, som resultat av armatur, avstand og romgeometri — ikke som total flux fra pæren.

Faglig forklaring
Lux (lx) er lumen per kvadratmeter på en bestemt overflate. Forenklet: mer lumen som treffer flaten gir høyere lux; større avstand eller dårlig vinkel gir lavere lux fra samme kilde. Derfor står lumen på armaturen og lux oppnås på benk, gulv eller skrivebord etter montering. Montøren velger lm og plassering; lux er det kunden opplever der de jobber.

Praktisk montørscenario
En lærling spør hvorfor lux ikke står like tydelig på esken som lumen. Montøren forklarer at produsent oppgir lm fordi det er kildens egenskap, mens lux på kjøkkenbenk avhenger av hvor han borer hull i taket og hvor langt det er til benken. Han kan nevne at luxmeter brukes til måling på flaten — prosedyre hører til målingsmodulen, men definisjonen eies her.

⚠️ Typisk eksamensfelle
Kandidater tror lux er «det samme som lumen» eller at lux alltid står på emballasjen. De velger total lysmengde fra pæren i stedet for flaten.

Hvorfor de andre alternativene er feil
• Lux er total lysmengde fra pæren — Det er definisjonen av lumen, ikke lux. Lux er alltid knyttet til en mottakerflate, ikke til kilden alene.
• Lux står alltid på emballasjen som hovedtall — Hovedtall på produkt er typisk watt og lumen. Lux er resultat etter montering og måles på stedet — ikke standard hovedspec på esken.
• Lux og lumen er alltid like store tall — Lumen og lux har ulike enheter og størrelsesorden. 800 lm i tak gir helt andre lx-verdier på gulv enn på benk — tallene er ikke «alltid like».

Huskeregel
lm = kilde · lx = flate (lm/m²). Lux følger av plassering.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Ren definisjon av lx — da er «på flaten» og «resultat av plassering» nøkkelord.
• Ord som avslører riktig svar: «lm/m²», «flate», «plassering» og «belysningsstyrke på flaten» er fasitmarkører.
• Distraktorer som ofte lurer: Bytte lm og lx er den vanligste L1-feilen på hele modulen.
• Slik eliminerer du feil svar: Steg 1: Spør om kilde eller flate? Steg 2: Flate → lux. Steg 3: Strikk «alltid like tall» og «på esken».

Teorikobling
Lysmengde, lumen, lux, candela, kelvin (belysning/lys-grunnbegreper)
THEORY_BELYSNING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lys-grunnbegreper/BL06","sort_in_lesson":6,"question_id":"BL06","micro_lesson":{"correct_answer":"**Lux er belysningsstyrke på en flate** (lm/m²) — resultat av kilde og plassering","why_correct":"Dette er et definisjonsspørsmål som tester grunnleggende skille mellom lumen og lux — kjernen i L1. Kandidaten skal vite at lux måles på flaten der arbeidet skjer, som resultat av armatur, avstand og romgeometri — ikke som total flux fra pæren.","concept":"Lux (lx) er lumen per kvadratmeter på en bestemt overflate. Forenklet: mer lumen som treffer flaten gir høyere lux; større avstand eller dårlig vinkel gir lavere lux fra samme kilde. Derfor står lumen på armaturen og lux oppnås på benk, gulv eller skrivebord etter montering. Montøren velger lm og plassering; lux er det kunden opplever der de jobber.","practical":"En lærling spør hvorfor lux ikke står like tydelig på esken som lumen. Montøren forklarer at produsent oppgir lm fordi det er kildens egenskap, mens lux på kjøkkenbenk avhenger av hvor han borer hull i taket og hvor langt det er til benken. Han kan nevne at luxmeter brukes til måling på flaten — prosedyre hører til målingsmodulen, men definisjonen eies her.","exam_trap":"Kandidater tror lux er «det samme som lumen» eller at lux alltid står på emballasjen. De velger total lysmengde fra pæren i stedet for flaten.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Lux er total lysmengde fra pæren","reason":"Det er definisjonen av lumen, ikke lux. Lux er alltid knyttet til en mottakerflate, ikke til kilden alene."},{"option_text":"Lux står alltid på emballasjen som hovedtall","reason":"Hovedtall på produkt er typisk watt og lumen. Lux er resultat etter montering og måles på stedet — ikke standard hovedspec på esken."},{"option_text":"Lux og lumen er alltid like store tall","reason":"Lumen og lux har ulike enheter og størrelsesorden. 800 lm i tak gir helt andre lx-verdier på gulv enn på benk — tallene er ikke «alltid like»."}],"rule":"lm = kilde · lx = flate (lm/m²). Lux følger av plassering.","exam_strategy":{"look_for":"Ren definisjon av lx — da er «på flaten» og «resultat av plassering» nøkkelord.","keywords":"«lm/m²», «flate», «plassering» og «belysningsstyrke på flaten» er fasitmarkører.","traps":"Bytte lm og lx er den vanligste L1-feilen på hele modulen.","elimination":"Steg 1: Spør om kilde eller flate? Steg 2: Flate → lux. Steg 3: Strikk «alltid like tall» og «på esken»."},"theory":{"lesson_slug":"belysning/lys-grunnbegreper","lesson_title":"Lysmengde, lumen, lux, candela, kelvin","theory_ref":"THEORY_BELYSNING_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lys-grunnbegreper/BL06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lys-grunnbegreper/BL06 (BL06)';
  END IF;

  -- belysning/lys-grunnbegreper/BL07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kelvin (K) bestemmer opplevd farge** — lav watt betyr ikke automatisk «varmere» lys

Hva spørsmålet tester
Lærlingen blander effekt (watt) med fargetemperatur (kelvin) og tror «kaldere» lys betyr fysisk kaldere pga. lav watt. Spørsmålet tester klassisk L1-felle: kelvin beskriver farge på lyset, ikke varme i armaturen og ikke strømforbruk. Samme watt kan ha ulik K.

Faglig forklaring
«Kaldt lys» i belysningsfag betyr ofte høy kelvin — blålig hvitt — mens «varmt lys» er lav kelvin. Watt sier bare hvor mye effekt armaturen bruker. En 6 W LED kan være 2700 K (varmt) eller 4000 K (kjøligere) — watt og K er uavhengige valg på produktarket. Glødpære og LED kan sammenlignes på lm, K og lm/W; de er ikke inkomparable teknologier i pensum.

Praktisk montørscenario
Montøren retter lærlingen ved produkthylla: to LED-pærer begge 6 W — én 2700 K og én 4000 K. Han forklarer at kunden som vil ha «varmt» skal få lav K, uansett watt, og at lav watt LED ikke automatisk gir varmere fargetone. Termisk varme i armatur er eget tema; her handler det om fotometrisk «varmt vs. kjølig» lys.

⚠️ Typisk eksamensfelle
Kandidater tror lavere watt gir lavere kelvin, eller at små LED ikke kan ha 2700 K. De misforstår «kaldt lys» som fysisk temperatur knyttet til strøm.

Hvorfor de andre alternativene er feil
• Lavere watt gir alltid lavere kelvin — Det finnes ingen slik regel. Produsent velger K uavhengig av watt; mange lavwatt-LED finnes i hele K-spekteret.
• Glødpære og LED kan ikke sammenlignes — Montøren sammenligner dem daglig på lm, K, Ra og dimbarhet. Pensum forutsetter sammenligning — særlig ved erstatning.
• 6 W kan ikke ha 2700 K — Watt begrenser ikke kelvin. 6 W varm hvit LED er standard produkt — påstanden er faktisk feil.

Huskeregel
K = farge på lyset · W = effekt. Ikke bland dem.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Noen som sier «kaldere/kjøligere» om watt eller blander W og K.
• Ord som avslører riktig svar: «Kelvin bestemmer farge», «lav watt ≠ varmere lys» er direkte riktig.
• Distraktorer som ofte lurer: «Alltid lavere K ved lavere W» og «kan ikke sammenlignes» er distraktorer som høres plausible ut.
• Slik eliminerer du feil svar: Steg 1: Handler det om farge? → K. Steg 2: Strikk watt→K-kobling. Steg 3: Velg kelvin-forklaring.

Teorikobling
Lysmengde, lumen, lux, candela, kelvin (belysning/lys-grunnbegreper)
THEORY_BELYSNING_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lys-grunnbegreper/BL07","sort_in_lesson":7,"question_id":"BL07","micro_lesson":{"correct_answer":"**Kelvin (K) bestemmer opplevd farge** — lav watt betyr ikke automatisk «varmere» lys","why_correct":"Lærlingen blander effekt (watt) med fargetemperatur (kelvin) og tror «kaldere» lys betyr fysisk kaldere pga. lav watt. Spørsmålet tester klassisk L1-felle: kelvin beskriver farge på lyset, ikke varme i armaturen og ikke strømforbruk. Samme watt kan ha ulik K.","concept":"«Kaldt lys» i belysningsfag betyr ofte høy kelvin — blålig hvitt — mens «varmt lys» er lav kelvin. Watt sier bare hvor mye effekt armaturen bruker. En 6 W LED kan være 2700 K (varmt) eller 4000 K (kjøligere) — watt og K er uavhengige valg på produktarket. Glødpære og LED kan sammenlignes på lm, K og lm/W; de er ikke inkomparable teknologier i pensum.","practical":"Montøren retter lærlingen ved produkthylla: to LED-pærer begge 6 W — én 2700 K og én 4000 K. Han forklarer at kunden som vil ha «varmt» skal få lav K, uansett watt, og at lav watt LED ikke automatisk gir varmere fargetone. Termisk varme i armatur er eget tema; her handler det om fotometrisk «varmt vs. kjølig» lys.","exam_trap":"Kandidater tror lavere watt gir lavere kelvin, eller at små LED ikke kan ha 2700 K. De misforstår «kaldt lys» som fysisk temperatur knyttet til strøm.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Lavere watt gir alltid lavere kelvin","reason":"Det finnes ingen slik regel. Produsent velger K uavhengig av watt; mange lavwatt-LED finnes i hele K-spekteret."},{"option_text":"Glødpære og LED kan ikke sammenlignes","reason":"Montøren sammenligner dem daglig på lm, K, Ra og dimbarhet. Pensum forutsetter sammenligning — særlig ved erstatning."},{"option_text":"6 W kan ikke ha 2700 K","reason":"Watt begrenser ikke kelvin. 6 W varm hvit LED er standard produkt — påstanden er faktisk feil."}],"rule":"K = farge på lyset · W = effekt. Ikke bland dem.","exam_strategy":{"look_for":"Noen som sier «kaldere/kjøligere» om watt eller blander W og K.","keywords":"«Kelvin bestemmer farge», «lav watt ≠ varmere lys» er direkte riktig.","traps":"«Alltid lavere K ved lavere W» og «kan ikke sammenlignes» er distraktorer som høres plausible ut.","elimination":"Steg 1: Handler det om farge? → K. Steg 2: Strikk watt→K-kobling. Steg 3: Velg kelvin-forklaring."},"theory":{"lesson_slug":"belysning/lys-grunnbegreper","lesson_title":"Lysmengde, lumen, lux, candela, kelvin","theory_ref":"THEORY_BELYSNING_PHASE2.md § L1","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lys-grunnbegreper/BL07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lys-grunnbegreper/BL07 (BL07)';
  END IF;

  -- belysning/lyskilder/BL08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Sammenlign lm og lysfordeling/strålevinkel** — lm alene sier ikke om arbeidsflaten får nok lux

Hva spørsmålet tester
Verkstedscenarioet tester lyskildevalg uten å falle i vekselstrøm-feller som kWh-regning eller ren watt-sammenligning. Halogen på 500 W og LED på 50 W har dramatisk ulik lm/W, men montøren må vurdere om 4500 lm med smal stråle faktisk lyser arbeidsflaten der detaljarbeid skjer. Kandidaten skal kombinere lm med lysfordeling — ikke regne energikostnad eller sammenligne spenning alene.

Faglig forklaring
Lyskildebytte i L2 handler om lm, strålevinkel og praktisk dekning av arbeidsområdet. Høy lm med for smal eller feil rettet stråle kan gi mørk sone ved siden av spotlighten. Smal strålevinkel konsentrerer candela i sentrum — bra for punkt, dårlig for bred benk. Montøren sammenligner typisk lm/W kvalitativt, sjekker om LED-armaturen lyser der brukeren står, og vurderer om distribusjonen matcher verkstedoppgaven — uten månedlig kWh-regning i belysningsmodulen.

Praktisk montørscenario
Montøren henger begge arbeidslamper over samme benk og observerer lysflekken på flaten. Han noterer at 4500 lm LED med smal vinkel gir sterk spot midt på benken, men svake kanter — og vurderer om supplement eller bredere armatur trengs. Han forklarer til bruker at lavere watt ikke er problemet når lm er høy; avgjørende er om lux på arbeidsflaten er jevn nok for detaljarbeid.

⚠️ Typisk eksamensfelle
Kandidater velger kWh-regning eller «50 W er for lite» fordi de ser watt-tall uten å lese lm og strålevinkel i stemmen. Vekselstrøm eier energiregning — belysning eier lyskildevalg kvalitativt.

Hvorfor de andre alternativene er feil
• 50 W er for lite — halogen må beholdes — 50 W LED kan levere svært høy lm og langt bedre lm/W enn 500 W halogen. Watt alene avgjør ikke om erstatningen dekker arbeidsflaten — lm og fordeling gjør det.
• Regn månedlig kWh før valg — kWh-regning og tidsintegrasjon hører til vekselstrøm-modulen. Belysningsoppgaven ber om kvalitativ vurdering av lm og lysfordeling, ikke energikostnad.
• Watt er det samme når begge er merket 230 V — 230 V er nettspenning; watt på merkeplate er helt ulike (500 vs. 50). Spenning sier ingenting om lysmengde eller dekning av arbeidsområdet.

Huskeregel
Erstatning: sjekk lm + strålevinkel — ikke bare W og ikke kWh her.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Kvalitativt», «dekker arbeidsområdet», lm og strålevinkel i samme stem.
• Ord som avslører riktig svar: «lysfordeling», «strålevinkel», «lm alene ikke nok» peker mot riktig svar.
• Distraktorer som ofte lurer: kWh og «for lite W» er modulgrense- og Phase 1-feller.
• Slik eliminerer du feil svar: Steg 1: Er det belysning eller vekselstrøm? Steg 2: Strikk kWh og W-sammenligning. Steg 3: Velg lm + fordeling.

Teorikobling
LED, halogen, lysstoff, effektivitet (belysning/lyskilder)
THEORY_BELYSNING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL08","sort_in_lesson":1,"question_id":"BL08","micro_lesson":{"correct_answer":"**Sammenlign lm og lysfordeling/strålevinkel** — lm alene sier ikke om arbeidsflaten får nok lux","why_correct":"Verkstedscenarioet tester lyskildevalg uten å falle i vekselstrøm-feller som kWh-regning eller ren watt-sammenligning. Halogen på 500 W og LED på 50 W har dramatisk ulik lm/W, men montøren må vurdere om 4500 lm med smal stråle faktisk lyser arbeidsflaten der detaljarbeid skjer. Kandidaten skal kombinere lm med lysfordeling — ikke regne energikostnad eller sammenligne spenning alene.","concept":"Lyskildebytte i L2 handler om lm, strålevinkel og praktisk dekning av arbeidsområdet. Høy lm med for smal eller feil rettet stråle kan gi mørk sone ved siden av spotlighten. Smal strålevinkel konsentrerer candela i sentrum — bra for punkt, dårlig for bred benk. Montøren sammenligner typisk lm/W kvalitativt, sjekker om LED-armaturen lyser der brukeren står, og vurderer om distribusjonen matcher verkstedoppgaven — uten månedlig kWh-regning i belysningsmodulen.","practical":"Montøren henger begge arbeidslamper over samme benk og observerer lysflekken på flaten. Han noterer at 4500 lm LED med smal vinkel gir sterk spot midt på benken, men svake kanter — og vurderer om supplement eller bredere armatur trengs. Han forklarer til bruker at lavere watt ikke er problemet når lm er høy; avgjørende er om lux på arbeidsflaten er jevn nok for detaljarbeid.","exam_trap":"Kandidater velger kWh-regning eller «50 W er for lite» fordi de ser watt-tall uten å lese lm og strålevinkel i stemmen. Vekselstrøm eier energiregning — belysning eier lyskildevalg kvalitativt.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"50 W er for lite — halogen må beholdes","reason":"50 W LED kan levere svært høy lm og langt bedre lm/W enn 500 W halogen. Watt alene avgjør ikke om erstatningen dekker arbeidsflaten — lm og fordeling gjør det."},{"option_text":"Regn månedlig kWh før valg","reason":"kWh-regning og tidsintegrasjon hører til vekselstrøm-modulen. Belysningsoppgaven ber om kvalitativ vurdering av lm og lysfordeling, ikke energikostnad."},{"option_text":"Watt er det samme når begge er merket 230 V","reason":"230 V er nettspenning; watt på merkeplate er helt ulike (500 vs. 50). Spenning sier ingenting om lysmengde eller dekning av arbeidsområdet."}],"rule":"Erstatning: sjekk lm + strålevinkel — ikke bare W og ikke kWh her.","exam_strategy":{"look_for":"«Kvalitativt», «dekker arbeidsområdet», lm og strålevinkel i samme stem.","keywords":"«lysfordeling», «strålevinkel», «lm alene ikke nok» peker mot riktig svar.","traps":"kWh og «for lite W» er modulgrense- og Phase 1-feller.","elimination":"Steg 1: Er det belysning eller vekselstrøm? Steg 2: Strikk kWh og W-sammenligning. Steg 3: Velg lm + fordeling."},"theory":{"lesson_slug":"belysning/lyskilder","lesson_title":"LED, halogen, lysstoff, effektivitet","theory_ref":"THEORY_BELYSNING_PHASE2.md § L2","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lyskilder/BL08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lyskilder/BL08 (BL08)';
  END IF;

  -- belysning/lyskilder/BL09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Gammelt system med starter krever LED-kit/driver eller armaturbytte** — ikke «plug and play» uten sjekk

Hva spørsmålet tester
Scenarioet tester identifikasjon av eldre lysstoffsystem med starter — og at LED-rør ikke automatisk er direkte utskiftbare. Synlig starter signaliserer gammel teknologi som krever riktig LED-kit, driver eller full armaturbytte før bestilling. Kandidaten skal stoppe «direct fit»-bestilling uten systemforståelse.

Faglig forklaring
Lysstoffarmaturer finnes i flere generasjoner: eldre med starter og ballast, nyere med elektronisk driver, og LED-erstatning som krever spesifikt kit eller ny armatur. LED-rør merket «direct fit» forutsetter kompatibelt eksisterende system — ofte bypass av starter/ballast etter produsent. Starter synlig ved endekappen betyr at montøren må lese om armaturen er T8 med konvensjonell ballast, hvilken LED-løsning som er godkjent, og om hele armaturen bør byttes — ikke bestille generisk rør blindt.

Praktisk montørscenario
Montøren åpner endekappen, bekrefter starter og noterer armaturtype. Han ringer leverandør med foto og spør om godkjent LED-kit for nettopp denne kombinasjonen — eller anbefaler ny LED-armatur med integrert driver. Han utsetter bestilling til kunden forstår at «direct fit» krever dokumentert kompatibilitet, ikke bare lik sokkel G13.

⚠️ Typisk eksamensfelle
Kandidater tror alle LED-rør er plug-and-play, eller at ny starter alene gjør gammelt system LED-klart. DALI-gateway er distraktor fra automasjonsdybde utenfor pensum.

Hvorfor de andre alternativene er feil
• LED-rør kan alltid byttes uten endring — Eldre system med starter krever ofte modifisering eller spesialkit. Uten sjekk risikerer man flimmer, kort levetid eller feil kobling mot ballast.
• Bytt kun starter — da virker LED-rør — Starter hører til lysstoffrør, ikke LED-teknologi. Å bytte starter løser ikke grunnleggende mismatch mellom gammel ballast og LED-rør uten riktig driver/kit.
• DALI-gateway må installeres først — DALI er bus-system for styring — utenfor ELE3030 belysningspensum og irrelevant for grunnleggende rørbytte i eldre kontorarmatur.

Huskeregel
Starter synlig → sjekk system før LED-bestilling. Kit, driver eller ny armatur.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: T8 + starter + «direct fit uten sjekk» — stopp og identifiser system.
• Ord som avslører riktig svar: «LED-kit/driver», «armaturbytte», «ikke plug and play» er fasitmarkører.
• Distraktorer som ofte lurer: «Alltid utskiftbar» og DALI er klassiske L2/L6-feller.
• Slik eliminerer du feil svar: Steg 1: Eldre lysstoff? Steg 2: Strikk generisk LED og DALI. Steg 3: Velg system-sjekk før bestilling.

Teorikobling
LED, halogen, lysstoff, effektivitet (belysning/lyskilder)
THEORY_BELYSNING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL09","sort_in_lesson":2,"question_id":"BL09","micro_lesson":{"correct_answer":"**Gammelt system med starter krever LED-kit/driver eller armaturbytte** — ikke «plug and play» uten sjekk","why_correct":"Scenarioet tester identifikasjon av eldre lysstoffsystem med starter — og at LED-rør ikke automatisk er direkte utskiftbare. Synlig starter signaliserer gammel teknologi som krever riktig LED-kit, driver eller full armaturbytte før bestilling. Kandidaten skal stoppe «direct fit»-bestilling uten systemforståelse.","concept":"Lysstoffarmaturer finnes i flere generasjoner: eldre med starter og ballast, nyere med elektronisk driver, og LED-erstatning som krever spesifikt kit eller ny armatur. LED-rør merket «direct fit» forutsetter kompatibelt eksisterende system — ofte bypass av starter/ballast etter produsent. Starter synlig ved endekappen betyr at montøren må lese om armaturen er T8 med konvensjonell ballast, hvilken LED-løsning som er godkjent, og om hele armaturen bør byttes — ikke bestille generisk rør blindt.","practical":"Montøren åpner endekappen, bekrefter starter og noterer armaturtype. Han ringer leverandør med foto og spør om godkjent LED-kit for nettopp denne kombinasjonen — eller anbefaler ny LED-armatur med integrert driver. Han utsetter bestilling til kunden forstår at «direct fit» krever dokumentert kompatibilitet, ikke bare lik sokkel G13.","exam_trap":"Kandidater tror alle LED-rør er plug-and-play, eller at ny starter alene gjør gammelt system LED-klart. DALI-gateway er distraktor fra automasjonsdybde utenfor pensum.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"LED-rør kan alltid byttes uten endring","reason":"Eldre system med starter krever ofte modifisering eller spesialkit. Uten sjekk risikerer man flimmer, kort levetid eller feil kobling mot ballast."},{"option_text":"Bytt kun starter — da virker LED-rør","reason":"Starter hører til lysstoffrør, ikke LED-teknologi. Å bytte starter løser ikke grunnleggende mismatch mellom gammel ballast og LED-rør uten riktig driver/kit."},{"option_text":"DALI-gateway må installeres først","reason":"DALI er bus-system for styring — utenfor ELE3030 belysningspensum og irrelevant for grunnleggende rørbytte i eldre kontorarmatur."}],"rule":"Starter synlig → sjekk system før LED-bestilling. Kit, driver eller ny armatur.","exam_strategy":{"look_for":"T8 + starter + «direct fit uten sjekk» — stopp og identifiser system.","keywords":"«LED-kit/driver», «armaturbytte», «ikke plug and play» er fasitmarkører.","traps":"«Alltid utskiftbar» og DALI er klassiske L2/L6-feller.","elimination":"Steg 1: Eldre lysstoff? Steg 2: Strikk generisk LED og DALI. Steg 3: Velg system-sjekk før bestilling."},"theory":{"lesson_slug":"belysning/lyskilder","lesson_title":"LED, halogen, lysstoff, effektivitet","theory_ref":"THEORY_BELYSNING_PHASE2.md § L2","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lyskilder/BL09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lyskilder/BL09 (BL09)';
  END IF;

  -- belysning/lyskilder/BL10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **LED → lysstoff (system) → halogen → glødpære**

Hva spørsmålet tester
Spørsmålet tester rangering av lyskilder etter typisk lm/W — K06-nøkkeltall i L2. Kandidaten skal vite at LED ligger øverst, eldre glødpære nederst, og at lysstoff som system ligger midt — foran halogen — når hele armatursystemet regnes med.

Faglig forklaring
Typisk lm/W på ELE3030-nivå: LED 80–150+, lysstoffsystem rundt 70–85 inkludert ballast, halogen 15–25, glødpære 10–15. Rangeringen er montør-perspektiv for energieffektivt valg — ikke eksakte laboratorietall. Når facility skal spare strøm og beholde lysnivå, peker K06 mot LED først; halogen og glød er historisk dårlig lm/W og høy varme.

Praktisk montørscenario
Montøren får spørsmål fra lærling om hva som bør standardiseres i nytt næringsbygg. Han tegner en enkel rekkefølge på tavla: LED som førstevalg, lysstoff der bestand finnes midlertidig, halogen kun der det er spesielle krav — og forklarer at samme opplevde lysstyrke kan oppnås med brøkdelen av watt ved LED.

⚠️ Typisk eksamensfelle
Kandidater tror halogen slår lysstoff på effektivitet, eller at alle kilder er like. De velger rekkefølge etter «varme» eller alder i stedet for lm/W-tabellen.

Hvorfor de andre alternativene er feil
• Halogen → LED → glødpære → lysstoff — Halogen har langt lavere lm/W enn både LED og lysstoffsystem. Rekkefølgen er faktisk feil på flere nivåer.
• Glødpære → halogen → lysstoff → LED — Dette er stigende effektivitet, ikke synkende som spørsmålet ber om. Glødpære er nest dårligst, ikke best.
• Alle har samme lm/W — Teknologiene har svært ulik virkningsgrad — det er nettopp poenget med K06-sammenligning.

Huskeregel
lm/W-rekkefølge: LED best · lysstoff · halogen · glød sist.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Høyest lm/W først» — da er LED øverst og glød nederst.
• Ord som avslører riktig svar: Rekkefølgen som starter med LED og slutter med glødpære matcher L2-tabell.
• Distraktorer som ofte lurer: Halogen før LED høres riktig ut for noen som kjenner GU10 — men effektivitet er omvendt.
• Slik eliminerer du feil svar: Steg 1: Høyest lm/W? → LED. Steg 2: Strikk «alle like». Steg 3: Velg LED → lysstoff → halogen → glød.

Teorikobling
LED, halogen, lysstoff, effektivitet (belysning/lyskilder)
THEORY_BELYSNING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL10","sort_in_lesson":3,"question_id":"BL10","micro_lesson":{"correct_answer":"**LED → lysstoff (system) → halogen → glødpære**","why_correct":"Spørsmålet tester rangering av lyskilder etter typisk lm/W — K06-nøkkeltall i L2. Kandidaten skal vite at LED ligger øverst, eldre glødpære nederst, og at lysstoff som system ligger midt — foran halogen — når hele armatursystemet regnes med.","concept":"Typisk lm/W på ELE3030-nivå: LED 80–150+, lysstoffsystem rundt 70–85 inkludert ballast, halogen 15–25, glødpære 10–15. Rangeringen er montør-perspektiv for energieffektivt valg — ikke eksakte laboratorietall. Når facility skal spare strøm og beholde lysnivå, peker K06 mot LED først; halogen og glød er historisk dårlig lm/W og høy varme.","practical":"Montøren får spørsmål fra lærling om hva som bør standardiseres i nytt næringsbygg. Han tegner en enkel rekkefølge på tavla: LED som førstevalg, lysstoff der bestand finnes midlertidig, halogen kun der det er spesielle krav — og forklarer at samme opplevde lysstyrke kan oppnås med brøkdelen av watt ved LED.","exam_trap":"Kandidater tror halogen slår lysstoff på effektivitet, eller at alle kilder er like. De velger rekkefølge etter «varme» eller alder i stedet for lm/W-tabellen.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Halogen → LED → glødpære → lysstoff","reason":"Halogen har langt lavere lm/W enn både LED og lysstoffsystem. Rekkefølgen er faktisk feil på flere nivåer."},{"option_text":"Glødpære → halogen → lysstoff → LED","reason":"Dette er stigende effektivitet, ikke synkende som spørsmålet ber om. Glødpære er nest dårligst, ikke best."},{"option_text":"Alle har samme lm/W","reason":"Teknologiene har svært ulik virkningsgrad — det er nettopp poenget med K06-sammenligning."}],"rule":"lm/W-rekkefølge: LED best · lysstoff · halogen · glød sist.","exam_strategy":{"look_for":"«Høyest lm/W først» — da er LED øverst og glød nederst.","keywords":"Rekkefølgen som starter med LED og slutter med glødpære matcher L2-tabell.","traps":"Halogen før LED høres riktig ut for noen som kjenner GU10 — men effektivitet er omvendt.","elimination":"Steg 1: Høyest lm/W? → LED. Steg 2: Strikk «alle like». Steg 3: Velg LED → lysstoff → halogen → glød."},"theory":{"lesson_slug":"belysning/lyskilder","lesson_title":"LED, halogen, lysstoff, effektivitet","theory_ref":"THEORY_BELYSNING_PHASE2.md § L2","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lyskilder/BL10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lyskilder/BL10 (BL10)';
  END IF;

  -- belysning/lyskilder/BL11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Armatur er ikke dimbar** — dimmer på lav steg gir ustabilitet; velg **dimbar armatur** eller **fast kobling uten dimmer**

Hva spørsmålet tester
Symptomet — OK på full styrke, blink på minimum dim — peker mot dimbarhetsmismatch, ikke generell LED-feil eller Ib-regning. Armaturen er eksplisitt merket «ikke dimbar». Kandidaten skal forstå at dimbarhet ikke er standard på LED og at feil kombinasjon gir ustabilitet ved lav dimmerstilling.

Faglig forklaring
Integrert driver i LED-panel er designet for fast påslag eller godkjent dimmetopologi. Ikke-dimbar armatur forventer full spenning; dimmer som kutter fase ved lave steg kan gi flimmer, blink eller summing. Løsningen er dimbar armatur med kompatibel dimmer, eller fjerne dimmer fra kursen. Ib-regning er installasjonsmodul — symptom her er produktkompatibilitet i L2, ikke kursbelastning.

Praktisk montørscenario
Montøren leser merkeplate og emballasje: «ikke dimbar». Han tester med direkte tilkobling uten dimmer — stabilt lys. Han anbefaler enten dimbar panelserie med trailing-edge dimmer etter produsentliste, eller bytte til vanlig bryterkurs. Han dokumenterer valget slik at reklamasjon ikke blander feil produkt med «dårlig LED generelt».

⚠️ Typisk eksamensfelle
Kandidater velger Ib-regning eller «LED fungerer aldri på 230 V» når merkeplate sier ikke dimbar og symptom kun oppstår ved dimming. «Alle LED dimbare» er vanlig myte.

Hvorfor de andre alternativene er feil
• LED fungerer aldri på 230 V — Panelet lyser fint på full styrke — LED fungerer på 230 V med integrert driver. Problemet er dimmer på lav steg, ikke grunnleggende drift.
• For mange armaturer på kursen — regn Ib — Ib og kursdimensjonering hører til installasjon/vekselstrøm. Blink kun ved minimum dim peker mot dimbarhet, ikke overlast.
• Alle LED er alltid dimbare — Dimbarhet må stå på produkt og matches med dimmer. Mange LED er eksplisitt ikke dimbare.

Huskeregel
«Ikke dimbar» + dimmer = ustabilitet. Bytt armatur eller fjern dimmer.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Merking «ikke dimbar», symptom kun ved lav dim.
• Ord som avslører riktig svar: «dimbar armatur», «fast kobling», «ustabilitet på lav steg».
• Distraktorer som ofte lurer: Ib-regning og generell LED-misnøye er modulgrense og distraktor.
• Slik eliminerer du feil svar: Steg 1: Full OK, dim feil? → dimbarhet. Steg 2: Strikk Ib. Steg 3: Velg ikke-dimbar som årsak.

Teorikobling
LED, halogen, lysstoff, effektivitet (belysning/lyskilder)
THEORY_BELYSNING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL11","sort_in_lesson":4,"question_id":"BL11","micro_lesson":{"correct_answer":"**Armatur er ikke dimbar** — dimmer på lav steg gir ustabilitet; velg **dimbar armatur** eller **fast kobling uten dimmer**","why_correct":"Symptomet — OK på full styrke, blink på minimum dim — peker mot dimbarhetsmismatch, ikke generell LED-feil eller Ib-regning. Armaturen er eksplisitt merket «ikke dimbar». Kandidaten skal forstå at dimbarhet ikke er standard på LED og at feil kombinasjon gir ustabilitet ved lav dimmerstilling.","concept":"Integrert driver i LED-panel er designet for fast påslag eller godkjent dimmetopologi. Ikke-dimbar armatur forventer full spenning; dimmer som kutter fase ved lave steg kan gi flimmer, blink eller summing. Løsningen er dimbar armatur med kompatibel dimmer, eller fjerne dimmer fra kursen. Ib-regning er installasjonsmodul — symptom her er produktkompatibilitet i L2, ikke kursbelastning.","practical":"Montøren leser merkeplate og emballasje: «ikke dimbar». Han tester med direkte tilkobling uten dimmer — stabilt lys. Han anbefaler enten dimbar panelserie med trailing-edge dimmer etter produsentliste, eller bytte til vanlig bryterkurs. Han dokumenterer valget slik at reklamasjon ikke blander feil produkt med «dårlig LED generelt».","exam_trap":"Kandidater velger Ib-regning eller «LED fungerer aldri på 230 V» når merkeplate sier ikke dimbar og symptom kun oppstår ved dimming. «Alle LED dimbare» er vanlig myte.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"LED fungerer aldri på 230 V","reason":"Panelet lyser fint på full styrke — LED fungerer på 230 V med integrert driver. Problemet er dimmer på lav steg, ikke grunnleggende drift."},{"option_text":"For mange armaturer på kursen — regn Ib","reason":"Ib og kursdimensjonering hører til installasjon/vekselstrøm. Blink kun ved minimum dim peker mot dimbarhet, ikke overlast."},{"option_text":"Alle LED er alltid dimbare","reason":"Dimbarhet må stå på produkt og matches med dimmer. Mange LED er eksplisitt ikke dimbare."}],"rule":"«Ikke dimbar» + dimmer = ustabilitet. Bytt armatur eller fjern dimmer.","exam_strategy":{"look_for":"Merking «ikke dimbar», symptom kun ved lav dim.","keywords":"«dimbar armatur», «fast kobling», «ustabilitet på lav steg».","traps":"Ib-regning og generell LED-misnøye er modulgrense og distraktor.","elimination":"Steg 1: Full OK, dim feil? → dimbarhet. Steg 2: Strikk Ib. Steg 3: Velg ikke-dimbar som årsak."},"theory":{"lesson_slug":"belysning/lyskilder","lesson_title":"LED, halogen, lysstoff, effektivitet","theory_ref":"THEORY_BELYSNING_PHASE2.md § L2","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lyskilder/BL11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lyskilder/BL11 (BL11)';
  END IF;

  -- belysning/lyskilder/BL12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Halogen gir høy varme** — **avstand til isolasjon/tre** etter regelverk

Hva spørsmålet tester
Halogen downlights nær isolasjon utløser varme- og brannsikkerhetsvurdering — typisk L2-tema om halogen som varm kilde med lav lm/W. Kandidaten skal ikke bagatellisere varme eller hoppe til RCD alene eller blindt bytte til lysstoff uten vurdering.

Faglig forklaring
Halogen omsetter mye av watt til varme, ikke bare lys. Downlights montert tett inntil isolasjon eller treverk krever avstandsregler, godkjent armaturklasse og ofte overgang til LED med lavere termisk profil. RCD beskytter mot jordfeil — ikke overoppheting av isolasjon. Montøren vurderer NEK 400-krav til armatur i tak med isolasjon og velger produkt der produsent tillater kontakt eller krever minste avstand.

Praktisk montørscenario
Montøren åpner tak og ser halogenpunkt presset mot isolasjon. Han stopper jobben, sjekker armaturens merking for isolasjonsklasse og avstand, og anbefaler LED downlight godkjent for direkte isolasjonskontakt der regelverk tillater — eller fysisk avstand etter monteringsanvisning. Han dokumenterer funn før han fortsetter, ikke bare bytter til tilfeldig annen teknologi.

⚠️ Typisk eksamensfelle
«Halogen gir ingen varme» er åpenbart feil, men noen velger RCD fordi de tenker «sikkerhet = vern». Varme og avstand er eget spor i L2.

Hvorfor de andre alternativene er feil
• Halogen gir ingen varme — isolasjon spiller ingen rolle — Halogen er nettopp kjent for høy varmeutvikling. Isolasjon tett på utløser brannrisiko uten riktig armatur og avstand.
• Kun RCD er relevant — RCD løser jordfeil, ikke termisk problemet ved halogen mot isolasjon. Begge kan være relevante i anlegget, men spørsmålet handler om varme.
• Bytt til lysstoff uten videre vurdering — Blind teknologibytte uten IP, armaturtype og takkonstruksjon er dårlig faglig praksis. LED er ofte bedre enn lysstoff i downlight-sammenheng — med riktig produktvalg.

Huskeregel
Halogen = varme. Sjekk avstand til isolasjon og tre — regelverk og merking.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Halogen + isolasjon + sikkerhet → varme og avstand.
• Ord som avslører riktig svar: «høy varme», «avstand til isolasjon/tre», «regelverk».
• Distraktorer som ofte lurer: RCD og generisk «bytt teknologi» uten vurdering.
• Slik eliminerer du feil svar: Steg 1: Varm kilde? Steg 2: Strikk RCD alene. Steg 3: Velg varme/avstand.

Teorikobling
LED, halogen, lysstoff, effektivitet (belysning/lyskilder)
THEORY_BELYSNING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/lyskilder/BL12","sort_in_lesson":5,"question_id":"BL12","micro_lesson":{"correct_answer":"**Halogen gir høy varme** — **avstand til isolasjon/tre** etter regelverk","why_correct":"Halogen downlights nær isolasjon utløser varme- og brannsikkerhetsvurdering — typisk L2-tema om halogen som varm kilde med lav lm/W. Kandidaten skal ikke bagatellisere varme eller hoppe til RCD alene eller blindt bytte til lysstoff uten vurdering.","concept":"Halogen omsetter mye av watt til varme, ikke bare lys. Downlights montert tett inntil isolasjon eller treverk krever avstandsregler, godkjent armaturklasse og ofte overgang til LED med lavere termisk profil. RCD beskytter mot jordfeil — ikke overoppheting av isolasjon. Montøren vurderer NEK 400-krav til armatur i tak med isolasjon og velger produkt der produsent tillater kontakt eller krever minste avstand.","practical":"Montøren åpner tak og ser halogenpunkt presset mot isolasjon. Han stopper jobben, sjekker armaturens merking for isolasjonsklasse og avstand, og anbefaler LED downlight godkjent for direkte isolasjonskontakt der regelverk tillater — eller fysisk avstand etter monteringsanvisning. Han dokumenterer funn før han fortsetter, ikke bare bytter til tilfeldig annen teknologi.","exam_trap":"«Halogen gir ingen varme» er åpenbart feil, men noen velger RCD fordi de tenker «sikkerhet = vern». Varme og avstand er eget spor i L2.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Halogen gir ingen varme — isolasjon spiller ingen rolle","reason":"Halogen er nettopp kjent for høy varmeutvikling. Isolasjon tett på utløser brannrisiko uten riktig armatur og avstand."},{"option_text":"Kun RCD er relevant","reason":"RCD løser jordfeil, ikke termisk problemet ved halogen mot isolasjon. Begge kan være relevante i anlegget, men spørsmålet handler om varme."},{"option_text":"Bytt til lysstoff uten videre vurdering","reason":"Blind teknologibytte uten IP, armaturtype og takkonstruksjon er dårlig faglig praksis. LED er ofte bedre enn lysstoff i downlight-sammenheng — med riktig produktvalg."}],"rule":"Halogen = varme. Sjekk avstand til isolasjon og tre — regelverk og merking.","exam_strategy":{"look_for":"Halogen + isolasjon + sikkerhet → varme og avstand.","keywords":"«høy varme», «avstand til isolasjon/tre», «regelverk».","traps":"RCD og generisk «bytt teknologi» uten vurdering.","elimination":"Steg 1: Varm kilde? Steg 2: Strikk RCD alene. Steg 3: Velg varme/avstand."},"theory":{"lesson_slug":"belysning/lyskilder","lesson_title":"LED, halogen, lysstoff, effektivitet","theory_ref":"THEORY_BELYSNING_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lyskilder/BL12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lyskilder/BL12 (BL12)';
  END IF;

  -- belysning/lyskilder/BL13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Sammenlign lm og lm/W** — LED-armatur har ofte **høyere lm/W** enn eldre T8-system

Hva spørsmålet tester
Like watt på merkeplate betyr ikke like effektive løsninger. Eldre T8-system inkluderer ballast og har typisk lavere lm/W enn moderne integrert LED-armatur med samme nominelle watt. Kandidaten skal avvise «samme watt = samme effektivitet» og peke på lm og lm/W.

Faglig forklaring
Lysstoff som system — rør pluss ballast — har typisk lavere system-lm/W enn dedikert LED-armatur. To produkter merket 36 W kan gi svært ulik lumen og ulik opplevd lysnivå. Facility-leder tenker Phase 1: watt lik strøm. Montøren peker på datablad: lm per armatur og lm/W, og forklarer at LED ofte gir mer lys per watt og lengre levetid — K06 argument uten kWh-regning her.

Praktisk montørscenario
Montøren legger frem datablad for begge armaturer side om side. T8-system kanskje 3200 lm totalt, LED-armatur 4000+ lm ved «samme» watt. Han forklarer at ballast i gammelt system spiser effektivitet, og at ombygging til LED ikke er «lik watt så lik løsning» — det er oppgradering i lm/W.

⚠️ Typisk eksamensfelle
«Samme watt = samme lm/W» er den vanligste feilen når næring sammenligner gammelt og nytt. «Lysstoff alltid best» er utdatert på effektivitet.

Hvorfor de andre alternativene er feil
• Samme watt = samme lm/W alltid — Watt er effekt; lm/W avhenger av teknologi og system. Identisk watt-tall garanterer ikke identisk virkningsgrad.
• Lysstoff er alltid mer effektivt enn LED — Moderne LED slår eldre T8-system på lm/W i typisk montør-sammenligning. Påstanden er motsatt av pensum.
• Watt er samme som lumen — Watt er effekt; lumen er lysmengde. Grunnleggende definisjonsfeil.

Huskeregel
Lik W på etikett ≠ lik effektivitet. Sammenlign lm og lm/W.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Samme watt» + «like effektive» — da er lm/lm/W korreksjonen.
• Ord som avslører riktig svar: «høyere lm/W», «sammenlign lm» ved like watt.
• Distraktorer som ofte lurer: Watt=lumen og «lysstoff alltid best».
• Slik eliminerer du feil svar: Steg 1: Like W? → sjekk lm/W. Steg 2: Strikk identitet. Steg 3: Velg LED ofte bedre lm/W.

Teorikobling
LED, halogen, lysstoff, effektivitet (belysning/lyskilder)
THEORY_BELYSNING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL13","sort_in_lesson":6,"question_id":"BL13","micro_lesson":{"correct_answer":"**Sammenlign lm og lm/W** — LED-armatur har ofte **høyere lm/W** enn eldre T8-system","why_correct":"Like watt på merkeplate betyr ikke like effektive løsninger. Eldre T8-system inkluderer ballast og har typisk lavere lm/W enn moderne integrert LED-armatur med samme nominelle watt. Kandidaten skal avvise «samme watt = samme effektivitet» og peke på lm og lm/W.","concept":"Lysstoff som system — rør pluss ballast — har typisk lavere system-lm/W enn dedikert LED-armatur. To produkter merket 36 W kan gi svært ulik lumen og ulik opplevd lysnivå. Facility-leder tenker Phase 1: watt lik strøm. Montøren peker på datablad: lm per armatur og lm/W, og forklarer at LED ofte gir mer lys per watt og lengre levetid — K06 argument uten kWh-regning her.","practical":"Montøren legger frem datablad for begge armaturer side om side. T8-system kanskje 3200 lm totalt, LED-armatur 4000+ lm ved «samme» watt. Han forklarer at ballast i gammelt system spiser effektivitet, og at ombygging til LED ikke er «lik watt så lik løsning» — det er oppgradering i lm/W.","exam_trap":"«Samme watt = samme lm/W» er den vanligste feilen når næring sammenligner gammelt og nytt. «Lysstoff alltid best» er utdatert på effektivitet.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Samme watt = samme lm/W alltid","reason":"Watt er effekt; lm/W avhenger av teknologi og system. Identisk watt-tall garanterer ikke identisk virkningsgrad."},{"option_text":"Lysstoff er alltid mer effektivt enn LED","reason":"Moderne LED slår eldre T8-system på lm/W i typisk montør-sammenligning. Påstanden er motsatt av pensum."},{"option_text":"Watt er samme som lumen","reason":"Watt er effekt; lumen er lysmengde. Grunnleggende definisjonsfeil."}],"rule":"Lik W på etikett ≠ lik effektivitet. Sammenlign lm og lm/W.","exam_strategy":{"look_for":"«Samme watt» + «like effektive» — da er lm/lm/W korreksjonen.","keywords":"«høyere lm/W», «sammenlign lm» ved like watt.","traps":"Watt=lumen og «lysstoff alltid best».","elimination":"Steg 1: Like W? → sjekk lm/W. Steg 2: Strikk identitet. Steg 3: Velg LED ofte bedre lm/W."},"theory":{"lesson_slug":"belysning/lyskilder","lesson_title":"LED, halogen, lysstoff, effektivitet","theory_ref":"THEORY_BELYSNING_PHASE2.md § L2","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lyskilder/BL13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lyskilder/BL13 (BL13)';
  END IF;

  -- belysning/lyskilder/BL14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **LED-rør krever riktig driver/kit** — **starter** fra gammelt rør er **feil løsning**

Hva spørsmålet tester
T8 til LED-rør i samme armatur krever systemforståelse — riktig driver eller godkjent kit, ikke bare G13-sokkel eller lik watt. Starter fra lysstofftiden er feil løsning for LED. Kandidaten skal alltid sjekke kompatibilitet før bytte.

Faglig forklaring
LED-rør finnes som integrert med driver, som retrofit med spesifikk kobling mot eksisterende ballast, eller som kit som krever bypass av starter/ballast etter anvisning. Sokkel alene er ikke nok. Identisk watt mellom gammelt rør og LED sier lite om lm eller kobling. DALI er irrelevant distraktor. Montøren leser monteringsveiledning og velger løsning der produsent godkjenner armaturtypen — ellers ny LED-armatur.

Praktisk montørscenario
Montøren åpner armatur, identifiserer ballasttype og sjekker leverandørs kompatibilitetstabell. Han bekrefter om LED-røret krever fjerning av starter, erstatning av ballast, eller helt ny armatur. Han bestiller kit — ikke bare «T8 LED 18 W» fordi sokkel passer — og unngår å la gammel starter sitte i kretsen.

⚠️ Typisk eksamensfelle
«Sokkel passer» og «lik watt holder» er minimum som ofte feiler i felt. DALI-gateway er pensum utenfor modul.

Hvorfor de andre alternativene er feil
• Kun at sokkel passer — G13 passer mange rør, men sier ingenting om driver, ballast eller godkjent retrofit-metode.
• At **DALI-gateway** finnes — DALI er bus-styring utenfor ELE3030 belysningspensum og irrelevant for enkel rørbytte.
• At watt er identisk — da holder det — Watt på rør sier ikke at koblingen er riktig eller at lm/W er akseptabel. Systemkompatibilitet avgjør.

Huskeregel
T8 → LED: sjekk driver/kit alltid. Starter alene løser ikke LED.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Alltid sjekke» ved rørbytte → driver/kit, ikke bare fysisk passform.
• Ord som avslører riktig svar: «driver/kit», «starter feil løsning».
• Distraktorer som ofte lurer: Sokkel, watt lik, DALI.
• Slik eliminerer du feil svar: Steg 1: Systembytte? Steg 2: Strikk passform alene. Steg 3: Velg driver/kit-krav.

Teorikobling
LED, halogen, lysstoff, effektivitet (belysning/lyskilder)
THEORY_BELYSNING_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/lyskilder/BL14","sort_in_lesson":7,"question_id":"BL14","micro_lesson":{"correct_answer":"**LED-rør krever riktig driver/kit** — **starter** fra gammelt rør er **feil løsning**","why_correct":"T8 til LED-rør i samme armatur krever systemforståelse — riktig driver eller godkjent kit, ikke bare G13-sokkel eller lik watt. Starter fra lysstofftiden er feil løsning for LED. Kandidaten skal alltid sjekke kompatibilitet før bytte.","concept":"LED-rør finnes som integrert med driver, som retrofit med spesifikk kobling mot eksisterende ballast, eller som kit som krever bypass av starter/ballast etter anvisning. Sokkel alene er ikke nok. Identisk watt mellom gammelt rør og LED sier lite om lm eller kobling. DALI er irrelevant distraktor. Montøren leser monteringsveiledning og velger løsning der produsent godkjenner armaturtypen — ellers ny LED-armatur.","practical":"Montøren åpner armatur, identifiserer ballasttype og sjekker leverandørs kompatibilitetstabell. Han bekrefter om LED-røret krever fjerning av starter, erstatning av ballast, eller helt ny armatur. Han bestiller kit — ikke bare «T8 LED 18 W» fordi sokkel passer — og unngår å la gammel starter sitte i kretsen.","exam_trap":"«Sokkel passer» og «lik watt holder» er minimum som ofte feiler i felt. DALI-gateway er pensum utenfor modul.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun at sokkel passer","reason":"G13 passer mange rør, men sier ingenting om driver, ballast eller godkjent retrofit-metode."},{"option_text":"At **DALI-gateway** finnes","reason":"DALI er bus-styring utenfor ELE3030 belysningspensum og irrelevant for enkel rørbytte."},{"option_text":"At watt er identisk — da holder det","reason":"Watt på rør sier ikke at koblingen er riktig eller at lm/W er akseptabel. Systemkompatibilitet avgjør."}],"rule":"T8 → LED: sjekk driver/kit alltid. Starter alene løser ikke LED.","exam_strategy":{"look_for":"«Alltid sjekke» ved rørbytte → driver/kit, ikke bare fysisk passform.","keywords":"«driver/kit», «starter feil løsning».","traps":"Sokkel, watt lik, DALI.","elimination":"Steg 1: Systembytte? Steg 2: Strikk passform alene. Steg 3: Velg driver/kit-krav."},"theory":{"lesson_slug":"belysning/lyskilder","lesson_title":"LED, halogen, lysstoff, effektivitet","theory_ref":"THEORY_BELYSNING_PHASE2.md § L2","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/lyskilder/BL14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/lyskilder/BL14 (BL14)';
  END IF;

  -- belysning/plassering-dimensjonering/BL15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Tilføy lokal lese-/arbeidslys i sonen** — generell belysning erstatter ikke **oppgavebelyst** leseflate

Hva spørsmålet tester
Stuen har god generell takbelysning — jevn og varm — men lesehjørnet er for mørkt. Dette tester L3-skillet mellom generell belysning og oppgavebelyst sone. Mer watt i hele taket eller kjøligere kelvin løser ikke behovet for lokal arbeidsbelysning ved lesestolen.

Faglig forklaring
Generell belysning gir jevn grunnlysning i rommet — typisk middels nivå. Lesehjørne krever arbeidsbelysning rettet mot bok eller skriveflate, ofte høyere lux enn generell sone. Kvalitativ modell i L3: generell + oppgavebelyst — ikke lux-memorering eller DIALux. 2700 K er allerede riktig for kos; problemet er mangel på lokal armatur, ikke fargetemperatur i hele stuen.

Praktisk montørscenario
Montøren foreslår golvlampe med justerbar arm, veggmontert leselampe eller takspot rett over stol — dimbar gjerne. Han forklarer at takdownlights langt unna gir lav lux i hjørnet selv med høy total lm i rommet. Eieren beholder varm generell belysning og får dedikert leselys — K05 plassering uten å skru opp watt overalt.

⚠️ Typisk eksamensfelle
Kandidater velger «øk watt overalt» eller «5000 K i hele stuen» når generell belysning allerede er OK. De tror høy lm i tak gir lik lux overalt.

Hvorfor de andre alternativene er feil
• Øke watt på alle taklamper — Mer watt i generell sone øker forbruk og varme uten å målrette leseflaten. Lokal armatur løser oppgaven presisere.
• Bytt til 5000 K i hele stuen — Kjøligere kelvin endrer stemning i hele rommet og adresserer ikke mangel på lux på lesestolen. Generell K var allerede passende.
• Lux er lik overalt når lm er høy nok — Lux avhenger av avstand og plassering. Høy lm i tak gir ikke automatisk høy lux i hjørne langt fra armaturer.

Huskeregel
Generell + oppgave: lesehjørne trenger eget lys — ikke bare mer tak.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «God generell» + «mørk sone» → tilføy arbeidslys lokalt.
• Ord som avslører riktig svar: «lokal lese-/arbeidslys», «oppgavebelyst», «generell erstatter ikke».
• Distraktorer som ofte lurer: Mer watt globalt og høyere K overalt.
• Slik eliminerer du feil svar: Steg 1: Er generell OK? Steg 2: Strikk global watt/K. Steg 3: Velg lokal sone.

Teorikobling
Lysnivå, romtyper, arbeidsområder (belysning/plassering-dimensjonering)
THEORY_BELYSNING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL15","sort_in_lesson":1,"question_id":"BL15","micro_lesson":{"correct_answer":"**Tilføy lokal lese-/arbeidslys i sonen** — generell belysning erstatter ikke **oppgavebelyst** leseflate","why_correct":"Stuen har god generell takbelysning — jevn og varm — men lesehjørnet er for mørkt. Dette tester L3-skillet mellom generell belysning og oppgavebelyst sone. Mer watt i hele taket eller kjøligere kelvin løser ikke behovet for lokal arbeidsbelysning ved lesestolen.","concept":"Generell belysning gir jevn grunnlysning i rommet — typisk middels nivå. Lesehjørne krever arbeidsbelysning rettet mot bok eller skriveflate, ofte høyere lux enn generell sone. Kvalitativ modell i L3: generell + oppgavebelyst — ikke lux-memorering eller DIALux. 2700 K er allerede riktig for kos; problemet er mangel på lokal armatur, ikke fargetemperatur i hele stuen.","practical":"Montøren foreslår golvlampe med justerbar arm, veggmontert leselampe eller takspot rett over stol — dimbar gjerne. Han forklarer at takdownlights langt unna gir lav lux i hjørnet selv med høy total lm i rommet. Eieren beholder varm generell belysning og får dedikert leselys — K05 plassering uten å skru opp watt overalt.","exam_trap":"Kandidater velger «øk watt overalt» eller «5000 K i hele stuen» når generell belysning allerede er OK. De tror høy lm i tak gir lik lux overalt.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Øke watt på alle taklamper","reason":"Mer watt i generell sone øker forbruk og varme uten å målrette leseflaten. Lokal armatur løser oppgaven presisere."},{"option_text":"Bytt til 5000 K i hele stuen","reason":"Kjøligere kelvin endrer stemning i hele rommet og adresserer ikke mangel på lux på lesestolen. Generell K var allerede passende."},{"option_text":"Lux er lik overalt når lm er høy nok","reason":"Lux avhenger av avstand og plassering. Høy lm i tak gir ikke automatisk høy lux i hjørne langt fra armaturer."}],"rule":"Generell + oppgave: lesehjørne trenger eget lys — ikke bare mer tak.","exam_strategy":{"look_for":"«God generell» + «mørk sone» → tilføy arbeidslys lokalt.","keywords":"«lokal lese-/arbeidslys», «oppgavebelyst», «generell erstatter ikke».","traps":"Mer watt globalt og høyere K overalt.","elimination":"Steg 1: Er generell OK? Steg 2: Strikk global watt/K. Steg 3: Velg lokal sone."},"theory":{"lesson_slug":"belysning/plassering-dimensjonering","lesson_title":"Lysnivå, romtyper, arbeidsområder","theory_ref":"THEORY_BELYSNING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/plassering-dimensjonering/BL15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/plassering-dimensjonering/BL15 (BL15)';
  END IF;

  -- belysning/plassering-dimensjonering/BL16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Unngå skygge i ansikt** — side/front gir jevnere **ansiktsbelysning**

Hva spørsmålet tester
Bad speil er klassisk L3-plassering: takspot rett foran speil gir skygge under øyne og hake. Side- eller frontmonterte armaturer lyser ansikt jevnere. Kandidaten skal forstå plasseringsprinsipp — ikke tro at IP forbyr all belysning eller at 5000 K er obligatorisk.

Faglig forklaring
Ansiktsbelysning ved speil krever lys fra vinkel som minimerer skygge — typisk sidevegger ved speil eller integrert frontlys i speilskap. Downlight i tak midt foran bruker gir toppllys som kaster skygger i ansiktet. IP-krav gjelder sone og produktvalg etter NEK 400-7-701 — de forbyr ikke belysning, men krever riktig klasse. Kelvin velges etter rom — ikke fast 5000 K for speil.

Praktisk montørscenario
Montøren tegner enkel skisse for eier: to vegarmaturer ved speil eller LED-liste på speilramme. Han viser hvorfor takspot alene gir mørke soner under bryn og hake ved barbering eller sminke. IP44 eller bedre velges etter sone — det er separat vurdering fra plassering.

⚠️ Typisk eksamensfelle
«Spot i tak alltid best» høres enkelt ut, men er feil for speil. IP-distraktor og «5000 K alltid» er modul- og K-feller.

Hvorfor de andre alternativene er feil
• Spot i tak er alltid best i bad — Takspot alene for speil gir typisk ujevn ansiktsbelysning med skygge — L3 anbefaler side/front for speilsonen.
• IP-krav forbyr all belysning i bad — Bad krever riktig IP og sone — ikke forbud mot belysning. Montøren velger godkjent armatur for sonen.
• Speil krever alltid 5000 K — Kelvin velges etter ønsket stemning og oppgave — varmt eller nøytralt er vanlig i boligbad; fast 5000 K er ikke pensumkrav.

Huskeregel
Bad speil: lys fra side eller front — unngå kun tak midt foran.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Speil + takspot → skygge i ansikt → side/front.
• Ord som avslører riktig svar: «ansiktsbelysning», «skygge», «side/front».
• Distraktorer som ofte lurer: IP-forbud og fast kelvin.
• Slik eliminerer du feil svar: Steg 1: Speilscenario? Steg 2: Strikk IP og K distraktor. Steg 3: Velg plassering.

Teorikobling
Lysnivå, romtyper, arbeidsområder (belysning/plassering-dimensjonering)
THEORY_BELYSNING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL16","sort_in_lesson":2,"question_id":"BL16","micro_lesson":{"correct_answer":"**Unngå skygge i ansikt** — side/front gir jevnere **ansiktsbelysning**","why_correct":"Bad speil er klassisk L3-plassering: takspot rett foran speil gir skygge under øyne og hake. Side- eller frontmonterte armaturer lyser ansikt jevnere. Kandidaten skal forstå plasseringsprinsipp — ikke tro at IP forbyr all belysning eller at 5000 K er obligatorisk.","concept":"Ansiktsbelysning ved speil krever lys fra vinkel som minimerer skygge — typisk sidevegger ved speil eller integrert frontlys i speilskap. Downlight i tak midt foran bruker gir toppllys som kaster skygger i ansiktet. IP-krav gjelder sone og produktvalg etter NEK 400-7-701 — de forbyr ikke belysning, men krever riktig klasse. Kelvin velges etter rom — ikke fast 5000 K for speil.","practical":"Montøren tegner enkel skisse for eier: to vegarmaturer ved speil eller LED-liste på speilramme. Han viser hvorfor takspot alene gir mørke soner under bryn og hake ved barbering eller sminke. IP44 eller bedre velges etter sone — det er separat vurdering fra plassering.","exam_trap":"«Spot i tak alltid best» høres enkelt ut, men er feil for speil. IP-distraktor og «5000 K alltid» er modul- og K-feller.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Spot i tak er alltid best i bad","reason":"Takspot alene for speil gir typisk ujevn ansiktsbelysning med skygge — L3 anbefaler side/front for speilsonen."},{"option_text":"IP-krav forbyr all belysning i bad","reason":"Bad krever riktig IP og sone — ikke forbud mot belysning. Montøren velger godkjent armatur for sonen."},{"option_text":"Speil krever alltid 5000 K","reason":"Kelvin velges etter ønsket stemning og oppgave — varmt eller nøytralt er vanlig i boligbad; fast 5000 K er ikke pensumkrav."}],"rule":"Bad speil: lys fra side eller front — unngå kun tak midt foran.","exam_strategy":{"look_for":"Speil + takspot → skygge i ansikt → side/front.","keywords":"«ansiktsbelysning», «skygge», «side/front».","traps":"IP-forbud og fast kelvin.","elimination":"Steg 1: Speilscenario? Steg 2: Strikk IP og K distraktor. Steg 3: Velg plassering."},"theory":{"lesson_slug":"belysning/plassering-dimensjonering","lesson_title":"Lysnivå, romtyper, arbeidsområder","theory_ref":"THEORY_BELYSNING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/plassering-dimensjonering/BL16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/plassering-dimensjonering/BL16 (BL16)';
  END IF;

  -- belysning/plassering-dimensjonering/BL17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Armaturtype, antall, kelvin** i **kursfortegnelse/FDV** — ikke bare «lamper montert»

Hva spørsmålet tester
K08 i næring krever enkel dokumentasjon av belysningsvalg — armaturtype, antall og kelvin i kursfortegnelse eller FDV — slik at facility kan drifte og vedlikeholde. Muntlig gjennomgang alene, bare total watt på hovedsikring, eller DALI-programmering er feil fokus.

Faglig forklaring
Bolig vs. næring: næring forventer sporbar dokumentasjon. K08 i belysningsmodulen er «delvis» — enkel armaturliste og merking, ikke full prosjektering. Facility trenger vite hva som er montert per kurs for bestilling av erstatning og feilsøking. Total watt på hovedsikring sier lite om enkelte soner. DALI er utenfor pensum og ikke alltid påkrevd.

Praktisk montørscenario
Montøren oppdaterer kursfortegnelse: «Kontor 2. etg — 12× LED panel 4000 K 40 W, dimbar». Han leverer enkel FDV-notat med armaturliste — ikke bare «jobb utført» muntlig. Facility får grunnlag for sensorjustering og fremtidige bytter uten å gjette produkt.

⚠️ Typisk eksamensfelle
Kandidater velger muntlig overlevering eller hovedsikring watt — for vagt for K08. DALI er distraktor fra automasjon.

Hvorfor de andre alternativene er feil
• Kun muntlig gjennomgang — K08 krever skriftlig sporbarhet — armaturtype og antall — for drift og vedlikehold i næring.
• Bare total watt på hovedsikring — Summen på hovedsikring identifiserer ikke hvilke armaturer som sitter på hvilken kurs eller hvilken kelvin som er valgt.
• Full DALI-programmering er alltid påkrevd — DALI er bus-system utenfor standard pensum og ikke generelt påkrevd for enkel LED-ombygging.

Huskeregel
K08 næring: type, antall, kelvin i kursfortegnelse/FDV.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Overlevering facility» + K08 → armaturliste, ikke muntlig alene.
• Ord som avslører riktig svar: «armaturtype, antall, kelvin», «kursfortegnelse/FDV».
• Distraktorer som ofte lurer: Muntlig, hovedsikring, DALI.
• Slik eliminerer du feil svar: Steg 1: K08 dokumentasjon? Steg 2: Strikk vag og DALI. Steg 3: Velg spesifikk armaturliste.

Teorikobling
Lysnivå, romtyper, arbeidsområder (belysning/plassering-dimensjonering)
THEORY_BELYSNING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/plassering-dimensjonering/BL17","sort_in_lesson":3,"question_id":"BL17","micro_lesson":{"correct_answer":"**Armaturtype, antall, kelvin** i **kursfortegnelse/FDV** — ikke bare «lamper montert»","why_correct":"K08 i næring krever enkel dokumentasjon av belysningsvalg — armaturtype, antall og kelvin i kursfortegnelse eller FDV — slik at facility kan drifte og vedlikeholde. Muntlig gjennomgang alene, bare total watt på hovedsikring, eller DALI-programmering er feil fokus.","concept":"Bolig vs. næring: næring forventer sporbar dokumentasjon. K08 i belysningsmodulen er «delvis» — enkel armaturliste og merking, ikke full prosjektering. Facility trenger vite hva som er montert per kurs for bestilling av erstatning og feilsøking. Total watt på hovedsikring sier lite om enkelte soner. DALI er utenfor pensum og ikke alltid påkrevd.","practical":"Montøren oppdaterer kursfortegnelse: «Kontor 2. etg — 12× LED panel 4000 K 40 W, dimbar». Han leverer enkel FDV-notat med armaturliste — ikke bare «jobb utført» muntlig. Facility får grunnlag for sensorjustering og fremtidige bytter uten å gjette produkt.","exam_trap":"Kandidater velger muntlig overlevering eller hovedsikring watt — for vagt for K08. DALI er distraktor fra automasjon.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun muntlig gjennomgang","reason":"K08 krever skriftlig sporbarhet — armaturtype og antall — for drift og vedlikehold i næring."},{"option_text":"Bare total watt på hovedsikring","reason":"Summen på hovedsikring identifiserer ikke hvilke armaturer som sitter på hvilken kurs eller hvilken kelvin som er valgt."},{"option_text":"Full DALI-programmering er alltid påkrevd","reason":"DALI er bus-system utenfor standard pensum og ikke generelt påkrevd for enkel LED-ombygging."}],"rule":"K08 næring: type, antall, kelvin i kursfortegnelse/FDV.","exam_strategy":{"look_for":"«Overlevering facility» + K08 → armaturliste, ikke muntlig alene.","keywords":"«armaturtype, antall, kelvin», «kursfortegnelse/FDV».","traps":"Muntlig, hovedsikring, DALI.","elimination":"Steg 1: K08 dokumentasjon? Steg 2: Strikk vag og DALI. Steg 3: Velg spesifikk armaturliste."},"theory":{"lesson_slug":"belysning/plassering-dimensjonering","lesson_title":"Lysnivå, romtyper, arbeidsområder","theory_ref":"THEORY_BELYSNING_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/plassering-dimensjonering/BL17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/plassering-dimensjonering/BL17 (BL17)';
  END IF;

  -- belysning/plassering-dimensjonering/BL18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Lys skal være foran/for arbeidsflaten** — bak bruker gir skygge

Hva spørsmålet tester
Grunnregel L3: lys foran arbeid, ikke bak. Belysning bak bruker kaster kroppsskygge på benk — gjelder verksted, kjøkken og kontor. Kandidaten skal identifisere plasseringsfeil, ikke blame kelvin, candela eller Ra.

Faglig forklaring
Arbeidsbelysning skal belyse flaten mellom bruker og oppgave — typisk foran eller over, ikke bak ryggen. Skygge på verkstedbenk med lys bak er forutsigbart. Kelvin endrer farge, candela retningsstyrke og Ra fargegjengivelse — ingen av dem fikser feil geometri. Montøren flytter armatur foran arbeidsområde eller legger til under-benk/overskap.

Praktisk montørscenario
Montøren ser at stripelys er montert på vegg bak operatør. Han flytter til front — arm på stativ, takskinne foran benk, eller vegarmatur foran arbeidsretning. Brukeren får lys på detaljer uten egen silhuett i veien — samme lm gir plutselig «nok lys» fordi lux på flaten øker der det trengs.

⚠️ Typisk eksamensfelle
Kandidater velger kelvin eller Ra når symptom er klassisk skygge bak bruker — de leter etter «tekniske tall» i stedet for plassering.

Hvorfor de andre alternativene er feil
• For lav kelvin — Kelvin endrer fargetone, ikke skyggegeometri. Problemet er lys bak bruker, ikke varmt vs. kjølig lys.
• For få candela — Mer candela uten riktig plassering løser ikke kroppsskygge. Retning og posisjon relative til bruker avgjør.
• For høy Ra — Ra handler om fargegjengivelse — irrelevant når flaten er mørk pga. skygge bak operatør.

Huskeregel
Arbeidsflate: lys foran bruker — aldri bare bak.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Belysning bak» + «skygge» → flytt foran.
• Ord som avslører riktig svar: «foran/for arbeidsflaten», «bak bruker gir skygge».
• Distraktorer som ofte lurer: K, cd og Ra når det er ren plassering.
• Slik eliminerer du feil svar: Steg 1: Hvor sitter lyset? Steg 2: Bak bruker? Steg 3: Velg foran arbeid.

Teorikobling
Lysnivå, romtyper, arbeidsområder (belysning/plassering-dimensjonering)
THEORY_BELYSNING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL18","sort_in_lesson":4,"question_id":"BL18","micro_lesson":{"correct_answer":"**Lys skal være foran/for arbeidsflaten** — bak bruker gir skygge","why_correct":"Grunnregel L3: lys foran arbeid, ikke bak. Belysning bak bruker kaster kroppsskygge på benk — gjelder verksted, kjøkken og kontor. Kandidaten skal identifisere plasseringsfeil, ikke blame kelvin, candela eller Ra.","concept":"Arbeidsbelysning skal belyse flaten mellom bruker og oppgave — typisk foran eller over, ikke bak ryggen. Skygge på verkstedbenk med lys bak er forutsigbart. Kelvin endrer farge, candela retningsstyrke og Ra fargegjengivelse — ingen av dem fikser feil geometri. Montøren flytter armatur foran arbeidsområde eller legger til under-benk/overskap.","practical":"Montøren ser at stripelys er montert på vegg bak operatør. Han flytter til front — arm på stativ, takskinne foran benk, eller vegarmatur foran arbeidsretning. Brukeren får lys på detaljer uten egen silhuett i veien — samme lm gir plutselig «nok lys» fordi lux på flaten øker der det trengs.","exam_trap":"Kandidater velger kelvin eller Ra når symptom er klassisk skygge bak bruker — de leter etter «tekniske tall» i stedet for plassering.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"For lav kelvin","reason":"Kelvin endrer fargetone, ikke skyggegeometri. Problemet er lys bak bruker, ikke varmt vs. kjølig lys."},{"option_text":"For få candela","reason":"Mer candela uten riktig plassering løser ikke kroppsskygge. Retning og posisjon relative til bruker avgjør."},{"option_text":"For høy Ra","reason":"Ra handler om fargegjengivelse — irrelevant når flaten er mørk pga. skygge bak operatør."}],"rule":"Arbeidsflate: lys foran bruker — aldri bare bak.","exam_strategy":{"look_for":"«Belysning bak» + «skygge» → flytt foran.","keywords":"«foran/for arbeidsflaten», «bak bruker gir skygge».","traps":"K, cd og Ra når det er ren plassering.","elimination":"Steg 1: Hvor sitter lyset? Steg 2: Bak bruker? Steg 3: Velg foran arbeid."},"theory":{"lesson_slug":"belysning/plassering-dimensjonering","lesson_title":"Lysnivå, romtyper, arbeidsområder","theory_ref":"THEORY_BELYSNING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/plassering-dimensjonering/BL18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/plassering-dimensjonering/BL18 (BL18)';
  END IF;

  -- belysning/plassering-dimensjonering/BL19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Tilføy armaturer som lyser inn i hyllflatene / juster plassering** — generell gangbelysning lyser ikke **varer/flate**

Hva spørsmålet tester
Høye hyller i butikk med downlights i gang — bunnen av hyller blir mørk fordi generell takbelysning ikke lyser inn i vertikale flater. L3 dimensjonering: tilføy eller plasser armaturer mot hyller/varer — ikke DIALux, ikke bare mer watt, ikke halogen for «varme».

Faglig forklaring
Generell belysning i gang gir lux på gulv og midtgang — ikke nødvendigvis på merchandise i høye hyller. Vertikale flater trenger lys rettet inn fra front, hyllbelyste spots eller justert plassering. DIALux på ingeniør-nivå er modulgrense. Mer watt i samme downlights endrer lite på hyllbunn. Halogen endrer lm/W og varme — ikke grunnleggende plasseringsproblem.

Praktisk montørscenario
Montøren kartlegger mørke soner på hyllbunn og foreslår LED-linje i hyll front, justerbare spots mot varer, eller supplementarmaturer i gang rettet inn i hyller — kvalitativ vurdering uten luxpunkt-beregning. Butikkeier får synlige varer uten å flode taket med maks watt.

⚠️ Typisk eksamensfelle
DIALux og lux-memorering er utenfor pensum. «Mer watt overalt» er Phase 1-løsning som ikke lyser hyllflaten.

Hvorfor de andre alternativene er feil
• Regn lux med DIALux og memorér tabell — DIALux og detaljert luxpunkt-beregning er utenfor ELE3030 belysningsmodul — kvalitativ plassering er pensum.
• Øk watt på alle downlights til maks — Mer watt i gang-downlights lyser fortsatt primært gulv og midtgang — hyllbunn forblir mørk uten riktet belysning inn i hyller.
• Bytt til halogen for varmere farge — Kelvin og teknologi endrer ikke at generell gangbelysning ikke treffer varer på hyllbunn. Plassering og supplement er svaret.

Huskeregel
Hyllevarer trenger lys inn i flaten — generell gang alene holder ikke.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Gang OK, hyller mørke» → plassering mot varer, ikke mer global watt.
• Ord som avslører riktig svar: «lyser inn i hyllflatene», «juster plassering», «generell gang lyser ikke varer».
• Distraktorer som ofte lurer: DIALux, maks watt, halogen farge.
• Slik eliminerer du feil svar: Steg 1: Vertikal flate? Steg 2: Strikk DIALux og watt. Steg 3: Velg supplement/plassering.

Teorikobling
Lysnivå, romtyper, arbeidsområder (belysning/plassering-dimensjonering)
THEORY_BELYSNING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL19","sort_in_lesson":5,"question_id":"BL19","micro_lesson":{"correct_answer":"**Tilføy armaturer som lyser inn i hyllflatene / juster plassering** — generell gangbelysning lyser ikke **varer/flate**","why_correct":"Høye hyller i butikk med downlights i gang — bunnen av hyller blir mørk fordi generell takbelysning ikke lyser inn i vertikale flater. L3 dimensjonering: tilføy eller plasser armaturer mot hyller/varer — ikke DIALux, ikke bare mer watt, ikke halogen for «varme».","concept":"Generell belysning i gang gir lux på gulv og midtgang — ikke nødvendigvis på merchandise i høye hyller. Vertikale flater trenger lys rettet inn fra front, hyllbelyste spots eller justert plassering. DIALux på ingeniør-nivå er modulgrense. Mer watt i samme downlights endrer lite på hyllbunn. Halogen endrer lm/W og varme — ikke grunnleggende plasseringsproblem.","practical":"Montøren kartlegger mørke soner på hyllbunn og foreslår LED-linje i hyll front, justerbare spots mot varer, eller supplementarmaturer i gang rettet inn i hyller — kvalitativ vurdering uten luxpunkt-beregning. Butikkeier får synlige varer uten å flode taket med maks watt.","exam_trap":"DIALux og lux-memorering er utenfor pensum. «Mer watt overalt» er Phase 1-løsning som ikke lyser hyllflaten.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Regn lux med DIALux og memorér tabell","reason":"DIALux og detaljert luxpunkt-beregning er utenfor ELE3030 belysningsmodul — kvalitativ plassering er pensum."},{"option_text":"Øk watt på alle downlights til maks","reason":"Mer watt i gang-downlights lyser fortsatt primært gulv og midtgang — hyllbunn forblir mørk uten riktet belysning inn i hyller."},{"option_text":"Bytt til halogen for varmere farge","reason":"Kelvin og teknologi endrer ikke at generell gangbelysning ikke treffer varer på hyllbunn. Plassering og supplement er svaret."}],"rule":"Hyllevarer trenger lys inn i flaten — generell gang alene holder ikke.","exam_strategy":{"look_for":"«Gang OK, hyller mørke» → plassering mot varer, ikke mer global watt.","keywords":"«lyser inn i hyllflatene», «juster plassering», «generell gang lyser ikke varer».","traps":"DIALux, maks watt, halogen farge.","elimination":"Steg 1: Vertikal flate? Steg 2: Strikk DIALux og watt. Steg 3: Velg supplement/plassering."},"theory":{"lesson_slug":"belysning/plassering-dimensjonering","lesson_title":"Lysnivå, romtyper, arbeidsområder","theory_ref":"THEORY_BELYSNING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/plassering-dimensjonering/BL19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/plassering-dimensjonering/BL19 (BL19)';
  END IF;

  -- belysning/plassering-dimensjonering/BL20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Arbeidsbelysning rettes mot oppgaveflaten** (benk, skrivebord) og er ofte **høyere nivå enn generell** i rommet

Hva spørsmålet tester
Definisjonsspørsmål om L3-kjerne: generell belysning gir grunnlys i rommet; arbeidsbelysning retter seg mot oppgaveflate og er ofte høyere nivå kvalitativt — kjøkkenbenk, skrivebord, verksted. Ikke «generell alltid sterkere», ikke samme krav overalt, ikke bare utendørs.

Faglig forklaring
Generell belysning — tak, jevn fordeling — gir navigasjon og komfort i rommet. Arbeidsbelysning supplerer der presisjon kreves: lesing, matlaging, detaljarbeid. I praksis monteres arbeidslys nærmere flaten og med høyere lux-behov enn generell sone — kvalitativ modell uten eksakte tabelltall på eksamen. Bolig har ulike behov per rom; arbeidsbelysning er like relevant innendørs som i verksted.

Praktisk montørscenario
Montøren forklarer lærling i nytt kjøkken: tolv downlights gir generell stue/kjøkken-atmosfære, mens tre spots over benk er arbeidsbelysning — rettet, sterkere opplevd på flaten. Samme rom, to roller. Skrivebord får egen lampe selv om taklys finnes — generell + oppgave.

⚠️ Typisk eksamensfelle
«Generell alltid sterkere» og «arbeid bare utendørs» er intuitive feil. Pensum krever oppgavefokus innendørs.

Hvorfor de andre alternativene er feil
• Generell er alltid sterkere enn arbeid — Ofte motsatt: arbeidsbelysning har høyere krav på oppgaveflaten enn generell sone i samme rom — benk vs. gang i kjøkken.
• Det er samme krav overalt i bolig — Romtyper har ulikt behov — stue generell, kjøkkenbenk arbeid, bad speil arbeid — L3 skiller soner.
• Arbeidsbelysning gjelder bare utendørs — Innendørs arbeidsflater — benk, pult, speil — er hovedeksempler på arbeidsbelysning i pensum.

Huskeregel
Generell = rommet · Arbeid = oppgaveflaten — ofte høyere nivå der.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Definisjon generell vs. arbeid → retning mot flaten og nivå.
• Ord som avslører riktig svar: «oppgaveflaten», «høyere nivå enn generell», «benk, skrivebord».
• Distraktorer som ofte lurer: «Alltid sterkere generell» og «bare utendørs».
• Slik eliminerer du feil svar: Steg 1: To typer belysning? Steg 2: Strikk absolutte påstander. Steg 3: Velg oppgaveflate-fokus.

Teorikobling
Lysnivå, romtyper, arbeidsområder (belysning/plassering-dimensjonering)
THEORY_BELYSNING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL20","sort_in_lesson":6,"question_id":"BL20","micro_lesson":{"correct_answer":"**Arbeidsbelysning rettes mot oppgaveflaten** (benk, skrivebord) og er ofte **høyere nivå enn generell** i rommet","why_correct":"Definisjonsspørsmål om L3-kjerne: generell belysning gir grunnlys i rommet; arbeidsbelysning retter seg mot oppgaveflate og er ofte høyere nivå kvalitativt — kjøkkenbenk, skrivebord, verksted. Ikke «generell alltid sterkere», ikke samme krav overalt, ikke bare utendørs.","concept":"Generell belysning — tak, jevn fordeling — gir navigasjon og komfort i rommet. Arbeidsbelysning supplerer der presisjon kreves: lesing, matlaging, detaljarbeid. I praksis monteres arbeidslys nærmere flaten og med høyere lux-behov enn generell sone — kvalitativ modell uten eksakte tabelltall på eksamen. Bolig har ulike behov per rom; arbeidsbelysning er like relevant innendørs som i verksted.","practical":"Montøren forklarer lærling i nytt kjøkken: tolv downlights gir generell stue/kjøkken-atmosfære, mens tre spots over benk er arbeidsbelysning — rettet, sterkere opplevd på flaten. Samme rom, to roller. Skrivebord får egen lampe selv om taklys finnes — generell + oppgave.","exam_trap":"«Generell alltid sterkere» og «arbeid bare utendørs» er intuitive feil. Pensum krever oppgavefokus innendørs.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Generell er alltid sterkere enn arbeid","reason":"Ofte motsatt: arbeidsbelysning har høyere krav på oppgaveflaten enn generell sone i samme rom — benk vs. gang i kjøkken."},{"option_text":"Det er samme krav overalt i bolig","reason":"Romtyper har ulikt behov — stue generell, kjøkkenbenk arbeid, bad speil arbeid — L3 skiller soner."},{"option_text":"Arbeidsbelysning gjelder bare utendørs","reason":"Innendørs arbeidsflater — benk, pult, speil — er hovedeksempler på arbeidsbelysning i pensum."}],"rule":"Generell = rommet · Arbeid = oppgaveflaten — ofte høyere nivå der.","exam_strategy":{"look_for":"Definisjon generell vs. arbeid → retning mot flaten og nivå.","keywords":"«oppgaveflaten», «høyere nivå enn generell», «benk, skrivebord».","traps":"«Alltid sterkere generell» og «bare utendørs».","elimination":"Steg 1: To typer belysning? Steg 2: Strikk absolutte påstander. Steg 3: Velg oppgaveflate-fokus."},"theory":{"lesson_slug":"belysning/plassering-dimensjonering","lesson_title":"Lysnivå, romtyper, arbeidsområder","theory_ref":"THEORY_BELYSNING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/plassering-dimensjonering/BL20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/plassering-dimensjonering/BL20 (BL20)';
  END IF;

  -- belysning/plassering-dimensjonering/BL21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Plassering og blendingsrisiko (UGR)** — **jevnere/indirekte** løsning fremfor spot rett i øyehøyde

Hva spørsmålet tester
Spørsmålet tester om kandidaten forstår at blending ved skjermarbeid først og fremst er et plasserings- og armaturtype-problem, ikke et watt- eller fargetemperatur-problem. På kontor med dataskjermer er downlights montert rett over arbeidsflaten en klassisk feil: lyset treffer skjermen i en vinkel som gir refleksjoner og ubehag, selv når lux-nivået på papiret ser akseptabelt ut. Kandidaten skal prioritere blendingsrisiko og UGR-konseptet — altså hvor sterkt lyset oppleves i øyehøyde — og vurdere jevnere eller mer indirekte belysning fremfor å «skru opp» eksisterende spotter. Spørsmålet skiller L3 romforståelse fra L1 watt/lm-feller og fra ingeniørverktøy som DIALux, som ligger utenfor pensum.

Faglig forklaring
Generell takbelysning og arbeidsbelysning ved skjerm er to forskjellige behov. Kontor har typisk høyere lysbehov enn stue, men like viktig er at lyset ikke kommer direkte inn i synsfeltet. Downlights med smal eller middels strålevinkel rett over pult gir høy luminans i taksonen og refleksjoner på matte eller glatte skjermer. UGR (Unified Glare Rating) er et mål på blendingsrisiko — montøren trenger ikke regne UGR på eksamen, men må forstå at «for mye direkte lys i øyehøyde» er problemet. Løsninger inkluderer å flytte armaturer bak bruker, bruke bredere fordeling, indirekte lys (refleksjon mot tak/vegg), eller armaturer merket med lav UGR. Mer watt på samme feilplasserte spotter forverrer ofte blendingen. Kelvin og halogen vs. LED endrer opplevelse, men løser ikke grunnleggende retning og vinkel mot skjerm.

Praktisk montørscenario
Montøren befinner seg på kontorlandskap der flere ansatte klager over «stikkende» lys i skjermen og hodepine etter lange dager. Taket har downlights i rutenett rett over hver pult. Før han bestiller kraftigere armaturer går han rundt og ser på vinkler: lyset treffer skjermflaten og brillerglass. Han foreslår å flytte noen punkter til korridorsone over gang, supplere med indirekte linjearmaturer langs vegg, eller bytte til armaturer med bedre bländingskontroll. Han dokumenterer forslaget for facility og peker på at problemet er plassering og type — ikke at rommet mangler lumen totalt. DIALux og lux-tabeller nevnes ikke som første grep; praktisk observasjon og L3-regler styrer valget.

⚠️ Typisk eksamensfelle
Kandidater velger «øk watt» fordi klagen høres ut som «for mørkt», eller «bytt til halogen» fordi varmt lys assosieres med komfort. Begge distraktorer ignorerer at stemmen sier **blending** og **skjermarbeid** — da er retning og plassering avgjørende. «Regn lux med DIALux» er modulgrense-distraktor: belysningsmodulen tester kvalitativ vurdering, ikke prosjekteringsprogram. Mange glemmer at kontor har høyere arbeidslysbehov enn stue, men at mer direkte spot over pult er feil retning selv med «nok» lux.

Hvorfor de andre alternativene er feil
• Bytt til halogen for varmere lys — Halogen endrer fargetemperatur og lm/W, men downlights rett over pult gir fortsatt direkte lys inn i skjerm og øyehøyde. Blending skyldes plassering og armaturtype, ikke at LED er «for kald». Halogen gir dessuten høyere varme og lavere effektivitet uten å løse UGR-problemet.
• Øk watt til maks på alle armaturer — Høyere effekt på samme spotter øker ofte luminans og refleksjoner på skjerm. Problemet er ikke mangel på total lm i rommet, men feil retning mot arbeidsflaten. Watt er distraktor fra vekselstrøm/installasjon og løser ikke blendingsklage.
• Regn lux med DIALux — Fotometrisk punktberegning med DIALux ligger utenfor ELE3030 pensum i belysningsmodulen. Montøren skal kvalitativt vurdere plassering og blendingsrisiko, ikke starte ingeniørprosjektering. Lux på flaten sier lite om blending i øyehøyde uten riktig armaturvalg.

Huskeregel
Blending på skjerm → tenk plassering og UGR før watt. Downlight rett over pult er feil — velg jevn eller indirekte løsning.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Nøkkelord **blending**, **skjermarbeid**, **downlights rett over pult**. Dette er L3 plassering i næring, ikke L1 lm/watt og ikke L4 styring.
• Ord som avslører riktig svar: «Blending», «UGR», «jevnere/indirekte», «plassering» og «ikke spot i øyehøyde» peker mot riktig alternativ.
• Distraktorer som ofte lurer: Watt og halogen frister fordi de er kjent fra andre moduler. DIALux høres faglig ut, men er utenfor pensum. «Mer lys» tolkes feil som mer watt i stedet for bedre fordeling.
• Slik eliminerer du feil svar: Steg 1: Identifiser symptom — blending, ikke mørkt rom. Steg 2: Strikk watt, halogen og DIALux. Steg 3: Velg plassering og blendingsrisiko med jevnere/indirekte løsning.

Teorikobling
Lysnivå, romtyper, arbeidsområder (belysning/plassering-dimensjonering)
THEORY_BELYSNING_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/plassering-dimensjonering/BL21","sort_in_lesson":7,"question_id":"BL21","micro_lesson":{"correct_answer":"**Plassering og blendingsrisiko (UGR)** — **jevnere/indirekte** løsning fremfor spot rett i øyehøyde","why_correct":"Spørsmålet tester om kandidaten forstår at blending ved skjermarbeid først og fremst er et plasserings- og armaturtype-problem, ikke et watt- eller fargetemperatur-problem. På kontor med dataskjermer er downlights montert rett over arbeidsflaten en klassisk feil: lyset treffer skjermen i en vinkel som gir refleksjoner og ubehag, selv når lux-nivået på papiret ser akseptabelt ut. Kandidaten skal prioritere blendingsrisiko og UGR-konseptet — altså hvor sterkt lyset oppleves i øyehøyde — og vurdere jevnere eller mer indirekte belysning fremfor å «skru opp» eksisterende spotter. Spørsmålet skiller L3 romforståelse fra L1 watt/lm-feller og fra ingeniørverktøy som DIALux, som ligger utenfor pensum.","concept":"Generell takbelysning og arbeidsbelysning ved skjerm er to forskjellige behov. Kontor har typisk høyere lysbehov enn stue, men like viktig er at lyset ikke kommer direkte inn i synsfeltet. Downlights med smal eller middels strålevinkel rett over pult gir høy luminans i taksonen og refleksjoner på matte eller glatte skjermer. UGR (Unified Glare Rating) er et mål på blendingsrisiko — montøren trenger ikke regne UGR på eksamen, men må forstå at «for mye direkte lys i øyehøyde» er problemet. Løsninger inkluderer å flytte armaturer bak bruker, bruke bredere fordeling, indirekte lys (refleksjon mot tak/vegg), eller armaturer merket med lav UGR. Mer watt på samme feilplasserte spotter forverrer ofte blendingen. Kelvin og halogen vs. LED endrer opplevelse, men løser ikke grunnleggende retning og vinkel mot skjerm.","practical":"Montøren befinner seg på kontorlandskap der flere ansatte klager over «stikkende» lys i skjermen og hodepine etter lange dager. Taket har downlights i rutenett rett over hver pult. Før han bestiller kraftigere armaturer går han rundt og ser på vinkler: lyset treffer skjermflaten og brillerglass. Han foreslår å flytte noen punkter til korridorsone over gang, supplere med indirekte linjearmaturer langs vegg, eller bytte til armaturer med bedre bländingskontroll. Han dokumenterer forslaget for facility og peker på at problemet er plassering og type — ikke at rommet mangler lumen totalt. DIALux og lux-tabeller nevnes ikke som første grep; praktisk observasjon og L3-regler styrer valget.","exam_trap":"Kandidater velger «øk watt» fordi klagen høres ut som «for mørkt», eller «bytt til halogen» fordi varmt lys assosieres med komfort. Begge distraktorer ignorerer at stemmen sier **blending** og **skjermarbeid** — da er retning og plassering avgjørende. «Regn lux med DIALux» er modulgrense-distraktor: belysningsmodulen tester kvalitativ vurdering, ikke prosjekteringsprogram. Mange glemmer at kontor har høyere arbeidslysbehov enn stue, men at mer direkte spot over pult er feil retning selv med «nok» lux.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bytt til halogen for varmere lys","reason":"Halogen endrer fargetemperatur og lm/W, men downlights rett over pult gir fortsatt direkte lys inn i skjerm og øyehøyde. Blending skyldes plassering og armaturtype, ikke at LED er «for kald». Halogen gir dessuten høyere varme og lavere effektivitet uten å løse UGR-problemet."},{"option_text":"Øk watt til maks på alle armaturer","reason":"Høyere effekt på samme spotter øker ofte luminans og refleksjoner på skjerm. Problemet er ikke mangel på total lm i rommet, men feil retning mot arbeidsflaten. Watt er distraktor fra vekselstrøm/installasjon og løser ikke blendingsklage."},{"option_text":"Regn lux med DIALux","reason":"Fotometrisk punktberegning med DIALux ligger utenfor ELE3030 pensum i belysningsmodulen. Montøren skal kvalitativt vurdere plassering og blendingsrisiko, ikke starte ingeniørprosjektering. Lux på flaten sier lite om blending i øyehøyde uten riktig armaturvalg."}],"rule":"Blending på skjerm → tenk plassering og UGR før watt. Downlight rett over pult er feil — velg jevn eller indirekte løsning.","exam_strategy":{"look_for":"Nøkkelord **blending**, **skjermarbeid**, **downlights rett over pult**. Dette er L3 plassering i næring, ikke L1 lm/watt og ikke L4 styring.","keywords":"«Blending», «UGR», «jevnere/indirekte», «plassering» og «ikke spot i øyehøyde» peker mot riktig alternativ.","traps":"Watt og halogen frister fordi de er kjent fra andre moduler. DIALux høres faglig ut, men er utenfor pensum. «Mer lys» tolkes feil som mer watt i stedet for bedre fordeling.","elimination":"Steg 1: Identifiser symptom — blending, ikke mørkt rom. Steg 2: Strikk watt, halogen og DIALux. Steg 3: Velg plassering og blendingsrisiko med jevnere/indirekte løsning."},"theory":{"lesson_slug":"belysning/plassering-dimensjonering","lesson_title":"Lysnivå, romtyper, arbeidsområder","theory_ref":"THEORY_BELYSNING_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/plassering-dimensjonering/BL21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/plassering-dimensjonering/BL21 (BL21)';
  END IF;

  -- belysning/styring-belysning/BL22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Skumringssensor + PIR (kombisensor)** — **mørkt + bevegelse**

Hva spørsmålet tester
Spørsmålet tester om kandidaten skiller to ulike sensorfunksjoner og kan kombinere dem riktig for utendørs carport. Eierens krav har to betingelser: lyset skal **ikke** være på dagtid (omgivelseslys tilstrekkelig), og det skal **slås på når noen kommer** (bevegelse). Det krever skumringssensor som måler lux-grense utendørs og PIR som detekterer bevegelse — typisk i én kombisensor. Kandidaten skal ikke velge løsninger som bare dekker én del av kravet, som ren trappeautomat (tid etter trykk), manuell bryter (ingen automatikk), eller skumring montert feil sted inne i garasje uten riktig dagslysreferanse.

Faglig forklaring
Skumringssensor (fotocelle) måler omgivelseslys og holder utelys av når det er lyst nok ute — uavhengig av klokkeslett. PIR (passiv infrarød) reagerer på bevegelse av varm gjenstand (person, bil) og er standard for «noen kommer». Kombisensor kobler begge: armaturen får spenning først når det er mørkt **og** bevegelse detekteres (eller etter produsentlogikk: skumring tillater, PIR trigger). Dette gir K06-besparelse ved å unngå dagtid-drift og unødvendig nattlys uten trafikk. Trappeautomat er tidsstyring etter **brytertrykk** — ikke bevegelsesdeteksjon. Manuell bryter krever at noen alltid husker å slå av/på. Skumring **inni** garasje måler feil lysforhold og gir ikke pålitelig «ute er mørkt».

Praktisk montørscenario
Montøren befinner seg under carport med to utendørs LED-armaturer. Eieren vil slippe lys på midt på dagen når solen treffer, men ha trygg belysning når han kommer hjem i mørket. Montøren velger IP-klassifisert kombisensor montert med fri sikt mot utelys, kobler skumring og PIR etter produsentschema, og justerer lux-grense slik at lys ikke tennes i dagslys. Han unngår trappeautomat fordi ingen trykker bryter ved ankomst med bil. Han dokumenterer valg for K06: kortere driftstid enn «alltid på om natten». IP på armatur og sensor sjekkes for utendørs plassering.

⚠️ Typisk eksamensfelle
Kandidater tror «sensor = PIR» og glemmer kravet om **ikke på dagtid** — da slår lyset på ved bevegelse også klart på dagen. Andre velger **kun skumring** uten PIR, og får lys hele natten når det er mørkt uten at noen er der. «Trappeautomat» forveksles med automatikk generelt, selv om den krever bryter og fast tid — feil for carport-ankomst. «Skumring inne i garasje» høres logisk ut, men gir feil lux-måling.

Hvorfor de andre alternativene er feil
• Kun trappeautomat — Trappeautomat slår på ved brytertrykk og av etter innstilt tid (typisk 3–15 min). Den detekterer ikke bevegelse alene og krever manuelt trykk — upraktisk ved bilankomst uten fast bryter ved innkjøring. Den hindrer heller ikke drift dagtid hvis noen trykker bryter.
• Kun manuell bryter — Manuell styring oppfyller ikke krav om automatikk ved mørke og ankomst. Eier må huske av/på; ingen K06-besparelse og dårlig sikkerhet ved ankomst med hendene fulle.
• Skumringssensor inne i garasje — Inne i garasje/carport er lux-nivået ofte mørkt også på dagtid pga. tak og vegger. Sensoren tror det er «natt» og tillater unødvendig drift. Skumring skal måle **omgivelseslys ute** med riktig plassering og vinkel.

Huskeregel
Utelys «mørkt + noen kommer» = skumring **og** PIR — ofte kombisensor. Skumring = lux ute · PIR = bevegelse · Trappeautomat = tid etter **trykk**. Ikke bland disse tre. Carport og inngang: IP på armatur og sensor. Dagtid av = skumringens jobb; trigger ved ankomst = PIR. Manuell bryter alene er ikke automatikk. Skumring inne gir feil dagslysreferanse. K06: kortere tid lyset er på.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: To krav i samme stem: **ikke dagtid** + **når noen kommer**. Det krever to funksjoner kombinert.
• Ord som avslører riktig svar: «Carport», «utelys», «mørke», «noen kommer», «kombinasjon» og «kombisensor» leder til skumring + PIR.
• Distraktorer som ofte lurer: Trappeautomat brukes som generisk «automatikk». PIR alene glemmer dagtid-kravet. Skumring inne høres plausibelt for uerfarne.
• Slik eliminerer du feil svar: Steg 1: List krav — mørkt ute + bevegelse. Steg 2: Match funksjon — skumring + PIR. Steg 3: Strikk trappeautomat, ren bryter og feilplassert skumring.

Teorikobling
Brytere, dimmere, sensorer, tidsstyring (belysning/styring-belysning)
THEORY_BELYSNING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/styring-belysning/BL22","sort_in_lesson":1,"question_id":"BL22","micro_lesson":{"correct_answer":"**Skumringssensor + PIR (kombisensor)** — **mørkt + bevegelse**","why_correct":"Spørsmålet tester om kandidaten skiller to ulike sensorfunksjoner og kan kombinere dem riktig for utendørs carport. Eierens krav har to betingelser: lyset skal **ikke** være på dagtid (omgivelseslys tilstrekkelig), og det skal **slås på når noen kommer** (bevegelse). Det krever skumringssensor som måler lux-grense utendørs og PIR som detekterer bevegelse — typisk i én kombisensor. Kandidaten skal ikke velge løsninger som bare dekker én del av kravet, som ren trappeautomat (tid etter trykk), manuell bryter (ingen automatikk), eller skumring montert feil sted inne i garasje uten riktig dagslysreferanse.","concept":"Skumringssensor (fotocelle) måler omgivelseslys og holder utelys av når det er lyst nok ute — uavhengig av klokkeslett. PIR (passiv infrarød) reagerer på bevegelse av varm gjenstand (person, bil) og er standard for «noen kommer». Kombisensor kobler begge: armaturen får spenning først når det er mørkt **og** bevegelse detekteres (eller etter produsentlogikk: skumring tillater, PIR trigger). Dette gir K06-besparelse ved å unngå dagtid-drift og unødvendig nattlys uten trafikk. Trappeautomat er tidsstyring etter **brytertrykk** — ikke bevegelsesdeteksjon. Manuell bryter krever at noen alltid husker å slå av/på. Skumring **inni** garasje måler feil lysforhold og gir ikke pålitelig «ute er mørkt».","practical":"Montøren befinner seg under carport med to utendørs LED-armaturer. Eieren vil slippe lys på midt på dagen når solen treffer, men ha trygg belysning når han kommer hjem i mørket. Montøren velger IP-klassifisert kombisensor montert med fri sikt mot utelys, kobler skumring og PIR etter produsentschema, og justerer lux-grense slik at lys ikke tennes i dagslys. Han unngår trappeautomat fordi ingen trykker bryter ved ankomst med bil. Han dokumenterer valg for K06: kortere driftstid enn «alltid på om natten». IP på armatur og sensor sjekkes for utendørs plassering.","exam_trap":"Kandidater tror «sensor = PIR» og glemmer kravet om **ikke på dagtid** — da slår lyset på ved bevegelse også klart på dagen. Andre velger **kun skumring** uten PIR, og får lys hele natten når det er mørkt uten at noen er der. «Trappeautomat» forveksles med automatikk generelt, selv om den krever bryter og fast tid — feil for carport-ankomst. «Skumring inne i garasje» høres logisk ut, men gir feil lux-måling.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun trappeautomat","reason":"Trappeautomat slår på ved brytertrykk og av etter innstilt tid (typisk 3–15 min). Den detekterer ikke bevegelse alene og krever manuelt trykk — upraktisk ved bilankomst uten fast bryter ved innkjøring. Den hindrer heller ikke drift dagtid hvis noen trykker bryter."},{"option_text":"Kun manuell bryter","reason":"Manuell styring oppfyller ikke krav om automatikk ved mørke og ankomst. Eier må huske av/på; ingen K06-besparelse og dårlig sikkerhet ved ankomst med hendene fulle."},{"option_text":"Skumringssensor inne i garasje","reason":"Inne i garasje/carport er lux-nivået ofte mørkt også på dagtid pga. tak og vegger. Sensoren tror det er «natt» og tillater unødvendig drift. Skumring skal måle **omgivelseslys ute** med riktig plassering og vinkel."}],"rule":"Utelys «mørkt + noen kommer» = skumring **og** PIR — ofte kombisensor. Skumring = lux ute · PIR = bevegelse · Trappeautomat = tid etter **trykk**. Ikke bland disse tre. Carport og inngang: IP på armatur og sensor. Dagtid av = skumringens jobb; trigger ved ankomst = PIR. Manuell bryter alene er ikke automatikk. Skumring inne gir feil dagslysreferanse. K06: kortere tid lyset er på.","exam_strategy":{"look_for":"To krav i samme stem: **ikke dagtid** + **når noen kommer**. Det krever to funksjoner kombinert.","keywords":"«Carport», «utelys», «mørke», «noen kommer», «kombinasjon» og «kombisensor» leder til skumring + PIR.","traps":"Trappeautomat brukes som generisk «automatikk». PIR alene glemmer dagtid-kravet. Skumring inne høres plausibelt for uerfarne.","elimination":"Steg 1: List krav — mørkt ute + bevegelse. Steg 2: Match funksjon — skumring + PIR. Steg 3: Strikk trappeautomat, ren bryter og feilplassert skumring."},"theory":{"lesson_slug":"belysning/styring-belysning","lesson_title":"Brytere, dimmere, sensorer, tidsstyring","theory_ref":"THEORY_BELYSNING_PHASE2.md § L4","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/styring-belysning/BL22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/styring-belysning/BL22 (BL22)';
  END IF;

  -- belysning/styring-belysning/BL23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Bytt til LED-kompatibel dimmer** (ofte **trailing edge**) — sjekk produsent

Hva spørsmålet tester
Spørsmål BL23 tester L4-forståelse av dimmerkompatibilitet ved overgang fra halogen til LED. Symptomene flimmer og summing ved dimming peker nesten alltid på feil dimmerteknologi eller minimum last — ikke på defekt sikring eller behov for bus-system. Gammel halogen-dimmer er ofte leading-edge og dimensjonert for høyere wattlast enn moderne LED-downlights tilsammen gir. Kandidaten skal velge LED-kompatibel dimmer, gjerne trailing edge (RC), og understreke produsentliste/sjekk — ikke «løse» problemet ved å gå tilbake til halogen eller installere DALI, som er utenfor pensum.

Faglig forklaring
Dimmer og lyskilde må matche både teknisk og i lastområde. Halogen-dimmere forventer resistiv last og høyere minimum watt. LED armaturer har driver med elektronikk og ofte lav total last på kursen — eldre dimmer «ser» for lite last og flimrer, spesielt på lave steg. Trailing-edge dimmere er ofte bedre egnet for LED enn leading-edge, men **alltid sjekk** armatur + dimmer produsentanbefaling. Summing kommer ofte fra dimmerens elektronikk som jobber utenfor spec. Flimmer på lav dimming kan også skyldes ikke-dimbar armatur (L2), men stemmen sier dimmbare LED — da er dimmeren hovedmistenkt. Sikring og Ib er installasjon/vekselstrøm — høyere sikring løser ikke flimmer. DALI er bus-styring, ikke erstatning for enkel fasedimmer i stue.

Praktisk montørscenario
Montøren kalles til stue der eier nylig har byttet GU10 halogen til dimmbare LED-downlights, men beholdt opprinnelig dimmer fra 2005. På fullt lys er det OK; på 20 % flimrer det og dimmeren summer. Montøren leser merkeplate på dimmer og armaturer, bekrefter at LED er dimbar, og anbefaler ny dimmer merket for LED med trailing edge og riktig min/maks last for antall downlights. Han tester etter montering på lave steg. Tilbake til halogen avvises — dårlig K06 og samme dimmer-problem kan returnere. DALI avvises som overdimensjonert og utenfor ELE3030. Dokumentasjon av dimmer-type kan noteres for fremtidig service (K08-kontekst i L5).

⚠️ Typisk eksamensfelle
«Bytt til halogen» frister fordi halogen «virket før» — men det er feil energivalg og løser ikke at LED er riktig lyskilde; problemet er dimmeren. «Øk sikring» er klassisk modulblanding: vern dimensjonering eier installasjon, ikke flimmer. «DALI-gateway» høres moderne og «elektrisk», men DALI er distraktor og standard dimmer i bolig er fase-dimmer — ikke bus. Mange glemmer **minimum last** på eldre dimmere.

Hvorfor de andre alternativene er feil
• Bytt alle LED til halogen — Halogen kan «mate» gammel dimmer bedte med watt, men gir høyere forbruk, varme og dårlig K06. Det er feil retning når problemet er dimmerkompatibilitet, ikke uegnet LED. Reklamasjon på LED løses med riktig dimmer, ikke teknologiretrograsjon.
• Installer DALI-gateway — DALI er digital bus-styring for profesjonelle anlegg — **ikke** pensum og **ikke** standard løsning i norsk stue. Flimmer fra gammel fasedimmer løses med riktig LED-dimmer, ikke automasjonssystem.
• Øk sikringen i tavlen — Sikring beskytter mot overlast; den påvirker ikke dimmerens evne til å drive LED stabilt. Flimmer og summing er styring/last-problem. Vern-dimensjonering hører til installasjon/vekselstrøm-modulen.

Huskeregel
LED + gammel halogen-dimmer + flimmer → bytt dimmer, sjekk produsent, tenk trailing edge. Halogen-retrograde er sjelden riktig svar på K06-scenario. DALI og KNX = distraktor i bolig-stue. Sikring og Ib løser ikke flimmer. Minimum last på dimmer teller — få små LED kan være under grensen. Dimmbar armatur + feil dimmer = L4; ikke-dimbar armatur = L2. Alltid les merkeplate før bestilling.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Dimmbare LED** + **gammel halogen-dimmer** + **flimmer/summing** = kompatibilitetsproblem.
• Ord som avslører riktig svar: «LED-kompatibel dimmer», «trailing edge», «sjekk produsent» matcher L4 kjernen.
• Distraktorer som ofte lurer: Halogen tilbake, DALI «proff løsning», sikring opp — alle modul- eller teknologifeil.
• Slik eliminerer du feil svar: Steg 1: Symptom ved dimming → dimmer/last. Steg 2: Strikk vern og bus-system. Steg 3: Velg LED-dimmer med produsentsjekk.

Teorikobling
Brytere, dimmere, sensorer, tidsstyring (belysning/styring-belysning)
THEORY_BELYSNING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL23","sort_in_lesson":2,"question_id":"BL23","micro_lesson":{"correct_answer":"**Bytt til LED-kompatibel dimmer** (ofte **trailing edge**) — sjekk produsent","why_correct":"Spørsmål BL23 tester L4-forståelse av dimmerkompatibilitet ved overgang fra halogen til LED. Symptomene flimmer og summing ved dimming peker nesten alltid på feil dimmerteknologi eller minimum last — ikke på defekt sikring eller behov for bus-system. Gammel halogen-dimmer er ofte leading-edge og dimensjonert for høyere wattlast enn moderne LED-downlights tilsammen gir. Kandidaten skal velge LED-kompatibel dimmer, gjerne trailing edge (RC), og understreke produsentliste/sjekk — ikke «løse» problemet ved å gå tilbake til halogen eller installere DALI, som er utenfor pensum.","concept":"Dimmer og lyskilde må matche både teknisk og i lastområde. Halogen-dimmere forventer resistiv last og høyere minimum watt. LED armaturer har driver med elektronikk og ofte lav total last på kursen — eldre dimmer «ser» for lite last og flimrer, spesielt på lave steg. Trailing-edge dimmere er ofte bedre egnet for LED enn leading-edge, men **alltid sjekk** armatur + dimmer produsentanbefaling. Summing kommer ofte fra dimmerens elektronikk som jobber utenfor spec. Flimmer på lav dimming kan også skyldes ikke-dimbar armatur (L2), men stemmen sier dimmbare LED — da er dimmeren hovedmistenkt. Sikring og Ib er installasjon/vekselstrøm — høyere sikring løser ikke flimmer. DALI er bus-styring, ikke erstatning for enkel fasedimmer i stue.","practical":"Montøren kalles til stue der eier nylig har byttet GU10 halogen til dimmbare LED-downlights, men beholdt opprinnelig dimmer fra 2005. På fullt lys er det OK; på 20 % flimrer det og dimmeren summer. Montøren leser merkeplate på dimmer og armaturer, bekrefter at LED er dimbar, og anbefaler ny dimmer merket for LED med trailing edge og riktig min/maks last for antall downlights. Han tester etter montering på lave steg. Tilbake til halogen avvises — dårlig K06 og samme dimmer-problem kan returnere. DALI avvises som overdimensjonert og utenfor ELE3030. Dokumentasjon av dimmer-type kan noteres for fremtidig service (K08-kontekst i L5).","exam_trap":"«Bytt til halogen» frister fordi halogen «virket før» — men det er feil energivalg og løser ikke at LED er riktig lyskilde; problemet er dimmeren. «Øk sikring» er klassisk modulblanding: vern dimensjonering eier installasjon, ikke flimmer. «DALI-gateway» høres moderne og «elektrisk», men DALI er distraktor og standard dimmer i bolig er fase-dimmer — ikke bus. Mange glemmer **minimum last** på eldre dimmere.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bytt alle LED til halogen","reason":"Halogen kan «mate» gammel dimmer bedte med watt, men gir høyere forbruk, varme og dårlig K06. Det er feil retning når problemet er dimmerkompatibilitet, ikke uegnet LED. Reklamasjon på LED løses med riktig dimmer, ikke teknologiretrograsjon."},{"option_text":"Installer DALI-gateway","reason":"DALI er digital bus-styring for profesjonelle anlegg — **ikke** pensum og **ikke** standard løsning i norsk stue. Flimmer fra gammel fasedimmer løses med riktig LED-dimmer, ikke automasjonssystem."},{"option_text":"Øk sikringen i tavlen","reason":"Sikring beskytter mot overlast; den påvirker ikke dimmerens evne til å drive LED stabilt. Flimmer og summing er styring/last-problem. Vern-dimensjonering hører til installasjon/vekselstrøm-modulen."}],"rule":"LED + gammel halogen-dimmer + flimmer → bytt dimmer, sjekk produsent, tenk trailing edge. Halogen-retrograde er sjelden riktig svar på K06-scenario. DALI og KNX = distraktor i bolig-stue. Sikring og Ib løser ikke flimmer. Minimum last på dimmer teller — få små LED kan være under grensen. Dimmbar armatur + feil dimmer = L4; ikke-dimbar armatur = L2. Alltid les merkeplate før bestilling.","exam_strategy":{"look_for":"**Dimmbare LED** + **gammel halogen-dimmer** + **flimmer/summing** = kompatibilitetsproblem.","keywords":"«LED-kompatibel dimmer», «trailing edge», «sjekk produsent» matcher L4 kjernen.","traps":"Halogen tilbake, DALI «proff løsning», sikring opp — alle modul- eller teknologifeil.","elimination":"Steg 1: Symptom ved dimming → dimmer/last. Steg 2: Strikk vern og bus-system. Steg 3: Velg LED-dimmer med produsentsjekk."},"theory":{"lesson_slug":"belysning/styring-belysning","lesson_title":"Brytere, dimmere, sensorer, tidsstyring","theory_ref":"THEORY_BELYSNING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/styring-belysning/BL23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/styring-belysning/BL23 (BL23)';
  END IF;

  -- belysning/styring-belysning/BL24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Trappeautomat (tidsstyring etter trykk)**

Hva spørsmålet tester
Spørsmålet tester presis forståelse av trappeautomat versus PIR og skumring. Kravet er eksplisitt: lys **på etter brytertrykk**, **av etter fast tid** (5 minutter), og **uavhengig av bevegelse** — altså skal lyset ikke slås av tidlig fordi PIR ikke ser noen, og ikke styres av om det er lyst eller mørkt ute. Dette er klassisk trappeautomat-funksjon i boligblokk. Kandidaten skal skille tidsstyring etter trykk fra bevegelsessensor og fra lux-måling, og avvise KNX som utenfor pensum.

Faglig forklaring
Trappeautomat (tidsrelé/stair timer) kobles slik at et brytertrykk ( eller impuls) starter belysningen og en innstilt tid (her 5 min) teller ned før avslag — uavhengig av om noen fortsatt står stille i trappen. Dette er standard i trapperom der man vil spare strøm uten å være avhengig av PIR-syn. PIR alene slår av når ingen bevegelse detekteres — motsier «uavhengig av bevegelse». Skumringssensor styrer etter omgivelseslys, ikke etter trykk og fast tid. KNX-scene er bygningsautomasjon utenfor ELE3030 belysningspensum. Trappeautomat gir forutsigbar tid — viktig for sikkerhet i trapp over flere etasjer.

Praktisk montørscenario
Montøren skal oppgradere belysning i felles trapp der sameiet ønsker at lyset skal vare i 5 minutter etter siste trykk på trappebryteren i hver etasje, også om noen står og snakker uten store bevegelser. Han velger trappeautomat med justerbar tid, kobler trappebrytere som impuls, og unngår PIR som ville slått av for tidlig. Skumring er irrelevant innendørs i trapp uten dagslyskrav. Han forklarer beboere at lyset ikke er «bevegelsesstyrt» men «tidsstyrt etter trykk» — K06 ved kortere drift enn permanent på. KNX foreslås ikke i boligblokk-standard rehab.

⚠️ Typisk eksamensfelle
«PIR alene» er den vanligste feilen — mange tror all automatikk i trapp er PIR. «Skumring» forveksles med «automatisk av» generelt. «KNX-scene» høres teknisk riktig ut for næring, men er distraktor. Kandidater overser formuleringen **uavhengig av bevegelse**, som eksplisitt utelukker PIR.

Hvorfor de andre alternativene er feil
• PIR alene — PIR detekterer bevegelse og slår av etter justerbar forsinkelse uten bevegelse. Det motsier kravet om fast 5 min **uavhengig av bevegelse**. Stille person i trapp ville mistet lyset for tidlig.
• Skumringssensor — Skumring måler lux og styrer utendørs/fasade ved mørke — ikke tid etter brytertrykk innendørs i trapp. Gir ikke 5-minutters logikk etter trykk.
• KNX-scene — KNX er bus-basert bygningsautomasjon utenfor belysningsmodul pensum. Trappeautomat løser oppgaven enkelt uten KNX. Distraktor på eksamen.

Huskeregel
Trykk → lys på → fast tid → av = **trappeautomat**. PIR = bevegelse, ikke fast tid uavhengig av stille bruker. Skumring = mørkt ute, ikke trapp etter trykk. Boligblokk-trapp = klassisk trappeautomat-scenario. KNX/DALI = distraktor. Skille trappeautomat fra PIR er L4-eksamensklassiker — les «uavhengig av bevegelse» som nøkkel. 3–15 min typisk innstilling; her 5 min.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Etter trykk**, **fast tid**, **uavhengig av bevegelse** — tre klare markører for trappeautomat.
• Ord som avslører riktig svar: «Trappeautomat», «tidsstyring etter trykk», «5 minutter» etter bryter.
• Distraktorer som ofte lurer: PIR som «smart trapp» og skumring som «automatisk lys».
• Slik eliminerer du feil svar: Steg 1: Finnes brytertrykk + fast tid? Steg 2: Står «uavhengig av bevegelse»? Steg 3: Velg trappeautomat — strikk PIR, skumring, KNX.

Teorikobling
Brytere, dimmere, sensorer, tidsstyring (belysning/styring-belysning)
THEORY_BELYSNING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL24","sort_in_lesson":3,"question_id":"BL24","micro_lesson":{"correct_answer":"**Trappeautomat (tidsstyring etter trykk)**","why_correct":"Spørsmålet tester presis forståelse av trappeautomat versus PIR og skumring. Kravet er eksplisitt: lys **på etter brytertrykk**, **av etter fast tid** (5 minutter), og **uavhengig av bevegelse** — altså skal lyset ikke slås av tidlig fordi PIR ikke ser noen, og ikke styres av om det er lyst eller mørkt ute. Dette er klassisk trappeautomat-funksjon i boligblokk. Kandidaten skal skille tidsstyring etter trykk fra bevegelsessensor og fra lux-måling, og avvise KNX som utenfor pensum.","concept":"Trappeautomat (tidsrelé/stair timer) kobles slik at et brytertrykk ( eller impuls) starter belysningen og en innstilt tid (her 5 min) teller ned før avslag — uavhengig av om noen fortsatt står stille i trappen. Dette er standard i trapperom der man vil spare strøm uten å være avhengig av PIR-syn. PIR alene slår av når ingen bevegelse detekteres — motsier «uavhengig av bevegelse». Skumringssensor styrer etter omgivelseslys, ikke etter trykk og fast tid. KNX-scene er bygningsautomasjon utenfor ELE3030 belysningspensum. Trappeautomat gir forutsigbar tid — viktig for sikkerhet i trapp over flere etasjer.","practical":"Montøren skal oppgradere belysning i felles trapp der sameiet ønsker at lyset skal vare i 5 minutter etter siste trykk på trappebryteren i hver etasje, også om noen står og snakker uten store bevegelser. Han velger trappeautomat med justerbar tid, kobler trappebrytere som impuls, og unngår PIR som ville slått av for tidlig. Skumring er irrelevant innendørs i trapp uten dagslyskrav. Han forklarer beboere at lyset ikke er «bevegelsesstyrt» men «tidsstyrt etter trykk» — K06 ved kortere drift enn permanent på. KNX foreslås ikke i boligblokk-standard rehab.","exam_trap":"«PIR alene» er den vanligste feilen — mange tror all automatikk i trapp er PIR. «Skumring» forveksles med «automatisk av» generelt. «KNX-scene» høres teknisk riktig ut for næring, men er distraktor. Kandidater overser formuleringen **uavhengig av bevegelse**, som eksplisitt utelukker PIR.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"PIR alene","reason":"PIR detekterer bevegelse og slår av etter justerbar forsinkelse uten bevegelse. Det motsier kravet om fast 5 min **uavhengig av bevegelse**. Stille person i trapp ville mistet lyset for tidlig."},{"option_text":"Skumringssensor","reason":"Skumring måler lux og styrer utendørs/fasade ved mørke — ikke tid etter brytertrykk innendørs i trapp. Gir ikke 5-minutters logikk etter trykk."},{"option_text":"KNX-scene","reason":"KNX er bus-basert bygningsautomasjon utenfor belysningsmodul pensum. Trappeautomat løser oppgaven enkelt uten KNX. Distraktor på eksamen."}],"rule":"Trykk → lys på → fast tid → av = **trappeautomat**. PIR = bevegelse, ikke fast tid uavhengig av stille bruker. Skumring = mørkt ute, ikke trapp etter trykk. Boligblokk-trapp = klassisk trappeautomat-scenario. KNX/DALI = distraktor. Skille trappeautomat fra PIR er L4-eksamensklassiker — les «uavhengig av bevegelse» som nøkkel. 3–15 min typisk innstilling; her 5 min.","exam_strategy":{"look_for":"**Etter trykk**, **fast tid**, **uavhengig av bevegelse** — tre klare markører for trappeautomat.","keywords":"«Trappeautomat», «tidsstyring etter trykk», «5 minutter» etter bryter.","traps":"PIR som «smart trapp» og skumring som «automatisk lys».","elimination":"Steg 1: Finnes brytertrykk + fast tid? Steg 2: Står «uavhengig av bevegelse»? Steg 3: Velg trappeautomat — strikk PIR, skumring, KNX."},"theory":{"lesson_slug":"belysning/styring-belysning","lesson_title":"Brytere, dimmere, sensorer, tidsstyring","theory_ref":"THEORY_BELYSNING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/styring-belysning/BL24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/styring-belysning/BL24 (BL24)';
  END IF;

  -- belysning/styring-belysning/BL25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Trappeautomat er laget for kort tid etter trykk** — møterom trenger **manuell bryter/dimmer** eller **justert tidsstyring**

Hva spørsmålet tester
BL25 tester om kandidaten kan matche styringstype til romfunksjon — L4 anvendt i næring. Trappeautomat er designet for trapperom med kort lys etter impuls (minutter), ikke for møterom der folk sitter stille i timer uten å trykke bryter på nytt. Når lyset slås av midt i presentasjon, er feilen **produktvalg**, ikke ulovlighet eller behov for større sikring. Riktig svar peker på manuell bryter/dimmer eller annen tidsstyring tilpasset møterom — ikke PIR-problemet i BL33 (stille bruker), men feil **type** automatikk fra start.

Faglig forklaring
Trappeautomat starter timer ved bryterimpuls og slår av uavhengig av aktivitet i rommet etter innstilt tid — typisk 3–15 min. I møterom forventes langvarig belysning under møter uten kontinuerlige trykk. Trappeautomat «gir opp» etter timen utløper — presentasjonen fortsetter i mørket. Riktig løsning: manuell av/på eller dimmer, evt. tidsstyring med lang tid eller scene knapp «forleng møte» — ikke trappeautomat ment for trapp. Skumring alene styrer etter dagslys, ikke møtelengde. Ib-regning er modulgrense. Trappeautomat er ikke ulovlig i næring — bare feil valg her.

Praktisk montørscenario
Facility har montert trappeautomat fra trapp-prosjekt på møteromsbelysning for å «spare strøm». Etter 10 minutter uten nytt brytertrykk slukkes lyset under videopresentasjon. Montøren forklarer at trappeautomat ikke overvåker om rommet brukes — den teller bare tid siden siste impuls. Løsning: bytt til vanlig bryter/dimmer eller møteromsløsning med PIR med lang forsinkelse + override, eller fjern trappeautomat. Han peker på BL33-forskjell: der var PIR feiljustert; her er **feil produktfamilie** fra start. Dokumenterer anbefalt styring i FDV.

⚠️ Typisk eksamensfelle
Kandidater velger «PIR hadde løst det» — men PIR ville slått av ved stille publikum (samme klage, annen årsak). «Ulovlig i næring» er oppdiktet distraktor. «Øk Ib» blander installasjon inn i ren styringsspørsmål. Mange forveksler **trappeautomat** med all tidsstyring og ser ikke at **møterom ≠ trapp**.

Hvorfor de andre alternativene er feil
• Trappeautomat er ulovlig i næring — Trappeautomat er tillatt produkt; problemet er feil **anvendelse** i møterom, ikke lovforbud. Distraktor som avleder fra produktvalg til regelverk uten grunnlag i stemmen.
• Skumringssensor alene hadde løst det — Skumring styrer etter omgivelseslys (ute/mørkt), ikke møtelengde innendørs. Lyset ville fortsatt slukkes av trappeautomat-timer eller mangle manuell kontroll — skumring løser ikke «av midt i presentasjon» fra feil tidslogikk.
• Øk Ib på kursen — Ib og kursdimensjonering påvirker ikke at trappeautomat slår av etter innstilt tid. Modulgrense-distraktor fra vekselstrøm/installasjon.

Huskeregel
Trappeautomat = kort tid etter **trykk** — trapp, gang, WC — ikke time-lange møter. Møterom = manuell bryter, dimmer, eller bevisst sensoroppsett — ikke trapp-timer. Spør alltid: hvor lenge skal rommet brukes uten ny impuls? Skumring løser «mørkt ute», ikke møter. PIR + stille bruker er BL33 — annen feil. Ib og sikring = modulgrense. Trappeautomat er ikke ulovlig — bare feil sted. Romtype styrer styring (L4).

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Møterom** + **trappeautomat** + **av uten nytt trykk** = feil produkt til romtype.
• Ord som avslører riktig svar: «Kort tid etter trykk», «manuell bryter/dimmer», «justert tidsstyring» for møterom.
• Distraktorer som ofte lurer: PIR som universal løsning; ulovlighet; Ib-regning.
• Slik eliminerer du feil svar: Steg 1: Identifiser rom — møterom, lang bruk. Steg 2: Trappeautomat = minutter etter impuls. Steg 3: Velg manuell/dimmer — strikk skumring, Ib, ulovlig.

Teorikobling
Brytere, dimmere, sensorer, tidsstyring (belysning/styring-belysning)
THEORY_BELYSNING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL25","sort_in_lesson":4,"question_id":"BL25","micro_lesson":{"correct_answer":"**Trappeautomat er laget for kort tid etter trykk** — møterom trenger **manuell bryter/dimmer** eller **justert tidsstyring**","why_correct":"BL25 tester om kandidaten kan matche styringstype til romfunksjon — L4 anvendt i næring. Trappeautomat er designet for trapperom med kort lys etter impuls (minutter), ikke for møterom der folk sitter stille i timer uten å trykke bryter på nytt. Når lyset slås av midt i presentasjon, er feilen **produktvalg**, ikke ulovlighet eller behov for større sikring. Riktig svar peker på manuell bryter/dimmer eller annen tidsstyring tilpasset møterom — ikke PIR-problemet i BL33 (stille bruker), men feil **type** automatikk fra start.","concept":"Trappeautomat starter timer ved bryterimpuls og slår av uavhengig av aktivitet i rommet etter innstilt tid — typisk 3–15 min. I møterom forventes langvarig belysning under møter uten kontinuerlige trykk. Trappeautomat «gir opp» etter timen utløper — presentasjonen fortsetter i mørket. Riktig løsning: manuell av/på eller dimmer, evt. tidsstyring med lang tid eller scene knapp «forleng møte» — ikke trappeautomat ment for trapp. Skumring alene styrer etter dagslys, ikke møtelengde. Ib-regning er modulgrense. Trappeautomat er ikke ulovlig i næring — bare feil valg her.","practical":"Facility har montert trappeautomat fra trapp-prosjekt på møteromsbelysning for å «spare strøm». Etter 10 minutter uten nytt brytertrykk slukkes lyset under videopresentasjon. Montøren forklarer at trappeautomat ikke overvåker om rommet brukes — den teller bare tid siden siste impuls. Løsning: bytt til vanlig bryter/dimmer eller møteromsløsning med PIR med lang forsinkelse + override, eller fjern trappeautomat. Han peker på BL33-forskjell: der var PIR feiljustert; her er **feil produktfamilie** fra start. Dokumenterer anbefalt styring i FDV.","exam_trap":"Kandidater velger «PIR hadde løst det» — men PIR ville slått av ved stille publikum (samme klage, annen årsak). «Ulovlig i næring» er oppdiktet distraktor. «Øk Ib» blander installasjon inn i ren styringsspørsmål. Mange forveksler **trappeautomat** med all tidsstyring og ser ikke at **møterom ≠ trapp**.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Trappeautomat er ulovlig i næring","reason":"Trappeautomat er tillatt produkt; problemet er feil **anvendelse** i møterom, ikke lovforbud. Distraktor som avleder fra produktvalg til regelverk uten grunnlag i stemmen."},{"option_text":"Skumringssensor alene hadde løst det","reason":"Skumring styrer etter omgivelseslys (ute/mørkt), ikke møtelengde innendørs. Lyset ville fortsatt slukkes av trappeautomat-timer eller mangle manuell kontroll — skumring løser ikke «av midt i presentasjon» fra feil tidslogikk."},{"option_text":"Øk Ib på kursen","reason":"Ib og kursdimensjonering påvirker ikke at trappeautomat slår av etter innstilt tid. Modulgrense-distraktor fra vekselstrøm/installasjon."}],"rule":"Trappeautomat = kort tid etter **trykk** — trapp, gang, WC — ikke time-lange møter. Møterom = manuell bryter, dimmer, eller bevisst sensoroppsett — ikke trapp-timer. Spør alltid: hvor lenge skal rommet brukes uten ny impuls? Skumring løser «mørkt ute», ikke møter. PIR + stille bruker er BL33 — annen feil. Ib og sikring = modulgrense. Trappeautomat er ikke ulovlig — bare feil sted. Romtype styrer styring (L4).","exam_strategy":{"look_for":"**Møterom** + **trappeautomat** + **av uten nytt trykk** = feil produkt til romtype.","keywords":"«Kort tid etter trykk», «manuell bryter/dimmer», «justert tidsstyring» for møterom.","traps":"PIR som universal løsning; ulovlighet; Ib-regning.","elimination":"Steg 1: Identifiser rom — møterom, lang bruk. Steg 2: Trappeautomat = minutter etter impuls. Steg 3: Velg manuell/dimmer — strikk skumring, Ib, ulovlig."},"theory":{"lesson_slug":"belysning/styring-belysning","lesson_title":"Brytere, dimmere, sensorer, tidsstyring","theory_ref":"THEORY_BELYSNING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/styring-belysning/BL25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/styring-belysning/BL25 (BL25)';
  END IF;

  -- belysning/styring-belysning/BL26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Skumringssensor (fotocelle)** — måler **omgivelseslys**

Hva spørsmålet tester
Spørsmålet tester grunnleggende skille mellom skumringssensor og PIR i L4. Fasadebelysning som kun skal være på når det er **mørkt ute** krever måling av **omgivelseslys** — det er skumringssensorens (fotocellens) oppgave. Det er ingen krav om bevegelse i stemmen, bare lux-grense utendørs. Kandidaten skal ikke velge PIR (bevegelse), trappeautomat (tid etter trykk), eller temperaturføler (helt irrelevant). Feilplassert PIR inne i teknikkrom er dobbelt feil: feil funksjon og feil sted.

Faglig forklaring
Skumringssensor (fotocelle) har fotodiode som måler omgivelseslys og bryter ved justerbar lux-grense — typisk montert med fri sikt mot himmel/ute, ikke inn i lukket rom. Fasadebelysning følger **solens døgnrytme** og spares om dagen automatisk (K06). PIR reagerer på bevegelse — nyttig for sikkerhetslys ved inngang, men **løser ikke** «kun når mørkt» alene uten å også tennes ved bevegelse dagtid hvis kombinasjon mangler. Trappeautomat krever bryter og timer — feil for automatisk skumring. Temperatur har null sammenheng med lysbehov. Utendørs montering krever IP — K05 — men spørsmålet fokuserer på sensortype.

Praktisk montørscenario
Montøren skal koble fasadebelysning på kontorbygg som kun skal lyse fra skumring til daggry. Han monterer skumringssensor på fasade med riktig vinkel mot himmel, justerer grense slik at lys ikke tennes i dagslys, og kobler i serie med armaturkontaktor etter produsent. Han velger ikke PIR alene — da må noen gå forbi for at fasaden lyser, og dagtid-problemet ved ren PIR uten skumring er uløst. Teknikkrom-PIR ville ikke se utelys i det hele tatt. Trappeautomat krever manuell impuls — uaktuelt for fasade. Eier får forutsigbar drift uten dagtid-forbruk.

⚠️ Typisk eksamensfelle
«PIR» brukes som synonym for «automatisk utelys» — men PIR = bevegelse, ikke mørke. «PIR inne i teknikkrom» høres ut som praktisk montørvalg, men måler feil. «Trappeautomat» forveksles med all automatikk. Temperaturføler er åpenbar distraktor, men noen velger den ved «ute»-assosiasjon uten å lese «mørkt».

Hvorfor de andre alternativene er feil
• PIR inne i teknikkrom — PIR detekterer bevegelse, ikke om det er mørkt ute. Plassert inne i teknikkrom ser den ikke omgivelseslys og feil rom. Fasade «kun mørkt» krever fotocelle, ikke IR-bevegelse innendørs.
• Trappeautomat — Krever brytertrykk og slår av etter fast tid — ingen lux-måling. Fasade skal følge døgnlys, ikke trapp-logikk.
• Temperaturføler — Styrer etter temperatur, ikke lys. Ingen sammenheng med fasadebelysning ved mørke. Ren distraktor.

Huskeregel
Fasade «kun når mørkt ute» = **skumringssensor / fotocelle**. PIR = noen kommer · Skumring = lux ute · Trappeautomat = tid etter trykk. Monter skumring med sikt ut — ikke inne i teknikkrom. Kombiner skumring + PIR når **både** mørkt og bevegelse kreves (BL22). K06: av om dagen. IP utendørs. Temperatur ≠ lys. Les stemmen: står det «bevegelse»? Hvis nei — ikke PIR alene.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Kun mørkt ute** uten bevegelseskrav → skumring.
• Ord som avslører riktig svar: «Fasade», «mørkt ute», «omgivelseslys», «fotocelle».
• Distraktorer som ofte lurer: PIR som generisk utelys; trappeautomat; feilplassert sensor.
• Slik eliminerer du feil svar: Steg 1: Mørkt eller bevegelse? Her: mørkt. Steg 2: Velg skumring. Steg 3: Strikk PIR, trapp, temperatur.

Teorikobling
Brytere, dimmere, sensorer, tidsstyring (belysning/styring-belysning)
THEORY_BELYSNING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/styring-belysning/BL26","sort_in_lesson":5,"question_id":"BL26","micro_lesson":{"correct_answer":"**Skumringssensor (fotocelle)** — måler **omgivelseslys**","why_correct":"Spørsmålet tester grunnleggende skille mellom skumringssensor og PIR i L4. Fasadebelysning som kun skal være på når det er **mørkt ute** krever måling av **omgivelseslys** — det er skumringssensorens (fotocellens) oppgave. Det er ingen krav om bevegelse i stemmen, bare lux-grense utendørs. Kandidaten skal ikke velge PIR (bevegelse), trappeautomat (tid etter trykk), eller temperaturføler (helt irrelevant). Feilplassert PIR inne i teknikkrom er dobbelt feil: feil funksjon og feil sted.","concept":"Skumringssensor (fotocelle) har fotodiode som måler omgivelseslys og bryter ved justerbar lux-grense — typisk montert med fri sikt mot himmel/ute, ikke inn i lukket rom. Fasadebelysning følger **solens døgnrytme** og spares om dagen automatisk (K06). PIR reagerer på bevegelse — nyttig for sikkerhetslys ved inngang, men **løser ikke** «kun når mørkt» alene uten å også tennes ved bevegelse dagtid hvis kombinasjon mangler. Trappeautomat krever bryter og timer — feil for automatisk skumring. Temperatur har null sammenheng med lysbehov. Utendørs montering krever IP — K05 — men spørsmålet fokuserer på sensortype.","practical":"Montøren skal koble fasadebelysning på kontorbygg som kun skal lyse fra skumring til daggry. Han monterer skumringssensor på fasade med riktig vinkel mot himmel, justerer grense slik at lys ikke tennes i dagslys, og kobler i serie med armaturkontaktor etter produsent. Han velger ikke PIR alene — da må noen gå forbi for at fasaden lyser, og dagtid-problemet ved ren PIR uten skumring er uløst. Teknikkrom-PIR ville ikke se utelys i det hele tatt. Trappeautomat krever manuell impuls — uaktuelt for fasade. Eier får forutsigbar drift uten dagtid-forbruk.","exam_trap":"«PIR» brukes som synonym for «automatisk utelys» — men PIR = bevegelse, ikke mørke. «PIR inne i teknikkrom» høres ut som praktisk montørvalg, men måler feil. «Trappeautomat» forveksles med all automatikk. Temperaturføler er åpenbar distraktor, men noen velger den ved «ute»-assosiasjon uten å lese «mørkt».","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"PIR inne i teknikkrom","reason":"PIR detekterer bevegelse, ikke om det er mørkt ute. Plassert inne i teknikkrom ser den ikke omgivelseslys og feil rom. Fasade «kun mørkt» krever fotocelle, ikke IR-bevegelse innendørs."},{"option_text":"Trappeautomat","reason":"Krever brytertrykk og slår av etter fast tid — ingen lux-måling. Fasade skal følge døgnlys, ikke trapp-logikk."},{"option_text":"Temperaturføler","reason":"Styrer etter temperatur, ikke lys. Ingen sammenheng med fasadebelysning ved mørke. Ren distraktor."}],"rule":"Fasade «kun når mørkt ute» = **skumringssensor / fotocelle**. PIR = noen kommer · Skumring = lux ute · Trappeautomat = tid etter trykk. Monter skumring med sikt ut — ikke inne i teknikkrom. Kombiner skumring + PIR når **både** mørkt og bevegelse kreves (BL22). K06: av om dagen. IP utendørs. Temperatur ≠ lys. Les stemmen: står det «bevegelse»? Hvis nei — ikke PIR alene.","exam_strategy":{"look_for":"**Kun mørkt ute** uten bevegelseskrav → skumring.","keywords":"«Fasade», «mørkt ute», «omgivelseslys», «fotocelle».","traps":"PIR som generisk utelys; trappeautomat; feilplassert sensor.","elimination":"Steg 1: Mørkt eller bevegelse? Her: mørkt. Steg 2: Velg skumring. Steg 3: Strikk PIR, trapp, temperatur."},"theory":{"lesson_slug":"belysning/styring-belysning","lesson_title":"Brytere, dimmere, sensorer, tidsstyring","theory_ref":"THEORY_BELYSNING_PHASE2.md § L4","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/styring-belysning/BL26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/styring-belysning/BL26 (BL26)';
  END IF;

  -- belysning/styring-belysning/BL27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Nei — sjekk dimmerens LED-kompatibilitet og produsentanbefaling**

Hva spørsmålet tester
Spørsmålet tester om kandidaten forstår at dimmere ikke er universelle, og at eldre leading-edge dimmere ofte er designet for resistiv last som halogen — ikke for moderne LED-paneler med elektronisk driver. Lærlingens spørsmål antyder en farlig snarvei: «uten å sjekke». Riktig faglig holdning er å alltid verifisere kompatibilitet mot produsentens liste, minimum og maksimum last, og om dimmeren er merket for LED. Spørsmålet skiller også mellom nødvendig forholdsregn (sjekk kompatibilitet) og overdrevne krav (at LED alltid krever bus-system som DALI). Kandidaten skal kjenne at trailing edge ofte fungerer bedre for LED i praksis, men at «ofte» ikke erstatter dokumentert sjekk.

Faglig forklaring
Dimmerens oppgave er å regulere effekt til lyskilden. Leading-edge (faseavskjæring ved sinuskurvens start) var standard for halogen og glødelamper. LED-armaturer har driver som kan reagere dårlig på denne dimmetypen — resultatet blir flimmer, summing, kort levetid eller at lyset ikke dimmer i det hele tatt. Trailing edge (avskjæring ved sinuskurvens slutt) er i norsk praksis ofte anbefalt for LED, men produsenten avgjør hva som er godkjent kombinasjon. Minimum last er kritisk: for få watt på dimmeren kan gi ustabilitet selv med «LED-dimmer». DALI er et bus-basert styringssystem — det er ikke synonymt med «LED krever alltid DALI». Standard boligdimmer med riktig merking kan være fullt tilstrekkelig når den er verifisert mot armaturene.

Praktisk montørscenario
Montøren står i gang med rehab der gammel leading-edge dimmer fra halogen-tiden skal gjenbrukes på nye LED-paneler i tak. Lærlingen foreslår å koble direkte «siden LED er mer effektivt». Montøren stopper, leser merkeplate på dimmer og datablad for panelene, og finner at dimmeren ikke er listet for LED og har minimum last som panelene ikke når alene. Han anbefaler LED-kompatibel trailing-edge dimmer etter produsent, eller bekrefter skriftlig at eksisterende dimmer er godkjent — aldri gjetning. Han tester dimming etter montering og dokumenterer valget for eier. Feil dimmer byttes før overlevering, ikke etter klager om flimmer.

⚠️ Typisk eksamensfelle
Kandidater velger «LED er alltid dimbar» fordi de har sett dimmbare LED i butikken, eller «LED krever alltid DALI» fordi DALI nevnes i automasjonssammenheng. Begge er feil generalisering. «Alle dimmere er like» fanger de som tror dimmer er en generisk bryter med potensiometer. Lærlingens «uten å sjekke» skal trigge alarm — kompatibilitet er obligatorisk, ikke valgfri.

Hvorfor de andre alternativene er feil
• Ja — alle dimmere er like — Dimmere skiller seg på dimmetype (leading vs. trailing edge), lastområde og LED-godkjenning. Halogen-dimmer på LED gir typisk flimmer og kan skade driver. Ingen fagperson behandler dimmere som utskiftbare uten sjekk.
• Ja — LED er alltid dimbar — Mange LED-armaturer er ikke dimmbare i det hele tatt, og dimmbare krever matchende dimmer. «LED» er ikke automatisk «dimbar LED». Uten sjekk risikerer montøren permanent flimmer eller at lyset blinker ved lavt nivå.
• Nei — LED krever alltid DALI — DALI er avansert bus-styring utenfor standard ELE3030 belysningspensum for bolig. Det er distraktor som overkompliserer. Riktig svar er produsentverifisert kompatibilitet — ofte med enkel LED-dimmer, ikke alltid DALI.

Huskeregel
Gammel dimmer + ny LED = stopp og sjekk produsentliste. Leading edge til LED er rødt flagg. Trailing edge er ofte bedre, men «ofte» ≠ «alltid». Minimum last teller. DALI er distraktor i bolig — kompatibilitet er krav, bus-system er ikke. Aldri «uten å sjekk» ved dimmerbytte. Les merkeplate på dimmer og armatur før tilkobling. Test dimming før overlevering. Flimmer etter montering betyr ofte feil dimmer — ikke dårlig LED.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Kombinasjon **gammel leading-edge dimmer** + **nye LED-paneler** + spørsmål om å **unngå sjekk**. Dette er L4 dimmer/LED-kompatibilitet.
• Ord som avslører riktig svar: «Sjekk», «LED-kompatibilitet», «produsentanbefaling» og «leading-edge» peker mot riktig forsiktighet — ikke DALI-krav eller «alltid dimbar».
• Distraktorer som ofte lurer: DALI høres teknisk riktig ut for LED. «LED er dimbar» er halvsannhet. «Alle dimmere er like» ignorerer dimmetype og last.
• Slik eliminerer du feil svar: Steg 1: Gammel dimmer + LED → kompatibilitet. Steg 2: Strikk «alltid DALI» og «alltid dimbar». Steg 3: Velg sjekk produsent og merking.

Teorikobling
Brytere, dimmere, sensorer, tidsstyring (belysning/styring-belysning)
THEORY_BELYSNING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL27","sort_in_lesson":6,"question_id":"BL27","micro_lesson":{"correct_answer":"**Nei — sjekk dimmerens LED-kompatibilitet og produsentanbefaling**","why_correct":"Spørsmålet tester om kandidaten forstår at dimmere ikke er universelle, og at eldre leading-edge dimmere ofte er designet for resistiv last som halogen — ikke for moderne LED-paneler med elektronisk driver. Lærlingens spørsmål antyder en farlig snarvei: «uten å sjekke». Riktig faglig holdning er å alltid verifisere kompatibilitet mot produsentens liste, minimum og maksimum last, og om dimmeren er merket for LED. Spørsmålet skiller også mellom nødvendig forholdsregn (sjekk kompatibilitet) og overdrevne krav (at LED alltid krever bus-system som DALI). Kandidaten skal kjenne at trailing edge ofte fungerer bedre for LED i praksis, men at «ofte» ikke erstatter dokumentert sjekk.","concept":"Dimmerens oppgave er å regulere effekt til lyskilden. Leading-edge (faseavskjæring ved sinuskurvens start) var standard for halogen og glødelamper. LED-armaturer har driver som kan reagere dårlig på denne dimmetypen — resultatet blir flimmer, summing, kort levetid eller at lyset ikke dimmer i det hele tatt. Trailing edge (avskjæring ved sinuskurvens slutt) er i norsk praksis ofte anbefalt for LED, men produsenten avgjør hva som er godkjent kombinasjon. Minimum last er kritisk: for få watt på dimmeren kan gi ustabilitet selv med «LED-dimmer». DALI er et bus-basert styringssystem — det er ikke synonymt med «LED krever alltid DALI». Standard boligdimmer med riktig merking kan være fullt tilstrekkelig når den er verifisert mot armaturene.","practical":"Montøren står i gang med rehab der gammel leading-edge dimmer fra halogen-tiden skal gjenbrukes på nye LED-paneler i tak. Lærlingen foreslår å koble direkte «siden LED er mer effektivt». Montøren stopper, leser merkeplate på dimmer og datablad for panelene, og finner at dimmeren ikke er listet for LED og har minimum last som panelene ikke når alene. Han anbefaler LED-kompatibel trailing-edge dimmer etter produsent, eller bekrefter skriftlig at eksisterende dimmer er godkjent — aldri gjetning. Han tester dimming etter montering og dokumenterer valget for eier. Feil dimmer byttes før overlevering, ikke etter klager om flimmer.","exam_trap":"Kandidater velger «LED er alltid dimbar» fordi de har sett dimmbare LED i butikken, eller «LED krever alltid DALI» fordi DALI nevnes i automasjonssammenheng. Begge er feil generalisering. «Alle dimmere er like» fanger de som tror dimmer er en generisk bryter med potensiometer. Lærlingens «uten å sjekke» skal trigge alarm — kompatibilitet er obligatorisk, ikke valgfri.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Ja — alle dimmere er like","reason":"Dimmere skiller seg på dimmetype (leading vs. trailing edge), lastområde og LED-godkjenning. Halogen-dimmer på LED gir typisk flimmer og kan skade driver. Ingen fagperson behandler dimmere som utskiftbare uten sjekk."},{"option_text":"Ja — LED er alltid dimbar","reason":"Mange LED-armaturer er ikke dimmbare i det hele tatt, og dimmbare krever matchende dimmer. «LED» er ikke automatisk «dimbar LED». Uten sjekk risikerer montøren permanent flimmer eller at lyset blinker ved lavt nivå."},{"option_text":"Nei — LED krever alltid DALI","reason":"DALI er avansert bus-styring utenfor standard ELE3030 belysningspensum for bolig. Det er distraktor som overkompliserer. Riktig svar er produsentverifisert kompatibilitet — ofte med enkel LED-dimmer, ikke alltid DALI."}],"rule":"Gammel dimmer + ny LED = stopp og sjekk produsentliste. Leading edge til LED er rødt flagg. Trailing edge er ofte bedre, men «ofte» ≠ «alltid». Minimum last teller. DALI er distraktor i bolig — kompatibilitet er krav, bus-system er ikke. Aldri «uten å sjekk» ved dimmerbytte. Les merkeplate på dimmer og armatur før tilkobling. Test dimming før overlevering. Flimmer etter montering betyr ofte feil dimmer — ikke dårlig LED.","exam_strategy":{"look_for":"Kombinasjon **gammel leading-edge dimmer** + **nye LED-paneler** + spørsmål om å **unngå sjekk**. Dette er L4 dimmer/LED-kompatibilitet.","keywords":"«Sjekk», «LED-kompatibilitet», «produsentanbefaling» og «leading-edge» peker mot riktig forsiktighet — ikke DALI-krav eller «alltid dimbar».","traps":"DALI høres teknisk riktig ut for LED. «LED er dimbar» er halvsannhet. «Alle dimmere er like» ignorerer dimmetype og last.","elimination":"Steg 1: Gammel dimmer + LED → kompatibilitet. Steg 2: Strikk «alltid DALI» og «alltid dimbar». Steg 3: Velg sjekk produsent og merking."},"theory":{"lesson_slug":"belysning/styring-belysning","lesson_title":"Brytere, dimmere, sensorer, tidsstyring","theory_ref":"THEORY_BELYSNING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/styring-belysning/BL27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/styring-belysning/BL27 (BL27)';
  END IF;

  -- belysning/styring-belysning/BL28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Slår på lyset ved trykk og slår av etter innstilt tid**

Hva spørsmålet tester
Spørsmålet er en ren definisjonsoppgave fra L4: hva er en trappeautomat, og hvordan skiller den seg fra andre styringsenheter? Kandidaten må ikke forveksle trappeautomat med PIR (bevegelsessensor), skumringssensor (lux-måling) eller bus-systemer som DALI. Trappeautomatens kjernefunksjon er tidsbegrenset belysning utløst av brytertrykk — typisk i bolig, blokk og trapp. Den detekterer ikke bevegelse alene og måler ikke omgivelseslys. Eksamen tester ofte denne forvekslingen fordi alle fire alternativer «høres ut som automatikk». Riktig svar krever presis forståelse av utløser (trykk) og avslutning (innstilt tid).

Faglig forklaring
Trappeautomat er en tidsrelé-løsning koblet til trappbryter eller korridorbryter. Når bruker trykker bryteren, får belysningen spenning og lyser. Etter forhåndsinnstilt tid — typisk 3 til 15 minutter avhengig av produkt og justering — kobles lyset automatisk av uten nytt trykk. Dette sparer energi (K06) i soner med kort opphold som trapper og fellesarealer. PIR bruker passiv infrarød stråling og detekterer bevegelse av varm gjenstand; den har egen tidsforsinkelse etter siste bevegelse, men krever ikke brytertrykk. Skumringssensor måler lux og styrer utendørs eller fasade ved mørklegging. DALI er digital adresserbar bus — helt annen kategori og utenfor standard belysningspensum som «normal boligløsning».

Praktisk montørscenario
Montøren installerer trappbelysning i boligblokk der beboere trykker bryter ved inngang til trapp og ønsker at lyset skal være på mens de går opp, men slå seg av automatisk. Han monterer trappeautomat i samsvar med koblingsskjema — ofte i tavle eller bak bryter — og justerer tiden etter behov (f.eks. 5 min). Han velger ikke PIR fordi folk kan stå stille på trapp uten at sensoren holder lyset, og skumring er irrelevant innendørs uten dagslysbehov. Eier spør om «sensor i trapp»; montøren forklarer at trappeautomat er tidsstyring etter trykk, ikke bevegelsesdeteksjon. Dokumentasjon noterer innstilt tid og kurs.

⚠️ Typisk eksamensfelle
Kandidater velger «detekterer bevegelse med infrarødt» fordi trappeautomat og PIR begge brukes i trapper og korridorer. «Måler lux» forveksles med utendørs automatikk generelt. «DALI-bus» er distraktor for kandidater som har hørt at moderne anlegg er «smarte». Nøkkelen er utløser: trappeautomat = **trykk**, deretter **fast tid** — ikke IR, ikke lux.

Hvorfor de andre alternativene er feil
• Detekterer bevegelse med infrarødt — Det beskriver PIR (passiv infrarød bevegelsessensor), ikke trappeautomat. PIR reagerer på varm bevegelse uten brytertrykk og har egen logikk. Trappeautomat krever aktivt trykk på bryter som starter tidtakeren.
• Måler lux og slår på ved mørke — Det beskriver skumringssensor (fotocelle) som måler omgivelseslys. Brukes typisk utendørs eller ved fasade. Trappeautomat har ingen lux-måling og er ikke avhengig av dagslys.
• Styrer all belysning via DALI-bus — DALI er adresserbar digital bus for profesjonelle anlegg — utenfor pensum som standard i norsk bolig. Trappeautomat er enkel tidsrelé-funksjon, ikke bus-master for hele anlegget.

Huskeregel
Trappeautomat = trykk på → lys på → tid går → lys av. PIR = bevegelse (IR). Skumring = lux/mørkt ute. DALI = distraktor i ELE3030 belysning. Tre ord for trappeautomat: bryter, tid, av. Ikke bland trapp og sensor uten å sjekke utløser. Bolig/blokk trapper = klassisk trappeautomat. Bevegelse uten trykk = PIR. Utelys ved mørke = skumring ± PIR. K06 i trapper: kortere driftstid enn permanent på.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Ren definisjon: «Hva gjør en trappeautomat?» — ingen scenario, bare produkttype. L4 styringshierarki: bryter → dimmer → sensor → tid.
• Ord som avslører riktig svar: «Trykk», «innstilt tid», «slår av etter» er fasitmarkører. «Infrarødt» og «lux» peker til feil produkt.
• Distraktorer som ofte lurer: PIR i trappesammenheng er vanligste felle. DALI høres moderne og riktig ut. Skumring assosieres med «automatisk lys».
• Slik eliminerer du feil svar: Steg 1: Spør hva som **starter** lyset — trykk eller sensor? Steg 2: Trappeautomat = trykk + tid. Steg 3: Strikk IR, lux og DALI.

Teorikobling
Brytere, dimmere, sensorer, tidsstyring (belysning/styring-belysning)
THEORY_BELYSNING_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/styring-belysning/BL28","sort_in_lesson":7,"question_id":"BL28","micro_lesson":{"correct_answer":"**Slår på lyset ved trykk og slår av etter innstilt tid**","why_correct":"Spørsmålet er en ren definisjonsoppgave fra L4: hva er en trappeautomat, og hvordan skiller den seg fra andre styringsenheter? Kandidaten må ikke forveksle trappeautomat med PIR (bevegelsessensor), skumringssensor (lux-måling) eller bus-systemer som DALI. Trappeautomatens kjernefunksjon er tidsbegrenset belysning utløst av brytertrykk — typisk i bolig, blokk og trapp. Den detekterer ikke bevegelse alene og måler ikke omgivelseslys. Eksamen tester ofte denne forvekslingen fordi alle fire alternativer «høres ut som automatikk». Riktig svar krever presis forståelse av utløser (trykk) og avslutning (innstilt tid).","concept":"Trappeautomat er en tidsrelé-løsning koblet til trappbryter eller korridorbryter. Når bruker trykker bryteren, får belysningen spenning og lyser. Etter forhåndsinnstilt tid — typisk 3 til 15 minutter avhengig av produkt og justering — kobles lyset automatisk av uten nytt trykk. Dette sparer energi (K06) i soner med kort opphold som trapper og fellesarealer. PIR bruker passiv infrarød stråling og detekterer bevegelse av varm gjenstand; den har egen tidsforsinkelse etter siste bevegelse, men krever ikke brytertrykk. Skumringssensor måler lux og styrer utendørs eller fasade ved mørklegging. DALI er digital adresserbar bus — helt annen kategori og utenfor standard belysningspensum som «normal boligløsning».","practical":"Montøren installerer trappbelysning i boligblokk der beboere trykker bryter ved inngang til trapp og ønsker at lyset skal være på mens de går opp, men slå seg av automatisk. Han monterer trappeautomat i samsvar med koblingsskjema — ofte i tavle eller bak bryter — og justerer tiden etter behov (f.eks. 5 min). Han velger ikke PIR fordi folk kan stå stille på trapp uten at sensoren holder lyset, og skumring er irrelevant innendørs uten dagslysbehov. Eier spør om «sensor i trapp»; montøren forklarer at trappeautomat er tidsstyring etter trykk, ikke bevegelsesdeteksjon. Dokumentasjon noterer innstilt tid og kurs.","exam_trap":"Kandidater velger «detekterer bevegelse med infrarødt» fordi trappeautomat og PIR begge brukes i trapper og korridorer. «Måler lux» forveksles med utendørs automatikk generelt. «DALI-bus» er distraktor for kandidater som har hørt at moderne anlegg er «smarte». Nøkkelen er utløser: trappeautomat = **trykk**, deretter **fast tid** — ikke IR, ikke lux.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Detekterer bevegelse med infrarødt","reason":"Det beskriver PIR (passiv infrarød bevegelsessensor), ikke trappeautomat. PIR reagerer på varm bevegelse uten brytertrykk og har egen logikk. Trappeautomat krever aktivt trykk på bryter som starter tidtakeren."},{"option_text":"Måler lux og slår på ved mørke","reason":"Det beskriver skumringssensor (fotocelle) som måler omgivelseslys. Brukes typisk utendørs eller ved fasade. Trappeautomat har ingen lux-måling og er ikke avhengig av dagslys."},{"option_text":"Styrer all belysning via DALI-bus","reason":"DALI er adresserbar digital bus for profesjonelle anlegg — utenfor pensum som standard i norsk bolig. Trappeautomat er enkel tidsrelé-funksjon, ikke bus-master for hele anlegget."}],"rule":"Trappeautomat = trykk på → lys på → tid går → lys av. PIR = bevegelse (IR). Skumring = lux/mørkt ute. DALI = distraktor i ELE3030 belysning. Tre ord for trappeautomat: bryter, tid, av. Ikke bland trapp og sensor uten å sjekke utløser. Bolig/blokk trapper = klassisk trappeautomat. Bevegelse uten trykk = PIR. Utelys ved mørke = skumring ± PIR. K06 i trapper: kortere driftstid enn permanent på.","exam_strategy":{"look_for":"Ren definisjon: «Hva gjør en trappeautomat?» — ingen scenario, bare produkttype. L4 styringshierarki: bryter → dimmer → sensor → tid.","keywords":"«Trykk», «innstilt tid», «slår av etter» er fasitmarkører. «Infrarødt» og «lux» peker til feil produkt.","traps":"PIR i trappesammenheng er vanligste felle. DALI høres moderne og riktig ut. Skumring assosieres med «automatisk lys».","elimination":"Steg 1: Spør hva som **starter** lyset — trykk eller sensor? Steg 2: Trappeautomat = trykk + tid. Steg 3: Strikk IR, lux og DALI."},"theory":{"lesson_slug":"belysning/styring-belysning","lesson_title":"Brytere, dimmere, sensorer, tidsstyring","theory_ref":"THEORY_BELYSNING_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/styring-belysning/BL28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/styring-belysning/BL28 (BL28)';
  END IF;

  -- belysning/feilsoking-belysning/BL29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Løse koblinger** i takboks og **armatur/driver** — feilen er **ikke bare dimmer**

Hva spørsmålet tester
Spørsmålet tester systematisk feilsøking i L5: montøren har allerede isolert dimmeren ved å koble én armatur direkte, og flimmer vedvarer. Da er dimmeren ikke eneste årsak — neste steg er fysisk sjekk av koblinger i takboks og tilstand på armatur/driver. Symptomet «3 av 6 flimrer» tyder på lokale feil, ikke hele kursen. Kandidaten skal følge feilsøkingsrekkefølge (symptom → isoler dimmer → kobling/driver) og avvise distraktorer som sikringsbytte uten grunn, luxmåling som første grep, eller KNX-installasjon som løsning på flimmer.

Faglig forklaring
Flimmer på LED kan skyldes ukompatibel dimmer, for lav minimum last på dimmer, løse klemmeforbindelser i takboks, defekt driver inne i downlight, eller dårlig kontakt i GU10/sokkel. Direktetest uten dimmer eliminerer dimmer som eneste forklaring når flimmer fortsetter — det er standard L5-prosedyre. At bare halvparten av armaturene flimrer, peker mot individuelle koblings- eller armaturfeil snarere enn hovedsikring eller RCD. Luxmeter måler belysningsstyrke på flaten — det diagnostiserer ikke flimmerårsak og hører til målingsmodulen som prosedyre, ikke som første feilsøkstrinn her. KNX er bus-automasjon — irrelevant distraktor for enkel kjøkkenflimmer.

Praktisk montørscenario
Montøren er på kjøkken med seks dimmbare downlights der tre flimrer merkbart. Han kobler én flimrende armatur forbi dimmeren til fast spenning — flimmeret fortsetter. Han åpner takboksen for den armaturen, strammer løse klemmer, inspiserer isolasjon og vurderer om driver er defekt. Han bytter ikke B16 uten tegn på overlast, og han starter ikke med luxmeter. Han tester flere av de tre flimrende — finner mønster i dårlige koblinger — og dokumenterer om dimmer også må byttes etter at kobling er OK. Eier informeres om at flimmer etter direkte test betyr «ikke bare dimmer».

⚠️ Typisk eksamensfelle
Kandidater velger «bytt dimmer» selv om scenarioet sier direkte test fortsatt flimrer — da er dimmer allerede utelukket som eneste årsak. Luxmeter frister fordi «måle» høres faglig ut, men flimmer er elektrisk/ mekanisk feil, ikke lux-nivå. «Bytt sikring» og «Installer KNX» er klassiske distraktorer som ignorerer at kun noen armaturer er berørt og at isoleringstest allerede er gjort.

Hvorfor de andre alternativene er feil
• Bytt sikring B16 — Flimmer på tre av seks armaturer med resten OK tyder ikke på sikringsfeil. Hovedsikring eller kursvern ville typisk påvirke hele kursen eller gi utløsning, ikke selektiv flimmer. B16 er modulgrense-distraktor uten symptommatch.
• Mål lux med luxmeter først — Luxmeter måler lysstyrke (lx) på arbeidsflate — ikke flimmerårsak. Prosedyre for trygg måling hører til målingsmodulen. Her skal montøren fortsette elektrisk diagnose etter at dimmer er isolert.
• Installer KNX — KNX er bygningsautomasjon utenfor pensum og løser ikke grunnleggende flimmer fra løs kobling eller defekt driver. Det er overdreven og feil modul for kjøkkenflimmer.

Huskeregel
Flimmer + direkte uten dimmer fortsatt flimmer = ikke bare dimmer. Neste: takboks, klemmer, driver. Isolér dimmer først — så kobling og armatur. «Noen av flere» = lokal feil, sjelden hovedsikring. Luxmeter løser ikke flimmer — det måler nivå. KNX/DALI = distraktor. Minimum last på dimmer sjekkes etter at kobling er OK. Bytt test armatur når du er usikker på driver. Dokumenter hva som ble isolert og funn.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Fortsatt flimmer** etter **direkte uten dimmer** — eksplisitt hint om at neste steg ikke er dimmer eller lux.
• Ord som avslører riktig svar: «Løse koblinger», «takboks», «armatur/driver» og «ikke bare dimmer» matcher L5-rekkefølge etter isoleringstest.
• Distraktorer som ofte lurer: Luxmeter og sikring høres praktisk ut. KNX overkompliserer.
• Slik eliminerer du feil svar: Steg 1: Les at direkte test er gjort — dimmer utelukket alene. Steg 2: 3 av 6 = lokalt. Steg 3: Velg kobling og driver.

Teorikobling
Praktiske feil og diagnose (belysning/feilsoking-belysning)
THEORY_BELYSNING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL29","sort_in_lesson":1,"question_id":"BL29","micro_lesson":{"correct_answer":"**Løse koblinger** i takboks og **armatur/driver** — feilen er **ikke bare dimmer**","why_correct":"Spørsmålet tester systematisk feilsøking i L5: montøren har allerede isolert dimmeren ved å koble én armatur direkte, og flimmer vedvarer. Da er dimmeren ikke eneste årsak — neste steg er fysisk sjekk av koblinger i takboks og tilstand på armatur/driver. Symptomet «3 av 6 flimrer» tyder på lokale feil, ikke hele kursen. Kandidaten skal følge feilsøkingsrekkefølge (symptom → isoler dimmer → kobling/driver) og avvise distraktorer som sikringsbytte uten grunn, luxmåling som første grep, eller KNX-installasjon som løsning på flimmer.","concept":"Flimmer på LED kan skyldes ukompatibel dimmer, for lav minimum last på dimmer, løse klemmeforbindelser i takboks, defekt driver inne i downlight, eller dårlig kontakt i GU10/sokkel. Direktetest uten dimmer eliminerer dimmer som eneste forklaring når flimmer fortsetter — det er standard L5-prosedyre. At bare halvparten av armaturene flimrer, peker mot individuelle koblings- eller armaturfeil snarere enn hovedsikring eller RCD. Luxmeter måler belysningsstyrke på flaten — det diagnostiserer ikke flimmerårsak og hører til målingsmodulen som prosedyre, ikke som første feilsøkstrinn her. KNX er bus-automasjon — irrelevant distraktor for enkel kjøkkenflimmer.","practical":"Montøren er på kjøkken med seks dimmbare downlights der tre flimrer merkbart. Han kobler én flimrende armatur forbi dimmeren til fast spenning — flimmeret fortsetter. Han åpner takboksen for den armaturen, strammer løse klemmer, inspiserer isolasjon og vurderer om driver er defekt. Han bytter ikke B16 uten tegn på overlast, og han starter ikke med luxmeter. Han tester flere av de tre flimrende — finner mønster i dårlige koblinger — og dokumenterer om dimmer også må byttes etter at kobling er OK. Eier informeres om at flimmer etter direkte test betyr «ikke bare dimmer».","exam_trap":"Kandidater velger «bytt dimmer» selv om scenarioet sier direkte test fortsatt flimrer — da er dimmer allerede utelukket som eneste årsak. Luxmeter frister fordi «måle» høres faglig ut, men flimmer er elektrisk/ mekanisk feil, ikke lux-nivå. «Bytt sikring» og «Installer KNX» er klassiske distraktorer som ignorerer at kun noen armaturer er berørt og at isoleringstest allerede er gjort.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bytt sikring B16","reason":"Flimmer på tre av seks armaturer med resten OK tyder ikke på sikringsfeil. Hovedsikring eller kursvern ville typisk påvirke hele kursen eller gi utløsning, ikke selektiv flimmer. B16 er modulgrense-distraktor uten symptommatch."},{"option_text":"Mål lux med luxmeter først","reason":"Luxmeter måler lysstyrke (lx) på arbeidsflate — ikke flimmerårsak. Prosedyre for trygg måling hører til målingsmodulen. Her skal montøren fortsette elektrisk diagnose etter at dimmer er isolert."},{"option_text":"Installer KNX","reason":"KNX er bygningsautomasjon utenfor pensum og løser ikke grunnleggende flimmer fra løs kobling eller defekt driver. Det er overdreven og feil modul for kjøkkenflimmer."}],"rule":"Flimmer + direkte uten dimmer fortsatt flimmer = ikke bare dimmer. Neste: takboks, klemmer, driver. Isolér dimmer først — så kobling og armatur. «Noen av flere» = lokal feil, sjelden hovedsikring. Luxmeter løser ikke flimmer — det måler nivå. KNX/DALI = distraktor. Minimum last på dimmer sjekkes etter at kobling er OK. Bytt test armatur når du er usikker på driver. Dokumenter hva som ble isolert og funn.","exam_strategy":{"look_for":"**Fortsatt flimmer** etter **direkte uten dimmer** — eksplisitt hint om at neste steg ikke er dimmer eller lux.","keywords":"«Løse koblinger», «takboks», «armatur/driver» og «ikke bare dimmer» matcher L5-rekkefølge etter isoleringstest.","traps":"Luxmeter og sikring høres praktisk ut. KNX overkompliserer.","elimination":"Steg 1: Les at direkte test er gjort — dimmer utelukket alene. Steg 2: 3 av 6 = lokalt. Steg 3: Velg kobling og driver."},"theory":{"lesson_slug":"belysning/feilsoking-belysning","lesson_title":"Praktiske feil og diagnose","theory_ref":"THEORY_BELYSNING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/feilsoking-belysning/BL29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/feilsoking-belysning/BL29 (BL29)';
  END IF;

  -- belysning/feilsoking-belysning/BL30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Defekt armatur/driver** på den ene enheten

Hva spørsmålet tester
Spørsmålet tester L5 feilsøkingslogikk: ett punkt ute, resten OK, spenning etter bryter OK, og bytte med kjent fungerende armatur løser problemet. Da peker beviskjeden mot lokal defekt i den opprinnelige armaturen eller dens integrerte driver — ikke felles infrastruktur. Kandidaten skal følge symptom → spenning → byttetest og trekke riktig konklusjon. Spørsmålet skiller lokal armaturfeil fra hele kursen (sikring, RCD, kabelbrudd) som ville påvirket flere punkter eller vist andre symptomer.

Faglig forklaring
Når én armatur på en kurs med flere lys ikke lyser, mens nabo-armaturer fungerer, er felles forsørjning (sikring, hovedkabel frem til forgrening) sannsynligvis OK. Spenning OK etter bryter bekrefter at styring og kurs frem til forgrening fungerer for den stammen. Byttetest — erstatte med armatur man vet lyser — er klassisk L5-metode: lyser den nye, var feilen i enheten (driver, LED-modul, intern kobling). LED-armaturer har ofte integrert driver som kan feile uten ytre tegn. Hovedsikring ville slått ut hele eller store deler av anlegget. Kabelbrudd til «hele huset» er absurd i kontekst der én kurs har flere OK punkter. RCD-feildimensjonering gir utløsning eller jordfeil — ikke «ett lys ute med spenning OK».

Praktisk montørscenario
Montøren rykker ut til stue der én downlight er mørk; fem andre på samme kurs lyser normalt. Han måler spenning etter bryter og ved armaturterminal — OK. Han har en identisk reserve-armatur i bilen, bytter, og lyset tennes. Han konkluderer defekt driver/kilde i original enhet, kasserer eller reklamerer etter produsent, og sjekker raskt klemmer i takboks for løs forbindelse som alternativ — men byttetest peker primært på armatur. Han bytter ikke hovedsikring eller RCD uten annet symptom. Dokumentasjon: «Byttet defekt armatur, øvrig kurs OK».

⚠️ Typisk eksamensfelle
Kandidater velger hovedsikring eller RCD fordi de er «viktige» komponenter, uten å lese at resten av kursen fungerer og byttetest bekrefter lokal feil. «Feil i hele kabelen til huset» er overdrevet distraktor som ignorerer at flere armaturer på samme kurs lyser. Mange glemmer at LED-feil ofte sitter i driver inne i armatur, ikke i veggkabel.

Hvorfor de andre alternativene er feil
• Hovedsikring — Hovedsikring eller kursvern for denne kursen ville typisk påvirket alle armaturer på kursen, ikke bare én. Resten lyser OK — felles vern er usannsynlig årsak til enkeltpunktfeil.
• Feil i hele kabelen til huset — Kabelbrudd i hovedforsyning ville gi bredere utfall enn ett downlight. Flere punkter på samme kurs lyser — kabel frem til forgrening er OK. Formuleringen overdriver omfanget.
• RCD er feil dimensjonert — Feil RCD-dimensjonering eller jordfeil gir utløsning ved påslag eller vedvarende feil — ikke stille mørkt én armatur med spenning OK og naboer lyser. RCD-dybde hører til andre moduler.

Huskeregel
Én ute, resten OK, spenning OK, byttetest lyser = defekt armatur/driver. Symptom → spenning → bytt med kjent OK. Ikke hopp til hovedsikring ved enkeltpunkt. LED = driver inne i armatur ofte synderen. Hele kurs ute = sikring/RCD/kabel. Lokal = armatur eller klemme nær den. Byttetest før du bestiller ny kabel. Dokumenter at spenning var OK før bytte. K08: noter hva som ble byttet.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Én armatur**, **resten OK**, **spenning OK**, **byttetest lyser** — fire ledetråder til lokal enhetsfeil.
• Ord som avslører riktig svar: «Mest sannsynlig» etter full byttetest peker på defekt armatur/driver — ikke infrastruktur.
• Distraktorer som ofte lurer: Hovedsikring og RCD er «tunge» ord som fanger uoppmerksomme. «Hele kabelen til huset» er geografi-distraktor.
• Slik eliminerer du feil svar: Steg 1: Ett punkt vs. hele kurs. Steg 2: Byttetest positiv = enhet. Steg 3: Strikk sikring, RCD og hus-kabel.

Teorikobling
Praktiske feil og diagnose (belysning/feilsoking-belysning)
THEORY_BELYSNING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL30","sort_in_lesson":2,"question_id":"BL30","micro_lesson":{"correct_answer":"**Defekt armatur/driver** på den ene enheten","why_correct":"Spørsmålet tester L5 feilsøkingslogikk: ett punkt ute, resten OK, spenning etter bryter OK, og bytte med kjent fungerende armatur løser problemet. Da peker beviskjeden mot lokal defekt i den opprinnelige armaturen eller dens integrerte driver — ikke felles infrastruktur. Kandidaten skal følge symptom → spenning → byttetest og trekke riktig konklusjon. Spørsmålet skiller lokal armaturfeil fra hele kursen (sikring, RCD, kabelbrudd) som ville påvirket flere punkter eller vist andre symptomer.","concept":"Når én armatur på en kurs med flere lys ikke lyser, mens nabo-armaturer fungerer, er felles forsørjning (sikring, hovedkabel frem til forgrening) sannsynligvis OK. Spenning OK etter bryter bekrefter at styring og kurs frem til forgrening fungerer for den stammen. Byttetest — erstatte med armatur man vet lyser — er klassisk L5-metode: lyser den nye, var feilen i enheten (driver, LED-modul, intern kobling). LED-armaturer har ofte integrert driver som kan feile uten ytre tegn. Hovedsikring ville slått ut hele eller store deler av anlegget. Kabelbrudd til «hele huset» er absurd i kontekst der én kurs har flere OK punkter. RCD-feildimensjonering gir utløsning eller jordfeil — ikke «ett lys ute med spenning OK».","practical":"Montøren rykker ut til stue der én downlight er mørk; fem andre på samme kurs lyser normalt. Han måler spenning etter bryter og ved armaturterminal — OK. Han har en identisk reserve-armatur i bilen, bytter, og lyset tennes. Han konkluderer defekt driver/kilde i original enhet, kasserer eller reklamerer etter produsent, og sjekker raskt klemmer i takboks for løs forbindelse som alternativ — men byttetest peker primært på armatur. Han bytter ikke hovedsikring eller RCD uten annet symptom. Dokumentasjon: «Byttet defekt armatur, øvrig kurs OK».","exam_trap":"Kandidater velger hovedsikring eller RCD fordi de er «viktige» komponenter, uten å lese at resten av kursen fungerer og byttetest bekrefter lokal feil. «Feil i hele kabelen til huset» er overdrevet distraktor som ignorerer at flere armaturer på samme kurs lyser. Mange glemmer at LED-feil ofte sitter i driver inne i armatur, ikke i veggkabel.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Hovedsikring","reason":"Hovedsikring eller kursvern for denne kursen ville typisk påvirket alle armaturer på kursen, ikke bare én. Resten lyser OK — felles vern er usannsynlig årsak til enkeltpunktfeil."},{"option_text":"Feil i hele kabelen til huset","reason":"Kabelbrudd i hovedforsyning ville gi bredere utfall enn ett downlight. Flere punkter på samme kurs lyser — kabel frem til forgrening er OK. Formuleringen overdriver omfanget."},{"option_text":"RCD er feil dimensjonert","reason":"Feil RCD-dimensjonering eller jordfeil gir utløsning ved påslag eller vedvarende feil — ikke stille mørkt én armatur med spenning OK og naboer lyser. RCD-dybde hører til andre moduler."}],"rule":"Én ute, resten OK, spenning OK, byttetest lyser = defekt armatur/driver. Symptom → spenning → bytt med kjent OK. Ikke hopp til hovedsikring ved enkeltpunkt. LED = driver inne i armatur ofte synderen. Hele kurs ute = sikring/RCD/kabel. Lokal = armatur eller klemme nær den. Byttetest før du bestiller ny kabel. Dokumenter at spenning var OK før bytte. K08: noter hva som ble byttet.","exam_strategy":{"look_for":"**Én armatur**, **resten OK**, **spenning OK**, **byttetest lyser** — fire ledetråder til lokal enhetsfeil.","keywords":"«Mest sannsynlig» etter full byttetest peker på defekt armatur/driver — ikke infrastruktur.","traps":"Hovedsikring og RCD er «tunge» ord som fanger uoppmerksomme. «Hele kabelen til huset» er geografi-distraktor.","elimination":"Steg 1: Ett punkt vs. hele kurs. Steg 2: Byttetest positiv = enhet. Steg 3: Strikk sikring, RCD og hus-kabel."},"theory":{"lesson_slug":"belysning/feilsoking-belysning","lesson_title":"Praktiske feil og diagnose","theory_ref":"THEORY_BELYSNING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/feilsoking-belysning/BL30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/feilsoking-belysning/BL30 (BL30)';
  END IF;

  -- belysning/feilsoking-belysning/BL31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Bytt defekt rør eller starter/driver på det ene armaturet**

Hva spørsmålet tester
Spørsmålet tester L5 lysstoffrør-diagnose: blink og halv mørkhet på **ett** rør mens nabo-rør er normale er klassisk symptom på defekt lyspære/rør, gammel starter (T8), eller driver (T5/LED-rør). Første tiltak er lokal utbedring på det berørte armaturet — ikke totalutskiftning, RCD eller Ib-regning. Kandidaten skal kjenne symptom→årsak-tabellen for lysstoff og skille dette fra systemidentifikasjon (L2) og modulgrense mot installasjon/vekselstrøm.

Faglig forklaring
Lysstoffrør som blinker eller lyser halvt har ofte slitt rør der én katode er svak, eller defekt starter i eldre T8-armaturer. T5 og LED-rør har elektronisk driver — samme ytre symptom kan skyldes driverfeil. At nabo-armatur på samme kurs lyser normalt, utelukker felles sikring og indikerer isolert komponentfeil. «Bytt alle» er unødvendig dyrt og skjuler enkel diagnose. RCD-relatert feil gir utløsning eller jordfeil — ikke karakteristisk blink/halv på ett rør. Ib-regning (belastningsstrøm) hører til installasjon/vekselstrøm — irrelevant som første tiltak ved visuelt kjent lokal feil.

Praktisk montørscenario
Montøren kalles til kontorlandskap der ett takrør blinker og er mørkere i den ene enden; fire andre rør i samme sone er stabile. Han identifiserer armaturtype (T8 med starter vs. T5 med driver), slår av kurs, bytter rør først — hvis fortsatt feil, bytter starter eller driver på **det ene** armaturet. Han rører ikke RCD eller regner Ib. Han bytter ikke alle armaturer uten grunn. Etter reparasjon tester han stabil drift og noterer hva som ble byttet. Ved gjentatt feil på samme punkt vurderer han armaturhus, men første grep er rør/starter/driver.

⚠️ Typisk eksamensfelle
Kandidater velger «bytt alle armaturer» av frykt for gammelt anlegg — symptom peker på **ett** rør. «Bytt RCD» og «regn Ib» er modulgrense-distraktorer som høres faglig ut men matcher ikke blink/halv på enkelt armatur. Noen forveksler med LED-feilsøking og velger dimmer — irrelevant for lysstoff blink.

Hvorfor de andre alternativene er feil
• Bytt alle armaturer i rommet — Ett rør feiler, resten OK — masseskifte er ineffektivt og dyrt uten diagnose. L5 lærer å isolere feil til én enhet først. Hele rommet byttes bare ved dokumentert generell slitasje — ikke som første tiltak.
• Bytt RCD — RCD utløser ved jordfeil eller isolasjonssvikt — typisk ved påslag eller vedvarende tripping, ikke blinkende halv rør med naboer normale. Vern-dybde er annen modul.
• Regn Ib for kursen — Ib-beregning og verndimensjonering eies av installasjon og vekselstrøm — modulgrense. Blinkende rør krever komponentbytte, ikke strømberegning som første grep.

Huskeregel
Lysstoff: blink eller halv mørk på **ett** rør = rør, starter eller driver på **det** armaturet. Nabo OK = lokal feil. Ikke bytt alle ved første besøk. RCD og Ib = modulgrense uten passende symptom. T8 → tenk starter + rør. T5/LED-rør → driver. Slå av kurs før bytte. Dokumenter armaturtype og hva som ble byttet. Halv rør = ofte slitt katode — bytt rør først. Hele kurs mørk = annen diagnose.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Ett rør** blinker/halv, **nabo normal** — L5 lysstoff-tabell.
• Ord som avslører riktig svar: «Første tiltak» + enkelt armatur → bytt rør/starter/driver på det armaturet.
• Distraktorer som ofte lurer: «Bytt alle» ved gammelt kontor. Ib og RCD fra andre moduler.
• Slik eliminerer du feil svar: Steg 1: Ett vs. alle. Steg 2: Blink/halv = rør/starter/driver. Steg 3: Strikk masse, RCD, Ib.

Teorikobling
Praktiske feil og diagnose (belysning/feilsoking-belysning)
THEORY_BELYSNING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL31","sort_in_lesson":3,"question_id":"BL31","micro_lesson":{"correct_answer":"**Bytt defekt rør eller starter/driver på det ene armaturet**","why_correct":"Spørsmålet tester L5 lysstoffrør-diagnose: blink og halv mørkhet på **ett** rør mens nabo-rør er normale er klassisk symptom på defekt lyspære/rør, gammel starter (T8), eller driver (T5/LED-rør). Første tiltak er lokal utbedring på det berørte armaturet — ikke totalutskiftning, RCD eller Ib-regning. Kandidaten skal kjenne symptom→årsak-tabellen for lysstoff og skille dette fra systemidentifikasjon (L2) og modulgrense mot installasjon/vekselstrøm.","concept":"Lysstoffrør som blinker eller lyser halvt har ofte slitt rør der én katode er svak, eller defekt starter i eldre T8-armaturer. T5 og LED-rør har elektronisk driver — samme ytre symptom kan skyldes driverfeil. At nabo-armatur på samme kurs lyser normalt, utelukker felles sikring og indikerer isolert komponentfeil. «Bytt alle» er unødvendig dyrt og skjuler enkel diagnose. RCD-relatert feil gir utløsning eller jordfeil — ikke karakteristisk blink/halv på ett rør. Ib-regning (belastningsstrøm) hører til installasjon/vekselstrøm — irrelevant som første tiltak ved visuelt kjent lokal feil.","practical":"Montøren kalles til kontorlandskap der ett takrør blinker og er mørkere i den ene enden; fire andre rør i samme sone er stabile. Han identifiserer armaturtype (T8 med starter vs. T5 med driver), slår av kurs, bytter rør først — hvis fortsatt feil, bytter starter eller driver på **det ene** armaturet. Han rører ikke RCD eller regner Ib. Han bytter ikke alle armaturer uten grunn. Etter reparasjon tester han stabil drift og noterer hva som ble byttet. Ved gjentatt feil på samme punkt vurderer han armaturhus, men første grep er rør/starter/driver.","exam_trap":"Kandidater velger «bytt alle armaturer» av frykt for gammelt anlegg — symptom peker på **ett** rør. «Bytt RCD» og «regn Ib» er modulgrense-distraktorer som høres faglig ut men matcher ikke blink/halv på enkelt armatur. Noen forveksler med LED-feilsøking og velger dimmer — irrelevant for lysstoff blink.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bytt alle armaturer i rommet","reason":"Ett rør feiler, resten OK — masseskifte er ineffektivt og dyrt uten diagnose. L5 lærer å isolere feil til én enhet først. Hele rommet byttes bare ved dokumentert generell slitasje — ikke som første tiltak."},{"option_text":"Bytt RCD","reason":"RCD utløser ved jordfeil eller isolasjonssvikt — typisk ved påslag eller vedvarende tripping, ikke blinkende halv rør med naboer normale. Vern-dybde er annen modul."},{"option_text":"Regn Ib for kursen","reason":"Ib-beregning og verndimensjonering eies av installasjon og vekselstrøm — modulgrense. Blinkende rør krever komponentbytte, ikke strømberegning som første grep."}],"rule":"Lysstoff: blink eller halv mørk på **ett** rør = rør, starter eller driver på **det** armaturet. Nabo OK = lokal feil. Ikke bytt alle ved første besøk. RCD og Ib = modulgrense uten passende symptom. T8 → tenk starter + rør. T5/LED-rør → driver. Slå av kurs før bytte. Dokumenter armaturtype og hva som ble byttet. Halv rør = ofte slitt katode — bytt rør først. Hele kurs mørk = annen diagnose.","exam_strategy":{"look_for":"**Ett rør** blinker/halv, **nabo normal** — L5 lysstoff-tabell.","keywords":"«Første tiltak» + enkelt armatur → bytt rør/starter/driver på det armaturet.","traps":"«Bytt alle» ved gammelt kontor. Ib og RCD fra andre moduler.","elimination":"Steg 1: Ett vs. alle. Steg 2: Blink/halv = rør/starter/driver. Steg 3: Strikk masse, RCD, Ib."},"theory":{"lesson_slug":"belysning/feilsoking-belysning","lesson_title":"Praktiske feil og diagnose","theory_ref":"THEORY_BELYSNING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/feilsoking-belysning/BL31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/feilsoking-belysning/BL31 (BL31)';
  END IF;

  -- belysning/feilsoking-belysning/BL32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Fukt/feil IP eller isolasjonssvikt** i armatur/kobling

Hva spørsmålet tester
Spørsmålet tester L5 kobling mellom symptom og årsak når jordfeilvern utløser ved **påslag** av utendørs belysning, særlig **etter regnvær**. Kandidaten skal identifisere fuktinntrengning, utilstrekkelig IP-klassifisering eller isolasjonssvikt i armatur eller koblingspunkt — ikke overlast, feil fargetemperatur eller generell PIR-feil. RCD som løser når last kobles inn tyder på lekkasjestrøm til jord, ofte forverret av vann. Spørsmålet peker modulgrense mot verneutstyr/måling for dyp RCD-prosedyre, men belysningsmodulen eier symptom→årsak for utendørs fukt.

Faglig forklaring
RCD (jordfeilbryter) måler differanse mellom fase og nøytral og kobler ut ved jordfeil over utløsevne — typisk 30 mA i bolig. Utendørs armatur utsatt for regn krever riktig IP-grad (f.eks. IP44/IP65 avhengig av plassering) og tette koblingsbokser. Fukt i klemme, sprekker i armaturhus eller skadet isolasjon gir lekkasje når spenning settes på — derfor utløsning **ved påslag**, ikke nødvendigvis ved hvile. Overlast (for mange watt) ville typisk løse kursvern (B-karakteristikk) før RCD, eller gi vedvarende problem uten regnvær-kontekst. Kelvin er fargetemperatur — irrelevant for RCD. PIR-feilkobling gir styrefeil (lys av/på feil), ikke karakteristisk jordfeil ved påslag etter regn med downlight som last.

Praktisk montørscenario
Montøren rykker ut etter regn: eier slår på utendørs downlight ved inngang og RCD i tavle løper ut. Montøren inspiserer armatur, tak/boks, og klemmer for fukt og korrosjon. Han finner svak isolasjon i armatur etter vanninntrengning og bytter til armatur med korrekt IP, tetter kobling, og tørker boks. Han endrer ikke kelvin eller PIR uten symptom. Han vurderer om plassering under takutstikk gir nok beskyttelse. Dokumenterer funn og utskiftet utstyr for K08. Full måleprosedyre pekes til målingsmodulen ved behov.

⚠️ Typisk eksamensfelle
Kandidater velger «for mange watt» fordi watt er kjent fra vekselstrøm — RCD reagerer på jordfeil, ikke watt. «Feil kelvin» er ren distraktor. «PIR feilkoblet — alltid bytt sensor» overser at spørsmålet handler om **RCD ved påslag** etter **regnvær** med **downlight** — fukt/IP er standard L5-svar. Noen vil «bytt RCD» uten å fikse isolasjon — feil prioritering.

Hvorfor de andre alternativene er feil
• For mange watt på kursen — Overlast utløser typisk termisk kursvern, ikke RCD ved enkelt påslag etter regn. Symptom og kontekst (utendørs, fukt) peker mot isolasjon, ikke summert effekt.
• Feil kelvin valgt — Kelvin beskriver fargetemperatur og påvirker ikke jordfeilvern. RCD bryter ikke på grunn av 3000 vs. 4000 K. Fullstendig irrelevant distraktor.
• PIR er feilkoblet — alltid bytt sensor — PIR styrer når lyset får spenning; feilkobling gir feil tid eller ingen trigger — ikke typisk RCD-utløsning ved påslag av fast koblet downlight. «Alltid bytt sensor» er for rigid uten fukt-indikasjon.

Huskeregel
RCD løser ved påslag utendørs + regn = fukt, IP, isolasjon. Ikke watt, ikke kelvin. Sjekk armatur, boks, klemmer — tett og riktig IP. PIR byttes ved styrefeil — ikke ved jordfeil. Jordfeil-dybde → pek verneutstyr/måling. Tørk og test etter reparasjon. Downlight utendørs = IP-krav. Regnvær forverrer eksisterende svak isolasjon. Bytt defekt armatur — ikke bare nullstill RCD. Dokumenter fuktfunn.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **RCD** + **påslag** + **utendørs** + **etter regnvær** — fire ord som peker mot fukt/isolasjon.
• Ord som avslører riktig svar: «Fukt», «IP», «isolasjonssvikt» matcher L5-tabell for RCD ved påslag.
• Distraktorer som ofte lurer: Watt og kelvin fra andre temaer. PIR fordi utendørs ofte har sensor.
• Slik eliminerer du feil svar: Steg 1: RCD = jordfeil/lekkasje. Steg 2: Regn + utendørs = fukt. Steg 3: Strikk watt, K, PIR — velg isolasjon/IP.

Teorikobling
Praktiske feil og diagnose (belysning/feilsoking-belysning)
THEORY_BELYSNING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/feilsoking-belysning/BL32","sort_in_lesson":4,"question_id":"BL32","micro_lesson":{"correct_answer":"**Fukt/feil IP eller isolasjonssvikt** i armatur/kobling","why_correct":"Spørsmålet tester L5 kobling mellom symptom og årsak når jordfeilvern utløser ved **påslag** av utendørs belysning, særlig **etter regnvær**. Kandidaten skal identifisere fuktinntrengning, utilstrekkelig IP-klassifisering eller isolasjonssvikt i armatur eller koblingspunkt — ikke overlast, feil fargetemperatur eller generell PIR-feil. RCD som løser når last kobles inn tyder på lekkasjestrøm til jord, ofte forverret av vann. Spørsmålet peker modulgrense mot verneutstyr/måling for dyp RCD-prosedyre, men belysningsmodulen eier symptom→årsak for utendørs fukt.","concept":"RCD (jordfeilbryter) måler differanse mellom fase og nøytral og kobler ut ved jordfeil over utløsevne — typisk 30 mA i bolig. Utendørs armatur utsatt for regn krever riktig IP-grad (f.eks. IP44/IP65 avhengig av plassering) og tette koblingsbokser. Fukt i klemme, sprekker i armaturhus eller skadet isolasjon gir lekkasje når spenning settes på — derfor utløsning **ved påslag**, ikke nødvendigvis ved hvile. Overlast (for mange watt) ville typisk løse kursvern (B-karakteristikk) før RCD, eller gi vedvarende problem uten regnvær-kontekst. Kelvin er fargetemperatur — irrelevant for RCD. PIR-feilkobling gir styrefeil (lys av/på feil), ikke karakteristisk jordfeil ved påslag etter regn med downlight som last.","practical":"Montøren rykker ut etter regn: eier slår på utendørs downlight ved inngang og RCD i tavle løper ut. Montøren inspiserer armatur, tak/boks, og klemmer for fukt og korrosjon. Han finner svak isolasjon i armatur etter vanninntrengning og bytter til armatur med korrekt IP, tetter kobling, og tørker boks. Han endrer ikke kelvin eller PIR uten symptom. Han vurderer om plassering under takutstikk gir nok beskyttelse. Dokumenterer funn og utskiftet utstyr for K08. Full måleprosedyre pekes til målingsmodulen ved behov.","exam_trap":"Kandidater velger «for mange watt» fordi watt er kjent fra vekselstrøm — RCD reagerer på jordfeil, ikke watt. «Feil kelvin» er ren distraktor. «PIR feilkoblet — alltid bytt sensor» overser at spørsmålet handler om **RCD ved påslag** etter **regnvær** med **downlight** — fukt/IP er standard L5-svar. Noen vil «bytt RCD» uten å fikse isolasjon — feil prioritering.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"For mange watt på kursen","reason":"Overlast utløser typisk termisk kursvern, ikke RCD ved enkelt påslag etter regn. Symptom og kontekst (utendørs, fukt) peker mot isolasjon, ikke summert effekt."},{"option_text":"Feil kelvin valgt","reason":"Kelvin beskriver fargetemperatur og påvirker ikke jordfeilvern. RCD bryter ikke på grunn av 3000 vs. 4000 K. Fullstendig irrelevant distraktor."},{"option_text":"PIR er feilkoblet — alltid bytt sensor","reason":"PIR styrer når lyset får spenning; feilkobling gir feil tid eller ingen trigger — ikke typisk RCD-utløsning ved påslag av fast koblet downlight. «Alltid bytt sensor» er for rigid uten fukt-indikasjon."}],"rule":"RCD løser ved påslag utendørs + regn = fukt, IP, isolasjon. Ikke watt, ikke kelvin. Sjekk armatur, boks, klemmer — tett og riktig IP. PIR byttes ved styrefeil — ikke ved jordfeil. Jordfeil-dybde → pek verneutstyr/måling. Tørk og test etter reparasjon. Downlight utendørs = IP-krav. Regnvær forverrer eksisterende svak isolasjon. Bytt defekt armatur — ikke bare nullstill RCD. Dokumenter fuktfunn.","exam_strategy":{"look_for":"**RCD** + **påslag** + **utendørs** + **etter regnvær** — fire ord som peker mot fukt/isolasjon.","keywords":"«Fukt», «IP», «isolasjonssvikt» matcher L5-tabell for RCD ved påslag.","traps":"Watt og kelvin fra andre temaer. PIR fordi utendørs ofte har sensor.","elimination":"Steg 1: RCD = jordfeil/lekkasje. Steg 2: Regn + utendørs = fukt. Steg 3: Strikk watt, K, PIR — velg isolasjon/IP."},"theory":{"lesson_slug":"belysning/feilsoking-belysning","lesson_title":"Praktiske feil og diagnose","theory_ref":"THEORY_BELYSNING_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/feilsoking-belysning/BL32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/feilsoking-belysning/BL32 (BL32)';
  END IF;

  -- belysning/feilsoking-belysning/BL33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Øk tidsforsinkelse** eller **kombiner med manuell override** — **PIR-tuning**, ikke bare bytte armatur

Hva spørsmålet tester
Spørsmålet tester forståelse av PIR-begrensninger og praktisk justering (L4/L5): PIR detekterer **bevegelse**, ikke stille person. På WC kan bruker stå stille — lyset slås av for tidlig. Facility vil beholde energisparing (K06) men redusere klager. Riktig svar er å **justere** systemet — lengre tidsforsinkelse etter siste deteksjon, eller manuell override/bryter i kombinasjon — ikke fjerne automatikk, installere DALI, eller endre kelvin. Dette skiller sensorfeil som **feil type eller feil justering** fra å bytte armatur uten grunn.

Faglig forklaring
PIR har typisk justerbar «hold time» / tidsforsinkelse etter siste registrerte bevegelse — fra ca. 30 sekunder til flere minutter avhengig av produkt. For WC i næring er for kort tid vanlig klageårsak. Økt forsinkelse gir bruker tid ved stille aktivitet (toalett, vask) uten å slå av automatikk helt. Manuell override (bryter parallelt eller «always on»-modus) lar bruker holde lys ved behov mens PIR fortsatt sparer når rommet er tomt. Fjern automatikk = tap av K06. DALI er bus-system utenfor pensum og overdimensjonert. Kelvin endrer lysfarge — ikke sensorlogikk. Armaturbytte uten tuning løser ikke at PIR ikke ser stille person.

Praktisk montørscenario
Montøren møter facility manager på nærings-WC der ansatte klager over mørkt rom midt på bruk. PIR er montert korrekt, men tidsforsinkelse står på minimum (30 s). Montøren øker til 5–10 min etter produsentanvisning, tester med stille bruker, og vurderer ekstra bryter merket «tillhold» som holder lyset til manuell av. Han installerer ikke DALI og endrer ikke kelvin. Han dokumenterer ny innstilling og forklarer at PIR aldri dekker 100 % stille arbeid — tuning er normal drift. Energisparing beholdes når rommet er tomt.

⚠️ Typisk eksamensfelle
«Fjern all automatikk» møter klage men ødelegger K06 — spørsmålet sier eksplisitt **uten å fjerne sparing**. DALI frister som «profesjonell løsning». Kelvin er irrelevant. Noen bytter armatur i stedet for å skru på potensiometer for tid — spørsmålet sier **PIR-tuning**, ikke hardware-bytte.

Hvorfor de andre alternativene er feil
• Fjern all automatikk — Fjerner klageårsak ved å slå av hele tid, men bryter kravet om å beholde energisparing. Facility vil ha **mindre klager** **uten** å fjerne sparing — tuning er veien.
• Bytt til DALI — DALI er digital bus-styring utenfor ELE3030 belysningspensum for slik oppgave. Overkompliserer WC-PIR. Riktig grep er justering av eksisterende PIR eller kombinasjon med bryter.
• Skru ned kelvin — Lavere kelvin (varmere lys) endrer opplevelse, ikke når PIR slår av. Stille person detekteres fortsatt ikke. Irrelevant for sensorlogikk.

Huskeregel
PIR + stille person = øk tid eller legg til manuell override. PIR = bevegelse — ikke «noen i rommet». WC/gang: ofte for kort forsinkelse. Tuning før armaturbytte. Behold K06 — juster, ikke fjern automatikk. DALI = distraktor. Kelvin løser ikke sensor. Kontor stille arbeid: vurder trappeautomat/bryter — ikke PIR alene. Dokumenter ny tidsinnstilling. Facility happy + sparing = riktig montørvalg.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **PIR**, **står stille**, **mindre klager**, **uten å fjerne sparing** — tuning med K06 intakt.
• Ord som avslører riktig svar: «Tidsforsinkelse», «manuell override», «PIR-tuning» er fasit.
• Distraktorer som ofte lurer: Fjern automatikk (for enkel). DALI (for «moderne»). Kelvin (fargetema).
• Slik eliminerer du feil svar: Steg 1: PIR + stille = justering, ikke ny armatur. Steg 2: Sparing skal bestå. Steg 3: Velg tid/override — strikk DALI og kelvin.

Teorikobling
Praktiske feil og diagnose (belysning/feilsoking-belysning)
THEORY_BELYSNING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/feilsoking-belysning/BL33","sort_in_lesson":5,"question_id":"BL33","micro_lesson":{"correct_answer":"**Øk tidsforsinkelse** eller **kombiner med manuell override** — **PIR-tuning**, ikke bare bytte armatur","why_correct":"Spørsmålet tester forståelse av PIR-begrensninger og praktisk justering (L4/L5): PIR detekterer **bevegelse**, ikke stille person. På WC kan bruker stå stille — lyset slås av for tidlig. Facility vil beholde energisparing (K06) men redusere klager. Riktig svar er å **justere** systemet — lengre tidsforsinkelse etter siste deteksjon, eller manuell override/bryter i kombinasjon — ikke fjerne automatikk, installere DALI, eller endre kelvin. Dette skiller sensorfeil som **feil type eller feil justering** fra å bytte armatur uten grunn.","concept":"PIR har typisk justerbar «hold time» / tidsforsinkelse etter siste registrerte bevegelse — fra ca. 30 sekunder til flere minutter avhengig av produkt. For WC i næring er for kort tid vanlig klageårsak. Økt forsinkelse gir bruker tid ved stille aktivitet (toalett, vask) uten å slå av automatikk helt. Manuell override (bryter parallelt eller «always on»-modus) lar bruker holde lys ved behov mens PIR fortsatt sparer når rommet er tomt. Fjern automatikk = tap av K06. DALI er bus-system utenfor pensum og overdimensjonert. Kelvin endrer lysfarge — ikke sensorlogikk. Armaturbytte uten tuning løser ikke at PIR ikke ser stille person.","practical":"Montøren møter facility manager på nærings-WC der ansatte klager over mørkt rom midt på bruk. PIR er montert korrekt, men tidsforsinkelse står på minimum (30 s). Montøren øker til 5–10 min etter produsentanvisning, tester med stille bruker, og vurderer ekstra bryter merket «tillhold» som holder lyset til manuell av. Han installerer ikke DALI og endrer ikke kelvin. Han dokumenterer ny innstilling og forklarer at PIR aldri dekker 100 % stille arbeid — tuning er normal drift. Energisparing beholdes når rommet er tomt.","exam_trap":"«Fjern all automatikk» møter klage men ødelegger K06 — spørsmålet sier eksplisitt **uten å fjerne sparing**. DALI frister som «profesjonell løsning». Kelvin er irrelevant. Noen bytter armatur i stedet for å skru på potensiometer for tid — spørsmålet sier **PIR-tuning**, ikke hardware-bytte.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Fjern all automatikk","reason":"Fjerner klageårsak ved å slå av hele tid, men bryter kravet om å beholde energisparing. Facility vil ha **mindre klager** **uten** å fjerne sparing — tuning er veien."},{"option_text":"Bytt til DALI","reason":"DALI er digital bus-styring utenfor ELE3030 belysningspensum for slik oppgave. Overkompliserer WC-PIR. Riktig grep er justering av eksisterende PIR eller kombinasjon med bryter."},{"option_text":"Skru ned kelvin","reason":"Lavere kelvin (varmere lys) endrer opplevelse, ikke når PIR slår av. Stille person detekteres fortsatt ikke. Irrelevant for sensorlogikk."}],"rule":"PIR + stille person = øk tid eller legg til manuell override. PIR = bevegelse — ikke «noen i rommet». WC/gang: ofte for kort forsinkelse. Tuning før armaturbytte. Behold K06 — juster, ikke fjern automatikk. DALI = distraktor. Kelvin løser ikke sensor. Kontor stille arbeid: vurder trappeautomat/bryter — ikke PIR alene. Dokumenter ny tidsinnstilling. Facility happy + sparing = riktig montørvalg.","exam_strategy":{"look_for":"**PIR**, **står stille**, **mindre klager**, **uten å fjerne sparing** — tuning med K06 intakt.","keywords":"«Tidsforsinkelse», «manuell override», «PIR-tuning» er fasit.","traps":"Fjern automatikk (for enkel). DALI (for «moderne»). Kelvin (fargetema).","elimination":"Steg 1: PIR + stille = justering, ikke ny armatur. Steg 2: Sparing skal bestå. Steg 3: Velg tid/override — strikk DALI og kelvin."},"theory":{"lesson_slug":"belysning/feilsoking-belysning","lesson_title":"Praktiske feil og diagnose","theory_ref":"THEORY_BELYSNING_PHASE2.md § L5","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/feilsoking-belysning/BL33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/feilsoking-belysning/BL33 (BL33)';
  END IF;

  -- belysning/feilsoking-belysning/BL34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Dimmer-type (LED/trailing edge)** og **armatur** som ble testet OK

Hva spørsmålet tester
Spørsmålet tester K08 dokumentasjon etter praktisk belysningsarbeid (L5/L3): etter vellykket dimmer-bytte som løste flimmer, skal montøren notere **hva** som ble installert og testet — dimmertype (f.eks. LED-kompatibel trailing edge) og armatur som ble verifisert OK — ikke vag «jobb utført», ikke kWh-regning (vekselstrøm), ikke DALI-adresser (utenfor pensum). Forsikring og eier trenger sporbarhet av utstyrvalg ved senere reklamasjon eller skade.

Faglig forklaring
K08 krever enkel, relevant dokumentasjon av utført arbeid og valg. Ved dimmer-relatert flimmer er det viktig å dokumentere at riktig dimmertype ble valgt og at armaturer ble testet for stabil dimming — dette underbygger at arbeidet følger produsent og god praksis. «Jobb utført» gir ingen revisjonsspor. Full årlig kWh-beregning er E = P × t-regning som eies av vekselstrøm-modulen — ikke K08 i ren belysningskontekst her. DALI-adresseliste forutsetter bus-anlegg som ikke er pensum og er irrelevant i boligdimmer-scenario.

Praktisk montørscenario
Montøren har byttet gammel halogen-dimmer til LED-trailing-edge dimmer og testet alle downlights uten flimmer. Eier vil ha skriftlig til forsikring ved eventuell brann eller reklamasjon. Montøren fyller ut enkel FDV-/overleveringsnotat: dimmer merke/modell, LED/trailing edge, antall armaturer testet OK, dato og montør. Han inkluderer ikke kWh-prognose eller DALI. Han unngår tom formulering «jobb utført». Ved senere feil kan dokumentasjon vise at kompatibilitet var adressert.

⚠️ Typisk eksamensfelle
«Kun jobb utført» er for vagt — eksamen tester at kandidaten vet **hva** som dokumenteres ved utstyrvalg. kWh-regning frister fordi K06 nevnes i belysning, men **regning** er modulgrense. DALI-adresseliste er distraktor for «flimmer løst med dimmer» i bolig.

Hvorfor de andre alternativene er feil
• Kun «jobb utført» — Gir ingen informasjon om dimmertype, kompatibilitet eller test. K08 krever sporbarhet av valg og funn — utilstrekkelig for forsikring og FDV.
• Full kWh-beregning for året — Energiberegning over tid (E = P × t) eies av vekselstrøm-effekt. Belysning kan nevne kvalitativ K06, men full årsregning er modulgrense og ikke standard K08-notat etter dimmer-bytte.
• DALI-adresseliste — DALI er bus-adressering i profesjonelle anlegg — ikke relevant i boligdimmer-scenario uten DALI. Utenfor pensum og feil dokumenttype.

Huskeregel
K08 etter dimmer: noter dimmertype (LED/trailing edge) + armatur testet OK. Ikke tom «jobb utført». kWh-regning → vekselstrøm. DALI-liste → distraktor. Dato, hva som ble byttet, testresultat. Forsikring vil ha utstyrspor — ikke energiprognose. Enkel FDV er nok. Flimmer løst = dokumenter **hvorfor** (kompatibel dimmer). Peik Ib/vern til installasjon — ikke i samme notat som dimmer-type.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Skriftlig overlevering**, **dimmer-bytte**, **flimmer løst**, **K08** — dokumentasjon av utstyr/valg.
• Ord som avslører riktig svar: «Dimmer-type», «LED/trailing edge», «armatur testet OK» matcher L5/L3 K08.
• Distraktorer som ofte lurer: kWh (K06-assosiasjon). DALI (teknisk dokumentasjon).
• Slik eliminerer du feil svar: Steg 1: K08 = hva ble gjort og med hva. Steg 2: Strikk regning og DALI. Steg 3: Velg dimmer + armatur-dokumentasjon.

Teorikobling
Praktiske feil og diagnose (belysning/feilsoking-belysning)
THEORY_BELYSNING_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/feilsoking-belysning/BL34","sort_in_lesson":6,"question_id":"BL34","micro_lesson":{"correct_answer":"**Dimmer-type (LED/trailing edge)** og **armatur** som ble testet OK","why_correct":"Spørsmålet tester K08 dokumentasjon etter praktisk belysningsarbeid (L5/L3): etter vellykket dimmer-bytte som løste flimmer, skal montøren notere **hva** som ble installert og testet — dimmertype (f.eks. LED-kompatibel trailing edge) og armatur som ble verifisert OK — ikke vag «jobb utført», ikke kWh-regning (vekselstrøm), ikke DALI-adresser (utenfor pensum). Forsikring og eier trenger sporbarhet av utstyrvalg ved senere reklamasjon eller skade.","concept":"K08 krever enkel, relevant dokumentasjon av utført arbeid og valg. Ved dimmer-relatert flimmer er det viktig å dokumentere at riktig dimmertype ble valgt og at armaturer ble testet for stabil dimming — dette underbygger at arbeidet følger produsent og god praksis. «Jobb utført» gir ingen revisjonsspor. Full årlig kWh-beregning er E = P × t-regning som eies av vekselstrøm-modulen — ikke K08 i ren belysningskontekst her. DALI-adresseliste forutsetter bus-anlegg som ikke er pensum og er irrelevant i boligdimmer-scenario.","practical":"Montøren har byttet gammel halogen-dimmer til LED-trailing-edge dimmer og testet alle downlights uten flimmer. Eier vil ha skriftlig til forsikring ved eventuell brann eller reklamasjon. Montøren fyller ut enkel FDV-/overleveringsnotat: dimmer merke/modell, LED/trailing edge, antall armaturer testet OK, dato og montør. Han inkluderer ikke kWh-prognose eller DALI. Han unngår tom formulering «jobb utført». Ved senere feil kan dokumentasjon vise at kompatibilitet var adressert.","exam_trap":"«Kun jobb utført» er for vagt — eksamen tester at kandidaten vet **hva** som dokumenteres ved utstyrvalg. kWh-regning frister fordi K06 nevnes i belysning, men **regning** er modulgrense. DALI-adresseliste er distraktor for «flimmer løst med dimmer» i bolig.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun «jobb utført»","reason":"Gir ingen informasjon om dimmertype, kompatibilitet eller test. K08 krever sporbarhet av valg og funn — utilstrekkelig for forsikring og FDV."},{"option_text":"Full kWh-beregning for året","reason":"Energiberegning over tid (E = P × t) eies av vekselstrøm-effekt. Belysning kan nevne kvalitativ K06, men full årsregning er modulgrense og ikke standard K08-notat etter dimmer-bytte."},{"option_text":"DALI-adresseliste","reason":"DALI er bus-adressering i profesjonelle anlegg — ikke relevant i boligdimmer-scenario uten DALI. Utenfor pensum og feil dokumenttype."}],"rule":"K08 etter dimmer: noter dimmertype (LED/trailing edge) + armatur testet OK. Ikke tom «jobb utført». kWh-regning → vekselstrøm. DALI-liste → distraktor. Dato, hva som ble byttet, testresultat. Forsikring vil ha utstyrspor — ikke energiprognose. Enkel FDV er nok. Flimmer løst = dokumenter **hvorfor** (kompatibel dimmer). Peik Ib/vern til installasjon — ikke i samme notat som dimmer-type.","exam_strategy":{"look_for":"**Skriftlig overlevering**, **dimmer-bytte**, **flimmer løst**, **K08** — dokumentasjon av utstyr/valg.","keywords":"«Dimmer-type», «LED/trailing edge», «armatur testet OK» matcher L5/L3 K08.","traps":"kWh (K06-assosiasjon). DALI (teknisk dokumentasjon).","elimination":"Steg 1: K08 = hva ble gjort og med hva. Steg 2: Strikk regning og DALI. Steg 3: Velg dimmer + armatur-dokumentasjon."},"theory":{"lesson_slug":"belysning/feilsoking-belysning","lesson_title":"Praktiske feil og diagnose","theory_ref":"THEORY_BELYSNING_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/feilsoking-belysning/BL34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/feilsoking-belysning/BL34 (BL34)';
  END IF;

  -- belysning/eksamen-feil-belysning/BL35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **DALI er standard dimmer i norsk bolig**

Hva spørsmålet tester
Spørsmålet er klassisk L6 «hvilken påstand er feil» — kandidaten må skille tre korrekte grunnleggende begreper (lm/W, kelvin, lux) fra én falsk generalisering om DALI. DALI er et digitalt adresserbart bus-system for profesjonell styring — **ikke** standard dimmer i norsk bolig, og utenfor ELE3030 belysningspensum som normal løsning. De tre andre påstandene er faglig riktige på oversiktsnivå: lm/W uttrykker effektivitet, høyere K gir kjøligere lys, lux måles på flaten. Eksamen bruker denne oppgavetypen for å avsløre kandidater som tror «moderne = DALI overalt».

Faglig forklaring
lm/W (lumen per watt) sammenligner hvor mye synlig lys en kilde gir per watt — sentralt for K06 og LED vs. halogen. Kelvin (K) beskriver fargetemperatur: 2700 K er varmt/gult, 4000 K er nøytralt/kjøligere. Lux (lx) er målt lysstyrke på en flate — måles med luxmeter på arbeidsflaten. DALI (Digital Addressable Lighting Interface) er serial bus for adressering og scenestyring i næringsbygg og automasjon — det er **ikke** synonymt med «dimmer» og er sjelden standard i enebolig der enkel fase-dimmer eller bryter er norm. Å påstå DALI som «standard dimmer i norsk bolig» er objektivt feil og er pensum-distraktor.

Praktisk montørscenario
Lærlingen spør om DALI i ny bolig fordi han hørte det på messe. Montøren forklarer at vanlig bolig bruker bryter, trappeautomat, enkel LED-dimmer etter produsent — ikke DALI-gateway. I næringsbygg kan DALI finnes, men det er utenfor det montøren skal mestre på ELE3030 belysningsmodul. Ved eksamen skal lærlingen gjenkjenne at tre påstander er enkle fakta og én overdriver DALI — velg den som feil. Montøren peker lærlingen til L6 modulgrense-tabell.

⚠️ Typisk eksamensfelle
Kandidater velger en av de tre riktige påstandene fordi de er «usikre på lux» eller «blander K og watt». Spørsmålet sier **feil** — da skal man finne den falske. DALI høres teknisk og moderne ut; mange tror det er «riktig dimmer» generelt. Husk: DALI = bus, utenfor boligstandard pensum.

Hvorfor de andre alternativene er feil
• lm/W beskriver energieffektivitet for lyskilder — Dette er **riktig** påstand, ikke feil. lm/W sammenligner lumen ut per watt inn — høyere verdi = mer effektiv kilde. Derfor er dette ikke svar på «hvilken er feil».
• 4000 K er kjøligere enn 2700 K — Dette er **riktig**: høyere kelvin = kjøligere/blåere opplevelse. 4000 K er nøytralt/kjøligere enn 2700 K varmt. Ikke feil påstand.
• Lux kan måles på arbeidsflaten — Dette er **riktig**: lux er målt illuminans på flate, typisk med luxmeter på benk eller gulv. Ikke feil påstand.

Huskeregel
«Hvilken er feil?» — sjekk hver påstand. lm/W = effektivitet ✓. Høyere K = kjøligere ✓. Lux måles på flate ✓. DALI = bus, **ikke** boligstandard dimmer ✗. DALI/KNX = distraktor i ELE3030 belysning. Bolig = bryter, dimmer, PIR, trappeautomat. Næring kan ha mer — men ikke «standard dimmer i bolig». L6 klassiker — memorer feil DALI-påstand.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «Hvilken påstand er **feil**?» — fire enkle statements, én modulgrense-felle.
• Ord som avslører riktig svar: «DALI», «standard dimmer», «norsk bolig» — kombinasjonen er nesten alltid feil i pensum.
• Distraktorer som ofte lurer: Usikkerhet på lux eller kelvin får kandidaten til å velge riktig faktum som «feil».
• Slik eliminerer du feil svar: Steg 1: Merk «feil» i oppgaven. Steg 2: Verifiser lm/W, K, lux — alle OK. Steg 3: DALI = feil påstand.

Teorikobling
Typiske eksamensoppgaver og feil (belysning/eksamen-feil-belysning)
THEORY_BELYSNING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/eksamen-feil-belysning/BL35","sort_in_lesson":1,"question_id":"BL35","micro_lesson":{"correct_answer":"**DALI er standard dimmer i norsk bolig**","why_correct":"Spørsmålet er klassisk L6 «hvilken påstand er feil» — kandidaten må skille tre korrekte grunnleggende begreper (lm/W, kelvin, lux) fra én falsk generalisering om DALI. DALI er et digitalt adresserbart bus-system for profesjonell styring — **ikke** standard dimmer i norsk bolig, og utenfor ELE3030 belysningspensum som normal løsning. De tre andre påstandene er faglig riktige på oversiktsnivå: lm/W uttrykker effektivitet, høyere K gir kjøligere lys, lux måles på flaten. Eksamen bruker denne oppgavetypen for å avsløre kandidater som tror «moderne = DALI overalt».","concept":"lm/W (lumen per watt) sammenligner hvor mye synlig lys en kilde gir per watt — sentralt for K06 og LED vs. halogen. Kelvin (K) beskriver fargetemperatur: 2700 K er varmt/gult, 4000 K er nøytralt/kjøligere. Lux (lx) er målt lysstyrke på en flate — måles med luxmeter på arbeidsflaten. DALI (Digital Addressable Lighting Interface) er serial bus for adressering og scenestyring i næringsbygg og automasjon — det er **ikke** synonymt med «dimmer» og er sjelden standard i enebolig der enkel fase-dimmer eller bryter er norm. Å påstå DALI som «standard dimmer i norsk bolig» er objektivt feil og er pensum-distraktor.","practical":"Lærlingen spør om DALI i ny bolig fordi han hørte det på messe. Montøren forklarer at vanlig bolig bruker bryter, trappeautomat, enkel LED-dimmer etter produsent — ikke DALI-gateway. I næringsbygg kan DALI finnes, men det er utenfor det montøren skal mestre på ELE3030 belysningsmodul. Ved eksamen skal lærlingen gjenkjenne at tre påstander er enkle fakta og én overdriver DALI — velg den som feil. Montøren peker lærlingen til L6 modulgrense-tabell.","exam_trap":"Kandidater velger en av de tre riktige påstandene fordi de er «usikre på lux» eller «blander K og watt». Spørsmålet sier **feil** — da skal man finne den falske. DALI høres teknisk og moderne ut; mange tror det er «riktig dimmer» generelt. Husk: DALI = bus, utenfor boligstandard pensum.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"lm/W beskriver energieffektivitet for lyskilder","reason":"Dette er **riktig** påstand, ikke feil. lm/W sammenligner lumen ut per watt inn — høyere verdi = mer effektiv kilde. Derfor er dette ikke svar på «hvilken er feil»."},{"option_text":"4000 K er kjøligere enn 2700 K","reason":"Dette er **riktig**: høyere kelvin = kjøligere/blåere opplevelse. 4000 K er nøytralt/kjøligere enn 2700 K varmt. Ikke feil påstand."},{"option_text":"Lux kan måles på arbeidsflaten","reason":"Dette er **riktig**: lux er målt illuminans på flate, typisk med luxmeter på benk eller gulv. Ikke feil påstand."}],"rule":"«Hvilken er feil?» — sjekk hver påstand. lm/W = effektivitet ✓. Høyere K = kjøligere ✓. Lux måles på flate ✓. DALI = bus, **ikke** boligstandard dimmer ✗. DALI/KNX = distraktor i ELE3030 belysning. Bolig = bryter, dimmer, PIR, trappeautomat. Næring kan ha mer — men ikke «standard dimmer i bolig». L6 klassiker — memorer feil DALI-påstand.","exam_strategy":{"look_for":"«Hvilken påstand er **feil**?» — fire enkle statements, én modulgrense-felle.","keywords":"«DALI», «standard dimmer», «norsk bolig» — kombinasjonen er nesten alltid feil i pensum.","traps":"Usikkerhet på lux eller kelvin får kandidaten til å velge riktig faktum som «feil».","elimination":"Steg 1: Merk «feil» i oppgaven. Steg 2: Verifiser lm/W, K, lux — alle OK. Steg 3: DALI = feil påstand."},"theory":{"lesson_slug":"belysning/eksamen-feil-belysning","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_BELYSNING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/eksamen-feil-belysning/BL35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/eksamen-feil-belysning/BL35 (BL35)';
  END IF;

  -- belysning/eksamen-feil-belysning/BL36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Peke til `installasjon` / `vekselstrom-effekt`** — **Ib-regning** er **modulgrense** i belysning-quiz

Hva spørsmålet tester
Spørsmålet tester L6 modulgrense: oppgaven **ser ut** som belysning (downlights, watt), men ber eksplisitt om **Ib-regning** og **B16** — det eies av installasjon og vekselstrøm-effekt, ikke belysningsmodulen. Kandidaten skal gjenkjenne modulgrense-tabellen og **peke** til riktig modul i stedet for å regne i belysnings-quiz. Sum watt kan nevnes kvalitativt i belysning, men Ib-beregning og verndimensjonering er utenfor. Dette er K08-modulforståelse like mye som K05.

Faglig forklaring
Belysningsmodulen dekker lm, lx, K, Ra, lyskildetype, plassering, styring (PIR, dimmer), feilsøking og kvalitativ K06 — at LED og sensor reduserer driftstid. Ib (design strøm) og vurdering «holder B16?» krever P = U × I, samlet last, cos φ og vernvalg — det hører til `vekselstrom-effekt` og `installasjon` / `vern-selektivitet`. L6 modulgrense-tabell sier eksplisitt: «B16 for 104 W? / Ib-regning» → **ikke** regn i belysning-quiz. Lux-tabell NS 8200 er plassering/norm — også modulgrense for ren Ib-oppgave. «K06 — velg LED» ignorerer at spørsmålet handler om **strøm**, ikke energivalg.

Praktisk montørscenario
Montøren sitter på ELE3030 og får oppgave med 12×7 W + 20 W og «regn Ib». Han gjenkjenner at dette er vern/installasjon — ikke «hvor mange downlights i stua». Han velger modulmessig respons: peke til installasjon/vekselstrøm for regning, eventuelt si at sum W = 104 W er kjent, men Ib eies av annen modul. Han regner ikke Ib i belysningsdelen av prøven. Ved faktisk jobb regner han gjerne Ib, men **eksamen** tester modulgrense. Lux-tabell er irrelevant for Ib.

⚠️ Typisk eksamensfelle
Kandidater regner Ib fordi tallene er enkle (104 W) og «B16 holder» høres ut som belysning. «K06 — velg LED» fanger de som ser watt uten å lese **Ib**. «B16 holder alltid» er lat distraktor. NS 8200 lux-tabell er feil modul helt.

Hvorfor de andre alternativene er feil
• Regn og svar B16 holder alltid — Brudd på modulgrense: Ib-regning skal ikke gjøres i belysnings-quiz. «Alltid holder» er dessuten faglig tvilsomt uten beregning. Feil modul og feil metode.
• Dette er **K06** — velg LED — Oppgaven handler om verndimensjonering (Ib, B16), ikke energivalg. LED er allerede implisitt i watt-tallene. K06 distraktor uten match til spørsmålstekst.
• Svar med lux-tabell fra NS 8200 — Lux og romkrav hører til plassering/norm — ikke Ib. Fullstendig feil modul for «regn Ib» og «holder B16».

Huskeregel
Ib, B16, cos φ, kWh-regning → **vekselstrøm** / **installasjon**. Belysning = lm, lx, K, styring, feil — **peke**, ikke regne Ib. Sum W kan nevnes — regning eies av annen modul. L6: les **hva oppgaven egentlig spør**. «Downlights» i stem ≠ belysningsmodul hvis Ib står der. NS lux-tabell ≠ vern. DALI = distraktor. Sjekkliste steg 1: klassifiser modulgrense?

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Regn Ib**, **holder B16** — nøkkelord for modulgrense uansett belysningsord i stem.
• Ord som avslører riktig svar: «Modulmessig», «peke til installasjon/vekselstrøm», «modulgrense» matcher L6-tabell.
• Distraktorer som ofte lurer: Enkel sum W (104 W) inviterer til regning. K06 og LED frister ved watt-tall.
• Slik eliminerer du feil svar: Steg 1: Se Ib/B16 → modulgrense. Steg 2: Strikk regning og lux. Steg 3: Velg peke til installasjon/vekselstrøm.

Teorikobling
Typiske eksamensoppgaver og feil (belysning/eksamen-feil-belysning)
THEORY_BELYSNING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/eksamen-feil-belysning/BL36","sort_in_lesson":2,"question_id":"BL36","micro_lesson":{"correct_answer":"**Peke til `installasjon` / `vekselstrom-effekt`** — **Ib-regning** er **modulgrense** i belysning-quiz","why_correct":"Spørsmålet tester L6 modulgrense: oppgaven **ser ut** som belysning (downlights, watt), men ber eksplisitt om **Ib-regning** og **B16** — det eies av installasjon og vekselstrøm-effekt, ikke belysningsmodulen. Kandidaten skal gjenkjenne modulgrense-tabellen og **peke** til riktig modul i stedet for å regne i belysnings-quiz. Sum watt kan nevnes kvalitativt i belysning, men Ib-beregning og verndimensjonering er utenfor. Dette er K08-modulforståelse like mye som K05.","concept":"Belysningsmodulen dekker lm, lx, K, Ra, lyskildetype, plassering, styring (PIR, dimmer), feilsøking og kvalitativ K06 — at LED og sensor reduserer driftstid. Ib (design strøm) og vurdering «holder B16?» krever P = U × I, samlet last, cos φ og vernvalg — det hører til `vekselstrom-effekt` og `installasjon` / `vern-selektivitet`. L6 modulgrense-tabell sier eksplisitt: «B16 for 104 W? / Ib-regning» → **ikke** regn i belysning-quiz. Lux-tabell NS 8200 er plassering/norm — også modulgrense for ren Ib-oppgave. «K06 — velg LED» ignorerer at spørsmålet handler om **strøm**, ikke energivalg.","practical":"Montøren sitter på ELE3030 og får oppgave med 12×7 W + 20 W og «regn Ib». Han gjenkjenner at dette er vern/installasjon — ikke «hvor mange downlights i stua». Han velger modulmessig respons: peke til installasjon/vekselstrøm for regning, eventuelt si at sum W = 104 W er kjent, men Ib eies av annen modul. Han regner ikke Ib i belysningsdelen av prøven. Ved faktisk jobb regner han gjerne Ib, men **eksamen** tester modulgrense. Lux-tabell er irrelevant for Ib.","exam_trap":"Kandidater regner Ib fordi tallene er enkle (104 W) og «B16 holder» høres ut som belysning. «K06 — velg LED» fanger de som ser watt uten å lese **Ib**. «B16 holder alltid» er lat distraktor. NS 8200 lux-tabell er feil modul helt.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Regn og svar B16 holder alltid","reason":"Brudd på modulgrense: Ib-regning skal ikke gjøres i belysnings-quiz. «Alltid holder» er dessuten faglig tvilsomt uten beregning. Feil modul og feil metode."},{"option_text":"Dette er **K06** — velg LED","reason":"Oppgaven handler om verndimensjonering (Ib, B16), ikke energivalg. LED er allerede implisitt i watt-tallene. K06 distraktor uten match til spørsmålstekst."},{"option_text":"Svar med lux-tabell fra NS 8200","reason":"Lux og romkrav hører til plassering/norm — ikke Ib. Fullstendig feil modul for «regn Ib» og «holder B16»."}],"rule":"Ib, B16, cos φ, kWh-regning → **vekselstrøm** / **installasjon**. Belysning = lm, lx, K, styring, feil — **peke**, ikke regne Ib. Sum W kan nevnes — regning eies av annen modul. L6: les **hva oppgaven egentlig spør**. «Downlights» i stem ≠ belysningsmodul hvis Ib står der. NS lux-tabell ≠ vern. DALI = distraktor. Sjekkliste steg 1: klassifiser modulgrense?","exam_strategy":{"look_for":"**Regn Ib**, **holder B16** — nøkkelord for modulgrense uansett belysningsord i stem.","keywords":"«Modulmessig», «peke til installasjon/vekselstrøm», «modulgrense» matcher L6-tabell.","traps":"Enkel sum W (104 W) inviterer til regning. K06 og LED frister ved watt-tall.","elimination":"Steg 1: Se Ib/B16 → modulgrense. Steg 2: Strikk regning og lux. Steg 3: Velg peke til installasjon/vekselstrøm."},"theory":{"lesson_slug":"belysning/eksamen-feil-belysning","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_BELYSNING_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/eksamen-feil-belysning/BL36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/eksamen-feil-belysning/BL36 (BL36)';
  END IF;

  -- belysning/eksamen-feil-belysning/BL37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: «Bytt til **50 W halogen** — varmere lys og lavere forbruk»

Hva spørsmålet tester
Spørsmålet er L6 integrert scenario der tre alternativer er riktige valg (varmt = 2700 K, arbeidslys = ekstra over benk, lavt forbruk = LED 7 W), og én påstand er **feil** på to punkter: halogen gir **ikke** lavere forbruk enn LED, og «varmere» er kelvin — ikke automatisk halogen. Kandidaten må kombinere K05 (plassering, K), K06 (LED, lm/W) og avvise halogen-myten. «Hvilket er feil» krever systematisk sjekk av hver linje — ikke impulsvalg.

Faglig forklaring
Varmt lys i bolig oppnås med lav kelvin (2700–3000 K) på LED — ikke nødvendigvis halogen. Lavt forbruk (K06) favoriserer LED med høy lm/W; 7 W LED gir typisk mer lys per watt enn 50 W halogen. Arbeidslys på kjøkkenbenk krever ekstra punkter over benk — generell takbelysning alene er ofte utilstrekkelig (L3). Påstanden om «50 W halogen — varmere og lavere forbruk» er dobbelt feil: halogen har **høyere** forbruk for tilsvarende lumen, og varme opplevelse styres av K, ikke bare teknologi. Dimmer på LED 2700 K er konsistent med eiers ønsker.

Praktisk montørscenario
Montøren planlegger kjøkken rehab med eier som vil ha koselig stuefølelse i kjøkken-sone, spare strøm og se godt på benken. Han foreslår 8 downlights 2700 K med dimmer plus tre benk-spots — matcher K05 og K06. En kollega foreslår halogen «fordi det er varmere og billigere strøm» — montøren korrigerer: halogen bruker mer watt for samme lys, varmt uttrykk får du med 2700 K LED. Han dokumenterer armaturvalg (K08). Ved eksamen velger kandidaten halogen-påstanden som **feil**.

⚠️ Typisk eksamensfelle
Kandidater tror halogen er «varmere» og derfor riktig for «varmt lys» — glemmer at 2700 K LED allerede dekker det. «Lavere forbruk» med halogen er direkte motsatt av fysikk (lm/W). Noen velger feil blant de tre riktige fordi de er usikre på benk-spots eller 2700 K i «stue-sone» i kjøkken — begge er OK i scenario.

Hvorfor de andre alternativene er feil
• **2700 K** for varmt uttrykk i stue-sone — **Riktig** valg for «varmt lys» i kjøkken/stue-sone. Lav kelvin gir varm opplevelse. Ikke feil alternativ.
• **Ekstra punkter over benk** for arbeidslys — **Riktig** for «nok lys på benk». Arbeidsflate krever riktet belysning — standard L3. Ikke feil.
• **7 W LED** fremfor halogen for K06 — **Riktig** for «lavt forbruk». LED er mer effektiv. Ikke feil.

Huskeregel
Integrert kjøkken: varmt = **K** (2700) · lavt forbruk = **LED/lm/W** · benk = **ekstra punkter**. Halogen ≠ lavere forbruk. «Varmere lys» ≠ halogen — sjekk kelvin. L6 feil-svar = halogen-myten. Dimmer + 2700 K LED = OK. Spør «hvilken er feil» — test hver linje. Watt ≠ lm. K06 + K05 i samme stem — ikke hopp til Ib.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Tre krav: **varmt**, **lavt forbruk**, **benk** — tre riktige forslag + én halogen-felle.
• Ord som avslører riktig svar: «50 W halogen», «lavere forbruk» i samme setning — logisk motsigelse mot K06.
• Distraktorer som ofte lurer: Halogen = varmt (delvis sannhet uten kelvin-forståelse). Usikkerhet på 2700 K i kjøkken.
• Slik eliminerer du feil svar: Steg 1: Merk «feil». Steg 2: Verifiser K, benk, LED — OK. Steg 3: Halogen + lavere forbruk = umulig — velg den.

Teorikobling
Typiske eksamensoppgaver og feil (belysning/eksamen-feil-belysning)
THEORY_BELYSNING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/eksamen-feil-belysning/BL37","sort_in_lesson":3,"question_id":"BL37","micro_lesson":{"correct_answer":"«Bytt til **50 W halogen** — varmere lys og lavere forbruk»","why_correct":"Spørsmålet er L6 integrert scenario der tre alternativer er riktige valg (varmt = 2700 K, arbeidslys = ekstra over benk, lavt forbruk = LED 7 W), og én påstand er **feil** på to punkter: halogen gir **ikke** lavere forbruk enn LED, og «varmere» er kelvin — ikke automatisk halogen. Kandidaten må kombinere K05 (plassering, K), K06 (LED, lm/W) og avvise halogen-myten. «Hvilket er feil» krever systematisk sjekk av hver linje — ikke impulsvalg.","concept":"Varmt lys i bolig oppnås med lav kelvin (2700–3000 K) på LED — ikke nødvendigvis halogen. Lavt forbruk (K06) favoriserer LED med høy lm/W; 7 W LED gir typisk mer lys per watt enn 50 W halogen. Arbeidslys på kjøkkenbenk krever ekstra punkter over benk — generell takbelysning alene er ofte utilstrekkelig (L3). Påstanden om «50 W halogen — varmere og lavere forbruk» er dobbelt feil: halogen har **høyere** forbruk for tilsvarende lumen, og varme opplevelse styres av K, ikke bare teknologi. Dimmer på LED 2700 K er konsistent med eiers ønsker.","practical":"Montøren planlegger kjøkken rehab med eier som vil ha koselig stuefølelse i kjøkken-sone, spare strøm og se godt på benken. Han foreslår 8 downlights 2700 K med dimmer plus tre benk-spots — matcher K05 og K06. En kollega foreslår halogen «fordi det er varmere og billigere strøm» — montøren korrigerer: halogen bruker mer watt for samme lys, varmt uttrykk får du med 2700 K LED. Han dokumenterer armaturvalg (K08). Ved eksamen velger kandidaten halogen-påstanden som **feil**.","exam_trap":"Kandidater tror halogen er «varmere» og derfor riktig for «varmt lys» — glemmer at 2700 K LED allerede dekker det. «Lavere forbruk» med halogen er direkte motsatt av fysikk (lm/W). Noen velger feil blant de tre riktige fordi de er usikre på benk-spots eller 2700 K i «stue-sone» i kjøkken — begge er OK i scenario.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"**2700 K** for varmt uttrykk i stue-sone","reason":"**Riktig** valg for «varmt lys» i kjøkken/stue-sone. Lav kelvin gir varm opplevelse. Ikke feil alternativ."},{"option_text":"**Ekstra punkter over benk** for arbeidslys","reason":"**Riktig** for «nok lys på benk». Arbeidsflate krever riktet belysning — standard L3. Ikke feil."},{"option_text":"**7 W LED** fremfor halogen for K06","reason":"**Riktig** for «lavt forbruk». LED er mer effektiv. Ikke feil."}],"rule":"Integrert kjøkken: varmt = **K** (2700) · lavt forbruk = **LED/lm/W** · benk = **ekstra punkter**. Halogen ≠ lavere forbruk. «Varmere lys» ≠ halogen — sjekk kelvin. L6 feil-svar = halogen-myten. Dimmer + 2700 K LED = OK. Spør «hvilken er feil» — test hver linje. Watt ≠ lm. K06 + K05 i samme stem — ikke hopp til Ib.","exam_strategy":{"look_for":"Tre krav: **varmt**, **lavt forbruk**, **benk** — tre riktige forslag + én halogen-felle.","keywords":"«50 W halogen», «lavere forbruk» i samme setning — logisk motsigelse mot K06.","traps":"Halogen = varmt (delvis sannhet uten kelvin-forståelse). Usikkerhet på 2700 K i kjøkken.","elimination":"Steg 1: Merk «feil». Steg 2: Verifiser K, benk, LED — OK. Steg 3: Halogen + lavere forbruk = umulig — velg den."},"theory":{"lesson_slug":"belysning/eksamen-feil-belysning","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_BELYSNING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/eksamen-feil-belysning/BL37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/eksamen-feil-belysning/BL37 (BL37)';
  END IF;

  -- belysning/eksamen-feil-belysning/BL38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Vurder plassering (side/frontlys) og dimbarhet/K** — tak midt gir **skygge** uansett watt

Hva spørsmålet tester
Spørsmålet tester L6 integrert vurdering for bad/speil: downlight **rett i tak midt** gir skygger under øyne og hake — uansett watt. Eier vil **jevnt ansiktslys** — da er **plassering** (sidearmaturer, frontlys ved speil) og dimbarhet/K viktigere enn å skru watt, måle lux som første grep, eller regne Ib. Kandidaten skal skille rom/plassering (L3) fra modulgrense (luxmeter-prosedyre, Ib) og fra feil «bare endre kelvin».

Faglig forklaring
Speilbelysning krever jevn belysning av ansikt uten harde skygger — typisk side- eller frontmonterte armaturer i øyehøyde ved speil, ikke enkelt downlight midt i tak. 4000 K kan være OK for bad (nøytral/kjølig), men kelvin alene løser ikke geometri. Dimbarhet gir fleksibilitet. Mer watt på tak-downlight forsterker skygge under kinnet. Lux måles på flaten — prosedyre i målingsmodul; som **første grep** i integrert L6-scenario er plassering riktig. Ib-regning er installasjon/vekselstrøm modulgrense. 2700 K alene endrer farge, ikke skyggemønster fra tak midt.

Praktisk montørscenario
Montøren befinner seg på bad der eier klager over mørke skygger i speil med eksisterende tak-downlight. Han foreslår speilarmaturer eller vegarmaturer ved siden av speil — jevn ansiktsbelysning — og beholder eller justerer dimbar LED og K etter preferanse. Han starter ikke med luxmeter som første steg eller Ib-regning. Han forklarer at tak midt er feil **retning** — ikke mangel på watt. Dokumenterer plassering og armaturvalg.

⚠️ Typisk eksamensfelle
«Bytt til 2700 K» — kelvin løser ikke skygge fra tak midt. Luxmeter og NS-tabell høres faglig ut men er modulgrense eller sekundært. Ib-regning er ren distraktor. Noen velger «mer watt» implisitt via alternativer — scenario sier eksplisitt **uansett watt** for tak midt.

Hvorfor de andre alternativene er feil
• Bytt til 2700 K alene — da er speil OK — Kelvin endrer fargetone, ikke skyggegeometri fra downlight midt i tak. Ansikt forblir ujevnt belyst. Feil diagnose av «jevnt ansiktslys».
• Mål lux med luxmeter og slå opp NS-tabell — Luxmåling og normtabell er måling/plassering-dybde — modulgrense som **første grep** når problemet er **plassering**. Prosedyre hører til målingsmodulen.
• Regn Ib for speilkurs — Ib og vern eies av installasjon/vekselstrøm — irrelevant for speilskygge og «jevnt ansiktslys». Ren modulgrense-distraktor.

Huskeregel
Bad speil + jevnt ansikt = **side/frontlys** — ikke tak midt. Skygge = plassering, ikke watt. Kelvin alene fikser ikke geometri. Dimbarhet + K vurderes **etter** plassering. Luxmeter/Ib = modulgrense som første grep. L6 integrert: plassering + K + dimmer. Tak downlight over speil = klassisk feil. Spør «første grep» → plassering før måling og regning.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **Speil**, **jevnt ansiktslys**, **downlight rett i tak** — geometri-problem.
• Ord som avslører riktig svar: «Plassering», «side/frontlys», «skygge uansett watt» er L6-fasit.
• Distraktorer som ofte lurer: Kelvin-bytte. Lux og Ib som «faglige» første steg.
• Slik eliminerer du feil svar: Steg 1: Symptom = skygge i speil. Steg 2: Tak midt = feil plassering. Steg 3: Velg plassering/dimbarhet/K — strikk lux/Ib/kelvin alene.

Teorikobling
Typiske eksamensoppgaver og feil (belysning/eksamen-feil-belysning)
THEORY_BELYSNING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"belysning/eksamen-feil-belysning/BL38","sort_in_lesson":4,"question_id":"BL38","micro_lesson":{"correct_answer":"**Vurder plassering (side/frontlys) og dimbarhet/K** — tak midt gir **skygge** uansett watt","why_correct":"Spørsmålet tester L6 integrert vurdering for bad/speil: downlight **rett i tak midt** gir skygger under øyne og hake — uansett watt. Eier vil **jevnt ansiktslys** — da er **plassering** (sidearmaturer, frontlys ved speil) og dimbarhet/K viktigere enn å skru watt, måle lux som første grep, eller regne Ib. Kandidaten skal skille rom/plassering (L3) fra modulgrense (luxmeter-prosedyre, Ib) og fra feil «bare endre kelvin».","concept":"Speilbelysning krever jevn belysning av ansikt uten harde skygger — typisk side- eller frontmonterte armaturer i øyehøyde ved speil, ikke enkelt downlight midt i tak. 4000 K kan være OK for bad (nøytral/kjølig), men kelvin alene løser ikke geometri. Dimbarhet gir fleksibilitet. Mer watt på tak-downlight forsterker skygge under kinnet. Lux måles på flaten — prosedyre i målingsmodul; som **første grep** i integrert L6-scenario er plassering riktig. Ib-regning er installasjon/vekselstrøm modulgrense. 2700 K alene endrer farge, ikke skyggemønster fra tak midt.","practical":"Montøren befinner seg på bad der eier klager over mørke skygger i speil med eksisterende tak-downlight. Han foreslår speilarmaturer eller vegarmaturer ved siden av speil — jevn ansiktsbelysning — og beholder eller justerer dimbar LED og K etter preferanse. Han starter ikke med luxmeter som første steg eller Ib-regning. Han forklarer at tak midt er feil **retning** — ikke mangel på watt. Dokumenterer plassering og armaturvalg.","exam_trap":"«Bytt til 2700 K» — kelvin løser ikke skygge fra tak midt. Luxmeter og NS-tabell høres faglig ut men er modulgrense eller sekundært. Ib-regning er ren distraktor. Noen velger «mer watt» implisitt via alternativer — scenario sier eksplisitt **uansett watt** for tak midt.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bytt til 2700 K alene — da er speil OK","reason":"Kelvin endrer fargetone, ikke skyggegeometri fra downlight midt i tak. Ansikt forblir ujevnt belyst. Feil diagnose av «jevnt ansiktslys»."},{"option_text":"Mål lux med luxmeter og slå opp NS-tabell","reason":"Luxmåling og normtabell er måling/plassering-dybde — modulgrense som **første grep** når problemet er **plassering**. Prosedyre hører til målingsmodulen."},{"option_text":"Regn Ib for speilkurs","reason":"Ib og vern eies av installasjon/vekselstrøm — irrelevant for speilskygge og «jevnt ansiktslys». Ren modulgrense-distraktor."}],"rule":"Bad speil + jevnt ansikt = **side/frontlys** — ikke tak midt. Skygge = plassering, ikke watt. Kelvin alene fikser ikke geometri. Dimbarhet + K vurderes **etter** plassering. Luxmeter/Ib = modulgrense som første grep. L6 integrert: plassering + K + dimmer. Tak downlight over speil = klassisk feil. Spør «første grep» → plassering før måling og regning.","exam_strategy":{"look_for":"**Speil**, **jevnt ansiktslys**, **downlight rett i tak** — geometri-problem.","keywords":"«Plassering», «side/frontlys», «skygge uansett watt» er L6-fasit.","traps":"Kelvin-bytte. Lux og Ib som «faglige» første steg.","elimination":"Steg 1: Symptom = skygge i speil. Steg 2: Tak midt = feil plassering. Steg 3: Velg plassering/dimbarhet/K — strikk lux/Ib/kelvin alene."},"theory":{"lesson_slug":"belysning/eksamen-feil-belysning","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_BELYSNING_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/eksamen-feil-belysning/BL38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/eksamen-feil-belysning/BL38 (BL38)';
  END IF;

  -- belysning/eksamen-feil-belysning/BL39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **`vekselstrom-effekt` — E = P × t** — belysning eier **at sensor reduserer tid**

Hva spørsmålet tester
Spørsmålet tester L6 modulgrense for **kWh-regning**: belysning eier **kvalitativ** K06 — at PIR reduserer driftstid og dermed energi — men **regningen** E = P × t (effekt × tid over år) eies av `vekselstrom-effekt`. Kandidaten skal skille «sensor sparer strøm» (belysning) fra «hvor mange kWh spares per år» (tallregning). Kretsskjema eier symbol/tegning; måling eier prosedyre — ikke års kWh-beregning.

Faglig forklaring
K06 i belysning: styring (PIR, dimmer, trappeautomat) reduserer tid lyset er på → lavere energibruk kvalitativt. Når oppgaven ber om **kWh per år** med og uten sensor, må man regne P × t (effekt i kW ganger timer per år) — det er vekselstrøm-modulens domene. Belysning-quiz inkluderer **ikke** E = P × t-oppgaver ifølge L4/L6 modulgrense. Riktig svar peker til vekselstrøm **og** anerkjenner at belysning forklarer **mekanismen** (kortere tid). Tegne PIR i kretsskjema eller måle strøm først er feil modul for «hvor mye kWh spares».

Praktisk montørscenario
Facility spør montøren «hvor mange kWh sparer vi med PIR i gang?» Montøren forklarer at sensor reduserer driftstid (K06) — kvalitativt — men for årstall trengs effekt på armaturer og timer med/uten sensor; det regnes i vekselstrøm (E = P × t). Han tegner ikke kretsskjema eller starter med clamp-måler som svar på **kWh-spørsmål** — han peker riktig modul. På eksamen velger kandidaten vekselstrøm med E = P × t og sensor-tid i belysning.

⚠️ Typisk eksamensfelle
«Belysning — sensor er K06» er **halv** sannhet — K06 ja, men **kWh-regning** nei. Kandidater velger belysning fordi PIR står i oppgaven. Kretsskjema og måling er svakere distraktorer men fanger noen.

Hvorfor de andre alternativene er feil
• Belysning — sensor er K06 — Belysning eier **at** sensor reduserer tid (K06 kvalitativt), men **ikke** årlig kWh-regning. «Hvor mye kWh» krever E = P × t — modulgrense til vekselstrøm.
• Kretsskjema — tegn PIR — Symbol og kobling av PIR hører til kretsskjema-modulen — ikke energiberegning over år.
• Måling — mål strøm først — Måling eier prosedyre for strøm/spenning — ikke standard eier av «kWh spares per år»-regning i pensum-struktur. kWh-regning = vekselstrøm.

Huskeregel
PIR + «hvor mye kWh» = **vekselstrom-effekt** (E = P × t). Belysning = sensor **reduserer tid** (K06) — kvalitativt. Ikke regn kWh i belysnings-quiz. Tegn PIR → kretsskjema. Mål strøm → måling (prosedyre). L6 modulgrense-tabell: kWh → vekselstrøm. «50 W → 5 W sparer X kWh» → vekselstrøm. Belysning forklarer mekanisme — annen modul regner.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: **kWh spares per år** + PIR — regning, ikke bare K06-kvalitativ.
• Ord som avslører riktig svar: «E = P × t», «vekselstrom-effekt», «regningen» peker bort fra ren belysning.
• Distraktorer som ofte lurer: «Sensor er K06» → velg belysning (nesten riktig, men feil for **kWh**).
• Slik eliminerer du feil svar: Steg 1: kWh + per år = regning. Steg 2: E = P × t → vekselstrøm. Steg 3: Belysning eier tid-reduksjon — ikke tallet.

Teorikobling
Typiske eksamensoppgaver og feil (belysning/eksamen-feil-belysning)
THEORY_BELYSNING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K06","seed_key":"belysning/eksamen-feil-belysning/BL39","sort_in_lesson":5,"question_id":"BL39","micro_lesson":{"correct_answer":"**`vekselstrom-effekt` — E = P × t** — belysning eier **at sensor reduserer tid**","why_correct":"Spørsmålet tester L6 modulgrense for **kWh-regning**: belysning eier **kvalitativ** K06 — at PIR reduserer driftstid og dermed energi — men **regningen** E = P × t (effekt × tid over år) eies av `vekselstrom-effekt`. Kandidaten skal skille «sensor sparer strøm» (belysning) fra «hvor mange kWh spares per år» (tallregning). Kretsskjema eier symbol/tegning; måling eier prosedyre — ikke års kWh-beregning.","concept":"K06 i belysning: styring (PIR, dimmer, trappeautomat) reduserer tid lyset er på → lavere energibruk kvalitativt. Når oppgaven ber om **kWh per år** med og uten sensor, må man regne P × t (effekt i kW ganger timer per år) — det er vekselstrøm-modulens domene. Belysning-quiz inkluderer **ikke** E = P × t-oppgaver ifølge L4/L6 modulgrense. Riktig svar peker til vekselstrøm **og** anerkjenner at belysning forklarer **mekanismen** (kortere tid). Tegne PIR i kretsskjema eller måle strøm først er feil modul for «hvor mye kWh spares».","practical":"Facility spør montøren «hvor mange kWh sparer vi med PIR i gang?» Montøren forklarer at sensor reduserer driftstid (K06) — kvalitativt — men for årstall trengs effekt på armaturer og timer med/uten sensor; det regnes i vekselstrøm (E = P × t). Han tegner ikke kretsskjema eller starter med clamp-måler som svar på **kWh-spørsmål** — han peker riktig modul. På eksamen velger kandidaten vekselstrøm med E = P × t og sensor-tid i belysning.","exam_trap":"«Belysning — sensor er K06» er **halv** sannhet — K06 ja, men **kWh-regning** nei. Kandidater velger belysning fordi PIR står i oppgaven. Kretsskjema og måling er svakere distraktorer men fanger noen.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Belysning — sensor er K06","reason":"Belysning eier **at** sensor reduserer tid (K06 kvalitativt), men **ikke** årlig kWh-regning. «Hvor mye kWh» krever E = P × t — modulgrense til vekselstrøm."},{"option_text":"Kretsskjema — tegn PIR","reason":"Symbol og kobling av PIR hører til kretsskjema-modulen — ikke energiberegning over år."},{"option_text":"Måling — mål strøm først","reason":"Måling eier prosedyre for strøm/spenning — ikke standard eier av «kWh spares per år»-regning i pensum-struktur. kWh-regning = vekselstrøm."}],"rule":"PIR + «hvor mye kWh» = **vekselstrom-effekt** (E = P × t). Belysning = sensor **reduserer tid** (K06) — kvalitativt. Ikke regn kWh i belysnings-quiz. Tegn PIR → kretsskjema. Mål strøm → måling (prosedyre). L6 modulgrense-tabell: kWh → vekselstrøm. «50 W → 5 W sparer X kWh» → vekselstrøm. Belysning forklarer mekanisme — annen modul regner.","exam_strategy":{"look_for":"**kWh spares per år** + PIR — regning, ikke bare K06-kvalitativ.","keywords":"«E = P × t», «vekselstrom-effekt», «regningen» peker bort fra ren belysning.","traps":"«Sensor er K06» → velg belysning (nesten riktig, men feil for **kWh**).","elimination":"Steg 1: kWh + per år = regning. Steg 2: E = P × t → vekselstrøm. Steg 3: Belysning eier tid-reduksjon — ikke tallet."},"theory":{"lesson_slug":"belysning/eksamen-feil-belysning","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_BELYSNING_PHASE2.md § L6","competence_ref":"K06"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/eksamen-feil-belysning/BL39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/eksamen-feil-belysning/BL39 (BL39)';
  END IF;

  -- belysning/eksamen-feil-belysning/BL40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Klassifiser: begrep / kilde / rom / styring / feil / modulgrense?**

Hva spørsmålet tester
Spørsmålet tester L6 **5-stegs sjekkliste** — **steg 1** er å klassifisere oppgavetypen før man regner, velger watt eller slår opp DALI. Når stemmen blander bryter, watt, lux og dimmer, må kandidaten først avgjøre om det er begrep, kildevalg, rom/plassering, styring, feilsøking eller modulgrense — deretter K05/K06/K08, deretter om Ib/lm trengs, deretter distraktorer. Å hoppe rett til Ib eller «høyest watt» er klassisk eksamensfeil.

Faglig forklaring
L6 sjekkliste:
1. Klassifiser oppgavetype (begrep/kilde/rom/styring/feil/modulgrense)
2. K05, K06 eller K08?
3. Trenger watt/Ib? → vekselstrøm/installasjon — ikke lm
4. Eliminer distraktorer (DALI, lux-regning, vern-dybde)
5. Velg svar med riktig enhet (lm, lx, K, lm/W)

Steg 1 forhindrer modulhopping — f.eks. lux-spørsmål regnet som watt, eller Ib startet i ren styring-oppgave. «Velg høyest watt» er watt≠lm-felle. DALI-manual er utenfor pensum distraktor. Klassifisering er metaferdighet for hele belysningsmodulen på eksamen.

Praktisk montørscenario
Kandidaten leser oppgave med bryter, watt, lux og dimmer i én setning og stopper. Hun spør: «Er dette begrep (lx vs lm), styring (dimmer), modulgrense (Ib?), eller rom (lux-behov)?» — første klassifisering avgjør vei. Hun regner ikke Ib umiddelbart. Hun velger ikke høyest watt. Hun åpner ikke DALI-manual. Etter klassifisering følger steg 2–5 i sjekklisten. Montør i felt bruker samme disiplin ved komplekse bestillinger — skille lysbehov fra vern og energi.

⚠️ Typisk eksamensfelle
«Regn Ib med en gang» når watt nevnes — modulgrense-feil. «Velg høyest watt» er L1-felle (watt≠lm). DALI-manual for alt som høres «smart». Mange skipper steg 1 og svarer impulsivt — L6 eksisterer nettopp for å stoppe det.

Hvorfor de andre alternativene er feil
• Regn Ib med en gang — Steg 1 er **ikke** regning. Ib hører til installasjon/vekselstrøm etter klassifisering — mange oppgaver trenger det aldri i belysnings-quiz.
• Velg høyest watt — Watt er effekt, ikke lysmengde (lm). «Høyest watt» er feil strategi og ikke sjekkliste steg 1 — det er klassisk eksamensfelle.
• Slå opp DALI-manual — DALI er utenfor ELE3030 belysningspensum. Irrelevant som steg 1 og distraktor i sjekkliste-kontekst.

Huskeregel
L6 steg 1: **Klassifiser** — begrep / kilde / rom / styring / feil / modulgrense? Ikke regn først. Ikke høyest watt. Ikke DALI. Deretter K05/K06/K08. Deretter Ib? (peke modul). Eliminer distraktorer. Enheter avgjør: lm, lx, K, lm/W. Blandet stem = sjekkliste — ikke panikk. Eksamen taktikk = L6 kjerne.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: «**Steg 1**» + «**L6-sjekkliste**» + blandet stem — meta-oppgave om prosess, ikke innholdssvar.
• Ord som avslører riktig svar: «Klassifiser», «begrep/kilde/rom/styring/feil/modulgrense» er ordrett steg 1 fra teori.
• Distraktorer som ofte lurer: Ib og watt ved blandet ordforråd. DALI for «dimmer»-ord.
• Slik eliminerer du feil svar: Steg 1: Les «steg 1» og «sjekkliste». Steg 2: Strikk regning, watt, DALI. Steg 3: Velg klassifisering.

Teorikobling
Typiske eksamensoppgaver og feil (belysning/eksamen-feil-belysning)
THEORY_BELYSNING_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"belysning","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"belysning/eksamen-feil-belysning/BL40","sort_in_lesson":6,"question_id":"BL40","micro_lesson":{"correct_answer":"**Klassifiser: begrep / kilde / rom / styring / feil / modulgrense?**","why_correct":"Spørsmålet tester L6 **5-stegs sjekkliste** — **steg 1** er å klassifisere oppgavetypen før man regner, velger watt eller slår opp DALI. Når stemmen blander bryter, watt, lux og dimmer, må kandidaten først avgjøre om det er begrep, kildevalg, rom/plassering, styring, feilsøking eller modulgrense — deretter K05/K06/K08, deretter om Ib/lm trengs, deretter distraktorer. Å hoppe rett til Ib eller «høyest watt» er klassisk eksamensfeil.","concept":"L6 sjekkliste:\n1. Klassifiser oppgavetype (begrep/kilde/rom/styring/feil/modulgrense)\n2. K05, K06 eller K08?\n3. Trenger watt/Ib? → vekselstrøm/installasjon — ikke lm\n4. Eliminer distraktorer (DALI, lux-regning, vern-dybde)\n5. Velg svar med riktig enhet (lm, lx, K, lm/W)\n\nSteg 1 forhindrer modulhopping — f.eks. lux-spørsmål regnet som watt, eller Ib startet i ren styring-oppgave. «Velg høyest watt» er watt≠lm-felle. DALI-manual er utenfor pensum distraktor. Klassifisering er metaferdighet for hele belysningsmodulen på eksamen.","practical":"Kandidaten leser oppgave med bryter, watt, lux og dimmer i én setning og stopper. Hun spør: «Er dette begrep (lx vs lm), styring (dimmer), modulgrense (Ib?), eller rom (lux-behov)?» — første klassifisering avgjør vei. Hun regner ikke Ib umiddelbart. Hun velger ikke høyest watt. Hun åpner ikke DALI-manual. Etter klassifisering følger steg 2–5 i sjekklisten. Montør i felt bruker samme disiplin ved komplekse bestillinger — skille lysbehov fra vern og energi.","exam_trap":"«Regn Ib med en gang» når watt nevnes — modulgrense-feil. «Velg høyest watt» er L1-felle (watt≠lm). DALI-manual for alt som høres «smart». Mange skipper steg 1 og svarer impulsivt — L6 eksisterer nettopp for å stoppe det.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Regn Ib med en gang","reason":"Steg 1 er **ikke** regning. Ib hører til installasjon/vekselstrøm etter klassifisering — mange oppgaver trenger det aldri i belysnings-quiz."},{"option_text":"Velg høyest watt","reason":"Watt er effekt, ikke lysmengde (lm). «Høyest watt» er feil strategi og ikke sjekkliste steg 1 — det er klassisk eksamensfelle."},{"option_text":"Slå opp DALI-manual","reason":"DALI er utenfor ELE3030 belysningspensum. Irrelevant som steg 1 og distraktor i sjekkliste-kontekst."}],"rule":"L6 steg 1: **Klassifiser** — begrep / kilde / rom / styring / feil / modulgrense? Ikke regn først. Ikke høyest watt. Ikke DALI. Deretter K05/K06/K08. Deretter Ib? (peke modul). Eliminer distraktorer. Enheter avgjør: lm, lx, K, lm/W. Blandet stem = sjekkliste — ikke panikk. Eksamen taktikk = L6 kjerne.","exam_strategy":{"look_for":"«**Steg 1**» + «**L6-sjekkliste**» + blandet stem — meta-oppgave om prosess, ikke innholdssvar.","keywords":"«Klassifiser», «begrep/kilde/rom/styring/feil/modulgrense» er ordrett steg 1 fra teori.","traps":"Ib og watt ved blandet ordforråd. DALI for «dimmer»-ord.","elimination":"Steg 1: Les «steg 1» og «sjekkliste». Steg 2: Strikk regning, watt, DALI. Steg 3: Velg klassifisering."},"theory":{"lesson_slug":"belysning/eksamen-feil-belysning","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_BELYSNING_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'belysning/eksamen-feil-belysning/BL40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key belysning/eksamen-feil-belysning/BL40 (BL40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'belysning'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v2
FROM public.questions
WHERE metadata->>'explanation_version' = '2.0.0'
  AND metadata->>'module_slug' = 'belysning';
-- Expected: 40