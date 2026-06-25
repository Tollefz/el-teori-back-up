# El-Teori — V3 Integration Report (Sprint H)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** H — V3 Integration  
**Status:** Implementert — krever SQL-kjøring i Supabase for å ta effekt i app

---

## Oppsummering

Sprint G-mikroleksjoner (`QUIZ_EXPLANATIONS_PHASE1_V3.md` / `quiz_explanations_v3_data.mjs`) er integrert i seed-pipeline. Alle **100** Phase 1-spørsmål får:

- `questions.explanation` — full v3 plain-text (8 seksjoner, ⚠️ eksamensfelle)
- `metadata.micro_lesson` — strukturert JSON for `MicroLessonPanel`
- `metadata.content_version` = **`3.0.0`**

Ingen nye spørsmål, moduler eller teori. App-UI (`MicroLessonPanel`) er uendret — samme integrasjonsmønster som Sprint F (v2).

---

## 1. Hvordan V2 ble integrert (Sprint F — referanse)

| Steg | Sprint F (v2) | Sprint H (v3) |
|------|---------------|---------------|
| **Kildedata** | `quiz_explanations_v2_data.mjs` | `quiz_explanations_v3_data.mjs` |
| **Builder** | `micro_lesson_builder.mjs` → `buildMicroLessonPayload()` | Samme fil, peker nå på v3 |
| **Full seed** | `generate_phase1_questions.mjs` → `phase1_questions.sql` | Oppdatert til `3.0.0` |
| **UPDATE seed** | `phase1_explanations_v2_update.sql` | **`phase1_explanations_v3_update.sql`** |
| **Kombinert seed** | `apply_phase1.sql` (lessons + questions) | Regenerert med v3 |
| **App** | `parseMicroLesson()` → `MicroLessonPanel` | Uendret + v3 cache-bust |
| **Deploy** | Kjør SQL i Supabase SQL Editor | Samme prosess |

### Dataflyt

```
docs/QUIZ_EXPLANATIONS_PHASE1_V3.md
        ↓ (kilde)
scripts/quiz_explanations_v3_data.mjs  (DEEP 1–100)
        ↓
scripts/micro_lesson_builder.mjs
  • micro_lesson JSON
  • explanation plain text
        ↓
scripts/generate_phase1_questions.mjs     → phase1_questions.sql
scripts/generate_phase1_explanations_v3_update.mjs → phase1_explanations_v3_update.sql
        ↓
Supabase SQL Editor
        ↓
quiz.repository → React Query (quiz-questions-v3) → MicroLessonPanel
```

---

## 2. Databaseendringer

### Schema

**Ingen nye migrasjoner.** Samme kolonner som Sprint F:

| Kolonne | Innhold etter Sprint H |
|---------|------------------------|
| `questions.explanation` | v3 plain-text (~2000–3500 tegn) |
| `questions.metadata` | JSONB med `micro_lesson` v3.0.0 |

### Metadata-struktur (v3.0.0)

```json
{
  "phase": 1,
  "content_version": "3.0.0",
  "explanation_version": "3.0.0",
  "explanation_format": "micro_lesson",
  "competence_ref": "K02",
  "seed_key": "fel-forskrifter/rom-soner-ip/q2",
  "sort_in_lesson": 2,
  "micro_lesson": {
    "correct_answer": "230 V er forbudt — kun SELV ≤ 12 V AC",
    "why_correct": "Våtrom sone 0 er det innerste området…",
    "concept": "Dette betyr i praksis at våtrom deles i fire soner…",
    "practical": "Montøren renoverer et bad…",
    "exam_trap": "⚠️ **Typisk eksamensfelle:** Kandidater velger «ingen regler»…",
    "wrong_options": [
      { "option_text": "Alle stikk uten krav", "reason": "…" }
    ],
    "rule": "Sone 0 = SELV ≤ 12 V AC, 230 V forbudt…",
    "theory": {
      "lesson_slug": "fel-forskrifter/rom-soner-ip",
      "lesson_title": "Rom, soner og IP-grad",
      "theory_ref": "THEORY_EXPANDED_PHASE1.md § rom-soner-ip",
      "competence_ref": "K02"
    }
  }
}
```

### v2 → v3 endringer i innhold

| Felt | v2 | v3 |
|------|----|----|
| `why_correct` | Teknisk korrekt | + hvorfor det betyr noe på eksamen |
| `practical` | Generelt eksempel | Navngitt scenario (bad, tavle, komfyrkurs…) |
| `exam_trap` | Flat tekst | `⚠️ **Typisk eksamensfelle:**` prefix |
| `rule` | Formel/liste | Handlingsorientert («Hvis du…») |
| `content_version` | `2.0.0` | `3.0.0` |

---

## 3. Filer endret / generert

