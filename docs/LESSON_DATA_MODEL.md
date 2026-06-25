# Leksjonsdatamodell — Arkitektur (ELE3030)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Status:** Autoritativ datamodell — **design only, ikke implementert**  
**Pedagogisk grunnlag:** [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) (7 blokker)  
**Pipeline-kontekst:** [THEORY_PIPELINE_ARCHITECTURE.md](./THEORY_PIPELINE_ARCHITECTURE.md) (kildefiler og generator — oppdateres etter denne beslutningen)

---

## Executive summary

Dagens `lessons.content` er én lang `TEXT`-streng. Det fungerte som MVP, men låser appen til tekstvegger og gjør fremtidige behov (seksjonsvis UI, media, fremdrift, søk, AI, oversettelser) unødvendig vanskelige.

**Anbefaling:** Erstatt monolittisk tekst med et **versjonert JSON-dokument** (`content_document JSONB`) der hver leksjon er en ordnet liste av **7 seksjoner med stabile nøkler**, og hver seksjon inneholder **typede innholdsblokker** (tekst, punktliste, advarsel, media-referanse). Brukerdata (lest, favoritt) og media ligger i **egne tabeller** som refererer seksjonsnøkler — ikke i brødteksten.

**Beslutningsregel:** Vi velger ikke det enkleste lagringsformatet. Vi velger det formatet som gir best mobilopplevelse og enklest vedlikehold over 5 år.

---

## 1. Dagens modell

### Database (Supabase)

Tabellen `public.lessons` har i dag:

| Kolonne | Type | Rolle |
|---------|------|-------|
| `id`, `module_id`, `slug`, `title` | — | Identitet og navigasjon |
| `summary` | TEXT | Kort oppsummering (egen kolonne) |
| `content` | TEXT | **Hele leksjonen som én streng** |
| `estimated_minutes` | SMALLINT | Lesetid |
| `sort_order`, `is_active` | — | Modulrekkefølge og synlighet |
| `metadata` | JSONB | `learning_objectives`, `keywords`, `content_version`, m.m. |

Relatert innhold (quiz) ligger i `questions` via `lesson_id`.

### App (React Native)

`LessonScreen` henter én rad og viser:

1. **Oppsummering** — `summary`
2. **Nøkkelpunkter** — `metadata.learning_objectives` (via repository)
3. **Teori** — hele `content` i **ett** `<Text>`-element

Ingen seksjonsvis rendering. Ingen markdown-parser. Ingen fremdrift per del.

### Pedagogisk modell (V2 — ikke reflektert i DB)

Leksjonen skal alltid ha **7 blokker i fast rekkefølge**:

1. Hvorfor dette kommer på eksamen  
2. Det viktigste du må kunne  
3. Slik fungerer det  
4. Scenario fra virkeligheten  
5. Vanlig eksamensfelle  
6. Vanlige feil  
7. Husk dette  

Disse finnes i dag **implisitt** i tekststrengen (eller mangler), ikke som first-class data.

### Kilde → database i dag

```
THEORY_*.md  →  generator  →  lessons.content (TEXT)  →  LessonScreen (flat Text)
```

V2-innhold og struktur valideres ikke strukturelt mot databasen.

---

## 2. Problemer med dagens modell

| Problem | Konsekvens |
|---------|------------|
| **Én tekststreng** | Appen kan ikke vise kort, seksjoner, collapsible UI eller visuell hierarki |
| **Markdown i DB** | `**`, tabeller og `##` vises som rå tekst — dårlig mobilopplevelse |
| **Duplisert informasjon** | Blokk 2 («Det viktigste du må kunne») overlapper `metadata.learning_objectives` og `summary` |
| **Ingen seksjonsidentitet** | Umulig å markere «lest», favorisere del, eller vise fremdrift |
| **Vanskelig validering** | Ordantall, rekkefølge og forbudte mønstre krever tekst-parsing |
| **Søk og AI** | Hele blobben må parses for å finne «eksamensfelle»-delen |
| **Media fremtid** | Bilder/video kan ikke knyttes til riktig pedagogisk kontekst |
| **Oversettelser** | Hele strengen må dupliseres; ingen per-seksjon diff |
| **Skalerbarhet** | Nye blokker krever konvensjon i fri tekst — ingen schema-kontrakt |

**Rotårsak:** Vi lagrer **presentasjon og struktur som tekst**, mens den pedagogiske modellen er **strukturert**.

