-- Phase 1 lesson content (MVP-1)
-- Run after dev_content.sql in Supabase SQL Editor
-- Fills: lessons.content, lessons.summary, metadata.learning_objectives

DO $$
DECLARE
  mod_id UUID;
BEGIN
  -- Module: Grunnleggende elektrisitet
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: grunnleggende-elektrisitet. Run dev_content.sql first.';
  END IF;
  DELETE FROM public.questions WHERE lesson_id IN (
    SELECT id FROM public.lessons WHERE module_id = mod_id AND slug IN ('intro')
  );
  DELETE FROM public.lessons WHERE module_id = mod_id AND slug IN ('intro');
  -- Module: Sikkerhet
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'sikkerhet';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: sikkerhet. Run dev_content.sql first.';
  END IF;
  DELETE FROM public.questions WHERE lesson_id IN (
    SELECT id FROM public.lessons WHERE module_id = mod_id AND slug IN ('ppe')
  );
  DELETE FROM public.lessons WHERE module_id = mod_id AND slug IN ('ppe');
  -- Module: FEL og forskrifter
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'fel-forskrifter';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: fel-forskrifter. Run dev_content.sql first.';
  END IF;
  -- Module: Måleteknikk
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'maleteknikk';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: maleteknikk. Run dev_content.sql first.';
  END IF;
  -- Module: Fordeling og installasjon
  SELECT id INTO mod_id FROM public.modules WHERE slug = 'installasjon';
  IF mod_id IS NULL THEN
    RAISE EXCEPTION 'Module not found: installasjon. Run dev_content.sql first.';
  END IF;

  -- grunnleggende-elektrisitet/elektriske-storrelser
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet'),
    'elektriske-storrelser',
    'Elektriske størrelser og enheter',
    'Grunnleggende begreper: spenning, strøm, motstand og effekt med riktige enheter.',
    '## Introduksjon

All elektrofaglig forståelse bygger på fire grunnleggende størrelser: spenning, strøm, motstand og effekt. Som elektriker møter du disse daglig — i beregninger, på målerinstrumenter, i kabelmerking og på tegninger. Denne leksjonen gir deg begrepene og enhetene du trenger før du kan regne på kretser og dimensjonere installasjoner.

## Teori

**Spenning (U)** er «trykket» som driver strømmen gjennom en krets. Enheten er **volt (V)**. I norske boliganlegg er normal nettspenning **230 V** (fase–nøytral) og **400 V** (fase–fase) vekselstrøm.

**Strøm (I)** er mengden ladning som flyter per tidsenhet gjennom lederen. Enheten er **ampere (A)**. Strømmen avgjør hvor varm en kabel blir og hvor stort vern som trengs.

**Motstand (R)** er motstanden mot strømgjennomgang i en krets eller komponent. Enheten er **ohm (Ω)**. Ledere har lav motstand; isolasjon har svært høy motstand.

**Effekt (P)** er hvor raskt energi omsettes. Enheten er **watt (W)**. En varmekolbe på 2000 W omsetter 2000 joule per sekund.

**Likestrøm (DC)** har strøm i én retning (f.eks. batteri). **Vekselstrøm (AC)** skifter retning — dette er det norske fordelingsnettet leverer.

## Forklaring

Tenk på en vanlig vannslange: spenning er vanntrykket, strøm er vannmengden som renner, motstand er hvor trang slangen er, og effekt er hvor hardt vannet treffer. Uten tilstrekkelig spenning flyter det lite strøm; med lav motstand flyter det mer strøm ved samme spenning.

I praksis må du alltid sjekke enheter. 230 V og 10 A gir **ikke** 2300 W uten videre — du må bruke P = U × I (introduksjon; utdypes i neste leksjoner).

## Viktige begreper

| Begrep | Symbol | Enhet |
|--------|--------|-------|
| Spenning | U | V (volt) |
| Strøm | I | A (ampere) |
| Motstand | R | Ω (ohm) |
| Effekt | P | W (watt) |
| Likestrøm | DC | — |
| Vekselstrøm | AC | — |

## Huskeregler

- Bruk alltid riktig enhet — ikke bland V og A.
- Nettspenning i Norge er vekselstrøm (AC), typisk 230/400 V.
- Høy strøm + liten kabel = fare for overoppheting.
- Effekt forteller hvor «kraftig» en belastning er — viktig for dimensjonering.',
    10,
    1,
    TRUE,
    '{"learning_objectives":["Navngi de fire grunnleggende elektriske størrelsene","Bruke riktige enheter (V, A, Ω, W)","Forklare hva spenning og strøm betyr i praksis","Skille mellom likestrøm (DC) og vekselstrøm (AC) på oversiktsnivå"],"competence_refs":["foundation"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- grunnleggende-elektrisitet/ohms-lov
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet'),
    'ohms-lov',
    'Ohms lov',
    'Sammenhengen mellom spenning, strøm og motstand — grunnleggende beregninger.',
    '## Introduksjon

Ohms lov er den viktigste regelen for å forstå sammenhengen mellom spenning, strøm og motstand. Du bruker den ved feilsøking, verifisering og enkle beregninger — og den dukker opp på nesten hver teoriprøve.

## Teori

Ohms lov sier at spenning er produktet av strøm og motstand:

**U = I × R**

Derfra får du:

- **I = U / R** (finn strøm)
- **R = U / I** (finn motstand)

Loven gjelder for **lineære** motstander ved stabil temperatur. I praksis er den svært nyttig for kobberledere, varmeelementer og enkle kretser.

**Eksempel:** En varmekolbe med R = 23 Ω kobles til 230 V.

I = 230 V / 23 Ω = **10 A**

P = U × I = 230 V × 10 A = **2300 W**

## Forklaring

Høyere spenning gir høyere strøm i samme motstand. Høyere motstand gir lavere strøm ved samme spenning. Det er derfor en kortslutning (nær 0 Ω) gir enorm strøm — og vern må kutte kretsen raskt.

Ved feilsøking: hvis du måler 230 V over en last, men ingen strøm flyter, er kretsen brutt (åpen). Hvis du måler lav spenning og høy strøm, kan det være kortslutning eller feil belastning.

## Viktige begreper

| Begrep | Formel |
|--------|--------|
| Ohms lov | U = I × R |
| Strøm | I = U / R |
| Motstand | R = U / I |
| Lineær motstand | Konstant R ved gitt temperatur |

## Huskeregler

- Memorer **U = I × R** — resten kan du utlede.
- Aldri bruk Ohms lov på ukjente belastninger uten å verifisere at de oppfører seg lineært.
- Enhetssjekk: V / Ω = A.
- Kortslutning = svært lav R = svært høy I → vern skal utløse.',
    10,
    2,
    TRUE,
    '{"learning_objectives":["Formulere Ohms lov (U = I × R)","Beregne spenning gitt strøm og motstand","Beregne strøm gitt spenning og motstand","Beregne motstand gitt spenning og strøm"],"competence_refs":["foundation"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- grunnleggende-elektrisitet/effekt-energi
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet'),
    'effekt-energi',
    'Effekt og energi',
    'Effekt (W), energi (Wh/kWh) og sammenhengen med strøm og spenning.',
    '## Introduksjon

Effekt og energi er ofte forvekslet, men som elektriker må du skille dem tydelig. Effekt (W) sier noe om **hvor kraftig** noe er akkurat nå; energi (Wh/kWh) sier noe om **hvor mye** som er brukt over tid. Dette er sentralt for dimensjonering, fakturering og energieffektivitet.

## Teori

**Effekt (P)** måles i **watt (W)** eller **kilowatt (kW)**.

Grunnformler (likestrøm og resistive AC-belastninger):

- **P = U × I**
- **P = I² × R**
- **P = U² / R**

**Energi (E)** er effekt over tid:

- **E = P × t**
- Enheten **wattime (Wh)** eller **kilowattime (kWh)**

