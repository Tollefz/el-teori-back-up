# Leksjonsmodell — forskning og anbefaling

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Status:** Pedagogisk forskning — **design only, ikke implementert**  
**Utgangspunkt:** Pilot Varmeprinsipper · [LESSON_WRITING_REVIEW.md](./LESSON_WRITING_REVIEW.md) · [EXAM_FIRST_PRINCIPLE.md](./EXAM_FIRST_PRINCIPLE.md)

**Oppdrag:** Glem 7-blokksmodellen. Design hvordan verdens beste ELE3030-app burde lære bort stoff — som en erfaren elektriker på jobb, ikke som et læreverk.

---

## Executive summary

Skrivegjennomgangen viste at **20–30 % lærebok-stemme** ikke bare skyldes dårlige setninger. Den skyldes **strukturen**: når leksjonen starter med «hvorfor eksamen» og en sjekkliste med verbene *Forklar · Skille · Forstå*, har forfatteren allerede byttet fra montør til læreplan — uansett hvor god scenario-teksten er senere.

**Konklusjon:** Dagens 7 blokker er **ikke** den beste modellen. De er en forbedret lærebok — ikke en befaring.

**Anbefalt modell:** **Befaring-modellen** (case-first loop) — beskrevet som Modell D nedenfor.

---

## Hvordan en elektriker faktisk lærer bort stoff på jobb

En erfaren montør forklarer sjelden i denne rekkefølgen:

1. Hvorfor dette kommer på eksamen  
2. Det viktigste du må kunne  
3. Teori  
4. Scenario  
5. Eksamensfelle  
6. Vanlige feil  
7. Husk dette  

Han gjør heller dette:

```
Kunden klager på X
    ↓
«Hva tror du skjer her?»
    ↓
«Nei — se her…» (kort forklaring)
    ↓
«Og på prøven…» (hvis relevant)
    ↓
Neste situasjon — eller «husk dette når du drar»
```

**Kjennetegn ved ekte montørundervisning:**

| Montør på jobb | Læreverk |
|----------------|----------|
| Starter med **situasjon** | Starter med **mål og begreper** |
| Teori kommer **som svar** på et problem | Teori kommer **før** problemet |
| Feil og feller **i kontekst** | Feil og feller i **egne kapitler** |
| Oppsummering er **3 setninger muntlig** | Oppsummering er **sjekkliste** |
| Eksamen nevnes **når det henger sammen** | Eksamen er **egen innledning** |

Pilotens beste deler (scenario A, «Husk dette») ligger i **montør-kolonnen**. De svakeste (blokk 1–2) ligger i **læreverk-kolonnen** — fordi strukturen tvinger dem dit.

---

## Er dagens 7 blokker problemet?

### Ja — delvis som rotårsak, ikke bare som container

7-blokksmodellen i [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) løste viktige problemer (korthet, ingen markdown, eksamensfokus). Men den **kodifiserer fortsatt lærebok-logikk**:

| Blokk | Lærebok-funksjon | Montør-alternativ |
|-------|------------------|-------------------|
| Hvorfor dette kommer på eksamen | Kapittelintro / motivasjon | **Unødvendig** — situasjonen viser hvorfor |
| Det viktigste du må kunne | Læringsmål / kompetanse | **Sjekkliste** — høres ut som sensor, ikke kollega |
| Slik fungerer det | Teori kapittel | **Svar** på «hvorfor skjer dette?» |
| Scenario fra virkeligheten | Case study (etter teori) | **Startpunkt** — ikke avsnitt 4 |
| Vanlig eksamensfelle | Egen seksjon | **Inline** rett etter konseptet |
| Vanlige feil | Oppsummering feil | **Del av** «hva folk tror» |
| Husk dette | Kapitteloppsummering | **Naturlig avslutning** — ikke ritual |

**Problemet er rekkefølgen og separasjonen**, ikke nødvendigvis innholdstypene. Når «teori» er blokk 3 og «scenario» er blokk 4, lærer appen lærlingen: *les teori først, deretter se eksempel*. Montøren gjør det motsatte.

### Hva 7-blokker fortsatt gjør bra

- Tvinger korthet (ordgrenser)
- Sikrer eksamensfelle og oppsummering finnes
- Fungerer teknisk i JSONB og app
- Er forutsigbar for forfattere

Dette kan **bevares som kvalitetskrav** uten å bevare **rekkefølgen**.

---

## Undersøkelsesspørsmål — svar

### Er det riktig å begynne med teori?

**Nei** — for ELE3030-appen.

Lærlingen er ikke på jobb for å lære fysikk. Hun er på mobil for å **klare quiz og prøven**. Teori uten situasjon føles som pensum. Teori **etter** «kunden klager på kalde vinduer» føles som svar.

