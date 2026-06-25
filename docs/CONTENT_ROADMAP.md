# El-Teori — Innholdsveikart

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Pensum Sprint 1**

---

## Formål

Dette dokumentet beskriver **hvordan innholdet bygges ut over tid**, fra minimal seed til full pensumsdekning, alltid forankret i offisielle kompetansemål for elektrikerfaget.

**Prinsipp:** Ingen nye tekniske features før innholdsgrunnlaget er etablert.

---

## 1. Strategisk retning

El-Teori skal:

1. Dekke **teoriprøve / skriftlig eksamen** (ELE3030 og tilsvarende)
2. Speile **Udir læreplan ELE03-04** via fire kjerneelementer
3. Prioritere **høyest eksamensvekt** først
4. Levere **målbart innhold** (leksjon + quiz per læringspunkt)

---

## 2. Faser

```
┌─────────────────────────────────────────────────────────────────┐
│  Sprint 1 (nå)     Struktur + plan — ingen innholdsgenerering   │
├─────────────────────────────────────────────────────────────────┤
│  Phase 1           5 moduler · 25 leksjoner · 100 spørsmål      │
│  (MVP-innhold)     Dekker ~40 % av typisk eksamenspensum        │
├─────────────────────────────────────────────────────────────────┤
│  Phase 2           15 moduler · 100+ leksjoner · 500+ spørsmål │
│  (Full pensum)     Dekker ~85 % av pensum; resten Phase 3       │
├─────────────────────────────────────────────────────────────────┤
│  Phase 3 (senere)  20 moduler · 110+ leksjoner · 530+ spørsmål │
│                    Spesialtemaer, oppdateringer, eksamenssim    │
└─────────────────────────────────────────────────────────────────┘
```

---

## 3. Phase 1 — MVP-innhold (5 moduler)

**Mål:** Bruker kan fullføre én komplett modul med teori og quiz, og øve på de fem viktigste temaene.

| Modul | Slug | Eksamensvekt | Leksjoner | Spørsmål | Prioritet |
|-------|------|--------------|-----------|----------|-----------|
| Grunnleggende elektrisitet | `grunnleggende-elektrisitet` | 0.20 | 5 | 20 | P0 |
| Sikkerhet | `sikkerhet` | 0.20 | 5 | 20 | P0 |
| FEL og forskrifter | `fel-forskrifter` | 0.25 | 5 | 20 | P0 |
| Måleteknikk | `maleteknikk` | 0.15 | 5 | 20 | P1 |
| Fordeling og installasjon | `installasjon` | 0.20 | 5 | 20 | P1 |

**Sum:** 5 moduler · 25 leksjoner · 100 spørsmål · `exam_weight` = 1.00

### Phase 1 — leksjonsplan per modul

#### M01 — Grunnleggende elektrisitet

| # | Slug | Tittel | Min |
|---|------|--------|-----|
| 1 | `elektriske-storrelser` | Elektriske størrelser og enheter | 10 |
| 2 | `ohms-lov` | Ohms lov | 10 |
| 3 | `effekt-energi` | Effekt og energi | 10 |
| 4 | `serie-parallell` | Seriekobling og parallellkobling | 10 |
| 5 | `kretsskjema-grunnlag` | Grunnleggende kretsskjemaer | 10 |

#### M02 — Sikkerhet

| # | Slug | Tittel | Min |
|---|------|--------|-----|
| 1 | `risikovurdering` | Risikovurdering | 10 |
| 2 | `arbeid-ved-spenning` | Arbeid ved spenning vs. spenningsløst | 10 |
| 3 | `internkontroll-hms` | Internkontroll og HMS | 10 |
| 4 | `verneutstyr` | Personlig verneutstyr | 8 |
| 5 | `forstehjelp-strom` | Førstehjelp ved strømgjennomgang | 8 |

#### M03 — FEL og forskrifter

| # | Slug | Tittel | Min |
|---|------|--------|-----|
| 1 | `fel-innledning` | FEL — virkeområde og definisjoner | 12 |
| 2 | `beskyttelse-sjokk` | Beskyttelse mot elektrisk sjokk | 12 |
| 3 | `overstrom-beskyttelse` | Overstrømsbeskyttelse | 10 |
| 4 | `jordfeil-rcd` | Jordfeil og RCD | 10 |
| 5 | `rom-soner-ip` | Rom, soner og IP-grad | 10 |