**Eksempel:** 2000 W varmtvannsbereder i 2 timer:

E = 2 kW × 2 h = **4 kWh**

Ved 1 kr/kWh (eksempel) = 4 kr i energikostnad for den perioden.

## Forklaring

En 10 A kurs ved 230 V kan teoretisk levere opptil ca. 2300 W — men vern og kabeldimensjon setter grenser i praksis. Derfor regner du alltid effekt **før** du velger kabel og sikring.

Energi er det nettselskapet måler. Effekt er det du dimensjonerer for — «hvor mye kan denne kursen tåle samtidig?»

## Viktige begreper

| Begrep | Symbol | Enhet |
|--------|--------|-------|
| Effekt | P | W, kW |
| Energi | E | Wh, kWh |
| Effektformel | P = U × I | — |
| Energiformel | E = P × t | — |

## Huskeregler

- **Effekt = nå** · **Energi = over tid**.
- 1 kW = 1000 W · 1 kWh = 1000 Wh.
- Legg sammen effekter på samme kurs for å sjekke total belastning.
- P = U × I er din ven når du vurderer sikring og kabel.',
    10,
    3,
    TRUE,
    '{"learning_objectives":["Forklare forskjellen mellom effekt og energi","Beregne effekt med P = U × I","Omregne mellom watt, kilowatt og kilowattimer","Vurdere effektbehov for en enkel belastning"],"competence_refs":["foundation"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- grunnleggende-elektrisitet/serie-parallell
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet'),
    'serie-parallell',
    'Seriekobling og parallellkobling',
    'Hvordan motstand og strøm oppfører seg i serie- og parallellkoblede kretser.',
    '## Introduksjon

Komponenter kan kobles i **serie** (etter hverandre) eller **parallell** (ved siden av hverandre). Koblingsmåten bestemmer total motstand, strømfordeling og spenningsfordeling — og er grunnleggende for å lese kretsskjemaer og feilsøke.

## Teori

**Seriekobling:**
- Samme strøm (I) gjennom alle elementer
- Total spenning deles: U_total = U₁ + U₂ + …
- Total motstand øker: **R_total = R₁ + R₂ + …**

**Parallellkobling:**
- Samme spenning (U) over alle grener
- Total strøm deles: I_total = I₁ + I₂ + …
- Total motstand synker: **1/R_total = 1/R₁ + 1/R₂ + …**

For **to like motstander i parallell:** R_total = R / 2.

I **boliginstallasjoner** er kurser normalt **parallellkoblet** til samme spenning (230 V). Hver stikkontakt/lampe på samme kurs får samme fasespenning.

## Forklaring

Seriekobling brukes f.eks. i julelys (eldre) og i enkel styring. I fordelingsanlegg er det parallell som gjelder: alt på en kurs får 230 V.

Feilsøking: hvis én lampe i serie (sjelden i hus) slukker, slukker alle. I parallell virker resten selv om én pære går.

## Viktige begreper

| Kobling | Strøm | Spenning | Motstand |
|---------|-------|----------|----------|
| Serie | Lik | Deles | Øker (sum) |
| Parallell | Deles | Lik | Synker |

## Huskeregler

- **Serie:** én strøm — motstandene legges.
- **Parallell:** én spenning — motstandene reduseres.
- Husinstallasjon = hovedsakelig parallell.
- Ved parallell: total strøm er summen av grengstrømmer — dimensjoner for dette.',
    10,
    4,
    TRUE,
    '{"learning_objectives":["Beskrive seriekobling og totalmotstand","Beskrive parallellkobling og totalmotstand","Forklare at strømmen er lik i serie","Forklare at spenningen er lik i parallell"],"competence_refs":["foundation"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- grunnleggende-elektrisitet/kretsskjema-grunnlag
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'grunnleggende-elektrisitet'),
    'kretsskjema-grunnlag',
    'Grunnleggende kretsskjemaer',
    'Lesing av enkle kretsskjemaer og gjenkjenning av vanlige komponenter.',
    '## Introduksjon

Kretsskjemaer er elektrikerens «kart». De viser hvordan komponenter er koblet — uavhengig av fysisk plassering. Du må kunne lese enkle skjemaer for å montere, feilsøke og dokumentere riktig.

## Teori

Vanlige skjematyper:

- **Enlinjeskjema** — oversikt fra inntak til kurser (fordeling)
- **Strømloop / koblingsskjema** — detaljert kobling av én krets
- **Blokkskjema** — forenklet funksjonsbeskrivelse

Vanlige symboler (NEK/IEC-stil):

- **Spenningskilde** — to parallelle streker (lang/kort) eller sirkel med +/−
- **Bryter** — brudd i leder med «knapp»
- **Motstand / last** — rektangel eller sikkel
- **Lampe** — sirkel med X
- **Jord** — tre horisontale linjer (synkende lengde)

Strømveien går fra **fase (L)** via last til **nøytral (N)** — eller via **jord (PE)** ved feil.

## Forklaring

Skjemaet sier **hva** som er koblet — ikke nødvendigvis **hvor** i rommet. En bryter kan tegnes til venstre, men monteres på veggen til høyre. Derfor leser du alltid skjema **og** monteringsanvisning.

Ved feilsøking følger du strømveien: fase inn → vern → bryter → last → nøytral. Brudd ett sted = ingen strøm.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| L (fase) | Strømførende leder |
| N (nøytral) | Returleder |
| PE (jord) | Beskyttelsesjord |
| Enlinjeskjema | Oversikt over hele anlegget |
| Strømloop | Detaljert enkeltkrets |

## Huskeregler

- Følg strømveien fra L til N (eller PE ved feil).
- Skjema ≠ fysisk layout.
- Lær de vanligste symbolene — de gjentas i alle installasjoner.
- Sjekk alltid om bryter sitter i fase — aldri i nøytral alene.',
    10,
    5,
    TRUE,
    '{"learning_objectives":["Tolke et enkelt kretsskjema","Kjenne symboler for spenningskilde, motstand og bryter","Identifisere serie og parallell i et skjema","Relatere skjema til praktisk kobling"],"competence_refs":["foundation"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- sikkerhet/risikovurdering
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'sikkerhet'),
    'risikovurdering',
    'Risikovurdering',
    'Systematisk identifisering og vurdering av farer før arbeid i elektriske anlegg.',
    '## Introduksjon

Risikovurdering er lovpålagt og faglig nødvendig før arbeid i eller nær elektriske anlegg. Målet er å avdekke farer **før** noen skades — og å velge tiltak som gjør arbeidet trygt.

## Teori

Risiko = **sannsynlighet** × **konsekvens**.

Typiske farer i elektroarbeid:

- **Elektrisk sjokk** og brann
- **Lynnedslag** og overspenning
- **Arc flash** (lysbus) ved kortslutning
- **Fall** fra stige/lift
- **Ergonomiske belastninger**

Risikovurdering følger grovt disse stegene:

1. **Identifiser** farer (anlegg, miljø, utstyr)
2. **Vurder** sannsynlighet og konsekvens
3. **Velg tiltak** (eliminere, erstatte, tekniske tiltak, PPE)
4. **Dokumenter** og informer medarbeidere
5. **Evaluer** ved endringer

Resultatet kan grupperes: **lav / medium / høy** risiko. Høy risiko krever strengere tiltak og ofte spenningsløst arbeid.

## Forklaring

Risikovurdering er ikke papirarbeid for papirets skyld. Den tvinger deg til å stoppe opp: «Er dette trygt å gjøre nå, med dette utstyret, i dette miljøet?» Uten vurdering undervurderer mange restspenning, feil merking og fuktige omgivelser.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Fare | Potensial kilde til skade |
| Risiko | Kombinasjon av sannsynlighet og konsekvens |
| Tiltak | Handling som reduserer risiko |
| Internkontroll | Bedriftens system for HMS og kvalitet |

## Huskeregler

