# Phase 2 Kretsskjemaer — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_kretsskjema_lessons_content.sql`
- `supabase/seed/phase2_kretsskjema_questions.sql`
- `supabase/seed/phase2_kretsskjema_explanations_v1.sql`
- `supabase/seed/apply_phase2_kretsskjema.sql`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern, Måling · [PEDAGOGICAL_REVIEW_KRETSSKJEMA.md](./PEDAGOGICAL_REVIEW_KRETSSKJEMA.md) · [QUIZ_EXPLANATIONS_KRETSSKJEMA_V1.md](./QUIZ_EXPLANATIONS_KRETSSKJEMA_V1.md)

---

## Status

# SAFE TO IMPORT

Alle 8 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | lesson_slug-kollisjoner | **PASS** | 0 overlapp mot Phase 1/NEK/Jording/Vern/Måling · 6 unike P2-slugs |
| 2 | seed_key-kollisjoner | **PASS** | 40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern/Måling |
| 3 | lesson_id-oppslag | **PASS** | 40/40 med module_id + slug · UNIQUE(module_id, slug) i schema |
| 4 | module_id-oppslag | **PASS** | 40/40 oppslag · modul slug = kretsskjemaer-symboler · sort_order = 10 |
| 5 | explanation UPDATE-match | **PASS** | INSERT 40 = UPDATE 40 · 0 mangler · 0 ekstra |
| 6 | apply-rekkefølge | **PASS** | PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. 591/45142/114830 |
| 7 | forventede antall | **PASS** | 1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon |
| 8 | versjonsmetadata | **PASS** | content_version=1.0.1 · explanation_version=1.0.0 i lessons + questions + explanations |

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul `kretsskjemaer-symboler`)

| slug | sort |
|------|:----:|
| `enlinjeskjema` | 1 |
| `kursfortegnelse-dokumentasjon` | 2 |
| `elektriske-symboler` | 3 |
| `styrestromsskjema` | 4 |
| `feilsoking-skjema` | 5 |
| `tegning-eksamen` | 6 |

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Kretsskjema P2 | `kretsskjemaer-symboler` | **10** |
| NEK 400 | `nek-400-normer` | 6 |
| Jording | `jording-potentialutjevning` | 7 |
| Vern | `vern-selektivitet` | 8 |
| Måling | `maaling-feilsoking` | 9 |

**Resultat:** **0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern/Måling.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `grunnleggende-elektrisitet/kretsskjema-grunnlag` | 6 dypere leksjoner under `kretsskjemaer-symboler` | **Forskjellig modul og slug** — utvidelse, ikke duplikat |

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
| **Kretsskjema** | `kretsskjemaer-symboler/{lesson}/K{nn}` | 40 |

**Idempotens:** `DELETE FROM questions WHERE phase = '2' AND module_slug = 'kretsskjemaer-symboler'`

---

## 3–4. Oppslag module_id / lesson_id

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';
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

## 6. apply_phase2_kretsskjema.sql rekkefølge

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
| `enlinjeskjema` | 7 | 7 | ✓ |
| `kursfortegnelse-dokumentasjon` | 7 | 7 | ✓ |
| `elektriske-symboler` | 7 | 7 | ✓ |
| `styrestromsskjema` | 7 | 7 | ✓ |
| `feilsoking-skjema` | 6 | 6 | ✓ |
| `tegning-eksamen` | 6 | 6 | ✓ |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern/Måling urørt av DELETE | ✅ |
| Pedagogisk review PASS | ✅ |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'kretsskjemaer-symboler';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = 'kretsskjemaer-symboler';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'kretsskjemaer-symboler';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = 'kretsskjemaer-symboler';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = 'kretsskjemaer-symboler' AND metadata->'micro_lesson' IS NOT NULL;
```

---

## Konklusjon

Phase 2 Kretsskjema seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **`apply_phase2_kretsskjema.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
