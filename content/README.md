# Leksjonsinnhold — produksjonskilde

Autoritativ kilde for teorileksjoner (`document_v2`).

## Struktur

```
content/lessons/{module-slug}/
  module.meta.json
  {lesson-slug}.lesson.json
```

## Pilot

- `varme-ventilasjon/varmeprinsipper.lesson.json`

## Flyt

```bash
npm run lessons:validate -- --lesson=varmeprinsipper
npm run lessons:generate -- --lesson=varmeprinsipper
```

Deretter importer `supabase/seed/generated/varme-ventilasjon_lessons_document.sql` i Supabase SQL Editor (etter migrering).

Se `supabase/seed/apply_pilot_varmeprinsipper.sql` for steg-for-steg.