- Risikovurder **før** arbeid — ikke etter ulykken.
- Dokumenter funn og tiltak.
- Høy risiko → spenningsløst arbeid som hovedregel.
- Oppdater vurderingen når forholdene endres.',
    10,
    1,
    TRUE,
    '{"learning_objectives":["Forklare formålet med risikovurdering","Identifisere typiske farer i elektroarbeid","Skille mellom lav, medium og høy risiko","Dokumentere risikovurdering i tråd med internkontroll"],"competence_refs":["K01","K02","K03","K04"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- sikkerhet/arbeid-ved-spenning
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'sikkerhet'),
    'arbeid-ved-spenning',
    'Arbeid ved spenning vs. spenningsløst',
    'Når og hvordan arbeid kan utføres ved spenning, og rutiner for spenningsløst arbeid.',
    '## Introduksjon

Hovedregelen i elektrofaget er klart: **arbeid skal utføres spenningsløst**. Unntak finnes, men de krever særskilt kompetanse, rutiner og ofte to personer. Denne leksjonen forklarer når og hvordan.

## Teori

**Spenningsløst arbeid** — standard prosedyre:

1. **Slå av** alle relevante kilder (ikke bare bryter — vern)
2. **Sikre** mot gjeninnkobling (lås, skilt, nøkkel)
3. **Verifiser** spenningsløs tilstand med **godkjent instrument**
4. **Jord og kortslutt** ved behov (høyspent / særlige situasjoner)
5. **Dekk til** nærliggende spenningssatte deler

**Arbeid ved spenning** er unntak og krever:

- Skriftlige rutiner i bedriften
- Risikovurdering
- Egnet verktøy og verneutstyr (isolerte verktøy, kategori-hansker)
- Ofte **to personer** — én som utfører, én som overvåker

Typiske situasjoner der unntak vurderes: måling, feilsøking der avspenning ikke er praktisk mulig, bytte sikring i kritisk infrastruktur — alltid etter bedriftens instruks.

## Forklaring

«Jeg tar bare på bryteren» er **ikke** avspenning. Vern kan ha kontaktfeil; noen brytere bryter bare én pol. Derfor: slå av vern, lås, test med spenningsprøver at det **virkelig** er spenningsløst.

Restspenning fra kondensatorer, UPS og elektronikk kan gi farlig støt selv etter avspenning — kort tid, men nok til skade.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Spenningsløst | Ingen farlig spenning til stede |
| Fem steg-regelen | Av, sikre, verifiser, jord/kortslutt, dekk til |
| Arbeid ved spenning | Unntak med særskilte rutiner |
| Spenningsprøver | Verifiserer fravær av spenning |

## Huskeregler

- **Spenningsløst er hovedregelen** — alltid.
- Bryter ≠ vern. Slå av riktig vern og lås det.
- Verifiser med spenningsprøver — stol aldri blindt på skilt alene.
- Arbeid ved spenning krever godkjenning og rutiner — ikke improvisasjon.',
    10,
    2,
    TRUE,
    '{"learning_objectives":["Forklare hovedregelen om spenningsløst arbeid","Kjenne unntak for arbeid ved spenning","Beskrive rutiner for avspenning og sikring","Vurdere når arbeid ved spenning er forsvarlig"],"competence_refs":["K01","K02","K03","K04"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- sikkerhet/internkontroll-hms
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'sikkerhet'),
    'internkontroll-hms',
    'Internkontroll og HMS',
    'Bedriftens internkontrollsystem og HMS-rutiner for elektroarbeid.',
    '## Introduksjon

Alle arbeidsgivere skal ha **systematisk HMS-arbeid** (internkontroll). Som elektriker er du en del av dette systemet — du skal kjenne rutiner, dokumentere avvik og følge bedriftens instrukser.

## Teori

**Internkontroll** betyr at bedriften skal:

- Kartlegge farer og problemer
- Ha **skriftlige rutiner** for arbeid (spenningsløst, arbeid ved spenning, varme arbeider, etc.)
- **Opplære** ansatte og lærlinger
- **Følge opp** avvik og ulykker
- **Dokumentere** arbeid og kontroller

**HMS** (helse, miljø og sikkerhet) omfatter:

- Fysisk sikkerhet (elektrisk, fall, klem)
- Ergonomi (løft, arbeidsstillinger)
- Psykososialt arbeidsmiljø
- Miljø (avfall, kjemikalier)

Som elektriker dokumenterer du ofte: risikovurdering, samsvarserklæring, måleresultater, avvik fra tegning, og materialbruk.

## Forklaring

Internkontroll er «hvordan bedriften sørger for at regler følges hver dag». FEL sier **hva** som skal oppfylles; internkontroll sier **hvordan** dere gjør det i praksis. Ved ulykke vil myndigheter spørre: «Hadde dere rutiner? Ble de fulgt?»

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Internkontroll | Bedriftens HMS-system |
| HMS | Helse, miljø og sikkerhet |
| Avvik | Forhold som avviker fra rutine/krav |
| Rutine | Skriftlig prosedyre for arbeid |

## Huskeregler

- Kjenner du ikke rutinen — spør før du starter.
- Dokumenter det du gjør — «ikke dokumentert = ikke gjort».
- Meld fra om avvik og nestenulykker.
- Internkontroll er **lovkrav**, ikke valgfritt.',
    10,
    3,
    TRUE,
    '{"learning_objectives":["Forklare hva internkontroll innebærer","Kjenne bedriftens ansvar for HMS","Beskrive dokumentasjonskrav ved arbeidsoppdrag","Relatere internkontroll til FEL og arbeidsmiljøloven"],"competence_refs":["K01","K02","K03","K04"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- sikkerhet/verneutstyr
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'sikkerhet'),
    'verneutstyr',
    'Personlig verneutstyr',
    'Valg og bruk av personlig verneutstyr (PPE) ved elektroarbeid.',
    '## Introduksjon

Personlig verneutstyr (PPE) er siste forsvarslinje når andre tiltak ikke er nok. Det skal velges riktig, inspiseres og brukes korrekt — feil utstyr gir falsk trygghet.

## Teori

Vanlig PPE ved elektroarbeid:

- **Vernesko** (S3/S1P med ståltupp eller kompositt)
- **Vernebriller** — støv, gnister, arc
- **Hørselvern** — ved støyende utstyr
- **Hansker** — **aldri** som primær beskyttelse mot spenning; isolerte hansker krever kategori og inspeksjon
- **Hjelm** — bygg/anlegg
- **Antistatisk/flammesikkert bekledning** ved spesielle oppdrag

**Isolerte hansker** har kategorier og **siste testdato**. De beskytter kun ved riktig spenning og intakt isolasjon. Fuktige, skadede hansker er farlige.

**Verktøy:** isolerte skaft, 1000 V merking for lavspenningsarbeid ved spenning (unntak).

## Forklaring

Vanlige arbeidshansker beskytter mot kutt — **ikke** mot elektrisk sjokk. Derfor er spenningsløst arbeid hovedregelen. PPE kompenserer ikke for dårlig planlegging.

Inspeksjon før bruk: sjekk sår, hull, utløpsdato, riktig kategori for spenning.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| PPE | Personlig verneutstyr |
| Isolerte hansker | Kategorisert etter max spenning |
| Vernesko | Beskyttelse mot støt og fall |
| Siste testdato | Påkrevd for isolert verneutstyr |

## Huskeregler

- PPE er **siste** tiltak — ikke erstatning for avspenning.
- Inspiser verneutstyr før **hver** bruk.
- Vanlige hansker ≠ elektrisk beskyttelse.
- Bruk vernesko og briller som minimum på byggeplass.',
    8,
    4,
    TRUE,
    '{"learning_objectives":["Velge egnet verneutstyr til oppdraget","Kjenne kategorier verneutstyr for elektrisk arbeid","Inspektere verneutstyr før bruk","Forklare når spesialverneutstyr kreves"],"competence_refs":["K01","K02","K03","K04"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- sikkerhet/forstehjelp-strom
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'sikkerhet'),
    'forstehjelp-strom',
    'Førstehjelp ved strømgjennomgang',
    'Livreddende førstehjelp ved elektrisk ulykke og strømgjennomgang.',
    '## Introduksjon

