# Seed import — Phase 1 diagnostikk

**Feil:** `Lesson not found: grunnleggende-elektrisitet/elektriske-storrelser`  
**Årsak:** `phase1_questions.sql` ble kjørt uten at `phase1_lessons_content.sql` hadde kjørt først.

---

## Rotårsak

| Hypotese | Status |
|----------|--------|
| `phase1_lessons_content.sql` ikke kjørt | **Ja — mest sannsynlig** |
| Feil slug-navn i questions vs lessons | **Nei** — slugs matcher når lessons finnes |
| Feil module slug | **Nei** |
| Lessons slettet av legacy-cleanup | **Delvis** — cleanup sletter kun `intro` og `ppe`; den skaper ikke `elektriske-storrelser` |

`apply_all.sql` (PART 3) inkluderer bare `dev_content.sql`, som oppretter **3 legacy-leksjoner**:

| module_slug | lesson_slug (dev_content) |
|-------------|---------------------------|
| grunnleggende-elektrisitet | intro, ohms-lov |
| sikkerhet | ppe |

`phase1_questions.sql` forventer **25 leksjoner** fra `phase1_lessons_content.sql`:

| module_slug | lesson_slugs |
|-------------|--------------|
| grunnleggende-elektrisitet | elektriske-storrelser, ohms-lov, effekt-energi, serie-parallell, kretsskjema-grunnlag |
| sikkerhet | risikovurdering, arbeid-ved-spenning, internkontroll-hms, verneutstyr, forstehjelp-strom |
| fel-forskrifter | fel-innledning, beskyttelse-sjokk, overstrom-beskyttelse, jordfeil-rcd, rom-soner-ip |
| maleteknikk | maleinstrumenter, male-spenning-strom, isolasjonsmotstand, jordingsmotstand, sikker-maling |
| installasjon | fordelingstavle, inntak-kurser, jording-potential, kabel-dimensjonering, vern-selektivitet |

Etter kun `apply_all.sql` finnes `elektriske-storrelser` **ikke** — derfor feiler importen på første spørsmål.

---

## Verifiser databasen

```sql
SELECT m.slug AS module_slug,
       l.slug AS lesson_slug
FROM lessons l
JOIN modules m ON m.id = l.module_id
ORDER BY m.sort_order, l.sort_order;
```

**Forventet etter Phase 1:** 25 rader (5 per modul).  
**Typisk etter kun apply_all:** 3 rader (`intro`, `ohms-lov`, `ppe`).

```sql
SELECT COUNT(*) AS phase1_lessons
FROM lessons l
JOIN modules m ON m.id = l.module_id
WHERE m.slug IN (
  'grunnleggende-elektrisitet', 'sikkerhet', 'fel-forskrifter',
  'maleteknikk', 'installasjon'
);
-- Forventet: 25
```

---

## Fix — kjør seed i riktig rekkefølge

### Anbefalt (én fil)

I Supabase SQL Editor, etter `apply_all.sql`:

```
supabase/seed/apply_phase1.sql
```

### Alternativ (to filer)

1. `supabase/seed/phase1_lessons_content.sql`
2. `supabase/seed/phase1_questions.sql`

`phase1_questions.sql` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende `module/lesson` i stedet for cryptic insert-feil.

Regenerer kombinert fil lokalt:

```bash
npm run seed:phase1
```

---

## Full seed-kjede (nytt miljø)

1. `supabase/apply_all.sql` — schema + moduler + dev_content
2. `supabase/seed/apply_phase1.sql` — 25 leksjoner + 100 spørsmål

Verifiser:

```sql
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '1';
-- Forventet: 100
```