---

## 3. Designprinsipper (5-års perspektiv)

| Prinsipp | Betydning |
|----------|-----------|
| **Struktur ≠ presentasjon** | DB lagrer seksjoner og blokker; app velger hvordan de vises |
| **Stabile seksjonsnøkler** | `exam_relevance`, `key_takeaways`, … — UI-titler kan endres uten migrering |
| **Typede blokker** | Tekst i dag; bilde, video, animasjon i morgen — uten schema-brudd |
| **Én lesing per request** | Mobilapp skal hente hele leksjonen i ett kall |
| **Brukerstate separert** | Lest/favoritt hører ikke hjemme i innholdsdokumentet |
| **Schema-versjonering** | `schema_version` i dokumentet; app og validator støtter flere versjoner midlertidig |
| **Plain text som avledning** | Søk/eksport kan genereres fra struktur — ikke omvendt |

---

## 4. Alternative modeller

### Alternativ A — Monolittisk TEXT (status quo, forbedret)

**Beskrivelse:** Behold `content TEXT`. Forbedre innholdskvalitet (V2 plain text, ingen markdown). App parser seksjoner ved å splitte på kjente overskriftslinjer.

```
lessons.content = "Hvorfor dette kommer på eksamen\n\nPanelovn og...\n\nDet viktigste..."
```

| Dimensjon | Vurdering |
|-----------|-----------|
| **Fordeler** | Enklest seed; én kolonne; ingen schema-endring; mennesker kan lese rå SQL |
| **Ulemper** | Parser i app er skjør; seksjonsnøkler er konvensjon, ikke kontrakt; media umulig; validering = regex |
| **Ytelse** | Excellent (én kolonne, liten payload ~2–4 KB) |
| **Enkelhet** | Høy på lagring, lav i app og validator |
| **Vedlikehold** | Dårlig — hver klient må holde overskriftsliste synkron med standard |
| **Skalerbarhet** | Nye blokker = ny overskrift å parse; oversettelser = dupliser hele streng |
| **Mobilopplevelse** | Dårlig uten robust parser; fortsatt én `<Text>` uten rik UI |
| **AI-generering** | Må generere hele dokumentet; vanskelig å regenerere én seksjon |
| **Seed-generering** | Trivial — copy/paste tekst |
| **Supabase** | Fulltext search på TEXT fungerer; ingen JSON-indeksering |
| **React Native** | Krever custom parser + SectionList; feil ved ekstra blanklinje |

**Konklusjon A:** Bedre innhold, **samme arkitektur**. Løser ikke strukturproblemet.

---

### Alternativ B — JSONB-dokument på leksjonsraden

**Beskrivelse:** Erstatt (eller supplementer) `content` med `content_document JSONB` — hele leksjonen som ett versjonert dokument.

```json
{
  "schema_version": "2.0",
  "locale": "nb-NO",
  "sections": [
    {
      "key": "exam_relevance",
      "title": "Hvorfor dette kommer på eksamen",
      "blocks": [
        { "type": "paragraph", "text": "Panelovn og kalde vinduer..." }
      ]
    },
    {
      "key": "key_takeaways",
      "title": "Det viktigste du må kunne",
      "blocks": [
        { "type": "bullet_list", "items": ["Forklar ledning...", "Skille effekt..."] }
      ]
    }
  ]
}
```

Valgfri avledet kolonne: `search_text TEXT` (generert ved import for fulltext).

| Dimensjon | Vurdering |
|-----------|-----------|
| **Fordeler** | Én query; eksplisitt struktur; JSON Schema-validering; seksjonsvis UI naturlig; utvidbar med block types |
| **Ulemper** | Seed SQL blir verbose; redigering i SQL Editor vanskelig; store dokumenter kan bli tunge (fortsatt små i praksis) |
| **Ytelse** | Very good — én rad, ~3–8 KB JSONB, cache vennlig |
| **Enkelhet** | Middels — ett objekt å forstå; krever types i app |
| **Vedlikehold** | God — schema_version + validator; én generator |
| **Skalerbarhet** | Nye block types uten migrering; nye seksjoner krever schema bump |
| **Mobilopplevelse** | Excellent — `sections.map()` → kort, accordion, ikoner per key |
| **AI-generering** | Excellent — prompt per `section.key`; regenerer én seksjon |
| **Seed-generering** | Generator serialiserer JSON → SQL; kilde kan være `.lesson.json` |
| **Supabase** | JSONB + GIN-indeks på keys; `search_text` for tsvector |
| **React Native** | `SectionRenderer` per block.type; ingen parsing |

