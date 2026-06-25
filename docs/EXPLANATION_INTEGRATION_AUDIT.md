# El-Teori — Explanation Integration Audit (Sprint E)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** E — Explanation Integration Audit  
**Status:** Audit only — ingen implementering  
**Mål:** Kartlegge hvordan quiz-forklaringer fungerer i appen i dag, og hva som trengs for å integrere `QUIZ_EXPLANATIONS_PHASE1_V2.md`.

---

## Executive summary

| Funn | Konklusjon |
|------|------------|
| **Lagring** | Forklaringer ligger i `public.questions.explanation` (PostgreSQL `TEXT`, nullable) |
| **Datakilde i app** | Supabase via `quizRepository` → `quizService` → `useQuizSession` → `QuizScreen` |
| **Innhold i produksjon/seed** | **Korte seed-forklaringer** (~5–15 ord) fra `QUIZ_BANK.exp` / `QUIZ_DRAFT` — **ikke v2** |
| **v1/v2-dokumenter** | Finnes kun i `docs/` — **ingen kobling til app eller database** |
| **Hardkoding** | Ingen spørsmåls-spesifikke forklaringer i app-kode; generisk UI-komponent |
| **Gap** | Sprint D-mikroleksjoner (~230 ord, 8 seksjoner) er **100 % uintegrert** |

**Anbefalt retning (neste sprint):** Importer v2-tekst til `questions.explanation` (eller strukturert JSONB), bump `metadata.content_version`, og oppgrader `ExplanationPanel` til seksjonsvisning — uten schema-endring kan alt gjøres med `TEXT` + markdown, men UX blir dårlig uten formatering.

---

## 1. Hvor forklaringer lagres

### 1.1 Database

```sql
-- supabase/migrations/20250614000000_initial_schema.sql
CREATE TABLE public.questions (
  ...
  stem            TEXT NOT NULL,
  explanation     TEXT,              -- nullable, ubegrenset lengde
  difficulty      SMALLINT NOT NULL,
  metadata        JSONB NOT NULL DEFAULT '{}'::JSONB,
  ...
);
```

| Aspekt | Detalj |
|--------|--------|
| **Tabell** | `public.questions` |
| **Kolonne** | `explanation` |
| **Type** | `TEXT` (nullable) |
| **Struktur** | Én flat streng — ingen JSON, ingen normalisert `question_explanations`-tabell |
| **Metadata** | `metadata.seed_key`, `metadata.content_version`, `metadata.competence_ref` — **ingen** `explanation_version` |

Alternativer lagres separat i `public.question_options` uten forklaring per alternativ.

### 1.2 Seed / innholdspipeline

| Kilde | Rolle | Forklaringer |
|-------|-------|--------------|
| `scripts/generate_phase1_content.py` → `QUIZ_BANK` | Master for spørsmål + kort `exp` | 5–15 ord per spørsmål |
| `docs/QUIZ_DRAFT_PHASE1.md` | Redaksjonell kilde (audit v1.1) | `**Forklaring:**` = samme som `exp` |
| `scripts/generate_phase1_questions.mjs` | Genererer SQL | Skriver `item.exp` → `questions.explanation` |
| `supabase/seed/phase1_questions.sql` | Phase 1 seed (100 spørsmål) | Korte forklaringer |
| `supabase/seed/apply_phase1.sql` | Kombinert seed for SQL Editor | Inkluderer `phase1_questions.sql` |
| `supabase/seed/dev_content.sql` | Legacy dev-seed | 1 spørsmål, kort forklaring — slettes ved Phase 1 re-seed |
| `docs/QUIZ_EXPLANATIONS_PHASE1.md` | Sprint C (v1, 7 punkter) | **Ikke i pipeline** |
| `docs/QUIZ_EXPLANATIONS_PHASE1_V2.md` | Sprint D (v2, mikroleksjoner) | **Ikke i pipeline** |

### 1.3 App-kode

Forklaringer lagres **ikke** lokalt, i cache eller hardkodet. Hele objektet `QuizQuestion.explanation` følger spørsmålet fra Supabase til Zustand-session.

