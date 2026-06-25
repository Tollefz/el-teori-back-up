# Phase 2 Jording — Importguide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Modul:** `jording-potentialutjevning`  
**Learning goal:** `teoriprove-elektriker`  
**Kilder:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) v1.0.1 · [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1 · [QUIZ_EXPLANATIONS_JORDING_V1.md](./QUIZ_EXPLANATIONS_JORDING_V1.md)

**Import-gate:** [PEDAGOGICAL_REVIEW_JORDING.md](./PEDAGOGICAL_REVIEW_JORDING.md) — **40 PASS · 0 REVIEW · 0 REJECT** ✅

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`jording-potentialutjevning`) |
| Leksjoner | **5** |
| Spørsmål | **40** |
| Svaralternativer | **160** (40 × 4) |
| Mikroleksjoner | **40** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
| `jording-formaal` | Formål med jording og beskyttelsesjord | 8 |
| `tn-tt-it` | TN-, TT- og IT-systemer (oversikt) | 8 |
| `pen-pe-n` | PEN, PE og N — roller og splittpunkt | 8 |
| `potentialutjevning` | Potentialutjevning og utjevningsledere | 8 |
| `jordingsanlegg` | Jordingsanlegg, jordelektrode og måling (teori) | 8 |

**Kompetansemål:** K05 = 40 spørsmål · 22 scenario (55 %)

**Versjoner:** `content_version` = `explanation_version` = `"1.0.0"`

---

## Importrekkefølge

1. `supabase/apply_all.sql` (eller `dev_content.sql`)
2. `supabase/seed/apply_phase1.sql` (anbefalt)
3. `supabase/seed/apply_phase2_nek400.sql` (valgfritt, ingen konflikt)
4. **`supabase/seed/apply_phase2_jording.sql`**

### Alternativ (tre filer)

1. `phase2_jording_lessons_content.sql`
2. `phase2_jording_questions.sql`
3. `phase2_jording_explanations_v1.sql`

Regenerer:

```bash
node scripts/generate_quiz_explanations_jording_v1.mjs
node scripts/generate_phase2_jording_seed.mjs
```

---

## Idempotens

| Fil | Strategi |
|-----|----------|
| `phase2_jording_lessons_content.sql` | `ON CONFLICT` modul + leksjoner |
| `phase2_jording_questions.sql` | `DELETE WHERE phase='2' AND module_slug='jording-potentialutjevning'` |
| `phase2_jording_explanations_v1.sql` | `UPDATE WHERE seed_key = '...'` |

**Seed-nøkler:** `jording-potentialutjevning/{lesson_slug}/J01` … `J40`

---

## Verifikasjonsspørringer

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'jording-potentialutjevning';
-- Forventet: 1

SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id
 WHERE m.slug = 'jording-potentialutjevning';
-- Forventet: 5

SELECT COUNT(*) FROM questions
 WHERE metadata->>'phase' = '2'
   AND metadata->>'module_slug' = 'jording-potentialutjevning';
-- Forventet: 40

SELECT COUNT(*) FROM question_options qo
 JOIN questions q ON q.id = qo.question_id
 WHERE q.metadata->>'module_slug' = 'jording-potentialutjevning';
-- Forventet: 160

SELECT COUNT(*) FROM questions
 WHERE metadata->>'module_slug' = 'jording-potentialutjevning'
   AND metadata->'micro_lesson' IS NOT NULL;
-- Forventet: 40
```

---

## Relatert dokumentasjon

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) — P2-02 Jording
- [PEDAGOGICAL_REVIEW_JORDING.md](./PEDAGOGICAL_REVIEW_JORDING.md)
- [PHASE2_NEK400_IMPORT.md](./PHASE2_NEK400_IMPORT.md)
- [PHASE2_NEK400_PREFLIGHT.md](./PHASE2_NEK400_PREFLIGHT.md)