**Konklusjon B:** Sterk kandidat — best balanse mellom enkelhet og struktur.

---

### Alternativ C — Faste kolonner per seksjon

**Beskrivelse:** Syv (eller flere) dedikerte TEXT/JSONB-kolonner på `lessons`:

```
exam_relevance_text
key_takeaways_json
how_it_works_text
scenario_text
exam_trap_text
common_mistakes_json
remember_text
```

| Dimensjon | Vurdering |
|-----------|-----------|
| **Fordeler** | Tydelig SQL; enkel SELECT per del; lett å forstå for SQL-brukere |
| **Ulemper** | Kolonneeksplosjon; hver ny blokk = migrering; blanding TEXT/JSON inkonsistent; media passer dårlig |
| **Ytelse** | Excellent |
| **Enkelhet** | Høy initialt, synkende over tid |
| **Vedlikehold** | Dårlig — 7+ kolonner × schema-endringer; duplisert tittel/logikk |
| **Skalerbarhet** | Dårlig — «blokk 8» krever ALTER TABLE |
| **Mobilopplevelse** | Good — app mapper kolonne → komponent; men ingen block types |
| **AI-generering** | OK — én kolonne om gangen |
| **Seed-generering** | Verbose INSERT med mange kolonner |
| **Supabase** | Enkel indeksering per kolonne |
| **React Native** | Manuell mapping per kolonne — vokser med antall seksjoner |

**Konklusjon C:** Tydelig, men **for rigid** for 5-års horisont.

---

### Alternativ D — Normalisert `lesson_sections`-tabell

**Beskrivelse:** Egen tabell; én rad per seksjon per leksjon.

```
lesson_sections (
  id, lesson_id, section_key, sort_order,
  title, blocks JSONB, created_at, updated_at
)
```

App henter: `SELECT * FROM lesson_sections WHERE lesson_id = ? ORDER BY sort_order`

| Dimensjon | Vurdering |
|-----------|-----------|
| **Fordeler** | Best for CMS/admin; delvis oppdatering; per-seksjon analytics; fremdrift naturlig (FK til section_id) |
| **Ulemper** | 7 rows × ~200 leksjoner = ~1400 rader (fortsatt lite); krever JOIN eller 2 queries; seed mer kompleks |
| **Ytelse** | Good — 7 ekstra rader per leksjon; kan batch-fetch |
| **Enkelhet** | Lavere — flere tabeller å forstå |
| **Vedlikehold** | God for redaksjonelt CMS; tyngre for git-basert innhold |
| **Skalerbarhet** | Excellent — nye seksjoner = nye rader |
| **Mobilopplevelse** | Excellent — identisk med B når aggregert |
| **AI-generering** | Excellent — oppdater én rad |
| **Seed-generering** | Mange INSERTs; ON CONFLICT per section_key |
| **Supabase** | RLS per section mulig; mer kompleks |
| **React Native** | Aggregér til array i repository — samme UI som B |

**Konklusjon D:** Best for **CMS-drevet** redaksjon; overkill for git-basert pipeline med ~200 leksjoner.

---

### Alternativ E — Block-dokument med separate asset- og progress-tabeller (anbefalt hybrid)

**Beskrivelse:** Kombinerer **B som kjerne** med **normaliserte støttetabeller** for det som ikke er innhold:

```
lessons.content_document     JSONB   ← autoritativ leksjon (7 seksjoner × blocks)
lessons.search_text          TEXT    ← avledet fulltext (generert)
lessons.content_hash         TEXT    ← endringsdeteksjon / cache invalidation

lesson_assets                ← bilder, video, lyd (referert fra blocks)
user_lesson_section_progress ← user_id, lesson_id, section_key, read_at
user_lesson_favorites        ← user_id, lesson_id
lesson_translations          ← lesson_id, locale, content_document (fremtid)
```

**Block-typer (startsett, utvidbart):**

| type | Formål | Fremtid |
|------|--------|---------|
| `paragraph` | Brødtekst | — |
| `bullet_list` | Punktlister (blokk 2, 6, 7) | — |
| `callout` | Eksamensfelle / advarsel (⚠️) | variant: `warning`, `tip` |
| `media` | Referanse til `lesson_assets` | bilde, illustrasjon, animasjon, video, lyd |