---

## 2. Dagens flyt (QuizScreen)

```mermaid
sequenceDiagram
  participant UI as QuizScreen
  participant Hook as useQuizSession
  participant RQ as React Query
  participant Svc as quizService
  participant Repo as quizRepository
  participant SB as Supabase
  participant Store as quiz.store

  UI->>Hook: mount(moduleId / lessonId)
  Hook->>RQ: fetch quiz-questions
  RQ->>Svc: fetchLessonQuestions / fetchModuleQuestions
  Svc->>Repo: SELECT questions + question_options
  Repo->>SB: .from("questions").select(..., explanation, ...)
  SB-->>Repo: rows
  Repo-->>Hook: QuizQuestion[]
  Hook->>Store: initSession(questions)
  Note over Store: shuffleQuestionOptions per session
  UI->>Hook: submitAnswer
  Hook->>Store: recordAnswer → phase = feedback
  UI->>UI: QuestionFeedback + ExplanationPanel(explanation)
```

### 2.1 Ruting

| Rute | Fil | Quiz-kontekst |
|------|-----|---------------|
| `/quiz/lesson/[lessonId]` | `app/quiz/lesson/[lessonId].tsx` | Leksjons-quiz (`context_type: lesson`) |
| `/quiz/module/[moduleId]` | `app/quiz/module/[moduleId].tsx` | Modul-øving (`context_type: module_practice`) |

Begge bruker samme `QuizScreen` og samme forklaringsflyt.

### 2.2 Nøkkelfiler

| Lag | Fil | Forklaring-relevant |
|-----|-----|---------------------|
| UI | `src/features/quiz/screens/QuizScreen.tsx` | Viser `ExplanationPanel` i feedback-fase |
| UI | `src/features/quiz/components/ExplanationPanel.tsx` | Flat tekst i `Card`; returnerer `null` hvis tom |
| UI | `src/features/quiz/components/QuestionFeedback.tsx` | Hardkodet «Les forklaringen nedenfor» — ikke faglig innhold |
| Hook | `src/features/quiz/hooks/useQuizSession.ts` | Henter spørsmål via React Query |
| Service | `src/features/quiz/services/quiz.service.ts` | Passthrough til repository |
| Repository | `src/infrastructure/supabase/repositories/quiz.repository.ts` | `SELECT explanation` fra `questions` |
| Store | `src/features/quiz/store/quiz.store.ts` | Shuffler **alternativer**, ikke forklaring |
| Types | `src/features/quiz/types.ts` | `explanation: string \| null` |

### 2.3 Når vises forklaring?

1. Bruker velger svar og trykker «Sjekk svar»
2. `submitAnswer` lagrer svar i Supabase (`user_answers`) og setter `phase = "feedback"`
3. `QuestionFeedback` (riktig/feil) + `ExplanationPanel` rendres
4. Forklaring vises **uavhengig av riktig/feil** — samme tekst begge tilfeller
5. Hvis `explanation === null` eller tom streng → **ingen forklaringspanel** (stille gap)

---

## 3. Hvilken type forklaringer brukes i dag?

### 3.1 Verdict per kilde

| Kilde | Brukes i app? | Beskrivelse |
|-------|---------------|-------------|
| **Korte seed-forklaringer** | **Ja** (etter Phase 1 seed) | `QUIZ_BANK.exp` → DB → app |
| **Legacy dev-forklaringer** | **Nei** (slettes ved re-seed) | `dev_content.sql` — 1 spørsmål på obsolete `intro`-leksjon |
| **Hardkodede fagforklaringer** | **Nei** | Kun generisk UI-tekst i `QuestionFeedback` |
| **Sprint C v1 (`QUIZ_EXPLANATIONS_PHASE1.md`)** | **Nei** | Kun dokumentasjon |
| **Sprint D v2 (`QUIZ_EXPLANATIONS_PHASE1_V2.md`)** | **Nei** | Kun dokumentasjon |
| **Ingen forklaring** | **Mulig** | `ExplanationPanel` skjules; ingen fallback til docs |

