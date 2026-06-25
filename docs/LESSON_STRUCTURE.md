# El-Teori — Leksjonsstruktur (Phase 1)

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Sprint:** 2 — Learning Flow  
**Referanse:** [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) · [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md)

---

## Formål

Definere **25 leksjoner** (5 per modul) for Phase 1 med tydelige læringsmål. Teoriinnhold (`lessons.content`) og quiz-spørsmål genereres i neste steg — dette dokumentet validerer strukturen før innholdsproduksjon.

**Læringsflyt i app:**

```
Modul → Leksjon (teori) → Quiz
```

---

## Konvensjoner

| Felt | Kilde | Beskrivelse |
|------|-------|-------------|
| Tittel | `lessons.title` | Handlingsorientert |
| Slug | `lessons.slug` | Unik per modul |
| Oppsummering | `lessons.summary` | 1–2 setninger (vises på leksjonsside) |
| Teori | `lessons.content` | 300–800 ord — fylles i innholdssprint |
| Nøkkelpunkter | `metadata.learning_objectives[]` | Vises som bullet points på leksjonsside |
| Nøkkelord | `metadata.keywords[]` | Fallback hvis objectives mangler |
| Varighet | `estimated_minutes` | 8–12 min for Phase 1 |

---

## M01 — Grunnleggende elektrisitet

**Slug:** `grunnleggende-elektrisitet`  
**Kompetansemål:** Støttende grunnlag (K05 indirekte)  
**Modul-læringsmål:** Forklare grunnleggende elektriske størrelser, anvende Ohms lov, skille koblingstyper og tolke enkle kretsskjemaer.

```
grunnleggende-elektrisitet
 ↓
5 leksjoner
 ↓
Læringsmål (per leksjon)
```

### L1 — Elektriske størrelser og enheter

| Felt | Verdi |
|------|-------|
| **Slug** | `elektriske-storrelser` |
| **Varighet** | 10 min |
| **Oppsummering** | Grunnleggende begreper: spenning, strøm, motstand og effekt med riktige enheter. |

**Læringsmål:**
- Navngi de fire grunnleggende elektriske størrelsene
- Bruke riktige enheter (V, A, Ω, W)
- Forklare hva spenning og strøm betyr i praksis
- Skille mellom likestrøm (DC) og vekselstrøm (AC) på oversiktsnivå

**Nøkkelord:** spenning, strøm, motstand, effekt, volt, ampere, ohm, watt

---

### L2 — Ohms lov

| Felt | Verdi |
|------|-------|
| **Slug** | `ohms-lov` |
| **Varighet** | 10 min |
| **Oppsummering** | Sammenhengen mellom spenning, strøm og motstand — grunnleggende beregninger. |

**Læringsmål:**
- Formulere Ohms lov (U = I × R)
- Beregne spenning gitt strøm og motstand
- Beregne strøm gitt spenning og motstand
- Beregne motstand gitt spenning og strøm

**Nøkkelord:** ohms lov, U=IR, beregning, spenning, strøm, motstand

---

### L3 — Effekt og energi

| Felt | Verdi |
|------|-------|
| **Slug** | `effekt-energi` |
| **Varighet** | 10 min |
| **Oppsummering** | Effekt (W), energi (Wh/kWh) og sammenhengen med strøm og spenning. |

**Læringsmål:**
- Forklare forskjellen mellom effekt og energi
- Beregne effekt med P = U × I
- Omregne mellom watt, kilowatt og kilowattimer
- Vurdere effektbehov for en enkel belastning

**Nøkkelord:** effekt, energi, watt, kilowattime, P=UI

---

### L4 — Seriekobling og parallellkobling

| Felt | Verdi |
|------|-------|
| **Slug** | `serie-parallell` |
| **Varighet** | 10 min |
| **Oppsummering** | Hvordan motstand og strøm oppfører seg i serie- og parallellkoblede kretser. |

**Læringsmål:**
- Beskrive seriekobling og totalmotstand
- Beskrive parallellkobling og totalmotstand
- Forklare at strømmen er lik i serie
- Forklare at spenningen er lik i parallell

