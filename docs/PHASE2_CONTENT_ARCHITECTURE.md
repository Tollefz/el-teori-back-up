# El-Teori — Phase 2 innholdsarkitektur

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Planlegging  
**Eksamen:** ELE3030 (teoriprøve elektrikerfaget)  
**Status:** Planleggingsdokument — ingen kode, ingen SQL  

**Kilder:** [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) · [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) · [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) · [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) · [THEORY_GAP_ANALYSIS.md](./THEORY_GAP_ANALYSIS.md)

---

## Formål

Phase 2 utvider MVP-1 (5 moduler · 25 leksjoner · 100 spørsmål) med **6 nye moduler** som dekker de mest eksamensrelevante hullene identifisert i gap-analyse og eksamensprioritet.

Mål for Phase 2 (disse 6 modulene):

| Metrikk | MVP-1 (ferdig) | Phase 2 (plan) |
|---------|:--------------:|:--------------:|
| Moduler | 5 | **+6 → 11** |
| Leksjoner | 25 | **+33 → 58** |
| Spørsmål | 100 | **+240 → 340** |

**MVP-2-total** etter full Phase 2-produksjon: 15 moduler · **~480 spørsmål** (`varme-ventilasjon` = **20**, ikke 40).

---

## Phase 2-moduler (oversikt)

| # | Modul | Slug | KM | Leksjoner | Spørsmål | Eksamensprioritet |
|---|-------|------|:--:|:---------:|:--------:|:-----------------:|
| P2-01 | NEK 400 | `nek-400-normer` | K01, K02 | 6 | 40 | **Høy** |
| P2-02 | Jording | `jording-potentialutjevning` | K05 | 5 | 40 | **Høy** |
| P2-03 | Vern og selektivitet | `vern-selektivitet` | K05 | 6 | 40 | **Høy** |
| P2-04 | Feilsøking | `feilsoking-verifikasjon` | K14, K15, K20 | 5 | 40 | **Høy** |
| P2-05 | Vekselstrøm | `vekselstrom-effekt` | K05, K06 (delvis) | 6 | 40 | **Middels–høy** |
| P2-06 | Kretsskjema | `kretsskjemaer-symboler` | K05, K08 (delvis) | 5 | 40 | **Middels–høy** |
| | **Sum Phase 2 (dette dokumentet)** | | | **33** | **240** | |

---

## Produksjonsrekkefølge (anbefalt)

Rekkefølgen bygger på Phase 1-avhengigheter og eksamensvekt:

```
1. Kretsskjema        ← utvider P1 intro, lav teknisk risiko for duplikat
2. Vekselstrøm        ← grunnlag for effektfaktor og inntak (K05)
3. NEK 400            ← normgrunnlag før dypere installasjon
4. Jording            ← forutsetter TN/PE fra P1 + NEK-kontekst
5. Vern og selektivitet ← krever Ohms lov, kabel/vern-intro fra P1
6. Feilsøking         ← integrerer måling, skjema og vern fra P1 + P2
```

---

## P2-01 — NEK 400

| Felt | Verdi |
|------|-------|
| **Slug** | `nek-400-normer` |
| **Tittel** | NEK 400 og installasjonsnormer |
| **Beskrivelse** | Forholdet mellom FEL og NEK 400, normstruktur, tabelloppslag og praktisk anvendelse av installasjonsnormen i typiske elektrikeroppgaver. |
| **Kompetansemål** | **K01** (planlegging og dokumentasjon) · **K02** (risikovurdering og beskyttelse) |
| **Kjerneelement** | Lover og forskrifter |
| **Estimert spørsmål** | **40** (6 leksjoner × 4 + 16 modul-øving) |
| **Eksamensrelevans** | **Høy** — ELE3030 tester konsekvent FEL ↔ NEK 400-forhold, tabellbruk (Iz, forlegning, vern) og «hvor finner jeg kravet?». Typisk 8–12 % av prøven. |
| **exam_weight (forslag)** | 0.10 |

### Modul-læringsmål

Etter modulen skal kandidaten kunne:

- Forklare forholdet mellom FEL (lov/forskrift) og NEK 400 (norm)
- Navigere i NEK 400s kapittelstruktur og finne relevant krav
- Bruke tabelloppslag for strømtålighet (Iz) og forlegningsfaktorer (intro)
- Skille normkrav fra interne bedriftsrutiner og FEL-minimum
- Anvende NEK 400 i typiske bolig- og nærings-scenarioer på eksamen

### Leksjoner

| # | Slug | Tittel | Varighet | Spørsmål |
|---|------|--------|:--------:|:--------:|
| L1 | `fel-nek-forhold` | FEL og NEK 400 — forhold og hierarki | 12 min | 4 |
| L2 | `nek-struktur` | NEK 400 — struktur og kapitteloversikt | 12 min | 4 |
| L3 | `normkrav-praksis` | Normkrav i praksis — hva er obligatorisk? | 10 min | 4 |
| L4 | `tabelloppslag-iz` | Tabelloppslag — strømtålighet Iz (intro) | 12 min | 4 |
| L5 | `forlegning-faktorer` | Forlegning og derating (intro) | 10 min | 4 |
| L6 | `nek-eksamen` | NEK 400 på teoriprøven — typiske oppgavetyper | 10 min | 4 |

**Per leksjon — læringsmål:**

**L1 — FEL og NEK 400**
- Forklare at FEL setter minstekrav, NEK 400 viser anerkjent praksis
- Skille lov/forskrift, norm og internkontroll
- Vurdere når NEK 400 er referansen i praksis

**L2 — NEK 400 struktur**
- Kjenne hoveddelene i NEK 400 (generelt, beskyttelse, utstyr, spesialinstallasjoner)
- Finne krav om beskyttelse, jording og dimensjonering
- Bruke innholdsfortegnelse og emneindeks effektivt

**L3 — Normkrav i praksis**
- Identifisere hva som er NEK-krav vs. valgfri god praksis
- Relatere NEK-krav til FEL § om verifikasjon og dokumentasjon
- Tolke «skal»-formuleringer i normtekst

**L4 — Tabelloppslag Iz**
- Slå opp strømtålighet Iz for typisk kabeltype og forlegning
- Skille Iz, In og Ib i verndimensjonering (intro)
- Unngå vanlige tabellfeil på eksamen

**L5 — Forlegning og derating**
- Forklare hvordan forlegningsmåte påvirker strømtålighet
- Kjenne grupper av forlegning (referansemetoder, intro)
- Vurdere når flere kabler i samme føring krever reduksjon

**L6 — NEK på eksamen**
- Gjenkjenne oppgavetyper som krever normforståelse uten full tabell
- Eliminere distraktorer som blander FEL, NEK og internkontroll
- Knytte normkrav til konkrete installasjonsscenarioer

### Avhengigheter Phase 1

| Phase 1-leksjon | Avhengighet |
|-----------------|-------------|
| `fel-forskrifter/fel-innledning` | FEL-definisjoner og virkeområde — utgangspunkt for FEL ↔ NEK |
| `sikkerhet/internkontroll-hms` | Skille internkontroll (hvordan) fra norm (hva) |
| `installasjon/kabel-dimensjonering` | Grunnleggende Ib/Iz/In — utvides med tabelloppslag |
| `fel-forskrifter/beskyttelse-sjokk` | NEK kap. beskyttelse kobles til FEL-krav allerede introdusert |

---

## P2-02 — Jording

| Felt | Verdi |
|------|-------|
| **Slug** | `jording-potentialutjevning` |
| **Tittel** | Jording og potentialutjevning |
| **Beskrivelse** | Beskyttelsesjording, potentialutjevning, TN/TT/IT (oversikt), PEN/PE/N og krav til jordingsanlegg i norske lavspenningsinstallasjoner. |
| **Kompetansemål** | **K05** (fordelingssystemer — jordingssystem og dimensjonering) |
| **Kjerneelement** | Fagmessig utførelse |
| **Estimert spørsmål** | **40** (5 × 4 + 20 modul-øving) |
| **Eksamensrelevans** | **Høy** — TN-system, PE, potentialutjevning og jordfeilstrøm er kjernestoff. Ofte integrert i vern-, måle- og feilsøkingsoppgaver. |
| **exam_weight (forslag)** | 0.09 |