Elektrisk strømgjennomgang kan gi hjertestans, forbrenninger og indre skader — ofte uten synlige ytre tegn. Rask og riktig handling redder liv. Alle elektrikere bør kunne grunnleggende førstehjelp.

## Teori

**Første prioritet:** fjern offeret fra spenning — **uten** å selv bli offer.

1. **Slå av strømmen** (vern, hovedbryter, nødstop)
2. Hvis ikke mulig: **skille offeret** med isolerende gjenstand (tre, plast, tau — ikke metall)
3. **Ring 113** umiddelbart ved strømgjennomgang
4. Sjekk **bevissthet og pust**
5. Start **HLR** hvis ingen normal pust (30 kompresjoner : 2 innblåsinger, eller hands-only)
6. Bruk **hjertestarter (AED)** hvis tilgjengelig
7. Behandle **brannskader** — kjølig vann, dekk til, ikke punkter blærer

**Ikke** rør offeret før spenningen er borte. **Ikke** gi vann til bevisstløs. **Ikke** anta at personen er OK fordi de «kan gå».

Indre skader og hjerterytmeforstyrrelser kan komme **timer** senere — alltid lege/sykehus etter strømgjennomgang.

## Forklaring

Strømmen tar kort vei gjennom kroppen — hjertet og hjerner er spesielt sårbare. Selv «lille» 230 V kan være dødelig under uheldige forhold (fukt, god jordkontakt, lang kontakttid).

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Strømgjennomgang | Strøm gjennom kroppen |
| HLR | Hjerte-lunge-redning |
| AED | Automatisk ekstern defibrillator |
| Indre skader | Skade som ikke synes utvendig |

## Huskeregler

- **Slå av strømmen først** — eller skille med isolerende gjenstand.
- Ring **113** ved strømgjennomgang — alltid.
- Personen skal **alltid** vurderes av helsepersonell.
- Aldri anta at det gikk bra uten legehjelp.',
    8,
    5,
    TRUE,
    '{"learning_objectives":["Beskrive første tiltak ved strømgjennomgang","Forklare viktigheten av å frakoble strøm først","Kjenne grunnleggende HLR-rutiner","Vurdere når profesjonell hjelp må tilkalles"],"competence_refs":["K01","K02","K03","K04"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- fel-forskrifter/fel-innledning
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'fel-forskrifter'),
    'fel-innledning',
    'FEL — virkeområde og definisjoner',
    'Forskrift om elektriske lavspenningsanlegg — hvem, hva og hvorfor.',
    '## Introduksjon

**Forskrift om elektriske lavspenningsanlegg (FEL)** er det sentrale regelverket for installasjon og drift av norske lavspenningsanlegg. Som elektriker må du vite hvem som har ansvar, hva som er «faglig arbeid», og hva forskriften krever.

## Teori

**Virkeområde:** FEL gjelder for **elektriske lavspenningsanlegg** — typisk opp til 1000 V vekselstrøm / 1500 V likestrøm i Norge.

**Faglig vs. ukyndig arbeid:**

- **Faglig arbeid** skal utføres av **virksomhet registrert i Elvirksomhetsregisteret**
- **Ukyndig** person skal **ikke** utføre installasjonsarbeid — kan likevel bytte sikring, lampe etc. etter nærmere regler

**Plikter — installatør:**

- Anlegg skal være **forsvarlig** og oppfylle FEL
- **Samsvarserklæring** ved ferdigstillelse/endring
- **Dokumentasjon** (FDV)

**Plikter — bruker/eier:**

- **Drift og vedlikehold**
- **Melde avvik**
- Ikke endre anlegg ulovlig

Sentrale definisjoner: **lavspenning**, **jordfeil**, **jordfeilvern**, **beskyttelsesjord (PE)**, **nøytralleder (N)**, **forsvarlig**.

## Forklaring

FEL er **forskrift** (lovfestet). NEK 400 er **norm** som viser hvordan du oppfyller FEL i praksis. På eksamen testes ofte skillet mellom hva FEL **krever** og hva NEK **anbefaler** som metode.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| FEL | Forskrift om elektriske lavspenningsanlegg |
| Faglig arbeid | Registrert elvirksomhet |
| Samsvarserklæring | Dokument at anlegg oppfyller krav |
| Forsvarlig | Trygt, fagmessig, i tråd med regelverk |

## Huskeregler

- FEL gjelder **alle** lavspenningsanlegg — ikke bare nybygg.
- Ukyndig skal **ikke** installere — kun enkle vedlikeholdsoppgaver.
- Samsvarserklæring ved endringer som krever det.
- NEK 400 er din «how-to» — FEL er «must».',
    12,
    1,
    TRUE,
    '{"learning_objectives":["Forklare FELs virkeområde (lavspenning)","Skille mellom faglig og ukyndig arbeid","Kjenne plikter for installatør og bruker","Tolke sentrale definisjoner i FEL"],"competence_refs":["K01","K02"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- fel-forskrifter/beskyttelse-sjokk
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'fel-forskrifter'),
    'beskyttelse-sjokk',
    'Beskyttelse mot elektrisk sjokk',
    'Beskyttelsestiltak mot elektrisk sjokk etter FEL — dobbel beskyttelse og isolasjon.',
    '## Introduksjon

Beskyttelse mot elektrisk sjokk er kjernen i personsikkerhet. FEL krever at personer ikke utsettes for farlig spenning — gjennom **konstruksjon**, **isolasjon** og **automatisk utkobling**.

## Teori

**Grunnleggende beskyttelse** (beskyttelse ved **isolasjon**):

- Isolerte ledere
- Kapsling (IP-grad)
- Avstand / hindringer

**Feilbeskyttelse** (når grunnleggende svikter):

- **Automatisk utkobling** av strømforsyning (jordfeilvern, overspenning, overstrøm)
- **Dobbelt eller forsterket isolasjon** (klasse II-utstyr)
- **Ekstra lav spenning SELV/PELV** med separat kilder

**Beskyttelse ved automatisk utkobling** er standard i norske TN-anlegg:

- Ved **jordfeil** → jordfeilvern (RCD/HI) kobler ut
- Ved **indirekte berøring** → jordleder fører feilstrøm → vern utløser

**SELV** (Safety Extra-Low Voltage): typisk ≤ 12 V AC / 30 V DC — ingen jordfeilvern nødvendig under definerte forhold.

**PELV** (Protective Extra-Low Voltage): lav spenning, men koblet til jord — krever riktig kobling.

## Forklaring

Du kan ha perfekt isolasjon i årevis — til kabel klemmes, isolasjon skades eller fukt trenger inn. Da trengs **feilbeskyttelse** som kutter strømmen raskt nok til at person ikke skades.

Berøringsspenning og utkoblingstid henger sammen — jo høyere mulig spenning på kapsling, desto raskere må utkobling skje.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Grunnleggende beskyttelse | Isolasjon, kapsling |
| Feilbeskyttelse | Utkobling ved feil |
| SELV | Sikker ekstra lav spenning |
| PELV | Beskyttet ekstra lav spenning |
| Indirekte berøring | Berøring av feilspenning på kapsling |

## Huskeregler

- **To linjer forsvar:** isolasjon + automatisk utkobling.
- Jordfeilvern er feilbeskyttelse — ikke erstatning for god isolasjon.
- SELV/PELV krever riktig kilder og kobling — ikke «bare lav spenning».
- Beskytt jordleder (PE) — aldri bruk som fase eller nøytral.',
    12,
    2,
    TRUE,
    '{"learning_objectives":["Forklare beskyttelse ved automatisk utkobling av strømforsyningen","Skille dobbel/isolert beskyttelse og SELV/PELV","Velge riktig beskyttelsestiltak for situasjonen","Kjenne krav til beskyttelse i ulike rom og soner"],"competence_refs":["K01","K02"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- fel-forskrifter/overstrom-beskyttelse
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'fel-forskrifter'),
    'overstrom-beskyttelse',
    'Overstrømsbeskyttelse',
    'Vern mot overlast og kortslutning — automatisk utkobling.',
    '## Introduksjon

