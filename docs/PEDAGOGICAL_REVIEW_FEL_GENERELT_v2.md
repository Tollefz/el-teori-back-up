# El-Teori — Pedagogisk review FEL generelt mikroleksjoner v2 (Phase 2)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md](./QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md) v2.0.0  
**Forrige:** [QUIZ_EXPLANATIONS_FEL_GENERELT_V1.md](./QUIZ_EXPLANATIONS_FEL_GENERELT_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md](./QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_FEL_GENERELT_v2.md](./QUIZ_REVIEW_FEL_GENERELT_v2.md)  
**Forrige pedagogisk review:** [PEDAGOGICAL_REVIEW_FEL_GENERELT.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT.md) v1.0.0

**Scope:** Pedagogisk re-audit etter lukking av v1-funn (FG27, FG35). Ingen SQL-endringer.

**Audit-script:** `scripts/audit_pedagogical_fel_generelt.mjs`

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
| Min ordtelling (§2–8) | **201 ord** (FG16) |
| Spørsmål under 200 ord (§2–8) | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst | **0** |
| Generisk distraktor-avslutning (§6) | **0** |
| Kompetansemål K05 / K08 | **22 / 18** ✅ |

### Samlet anbefaling

**Status: PASS — SAFE TO GENERATE SEED**

Alle 40 mikroleksjoner oppfyller 9-seksjonsformatet og pedagogiske minstekrav. Mål **40 PASS · 0 REVIEW · 0 REJECT** er **nådd**.

---

## Endringer v1 → v2

| ID | Seksjon | v1-funn | v2-endring |
|----|---------|---------|------------|
| **FG27** | §2 | «Alternativ A/B bytter om…» | Erstattet med full alternativtekst: «FEL = LOTO · FSE = dokumentasjon» og «FEL = personsikkerhet · FSE = anleggets kvalitet» |
| **FG35** | §8 Steg 3 | «Velg modulgrense D» | Erstattet med «Velg «Ikke denne modulens kjerne — pek til fel-forskrifter/NEK (beskyttelse)»» |

**Uendret:** Riktig svar, feilalternativer (§6), teori-koblinger (§9), øvrige 38 spørsmål.

---

## Spesialkontroll

| Kontroll | Resultat |
|----------|:--------:|
| Ingen A/B/C/D i brødtekst (§2–5, §7, §8) | ✅ **0 avvik** |
| Full alternativtekst i §6 | ✅ **40 / 40** |
| Ingen identiske distraktor-avslutninger (Vern F1) | ✅ **0** |
| Ingen Vern-style boilerplate | ✅ **0** |
| Meta-språk dominerer ikke | ✅ (~29 slug-henvisninger — P2) |
| Alle spørsmål §1–§9 | ✅ **360 / 360** |
| Alle spørsmål §7 + §8 | ✅ **40 / 40** |
| Alle spørsmål >200 ord §2–8 | ✅ **40 / 40** (min 201) |
| K05 / K08 | ✅ **22 / 18** |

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
| 1 | Pedagogisk kvalitet | **40 / 40** | Scenario-knyttet; FEL↔FSE/§12-skille konsekvent; bokstavfri etter v2 |
| 2 | Forklaringsdybde | **40 / 40** | Alle ≥201 ord i §2–8; snitt ~342 |
| 3 | Praktiske elektriker-eksempler | **40 / 40** | Montør, lærling, eier, formann i §4 |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 med elimineringssteg |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6 — ingen Vern copy-paste |
| 6 | Huskeregler hjelper | **40 / 40** | Korte, handlingsorienterte |
| 7 | Språk forståelig for lærlinger | **38 / 40** | Meta slug-navn i L6 — P2 |
| 8 | Repetisjon unngått | **39 / 40** | §8 Steg 1–4-mal OK; bevisst tematisk repetisjon |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **FG23** | L4 | 525 | Live side / nær spenning |
| **FG21** | L4 | 524 | Feil kursmerking |
| **FG29** | L5 | 444 | Eierendring kartlegging |
| **FG26** | L4 | 443 | Nær spenning scenario |
| **FG03** | L1 | 438 | Kontorbygg rolle-scenario |
| **FG01** | L1 | 433 | «Bare ett hull» |
| **FG22** | L4 | 430 | FSE lavspenning |
| **FG27** | L4 | 423 | FEL vs FSE — nå bokstavfri §2 |

---

## Svakeste mikroleksjoner (fortsatt PASS)

| ID | Leksjon | Ord §2–8 | Merknad |
|----|---------|:--------:|---------|
| **FG16** | L3 | 201 | Kortest — fortsatt ≥200 ord |
| **FG12** | L2 | 211 | Kontroll før erklæring |
| **FG17** | L3 | 216 | FEL vs. internkontroll |
| **FG18** | L3 | 232 | Gammel tavle + SJA |
| **FG11** | L2 | 234 | Vaskerom §14 |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt score |
|---------|:--------:|:----:|:------:|:-----------:|
| L1 `fel-formal-ansvar` | 6 | 6 | 0 | 10,0 |
| L2 `dokumentasjon-fel` | 7 | 7 | 0 | 10,0 |
| L3 `planlegging-risikovurdering` | 7 | 7 | 0 | 10,0 |
| L4 `arbeid-pa-elektriske-anlegg` | 7 | 7 | 0 | 10,0 |
| L5 `endringer-kontroll` | 6 | 6 | 0 | 10,0 |
| L6 `eksamen-feil-fel` | 7 | 7 | 0 | 10,0 |