### Modul-læringsmål

- Forklare formål med beskyttelsesjord (PE) og potentialutjevning
- Skille TN-, TT- og IT-systemer på oversiktsnivå (Norge = TN)
- Beskrive PEN/PE/N i fordelingssystemet og splittpunkt
- Kjenne krav til potentialutjevning i våtrom og fordelingstavle
- Relatere jording til RCD, loop impedance og rask vernutløsning

### Leksjoner

| # | Slug | Tittel | Varighet | Spørsmål |
|---|------|--------|:--------:|:--------:|
| L1 | `jording-formaal` | Formål med jording og beskyttelsesjord | 10 min | 4 |
| L2 | `tn-tt-it` | TN-, TT- og IT-systemer (oversikt) | 12 min | 4 |
| L3 | `pen-pe-n` | PEN, PE og N — roller og splittpunkt | 12 min | 4 |
| L4 | `potentialutjevning` | Potentialutjevning og utjevningsledere | 10 min | 4 |
| L5 | `jordingsanlegg` | Jordingsanlegg, jordelektrode og måling (teori) | 12 min | 4 |

**Per leksjon — læringsmål:**

**L1 — Formål med jording**
- Forklare PE som feilstrømvei og berøringssbeskyttelse
- Skille jording (PE) fra nøytral (N) og arbeidsstrøm
- Kjenne konsekvens av brutt eller feilkoblet PE

**L2 — TN/TT/IT**
- Beskrive TN-systemets prinsipp (jord tilbake via PEN/PE)
- Skille TT (lokal jordelektrode) og IT (isolasjon) — kun oversikt
- Begrunne hvorfor TN dominerer i norske boliger

**L3 — PEN, PE og N**
- Forklare PEN i inntak og splitt til PE + N i tavle
- Identifisere riktig leder i stikkontakt og tavle
- Unngå eksamensfeller (bryter i N, PE som arbeidsleder)

**L4 — Potentialutjevning**
- Forklare utjevning mellom rør, kapslinger og våtromsmetall
- Kjenne krav i våtrom og ved fordelingstavle
- Skille hovedutjevning og supplerende utjevning

**L5 — Jordingsanlegg**
- Beskrive jordelektrode, jordleder og hovedjordingsklemme
- Relatere jordingsmotstand/loop til vernutløsning (teori)
- Kjenne når jordingsanlegg skal verifiseres

### Avhengigheter Phase 1

| Phase 1-leksjon | Avhengighet |
|-----------------|-------------|
| `installasjon/jording-potential` | **Intro** — utvides til full modul; unngå duplikat ved å merke P1 som «grunnlag» |
| `maleteknikk/jordingsmotstand` | Målemetode og loop impedance — praksis kobles i L5 |
| `fel-forskrifter/jordfeil-rcd` | Jordfeil + RCD forutsetter PE-feilstrømvei |
| `fel-forskrifter/beskyttelse-sjokk` | Beskyttelse ved automatisk utkobling krever jordingsystem |
| `grunnleggende-elektrisitet/kretsskjema-grunnlag` | L–N–PE strømvei og normal drift |
| `installasjon/fordelingstavle` | PE-skinne, hovedjordingsklemme |

---

## P2-03 — Vern og selektivitet

| Felt | Verdi |
|------|-------|
| **Slug** | `vern-selektivitet` |
| **Tittel** | Vern, koordinering og selektivitet |
| **Beskrivelse** | Dypere behandling av overstrømsvern, RCD-koordinering, selektivitet (strøm, tid, energi) og konsekvenser av feil vernvalg — utover Phase 1-intro. |
| **Kompetansemål** | **K05** (dimensjonere ledning, kabel og vern) |
| **Kjerneelement** | Fagmessig utførelse |
| **Estimert spørsmål** | **40** (6 × 4 + 16 modul-øving) |
| **Eksamensrelevans** | **Høy** — vernvalg (B/C/D, In, RCD), selektivitet og koordinering er blant de mest testede K05-temaene. Regneoppgaver og scenarioer med feil vern. |
| **exam_weight (forslag)** | 0.10 |