**Unntak:** Én setning med grunnregel kan komme først hvis den er **verktøy** («Før du måler — sjekk at…»). Ikke varmeprinsipper generelt.

### Bør leksjonen starte med et problem?

**Ja.** Dette er den viktigste endringen.

Problemet kan være:
- kundens klage
- noe du ser på befaring
- et spørsmål på prøven formulert som situasjon

Problemet **er** eksamenshooken — uten egen «hvorfor eksamen»-blokk.

### Bør scenario komme først?

**Ja — minst ett scenario før abstrakt teori.**

For Varmeprinsipper: panelovn + kalde vinduer **før** ledning/konveksjon/stråling som liste. Lærlingen ser *hvorfor* hun trenger begrepene.

### Bør teorien flettes inn underveis?

**Ja.** «Slik fungerer det» som egen blokk blir alltid lærebok — uansett skrivestil. Teori skal ligge i **montørens forklaring** etter situasjonen:

> «Ovnen varmer lufta — det er konveksjon. Varme stikker ut vinduet raskere. Derfor hjelper ikke større ovn alene.»

Tre varmeformer kan komme i **case 2** når kunden spør hvorfor gulvvarme føles annerledes — ikke som forelesning.

### Bør eksamensfellen komme når den er relevant?

**Ja — inline, ikke som blokk 5.**

Når du nettopp har forklart watt vs tid, sier montøren:

> «På prøven ser du ofte «2000 W = 2000 kWh i dag». Høres smart ut. Det er nesten alltid feil.»

Dette **fester bedre** og eliminerer duplikat med «vanlige feil».

### Bør «Husk dette» være avslutning?

**Ja — men som naturlig «ta med i bilen», ikke som sjette pedagogiske blokk etter fem andre.**

Montøren avslutter med: *«Husk: watt er nå, kWh er over tid. Og steng døra før du skrur opp ovnen.»* — ikke en egen ritual-seksjon med overskrift.

**Alternativ:** Korte «ta med»-linjer **etter hvert case** (micro-summary) + én samlet avslutning — bedre for mobil-hukommelse.

---

## Alternative modeller

---

### Modell A — Case-loop (scenario → forklaring → felle → neste case → oppsummering)

```
Case 1: Situasjon
    ↓
Montør forklarer (teori vevd inn)
    ↓
Eksamensfelle (kun hvis relevant for case 1)
    ↓
Case 2: Ny situasjon (valgfritt)
    ↓
Montør forklarer
    ↓
Eksamensfelle (valgfritt)
    ↓
Ta med deg (2–3 punkter)
```

**Eksempel Varmeprinsipper:**

| Steg | Innhold |
|------|---------|
| Case 1 | Panelovn, kalde vinduer → konveksjon + varmetap → felle: større ovn alene |
| Case 2 | Gulvvarme vs panelovn → ledning vs konveksjon → felle: «gulvvarme = konveksjon» |
| Case 3 (kort) | Dør åpen, full ovn → varmetap/atferd |
| Ta med deg | Watt/kWh · varmetap før større ovn · gulv/ovn/stråling |

| Dimensjon | Score (1–5) | Kommentar |
|-----------|:-----------:|-----------|
| Læringsutbytte | 5 | Lærlingen forstår *hvorfor* før *hva* |
| Eksamensverdi | 5 | Hvert case mapper til quiz (VV01–VV03) |
| Mobilopplevelse | 4 | Repeterbart mønster; kan bli langt med 3 cases |
| Naturlig følelse | 5 | Nærmest ekte befaring |
| Montørtenkning | 5 | Situasjon → tenk → forklar |

**Svakheter:** Krever disiplin — forfatter kan skrive for mange cases. Trenger tydelig maks (2 cases + 1 kort).

---

### Modell B — Problem → valg → forklaring → løsning → hvorfor eksamen

```
Problem (hva ser du / hva sier kunden)
    ↓
Hva ville du gjort? (feil/alternativer — lærlingen tenker)
    ↓
Slik tenker montøren (forklaring)
    ↓
Riktig tilnærming
    ↓
Hvorfor dette dukker opp på prøven (kort — kun her)
```

**Eksempel:** «Kunden har dør på gløtt og ovn på full. Hva sier du? … Nei — steng først … På prøven tester de om du ser varmetap, ikke større ovn.»

| Dimensjon | Score (1–5) | Kommentar |
|-----------|:-----------:|-----------|
| Læringsutbytte | 5 | Aktiv tenkning — sterk pedagogikk |
| Eksamensverdi | 4 | «Hvorfor eksamen» kommer sent — bra for forståelse, svakere hook |
| Mobilopplevelse | 3 | «Hva ville du gjort?» fungerer dårlig uten interaksjon i app |
| Naturlig følelse | 4 | Montør spør ofte — men appen kan ikke vente på svar |
| Montørtenkning | 5 | Dialogformat |

