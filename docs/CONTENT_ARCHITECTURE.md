# El-Teori — Innholdsarkitektur

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Pensum Sprint 1**

---

## Formål

El-Teori skal bygges rundt **offisielle kompetansemål for elektrikerfaget** (Læreplan Vg3 ELE03-04, Udir) og forberede brukeren til **teoriprøve / skriftlig eksamen** (fagkode ELE3030 og tilsvarende for praksiskandidater).

Appens innholds-hierarki:

```
Kompetansemål (learning_goal)
  └── Modul / tema (module)
        └── Leksjon (lesson)
              └── Spørsmål (question)
                    └── Svaralternativer (question_options)
```

---

## 1. Schema-analyse

### 1.1 `learning_goals`

| Kolonne | Type | Rolle i pensum |
|---------|------|----------------|
| `id` | UUID | PK |
| `slug` | TEXT UNIQUE | Stabil nøkkel (`teoriprove-elektriker`) |
| `title` | TEXT | Visningsnavn |
| `description` | TEXT | Overordnet målbeskrivelse |
| `sort_order` | INTEGER | Rekkefølge i UI |
| `is_active` | BOOLEAN | Publisering |
| `metadata` | JSONB | Udir-referanser, fagkode, versjon |

**Tolkning:** Ett eller flere **kompetansemål på programnivå**. For MVP anbefales **ett primært mål** som samler hele teoripensumet, med referanse til Udir læreplan i `metadata`.

**Eksempel metadata:**
```json
{
  "udir_plan_code": "ELE03-04",
  "exam_code": "ELE3030",
  "core_elements": ["planlegging", "fagmessig", "energi", "lover"]
}
```

---

### 1.2 `modules`

| Kolonne | Type | Rolle i pensum |
|---------|------|----------------|
| `learning_goal_id` | UUID FK | Tilhører kompetansemål |
| `slug` | TEXT | Unik per mål |
| `title` / `description` | TEXT | Tema-navn og kort intro |
| `sort_order` | INTEGER | Pensumrekkefølge |
| `exam_weight` | NUMERIC(0–1) | Vekt i readiness-beregning |
| `is_required` | BOOLEAN | Obligatorisk for «klar til eksamen» |
| `metadata` | JSONB | Kjerneelement, kompetansemål-referanser |

**Tolkning:** **Modul = tema** (15–25 stk i full pensum). Dette er hovedenheten brukeren ser i Moduler-tabben.

**Eksempel metadata:**
```json
{
  "core_element": "lover_og_forskrifter",
  "competence_refs": ["K1", "K2"],
  "estimated_exam_share_percent": 12
}
```

---

### 1.3 `lessons`

| Kolonne | Type | Rolle i pensum |
|---------|------|----------------|
| `module_id` | UUID FK | Tilhører modul |
| `slug` | TEXT | Unik per modul |
| `title` / `summary` | TEXT | Leksjonstittel og ingress |
| `content` | TEXT | **Teoriinnhold** (markdown/HTML) — ubrukt i seed, klar i schema |
| `estimated_minutes` | SMALLINT | Tidsestimat |
| `sort_order` | INTEGER | Rekkefølge i modul |
| `metadata` | JSONB | Læringsmål (liste), nøkkelbegreper |

**Tolkning:** **Mikroleksjon** — ett fokusert læringspunkt. Bruker leser teori (fremtidig leksjonsside), deretter øver på tilknyttede spørsmål.

**Eksempel metadata:**
```json
{
  "learning_objectives": [
    "Forklare Ohms lov",
    "Beregne spenning gitt strøm og motstand"
  ],
  "keywords": ["ohm", "spenning", "strøm", "motstand"]
}
```

---

### 1.4 `questions` + `question_options`

| Tabell | Nøkkelfelt | Rolle |
|--------|------------|-------|
| `questions` | `module_id` (required), `lesson_id` (optional) | Quiz-spørsmål |
| `questions` | `stem`, `explanation`, `difficulty` (1–5) | Innhold |
| `question_options` | `label` (A–Z), `is_correct`, `option_text` | Flervalg (nøyaktig 1 riktig) |

**Constraints som styrer innhold:**
- `lesson_id` må tilhøre samme `module_id` (trigger `validate_question_lesson_module`)
- Nøyaktig **ett** riktig svar per spørsmål (partial unique index)
- `context_type` ved svar: `lesson`, `module_practice`, `exam`, etc.