### 3.2 Eksempel — Spørsmål 58 (våtrom sone 0)

| Lag | Innhold |
|-----|---------|
| **Seed / DB** (`phase1_questions.sql`) | `Sone 0 har strengest krav.` (5 ord) |
| **QUIZ_DRAFT** | `Sone 0 har strengest krav.` |
| **v2 mikroleksjon** | ~230 ord, 8 seksjoner: SELV ≤ 12 V, praktisk bad-eksempel, eksamensfelle (400 V vs 230 V), feilalternativer, huskeregel, leksjonskobling |

**Konklusjon:** Appen viser i dag **maksimalt** seed-nivå — langt under Sprint D-krav.

### 3.3 Kvalitativ sammenligning (typisk)

| Egenskap | Seed / DB i dag | v2 mikroleksjon |
|----------|-----------------|-----------------|
| Ord per spørsmål | ~5–15 | ~200–350 |
| Struktur | Én setning | 8 seksjoner |
| Feilalternativer forklart | Nei | Ja (3 stk) |
| Praktisk eksempel | Nei | Ja |
| Eksamensfelle | Nei | Ja |
| Teorikobling | Nei | Ja (leksjon + utvidet teori) |
| Markdown | Nei | Ja (headings, lister, fet skrift) |

### 3.4 Koblingsnøkkel (for fremtidig import)

Phase 1-spørsmål har stabil nøkkel i metadata:

```json
{
  "phase": "1",
  "content_version": "1.0.0",
  "seed_key": "fel-forskrifter/rom-soner-ip/q2",
  "sort_in_lesson": 2,
  "competence_ref": "K02"
}
```

`seed_key` kan mappes til spørsmål #58 i v2-dokumentet (global rekkefølge i `QUIZ_DRAFT_PHASE1.md`). **Denne mappingen er ikke implementert noe sted.**

---

## 4. Sammenligning med `QUIZ_EXPLANATIONS_PHASE1_V2.md`

### 4.1 Dekning

| Metrikk | v2 dokument | Integrert i app |
|---------|-------------|-----------------|
| Antall spørsmål | 100 | 0 (v2-tekst) |
| 8 seksjonsstruktur | 100 % | 0 % |
| Min. 150 ord | 100 % (snitt ~231) | 0 % |
| Stilguide | `EXPLANATION_STYLE_GUIDE.md` | Ikke håndhevet i UI |

### 4.2 Format-mismatch

| v2 format | App støtte i dag |
|-----------|------------------|
| `#### 1. Riktig svar` osv. | Rendres som rå tekst — `#` og `**` vises bokstavelig |
| Punktliste feilalternativer | Ingen listestyling |
| Lenker til teori-docs | Ikke klikkbare (ingen markdown-parser) |
| Leksjon-ID | Ikke lenket til `LessonScreen` |

**LessonScreen** viser også teori som flat `Text` uten markdown — samme begrensning på tvers av læringsloop.

### 4.3 Innholdsgap (prioritert)

Spørsmål der seed-forklaring **mangler kritisk faginfo** som v2 har:

| # | Tema | Seed | v2 tillegg |
|---|------|------|------------|
| 58 | Sone 0 | «Strengest krav» | 12 V SELV, 230 V forbudt |
| 26 | Avspenning | «Fem steg-regelen…» | LOTO, spenningsprøver, eksempler |
| 54 | RCD | «30 mA standard» | Person vs brann (300 mA) |
| 95 | Dimensjonering | «Iz ≥ In ≥ Ib» | Kontekst, konsekvens ved brudd |

Alle 100 spørsmål har tilsvarende gap — seed er bevisst minimal.

---

## 5. Manglende koblinger

```
docs/QUIZ_EXPLANATIONS_PHASE1_V2.md
        │
        ✕  (ingen import-script)
        ▼
scripts/generate_phase1_questions.mjs  ←── bruker QUIZ_BANK.exp (kort)
        │
        ▼
supabase/seed/phase1_questions.sql
        │
        ▼ (manuell kjøring i Supabase)
public.questions.explanation
        │
        ▼
quizRepository → QuizScreen → ExplanationPanel
```

