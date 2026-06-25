# Phase 2 NEK 400 — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_nek400_lessons_content.sql`
- `supabase/seed/phase2_nek400_questions.sql`
- `supabase/seed/phase2_nek400_explanations_v1.sql`
- `supabase/seed/apply_phase2_nek400.sql`

**Referanse:** Phase 1 seed (`phase1_lessons_content.sql`, `phase1_questions.sql`, `dev_content.sql`)

---

## Status

# SAFE TO IMPORT

Alle 7 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | Ingen `lesson_slug`-kollisjoner mot Phase 1 | **PASS** | 0 overlapp på tvers av 6 P2- og 25 P1-leksjoner |
| 2 | Ingen `seed_key`-kollisjoner mot eksisterende seed | **PASS** | 0 overlapp mot 100 Phase 1-nøkler |
| 3 | `lesson_id`-oppslag → nøyaktig én rad | **PASS** | `module_id + slug` + `UNIQUE(module_id, slug)` |
| 4 | `module_id`-oppslag → nøyaktig én rad | **PASS** | Én rad i standard miljø (se merknad) |
| 5 | Explanation UPDATEs matcher spørsmål | **PASS** | 40/40 `seed_key` parvis identiske |
| 6 | `apply_phase2_nek400.sql` rekkefølge | **PASS** | PART 1 → PART 2 → PART 3 |
| 7 | Forventet antall etter import | **PASS** | 1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer |

---

## 1. Lesson slug-kollisjoner mot Phase 1

### Metode

Ekstraherte alle leksjon-slugs fra Phase 2 `INSERT INTO lessons` og sammenlignet med Phase 1 `phase1_lessons_content.sql` (25 leksjoner) og `dev_content.sql` (legacy: `intro`, `ohms-lov`, `ppe`).

### Phase 2 leksjoner (modul `nek-400-normer`)

| slug | sort |
|------|:----:|
| `fel-nek-forhold` | 1 |
| `nek-struktur` | 2 |
| `normkrav-praksis` | 3 |
| `tabelloppslag-iz` | 4 |
| `forlegning-faktorer` | 5 |
| `nek-eksamen` | 6 |

### Resultat

**0 kollisjoner.** Ingen Phase 2 slug finnes i Phase 1-moduler.

Modul-slug `nek-400-normer` finnes heller ikke i Phase 1 (`dev_content.sql` har kun 5 moduler).

**Skema-notat:** `lessons` har `UNIQUE (module_id, slug)`. Identisk slug i *ulike* moduler er tillatt og ikke et problem her — Phase 2 bruker unike slugs uansett.

---

## 2. Question `seed_key`-kollisjoner mot eksisterende database

### Namespace

| Kilde | Mønster | Antall |
|-------|---------|:------:|
| Phase 1 | `{module}/{lesson}/q{n}` (f.eks. `grunnleggende-elektrisitet/elektriske-storrelser/q1`) | 100 |
| Phase 2 NEK 400 | `nek-400-normer/{lesson}/N{nn}` (f.eks. `nek-400-normer/fel-nek-forhold/N01`) | 40 |

### Resultat

- **40 unike** `seed_key` i `phase2_nek400_questions.sql`
- **0 duplikater** internt i Phase 2
- **0 overlapp** med Phase 1 `seed_key`-sett
- `dev_content.sql` bruker **ingen** `seed_key` i metadata

**Idempotens:** `DELETE FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'nek-400-normer'` før INSERT — påvirker ikke Phase 1 (`phase = '1'`).

---

## 3. Lesson_id-oppslag — nøyaktig én rad

### Mønster (40× i questions.sql)

```sql
SELECT id INTO les_id
FROM public.lessons
WHERE module_id = mod_id AND slug = '{lesson_slug}';
```

### Analyse

| Scenario | Rader | Oppførsel |
|----------|:-----:|-----------|
| Leksjon finnes | **1** | `les_id` satt korrekt |
| Leksjon mangler | **0** | `RAISE EXCEPTION 'Lesson not found: …'` |
| Flere rader | **>1** | **Umulig** — `UNIQUE (module_id, slug)` i schema |

Preflight-blokk (før INSERT) verifiserer at alle 6 leksjoner finnes under `nek-400-normer`.

**Konklusjon:** Oppslag returnerer nøyaktig én rad når importen lykkes.

---

## 4. Module_id-oppslag — nøyaktig én rad

