# Phase 2 Vern — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- `supabase/seed/phase2_vern_lessons_content.sql`
- `supabase/seed/phase2_vern_questions.sql`
- `supabase/seed/phase2_vern_explanations_v1.sql`
- `supabase/seed/apply_phase2_vern.sql`

**Referanse:** Phase 1 seed, NEK 400, Jording · [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md) · [QUIZ_EXPLANATIONS_VERN_V2.md](./QUIZ_EXPLANATIONS_VERN_V2.md)

---

## Status

# SAFE TO IMPORT

Alle 7 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet.

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | lesson_slug-kollisjoner | **PASS** | 0 overlapp mot Phase 1/NEK/Jording · 6 unike P2-slugs |
| 2 | seed_key-kollisjoner | **PASS** | 40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording |
| 3 | lesson_id-oppslag | **PASS** | 40/40 med module_id + slug · UNIQUE(module_id, slug) i schema |
| 4 | module_id-oppslag | **PASS** | 40/40 oppslag · modul slug = vern-selektivitet · sort_order = 8 |
| 5 | explanation UPDATE-match | **PASS** | INSERT 40 = UPDATE 40 · 0 mangler · 0 ekstra |
| 6 | apply-rekkefølge | **PASS** | PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. 556/35616/99372 |
| 7 | forventede antall | **PASS** | 1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon |

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul `vern-selektivitet`)

| slug | sort |
|------|:----:|
| `vern-typer` | 1 |
| `vern-koordinering` | 2 |
| `selektivitet-grunnlag` | 3 |
| `selektivitet-rcd` | 4 |
| `hoved-gruppe` | 5 |
| `vern-feil` | 6 |

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Vern P2 | `vern-selektivitet` | **8** |
| NEK 400 | `nek-400-normer` | 6 |
| Jording | `jording-potentialutjevning` | 7 |

**Resultat:** **0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording.

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| `installasjon/vern-selektivitet` (intro) | 6 dypere leksjoner under `vern-selektivitet` | **Forskjellig modul og slug** — utvidelse, ikke duplikat |

---

## 2. Question seed_key-kollisjoner

### Namespace

| Kilde | Mønster | Antall |
|-------|---------|:------:|
| Phase 1 | `{module}/{lesson}/q{n}` | 100 |
| NEK 400 | `nek-400-normer/{lesson}/N{nn}` | 40 |
| Jording | `jording-potentialutjevning/{lesson}/J{nn}` | 40 |
| **Vern** | `vern-selektivitet/{lesson}/V{nn}` | 40 |

**Idempotens:** `DELETE FROM questions WHERE phase = '2' AND module_slug = 'vern-selektivitet'`

---

## 3–4. Oppslag module_id / lesson_id

```sql
SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';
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
| content_version / explanation_version | **1.0.0** |

---

## 6. apply_phase2_vern.sql rekkefølge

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
| `vern-typer` | 7 | 7 | ✓ |
| `vern-koordinering` | 7 | 7 | ✓ |
| `selektivitet-grunnlag` | 7 | 7 | ✓ |
| `selektivitet-rcd` | 7 | 7 | ✓ |
| `hoved-gruppe` | 6 | 6 | ✓ |
| `vern-feil` | 6 | 6 | ✓ |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| `ON CONFLICT` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording urørt av DELETE | ✅ |
| Pedagogisk review PASS (V2) | ✅ |

---

## Post-import verifikasjon

```sql
SELECT COUNT(*) FROM modules WHERE slug = 'vern-selektivitet';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = 'vern-selektivitet';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = 'vern-selektivitet';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = 'vern-selektivitet';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = 'vern-selektivitet' AND metadata->'micro_lesson' IS NOT NULL;
```

---

## Konklusjon

Phase 2 Vern seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **`apply_phase2_vern.sql` kjører i korrekt rekkefølge**.

**Status = SAFE TO IMPORT**