| # | Manglende kobling | Konsekvens |
|---|-------------------|------------|
| 1 | v2 → seed-generator | DB får aldri mikroleksjoner |
| 2 | v2 → database UPDATE | Eksisterende deploy beholder korte tekster |
| 3 | `explanation_version` i metadata | Kan ikke spore v1/v2 i app eller analytics |
| 4 | Per-alternativ forklaring | Feil svar forklares ikke individuelt i DB (kun i v2-dokument) |
| 5 | Leksjon ↔ forklaring | Ingen «Les teori»-knapp fra quiz-feedback |
| 6 | Markdown / seksjoner i UI | v2 blir uleselig uten renderer |
| 7 | Offline / cache | Forklaring følger spørsmål — OK, men ingen separat prefetch |
| 8 | `user_answers` | Lagrer ikke hvilken forklaring bruker så (versjon) |

---

## 6. Anbefalte endringer (ikke implementert)

### 6.1 Database

| Prioritet | Endring | Begrunnelse |
|-----------|---------|-------------|
| **P0** | Ingen schema-endring strictly nødvendig | `TEXT` holder v2 som markdown-streng |
| **P1** | `metadata.explanation_version: "2.0.0"` | Sporbarhet, A/B, fremtidige oppdateringer |
| **P1** | `metadata.explanation_format: "markdown" \| "plain" \| "structured"` | Styrer UI-rendering |
| **P2** | `metadata.explanation_sections` (JSONB) eller egen kolonne | Strukturert data uten markdown-parsing |
| **P2** | Validering: `explanation IS NOT NULL` for `is_active = true` | `CONTENT_ROADMAP` krever forklaring på alle spørsmål |

**Alternativ strukturert modell (P2):**

```json
{
  "correct": "A) 230 V er forbudt — kun SELV ≤ 12 V AC",
  "why_correct": "...",
  "concept": "...",
  "practical": "...",
  "exam_trap": "...",
  "wrong": { "B": "...", "C": "...", "D": "..." },
  "rule": "...",
  "lesson_slug": "fel-forskrifter/rom-soner-ip"
}
```

### 6.2 Seed

| Prioritet | Endring | Detalj |
|-----------|---------|--------|
| **P0** | Ny generator: `scripts/import_quiz_explanations_v2.mjs` | Parser v2 eller `quiz_explanations_v2_data.mjs` → SQL `UPDATE` eller regenerert INSERT |
| **P0** | Bump `content_version` til `2.0.0` | Skille fra v1.0.0-spørsmål i metadata |
| **P0** | Oppdater `generate_phase1_questions.mjs` | Erstatt `item.exp` med v2-kilde (eller la `exp` peke på serialisert mikroleksjon) |
| **P1** | Idempotent UPDATE på `seed_key` | `UPDATE questions SET explanation = $1, metadata = metadata \|\| $2 WHERE metadata->>'seed_key' = $3` |
| **P1** | Verifikasjonsscript | Sjekk 100 rader, min 150 ord, `explanation_version = 2.0.0` |
| **P2** | Fjern avhengighet til korte `QUIZ_BANK.exp` | En kilde til sannhet: v2-data |

**Eksempel migrasjon (konseptuelt):**

```sql
UPDATE public.questions
SET
  explanation = :v2_markdown_or_plain,
  metadata = metadata || '{"content_version":"2.0.0","explanation_version":"2.0.0","explanation_format":"markdown"}'::jsonb
WHERE metadata->>'seed_key' = 'fel-forskrifter/rom-soner-ip/q2';
```

### 6.3 UI