**Nøkkelord:** seriekobling, parallellkobling, totalmotstand, krets

---

### L5 — Grunnleggende kretsskjemaer

| Felt | Verdi |
|------|-------|
| **Slug** | `kretsskjema-grunnlag` |
| **Varighet** | 10 min |
| **Oppsummering** | Lesing av enkle kretsskjemaer og gjenkjenning av vanlige komponenter. |

**Læringsmål:**
- Tolke et enkelt kretsskjema
- Kjenne symboler for spenningskilde, motstand og bryter
- Identifisere serie og parallell i et skjema
- Relatere skjema til praktisk kobling

**Nøkkelord:** kretsskjema, symbol, bryter, spenningkilde

---

## M02 — Sikkerhet

**Slug:** `sikkerhet`  
**Kompetansemål:** K01, K02, K03, K04  
**Modul-læringsmål:** Gjennomføre risikovurdering, arbeide sikkert ved spenning, kjenne internkontroll og bruke verneutstyr.

```
sikkerhet
 ↓
5 leksjoner
 ↓
Læringsmål (per leksjon)
```

### L1 — Risikovurdering

| Felt | Verdi |
|------|-------|
| **Slug** | `risikovurdering` |
| **Varighet** | 10 min |
| **Oppsummering** | Systematisk identifisering og vurdering av farer før arbeid i elektriske anlegg. |

**Læringsmål:**
- Forklare formålet med risikovurdering
- Identifisere typiske farer i elektroarbeid
- Skille mellom lav, medium og høy risiko
- Dokumentere risikovurdering i tråd med internkontroll

**Nøkkelord:** risikovurdering, fare, sannsynlighet, konsekvens, internkontroll

---

### L2 — Arbeid ved spenning vs. spenningsløst

| Felt | Verdi |
|------|-------|
| **Slug** | `arbeid-ved-spenning` |
| **Varighet** | 10 min |
| **Oppsummering** | Når og hvordan arbeid kan utføres ved spenning, og rutiner for spenningsløst arbeid. |

**Læringsmål:**
- Forklare hovedregelen om spenningsløst arbeid
- Kjenne unntak for arbeid ved spenning
- Beskrive rutiner for avspenning og sikring
- Vurdere når arbeid ved spenning er forsvarlig

**Nøkkelord:** spenningsløst, arbeid ved spenning, avspenning, sikring

---

### L3 — Internkontroll og HMS

| Felt | Verdi |
|------|-------|
| **Slug** | `internkontroll-hms` |
| **Varighet** | 10 min |
| **Oppsummering** | Bedriftens internkontrollsystem og HMS-rutiner for elektroarbeid. |

**Læringsmål:**
- Forklare hva internkontroll innebærer
- Kjenne bedriftens ansvar for HMS
- Beskrive dokumentasjonskrav ved arbeidsoppdrag
- Relatere internkontroll til FEL og arbeidsmiljøloven

**Nøkkelord:** internkontroll, HMS, dokumentasjon, ansvar

---

### L4 — Personlig verneutstyr

| Felt | Verdi |
|------|-------|
| **Slug** | `verneutstyr` |
| **Varighet** | 8 min |
| **Oppsummering** | Valg og bruk av personlig verneutstyr (PPE) ved elektroarbeid. |

**Læringsmål:**
- Velge egnet verneutstyr til oppdraget
- Kjenne kategorier verneutstyr for elektrisk arbeid
- Inspektere verneutstyr før bruk
- Forklare når spesialverneutstyr kreves

**Nøkkelord:** PPE, verneutstyr, vernesko, hansker, vernebriller

---

### L5 — Førstehjelp ved strømgjennomgang

| Felt | Verdi |
|------|-------|
| **Slug** | `forstehjelp-strom` |
| **Varighet** | 8 min |
| **Oppsummering** | Livreddende førstehjelp ved elektrisk ulykke og strømgjennomgang. |

