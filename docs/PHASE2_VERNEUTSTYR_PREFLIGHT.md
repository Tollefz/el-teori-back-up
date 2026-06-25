# Phase 2 Verneutstyr og førstehjelp — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_verneutstyr_lessons_content.sql`
- `supabase/seed/phase2_verneutstyr_questions.sql`
- `supabase/seed/phase2_verneutstyr_explanations_v1.sql`
- `supabase/seed/apply_phase2_verneutstyr.sql`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern, Måling, Kretsskjema, Vekselstrøm · [PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md) · [QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md](./QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md)

---

## Status

# SAFE TO IMPORT

Alle 8 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | lesson_slug-kollisjoner | **PASS** | 0 overlapp mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL · 6 unike P2-slugs |
| 2 | seed_key-kollisjoner | **PASS** | 40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL |
| 3 | lesson_id-oppslag | **PASS** | 40/40 med module_id + slug · UNIQUE(module_id, slug) i schema |
| 4 | module_id-oppslag | **PASS** | 40/40 oppslag · modul slug = verneutstyr-forstehjelp · sort_order = 13 |
| 5 | explanation UPDATE-match | **PASS** | INSERT 40 = UPDATE 40 · 0 mangler · 0 ekstra |
| 6 | apply-rekkefølge | **PASS** | PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. 606/43952/106946 |
| 7 | forventede antall | **PASS** | 1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon |
| 8 | versjonsmetadata | **PASS** | content_version=1.0.1 · explanation_version=1.0.0 i lessons + questions + explanations |

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul `verneutstyr-forstehjelp`)

| slug | sort |
|------|:----:|
| `personlig-verneutstyr` | 1 |
| `arbeidsplass-sikring` | 2 |
| `stromskader` | 3 |
| `forstehjelp-elulykker` | 4 |
| `beredskap-varsling` | 5 |
| `eksamen-feil-verneutstyr` | 6 |

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Verneutstyr og førstehjelp P2 | `verneutstyr-forstehjelp` | **13** |
| FEL generelt | `fel-generelt` | 12 |
| Vekselstrøm | `vekselstrom-effekt` | 11 |
| Kretsskjema | `kretsskjemaer-symboler` | 10 |
| Måling | `maaling-feilsoking` | 9 |
| Vern | `vern-selektivitet` | 8 |
| Jording | `jording-potentialutjevning` | 7 |
| NEK 400 | `nek-400-normer` | 6 |

**Resultat:** **0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `sikkerhet/verneutstyr` | `personlig-verneutstyr` | **Forskjellig modul og slug** — P1 intro, P2 dybde |
| `sikkerhet/forstehjelp-strom` | `forstehjelp-elulykker` | **Forskjellig modul** — P1 kort, P2 full sekvens |
| `sikkerhet/arbeid-ved-spenning` | `arbeidsplass-sikring` | **Forskjellig modul** — LOTO-dybde vs. arbeidsplass-prinsipp |

---

## 2. Question seed_key-kollisjoner

### Namespace

| Kilde | Mønster | Antall |
|-------|---------|:------:|
| Phase 1 | `{module}/{lesson}/q{n}` | 100 |
| NEK 400 | `nek-400-normer/{lesson}/N{nn}` | 40 |
| Jording | `jording-potentialutjevning/{lesson}/J{nn}` | 40 |
| Vern | `vern-selektivitet/{lesson}/V{nn}` | 40 |
| Måling | `maaling-feilsoking/{lesson}/M{nn}` | 40 |
| Kretsskjema | `kretsskjemaer-symboler/{lesson}/K{nn}` | 40 |
| Vekselstrøm | `vekselstrom-effekt/{lesson}/VS{nn}` | 40 |
| FEL generelt | `fel-generelt/{lesson}/FG{nn}` | 40 |
| **Verneutstyr og førstehjelp** | `verneutstyr-forstehjelp/{lesson}/VF{nn}` | 40 |

**Idempotens:** `DELETE FROM questions WHERE phase = '2' AND module_slug = 'verneutstyr-forstehjelp'`

---

## 3–4. Oppslag module_id / lesson_id

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'verneutstyr-forstehjelp';
SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = '{lesson_slug}';
```

Preflight verifiserer alle **6** leksjoner før INSERT.

---

## 5. Explanation UPDATEs

| Metrikk | Verdi |
|---------|:-----:|
| INSERT seed_key | **40** |
| UPDATE seed_key | **40** |
| Mangler | **0** |
| Ekstra | **0** |
| content_version / explanation_version | **1.0.1 / 1.0.0** |

---

## 6. apply_phase2_verneutstyr.sql rekkefølge

| Del | Innhold |
|-----|---------|
| **PART 1** | Module + 6 leksjoner |
| **PART 2** | Preflight + 40 spørsmål |
| **PART 3** | 40 mikroleksjoner |

---

## 7. Forventet resultat etter import

| Entitet | Forventet |
|---------|:---------:|
| Moduler | **1** |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Alternativer | **160** |
| Mikroleksjoner | **40** |

### Spørsmål per leksjon

| Leksjon | Forventet | Seed-fil | OK |
|---------|:---------:|:--------:|:--:|
| `personlig-verneutstyr` | 7 | 7 | ✓ |
| `arbeidsplass-sikring` | 7 | 7 | ✓ |
| `stromskader` | 7 | 7 | ✓ |
| `forstehjelp-elulykker` | 7 | 7 | ✓ |
| `beredskap-varsling` | 6 | 6 | ✓ |
| `eksamen-feil-verneutstyr` | 6 | 6 | ✓ |

---

## 8. Versjonsmetadata

| Felt | Verdi | Filer |
|------|-------|-------|
| `content_version` | **1.0.1** | theory + quiz + lessons + questions + explanations |
| `explanation_version` | **1.0.0** | questions + explanations |
| Kilde teori | THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md v1.0.1 | lessons |
| Kilde quiz | QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md | questions |
| Kilde forklaringer | QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md | explanations |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL urørt av DELETE | ✅ |
| Pedagogisk review PASS | ✅ |
| Faglig quiz-review IMPORTKLAR | ✅ |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'verneutstyr-forstehjelp';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = 'verneutstyr-forstehjelp';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'verneutstyr-forstehjelp';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = 'verneutstyr-forstehjelp';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = 'verneutstyr-forstehjelp' AND metadata->'micro_lesson' IS NOT NULL;
```

---

## Konklusjon

Phase 2 Verneutstyr og førstehjelp seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **`apply_phase2_verneutstyr.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
