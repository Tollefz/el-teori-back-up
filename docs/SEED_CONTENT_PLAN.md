# El-Teori — Seed-innholdsplan

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Pensum Sprint 1**

---

## Formål

Konkret plan for **hva som skal seed-es** i `supabase/seed/`, uten å generere faktisk innhold i denne sprinten. Dette dokumentet er grunnlaget for innholdsproduksjon i neste sprint.

**Filstruktur (anbefalt):**
```
supabase/seed/
  dev_content.sql          ← eksisterende (utvides)
  phase1_lessons.sql       ← ny (25 leksjoner)
  phase1_questions.sql     ← ny (100 spørsmål)
  phase2_modules.sql       ← ny (10 moduler)
  phase2_lessons.sql       ← ny (75 leksjoner)
  phase2_questions.sql     ← ny (~400 spørsmål)
```

---

## 1. Nåværende tilstand

**Kilde:** `supabase/seed/dev_content.sql`

| Entitet | Antall | Merknad |
|---------|--------|---------|
| `learning_goals` | 1 | «Teoriprøve elektriker» |
| `modules` | 5 | Slugs matcher Phase 1 |
| `lessons` | 3 | Kun modul 1 har leksjoner |
| `questions` | 1 | Kun «Grunnleggende elektrisitet» |
| `question_options` | 4 | 1 spørsmål med 4 alternativer |

**Gap til Phase 1:**
- +22 leksjoner
- +99 spørsmål (+396 alternativer)

---

## 2. Phase 1 — Seed-plan

### 2.1 Oversikt

| Metrikk | Mål |
|---------|-----|
| Moduler | 5 (eksisterende, oppdater metadata) |
| Leksjoner | 25 (5 per modul) |
| Spørsmål | 100 |
| — med `lesson_id` | 80 (4 per leksjon) |
| — uten `lesson_id` | 20 (4 modul-øving per modul) |
| Svaralternativer | 400 (4 per spørsmål) |

### 2.2 `learning_goals` — oppdatering

Eksisterende rad beholdes. Legg til/oppdater `metadata`:

```sql
UPDATE learning_goals
SET metadata = '{
  "udir_plan_code": "ELE03-04",
  "exam_code": "ELE3030",
  "core_elements": ["planlegging", "fagmessig", "energi", "lover"],
  "content_version": "1.0.0",
  "phase": 1
}'::jsonb
WHERE slug = 'teoriprove-elektriker';
```

### 2.3 `modules` — oppdatering

Eksisterende 5 moduler beholdes. Oppdater `exam_weight`, `metadata`:

| Slug | exam_weight | metadata.phase | metadata.theme_number |
|------|-------------|----------------|----------------------|
| `grunnleggende-elektrisitet` | 0.20 | 1 | 1 |
| `sikkerhet` | 0.20 | 1 | 4 |
| `fel-forskrifter` | 0.25 | 1 | 7 |
| `maleteknikk` | 0.15 | 1 | 9 |
| `installasjon` | 0.20 | 1 | 11 |

### 2.4 `lessons` — 25 rader

**M01 — grunnleggende-elektrisitet (5 leksjoner)**

| sort | slug | title | estimated_minutes |
|------|------|-------|-------------------|
| 1 | `elektriske-storrelser` | Elektriske størrelser og enheter | 10 |
| 2 | `ohms-lov` | Ohms lov | 10 |
| 3 | `effekt-energi` | Effekt og energi | 10 |
| 4 | `serie-parallell` | Seriekobling og parallellkobling | 10 |
| 5 | `kretsskjema-grunnlag` | Grunnleggende kretsskjemaer | 10 |

**M02 — sikkerhet (5 leksjoner)**

| sort | slug | title | estimated_minutes |
|------|------|-------|-------------------|
| 1 | `risikovurdering` | Risikovurdering | 10 |
| 2 | `arbeid-ved-spenning` | Arbeid ved spenning vs. spenningsløst | 10 |
| 3 | `internkontroll-hms` | Internkontroll og HMS | 10 |
| 4 | `verneutstyr` | Personlig verneutstyr | 8 |
| 5 | `forstehjelp-strom` | Førstehjelp ved strømgjennomgang | 8 |