**Læringsmål:**
- Beskrive første tiltak ved strømgjennomgang
- Forklare viktigheten av å frakoble strøm først
- Kjenne grunnleggende HLR-rutiner
- Vurdere når profesjonell hjelp må tilkalles

**Nøkkelord:** førstehjelp, strømgjennomgang, HLR, sikkerhet

---

## M03 — FEL og forskrifter

**Slug:** `fel-forskrifter`  
**Kompetansemål:** K01, K02  
**Modul-læringsmål:** Forstå FELs virkeområde, beskyttelse mot sjokk, overstrøm, jordfeil og ytre påvirkninger.

```
fel-forskrifter
 ↓
5 leksjoner
 ↓
Læringsmål (per leksjon)
```

### L1 — FEL — virkeområde og definisjoner

| Felt | Verdi |
|------|-------|
| **Slug** | `fel-innledning` |
| **Varighet** | 12 min |
| **Oppsummering** | Forskrift om elektriske lavspenningsanlegg — hvem, hva og hvorfor. |

**Læringsmål:**
- Forklare FELs virkeområde (lavspenning)
- Skille mellom faglig og ukyndig arbeid
- Kjenne plikter for installatør og bruker
- Tolke sentrale definisjoner i FEL

**Nøkkelord:** FEL, lavspenning, faglig, ukyndig, definisjon

---

### L2 — Beskyttelse mot elektrisk sjokk

| Felt | Verdi |
|------|-------|
| **Slug** | `beskyttelse-sjokk` |
| **Varighet** | 12 min |
| **Oppsummering** | Beskyttelsestiltak mot elektrisk sjokk etter FEL — dobbel beskyttelse og isolasjon. |

**Læringsmål:**
- Forklare beskyttelse ved automatisk utkobling av strømforsyningen
- Skille dobbel/isolert beskyttelse og beskyttelse ved ekstra lav spenning (SELV/PELV)
- Velge riktig beskyttelsestiltak for situasjonen
- Kjenne krav til beskyttelse i ulike rom og soner

**Nøkkelord:** elektrisk sjokk, dobbel beskyttelse, SELV, PELV, utkobling

---

### L3 — Overstrømsbeskyttelse

| Felt | Verdi |
|------|-------|
| **Slug** | `overstrom-beskyttelse` |
| **Varighet** | 10 min |
| **Oppsummering** | Vern mot overlast og kortslutning — automatisk utkobling. |

**Læringsmål:**
- Forklare formålet med overstrømsbeskyttelse
- Skille mellom overlast og kortslutning
- Velge vern etter belastning og type
- Tolke merking på automatsikringer

**Nøkkelord:** overstrøm, overlast, kortslutning, automatsikring, vern

---

### L4 — Jordfeil og RCD

| Felt | Verdi |
|------|-------|
| **Slug** | `jordfeil-rcd` |
| **Varighet** | 10 min |
| **Oppsummering** | Jordfeilvern (RCD/HI) og beskyttelse mot jordfeilstrøm. |

**Læringsmål:**
- Forklare hva en jordfeil er
- Beskrive funksjonen til RCD/HI
- Kjenne når jordfeilvern er påkrevd
- Tolke utløsestrøm og testkrav

**Nøkkelord:** jordfeil, RCD, HI, jordfeilvern, utløsestrøm

---

### L5 — Rom, soner og IP-grad

| Felt | Verdi |
|------|-------|
| **Slug** | `rom-soner-ip` |
| **Varighet** | 10 min |
| **Oppsummering** | Ytre påvirkninger, IP-klassifisering og krav i våtrom og utendørs. |

**Læringsmål:**
- Forklare IP-grad og hva sifrene betyr
- Kjenne soner i våtrom (sone 0, 1, 2)
- Velge utstyr etter ytre påvirkning
- Vurdere beskyttelse mot vann og støv

**Nøkkelord:** IP-grad, sone, våtrom, ytre påvirkning, beskyttelse

---

## M04 — Måleteknikk