**Tolkning:**
- Spørsmål **med** `lesson_id` → leksjons-quiz etter teori
- Spørsmål **uten** `lesson_id` → modul-repetisjon / eksamenssimulering

---

## 2. Verifikasjon: støtter schemaet hierarkiet?

| Krav | Støttet? | Merknad |
|------|----------|---------|
| Kompetansemål → Modul | ✅ | `modules.learning_goal_id` |
| Modul → Leksjon | ✅ | `lessons.module_id` |
| Leksjon → Spørsmål | ✅ | `questions.lesson_id` (nullable) |
| Modul → Spørsmål (direkte) | ✅ | `questions.module_id` alltid satt |
| Sorterbar rekkefølge | ✅ | `sort_order` på alle nivå |
| Eksamensvekt per tema | ✅ | `modules.exam_weight` |
| Teori + quiz | ✅ | `lessons.content` + `questions` |
| Udir-referanser | ✅ | `metadata` JSONB (ingen egen tabell nødvendig) |
| Flervalg med ett riktig svar | ✅ | `question_options` |
| Vanskelighetsgrad | ✅ | `questions.difficulty` 1–5 |
| Soft delete / utkast | ⚠️ | Kun `is_active` — ingen `published_at` |
| Versjonering av innhold | ❌ | Må bruke `metadata.version` eller ny migrasjon senere |
| Tagging på tvers av moduler | ❌ | Kan legges i `metadata.tags[]` inntil videre |

**Konklusjon:** Schemaet **støtter fullt** hierarkiet Kompetansemål → Modul → Leksjon → Spørsmål for MVP og Phase 2. Ingen schemaendringer nødvendig for Pensum Sprint 1.

---

## 3. Mapping mot Udir kjerneelementer

Læreplan Vg3 elektrikerfaget (ELE03-04) har **fire kjerneelementer**:

| Kjerneelement | Moduler (temaer) som dekker |
|---------------|----------------------------|
| Planlegging, risikovurdering og verifikasjon | 4, 10, 20 |
| Fagmessig utførelse | 1, 2, 3, 11, 12, 13, 14, 15, 16, 21, 22, 23 |
| Energieffektivisering | 14, 19 |
| Lover og forskrifter | 6, 7, 8, 5 |

---

## 4. Modulstruktur (temaer)

**Anbefaling:** 1 `learning_goal` + **23 temaer** (`modules`) som dekker pensum. Phase 1 seed-er **5**; Phase 2 utvider til **15**; Phase 3 fullfører **23**.

### Phase 1 — 5 moduler (eksisterende seed-slugs beholdes)

| # | Slug | Navn | Leksjoner (P1) | Spørsmål (P1) |
|---|------|------|----------------|---------------|
| 1 | `grunnleggende-elektrisitet` | Grunnleggende elektrisitet | 5 | 20 |
| 2 | `sikkerhet` | Sikkerhet | 5 | 20 |
| 3 | `fel-forskrifter` | FEL og forskrifter | 5 | 20 |
| 4 | `maleteknikk` | Måleteknikk | 5 | 20 |
| 5 | `installasjon` | Fordeling og installasjon | 5 | 20 |

**Sum Phase 1:** 5 moduler · 25 leksjoner · 100 spørsmål

---

### Full pensum — 23 temaer

For hvert tema: navn, beskrivelse, læringsmål, estimert leksjoner (Phase 2), estimert spørsmål (Phase 2).

---

#### T01 — Grunnleggende elektrisitet og kretser

| Felt | Innhold |
|------|---------|
| **Slug** | `grunnleggende-elektrisitet` |
| **Beskrivelse** | Grunnleggende begreper: spenning, strøm, motstand, effekt, enheter og enkle kretser. Fundament for resten av pensum. |
| **Læringsmål** | • Forklare grunnleggende elektriske størrelser og enheter (V, A, Ω, W) · • Anvende Ohms lov på enkle kretser · • Skille seriekobling og parallellkobling · • Tolke enkle kretsskjemaer |
| **Leksjoner (P2)** | 8 |
| **Spørsmål (P2)** | 40 |

---

#### T02 — Vekselstrøm og effekt

