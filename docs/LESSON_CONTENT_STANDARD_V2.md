# Leksjonsinnhold — Standard V2

**Status:** Autoritativ standard for all fremtidig ELE3030-teori  
**Versjon:** 2.1.0  
**Gjelder fra:** 2026-06-14  
**Overordnet av:** [EXAM_FIRST_PRINCIPLE.md](./EXAM_FIRST_PRINCIPLE.md) · [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md)

---

## Formål

Hver teorileksjon skal føles som **én scene med en erfaren elektriker** — kort, praktisk, og rettet mot **ett typisk prøvespørsmål**.

Lærlingen leser på mobil, har **2–3 minutter**, og skal gå rett til quiz med **gjenkjennelse** — ikke «hvilken av fem idéer var dette?».

---

## Mikrolæring — produksjonsstandard

> **Én leksjon = én eksamensidé.**

| Parameter | Standard | Unntak (koherent triplett) |
|-----------|:--------:|:------------------------:|
| Eksamensidéer | **1** | Opptil **3** (samme idé-familie) |
| Quiz-spørsmål | **1–2** | Opptil **3** |
| Oppdrag (befaring) | **1–2** | Opptil **3** |
| Lesetid | **2–3 min** | Maks **4 min** |
| Ord | **150–250** | Maks **350** |

### Splitt leksjonen når

- flere **systemer** introduseres
- flere **scenario-typer** kreves
- montøren forklarer **flere uavhengige koncepter**
- teksten føles som et **kapittel**

**Eksempel:** «Elektrisk oppvarming» (5 quiz) → 5 mikroleksjoner — ikke 1 leksjon med 5 oppdrag.

Se [MICROLESSON_RESEARCH.md](./MICROLESSON_RESEARCH.md).

---

## Format — hva som gjelder ny produksjon

| Format | Status | Bruk |
|--------|--------|------|
| **Befaring v3** (`format: "befaring"`) | **Standard** | All ny produksjon — se [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md) |
| **7-blokker V2** (plain text) | **Legacy** | Fallback for eldre leksjoner — ikke mal for nye |

Nytt innhold skal **ikke** skrives som 7-blokker med mindre befaring ikke er mulig — da gjelder mikrolæringens lengde (**150–250 ord**), ikke 300–500.

---

## Befaring v3 — påkrevd struktur (standard)

Hver mikroleksjon følger [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md):

```
Hook
  ↓
Oppdrag (1–2; 3 ved triplett)
  Situasjon → Mange tror (valgfri) → Tenk et øyeblikk → Montøren → På prøven
  ↓
Ta med deg (1–3 setninger, samme idé)
```

### Metadata (redaktør)

| Felt | Standard | Triplett |
|------|:--------:|:--------:|
| `title` | Spiss, handlingsbar | Emne + variant OK |
| `summary` | Maks 25 ord | |
| `estimated_minutes` | **2–3** | **4** |
| `quiz` knyttet | **1–2** spørsmål | **3** |

**Tittel — god mikroleksjon:**
- «Panelovn og brennbart materiale»
- «Varmekabel — klipp og skjøt»

**Tittel — unngå (emne-bucket):**
- «Elektrisk oppvarming — panelovn, varmekabel og gulvvarme» *(som én leksjon)*

### Lengde (befaring v3)

| Metrikk | Standard | Hard grense (triplett) |
|---------|:--------:|:----------------------:|
| Total ord | 150–250 | **350** |
| Lesetid | 2–3 min | **4 min** |
| Oppdrag | 1–2 | **3** |
| Ta med deg | 1–3 punkter | **3** (samme idé) |
| Ord per setning | 8–16 | maks 20 |

Hvis over grense: **splitt leksjon** — ikke komprimer flere idéer.

---

## Eksempel — mikroleksjon (god)

**Modul:** Varme og ventilasjon · **Leksjon:** Panelovn og brennbart · **Quiz:** VV04 · **~180 ord · 2 min**

**Hook:** «Gardina henger rett over ovnen — kan dere se på det før vi starter badet?»