**Slug:** `maleteknikk`  
**Kompetansemål:** K14, K15  
**Modul-læringsmål:** Velge riktig måleinstrument, måle sikkert og tolke resultater ved feilsøking og verifikasjon.

```
maleteknikk
 ↓
5 leksjoner
 ↓
Læringsmål (per leksjon)
```

### L1 — Måleinstrumenter og valg

| Felt | Verdi |
|------|-------|
| **Slug** | `maleinstrumenter` |
| **Varighet** | 10 min |
| **Oppsummering** | Oversikt over vanlige måleinstrumenter og når de brukes. |

**Læringsmål:**
- Velge riktig instrument for måleoppgaven
- Skille multimeter, isolasjonstester og jordingsmåler
- Kjenne krav til kalibrering og kontroll
- Vurdere målernes begrensninger

**Nøkkelord:** multimeter, isolasjonstester, jordingsmåler, kalibrering

---

### L2 — Måling av spenning og strøm

| Felt | Verdi |
|------|-------|
| **Slug** | `male-spenning-strom` |
| **Varighet** | 10 min |
| **Oppsummering** | Sikker måling av spenning og strøm i lavspenningsanlegg. |

**Læringsmål:**
- Måle spenning sikkert med multimeter
- Forklare hvordan strøm måles (serie)
- Velge riktig måleområde
- Unngå farer ved feil bruk av instrument

**Nøkkelord:** spenning, strøm, multimeter, måleområde, sikkerhet

---

### L3 — Isolasjonsmotstand

| Felt | Verdi |
|------|-------|
| **Slug** | `isolasjonsmotstand` |
| **Varighet** | 10 min |
| **Oppsummering** | Måling av isolasjonsmotstand og vurdering av resultater. |

**Læringsmål:**
- Forklare hva isolasjonsmotstand måler
- Gjennomføre isolasjonsmåling sikkert
- Tolke minimumskrav for isolasjon
- Dokumentere måleresultater

**Nøkkelord:** isolasjon, isolasjonsmotstand, megohm, verifikasjon

---

### L4 — Jordingsmotstand

| Felt | Verdi |
|------|-------|
| **Slug** | `jordingsmotstand` |
| **Varighet** | 10 min |
| **Oppsummering** | Måling av jordingsmotstand og krav til jordingsanlegg. |

**Læringsmål:**
- Forklare formålet med jordingsmåling
- Kjenne typiske krav til jordingsmotstand
- Gjennomføre enkel jordingsmåling
- Vurdere om jordingsanlegg er tilfredsstillende

**Nøkkelord:** jording, jordingsmotstand, jordelektrode, måling

---

### L5 — Sikker måleteknikk

| Felt | Verdi |
|------|-------|
| **Slug** | `sikker-maling` |
| **Varighet** | 8 min |
| **Oppsummering** | Rutiner for sikker måling — rekkefølge, PPE og feil som må unngås. |

**Læringsmål:**
- Følge sikker målerutine (avspenning, verifisering, måling)
- Bruke riktig verneutstyr ved måling
- Identifisere typiske målefeil
- Vurdere når anlegg er sikkert å måle i

**Nøkkelord:** sikker måling, rutine, PPE, verifisering

---

## M05 — Fordeling og installasjon

**Slug:** `installasjon`  
**Kompetansemål:** K05  
**Modul-læringsmål:** Forstå fordelingssystemer fra inntak til belastning, jording, kabeldimensjonering og vern.

```
installasjon
 ↓
5 leksjoner
 ↓
Læringsmål (per leksjon)
```

### L1 — Fordelingstavle og oppbygging

| Felt | Verdi |
|------|-------|
| **Slug** | `fordelingstavle` |
| **Varighet** | 10 min |
| **Oppsummering** | Oppbygging av fordelingstavle — hovedbryter, vern, kursfordeling. |

**Læringsmål:**
- Beskrive hovedkomponenter i en fordelingstavle
- Skille hovedbryter, gruppevern og kurser
- Forklare funksjonen til overspenningsvern
- Kjenne krav til merking og oversikt

