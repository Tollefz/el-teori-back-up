# Theory Pipeline — Arkitektur (ELE3030)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Status:** Autoritativ arkitektur — **design only, ikke implementert**  
**Standard for lærlingstekst:** [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md)  
**Erstatter (over tid):** Monolitiske `THEORY_*_PHASE2.md` som seed-kilde · per-modul `generate_phase2_*_seed.mjs` for leksjonstekst

---

## Executive summary

Dagens system **fungerer teknisk**, men har **feil abstraksjonsnivå**: fagforfattere skriver produksjonsdokumenter (`THEORY_*.md`) som også brukes som app-innhold, via en generator som bevarer markdown og dokumentstruktur. V2-standarden og omskrevne leksjoner ligger i `docs/` uten kobling til pipeline.

**Anbefaling:** Én autoritativ kilde = **én fil per leksjon** i `content/lessons/`, med metadata i sidecar-filer — ikke i brødtekst. **Én generator** leser alle moduler, validerer mot V2, og skriver seed-SQL. `docs/` beholdes kun til standarder, reviews og importguider. `THEORY_*.md` avvikles som produksjonskilde (arkiveres eller brukes midlertidig som migreringskilde).

**Designspørsmål for ny utvikler om to år:** «Teorien ligger i `content/lessons/{modul}/{leksjon}.lesson.txt`. Kjør `node scripts/generate-lessons.mjs`, deretter `apply_phase2_{modul}.sql` i Supabase. Appen leser `lessons.content` uendret.» — tre steg, én mappe, én standard.

---

## 1. Analyse av dagens struktur

### Det som fungerer (behold)

| Lag | Status | Begrunnelse |
|-----|--------|-------------|
| **Supabase `lessons`-tabell** | ✅ | Riktig modell: `content`, `summary`, `metadata`, relasjon til `modules` |
| **Seed + `ON CONFLICT DO UPDATE`** | ✅ | Idempotent import, trygg re-deploy |
| **App: `LessonScreen` → `lessons.content`** | ✅ | Enkel, forutsigbar — passer V2 plain text |
| **Quiz-pipeline separat** | ✅ | Spørsmål og mikroleksjoner hører naturlig til egen flyt |
| **`LESSON_CONTENT_STANDARD_V2.md`** | ✅ | Autoritativ pedagogisk regel — bør enforcees av generator, ikke menneskelig disiplin |
| **`LESSON_REVIEW_V2_CHECKLIST.md`** | ✅ | Kvalitetsport før merge |

### Det som er feil (rotårsak)

| Problem | Hvor det oppstår |
|---------|------------------|
| **To sannheter** | `THEORY_*.md` (seed) vs. `LESSON_V2_REWRITE_*.md` (aldri i pipeline) |
| **Feil format i DB** | `buildLessonContent()` kopierer markdown/tabeller/blockquotes fra THEORY |
| **10+ dupliserte generatorer** | `generate_phase2_*_seed.mjs` — samme logikk kopiert per modul |
| **`docs/` er overbelastet** | Standarder, reviews, THEORY, quiz, import, arkitektur — samme mappe, ulike roller |
| **Monolitt per modul** | Én THEORY-fil med 6 leksjoner = vanskelig diff, vanskelig review, vanskelig parallel arbeid |
| **Metadata i brødtekst** | K05/K06, modulgrenser, versjon, repo-referanser lekker inn i `lessons.content` |

### Konklusjon

Problemet er **ikke** app, SQL eller Supabase. Det er **arkitekturvalget** om hva som er «kilden til sannhet» for det lærlingen leser, og **manglende validering** mellom kilde og database.

---

## 2. Autoritativ kilde — valg og begrunnelse

### Anbefalt sannhetskilde

**Én fil per leksjon** under `content/lessons/{module-slug}/{lesson-slug}.lesson.txt`

Plus **sidecar-metadata** i `content/lessons/{module-slug}/module.meta.json` og valgfritt `{lesson-slug}.meta.json`.

Dette er den **eneste** filen som generator leser for å fylle `lessons.content`.

### Hvorfor dette — og ikke alternativene