| Felt | Innhold |
|------|---------|
| **Slug** | `vekselstrom-effekt` |
| **Beskrivelse** | AC-grunnlag, effektfaktor, aktiv/reaktiv effekt og grunnleggende forståelse av vekselstrømsystemer. |
| **Læringsmål** | • Forklare forskjell AC/DC · • Beskrive effektfaktor og relevans for installasjon · • Beregne enkel aktiv effekt · • Kjenne til grunnleggende AC-begreper (frekvens, periode) |
| **Leksjoner (P2)** | 6 |
| **Spørsmål (P2)** | 30 |

---

#### T03 — Kretsskjemaer og symboler

| Felt | Innhold |
|------|---------|
| **Slug** | `kretsskjemaer-symboler` |
| **Beskrivelse** | Lesing og forståelse av enlinje-, strøm- og koblingsskjemaer etter gjeldende symbolstandard. |
| **Læringsmål** | • Tolke enlinjeskjema · • Kjenne vanlige komponentsymboler · • Relatere skjema til praktisk montasje · • Identifisere hovedstrøk i en krets |
| **Leksjoner (P2)** | 5 |
| **Spørsmål (P2)** | 25 |

---

#### T04 — Sikkerhet, risiko og HMS

| Felt | Innhold |
|------|---------|
| **Slug** | `sikkerhet` |
| **Beskrivelse** | Risikovurdering, sikker jobbanalyse, arbeid ved spenning, ergonomi og internkontroll. |
| **Læringsmål** | • Gjennomføre enkel risikovurdering · • Kjenne rutiner for arbeid ved spenning vs. spenningsløst · • Identifisere typiske farer i elektroarbeid · • Forklare betydningen av internkontroll |
| **Leksjoner (P2)** | 7 |
| **Spørsmål (P2)** | 35 |

---

#### T05 — Verneutstyr og førstehjelp

| Felt | Innhold |
|------|---------|
| **Slug** | `verneutstyr-forstehjelp` |
| **Beskrivelse** | Valg og bruk av PPE, verktøyinspeksjon, livreddende førstehjelp ved elektrisk ulykke. |
| **Læringsmål** | • Velge egnet verneutstyr til oppdrag · • Kjenne krav til inspeksjon av verktøy · • Beskrive førstehjelp ved strømgjennomgang · • Forklare kategorier verneutstyr |
| **Leksjoner (P2)** | 4 |
| **Spørsmål (P2)** | 20 |

---

#### T06 — FEL — generelle bestemmelser

| Felt | Innhold |
|------|---------|
| **Slug** | `fel-generelt` |
| **Beskrivelse** | Forskrift om elektriske lavspenningsanlegg (FEL) — virkeområde, definisjoner, plikter og ansvar. |
| **Læringsmål** | • Forklare FELs virkeområde · • Skille mellom faglig og ukyndig arbeid · • Kjenne plikter for installatør og bruker · • Tolke sentrale definisjoner i FEL |
| **Leksjoner (P2)** | 6 |
| **Spørsmål (P2)** | 30 |

---

#### T07 — FEL — installasjoner og beskyttelse

| Felt | Innhold |
|------|---------|
| **Slug** | `fel-forskrifter` |
| **Beskrivelse** | Praktiske FEL-krav: beskyttelse mot elektrisk sjokk, overstrøm, overspenning, brann og ytre påvirkning. |
| **Læringsmål** | • Velge riktig beskyttelsestiltak · • Forklare dobbel/isolert beskyttelse · • Kjenne krav til rom og soner · • Vurdere ytre påvirkninger (IP-grad) |
| **Leksjoner (P2)** | 8 |
| **Spørsmål (P2)** | 40 |

---

#### T08 — NEK 400 og normer

| Felt | Innhold |
|------|---------|
| **Slug** | `nek-400-normer` |
| **Beskrivelse** | Forholdet mellom FEL og NEK 400, normstruktur og praktisk anvendelse av installasjonsnormen. |
| **Læringsmål** | • Forklare forholdet FEL ↔ NEK 400 · • Finne relevant informasjon i NEK 400 · • Kjenne hovedkapitlers struktur · • Anvende normkrav i typiske situasjoner |
| **Leksjoner (P2)** | 6 |
| **Spørsmål (P2)** | 30 |

---

#### T09 — Måleteknikk

