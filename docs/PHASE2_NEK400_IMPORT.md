# Phase 2 NEK 400 — Importguide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Modul:** `nek-400-normer`  
**Learning goal:** `teoriprove-elektriker`  
**Kilder:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1 · [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.1 · [QUIZ_EXPLANATIONS_NEK400_V2.md](./QUIZ_EXPLANATIONS_NEK400_V2.md) (40/40 PASS)

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`nek-400-normer`) |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Svaralternativer | **160** (40 × 4) |
| Mikroleksjoner (forklaringer) | **40** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
| fel-nek-forhold | FEL og NEK 400 — forhold og hierarki | 6 |
| nek-struktur | NEK 400 — struktur og kapitteloversikt | 6 |
| normkrav-praksis | Normkrav i praksis — hva er obligatorisk? | 6 |
| tabelloppslag-iz | Tabelloppslag — strømtålighet Iz (intro) | 8 |
| forlegning-faktorer | Forlegning og derating (intro) | 8 |
| nek-eksamen | NEK 400 på teoriprøven — typiske oppgavetyper | 6 |

**Kompetansemål:** K01 = 14 spørsmål · K02 = 26 spørsmål

**Versjoner i metadata:**
- `content_version` = `"1.0.0"`
- `explanation_version` = `"1.0.0"`

---

## Importrekkefølge

Kjør **etter** `supabase/apply_all.sql` (eller `dev_content.sql`) og **etter** Phase 1 (`apply_phase1.sql`) hvis du bruker full MVP-1-innhold.

### Anbefalt (én fil)

```
supabase/seed/apply_phase2_nek400.sql
```

### Alternativ (tre filer, samme rekkefølge)

1. `supabase/seed/phase2_nek400_lessons_content.sql` — modul + 6 leksjoner
2. `supabase/seed/phase2_nek400_questions.sql` — 40 spørsmål + alternativer
3. `supabase/seed/phase2_nek400_explanations_v1.sql` — mikroleksjoner (UPDATE)

`phase2_nek400_questions.sql` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende `module/lesson`.

### Idempotens

| Fil | Strategi |
|-----|----------|
| `phase2_nek400_lessons_content.sql` | `ON CONFLICT (learning_goal_id, slug)` på modul; `ON CONFLICT (module_id, slug)` på leksjoner |
| `phase2_nek400_questions.sql` | `DELETE WHERE metadata->>'phase' = '2' AND module_slug = 'nek-400-normer'` før INSERT |
| `phase2_nek400_explanations_v1.sql` | `UPDATE ... WHERE metadata->>'seed_key' = '...'` (40 rader) |

**Seed-nøkler:** `nek-400-normer/{lesson_slug}/N01` … `N40`

---

## Full seed-kjede (nytt miljø)

1. `supabase/apply_all.sql` — schema + Phase 1 moduler + dev_content
2. `supabase/seed/apply_phase1.sql` — 25 leksjoner + 100 spørsmål (MVP-1)
3. `supabase/seed/apply_phase2_nek400.sql` — NEK 400-modulen

Regenerer seed-filer lokalt:

```bash
node scripts/generate_phase2_nek400_seed.mjs
```

---

## Verifikasjonsspørringer

### Learning goal og modul

```sql
SELECT lg.slug AS learning_goal, m.slug AS module_slug, m.title, m.sort_order
FROM public.modules m
JOIN public.learning_goals lg ON lg.id = m.learning_goal_id
WHERE m.slug = 'nek-400-normer';
-- Forventet: 1 rad, learning_goal = teoriprove-elektriker
```

### Leksjoner (forventet: 6)

```sql
SELECT l.slug, l.title, l.estimated_minutes, l.metadata->>'content_version' AS cv
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'nek-400-normer'
ORDER BY l.sort_order;
```

```sql
SELECT COUNT(*) AS nek400_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'nek-400-normer';
-- Forventet: 6
```

### Spørsmål (forventet: 40)

```sql
SELECT COUNT(*) AS phase2_nek_questions
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'nek-400-normer';
-- Forventet: 40
```

```sql
SELECT l.slug AS lesson_slug, COUNT(q.id) AS questions
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id
  AND q.metadata->>'phase' = '2'
WHERE m.slug = 'nek-400-normer'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;
-- Forventet: fel-nek-forhold=6, nek-struktur=6, normkrav-praksis=6,
--            tabelloppslag-iz=8, forlegning-faktorer=8, nek-eksamen=6
```

### Svaralternativer (forventet: 160)

```sql
SELECT COUNT(*) AS phase2_nek_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2'
  AND q.metadata->>'module_slug' = 'nek-400-normer';
-- Forventet: 160
```

### Mikroleksjoner / forklaringer (forventet: 40)

```sql
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'module_slug' = 'nek-400-normer'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Forventet: 40
```

```sql
SELECT COUNT(*) AS explanation_v1
FROM public.questions
WHERE metadata->>'module_slug' = 'nek-400-normer'
  AND metadata->>'explanation_version' = '1.0.0';
-- Forventet: 40
```

### Duplikatkontroll

```sql
SELECT metadata->>'seed_key' AS seed_key, COUNT(*) AS cnt
FROM public.questions
WHERE metadata->>'module_slug' = 'nek-400-normer'
GROUP BY metadata->>'seed_key'
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
```

```sql
SELECT q.stem, COUNT(*) AS cnt
FROM public.questions q
JOIN public.modules m ON m.id = q.module_id
WHERE m.slug = 'nek-400-normer'
GROUP BY q.stem
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
```

---

## Feilsøking

| Feil | Årsak | Løsning |
|------|-------|---------|
| `Learning goal not found: teoriprove-elektriker` | dev_content ikke kjørt | Kjør `apply_all.sql` eller `dev_content.sql` |
| `Phase 2 NEK 400 lessons missing` | lessons_content ikke kjørt | Kjør `phase2_nek400_lessons_content.sql` først |
| `No row updated for seed_key` | questions.sql ikke kjørt | Kjør `phase2_nek400_questions.sql` før explanations |
| `Expected 40 explanation updates, got N` | delvis import | Kjør questions + explanations på nytt |

---

## Relatert dokumentasjon

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) — P2-01 NEK 400
- [QUIZ_EXPLANATIONS_NEK400_REVIEW_V2.md](./QUIZ_EXPLANATIONS_NEK400_REVIEW_V2.md) — 40 PASS audit
- [SEED_IMPORT.md](./SEED_IMPORT.md) — Phase 1 import (samme mønster)