#### M04 — Måleteknikk

| # | Slug | Tittel | Min |
|---|------|--------|-----|
| 1 | `maleinstrumenter` | Måleinstrumenter og valg | 10 |
| 2 | `male-spenning-strom` | Måling av spenning og strøm | 10 |
| 3 | `isolasjonsmotstand` | Isolasjonsmotstand | 10 |
| 4 | `jordingsmotstand` | Jordingsmotstand | 10 |
| 5 | `sikker-maling` | Sikker måleteknikk | 8 |

#### M05 — Fordeling og installasjon

| # | Slug | Tittel | Min |
|---|------|--------|-----|
| 1 | `fordelingstavle` | Fordelingstavle og oppbygging | 10 |
| 2 | `inntak-kurser` | Inntak og kurser | 10 |
| 3 | `jording-potential` | Jording og potentialutjevning | 10 |
| 4 | `kabel-dimensjonering` | Kabel og dimensjonering (grunnlag) | 12 |
| 5 | `vern-selektivitet` | Vern og selektivitet (intro) | 10 |

---

## 4. Phase 2 — Utvidet pensum (15 moduler)

**Mål:** Dekke hoveddelen av teoripensum. Legger til **10 nye moduler** utover Phase 1.

| # | Modul | Slug | Leksjoner | Spørsmål | Eksamensvekt |
|---|-------|------|-----------|----------|--------------|
| 6 | Vekselstrøm og effekt | `vekselstrom-effekt` | 6 | 30 | 0.06 |
| 7 | Kretsskjemaer og symboler | `kretsskjemaer-symboler` | 5 | 25 | 0.05 |
| 8 | Verneutstyr og førstehjelp | `verneutstyr-forstehjelp` | 4 | 20 | 0.04 |
| 9 | FEL — generelle bestemmelser | `fel-generelt` | 6 | 30 | 0.07 |
| 10 | NEK 400 og normer | `nek-400-normer` | 6 | 30 | 0.07 |
| 11 | Feilsøking og verifikasjon | `feilsoking-verifikasjon` | 5 | 25 | 0.05 |
| 12 | Jording og potentialutjevning | `jording-potentialutjevning` | 5 | 25 | 0.05 |
| 13 | Vern, kabel og dimensjonering | `vern-kabel-dimensjonering` | 6 | 30 | 0.06 |
| 14 | Belysning | `belysning` | 5 | 25 | 0.05 |
| 15 | Varme og ventilasjon | `varme-ventilasjon` | 5 | 25 | 0.05 |

**Phase 2 sum (15 moduler totalt):**
- 15 moduler
- 75 nye leksjoner + 25 fra Phase 1 = **100 leksjoner**
- 400 nye spørsmål + 100 fra Phase 1 = **500 spørsmål**

---

## 5. Phase 3 — Full pensum (20 moduler)

| # | Modul | Slug | Leksjoner | Spørsmål |
|---|-------|------|-----------|----------|
| 16 | Motor og styring | `motor-styring` | 6 | 30 |
| 17 | Ekom og datanettverk | `ekom-datanettverk` | 5 | 25 |
| 18 | Brannalarm og sikkerhet | `brannalarm-sikkerhet` | 4 | 20 |
| 19 | Energieffektivisering | `energieffektivisering` | 5 | 25 |
| 20 | Dokumentasjon og FDV | `dokumentasjon-fdv` | 4 | 20 |

**Full pensum:** 20 moduler · ~110 leksjoner · ~530 spørsmål

---

## 6. 20 temaer — oversikt

Se [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) for full beskrivelse, læringsmål og estimater per tema.