| Felt | Innhold |
|------|---------|
| **Slug** | `maleteknikk` |
| **Beskrivelse** | Måleinstrumenter, målemetoder, nøyaktighet og sikker bruk ved feilsøking og verifikasjon. |
| **Læringsmål** | • Velge riktig instrument for måleoppgave · • Måle spenning, strøm og isolasjon sikkert · • Tolke måleresultater · • Kjenne krav til kalibrering og kontroll |
| **Leksjoner (P2)** | 6 |
| **Spørsmål (P2)** | 30 |

---

#### T10 — Feilsøking og verifikasjon

| Felt | Innhold |
|------|---------|
| **Slug** | `feilsoking-verifikasjon` |
| **Beskrivelse** | Systematisk feilsøking, verifikasjon av installasjon og dokumentasjon av resultater. |
| **Læringsmål** | • Anvende strukturert feilsøkingsmetode · • Verifisere at installasjon oppfyller krav · • Dokumentere funn og tiltak · • Vurdere om anlegg er egnet til fortsatt bruk |
| **Leksjoner (P2)** | 5 |
| **Spørsmål (P2)** | 25 |

---

#### T11 — Fordelingssystemer

| Felt | Innhold |
|------|---------|
| **Slug** | `installasjon` |
| **Beskrivelse** | Fordelingstavler, inntak, kurser, målerplassering og kabelinntak — fra nett til belastning. |
| **Læringsmål** | • Beskrive oppbygging av fordelingssystem · • Dimensjonere enkel kurs (grunnleggende) · • Plassere vern og målerutstyr · • Forklare selektivitet og koordinering (intro) |
| **Leksjoner (P2)** | 7 |
| **Spørsmål (P2)** | 35 |

---

#### T12 — Jording og potentialutjevning

| Felt | Innhold |
|------|---------|
| **Slug** | `jording-potentialutjevning` |
| **Beskrivelse** | Beskyttelsesjording, potentialutjevning, PEN-leder og krav til jordingsanlegg. |
| **Læringsmål** | • Forklare formål med jording · • Skille TN/TT/IT-systemer (oversikt) · • Kjenne krav til potentialutjevning · • Vurdere jordingsmotstand (prinsipp) |
| **Leksjoner (P2)** | 5 |
| **Spørsmål (P2)** | 25 |

---

#### T13 — Vern, kabel og overstrømsbeskyttelse

| Felt | Innhold |
|------|---------|
| **Slug** | `vern-kabel-dimensjonering` |
| **Beskrivelse** | Automatsikringer, jordfeilvern, RCD, kabeldimensjonering og vern av ledere. |
| **Læringsmål** | • Velge vern etter belastning og type · • Dimensjonere kabel for enkel kurs · • Forklare RCD og jordfeilvern · • Tolke merking på vern |
| **Leksjoner (P2)** | 6 |
| **Spørsmål (P2)** | 30 |

---

#### T14 — Belysning

| Felt | Innhold |
|------|---------|
| **Slug** | `belysning` |
| **Beskrivelse** | Belysningsinstallasjoner, styring, energieffektive løsninger og krav til belysningsnivå. |
| **Læringsmål** | • Planlegge enkel belysningsinstallasjon · • Kjenne DALI/LED-grunnlag · • Vurdere energieffektive løsninger · • Forklare krav i arbeids- og oppholdsrom |
| **Leksjoner (P2)** | 5 |
| **Spørsmål (P2)** | 25 |

---

#### T15 — Varme, ventilasjon og last

| Felt | Innhold |
|------|---------|
| **Slug** | `varme-ventilasjon` |
| **Beskrivelse** | Elektriske varme- og ventilasjonsinstallasjoner, termostat/føler, ventilasjonsgrunnlag og energiøkonomi via styring — **ELE3030 montør-nivå**. Ikke VVS-dimensjonering, COP eller KNX/DALI. |
| **Læringsmål** | • Skille varmeoverføring og varmesystemer · • Montere/koble panelovn, varmekabel og gulvvarme (K05) · • Bruke termostat, romføler og gulvføler · • Forklare tilluft/avtrekk/balansert (prinsipp) · • Styre energiøkonomi via program (K06) |
| **Leksjoner (P2)** | 6 (`varmeprinsipper` · `elektrisk-oppvarming` · `ventilasjon-grunnlag` · `styring-og-regulering` · `feilsoking-varme-ventilasjon` · `eksamen-feil-varme`) |
| **Spørsmål (P2)** | **20** (3+5+3+4+3+2) — **kompakt modul** etter eksamensverdi-audit; ikke standard 40-spørsmål sprint |
| **Modulnotat** | Eksamensverdi **7,2/10** · forventet **3–5 spørsmål** på typisk ELE3030-prøve · unngår filler/overlapp med `installasjon`, `vekselstrom-effekt`, `feilsoking-verifikasjon` |

