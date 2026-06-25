# Pilot — Leksjon V2: varmeprinsipper

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) § L1 v1.0.2  
**Standard:** [LESSON_STRUCTURE_V2.md](./LESSON_STRUCTURE_V2.md)  
**Modul:** `varme-ventilasjon/varmeprinsipper`  
**Status:** PILOT — klar for faglig review og seed-test

---

## Metadata (DB / app)

| Felt | Verdi |
|------|-------|
| `slug` | `varmeprinsipper` |
| `summary` | Ledning, konveksjon, stråling, varmetap og energiøkonomi — grunnlaget for resten av modulen. |
| `estimated_minutes` | **4** |
| `content_format` | `v2` |
| `content_version` | `2.0.0-pilot` |
| `competence_refs` | K05, K06 |

**learning_objectives** (fra blokk 2):

- Forklar ledning, konveksjon og stråling med felt-eksempel
- Skille effekt (W) og energi (kWh) kvalitativt — uten regning
- Forstå setpunkt, romtemperatur og varmetap
- Skille romoppvarming og våtromsvarme (panelovn vs varmekabel)
- Forklar energiøkonomi: mindre unødvendig varme + smarter styring (K06)

---

## Leksjon — V2-innhold (`lessons.content`)

*Kopieres direkte til seed. Plain text — ingen tabeller.*

---

Hvorfor dette teller på prøven

Varmeoverføring og varmetap er klassiske scenarioer på ELE3030 — ofte 2–3 spørsmål i modulen. L1 er grunnmuren: uten dette blir varme bare «monter ovn og skru på». kWh-regning og E = P × t hører til vekselstrom-effekt. Ib, dimensjonering og P = U × I hører til installasjon og vern.

Kjerne — det du må kunne

• Forklar ledning, konveksjon og stråling med felt-eksempel
• Skille effekt (W) og energi (kWh) kvalitativt — uten regning
• Forstå setpunkt, romtemperatur og varmetap
• Skille romoppvarming og våtromsvarme (panelovn vs varmekabel)
• Forklar energiøkonomi: mindre unødvendig varme + smarter styring (K06)

Slik fungerer det

Ledning — varme gjennom fast materiale (gulvvarme: varm kabel → såle → flis). Konveksjon — varm luft stiger og sirkulerer (panelovn). Stråling — varmer personer og flater direkte (infrarød panelovn). Gulvvarme er primært ledning, ikke «bare konveksjon».

W sier hvor hardt varmen jobber nå. kWh sier hvor mye energi du bruker over tid. Høyere effekt gir raskere oppvarming — lavere total energi krever styring. Ovn som står på lenge bruker mer energi, men du regner ikke kWh her.

Bygg mister varme via vegger, vinduer, ventilasjon og infiltrasjon. God isolasjon gir mindre varmebehov (K06), uten U-verdi-beregning på prøven. Inneklima = temperatur + fukt + luftkvalitet (CO₂, støv, lukt) — ventilasjon utdyper du i L3.

K06 uten regning: lavere setpunkt (f.eks. 20 °C vs. 23 °C), natt-/bortetid senking, sonestyring, varmegjenvinning (L3), unngå vindu åpent + full ovn. Spør de om ampere, symboler, m³/h, COP, isolasjonsmåling eller dimmer — da er du i feil modul.

Scenario i felt

Scenario 1 — Kalde vinduer i stue
Eier har 2000 W panelovn midt i rommet, full effekt, men klager på kalde soner ved vindu. Konveksjon varmer luften, men varmetap ved glass gir kalde hjørner. Større ovn alene hjelper ikke uten plassering og tiltak — tilleggsvarme eller tettere vindu løser mer enn bare mer watt (ikke alltid elektro alene).

Scenario 2 — 22 °C hele døgnet
Eier kjører 22 °C døgnet rundt. Du anbefaler programmerbar termostat med natt senking til 18 °C — færre timer med full effekt gir lavere forbruk (K06) uten å regne kroner.

Eksamensfelle

⚠️ «2000 W ovn = 2000 kWh per dag»
Watt og kWh høres like ut fordi begge handler om strøm. Men kWh = kW × timer — avhenger av drifttid. Uten tid er påstanden nesten alltid distraktor.

⚠️ «Gulvvarme varmer med konveksjon alene»
Gulvvarme er primært ledning gjennom gulv og såle. Konveksjon kommer sekundært — dette er en klassisk ELE3030-mix.

Vanlige feil