| Fil | Endring |
|-----|---------|
| `scripts/micro_lesson_builder.mjs` | Importerer v3-data; `CONTENT_VERSION = 3.0.0`; ⚠️ seksjon i plain text |
| `scripts/generate_phase1_questions.mjs` | v3.0.0 metadata + verifikasjon |
| `scripts/generate_phase1_explanations_v3_update.mjs` | **Ny** — UPDATE-only SQL |
| `supabase/seed/phase1_questions.sql` | Regenerert — 100 × v3.0.0 |
| `supabase/seed/apply_phase1.sql` | Regenerert |
| `supabase/seed/phase1_explanations_v3_update.sql` | **Ny** — 100 UPDATE (499 KB) |
| `src/features/quiz/hooks/useQuizSession.ts` | Query key `quiz-questions-v3` (cache-bust) |
| `src/features/quiz/utils/parse-micro-lesson.ts` | Fallback-parser støtter `⚠️ Typisk eksamensfelle` |
| `scripts/diagnose_microlessons.mjs` | Sjekker v3.0.0 |

**Uendret app-UI:** `MicroLessonPanel`, `QuizExplanation`, `quiz.repository.ts`

---

## 4. Deploy til Supabase

### Anbefalt: UPDATE-only (bevarer question UUID)

Kjør i **Supabase SQL Editor**:

```
supabase/seed/phase1_explanations_v3_update.sql
```

Regenerer: `npm run seed:phase1-v3-update`

### Alternativ: Full re-seed

```
supabase/seed/apply_phase1.sql
```

Regenerer: `npm run seed:phase1`

**Merk:** Full re-seed sletter og oppretter Phase 1-spørsmål på nytt (`DELETE WHERE metadata->>'phase' = '1'`). UPDATE-only er tryggere hvis `user_answers` finnes.

---

## 5. Verifikasjon

Kjør etter SQL-deploy:

```sql
SELECT COUNT(*)
FROM questions
WHERE metadata->>'content_version' = '3.0.0';
```

**Forventet: `100`**

### Tilleggssjekker

```sql
-- Alle har micro_lesson
SELECT COUNT(*) FROM questions WHERE metadata->'micro_lesson' IS NOT NULL;
-- Forventet: 100

-- Lengre forklaringer (v3 > v2)
SELECT AVG(LENGTH(explanation)) FROM questions WHERE metadata->>'content_version' = '3.0.0';
-- Forventet: ~2500+ tegn

-- Stikkprøve sone 0
SELECT LEFT(explanation, 200), metadata->'micro_lesson'->>'exam_trap'
FROM questions
WHERE metadata->>'seed_key' = 'fel-forskrifter/rom-soner-ip/q2';
-- Skal inneholde SELV 12 V, ikke kort v1-tekst
```

### Lokal diagnose

```bash
npm run diagnose:microlessons
```

(Sett `SUPABASE_SERVICE_ROLE_KEY` i `.env` for full tilgang uten innlogging.)

### App-verifikasjon

1. Kjør v3 SQL i Supabase
2. Start app på nytt
3. Svar på spørsmål i `fel-forskrifter/rom-soner-ip`
4. Bekreft:
   - Overskrift **«Mikroleksjon»**
   - Seksjon **«Typisk eksamensfelle»** med ⚠️-innhold
   - Pedagogisk v3-tekst (renovering av bad, konsekvenser)
5. Metro (`__DEV__`): `[MicroLesson] { contentVersion: "3.0.0", uiPanel: "MicroLessonPanel" }`

---

## 6. npm-scripts

| Script | Formål |
|--------|--------|
| `npm run seed:phase1` | Regenerer `apply_phase1.sql` + `phase1_questions.sql` (v3) |
| `npm run seed:phase1-v3-update` | Regenerer `phase1_explanations_v3_update.sql` |
| `npm run diagnose:microlessons` | CLI-sjekk av live Supabase |

---

## 7. Scope-bekreftelse

| Krav | Status |
|------|--------|
| Ingen nye spørsmål | ✅ 100 uendret |
| Ingen nye moduler | ✅ |
| Ingen ny teori | ✅ |
| Kun v3-integrasjon | ✅ |
| `content_version = 3.0.0` | ✅ 100 rader i seed |
| `phase1_explanations_v3_update.sql` | ✅ Levert |

---

## 8. Relaterte dokumenter

- [QUIZ_EXPLANATIONS_PHASE1_V3.md](./QUIZ_EXPLANATIONS_PHASE1_V3.md) — Sprint G kilde
- [PEDAGOGICAL_IMPROVEMENTS_REPORT.md](./PEDAGOGICAL_IMPROVEMENTS_REPORT.md) — Pedagogiske endringer
- [EXPLANATION_INTEGRATION_REPORT.md](./EXPLANATION_INTEGRATION_REPORT.md) — Sprint F (v2) referanse
- [MICROLESSON_RUNTIME_DIAGNOSIS.md](./MICROLESSON_RUNTIME_DIAGNOSIS.md) — Runtime-feilsøking
