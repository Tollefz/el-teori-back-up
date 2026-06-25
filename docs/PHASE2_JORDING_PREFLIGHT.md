# Phase 2 Jording — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_jording_lessons_content.sql`
- `supabase/seed/phase2_jording_questions.sql`
- `supabase/seed/phase2_jording_explanations_v1.sql`
- `supabase/seed/apply_phase2_jording.sql`

**Referanse:** Phase 1 seed, NEK 400 seed (`phase2_nek400_*.sql`), [PEDAGOGICAL_REVIEW_JORDING.md](./PEDAGOGICAL_REVIEW_JORDING.md)

---

## Status

# SAFE TO IMPORT

Alle 7 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | Ingen `lesson_slug`-kollisjoner mot Phase 1 / NEK 400 | **PASS** | 0 overlapp (5 P2 vs 25 P1 vs 6 NEK) |
| 2 | Ingen `seed_key`-kollisjoner | **PASS** | 0 interne duplikater · 0 mot P1/NEK |
| 3 | `lesson_id`-oppslag → nøyaktig én rad | **PASS** | `module_id + slug` + `UNIQUE(module_id, slug)` |
| 4 | `module_id`-oppslag → nøyaktig én rad | **PASS** | Én rad i standard miljø (se merknad) |
| 5 | Explanation UPDATEs matcher spørsmål | **PASS** | 40/40 identiske `seed_key` |
| 6 | `apply_phase2_jording.sql` rekkefølge | **PASS** | PART 1 → PART 2 → PART 3 |
| 7 | Forventet resultat etter import | **PASS** | 1 modul · 5 leksjoner · 40 spørsmål · 160 alternativer |

---

## 1. Lesson slug-kollisjoner mot Phase 1 og NEK 400

### Metode

Ekstraherte leksjon-slugs fra Phase 2 `INSERT INTO lessons` og sammenlignet med:

- Phase 1: `phase1_lessons_content.sql` (25 leksjoner)
- NEK 400: `phase2_nek400_lessons_content.sql` (6 leksjoner)

### Phase 2 leksjoner (modul `jording-potentialutjevning`)

| slug | sort |
|------|:----:|
| `jording-formaal` | 1 |
| `tn-tt-it` | 2 |
| `pen-pe-n` | 3 |
| `potentialutjevning` | 4 |
| `jordingsanlegg` | 5 |

### Modul-slug

| Modul | Phase 2 Jording | Phase 1 | NEK 400 |
|-------|:---------------:|:-------:|:-------:|
| Slug | `jording-potentialutjevning` | — | `nek-400-normer` |

**Resultat:** **0 slug-kollisjoner** på leksjon- eller modulnivå.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `installasjon/jording-potential` (intro-leksjon) | 5 dypere leksjoner | **Forskjellig slug og modul** — utvidelse, ikke duplikat |
| `maleteknikk/jordingsmotstand` (målemetode) | L5 teori/Zs | **Forskjellig fokus** — P2 unngår feltprosedyre |

**Skema-notat:** `UNIQUE (module_id, slug)` tillater identisk slug i ulike moduler — ikke aktuelt her.

---

## 2. Question `seed_key`-kollisjoner

### Namespace

| Kilde | Mønster | Antall |
|-------|---------|:------:|
| Phase 1 | `{module}/{lesson}/q{n}` | 100 |
| NEK 400 | `nek-400-normer/{lesson}/N{nn}` | 40 |
| **Jording** | `jording-potentialutjevning/{lesson}/J{nn}` | 40 |

### Resultat

| Metrikk | Verdi |
|---------|:-----:|
| Unike `seed_key` i INSERT | **40** |
| Interne duplikater | **0** |
| Overlapp Phase 1 | **0** |
| Overlapp NEK 400 | **0** |

**Idempotens:** `DELETE FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'jording-potentialutjevning'` — påvirker ikke Phase 1 (`phase = '1'`) eller NEK 400 (annen `module_slug`).

---

## 3. Lesson_id-oppslag — nøyaktig én rad

### Mønster (40× i questions.sql)

```sql
SELECT id INTO les_id
FROM public.lessons
WHERE module_id = mod_id AND slug = '{lesson_slug}';
```

