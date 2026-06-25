# Phase 2 Vern — Importguide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Modul:** `vern-selektivitet`  
**Learning goal:** `teoriprove-elektriker`  
**Kilder:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1 · [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md) · [QUIZ_EXPLANATIONS_VERN_V2.md](./QUIZ_EXPLANATIONS_VERN_V2.md) (40/40 PASS)

**Import-gate:** [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md) — **40 PASS · 0 REVIEW · 0 REJECT** ✅

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`vern-selektivitet`) |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Svaralternativer | **160** (40 × 4) |
| Mikroleksjoner | **40** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
| vern-typer | Overstrømsvern — typer og karakteristikker | 7 |
| vern-koordinering | Koordinering In, Iz og Ib | 7 |
| selektivitet-grunnlag | Selektivitet — grunnprinsipp | 7 |
| selektivitet-rcd | Selektivitet mellom RCD-er | 7 |
| hoved-gruppe | Hovedvern vs. gruppevern | 6 |
| vern-feil | Feil vernvalg — konsekvenser og eksamen | 6 |

**Kompetansemål:** K05 = 40 spørsmål · 28 scenario (70 %)

**Versjoner i metadata:**
- `content_version` = `"1.0.0"`
- `explanation_version` = `"1.0.0"`

---

## Importrekkefølge

Kjør **etter** `supabase/apply_all.sql` (eller `dev_content.sql`) og **etter** Phase 1 (`apply_phase1.sql`).

### Anbefalt (én fil)

```
supabase/seed/apply_phase2_vern.sql
```

### Alternativ (tre filer, samme rekkefølge)

1. `supabase/seed/phase2_vern_lessons_content.sql` — modul + 6 leksjoner
2. `supabase/seed/phase2_vern_questions.sql` — 40 spørsmål + alternativer
3. `supabase/seed/phase2_vern_explanations_v1.sql` — mikroleksjoner (UPDATE)

`phase2_vern_questions.sql` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende `module/lesson`.

### Idempotens

| Fil | Strategi |
|-----|----------|
| `phase2_vern_lessons_content.sql` | `ON CONFLICT (learning_goal_id, slug)` på modul; `ON CONFLICT (module_id, slug)` på leksjoner |
| `phase2_vern_questions.sql` | `DELETE WHERE metadata->>'phase' = '2' AND module_slug = 'vern-selektivitet'` før INSERT |
| `phase2_vern_explanations_v1.sql` | `UPDATE ... WHERE metadata->>'seed_key' = '...'` (40 rader) |

**Seed-nøkler:** `vern-selektivitet/{lesson_slug}/V01` … `V40`

---

## Full seed-kjede (nytt miljø)

1. `supabase/apply_all.sql` — schema + Phase 1 moduler + dev_content
2. `supabase/seed/apply_phase1.sql` — 25 leksjoner + 100 spørsmål (MVP-1)
3. `supabase/seed/apply_phase2_nek400.sql` — NEK 400 (valgfritt, ingen konflikt)
4. `supabase/seed/apply_phase2_jording.sql` — Jording (valgfritt, ingen konflikt)
5. `supabase/seed/apply_phase2_vern.sql` — Vern-modulen

Regenerer seed-filer lokalt:

```bash
node scripts/generate_phase2_vern_seed.mjs
node scripts/generate_phase2_vern_preflight.mjs
```

---

## Verifikasjonsspørringer

### Modul (forventet: 1)

```sql
SELECT lg.slug AS learning_goal, m.slug AS module_slug, m.title, m.sort_order
FROM public.modules m
JOIN public.learning_goals lg ON lg.id = m.learning_goal_id
WHERE m.slug = 'vern-selektivitet';
```

### Leksjoner (forventet: 6)

```sql
SELECT l.slug, l.title, l.estimated_minutes, l.metadata->>'content_version' AS cv
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'vern-selektivitet'
ORDER BY l.sort_order;
```

### Spørsmål (forventet: 40)

```sql
SELECT COUNT(*) AS phase2_vern_questions
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'vern-selektivitet';
```

### Mikroleksjoner (forventet: 40)

```sql
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'module_slug' = 'vern-selektivitet'
  AND metadata->'micro_lesson' IS NOT NULL;
```

### Duplikatkontroll

```sql
SELECT metadata->>'seed_key' AS seed_key, COUNT(*) AS cnt
FROM public.questions
WHERE metadata->>'module_slug' = 'vern-selektivitet'
GROUP BY metadata->>'seed_key'
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
```

---

## Feilsøking

| Feil | Årsak | Løsning |
|------|-------|---------|
| `Learning goal not found` | dev_content ikke kjørt | Kjør `apply_all.sql` |
| `Phase 2 Vern lessons missing` | lessons_content ikke kjørt | Kjør PART 1 først |
| `No row updated for seed_key` | questions.sql ikke kjørt | Kjør PART 2 før explanations |
| `Expected 40 explanation updates` | delvis import | Kjør questions + explanations på nytt |

---

## Relatert dokumentasjon

- [PHASE2_VERN_PREFLIGHT.md](./PHASE2_VERN_PREFLIGHT.md) — statisk preflight-audit
- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) — P2-03 Vern
- [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md) — 40 PASS
