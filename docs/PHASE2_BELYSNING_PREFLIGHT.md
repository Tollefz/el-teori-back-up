# Phase 2 Belysning — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_belysning_lessons_content.sql`
- `supabase/seed/phase2_belysning_questions.sql`
- `supabase/seed/phase2_belysning_explanations_v1.sql`
- `supabase/seed/apply_phase2_belysning.sql`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern, Måling, Kretsskjema, Vekselstrøm, FEL, Verneutstyr · [PEDAGOGICAL_REVIEW_BELYSNING_v2.md](./PEDAGOGICAL_REVIEW_BELYSNING_v2.md) · [QUIZ_EXPLANATIONS_BELYSNING_V2.md](./QUIZ_EXPLANATIONS_BELYSNING_V2.md)

---

## Status

# SAFE TO IMPORT

Alle 8 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | lesson_slug-kollisjoner | **PASS** | 0 overlapp mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr · 6 unike P2-slugs |
| 2 | seed_key-kollisjoner | **PASS** | 40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr |
| 3 | lesson_id-oppslag | **PASS** | 40/40 med module_id + slug · UNIQUE(module_id, slug) i schema |
| 4 | module_id-oppslag | **PASS** | 40/40 oppslag · modul slug = belysning · sort_order = 14 |
| 5 | explanation UPDATE-match | **PASS** | INSERT 40 = UPDATE 40 · 0 mangler · 0 ekstra |
| 6 | apply-rekkefølge | **PASS** | PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. 581/38321/98127 |
| 7 | forventede antall | **PASS** | 1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon |
| 8 | versjonsmetadata | **PASS** | content_version=1.0.1 · explanation_version=2.0.0 i lessons + questions + explanations |

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul `belysning`)

| slug | sort |
|------|:----:|
| `lys-grunnbegreper` | 1 |
| `lyskilder` | 2 |
| `plassering-dimensjonering` | 3 |
| `styring-belysning` | 4 |
| `feilsoking-belysning` | 5 |
| `eksamen-feil-belysning` | 6 |

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Belysning P2 | `belysning` | **14** |
| Verneutstyr | `verneutstyr-forstehjelp` | 13 |
| FEL generelt | `fel-generelt` | 12 |
| Vekselstrøm | `vekselstrom-effekt` | 11 |
| Kretsskjema | `kretsskjemaer-symboler` | 10 |
| Måling | `maaling-feilsoking` | 9 |
| Vern | `vern-selektivitet` | 8 |
| Jording | `jording-potentialutjevning` | 7 |
| NEK 400 | `nek-400-normer` | 6 |

**Resultat:** **0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `grunnleggende-elektrisitet/effekt-energi` | `lys-grunnbegreper` (lm vs watt) | **Forskjellig modul** — P1 effekt vs. P2 fotometri |
| `installasjon/inntak-kurser` (belysningskurs intro) | 6 dypere leksjoner under `belysning` | **Utvidelse, ikke duplikat** |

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
| Verneutstyr | `verneutstyr-forstehjelp/{lesson}/VF{nn}` | 40 |
| **Belysning** | `belysning/{lesson}/BL{nn}` | 40 |

**Idempotens:** `DELETE FROM questions WHERE phase = '2' AND module_slug = 'belysning'`

---

## 3–4. Oppslag module_id / lesson_id

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'belysning';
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
| content_version / explanation_version | **1.0.1 / 2.0.0** |

---

## 6. apply_phase2_belysning.sql rekkefølge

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
| `lys-grunnbegreper` | 7 | 7 | ✓ |
| `lyskilder` | 7 | 7 | ✓ |
| `plassering-dimensjonering` | 7 | 7 | ✓ |
| `styring-belysning` | 7 | 7 | ✓ |
| `feilsoking-belysning` | 6 | 6 | ✓ |
| `eksamen-feil-belysning` | 6 | 6 | ✓ |

---

## 8. Versjonsmetadata

| Felt | Verdi | Filer |
|------|-------|-------|
| `content_version` | **1.0.1** | theory + quiz + lessons + questions + explanations |
| `explanation_version` | **2.0.0** | questions + explanations |
| Kilde teori | THEORY_BELYSNING_PHASE2.md v1.0.1 | lessons |
| Kilde quiz | QUIZ_DRAFT_BELYSNING_v1.0.1.md | questions |
| Kilde forklaringer | QUIZ_EXPLANATIONS_BELYSNING_V2.md | explanations |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr urørt av DELETE | ✅ |
| Pedagogisk review PASS | ✅ |
| Faglig quiz-review IMPORTKLAR | ✅ |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'belysning';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = 'belysning';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'belysning';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = 'belysning';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = 'belysning' AND metadata->'micro_lesson' IS NOT NULL;
```

---

## Konklusjon

Phase 2 Belysning seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **`apply_phase2_belysning.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
