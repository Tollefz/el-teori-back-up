# El-Teori — Leksjonsstruktur V2 (mobil + ELE3030)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Erstatter delvis:** [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) (Phase 1 planleggingsdokument)  
**Referanse:** [PEDAGOGICAL_IMPROVEMENTS_REPORT.md](./PEDAGOGICAL_IMPROVEMENTS_REPORT.md) · [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) · mikroleksjonsformat i `QUIZ_EXPLANATIONS_*`

---

## Formål

En lærling skal kunne **lese hele leksjonen på mobil på 3–5 minutter** og gå rett til quiz med **maksimal eksamensverdi** — ikke encyklopedisk dekning.

**Målgruppe:** ELE3030-kandidater som lærer mellom oppdrag, på bussen eller i pausen.

**Suksesskriterium:** Etter én gjennomlesing kan kandidaten (a) svare på et typisk scenario-spørsmål i modulen, (b) unngå minst én klassisk distraktor, og (c) huske én handlingsregel til felt.

---

## Designprinsipper

| Prinsipp | Betydning |
|----------|-----------|
| **Eksamen først** | Alt innhold skal kunne knyttes til «dette spør de om» — ikke «dette står i normen». |
| **Scenario før definisjon** | Start med situasjon montøren kjenner, deretter begrep. |
| **Én idé per avsnitt** | Mobilhjernen tåler ikke tre poeng i samme setning. |
| **Kort > komplett** | Hellere 400 gode ord enn 1 200 ord som dekker alt. |
| **Felt > pensum** | «Du står foran ovnen…» slår «Varmeoverføring defineres som…». |
| **Modulgrense synlig** | Si eksplisitt hva som **ikke** er denne leksjonen (unngår feil modul på prøven). |

### Unngå alltid

- Dokumentasjonsspråk («kandidaten skal kunne demonstrere…», «i henhold til…»)
- Markdown-tabeller (leses dårlig på mobil; appen renderer ikke markdown i dag)
- Definisjonsdumping (fire begreper i rad uten situasjon)
- Lange tekstvegger (mer enn 4 setninger uten pause)
- Akademisk språk («termodynamisk», «elektromagnetisk bølge» uten oversettelse til felt)
- Modulgrense-blokker som egen halvside med 6 `>` sitater
- §-henvisninger som hovedinnhold (NEK/FEL hører i quiz-forklaring eller egen modul)

---

## Leksjonens mål (total)

| Metrikk | Mål | Hard grense |
|---------|:---:|:-----------:|
| **Total ordtelling** | 350–450 | **maks 500** |
| **Lesetid** | 3–4 min | **maks 5 min** |
| **Scenarioer** | 1–2 | **maks 2** |
| **Eksamensfeller** | 1–2 | **maks 2** |
| **Huskeregler** | 2–3 | **maks 3** |
| **Setninger per avsnitt** | 2–3 | **maks 4** |
| **Ord per setning** | 8–16 | **maks 20** |

> **Regel:** Hvis leksjonen overstiger 500 ord, kuttes «Faglig teori»-stoff — ikke scenario eller eksamensfelle.

---

## Seksjonsstruktur (7 blokker)

Hver leksjon følger **samme rekkefølge**. Blokknavn brukes som overskrift i `lessons.content` (plain text — appen viser innholdet som én tekstblokk per kort i dag).

| # | Blokk | Formål | Maks ord |
|---|-------|--------|:--------:|
| **1** | **Hvorfor dette teller på prøven** | Hook + eksamensverdi + evt. modulgrense i én setning | **40** |
| **2** | **Kjerne — det du må kunne** | 3–5 korte punkter, handlingsorientert | **70** |
| **3** | **Slik fungerer det** | Én forklaring i montørspråk, uten tabell | **80** |
| **4** | **Scenario i felt** | Minst ett konkret oppdrag (hvem, hva, valg) | **100** |
| **5** | **Eksamensfelle** | Hva lurer de med + riktig tankegang | **60** |
| **6** | **Vanlige feil** | 2–4 bullets: feil tanke → riktig tanke | **50** |
| **7** | **Husk dette** | 2–3 huskeregler du kan bruke på prøven og i bilen | **40** |

**Sum maks:** ~440 ord (buffer til 500 med modulspesifikke unntak).