**M03 — fel-forskrifter (5 leksjoner)**

| sort | slug | title | estimated_minutes |
|------|------|-------|-------------------|
| 1 | `fel-innledning` | FEL — virkeområde og definisjoner | 12 |
| 2 | `beskyttelse-sjokk` | Beskyttelse mot elektrisk sjokk | 12 |
| 3 | `overstrom-beskyttelse` | Overstrømsbeskyttelse | 10 |
| 4 | `jordfeil-rcd` | Jordfeil og RCD | 10 |
| 5 | `rom-soner-ip` | Rom, soner og IP-grad | 10 |

**M04 — maleteknikk (5 leksjoner)**

| sort | slug | title | estimated_minutes |
|------|------|-------|-------------------|
| 1 | `maleinstrumenter` | Måleinstrumenter og valg | 10 |
| 2 | `male-spenning-strom` | Måling av spenning og strøm | 10 |
| 3 | `isolasjonsmotstand` | Isolasjonsmotstand | 10 |
| 4 | `jordingsmotstand` | Jordingsmotstand | 10 |
| 5 | `sikker-maling` | Sikker måleteknikk | 8 |

**M05 — installasjon (5 leksjoner)**

| sort | slug | title | estimated_minutes |
|------|------|-------|-------------------|
| 1 | `fordelingstavle` | Fordelingstavle og oppbygging | 10 |
| 2 | `inntak-kurser` | Inntak og kurser | 10 |
| 3 | `jording-potential` | Jording og potentialutjevning | 10 |
| 4 | `kabel-dimensjonering` | Kabel og dimensjonering (grunnlag) | 12 |
| 5 | `vern-selektivitet` | Vern og selektivitet (intro) | 10 |

**Per leksjon — obligatoriske felt ved seed:**

```sql
INSERT INTO lessons (
  module_id, slug, title, summary, content,
  estimated_minutes, sort_order, is_active, metadata
) VALUES (
  :module_id,
  :slug,
  :title,
  :summary,           -- 1–2 setninger
  NULL,                -- content fylles i Phase 1c
  :estimated_minutes,
  :sort_order,
  true,
  '{"learning_objectives": [...], "keywords": [...], "review_status": "draft"}'::jsonb
);
```

### 2.5 `questions` — 100 rader

**Anbefalt fordeling:** 80 leksjons-quiz + 20 modul-øving = **100 totalt**

| Type | Antall | Regel |
|------|--------|-------|
| Leksjons-quiz | 80 | 16 per modul (3+3+3+3+4 fordelt på 5 leksjoner) |
| Modul-øving | 20 | 4 spørsmål uten `lesson_id` per modul |

**Per modul (20 spørsmål hver):**

| Modul | L1 | L2 | L3 | L4 | L5 | Modul-øving | Sum |
|-------|----|----|----|----|-----|-------------|-----|
| M01 | 3 | 3 | 3 | 3 | 4 | 4 | 20 |
| M02 | 3 | 3 | 3 | 3 | 4 | 4 | 20 |
| M03 | 3 | 3 | 3 | 3 | 4 | 4 | 20 |
| M04 | 3 | 3 | 3 | 3 | 4 | 4 | 20 |
| M05 | 3 | 3 | 3 | 3 | 4 | 4 | 20 |
| **Sum** | | | | | | | **100** |

**Eksisterende seed:** M01 har 1 leksjon + 1 spørsmål. Ved Phase 1 seed: **re-seed hele modulen** (5 leksjoner, 20 spørsmål) for konsistens.

### 2.6 Vanskelighetsfordeling (Phase 1)