| Scenario | Rader | Oppførsel |
|----------|:-----:|-----------|
| Leksjon finnes | **1** | `les_id` satt korrekt |
| Leksjon mangler | **0** | `RAISE EXCEPTION 'Lesson not found: …'` |
| Flere rader | **>1** | **Umulig** — `UNIQUE (module_id, slug)` |

Preflight verifiserer alle **5** leksjoner før INSERT.

---

## 4. Module_id-oppslag — nøyaktig én rad

### Mønster (40× + 1× i lessons.sql)

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'jording-potentialutjevning';
```

| Scenario | Rader | Oppførsel |
|----------|:-----:|-----------|
| Modul finnes (standard miljø) | **1** | `mod_id` satt korrekt |
| Modul mangler | **0** | `RAISE EXCEPTION` |
| Flere rader | **>1** | Teoretisk ved samme slug under ulike `learning_goal_id` |

**Merknad (ikke blokkerende):** Slug-oppslag uten `learning_goal_id`-filter følger Phase 1/NEK 400-mønster. Modulen kobles eksplisitt til `teoriprove-elektriker` i `lessons_content.sql`. **sort_order = 7** (etter NEK 400 = 6).

---

## 5. Explanation UPDATEs matcher spørsmål

| Metrikk | Verdi |
|---------|:-----:|
| INSERT `seed_key` | 40 |
| UPDATE `seed_key` | 40 |
| Mangler i UPDATE | 0 |
| Ekstra i UPDATE | 0 |
| Duplikater | 0 |
| `total_updated <> 40` advarsel | ✅ inkludert |

Alle UPDATEs bruker `WHERE metadata->>'seed_key' = '…'` — identisk med INSERT-metadata.

---

## 6. apply_phase2_jording.sql — kjøre-rekkefølge

| Del | Linje (ca.) | Innhold |
|-----|:-----------:|---------|
| **PART 1** | 11 | Module + 5 leksjoner |
| **PART 2** | 839 | Preflight + 40 spørsmål |
| **PART 3** | 1950 | 40 mikroleksjoner |

**Rekkefølge:** PART 1 < PART 2 < PART 3 — **bekreftet**.

```
learning_goal (dev_content)
    └── PART 1: jording-potentialutjevning + 5 lessons
            └── PART 2: preflight → DELETE → INSERT 40 questions
                    └── PART 3: UPDATE 40 explanations
```

---

## 7. Forventet resultat etter import

| Entitet | Forventet | Verifisert |
|---------|:---------:|:----------:|
| Moduler | **1** | 1× `INSERT` + `ON CONFLICT` |
| Leksjoner | **5** | 5× `INSERT` + `ON CONFLICT` |
| Spørsmål | **40** | 40× `INSERT INTO questions` |
| Alternativer | **160** | 160× `(q_id, 'A'|'B'|'C'|'D', …)` |

### Spørsmål per leksjon

| Leksjon | Forventet | Seed-fil |
|---------|:---------:|:--------:|
| `jording-formaal` | 8 | ✓ |
| `tn-tt-it` | 8 | ✓ |
| `pen-pe-n` | 8 | ✓ |
| `potentialutjevning` | 8 | ✓ |
| `jordingsanlegg` | 8 | ✓ |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `content_version` / `explanation_version` = `1.0.0` | ✅ |
| `metadata.phase` = `2` · `module_slug` scoped DELETE | ✅ |
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 5/5 leksjoner | ✅ |
| Phase 1-spørsmål urørt | ✅ |
| NEK 400-spørsmål urørt | ✅ |
| Pedagogisk review PASS | ✅ [PEDAGOGICAL_REVIEW_JORDING.md](./PEDAGOGICAL_REVIEW_JORDING.md) |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'jording-potentialutjevning';                    -- 1
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id
 WHERE m.slug = 'jording-potentialutjevning';                                              -- 5
SELECT COUNT(*) FROM questions
 WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'jording-potentialutjevning'; -- 40
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id
 WHERE q.metadata->>'module_slug' = 'jording-potentialutjevning';                          -- 160
SELECT COUNT(*) FROM questions
 WHERE metadata->>'module_slug' = 'jording-potentialutjevning'
   AND metadata->'micro_lesson' IS NOT NULL;                                                -- 40
```

---

## Konklusjon

Phase 2 Jording seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner med Phase 1 og NEK 400**, og **`apply_phase2_jording.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
