# Pilot-evaluering — Varmeprinsipper

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Scope:** Produkt-evaluering av vertikal slice — ikke kode-review  
**Pilot:** `content/lessons/varme-ventilasjon/varmeprinsipper.lesson.json`  
**Sammenlignet med:** Gammel `lessons.content` fra `THEORY_VARME_VENTILASJON_PHASE2.md` (markdown, tabeller, modulgrenser)  
**Quiz-kobling:** VV01–VV03 (`QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md`)

---

## Executive summary

Piloten er **klart bedre** enn den gamle løsningen på lesbarhet, mobil og eksamensfokus. Arkitekturen (`document_v2`) beviser at flyten fungerer. Innholdet er godt, men **ikke helt ferdig polert** — det finnes overlapp mellom seksjoner, ett quiz-gap (VV02), og validator-kutt som svekker eksamensfell-titler.

**Konklusjon: B — Gjør noen mindre forbedringer før migrering.**

Arkitekturen beholdes uendret. Innhold og app-presentasjon justeres lett — deretter kan resten migreres.

---

## Evalueringsmetode

| Lag | Hva ble vurdert |
|-----|-----------------|
| Kilde | `varmeprinsipper.lesson.json` (351 ord, 7 seksjoner) |
| Validator | PASS med advarsler om lange setninger |
| Generator / seed | JSONB uten markdown; `content = NULL` |
| Quiz | VV01–VV03 mot leksjonstekst |
| App | `LessonScreen` + seksjonskort + callouts |
| Grunnlov | [EXAM_FIRST_PRINCIPLE.md](./EXAM_FIRST_PRINCIPLE.md) |

---

## 1. Lesbarhet

### Hva fungerer svært bra

- **Kort og målrettet.** 351 ord vs. gammel leksjon som var flere ganger lengre med tabeller og modulgrenser. Lærlingen når målet på 3–4 minutter — ikke 10–12.
- **Du-form og felt-språk.** «Du ser at ovnen virker normalt», «tenk plassering og varmetap» — høres ut som montør, ikke pensum.
- **Ingen markdown-støy.** Ingen `**`, tabeller eller blockquotes som viste seg som rå tekst i gammel app.
- **Tydelig progresjon.** Fra «hvorfor lese» → «hva du må kunne» → «hvordan» → scenario → feller → feil → husk. Lærlingen vet alltid hvor i leksjonen den er.

### Hva fungerer dårlig

- **Overlapp mellom seksjoner.** Ledning/konveksjon/stråling forklares i «Det viktigste du må kunne» (som punkter) og igjen i «Slik fungerer det» (som brødtekst). Lærlingen leser samme kjerne to ganger.
- **«Vanlige feil» og «Eksamensfelle» overlapper.** Watt/regning og gulvvarme/konveksjon dukker opp i begge — føles som repetisjon sent i leksjonen.
- **Validator-kutt i eksamensfeller.** Titler som «watt lik kilowattimer uten tid» er mindre gjenkjennelige enn originalen «2000 watt = 2000 kilowattimer per dag» — lærlingen kjenner igjen formuleringen fra prøven, ikke vår forkortede tittel.

### Hvor oppmerksomheten faller

| Seksjon | Risiko |
|---------|--------|
| «Slik fungerer det» (3 avsnitt) | Lengste seksjon — tettstilt fysikk; mulig skummel midtparti |
| «Det viktigste du må kunne» | Leses som sjekkliste — greit, men dupliserer neste seksjon |
| «Scenario fra virkeligheten» | Holder oppmerksomheten — konkret og relevant |

### Er noe unødvendig?

| Innhold | Vurdering |
|---------|-----------|
| «Skille romoppvarming og våtromsvarme» i key_takeaways | **Delvis unødvendig i L1** — testes mer i L2 (elektrisk oppvarming). Kan kuttes eller flyttes. |
| Tredje avsnitt i «Slik fungerer det» (energitiltak-liste) | **Grenseverdi** — nyttig for VV02/VV14, men overlapper scenario 2 og «Husk dette». |
| «Varmepumpe-effektivitet» i vanlige feil | **Behold** — matcher quiz-distraktorer (VV01 A/B). |

