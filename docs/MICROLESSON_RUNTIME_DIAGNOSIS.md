# Microlesson Runtime Diagnosis

**Dato:** 2026-06-14  
**Symptom:** Appen viser korte forklaringer (1–2 setninger). Ingen Sprint D-mikroleksjoner synlige på enhet.  
**Mål:** Alle 100 Phase 1-spørsmål skal vise Sprint D-forklaring via `MicroLessonPanel`.

---

## Rotårsak

**Deploy-gap — Supabase-prosjektet har ikke Sprint F v2.0.0-innhold.**

Sprint F-koden og seed-filene i repo er korrekte, men live-databasen har fortsatt **v1.0.0**-forklaringer uten `metadata.micro_lesson`. Uten det feltet returnerer `parseMicroLesson()` `null`, og UI faller tilbake til `ExplanationPanel` med kort `questions.explanation`-tekst (f.eks. «Sone 0 har strengest krav.»).

| Lag | Status |
|-----|--------|
| Repo seed (`phase1_questions.sql`) | ✅ 100 × `content_version: "2.0.0"` + `micro_lesson` |
| Live Supabase (anon-diagnose) | ❌ 0 aktive rader synlig uten auth; forventet v1 hvis `apply_phase1.sql` ikke er kjørt etter Sprint F |
| App-kode (Sprint F) | ✅ Korrekt koblet — feiler kun når DB mangler v2-data |

**Hvorfor `apply_all.sql` ikke er nok:**  
`supabase/apply_all.sql` (linje 733–807) seeder kun **1 dev-spørsmål** med kort forklaring. Phase 1 (100 spørsmål) krever **separat** kjøring av `supabase/seed/apply_phase1.sql` — dokumentert som kommentar i `apply_all.sql` linje 810–822, men ikke automatisk inkludert.

---

## Runtime-flyt (verifisert i kode)

```
Supabase questions (+ question_options)
        ↓
quiz.repository.ts  mapQuestion()
  • SELECT metadata, explanation          (linje 74–86, 103–115)
  • resolveMicroLesson(metadata, text)    (linje 41)
  • logMicroLessonDiagnosis() i __DEV__   (linje 48–53)
        ↓
quiz.service.ts → fetchModuleQuestions / fetchLessonQuestions
        ↓
React Query  useQuizSession.ts            (queryKey: quiz-questions-v2, linje 91–94)
        ↓
Zustand  quiz.store.ts initSession()      (linje 52–70, spread bevarer microLesson)
        ↓
QuizScreen.tsx feedback-fase              (linje 195–203)
        ↓
QuizExplanation.tsx                       (linje 19–33)
  ├─ microLesson != null → MicroLessonPanel  («Mikroleksjon» + 8 seksjoner)
  └─ microLesson == null → ExplanationPanel    («Forklaring» + flat tekst)
```

**Konklusjon:** `MicroLessonPanel` brukes **kun** når `QuizQuestion.microLesson` er satt. Med v1 DB-data er svaret alltid `ExplanationPanel`.

---

## Supabase-diagnose (faktisk innhold)

Kjør lokalt:

```bash
npm run diagnose:microlessons
```

For full tilgang (omgår RLS), legg `SUPABASE_SERVICE_ROLE_KEY` i `.env`.

### Forventet output **før** fix (v1 DB)

| Felt | Verdi |
|------|-------|
| `content_version` | `null` eller `"1.0.0"` |
| `has_micro_lesson` | `false` |
| `explanation_length` | ~20–80 (kort setning) |
| `explanation_preview` | f.eks. «Sone 0 har strengest krav.» |
| `uiPanel` | `ExplanationPanel` |
| `content_version 2.0.0` (totals) | `0` |

### Forventet output **etter** fix (v2 DB)

| Felt | Verdi |
|------|-------|
| `content_version` | `"2.0.0"` |
| `has_micro_lesson` | `true` |
| `explanation_length` | ~1200–2000 |
| `parseMicroLesson_ok` | `true` |
| `uiPanel` | `MicroLessonPanel` |
| `content_version 2.0.0` (totals) | `100` |

### Dev-logging i appen

Etter fix, i Expo/Metro-konsoll ved quiz-lasting:

```
[MicroLesson] {
  questionId: "...",
  explanationLength: 1542,
  contentVersion: "2.0.0",
  hasMicroLessonJson: true,
  microLessonSource: "metadata",
  uiPanel: "MicroLessonPanel"
}
```

Med gammel DB:

```
[MicroLesson] {
  explanationLength: 28,
  contentVersion: null,
  hasMicroLessonJson: false,
  microLessonSource: "none",
  uiPanel: "ExplanationPanel"
}
```

Logg implementert i: `src/features/quiz/utils/log-micro-lesson-diagnosis.ts`  
Kalles fra: `src/infrastructure/supabase/repositories/quiz.repository.ts` linje 48–53.

---

## Hvor Sprint D-innholdet forsvinner

| Steg | Fil | Linje | Hva skjer |
|------|-----|-------|-----------|
| 1 | `supabase/apply_all.sql` | 810–822 | Phase 1 **ikke** inkludert — kun dev-spørsmål |
| 2 | Live `questions`-rad | — | `metadata.micro_lesson` mangler; `explanation` er kort v1-tekst |
| 3 | `parse-micro-lesson.ts` | `parseMicroLesson()` | Returnerer `null` uten JSON |
| 4 | `QuizExplanation.tsx` | 19–33 | `if (microLesson)` feiler → `ExplanationPanel` |
| 5 | `ExplanationPanel.tsx` | 8–19 | Viser hele korte `explanation`-strengen |

**Innholdet forsvinner altså i databasen**, ikke i React Query, Zustand eller UI-komponentvalg.

---

## Implementert fix

### 1. Database (påkrevd — primærfix)

Kjør **ett** av disse i Supabase SQL Editor:

**Anbefalt (bevarer question UUID / user_answers):**

```
supabase/seed/phase1_explanations_v2_update.sql
```

Generer på nytt: `npm run seed:phase1-update`

**Alternativ (full re-seed, sletter og oppretter Phase 1-spørsmål på nytt):**

```
supabase/seed/apply_phase1.sql
```

Generer på nytt: `npm run seed:phase1`

Verifiser i SQL Editor:

```sql
SELECT COUNT(*) FROM public.questions WHERE metadata->>'content_version' = '2.0.0';
-- Forventet: 100

SELECT COUNT(*) FROM public.questions WHERE metadata->'micro_lesson' IS NOT NULL;
-- Forventet: 100
```

### 2. App-kode (defensiv + observability)

| Endring | Fil | Formål |
|---------|-----|--------|
| `resolveMicroLesson()` | `src/features/quiz/utils/parse-micro-lesson.ts` | Parser `metadata.micro_lesson` først; fallback fra strukturert `explanation`-tekst |
| `logMicroLessonDiagnosis()` | `src/features/quiz/utils/log-micro-lesson-diagnosis.ts` | `__DEV__`-logging av id, lengde, version, panel-valg |
| `mapQuestion()` bruker `resolveMicroLesson` | `src/infrastructure/supabase/repositories/quiz.repository.ts` linje 35–65 | Kobler DB → app med logging |
| Query key `quiz-questions-v2` | `src/features/quiz/hooks/useQuizSession.ts` linje 91–94 | Invaliderer gammel React Query-cache |
| Diagnose-script | `scripts/diagnose_microlessons.mjs` | CLI-sjekk av live Supabase |

**Merk:** Tekst-fallback hjelper kun hvis `explanation` allerede har Sprint F-seksjonsoverskrifter (~1500 tegn). Med v1 DB (kort tekst) **må** SQL-update kjøres.

---

## Verifikasjon på enhet

1. Kjør `phase1_explanations_v2_update.sql` i Supabase SQL Editor.
2. Start app på nytt (eller pull-to-refresh quiz).
3. Åpne en leksjons-quiz, svar feil/riktig.
4. Bekreft:
   - Overskrift **«Mikroleksjon»** (ikke bare «Forklaring»)
   - 8 seksjoner inkl. «Hvorfor riktig svar er riktig», «Typisk eksamensfelle», «Huskeregel»
5. Test `fel-forskrifter/rom-soner-ip` spørsmål om sone 0:
   - Skal vise SELV ≤ 12 V AC-innhold — **ikke** «Sone 0 har strengest krav.»

---

## Oppsummering

| Spørsmål | Svar |
|----------|------|
| Brukes `MicroLessonPanel`? | Ja — når `microLesson != null` |
| Hvorfor vises kort tekst nå? | DB har v1 uten `micro_lesson` → `ExplanationPanel` fallback |
| Hvor forsvinner Sprint D? | Supabase aldri oppdatert med Sprint F seed |
| Primærfix | Kjør `phase1_explanations_v2_update.sql` |
| Kodefix | `resolveMicroLesson` + dev-logging + cache-bust |

Ingen ny teori eller nye spørsmål er lagt til — kun deploy av eksisterende Sprint D/F-innhold og defensive app-endringer.
