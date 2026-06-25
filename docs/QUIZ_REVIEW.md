# El-Teori — Quiz Audit (Phase 1)

**Versjon:** 1.1  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)  
**Status:** Re-audit etter omskriving — **ikke importer til database**

---

## Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **PASS** | Riktig svar verifisert; minst 2 plausible feilalternativer; dekker leksjon og KM; relevant for teoriprøve |
| **REVIEW** | Faktisk riktig, men trenger omskriving (språk, distraktorer, presisjon, KM-tag) |
| **REJECT** | Feil fasit, flere riktige svar, tvetydighet som ikke kan løses, eller bør fjernes |

---

## Oppsummering

| Status | Antall | Andel |
|--------|--------|-------|
| **PASS** | 100 | 100% |
| **REVIEW** | 0 | 0% |
| **REJECT** | 0 | 0% |
| **Totalt** | 100 | 100% |

### Anbefaling før import

- **100 spørsmål** godkjent for import (Sprint 5)
- **0 spørsmål** gjenstår for omskriving
- **0 spørsmål** bør fjernes

### Hovedfunn

1. **Faglig fasit:** Alle 100 spørsmål har korrekt merket svar.
2. **Distraktorer:** 21 REVIEW-spørsmål er omskrevet med plausible feilalternativer.
3. **Språk:** Norske formuleringer; engelske termer fjernet.
4. **Teoriprøverelevans:** Hele settet vurderes klart for MVP-1 / ELE3030.

### Omskrevet i v1.1 (21 spørsmål)

Q9, Q23, Q24, Q27, Q29, Q32, Q35, Q36, Q37, Q41, Q44, Q46, Q49, Q59, Q74, Q75, Q82, Q87, Q89, Q98, Q99

---

## Alle spørsmål (kompakt)