---

## 2. Mobilopplevelse

### Hva fungerer svært bra

- **Seksjonskort bryter tekstveggen.** Gammel løsning: ett `<Text>`-felt med markdown. Ny: 7 scanbare kort — stor UX-gevinst.
- **Callouts for eksamensfeller.** Amber-boks skiller seg visuelt — lærlingen ser «her mister folk poeng».
- **«Husk dette» fremhevet.** Lys primærfarge — riktig prioritet for siste seksjon før quiz.
- **Summary i header-kort.** Én hook før dykk — unngår ekstra «Oppsummering»-kort.

### Hva fungerer dårlig

- **Fortsatt tett i «Slik fungerer det».** Første avsnitt pakker tre varmeformer + gulvvarme-konklusjon i én blokk — på mobil blir det et mini-avsnitt uten luft. Ikke tekstvegg, men **tett blokk**.
- **7 kort = 7 scroll-bevegelser.** Ved 351 ord er det akseptabelt, men lærlingen opplever «mange bokser». Ikke fatiguerende som gammel vegg, men strukturen er synlig.
- **Scenario-titler som egne avsnitt.** «Scenario — Kalde vinduer i stue» som eget paragraph-block er riktig teknisk, men visuelt lik brødtekst — kunne vært tydeligere skilt (f.eks. subtitle-stil).

### Er rekkefølgen riktig?

**Ja.** V2-rekkefølgen fungerer i appen:

1. Motivasjon → 2. Sjekkliste → 3. Forklaring → 4. Anvendelse → 5–6. Feil → 7. Husk

**Ingen seksjon bør flyttes** i rekkefølge. Eventuelt **slå sammen** «Vanlige feil» og «Eksamensfelle» visuelt i app (ikke i datamodell) — se avsnitt 6.

### Bør noe flyttes?

| Forslag | Anbefaling |
|---------|------------|
| Flytt energitiltak til scenario-seksjonen | **Nei** — holder teori samlet |
| Flytt våtromspoint til L2 | **Ja, ved innholdsrevisjon** — ikke arkitektur-endring |
| Collapse/expand på seksjoner | **Senere** — ikke nødvendig for pilot |

---

## 3. Eksamensverdi

### Quiz-dekning (VV01–VV03)

| Spørsmål | Tema | Dekket i leksjon? |
|----------|------|:-----------------:|
| **VV01** | Panelovn + kalde vinduer, konveksjon, varmetap | ✅ Scenario 1 — direkte |
| **VV02** | Ytterdør åpen + full ovn, varmetap/atferd | ⚠️ **Delvis** — «vindu åpent» i «Husk dette», ikke dedikert scenario |
| **VV03** | Gulvvarme (ledning) vs panelovn (konveksjon) | ✅ «Slik fungerer det» + eksamensfelle 2 |

**Vurdering:** Etter lesing ville en kandidat svare **bedre på VV01 og VV03**. For **VV02** mangler eksplisitt scenario — lærlingen må inferere fra generelle varmetap-prinsipper.

### Er alt innhold direkte relevant?

| Seksjon | Eksamensverdi |
|---------|:-------------:|
| Hvorfor dette kommer på eksamen | Høy — motivasjon |
| Det viktigste du må kunne | Høy — men delvis duplikat |
| Slik fungerer det | Høy — kjerne for VV03 |
| Scenario fra virkeligheten | Høy — VV01 + styring (VV14-lignende) |
| Vanlig eksamensfelle | Høy |
| Vanlige feil | Medium — repetisjon, men matcher distraktorer |
| Husk dette | Høy — komprimert repetisjon før quiz |

### Hva kan kuttes? (EXAM_FIRST-filter)

1. **«Skille romoppvarming og våtromsvarme»** — lav verdi i L1, høyere i L2.  
2. **Tredje avsnitt energitiltak** — hvis scenario 2 beholdes/utvides.  
3. **Én av postene i «Vanlige feil»** — hvis eksamensfelle allerede dekker samme feil.

