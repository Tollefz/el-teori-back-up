# El-Teori — Explanation Integration Report (Sprint F)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** F — Quiz Explanation Integration  
**Status:** Implementert — krever re-seed i Supabase for å ta effekt i app

---

## Oppsummering

Sprint D-mikroleksjoner (`QUIZ_EXPLANATIONS_PHASE1_V2.md` / `quiz_explanations_v2_data.mjs`) er integrert i seed-pipeline og quiz-UI. Etter re-seed viser appen **8 seksjoner** med mobilvennlig layout etter hvert svar.

| Område | Endring |
|--------|---------|
| **Database** | Ingen schema-migrasjon — bruker eksisterende `questions.explanation` + `metadata.micro_lesson` |
| **Seed** | `phase1_questions.sql` v2.0.0 med full mikroleksjon per spørsmål |
| **App** | `MicroLessonPanel` + `QuizExplanation` erstatter flat `ExplanationPanel` når strukturert data finnes |

---

## 1. Databaseendringer

### Schema

**Ingen nye migrasjoner.** Eksisterende kolonner er tilstrekkelige:

| Kolonne | Bruk etter Sprint F |
|---------|---------------------|
| `questions.explanation` | Full Sprint D-tekst (plain text, alle 8 seksjoner) |
| `questions.metadata` | JSONB med strukturert mikroleksjon for UI |

### Metadata-struktur (v2.0.0)

```json
{
  "phase": 1,
  "content_version": "2.0.0",
  "explanation_version": "2.0.0",
  "explanation_format": "micro_lesson",
  "competence_ref": "K02",
  "seed_key": "fel-forskrifter/rom-soner-ip/q2",
  "sort_in_lesson": 2,
  "micro_lesson": {
    "correct_answer": "230 V er forbudt — kun SELV ≤ 12 V AC",
    "why_correct": "...",
    "concept": "...",
    "practical": "...",
    "exam_trap": "...",
    "wrong_options": [
      { "option_text": "Alle stikk uten krav", "reason": "..." }
    ],
    "rule": "Sone 0 = ingen 230 V — max 12 V AC SELV.",
    "theory": {
      "lesson_slug": "fel-forskrifter/rom-soner-ip",
      "lesson_title": "Rom, soner og IP-grad",
      "theory_ref": "THEORY_EXPANDED_PHASE1.md § rom-soner-ip",
      "competence_ref": "K02"
    }
  }
}
```

### Mapping

| Nøkkel | Formål |
|--------|--------|
| `metadata.seed_key` | Stabil kobling `{module}/{lesson}/q{n}` |
| Spørsmål #1–100 | Global rekkefølge i `generate_phase1_questions.mjs` |
| `quiz_explanations_v2_data.mjs` | `DEEP[questionNum]` — samme kilde som Sprint D-dokumentet |

### Deploy til Supabase

Kjør i SQL Editor (etter lessons seed):

```sql
-- Hele Phase 1 på nytt (anbefalt)
-- Fil: supabase/seed/apply_phase1.sql
```

Eller kun spørsmål:

```sql
-- Fil: supabase/seed/phase1_questions.sql
```

Verifiser:

```sql
SELECT COUNT(*) FROM public.questions WHERE metadata->>'content_version' = '2.0.0';
-- Forventet: 100

SELECT metadata->>'seed_key', length(explanation) AS expl_chars
FROM public.questions
WHERE metadata->>'seed_key' = 'fel-forskrifter/rom-soner-ip/q2';
-- Forventet: > 1000 tegn
```

---

## 2. Seed-endringer

### Filer endret

| Fil | Endring |
|-----|---------|
| `scripts/micro_lesson_builder.mjs` | **Ny** — bygger `micro_lesson` + plain-text `explanation` fra Sprint D-data |
| `scripts/generate_phase1_questions.mjs` | Bruker `buildMicroLessonPayload()` i stedet for korte `item.exp` |
| `supabase/seed/phase1_questions.sql` | Regenerert (~488 KB, 100 spørsmål) |
| `supabase/seed/apply_phase1.sql` | Regenerert via `npm run seed:phase1` |

### Før vs etter (Spørsmål 58 — sone 0)

| | v1.0.0 (før) | v2.0.0 (Sprint F) |
|---|--------------|-------------------|
| `explanation` | `Sone 0 har strengest krav.` | ~1500+ tegn, 8 seksjoner |
| `content_version` | `1.0.0` | `2.0.0` |
| `micro_lesson` | — | Full JSON i metadata |
| DELETE ved re-seed | Kun `content_version = 1.0.0` | Alle `phase = 1` |

### Idempotens

```sql
DELETE FROM public.questions WHERE metadata->>'phase' = '1';
```

Sikrer at re-kjøring av seed ikke dupliserer spørsmål.

### Regenerering

```bash
npm run seed:phase1
```

Kjører `generate_phase1_questions.mjs` → oppdaterer `phase1_questions.sql` og `apply_phase1.sql`.

---

## 3. UI-endringer

### Nye/endrede komponenter