### Metadata utenfor brødtekst

Disse lagres i DB/metadata, **ikke** som lange seksjoner i `content`:

| Felt | Kilde | V2-bruk |
|------|-------|---------|
| `lessons.summary` | 1–2 setninger | Vises på leksjonsliste — **maks 25 ord** |
| `metadata.learning_objectives[]` | Avledet fra blokk 2 | Vises som nøkkelpunkter i app |
| `estimated_minutes` | **4** (standard V2) | Nedjustert fra 10–12 i V1 |
| `metadata.content_format` | `"v2"` | Migreringssporing |

---

## Regler per blokktype

### 1. Hvorfor dette teller på prøven

- **Første setning** skal svare på: «Hvorfor bruker jeg 4 minutter på dette?»
- Nevn **frekvens** hvis relevant: «typisk 2–3 spørsmål per prøve», «klassisk distraktor».
- **Modulgrense** i maks **én** setning: «kWh-regning → vekselstrøm-modulen».
- **Forbudt:** «I henhold til kompetansemål K05 skal kandidaten…»

**Mal:**
> Panelovn og varmetap dukker ofte opp som scenario på ELE3030. Her lærer du **hvorfor rommet kan føles kaldt selv med nok watt** — ikke hvordan du regner kWh (det er en annen modul).

---

### 2. Kjerne — det du må kunne

- **3–5 bullets**, hver starter med verb: Forklar · Skille · Velge · Unngå · Kjenne.
- **Ingen under-bullets.**
- Hvert punkt = **ett** eksamensrelevant faktum, ikke avsnitt.
- Maks **14 ord per bullet**.

**Mal:**
```
• Forklar ledning, konveksjon og stråling med felt-eksempel
• Skille effekt (W) og energi (kWh) uten regning
• Unngå «større ovn løser alt» når problemet er varmetap
```

---

### 3. Slik fungerer det

- **Maks 2 avsnitt** à 3 setninger.
- **Første setning:** hva skjer i praksis.
- **Andre setning:** hva montøren må tenke.
- **Tredje (valgfri):** kobling til quiz-type.
- **Tabeller → omform til 3 linjer med bindestrek**, f.eks.:

```
Ledning — varme gjennom gulv og flis (gulvvarme)
Konveksjon — varm luft stiger og sirkulerer (panelovn)
Stråling — varmer personer og flater direkte (IR-ovn)
```

---

### 4. Scenario i felt

| Krav | Regel |
|------|-------|
| **Antall** | Minst **1**, maks **2** scenarioer per leksjon |
| **Struktur** | Situasjon → observasjon → riktig handling/tanke |
| **Protagonist** | «Du» eller «montøren» — ikke «kandidaten» |
| **Sted** | Konkret: stue, bad, sikringsskap, hytte, garasje |
| **Tall** | Lovlig: 2000 W, 22 °C, 15 cm avstand — **typiske eksamenstall** |
| **Konsekvens** | Én setning om hva som skjer ved feil valg |
| **Forbudt** | Hypotetisk uten scene («man bør vurdere…») |

**Mal:**
```
Scenario — Kalde vinduer i stue
Eier har 2000 W panelovn midt i rommet, men klager på kalde soner ved vindu. Ovnen går på full effekt. Du ser at varmen sirkulerer i rommet, men vinduet slipper ut varme raskere enn luften varmes opp.

Riktig tanke: Større ovn alene hjelper ikke — plassering, varmetap og evt. tilleggstiltak må vurderes. Anbefal stengt vindu og fornuftig setpunkt før du «oppgraderer watt».
```

**Rotasjon på modulnivå:** Unngå identisk scene i to leksjoner. Varier: bolig, næring, våtrom, hytte, feilsøkingsbesøk.

---

### 5. Eksamensfelle

| Krav | Regel |
|------|-------|
| **Format** | Start med **⚠️** eller ordet **Eksamensfelle:** |
| **Innhold** | (1) Feil svar kandidater velger · (2) Hvorfor det **virker** riktig · (3) Riktig eliminering |
| **Antall** | 1–2 feller per leksjon |
| **Kilde** | Prioriter distraktorer fra `QUIZ_DRAFT_*` og faglig review |
| **Forbudt** | Bare «A er feil» uten psykologi · Tabell med Felle | Riktig |