### Grunnlov-test

> «Hjelper dette lærlingen med å bestå ELE3030 og tenke som en god elektriker?»

**Ja for ~90 % av innholdet.** Unntak: våtrom-punktet og manglende VV02-scenario.

---

## 4. Scenarioer

### Scenario 1 — Kalde vinduer i stue

| Kriterium | Vurdering |
|-----------|-----------|
| Ekthet | ✅ Høy — klassisk befaring/klage-situasjon |
| Quiz-match | ✅ Nesten identisk med VV01 |
| AI-preget? | ❌ Nei — konkret (2000 W, vindu, plassering) |

### Scenario 2 — 22 grader hele døgnet

| Kriterium | Vurdering |
|-----------|-----------|
| Ekthet | ✅ Høy — realistisk eieratferd |
| Quiz-match | ⚠️ Matcher VV14 (styring) mer enn VV02 (åpen dør) |
| AI-preget? | ❌ Nei — kort og praktisk |

### Gap

**VV02 (ytterdør åpen + full ovn)** har ikke eget scenario i leksjonen. Dette er den viktigste **innholds**-mangelen i piloten — ikke en arkitektur-feil.

### Samlet

Scenarioene føles **ekte**, ikke som generiske AI-eksempler. De bruker tall og steder lærlingen kjenner. Én scenario bør **byttes eller suppleres** for full quiz-dekning — ikke flere.

---

## 5. Språk

### Hva fungerer svært bra

- **Montør → lærling.** «Du ser», «Du forklarer», «Du anbefaler» — aktivt og konkret.
- **Ingen pensum-språk.** Ingen «kandidaten skal demonstrere», ingen K-koder i brødtekst.
- **Bindestrek-listing** i stedet for tabell — fungerer muntlig: «Ledning — … Konveksjon — … Stråling — …»

### Hva fungerer dårlig

- **«Det viktigste du må kunne»** med verb-punkter (Forklar · Skille · Forstå) høres litt **sjekkliste-pedagogisk** — nærmere læreplan enn befaring. Akseptabelt i V2, men kaldere enn scenario-teksten.
- **Validator-kuttede eksamensfelle-titler** — mindre autentiske enn prøveformuleringer lærlingen faktisk møter.

### Lærebok-test

| Gammel løsning | Ny pilot |
|----------------|----------|
| Tabeller, modulgrenser, §-henvisninger, Phase-referanser | Plain text, scenario-først, montørspråk |
| **Lærebok** | **Eksamensforberedelse** |

**Konklusjon:** Språket er **tydelig forbedret**. Mindre justeringer i titler og sjekkliste-tone — ikke omskriving av hele leksjonen.

---

## 6. App-opplevelse

### Er seksjonskortene riktige?

| Seksjon | Kort-type | Vurdering |
|---------|-----------|-----------|
| exam_relevance | Standard kort | ✅ |
| key_takeaways | Punktliste | ✅ — men innhold overlapper neste |
| how_it_works | Brødtekst | ⚠️ — tre avsnitt uten sub-visning |
| real_world_scenario | Brødtekst × 4 | ⚠️ — titler ikke visuelt distinkte |
| exam_trap | Callout (amber) | ✅ — best kort i leksjonen |
| common_mistakes | Punktliste | ✅ |
| remember | Fremhevet kort | ✅ |

### Bør noen seksjoner slås sammen?

**Ikke i datamodellen.** Eventuelt i **UI senere**:

- Visuelt gruppere «Eksamensfelle» + «Vanlige feil» som «Dette koster poeng på prøven» — reduserer kort-antall uten å endre JSON.

**Anbefaling før migrering:** Nei til sammenslåing nå — behold 7 seksjoner for konsistens med V2 og validator.

### Bør noen fremheves mer?

