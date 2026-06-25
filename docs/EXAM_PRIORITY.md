# El-Teori — Eksamensprioritet

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Formål:** Prioritere innholdsproduksjon (teori → quiz) mot **teoriprøve / skriftlig eksamen** (ELE3030)  
**Kilder:** [Udir ELE03-04](https://www.udir.no/lk20/ele03-04/kompetansemaal-og-vurdering/kv995) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) · [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md)

---

## 1. Metode

### 1.1 Scope

Analysen gjelder alle **23 moduler** i CONTENT_ARCHITECTURE, klassifisert etter relevans for **teoriprøve** — ikke full læreplan Vg3 (praksiskandidater og praksiskole).

### 1.2 Kriterier

| Kriterium | Vekt | Høy prioritet |
|-----------|------|---------------|
| Direkte kompetansemål (K01–K20) | Høy | Eget KM med teori-/regelverksfokus |
| FEL / NEK / personsikkerhet | Høy | Kjerne på nesten alle prøver |
| Dimensjonering og beregning | Høy | Ohm, effekt, kabel, vern |
| Feilsøking og verifikasjon | Høy | K14, K15, K20 |
| Praktisk montasje uten MCQ-potensial | Lav | Skjøting, pressteknikk |
| YFL / refleksjon (K16–K19) | Lav | Ingen dedikert modul — utenfor scope |
| Støttende grunnlag | Medium–høy | Nødvendig for resten av pensum |

### 1.3 MVP-definisjon

**MVP (innhold)** i dette dokumentet = minimum moduler og spørsmål for meningsfull eksamensforberedelse.

| Fase | Moduler | Spørsmål | Beskrivelse |
|------|---------|----------|-------------|
| **MVP-1** | 5 | **100** | Lansering — Phase 1-moduler |
| **MVP-2** | 15 | **480** | Utvidet pensum — alle høy + utvalgte medium |
| **MVP-3** | 23 | **580+** | Full dekning inkl. spesialmoduler |

**Anbefalt antall spørsmål i MVP** per modul = antall spørsmål modulen bør ha når den **inkluderes** i respektive MVP-fase (ikke nødvendigvis ved første lansering).

---

## 2. Oppsummering

| Prioritet | Antall moduler | Spørsmål MVP-1 | Spørsmål MVP-2 | Spørsmål MVP-3 |
|-----------|----------------|----------------|----------------|----------------|
| **Høy** | 11 | 100 (5 mod.) | 300 | 380 |
| **Middels** | 10 | 0 | 180 | 185 |
| **Lav** | 2 | 0 | 0 | 20 |
| **Sum** | **23** | **100** | **480** | **580** |

**MVP-2 (15 moduler):** Phase 1 (5 × 20 = 100) + Phase 2 nye (9 × 40 + 1 × 20 = 380) = **480 spørsmål**.

### Produksjonsrekkefølge (anbefalt)

```
MVP-1  →  5 høy-prioritet moduler (Phase 1, teori ferdig)
MVP-2  →  +6 høy + 4 medium (Phase 2, totalt 15 moduler; `varme-ventilasjon` = 20 spørsmål)
MVP-3  →  +6 medium + 2 lav + 3 nye (Phase 3, totalt 23 moduler)
```

---

## 3. Høy eksamensprioritet

Moduler som **må** dekkes for å levere troverdig teoriprøve-forberedelse. Klassisk høy frekvens på ELE3030-lignende prøver: FEL, NEK, sikkerhet, fordeling, vern, måling, feilsøking.

---

### T01 — Grunnleggende elektrisitet

| Felt | Verdi |
|------|-------|
| **Slug** | `grunnleggende-elektrisitet` |
| **Kompetansemål** | *(støttende)* → underbygger **K05**, **K14** |
| **MVP-spørsmål** | **20** (MVP-1) → 35 (MVP-3) |

**Begrunnelse:** Ohms lov, effekt og kretser er grunnlag for beregninger på eksamen. Ingen direkte KM, men **svært høy eksamensfrekvens** på grunnleggende elektrisitet. Phase 1-modul — teoriutkast ferdig.

---

### T04 — Sikkerhet, risiko og HMS

| Felt | Verdi |
|------|-------|
| **Slug** | `sikkerhet` |
| **Kompetansemål** | **K01**, **K02**, **K03**, **K04** |
| **MVP-spørsmål** | **20** (MVP-1) → 35 (MVP-3) |

**Begrunnelse:** Risikovurdering, spenningsløst arbeid, internkontroll og HMS er obligatorisk stoff på teori- og praksisprøve. Dekker **fire kompetansemål**. Phase 1-modul.

---

### T06 — FEL — generelle bestemmelser

| Felt | Verdi |
|------|-------|
| **Slug** | `fel-generelt` |
| **Kompetansemål** | **K01**, **K02** |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 30 (MVP-3) |

**Begrunnelse:** Virkeområde, faglig/ukyndig arbeid, plikter og samsvarserklæring — **kjerne FEL** som alltid inngår. Komplementerer `fel-forskrifter`. Inkludert i **MVP-2** (Phase 2-modul).

---

### T07 — FEL — installasjoner og beskyttelse

| Felt | Verdi |
|------|-------|
| **Slug** | `fel-forskrifter` |
| **Kompetansemål** | **K02** |
| **MVP-spørsmål** | **20** (MVP-1) → 20 (MVP-2) → 35 (MVP-3) |

**Begrunnelse:** Beskyttelse mot sjokk, overstrøm, jordfeil, IP/soner — **mest testede FEL-tema** på teoriprøve. Phase 1-modul.

---

### T08 — NEK 400 og normer

| Felt | Verdi |
|------|-------|
| **Slug** | `nek-400-normer` |
| **Kompetansemål** | **K01**, **K02** |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 30 (MVP-3) |

**Begrunnelse:** Forholdet FEL ↔ NEK 400, tabelloppslag og normforståelse er **standard eksamensstoff**. Inkludert i **MVP-2** (Phase 2-modul).

---

### T09 — Måleteknikk

| Felt | Verdi |
|------|-------|
| **Slug** | `maleteknikk` |
| **Kompetansemål** | **K14**, **K15** |
| **MVP-spørsmål** | **20** (MVP-1) → 30 (MVP-3) |

**Begrunnelse:** Instrumentvalg, spenningsløs verifikasjon, isolasjon og jording — direkte testet og koblet til feilsøking. Phase 1-modul.

---

### T10 — Feilsøking og verifikasjon

| Felt | Verdi |
|------|-------|
| **Slug** | `feilsoking-verifikasjon` |
| **Kompetansemål** | **K14**, **K15**, **K20** |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 25 (MVP-3) |

**Begrunnelse:** Systematisk feilsøking og verifikasjon er **kjerneelement planlegging** og høy eksamensvekt. Inkludert i **MVP-2** (Phase 2-modul).

---

### T11 — Fordelingssystemer

| Felt | Verdi |
|------|-------|
| **Slug** | `installasjon` |
| **Kompetansemål** | **K05** |
| **MVP-spørsmål** | **20** (MVP-1) → 35 (MVP-3) |

**Begrunnelse:** Inntak, kurser, tavle og dimensjonering — **sentralt kompetansemål K05** og høyest `exam_weight` i Phase 1. Phase 1-modul.

---

### T12 — Jording og potentialutjevning

| Felt | Verdi |
|------|-------|
| **Slug** | `jording-potentialutjevning` |
| **Kompetansemål** | **K05** |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 25 (MVP-3) |

**Begrunnelse:** TN-system, PE/PEN og potentialutjevning er **obligatorisk** for feilbeskyttelse. Inkludert i **MVP-2** (Phase 2-modul).

---

### T13 — Vern, kabel og dimensjonering

| Felt | Verdi |
|------|-------|
| **Slug** | `vern-kabel-dimensjonering` |
| **Kompetansemål** | **K05** |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 30 (MVP-3) |

**Begrunnelse:** Automatsikringer, RCD, kabeldimensjonering — **klassiske regne- og valgoppgaver**. Inkludert i **MVP-2** (Phase 2-modul).

---

### T20 — Dokumentasjon og internkontroll

| Felt | Verdi |
|------|-------|
| **Slug** | `dokumentasjon-fdv` |
| **Kompetansemål** | **K01**, **K20** |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **20** (MVP-3) |

**Begrunnelse:** FDV, samsvarserklæring og dokumentasjon — **K01 og K20** med høy teoriprøve-relevans. **MVP-3** (Phase 3-modul).

---

## 4. Middels eksamensprioritet

Moduler med **klar eksamensrelevans**, men lavere frekvens, spesialisert innhold, eller delvis overlapp med høy-prioritet moduler.

---

### T02 — Vekselstrøm og effekt

| Felt | Verdi |
|------|-------|
| **Slug** | `vekselstrom-effekt` |
| **Kompetansemål** | **K05** (effektfaktor), **K06** (delvis) |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 30 (MVP-3) |

**Begrunnelse:** Effektfaktor og AC-grunnlag er viktig for **K05 inntak**. Inkludert i **MVP-2** (Phase 2-modul).

---

### T03 — Kretsskjemaer og symboler

| Felt | Verdi |
|------|-------|
| **Slug** | `kretsskjemaer-symboler` |
| **Kompetansemål** | *(støttende)* → **K05**, **K08** (delvis) |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 25 (MVP-3) |

**Begrunnelse:** Skjemalesing testes ofte integrert i andre oppgaver. Inkludert i **MVP-2** (Phase 2-modul).

---

### T05 — Verneutstyr og førstehjelp

| Felt | Verdi |
|------|-------|
| **Slug** | `verneutstyr-forstehjelp` |
| **Kompetansemål** | **K03**, **K04** |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 20 (MVP-3) |

**Begrunnelse:** Viktig innhold, men **overlapper `sikkerhet`** i Phase 1. Utvidet modul i **MVP-2** med fokus på verktøyinspeksjon.

---

### T14 — Belysning

| Felt | Verdi |
|------|-------|
| **Slug** | `belysning` |
| **Kompetansemål** | **K06** |
| **MVP-spørsmål** | 0 (MVP-1) → **40** (MVP-2) → 25 (MVP-3) |

**Begrunnelse:** **K06** — belysning med NEK-krav. Inkludert i **MVP-2** (Phase 2-modul).

---

### T15 — Varme, ventilasjon og last

| Felt | Verdi |
|------|-------|
| **Slug** | `varme-ventilasjon` |
| **Kompetansemål** | **K05**, **K06**, **K08** (delvis) |
| **MVP-spørsmål** | 0 (MVP-1) → **20** (MVP-2) → **20** (MVP-3) |
| **Eksamensverdi** | **7,2 / 10** (middels prioritet, kompakt volum) |

**Begrunnelse:** Panelovn, varmekabel, gulvvarme, termostat/føler og ventilasjonsgrunnlag er **K06/K05-kjerne** på ELE3030 — men **moderat prøvefrekvens** (~3–5 spørsmål) og **overlapp** med installasjon/vekselstrøm tilsier **20 spørsmål**, ikke standard 40. **6 leksjoner teori** beholdes; quiz er **kompakt og scenario-tung**. Inkludert i **MVP-2**.

---

### T16 — Motor og styring (grunnlag)

| Felt | Verdi |
|------|-------|
| **Slug** | `motor-styring` |
| **Kompetansemål** | **K08** |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **25** (MVP-3) |

**Begrunnelse:** **K08** er eget kompetansemål, men motor/PLS har **mer praktisk vekt** på praksisprøve enn ren teori-MCQ. Inkluderes i MVP-3. Etter MVP-2.

---

### T17 — Ekom og datanettverk

| Felt | Verdi |
|------|-------|
| **Slug** | `ekom-datanettverk` |
| **Kompetansemål** | **K05** (ekom), **K07** |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **20** (MVP-3) |

**Begrunnelse:** **K07** vokser i relevans (smarte hjem, personvern), men fortsatt **mindre volum** enn kraft/FEL på tradisjonell teori. MVP-3.

---

### T18 — Brannalarm og sikkerhetssystemer

| Felt | Verdi |
|------|-------|
| **Slug** | `brannalarm-sikkerhet` |
| **Kompetansemål** | **K11** |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **20** (MVP-3) |

**Begrunnelse:** **K11** er definert i læreplan, men brannalarm har **begrenset plass** på generell teoriprøve sammenlignet med FEL/installasjon. Spesialiststoff. MVP-3.

---

### T19 — Energieffektivisering

| Felt | Verdi |
|------|-------|
| **Slug** | `energieffektivisering` |
| **Kompetansemål** | **K06**, **K09**, **K15**, **K18** (delvis) |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **25** (MVP-3) |

**Begrunnelse:** Energikarakter og energimerking — **økende** på eksamen. **MVP-3** (ikke Phase 2-modul).

---

### T21 — Nød- og reservestrøm

| Felt | Verdi |
|------|-------|
| **Slug** | `nod-reservestrom` |
| **Kompetansemål** | **K10** |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **20** (MVP-3) |

**Begrunnelse:** **K10** er eget kompetansemål — UPS, nødstrøm og batterifarer. Relevant for teori, men **smalere** enn fordeling/FEL. Krever egen modul (Phase 3). MVP-3.

---

### T22 — Føringsvei og forlegning

| Felt | Verdi |
|------|-------|
| **Slug** | `foringsvei-forlegning` |
| **Kompetansemål** | **K12** |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **20** (MVP-3) |

**Begrunnelse:** **K12** — forlegning og strømføringsevne testes, men ofte som **deloppgaver** knyttet til kabeldimensjonering. Egen modul for full læreplansdekning. MVP-3.

---

## 5. Lav eksamensprioritet

Moduler med **lav MCQ-verdi** på generell teoriprøve, tung praktisk profil, eller sterk overlapp med høyere prioriterte moduler.

---

### T23 — Skjøting og terminering

| Felt | Verdi |
|------|-------|
| **Slug** | `skjoting-terminering` |
| **Kompetansemål** | **K13** |
| **MVP-spørsmål** | 0 (MVP-1) → 0 (MVP-2) → **10** (MVP-3) |

**Begrunnelse:** **K13** er praktisk orientert (pressutstyr, tiltrekkingsmoment). Teoriprøve har **få rene spørsmål** om skjøteteknikk — mer relevant for praksisprøve. Lavest quiz-volum. Sist i produksjonskø.

---

### T05* — Merknad om duplikat (ikke egen lav-prioritet)

`verneutstyr-forstehjelp` er klassifisert **middels**, ikke lav — men quiz-volum holdes **under** `sikkerhet` for å unngå duplikasjon i MVP-1.

---

### Kompetansemål uten modul (referanse)

Disse **K16–K19** har **ingen modul** og **lav teoriprøve-prioritet** — bevisst utelatt fra appen inntil videre:

| KM | Tema | Prioritet |
|----|------|-----------|
| K16 | Mestring og arbeidsmiljø | Lav |
| K17 | Bedriftsdemokrati | Lav |
| K18 | Etikk og bærekraft | Lav (delvis i `energieffektivisering`) |
| K19 | Avfall og miljø | Lav |

---

## 6. Moduloversikt

| # | Modul | Slug | Prioritet | KM | MVP-1 | MVP-2 | MVP-3 |
|---|-------|------|-----------|-----|-------|-------|-------|
| T01 | Grunnleggende elektrisitet | `grunnleggende-elektrisitet` | **Høy** | Støttende | 20 | 20 | 35 |
| T02 | Vekselstrøm og effekt | `vekselstrom-effekt` | Middels | K05, K06 | 0 | 40 | 30 |
| T03 | Kretsskjemaer og symboler | `kretsskjemaer-symboler` | Middels | Støttende | 0 | 40 | 25 |
| T04 | Sikkerhet | `sikkerhet` | **Høy** | K01–K04 | 20 | 20 | 35 |
| T05 | Verneutstyr og førstehjelp | `verneutstyr-forstehjelp` | Middels | K03, K04 | 0 | 40 | 20 |
| T06 | FEL — generelt | `fel-generelt` | **Høy** | K01, K02 | 0 | 40 | 30 |
| T07 | FEL — installasjoner | `fel-forskrifter` | **Høy** | K02 | 20 | 20 | 35 |
| T08 | NEK 400 og normer | `nek-400-normer` | **Høy** | K01, K02 | 0 | 40 | 30 |
| T09 | Måleteknikk | `maleteknikk` | **Høy** | K14, K15 | 20 | 20 | 30 |
| T10 | Feilsøking og verifikasjon | `feilsoking-verifikasjon` | **Høy** | K14, K15, K20 | 0 | 40 | 25 |
| T11 | Fordelingssystemer | `installasjon` | **Høy** | K05 | 20 | 20 | 35 |
| T12 | Jording og potentialutjevning | `jording-potentialutjevning` | **Høy** | K05 | 0 | 40 | 25 |
| T13 | Vern, kabel og dimensjonering | `vern-kabel-dimensjonering` | **Høy** | K05 | 0 | 40 | 30 |
| T14 | Belysning | `belysning` | Middels | K06 | 0 | 40 | 25 |
| T15 | Varme og ventilasjon | `varme-ventilasjon` | Middels | K05, K06, K08 | 0 | **20** | **20** |
| T16 | Motor og styring | `motor-styring` | Middels | K08 | 0 | 0 | 25 |
| T17 | Ekom og datanettverk | `ekom-datanettverk` | Middels | K05, K07 | 0 | 0 | 20 |
| T18 | Brannalarm og sikkerhet | `brannalarm-sikkerhet` | Middels | K11 | 0 | 0 | 20 |
| T19 | Energieffektivisering | `energieffektivisering` | Middels | K06, K09, K15 | 0 | 0 | 25 |
| T20 | Dokumentasjon og FDV | `dokumentasjon-fdv` | **Høy** | K01, K20 | 0 | 0 | 20 |
| T21 | Nød- og reservestrøm | `nod-reservestrom` | Middels | K10 | 0 | 0 | 20 |
| T22 | Føringsvei og forlegning | `foringsvei-forlegning` | Middels | K12 | 0 | 0 | 20 |
| T23 | Skjøting og terminering | `skjoting-terminering` | **Lav** | K13 | 0 | 0 | 10 |

**Sum spørsmål:** 100 · 500 · 585

---

## 7. Kompetansemål → prioritet

| KM | Teoriprøve-prioritet | Dekkes av (høyest prioritet først) |
|----|----------------------|-------------------------------------|
| K01 | Høy | `sikkerhet`, `fel-generelt`, `dokumentasjon-fdv` |
| K02 | Høy | `fel-forskrifter`, `fel-generelt`, `nek-400-normer`, `sikkerhet` |
| K03 | Høy | `sikkerhet`, `verneutstyr-forstehjelp` |
| K04 | Middels | `sikkerhet`, `verneutstyr-forstehjelp` |
| K05 | Høy | `installasjon`, `jording-potentialutjevning`, `vern-kabel-dimensjonering`, `vekselstrom-effekt` |
| K06 | Høy | `belysning`, `varme-ventilasjon`, `energieffektivisering` |
| K07 | Middels | `ekom-datanettverk` |
| K08 | Middels | `motor-styring` |
| K09 | Middels | `energieffektivisering` |
| K10 | Middels | `nod-reservestrom` |
| K11 | Middels | `brannalarm-sikkerhet` |
| K12 | Middels | `foringsvei-forlegning` |
| K13 | Lav | `skjoting-terminering` |
| K14 | Høy | `maleteknikk`, `feilsoking-verifikasjon` |
| K15 | Middels | `maleteknikk`, `feilsoking-verifikasjon`, `energieffektivisering` |
| K16–K19 | Lav | *(ingen modul)* |
| K20 | Høy | `dokumentasjon-fdv`, `feilsoking-verifikasjon` |

---

## 8. Innholdsproduksjon — anbefalt rekkefølge

### MVP-1 (pågår — teoriutkast ferdig)

1. `grunnleggende-elektrisitet` — 20 spørsmål *(etter faglig godkjenning av teori)*
2. `sikkerhet` — 20
3. `fel-forskrifter` — 20
4. `maleteknikk` — 20
5. `installasjon` — 20

### MVP-2 (15 moduler — Phase 2)

Phase 1-moduler beholder 20 spørsmål. Ti nye moduler får 40 spørsmål hver.

| Modul | Spørsmål |
|-------|----------|
| `fel-generelt` | 40 |
| `nek-400-normer` | 40 |
| `jording-potentialutjevning` | 40 |
| `vern-kabel-dimensjonering` | 40 |
| `feilsoking-verifikasjon` | 40 |
| `vekselstrom-effekt` | 40 |
| `kretsskjemaer-symboler` | 40 |
| `verneutstyr-forstehjelp` | 40 |
| `belysning` | 40 |
| `varme-ventilasjon` | **20** |

**Sum MVP-2:** 100 (Phase 1) + 380 (Phase 2) = **480 spørsmål**

> **`varme-ventilasjon`:** 20 spørsmål (3+5+3+4+3+2) — eksamensverdi-audit; ikke standard 40-spørsmål sprint.

### MVP-3 (8 moduler — Phase 3)

| Modul | Spørsmål |
|-------|----------|
| `dokumentasjon-fdv` | 20 |
| `energieffektivisering` | 25 |
| `motor-styring` | 25 |
| `ekom-datanettverk` | 20 |
| `brannalarm-sikkerhet` | 20 |
| `nod-reservestrom` | 20 |
| `foringsvei-forlegning` | 20 |
| `skjoting-terminering` | 10 |

**Sum MVP-3 (23 moduler, full pensum):** **580 spørsmål**

---

## 9. Konklusjon

- **11 moduler** har høy eksamensprioritet — 8 inkludert i MVP-2, resten (`dokumentasjon-fdv`) i MVP-3.
- **MVP-1 (100 spørsmål)** dekker ~60 % av typisk høyfrekvent teori, men bare **6 av 20** kompetansemål delvis.
- **MVP-2 (480 spørsmål, 15 moduler)** gir bred eksamensdekning inkl. full **K05-kjede** og **FEL/NEK**. `varme-ventilasjon` er **kompakt (20)** etter eksamensverdi-audit.
- **Kun én modul** (`skjoting-terminering`) har lav prioritet — planlegg den sist (10 spørsmål).
- **K16–K19** krever ingen modul for teoriprøve-MVP.

---

## Referanser

- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md)
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md)
- [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md)
- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md)
- [SEED_CONTENT_PLAN.md](./SEED_CONTENT_PLAN.md)