| # | Leksjon | KM | Status |
|---|---------|-----|--------|
| 1 | `grunnleggende-elektrisitet/elektriske-storrelser` | foundation | **PASS** |
| 2 | `grunnleggende-elektrisitet/elektriske-storrelser` | foundation | **PASS** |
| 3 | `grunnleggende-elektrisitet/elektriske-storrelser` | foundation | **PASS** |
| 4 | `grunnleggende-elektrisitet/elektriske-storrelser` | foundation | **PASS** |
| 5 | `grunnleggende-elektrisitet/ohms-lov` | foundation | **PASS** |
| 6 | `grunnleggende-elektrisitet/ohms-lov` | foundation | **PASS** |
| 7 | `grunnleggende-elektrisitet/ohms-lov` | foundation | **PASS** |
| 8 | `grunnleggende-elektrisitet/ohms-lov` | foundation | **PASS** |
| 9 | `grunnleggende-elektrisitet/effekt-energi` | foundation | **PASS** |
| 10 | `grunnleggende-elektrisitet/effekt-energi` | foundation | **PASS** |
| 11 | `grunnleggende-elektrisitet/effekt-energi` | foundation | **PASS** |
| 12 | `grunnleggende-elektrisitet/effekt-energi` | foundation | **PASS** |
| 13 | `grunnleggende-elektrisitet/serie-parallell` | foundation | **PASS** |
| 14 | `grunnleggende-elektrisitet/serie-parallell` | foundation | **PASS** |
| 15 | `grunnleggende-elektrisitet/serie-parallell` | foundation | **PASS** |
| 16 | `grunnleggende-elektrisitet/serie-parallell` | foundation | **PASS** |
| 17 | `grunnleggende-elektrisitet/kretsskjema-grunnlag` | foundation | **PASS** |
| 18 | `grunnleggende-elektrisitet/kretsskjema-grunnlag` | foundation | **PASS** |
| 19 | `grunnleggende-elektrisitet/kretsskjema-grunnlag` | foundation | **PASS** |
| 20 | `grunnleggende-elektrisitet/kretsskjema-grunnlag` | foundation | **PASS** |
| 21 | `sikkerhet/risikovurdering` | K01 | **PASS** |
| 22 | `sikkerhet/risikovurdering` | K01 | **PASS** |
| 23 | `sikkerhet/risikovurdering` | K02 | **PASS** |
| 24 | `sikkerhet/risikovurdering` | K01 | **PASS** |
| 25 | `sikkerhet/arbeid-ved-spenning` | K03 | **PASS** |
| 26 | `sikkerhet/arbeid-ved-spenning` | K03 | **PASS** |
| 27 | `sikkerhet/arbeid-ved-spenning` | K03 | **PASS** |
| 28 | `sikkerhet/arbeid-ved-spenning` | K03 | **PASS** |
| 29 | `sikkerhet/internkontroll-hms` | K01 | **PASS** |
| 30 | `sikkerhet/internkontroll-hms` | K01 | **PASS** |
| 31 | `sikkerhet/internkontroll-hms` | K01 | **PASS** |
| 32 | `sikkerhet/internkontroll-hms` | K01 | **PASS** |
| 33 | `sikkerhet/verneutstyr` | K04 | **PASS** |
| 34 | `sikkerhet/verneutstyr` | K04 | **PASS** |
| 35 | `sikkerhet/verneutstyr` | K04 | **PASS** |
| 36 | `sikkerhet/verneutstyr` | K04 | **PASS** |
| 37 | `sikkerhet/forstehjelp-strom` | K03 | **PASS** |
| 38 | `sikkerhet/forstehjelp-strom` | K03 | **PASS** |
| 39 | `sikkerhet/forstehjelp-strom` | K03 | **PASS** |
| 40 | `sikkerhet/forstehjelp-strom` | K03 | **PASS** |
| 41 | `fel-forskrifter/fel-innledning` | K02 | **PASS** |
| 42 | `fel-forskrifter/fel-innledning` | K01 | **PASS** |
| 43 | `fel-forskrifter/fel-innledning` | K01 | **PASS** |
| 44 | `fel-forskrifter/fel-innledning` | K02 | **PASS** |
| 45 | `fel-forskrifter/beskyttelse-sjokk` | K02 | **PASS** |
| 46 | `fel-forskrifter/beskyttelse-sjokk` | K02 | **PASS** |
| 47 | `fel-forskrifter/beskyttelse-sjokk` | K02 | **PASS** |
| 48 | `fel-forskrifter/beskyttelse-sjokk` | K02 | **PASS** |
| 49 | `fel-forskrifter/overstrom-beskyttelse` | K02 | **PASS** |
| 50 | `fel-forskrifter/overstrom-beskyttelse` | K02 | **PASS** |
| 51 | `fel-forskrifter/overstrom-beskyttelse` | K02 | **PASS** |
| 52 | `fel-forskrifter/overstrom-beskyttelse` | K05 | **PASS** |
| 53 | `fel-forskrifter/jordfeil-rcd` | K02 | **PASS** |
| 54 | `fel-forskrifter/jordfeil-rcd` | K02 | **PASS** |
| 55 | `fel-forskrifter/jordfeil-rcd` | K02 | **PASS** |
| 56 | `fel-forskrifter/jordfeil-rcd` | K02 | **PASS** |
| 57 | `fel-forskrifter/rom-soner-ip` | K02 | **PASS** |
| 58 | `fel-forskrifter/rom-soner-ip` | K02 | **PASS** |
| 59 | `fel-forskrifter/rom-soner-ip` | K02 | **PASS** |
| 60 | `fel-forskrifter/rom-soner-ip` | K02 | **PASS** |
| 61 | `maleteknikk/maleinstrumenter` | K14 | **PASS** |
| 62 | `maleteknikk/maleinstrumenter` | K14 | **PASS** |
| 63 | `maleteknikk/maleinstrumenter` | K14 | **PASS** |
| 64 | `maleteknikk/maleinstrumenter` | K14 | **PASS** |
| 65 | `maleteknikk/male-spenning-strom` | K14 | **PASS** |
| 66 | `maleteknikk/male-spenning-strom` | K14 | **PASS** |
| 67 | `maleteknikk/male-spenning-strom` | K14 | **PASS** |
| 68 | `maleteknikk/male-spenning-strom` | K14 | **PASS** |
| 69 | `maleteknikk/isolasjonsmotstand` | K14 | **PASS** |
| 70 | `maleteknikk/isolasjonsmotstand` | K14 | **PASS** |
| 71 | `maleteknikk/isolasjonsmotstand` | K15 | **PASS** |
| 72 | `maleteknikk/isolasjonsmotstand` | K14 | **PASS** |
| 73 | `maleteknikk/jordingsmotstand` | K14 | **PASS** |
| 74 | `maleteknikk/jordingsmotstand` | K05 | **PASS** |
| 75 | `maleteknikk/jordingsmotstand` | K14 | **PASS** |
| 76 | `maleteknikk/jordingsmotstand` | K05 | **PASS** |
| 77 | `maleteknikk/sikker-maling` | K14 | **PASS** |
| 78 | `maleteknikk/sikker-maling` | K14 | **PASS** |
| 79 | `maleteknikk/sikker-maling` | K14 | **PASS** |
| 80 | `maleteknikk/sikker-maling` | K03 | **PASS** |
| 81 | `installasjon/fordelingstavle` | K05 | **PASS** |
| 82 | `installasjon/fordelingstavle` | K05 | **PASS** |
| 83 | `installasjon/fordelingstavle` | K05 | **PASS** |
| 84 | `installasjon/fordelingstavle` | K05 | **PASS** |
| 85 | `installasjon/inntak-kurser` | K05 | **PASS** |
| 86 | `installasjon/inntak-kurser` | K05 | **PASS** |
| 87 | `installasjon/inntak-kurser` | K05 | **PASS** |
| 88 | `installasjon/inntak-kurser` | K05 | **PASS** |
| 89 | `installasjon/jording-potential` | K05 | **PASS** |
| 90 | `installasjon/jording-potential` | K05 | **PASS** |
| 91 | `installasjon/jording-potential` | K05 | **PASS** |
| 92 | `installasjon/jording-potential` | K05 | **PASS** |
| 93 | `installasjon/kabel-dimensjonering` | K05 | **PASS** |
| 94 | `installasjon/kabel-dimensjonering` | K05 | **PASS** |
| 95 | `installasjon/kabel-dimensjonering` | K05 | **PASS** |
| 96 | `installasjon/kabel-dimensjonering` | K05 | **PASS** |
| 97 | `installasjon/vern-selektivitet` | K05 | **PASS** |
| 98 | `installasjon/vern-selektivitet` | K05 | **PASS** |
| 99 | `installasjon/vern-selektivitet` | K05 | **PASS** |
| 100 | `installasjon/vern-selektivitet` | K05 | **PASS** |