Overstrømsbeskyttelse beskytter ledere og utstyr mot **overlast** og **kortslutning**. Feil dimensjonert vern gir brannfare eller unødig utkobling. Du må kunne velge og tolke vern.

## Teori

**Overstrøm** = strøm høyere enn nominell verdi (overlast, kortslutning, jordfeil).

**Overlast:** for høy belastning over tid — f.eks. 18 A gjennom 16 A kurs i lang tid. Vern utløser **termisk** (langsomt).

**Kortslutning:** svært lav impedans — ekstrem strøm på kort tid. Vern utløser **magnetisk** (raskt).

**Automatsikring (MCB)** merkes f.eks. **B16** (kurve B, 16 A). B-kurve er standard i bolig.

Vern skal:

- Beskytte **kabel** mot overoppheting
- Beskytte mot **kortslutning**
- Være **koordinert** med resten av anlegget (selektivitet)

**In** (nominell strøm) velges ut fra kabelens kapasitet og belastning — **Ik** (kortslutningsstrøm) må være tilstrekkelig høy for at vernet skal løse ut raskt nok.

## Forklaring

16 A sikring betyr **ikke** «du kan alltid ha 16 A». Kabelføring, temperatur og samtidighet spiller inn. Derfor bruker du tabeller (NEK 400) — ikke gjetting.

Ved kortslutning kan strømmen være hundrevis av ampere — vernet må bryte før kabel eller brann oppstår.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Overlast | For høy strøm over tid |
| Kortslutning | Svært høy feilstrøm |
| MCB | Automatsikring |
| In | Nominell strøm for vern |
| Kurve B/C/D | Utløsekarakteristikk |

## Huskeregler

- Vern beskytter **kabel** — dimensjoner begge sammen.
- B16 er typisk gruppevern i bolig — sjekk alltid kabeldimensjon.
- Kortslutning krever **rask** utkobling.
- Aldri «oppgrader» sikring uten å vurdere kabel.',
    10,
    3,
    TRUE,
    '{"learning_objectives":["Forklare formålet med overstrømsbeskyttelse","Skille mellom overlast og kortslutning","Velge vern etter belastning og type","Tolke merking på automatsikringer"],"competence_refs":["K01","K02"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- fel-forskrifter/jordfeil-rcd
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'fel-forskrifter'),
    'jordfeil-rcd',
    'Jordfeil og RCD',
    'Jordfeilvern (RCD/HI) og beskyttelse mot jordfeilstrøm.',
    '## Introduksjon

Jordfeil er en av de vanligste farlige feilene i anlegg. **Jordfeilvern (RCD/HI)** oppdager differanse mellom fase- og returstrøm og kobler ut — ofte før person skades.

## Teori

**Jordfeil:** strøm lekker fra anlegget til jord eller kapsling — f.eks. via våt isolasjon, person eller feil kobling.

**Jordfeilvern (RCD / HI)** måler:

- **Differanse** mellom inn- og utgående strøm i kursen
- Utløser når differansen overstiger **IΔn** (nominell utløsestrøm)

Typiske verdier i bolig:

- **30 mA** — personbeskyttelse (utkobling typisk ≤ 300 ms)
- **300 mA** — brannbeskyttelse / selektiv vern (hovednivå)

**Krav (generelt):**

- Personbeskyttelse med **maks 30 mA** der FEL/NEK krever det
- **Testknapp** minst månedlig (bruker) — verifiserer mekanisme
- RCD skal **ikke** brukes som eneste beskyttelse uten grunnleggende isolasjon

**Typiske årsaker til nuisance tripping:** feil kobling N/PE, jordfeil på utstyr, fukt, EMC-støy (sjeldent).

## Forklaring

RCD ser **ikke** etter «for mye strøm totalt» — den ser etter **lekkasje**. Derfor kan du ha 10 A i kursen, men 30 mA lekkasje til jord utløser vernet. Det redder liv.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Jordfeil | Strøm til jord utenfor tiltenkt bane |
| RCD / HI | Jordfeilvern |
| IΔn | Nominell utløsestrøm (f.eks. 30 mA) |
| Differansestrøm | Det RCD-en måler |

## Huskeregler

- **30 mA** er standard personvern i de fleste rom.
- Test RCD **månedlig** (brukerinstruks).
- N og PE skal **aldri** kobles sammen unntatt hovedfordeling (TN).
- Ved hyppig utløsing — feilsøk, ikke bare reset.',
    10,
    4,
    TRUE,
    '{"learning_objectives":["Forklare hva en jordfeil er","Beskrive funksjonen til RCD/HI","Kjenne når jordfeilvern er påkrevd","Tolke utløsestrøm og testkrav"],"competence_refs":["K01","K02"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- fel-forskrifter/rom-soner-ip
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'fel-forskrifter'),
    'rom-soner-ip',
    'Rom, soner og IP-grad',
    'Ytre påvirkninger, IP-klassifisering og krav i våtrom og utendørs.',
    '## Introduksjon

Elektrisk utstyr må tåle **omgivelsene** — vann, støv, mekanisk påkjenning. FEL og NEK 400 krever riktig **IP-grad** og **soner** i våtrom. Feil valg gir korrosjon, kortslutning og livsfare.

## Teori

**IP-grad** (Ingress Protection) — to siffer:

- **Første siffer (0–6):** beskyttelse mot **faste partikler** / berøring
- **Andre siffer (0–9):** beskyttelse mot **vann**

Eksempler:

- **IP20** — innendørs tørt (standard kapsling)
- **IP44** — sprut fra alle retninger
- **IP65** — støvtett, vannstråler
- **IP67** — kort nedsenking

**Våtrom soner (NEK 400-722):**

- **Sone 0** — inne i badekar/dusj — **230 V forbudt** (kun SELV ≤ 12 V AC)
- **Sone 1** — over kar/dusj — svært strenge krav, IP og jordfeilvern
- **Sone 2** — 60 cm utenfor dusj — IP og 30 mA RCD
- **Utenfor soner** — normal krav, men vurder fukt

**Ytre påvirkninger** (NEK 700-514): temperatur, fukt, korrosjon, støt — påvirker valg av materiell og kapsling.

## Forklaring

IP44 i dusjson betyr **ikke** «vanntett» — det betyr beskyttet mot **sprut**. Plassering og sone er like viktig som IP. Stikkontakt i sone 2 krever RCD og riktig høyde/plassering.

Utendørs: bruk minst IP44, gjerne IP65 for utsatte punkter.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| IP-grad | Kapslings grad av beskyttelse |
| Sone 0/1/2 | Våtromssoner med ulike krav |
| Ytre påvirkning | Miljø som påvirker installasjon |
| SELV | Tillatt spenning i sone 0 |

## Huskeregler

- **Sone 0 = ingen 230 V** — kun SELV.
- Velg IP etter **miljø**, ikke pris.
- 30 mA RCD i våtrom som hovedregel.
- Utendørs = høyere IP + korrosjonsbestandig materiell.',
    10,
    5,
    TRUE,
    '{"learning_objectives":["Forklare IP-grad og hva sifrene betyr","Kjenne soner i våtrom (sone 0, 1, 2)","Velge utstyr etter ytre påvirkning","Vurdere beskyttelse mot vann og støv"],"competence_refs":["K01","K02"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maleteknikk/maleinstrumenter
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'maleteknikk'),
    'maleinstrumenter',
    'Måleinstrumenter og valg',
    'Oversikt over vanlige måleinstrumenter og når de brukes.',
    '## Introduksjon

