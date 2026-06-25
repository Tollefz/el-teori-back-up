-- Phase 2 Måling og feilsøking — module + lesson content
-- Run after apply_all.sql / dev_content.sql (learning_goal teoriprove-elektriker must exist)
-- Source: docs/THEORY_MAALING_PHASE2.md v1.0.1 · content_version 1.0.1
-- Regenerate: node scripts/generate_phase2_maaling_seed.mjs

DO $$
DECLARE
  goal_id UUID;
  mod_id UUID;
BEGIN
  SELECT id INTO goal_id FROM public.learning_goals WHERE slug = 'teoriprove-elektriker';
  IF goal_id IS NULL THEN
    RAISE EXCEPTION 'Learning goal not found: teoriprove-elektriker. Run dev_content.sql first.';
  END IF;

  INSERT INTO public.modules (
    learning_goal_id, slug, title, description, sort_order, exam_weight, is_required, is_active, metadata
  ) VALUES (
    goal_id,
    'maaling-feilsoking',
    'Måling og feilsøking',
    'Praktisk multimeter, strømtang, PE-kontinuitet, isolasjonsmåling og systematisk feilsøking — tolking av måleresultater og valg av metode per symptom, utover Phase 1-intro.',
    9,
    0.0900,
    TRUE,
    TRUE,
    '{"phase":2,"competence_refs":["K05"],"content_version":"1.0.1","review_status":"approved"}'::jsonb
  )
  ON CONFLICT (learning_goal_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    sort_order = EXCLUDED.sort_order,
    exam_weight = EXCLUDED.exam_weight,
    is_required = EXCLUDED.is_required,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';

  -- maaling-feilsoking/multimeter-u-i-r
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'multimeter-u-i-r',
    'Multimeter — spenning, strøm og motstand',
    'U/I/R-modus, parallell vs. serie, TN-spenningstolkning og CAT ved tavle.',
    '## Introduksjon

- Måle **spenning (U)**, **strøm (I)** og **motstand (R)** med multimeter — riktig **kobling** og **modus** for hver størrelse
- Skille **parallel måling** (U) og **serie måling** (I) — og konsekvens av feil valg
- Forklare **hvorfor** strømmåling i feil modus er farlig (lav impedans → kortslutning)
- Tolke **AC-måling** i norske 230 V-anlegg — RMS, frekvens 50 Hz
- Vurdere **påvirkning av inngangsimpedans** ved spenningmåling (lastet vs. ulastet kurs)
- Unngå Phase 1-nivå «multimeter finnes» — fokus på **feilsøkingsbruk** i bolig/næring

## Teori

Phase 1 introduserte multimeter som allround-instrument. Phase 2 presiserer **hvordan** du bruker det trygt og riktig når du feilsøker — og **hva** måleresultatet faktisk betyr.

**Tre målemodus — tre ulike koblinger:**

| Størrelse | Kobling | Multimeter i kretsen? | Feil modus → konsekvens |
|-----------|---------|:---------------------:|-------------------------|
| **Spenning U** | **Parallelt** over det du måler | Nei (høy impedans) | Strømmodul → **kortslutning** |
| **Strøm I** | **Serie** — meter i strømveien | Ja (lav impedans) | Spenningsmodul → **åpen krets** / feil verdi |
| **Motstand R** | **Parallelt** — krets **avspent** | Nei | Live måling → **feil/ farlig** |

**Spenning (U) — feilsøkingsperspektiv (TN-C-S):**

Mål **alltid tre kombinasjoner** ved feilsøking i TN: **L–N**, **L–PE** og **N–PE**.

| Målepunkt | Normal verdi (TN) | Betydning |
|-----------|:-----------------:|-----------|
| **L–N** | ≈ **230 V** | Fase til nøytral — forsyning OK |
| **L–PE** | ≈ **230 V** | Fase til jord — PE er koblet til referanse |
| **N–PE** | ≈ **0 V** | Nøytral og jord på samme potensial |

- **Frisk TN:** L–N ≈ L–PE ≈ 230 V · **N–PE ≈ 0 V** — ikke konkluder «OK» uten å sjekke alle tre
- **Forhøyet N–PE** (f.eks. 20–50 V) med normal L–N → mistenk **løs/brudd i nøytral** — flimring, spenningsfall
- **PE-brudd** avdekkes med **kontinuitet PE** (lav Ω, L3) — **ikke** med «L–PE ≈ 0 V» (det er ikke normal TN-indikator)
- **0 V L–N** med utløst vern: forventet — verifiser **avspenning** med spenningsprøver (FSE), ikke bare multimeter alene
- **Spenning under last** kan være lavere enn uten last (spenningsfall) — tolkes sammen med **belastning** (L2)

**Strøm (I) — serie og kapasitet:**

- Multimeter måler strøm **i serie** — kretsen **må brytes** og strømmen føres gjennom meteret
- **Maks strøm** på meter (typisk 10 A på stikk, lavere på μA/mA-gren) — overskridelse **blåser sikring i meter**
- For **høyere belastning** uten seriebrudd: bruk **strømtang** (L2)
- Strømmåling under feilsøking: bekreft **målt I (driftsstrøm)** mot vernmerking **In** og symptomer (overlast vs. kortslutning) — **Ib** = designbelastning (vern-modul)

**Motstand (R) og kontinuitet:**

- **Ω-modus:** avspent krets — måler isolert motstand mellom to punkter
- **Kontinuitet (pip):** rask sjekk av **lav R** — egnet PE-sjekk (L3), ikke erstatning for dokumentert verdi
- **Live Ω-måling** gir meningsløse/feil resultater og kan skade meter/elektronikk

**AC i norske anlegg:**

- Nett: **230 V AC**, **50 Hz**, sinusbølge
- Multimeter viser typisk **effektivverdi (RMS)** for sinus — «230 V» på display er det du regner med i P = U × I
- ⚠️ [VERIFISER: true-RMS vs. average-responding meter ved ikke-sinuslast — relevans for dimmere/elektronikk]

**CAT og målepunkt (kort — se P1 for tabell):**

- Feilsøking i **tavle** = typisk **CAT III** minimum
- Feilsøking i **stikk** = typisk **CAT II**
- Feil CAT ved tavle = personskade, ikke bare «feil tall»

## Forklaring

Feil målemodus er en av de **vanligste årsakene** til både **personskade** og **feil feilsøkingskonklusjon** i felt. Spenning måles parallelt fordi meteret skal **ikke** belaste kretsen. Strøm måles i serie fordi alt strømmen **må** passere gjennom sensoren.

Uten forståelse av **inngangsimpedans** kan montøren tro en kurs er «død» fordi spenningen «forsvinner» under last — i realiteten er det **høy impedans** (løs nøytral, dårlig skrueforbindelse). Regelen om avspenning og spenningsprøver finnes fordi multimeter alene **ikke** beviser at det er trygt å ta på ledere.

**Oppdrag:** Eier melder «ingen strøm på kjøkkenet». Gruppevern **B20 står ut**.

Montørens målerutine:

1. **Visuell sjekk** tavle — vern utløst, ingen synlig skade
2. **Spenning L–N** på kjøkkenstikk: **0 V** — forventet med utløst vern
3. **Slå inn vern** — umiddelbart utløser igjen
4. **Koble fra** alle stikkontakter og lamper (eliminasjon)
5. **Spenning L–N** i tom kurs ved tavle: **230 V** — kabel OK til uttak
6. **Strøm** (tang eller serie): koble til én og én last — finn **defekt vannkoker** med jordfeil

**Feil tilnærming:** Sette multimeter i **A-modus** og «måle spenning» på stikk → **kortslutning** og mulig skade på meter.

**Riktig læring:** Modus og kobling **før** probene treffer — ikke etter.

## Viktige begreper

- Måler **spenning** med meter i **strømmodul**
- Måler **motstand** på **live** kurs
- Tror **0 V** alltid betyr **avspent** — kan være brudd med indusert spenning
- Glemmer at **strømmåling** krever **serie** — og har **strømgrense**
- Forveksler **kontinuitetspip** med full **PE-verifikasjon**
- Måler **L–N** alene og konkluderer «anlegg OK» uten **N–PE** og **PE-kontinuitet**

| Felle | Riktig forståelse |
|-------|-------------------|
| «Multimeter i auto-modus = alltid riktig» | Bekreft **U / A / Ω** før måling |
| «230 V på stikk = trygt å jobbe» | **Avspenning + spenningsprøver** — FSE |
| «Strøm kan måles parallelt som spenning» | Strøm = **serie** — parallelt gir feil/fare |
| «Høy Ω på live kurs = god isolasjon» | Live Ω-måling er **ugyldig** — bruk megger avspent |
| «Spenning faller = vern er for lite» | Kan være **løs forbindelse**, ikke dimensjonering |
| «CAT II er nok overalt» | Tavle = **CAT III** minimum |

## Huskeregler

- **U = parallelt** · **I = serie** · **R = avspent**
- Sjekk **modus og rekkevidde** før probene settes
- **Spenningsprøver** ved avspenning — multimeter er supplement
- **CAT** etter målepunkt — tavle ≠ stikk
- **Noter** målepunkt og verdi — ikke bare «det virker»

## Oppsummering

Multimeter er feilsøkerens **første verktøy** — men bare når modus, kobling og CAT er riktig. På ELE3030 møter du scenarioer der feil modus er distraktor, og der **tolking** av spenning (med/uten last, **L–N / N–PE / L–PE**) avgjør neste steg. Neste leksjon dekker **belastning** uten å bryte kretsen — strømtang.',
    12,
    1,
    TRUE,
    '{"learning_objectives":["Måle spenning (U), strøm (I) og motstand (R) med multimeter — riktig kobling og modus for hver størrelse","Skille parallel måling (U) og serie måling (I) — og konsekvens av feil valg","Forklare hvorfor strømmåling i feil modus er farlig (lav impedans → kortslutning)","Tolke AC-måling i norske 230 V-anlegg — RMS, frekvens 50 Hz","Vurdere påvirkning av inngangsimpedans ved spenningmåling (lastet vs. ulastet kurs)","Unngå Phase 1-nivå «multimeter finnes» — fokus på feilsøkingsbruk i bolig/næring"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maaling-feilsoking/stromtang-belastning
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'stromtang-belastning',
    'Strømtang og belastningsmåling',
    'Non-invasive strømmåling, overlast vs. inrush-mønster, instrumentvalg.',
    '## Introduksjon

- Forklare **prinsippet** for strømtang — magnetfelt rundt **en** strømførende leder
- Måle **belastningsstrøm (målt I / driftsstrøm)** på kurs uten seriebrudd
- Skille **steady-state** strøm og **innledende strømspidser** (inrush) ved tolkning
- Estimere **effekt** fra målt strøm: P ≈ U × I (resistiv last, cos φ ≈ 1)
- Vurdere **målt I** mot **vernmerking (In)** — overlast vs. normal drift
- Unngå Phase 1-nivå «tang finnes» — fokus på **feilsøking av tripping og dimensjonering**

## Teori

Strømtang (clamp meter) måler **AC-strøm** ved å registrere det magnetiske feltet rundt lederen. Den **åpner** ikke kretsen — derfor er den ideell for **belastningskontroll** i drift.

**Grunnregel — kun én leder:**

| Tang om | Resultat |
|---------|----------|
| **Kun L** (eller kun N) | **Riktig** — viser strøm i den lederen |
| **L + N** samtidig | **≈ 0 A** — strømmene kansellerer magnetfeltet |
| **L + N + PE** | **Feil** — meningsløst resultat |

**Typiske feilsøkingsoppgaver:**

| Symptom | Måling | Tolkning |
|---------|--------|----------|
| Vern løser **etter minutter** | **Målt I > In** over tid | **Overlast** — for mye last på kurs |
| Vern løser **umiddelbart** | **Målt I svært høy** kortvarig | **Kortslutning** eller hard feil — ikke overlast |
| «Komfyr fungerer dårlig» | **Målt I nær In**, U **lav** under last | **Løs forbindelse** eller **for liten kurs** |
| Nytt utstyr, tripping | **Målt I** ved oppstart **høy kortvarig** | **Inrush** — vurder B/C/D (vern-modul), ikke bare «for mye strøm» |

**Belastning og effekt (intro):**

For resistiv last i bolig (ovn, vannvarmer, enkel belysning):

```
P ≈ U × I    →    I ≈ P / U
```

Eksempel: **2300 W** ovn på **230 V** → I ≈ **10 A**. På **B16**-kurs: normal drift OK, men **liten margin** — lang drift ved 16 A+ gir termisk utløsning.

**Strømtang vs. multimeter strøm:**

| | Strømtang | Multimeter (serie) |
|---|-----------|-------------------|
| **Kobling** | Klemme rundt **L** | Bryt krets, led strøm gjennom meter |
| **Praktisk** | Rask belastningssjekk | Presis i **lave** strømmer / enkeltpunkt |
| **Grense** | Ofte **200–400 A** avhengig av instrument | Typisk **10 A** (stikk) |

⚠️ [VERIFISER: typiske strømgrenser for undervisningsinstrumenter i læreplan]

**AC-only:** Standard tang måler **AC**. DC-strøm krever tang med DC-funksjon — sjeldent i vanlig boligfeilsøking.

## Forklaring

Overlast er en av de **vanligste årsakene** til at gruppevern løser «uten grunn» — eier har koblet på for mye via skjøteledning, eller kursen er **underdimensjonert** for faktisk bruk. Uten belastningsmåling gjetter montøren «defekt vern» og bytter komponent uten å finne årsak.

Regelen om **kun én leder** i tangen skyldes fysikk: L og N bærer **like store** strømmer i motsatt retning — feltet kanselleres. Feil teknikk gir **0 A** og feilaktig konklusjon «ingen belastning».

**Oppdrag:** Næringslokale — **B32** på kjøkkenkurs løser hver dag kl. 11:30.

Montøren:

1. **Observerer** — løsning ved lunsj, ikke om morgenen
2. **Strømtang** på **L** i tavle kl. 11:00: **28 A** steady-state
3. **In** = 32 A — under nominell, men **nær grense** → termisk utløsning over **minutter–timer**
4. **Inventerer last:** 4 × 2,3 kW varmeplater + kaffemaskin + oppvask — **beregnet Ib ≈ 30 A**
5. **Tiltak:** Fordel last på **to kurser** eller oppgrader kurs etter **Iz ≥ In ≥ Ib** (koordinering — vern-modul)

**Feil konklusjon:** «B32 er defekt» → bytte vern → samme problem neste uke.

## Viktige begreper

- Klemmer tang rundt **kabel** (L+N) → **0 A** → tror kursen er tom
- Måler strøm og **glemmer spenning** — full bilde krever begge ved spenningsfall
- Tror **kortvarig høy strøm** ved oppstart = overlast (kan være **inrush**)
- Sammenligner **målt I** med **Iz** uten å kjenne **In** — forveksler vern og kabel
- Bruker tang som **bevis for jordfeil** — jordfeil krever **RCD/isolasjon/PE** (L3/L4)

| Felle | Riktig forståelse |
|-------|-------------------|
| «Tang rundt hele kabelen» | Kun **én strømførende leder** |
| «28 A på B32 = OK alltid» | **28 A nær In** over tid → **termisk** utløsning |
| «Strøm høy = kortslutning» | **Varig** høy = overlast · **kortvarig ekstrem** = kortslutning |
| «Tang erstatter multimeter» | Tang = **I** · multimeter = **U, R, kontinuitet** |
| «DC-kompressor med AC-tang» | Standard tang = **AC** — sjekk instrument |

## Huskeregler

- Tang = **kun L** (eller N alene — sjelden behov)
- **Målt I vs. In** — langvarig målt I > In → overlast
- Kombiner **I + U** ved «merkelig» drift
- **Inrush** er kort — ikke forveksle med overlast
- Dokumenter **målepunkt og tid** (lastprofil)

## Oppsummering

Strømtang gir **belastningsbildet** uten å bryte kursen — avgjørende for overlast-feilsøking i bolig og næring. På ELE3030 møter du scenarioer med tripping «på tidspunkt» og distraktorer om feil tangteknikk. Neste leksjon: **PE-kontinuitet** — lav motstand, ikke belastning.',
    12,
    2,
    TRUE,
    '{"learning_objectives":["Forklare prinsippet for strømtang — magnetfelt rundt en strømførende leder","Måle belastningsstrøm (målt I / driftsstrøm) på kurs uten seriebrudd","Skille steady-state strøm og innledende strømspidser (inrush) ved tolkning","Estimere effekt fra målt strøm: P ≈ U × I (resistiv last, cos φ ≈ 1)","Vurdere målt I mot vernmerking (In) — overlast vs. normal drift","Unngå Phase 1-nivå «tang finnes» — fokus på feilsøking av tripping og dimensjonering"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maaling-feilsoking/kontinuitet-pe
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'kontinuitet-pe',
    'Kontinuitetsmåling og PE-kontroll',
    'PE-kontinuitet lav Ω, utjevning våtrom, dokumentasjon etter FEL § 12.',
    '## Introduksjon

- Skille **kontinuitet** (lav R) og **isolasjon** (høy R) — motsatte krav
- Måle **PE-kontinuitet** fra utstyr/stikk til PE-fordeling — avspent krets
- Tolke **lav motstand** som «forbindelsen finnes» — og **høy** som brudd/feil
- Forklare **hvorfor** brutt PE gir farlige symptomer uten at RCD alltid utløser
- Vurdere **når** multimeter-kontinuitet er nok vs. når **loop-tester** kreves (referanse — ikke Zs-regning)
- Unngå Phase 1-nivå «PE er grøn/gul» — fokus på **måling og feilsøking**

## Teori

Phase 1 introduserte at PE skal være kontinuerlig. Phase 2 bruker **måling** aktivt: bekrefte at beskyttelsesleder faktisk **forbinder** utstyr med jordingspunkt.

**Kontinuitet vs. isolasjon:**

| | Kontinuitet (PE) | Isolasjon |
|---|------------------|-----------|
| **Forventet R** | **Svært lav** (≈ 0 Ω) | **Svært høy** (MΩ) |
| **Instrument** | Multimeter Ω / pip | Megger |
| **Krets** | **Avspent** | **Avspent** |
| **Feil funnet** | Brudd, løs klemme | Lekkasje, fukt, skade |
| **Konsekvens** | Indirekte berøring, vern utløser ikke | Jordfeil, RCD, brann |

**Typisk PE-kontinuitet — feilsøking:**

1. Kurs **av**, **låst**, **spenningsprøver**
2. Multimeter: **Ω-modus** eller **kontinuitet**
3. Mål **PE-pinne stikk** → **PE-skinne / PE-klemme tavle**
4. Resultat: **<< 1 Ω** typisk OK ⚠️ [VERIFISER: maks R_PE ved verifikasjon i NEK 400-6]
5. **Dokumenter numerisk verdi** — pip alene er ikke nok i protokoll

**Potentialutjevning (kort — se jording-modul for teori):**

- I **våtrom** måles kontinuitet til **utjevningsklemmer** (rør, kummer, armatur)
- Feilsøking: «prikk» på vaskemaskin → sjekk **PE stikk** og **utjevning** i rommet
- Phase 2 måling: **bekreft forbindelse** — ikke gjenta full utjevningsteori

**Brutt PE — symptomer og måling:**

| Observasjon | Måling | Konsekvens |
|-------------|--------|------------|
| «Prikk» på kapsling | PE brutt → høy R til tavle | Kapsling kan bli spenningssatt ved feil |
| RCD utløser **ikke**, kapsling «levende» | **Høy R PE** (kontinuitet) | PE brudd — **livsfare** — ikke RCD-alene |
| Vern utløser ved jordfeil **ikke** | PE brudd → ingen feilstrømvei | MCB alene fanger ikke alle feiltyper |

**Multimeter vs. loop-tester:**

| Metode | Måler | Bruk i denne modulen |
|--------|-------|----------------------|
| **Multimeter kontinuitet** | R mellom to PE-punkter | **Feilsøking** brudd, løs klemme |
| **Loop impedance (Zs)** | Total feilsløkke | **Verifikasjon** utkobling — jording-modul + P1 `jordingsmotstand` |

Phase 2 **maaling-feilsoking** fokuserer på **kontinuitet som feilsøkingsverktøy** — ikke Zs-beregning eller TN/TT-teori.

## Forklaring

PE er **ikke synlig** i normal drift — den skal aldri føre strøm. Brudd oppdages ofte først ved **ulykke** eller **merkelig symptom**. Kontinuitetsmåling er den **enkleste** måten å bevise at beskyttelsesleder **faktisk går hele veien** fra stikk til tavle.

At **lav R** kreves (ikke «pip er nok»), skyldes at vern og RCD trenger **lavimpedans vei** for feilstrøm. Høy motstand i PE = **høy impedans feilbane** — utkobling uteblir eller blir for sen.

**Oppdrag:** Leilighet — beboer kjenner **svak støt** på vaskemaskin. RCD har **ikke** løst ut.

Montøren:

1. **Visuell:** Stikk ser OK ut — ingen brent merking
2. **Avspenning** — lås og spenningsprøver
3. **PE-kontinuitet** stikk → PE tavle: **8 Ω** (skal være **<< 1 Ω**)
4. **Finn brudd:** Løs **PE-klemme** i stikkontakt bak skap
5. **Reparer** — ny måling **0,2 Ω** — dokumenter
6. **Funksjonstest** RCD og visuell inspeksjon

**Merk:** Live **L–PE-spenning** alene er **ikke** standard PE-diagnose — **kontinuitet** og ev. **megger L–PE (avspent)** er primærmetode.

**Feil:** «RCD er defekt» — bytte RCD uten PE-sjekk.

## Viktige begreper

- Forveksler **kontinuitet** og **isolasjon**
- Tror **høy Ω på PE** er «god isolasjon»
- Måler PE **live**
- Bruker **megger 500 V** som «rask PE-test» uten metodeforståelse
- Tror **RCD = PE er OK**
- Glemmer **utjevning** i våtrom ved «prikk»-scenario

| Felle | Riktig forståelse |
|-------|-------------------|
| «PE kan ha 10 Ω» | PE skal ha **svært lav** R |
| «Kontinuitet = isolasjon» | **Motsatt** krav — lav vs. høy |
| «Pip = dokumentert OK» | Noter **verdi** i protokoll |
| «Kontinuitet = Zs» | Kontinuitet = **uavbrutt PE** · Zs = **total løkke** (annen modul) |
| «RCD testknapp = PE OK» | Testknapp = **RCD-funksjon** — ikke PE-kontinuitet |

## Huskeregler

- PE = **lav R** · isolasjon = **høy R**
- **Avspent, låst, verifisert**
- Mål **PE punkt-til-punkt** — stikk → tavle
- Våtrom: inkluder **utjevningspunkter**
- Brudd i PE → **reparer før idriftsett**

## Oppsummering

Kontinuitetsmåling bekrefter at **beskyttelsesleder virker** — grunnleggende for all jordfeilbeskyttelse. På ELE3030 møter du «prikk»-scenarioer og distraktorer som forveksler PE, RCD og isolasjon. Neste leksjon: **isolasjonsmåling** når feilen er **lekkasje**, ikke brudd.',
    12,
    3,
    TRUE,
    '{"learning_objectives":["Skille kontinuitet (lav R) og isolasjon (høy R) — motsatte krav","Måle PE-kontinuitet fra utstyr/stikk til PE-fordeling — avspent krets","Tolke lav motstand som «forbindelsen finnes» — og høy som brudd/feil","Forklare hvorfor brutt PE gir farlige symptomer uten at RCD alltid utløser","Vurdere når multimeter-kontinuitet er nok vs. når loop-tester kreves (referanse — ikke Zs-regning)","Unngå Phase 1-nivå «PE er grøn/gul» — fokus på måling og feilsøking"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maaling-feilsoking/isolasjon-feilsoking
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'isolasjon-feilsoking',
    'Isolasjonsmåling og feilsøking',
    'Megger L–N/L–PE/N–PE, fukt/feil utendørs, eliminasjon ved RCD-tripping.',
    '## Introduksjon

- Bruke **isolasjonsmåling (megger)** som **feilsøkingsverktøy** — ikke bare ved ny installasjon
- Gjennomføre måling **sikkert**: avspent, frakoblet elektronikk, riktig testspenning
- Måle **L–N, L–PE, N–PE** og tolke **MΩ** mot minimumskrav
- Koble **lav isolasjon** til sannsynlige årsaker: fukt, kabelskade, defekt utstyr
- Skille **isolasjonsfeil** (lekkasje) og **PE-brudd** (kontinuitet) i symptomdiagnose
- Unngå Phase 1-nivå «megger finnes» — fokus på **feilsøking og tolking**

## Teori

Phase 1 ga full prosedyre for isolasjonsmåling ved verifikasjon (`maleteknikk/isolasjonsmotstand`). Phase 2 bruker megger **aktivt i feilsøking** — når RCD trippes, når det lufter brent, eller når verifikasjon **ikke består**. **Her fokuserer vi på tolking og eliminasjon** — ikke repetisjon av P1-steg for steg.

**Isolasjonsmotstand** måler hvor godt ledere er **adskilt** — lav MΩ = strøm «lekker» over isolasjonen.

**Feilsøkingsprosedyre (kort — detaljer jf. Phase 1):**

1. **Identifiser symptom** — RCD, lukt, varmgang, feil ved fukt
2. **Avspenning** — lås, spenningsprøver · frakoble elektronikk
3. **Eliminer** — del kurs / koble fra utstyr for å lokalisere
4. **Megger** (500 V DC lavspenning) ⚠️ [VERIFISER: testspenning etter NEK/produsent] — mål **L–N, L–PE, N–PE**
5. **Tolke MΩ** mot krav og **sammenligne** med tidligere målinger

**Typiske minimumskrav:**

| Kontekst | Typisk krav |
|----------|-------------|
| Ny/endret anlegg | Ofte **≥ 1 MΩ** absolutt minimum ⚠️ [VERIFISER: NEK 400-6] |
| Feilsøking | **Under 1 MΩ** → feilsøk — **under 0,5 MΩ** → alvorlig |
| «Gråsone» 0,5–1 MΩ | Fukt, aldring — tørk, reparer, mål på nytt |

⚠️ **Quiz/eksamen:** Minimum **MΩ** oppgis alltid **i oppgaveteksten** — kandidaten skal ikke memorere 1 MΩ uten kontekst (anleggstype, testspenning).

**Symptom → isolasjon:**

| Symptom | Sannsynlig isolasjonsfunn | Retning |
|---------|---------------------------|---------|
| RCD utløser ved regn | Lav **L–PE** i utett boks | Fukt, tettning |
| Vern + RCD utløser | Lav **L–N** eller **L–PE** | Kortslutning/lekkasje |
| Intermittent tripping | Isolasjon **avhengig av fukt** | Varme/kondens, utett kabel |
| Nytt arbeid feiler test | Lav på **én kombinasjon** | Feil i **siste endring** |

**Eliminasjon med megger:**

- Mål ved **tavle** med alle uttak frakoblet → god isolasjon = feil i **tilkoblet utstyr**
- Mål **seksjon for seksjon** — halver kretsen til lav MΩ lokalisert
- **Ikke** idriftsett med **< minimum** — reparer først

**Megger vs. multimeter:**

| | Multimeter Ω | Megger |
|---|--------------|--------|
| Testspenning | Lav (batteri) | **Høy** (f.eks. 500 V DC) |
| Oppdager | Brudd, kort krets | **Svak isolasjon**, fukt |
| Live | **Nei** | **Nei** |

## Forklaring

Svak isolasjon er **gradvis** — den starter ofte med fukt eller mikroskopisk skade og ender med **jordfeil** eller **brann**. Megger med **høy testspenning** avslører svakheter som multimeter **ikke** ser.

Regelen om **frakobling av elektronikk** finnes fordi testspenning **ødelegger** sensitive komponenter — feilsøking som «brenner» TV-en er erstatningsansvar, ikke fag.

At **alle tre kombinasjoner** måles, skyldes at feil kan sitte **mellom** ulike lederpar — kun L–N gir ufullstendig bilde.

**Oppdrag:** Rekkehus — **RCD 30 mA** utløser hver gang det regner. Inne er det tørt.

Montøren:

1. **Symptom:** Fukt-avhengig → **utett utendørs belysning** mistenkt
2. **Avspenning** utelys-kurs
3. **Megger** ved tavle: **L–PE = 0,4 MΩ** (under 1 MΩ) — **L–N = 15 MΩ** OK
4. **Inspeksjon:** **Vanntett boks** på terrasse — kondens og korrosion
5. **Reparer** boks og kobling — tørk
6. **Ny måling:** **L–PE = 50 MΩ** — dokumenter
7. **RCD-funksjonstest** — idriftsett

**Feil:** Reset RCD og «se om det holder» uten måling.

## Viktige begreper

- Megger på **live** kurs eller med **elektronikk** tilkoblet
- Måler **bare L–N** — glemmer **L–PE** og **N–PE**
- Tror **0,3 MΩ** er «bra nok for gammelt anlegg»
- Forveksler **isolasjon** og **kontinuitet**
- Bruker **multimeter** som erstatning for megger ved verifikasjon
- **Idriftsetter** uten reparasjon etter under minimum

| Felle | Riktig forståelse |
|-------|-------------------|
| «Multimeter ohms = megger» | Megger = **høy testspenning** — finner svak isolasjon |
| «1 MΩ er dårlig isolasjon» | 1 MΩ er ofte **minimumskrav** — ikke målverdi |
| «Høy MΩ = jordfeil» | **Lav** MΩ = dårlig isolasjon / lekkasje |
| «Megger på live for rask sjekk» | **Farlig og feil** |
| «Bare L–N under feilsøk» | Mål **alle kombinasjoner** |
| «Lav isolasjon = bytt RCD» | Finn **lekkasje** — RCD er symptom, ikke årsak |

## Huskeregler

- **Avspent · låst · elektronikk frakoblet**
- Mål **L–N, L–PE, N–PE**
- **Lav MΩ** → feilsøk fukt/skade — ikke reset og håp
- Megger ≠ multimeter
- Dokumenter **testspenning, temperatur, resultat**

## Oppsummering

Isolasjonsmåling avslører **lekkasje og svak isolasjon** som multimeter og visuell sjekk ikke finner. På ELE3030 møter du RCD- og fukt-scenarioer med distraktorer om testspenning og tolking. Neste leksjon binder **alle målemetoder** inn i **systematisk feilsøking**.',
    12,
    4,
    TRUE,
    '{"learning_objectives":["Bruke isolasjonsmåling (megger) som feilsøkingsverktøy — ikke bare ved ny installasjon","Gjennomføre måling sikkert: avspent, frakoblet elektronikk, riktig testspenning","Måle L–N, L–PE, N–PE og tolke MΩ mot minimumskrav","Koble lav isolasjon til sannsynlige årsaker: fukt, kabelskade, defekt utstyr","Skille isolasjonsfeil (lekkasje) og PE-brudd (kontinuitet) i symptomdiagnose","Unngå Phase 1-nivå «megger finnes» — fokus på feilsøking og tolking"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maaling-feilsoking/systematisk-feilsoking
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'systematisk-feilsoking',
    'Systematisk feilsøking',
    'Symptom vs. årsak, halvering, tavle/enlinjeskjema og riktig første målevalg.',
    '## Introduksjon

- Anvende **strukturert feilsøkingsmetode** — ikke gjetting eller «trial and error»
- Koble **symptom** → **hypotese** → **måling** → **konklusjon** → **tiltak**
- Velge **riktig målemetode** for gitt symptom (U, I, kontinuitet, isolasjon)
- Bruke **eliminasjon** og **halvering** av krets for å lokalisere feil
- Dokumentere funn og **verifisere etter reparasjon** (FEL § 12)
- Unngå Phase 1-nivå generell liste — fokus på **målevalg** og **bolig/næring-scenario**

## Teori

Phase 1 introduserte 7-stegs modell for feilsøking (`feilsoking-grunnleggende`). Phase 2 **legger til målevalg-kolonnen** — integrerer instrumentene fra L1–L4 i en helhetlig fremgang. Dette er det sensor tester som **K05-utførelse**: riktig metode, riktig tidspunkt, riktig konklusjon. **Quiz skal teste målevalg og rekkefølge** — ikke «list opp 8 steg» fra P1.

**Systematisk modell (måling-integrert):**

```
1. Informasjon    — symptom, tidspunkt, endringer, hvem berørte
2. Sikkerhet      — risiko, PPE, avspenning ved inngrep (FSE)
3. Observasjon    — tavle, vern, lukt, skade, skjema
4. Hypotese       — rangér sannsynlige årsaker (top 2–3)
5. Måling         — velg instrument og punkt (L1–L4)
6. Konklusjon     — bekreft/avkreft hypoteser
7. Reparasjon     — rett feil, ikke bare symptom
8. Verifikasjon   — mål/test på nytt, dokumenter (§ 12)
```

**Symptom → første målevalg:**

| Symptom | Første sjekk | Typisk måling | Hypotese-retning |
|---------|--------------|---------------|------------------|
| **Ingen strøm** | Tavle — vern status | **U** L–N ved tavle/uttak | Utløst vern, brudd |
| **Vern løser ved belastning** | Last på kurs | **I** (tang) vs. **In** | Overlast |
| **Vern løser umiddelbart** | Visuell + isolasjon | **Megger**, **U** | Kortslutning, jordfeil |
| **RCD utløser** | Eliminer utstyr | **Megger L–PE**, **PE-kontinuitet** | Jordfeil, fukt, brutt PE |
| **Spenningsfall / flimring** | Under last | **U + I** | Løs N, løs klemme, overlast |
| **Prikk på kapsling** | PE | **Kontinuitet PE** → ev. **megger L–PE (avspent)** | Brutt PE, jordfeil |

**Eliminasjon — halvering:**

- **RCD trippes:** koble fra **halvparten** av kurser — trippes fortsatt? → feil i **tilkoblet** del
- **Isolasjon lav:** mål ved tavle med uttak frakoblet → feil i **fast installasjon** vs. **utstyr**
- **Overlast:** koble fra halvparten av last — tripping opphører? → lastproblem bekreftet

**Skjema som verktøy:**

- **Enlinjeskjema** viser **vern-hierarki** — start feilsøking der **symptomet** sitter (lokal kurs vs. hele tavle)
- Phase 2 **kretsskjemaer**-modul gir symboler — her brukes skjema til **å velge målepunkt**
- **Ikke** start på bad-RCD når **hele boligen** mister strøm — feil nivå (referanse vern-modul uten selektivitetsdybde)

**Etter reparasjon — FEL § 12:**

- **Relevante målinger** på nytt — isolasjon, kontinuitet, funksjon
- **RCD testknapp** + vernutløsning der aktuelt
- **Dokumenter** — eier/ansvarlig skal vite at anlegget er **verifisert**

## Forklaring

Ustrukturert feilsøking gir **dyre feil** — byttet vern, ny RCD, «ny kabel» — uten å finne årsak. Systematikk sparer tid og **reduserer risiko** fordi montøren **planlegger måling** før inngrep, ikke etter.

Eliminasjon finnes fordi komplekse kurser har **mange mulige feilpunkt** — halvering finner feilen i **færre steg enn tilfeldig prøving**.

Verifikasjon etter reparasjon (§ 12) sikrer at **reparasjonen faktisk løste problemet** — og at ingen **ny feil** ble introdusert.

**Oppdrag:** Næringsbygg — **hele kontorfløy** mister strøm kl. 08:00. **Kantine** har strøm.

Montørens systematikk:

1. **Info:** Startet i dag — ingen arbeid i helgen
2. **Observasjon tavle:** **Hovedvern / felles RCD** utløst — kantine på **egen kurs**
3. **Hypotese:** Feil **felles for kontor** — ikke enkelt kontor
4. **Måling U:** Ingen spenning på kontor-skinner — bekreftet
5. **Reset hoved** → utløser **umiddelbart** → **hard feil**, ikke overlast
6. **Eliminasjon:** Koble fra **gruppeverns utganger** én og én — finn **B25 kontor-sone 2** som gir utløsning
7. **Megger** på den kursen: **L–PE = 0,2 MΩ** — jordfeil i **ny kabel** trukket fredag (fukt i klemme)
8. **Reparer** — **megger på nytt** OK — **dokumenter** § 12

**Feil:** Feilsøke **hvert enkelt kontorrom** uten å starte ved **tavle og skjema**.

## Viktige begreper

- **Bytter komponent** uten å finne årsak
- **Reset RCD** uten feilsøk — «kanskje det holder»
- **Ingen avspenning** før inngrep
- Velger **feil målemetode** for symptom (tang ved jordfeil uten isolasjon)
- **Gjetter** i stedet for eliminasjon
- Glemmer **verifikasjon etter reparasjon**
- Feilsøker **feil nivå** i vernhierarki

| Felle | Riktig forståelse |
|-------|-------------------|
| «Nytt vern fikser alt» | Finn **årsak** — mål først |
| «RCD er defekt» | Ofte **jordfeil** på kurs — megger/PE |
| «0 V = avspent» | Verifiser med **spenningsprøver** |
| «Feilsøk live er raskere» | **Avspenning** er hovedregel |
| «Symptom = årsak» | «Ingen strøm» kan være **utløst vern** — hvorfor? |
| «Måle alt tilfeldig» | **Hypotese** styrer målevalg |

## Huskeregler

- **Symptom ≠ årsak**
- **Hypotese → måling → konklusjon**
- **Eliminer** halvparten om gangen
- **Riktig instrument** for feiltypen (L1–L4)
- **Reparer → mål på nytt → dokumenter**

## Oppsummering

Systematisk feilsøking er **planlagt måling** — ikke tilfeldig prøving. På ELE3030 møter du «hva gjør du først?»-oppgaver der riktig **målevalg** og **rekkefølge** avgjør. L6 samler **målefeil** og **eksamensfeller** på tvers av hele modulen.',
    10,
    5,
    TRUE,
    '{"learning_objectives":["Anvende strukturert feilsøkingsmetode — ikke gjetting eller «trial and error»","Koble symptom → hypotese → måling → konklusjon → tiltak","Velge riktig målemetode for gitt symptom (U, I, kontinuitet, isolasjon)","Bruke eliminasjon og halvering av krets for å lokalisere feil","Dokumentere funn og verifisere etter reparasjon (FEL § 12)","Unngå Phase 1-nivå generell liste — fokus på målevalg og bolig/næring-scenario"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maaling-feilsoking/malefeil-eksamen
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'malefeil-eksamen',
    'Målefeil og eksamensfeller',
    'Typiske målefeil, modulgrense, fantomspenning og 5-stegs sjekkliste på eksamen.',
    '## Introduksjon

- Identifisere **typiske målefeil** som gir **feil konklusjon** eller **personskade**
- Gjenkjenne **eksamensdistraktorer** om instrument, modus, rekkefølge og tolking
- Anvende **sjekkliste** før og etter måling under tidspress
- Skille denne modulens tema fra **NEK tabell**, **Zs/jording** og **vern/selektivitet**
- Integrere **L1–L5** i sammensatte ELE3030-scenarioer

## Teori

L6 er **integrasjon og eksamensforberedelse** — ikke ny teori, men **gjenkjenningsmønstre** for feil som sensor bruker om igjen.

**Top 10 målefeil i felt og på eksamen:**

| # | Feil | Konsekvens | Riktig |
|---|------|------------|--------|
| 1 | **Strømmodul på spenning** | Kortslutning, skade | **U-modus**, parallelt |
| 2 | **Tang rundt L+N** | 0 A — «ingen last» | Kun **L** |
| 3 | **Live megger** | Skade, dødsfall | **Avspent**, låst |
| 4 | **0 V = avspent** uten prøver | Sjokk | **Spenningsprøver** |
| 5 | **Kontinuitetspip uten verdi** | Ingen dokumentasjon | Noter **Ω** |
| 6 | **Multimeter Ω på live** | Feil/meningsløst | **Avspent** |
| 7 | **Feil CAT** ved tavle | Instrumentødeleggelse | **CAT III** |
| 8 | **Reset uten feilsøk** | Gjentatt tripping | Finn **årsak** |
| 9 | **Bare L–N spenning** | Misser PE/nøytral-feil | Mål **L–N, N–PE** + **PE-kontinuitet** |
| 10 | **Bytte RCD/vern uten måling** | Symptombehandling | **Megger/PE/I** |

**Fantomspenning og villedende U-måling:**

- **Åpen nøytral** med kapasitiv kobling kan vise **«spenning»** på L–N uten fungerende krets — **ingen last** eller **merkelig** oppførsel under belastning
- **Indusert spenning** på inaktiv kabel lagt parallelt med aktiv — **lav strømkapasitet**, forsvinner når kabel kortsluttes ⚠️ [VERIFISER: pedagogisk forenkling]
- **Tolkning:** Spenning alene ≠ «kurs OK» — test under **liten last** eller mål **strøm** der relevant

**Sammensatte scenarioer — målevalg:**

| Scenario | Feil svar (distraktor) | Riktig første steg |
|----------|------------------------|-------------------|
| RCD trippes ved vaskemaskin | Bytt RCD | **Megger/PE** på kurs + maskin |
| B16 løser kl. 18 hver dag | Bytt til B25 | **Strømtang** — overlast? |
| «Prikk» på ovn | Sjekk isolasjon først | **PE-kontinuitet** → ev. **megger L–PE** |
| 0,8 MΩ ved sluttkontroll | Godkjenn «nær nok» | **Feilsøk** — under oppgitt minimum ⚠️ [VERIFISER: krav oppgis i oppgavetekst] |
| Hele huset mørkt | Feilsøk bad-RCD | Start **hoved/tavle** — skjema |

**5-stegs målesjekkliste (eksamensdag):**

1. **Hva** er symptom? → **Hvilken feiltype?**
2. **Hvilket instrument?** (U / I / Ω / megger / tang)
3. **Sikker?** (CAT, avspenning, PPE)
4. **Mål og noter** — punkt, verdi, modus
5. **Konkluder og verifiser** etter tiltak

**Modulgrenser — ikke forveksle:**

| Tema | Denne modulen | Annen modul |
|------|---------------|-------------|
| **Målemetode og feilsøking** | ✅ | — |
| **Iz tabelloppslag** | ❌ | `nek-400-normer` |
| **Zs, TN/TT, jordelektrode** | ❌ (referanse) | `jording-potentialutjevning` |
| **B/C/D, selektivitet, In/Iz/Ib** | ❌ (referanse) | `vern-selektivitet` |
| **Instrumentkatalog, CAT-tabell** | ❌ (referanse) | Phase 1 `maleinstrumenter` |

## Forklaring

Eksamen tester **om du stopper og tenker** — ikke om du har memorert tall. Målefeil er **farlige** fordi de gir **falsk trygghet**: «0 V» uten prøver, «pip» uten verdi, «0 A» med feil tang.

Sjekkliste finnes fordi **tidspress** på prøven får kandidater til å hoppe over **sikkerhet og modus** — akkurat det sensor straffer hardest.

**Eksamensscenario (sammensatt):** Montøren har byttet stikkontakt i bad. Eier melder **RCD utløser** ved bruk av hårføner. Montøren sier: «Jeg målte 230 V på stikk — alt er OK.»

**Sensor forventer:**

1. **230 V L–N** beviser **ikke** korrekt PE eller isolasjon
2. **Riktig:** Avspenning → **PE-kontinuitet** stikk–tavle → **megger L–PE** → sjekk **N/PE ikke byttet** i stikk
3. **Typisk feil:** **L/N byttet** eller **PE på N-klemme** etter feilmontering
4. **Etter reparasjon:** Ny **isolasjon + RCD-test** — **FEL § 12**

Montøren som kun viser spenning **feiler** både faglig og på sensor.

## Viktige begreper

- Velger **dimensjonering/vern** når oppgaven er **måling/feilsøking**
- Velger **Zs-beregning** når oppgaven er **kontinuitet/isolasjon**
- Tror **testknapp** dekker **full verifikasjon**
- **Glemmer dokumentasjon** som del av riktig svar
- Lar **absurde distraktorer** stå (megger på live, tang på PE for strøm)
- Svarer **«måle alt»** uten prioritering

| Felle | Riktig forståelse |
|-------|-------------------|
| «230 V = ferdig verifisert» | Verifikasjon = **flere** målinger + funksjon |
| «Megger på live sparer tid» | **Farlig og ugyldig** |
| «Tang på PE for jordfeilstrøm» | Jordfeil → **megger/RCD**, ikke tang på PE |
| «1 MΩ er dårlig» | Ofte **minimum** — kontekst avgjør |
| «Internkontroll = ingen måling» | **Måling** er del av verifikasjon |
| «Feilsøking = bytte deler» | **Mål → finn årsak → reparer** |

## Oppsummering

L6 er **integrasjon** — eksamen blander måling, symptomer og sikkerhet i **ett montør-scenario**. Modulen gir **gjenkjenningsmønstre** og **sjekkliste**, ikke alle tall i hodet. Gå tilbake til L1–L5 for detaljer; på prøven vinner **systematisk eliminering** av distraktorer og **riktig første måling**.',
    10,
    6,
    TRUE,
    '{"learning_objectives":["Identifisere typiske målefeil som gir feil konklusjon eller personskade","Gjenkjenne eksamensdistraktorer om instrument, modus, rekkefølge og tolking","Anvende sjekkliste før og etter måling under tidspress","Skille denne modulens tema fra NEK tabell, Zs/jording og vern/selektivitet","Integrere L1–L5 i sammensatte ELE3030-scenarioer"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

END $$;

-- Verification
SELECT slug, title FROM public.modules WHERE slug = 'maaling-feilsoking';

SELECT l.slug, l.title, l.estimated_minutes,
       (l.metadata->>'content_version') AS content_version
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'maaling-feilsoking'
ORDER BY l.sort_order;

SELECT COUNT(*) AS maaling_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'maaling-feilsoking';
-- Expected: 6