---

#### T16 — Motor og styring (grunnlag)

| Felt | Innhold |
|------|---------|
| **Slug** | `motor-styring` |
| **Beskrivelse** | Elektriske motorer, startmetoder, PLS-grunnlag og sensordata. |
| **Læringsmål** | • Forklare motorprinsipp (oversikt) · • Kjenne startmetoder (DOL, stjerne-trekant intro) · • Beskrive PLS-grunnfunksjoner · • Vurdere EMC-tiltak (intro) |
| **Leksjoner (P2)** | 6 |
| **Spørsmål (P2)** | 30 |

---

#### T17 — Ekom og datanettverk

| Felt | Innhold |
|------|---------|
| **Slug** | `ekom-datanettverk` |
| **Beskrivelse** | Kabling for ekom, nettverk, trådløse systemer, datasikkerhet og personvern. |
| **Læringsmål** | • Skille kraft- og ekominstallasjon · • Kjenne krav til kabeltyper for data · • Forklare grunnleggende nettverksoppsett · • Beskrive personvern ved smarte installasjoner |
| **Leksjoner (P2)** | 5 |
| **Spørsmål (P2)** | 25 |

---

#### T18 — Brannalarm og sikkerhetssystemer

| Felt | Innhold |
|------|---------|
| **Slug** | `brannalarm-sikkerhet` |
| **Beskrivelse** | Brannalarm, adgangskontroll, innbruddsalarm og samspill med andre fag. |
| **Læringsmål** | • Kjenne hovedkomponenter i brannalarm · • Forklare krav til strømforsyning · • Beskrive grensesnitt mot andre systemer · • Vurdere sikkerhetsklasser (oversikt) |
| **Leksjoner (P2)** | 4 |
| **Spørsmål (P2)** | 20 |

---

#### T19 — Energieffektivisering

| Felt | Innhold |
|------|---------|
| **Slug** | `energieffektivisering` |
| **Beskrivelse** | Energikarakter, energimerking, lokal energiproduksjon og laststyring. |
| **Læringsmål** | • Forklare energikarakter · • Kjenne energimerking av utstyr · • Beskrive solceller/batteri (intro) · • Foreslå energieffektive tiltak |
| **Leksjoner (P2)** | 5 |
| **Spørsmål (P2)** | 25 |

---

#### T20 — Dokumentasjon og internkontroll

| Felt | Innhold |
|------|---------|
| **Slug** | `dokumentasjon-fdv` |
| **Beskrivelse** | FDV-dokumentasjon, samsvarserklæring, risikovurdering og internkontrollsystem. |
| **Læringsmål** | • Kjenne innhold i FDV · • Forklare samsvarserklæring · • Dokumentere endringer i anlegg · • Beskrive internkontroll for elektrobedrift |
| **Kompetansemål** | K01, K20 |
| **Leksjoner (P2)** | 4 |
| **Spørsmål (P2)** | 20 |

---

#### T21 — Nød- og reservestrøm

| Felt | Innhold |
|------|---------|
| **Slug** | `nod-reservestrom` |
| **Beskrivelse** | Nød- og reservestrømforsyningsanlegg, UPS, prioriterte laster og farer ved arbeid på batterianlegg. |
| **Læringsmål** | • Kjenne krav til nødstrøm · • Forklare UPS og avbruddsfri strøm · • Beskrive kobling av prioriterte laster · • Identifisere farer ved batteriarbeid |
| **Kompetansemål** | K10 |
| **Leksjoner (P3)** | 4 |
| **Spørsmål (P3)** | 20 |

---

#### T22 — Føringsvei og forlegning

| Felt | Innhold |
|------|---------|
| **Slug** | `foringsvei-forlegning` |
| **Beskrivelse** | Føringsvei, forlegning av ledning/kabel/fiber og påvirkning på strømføringsevne og transmisjon. |
| **Læringsmål** | • Velge riktig føringsvei · • Forklare forlegningskrav · • Vurdere strømføringsevne · • Skille kraft- og fiberinstallasjon |
| **Kompetansemål** | K12 |
| **Leksjoner (P3)** | 4 |
| **Spørsmål (P3)** | 20 |