Riktig måleinstrument er grunnlaget for sikker feilsøking og verifikasjon. Feil instrument — eller feil bruk — kan gi gale resultater eller skade på deg og anlegget.

## Teori

Vanlige instrumenter:

| Instrument | Bruk |
|------------|------|
| **Multimeter** | Spenning, strøm, motstand, kontinuitet |
| **Isolasjonstester (megger)** | Isolasjonsmotstand (typisk 500 V DC test) |
| **Jordingsmåler** | Jordingsmotstand, loop impedance |
| **Spenningsprøver (two-pole tester)** | Verifisere spenningsløs / spenning til stede |
| **Strømtang** | Strøm uten seriekobling |

**Krav:**

- Instrumenter skal være **egnet for kategori** (CAT II/III/IV for lavspenning etter plassering)
- **Kalibrering/kontroll** etter produsent og internkontroll
- **Spenningsprøver** skal brukes ved avspenning — ikke multimeter alene som «bevis»

**Valg:** spør «Hva skal jeg måle?» → velg instrument som er **sikker**, **nøyaktig nok** og **riktig kategori** for målepunktet.

## Forklaring

Multimeter på ohms-skala koblet til live krets = **farlig** og kan ødelegge meter. Isolasjonstester bruker høy testspenning — kun på **avspente** kretser uten elektronikk tilkoblet.

CAT-kategori: jo nærmere inntak, jo høyere kategori kreves (CAT III/IV ved fordeling).

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Multimeter | Allround måler |
| Megger | Isolasjonstester |
| CAT II/III/IV | Målerkategori for overspenning |
| Kalibrering | Periodisk kontroll av nøyaktighet |

## Huskeregler

- Velg instrument etter **måleoppgave og punkt**.
- Spenningsprøver ved **avspenning** — obligatorisk rutine.
- Megger kun på **spenningsløse** kretser.
- Kontroller instrumentets **kategori og siste kontroll**.',
    10,
    1,
    TRUE,
    '{"learning_objectives":["Velge riktig instrument for måleoppgaven","Skille multimeter, isolasjonstester og jordingsmåler","Kjenne krav til kalibrering og kontroll","Vurdere målernes begrensninger"],"competence_refs":["K14","K15"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maleteknikk/male-spenning-strom
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'maleteknikk'),
    'male-spenning-strom',
    'Måling av spenning og strøm',
    'Sikker måling av spenning og strøm i lavspenningsanlegg.',
    '## Introduksjon

Spenning og strøm måles ofte ved feilsøking. Metoden er forskjellig: spenning **parallelt**, strøm **serie**. Feil kobling kan kortslutte anlegget eller gi null avlesning.

## Teori

**Spenningsmåling (parallelt):**

- Multimeter på **V AC/DC**
- Prober **parallelt** med last (L–N eller L–PE)
- **Aldri** måle spenning i strøm-modus
- Velg høyere område først, deretter finjuster

**Strømmåling (serie):**

- Multimeter på **A** — kretsen **brytes** og meter kobles **serie**
- Ofte enklere med **strømtang** (klems rundt én leder)
- Må aldri serie på **spenningskilder** uten begrensning — intern sikring kan sprenge

**Sikker rutine:**

1. Visuell inspeksjon
2. Velg riktig modus og område
3. Sjekk prober og ledninger
4. Mål — noter verdi og forhold (belastning på/av)

## Forklaring

0 V målt betyr enten **spenningsløst** eller **åpen krets** — to helt ulike ting. Derfor måler du med og uten belastning, og sjekker kontinuitet separat.

230 V L–N og 0 V L–PE kan indikere **brutt nøytral** — farlig feil.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Parallelt | Spenningsmåling |
| Serie | Strømmåling |
| Strømtang | Ikke-invasiv strømmåling |
| Måleområde | Volt/ampere-skala på instrument |

## Huskeregler

- **Spenning parallelt · strøm serie.**
- Bekreft modus på meter **før** du kobler.
- Strømtang er tryggere enn serie på ukjent krets.
- Noter alltid **måleforhold** (hva var på, hva var frakoblet).',
    10,
    2,
    TRUE,
    '{"learning_objectives":["Måle spenning sikkert med multimeter","Forklare hvordan strøm måles (serie)","Velge riktig måleområde","Unngå farer ved feil bruk av instrument"],"competence_refs":["K14","K15"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maleteknikk/isolasjonsmotstand
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'maleteknikk'),
    'isolasjonsmotstand',
    'Isolasjonsmotstand',
    'Måling av isolasjonsmotstand og vurdering av resultater.',
    '## Introduksjon

Isolasjonsmotstand viser om kabel og utstyr er **elektrisk adskilt** fra jord og andre ledere. Lav isolasjon indikerer fukt, aldring eller skade — og øker risiko for jordfeil og brann.

## Teori

**Måling** med isolasjonstester (megger):

- Testspenning typisk **500 V DC** for lavspenning (følg NEK/FEL og produsent)
- Mål mellom **L–N, L–PE, N–PE** (krets avspents, elektronikk frakoblet)
- Resultat i **MΩ** (megohm)

**Typiske minimumskrav** (nytt anlegg — veiledende, sjekk NEK 400):

- Ofte **≥ 1 MΩ** som minimum for godkjenning (høyere forskes ved ny installasjon)

**Faktorer som senker isolasjon:**

- Fukt, smuss, gammel kabel
- Skadede ledere
- Elektronikk tilkoblet under test

**Dokumentasjon:** noter testspenning, temperatur, hva som var frakoblet, og måleverdier.

## Forklaring

0,2 MΩ høres lite ut — men det betyr **farlig lekkasje**. Ved tvil: feilsøk, tørk ut, reparer, test på nytt. Isolasjonstest er **obligatorisk** ved verifikasjon av ny/endret installasjon.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Isolasjonsmotstand | Motstand gjennom isolasjon |
| Megger | Isolasjonstester |
| MΩ | Megohm (millioner ohm) |
| Testspenning | DC-spenning under test |

## Huskeregler

- Krets **avspents** — lås og verifiser.
- Koble fra **elektronikk** før megger.
- Dokumenter alle måleverdier.
- Lav MΩ = feilsøk før idriftsettelse.',
    10,
    3,
    TRUE,
    '{"learning_objectives":["Forklare hva isolasjonsmotstand måler","Gjennomføre isolasjonsmåling sikkert","Tolke minimumskrav for isolasjon","Dokumentere måleresultater"],"competence_refs":["K14","K15"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maleteknikk/jordingsmotstand
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'maleteknikk'),
    'jordingsmotstand',
    'Jordingsmotstand',
    'Måling av jordingsmotstand og krav til jordingsanlegg.',
    '## Introduksjon

Jordingsanlegget sikrer at feilstrøm har vei til jord slik at vern utløser. **Jordingsmotstand** måles for å verifisere at anlegget oppfyller krav — spesielt ved nytt inntak og jordelektroder.

## Teori

**Formål:** lav impedans mot jord → tilstrekkelig **feilstrøm** → vern utløser raskt.

**Målemetoder:**

- **Fall-of-potential** (3/4-punkts metode) — jordelektrode
- **Loop impedance (Zs)** — total impedans i feilsløyfe (Zₛ måles ofte med spesialinstrument)

**Typiske krav (veiledende — avhenger av anleggstype):**

- Jordingsmotstand for **inntakselektrode** ofte **≤ 10 Ω** (eller lavere etter nettselskap)
- **Zₛ** må være lav nok for at vern utløser innen **maks tillatt tid** (NEK 411)

**TN-system (Norge):** jord via **PEN/PE** fra transformator — jordingsmotstand er ofte «systemets» egenskap, men måler **loop impedance** ved verifikasjon.

## Forklaring