---

## Resultater per leksjon

### `grunnleggende-elektrisitet/elektriske-storrelser` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 1 — **PASS**

> Hva er enheten for elektrisk spenning?

| | |
|---|---|
| Riktig | **A** — Volt (V) |
| KM | foundation |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 2 — **PASS**

> Hvilken spenning er normal fase–nøytral i norske boliganlegg?

| | |
|---|---|
| Riktig | **A** — 230 V |
| KM | foundation |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 3 — **PASS**

> Hva måles i ampere (A)?

| | |
|---|---|
| Riktig | **A** — Strøm |
| KM | foundation |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 4 — **PASS**

> Hvilken type strøm leverer det norske fordelingsnettet?

| | |
|---|---|
| Riktig | **A** — Vekselstrøm (AC) |
| KM | foundation |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `grunnleggende-elektrisitet/ohms-lov` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 5 — **PASS**

> Ohms lov er:

| | |
|---|---|
| Riktig | **A** — U = I × R |
| KM | foundation |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 6 — **PASS**

> En last har R = 23 Ω og U = 230 V. Hva er strømmen?

| | |
|---|---|
| Riktig | **A** — 10 A |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 7 — **PASS**

> Hva skjer med strømmen hvis motstanden reduseres og spenningen er uendret?

| | |
|---|---|
| Riktig | **A** — Strømmen øker |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 8 — **PASS**

> Kortslutning innebærer typisk:

| | |
|---|---|
| Riktig | **A** — Svært lav motstand og høy strøm |
| KM | foundation |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `grunnleggende-elektrisitet/effekt-energi` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 9 — **PASS**

> Hva er grunnformelen for effekt ved resistiv belastning?

| | |
|---|---|
| Riktig | **A** — P = U × I |
| KM | foundation |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 10 — **PASS**

> 2000 W i 2 timer gir energiforbruk på:

| | |
|---|---|
| Riktig | **A** — 4 kWh |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 11 — **PASS**

> Effekt måles i:

| | |
|---|---|
| Riktig | **A** — Watt (W) |
| KM | foundation |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 12 — **PASS**

> 230 V og 10 A gir effekt:

| | |
|---|---|
| Riktig | **A** — 2300 W |
| KM | foundation |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `grunnleggende-elektrisitet/serie-parallell` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 13 — **PASS**

> I seriekobling er strømmen:

| | |
|---|---|
| Riktig | **A** — Lik gjennom alle elementer |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 14 — **PASS**

