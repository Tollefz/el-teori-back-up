# Phase 2 Måling og feilsøking — Importguide

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Modul:** `maaling-feilsoking`  
**Learning goal:** `teoriprove-elektriker`  
**Kilder:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1 · [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md) · [QUIZ_EXPLANATIONS_MAALING_V2.md](./QUIZ_EXPLANATIONS_MAALING_V2.md) (40/40 PASS)

**Import-gate:** [PEDAGOGICAL_REVIEW_MAALING_v2.md](./PEDAGOGICAL_REVIEW_MAALING_v2.md) — **40 PASS · 0 REVIEW · 0 REJECT** ✅

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`maaling-feilsoking`) |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Svaralternativer | **160** (40 × 4) |
| Mikroleksjoner | **40** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
| multimeter-u-i-r | Multimeter — spenning, strøm og motstand | 7 |
| stromtang-belastning | Strømtang og belastningsmåling | 7 |
| kontinuitet-pe | Kontinuitetsmåling og PE-kontroll | 7 |
| isolasjon-feilsoking | Isolasjonsmåling og feilsøking | 7 |
| systematisk-feilsoking | Systematisk feilsøking | 6 |
| malefeil-eksamen | Målefeil og eksamensfeller | 6 |

**Kompetansemål:** K05 = 40 spørsmål · 28 scenario (70 %)

**Versjoner i metadata:**
- `content_version` = `"1.0.1"`
- `explanation_version` = `"2.0.0"`

---

## Importrekkefølge

Kjør **etter** `supabase/apply_all.sql` (eller `dev_content.sql`) og **etter** Phase 1 (`apply_phase1.sql`).

### Anbefalt (én fil)

```
supabase/seed/apply_phase2_maaling.sql
```

### Alternativ (tre filer, samme rekkefølge)

1. `supabase/seed/phase2_maaling_lessons_content.sql` — modul + 6 leksjoner
2. `supabase/seed/phase2_maaling_questions.sql` — 40 spørsmål + alternativer
3. `supabase/seed/phase2_maaling_explanations_v1.sql` — mikroleksjoner (UPDATE)

`phase2_maaling_questions.sql` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende `module/lesson`.

### Idempotens

| Fil | Strategi |
|-----|----------|
| `phase2_maaling_lessons_content.sql` | `ON CONFLICT (learning_goal_id, slug)` på modul; `ON CONFLICT (module_id, slug)` på leksjoner |
| `phase2_maaling_questions.sql` | `DELETE WHERE metadata->>'phase' = '2' AND module_slug = 'maaling-feilsoking'` før INSERT |
| `phase2_maaling_explanations_v1.sql` | `UPDATE ... WHERE metadata->>'seed_key' = '...'` (40 rader) |

**Seed-nøkler:** `maaling-feilsoking/{lesson_slug}/M01` … `M40`

---

## Full seed-kjede (nytt miljø)

1. `supabase/apply_all.sql` — schema + Phase 1 moduler + dev_content
2. `supabase/seed/apply_phase1.sql` — 25 leksjoner + 100 spørsmål (MVP-1)
3. `supabase/seed/apply_phase2_nek400.sql` — NEK 400 (valgfritt, ingen konflikt)
4. `supabase/seed/apply_phase2_jording.sql` — Jording (valgfritt, ingen konflikt)
5. `supabase/seed/apply_phase2_vern.sql` — Vern (valgfritt, ingen konflikt)
6. `supabase/seed/apply_phase2_maaling.sql` — Måling og feilsøking

Regenerer seed-filer lokalt:

```bash
node scripts/generate_phase2_maaling_seed.mjs
node scripts/generate_phase2_maaling_preflight.mjs
```

---

## Verifikasjonsspørringer

### Modul (forventet: 1)

```sql
SELECT lg.slug AS learning_goal, m.slug AS module_slug, m.title, m.sort_order
FROM public.modules m
JOIN public.learning_goals lg ON lg.id = m.learning_goal_id
WHERE m.slug = 'maaling-feilsoking';
```

### Leksjoner (forventet: 6)

```sql
SELECT l.slug, l.title, l.estimated_minutes, l.metadata->>'content_version' AS cv
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'maaling-feilsoking'
ORDER BY l.sort_order;
```

### Spørsmål (forventet: 40)

```sql
SELECT COUNT(*) AS phase2_maaling_questions
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'maaling-feilsoking';
```

### Mikroleksjoner (forventet: 40)

```sql
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'module_slug' = 'maaling-feilsoking'
  AND metadata->'micro_lesson' IS NOT NULL;
```

### Duplikatkontroll

```sql
SELECT metadata->>'seed_key' AS seed_key, COUNT(*) AS cnt
FROM public.questions
WHERE metadata->>'module_slug' = 'maaling-feilsoking'
GROUP BY metadata->>'seed_key'
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
```

---

## Feilsøking

| Feil | Årsak | Løsning |
|------|-------|---------|
| `Learning goal not found` | dev_content ikke kjørt | Kjør `apply_all.sql` |
| `Phase 2 Måling lessons missing` | lessons_content ikke kjørt | Kjør PART 1 først |
| `No row updated for seed_key` | questions.sql ikke kjørt | Kjør PART 2 før explanations |
| `Expected 40 explanation updates` | delvis import | Kjør questions + explanations på nytt |

---

## Relatert dokumentasjon

- [PHASE2_MAALING_PREFLIGHT.md](./PHASE2_MAALING_PREFLIGHT.md) — statisk preflight-audit
- [QUIZ_REVIEW_MAALING_v2.md](./QUIZ_REVIEW_MAALING_v2.md) — faglig quiz-review
- [PEDAGOGICAL_REVIEW_MAALING_v2.md](./PEDAGOGICAL_REVIEW_MAALING_v2.md) — 40 PASS
