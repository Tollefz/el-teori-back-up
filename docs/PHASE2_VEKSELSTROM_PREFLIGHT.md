# Phase 2 Vekselstrøm — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_vekselstrom_lessons_content.sql`
- `supabase/seed/phase2_vekselstrom_questions.sql`
- `supabase/seed/phase2_vekselstrom_explanations_v1.sql`
- `supabase/seed/apply_phase2_vekselstrom.sql`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern, Måling, Kretsskjema · [PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md](./PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md) · [QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md](./QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md)

---

## Status

# SAFE TO IMPORT

Alle 8 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | lesson_slug-kollisjoner | **PASS** | 0 overlapp mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema · 6 unike P2-slugs |
| 2 | seed_key-kollisjoner | **PASS** | 40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern/Måling/Kretsskjema |
| 3 | lesson_id-oppslag | **PASS** | 40/40 med module_id + slug · UNIQUE(module_id, slug) i schema |
| 4 | module_id-oppslag | **PASS** | 40/40 oppslag · modul slug = vekselstrom-effekt · sort_order = 11 |
| 5 | explanation UPDATE-match | **PASS** | INSERT 40 = UPDATE 40 · 0 mangler · 0 ekstra |
| 6 | apply-rekkefølge | **PASS** | PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. 591/36853/99326 |
| 7 | forventede antall | **PASS** | 1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon |
| 8 | versjonsmetadata | **PASS** | content_version=1.0.1 · explanation_version=2.0.0 i lessons + questions + explanations |

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul `vekselstrom-effekt`)

| slug | sort |
|------|:----:|
| `strom-spenning-effekt` | 1 |
| `ohms-lov-praksis` | 2 |
| `effekt-energi-virkningsgrad` | 3 |
| `enfase-trefase` | 4 |
| `cos-fi-reaktiv-effekt` | 5 |
| `eksamen-feil` | 6 |

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Vekselstrøm P2 | `vekselstrom-effekt` | **11** |
| Kretsskjema | `kretsskjemaer-symboler` | 10 |
| Måling | `maaling-feilsoking` | 9 |
| Vern | `vern-selektivitet` | 8 |
| Jording | `jording-potentialutjevning` | 7 |
| NEK 400 | `nek-400-normer` | 6 |

**Resultat:** **0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `grunnleggende-elektrisitet/effekt-energi` | `effekt-energi-virkningsgrad` under `vekselstrom-effekt` | **Forskjellig modul og slug** — utvidelse, ikke duplikat |
| `grunnleggende-elektrisitet/ohms-lov` | `ohms-lov-praksis` under `vekselstrom-effekt` | **Forskjellig modul og slug** — AC-dypdykk |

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
| **Vekselstrøm** | `vekselstrom-effekt/{lesson}/VS{nn}` | 40 |

**Idempotens:** `DELETE FROM questions WHERE phase = '2' AND module_slug = 'vekselstrom-effekt'`

---

## 3–4. Oppslag module_id / lesson_id

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'vekselstrom-effekt';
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

## 6. apply_phase2_vekselstrom.sql rekkefølge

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
| `strom-spenning-effekt` | 7 | 7 | ✓ |
| `ohms-lov-praksis` | 7 | 7 | ✓ |
| `effekt-energi-virkningsgrad` | 7 | 7 | ✓ |
| `enfase-trefase` | 7 | 7 | ✓ |
| `cos-fi-reaktiv-effekt` | 6 | 6 | ✓ |
| `eksamen-feil` | 6 | 6 | ✓ |

---

## 8. Versjonsmetadata

| Felt | Verdi | Filer |
|------|-------|-------|
| `content_version` | **1.0.1** | theory + quiz + lessons + questions + explanations |
| `explanation_version` | **2.0.0** | questions + explanations |
| Kilde teori | THEORY_VEKSELSTROM_PHASE2.md v1.0.1 | lessons |
| Kilde quiz | QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md | questions |
| Kilde forklaringer | QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md | explanations |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern/Måling/Kretsskjema urørt av DELETE | ✅ |
| Pedagogisk review PASS | ✅ |
| Faglig quiz-review IMPORTKLAR | ✅ |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'vekselstrom-effekt';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = 'vekselstrom-effekt';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'vekselstrom-effekt';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = 'vekselstrom-effekt';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = 'vekselstrom-effekt' AND metadata->'micro_lesson' IS NOT NULL;
```

---

## Konklusjon

Phase 2 Vekselstrøm seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **`apply_phase2_vekselstrom.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
