# Phase 2 Måling og feilsøking — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_maaling_lessons_content.sql`
- `supabase/seed/phase2_maaling_questions.sql`
- `supabase/seed/phase2_maaling_explanations_v1.sql`
- `supabase/seed/apply_phase2_maaling.sql`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern · [PEDAGOGICAL_REVIEW_MAALING_v2.md](./PEDAGOGICAL_REVIEW_MAALING_v2.md) · [QUIZ_EXPLANATIONS_MAALING_V2.md](./QUIZ_EXPLANATIONS_MAALING_V2.md)

---

## Status

# SAFE TO IMPORT

Alle 8 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | lesson_slug-kollisjoner | **PASS** | 0 overlapp mot Phase 1/NEK/Jording/Vern · 6 unike P2-slugs |
| 2 | seed_key-kollisjoner | **PASS** | 40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern |
| 3 | lesson_id-oppslag | **PASS** | 40/40 med module_id + slug · UNIQUE(module_id, slug) i schema |
| 4 | module_id-oppslag | **PASS** | 40/40 oppslag · modul slug = maaling-feilsoking · sort_order = 9 |
| 5 | explanation UPDATE-match | **PASS** | INSERT 40 = UPDATE 40 · 0 mangler · 0 ekstra |
| 6 | apply-rekkefølge | **PASS** | PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. 570/42363/110270 |
| 7 | forventede antall | **PASS** | 1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon |
| 8 | versjonsmetadata | **PASS** | content_version=1.0.1 · explanation_version=2.0.0 i questions + explanations |

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul `maaling-feilsoking`)

| slug | sort |
|------|:----:|
| `multimeter-u-i-r` | 1 |
| `stromtang-belastning` | 2 |
| `kontinuitet-pe` | 3 |
| `isolasjon-feilsoking` | 4 |
| `systematisk-feilsoking` | 5 |
| `malefeil-eksamen` | 6 |

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Måling P2 | `maaling-feilsoking` | **9** |
| NEK 400 | `nek-400-normer` | 6 |
| Jording | `jording-potentialutjevning` | 7 |
| Vern | `vern-selektivitet` | 8 |

**Resultat:** **0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `maleteknikk/maleinstrumenter` m.fl. | 6 dypere leksjoner under `maaling-feilsoking` | **Forskjellig modul og slug** — utvidelse, ikke duplikat |

---

## 2. Question seed_key-kollisjoner

### Namespace

| Kilde | Mønster | Antall |
|-------|---------|:------:|
| Phase 1 | `{module}/{lesson}/q{n}` | 100 |
| NEK 400 | `nek-400-normer/{lesson}/N{nn}` | 40 |
| Jording | `jording-potentialutjevning/{lesson}/J{nn}` | 40 |
| Vern | `vern-selektivitet/{lesson}/V{nn}` | 40 |
| **Måling** | `maaling-feilsoking/{lesson}/M{nn}` | 40 |

**Idempotens:** `DELETE FROM questions WHERE phase = '2' AND module_slug = 'maaling-feilsoking'`

---

## 3–4. Oppslag module_id / lesson_id

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'maaling-feilsoking';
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

## 6. apply_phase2_maaling.sql rekkefølge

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
| `multimeter-u-i-r` | 7 | 7 | ✓ |
| `stromtang-belastning` | 7 | 7 | ✓ |
| `kontinuitet-pe` | 7 | 7 | ✓ |
| `isolasjon-feilsoking` | 7 | 7 | ✓ |
| `systematisk-feilsoking` | 6 | 6 | ✓ |
| `malefeil-eksamen` | 6 | 6 | ✓ |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern urørt av DELETE | ✅ |
| Pedagogisk review PASS | ✅ |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'maaling-feilsoking';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = 'maaling-feilsoking';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'maaling-feilsoking';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = 'maaling-feilsoking';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = 'maaling-feilsoking' AND metadata->'micro_lesson' IS NOT NULL;
```

---

## Konklusjon

Phase 2 Måling seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **`apply_phase2_maaling.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