**Merk:** Full kabeldimensjonering med tabeller ligger i separat modul `vern-kabel-dimensjonering` (Phase 2 utvidelse). Denne modulen fokuserer på **vern og selektivitet**.

### Modul-læringsmål

- Velge vern etter lasttype (B/C/D) og belastning
- Koordinere In, Iz og Ib etter grunnregelen
- Forklare selektivitet mellom hovedvern og gruppevern
- Beskrive RCD-selektivitet (30 mA / 300 mA, tidsforsinkelse)
- Vurdere konsekvenser av feil vernvalg (brann, nuisance tripping, manglende beskyttelse)

### Leksjoner

| # | Slug | Tittel | Varighet | Spørsmål |
|---|------|--------|:--------:|:--------:|
| L1 | `vern-typer` | Overstrømsvern — typer og karakteristikker | 12 min | 4 |
| L2 | `vern-koordinering` | Koordinering In, Iz og Ib | 12 min | 4 |
| L3 | `selektivitet-grunnlag` | Selektivitet — grunnprinsipp | 10 min | 4 |
| L4 | `selektivitet-rcd` | Selektivitet mellom RCD-er | 12 min | 4 |
| L5 | `hoved-gruppe` | Hovedvern vs. gruppevern | 10 min | 4 |
| L6 | `vern-feil` | Feil vernvalg — konsekvenser og eksamen | 10 min | 4 |

**Per leksjon — læringsmål:**

**L1 — Vern-typer**
- Skille MC B, C og D etter lasttype og innrush
- Tolke merking på automatsikring (B16, C20 osv.)
- Velge karakteristikk for bolig, motor og transformator (intro)

**L2 — Koordinering In/Iz/Ib**
- Anvende regelen Iz ≥ In ≥ Ib
- Forklare konsekvens av for stort og for lite vern
- Koble vernvalg til kabel dimensjon (referanse til P1/P2 kabel)

**L3 — Selektivitet grunnlag**
- Forklare strøms-, tids- og energiselektivitet (oversikt)
- Begrunne hvorfor bare én kurs skal løse ut ved lokal feil
- Gjenkjenne selektivitetskrav i bolig/næring

**L4 — RCD-selektivitet**
- Beskrive 30 mA gruppe vs. 300 mA hoved-RCD
- Forklare tidsforsinkelse (S-type) og hierarki
- Løse scenarioer med jordfeil på én kurs

**L5 — Hoved- vs. gruppevern**
- Skille hovedverns og gruppeverns rolle
- Vurdere selektivitet ved kortslutning i tavle vs. kurs
- Tolke enlinjeskjema med vernhierarki

**L6 — Feil vernvalg**
- Identifisere typiske feil (oversized vern, feil karakteristikk, manglende RCD)
- Kjenne eksamensdistraktorer (energiforbruk, «automatisk selektivitet»)
- Anvende sjekkliste for vernvalg under prøve

### Avhengigheter Phase 1

| Phase 1-leksjon | Avhengighet |
|-----------------|-------------|
| `installasjon/vern-selektivitet` | **Intro** — utvides; P1 dekker hoved/gruppe og 300/30 mA-eksempel |
| `fel-forskrifter/overstrom-beskyttelse` | Overlast vs. kortslutning, vernfunksjon |
| `fel-forskrifter/jordfeil-rcd` | RCD-grunnlag før selektivitet L4 |
| `installasjon/kabel-dimensjonering` | Ib og Iz i koordinering L2 |
| `grunnleggende-elektrisitet/ohms-lov` | Kortslutningsstrøm og vernutløsning |
| `installasjon/fordelingstavle` | Vernhierarki i praksis |
| `installasjon/inntak-kurser` | Hovedvern og kursfordeling |

---

## P2-04 — Feilsøking