| Difficulty | Antall | % | Bruk |
|------------|--------|---|------|
| 1 | 15 | 15% | Grunnleggende definisjoner |
| 2 | 35 | 35% | Enkle beregninger |
| 3 | 35 | 35% | Standard eksamensnivå |
| 4 | 12 | 12% | Krever kombinasjon |
| 5 | 3 | 3% | Eksamenstrick / edge cases |

### 2.7 SQL-mal for spørsmål

```sql
-- Leksjons-quiz
INSERT INTO questions (module_id, lesson_id, stem, explanation, difficulty, is_active, metadata)
VALUES (
  :module_id,
  :lesson_id,
  :stem,
  :explanation,
  :difficulty,
  true,
  '{"review_status": "draft", "source": "internal"}'::jsonb
)
RETURNING id INTO :question_id;

INSERT INTO question_options (question_id, label, option_text, is_correct, sort_order)
VALUES
  (:question_id, 'A', :option_a, false, 1),
  (:question_id, 'B', :option_b, true,  2),
  (:question_id, 'C', :option_c, false, 3),
  (:question_id, 'D', :option_d, false, 4);

-- Modul-øving (lesson_id = NULL)
INSERT INTO questions (module_id, lesson_id, stem, explanation, difficulty, is_active, metadata)
VALUES (:module_id, NULL, ...);
```

### 2.8 Phase 1 — implementasjonsrekkefølge

| Steg | Oppgave | Estimat | Output |
|------|---------|---------|--------|
| 1 | Oppdater `learning_goals` + `modules` metadata | 1t | SQL patch |
| 2 | Seed 22 nye leksjoner (+ behold/utvid 3 eksisterende) | 2t | `phase1_lessons.sql` |
| 3 | Skriv 80 leksjons-spørsmål (innhold!) | 20–40t | `phase1_questions_lessons.sql` |
| 4 | Skriv 20 modul-øvingsspørsmål | 5t | `phase1_questions_module.sql` |
| 5 | Faglig review | 8t | `review_status: reviewed` |
| 6 | Kjør seed + verifiser i app | 2t | BUG-012 lukket |

**Merk:** Steg 3–5 er innholdsproduksjon — **ikke** Pensum Sprint 1.

---

## 3. Phase 2 — Seed-plan

### 3.1 Oversikt

| Metrikk | Mål | Delta fra Phase 1 |
|---------|-----|-------------------|
| Moduler | 15 | +10 nye |
| Leksjoner | 105+ | +80 |
| Spørsmål | 500+ | +400 |

### 3.2 Nye moduler (10 stk)

| sort | slug | title | exam_weight | leksjoner | spørsmål |
|------|------|-------|-------------|-----------|----------|
| 6 | `vekselstrom-effekt` | Vekselstrøm og effekt | 0.06 | 6 | 30 |
| 7 | `kretsskjemaer-symboler` | Kretsskjemaer og symboler | 0.05 | 5 | 25 |
| 8 | `verneutstyr-forstehjelp` | Verneutstyr og førstehjelp | 0.04 | 4 | 20 |
| 9 | `fel-generelt` | FEL — generelle bestemmelser | 0.07 | 6 | 30 |
| 10 | `nek-400-normer` | NEK 400 og normer | 0.07 | 6 | 30 |
| 11 | `feilsoking-verifikasjon` | Feilsøking og verifikasjon | 0.05 | 5 | 25 |
| 12 | `jording-potentialutjevning` | Jording og potentialutjevning | 0.05 | 5 | 25 |
| 13 | `vern-kabel-dimensjonering` | Vern, kabel og dimensjonering | 0.06 | 6 | 30 |
| 14 | `belysning` | Belysning | 0.05 | 5 | 25 |
| 15 | `varme-ventilasjon` | Varme og ventilasjon | 0.05 | 5 | 25 |

**Phase 2 modul-sum:** exam_weight til sammen med Phase 1 = 1.00 (normaliser ved seed)

Phase 1 weights sum: 0.20+0.20+0.25+0.15+0.20 = 1.00
Phase 2 adds 10 modules with weights totaling 0.53 - need to renormalize all to sum 1.0

