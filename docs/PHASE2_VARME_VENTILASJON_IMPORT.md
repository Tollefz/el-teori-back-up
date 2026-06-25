# Phase 2 Varme og ventilasjon — Importguide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Modul:** `varme-ventilasjon`  
**Learning goal:** `teoriprove-elektriker`  
**Kilder:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2 · [QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md](./QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md) · [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md) (20/20 PASS)

**Import-gate:** [PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md](./PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md) — **20 PASS · 0 REVIEW · 0 REJECT · SAFE TO GENERATE SEED** ✅

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`varme-ventilasjon`) |
| Leksjoner | **6** |
| Spørsmål | **20** |
| Svaralternativer | **80** (20 × 4) |
| Mikroleksjoner | **20** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
| varmeprinsipper | Varmeprinsipper og energi i bygg | 3 |
| elektrisk-oppvarming | Elektrisk oppvarming — panelovn, varmekabel og gulvvarme | 5 |
| ventilasjon-grunnlag | Ventilasjon — tilluft, avtrekk og inneklima | 3 |
| styring-og-regulering | Styring, termostat og energiøkonomi | 4 |
| feilsoking-varme-ventilasjon | Feilsøking i varme- og ventilasjonsinstallasjoner | 3 |
| eksamen-feil-varme | Typiske eksamensoppgaver og feil | 2 |

**Kompetansemål:** K05 = 10 · K06 = 8 · K08 = 2 · 20 scenario (100 %)

**Versjoner i metadata:**
- `content_version` = `"1.0.2"`
- `explanation_version` = `"2.0.0"`

---

## Importrekkefølge

Kjør **etter** `supabase/apply_all.sql` (eller `dev_content.sql`) og **etter** Phase 1 (`apply_phase1.sql`).

### Anbefalt (én fil)

```
supabase/seed/apply_phase2_varme_ventilasjon.sql
```

### Alternativ (tre filer, samme rekkefølge)

1. `supabase/seed/phase2_varme_ventilasjon_lessons_content.sql` — modul + 6 leksjoner
2. `supabase/seed/phase2_varme_ventilasjon_questions.sql` — 20 spørsmål + alternativer
3. `supabase/seed/phase2_varme_ventilasjon_explanations_v1.sql` — mikroleksjoner (UPDATE)

`phase2_varme_ventilasjon_questions.sql` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende `module/lesson`.

### Idempotens

| Fil | Strategi |
|-----|----------|
| `phase2_varme_ventilasjon_lessons_content.sql` | `ON CONFLICT (learning_goal_id, slug)` på modul; `ON CONFLICT (module_id, slug)` på leksjoner |
| `phase2_varme_ventilasjon_questions.sql` | `DELETE WHERE metadata->>'phase' = '2' AND module_slug = 'varme-ventilasjon'` før INSERT |
| `phase2_varme_ventilasjon_explanations_v1.sql` | `UPDATE ... WHERE metadata->>'seed_key' = '...'` (20 rader) |

**Seed-nøkler:** `varme-ventilasjon/{lesson_slug}/VV01` … `VV20`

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
11. `supabase/seed/apply_phase2_belysning.sql` — Belysning
12. `supabase/seed/apply_phase2_varme_ventilasjon.sql` — Varme og ventilasjon

Regenerer seed-filer lokalt:

```bash
node scripts/generate_phase2_varme_ventilasjon_seed.mjs
node scripts/generate_phase2_varme_ventilasjon_preflight.mjs
```

---

## Verifikasjonsspørringer

### Modul (forventet: 1)

```sql
SELECT lg.slug AS learning_goal, m.slug AS module_slug, m.title, m.sort_order
FROM public.modules m
JOIN public.learning_goals lg ON lg.id = m.learning_goal_id
WHERE m.slug = 'varme-ventilasjon';
```

### Leksjoner (forventet: 6)

```sql
SELECT l.slug, l.title, l.estimated_minutes, l.metadata->>'content_version' AS cv
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'varme-ventilasjon'
ORDER BY l.sort_order;
```

### Spørsmål (forventet: 20)

```sql
SELECT COUNT(*) AS phase2_varme_ventilasjon_questions
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'varme-ventilasjon';
```

### Mikroleksjoner (forventet: 20)

```sql
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'module_slug' = 'varme-ventilasjon'
  AND metadata->'micro_lesson' IS NOT NULL;
```

### Duplikatkontroll

```sql
SELECT metadata->>'seed_key' AS seed_key, COUNT(*) AS cnt
FROM public.questions
WHERE metadata->>'module_slug' = 'varme-ventilasjon'
GROUP BY metadata->>'seed_key'
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
```

---

## Feilsøking

| Feil | Årsak | Løsning |
|------|-------|---------|
| `Learning goal not found` | dev_content ikke kjørt | Kjør `apply_all.sql` |
| `Phase 2 Varme og ventilasjon lessons missing` | lessons_content ikke kjørt | Kjør PART 1 først |
| `No row updated for seed_key` | questions.sql ikke kjørt | Kjør PART 2 før explanations |
| `Expected 20 explanation updates` | delvis import | Kjør questions + explanations på nytt |

---

## Relatert dokumentasjon

- [PHASE2_VARME_VENTILASJON_PREFLIGHT.md](./PHASE2_VARME_VENTILASJON_PREFLIGHT.md) — statisk preflight-audit
- [QUIZ_REVIEW_VARME_VENTILASJON.md](./QUIZ_REVIEW_VARME_VENTILASJON.md) — faglig quiz-review
- [PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md](./PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md) — 20 PASS