| Felt | Verdi |
|------|-------|
| **Slug** | `feilsoking-verifikasjon` |
| **Tittel** | Feilsøking og verifikasjon |
| **Beskrivelse** | Systematisk feilsøkingsmetode, verifikasjon ved ferdigstillelse og periodisk kontroll, dokumentasjon og vurdering av anleggets tilstand. |
| **Kompetansemål** | **K14** (feilsøking og vedlikehold) · **K15** (tilstand og kvalitet) · **K20** (dokumentasjon — delvis) |
| **Kjerneelement** | Planlegging, risikovurdering og verifikasjon |
| **Estimert spørsmål** | **40** (5 × 4 + 20 modul-øving) |
| **Eksamensrelevans** | **Høy** — strukturert feilsøking, verifikasjon etter endring, og «hva gjør du først?»-oppgaver er standard på ELE3030. |
| **exam_weight (forslag)** | 0.09 |

### Modul-læringsmål

- Anvende en strukturert feilsøkingsmetode (observe → isoler → mål → konkluder)
- Skille feilsøking fra rutinemessig verifikasjon ved ny installasjon
- Velge riktig målemetode for gitt symptom (jordfeil, kortslutning, åpen krets)
- Dokumentere funn og tiltak i tråd med internkontroll
- Vurdere om anlegg er egnet til fortsatt drift (K15)

### Leksjoner

| # | Slug | Tittel | Varighet | Spørsmål |
|---|------|--------|:--------:|:--------:|
| L1 | `feilsoking-metode` | Systematisk feilsøkingsmetode | 12 min | 4 |
| L2 | `symptom-arsak` | Symptom → sannsynlig årsak | 10 min | 4 |
| L3 | `verifikasjon-ferdig` | Verifikasjon ved ferdigstillelse | 12 min | 4 |
| L4 | `verifikasjon-endring` | Verifikasjon etter endring og reparasjon | 10 min | 4 |
| L5 | `dokumentasjon-funn` | Dokumentasjon, tilstandsvurdering og anbefaling | 10 min | 4 |

**Per leksjon — læringsmål:**

**L1 — Feilsøkingsmetode**
- Beskrive trinnvis fremgangsmåte (sikkerhet → informasjon → måling → tiltak)
- Knytte metode til risikovurdering og FSE
- Unngå «trial and error» uten avspenning

**L2 — Symptom og årsak**
- Koble symptomer (RCD utløser, sikring løser ut, ingen spenning) til sannsynlige årsaker
- Prioritere mest sannsynlige feil basert på anleggstype
- Bruke skjema og enlinjeskjema som feilsøkingsverktøy

**L3 — Verifikasjon ferdigstillelse**
- Kjenne obligatoriske kontroller ved ny installasjon (visuell, funksjon, måling)
- Skille isolasjonsmåling, jordingsmåling og spenningsprøve
- Tolke akseptkriterier (intro)

**L4 — Verifikasjon etter endring**
- Verifisere at endring ikke har forringet beskyttelse eller selektivitet
- Måle etter reparasjon av jordfeil eller kortslutning
- Vurdere når ny risikovurdering kreves

**L5 — Dokumentasjon og tilstand**
- Dokumentere funn, tiltak og anbefalinger
- Vurdere tilstand (god, avvik, umiddelbar fare) — K15
- Kjenne når reparasjon vs. utskifting er riktig (intro K14)

### Avhengigheter Phase 1

| Phase 1-leksjon | Avhengighet |
|-----------------|-------------|
| `maleteknikk/maleinstrumenter` | Riktig instrument per feiltype |
| `maleteknikk/isolasjonsmotstand` | Verifikasjon og isolasjonssvikt |
| `maleteknikk/jordingsmotstand` | Jordfeil og loop impedance |
| `maleteknikk/sikker-maling` | Sikker rekkefølge ved feilsøking |
| `sikkerhet/arbeid-ved-spenning` | Avspenning før feilsøking |
| `sikkerhet/risikovurdering` | Risikovurdering før inngrep |
| `grunnleggende-elektrisitet/kretsskjema-grunnlag` | Lesing av skjema under feilsøking |
| `installasjon/fordelingstavle` | Startpunkt for mange feil |
| `fel-forskrifter/jordfeil-rcd` | RCD-feilsøking |

**Phase 2-avhengigheter:** `kretsskjemaer-symboler` (skemalesing), `jording-potentialutjevning`, `vern-selektivitet` — anbefalt **produksert før** feilsøking.

---

## P2-05 — Vekselstrøm