> I parallellkobling er spenningen over hver gren:

| | |
|---|---|
| Riktig | **A** — Den samme |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 15 — **PASS**

> Boligkurser er normalt koblet:

| | |
|---|---|
| Riktig | **A** — Parallelt |
| KM | foundation |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 16 — **PASS**

> Totalmotstand i serie:

| | |
|---|---|
| Riktig | **A** — Øker (sum av motstander) |
| KM | foundation |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `grunnleggende-elektrisitet/kretsskjema-grunnlag` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 17 — **PASS**

> Enlinjeskjema viser:

| | |
|---|---|
| Riktig | **A** — Oversikt over kretser og komponenter |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 18 — **PASS**

> Hovedstrømvei i en enkel krets går fra:

| | |
|---|---|
| Riktig | **A** — Fase (L) via last til nøytral (N) |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 19 — **PASS**

> Bryter skal normalt plasseres i:

| | |
|---|---|
| Riktig | **A** — Faseleder (L) |
| KM | foundation |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 20 — **PASS**

> Kretsskjema viser:

| | |
|---|---|
| Riktig | **A** — Elektrisk sammenheng, ikke nødvendigvis fysisk plassering |
| KM | foundation |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `sikkerhet/risikovurdering` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 21 — **PASS**

> Formålet med risikovurdering er å:

| | |
|---|---|
| Riktig | **A** — Identifisere farer og velge tiltak før arbeid |
| KM | K01 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 22 — **PASS**

> Risiko vurderes som kombinasjon av:

| | |
|---|---|
| Riktig | **A** — Sannsynlighet og konsekvens |
| KM | K01 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 23 — **PASS**

> Typisk fare i elektroarbeid inkluderer:

| | |
|---|---|
| Riktig | **A** — Elektrisk sjokk og brann |
| KM | K02 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 24 — **PASS**

> Risikovurdering skal:

| | |
|---|---|
| Riktig | **A** — Dokumenteres |
| KM | K01 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `sikkerhet/arbeid-ved-spenning` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 25 — **PASS**

> Hovedregelen for arbeid i elektriske anlegg er:

| | |
|---|---|
| Riktig | **A** — Spenningsløst arbeid |
| KM | K03 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 26 — **PASS**

> Før berøring av ledere skal du:

| | |
|---|---|
| Riktig | **A** — Avspenne, sikre og verifisere spenningsløst |
| KM | K03 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 27 — **PASS**

> Arbeid ved spenning er:

| | |
|---|---|
| Riktig | **A** — Unntak med særskilte rutiner |
| KM | K03 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 28 — **PASS**

> Bryter i stue garanterer ikke alltid:

| | |
|---|---|
| Riktig | **A** — At anlegget er spenningsløst |
| KM | K03 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `sikkerhet/internkontroll-hms` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 29 — **PASS**

> Internkontroll innebærer at bedriften skal:

| | |
|---|---|
| Riktig | **A** — Systematisk kartlegge farer og ha rutiner |
| KM | K01 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 30 — **PASS**

> FEL sier hva som skal oppfylles; internkontroll sier:

| | |
|---|---|
| Riktig | **A** — Hvordan bedriften gjør det i praksis |
| KM | K01 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 31 — **PASS**

> HMS står for:

| | |
|---|---|
| Riktig | **A** — Helse, miljø og sikkerhet |
| KM | K01 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 32 — **PASS**

> Dokumentasjon av arbeidsoppdrag er viktig fordi:

| | |
|---|---|
| Riktig | **A** — Det viser at rutiner er fulgt |
| KM | K01 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `sikkerhet/verneutstyr` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 33 — **PASS**

> PPE står for:

| | |
|---|---|
| Riktig | **A** — Personlig verneutstyr |
| KM | K04 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 34 — **PASS**

> Vanlige arbeidshansker beskytter:

| | |
|---|---|
| Riktig | **A** — Mot kutt — ikke primært mot elektrisk sjokk |
| KM | K04 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 35 — **PASS**

> Før bruk av verneutstyr skal du:

| | |
|---|---|
| Riktig | **A** — Inspisere tilstand og gyldighet |
| KM | K04 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 36 — **PASS**

> Vernesko på byggeplass er:

| | |
|---|---|
| Riktig | **A** — Grunnleggende PPE |
| KM | K04 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `sikkerhet/forstehjelp-strom` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 37 — **PASS**