**Seksjonsnøkler (stabile, engelske — titler på norsk i `title`):**

| key | V2-blokk |
|-----|----------|
| `exam_relevance` | Hvorfor dette kommer på eksamen |
| `key_takeaways` | Det viktigste du må kunne |
| `how_it_works` | Slik fungerer det |
| `real_world_scenario` | Scenario fra virkeligheten |
| `exam_trap` | Vanlig eksamensfelle |
| `common_mistakes` | Vanlige feil |
| `remember` | Husk dette |

| Dimensjon | Vurdering |
|-----------|-----------|
| **Fordeler** | Alt fremtidig behov har naturlig hjem; innhold forblir ett dokument; media/progress/favoritt forurenser ikke JSON |
| **Ulemper** | Flere tabeller; krever disiplin på asset-referanser |
| **Ytelse** | Very good — fortsatt én hovedquery for innhold |
| **Enkelhet** | Middels — tydelig separasjon innhold vs. brukerstate |
| **Vedlikehold** | Excellent |
| **Skalerbarhet** | Excellent |
| **Mobilopplevelse** | Excellent |
| **AI-generering** | Excellent |
| **Seed-generering** | Generator produserer JSON + assets + search_text |
| **Supabase** | JSONB + støttetabeller — standard mønster |
| **React Native** | `LessonDocumentRenderer` + progress hooks |

**Konklusjon E:** **Anbefalt modell** — B med bevisst separerte støttetabeller.

---

## 5. Én tekst vs. strukturert data — konsekvensanalyse

| Aspekt | Én TEXT-streng | Strukturert JSON-dokument |
|--------|----------------|---------------------------|
| **App-rendering** | Parser eller tekstvegg | Seksjonskomponenter, accordion, ikoner |
| **Mobil UX** | Scroll-maraton | Scanbare kort; «Husk dette» kan highlightes |
| **Validering** | Fragile regex | JSON Schema: nøkler, rekkefølge, ordgrenser per seksjon |
| **Fremdrift «lest»** | Umulig uten parse | `section_key` i progress-tabell |
| **Favoritter** | Kun hele leksjonen | Leksjon + evt. seksjon |
| **Media** | URL i tekst (hack) | `media`-block → `lesson_assets` |
| **Søk** | Fulltext på blob | `search_text` + evt. seksjonsnivå senere |
| **AI-oppsummering** | Hele dokumentet | Per seksjon eller `remember`-only |
| **AI-spørsmål** | Kontekst uklart | `exam_trap` + `key_takeaways` som prompt-input |
| **Oversettelser** | Dupliser hele `content` | `lesson_translations.content_document` per locale |
| **Nye blokker** | Konvensjon | `schema_version` 2.1 + valgfri seksjon |
| **Seed** | Enkel string escape | JSON serialisering (automatisert) |
| **Git diff** | Uleselig for lange endringer | Strukturert `.lesson.json` — diff per seksjon |
| **Feilrisiko** | Overskrift endret → parser knekker | Validator feiler ved BUILD — ikke i app |

**Konklusjon:** For en pedagogisk modell med **fast antall named sections**, er strukturert data riktig abstraksjon. TEXT er kompresjon av struktur — tap av informasjon som appen trenger.

---

## 6. Sammenligningstabell

Skala: ⭐ (dårlig) → ⭐⭐⭐⭐⭐ (utmerket)

| Kriterium | A TEXT | B JSONB doc | C Kolonner | D Sections tabell | E Hybrid (anbefalt) |
|-----------|:------:|:-----------:|:----------:|:-----------------:|:-------------------:|
| Mobilopplevelse | ⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Vedlikehold (5 år) | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Enkelhet (totalt) | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ |
| Ytelse (mobil lesing) | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Validerbarhet | ⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Skalerbarhet (media, blokker) | ⭐ | ⭐⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| AI-generering | ⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Seed / git-workflow | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ |
| Søk | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Oversettelser | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Brukerfremdrift | ⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Supabase-egnethet | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| React Native-egnethet | ⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |

---

## 7. Anbefalt modell — detaljdesign

### 7.1 Kjerne: `content_document` (JSONB)

Erstatt `content TEXT` med `content_document JSONB NOT NULL` (etter migrering). Behold `content` som **deprecated** midlertidig, eller dropp etter overgang.

**Dokumentskjema (konseptuelt):**