| Felt | Verdi |
|------|-------|
| **Slug** | `vekselstrom-effekt` |
| **Tittel** | Vekselstrøm og effekt |
| **Beskrivelse** | AC-grunnlag, sinuskurve, frekvens, effektfaktor, aktiv/reaktiv effekt og relevans for inntak og dimensjonering. |
| **Kompetansemål** | **K05** (effektfaktor ved inntak) · **K06** (delvis — energieffektiv drift) |
| **Kjerneelement** | Fagmessig utførelse · Energieffektivisering |
| **Estimert spørsmål** | **40** (6 × 4 + 16 modul-øving) |
| **Eksamensrelevans** | **Middels–høy** — AC/DC, 50 Hz, P = U × I og effektfaktor ved inntak er vanlige oppgaver. Grunnlag for trefase og komfyrkurs senere. |
| **exam_weight (forslag)** | 0.07 |

### Modul-læringsmål

- Forklare vekselstrøm vs. likestrøm og relevans i norsk nett
- Beskrive sinuskurve, frekvens (50 Hz) og periode
- Beregne aktiv effekt P = U × I for resistiv last
- Forklare effektfaktor og konsekvens for inntak (intro)
- Skille aktiv, reaktiv og tilsynelatende effekt (oversikt)

### Leksjoner

| # | Slug | Tittel | Varighet | Spørsmål |
|---|------|--------|:--------:|:--------:|
| L1 | `ac-grunnlag` | Vekselstrøm — grunnlag og norske forhold | 10 min | 4 |
| L2 | `sinus-frekvens` | Sinuskurve, frekvens og periode | 10 min | 4 |
| L3 | `ac-effekt` | Effekt i AC-kretser (resistiv last) | 12 min | 4 |
| L4 | `effektfaktor` | Effektfaktor cos φ — intro | 12 min | 4 |
| L5 | `inntak-effektfaktor` | Effektfaktor ved inntak og hovedsikring | 10 min | 4 |
| L6 | `ac-eksamen` | Vekselstrøm på teoriprøven | 10 min | 4 |

**Per leksjon — læringsmål:**

**L1 — AC-grunnlag**
- Skille AC og DC med norske eksempler (nettleveranse vs. batteri)
- Forklare hvorfor nettet er vekselstrøm
- Kjenne 230 V / 400 V AC som standardverdier

**L2 — Sinus og frekvens**
- Beskrive sinusformet spenning og strøm
- Definere frekvens (50 Hz) og periode
- Relatere frekvens til norske nettforhold

**L3 — Effekt i AC**
- Beregne P = U × I for resistiv AC-last
- Skille effekt og energi (Wh/kWh)
- Anvende på enkle oppvarmings- og belysningskretser

**L4 — Effektfaktor**
- Definere effektfaktor cos φ (intro)
- Forklare aktiv vs. reaktiv effekt (oversikt)
- Kjenne at motorer og transformatorer gir cos φ < 1

**L5 — Effektfaktor ved inntak**
- Beskrive hvordan lav cos φ påvirker inntaksstrøm
- Kjenne behov for kompensering (intro, K05)
- Dimensjonere hovedsikring med effektfaktor i betraktning (grunnleggende)

**L6 — AC på eksamen**
- Gjenkjenne AC-relaterte distraktorer (DC, puls, feil spenningstype)
- Løse typiske regneoppgaver med 230 V AC
- Koble AC-forståelse til vern og dimensjonering

### Avhengigheter Phase 1

| Phase 1-leksjon | Avhengighet |
|-----------------|-------------|
| `grunnleggende-elektrisitet/elektriske-storrelser` | AC/DC intro — utvides |
| `grunnleggende-elektrisitet/effekt-energi` | P = U × I og kWh — utvides til AC |
| `grunnleggende-elektrisitet/ohms-lov` | Resistiv AC og Ohms lov |
| `installasjon/inntak-kurser` | Inntak og hovedsikring — kobles i L5 |
| `installasjon/kabel-dimensjonering` | Strømberegning med effektfaktor |

---

## P2-06 — Kretsskjema

