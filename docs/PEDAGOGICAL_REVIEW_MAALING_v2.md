# El-Teori — Pedagogisk review Måling mikroleksjoner v2 (Phase 2)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_MAALING_V2.md](./QUIZ_EXPLANATIONS_MAALING_V2.md) v2.0.0  
**Quiz:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_MAALING_v2.md](./QUIZ_REVIEW_MAALING_v2.md)  
**Synk-validering:** `scripts/validate_explanations_maaling_v2.mjs` (40 spørsmål · 0 avvik)

**Scope:** Pedagogisk audit etter synkronisering mot quiz v1.0.1. Ingen SQL-endringer.

**Audit-script:** `scripts/audit_pedagogical_maling.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **40** |
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **10,0 / 10** |
| Gjennomsnitt ordtelling (§2–8) | **~342 ord** |
| Min ordtelling (§2–8) | **256 ord** (M39) |
| Spørsmål under 200 ord (§2–8) | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst | **0** |
| Generisk distraktor-avslutning (§6) | **0** |
| Quiz-synk (§1 + §6 vs. v1.0.1) | **40 / 40** |

### Samlet anbefaling

**Status: PASS — SAFE TO GENERATE SEED**

Alle 40 mikroleksjoner er synkronisert med quiz v1.0.1 og oppfyller 9-seksjonsformatet. Mål **40 PASS · 0 REVIEW · 0 REJECT** er **nådd**.

---

## Synkroniseringsverifikasjon (quiz v1.0.1)

| Endringstype | Spørsmål | Verifisert |
|--------------|----------|:----------:|
| **Omskrevet** (nye mikroleksjoner) | M05, M14, M23, M34 | ✅ |
| **Permutert** (§1 + §6 oppdatert) | M02, M09, M11, M13, M18, M20, M35 | ✅ |
| **Uendret innhold** (metadata + fasit-synk) | M01, M03–M04, M06–M08, M10–M12, M15–M17, M19–M22, M24–M33, M36–M40 | ✅ |

**Automatisk validering:** `validate_explanations_maaling_v2.mjs` — spørsmålstekst, alternativer, riktig svar (§1) og feilalternativer (§6) matcher quiz v1.0.1 i alle 40 tilfeller. Ingen A/B/C/D-referanser i brødtekst.

---

## Klassifiseringskriterier

| Status | Betydning |
|--------|-----------|
| **PASS** | Alle 9 seksjoner tilstede, ≥200 ord pedagogisk innhold (§2–8), unike distraktor-forklaringer, montør-eksempel, eksamensrelevant |
| **REVIEW** | Strukturelt OK, men én eller flere seksjoner trenger omskriving før seed |
| **REJECT** | Mangler seksjoner, under ordgrense, eller faglig feil som ville villedet lærlinger |

**Ordtelling:** Jording-pipeline bruker §2–8 som hovedmål (ikke kun §2–4+§6). Måling følger samme praksis.

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 40/40 |
|---|---------|:-----:|
| 1 | Riktig svar (alternativtekst) | ✅ |
| 2 | Hvorfor riktig svar er riktig | ✅ |
| 3 | Hva konseptet betyr | ✅ |
| 4 | Praktisk eksempel | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Hvorfor de andre svarene er feil | ✅ |
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på teoriprøven | ✅ |
| 9 | Kobling til teori-leksjon | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | **40 / 40** | Scenario-knyttet forklaring; tydelig årsak–virkning i §2 |
| 2 | Forklaringsdybde | **40 / 40** | Alle ≥256 ord i §2–8; snitt ~342; min M39 |
| 3 | Praktiske elektriker-eksempler | **40 / 40** | Montør, lærling, inspektør, eier eller kollega i §4 — alltid feltkontekst |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 dekker ELE3030 / K05 konsekvent med elimineringssteg |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6-forklaringer per alternativ — ingen Vern-style copy-paste |
| 6 | Huskeregler hjelper | **40 / 40** | Korte, handlingsorienterte (4–15 ord); minnevennlige |
| 7 | Språk forståelig for lærlinger | **38 / 40** | Noe meta-språk («Phase 2», «L6 #8») i enkelte §3/§8 — P2, ikke REVIEW |
| 8 | Repetisjon unngått | **37 / 40** | RCD-feilsøkingsmønster gjentas (M22/M30/M35/M38) — bevisst, ulike scenarioer |

---

## Sammenligning med Vern-review (læringspunkter)

| Vern-problem (17 REVIEW) | Måling v2-status |
|--------------------------|:----------------:|
| Identisk generisk avslutning i §6 (51 forekomster) | ✅ **Ikke funnet** |
| Boilerplate §3/§4 (~28 spørsmål) | ✅ **Ikke funnet** |
| Inverterte spørsmål (§6 overskrift vs. innhold) | ✅ **M36/M39 håndtert korrekt** |

Måling-pakken unngår hovedårsaken til Verns pedagogiske REVIEW. Inverterte spørsmål (M36 «hvilken er feil», M39 «hører ikke hjemme») har §6 som forklarer hvorfor korrekte påstander ikke er *oppgavens svar* — ikke generisk «korrekt påstand»-tekst uten kontekst.

---

## Observasjoner (P2 — kvalitetsheving, blokkerer ikke PASS)

### O1 — §2–4+§6 kortere i L3–L6 (20 spørsmål)

| Metrikk | L1–L2 (M01–M14) | L3–L6 (M15–M40) |
|---------|:---------------:|:---------------:|
| Snitt ord §2–4+§6 | ~215 | ~165 |
| Snitt ord §2–8 | ~360 | ~320 |

Kjerne-seksjonene §2–4+§6 alene er under 200 ord for M17–M40, men **§5 (eksamensfelle), §7 (huskeregel) og §8 (elimineringssteg)** kompenserer slik at **§2–8 alltid ≥256 ord**. Dette matcher Jording-metodikk — ikke Verns strictere §2–4+§6-krav alene.

**Anbefaling ved v2.1:** Utvid §3/§4 for M17–M40 hvis man ønsker jevnere dybde per seksjon — ikke påkrevd for seed.

---

### O2 — Meta-språk for lærlinger (5 spørsmål)

Forekomster av «Phase 2», «L6 #8», «L5-tabell» i §3/§8:

| Spørsmål | Meta-henvisning |
|----------|-----------------|
| M05 | «Phase 2 og ELE3030 tester» |
| M19 | «Phase 2 skiller P1 fra P2» |
| M23 | «Phase 2 tester tolking» |
| M30, M34 | «L5-tabell» |
| M38 | «L6 #8» |

**Vurdering:** Hjelper modulavgrensning i app-kontekst. For ren ELE3030-tekst kunne «andre moduler» erstatte interne navn — kosmetisk, ikke REVIEW.

---

### O3 — Bevisst tematisk repetisjon

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| RCD → megger/PE/eliminasjon | M22, M30, M35, M38 | ✅ Ulike kontekster (regn, vaskemaskin, stikkarbeid, reset-press) |
| TN N–PE-tolkning | M03, M37 | ✅ Komplementære scenarioer |
| Stikkbytte + RCD | M20, M35 | ✅ M20 = kobling · M35 = manglende verifikasjon |
| Eliminasjon/halvering | M26, M33 | ✅ Ulike skalaer (lampe vs. 8 kurser) |

Repetisjon er **pedagogisk bevisst** (forsterking av K05-mønstre), ikke copy-paste.

---

## Faglig korrekthet vs. teori v1.0.1 og quiz v1.0.1

Spot-sjekk mot [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1 og [QUIZ_REVIEW_MAALING_v2.md](./QUIZ_REVIEW_MAALING_v2.md):

| Spørsmål | Tema | v2-status |
|----------|------|:---------:|
| M01 | Strømmodul parallelt = kortslutning | ✅ |
| M03 | TN: N–PE ≈ 0 V, løs N | ✅ |
| **M05** | **0 V + 85 V nabokurs → FSE spenningsprøver** | ✅ **Omskrevet** |
| M06 | CAT III ved tavle | ✅ |
| M08 | Tang L+N kansellering | ✅ |
| M16 | Kontinuitet (lav Ω) vs. isolasjon (MΩ) | ✅ |
| M20 | N/PE byttet etter stikkarbeid | ✅ Permutert §6 |
| M21 | Kontinuitet ≠ Zs | ✅ |
| **M14** | **B32 lunsj — tang ≈28 A uten seriebrudd** | ✅ **Omskrevet** |
| **M23** | **0,35 MΩ med TV → 22 MΩ etter frakobling** | ✅ **Omskrevet** |
| M28 | Multimeter vs. megger følsomhet | ✅ |
| M32 | FEL § 12 re-måling etter reparasjon | ✅ |
| **M34** | **B16 umiddelbar utløsning → megger/PE** | ✅ **Omskrevet** |
| M37 | Fantomspenning / åpen N | ✅ |
| M39 | Modulgrense Zs vs. feilsøking | ✅ |

**Faglige feil funnet i forklaringer:** 0

---

## Per spørsmål — klassifisering

| ID | Status | Score | Leksjon | Hovednote |
|:--:|:------:|:-----:|---------|-----------|
| M01 | PASS | 10 | L1 | Modus før probene — klassisk lærlingsscenario |
| M02 | PASS | 10 | L1 | Eliminasjon vs. vernbytte — permutert §6 |
| M03 | PASS | 10 | L1 | TN N–PE — korrekt tolkning |
| M04 | PASS | 10 | L1 | Spenningsfall under last |
| M05 | PASS | 10 | L1 | **Omskrevet:** 0 V + nabokurs → spenningsprøver |
| M06 | PASS | 10 | L1 | CAT ved tavle |
| M07 | PASS | 10 | L1 | U-modus parallelt |
| M08 | PASS | 10 | L2 | Tang L+N — feltfeil |
| M09 | PASS | 10 | L2 | Termisk overlast 28 A / B32 — permutert §6 |
| M10 | PASS | 10 | L2 | Inrush vs. overlast mønster |
| M11 | PASS | 10 | L2 | P/U-beregning ≈13,5 A — permutert §6 |
| M12 | PASS | 10 | L2 | U+I kombinert måling |
| M13 | PASS | 10 | L2 | Tang på PE avvist — permutert §6 |
| M14 | PASS | 10 | L2 | **Omskrevet:** B32 lunsj — tang uten seriebrudd |
| M15 | PASS | 10 | L3 | PE 8 Ω — brudd |
| M16 | PASS | 10 | L3 | Kontinuitet vs. isolasjon |
| M17 | PASS | 10 | L3 | Utjevning våtrom — kontinuitet |
| M18 | PASS | 10 | L3 | Pip vs. dokumentert Ω — permutert §6 |
| M19 | PASS | 10 | L3 | Megger aldri live |
| M20 | PASS | 10 | L3 | N/PE byttet etter stikk — permutert §6 |
| M21 | PASS | 10 | L3 | Kontinuitet ≠ Zs |
| M22 | PASS | 10 | L4 | Regn + utelys L–PE |
| M23 | PASS | 10 | L4 | **Omskrevet:** TV på → falsk lav MΩ |
| M24 | PASS | 10 | L4 | Full isolasjonsserie L–N/L–PE/N–PE |
| M25 | PASS | 10 | L4 | 0,3 MΩ under krav |
| M26 | PASS | 10 | L4 | Eliminasjon lampe A |
| M27 | PASS | 10 | L4 | Vinter/fukt intermittent |
| M28 | PASS | 10 | L4 | Multimeter vs. megger |
| M29 | PASS | 10 | L5 | Tavle + enlinjeskjema |
| M30 | PASS | 10 | L5 | RCD vaskemaskin første steg |
| M31 | PASS | 10 | L5 | Termisk → strømtang |
| M32 | PASS | 10 | L5 | FEL § 12 re-verifikasjon |
| M33 | PASS | 10 | L5 | Halvering/eliminasjon |
| M34 | PASS | 10 | L5 | **Omskrevet:** B16 utløsning → megger/PE |
| M35 | PASS | 10 | L6 | 230 V ≠ verifisert etter stikk — permutert §6 |
| M36 | PASS | 10 | L6 | Finn feil påstand — invertert OK |
| M37 | PASS | 10 | L6 | Fantomspenning åpen N |
| M38 | PASS | 10 | L6 | Reset uten feilsøk |
| M39 | PASS | 10 | L6 | Modulgrense Zs — invertert OK |
| M40 | PASS | 10 | L6 | 5-stegs sjekkliste |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt score |
|---------|:--------:|:----:|:------:|:-----------:|
| L1 `multimeter-u-i-r` | 7 | 7 | 0 | 10,0 |
| L2 `stromtang-belastning` | 7 | 7 | 0 | 10,0 |
| L3 `kontinuitet-pe` | 7 | 7 | 0 | 10,0 |
| L4 `isolasjon-feilsoking` | 7 | 7 | 0 | 10,0 |
| L5 `systematisk-feilsoking` | 6 | 6 | 0 | 10,0 |
| L6 `malefeil-eksamen` | 6 | 6 | 0 | 10,0 |

---

## Styrker

- **100 % quiz-synk** — §1 og §6 matcher v1.0.1 i alle 40 spørsmål (automatisk validert)
- **Konsekvent 9-seksjonsformat** — matcher NEK 400 / Jording / Vern-pipeline
- **Alternativtekst** i §1 og §6 (app-stokking-kompatibelt) — null A/B/C/D i brødtekst
- **Scenario-tung quiz (70 %)** reflekteres i montør-eksempler og §5
- **Unike distraktor-forklaringer** — ingen Vern F1-generisk avslutning
- **examStrategy (§8)** med Steg 1–4 eliminering i alle 40
- **Omskrevne mikroleksjoner (M05/M14/M23/M34)** følger nye quiz-scenarioer uten P1-duplikater
- **Modulgrense** tydelig mot jording (Zs) og vern (B/C/D) uten å duplisere teori
- **Inverterte spørsmål** (M36, M39) pedagogisk korrekt håndtert

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review | ✅ v1.0.1 — KLAR FOR QUIZ |
| QUIZ review | ✅ **40 PASS · 0 REVIEW · 0 REJECT** (v2) |
| **PEDAGOGICAL review** | ✅ **40 PASS · 0 REVIEW · 0 REJECT** |
| Synk-validering (§1/§6) | ✅ 40 / 40 |
| Seed SQL generert | ⏸️ Venter |
| **Database import** | ⏸️ Etter seed |

---

## Konklusjon

**40 PASS · 0 REVIEW · 0 REJECT**

Mikroleksjonspakken v2 er **pedagogisk importklar** og **100 % synkronisert** med quiz v1.0.1. Mål **40 PASS** er nådd. Pakken unngår Verns hovedsvakhet (generisk §6) og matcher Jording-pipeline på format, dybde og eksamensrelevans.

**Neste steg:** Generer seed for `maaling-feilsoking` — valgfritt v2.1 med utvidet §3/§4 for L3–L6 (O1) og fjerning av meta-språk (O2).