For Phase 2 planning, renormalize:
- Phase 1 modules: reduce proportionally OR
- Set Phase 2 total exam_weight to extend beyond 1.0 and normalize in app

**Anbefaling:** Ved Phase 2 seed, renormaliser alle 15 modulers `exam_weight` slik at sum = 1.00.

### 3.3 Leksjonsplan Phase 2 (75 nye → 100 totalt)

| Modul | Slug | Leksjoner | Spørsmål | Leksjons-quiz | Modul-øving |
|-------|------|-----------|----------|---------------|-------------|
| M06 | `vekselstrom-effekt` | 8 | 40 | 32 (4×8) | 8 |
| M07 | `kretsskjemaer-symboler` | 7 | 35 | 28 (4×7) | 7 |
| M08 | `verneutstyr-forstehjelp` | 6 | 30 | 24 (4×6) | 6 |
| M09 | `fel-generelt` | 8 | 40 | 32 (4×8) | 8 |
| M10 | `nek-400-normer` | 8 | 40 | 32 (4×8) | 8 |
| M11 | `feilsoking-verifikasjon` | 7 | 35 | 28 (4×7) | 7 |
| M12 | `jording-potentialutjevning` | 7 | 35 | 28 (4×7) | 7 |
| M13 | `vern-kabel-dimensjonering` | 8 | 40 | 32 (4×8) | 8 |
| M14 | `belysning` | 8 | 40 | 32 (4×8) | 8 |
| M15 | `varme-ventilasjon` | 8 | 40 | 32 (4×8) | 8 |
| **Sum nye** | | **75** | **375** | **300** | **75** |

**Phase 2 totalt (inkl. Phase 1):**

| Metrikk | Phase 1 | + Phase 2 | Sum |
|---------|---------|-----------|-----|
| Moduler | 5 | 10 | **15** |
| Leksjoner | 25 | 75 | **100** |
| Spørsmål | 100 | 400 | **500** |

### 3.4 `exam_weight` — renormalisering ved Phase 2

Phase 1-moduler beholder relative vekter, men alle 15 normaliseres til sum = 1.00:

| Slug | Rå vekt | Normalisert (÷1.53) |
|------|---------|---------------------|
| `grunnleggende-elektrisitet` | 0.20 | 0.13 |
| `sikkerhet` | 0.20 | 0.13 |
| `fel-forskrifter` | 0.25 | 0.16 |
| `maleteknikk` | 0.15 | 0.10 |
| `installasjon` | 0.20 | 0.13 |
| `vekselstrom-effekt` | 0.06 | 0.04 |
| `kretsskjemaer-symboler` | 0.05 | 0.03 |
| `verneutstyr-forstehjelp` | 0.04 | 0.03 |
| `fel-generelt` | 0.07 | 0.05 |
| `nek-400-normer` | 0.07 | 0.05 |
| `feilsoking-verifikasjon` | 0.05 | 0.03 |
| `jording-potentialutjevning` | 0.05 | 0.03 |
| `vern-kabel-dimensjonering` | 0.06 | 0.04 |
| `belysning` | 0.05 | 0.03 |
| `varme-ventilasjon` | 0.05 | 0.03 |
| **Sum** | 1.53 | **1.00** |

### 3.5 Phase 2 — implementasjonsrekkefølge

| Steg | Oppgave | Estimat | Output |
|------|---------|---------|--------|
| 1 | Seed 10 nye moduler | 2t | `phase2_modules.sql` |
| 2 | Seed 75 nye leksjoner | 4t | `phase2_lessons.sql` |
| 3 | Skriv 300 leksjons-spørsmål | 60–80t | `phase2_questions_lessons.sql` |
| 4 | Skriv 75 modul-øvingsspørsmål | 15t | `phase2_questions_module.sql` |
| 5 | Faglig review | 20t | Alle `review_status: reviewed` |
| 6 | Renormaliser exam_weight + verifiser | 2t | Oppdatert seed |