| Felt | Verdi |
|------|-------|
| **Slug** | `kretsskjemaer-symboler` |
| **Tittel** | Kretsskjemaer og symboler |
| **Beskrivelse** | Enlinje-, strøm- og koblingsskjemaer etter IEC/NEK-symbolstandard, dokumenttyper og praktisk skjemalesing for montasje og feilsøking. |
| **Kompetansemål** | **K05** (planlegge og dokumentere installasjon) · **K08** (delvis — tegninger og spesifikasjoner) |
| **Kjerneelement** | Fagmessig utførelse |
| **Estimert spørsmål** | **40** (5 × 4 + 20 modul-øving) |
| **Eksamensrelevans** | **Middels–høy** — skjematype vs. plantegning, symbolgjenkjenning og enlinjeskjema testes ofte integrert. Lav risiko for duplikat med P1 hvis P1 merkes «intro». |
| **exam_weight (forslag)** | 0.07 |

### Modul-læringsmål

- Skille enlinje-, strøm- og koblingsskjema fra plantegning
- Gjenkjenne vanlige IEC/NEK-symboler (vern, bryter, stikk, RCD, motor)
- Tolke enlinjeskjema for kursoversikt og vernhierarki
- Relatere skjema til praktisk kobling i tavle og felt
- Bruke skjema som verktøy ved feilsøking og planlegging

### Leksjoner

| # | Slug | Tittel | Varighet | Spørsmål |
|---|------|--------|:--------:|:--------:|
| L1 | `skjematyper` | Skjematyper — enlinje, strøm, kobling, plantegning | 10 min | 4 |
| L2 | `symboler-grunnlag` | Symboler — grunnleggende komponenter | 12 min | 4 |
| L3 | `symboler-vern` | Symboler — vern, RCD og brytere | 10 min | 4 |
| L4 | `enlinjeskjema` | Enlinjeskjema — lesing og tolkning | 12 min | 4 |
| L5 | `skjema-praksis` | Skjema i praksis — montasje og feilsøking | 10 min | 4 |

**Per leksjon — læringsmål:**

**L1 — Skjematyper**
- Skille kretsskjema (elektrisk logikk) fra plantegning (fysisk plassering)
- Navngi enlinje-, strøm- og koblingsskjema
- Velge riktig dokumenttype for gitt oppgave

**L2 — Symboler grunnlag**
- Gjenkjenne symbol for spenning, motstand, bryter, stikkontakt
- Kjenne L, N og PE i koblingsskjema
- Tolke enkel strømvei fra symboler

**L3 — Symboler vern**
- Gjenkjenne symbol for automatsikring, RCD og overspenningsvern
- Skille seriekoblet vern og RCD i skjema
- Relatere symbol til fysisk komponent i tavle

**L4 — Enlinjeskjema**
- Lese kursoversikt, vernstørrelse og kabeltype fra enlinjeskjema
- Identifisere hovedvern, gruppevern og RCD-hierarki
- Slå av riktig kurs basert på enlinjeskjema (scenario)

**L5 — Skjema i praksis**
- Koble koblingsskjema til fysisk montering
- Bruke enlinjeskjema ved feilsøking
- Unngå eksamensfeller (plantegning, pris, jordingsmotstand som «skjema»)

### Avhengigheter Phase 1

| Phase 1-leksjon | Avhengighet |
|-----------------|-------------|
| `grunnleggende-elektrisitet/kretsskjema-grunnlag` | **Intro** — spørsmål 17–20; utvides med symboler og skjematyper |
| `grunnleggende-elektrisitet/serie-parallell` | Forstå kobling i skjema |
| `installasjon/fordelingstavle` | Tavlekomponenter i enlinjeskjema |
| `installasjon/vern-selektivitet` | Vernhierarki i skjema L4 |
| `fel-forskrifter/jordfeil-rcd` | RCD-symbol og plassering |

---

## Avhengighetsmatrise (Phase 1 → Phase 2)

```
                    P2-moduler
                 NEK  Jord  Vern  Feil  AC  Skjema
P1 grunnleggende  ·    ·     ·     ·    ●    ●●
P1 sikkerhet      ●    ·     ·     ●●   ·    ·
P1 FEL            ●●   ●●    ●●    ●    ·    ·
P1 måleteknikk    ·    ●●    ·     ●●●  ·    ·
P1 installasjon   ●●   ●●    ●●●   ●●   ●●   ●●

●●● = sterk avhengighet   ●● = viktig   ● = relevant   · = svak
```