**Svakheter:** Uten quiz-lignende interaksjon i leksjonen blir «hva ville du gjort?» **retorisk** — lett AI-aktig. Eksamen-hook kommer for sent for umotiverte lærlinger.

---

### Modell C — Sammenhengende historie + faktabokser

```
Én historie (f.eks. «en dag på befaring hos Hansen»)
    ↓
Brødtekst i fortellende form
    ↓
[Faktaboks: Ledning vs konveksjon]
    ↓
Historien fortsetter
    ↓
[Faktaboks: Eksamensfelle watt/kWh]
    ↓
Avslutning i historieform
```

**Eksempel:** «Du ringer på Hansen. Han klager på stua…»

| Dimensjon | Score (1–5) | Kommentar |
|-----------|:-----------:|-----------|
| Læringsutbytte | 4 | Engasjerende; vanskelig å skanne |
| Eksamensverdi | 3 | Lett å miste fokus i fortelling |
| Mobilopplevelse | 3 | Dårlig for «jeg har 4 minutter» — må lese sammenheng |
| Naturlig følelse | 4 | Høres menneskelig ut — men ofte **for** litterært |
| Montørtenkning | 3 | Montører forteller historier — men kortere og mer hakkete |

**Svakheter:** Vanskelig å validere, vanskelig å skrive konsekvent uten å høres AI-generert ut. Dårlig for eksamensforberedelse der lærlingen vil **hoppe til poenget**.

---

### Modell D — Befaring-modellen (anbefalt)

Kombinerer **A sin case-loop** med **B sin «feil tanke»** — uten Bs interaktive spørsmål.

```
Hook (valgfri, 1 setning — situasjon, ikke «hvorfor eksamen»)

Case (1–2 hovedcases + 0–1 kort prikk)
    ├── Situasjon        (hva du møter)
    ├── Feil tanke       (hva mange tror — valgfritt, 1 setning)
    ├── Montør sier      (forklaring med teori vevd inn)
    └── På prøven        (eksamensfelle — kun når relevant)

Ta med deg (2–3 korte punkter — avslutning)
```

**Ingen separate blokker for:** læringsmål, teori, vanlige feil, generell eksamensintro.

**Varmeprinsipper i Befaring-modellen:**

| Del | Innhold |
|-----|---------|
| Hook | «Kunden ringer: stua er kald ved vinduet selv om ovnen går for fullt.» |
| Case 1 | Situasjon → «mange sier større ovn» → konveksjon + varmetap → felle større ovn |
| Case 2 | «Hvorfor føles gulvvarme annerledes?» → ledning vs konveksjon → felle gulvvarme/konveksjon |
| Case 3 (kort) | Dør åpen + full ovn → steng først |
| På prøven (inline i case 1 eller 2) | Watt vs kWh uten tid |
| Ta med deg | 3 mnemonics |

| Dimensjon | Score (1–5) | Kommentar |
|-----------|:-----------:|-----------|
| Læringsutbytte | 5 | Samme som A; tydeligere micro-struktur per case |
| Eksamensverdi | 5 | Quiz-spørsmål = cases; feller inline |
| Mobilopplevelse | 5 | Hvert case = ett kort; scannbart |
| Naturlig følelse | 5 | «Feil tanke» erstatter læreplan-sjekkliste |
| Montørtenkning | 5 | Befaring + advarsel + avslutning |

**Hvorfor D slår A:** «Feil tanke» gjør eksamensfelle og «vanlige feil» **unødvendige som egne blokker**. Strukturen er enklere å forstå for forfattere: *én case = fire deler*.

---

### Modell E — Mikro-quiz leksjon (referanse — ikke anbefalt som hovedmodell)

```
Kort situasjon (2 setninger)
    ↓
«Hva er mest riktig?» (refleksjon — ingen svar i tekst)
    ↓
«Slik tenker montøren» (avsløring)
    ↓
Neste mini-case
```

**Vurdering:** Sterk for engasjement, men **overlapper quiz** — leksjonen blir quiz #0. Risiko for duplikat med VV01–VV03. Bedre som **supplement**, ikke hovedmodell.

---

## Sammenligningstabell

| Kriterium | 7-blokker (i dag) | Modell A | Modell B | Modell C | **Modell D** |
|-----------|:-----------------:|:--------:|:--------:|:--------:|:------------:|
| Læringsutbytte | 3 | 5 | 5 | 4 | **5** |
| Eksamensverdi | 4 | 5 | 4 | 3 | **5** |
| Mobilopplevelse | 3 | 4 | 3 | 3 | **5** |
| Naturlig / montør | 3 | 5 | 4 | 4 | **5** |
| Skalerbarhet (200 leksjoner) | 5 | 4 | 3 | 2 | **4** |
| Validerbarhet | 5 | 4 | 3 | 2 | **4** |
| Unngår lærebok-stemme | 2 | 5 | 4 | 4 | **5** |