**Oppdrag — Stue · panelovn**
- *Situasjon:* Gardin 15 cm fra 2000 W ovn. «Den har stått slik i ti år.»
- *Tenk:* Hva er det første du gjør?
- *Mange tror:* «Regn Ib først.»
- *Montør:* Flytt gardin — dette brenner. Produsentens avstand først, ikke dimensjonering.
- *På prøven:* «Skru ned watt» løser ikke brannfare.

**Ta med deg:** Gardin og ovn — avstand før sikring.

---

## Eksempel — triplett-unntak (god)

**Modul:** Varme og ventilasjon · **Leksjon:** Varmeprinsipper · **Quiz:** VV01–03 · **~250 ord · 4 min**

Tre oppdrag — **samme idé-familie** (varmetap/varmeoverføring). Dokumentert unntak i review. Se `content/lessons/varme-ventilasjon/varmeprinsipper.lesson.json`.

**Ikke bruk triplett som unnskyldning for fem ulike systemer.**

---

## Eksempel — for bred leksjon (dårlig)

**Leksjon:** Elektrisk oppvarming (1 leksjon · 5 quiz · stue+bad+kjeller)

**Hvorfor dårlig:** Fem distinkte idéer · komprimert montør-monolog · VV08 mangler · kapittel-følelse.

**Riktig:** Fem mikroleksjoner — én per quiz-idé.

---

## Legacy: 7 blokker (kun eldre innhold)

*Følgende gjelder **kun** plain-text V2 som ikke er migrert til befaring. Ny produksjon skal **ikke** bruke dette som mal.*

Hver blokk starter med overskriften som **ren tekst på egen linje**. Ved legacy-review: **kutt til 150–250 ord** der mulig, eller planlegg split.

### 1. Hvorfor dette kommer på eksamen — maks 45 ord
### 2. Det viktigste du må kunne — 3–5 punkter, maks 65 ord *(mikro: 2–3 punkter, én idé)*
### 3. Slik fungerer det — maks 90 ord *(mikro: ett avsnitt)*
### 4. Scenario fra virkeligheten — minst 1, maks 100 ord *(mikro: **ett** scenario)*
### 5. Vanlig eksamensfelle — 1 felle, maks 60 ord
### 6. Vanlige feil — 2–4 linjer, maks 55 ord
### 7. Husk dette — 2–3 regler, maks 40 ord

### Legacy lengde (hvis ikke splittet)

| Metrikk | Mikro-mål | Legacy max |
|---------|:---------:|:----------:|
| Total ord | **150–250** | 300–500 (kutt mot mikro) |
| Lesetid | **2–3 min** | maks 5 min |

---

## Skrivestil

### Gjør dette

- **Én idé** — én montør-scene — én quiz
- Skriv som du snakker til lærlingen på jobb
- Start med situasjon, deretter begrep
- Forklar konsekvens ved feil valg
- Hold setninger korte

### Unngå dette (forbudt)

| Kategori | Eksempler |
|----------|-----------|
| Emne-bucket | Hele modultema i én leksjon |
| To idéer i én montør-monolog | Klipping + gulvvarme + frost i samme svar |
| Markdown | `##`, `**`, tabeller, `>` |
| Pensum-språk | «kandidaten skal», «i henhold til» |
| Kompetansekoder | K05, K06, «kompetansemål» |
| Modulgrenser i brødtekst | «hører til vekselstrøm-modulen» |
| Slugs, metadata, arkitektur | seed, THEORY_, content_version |

**Regel:** Lærlingen skal aldri merke produksjonssystemet.

---

## Godkjenning

En leksjon er **IMPORTKLAR** når den består [LESSON_REVIEW_V2_CHECKLIST.md](./LESSON_REVIEW_V2_CHECKLIST.md) — inkludert **seksjon H (mikrolæring)** for all ny produksjon.

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 2.1.0 | 2026-06-14 | Mikrolæring standard · befaring v3 primær · 7-blokker legacy · 150–250 ord |
| 2.0.0 | 2026-06-14 | Første autoritative standard |