Du kan ha «god jord» langt borte, men dårlig **PE-tilbake** til fordeling — da utløser ikke vernet. Derfor måler du **hele feilsløyfen**, ikke bare spiker i bakken.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Jordingsmotstand | Motstand jord elektrode–jord |
| Zₛ | Loop impedance (feilsløyfe) |
| PE | Beskyttelsesjord |
| Feilsløyfe | Bane for feilstrøm ved jordfeil |

## Huskeregler

- Skille **jordelektrode** og **loop impedance** — ulike målinger.
- Lav Zₛ er kritisk for rask utkobling.
- Følg NEK 411 for maks utkoblingstid.
- Dokumenter måleresultat ved verifikasjon.',
    10,
    4,
    TRUE,
    '{"learning_objectives":["Forklare formålet med jordingsmåling","Kjenne typiske krav til jordingsmotstand","Gjennomføre enkel jordingsmåling","Vurdere om jordingsanlegg er tilfredsstillende"],"competence_refs":["K14","K15"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- maleteknikk/sikker-maling
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'maleteknikk'),
    'sikker-maling',
    'Sikker måleteknikk',
    'Rutiner for sikker måling — rekkefølge, PPE og feil som må unngås.',
    '## Introduksjon

Feil målerutine er en vanlig årsak til ulykker og feildiagnoser. Systematisk, trygg måling beskytter deg og gir pålitelige resultater.

## Teori

**Standard rutine (spenningsløst arbeid før berøring):**

1. **Planlegg** — hva skal måles, hvilket instrument
2. **Avspenn** — riktig vern, lås, skilt
3. **Verifiser spenningsløs** — spenningsprøver på **alle** poler
4. **Mål** — isolasjon, kontinuitet, impedans etter plan
5. **Dokumenter** og **gjenopprett** anlegg riktig

**Typiske feil:**

- Glemme å låse vern (gjeninnkobling)
- Måle i feil modus (ohm på live)
- Anta spenningsløs uten test
- Måle med skadet probe
- Ignorere **parallellforbindelser** fra andre kretser

**PPE:** vernesko, briller — og isolerte hansker ved arbeid nær spenning (unntak).

## Forklaring

«Jeg så at lyset var av» er **ikke** verifikasjon. Noen kan ha koblet feil — nøytral kan bære spenning ved brudd. **Spenningsprøver** er eneste akseptable bekreftelse før berøring.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Spenningsprøver | Dedikert instrument for spenningsløs test |
| LOTO | Lock-out tag-out (lås og merk) |
| Parallellforbindelse | Annen kilde/krets gir spenning |
| Verifikasjon | Bekrefte at krav er oppfylt |

## Huskeregler

- **Ingen berøring før spenningsprøver.**
- Lås vern — ikke stol på andre.
- Sjekk meter **modus og prober** hver gang.
- Skriv ned resultater — minnet lyver.',
    8,
    5,
    TRUE,
    '{"learning_objectives":["Følge sikker målerutine (avspenning, verifisering, måling)","Bruke riktig verneutstyr ved måling","Identifisere typiske målefeil","Vurdere når anlegg er sikkert å måle i"],"competence_refs":["K14","K15"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- installasjon/fordelingstavle
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'installasjon'),
    'fordelingstavle',
    'Fordelingstavle og oppbygging',
    'Oppbygging av fordelingstavle — hovedbryter, vern, kursfordeling.',
    '## Introduksjon

Fordelingstavlen er hjertet i anlegget — der inntaket fordeles til kurser med vern og eventuelt jordfeilvern. Du må kjenne oppbygging, merking og krav for trygg drift og feilsøking.

## Teori

Typisk **boligfordeling:**

1. **Hovedbryter / hovedvern** — kan frakoble hele anlegget
2. **Overspenningsvern (OV)** — ved behov (lynn, impulser)
3. **Hoved-jordfeilvern** — ofte 300 mA (brann/selektiv)
4. **Gruppevern (MCB)** — én per kurs (B10, B16, …)
5. **Jordfeilvern 30 mA** — per kurs eller gruppe (personvern)
6. **Nøytral-/jordskinner** — N og PE adskilt i tavle (PE og N møtes kun ved inntak)

**Krav:**

- **Merking** av kurser (rom/funksjon)
- **Oversiktstegning** / kursfortegnelse
- **Tilgjengelighet** for betjening og service
- **IP-grad** etter plassering (fuktig kjeller vs. tørr entré)

**Overspenningsvern** beskytter mot **transienter** fra lyn og bryteroperasjoner — spesielt viktig med moderne elektronikk.

## Forklaring

Når «hele huset er mørkt», start feilsøking ved **hovedbryter** og **hovedvern**. Når «ett rom», finn **gruppevernet** på oversikt. RCD som løser ut = jordfeil — ikke bare bytt vern uten å finne årsak.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Hovedvern | Beskytter hele fordelingen |
| Gruppevern | Vern for enkeltkurs |
| OV | Overspenningsvern |
| Kursfortegnelse | Oversikt over vern og rom |

## Huskeregler

- **PE og N** skal være adskilt i tavle — kun felles PE/N ved TN-inntak.
- Merk **alle** kurser tydelig.
- 30 mA RCD der NEK/FEL krever det.
- Dokumenter endringer i kursfortegnelse.',
    10,
    1,
    TRUE,
    '{"learning_objectives":["Beskrive hovedkomponenter i en fordelingstavle","Skille hovedbryter, gruppevern og kurser","Forklare funksjonen til overspenningsvern","Kjenne krav til merking og oversikt"],"competence_refs":["K05"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- installasjon/inntak-kurser
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'installasjon'),
    'inntak-kurser',
    'Inntak og kurser',
    'Fra nettinntak til kurser — måler, inntakskabel og kursfordeling.',
    '## Introduksjon

Fra nettets inntak til hver stikkontakt går strømmen gjennom **inntakskabel**, **måler**, **hovedvern** og **kurser**. Forståelse av denne kjeden er nødvendig for dimensjonering og feilsøking.

## Teori

**Typisk rekkefølge:**

Nett (230/400 V) → **inntakskabel** → **måler** → **hovedsikring/vern** → **fordeling** → **gruppevern** → **kurs** → **utstyr**

**Inntak:**

- Dimensjonert av **nettselskap** / prosjekterende
- **TN-C-S** vanlig: PEN splittes til N og PE i tavle

**Kurs:**

- **Antall kurser** planlegges etter rom, belastning og forskrifter
- **Separate kurser** ofte for: komfyr, vaskemaskin, bad, utendørs
- **Kursbetegnelse** på tegning og i tavle (f.eks. K1, K2)

**Enkel dimensjonering (intro):**

- Sum **effekt** på kurs → **strøm** (I = P/U)
- Velg **vern In** ≥ belastningsstrøm, ≤ kabelkapasitet
- Sjekk **kortslutningsstrøm** for vernutløsing

**Eksempel:** 4600 W komfyr på 230 V → I ≈ 20 A → egen kurs, typisk 25 A vern og dimensjonert kabel etter NEK tabell.

## Forklaring

For mange store forbrukere på én 16 A kurs → vern løser ut eller kabel blir varm. Derfor fordeling på **flere kurser** og riktig **sikring**.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Inntak | Tilslutning til nett |
| Kurs | Fram til siste punkt på samme vern |
| TN-C-S | Felles PEN, splittet i tavle |
| Belastningsstrøm | Ib — faktisk/ beregnet strøm |

## Huskeregler

- **Komfyr og store laster** — egne kurser.
- Regn **Ib** før du velger vern og kabel.
- Følg NEK 400 tabeller — ikke gjetting.
- Oppdater dokumentasjon ved nye kurser.',
    10,
    2,
    TRUE,
    '{"learning_objectives":["Beskrive oppbygging fra inntak til belastning","Forklare plassering av måler og hovedsikring","Dimensjonere enkel kurs (grunnleggende)","Kjenne krav til kursbetegnelser"],"competence_refs":["K05"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- installasjon/jording-potential
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'installasjon'),
    'jording-potential',
    'Jording og potentialutjevning',
    'Beskyttelsesjording, potentialutjevning og PEN-leder i fordelingssystem.',
    '## Introduksjon