```
LessonDocument
├── schema_version: "2.0"
├── locale: "nb-NO"
└── sections: Section[7]        ← alltid 7, fast rekkefølge, unike keys
    ├── key: SectionKey
    ├── title: string           ← norsk visningstittel
    └── blocks: Block[1..n]
        ├── paragraph   { text }
        ├── bullet_list { items: string[] }
        ├── callout     { variant, text }
        └── media       { asset_id, caption? }
```

**Regler:**

- Alle 7 `section_key` skal finnes — validator enforceer
- Ordgrenser per seksjon (fra V2) valideres på `plain_text_extract(blocks)`
- Titler kan endres i UI uten migrering; keys endres aldri
- `summary` kolonne beholdes som **elevator pitch** (maks 25 ord) — ikke dupliser blokk 1

### 7.2 Avledet: `search_text`

Plain text generert ved import fra alle blocks. Brukes til:

- Postgres fulltext search (`tsvector`)
- Eksport til PDF/tekst
- AI-indeks uten å parse JSON i runtime

### 7.3 Støttetabeller

| Tabell | Formål |
|--------|--------|
| `lesson_assets` | `id`, `lesson_id`, `type`, `storage_path`, `alt_text`, `metadata` |
| `user_lesson_section_progress` | `user_id`, `lesson_id`, `section_key`, `completed_at` |
| `user_lesson_favorites` | `user_id`, `lesson_id`, `created_at` |
| `lesson_translations` | `lesson_id`, `locale`, `content_document` (fremtid) |
| `lesson_ai_artifacts` | `lesson_id`, `type` (summary/questions), `payload`, `model_version` (fremtid, cache) |

Brukerstate **skal aldri** skrives inn i `content_document`.

### 7.4 Hva skjer med `metadata` JSONB?

Behold for **redaksjonelt**, ikke for lærlingstekst:

| Felt | Hvor |
|------|------|
| `learning_objectives` | **Flytt inn i** `sections[key_takeaways]` — fjern duplikat |
| `competence_refs` (K05–K15) | `metadata` (internt) |
| `content_version` | `metadata` |
| `content_format` | `"document_v2"` |
| `keywords` | Avled fra `search_text` eller `metadata` |

### 7.5 App-visning (målbilde)

```
LessonScreen
├── Header (title, module, estimated_minutes)
├── Progress bar (7 dots — fra section_progress)
├── SectionCard × 7
│   ├── SectionHeader (title, icon per key, collapse toggle)
│   └── BlockRenderer × n (paragraph, list, callout, media)
├── AI-oppsummering (valgfri, fremtid — cachet)
└── Start quiz
```

Blokk 5 (`exam_trap`) og 6 (`common_mistakes`) får visuelt distinkt `callout`-styling — uten markdown.

### 7.6 Kildefiler (kobling til pipeline)

Oppdater [THEORY_PIPELINE_ARCHITECTURE.md](./THEORY_PIPELINE_ARCHITECTURE.md):

- **Erstatt** `.lesson.txt` med **`.lesson.json`** som matcher `content_document`-skjema (eller YAML med JSON-export)
- Generator: validate → serialize → SQL
- **Ingen** `content TEXT` i måltilstand

Forfattere redigerer strukturert innhold; de skriver ikke JSON manuelt uten validering — editor/VS Code schema + generator.

---

## 8. Fremtidige behov — hvordan modellen støtter dem

| Behov | Løsning i modellen |
|-------|-------------------|
| **Bilder / illustrasjoner** | `media` block → `lesson_assets` (type: image) |
| **Animasjoner / video / lyd** | Samme — `type` på asset; app velger player |
| **Skjul/utvid seksjoner** | UI-state (lokal) + `section_key`; innhold uendret |
| **Markere seksjon som lest** | `user_lesson_section_progress.section_key` |
| **Favoritter** | `user_lesson_favorites` |
| **AI-oppsummering** | Generer fra `content_document`; cache i `lesson_ai_artifacts` |
| **AI-spørsmål** | Prompt med `key_takeaways` + `exam_trap` blocks |
| **Søk** | `search_text` tsvector; senere: seksjonsvekt |
| **Eksport** | Serialiser `sections` → PDF/Markdown (presentasjon, ikke kilde) |
| **Oversettelser** | `lesson_translations` med eget `content_document` per locale |
| **Nye blokker** | Ny `section_key` i schema 2.1 — app ignorerer ukjente keys |