**7-blokker vinner** kun på forutsigbarhet og validator — ikke på produkt.

---

## Mapping: 7 blokker → Befaring-modellen

| Gammel blokk | Hvor det hører hjemme i Modell D |
|--------------|----------------------------------|
| Hvorfor dette kommer på eksamen | **Kutt** — hook-situasjon erstatter |
| Det viktigste du må kunne | **Kutt** — erstattes av «feil tanke» + «ta med deg» |
| Slik fungerer det | **Inni** «Montør sier» per case |
| Scenario fra virkeligheten | **Case.situasjon** (nå først) |
| Vanlig eksamensfelle | **Case.på_prøven** (inline) |
| Vanlige feil | **Case.feil_tanke** |
| Husk dette | **Ta med deg** (avslutning) |

Ingen innholdstype **forsvinner** — de **flyttes** til riktig øyeblikk.

---

## Konsekvenser for app og data (kun prinsipp — ikke implementasjon)

Modell D krever **ikke** ny databasefilosofi. JSONB `content_document` støtter allerede **typede blokker og seksjoner**. Det som endres er **seksjonsnøkler og rekkefølge**, f.eks.:

```
cases[]: { situation, wrong_thought?, montor_says, exam_trap? }
takeaway[]: string
hook?: string
```

Dette er **fremtidig standard** — ikke del av denne oppgaven.

---

## Hva som bør videreføres fra 7-blokker (kvalitetskrav, ikke struktur)

| Behold som krav | Ikke som egen blokk |
|-----------------|---------------------|
| Maks 300–500 ord | Ja |
| Minst 1 scenario | Ja — som **case**, ikke blokk 4 |
| Minst 1 eksamensfelle | Ja — **inline** |
| 2–3 huskeregler | Ja — **ta med deg** |
| Ingen markdown / K-koder | Ja |
| EXAM_FIRST-filter | Ja |

---

## Risiko ved modellskifte

| Risiko | Mitigering |
|--------|------------|
| Forfattere savner sjekkliste | «Feil tanke» + «ta med deg» er enklere mal |
| Validator må skrives om | Én case-schema er enklere enn 7 faste blokker |
| Eksisterende pilot JSON | Omskriv innhold — ikke tving gammel struktur |
| Leksjoner uten scenario | Sjelden på ELE3030 — bruk «på prøven ser du…» som situasjon |

---

## Anbefaling

### Dette er modellen alle fremtidige leksjoner bør bruke:

# **Befaring-modellen (Modell D)**

**Struktur:**

1. **Hook** (valgfri, maks 1 setning) — situasjon, ikke «hvorfor eksamen»  
2. **1–2 cases + ev. 1 kort case**, hver med:  
   - **Situasjon**  
   - **Feil tanke** (valgfri)  
   - **Montør sier** (teori vevd inn)  
   - **På prøven** (eksamensfelle — kun når relevant)  
3. **Ta med deg** (2–3 punkter) — naturlig avslutning  

**Begrunnelse:**

- **Montør først:** Leksjonen starter der elektrikeren starter — hos kunden, ikke i kapittelintro.  
- **Teori som svar:** «Slik fungerer det» dør som egen blokk; forklaringen kommer når lærlingen **trenger den**.  
- **Eksamensfelle i kontekst:** Fester bedre og eliminerer duplikat med «vanlige feil».  
- **Ingen læreplan-blokk:** «Det viktigste du må kunne» forsvinner — det var hovedkilden til 20–30 % lærebok-stemme.  
- **Mobil:** Hvert case = ett visuelt kort; lærlingen scroller gjennom **historier**, ikke **syklus**.  
- **Eksamen:** Hvert case kan mappe 1:1 til quiz-spørsmål — som VV01–VV03 allerede gjør.  
- **EXAM_FIRST:** Kun det som tjener quiz og montørtenkning får plass; ingen blokk «fordi standarden sier det».

**7-blokksmodellen skal avvikles som skriveregel** — ikke patch-es. Ordgrenser, forbudt innhold og EXAM_FIRST videreføres som **kvalitetsport**, ikke som **7 obligatoriske overskrifter**.

---

## Neste steg (utenfor denne oppgaven)

1. Erstatt [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) med **Befaring-standard** (etter godkjenning).  
2. Omskriv `varmeprinsipper.lesson.json` som **første case-baserte leksjon** — pilot #2.  
3. Oppdater validator til case-schema — ikke 7 fixed keys.  
4. Juster app-renderer til case-kort — når produktteamet er klart.

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0.0 | 2026-06-14 | Første modellforskning — anbefaler Befaring-modellen |