---

## 4. Phase 3 — utvidelse (planlagt, ikke seed nå)

| Modul | Slug | Leksjoner | Spørsmål |
|-------|------|-----------|----------|
| M16 | `motor-styring` | 6 | 30 |
| M17 | `ekom-datanettverk` | 5 | 25 |
| M18 | `brannalarm-sikkerhet` | 4 | 20 |
| M19 | `energieffektivisering` | 5 | 25 |
| M20 | `dokumentasjon-fdv` | 4 | 20 |

**Full pensum:** 20 moduler · 124 leksjoner · 620 spørsmål

---

## 5. Seed-validering

Kjør etter hver seed-fase:

```sql
-- Antall per entitet
SELECT 'learning_goals' AS t, COUNT(*) FROM learning_goals
UNION ALL SELECT 'modules', COUNT(*) FROM modules
UNION ALL SELECT 'lessons', COUNT(*) FROM lessons
UNION ALL SELECT 'questions', COUNT(*) FROM questions
UNION ALL SELECT 'question_options', COUNT(*) FROM question_options;

-- Spørsmål uten lesson_id (modul-øving)
SELECT m.slug, COUNT(q.id)
FROM modules m
LEFT JOIN questions q ON q.module_id = m.id AND q.lesson_id IS NULL
GROUP BY m.slug ORDER BY m.sort_order;

-- Validering: lesson_id tilhører riktig modul
SELECT q.id FROM questions q
JOIN lessons l ON l.id = q.lesson_id
WHERE q.module_id != l.module_id;
-- Forventet: 0 rader

-- Validering: nøyaktig 1 riktig svar per spørsmål
SELECT question_id, COUNT(*) FILTER (WHERE is_correct) AS correct_count
FROM question_options
GROUP BY question_id
HAVING COUNT(*) FILTER (WHERE is_correct) != 1;
-- Forventet: 0 rader
```

**Forventet etter Phase 1:**

| Entitet | Antall |
|---------|--------|
| learning_goals | 1 |
| modules | 5 |
| lessons | 25 |
| questions | 100 |
| question_options | 400 |

**Forventet etter Phase 2:**

| Entitet | Antall |
|---------|--------|
| modules | 15 |
| lessons | 100 |
| questions | 500 |
| question_options | 2000 |

---

## 6. Idempotens og migrering

**Anbefalt mønster for seed-filer:**

```sql
-- Upsert modul
INSERT INTO modules (learning_goal_id, slug, title, ...)
VALUES (...)
ON CONFLICT (learning_goal_id, slug) DO UPDATE SET
  title = EXCLUDED.title,
  description = EXCLUDED.description,
  exam_weight = EXCLUDED.exam_weight,
  metadata = EXCLUDED.metadata;

-- Leksjoner: slett og re-insert per modul (dev only)
DELETE FROM lessons WHERE module_id = :module_id;
INSERT INTO lessons (...) VALUES (...);

-- Spørsmål: bruk stabile slug i metadata for upsert
-- questions har ingen slug — bruk metadata->>'seed_key'
```

**Dev vs. prod:**
- Dev: full re-seed OK (`apply_all.sql`)
- Prod: kun nye rader via migrasjon/versjonert seed — aldri `DELETE` uten backup

---

## 7. Hva gjøres IKKE i Pensum Sprint 1

- ❌ Generere faktiske spørsmålstekster
- ❌ Skrive leksjonsteori (`content`)
- ❌ Endre database-schema
- ❌ Implementere leksjonsside eller nye app-features
- ❌ Kjøre seed mot produksjon

---

## Referanser

- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md)
- [CONTENT_ROADMAP.md](./CONTENT_ROADMAP.md)
- Eksisterende seed: `supabase/seed/dev_content.sql`
- Schema: `supabase/migrations/20250614000000_initial_schema.sql`

Retter tallene i seed-planen slik at Phase 2-målene (100+ leksjoner, 500+ spørsmål) stemmer.

StrReplace