| Alternativ | Vurdering |
|------------|-----------|
| **`THEORY_*_PHASE2.md` (monolitt per modul)** | **Dårlig langsiktig.** Blandet målgruppe (forfatter + seed + review), markdown/tabeller innebygd, vanskelig å enforce V2, stor merge-konfliktflate, parser må forstå 9+ seksjonsnavn som endres over tid. **Behold som arkiv/migreringskilde, ikke produksjon.** |
| **`LESSON_V2_REWRITE_*.md` (samlet fil per modul)** | Bedre innhold, men fortsatt monolitt, fortsatt i `docs/`, ingen maskinlesbar struktur per leksjon, skalerer dårlig til 23+ moduler. **Midlertidig migreringsmål, ikke endestasjon.** |
| **Én mappe per modul, én fil per leksjon** | **Best.** Git-diff per leksjon, parallel redigering, enkel validering, enkel generator (`glob` + validate), ny utvikler ser filnavn = leksjon. |
| **Database som kilde** | **Avvist.** Ingen versjonering, vanskelig review, vanskelig offline redigering, bryter dagens git-baserte innholdsproduksjon. DB er **mål**, ikke **kilde**. |
| **CMS / ekstern editor** | **Avvist nå.** Unødvendig kompleksitet for teamstørrelse og modulvolum (~150–200 leksjoner totalt). Kan vurderes senere hvis `content/` importeres dit. |

### Filformat: `.lesson.txt` — ikke markdown

Suffixet signaliserer: **plain text only**. Ingen markdown-parser i app eller generator. Blokkoverskrifter er vanlige tekstlinjer definert i [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md).

---

## 3. Mappestruktur

### Foreslått layout

```
el-teori/
├── content/                          ← AUTORITATIV produksjonskilde (lærlingstekst)
│   └── lessons/
│       ├── grunnleggende-elektrisitet/
│       │   ├── module.meta.json
│       │   ├── elektriske-storrelser.lesson.txt
│       │   ├── ohms-lov.lesson.txt
│       │   └── ...
│       ├── varme-ventilasjon/
│       │   ├── module.meta.json
│       │   ├── varmeprinsipper.lesson.txt
│       │   ├── elektrisk-oppvarming.lesson.txt
│       │   └── ... (6 filer)
│       └── {module-slug}/
│           ├── module.meta.json
│           └── {lesson-slug}.lesson.txt
│
├── docs/                             ← Dokumentasjon, standarder, reviews (IKKE seed-kilde)
│   ├── LESSON_CONTENT_STANDARD_V2.md
│   ├── LESSON_REVIEW_V2_CHECKLIST.md
│   ├── THEORY_PIPELINE_ARCHITECTURE.md   ← dette dokumentet
│   ├── PHASE2_*_IMPORT.md
│   └── archive/                      ← avviklede THEORY_*, gamle rewrite-filer
│
├── scripts/
│   ├── generate-lessons.mjs          ← ÉN generator for all leksjonstekst (fremtidig)
│   ├── validate-lesson.mjs           ← Validering mot V2 (kan kalles fra generator + CI)
│   └── generate-quiz-{module}.mjs    ← Quiz forblir egen pipeline (foreløpig)
│
└── supabase/seed/
    ├── generated/                    ← (valgfritt) auto-generert output, tydelig merket
    │   └── {module}_lessons_content.sql
    └── apply_phase2_{module}.sql     ← Manuell eller concat fra generated/
```

### Organisasjonsprinsipper

| Prinsipp | Regel |
|----------|-------|
| **Modul = mappe** | Alle leksjoner for `varme-ventilasjon` ligger under `content/lessons/varme-ventilasjon/` |
| **Leksjon = fil** | Nøyaktig én `.lesson.txt` per leksjon-slug |
| **Metadata = JSON sidecar** | Aldri i `.lesson.txt` |
| **`docs/` = les-only for lærling** | Ingen fil i `docs/` skal være seed-kilde etter migrering |
| **Quiz ≠ teori** | `docs/QUIZ_*` og `content/quiz/` (fremtidig) er egen flyt, koblet via `lesson_slug` |

### Hva som bør slettes / flyttes / beholdes

