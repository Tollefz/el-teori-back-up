# El-Teori — Explanation Style Guide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** D — Deep Learning Explanations  
**Gjelder for:** Alle quiz-forklaringer i El-Teori (Phase 1 og fremtidige faser)

---

## Formål

Quiz-forklaringer skal fungere som **mikroleksjoner** — ikke som fasitliste. Målet er at kandidaten forstår *hvorfor* noe er riktig, *hva* konseptet betyr i praksis, og *hvordan* det henger sammen med teoriprøven og arbeidslivet som elektriker.

En god forklaring gjør kandidaten **klokere etter feil svar**, ikke bare informert om riktig bokstav.

---

## Obligatorisk struktur (8 punkter)

Hvert spørsmål skal ha **nøyaktig disse åtte seksjonene**, i denne rekkefølgen:

| # | Seksjon | Hva den skal gjøre |
|---|---------|-------------------|
| 1 | **Riktig svar** | Oppgi riktig alternativ **og full alternativtekst** (ikke bare bokstav). |
| 2 | **Hvorfor riktig svar er riktig** | Faglig begrunnelse knyttet til spørsmålet — ikke bare gjenta teksten. |
| 3 | **Hva konseptet betyr** | Forklar begrepet som om leseren aldri har hørt det — definisjon + sammenheng. |
| 4 | **Praktisk eksempel fra elektrikerfaget** | Konkret situasjon fra bolig, kurs, vern, måling eller installasjon. |
| 5 | **Typisk eksamensfelle** | Hva kandidater ofte forveksler, regner feil, eller velger av feil grunn. |
| 6 | **Hvorfor de andre svarene er feil** | Én underpunkt per feil alternativ (A–D). Riktig alternativ hoppes over. |
| 7 | **Huskeregel** | Én kort, memorérbar setning eller formel — maks 25 ord. |
| 8 | **Kobling til teori-leksjon** | Leksjon-ID, leksjonstittel, og eventuelt utvidet teori-dokument. |

---

## Lengde og dybde

| Krav | Standard |
|------|----------|
| **Minimum lengde** | 150 ord totalt per spørsmål (alle seksjoner unntatt spørsmålsheader) |
| **Mål lengde** | 200–350 ord for Phase 1 |
| **Maks huskeregel** | 25 ord |
| **Minimum seksjoner med innhold** | Alle 8 — ingen tomme seksjoner |

### Ord teller ikke hvis …

- Teksten bare gjentar spørsmålet uten å lære noe nytt
- Hele forklaringen er én formel uten kontekst
- Eksempelet er generisk («i en krets») uten bransjekontekst

---

## Språk og tone

- **Norsk bokmål** — fagterminologi på norsk (volt, jordfeil, fordelingstavle)
- **Du-form** unngås — skriv nøytralt: «elektrikeren», «kandidaten», «montøren»
- **Presis fagterminologi** — bruk NEK/FEL-begreper korrekt (PE, ikke «jordleder» alene når du mener beskyttelsesjord)
- **Ingen engelske termer** med norsk alternativ tilgjengelig — skriv «personlig verneutstyr», ikke «PPE» (unntak: etablerte forkortelser som RCD, SELV, IP, TN)
- **Ingen humor eller nedlatende tone** — kandidaten skal føle seg respektert

---

## Seksjon-for-seksjon — skriveregler

### 1. Riktig svar

```
**Riktig svar:** B — 230 V
```

Alltid inkluder bokstav **og** full tekst. Appen kan stokke alternativer — teksten er primærnøkkelen.

### 2. Hvorfor riktig svar er riktig

- Start med *årsaken*, ikke med «det er riktig fordi det står i boka»
- Knytt til regel, norm, fysikk eller prosedyre
- Nevn **hvorfor kandidaten bør kunne dette** (sikkerhet, dimensjonering, lovkrav, feilsøking)

**Dårlig:** «230 V er riktig fordi det er standard spenning.»

**Bra:** «230 V fase–nøytral er riktig fordi norske boliger får nettspenning transformert til 230 V AC mellom fase og nøytral. Du må kjenne dette for å velge riktig utstyr, tolke målinger og skille fase–nøytral (230 V) fra fase–fase (400 V) ved komfyrkurs.»

### 3. Hva konseptet betyr

- Definer begrepet i klartekst
- Plasser det i større sammenheng (f.eks. «spenning er én av fire grunnstørrelser»)
- Unngå å bare skrive formel — forklar hva symbolene *betyr fysisk*

### 4. Praktisk eksempel fra elektrikerfaget

Eksempler skal være **konkrete og gjenkjennelige**:

| Domene | Eksempeltyper |
|--------|---------------|
| Bolig | Stikkontakt, bad/våtrom, kjøkken, garasje |
| Kurs | Komfyrkurs 3×230 V, belysningskurs B10, bad med 30 mA |
| Vern | B16 automat, 30 mA RCD, hovedvern, selektivitet |
| Måling | Multimeter, megger, spenningsprøver, strømtang |
| Installasjon | Fordelingstavle, TN-C-S, PE-terminering, kabel 3G2,5 |

**Dårlig:** «En elektriker måler spenning i en krets.»

**Bra:** «Ved feilsøking på en belysningskurs i stue kobler du multimeteret parallelt over lampeholderen. Viser det 230 V L–N mens bryteren er på, vet du at spenning når fram til holderen — feilen kan sitte i armatur eller ledning etter målepunktet.»

### 5. Typisk eksamensfelle

- Beskriv **konkret feilatferd**: feil formel, feil enhet, feil spenningstype (L–N vs L–L), glemt prosedyresteg
- Forklar *hvorfor* det er fristende å velge feil svar
- Referer til mønstre fra teoriprøve/ELE3030 der det er relevant

### 6. Hvorfor de andre svarene er feil

Format per feilalternativ:

```
- **C) 110 V** — 110 V er amerikansk standard. Eksamen tester norsk praksis (230 V).
```

Regler:

- List **kun feil alternativer** — hopp over riktig svar
- Start med alternativtekst i fet skrift
- Forklar *hvorfor nettopp dette* er feil — ikke «det er feil»
- Feilalternativer skal lære noe (typisk forveksling, feil enhet, feil prosedyre)

### 7. Huskeregel

- Én setning eller kort punktliste (maks 2 linjer)
- Skal kunne memoriseres og brukes under eksamen
- Kan være formel, rekkefølge, eller mnemonikk

**Eksempler:**

- «Norsk bolig: 230 V L–N, 400 V L–L.»
- «Avspenn → sikre → spenningsprøver → arbeid.»
- «Iz ≥ In ≥ Ib»

### 8. Kobling til teori-leksjon

Standardformat:

```
**Leksjon:** `modul/lesson-slug` — Leksjonstittel
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § slug (hvis finnes)
**Kompetansemål:** K05 (hvis kjent)
```

Minst leksjon-ID og tittel er obligatorisk.

---

## Stokking av alternativer

Appen kan stokke A–D. Derfor:

- **Aldri** skriv «alternativ B er alltid riktig»
- **Alltid** bruk full alternativtekst i seksjon 1 og 6
- Bokstav i seksjon 1 gjenspeiler **QUIZ_DRAFT** — ved import til database kan bokstav endres

---

## Faktasjekk

Forklaringer skal verifiseres mot:

1. [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) — fasit og spørsmålstekst
2. [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) — Sprint A (10 leksjoner)
3. [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) — Sprint B (10 leksjoner)
4. FEL / NEK 400 — ved lovhenvisning

Kjente kritiske presiseringer (Phase 1):

| Tema | Riktig |
|------|--------|
| SELV generelt | ≤ 50 V AC (PELV/SELV) |
| Sone 0 våtrom | ≤ 12 V AC SELV, 230 V forbudt |
| RCD personvern | 30 mA |
| Kabeldimensjonering FEL | § 22, § 23, § 27 (ikke § 11) |
| RCD type | Type AC vs type A (se utvidet teori) |

---

## Kvalitetsjekkliste (review)

Før publisering — hvert spørsmål skal passere:

- [ ] Alle 8 seksjoner er utfylt
- [ ] Minimum 150 ord totalt
- [ ] Minst ett praktisk eksempel fra elektrikerfaget
- [ ] Minst ett eksamensfelle identifisert
- [ ] Alle feil alternativer forklart (3 stk)
- [ ] Huskeregel er kort og memorérbar
- [ ] Leksjon-ID er korrekt
- [ ] Ingen fasit-lekkasje uten læring (ikke bare «A er riktig»)
- [ ] Ingen nye spørsmål eller endring av fasit
- [ ] Språk er norsk og faglig presist

---

## Versjonering

| Fil | Versjon | Beskrivelse |
|-----|---------|-------------|
| `QUIZ_EXPLANATIONS_PHASE1.md` | v1 (Sprint C) | 7-punkts forklaring |
| `QUIZ_EXPLANATIONS_PHASE1_V2.md` | v2 (Sprint D) | 8-punkts mikroleksjon, min. 150 ord |

Ved oppdatering: bump versjon i header og noter endring i commit/PR.

---

## Eksempel — full mikroleksjon (referanse)

Se **Spørsmål 26** i [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) som referanseimplementasjon av denne guiden.

---

## Referanser

- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)
- [QUIZ_EXPLANATIONS_PHASE1.md](./QUIZ_EXPLANATIONS_PHASE1.md) (v1)
- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md)
- [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md)
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)
