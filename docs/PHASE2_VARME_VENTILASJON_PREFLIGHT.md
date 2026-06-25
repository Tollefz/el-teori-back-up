# Phase 2 Varme og ventilasjon — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_varme_ventilasjon_lessons_content.sql`
- `supabase/seed/phase2_varme_ventilasjon_questions.sql`
- `supabase/seed/phase2_varme_ventilasjon_explanations_v1.sql`
- `supabase/seed/apply_phase2_varme_ventilasjon.sql`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern, Måling, Kretsskjema, Vekselstrøm, FEL, Verneutstyr, Belysning · [PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md](./PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md) · [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md)

---

## Status

# SAFE TO IMPORT

Alle 8 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | lesson_slug-kollisjoner | **PASS** | 0 overlapp mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning · 6 unike P2-slugs |
| 2 | seed_key-kollisjoner | **PASS** | 20 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning |
| 3 | lesson_id-oppslag | **PASS** | 20/20 med module_id + slug · UNIQUE(module_id, slug) i schema |
| 4 | module_id-oppslag | **PASS** | 20/20 oppslag · modul slug = varme-ventilasjon · sort_order = 15 |
| 5 | explanation UPDATE-match | **PASS** | INSERT 20 = UPDATE 20 · 0 mangler · 0 ekstra |
| 6 | apply-rekkefølge | **PASS** | PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. 624/40305/75094 |
| 7 | forventede antall | **PASS** | 1 modul · 6 leksjoner · 20 spørsmål · 80 alternativer · 3+5+3+4+3+2 per leksjon |
| 8 | versjonsmetadata | **PASS** | content_version=1.0.2 · explanation_version=2.0.0 i lessons + questions + explanations |

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul `varme-ventilasjon`)

| slug | sort |
|------|:----:|
| `varmeprinsipper` | 1 |
| `elektrisk-oppvarming` | 2 |
| `ventilasjon-grunnlag` | 3 |
| `styring-og-regulering` | 4 |
| `feilsoking-varme-ventilasjon` | 5 |
| `eksamen-feil-varme` | 6 |

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Varme og ventilasjon P2 | `varme-ventilasjon` | **15** |
| Belysning | `belysning` | 14 |
| Verneutstyr | `verneutstyr-forstehjelp` | 13 |
| FEL generelt | `fel-generelt` | 12 |
| Vekselstrøm | `vekselstrom-effekt` | 11 |
| Kretsskjema | `kretsskjemaer-symboler` | 10 |
| Måling | `maaling-feilsoking` | 9 |
| Vern | `vern-selektivitet` | 8 |
| Jording | `jording-potentialutjevning` | 7 |
| NEK 400 | `nek-400-normer` | 6 |

**Resultat:** **0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `grunnleggende-elektrisitet/effekt-energi` (watt, kWh intro) | `varmeprinsipper` (varmeoverføring) | **Forskjellig modul** — P1 enheter vs. P2 varmefysikk |
| `installasjon/inntak-kurser` (ovn som last intro) | 6 dypere leksjoner under `varme-ventilasjon` | **Utvidelse, ikke duplikat** |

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
| Belysning | `belysning/{lesson}/BL{nn}` | 40 |
| **Varme og ventilasjon** | `varme-ventilasjon/{lesson}/VV{nn}` | 20 |

**Idempotens:** `DELETE FROM questions WHERE phase = '2' AND module_slug = 'varme-ventilasjon'`

---

## 3–4. Oppslag module_id / lesson_id

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';
SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = '{lesson_slug}';
```

Preflight verifiserer alle **6** leksjoner før INSERT.

---

## 5. Explanation UPDATEs

| Metrikk | Verdi |
|---------|:-----:|
| INSERT seed_key | **20** |
| UPDATE seed_key | **20** |
| Mangler | **0** |
| Ekstra | **0** |
| content_version / explanation_version | **1.0.2 / 2.0.0** |

---

## 6. apply_phase2_varme_ventilasjon.sql rekkefølge

| Del | Innhold |
|-----|---------|
| **PART 1** | Module + 6 leksjoner |
| **PART 2** | Preflight + 20 spørsmål |
| **PART 3** | 20 mikroleksjoner |

---

## 7. Forventet resultat etter import

| Entitet | Forventet |
|---------|:---------:|
| Moduler | **1** |
| Leksjoner | **6** |
| Spørsmål | **20** |
| Alternativer | **80** |
| Mikroleksjoner | **20** |

### Spørsmål per leksjon

| Leksjon | Forventet | Seed-fil | OK |
|---------|:---------:|:--------:|:--:|
| `varmeprinsipper` | 3 | 3 | ✓ |
| `elektrisk-oppvarming` | 5 | 5 | ✓ |
| `ventilasjon-grunnlag` | 3 | 3 | ✓ |
| `styring-og-regulering` | 4 | 4 | ✓ |
| `feilsoking-varme-ventilasjon` | 3 | 3 | ✓ |
| `eksamen-feil-varme` | 2 | 2 | ✓ |

---

## 8. Versjonsmetadata

| Felt | Verdi | Filer |
|------|-------|-------|
| `content_version` | **1.0.2** | theory + quiz + lessons + questions + explanations |
| `explanation_version` | **2.0.0** | questions + explanations |
| Kilde teori | THEORY_VARME_VENTILASJON_PHASE2.md v1.0.2 | lessons |
| Kilde quiz | QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md | questions |
| Kilde forklaringer | QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md | explanations |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning urørt av DELETE | ✅ |
| Pedagogisk review PASS | ✅ |
| Faglig quiz-review IMPORTKLAR | ✅ |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'varme-ventilasjon';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = 'varme-ventilasjon';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'varme-ventilasjon';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = 'varme-ventilasjon';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = 'varme-ventilasjon' AND metadata->'micro_lesson' IS NOT NULL;
```

---

## Konklusjon

Phase 2 Varme og ventilasjon seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **`apply_phase2_varme_ventilasjon.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