| Nåværende | Handling | Begrunnelse |
|-----------|----------|-------------|
| `docs/THEORY_*_PHASE2.md` | **Flytt til `docs/archive/theory-v1/`** etter migrering | Historisk referanse, ikke produksjon |
| `docs/LESSON_V2_REWRITE_*.md` | **Importer til `content/`, deretter arkiver** | Innholdet er godt — plasseringen er feil |
| `scripts/generate_phase2_*_seed.mjs` (lesson-del) | **Avvikle** etter unified generator | 10 kopier av samme logikk |
| `scripts/generate_phase2_*_preflight.mjs` | **Slå sammen** til én lesson-preflight | Samme mønster overalt |
| `buildLessonContent()` | **Slett konseptet** | Er årsaken til markdown i DB |
| `docs/LESSON_STRUCTURE.md` | **Behold som historikk** | Phase 1-planlegging, erstattet av V2-standard |
| `supabase/seed/phase2_*_lessons_content.sql` | **Regenereres** fra `content/` | Output, ikke kilde |

---

## 4. Komplett flyt (målarkitektur)

```
┌─────────────────────────────────────────────────────────────────┐
│  FORFATTER (menneske)                                           │
│  Skriver/redigerer .lesson.txt + module.meta.json               │
│  Følger LESSON_CONTENT_STANDARD_V2.md                            │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  content/lessons/{module}/{lesson}.lesson.txt                   │
│  + module.meta.json                                             │
│  ← ENeste autoritative kilde for lessons.content                │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  scripts/validate-lesson.mjs                                    │
│  • 7 blokker, ordgrenser, forbudte mønstre                      │
│  • PASS / FAIL (LESSON_REVIEW_V2_CHECKLIST)                     │
│  • Stopper pipeline ved FAIL                                    │
└────────────────────────────┬────────────────────────────────────┘
                             │ kun ved PASS
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  scripts/generate-lessons.mjs                                   │
│  • Leser content/ (alle moduler eller --module=slug)            │
│  • Bygger lessons.content (= filinnhold verbatim)               │
│  • Bygger summary, metadata fra .meta.json                      │
│  • Skriver supabase/seed/{module}_lessons_content.sql           │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  supabase/seed/apply_phase2_{module}.sql                        │
│  PART 1: lessons (fra generated SQL)                            │
│  PART 2–3: quiz (egen generator, uendret konsept)               │
│  Kjøres manuelt i Supabase SQL Editor (eller CI senere)         │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  Supabase: public.lessons                                       │
│  content = plain text · metadata = JSONB · summary = kort       │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  React Native app                                               │
│  lessonsRepository → LessonScreen                               │
│  Viser content uendret (ingen transform)                          │
└─────────────────────────────────────────────────────────────────┘
```

### Quiz (parallell pipeline — bevisst separert)

```
docs/QUIZ_DRAFT_*.md  →  generate-quiz-*.mjs  →  questions.sql  →  Supabase questions
docs/QUIZ_EXPLANATIONS_*.md  →  mikroleksjon  →  explanations.sql  →  questions.explanation
```

Quiz refererer **leksjon-slug**, ikke THEORY-filsti. Kobling: `questions.lesson_id` → `lessons.slug`.

---

## 5. Generator — ansvar (ikke kode)

Én generator (`generate-lessons.mjs`) skal:

| Ansvar | Detalj |
|--------|--------|
| **Oppdage innhold** | Glob `content/lessons/**/*.lesson.txt` |
| **Validere** | Kalle validator for hver fil; **exit code ≠ 0** ved FAIL |
| **Bygge `lessons.content`** | Kopiere `.lesson.txt` **verbatim** — ingen transform, ingen wrapper (`## Introduksjon`) |
| **Bygge `lessons.summary`** | Fra `lesson.meta.json` eller `module.meta.json` |
| **Bygge `lessons.metadata`** | Fra JSON sidecar: `learning_objectives`, `competence_refs`, `content_format: "v2"`, `content_version` |
| **Bygge modul-rad** | Fra `module.meta.json`: slug, title, sort_order, exam_weight |
| **Generere SQL** | Idempotent INSERT/ON CONFLICT — samme mønster som i dag |
| **Rapportere** | Antall leksjoner, ord per leksjon, moduler generert |
| **Ikke gjøre** | Parse markdown, lese `docs/THEORY_*`, legge til overskrifter, konvertere tabeller |

