-- Phase 2 Jording — module + lesson content
-- Run after apply_all.sql / dev_content.sql (learning_goal teoriprove-elektriker must exist)
-- Source: docs/THEORY_JORDING_PHASE2.md v1.0.1 · content_version 1.0.0
-- Regenerate: node scripts/generate_phase2_jording_seed.mjs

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
    'jording-potentialutjevning',
    'Jording og potentialutjevning',
    'Beskyttelsesjording, potentialutjevning, TN/TT/IT (oversikt), PEN/PE/N og krav til jordingsanlegg i norske lavspenningsinstallasjoner.',
    7,
    0.0900,
    TRUE,
    TRUE,
    '{"phase":2,"competence_refs":["K05"],"content_version":"1.0.0","review_status":"approved"}'::jsonb
  )
  ON CONFLICT (learning_goal_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    sort_order = EXCLUDED.sort_order,
    exam_weight = EXCLUDED.exam_weight,
    is_required = EXCLUDED.is_required,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';

  -- jording-potentialutjevning/jording-formaal
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'jording-formaal',
    'Formål med jording og beskyttelsesjord',
    'PE som feilstrømvei og berøringssbeskyttelse — kobling til automatisk utkobling.',
    '## Introduksjon

- Forklare **to hovedformål** med beskyttelsesjord (PE): feilstrømvei og berøringssbeskyttelse ved indirekte berøring
- Skille **beskyttelsesjord (PE)** fra **nøytral (N)** og **funksjonsjord** — kun oversikt
- Beskrive hva som skjer ved **brutt, løs eller feilkoblet PE** — både med og uten RCD
- Koble PE til **automatisk utkobling** (MCB/RCD) som metode for beskyttelse mot sjokk
- Unngå Phase 1-nivå «PE er grøn/gul» — fokus på **systemfunksjon** og **feilstrømvei**

## Teori

Phase 1 introduserte at PE finnes og at den er grøn/gul. Phase 2 går dypere: **hvorfor** PE er et systemkrav, og **hvordan** den samarbeider med vern og jordingsanlegg.

**Beskyttelsesjord (PE) har to sammenhengende roller:**

| Rolle | Hva skjer | Hvem beskyttes |
|-------|-----------|----------------|
| **Feilstrømvei** | Ved isolasjonssvikt fører PE feilstrømmen tilbake til kilden | Anlegget — vern skal utløse |
| **Berøringssbeskyttelse** | Kapsling og ledende deler holdes på lavt potensial (≈ jordpotensial) | Person — indirekte berøring |

**Indirekte berøring** oppstår når du berører en **spenningssatt kapsling** som er blitt spenningssatt pga. **isolasjonssvikt** — ikke ved direkte berøring av faseleder. PE er hovedtiltaket mot dette i TN-anlegg, kombinert med **automatisk utkobling**.

**Feilstrømvei i TN-system (teori):**

```
L (fase) → isolasjonssvikt → kapsling/PE → jordleder → jordelektrode → nett → tilbake via N/PEN
```

Uten denne lukkede veien:

- Feilstrømmen blir **for liten** til at MCB utløser innen kravtid
- Kapslingen kan stå **spenningssatt** i sekunder eller minutter
- RCD uten PE kan gi **falsk trygghet** — den måler differanse L/N, men **indirekte berøring** krever at systemet er riktig koblet

**PE vs. N — funksjon, ikke bare farge:**

| Leder | Normal drift | Ved feil | Kan brytes? |
|-------|--------------|----------|:-----------:|
| **N** | Bærer **planlagt returstrøm** (arbeidsstrøm) | Feilstrøm kan også flyte | Ja — med riktig vern og praksis |
| **PE** | **Ingen** planlagt strøm (ideelt ≈ 0 A) | Bærer **feilstrøm** tilbake | **Nei** — aldri som bryterleder |

Samme potensial i normal drift betyr **ikke** at de er utbyttbare. N er en **strømførende arbeidsleder**; PE er en **beskyttelsesleder**.

**Beskyttelse ved automatisk utkobling (NEK 400 kap. 411):**

FEL § 20–21 krever beskyttelse mot sjokk. I praksis oppnås dette i lavspennings-TN-anlegg ved:

1. **PE** kobler kapsler til jordingsanlegg
2. Ved jordfeil oppstår **feilstrøm** If gjennom løkken L → feil → PE → tilbake
3. **Overstrømsvern (MCB/MCB)** eller **RCD** utløser og **kobler ut** spenningen
4. Person som berører kapsling **før** utkobling, er beskyttet fordi spenningen **fjernes raskt**

**RCD og PE — to lag, ikke enten/eller:**

| Tiltak | Detekterer | Krever PE? |
|--------|------------|:----------:|
| **MCB (B/C/D)** | Overstrøm / kortslutning | Ja — for feilstrøm tilbake via TN |
| **RCD (30 mA)** | Summert lekkasjestrøm L vs. N | Ja — riktig jordingsystem; PE er del av feilbeskyttelse |

RCD **erstatter ikke** PE. Uten PE i TN-anlegg kan kapsling forbli spenningssatt selv om RCD ikke utløser (f.eks. liten feilstrøm, feil kobling).

**Funksjonsjord vs. beskyttelsesjord (kort):**

- **PE (beskyttelsesjord):** Personbeskyttelse og feilstrømvei — **obligatorisk** for klasse I-utstyr
- **Funksjonsjord:** Støyfiltrering, signalreferanse — **ikke** erstatning for PE; skal være adskilt i normal drift

På ELE3030: spørsmål handler nesten alltid om **PE**, ikke funksjonsjord.

**Konsekvens av brutt eller feilkoblet PE:**

| Situasjon | Konsekvens |
|-----------|------------|
| PE brutt | Kapsling «flyter» — ved feil kan den bli fasepotensial; vern utløser kanskje ikke |
| PE koblet til N-klemme | Feilstrømvei forvrenges; potensialforskjell mellom utstyr; RCD kan nøle eller feilutløse |
| PE brukt som «ekstra nøytral» | Farlig og ulovlig — arbeidsstrøm i beskyttelsesleder |
| PE brytes for «feilsøking» | Kapsler kan bli spenningssatt uten feilstrømvei — **aldri** |

## Forklaring

Isolasjon er aldri perfekt over tid — fukt, slitasje, mekanisk skade og aldring gjør jordfeil **sannsynlige**, ikke teoretiske. PE sikrer at feil **oppdages og avsluttes** av vern, ikke av menneskekroppen.

Uten PE ville indirekte berøring være den eneste «detektoren» — kroppen fullfører kretsen, strømmen er begrenset av kroppens impedans, og utkoblingstiden er **uforsvarlig**. Automatisk utkobling krever en **lavimpedans feilstrømvei** som vern kan reagere på.

At PE **aldri** skal brytes, skyldes at beskyttelsen må være **permanent til stede** — en bryter i PE ville gjøre utstyret ubeskyttet uten at brukeren merker det.

Montøren kobler ny komfyr med 5G2,5. Alt ser riktig ut visuelt — L, N og PE i klemmer.

**Feil oppdaget ved verifikasjon (FEL § 12):** PE er koblet til **N-klemme** i stikkontakten (farge riktig, klemme feil).

**Faglig vurdering:**

1. **Normal drift:** Komfyren fungerer — N og PE har omtrent samme potensial
2. **Ved jordfeil i komfyr:** Feilstrømvei går delvis via N → feilstrømmen kan bli **for liten** eller **uregelmessig**
3. **MCB B32** utløser kanskje **ikke** innen kravtid
4. **RCD** kan oppføre seg uforutsigbart — lekkasje og feilstrøm «forvirrer» differansemålingen
5. **Indirekte berøring:** Kjøkkenbenk i kontakt med kapsling kan gi **farlig spenning** lenge før noen utkobler

**Riktig handling:** Koble PE til **PE-klemme**, mål **kontinuitet PE** og **loop impedance** (teori/måling — se Phase 1 `maleteknikk/jordingsmotstand`), dokumenter i verifikasjonsrapport.

## Viktige begreper

- Tror PE «tar strømmen ned i jorda» uten at **vern utløser** — jorda er del av **kretsen tilbake til kilden**
- Sier «RCD erstatter PE» — RCD og PE **utfyller** hverandre
- Tror N og PE er **utbyttbare** fordi de har samme potensial i drift
- Glemmer at **brutt PE** er like alvorlig som manglende jordfeilvern
- Forveksler **beskyttelsesjord** med **funksjonsjord**
- Tror jording kun er relevant for **utendørs** eller **lynn** — hovedformålet er **sjokkbeskyttelse** i bruk

| Felle | Riktig forståelse |
|-------|-------------------|
| «PE = valgfritt med RCD» | PE er **obligatorisk** i TN; RCD er **tillegg**, ikke erstatning |
| «PE og N er like» | Samme potensial ≠ samme **funksjon** — aldri bytt klemme |
| «Jording beskytter mot lyn alene» | Hovedformål lavspenning = **feilstrømvei + sjokk** |
| «PE kan brytes for sikkerhet» | PE skal **aldri** brytes — vern bryter **L** (og ev. **N**) |
| «Isolasjonssvikt = RCD alltid utløser» | Uten riktig PE/feilstrømvei kan kapsling forbli **spenningssatt** |

## Huskeregler

- **PE = feilstrømvei + kapslingspotensial** — ikke «ekstra ledning»
- **Automatisk utkobling** krever tilstrekkelig feilstrøm — PE er del av løkken
- **RCD + PE** — begge; verken eller
- **N bærer arbeidsstrøm · PE bærer kun feilstrøm**
- Phase 1 ga intro — Phase 2 tester **systemforståelse**, ikke bare farge

## Oppsummering

Beskyttelsesjord er **grunnlaget** for feilbeskyttelse i norske TN-anlegg. PE gjør at feilstrøm kan flyte tilbake slik at **MCB og RCD** kan utløse — og at kapsler holdes på lavt potensial. På ELE3030 tester de om du forstår **systemet**, ikke bare kan navngi fargen grønn/gul. L1 er fundamentet; L2–L5 bygger videre med nettform, lederroller, utjevning og jordingsanlegg.',
    10,
    1,
    TRUE,
    '{"learning_objectives":["Forklare to hovedformål med beskyttelsesjord (PE): feilstrømvei og berøringssbeskyttelse ved indirekte berøring","Skille beskyttelsesjord (PE) fra nøytral (N) og funksjonsjord — kun oversikt","Beskrive hva som skjer ved brutt, løs eller feilkoblet PE — både med og uten RCD","Koble PE til automatisk utkobling (MCB/RCD) som metode for beskyttelse mot sjokk","Unngå Phase 1-nivå «PE er grøn/gul» — fokus på systemfunksjon og feilstrømvei"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- jording-potentialutjevning/tn-tt-it
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'tn-tt-it',
    'TN-, TT- og IT-systemer (oversikt)',
    'TN-C-S i Norge, TT med lokal jordelektrode og IT — oversikt for ELE3030.',
    '## Introduksjon

- Beskrive **TN-, TT- og IT-systemer** på oversiktsnivå — kjennetegn, ikke detaljprosjektering
- Forklare at **TN-C-S dominerer i Norge** — PEN fra nett, splitt i fordelingstavle
- Skille **TN-S**, **TN-C** og **TN-C-S** — og vite hvilken som er norsk standard
- Begrunne **hvorfor TN** er vanlig i bolig/næring og når **TT** forekommer
- Koble systemvalg til **feilstrømvei**, **RCD-krav** og **verifikasjon**

## Teori

Jordingsystemer klassifiseres etter **hvordan** nøytral og jord er koblet til **jordingsanlegg** og **strømforsyning**. Betegnelsene følger IEC:

- **Første bokstav:** Forhold jordingspunkt (T = jordet, I = isolert/impedansjordet)
- **Andre bokstav:** Forhold ledende deler (N = koblet til nøytral/jord, T = lokal jordelektrode)

**Oversikt — tre hovedsystemer:**

| System | Nøytral / jord | Feilstrømvei ved jordfeil | Typisk Norge |
|--------|----------------|---------------------------|:------------:|
| **TN** | N (eller PEN) koblet til **nettets jordingspunkt** | Fase → PE → tilbake via N/PEN til transformator | **Ja — standard** |
| **TT** | N **ikke** koblet til nettjord; **egen jordelektrode** | Fase → PE → **lokal jord** → jord | Hytter, enkelte landbruk |
| **IT** | N isolert eller via høy impedans | Første feil: liten strøm; krever overvåking | Sykehus, kritisk drift |

**TN-undergrupper — dette tester eksamen:**

| Undergruppe | N og PE | Norsk praksis |
|-------------|---------|---------------|
| **TN-S** | Separate **hele veien** fra transformator | Industri, enkelte nyanlegg |
| **TN-C** | **PEN** (kombinert) hele veien | Sjelden i sluttbrukeranlegg |
| **TN-C-S** | **PEN** i forsyning → **splitt** til N + PE i tavle | **Standard bolig/næring** |

**TN-C-S i norsk lavspenningsnett (typisk):**

```
Nett/transformator
    └── PEN (4-leder inntak eller tilsvarende)
            └── Hovedfordelingstavle
                    ├── Splittpunkt: PEN → N + PE
                    ├── N → kurser (arbeidsstrøm)
                    └── PE → kurser (beskyttelsesjord) + jordingsanlegg
```

**Hvorfor TN dominerer i Norge:**

- Nettselskap leverer **jordet nøytralsystem** (TN) til inntak
- Feilstrømvei er **kort og effektiv** — god for **automatisk utkobling** med standard vern
- **Lavere behov** for lokal jordelektrode ved hver bygning (i motsetning til TT)
- NEK 400 og praksis er **optimert for TN-C-S** i bolig og næring

**TT — når det forekommer:**

- Bygning **uten** TN-inntak fra nett, eller bevisst TT-prosjektering
- **Egen jordelektrode** (stang, bånd, fundament) — jordingsmotstand må være tilstrekkelig lav
- **RCD 30 mA** er typisk **obligatorisk** på kurser — feilstrømmen går via **lokal jord**, ikke PEN
- Verifikasjon fokuserer på **jordingsmotstand** og **RCD** — annen Zs-logikk enn TN

**IT — kun oversikt til eksamen:**

- N **ikke** direkte jordet — første jordfeil gir **liten feilstrøm**
- Drift kan fortsette kort tid — krever **overvåking** og rask feilretting
- **Ikke** typisk bolig — sykehus, deler av industri
- Montør i ELE3030: gjenkjenne begrepet, **ikke** prosjektere IT

**Feilstrømvei — sammenligning (teori):**

| System | Løkke ved jordfeil i kapsling |
|--------|-------------------------------|
| **TN-C-S** | L → kapsling → PE → jordingsanlegg → PEN/N → transformator |
| **TT** | L → kapsling → PE → **lokal jordelektrode** → jord → (svak tilbakekobling) |
| **IT** | L → kapsling → PE → **isolasjon** — liten feilstrøm til jord |

**Kobling til RCD og vern:**

- **TN:** MCB kan utløse ved tilstrekkelig If; RCD 30 mA der FEL/NEK krever det
- **TT:** RCD er **sentralt** — feilstrøm via jord er ofte **for liten** for rask MCB-utløsning alene
- **IT:** Spesialvern og overvåking — utenfor vanlig montøreksamen utover gjenkjenning

## Forklaring

Systemvalg bestemmer **hele anleggets feilstrategi**. TN gir forutsigbar feilstrømvei i et **felles jordet nett** — det er grunnen til at norske boliger kan bruke standard B-vern og loop impedance-måling.

TT finnes der **TN ikke er tilgjengelig** eller ikke er ønsket — da må **lokal jord** og RCD kompensere for manglende PEN-returvei. IT finnes der **første feil ikke skal slippe ut drift** — helt annen risikoprofil.

Standardisering på TN-C-S gjør at montører, verifikasjon og feilsøking følger **samme logikk** over hele landet.

**Scenario A — Ny bolig rekkehus, Oslo:** 400 V TN-inntak, PEN i kabel til hovedtavle. Montøren prosjekterer **TN-C-S**: splitt i tavle, N og PE separate ut i boligen. Loop impedance måles på utsatte kurser. **Standard norsk praksis.**

**Scenario B — Hytte uten nettinntak, aggregat + sol:** Eget TT-anlegg vurderes. Jordspyd i grunn, **RCD 30 mA** foran alle kurser, jordingsmotstand dokumenteres. **Ikke** samme prosedyre som TN — ingen PEN fra nett.

**Scenario C — Eksamensspørsmål:** «Hvilket system har PEN i inntak og splitt i tavle?» → **TN-C-S**, ikke TN-S (N og PE separate fra start) og ikke TT (egen jordelektrode som hovedreturvei).

## Viktige begreper

- Sier «Norge = TN-S» — feil; **TN-C-S** er standard
- Tror **TT** og **TN** er det samme fordi begge har PE
- Forveksler **TN-C** (PEN hele veien) med **TN-C-S** (splitt i tavle)
- Tror **IT** er vanlig i bolig
- Glemmer at **TT** krever **egen jordelektrode** og ofte **stricter RCD-praksis**
- Tror systemvalg er **montørens frie valg** — i praksis bestemmes det av **inntak/nett** og prosjektering

| Felle | Riktig forståelse |
|-------|-------------------|
| «TN = alltid TN-S» | Norge = **TN-C-S** (PEN → splitt) |
| «TT har PEN fra nett» | TT = **lokal jord**, N **ikke** koblet til nettjord |
| «IT = vanlig bolig» | IT = **isolert nøytral**, spesialanlegg |
| «TN trenger ikke RCD» | TN **og** RCD der FEL/NEK krever det — uavhengige krav |
| «PEN finnes i TT» | PEN er **TN-begrep** — TT har N + PE, ikke PEN fra nett |

## Huskeregler

- **Norge bolig/næring ≈ TN-C-S**
- **PEN** = inntak · **splitt** = tavle · **deretter N + PE**
- **TT** = egen jord + RCD-fokus
- **IT** = gjenkjenn, ikke prosjekter (ELE3030)
- System bestemmer **feilstrømvei** — resten av modulen bygger på TN-C-S

## Oppsummering

TN-, TT- og IT-systemer er **klassifisering av jordingsstrategi** — ikke «typer PE». I Norge møter du **TN-C-S** i nesten all bolig og næring: PEN fra nett, splitt i hovedtavle, deretter separate N og PE. TT og IT er viktige å **gjenkjenne** på eksamen, men prosjekteres sjelden av vanlig installatør. L3 går dypere i **PEN, PE og N** etter splittpunktet.',
    12,
    2,
    TRUE,
    '{"learning_objectives":["Beskrive TN-, TT- og IT-systemer på oversiktsnivå — kjennetegn, ikke detaljprosjektering","Forklare at TN-C-S dominerer i Norge — PEN fra nett, splitt i fordelingstavle","Skille TN-S, TN-C og TN-C-S — og vite hvilken som er norsk standard","Begrunne hvorfor TN er vanlig i bolig/næring og når TT forekommer","Koble systemvalg til feilstrømvei, RCD-krav og verifikasjon"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- jording-potentialutjevning/pen-pe-n
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'pen-pe-n',
    'PEN, PE og N — roller og splittpunkt',
    'PEN splittes til N + PE i tavle — aldri bryt PE, aldri bruk N som jord.',
    '## Introduksjon

- Forklare **PEN** som kombinert beskyttelses- og nøytralleder **før** splittpunkt
- Identifisere **splittpunkt** i hovedfordelingstavle — og hva som skjer der
- Beskrive **N** og **PE** etter splitt — separate baner, aldri gjenforenes
- Forklare at **PE aldri skal brytes** og **aldri brukes som N**
- Gjenkjenne feil i stikk, tavle og koblingsskjema (bryter i N alene, PEN etter tavle)

## Teori

Phase 1 viste at PEN splittes i tavle. Phase 2 presiserer **roller**, **fysiske punkter** og **forbud** som ofte testes integrert i vern- og koblingsspørsmål.

**PEN (Protective Earth Neutral):**

- **Kombinerer** funksjonen til N og PE i **én leder** i forsyningen (inntak)
- Finnes **fra nett/transformator** frem til **splittpunkt** i hovedfordeling
- Merkes typisk **blå** (N) med **grønn/gul striper** (PE) i Norge — eller som **PEN** i skjema
- Bærer **normal returstrøm** (som N) og fungerer som **feilstrømretur** (PE-funksjon)

**Splittpunkt — hjertet i TN-C-S:**

```
Inntak:  L1, L2, L3 + PEN
              │
              ▼
    ┌─────────────────────┐
    │  Hovedfordeling     │
    │  Splittpunkt:       │
    │  PEN → N  +  PE     │
    │         │      │    │
    │    N-skinne  PE-skinne
    └─────────────────────┘
              │
    Kurser: L + N + PE (3-leder + faser)
```

**Etter splitt — absolutte regler:**

| Regel | Begrunnelse |
|-------|-------------|
| **N og PE skal aldri kobles sammen** | Gjenforening omgår beskyttelsesprinsippet; feilstrøm i N |
| **PE skal aldri brytes** | Brutt PE = ubeskyttet kapsling uten synlig tegn |
| **Bryter kun i L** (normalt) | N alene i bryter gir fortsatt spenning i deler av kretsen |
| **PEN skal ikke fortsette som PEN** etter tavle | Kun N + PE ut i installasjonen |

**N etter splitt:**

- Kobles til **N-skinne** i tavle
- Bærer **arbeidsstrøm** til og fra last
- Kan — med riktig vern og praksis — brytes **sammen med L** (f.eks. 4-pol bryter 3-fase), men **alene N-bryting** i 1-fase gir **farlig tilstand** (fase fortsatt spenningssatt via last)

**PE etter splitt:**

- Kobles til **PE-skinne** / **hovedjordingsklemme**
- Fortløper **uavbrutt** til hvert uttak og klasse I-utstyr
- **Grønn/gul** merking — skal **aldri** ha bryter eller sikring
- All **utjevningsleder** (våtrom, rør) kobles hit — ikke til N

**Stikkontakt — riktig klemme:**

| Leder | Klemme | Farge (NO) |
|-------|--------|------------|
| L | Fase | Brun/sort/grå (fase) |
| N | Nøytral | Blå |
| PE | Jord | Grønn/gul |

**PEN vs. PE vs. N — eksamenstabell:**

| Leder | Hvor | Normal strøm | Brytes? |
|-------|------|:------------:|:-------:|
| **PEN** | Inntak til splitt | Retur + ev. feil | Nei |
| **N** | Etter splitt | Retur (arbeid) | Med L, ikke alene som praksis |
| **PE** | Etter splitt | ≈ 0 (kun feil) | **Aldri** |

**Hovedjordingsklemme og PE-skinne:**

I hovedfordeling (Phase 1 `installasjon/fordelingstavle`):

- **Hovedjordingsklemme** — inngang for jordleder fra jordelektrode og utjevningsledere
- **PE-skinne** — forgrener PE til alle kurser
- **N-skinne** — forgrener N; ofte **ikke** jordet lokalt (allerede via nett)
- Splitt skjer typisk ved **inntakssikring / hovedbryter** — **ett** klart punkt

**Koblingsskjema vs. virkelighet:**

På enlinjeskjema: PEN til tavle, deretter **N** og **PE** som separate linjer. Montøren som tegner «PEN ut til stikk» har **misforstått TN-C-S**.

## Forklaring

PEN i inntak **sparer en leder** i forsyningen og gir effektiv feilstrømretur i TN-nett. Splitt i tavle **skiller** arbeidsstrøm (N) fra beskyttelsesfunksjon (PE) slik at:

- PE forblir **kontinuerlig** og **strømfri** i normal drift
- Feilstrøm **ikke** tvinges gjennom N-ledere i boligen uten kontroll
- Verifikasjon kan **måle PE kontinuitet** uavhengig av N

Forbud mot PE-bryting skyldes at bruker **ikke ser** at beskyttelsen er borte. Forbud mot N–PE-gjenforening skyldes **potensialforskjeller** og **feilstrøm i N** ved feil.

Underfordeling i garasje: Montøren kobler **PE-skinne til N-skinne** «for å sikre god jord» — **feil**.

**Konsekvenser:**

1. Ved jordfeil kan strøm dele seg uforutsigbart mellom N og PE
2. **RCD** kan feilutløse eller **ikke** utløse ved feil
3. **Potensial på rør/kapsler** ved visse feiltyper
4. Verifikasjon: **kontinuitet OK**, men **systemfeil** — avvik fra NEK 400 kap. 54

**Riktig:** PE-skinne **kun** til hoved-PE og utjevning; **aldri** bro til N-skinne.

**Eksamensscenario — bryterplassering:**

«Hvilken leder skal **ikke** brytes for å slå av lampe trygt?» → **PE** (og **PEN**). Bryter i **L**. Bryter **kun i N** — lampen kan fortsatt være spenningssatt via fase.

## Viktige begreper

- Lar **PEN** fortsette ut i bolig etter tavle
- Kobler **PE til N** «fordi det er jord»
- Monterer **bryter i PE** for «sikker feilsøking»
- Bryter **kun N** for å slå av belysning — farlig
- Tror **blå leder alltid er N** uten å sjekke kontekst (kan være fase i 3-fase)
- Glemmer **hovedjordingsklemme** som knutepunkt for PE og utjevning

| Felle | Riktig forståelse |
|-------|-------------------|
| «PEN ut til stikk» | Etter tavle: **N + PE**, ikke PEN |
| «PE-bryter for sikkerhet» | PE **aldri** brytes — bryt **L** |
| «N og PE kan kobles i garasje» | **Aldri** etter splitt |
| «Bryter i N slår av alt trygt» | **L** må brytes — N alene er farlig |
| «PEN = PE» | PEN = **N+PE kombinert** — kun før splitt |

## Huskeregler

- **PEN stopper i hovedtavle** — deretter **N ‖ PE** (parallelle, ikke koblet)
- **PE kontinuerlig · PE ubyttelig · PE ubrytelig**
- **Splitt = ett punkt** — ikke «gradvis» over hele anlegget
- Tavle: **PE-skinne** + **hovedjordingsklemme** er ditt knutepunkt
- Skjema: PEN → splitt → separate N og PE linjer

## Oppsummering

PEN, PE og N er **roller i kjeden**, ikke bare farger. I TN-C-S bærer PEN dobbelt ansvar til tavlen; etter splitt har N og PE **adskilte jobber** som aldri skal smeltes sammen igjen. PE skal være like pålitelig som vegger i bygget — alltid der, aldri brytt. L4 tar **potentialutjevning**: hvordan PE kobler ledende deler i våtrom og tekniske rom sammen.',
    12,
    3,
    TRUE,
    '{"learning_objectives":["Forklare PEN som kombinert beskyttelses- og nøytralleder før splittpunkt","Identifisere splittpunkt i hovedfordelingstavle — og hva som skjer der","Beskrive N og PE etter splitt — separate baner, aldri gjenforenes","Forklare at PE aldri skal brytes og aldri brukes som N","Gjenkjenne feil i stikk, tavle og koblingsskjema (bryter i N alene, PEN etter tavle)"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- jording-potentialutjevning/potentialutjevning
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'potentialutjevning',
    'Potentialutjevning og utjevningsledere',
    'Hoved- og supplerende utjevning, våtrom (NEK 400-7-701) og fordelingstavle.',
    '## Introduksjon

- Forklare **potentialutjevning** — lik potensial mellom ledende deler ved feil
- Skille **hovedutjevning** og **supplerende utjevning**
- Kjenne krav i **våtrom** (NEK 400-7-701) og ved **fordelingstavle** — teori, ikke full soneplan
- Forklare forskjell på **potentialutjevning** og **jording (PE)** — relatert, ikke identisk
- Identifisere **typiske utjevningsobjekter**: rør, kapslinger, armatur, badekar/dusj der påkrevd

## Teori

**Potentialutjevning (bonding)** er elektrisk forbindelse mellom **ledende deler** som ikke er fase, for å unngå **potensialforskjell** som kan gi støt ved samtidig berøring.

**Jording (PE)** kobler til **jordingsanlegg**. **Utjevning** kobler **ledende deler til hverandre** — og normalt **til PE** via hovedjordingsklemme.

```
Ledende del A ──┬── utjevningsleder ──┬── PE ── jordingsanlegg
Ledende del B ──┘                     │
Ledende del C ────────────────────────┘
```

**Hvorfor potensialforskjell oppstår:**

- Feilstrøm gjennom **impedans** skaper spenningsfall
- **Induktive/kapasitive** kopling mellom ledere og rør
- **Feil i nabol eder** kan heve potensial på rør/kapslinger
- I **våtrom**: lav hudmotstand → **samme spenning** gir **høyere strøm** gjennom kroppen

**Hovedutjevning (main protective bonding):**

- Forbinder **hovedledende strukturer** til **hovedjordingsklemme** ved inngang til bygning
- Typisk: **vannrør** (inntak metall), **avløpsrør** (metall), **gassrør** (metall), **fundament/armoring** i kabel der relevant
- Formål: Hele byggets **hovedledende deler** ≈ samme potensial som jordingsanlegg

⚠️ [VERIFISER: Nøyaktig liste over obligatoriske hovedutjevningsobjekter mot NEK 400:2022 kap. 54 — praksis kan variere med rørmateriale (plast vs. metall).]

**Supplerende utjevning (supplementary protective bonding):**

- **Tillegg** der **hovedutjevning** alene ikke er nok — typisk **våtrom**
- Forbinder **samtidig berørbare** ledende deler **innenfor samme rom/ sone**
- Kobles til **lokal PE/utjevningspunkt** — ikke erstatning for PE til utstyr

**Våtrom — NEK 400-7-701 (ikke 7-722):**

| Tema | Phase 2-teori |
|------|----------------|
| **Norm** | **NEK 400-7-701** — badekar og dusj |
| **7-722** | Elbillading — **ikke** våtrom |
| **Utjevning** | Ledende deler i soner (rør, armatur, gulvvarme, badekar) kobles slik at potensialforskjell begrenses |
| **PE til utstyr** | Stikk og fastmontert utstyr har **egen PE** — utjevning **supplerer** mellom ledende deler |

Phase 1 nevnte soner kort. Phase 2 fokuserer på **utjevningsprinsippet**: I rom der kroppen er **våt** og **lite klede**, er **same potential** mellom dusjarmatur, rør og kapsling kritisk.

**Fordelingstavle:**

- **PE-skinne** er utjevningspunkt for kurser
- **Hovedjordingsklemme** tar imot jordleder + hovedutjevning fra bygg
- **Ikke** utjevne N-skinne til tilfeldige rør — **PE/utjevningspunkt**

**Potentialutjevning vs. jording — eksamen:**

| Begrep | Hva kobles | Formål |
|--------|------------|--------|
| **Jording (PE)** | Utstyrskapsler → jordingsanlegg | Feilstrømvei + kapslingspotensial |
| **Potentialutjevning** | Ledende deler **↔** hverandre (+ PE) | Unngå **spenning mellom** det du berører samtidig |

**Garasje og tekniske rom (kort):**

- Metallkonstruksjoner, portskinne, rør — vurder utjevning til PE
- **Ikke** identisk med våtromskrav, men **samme prinsipp**: lik potensial ved feil
- Phase 1 nevnte garasje — Phase 2: **knytt til PE-skinne**, dokumenter i verifikasjon

## Forklaring

Du kan berøre **to ting samtidig** — vannrør og vaskemaskinkapsling, dusj og armatur. Hvis feil hever ett potensial mens det andre står lavere, flyter strøm **gjennom deg** selv om hver enkelt del «skulle» være trygg.

Utjevning **kortslutter potensialforskjellen** mellom slike deler. I våtrom er konsekvensen av selv **lave spenninger** alvorlig pga. **redusert kroppsimpedans**.

Nytt bad — dusjnisje med **metallarmatur**, **gulvvarme** (skjermet), **metallavløp**.

**Utjevningsplan (teori):**

1. **PE** fra kurs til stikk og fast installasjon (vaskemaskin, evt. speilskap belysning)
2. **Supplerende utjevning** mellom **berørbare ledende deler** i dusjsonen — armatur, rør, gulvvarmeskjerm der NEK 400-7-701 krever det
3. Alt kobles til **felles utjevningspunkt** → PE → hovedjordingsklemme
4. **Verifikasjon (FEL § 12):** visuell + **kontinuitet** utjevningsledere (målemetode — Phase 1)

**Feil:** «Rør er plast, trenger ikke utjevning» — vurder **alle** ledende deler i sonen; metallarmatur og gulvvarme kan **fortsatt** kreve utjevning.

## Viktige begreper

- Tror **potentialutjevning = PE** — relatert, men **utjevning = mellom deler**
- Slår opp **NEK 400-7-722** for bad — **7-701** er våtrom
- Glemmer **supplerende utjevning** i dusj — tror PE på stikk er nok
- Utjevner til **N** i stedet for **PE**
- Tror **plastrør** automatisk fjerner **all** utjevningsplikt (metallarmatur kan kreve)
- Forveksler **SELV** med utjevning — SELV er **annet beskyttelsestiltak**

| Felle | Riktig forståelse |
|-------|-------------------|
| «Våtrom = kap. 41» | Våtrom = **NEK 400-7-701** + kap. 54 |
| «7-722 for dusj» | **7-722 = elbillading** · **7-701 = våtrom** |
| «Utjevning erstatter PE» | **PE + utjevning** — begge |
| «Kun vannrør utjevnes» | **Alle relevante ledende deler** i våtrom/ bygg |
| «Utjevning til N-skinne» | Utjevning til **PE / hovedjordingsklemme** |

## Huskeregler

- **Utjevning = lik potensial** mellom det du kan berøre samtidig
- **Hoved** = bygginngang · **Supplerende** = våtrom / lokalt
- **Våtrom → 7-701** (2022-utgave)
- All utjevning ender på **PE** — aldri **N**
- PE på stikk **≠** full utjevning i dusjsonen

## Oppsummering

Potentialutjevning sikrer at **ledende deler du kan berøre samtidig**, har **samme potensial** — spesielt kritisk i våtrom. PE fører feilstrøm til jord; utjevning **binder deler sammen** så spenning mellom dem ikke bygges opp. L5 fullfører modulen med **jordingsanlegg**, jordelektrode og **teoretisk kobling** til loop impedance og verifikasjon.',
    10,
    4,
    TRUE,
    '{"learning_objectives":["Forklare potentialutjevning — lik potensial mellom ledende deler ved feil","Skille hovedutjevning og supplerende utjevning","Kjenne krav i våtrom (NEK 400-7-701) og ved fordelingstavle — teori, ikke full soneplan","Forklare forskjell på potentialutjevning og jording (PE) — relatert, ikke identisk","Identifisere typiske utjevningsobjekter: rør, kapslinger, armatur, badekar/dusj der påkrevd"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- jording-potentialutjevning/jordingsanlegg
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'jordingsanlegg',
    'Jordingsanlegg, jordelektrode og måling (teori)',
    'Jordelektrode, HJK, Zs-teori og verifikasjon etter FEL § 12.',
    '## Introduksjon

- Beskrive **jordingsanlegg**: jordelektrode, jordleder, hovedjordingsklemme
- Forklare **jordingsanleggets rolle** i TN-C-S — kobling mellom PE og jord
- Relatere **loop impedance (Zs)** og **feilstrøm** til **rask vernutløsning** — teori, ikke full måleprosedyre
- Skille **FEL § 12** (verifikasjon) fra **FEL § 9** (ansvar) — hvem skal kontrollere vs. hvem er ansvarlig
- Kjenne **når jordingsanlegg skal verifiseres** ved ferdigstillelse og endring

## Teori

**Jordingsanlegg** er den fysiske forbindelsen mellom **jordingsledere (PE)** og **jord** (massen). I TN er det **del av feilstrømkretsen** tilbake til transformator.

**Komponenter:**

| Komponent | Funksjon | Typisk plassering |
|-----------|----------|-------------------|
| **Jordelektrode** | Kontakt med jord (spyd, bånd, fundament, matrise) | Utenfor/bygg, ved inntak |
| **Jordleder** | Forbinder elektrode til **hovedjordingsklemme** | Inntak — tavle |
| **Hovedjordingsklemme** | Knutepunkt: jordleder + PE-skinne + hovedutjevning | Hovedfordeling |
| **PE-leder** | Fra klemme til utstyr og utjevning | Hele installasjonen |

**Jordelektrode — typer (oversikt):**

- **Jordspyd** (stang) — vanlig ved enebolig
- **Fundamentjord** — armering i plate/fundament
- **Jordbånd** — kobberbånd i grøft
- **Jordmatrise** — større anlegg

⚠️ [VERIFISER: Minste tverrsnitt og materiale for jordleder mot NEK 400:2022 kap. 54 — avhenger av mekanisk beskyttelse og korrosjon.]

**TN-C-S — jordingsanlegg i kjeden:**

```
Transformator jord ── nett ── PEN ── [splitt] ── PE ── jordleder ── jordelektrode ── jord
                              ↑                                    ↑
                         feilstrøm retur                    feilstrøm via jord
```

Ved jordfeil i kapsling: **If** skal være stor nok til at **MCB** utløser raskt, og **RCD** (der montert) oppdager **lekkasje**.

**Loop impedance (Zs) — teori (Phase 2):**

Phase 1 `maleteknikk/jordingsmotstand` dekker **målemetode**. Her: **hva Zs betyr** for jordingssystemet.

**Zs** = total impedans i feilløkken:

```
Zs = Z(L) + Z(PE-retur) + Z(PEN/N) + ev. transformator
```

Forenklet for **1-fase 230 V** med **B-vern**:

```
If ≈ U₀ / Zs
```

For **magnetisk utløsning** (kurve B, typisk **5 × In**):

| Vern | In | Ia (ca. 5×In) | Zs max (230 V) ca. |
|------|:--:|:-------------:|:------------------:|
| B16 | 16 A | 80 A | **2,88 Ω** |
| B10 | 10 A | 50 A | **4,6 Ω** |
| B20 | 20 A | 100 A | **2,3 Ω** |

⚠️ [VERIFISER: Eksakte Zs-grenser mot NEK 400 Tabell 411.4 / tilhørende tabeller i gjeldende utgave — tall over er **veiledende** for eksamensforståelse.]

**Målt Zs < Zs max** → tilstrekkelig feilstrøm for **automatisk utkobling** innen kravtid (NEK 400 kap. 411).

**Kobling til RCD:**

- **RCD** måler **differanse** mellom strøm inn og ut på L/N
- Ved jordfeil **via PE** returnerer feilstrøm uten balanse → RCD utløser (typisk **30 mA**)
- **Dårlig PE** (høy Zs): MCB utløser kanskje **ikke**; RCD kan fortsatt utløse **hvis** feilstrøm ≥ 30 mA til PE
- **Begge** kan være nødvendige: MCB for **kortslutning/overlast**, RCD for **jordfeil/lekkasje** og **tilleggsbeskyttelse**

**Jordingsmotstand vs. loop impedance:**

| Størrelse | Hva den sier | TN-C-S relevans |
|-----------|--------------|-----------------|
| **Jordingsmotstand (RA)** | Electrode mot jord | Viktig i **TT**; i **TN** ofte del av nettjord |
| **Loop impedance (Zs)** | Hele feilløkken | **Hovedparameter** for vernutløsning i TN |

På ELE3030: «Hva verifiserer jordingsmåling/loop?» → **lav impedans i feilstrømvei** for rask utkobling — ikke «spenning på fase».

**Verifikasjon — FEL § 12 (ikke § 9):**

| Paragraf | Innhold |
|----------|---------|
| **FEL § 9** | **Ansvar** — hvem skal sørge for forsvarlig anlegg (prosjekterende, utførende) |
| **FEL § 12** | **Kontroll og prøving** ved ferdigstillelse/endring — **verifikasjon**, samsvarserklæring, dokumentasjon til eier |

**NEK 400-6** beskriver *hva* som skal kontrolleres: visuell inspeksjon, **kontinuitet PE**, **isolasjon**, **funksjon RCD**, **loop impedance** der relevant.

**Når jordingsanlegg verifiseres:**

- **Ny installasjon** — før idriftsettelse
- **Vesentlig endring** — nye kurser, ny tavle, utvidet jordingsanlegg
- **Etter reparasjon** av PE, jordleder eller elektrode
- **Ikke** «bare visuelt» — måling der NEK 400-6 krever det (Phase 1 målemetode)

**Kontinuitet PE (teori):**

- Bekrefter **uavbrutt PE** fra uttak til hovedjordingsklemme
- **Lav resistans** (typisk ≈ 0 Ω praktisk) — ohmmeter med krets **avspents**
- Supplerer, erstatter **ikke**, loop impedance-måling for vernutløsning

## Forklaring

Jordelektroden alene er **ikke synlig** etter tildekking — du må ** stole på måling og dokumentasjon**. Uten verifikasjon kan **brutt jordleder** eller **løs klemme** gi **perfekt utseende** anlegg som **ikke** utløser vern ved feil.

FEL § 12 skiller seg fra § 9 fordi **ansvar** (hvem) og **handling** (kontroll) er forskjellige spørsmål på eksamen. Montøren kan være **ansvarlig** (§ 9) og må **utføre verifikasjon** (§ 12) før overlevering.

Loop impedance kobler **fysisk jording** til **personsikkerhet** — høy Zs er ikke «bare et tall», det er **langsom utkobling** eller **ingen utkobling**.

Nytt tilbygg med egen underfordeling. Hovedtavle har jordspyd; ny **jordleder 16 mm² Cu** til underfordeling PE-skinne.

**Verifikasjonsplan (teori):**

1. **Visuell:** Korrekt klemme på **hovedjordingsklemme**, merking, ingen PE-bryter
2. **Kontinuitet PE:** Fra stikk i tilbygg til hoved-PE — dokumenter Ω
3. **Loop impedance Zs:** På utsatte kurser (lang kabel, B16) — sammenlign med **Zs max** for B16
4. **RCD-test:** Testknapp + ev. instrument (Phase 1 `jordfeil-rcd`)
5. **Dokumentasjon:** Målerapport + oppdater enlinje — **FEL § 12** til eier

**Resultat:** Zs = 1,1 Ω på B16-kurs → 1,1 < 2,88 → **OK** for magnetisk utløsning (veiledende tall).

**Feil funnet:** Jordleder koblet til **N-skinne** — **systemavvik**; Zs-måling kan «se bra ut» mens **NEK 400 kap. 54** er brutt.

## Viktige begreper

- Forveksler **FEL § 9** og **§ 12** — ansvar vs. verifikasjon
- Tror **jordingsmotstand alene** er nok i TN uten **Zs/loop**
- Sier «jordingsmåling = måle 230 V på stikk»
- Glemmer **kontinuitet PE** som del av verifikasjon
- Tror **nytt anlegg** slipper måling «fordi alt er nytt»
- Forveksler **RA (TT)** med **Zs (TN)** i scenario

| Felle | Riktig forståelse |
|-------|-------------------|
| «Verifikasjon = FEL § 9» | Verifikasjon = **FEL § 12** · § 9 = **ansvar** |
| «Zs høy = OK med RCD» | RCD hjelper, men **MCB + PE-system** må være riktig; **Zs** for utkobling |
| «Jordspyd = valgfritt i TN» | Jordingsanlegg er **del av systemet** — kobles til PE |
| «Kontinuitet = Zs» | **Kontinuitet** = uavbrutt PE · **Zs** = total feilløkke |
| «Måling kun ved feil» | Måling ved **ferdigstillelse/endring** (§ 12) |

## Huskeregler

- **Jordelektrode → jordleder → hovedjordingsklemme → PE-skinne**
- **Zs lav nok** → **If høy nok** → **vern utløser**
- **Verifiser** ved ferdigstillelse — **FEL § 12**, metode **NEK 400-6**
- **§ 9 = hvem** · **§ 12 = hva du gjør** (kontroll, erklæring)
- Målemetode = Phase 1 · Phase 2 = **forstå hvorfor**

## Oppsummering

Jordingsanlegget er **fysisk forankring** av hele TN-C-S-beskyttelsen: PE har vei til jord, feilstrøm har vei tilbake, vern kan utløse. Loop impedance er **teoretisk bevis** på at beskyttelsen virker — målt ved verifikasjon etter **FEL § 12**. Med L1–L5 har du full Phase 2-dekning: **formål**, **system**, **ledere**, **utjevning** og **jordingsanlegg** — klar for modul-quiz og integrerte ELE3030-scenarioer.',
    12,
    5,
    TRUE,
    '{"learning_objectives":["Beskrive jordingsanlegg: jordelektrode, jordleder, hovedjordingsklemme","Forklare jordingsanleggets rolle i TN-C-S — kobling mellom PE og jord","Relatere loop impedance (Zs) og feilstrøm til rask vernutløsning — teori, ikke full måleprosedyre","Skille FEL § 12 (verifikasjon) fra FEL § 9 (ansvar) — hvem skal kontrollere vs. hvem er ansvarlig","Kjenne når jordingsanlegg skal verifiseres ved ferdigstillelse og endring"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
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
SELECT slug, title FROM public.modules WHERE slug = 'jording-potentialutjevning';

SELECT l.slug, l.title, l.estimated_minutes,
       (l.metadata->>'content_version') AS content_version
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'jording-potentialutjevning'
ORDER BY l.sort_order;

SELECT COUNT(*) AS jording_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'jording-potentialutjevning';
-- Expected: 5