---

#### T23 — Skjøting og terminering

| Felt | Innhold |
|------|---------|
| **Slug** | `skjoting-terminering` |
| **Beskrivelse** | Skjøting og terminering av kabler med riktig metode, verktøy, pressutstyr og tiltrekkingsmoment. |
| **Læringsmål** | • Velge skjøtemetode etter kabeltype · • Terminere med riktig verktøy · • Tolke tiltrekkingsmoment · • Forklare materialenes egenskaper |
| **Kompetansemål** | K13 |
| **Leksjoner (P3)** | 4 |
| **Spørsmål (P3)** | 15 |

---

**Sum full pensum (23 temaer):** ~123 leksjoner · ~580 spørsmål

---

## 5. Leksjonsstruktur (mal)

Hver leksjon følger samme mal:

| Felt | Kilde | Beskrivelse |
|------|-------|-------------|
| Tittel | `lessons.title` | Konkret, handlingsorientert |
| Sammendrag | `lessons.summary` | 1–2 setninger (vises i liste) |
| Teori | `lessons.content` | 300–800 ord markdown (fase 2+) |
| Varighet | `estimated_minutes` | 5–15 min |
| Læringsmål | `metadata.learning_objectives[]` | 2–4 målbare punkter |
| Nøkkelord | `metadata.keywords[]` | For søk og repetisjon |
| Quiz | `questions` WHERE `lesson_id` | 3–5 spørsmål per leksjon (P1: 4) |

**Leksjonsflyt i app (Sprint 2):**
Modul → Leksjonsside (`/lesson/[lessonId]`) → Leksjons-quiz (`/quiz/lesson/[lessonId]`)

**Leksjonsside viser:** tittel, oppsummering, nøkkelpunkter (`metadata.learning_objectives`), teori (`content`), «Start quiz».

---

## 6. Quizstruktur

| Type | `lesson_id` | `context_type` | Formål |
|------|-------------|----------------|--------|
| Leksjons-quiz | Satt | `lesson` | Repetisjon rett etter teori |
| Modul-øving | NULL | `module_practice` | Blandet repetisjon for hele tema |
| Eksamen | NULL | `exam` | Simulert prøve (krever `exams`-tabell) |
| Diagnostikk | NULL | `diagnostic` | Kartlegging ved oppstart |

**Spørsmålsmal:**

| Felt | Retningslinje |
|------|---------------|
| `stem` | Tydelig spørsmål, én korrekt tolkning |
| `explanation` | Forklaring + referanse (FEL/NEK) |
| `difficulty` | 1–2 grunnleggende, 3 standard, 4–5 eksamen |
| Alternativer | 4 stk (A–D), ett riktig, plausible distraktorer |

**Fordeling Phase 1 (100 spørsmål):**
- 80 med `lesson_id` (16 per modul, fordelt 3+3+3+3+4 på leksjoner)
- 20 uten `lesson_id` (4 modul-øving per modul)

---

## 7. Dagens seed vs. mål

| | I dag (`dev_content.sql`) | Phase 1 mål |
|--|---------------------------|-------------|
| learning_goals | 1 | 1 |
| modules | 5 | 5 |
| lessons | 3 | 25 |
| questions | 1 | 100 |

**Gap:** 22 leksjoner og 99 spørsmål mangler.

---

## 8. Metadata-konvensjon (anbefalt)

```json
// learning_goals.metadata
{ "udir_plan_code": "ELE03-04", "exam_code": "ELE3030" }

// modules.metadata
{ "core_element": "lover_og_forskrifter", "phase": 1, "theme_number": 7 }

// lessons.metadata
{ "learning_objectives": ["..."], "keywords": ["..."] }

// questions.metadata
{ "source": "internal", "review_status": "draft", "fel_ref": "§21" }
```

---

## Referanser

- [Læreplan Vg3 elektrikerfaget ELE03-04 (Udir)](https://www.udir.no/lk20/ele03-04/)
- [Kjerneelementer elektrikerfaget](https://www.udir.no/lk20/ele03-04/om-faget/kjerneelementer)
- Eksisterende schema: `supabase/migrations/20250614000000_initial_schema.sql`
- Eksisterende seed: `supabase/seed/dev_content.sql`