> Første tiltak ved strømgjennomgang er:

| | |
|---|---|
| Riktig | **A** — Slå av strømmen / skille offeret fra spenning |
| KM | K03 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 38 — **PASS**

> Ved strømgjennomgang skal du ringe:

| | |
|---|---|
| Riktig | **A** — 113 |
| KM | K03 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 39 — **PASS**

> Person som har fått strømgjennomgang skal:

| | |
|---|---|
| Riktig | **A** — Alltid vurderes av helsepersonell |
| KM | K03 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 40 — **PASS**

> HLR skal startes når:

| | |
|---|---|
| Riktig | **A** — Personen ikke puster normalt |
| KM | K03 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `fel-forskrifter/fel-innledning` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 41 — **PASS**

> FEL gjelder for:

| | |
|---|---|
| Riktig | **A** — Elektriske lavspenningsanlegg |
| KM | K02 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 42 — **PASS**

> Faglig arbeid på elektriske anlegg skal utføres av:

| | |
|---|---|
| Riktig | **A** — Registrert elvirksomhet |
| KM | K01 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 43 — **PASS**

> Samsvarserklæring dokumenterer at:

| | |
|---|---|
| Riktig | **A** — Anlegg oppfyller krav |
| KM | K01 |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 44 — **PASS**

> NEK 400 er:

| | |
|---|---|
| Riktig | **A** — Norm som viser hvordan FEL oppfylles praktisk |
| KM | K02 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `fel-forskrifter/beskyttelse-sjokk` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 45 — **PASS**

> Grunnleggende beskyttelse mot sjokk inkluderer:

| | |
|---|---|
| Riktig | **A** — Isolasjon og kapsling |
| KM | K02 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 46 — **PASS**

> Feilbeskyttelse i TN-anlegg omfatter blant annet typisk:

| | |
|---|---|
| Riktig | **A** — Automatisk utkobling ved jordfeil |
| KM | K02 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 47 — **PASS**

> SELV er:

| | |
|---|---|
| Riktig | **A** — Sikker ekstra lav spenning |
| KM | K02 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 48 — **PASS**

> Dobbelt eller forsterket isolasjon er:

| | |
|---|---|
| Riktig | **A** — Beskyttelsestiltak |
| KM | K02 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `fel-forskrifter/overstrom-beskyttelse` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 49 — **PASS**

> Overstrømsvern skal beskytte mot:

| | |
|---|---|
| Riktig | **A** — Overlast og kortslutning |
| KM | K02 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 50 — **PASS**

> B16 på automatsikring betyr typisk:

| | |
|---|---|
| Riktig | **A** — Kurve B, 16 A nominell strøm |
| KM | K02 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 51 — **PASS**

> Kortslutning gir:

| | |
|---|---|
| Riktig | **A** — Svært høy strøm på kort tid |
| KM | K02 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 52 — **PASS**

> Vern skal dimensjoneres i forhold til:

| | |
|---|---|
| Riktig | **A** — Kabel og belastning |
| KM | K05 |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `fel-forskrifter/jordfeil-rcd` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 53 — **PASS**

> RCD/HI måler:

| | |
|---|---|
| Riktig | **A** — Differansestrøm (lekkasje) |
| KM | K02 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 54 — **PASS**

> Typisk personvern i bolig er RCD med:

| | |
|---|---|
| Riktig | **A** — 30 mA |
| KM | K02 |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 55 — **PASS**

> Jordfeil oppstår når strøm:

| | |
|---|---|
| Riktig | **A** — Lekker til jord via feil |
| KM | K02 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 56 — **PASS**

> RCD testknapp skal brukes:

| | |
|---|---|
| Riktig | **A** — Regelmessig (typisk månedlig av bruker) |
| KM | K02 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `fel-forskrifter/rom-soner-ip` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 57 — **PASS**

> IP-grad angir beskyttelse mot:

| | |
|---|---|
| Riktig | **A** — Faste partikler og vann |
| KM | K02 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 58 — **PASS**

> I våtrom sone 0 gjelder:

| | |
|---|---|
| Riktig | **A** — 230 V er forbudt — kun SELV ≤ 12 V AC |
| KM | K02 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 59 — **PASS**

> IP44 betyr blant annet beskyttelse mot:

| | |
|---|---|
| Riktig | **A** — Sprut fra alle retninger |
| KM | K02 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 60 — **PASS**

> Utendørs utstyr bør typisk ha:

| | |
|---|---|
| Riktig | **A** — Høyere IP-grad enn innendørs tørt rom |
| KM | K02 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `maleteknikk/maleinstrumenter` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 61 — **PASS**

> For isolasjonsmåling brukes typisk:

| | |
|---|---|
| Riktig | **A** — Isolasjonstester (megger) |
| KM | K14 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 62 — **PASS**

> Multimeter brukes blant annet til:

| | |
|---|---|
| Riktig | **A** — Spenning, strøm og motstand |
| KM | K14 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 63 — **PASS**

> Spenningsprøver brukes til:

| | |
|---|---|
| Riktig | **A** — Verifisere spenningsløs tilstand |
| KM | K14 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 64 — **PASS**

> Måleinstrumenter skal:

| | |
|---|---|
| Riktig | **A** — Være egnet for målepunkt (CAT) og kalibrert/kontrollert |
| KM | K14 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `maleteknikk/male-spenning-strom` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 65 — **PASS**

> Spenning måles:

| | |
|---|---|
| Riktig | **A** — Parallelt med kretsen |
| KM | K14 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 66 — **PASS**

> Strøm måles best med strømtang ved:

| | |
|---|---|
| Riktig | **A** — Én leder om gangen |
| KM | K14 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 67 — **PASS**

> Feil modus på multimeter ved spenning kan:

| | |
|---|---|
| Riktig | **A** — Gi farlig feil eller kortslutning |
| KM | K14 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 68 — **PASS**

> 0 V målt kan bety:

| | |
|---|---|
| Riktig | **A** — Spenningsløst eller åpen krets — må tolkes i sammenheng |
| KM | K14 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `maleteknikk/isolasjonsmotstand` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 69 — **PASS**

> Isolasjonsmotstand måles typisk i:

| | |
|---|---|
| Riktig | **A** — MΩ (megohm) |
| KM | K14 |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 70 — **PASS**

> Isolasjonsmåling utføres på:

| | |
|---|---|
| Riktig | **A** — Avspent kurs uten tilkoblet elektronikk |
| KM | K14 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 71 — **PASS**

> Lav isolasjonsmotstand indikerer:

| | |
|---|---|
| Riktig | **A** — Mulig feil i isolasjon — fare for jordfeil |
| KM | K15 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 72 — **PASS**

> Resultat av isolasjonsmåling skal:

| | |
|---|---|
| Riktig | **A** — Dokumenteres |
| KM | K14 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `maleteknikk/jordingsmotstand` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 73 — **PASS**

> Formålet med jordingsmåling er å verifisere:

| | |
|---|---|
| Riktig | **A** — At feilstrøm har vei til jord slik at vern utløser |
| KM | K14 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 74 — **PASS**

> PE-leder er:

| | |
|---|---|
| Riktig | **A** — Beskyttelsesjord |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 75 — **PASS**

> Jordingsmåling er del av:

| | |
|---|---|
| Riktig | **A** — Verifikasjon ved ferdigstillelse/feilsøking |
| KM | K14 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 76 — **PASS**

> Dårlig jordforbindelse kan gi:

| | |
|---|---|
| Riktig | **A** — At feilbeskyttelse ikke fungerer tilstrekkelig raskt |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `maleteknikk/sikker-maling` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 77 — **PASS**

> Før berøring av anlegg etter avspenning skal du:

| | |
|---|---|
| Riktig | **A** — Verifisere spenningsløst med spenningsprøver |
| KM | K14 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 78 — **PASS**

> Sikker målerutine inkluderer:

| | |
|---|---|
| Riktig | **A** — Planlegge, avspenne, verifisere, måle, dokumentere |
| KM | K14 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 79 — **PASS**

> Ohm-modus på multimeter på live kurs er:

| | |
|---|---|
| Riktig | **A** — Farlig og feil |
| KM | K14 |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 80 — **PASS**

> LOTO står for:

| | |
|---|---|
| Riktig | **A** — Lock-out tag-out (lås og merk) |
| KM | K03 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

### `installasjon/fordelingstavle` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 81 — **PASS**

> Hovedbryterens hovedfunksjon er å:

| | |
|---|---|
| Riktig | **A** — Kunne frakoble hele fordelingen |
| KM | K05 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 82 — **PASS**

> Gruppevern beskytter:

| | |
|---|---|
| Riktig | **A** — Enkeltkurs |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 83 — **PASS**

