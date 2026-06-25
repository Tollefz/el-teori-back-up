# Phase 2 Verneutstyr og førstehjelp — Importguide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Modul:** `verneutstyr-forstehjelp`  
**Learning goal:** `teoriprove-elektriker`  
**Kilder:** [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1 · [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md) · [QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md](./QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md) (40/40 PASS)

**Import-gate:** [PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md) — **40 PASS · 0 REVIEW · 0 REJECT · SAFE TO GENERATE SEED** ✅

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`verneutstyr-forstehjelp`) |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Svaralternativer | **160** (40 × 4) |
| Mikroleksjoner | **40** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
| personlig-verneutstyr | Personlig verneutstyr (PVU) | 7 |
| arbeidsplass-sikring | Sikring av arbeidsplass | 7 |
| stromskader | Strømskader og skadevirkning | 7 |
| forstehjelp-elulykker | Førstehjelp ved elulykker | 7 |
| beredskap-varsling | Beredskap, varsling og rapportering | 6 |
| eksamen-feil-verneutstyr | Typiske eksamensoppgaver og feil | 6 |

**Kompetansemål:** K05 = 26 · K08 = 14 · 35 scenario (87.5 %)

**Versjoner i metadata:**
- `content_version` = `"1.0.1"`
- `explanation_version` = `"1.0.0"`

---

## Importrekkefølge

Kjør **etter** `supabase/apply_all.sql` (eller `dev_content.sql`) og **etter** Phase 1 (`apply_phase1.sql`).

### Anbefalt (én fil)

```
supabase/seed/apply_phase2_verneutstyr.sql
```

### Alternativ (tre filer, samme rekkefølge)

1. `supabase/seed/phase2_verneutstyr_lessons_content.sql` — modul + 6 leksjoner
2. `supabase/seed/phase2_verneutstyr_questions.sql` — 40 spørsmål + alternativer
3. `supabase/seed/phase2_verneutstyr_explanations_v1.sql` — mikroleksjoner (UPDATE)

`phase2_verneutstyr_questions.sql` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende `module/lesson`.

### Idempotens

| Fil | Strategi |
|-----|----------|
| `phase2_verneutstyr_lessons_content.sql` | `ON CONFLICT (learning_goal_id, slug)` på modul; `ON CONFLICT (module_id, slug)` på leksjoner |
| `phase2_verneutstyr_questions.sql` | `DELETE WHERE metadata->>'phase' = '2' AND module_slug = 'verneutstyr-forstehjelp'` før INSERT |
| `phase2_verneutstyr_explanations_v1.sql` | `UPDATE ... WHERE metadata->>'seed_key' = '...'` (40 rader) |

**Seed-nøkler:** `verneutstyr-forstehjelp/{lesson_slug}/VF01` … `VF40`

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
10. `supabase/seed/apply_phase2_verneutstyr.sql` — Verneutstyr og førstehjelp

Regenerer seed-filer lokalt:

```bash
node scripts/generate_phase2_verneutstyr_seed.mjs
node scripts/generate_phase2_verneutstyr_preflight.mjs
```

---

## Verifikasjonsspørringer

### Modul (forventet: 1)

```sql
SELECT lg.slug AS learning_goal, m.slug AS module_slug, m.title, m.sort_order
FROM public.modules m
JOIN public.learning_goals lg ON lg.id = m.learning_goal_id
WHERE m.slug = 'verneutstyr-forstehjelp';
```

### Leksjoner (forventet: 6)

```sql
SELECT l.slug, l.title, l.estimated_minutes, l.metadata->>'content_version' AS cv
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'verneutstyr-forstehjelp'
ORDER BY l.sort_order;
```

### Spørsmål (forventet: 40)

```sql
SELECT COUNT(*) AS phase2_verneutstyr_questions
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'verneutstyr-forstehjelp';
```

### Mikroleksjoner (forventet: 40)

```sql
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'module_slug' = 'verneutstyr-forstehjelp'
  AND metadata->'micro_lesson' IS NOT NULL;
```

### Duplikatkontroll

```sql
SELECT metadata->>'seed_key' AS seed_key, COUNT(*) AS cnt
FROM public.questions
WHERE metadata->>'module_slug' = 'verneutstyr-forstehjelp'
GROUP BY metadata->>'seed_key'
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
```

---

## Feilsøking

| Feil | Årsak | Løsning |
|------|-------|---------|
| `Learning goal not found` | dev_content ikke kjørt | Kjør `apply_all.sql` |
| `Phase 2 Verneutstyr og førstehjelp lessons missing` | lessons_content ikke kjørt | Kjør PART 1 først |
| `No row updated for seed_key` | questions.sql ikke kjørt | Kjør PART 2 før explanations |
| `Expected 40 explanation updates` | delvis import | Kjør questions + explanations på nytt |

---

## Relatert dokumentasjon

- [PHASE2_VERNEUTSTYR_PREFLIGHT.md](./PHASE2_VERNEUTSTYR_PREFLIGHT.md) — statisk preflight-audit
- [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md) — faglig quiz-review
- [PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md) — 40 PASS
