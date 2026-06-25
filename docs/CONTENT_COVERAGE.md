# El-Teori — Innholdsdekning (MVP-1)

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Sprint:** 4 — MVP Content Production

---

## Oppsummering

| Metrikk | Mål | Status |
|---------|-----|--------|
| Moduler | 5 | ✅ |
| Leksjoner | 25 | ✅ |
| Leksjoner med teori (`content`) | 25 | ✅ (seed klar) |
| Quiz-spørsmål (utkast) | 100 | ✅ (QUIZ_DRAFT) |
| Quiz importert | 0 | ⏳ Neste steg |

---

## Moduler MVP-1

| Modul | Slug | Leksjoner | Quiz |
|-------|------|-----------|------|
| Grunnleggende elektrisitet | `grunnleggende-elektrisitet` | 5 | 20 |
| Sikkerhet | `sikkerhet` | 5 | 20 |
| FEL og forskrifter | `fel-forskrifter` | 5 | 20 |
| Måleteknikk | `maleteknikk` | 5 | 20 |
| Fordeling og installasjon | `installasjon` | 5 | 20 |
| **Sum** | | **25** | **100** |

---

## Kompetansemål dekkes (MVP-1)

| KM | Dekningsgrad | Moduler / leksjoner |
|----|--------------|---------------------|
| K01 | ✅ Delvis–god | sikkerhet, internkontroll-hms, fel-innledning |
| K02 | ✅ God | risikovurdering, fel-* (5 leksjoner), sikkerhet |
| K03 | ✅ God | arbeid-ved-spenning, forstehjelp-strom, sikkerhet |
| K04 | ✅ Delvis | verneutstyr, sikkerhet |
| K05 | ✅ Delvis–god | installasjon (5 leksjoner), overstrom-beskyttelse |
| K14 | ✅ God | maleteknikk (5 leksjoner) |
| K15 | ⚠️ Delvis | isolasjonsmotstand, jordingsmotstand |
| foundation | ✅ God | grunnleggende-elektrisitet (5 leksjoner) |

**Estimat:** 6 av 20 offisielle kompetansemål dekkes **delvis eller godt** i MVP-1.

---

## Kompetansemål dekkes IKKE (MVP-1)

- K06 — Lys, varme, energieffektivisering (MVP-2)
- K07 — Ekom og nettverk (MVP-3)
- K08 — Motor og styring (MVP-3)
- K09 — Lokal energiproduksjon (MVP-3)
- K10 — Nød/reservestrøm (MVP-3)
- K11 — Brannalarm (MVP-3)
- K12 — Føringsvei (MVP-3)
- K13 — Skjøting (MVP-3)
- K16–K19 — YFL/refleksjon (utenfor MVP)
- K20 — Dokumentasjon/FDV (MVP-2)

---

## Leksjonsliste

- `grunnleggende-elektrisitet/elektriske-storrelser` — Elektriske størrelser og enheter
- `grunnleggende-elektrisitet/ohms-lov` — Ohms lov
- `grunnleggende-elektrisitet/effekt-energi` — Effekt og energi
- `grunnleggende-elektrisitet/serie-parallell` — Seriekobling og parallellkobling
- `grunnleggende-elektrisitet/kretsskjema-grunnlag` — Grunnleggende kretsskjemaer
- `sikkerhet/risikovurdering` — Risikovurdering
- `sikkerhet/arbeid-ved-spenning` — Arbeid ved spenning vs. spenningsløst
- `sikkerhet/internkontroll-hms` — Internkontroll og HMS
- `sikkerhet/verneutstyr` — Personlig verneutstyr
- `sikkerhet/forstehjelp-strom` — Førstehjelp ved strømgjennomgang
- `fel-forskrifter/fel-innledning` — FEL — virkeområde og definisjoner
- `fel-forskrifter/beskyttelse-sjokk` — Beskyttelse mot elektrisk sjokk
- `fel-forskrifter/overstrom-beskyttelse` — Overstrømsbeskyttelse
- `fel-forskrifter/jordfeil-rcd` — Jordfeil og RCD
- `fel-forskrifter/rom-soner-ip` — Rom, soner og IP-grad
- `maleteknikk/maleinstrumenter` — Måleinstrumenter og valg
- `maleteknikk/male-spenning-strom` — Måling av spenning og strøm
- `maleteknikk/isolasjonsmotstand` — Isolasjonsmotstand
- `maleteknikk/jordingsmotstand` — Jordingsmotstand
- `maleteknikk/sikker-maling` — Sikker måleteknikk
- `installasjon/fordelingstavle` — Fordelingstavle og oppbygging
- `installasjon/inntak-kurser` — Inntak og kurser
- `installasjon/jording-potential` — Jording og potentialutjevning
- `installasjon/kabel-dimensjonering` — Kabel og dimensjonering (grunnlag)
- `installasjon/vern-selektivitet` — Vern og selektivitet (intro)

---

## Neste steg

1. Kjør `supabase/seed/phase1_lessons_content.sql` i Supabase SQL Editor
2. Faglig review av `QUIZ_DRAFT_PHASE1.md`
3. Importer quiz via `phase1_questions.sql` (Sprint 5)

---

## Referanser

- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md)
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)
- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)
- [supabase/seed/phase1_lessons_content.sql](../supabase/seed/phase1_lessons_content.sql)