---

## Re-audit — alle 40 spørsmål

| ID | Leksjon | Ord §2–8 | Status | Merknad |
|----|---------|:--------:|:------:|---------|
| FG01 | L1 | 433 | **PASS** | FEL virkeområde |
| FG02 | L1 | 406 | **PASS** | Faglig vs. ukyndig |
| FG03 | L1 | 438 | **PASS** | Kontorbygg rolle |
| FG04 | L1 | 398 | **PASS** | § 9 ansvar |
| FG05 | L1 | 360 | **PASS** | Roller |
| FG06 | L1 | 359 | **PASS** | Montør stopper |
| FG07 | L2 | 345 | **PASS** | § 12 plikt |
| FG08 | L2 | 290 | **PASS** | Samsvar ≠ tegning |
| FG09 | L2 | 277 | **PASS** | § 13 |
| FG10 | L2 | 274 | **PASS** | § 14 |
| FG11 | L2 | 234 | **PASS** | Vaskerom |
| FG12 | L2 | 211 | **PASS** | Kontroll før erklæring |
| FG13 | L2 | 251 | **PASS** | Internkontroll ≠ samsvar |
| FG14 | L3 | 253 | **PASS** | Stopp uten plan |
| FG15 | L3 | 239 | **PASS** | FEL vs. internkontroll |
| FG16 | L3 | 201 | **PASS** | Kortest |
| FG17 | L3 | 216 | **PASS** | FEL vs. SJA |
| FG18 | L3 | 232 | **PASS** | Gammel tavle |
| FG19 | L3 | 289 | **PASS** | Lærling alene |
| FG20 | L3 | 262 | **PASS** | Feil påstand |
| FG21 | L4 | 524 | **PASS** | Feil kursmerking |
| FG22 | L4 | 430 | **PASS** | FSE lavspenning |
| FG23 | L4 | 525 | **PASS** | Live side |
| FG24 | L4 | 399 | **PASS** | § 23 distraktor |
| FG25 | L4 | 408 | **PASS** | Nær spenning |
| FG26 | L4 | 443 | **PASS** | FSE arbeidsregler |
| FG27 | L4 | 423 | **PASS** | FEL vs FSE · v2 §2 fix |
| FG28 | L5 | 420 | **PASS** | Etterpå-godkjenning |
| FG29 | L5 | 444 | **PASS** | Eierendring |
| FG30 | L5 | 408 | **PASS** | Signering uten grunnlag |
| FG31 | L5 | 392 | **PASS** | Kontrollansvar |
| FG32 | L5 | 326 | **PASS** | Oppdatert doc |
| FG33 | L5 | 400 | **PASS** | NEK 405 vs § 12 |
| FG34 | L6 | 338 | **PASS** | Integrert scenario |
| FG35 | L6 | 301 | **PASS** | Modulgrense RCD · v2 §8 fix |
| FG36 | L6 | 350 | **PASS** | NEK ≠ lov |
| FG37 | L6 | 310 | **PASS** | Modulgrense § 21 |
| FG38 | L6 | 313 | **PASS** | 5-stegs sjekkliste |
| FG39 | L6 | 310 | **PASS** | Eier ≠ montør fri |
| FG40 | L6 | 248 | **PASS** | Sammensatt stopp |

---

## Observasjoner (P2 — valgfri, blokkerer ikke PASS)

### O1 — HTML-kommentarer (6 stk)

Pipeline-artefakter (`<!-- FG*_CONTINUE -->`). Fjernes ved seed/sync.

### O2 — Meta-språk (~29 forekomster)

Interne slug-navn i L6-modulgrense — kosmetisk for ren ELE3030-tekst.

---

## Import-gate

| Gate | Krav | Status |
|------|------|:------:|
| G1 | 40 PASS | ✅ |
| G2 | 0 REJECT | ✅ |
| G3 | Alle §1–§9 | ✅ |
| G4 | Alle ≥200 ord §2–8 | ✅ |
| G5 | Ingen Vern §6-boilerplate | ✅ |
| G6 | Ingen A/B/C/D brødtekst | ✅ |
| G7 | K05=22 · K08=18 | ✅ |
| G8 | Quiz v1.0.1 konsistent | ✅ |

**Import-gate: ÅPEN**

---

## Konklusjon

| | |
|---|---|
| **PASS** | **40 / 40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Nådd** |
| **Score** | **10,0 / 10** |
| **Sterkeste** | FG23, FG21, FG29, FG26, FG03 |
| **Svakeste (PASS)** | FG16, FG12, FG17 |

**Anbefaling: SAFE TO GENERATE SEED** — mikroleksjonspakken er pedagogisk importklar.

**Godkjent for videre produksjon:** 2026-06-14

---

## Referanser

- [QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md](./QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md)
- [PEDAGOGICAL_REVIEW_FEL_GENERELT.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT.md)
- [PEDAGOGICAL_REVIEW_KRETSSKJEMA.md](./PEDAGOGICAL_REVIEW_KRETSSKJEMA.md)
- [PEDAGOGICAL_REVIEW_MAALING_v2.md](./PEDAGOGICAL_REVIEW_MAALING_v2.md)