**Mal:**
```
⚠️ Eksamensfelle: «2000 W = 2000 kWh per dag»
Det høres «teknisk riktig» ut fordi watt og kWh begge handler om strøm. Men kWh avhenger av **tid**. På prøven: spør «hvor lenge går ovnen?» — hvis ikke oppgitt, er dette nesten alltid feil svar.
```

---

### 6. Vanlige feil

- **2–4 linjer**, format: **Feil tanke → Riktig tanke**
- Knytt til feil **alternativ** i quiz der mulig.
- Ingen moralpreken — bare omkasting.

**Mal:**
```
• «Mer watt = lavere regning» → Styring og varmetap avgjør forbruket
• «Gulvvarme = konveksjon» → Primært ledning gjennom gulvet
• «Varmepumpe-COP» → Modulgrense — ikke svar i ren varme-oppgave
```

---

### 7. Husk dette (huskeregler)

| Krav | Regel |
|------|-------|
| **Antall** | 2–3 regler |
| **Form** | «Hvis…» / «Når…» / «Før du…» — **aldri** bare formelliste |
| **Lengde** | Maks **12 ord per regel** |
| **Minne** | Bruk kontrast, rytme eller par: «W = nå · kWh = over tid» |
| **Forbudt** | 6+ regler · Ordbok-definisjoner uten situasjon |

**Mal:**
```
• Hvis stem sier kWh-regning — sjekk om oppgaven egentlig hører til vekselstrøm
• Når vindu/dør står åpent — tenk varmetap før større ovn
• Ledning = gulv · Konveksjon = luft · Stråling = direkte mot deg
```

---

## Regler for mobilvisning

Appen (`LessonScreen`) viser i dag `summary`, `key_points` og `content` som **plain text** uten markdown-rendering. V2-innhold skal derfor fungere **uten** tabeller og overskrifts-hierarki.

### Layout i app (nåværende)

```
[Kort: modul + tittel + ~4 min]
[Kort: Oppsummering — 1–2 setninger]
[Kort: Nøkkelpunkter — fra metadata]
[Kort: Teori — hele content-blokken]
[Knapp: Start quiz]
```

### Skriv for mobil

| Regel | Detalj |
|-------|--------|
| **Blank linje** mellom hver blokk | Gir visuell pause uten markdown |
| **Korte overskrifter** | `Hvorfor dette teller på prøven` — ikke `### 1.2.1` |
| **Ingen tabeller** | Bruk `·` eller `—` på én linje |
| **Ingen fotnoter** | Alt viktig i hovedtekst |
| **Ingen lenker i brødtekst** | Modulnavn som plain text: `vekselstrom-effekt` |
| **Fet markering sparsomt** | Appen støtter ikke `**bold**` visuelt — bruk CAPS eller bindestrek-kontrast kun der nødvendig |
| **Én kolonne** | Ingen side-ved-side, ingen nested lister |
| **Scan-test** | Klarer du å finne eksamensfelle på **5 sekunder** ved scrolling? |

### Fremtidig app (anbefalt)

Når markdown/structured content støttes, bør hver blokk mappes til eget kort:

```json
{
  "content_format": "v2",
  "blocks": [
    { "type": "hook", "title": "Hvorfor dette teller på prøven", "body": "..." },
    { "type": "core", "title": "Kjerne", "items": ["...", "..."] },
    { "type": "scenario", "title": "Scenario i felt", "body": "..." },
    { "type": "exam_trap", "title": "Eksamensfelle", "body": "..." },
    { "type": "rules", "title": "Husk dette", "items": ["...", "..."] }
  ]
}
```

Inntil da: bruk **blokkoverskrifter + blank linje** i `lessons.content`.

---

## Eksempel — god leksjon (V2)

**Modul:** `varme-ventilasjon/varmeprinsipper`  
**Ord:** ~380 · **Lesetid:** ~4 min

---

Hvorfor dette teller på prøven

Varmeoverføring og varmetap er klassiske scenario-spørsmål på ELE3030 — ofte som «hvorfor er rommet kaldt?». Her lærer du **fysikk og valg**, ikke kWh-regning (→ `vekselstrom-effekt`).

Kjerne — det du må kunne