| Prioritet | Endring | Detalj |
|-----------|---------|--------|
| **P0** | Behold `ExplanationPanel` men fyll med v2-innhold | Minimum viable: importer **plain-text** sammendrag (~150 ord) uten markdown |
| **P1** | Markdown-renderer (f.eks. `react-native-markdown-display`) | Gjør v2 lesbar med overskrifter og lister |
| **P1** | Seksjonskomponent `MicroLessonPanel` | 8 collapsible seksjoner per stilguide |
| **P2** | Utvid feedback ved feil svar | Fremhev «Hvorfor ditt svar var feil» basert på valgt alternativ |
| **P2** | «Gå til leksjon»-lenke | `router.push(/lesson/[lessonId])` fra `question.lesson_id` |
| **P2** | Scroll-til-forklaring / animering | Bedre UX etter feil svar |
| **P3** | Deling av `MarkdownContent` | Gjenbruk i `LessonScreen` for teori |

**ExplanationPanel i dag:**

```tsx
// src/features/quiz/components/ExplanationPanel.tsx
if (!explanation) return null;
return (
  <Card>
    <Text variant="label">Forklaring</Text>
    <Text variant="body">{explanation}</Text>
  </Card>
);
```

Ingen formatering, ingen seksjoner, ingen tom-state utover skjuling.

---

## 7. Risiko og avhengigheter

| Risiko | Mitigering |
|--------|------------|
| v2 markdown vises rått | Plain-text export eller markdown-renderer før deploy |
| Lange tekster i feedback | Allerede i `ScrollView` — OK; vurder «Les mer» fold |
| Re-seed overskriver manuelle DB-endringer | Bruk UPDATE på `seed_key`, dokumenter i seed-script |
| Alternativer stokkes | v2 refererer alternativ**tekst** — korrekt per stilguide |
| Supabase ikke seedet | App viser 0 spørsmål eller dev-spørsmål med kort forklaring |

---

## 8. Anbefalt implementeringsrekkefølge (neste sprint)

1. **Import-script** — v2 → SQL UPDATE for 100 `seed_key`
2. **Kjør mot Supabase** — verifiser med SELECT ordlengde
3. **UI minimum** — markdown eller plain v2 i `ExplanationPanel`
4. **Metadata** — `explanation_version: 2.0.0`
5. **UI polish** — seksjoner, leksjonslenke, feil-svar-fremheving
6. **Pipeline** — koble `npm run seed:phase1` til v2-kilde permanent

---

## 9. Referanser (kode og docs)

| Ressurs | Sti |
|---------|-----|
| DB-schema | `supabase/migrations/20250614000000_initial_schema.sql` |
| Phase 1 seed | `supabase/seed/phase1_questions.sql` |
| Quiz repository | `src/infrastructure/supabase/repositories/quiz.repository.ts` |
| Quiz UI | `src/features/quiz/screens/QuizScreen.tsx` |
| Forklaringspanel | `src/features/quiz/components/ExplanationPanel.tsx` |
| v2 mikroleksjoner | `docs/QUIZ_EXPLANATIONS_PHASE1_V2.md` |
| v1 forklaringer | `docs/QUIZ_EXPLANATIONS_PHASE1.md` |
| Stilguide | `docs/EXPLANATION_STYLE_GUIDE.md` |
| Quiz-utkast | `docs/QUIZ_DRAFT_PHASE1.md` |
| Seed-generator | `scripts/generate_phase1_questions.mjs` |
| Innholdsbank | `scripts/generate_phase1_content.py` (`QUIZ_BANK`) |
| Arkitektur | `docs/CONTENT_ARCHITECTURE.md` §6 |

---

## 10. Oppsummering — svar på oppgavepunktene

| # | Spørsmål | Svar |
|---|----------|------|
| 1 | Hvor lagres forklaringer? | `public.questions.explanation` (Supabase) |
| 2 | Hvilken datakilde bruker QuizScreen? | Supabase `questions` via `quizRepository` / React Query |
| 3 | Type forklaring i bruk? | **Korte seed-forklaringer** fra `QUIZ_BANK.exp`; **ikke** v1/v2 docs; **ikke** hardkodede fagtekster; **null** skjuler panel |
| 4 | Sammenligning med v2? | 100 % innholdsgap — v2 er dokumentasjon only |
| 5 | Rapport levert? | Ja — denne filen |

**Ingen implementering utført i Sprint E.**