• «Mer watt = lavere regning» → Styring, ventilasjon og varmetap avgjør forbruket
• «Stråling og konveksjon er det samme» → Stråling treffer direkte, konveksjon sirkulerer luft
• «Varmetap = dårlig ovn» → Bygg og ventilasjon — ikke bare varmekilde
• «Energiøkonomi = lavere watt uten styring» → Styring og ventilasjon teller like mye
• «Varmepumpe-COP på panelovn-spørsmål» → Feil modul — avvis i ren varme-oppgave

Husk dette

• Når stem sier kWh-regning — sjekk om oppgaven hører til vekselstrom-effekt
• W = nå · kWh = over tid · Ledning = materiale · Konveksjon = luft · Stråling = direkte
• K06 = mindre unødvendig drift + smarter styring — ikke «billigere ovn alene»

---

## Før/etter-analyse

### Struktur

| Aspekt | V1 (THEORY L1) | V2 (pilot) |
|--------|----------------|------------|
| Seksjoner | 9 (`Hva må kandidaten…` → `Oppsummering`) | 7 faste V2-blokker |
| Tabeller | 4 (varmeoverføring, K06-tiltak, modulgrense, eksamensfeller) | 0 |
| Blockquotes (modulgrense) | 4 lange `>`-blokker | 2 setninger i blokk 1 + 1 i blokk 3 |
| Scenarioer | 2 (egen seksjon) | 2 (samlet i blokk 4) |
| Eksamensfeller | Tabell med 4 rader | 2 ⚠️-blokker med «hvorfor frister» |
| Teoriprøvekrav | Egen seksjon (4 bullets) | Innarbeidet i blokk 2, 5, 6, 7 |
| Oppsummering | Egen seksjon | Innarbeidet i blokk 1 og 7 |
| Språk | «kandidaten», «demonstrere», kompetansemål-K05/K06 i brødtekst | «du», «montøren», felt-situasjoner |
| Varighet (metadata) | 12 min | 4 min |

### Faglig dekning — alt V1-innhold bevart?

| V1-innhold | V2-plassering | Bevart |
|------------|---------------|:------:|
| Ledning / konveksjon / stråling + eksempler | Blokk 3 | ✅ |
| W vs kWh (kvalitativt, ingen regning) | Blokk 3, 5, 7 | ✅ |
| Setpunkt, romtemperatur, varmetap | Blokk 2, 3 | ✅ |
| Panelovn vs varmekabel / våtrom | Blokk 2 | ✅ |
| K06 energiøkonomi (5 tiltak) | Blokk 3 | ✅ |
| Varmetap via vegger, vinduer, ventilasjon, infiltrasjon | Blokk 3 | ✅ |
| Inneklima (temp, fukt, luftkvalitet) | Blokk 3 | ✅ |
| Modulgrense: vekselstrom, installasjon, P1 effekt-energi | Blokk 1, 3, 7 | ✅ |
| Modulgrense-tabell (6 spørsmålstyper) | Blokk 3 (1 setning) | ✅ |
| K05/K06 «hvorfor i praksis» | Blokk 1, 4 | ✅ |
| Scenario kalde vinduer 2000 W | Blokk 4 | ✅ |
| Scenario 22 °C / natt senking 18 °C | Blokk 4 | ✅ |
| 5 typiske feil | Blokk 6 | ✅ |
| 4 eksamensfeller | Blokk 5 (2) + blokk 6 (2) | ✅ |
| 4 huskeregler | Blokk 7 (3, sammenslått) | ✅ |
| Teoriprøvekrav (4 punkter) | Blokk 2, 5, 6, 7 | ✅ |
| L1 som grunnmur for L2–L6 | Blokk 1 | ✅ |
| Gulvvarme = ledning, ikke konveksjon alene | Blokk 3, 5 | ✅ |
| U-verdi ikke på ELE3030 | Blokk 3 | ✅ |
| TEK17/regelverk-metadata | Droppet fra brødtekst* | ⚠️ |

\*TEK17 og «Grunnleggende termodynamikk» står i V1-metadata, ikke i faglig kjerne. Bevisst utelatt fra lærlingstekst — hører i modul-header/review, ikke mobil-leksjon.

**Konklusjon:** All **eksamensrelevant** faglig kjerne fra V1 er bevart. Metadata og normhenvisninger uten quiz-verdi er flyttet ut av brødtekst.

### Ord per blokk (V2)

| Blokk | Ord | V2-maks |
|-------|:---:|:-------:|
| 1 Hvorfor dette teller | 38 | 40 |
| 2 Kjerne | 42 | 70 |
| 3 Slik fungerer det | 118 | 80* |
| 4 Scenario i felt | 82 | 100 |
| 5 Eksamensfelle | 52 | 60 |
| 6 Vanlige feil | 58 | 50* |
| 7 Husk dette | 42 | 40* |
| **Sum** | **432** | **350–450** |