| Fil | Rolle |
|-----|-------|
| `MicroLessonPanel.tsx` | 8 seksjoner med kort, spacing, fargekoding |
| `QuizExplanation.tsx` | Velger mikroleksjon eller fallback flat tekst |
| `parse-micro-lesson.ts` | Parser `metadata.micro_lesson` → TypeScript-type |
| `QuizScreen.tsx` | Viser `QuizExplanation` i feedback-fase |
| `quiz.repository.ts` | Henter `metadata`, mapper `microLesson` |
| `types.ts` | `MicroLesson`, `MicroLessonWrongOption` |

### Feedback-flyt

```
Svar sendt → QuestionFeedback (riktig/feil)
          → QuizExplanation
              ├─ microLesson? → MicroLessonPanel (8 seksjoner)
              └─ ellers       → ExplanationPanel (legacy flat tekst)
```

### Seksjoner vist (Sprint D-struktur)

1. **Riktig svar** — grønt kort
2. **Hvorfor riktig svar er riktig**
3. **Hva konseptet betyr**
4. **Praktisk eksempel fra elektrikerfaget**
5. **Typisk eksamensfelle**
6. **Hvorfor de andre svarene er feil** — liste; brukerens valg markert «(ditt svar)»
7. **Huskeregel** — amber kort
8. **Teorikobling** — grått kort (leksjon, utvidet teori, KM)

### Mobilvennlig layout

- Alle seksjoner i `ScrollView` (eksisterende quiz-scroll)
- `gap-3` mellom kort
- `leading-6` linjehøyde for lesbarhet
- Feilalternativer i egne bokser med rød markering ved brukerens valg
- Enkel markdown (`**`) strippes for ren tekstvisning

### Backward compatibility

Spørsmål **uten** `metadata.micro_lesson` (f.eks. eldre dev-seed) faller tilbake til `ExplanationPanel` med flat `explanation`-tekst.

---

## 4. UI-eksempler (wireframe)

### Etter riktig svar

```
┌─────────────────────────────────────┐
│ ✓ Riktig!                           │
│ Bra jobbet — du har kontroll...     │
└─────────────────────────────────────┘

Mikroleksjon

┌─────────────────────────────────────┐
│ Riktig svar                         │
│ 230 V er forbudt — kun SELV ≤ 12 V  │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ Hvorfor riktig svar er riktig       │
│ Våtrom sone 0 er inne i dusj...     │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ Hva konseptet betyr                 │
│ Våtrom deles i soner 0, 1, 2...     │
└─────────────────────────────────────┘

... (praktisk, eksamensfelle, feilalt., huskeregel, teori)

        [ Neste spørsmål ]
```

### Etter feil svar (valgt «Alle stikk uten krav»)

```
┌─────────────────────────────────────┐
│ ✗ Feil svar                         │
│ Les forklaringen nedenfor...        │
└─────────────────────────────────────┘

┌ Hvorfor de andre svarene er feil ───┐
│ ┌─────────────────────────────────┐ │
│ │ Alle stikk uten krav (ditt svar)│ │  ← rød bakgrunn
│ │ Stikk i dusjson er forbudt...   │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ Ingen regler                    │ │
│ │ Strenge NEK 400-krav gjelder... │ │
│ └─────────────────────────────────┘ │
└─────────────────────────────────────┘
```

---

## 5. Dataflyt (komplett)

```
quiz_explanations_v2_data.mjs (DEEP 1–100)
        │
        ▼
micro_lesson_builder.mjs
        │
        ▼
generate_phase1_questions.mjs
        │
        ▼
phase1_questions.sql → Supabase questions
        │
        ▼
quizRepository (SELECT explanation, metadata)
        │
        ▼
parseMicroLesson(metadata) → QuizQuestion.microLesson
        │
        ▼
QuizScreen → QuizExplanation → MicroLessonPanel
```

---

## 6. Ikke endret (bevisst)

- Ingen nye spørsmål, moduler eller teori
- Ingen database-migrasjon (schema uendret)
- `ExplanationPanel` beholdt som fallback
- Alternativ-stokking uendret — feilalternativer kobles via `option_text`, ikke bokstav

---

## 7. Testplan

| # | Test | Forventet |
|---|------|-----------|
| 1 | Re-seed Supabase med `apply_phase1.sql` | 100 rader med `content_version = 2.0.0` |
| 2 | Start leksjons-quiz (f.eks. rom-soner-ip) | Spørsmål lastes normalt |
| 3 | Svar feil på sone 0-spørsmål | Mikroleksjon vises; valgt alternativ markert |
| 4 | Svar riktig | Alle 8 seksjoner vises |
| 5 | Scroll på liten skjerm | Hele mikroleksjonen er lesbar |
| 6 | Dev-miljø uten re-seed | Fallback flat tekst (kort) |

---

## 8. Referanser

- [EXPLANATION_INTEGRATION_AUDIT.md](./EXPLANATION_INTEGRATION_AUDIT.md) — Sprint E audit
- [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) — Sprint D kilde
- [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md) — 8-seksjons standard
- `scripts/micro_lesson_builder.mjs` — seed-bygger
- `src/features/quiz/components/MicroLessonPanel.tsx` — UI