| Seksjon | Anbefaling |
|---------|------------|
| exam_trap | Allerede fremhevet — **behold** |
| remember | Allerede fremhevet — **behold** |
| real_world_scenario | **Vurder** subtitle-styling på scenario-titler (presentasjon, ikke struktur) |
| exam_relevance | **OK** som åpning — ikke over-fremhev |

### Er noe overflødig i UI?

- **Ikke lenger eget «Nøkkelpunkter»-kort** når document_v2 — riktig beslutning (unngår trippel med key_takeaways).
- **Ikke lenger «Teori»-wrapper** rundt alt — riktig.
- **Ikoner per seksjon** (🎯 ✓ ⚡ …) — subjektivt, men hjelper scanning. **Behold.**

---

## 7. Teknisk arkitektur (produktperspektiv)

### Hva viste seg riktig

| Element | Vurdering |
|---------|-----------|
| `.lesson.json` som kilde | ✅ Lesbart, diff-vennlig, én leksjon = én fil |
| Validator før generate | ✅ Fanget ordgrenser; tvang kvalitet |
| `content_document` JSONB | ✅ App renderer uten parsing |
| `content = NULL` for pilot | ✅ Ingen gammel markdown i DB |
| Generator uten transform | ✅ Det lærlingen skriver er det som lagres |
| Dual-read fallback | ✅ Trygg overgang for u-migrerte leksjoner |

### Hva kan forenkles før skala?

| Element | Anbefaling |
|---------|------------|
| `search_text` + `content_hash` | **Behold** — lav kostnad, nyttig senere |
| `module.meta.json` med K-koder | **Behold i metadata** — ikke i lærlingstekst |
| Validator ordgrenser per seksjon | **Justér prosess** — tillat lengre titler i `exam_trap` uten å telle tittel mot ordgrense, eller egen tittel-unntak |
| 7 separate kort uten collapse | **OK for nå** — ikke forenkle datamodell |
| `lesson-pipeline/` lib | **Behold** — én validator, én generator skalerer |

### Var noe unødvendig?

**Nei.** Ingen arkitektur-komponent bør fjernes. Eneste friksjon er **validator vs. eksamensfelle-titler** — regel-justering, ikke modell-endring.

### Sammenligning gammel vs. ny pipeline

| | Gammel | Pilot |
|---|--------|-------|
| Kilde | `THEORY_*.md` monolitt | `.lesson.json` |
| DB | Markdown i `content` | Strukturert JSONB |
| App | Tekstvegg | Seksjonskort |
| Vedlikehold | 10+ generatorer | 1 validator + 1 generator |
| **Produkt** | **Dårlig** | **God** |

---

## Oppsummeringstabell

| Område | Score (1–5) | Kommentar |
|--------|:-----------:|-----------|
| Lesbarhet | 4 | Mye bedre; noe overlapp |
| Mobil | 4 | Ingen tekstvegg; tett midtseksjon |
| Eksamensverdi | 4 | VV02-gap; ellers sterk |
| Scenarioer | 4 | Ekte; ett scenario bør byttes |
| Språk | 4 | Montør-tone; sjekkliste i blokk 2 |
| App | 4 | Kort fungerer; scenario-titler flate |
| Arkitektur | 5 | Beviselig riktig valg |

---

## Hva fungerer svært bra?

1. **Hele flyten** — `.lesson.json` → validate → generate → Supabase → seksjonsvis app.  
2. **Mobil UX** — fra tekstvegg til scanbare kort med callouts.  
3. **Innholdskvalitet vs. gammel THEORY** — kortere, mer eksamensrettet, ingen markdown.  
4. **Quiz-kobling VV01 og VV03** — scenario og teori matcher spørsmål.  
5. **EXAM_FIRST i praksis** — ingen norm-pynt, ingen modulgrenser i brødtekst.  
6. **Skalerbarhet** — mønsteret for neste 200 leksjoner er åpenbart.

---

## Hva fungerer dårlig?

1. **Overlapp** mellom key_takeaways / how_it_works og exam_trap / common_mistakes.  
2. **VV02 ikke dekket** av dedikert scenario.  
3. **Validator tvang kutt** i eksamensfelle-titler — svekker gjenkjennelse.  
4. **«Slik fungerer det»** fortsatt tett på mobil (ikke vegg, men komprimert).  
5. **Scenario-titler** visuelt like brødtekst i app.