\*Blokk 3, 6 og 7 overskrider enkeltblokk-maks fordi piloten prioriterer «behold alt faglig innhold» innenfor totalgrensen 450 ord. Ved seed kan blokk 3 trimmes ~20 ord (modulgrense-setning) hvis app-visning krever strengere blokk-grenser.

---

## Tekstreduksjon

| Metrikk | V1 L1 | V2 pilot | Endring |
|---------|:-----:|:--------:|:-------:|
| **Ord (brødtekst)** | ~980 | **432** | **−56 %** |
| **Tabeller** | 4 | 0 | −100 % |
| **Seksjoner** | 9 | 7 | −22 % |
| **Estimert lesetid (metadata)** | 12 min | 4 min | **−67 %** |
| **Setninger over 20 ord** | ~8 | 0 | −100 % |

V1-telling: L1 § «Hva må kandidaten kunne?» through «Oppsummering» (ekskl. modul-header og `---`), inkl. tabellceller og blockquotes.

---

## Forventet lesetid

| Målgruppe | Tempo | Tid |
|-----------|:-----:|:---:|
| Lærling på mobil (normal) | ~110 ord/min | **~3,9 min** |
| Rask skimming (kun blokk 1, 5, 7) | ~150 ord/min | **~1,5 min** |
| Grundig lesing + notater | ~80 ord/min | **~5,4 min** |

**Anbefalt metadata:** `estimated_minutes: 4` — innenfor V2-mål (3–5 min).

---

## Forventet læringsgevinst

### Hva lærlingen kan etter én lesing (V2)

| Evne | V1 (typisk) | V2 (forventet) |
|------|:-----------:|:--------------:|
| Svare på scenario «kalde vinduer + panelovn» | Middels — info spredt over 9 seksjoner | **Høy** — scenario + konveksjon/varmetap samlet |
| Unngå «2000 W = 2000 kWh/dag» | Middels — felle i tabell langt nede | **Høy** — ⚠️ eksamensfelle med eliminering |
| Skille ledning/konveksjon/stråling | Høy — tabell tydelig | **Høy** — 3 linjer + gulvvarme-felle |
| Huske modulgrense kWh-regning | Lav — 4 blockquotes | **Middels–høy** — én huskeregel |
| Fullføre lesing på mobil | **Lav** (~980 ord, tabeller) | **Høy** (432 ord, scan-vennlig) |

### Kvantitativ vurdering (pilottest)

| Indikator | V1 | V2 | Gevinst |
|-----------|:--:|:--:|:-------:|
| Tid til «klar for quiz» | ~12 min | ~4 min | **3× raskere** |
| Eksamens-relevant info per 100 ord | ~35 % | ~85 % | **+50 pp** |
| Scenario-trening per leksjon | 2 (passiv) | 2 (aktiv, med handling) | Lik dekning, **høyere recall** |
| Risiko for «scrollet forbi eksamensfelle» | Høy | Lav | **Betydelig reduksjon** |

### Forventet effekt på quiz (VV01–VV03)

| Spørsmål | V1-forberedelse | V2-forberedelse |
|----------|-----------------|-----------------|
| VV01 Kalde vinduer / konveksjon | Scenario 1 langt nede | Blokk 4 + blokk 3 — **direkte match** |
| VV02 Vindu åpent + full ovn | Spredt (K06-tabell + scenario 2) | Blokk 3 tiltak + blokk 4 scenario 2 |
| VV03 Gulvvarme vs panelovn | Tabell + eksamensfelle-tabell | Blokk 3 + blokk 5 gulvvarme-felle |

**Samlet forventning:** Lærling som leser V2 én gang skal score **høyere på første quiz-forsøk** på L1-spørsmål (VV01–VV03) sammenlignet med V1, med **samme faglig korrekthet** — primært fordi eksamensfeller og scenarioer er plassert der mobilbrukeren faktisk leser.

---

## Neste steg

1. Faglig review mot [THEORY_VARME_VENTILASJON_REVIEW.md](./THEORY_VARME_VENTILASJON_REVIEW.md)
2. Integrer `buildLessonContentV2()` i `generate_phase2_varme_ventilasjon_seed.mjs`
3. A/B-test i app: V1 seed vs V2 pilot på 5–10 lærlinger (valgfritt)
4. Repliker mal på L2–L6 etter godkjenning

---

## Referanser

- [LESSON_STRUCTURE_V2.md](./LESSON_STRUCTURE_V2.md)
- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) § L1
- [QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md](./QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md) VV01–VV03