---

## 9. Migreringsstrategi

### Fase 0 — Schema (uten innholdsendring)

- Legg til `content_document JSONB`, `search_text TEXT`, `content_hash TEXT`
- Behold `content TEXT` — app bruker fortsatt gammel kolonne

### Fase 1 — Transform-pipeline

- Skript (fremtidig): parse eksisterende `content` eller V2 `.txt` → `content_document`
- Valider mot JSON Schema
- Fyll `search_text`
- **Ikke slett** `content` ennå

### Fase 2 — App dual-read

- App: hvis `content_document` finnes → ny renderer; ellers fallback til `content` TEXT
- Test på én modul (varme-ventilasjon)

### Fase 3 — Seed-regenerering

- All ny innhold produseres kun som `content_document`
- Generator oppdateres (se pipeline-arkitektur)

### Fase 4 — Deprecate TEXT

- Fjern `content` kolonne (eller la stå tom)
- Fjern dual-read i app

### Fase 5 — Brukerfeatures

- `user_lesson_section_progress`
- Favoritter, søk, AI — uavhengig av innholdsmigrering

### Prinsipp: ingen big bang

Hver modul kan migreres individuelt. Quiz påvirkes ikke (`lesson_id` uendret).

---

## 10. Risiko

| Risiko | Sannsynlighet | Mitigering |
|--------|:-------------:|------------|
| JSON Schema for komplekst for forfattere | Medium | `.lesson.json` genereres fra enklere kilde; VS Code schema-validering |
| Seed SQL blir uleselig | Høy | Akseptabelt — SQL er deploy-artifact; kilde er lesbar JSON |
| App-complexity øker | Medium | Én `LessonDocumentRenderer`; block types start minimal |
| Dual-read periode skaper bugs | Medium | Feature flag per modul; `content_format` i metadata |
| Over-engineering før media trengs | Lav | Start med 3 block types; media er optional block |
| `learning_objectives` duplikat | Høy (nå) | Flytt til `key_takeaways`; fjern fra metadata i app |
| Søk glemt ved migrering | Medium | `search_text` genereres alltid i pipeline — obligatorisk felt |

---

## 11. Beslutning

| Spørsmål | Beslutning |
|----------|------------|
| TEXT eller strukturert? | **Strukturert** — `content_document JSONB` |
| Én tabell eller normalisert seksjoner? | **Én JSONB på leksjonsrad** for innhold; **støttetabeller** for assets, progress, favoritter, oversettelser |
| Hva med `summary`? | **Behold** som egen kolonne (kort hook) |
| Hva med `metadata.learning_objectives`? | **Avvikle som egen UI-kilde** — vis `key_takeaways`-seksjonen |
| Hva med `content TEXT`? | **Deprecate og fjern** etter migrering |
| Kildeformat i git? | **`.lesson.json`** per leksjon (oppdaterer pipeline-arkitektur) |

---

## 12. Konklusjon

**Hvis vi skulle startet prosjektet på nytt i dag, ville vi valgt denne modellen:**

> **`lessons.content_document` (JSONB)** — et versjonert dokument med **7 faste seksjoner identifisert med stabile nøkler**, hver med **typede innholdsblokker** (`paragraph`, `bullet_list`, `callout`, `media`), supplert med **`search_text`** for søk, **`lesson_assets`** for media, og **`user_lesson_section_progress`** for lesefremdrift — med **`content TEXT` avviklet** som lagringsformat for lærlingstekst.

Dette er ikke det enkleste alternativet (Alternativ A vinner på kort sikt). Det er det alternativet som gjør leksjonsskjermen **scanbar på mobil**, lar oss **validere pedagogisk struktur maskinelt**, og ikke krever schema-brudd når vi legger til illustrasjoner, AI eller oversettelser de neste fem årene.

---

## Relaterte dokumenter

| Dokument | Relasjon |
|----------|----------|
| [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) | Definerer innhold per seksjon — mappes til `sections[].blocks` |
| [THEORY_PIPELINE_ARCHITECTURE.md](./THEORY_PIPELINE_ARCHITECTURE.md) | Må oppdateres: `.lesson.json` → `content_document` |
| [LESSON_REVIEW_V2_CHECKLIST.md](./LESSON_REVIEW_V2_CHECKLIST.md) | Validator regler — utvides med JSON Schema |

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0.0 | 2026-06-14 | Første datamodell — design only |