| # | Tema | Phase | Kjerneelement |
|---|------|-------|---------------|
| T01 | Grunnleggende elektrisitet | 1 | Fagmessig |
| T02 | Vekselstrøm og effekt | 2 | Fagmessig |
| T03 | Kretsskjemaer og symboler | 2 | Fagmessig |
| T04 | Sikkerhet, risiko og HMS | 1 | Planlegging |
| T05 | Verneutstyr og førstehjelp | 2 | Planlegging |
| T06 | FEL — generelle bestemmelser | 2 | Lover |
| T07 | FEL — installasjoner | 1 | Lover |
| T08 | NEK 400 og normer | 2 | Lover |
| T09 | Måleteknikk | 1 | Fagmessig |
| T10 | Feilsøking og verifikasjon | 2 | Planlegging |
| T11 | Fordelingssystemer | 1 | Fagmessig |
| T12 | Jording og potentialutjevning | 2 | Fagmessig |
| T13 | Vern, kabel og dimensjonering | 2 | Fagmessig |
| T14 | Belysning | 2 | Energi |
| T15 | Varme og ventilasjon | 2 | Fagmessig |
| T16 | Motor og styring | 3 | Fagmessig |
| T17 | Ekom og datanettverk | 3 | Fagmessig |
| T18 | Brannalarm og sikkerhet | 3 | Fagmessig |
| T19 | Energieffektivisering | 3 | Energi |
| T20 | Dokumentasjon og FDV | 3 | Lover |

---

## 7. Milepæler og leveranser

| Milepæl | Leveranse | Kriterium |
|---------|-----------|-----------|
| **Sprint 1** ✅ | Arkitektur + plan | 3 dokumenter ferdig |
| **Phase 1a** | Seed SQL for 25 leksjoner | Alle leksjoner har tittel, summary, metadata |
| **Phase 1b** | 100 spørsmål | 4 per leksjon + 4 modul-øving per modul |
| **Phase 1c** | Teoriinnhold | `lessons.content` fylt for P1-moduler |
| **Phase 2a** | 10 nye moduler seed | Slugs + metadata |
| **Phase 2b** | 400 nye spørsmål | Gjennomsnitt 27 per ny modul |
| **Phase 2c** | Eksamenssimulering | `exams`-tabell + spørsmålssett |
| **Phase 3** | Full pensum | 20 moduler, oppdateringsrutine |

---

## 8. Innholdsproduksjon — arbeidsflyt

```
1. Definer læringsmål (metadata)
      ↓
2. Skriv leksjon (title, summary, content)
      ↓
3. Lag 3–5 quiz-spørsmål per leksjon
      ↓
4. Legg til 4–6 modul-øvingsspørsmål (uten lesson_id)
      ↓
5. Review: faglig korrekthet + FEL/NEK-referanse
      ↓
6. Seed SQL → dev → staging → prod
```

**Review-krav:**
- Alle spørsmål må ha `explanation` med kilde
- Vanskelighetsgrad 1–5 satt
- `metadata.review_status`: `draft` → `reviewed` → `published`

---

## 9. Avhengigheter og blokkeringer

| Avhengighet | Status | Påvirkning |
|-------------|--------|------------|
| Schema | ✅ Klar | Ingen endring nødvendig |
| Leksjonsside (BUG-018) | ❌ Mangler | Teori vises ikke før route finnes |
| Progress etter quiz (BUG-011) | ❌ Mangler | Completion telles ikke |
| Seed-innhold (BUG-012) | ❌ 1 spørsmål | Phase 1 seed blokkerer meningsfull bruk |

**Anbefaling:** Phase 1 seed kan starte **parallelt** med BUG-011/018 — innholdet er uavhengig av UI.

---

## 10. Suksesskriterier

| Metrikk | Phase 1 | Phase 2 |
|---------|---------|---------|
| Moduler med full leksjon + quiz | 5 | 15 |
| Spørsmål totalt | 100 | 500+ |
| Moduler med teori (`content`) | 5 | 15 |
| Dekning av Udir kjerneelementer | 3/4 | 4/4 |
| Gjennomsnittlig quiz-score tracking | Ja | Ja |

---

## Referanser

- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) — schema, temaer, struktur
- [SEED_CONTENT_PLAN.md](./SEED_CONTENT_PLAN.md) — konkret seed-plan
- [BUG_REPORT.md](./BUG_REPORT.md) — BUG-012 (manglende seed)