• Forklar ledning, konveksjon og stråling med felt-eksempel
• Skille effekt (W) og energi (kWh) uten regning
• Forstå varmetap og enkle K06-tiltak (setpunkt, steng vindu)
• Unngå «større ovn løser alt»

Slik fungerer det

Varme når rommet på tre måter. Ledning — varmen går gjennom gulv og flis (gulvvarme). Konveksjon — varm luft stiger og sirkulerer (panelovn). Stråling — varmer deg og møbler direkte (IR-ovn).

W forteller hvor hardt varmen jobber **nå**. kWh forteller hvor mye energi du bruker **over tid**. Ovn på full effekt hele dagen gir mer kWh enn samme ovn i to timer — uten at du trenger regne det på prøven.

Scenario i felt — Kalde vinduer

Eier har 2000 W panelovn midt i stua. Ovnen går på full effekt, men vinduene føles iskalde. Du ser god avstand til gardiner og at ovnen virker.

Du forklarer: Panelovn varmer luften, men vinduet slipper varme raskt ut. Kalde soner ved glass betyr ikke nødvendigvis for liten ovn — ofte varmetap og plassering. Råd: steng vindu, vurder setpunkt og plassering før «kjøp større ovn».

Eksamensfelle

⚠️ Eksamensfelle: «2000 W = 2000 kWh per dag»
Watt og kWh høres like ut. Men uten tid er påstanden meningsløs. På prøven: hvis de ikke oppgir timer, er kWh-påstanden nesten alltid distraktor.

Vanlige feil

• «Mer watt = lavere regning» → Styring og varmetap avgjør forbruket
• «Gulvvarme = konveksjon» → Primært ledning gjennom gulvet
• «Bytt til varmepumpe / COP» → Feil modul — ren varme-oppgave

Husk dette

• W = nå · kWh = over tid — regning hører ofte til vekselstrøm
• Når vindu står åpent — tenk varmetap før større ovn
• Ledning = gulv · Konveksjon = luft · Stråling = direkte mot deg

---

## Eksempel — dårlig leksjon (V1-stil — ikke bruk)

**Modul:** `varme-ventilasjon/varmeprinsipper` (utdrag fra dagens THEORY-format)  
**Problemer:** for lang · tabeller · dokumentasjonsspråk · definisjonsdumping · dårlig mobilscan

---

### Hva må kandidaten kunne?

- Forklare **tre varmeoverføringsmåter**: **ledning**, **konveksjon** og **stråling** — med **felt-eksempler**
- Skille **effekt (W)** og **energi (kWh)** i **varmekontekst** — kvalitativt, **ikke** full regning (→ `vekselstrom-effekt`)
- Forstå **setpunkt**, **romtemperatur** og **varmetap** på **oversiktsnivå**
- Kjenne **forskjellen mellom romoppvarming og tørr/varme i våtrom** (varmekabel vs. panelovn)
- Forklare **energiøkonomi** som **mindre unødvendig varme + smartere styring** — **K06**
- Unngå Phase 1-nivå «watt finnes» — fokus på **hvordan varme oppfører seg i bygg**

### Faglig teori

**Varmeoverføring — montør-perspektiv:**

| Måte | Hva skjer | Typisk eksempel i felt |
|------|-----------|------------------------|
| **Ledning** | Varme gjennom **fast materiale** | **Gulvvarme** — varm kabel → såle → flis |
| **Konveksjon** | Varme via **bevegelig luft/væske** | **Panelovn** varmer luft → luft stiger → sirkulerer |
| **Stråling** | Varme som **elektromagnetisk bølger** | **Infrarød panelovn** — varmer **objekter/personer** direkte |

> **Modulgrense — `vekselstrom-effekt` / Phase 1 `effekt-energi`:** Formelen **E = P × t (kWh)** og **alle regneeksempler** …

**Energiøkonomi (K06) — prinsipper uten regning:**

| Tiltak | Effekt |
|--------|--------|
| **Lavere setpunkt** (f.eks. 20 °C vs. 23 °C) | **Mindre varmebehov** |
| **Natt-/bortetid senking** | **Kortere/full effekt** færre timer |
| … | … |

*(+ ytterligere 600–800 ord med scenario 2, teoriprøvekrav, oppsummering og 4 modulgrense-sitater)*

### Hvorfor dette er dårlig på mobil