**Anbefalt lesesti for kandidaten etter Phase 1:**

1. `kretsskjemaer-symboler` (bygger på P1 L5)
2. `vekselstrom-effekt` (bygger på P1 L1–L3)
3. `nek-400-normer` (normgrunnlag)
4. `jording-potentialutjevning` + `vern-selektivitet` (parallelt mulig)
5. `feilsoking-verifikasjon` (integrerer alt)

---

## Spørsmålsfordeling (240 nye)

| Modul | Leksjon-quiz (4×n) | Modul-øving | Sum |
|-------|:------------------:|:-----------:|:---:|
| NEK 400 | 24 | 16 | 40 |
| Jording | 20 | 20 | 40 |
| Vern og selektivitet | 24 | 16 | 40 |
| Feilsøking | 20 | 20 | 40 |
| Vekselstrøm | 24 | 16 | 40 |
| Kretsskjema | 20 | 20 | 40 |
| **Sum** | **132** | **108** | **240** |

**Standard per leksjon (som Phase 1):**
- 4 flervalgsspørsmål (A–D, ett riktig)
- Mikroleksjon-forklaring med §8 «Hvordan tenke på teoriprøven»
- Vanskelighet 2–4 (Phase 2 tyngre mot eksamen)

**Modul-øving:** 16–20 spørsmål uten `lesson_id`, `context_type = module_practice`, blandet vanskelighet.

---

## Eksamensrelevans — oppsummert

| Modul | ELE3030-vekt | Typiske oppgavetyper |
|-------|:------------:|----------------------|
| NEK 400 | Høy | FEL vs. NEK, tabelloppslag, «hvor finner jeg kravet?» |
| Jording | Høy | TN/PE/PEN, potentialutjevning, jordfeilstrøm |
| Vern og selektivitet | Høy | B/C/D, In/Iz/Ib, RCD-hierarki, feil vern |
| Feilsøking | Høy | Metode, rekkefølge, verifikasjon, «hva først?» |
| Vekselstrøm | Middels–høy | AC/DC, 50 Hz, P = UI, cos φ ved inntak |
| Kretsskjema | Middels–høy | Skjematype, symboler, enlinjeskjema |

---

## Forhold til eksisterende dokumentasjon

| Dokument | Endring i Phase 2 |
|----------|-------------------|
| `CONTENT_ARCHITECTURE.md` | Modul T02, T03, T08, T10, T12, T13 (delvis) — detaljert her |
| `LESSON_STRUCTURE.md` | Utvides med Phase 2-leksjoner (33 nye) |
| `THEORY_GAP_ANALYSIS.md` | Gap lukkes for NEK-tabeller, selektivitet, AC, skjemasymboler |
| Phase 1 quiz (100) | Uendret — Phase 2 refererer, dupliserer ikke spørsmål 17–20 uten merking |

**Duplikatstrategi:** Phase 1-leksjoner som `kretsskjema-grunnlag`, `jording-potential` og `vern-selektivitet` beholdes som **intro**. Phase 2-moduler bygger videre; quiz-spørsmål skal teste **dybde**, ikke repetere identiske stems.

---

## Neste steg (ikke i denne planen)

1. Godkjenne modul- og leksjonsliste
2. Skrive `LESSON_STRUCTURE_PHASE2.md` med full teori-spesifikation
3. Produsere teori (300–800 ord per leksjon) med FEL/NEK-referanser
4. Quiz-utkast (240 spørsmål) + mikroleksjon-forklaringer
5. Seed-integrasjon (`content_version: 2.0.0`) — egen sprint

---

## Referanser

- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) — full 23-moduls pensum
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) — MVP-2 prioritering
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) — K01–K20 mapping
- [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) — Phase 1-leksjoner
- [THEORY_GAP_ANALYSIS.md](./THEORY_GAP_ANALYSIS.md) — identifiserte hull
- [QUIZ_EXPLANATIONS_PHASE1_V4.md](./QUIZ_EXPLANATIONS_PHASE1_V4.md) — forklaringsformat for Phase 2