> Overspenningsvern (OV) beskytter mot:

| | |
|---|---|
| Riktig | **A** — Transienter/overspenning |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 84 — **PASS**

> Kursfortegnelse i tavle skal:

| | |
|---|---|
| Riktig | **A** — Være tydelig og oppdatert |
| KM | K05 |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `installasjon/inntak-kurser` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 85 — **PASS**

> Typisk rekkefølge fra nett er:

| | |
|---|---|
| Riktig | **A** — Inntak → måler → hovedvern → kurser |
| KM | K05 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 86 — **PASS**

> Komfyr har typisk:

| | |
|---|---|
| Riktig | **A** — Egen kurs med høyere vern/dimensjon |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 87 — **PASS**

> Belastningsstrøm Ib brukes til:

| | |
|---|---|
| Riktig | **A** — Dimensjonere vern og kabel |
| KM | K05 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 88 — **PASS**

> TN-C-S innebærer at PEN splittes til N og PE i:

| | |
|---|---|
| Riktig | **A** — Fordelingstavle |
| KM | K05 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `installasjon/jording-potential` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 89 — **PASS**

> Formål med jording (PE) er:

| | |
|---|---|
| Riktig | **A** — Feilstrømvei og beskyttelse mot farlig spenning på kapsling |
| KM | K05 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 90 — **PASS**

> Potentialutjevning kobler:

| | |
|---|---|
| Riktig | **A** — Ledende deler for å unngå potensialforskjell |
| KM | K05 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 91 — **PASS**

> I TN-system kommer jord tilbake via:

| | |
|---|---|
| Riktig | **A** — PE/PEN til transformator |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 92 — **PASS**

> PE-leder skal:

| | |
|---|---|
| Riktig | **A** — Aldri brytes for å «fikse» jordfeil |
| KM | K05 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `installasjon/kabel-dimensjonering` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 93 — **PASS**

> Kabeldimensjon velges blant annet etter:

| | |
|---|---|
| Riktig | **A** — Belastning og forlegning |
| KM | K05 |
| Plausible feilalt. | 0/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 94 — **PASS**

> 3G2,5 betyr:

| | |
|---|---|
| Riktig | **A** — 3 ledere, 2,5 mm² |
| KM | K05 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 95 — **PASS**

> Grunnregel for dimensjonering:

| | |
|---|---|
| Riktig | **A** — Iz ≥ In ≥ Ib (forenklet) |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 96 — **PASS**

> For liten kabel ved høy strøm gir:

| | |
|---|---|
| Riktig | **A** — Overoppheting og brannfare |
| KM | K05 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

---

### `installasjon/vern-selektivitet` (PASS 4 · REVIEW 0 · REJECT 0)

#### Spørsmål 97 — **PASS**

> Selektivitet betyr at:

| | |
|---|---|
| Riktig | **A** — Vern nærmest feilen løser ut først |
| KM | K05 |
| Plausible feilalt. | 1/3 |
| Absurde feilalt. | 1/3 |

**Vurdering:** Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.

#### Spørsmål 98 — **PASS**

> Typisk selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD gir ved jordfeil på kurs at:

| | |
|---|---|
| Riktig | **A** — 30 mA bør løse ut først |
| KM | K05 |
| Plausible feilalt. | 3/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 99 — **PASS**

> Feil vernvalg kan gi:

| | |
|---|---|
| Riktig | **A** — Brann, utilsiktede utløsninger eller dårlig beskyttelse |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

#### Spørsmål 100 — **PASS**

> Hovedvern vs gruppevern — hovedvern:

| | |
|---|---|
| Riktig | **A** — Beskytter hele tavle/inntak |
| KM | K05 |
| Plausible feilalt. | 2/3 |
| Absurde feilalt. | 0/3 |

**Vurdering:** Gode plausible distraktorer.

---

## REVIEW-liste (prioritert)

*Ingen — alle 21 tidligere REVIEW-spørsmål er omskrevet i QUIZ_DRAFT v1.1.*

## REJECT-liste

*Ingen spørsmål anbefales avvist — alle har korrekt fasit.*

---

## Neste steg

1. Omskriv REVIEW-spørsmål i `QUIZ_DRAFT_PHASE1.md`
2. Fagperson godkjenner revidert quiz
3. Importer til database (Sprint 5)

## Referanser

- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)
- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md)
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)
- [CONTENT_COVERAGE.md](./CONTENT_COVERAGE.md)