Jording og potentialutjevning sikrer at metalldeler ikke får **farlig spenning** ved feil, og at vern utløser. I norske TN-anlegg er **PE** og **potentialutjevning** obligatorisk del av personsikkerheten.

## Teori

**Beskyttelsesjord (PE):** leder som kobler utstyrskapsler til jord — ved jordfeil fører den feilstrøm tilbake slik at vern utløser.

**Potentialutjevning:** **elektrisk forbindelse** mellom ledende deler (rør, kapslinger, vannrør der påkrevd) for å unngå **potensialforskjell** ved feil.

**Systemer (oversikt):**

| System | Kjennetegn |
|--------|------------|
| **TN-S** | N og PE separate hele veien |
| **TN-C-S** | PEN til tavle, deretter N + PE (typisk Norge) |
| **TT** | Egen jordelektrode, lokal jordfeilvern |
| **IT** | Isolert/ høy impedans jord — industri, sykehus |

**I fordelingstavle:**

- **PE-skinne** — alle jordledere
- **N-skinne** — nøytralledere (kan kreve isolerte skinne)
- **Potentialutjevningsskinne** — kobler PE til andre ledende deler

**PEN-leder:** kombinert beskyttelses- og nøytralleder — kun til splittpunkt i tavle.

## Forklaring

Uten PE sitter kapslingen din på «ukjent potensial» ved feil — du kan få støt ved berøring. Med PE og lav loop impedance utløser vernet **før** farlig spenning bygges opp lenge nok.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| PE | Beskyttelsesjord |
| PEN | Felles nøytral og jord (inntak) |
| Potentialutjevning | Utjevning av potensial mellom ledere |
| TN-C-S | Norsk standard inntakssystem |

## Huskeregler

- **Aldri bryt PE** for å «fikse» jordfeil.
- PE skal være **kontinuerlig** fra utstyr til tavle.
- Splitt PEN **kun** der regelverk tillater (typisk tavle).
- Potentialutjevning i våtrom og garasje etter NEK.',
    10,
    3,
    TRUE,
    '{"learning_objectives":["Forklare formål med jording og potentialutjevning","Skille TN/TT/IT-systemer (oversikt)","Kjenne krav til potentialutjevning i fordelingstavle","Identifisere jord- og nøytralleder"],"competence_refs":["K05"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- installasjon/kabel-dimensjonering
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'installasjon'),
    'kabel-dimensjonering',
    'Kabel og dimensjonering (grunnlag)',
    'Grunnleggende kabeldimensjonering etter belastning og forlegning.',
    '## Introduksjon

Feil kabeldimensjon gir overoppheting, spenningfall og brann. Dimensjonering betyr å velge **leder tverrsnitt** og **vern** som tåler belastning og forlegning — etter NEK 400 tabeller.

## Teori

**Faktorer som påvirker kapasitet:**

- **Tverrsnitt** (mm²)
- **Forlegning** (rør, klammer, jord)
- **Omgivelsestemperatur** og **gruppering**
- **Belastningstype** (kontinuerlig, kort tid)

**Typiske kabeltyper (bolig):**

- **PFSP** — fast kabel, dobbeltisolert (gammel betegnelse i bruk)
- **PR / PX** — moderne betegnelser etter NEK
- **Antall ledere:** 3G (L, N, PE) vanlig for 1-fase

**Dimensjonering (forenklet prosess):**

1. Beregn **Ib** (belastningsstrøm)
2. Velg **In** (vern) ≥ Ib
3. Velg **kabel** med **Iz** ≥ In etter tabell og forlegning
4. Sjekk **spenningfall** (max ca. 3–5 % for lengre kurser)
5. Verifiser **kortslutningsstrøm** for utkoblingstid

**Merking 3G2,5:** 3 ledere, 2,5 mm² (fase, nøytral, jord).

## Forklaring

Du **kan ikke** «bare legge 2,5 mm² overalt». Komfyrkurs med 25 A kan kreve 4 mm² avhengig av lengde og forlegning. Tabell oppslag er obligatorisk fagferdighet.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Ib | Belastningsstrøm |
| In | Vern nominell strøm |
| Iz | Kabel maks strøm (tabell) |
| Spenningsfall | Spennings tap over kabel lengde |

## Huskeregler

- **Iz ≥ In ≥ Ib** — grunnregel (forenklet).
- Lengre kurs → sjekk **spenningfall**.
- Komfyr, EV-lader → dimensjoner dedikert — ikke del kurs.
- Aldri øk sikring uten å sjekke kabel.',
    12,
    4,
    TRUE,
    '{"learning_objectives":["Velge kabeldimensjon etter belastning (intro)","Kjenne faktorer som påvirker dimensjonering","Tolke kabelmerking (f.eks. PFSP)","Forklare sammenhengen mellom strøm, kabel og vern"],"competence_refs":["K05"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- installasjon/vern-selektivitet
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  )
  SELECT
    (SELECT id FROM public.modules WHERE slug = 'installasjon'),
    'vern-selektivitet',
    'Vern og selektivitet (intro)',
    'Koordinering av vern og grunnleggende selektivitet.',
    '## Introduksjon

Når feil oppstår, skal **rett vern** løse ut — ikke hele huset mørklagt hvis unødvendig. **Selektivitet** (koordinering) betyr at vernet **nærmest feilen** kobler ut først.

## Teori

**Hovedvern vs. gruppevern:**

- **Hovedvern** — beskytter hele tavle/inntak
- **Gruppevern** — beskytter enkeltkurs

Ved kortslutning på **ett rom** skal ideelt **gruppevernet** løse ut — mens hovedvern står.

**Selektivitet:**

- **Strøm-selektivitet** — hovedvern har høyere terskel eller tidsforsinkelse
- **Tids-selektivitet** — forsinkelse trinnvis oppover
- **Energi-selektivitet** — spesialvern (industri)

I bolig med **300 mA hoved-RCD** og **30 mA gruppe-RCD:** jordfeil på kurs skal løse ut **30 mA** først; 300 mA er backup/brann.

**Konsekvens av dårlig koordinering:**

- Unødvig **total utkobling**
- Vanskelig **feilsøking**
- **Brann** hvis vern ikke løser ved kortslutning

## Forklaring

«Hele hybelen mister strøm når jeg slår på kaffetrakter» kan være **overbelastning** på felles kurs — eller **dårlig fordeling** — ikke nødvendigvis selektivitetsfeil. Men ved **jordfeil** skal riktig RCD/MCB identifiseres.

## Viktige begreper

| Begrep | Betydning |
|--------|-----------|
| Selektivitet | Riktig vern løser ut først |
| Koordinering | Planlagt samspill mellom vern |
| Hovedvern | Tavlenivå |
| Gruppevern | Kursnivå |

## Huskeregler

- **Gruppevern** skal løse ved lokal feil.
- 30 mA før 300 mA ved jordfeil.
- Koordiner **vern og kabel** — ikke bare ett nivå.
- Dokumenter vernserie ved endringer.',
    10,
    5,
    TRUE,
    '{"learning_objectives":["Forklare formålet med selektivitet","Skille mellom hovedvern og gruppevern","Vurdere enkel koordinering av vern","Kjenne konsekvenser av feil vernvalg"],"competence_refs":["K05"],"phase":1,"review_status":"approved","content_version":"1.0.0"}'::jsonb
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
SELECT m.slug AS module_slug, l.slug AS lesson_slug, l.title,
       length(l.content) AS content_length,
       l.metadata->'learning_objectives' AS objectives
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug IN (
  'grunnleggende-elektrisitet', 'sikkerhet', 'fel-forskrifter',
  'maleteknikk', 'installasjon'
)
ORDER BY m.sort_order, l.sort_order;