| Problem | Konsekvens |
|---------|------------|
| 6 læringsmål + tabell + blockquote | Lærlingen scroller uten å lese |
| Tabeller | Uleselige som plain text i app |
| «Elektromagnetisk bølger» | Akademisk — ikke montørspråk |
| Modulgrense som halvside | Viktig info drukner |
| To scenarioer + oppsummering + teoriprøvekrav | Over 12 min, ikke 3–5 |
| «Kandidaten skal» | Dokumentasjonsspråk, ikke læring |

---

## Kvalitetsport før publisering

Hver leksjon skal bestå **alle** punkter:

| # | Sjekk |
|---|-------|
| 1 | Total ordtelling ≤ 500 |
| 2 | Minst 1 scenario med konkret sted |
| 3 | Minst 1 eksamensfelle med «hvorfor distraktoren frister» |
| 4 | 2–3 huskeregler i «Hvis/Når»-form |
| 5 | Ingen markdown-tabeller |
| 6 | Ingen setning over 20 ord |
| 7 | Modulgrense maks 1 setning i blokk 1 |
| 8 | 5-sekunders scan: eksamensfelle synlig |
| 9 | `learning_objectives` speiler blokk 2 (ikke kopiert fra gammel teori) |
| 10 | `estimated_minutes` = 4 (eller begrunnet 5) |

---

## Migrering: THEORY_* V1 → V2

### Eksisterende kilder

| Type | Filer | Leksjoner ca. |
|------|-------|:-------------:|
| Phase 2 THEORY | `docs/THEORY_*_PHASE2.md` (11 moduler) | ~66 |
| Phase 1 expanded | `docs/THEORY_EXPANDED_PHASE1*.md` | ~25 |
| Seed-pipeline | `scripts/generate_phase2_*_seed.mjs` → `buildLessonContent()` | allerede i DB |

### V1 → V2 seksjonsmapping

Dagens seed-generator mapper slik (V1):

```
THEORY § Hva må kandidaten kunne?     → ## Introduksjon
THEORY § Faglig teori                 → ## Teori
THEORY § Hvorfor … / Praktisk …       → ## Forklaring
THEORY § Typiske feil + Eksamensfeller → ## Viktige begreper
THEORY § Huskeregler                  → ## Huskeregler
THEORY § Oppsummering                 → ## Oppsummering
```

**V2-transformasjon (mål):**

| V1-seksjon | V2-blokk | Transformasjonsregel |
|------------|----------|----------------------|
| Hva må kandidaten kunne? | **2 Kjerne** | Trim til 3–5 bullets · maks 14 ord hver · verb først |
| Faglig teori | **3 Slik fungerer det** | Fjern tabeller → 3 linjer · kutte modulgrense-sitater → blokk 1 |
| Hvorfor dette finnes i praksis | **1 Hook** | Første setning + eksamensverdi · maks 40 ord |
| Praktiske montørscenarioer | **4 Scenario** | Velg **beste** scenario · slå sammen · maks 100 ord |
| Eksamensfeller (tabell) | **5 Eksamensfelle** | Én rad per felle · legg til «hvorfor frister» |
| Typiske feil på teoriprøven | **6 Vanlige feil** | Behold bullets · Feil → Riktig format |
| Huskeregler | **7 Husk dette** | Omskriv til Hvis/Når · maks 3 |
| Teoriprøvekrav | *(drop)* | Innhold flyttes til blokk 2 eller 5 |
| Oppsummering | *(drop)* | Én setning inn i blokk 7 hvis nødvendig |
| Modulgrense-blockquotes | **1 Hook** (1 setning) | Resten → quiz mikroleksjoner |

### Automatisk transform-pipeline (anbefalt)

```
THEORY_*_PHASE2.md
        │
        ▼
scripts/transform_theory_to_lesson_v2.mjs
        │
        ├── parseLessonBlocks()      # ## L{n} — + ### seksjoner
        ├── tableToBullets()         # | a | b | → «a — b»
        ├── trimToWordLimit()        # per blokk
        ├── pickPrimaryScenario()    # første eller høyest quiz-dekning
        ├── mergeExamTraps()         # fra Eksamensfeller + QUIZ_DRAFT
        └── validateLessonV2()       # 10-punkts kvalitetsport
        │
        ▼
docs/THEORY_*_PHASE2_V2.md           # menneskelig review
        │
        ▼
scripts/generate_phase2_*_seed.mjs   # buildLessonContentV2()
        │
        ▼
lessons.content + metadata.content_format = "v2"
```