**Nøkkelord:** fordelingstavle, hovedbryter, gruppevern, kurs

---

### L2 — Inntak og kurser

| Felt | Verdi |
|------|-------|
| **Slug** | `inntak-kurser` |
| **Varighet** | 10 min |
| **Oppsummering** | Fra nettinntak til kurser — måler, inntakskabel og kursfordeling. |

**Læringsmål:**
- Beskrive oppbygging fra inntak til belastning
- Forklare plassering av måler og hovedsikring
- Dimensjonere enkel kurs (grunnleggende)
- Kjenne krav til kursbetegnelser

**Nøkkelord:** inntak, kurs, måler, hovedsikring, dimensjonering

---

### L3 — Jording og potentialutjevning

| Felt | Verdi |
|------|-------|
| **Slug** | `jording-potential` |
| **Varighet** | 10 min |
| **Oppsummering** | Beskyttelsesjording, potentialutjevning og PEN-leder i fordelingssystem. |

**Læringsmål:**
- Forklare formål med jording og potentialutjevning
- Skille TN/TT/IT-systemer (oversikt)
- Kjenne krav til potentialutjevning i fordelingstavle
- Identifisere jord- og nøytralleder

**Nøkkelord:** jording, potentialutjevning, PEN, TN-system

---

### L4 — Kabel og dimensjonering (grunnlag)

| Felt | Verdi |
|------|-------|
| **Slug** | `kabel-dimensjonering` |
| **Varighet** | 12 min |
| **Oppsummering** | Grunnleggende kabeldimensjonering etter belastning og forlegning. |

**Læringsmål:**
- Velge kabeldimensjon etter belastning (intro)
- Kjenne faktorer som påvirker dimensjonering
- Tolke kabelmerking (f.eks. PFSP)
- Forklare sammenhengen mellom strøm, kabel og vern

**Nøkkelord:** kabel, dimensjonering, belastning, forlegning, vern

---

### L5 — Vern og selektivitet (intro)

| Felt | Verdi |
|------|-------|
| **Slug** | `vern-selektivitet` |
| **Varighet** | 10 min |
| **Oppsummering** | Koordinering av vern og grunnleggende selektivitet. |

**Læringsmål:**
- Forklare formålet med selektivitet
- Skille mellom hovedvern og gruppevern
- Vurdere enkel koordinering av vern
- Kjenne konsekvenser av feil vernvalg

**Nøkkelord:** selektivitet, koordinering, hovedvern, gruppevern

---

## Oppsummering Phase 1

| Modul | Slug | Leksjoner | Kompetansemål |
|-------|------|-----------|---------------|
| Grunnleggende elektrisitet | `grunnleggende-elektrisitet` | 5 | Støttende |
| Sikkerhet | `sikkerhet` | 5 | K01, K02, K03, K04 |
| FEL og forskrifter | `fel-forskrifter` | 5 | K01, K02 |
| Måleteknikk | `maleteknikk` | 5 | K14, K15 |
| Fordeling og installasjon | `installasjon` | 5 | K05 |
| **Sum** | | **25** | |

---

## Neste steg (ikke i denne sprinten)

1. **Skriv teori** — fyll `lessons.content` for hver leksjon (300–800 ord)
2. **Seed leksjoner** — `phase1_lessons.sql` med title, summary, metadata
3. **Faglig review** — valider teori mot FEL/NEK og Udir kompetansemål
4. **Quiz** — generer spørsmål etter godkjent teori (100 totalt)

---

## Metadata-mal per leksjon

```json
{
  "learning_objectives": [
    "Læringsmål 1",
    "Læringsmål 2",
    "Læringsmål 3"
  ],
  "keywords": ["nøkkelord1", "nøkkelord2"],
  "competence_refs": ["K05"],
  "phase": 1,
  "review_status": "draft"
}
```

---

## Referanser

- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md)
- [SEED_CONTENT_PLAN.md](./SEED_CONTENT_PLAN.md)
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md)
- Leksjonsside: `src/features/lessons/screens/LessonScreen.tsx`