### Mønster (40× i questions.sql + 1× i lessons.sql)

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';
```

### Analyse

| Scenario | Rader | Oppførsel |
|----------|:-----:|-----------|
| Modul finnes (standard miljø) | **1** | `mod_id` satt korrekt |
| Modul mangler | **0** | `RAISE EXCEPTION 'Module not found: …'` |
| Flere rader | **>1** | Teoretisk mulig hvis samme `slug` finnes under *ulike* `learning_goal_id` (`UNIQUE (learning_goal_id, slug)` tillater dette) |

**Merknad (ikke blokkerende):** Slug-oppslag uten `learning_goal_id`-filter følger **samme mønster som Phase 1**. I standard oppsett med én `learning_goal` (`teoriprove-elektriker`) returneres **nøyaktig én rad**. `phase2_nek400_lessons_content.sql` kobler modulen eksplisitt til denne learning goal.

---

## 5. Explanation UPDATEs matcher eksisterende spørsmål

### Metode

Parvis sammenligning av `seed_key` i:

- `phase2_nek400_questions.sql` (INSERT metadata)
- `phase2_nek400_explanations_v1.sql` (`WHERE metadata->>'seed_key' = '…'`)

### Resultat

| Metrikk | Verdi |
|---------|:-----:|
| INSERT `seed_key` | 40 |
| UPDATE `seed_key` | 40 |
| Mangler i UPDATE | 0 |
| Ekstra i UPDATE | 0 |
| Duplikater i UPDATE | 0 |

Alle UPDATEs bruker `seed_key` som ble satt ved INSERT — ikke `stem`-matching (mer robust).

**Runtime-sikkerhet:** Hvis `questions.sql` ikke er kjørt først, gir hver UPDATE `RAISE WARNING` og `total_updated <> 40` advarsel — import feiler ikke hardt, men verifikasjonsspørringer avdekker det.

**Rekkefølgekrav:** Explanations må kjøres **etter** questions (oppfylt i `apply_phase2_nek400.sql`).

---

## 6. apply_phase2_nek400.sql — kjøre-rekkefølge

### Struktur

| Del | Linje (ca.) | Innhold |
|-----|:-----------:|---------|
| **PART 1** | 11 | `phase2_nek400_lessons_content.sql` — modul + 6 leksjoner |
| **PART 2** | 750 | `phase2_nek400_questions.sql` — preflight + 40 spørsmål |
| **PART 3** | 1863 | `phase2_nek400_explanations_v1.sql` — 40 mikroleksjoner |

**Rekkefølge:** PART 1 < PART 2 < PART 3 — **bekreftet**.

### Avhengigheter

```
learning_goal (dev_content)
    └── PART 1: module nek-400-normer + 6 lessons
            └── PART 2: preflight → DELETE phase-2 → INSERT 40 questions
                    └── PART 3: UPDATE 40 explanations by seed_key
```

`apply_phase2_nek400.sql` er ren konkatenasjon av de tre kildefilene — ingen rekkefølge-inversjon.

---

## 7. Forventet resultat etter import

| Entitet | Forventet | Verifisert i SQL |
|---------|:---------:|:----------------:|
| Moduler | **1** | 1× `INSERT INTO modules` + `ON CONFLICT` |
| Leksjoner | **6** | 6× `INSERT INTO lessons` + `ON CONFLICT` |
| Spørsmål | **40** | 40× `INSERT INTO questions` |
| Alternativer | **160** | 160× `(q_id, 'A'|'B'|'C'|'D', …)` rader |

### Spørsmål per leksjon

| Leksjon | Forventet | Seed-fil |
|---------|:---------:|:--------:|
| `fel-nek-forhold` | 6 | ✓ |
| `nek-struktur` | 6 | ✓ |
| `normkrav-praksis` | 6 | ✓ |
| `tabelloppslag-iz` | 8 | ✓ |
| `forlegning-faktorer` | 8 | ✓ |
| `nek-eksamen` | 6 | ✓ |

Innebygde verifikasjonsspørringer på slutten av hver fil matcher forventningene over.

---

## Tilleggskontroller (informative)

| Sjekk | Resultat |
|-------|----------|
| `content_version` / `explanation_version` = `1.0.0` | ✓ konsistent i alle 40 spørsmål |
| `metadata.phase` = `2` på alle P2-spørsmål | ✓ |
| `ON CONFLICT` på modul og leksjoner (idempotent re-run) | ✓ |
| Preflight i questions.sql | ✓ 6/6 leksjoner |
| Phase 1-spørsmål urørt av P2 DELETE | ✓ (`phase = '1'`) |
| `learning_goal` = `teoriprove-elektriker` i lessons.sql | ✓ |

---

## Anbefalt import (uendret)

```
supabase/apply_all.sql          → schema + Phase 1 moduler
supabase/seed/apply_phase1.sql  → MVP-1 (valgfritt men anbefalt)
supabase/seed/apply_phase2_nek400.sql  → NEK 400
```

### Post-import verifikasjon (kjør i Supabase)

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'nek-400-normer';                    -- 1
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id
 WHERE m.slug = 'nek-400-normer';                                              -- 6
SELECT COUNT(*) FROM questions
 WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'nek-400-normer'; -- 40
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id
 WHERE q.metadata->>'module_slug' = 'nek-400-normer';                          -- 160
SELECT COUNT(*) FROM questions
 WHERE metadata->>'module_slug' = 'nek-400-normer'
   AND metadata->'micro_lesson' IS NOT NULL;                                    -- 40
```

---

## Konklusjon

Phase 2 NEK 400 seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner med Phase 1**, og **`apply_phase2_nek400.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