### Regler transform-script kan automatisere

| Operasjon | Automatiserbar | Krever manuell review |
|-----------|:--------------:|:---------------------:|
| Tabell → punktliste | ✅ | Komplekse tabeller |
| Kutte over ordgrense | ✅ | — |
| Slå sammen modulgrense-sitater | ✅ | — |
| Velge primærscenario | ⚠️ delvis | Topp 20 % scenarioer |
| Omskrive til montørspråk | ❌ | ✅ (LLM eller redaktør) |
| «Hvorfor frister distraktoren» | ⚠️ delvis | Fra QUIZ_DRAFT + mikroleksjon |
| Huskeregler → Hvis/Når | ⚠️ delvis | ✅ |

### QUIZ som transform-kilde

For Phase 2-moduler med ferdig quiz er **QUIZ_DRAFT_* + QUIZ_EXPLANATIONS_* V2** autoritative for:

- **Blokk 4 Scenario** — stjel scene fra spørsmålstekst (VV01, BL03, …)
- **Blokk 5 Eksamensfelle** — fra mikroleksjon §5 og §8
- **Blokk 7 Husk dette** — fra mikroleksjon §7

Dette gir ** konsistens teori ↔ quiz** og reduserer manuelt arbeid med ~60 %.

### Migreringsrekkefølge (anbefalt)

1. **Pilot:** `varme-ventilasjon` (6 leksjoner, kompakt, fersk quiz) — valider format
2. **Kompakte moduler:** `verneutstyr-forstehjelp`, `fel-generelt`
3. **Standard 40-spørsmål:** `belysning`, `jording`, `vern`, …
4. **Phase 1:** `THEORY_EXPANDED_PHASE1` etter Phase 2-mal er stabil

### Seed-endring (teknisk)

Erstatt `buildLessonContent()` med `buildLessonContentV2()`:

```javascript
function buildLessonContentV2(blocks) {
  const order = [
    ["Hvorfor dette teller på prøven", blocks.hook],
    ["Kjerne — det du må kunne", blocks.core],
    ["Slik fungerer det", blocks.explain],
    ["Scenario i felt", blocks.scenario],
    ["Eksamensfelle", blocks.examTrap],
    ["Vanlige feil", blocks.commonMistakes],
    ["Husk dette", blocks.rules],
  ];
  return order
    .filter(([, body]) => body?.trim())
    .map(([title, body]) => `${title}\n\n${body.trim()}`)
    .join("\n\n");
}
```

Legg til i metadata: `"content_format": "v2"`, `"content_version": "2.0.0"`.

---

## Forhold til andre formater

| Format | Rolle | Forhold til V2 |
|--------|-------|----------------|
| **LESSON_STRUCTURE.md** | Phase 1 plan (25 leksjoner) | V2 erstatter **innholdsformat**, ikke slug-plan |
| **THEORY_*_PHASE2.md** | Faglig kilde (V1) | Kilde til transform — ikke vises direkte til lærling |
| **QUIZ_EXPLANATIONS_* V2** | Mikroleksjon etter svar | Dypere enn V2 — V2 forbereder, mikroleksjon repeterer |
| **THEORY_*_PHASE2.md i app** | `lessons.content` | Skal være V2 etter migrering |

**Regel:** Teori-leksjon (V2) = **4 min forberedelse**. Mikroleksjon = **2 min repetisjon etter feil svar**. De skal ** ikke duplisere** — teori er hook + kart, mikroleksjon er GPS etter feil.

---

## Referanser

- [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) — Phase 1 leksjonsplan
- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) — moduler og slugs
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) — eksamensverdi per modul
- [PEDAGOGICAL_IMPROVEMENTS_REPORT.md](./PEDAGOGICAL_IMPROVEMENTS_REPORT.md) — quiz v3-prinsipper (overførbart til teori)
- `src/features/lessons/screens/LessonScreen.tsx` — dagens visning (plain text)

---

**Status:** **KLAR FOR PILOT** — start med `varme-ventilasjon` (6 leksjoner) før bulk-transform av øvrige `THEORY_*`-moduler.
