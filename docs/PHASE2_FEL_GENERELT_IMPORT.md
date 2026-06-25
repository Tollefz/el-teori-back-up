# Phase 2 FEL generelt — Importguide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Modul:** `fel-generelt`  
**Learning goal:** `teoriprove-elektriker`  
**Kilder:** [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) v1.0.1 · [QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md](./QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md) · [QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md](./QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md) (40/40 PASS)

**Import-gate:** [PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md) — **40 PASS · 0 REVIEW · 0 REJECT · SAFE TO GENERATE SEED** ✅

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`fel-generelt`) |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Svaralternativer | **160** (40 × 4) |
| Mikroleksjoner | **40** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
| fel-formal-ansvar | Formål, ansvar og roller | 6 |
| dokumentasjon-fel | Dokumentasjon og samsvar | 7 |
| planlegging-risikovurdering | Planlegging og risikovurdering | 7 |
| arbeid-pa-elektriske-anlegg | Arbeid på og nær elektriske anlegg | 7 |
| endringer-kontroll | Endringer, kontroll og ansvar | 6 |
| eksamen-feil-fel | Typiske eksamensoppgaver og feil | 7 |

**Kompetansemål:** K05 = 22 · K08 = 18 · 32 scenario (80 %)

**Versjoner i metadata:**
- `content_version` = `"1.0.1"`
- `explanation_version` = `"2.0.0"`

---

## Importrekkefølge

Kjør **etter** `supabase/apply_all.sql` (eller `dev_content.sql`) og **etter** Phase 1 (`apply_phase1.sql`).

### Anbefalt (én fil)

```
supabase/seed/apply_phase2_fel_generelt.sql
```

### Alternativ (tre filer, samme rekkefølge)

1. `supabase/seed/phase2_fel_generelt_lessons_content.sql` — modul + 6 leksjoner
2. `supabase/seed/phase2_fel_generelt_questions.sql` — 40 spørsmål + alternativer
3. `supabase/seed/phase2_fel_generelt_explanations_v1.sql` — mikroleksjoner (UPDATE)

`phase2_fel_generelt_questions.sql` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende `module/lesson`.

### Idempotens

| Fil | Strategi |
|-----|----------|
| `phase2_fel_generelt_lessons_content.sql` | `ON CONFLICT (learning_goal_id, slug)` på modul; `ON CONFLICT (module_id, slug)` på leksjoner |
| `phase2_fel_generelt_questions.sql` | `DELETE WHERE metadata->>'phase' = '2' AND module_slug = 'fel-generelt'` før INSERT |
| `phase2_fel_generelt_explanations_v1.sql` | `UPDATE ... WHERE metadata->>'seed_key' = '...'` (40 rader) |

**Seed-nøkler:** `fel-generelt/{lesson_slug}/FG01` … `FG40`

---

## Full seed-kjede (nytt miljø)

1. `supabase/apply_all.sql` — schema + Phase 1 moduler + dev_content
2. `supabase/seed/apply_phase1.sql` — 25 leksjoner + 100 spørsmål (MVP-1)
3. `supabase/seed/apply_phase2_nek400.sql` — NEK 400 (valgfritt)
4. `supabase/seed/apply_phase2_jording.sql` — Jording (valgfritt)
5. `supabase/seed/apply_phase2_vern.sql` — Vern (valgfritt)
6. `supabase/seed/apply_phase2_maaling.sql` — Måling (valgfritt)
7. `supabase/seed/apply_phase2_kretsskjema.sql` — Kretsskjemaer (valgfritt)
8. `supabase/seed/apply_phase2_vekselstrom.sql` — Vekselstrøm (valgfritt)
9. `supabase/seed/apply_phase2_fel_generelt.sql` — FEL generelle bestemmelser

Regenerer seed-filer lokalt:

```bash
node scripts/generate_phase2_fel_generelt_seed.mjs
node scripts/generate_phase2_fel_generelt_preflight.mjs
```

---

## Verifikasjonsspørringer

### Modul (forventet: 1)

```sql
SELECT lg.slug AS learning_goal, m.slug AS module_slug, m.title, m.sort_order
FROM public.modules m
JOIN public.learning_goals lg ON lg.id = m.learning_goal_id
WHERE m.slug = 'fel-generelt';
```

### Leksjoner (forventet: 6)

```sql
SELECT l.slug, l.title, l.estimated_minutes, l.metadata->>'content_version' AS cv
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'fel-generelt'
ORDER BY l.sort_order;
```

### Spørsmål (forventet: 40)

```sql
SELECT COUNT(*) AS phase2_fel_generelt_questions
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'fel-generelt';
```

### Mikroleksjoner (forventet: 40)

```sql
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'module_slug' = 'fel-generelt'
  AND metadata->'micro_lesson' IS NOT NULL;
```

### Duplikatkontroll

```sql
SELECT metadata->>'seed_key' AS seed_key, COUNT(*) AS cnt
FROM public.questions
WHERE metadata->>'module_slug' = 'fel-generelt'
GROUP BY metadata->>'seed_key'
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
```

---

## Feilsøking

| Feil | Årsak | Løsning |
|------|-------|---------|
| `Learning goal not found` | dev_content ikke kjørt | Kjør `apply_all.sql` |
| `Phase 2 FEL generelt lessons missing` | lessons_content ikke kjørt | Kjør PART 1 først |
| `No row updated for seed_key` | questions.sql ikke kjørt | Kjør PART 2 før explanations |
| `Expected 40 explanation updates` | delvis import | Kjør questions + explanations på nytt |

---

## Relatert dokumentasjon

- [PHASE2_FEL_GENERELT_PREFLIGHT.md](./PHASE2_FEL_GENERELT_PREFLIGHT.md) — statisk preflight-audit
- [QUIZ_REVIEW_FEL_GENERELT_v2.md](./QUIZ_REVIEW_FEL_GENERELT_v2.md) — faglig quiz-review
- [PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md) — 40 PASS