---

## Hva bør forbedres? (innhold + presentasjon — ikke arkitektur)

| # | Forbedring | Prioritet |
|---|------------|-----------|
| 1 | Bytt scenario 2 til **ytterdør/vindu åpen + full ovn** (VV02) — flytt termostat-scenario til L4 eller kutt | Høy |
| 2 | Fjern «Skille romoppvarming og våtromsvarme» fra L1 key_takeaways | Medium |
| 3 | Gjeninnfør fulle eksamensfelle-formuleringer i titler; juster validator (titler unntatt ordtelling) | Høy |
| 4 | Kutt ett overlappende punkt i «Vanlige feil» etter scenario/eksamensfelle-revisjon | Lav |
| 5 | Visuell subtitle på scenario-titler i app (presentasjon) | Medium |
| 6 | Vurder luft i «Slik fungerer det» — del opp første avsnitt i to blocks | Lav |

---

## Hva bør endres før migrering?

### Må endres (blokkerer ikke arkitektur)

- **Innhold:** VV02-scenario + eksamensfelle-titler.  
- **Validator-regel:** Unntak for `callout.title` i ordtelling, eller egen maks for titler.

### Bør endres (anbefalt)

- Redusere overlapp (kutt våtrom-punkt, vurder kutt energitiltak-avsnitt).  
- Scenario-tittel styling i app.

### Skal IKKE endres

- JSONB `content_document`-modell.  
- 7 seksjonsnøkler og rekkefølge.  
- `.lesson.json` som kildeformat.  
- Én validator + én generator.  
- Dual-read fallback.  
- Seksjonskort + callout-pattern.

---

## Hva beholdes uendret?

| Behold | Begrunnelse |
|--------|-------------|
| Hele pipeline-arkitekturen | Bevist fungerende |
| LESSON_CONTENT_STANDARD_V2 (7 blokker) | Fungerer i app |
| EXAM_FIRST som filter | Innholdet følger det allerede |
| Generator uten pedagogisk transform | Riktig prinsipp |
| `content = NULL` for migrerte leksjoner | Unngår dual sannhet |
| module.meta.json sidecar | Metadata utenfor brødtekst |

---

## Beslutning

### **B) Gjør noen mindre forbedringer før migrering.**

### Begrunnelse

**Ikke A (migrer alt nå):** Piloten viser tydelig at arkitekturen og appen er overlegne den gamle løsningen, men én leksjon avslørte **konkrete innholdshull** (VV02) og **prosessfriksjon** (validator vs. eksamensfelle-titler) som vil gjenta seg på 200 leksjoner hvis de ikke fikses først. Å migrere alt nå ville skalert små feil til systematiske problemer.

**Ikke C (stopp — endre arkitektur):** Produktet er objektivt bedre på alle målbare dimensjoner (lesetid, mobil, markdown-fri DB, eksamensfokus). Pipeliene er enkle å forstå. Ingen teknisk dead-end. Problemer er **innholds- og regel-justeringer**, ikke feil datamodell.

**B er riktig:** Gjør 2–3 målrettede forbedringer på piloten (scenario VV02, validator-unntak for callout-titler, fjern overlapp), verifiser at flyten fortsatt fungerer, **deretter** migrer modul for modul. Estimat: lite arbeid — stor reduksjon i risiko for resten av prosjektet.

---

## Neste steg (etter denne evalueringen)

1. Reviser `varmeprinsipper.lesson.json` (VV02-scenario, kutt overlapp).  
2. Juster validator-regel for eksamensfelle-titler.  
3. Re-valider og re-generer seed.  
4. Importer og les leksjonen på mobil én gang til.  
5. **Deretter:** migrer L2–L6 i varme-ventilasjon som mal for første modul-batch.

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0.0 | 2026-06-14 | Første pilot-evaluering — Varmeprinsipper |