### Validator — ansvar

| Sjekk | Kilde |
|-------|-------|
| Struktur (7 blokker, rekkefølge) | LESSON_CONTENT_STANDARD_V2 |
| Lengde 300–500 ord | Standard |
| Forbudt innhold (regex) | `**`, `\|`, K05–K15, `THEORY_`, modulgrense-fraser |
| Sidecar komplett | module.meta.json finnes, lesson slug matcher filnavn |

Validator kan kjøres **uavhengig** i CI på pull request — uten å generere SQL.

---

## 6. `lessons.content` — databasekontrakt

### Hva som skal ligge i `lessons.content`

| Tillatt | Eksempel |
|---------|----------|
| Plain text | Hele `.lesson.txt`-innholdet |
| Blokkoverskrifter (7 stk, eksakte navn) | `Hvorfor dette kommer på eksamen` |
| Blank linjer mellom blokker | Mobil-scan |
| Punktlister med `•` | Blokk 2, 6, 7 |
| Vanlige tall og enheter | `2000 W`, `22 °C` |
| ⚠️ som advarselstegn | Eksamensfelle-blokk |
| Bindestrek-linjer | `Ledning — varme gjennom gulv` |

### Forbudt i `lessons.content`

| Forbudt | Hvorfor |
|---------|---------|
| Markdown (`##`, `**`, `*`, `` ` ``, `>`, kodeblokker) | App renderer ikke markdown; vises som støy |
| Tabeller (`\|`) | Uleselig på mobil som plain text |
| Kompetansekoder (K01–K15) | Metadata — ikke lærlingstekst |
| Modulgrenser / «hører til X-modulen» | Forvirrer lærling; hører i quiz-forklaring eller utelates |
| Slugs og filreferanser | Internt |
| Versjon, sprint, seed, repo | Internt |
| §-henvisninger som hovedinnhold | Felt-språk skal erstatte |
| HTML | Ingen renderer |
| JSON / strukturert payload | Bruk `metadata` JSONB |

### Viktig designvalg

**Generator kopierer fil → DB uten endring.**  
Hvis filen er riktig, er DB riktig. All kvalitet håndheves **før** SQL genereres.

---

## 7. Metadata — hvor hva hører hjemme

| Felt | Lagring | Aldri i `.lesson.txt` |
|------|---------|:---------------------:|
| `slug` (modul + leksjon) | Filnavn + mappestruktur | ✅ |
| `title` | `lesson.meta.json` eller avledet | ✅ |
| `summary` (maks 25 ord) | `lesson.meta.json` → `lessons.summary` | ✅ |
| `sort_order` | `lesson.meta.json` | ✅ |
| `estimated_minutes` | `lesson.meta.json` (standard: 4) | ✅ |
| `learning_objectives[]` | `lesson.meta.json` → `lessons.metadata` | ✅ |
| `competence_refs[]` | `module.meta.json` eller per leksjon | ✅ |
| `content_version` | `module.meta.json` | ✅ |
| `content_format` | Hardkodet `"v2"` i generator | ✅ |
| `phase`, `review_status` | `module.meta.json` | ✅ |
| `exam_weight`, modul-tittel | `module.meta.json` | ✅ |

### Eksempel `module.meta.json` (konseptuelt)

```json
{
  "slug": "varme-ventilasjon",
  "title": "Varme og ventilasjon",
  "sort_order": 15,
  "exam_weight": 0.03,
  "phase": 2,
  "content_version": "2.0.0",
  "competence_refs": ["K05", "K06", "K08"]
}
```

### Eksempel `varmeprinsipper.meta.json` (konseptuelt)

```json
{
  "slug": "varmeprinsipper",
  "title": "Varmeprinsipper og energi i bygg",
  "summary": "Ledning, konveksjon, stråling og varmetap — grunnlaget for resten av modulen.",
  "sort_order": 1,
  "estimated_minutes": 4,
  "learning_objectives": [
    "Forklar ledning, konveksjon og stråling med eksempel fra felt",
    "Skille effekt og energi uten å regne"
  ]
}
```

**Regel:** Metadata er **maskinlesbar** og **redaktør-synlig**. Lærlingen ser kun `content`, `summary` og `learning_objectives` (som nøkkelpunkter i app).

---

## 8. Migrering — uten å ødelegge eksisterende

### Faser (anbefalt rekkefølge)

| Fase | Handling | Risiko |
|------|----------|--------|
| **M0 — Fryse** | Ingen nye endringer i `THEORY_*` for moduler som migreres | Lav |
| **M1 — Pilot** | Flytt `LESSON_V2_REWRITE` varme-ventilasjon → `content/lessons/varme-ventilasjon/*.lesson.txt` | Lav |
| **M2 — Generator v2** | Implementer `generate-lessons.mjs` + validator; generer SQL for pilot | Medium |
| **M3 — Re-import** | Kjør ny `lessons_content.sql` for pilotmodul i Supabase | Medium — testmiljø først |
| **M4 — Moduler Phase 2** | Migrer én modul om gangen (transform eller omskriv fra THEORY) | Medium |
| **M5 — Phase 1** | Migrer 25 leksjoner fra `phase1_lessons_content.sql` / THEORY | Høy volum, lav kompleksitet per fil |
| **M6 — Avvikle** | Arkiver THEORY, fjern lesson-del fra `generate_phase2_*_seed.mjs` | Lav etter M4 |
| **M7 — Quiz-kobling** | Oppdater mikroleksjon metadata: `theory_ref` → leksjon-slug, ikke THEORY-fil | Lav |

### Hva som **ikke** endres i migrering

| Komponent | Behold |
|-----------|--------|
| Supabase schema | Uendret |
| `questions` / `question_options` | Uendret inntil quiz migreres |
| App-kode | Uendret (V2 plain text fungerer bedre umiddelbart) |
| Eksisterende seed for quiz/explanations | Fortsett å bruke til quiz er koblet om |

### Transform vs. omskriv

| Modulstatus | Anbefalt |
|-------------|----------|
| Ferdig V2-omskrevet (varme-ventilasjon) | **Kopier direkte** til `content/` |
| THEORY med god faglig kjerne | **Omskriv til V2** — ikke automatisk strip markdown (kvalitetstap) |
| Phase 1 med kortere tekst | **Omskriv til V2** — uansett |

**Unngå:** Automatisk «strip markdown» fra THEORY som permanent løsning. Det produserer dårlig V2 og skjuler behovet for ekte omskriving.

### Dual-run periode

I overgangsperioden kan **én modul** ha:
- gammel quiz (fra QUIZ_DRAFT)
- ny leksjonstekst (fra `content/`)

Det er **akseptabelt** — quiz og teori er allerede separate tabeller.

---

## 9. Fremtidige moduler — skalerbarhet

Arkitekturen skal tåle:

| Fremtidig modul | Hvordan det fungerer |
|-----------------|----------------------|
| Solceller | Ny mappe `content/lessons/solceller/` + 6 `.lesson.txt` + `module.meta.json` |
| Lading | Samme mønster |
| Smarthus | Samme — distraktorer (KNX) i **quiz**, ikke i leksjonstekst |
| Industri | Flere leksjoner = flere filer, ingen monolitt |
| Motorer | `exam_weight` og `sort_order` i module.meta.json |

**Hvorfor det skalerer:**

- **Lineær vekst:** 1 ny modul = 1 mappe + N filer — ingen ny generator
- **Uavhengig review:** PR kan berøre én `.lesson.txt`
- **Validator er modul-agnostisk:** Samme regler for alle temaer
- **App endres ikke** per modul

Antatt volum: ~200 leksjoner × ~400 ord = håndterbart for git og generator på sekunder.

---

## 10. Risiko og mitigering

| Risiko | Sannsynlighet | Konsekvens | Mitigering |
|--------|:-------------:|:----------:|------------|
| Forfatter redigerer feil fil (THEORY i stedet for content/) | Høy | Gammel tekst i DB | Arkiver THEORY; CI feiler hvis THEORY endres uten archive; tydelig README i `content/` |
| Dual sannhet under migrering | Høy | Forvirring | **Hard regel:** kun `content/` genererer SQL; docs er read-only for seed |
| Quiz mikroleksjoner refererer THEORY § L3 | Medium | Inkonsistens | Migrer `theory_ref` til `lesson_slug` i quiz-metadata |
| Validator for streng → blokkerer merge | Medium | Frustrasjon | Tydelige feilmeldinger; `validate-lesson.mjs` kjørbart lokalt |
| Validator for løs → dårlig DB | Medium | Dårlig UX | LESSON_REVIEW_V2_CHECKLIST som autoritativ regelsett |
| Glemmer re-import Supabase | Medium | App viser gammel tekst | Import-doc med verifikasjonsspørring; `content_version` i metadata |
| 10 gamle generatorer vedlikeholdes parallelt | Høy (nå) | Bug i én modul | **Avvikle** etter unified generator |
| App uten strukturert UI | Lav | V2 OK som text, men ikke optimal | Fremtidig: les `metadata.content_format` og render blokk-kort — **ikke blocker** |

---

## 11. Anbefaling — én løsning

### Beslutning

**Innfør `content/lessons/` som eneste autoritative kilde for lærlingstekst, med én fil per leksjon (`.lesson.txt`) og JSON sidecar for metadata. Erstatt per-modul THEORY→seed lesson-logikk med én validator og én generator. Flytt `docs/THEORY_*` til arkiv etter migrering. Behold quiz-pipeline separat, koblet via slug.**

### Hva en ny utvikler gjør (cheat sheet)

1. **Finn teorien:** `content/lessons/{modul-slug}/` — én fil per leksjon  
2. **Les reglene:** `docs/LESSON_CONTENT_STANDARD_V2.md`  
3. **Valider:** `node scripts/validate-lesson.mjs content/lessons/varme-ventilasjon/`  
4. **Generer SQL:** `node scripts/generate-lessons.mjs --module=varme-ventilasjon`  
5. **Importer:** `supabase/seed/apply_phase2_varme_ventilasjon.sql` i Supabase  
6. **Verifiser:** `SELECT slug, left(content, 80) FROM lessons WHERE ...`  
7. **App:** Leser `lessons.content` — ingen magi

**Tre filtyper å forstå. Én flyt. Ingen THEORY i veien.**

### Hva som **ikke** skal gjøres

- **Ikke** patch `buildLessonContent()` til å strippe markdown fra THEORY  
- **Ikke** lage V3-generator oppå V1 uten å avvikle V1  
- **Ikke** la `docs/` være seed-kilde  
- **Ikke** putte metadata i brødtekst  
- **Ikke** én ny monolitt `LESSON_ALL.md`

---

## 12. Relasjon til eksisterende dokumenter

| Dokument | Rolle etter migrering |
|----------|----------------------|
| [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) | Autoritativ skriveregel — uendret |
| [LESSON_REVIEW_V2_CHECKLIST.md](./LESSON_REVIEW_V2_CHECKLIST.md) | Menneskelig + maskinell kvalitetsport |
| [LESSON_V2_REWRITE_VARME_VENTILASJON.md](./LESSON_V2_REWRITE_VARME_VENTILASJON.md) | **Kilde for migrering** → deretter arkiv |
| `docs/THEORY_*_PHASE2.md` | **Arkiv** — faglig referanse, ikke produksjon |
| `docs/PHASE2_*_IMPORT.md` | Oppdateres til å peke på `content/` + ny generator |
| `docs/CONTENT_ARCHITECTURE.md` | Modulplan (slugs, antall) — behold, peker til `content/lessons/` |

---

## 13. Suksesskriterier

Arkitekturen er vellykket når:

- [ ] Ingen fil i `docs/` brukes til å generere `lessons.content`
- [ ] `lessons.content` i DB inneholder **null** markdown-tabeller og `**`
- [ ] Én generator bygger alle modulers lesson SQL
- [ ] Validator PASS er obligatorisk før merge
- [ ] Ny modul = ny mappe + filer — **ingen ny generator**
- [ ] Ny utvikler forstår flyten på **under 30 minutter** uten muntlig overlevering

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0.0 | 2026-06-14 | Første arkitektur — design only |
