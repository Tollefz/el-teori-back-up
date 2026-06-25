# El-Teori — Læringssløyfe test (Sprint 5)

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Sprint:** 5 — Active Learning Loop  
**Mål:** Verifiser Modul → Leksjon → Quiz → Resultat → Oppdatert fremgang for alle 25 MVP-leksjoner

---

## Forutsetninger

1. Supabase-migrasjoner er kjørt (`supabase/apply_all.sql` eller tilsvarende).
2. Phase 1 seed er importert — **anbefalt:** kjør én fil i SQL Editor:
   - `supabase/seed/apply_phase1.sql` (25 leksjoner + 100 quiz-spørsmål)
   
   Alternativt, i rekkefølge:
   1. `supabase/seed/dev_content.sql` (hvis ikke allerede via apply_all)
   2. `supabase/seed/phase1_lessons_content.sql`
   3. `supabase/seed/phase1_questions.sql`
   
   Regenerer `apply_phase1.sql`: `npm run seed:phase1`
3. App kjører med gyldig `.env` mot samme Supabase-prosjekt.
4. Testbruker er innlogget.

### Verifiser seed i SQL Editor

```sql
SELECT COUNT(*) AS lessons FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug IN (
  'grunnleggende-elektrisitet', 'sikkerhet', 'fel-forskrifter',
  'maleteknikk', 'installasjon'
);
-- Forventet: 25

SELECT COUNT(*) AS questions FROM public.questions
WHERE metadata->>'phase' = '1';
-- Forventet: 100

SELECT l.slug, COUNT(q.id) AS q_count
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
LEFT JOIN public.questions q ON q.lesson_id = l.id
WHERE m.slug IN (
  'grunnleggende-elektrisitet', 'sikkerhet', 'fel-forskrifter',
  'maleteknikk', 'installasjon'
)
GROUP BY l.slug
HAVING COUNT(q.id) <> 4;
-- Forventet: 0 rader (4 spørsmål per leksjon)
```

---

## Testflyt (happy path)

### 1. Modul

| Steg | Handling | Forventet |
|------|----------|-----------|
| 1.1 | Åpne **Moduler** | 5 MVP-moduler vises |
| 1.2 | Velg f.eks. **Grunnleggende elektrisitet** | Modulside med leksjonsliste (5 leksjoner) |
| 1.3 | Sjekk fremgang før quiz | 0 % eller lav mestring (ny bruker) |

### 2. Leksjon

| Steg | Handling | Forventet |
|------|----------|-----------|
| 2.1 | Trykk **Les →** på første leksjon | Leksjonsside med teori (`content`) |
| 2.2 | Scroll gjennom innhold | Introduksjon, teori, begreper, huskeregler vises |
| 2.3 | Trykk **Start quiz** / tilsvarende | Navigerer til `/quiz/lesson/[lessonId]` |

### 3. Quiz

| Steg | Handling | Forventet |
|------|----------|-----------|
| 3.1 | Quiz laster | 4 spørsmål (Phase 1) |
| 3.2 | Svar på alle spørsmål | Feedback per spørsmål, forklaring vises |
| 3.3 | Fullfør siste spørsmål | **Resultatskjerm** med poeng (X av 4, n %) |

### 4. Resultat

| Steg | Handling | Forventet |
|------|----------|-----------|
| 4.1 | Se oppsummering | Antall riktige, nøyaktighet, gjennomsnittstid |
| 4.2 | Trykk **Ferdig** / tilbake | Returnerer til leksjon/modul |

### 5. Oppdatert fremgang

| Steg | Handling | Forventet |
|------|----------|-----------|
| 5.1 | Gå til modulside igjen | Mestringsgrad (%) har økt |
| 5.2 | Gå til **Dashboard** | Readiness-score oppdatert |
| 5.3 | Sjekk streak | Daglig streak / spørsmål i dag økt |

### 6. Database (valgfritt)

Etter én fullført leksjons-quiz:

```sql
SELECT
  mp.mastery_score,
  mp.questions_seen,
  mp.questions_correct,
  mp.lessons_completed,
  mp.total_lessons,
  mp.metadata->'completed_lesson_ids' AS completed_lessons
FROM public.module_progress mp
JOIN public.modules m ON m.id = mp.module_id
JOIN public.profiles p ON p.id = mp.user_id
WHERE p.email = '<testbruker>'
  AND m.slug = 'grunnleggende-elektrisitet';
```

| Felt | Forventet etter 1 leksjon |
|------|---------------------------|
| `questions_seen` | 4 |
| `questions_correct` | 0–4 (avhengig av svar) |
| `mastery_score` | `questions_correct / questions_seen` |
| `lessons_completed` | 1 |
| `total_lessons` | 5 |
| `completed_lesson_ids` | Array med 1 lesson UUID |

---

## BUG-fix verifikasjon

### BUG-011 — Leksjon fullført telles

| Test | Forventet |
|------|-----------|
| Fullfør leksjons-quiz (4/4 svar sendt) | `lessons_completed` øker med 1 |
| Ta samme leksjons-quiz på nytt | `lessons_completed` **ikke** dobbelt-telt |
| Fullfør alle 5 leksjoner i modul + mestring ≥ 80 % | Modul merkes **Fullført** |

### BUG-002 — Dashboard oppdateres

| Test | Forventet |
|------|-----------|
| Fullfør quiz, gå til Dashboard uten app-restart | Readiness % endret |
| Modul-kort viser oppdatert mestring | Ja |
| «Fortsett læring» peker til relevant modul | Ja |

---

## Repeter for MVP-dekning

Minimum manuell dekning:

| Modul | Leksjoner | Quiz testet |
|-------|-----------|-------------|
| Grunnleggende elektrisitet | 5 | ☐ min. 1 |
| Sikkerhet | 5 | ☐ min. 1 |
| FEL og forskrifter | 5 | ☐ min. 1 |
| Måleteknikk | 5 | ☐ min. 1 |
| Installasjon | 5 | ☐ min. 1 |

**Full dekning (25/25):** Kjør spot-check på 1 leksjon per modul + full gjennomgang av minst én modul (alle 5 leksjoner).

---

## Feilsøking

| Symptom | Sjekk |
|---------|-------|
| «Ingen spørsmål» | Kjør `phase1_questions.sql`; verifiser `lesson_id` |
| Fremgang 0 % etter quiz | RLS på `module_progress`; se `docs/RUNTIME_ERRORS.md` ERR-006 |
| `lessons_completed` står på 0 | Fullfør alle 4 spørsmål; sjekk at quiz er **leksjons-quiz** (ikke modul-øving) |
| Dashboard stale | Pull-to-refresh; verifiser nettverk; sjekk React Query invalidation |

---

## Seed-regenerering (utvikling)

```bash
node scripts/generate_phase1_questions.mjs
```

Output: `supabase/seed/phase1_questions.sql`

---

## Referanser

- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)
- [QUIZ_REVIEW.md](./QUIZ_REVIEW.md)
- [BUG_REPORT.md](./BUG_REPORT.md) — BUG-002, BUG-011
- [supabase/seed/phase1_questions.sql](../supabase/seed/phase1_questions.sql)
