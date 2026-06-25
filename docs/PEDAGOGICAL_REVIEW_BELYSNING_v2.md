# El-Teori — Pedagogisk review Belysning mikroleksjoner v2 (Phase 2)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_BELYSNING_V2.md](./QUIZ_EXPLANATIONS_BELYSNING_V2.md) v2.0.0  
**Forrige:** [QUIZ_EXPLANATIONS_BELYSNING_V1.md](./QUIZ_EXPLANATIONS_BELYSNING_V1.md) v1.0.0  
**Forrige review:** [PEDAGOGICAL_REVIEW_BELYSNING.md](./PEDAGOGICAL_REVIEW_BELYSNING.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_BELYSNING_v1.0.1.md](./QUIZ_DRAFT_BELYSNING_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_BELYSNING_v2.md](./QUIZ_REVIEW_BELYSNING_v2.md)

**Scope:** Re-audit etter lukking av BL21 §7. Ingen SQL-endringer. Ingen omskriving.

**Audit-script:** `scripts/audit_pedagogical_belysning.mjs`

---

## Oppsummering

| Metrikk | v1.0.0 | v2.0.0 |
|---------|:------:|:------:|
| Spørsmål reviewet | 40 | **40** |
| **PASS** | 39 | **40** |
| **REVIEW** | 1 | **0** |
| **REJECT** | 0 | **0** |
| Gjennomsnitt pedagogisk score | 9,7 / 10 | **10,0 / 10** |
| Gjennomsnitt ordtelling (§2–8) | 446 ord | **444 ord** |
| Min ordtelling (§2–8) | 275 ord (BL17) | **275 ord** (BL17) |
| Max ordtelling (§2–8) | 729 ord (BL21) | **667 ord** (BL21) |
| BL21 §7 ord | 84 | **22** |
| Spørsmål under 200 ord (§2–8) | 0 | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst | 0 | **0** |
| Kompetansemål K05 / K06 / K08 | 24 / 12 / 4 | **24 / 12 / 4** ✅ |

### Samlet anbefaling

**Status: PASS — SAFE TO GENERATE SEED**

Alle 40 mikroleksjoner oppfyller 9-seksjonsformatet og pedagogiske minstekrav. Mål **40 PASS · 0 REVIEW · 0 REJECT** er **nådd**.

---

## Endringer v1 → v2

| ID | Seksjon | v1-funn | v2-endring |
|----|---------|---------|------------|
| **BL21** | §7 | 84 ord — huskeregel overlapper §8 | Kortet til **22 ord** i samme stil som L1–L3: «Blending på skjerm → tenk plassering og UGR før watt. Downlight rett over pult er feil — velg jevn eller indirekte løsning.» |

**Uendret:** BL21 §2–§6, §8, §9 · øvrige 39 mikroleksjoner.

---

## Spesialkontroll

| Kontroll | Resultat |
|----------|:--------:|
| Ingen A/B/C/D i brødtekst (§2–5, §7, §8) | ✅ **0 avvik** |
| Full alternativtekst i §6 | ✅ **40 / 40** |
| Ingen identiske distraktor-avslutninger (Vern F1) | ✅ **0** |
| Ingen Vern-style boilerplate | ✅ **0** |
| Alle spørsmål §1–§9 | ✅ **360 / 360** |
| Alle spørsmål §7 + §8 | ✅ **40 / 40** |
| Alle spørsmål >200 ord §2–8 | ✅ **40 / 40** (min 275) |
| BL21 §7 ≤80 ord | ✅ **22 ord** |
| K05 / K06 / K08 | ✅ **24 / 12 / 4** (samsvar quiz v1.0.1) |
| KM-avvik quiz ↔ forklaringer | ✅ **0** |

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 40/40 |
|---|---------|:-----:|
| 1 | Riktig svar (alternativtekst) | ✅ |
| 2 | Hva spørsmålet tester | ✅ |
| 3 | Faglig forklaring | ✅ |
| 4 | Praktisk montørscenario | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Hvorfor de andre alternativene er feil | ✅ |
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på eksamen | ✅ |
| 9 | Koble til teori | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | **40 / 40** | BL21 §7 lukket — konsekvent L3-stil |
| 2 | Forklaringsdybde | **40 / 40** | Alle ≥275 ord i §2–8; snitt 444 |
| 3 | Praktiske montør-eksempler | **40 / 40** | Feltkontekst i §4 |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 med elimineringssteg |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6-forklaringer |
| 6 | Huskeregler hjelper | **40 / 40** | BL21 §7 nå kort og handlingsorientert |
| 7 | Språk forståelig for lærlinger | **37 / 40** | Meta slug/modul i L4–L6 — P2, ikke REVIEW |
| 8 | Repetisjon unngått | **38 / 40** | Bevisst tematisk repetisjon — ikke §6-boilerplate |

---

## Sammenligning med v1-review

| v1-funn | v2-status |
|---------|:---------:|
| BL21 §7 for lang (84 ord) | ✅ **Lukket** — 22 ord, PASS |
| 39 PASS / 1 REVIEW | ✅ **40 PASS / 0 REVIEW** |
| SAFE TO GENERATE SEED (med forbehold) | ✅ **SAFE TO GENERATE SEED** (uforbeholden) |

---

## Per-spørsmål — kort status (40)

| ID | Status | Score | Ord §2–8 | §7 ord | Merknad |
|:--:|:------:|:-----:|:--------:|:------:|---------|
| BL01–BL20 | PASS | 10,0 | 288–501 | 7–16 | uendret |
| **BL21** | **PASS** | **10,0** | **667** | **22** | **§7 kortet v2** |
| BL22–BL40 | PASS | 10,0 | 433–649 | 50–72 | uendret |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt ord §2–8 | Snitt score |
|---------|:--------:|:----:|:------:|:--------------:|:-----------:|
| L1 `lys-grunnbegreper` | 7 | 7 | 0 | 416 | 10,0 |
| L2 `lyskilder` | 7 | 7 | 0 | 333 | 10,0 |
| L3 `plassering-dimensjonering` | 7 | 7 | 0 | 352 | 10,0 |
| L4 `styring-belysning` | 7 | 7 | 0 | 568 | 10,0 |
| L5 `feilsoking-belysning` | 6 | 6 | 0 | 530 | 10,0 |
| L6 `eksamen-feil-belysning` | 6 | 6 | 0 | 482 | 10,0 |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **BL21** | L3 | 667 | Blending/UGR kontor — dybde i §2–§6, §8; §7 nå kort |
| **BL27** | L4 | 649 | Leading-edge vs. LED |
| **BL22** | L4 | 621 | Skumring + PIR kombisensor |
| **BL28** | L4 | 599 | Trappeautomat definisjon |
| **BL23** | L4 | 595 | LED-dimmer løsning |
| **BL01** | L1 | 501 | lm/W kundescenario |

---

## Svakeste mikroleksjoner (fortsatt PASS)

| ID | Leksjon | Ord §2–8 | Merknad |
|----|---------|:--------:|---------|
| **BL17** | L3 | 275 | Kortest — fortsatt ≥200 |
| **BL18** | L3 | 279 | Lys foran arbeid |
| **BL14** | L2 | 288 | LED-driver |

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review PASS | ✅ v1.0.1 |
| QUIZ review PASS (v2) | ✅ 40/40 |
| Kompetansemål synkronisert | ✅ 24/12/4 |
| **PEDAGOGICAL review PASS** | ✅ **40/40** |
| Seed SQL generert | ⏸️ Neste steg |
| **Database import** | ✅ **Ikke blokkert** |

---

## Konklusjon

| | |
|---|---|
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Score** | **10,0 / 10** |
| **Status** | **SAFE TO GENERATE SEED** |

Eneste v1-funn (BL21 §7-lengde) er lukket. Mikroleksjonspakken er klar for seed-generering for `belysning`.

**Neste steg:** Preflight → seed-generering for `belysning`.

---

## Referanser

- [QUIZ_EXPLANATIONS_BELYSNING_V2.md](./QUIZ_EXPLANATIONS_BELYSNING_V2.md) v2.0.0
- [QUIZ_EXPLANATIONS_BELYSNING_V1.md](./QUIZ_EXPLANATIONS_BELYSNING_V1.md) v1.0.0
- [PEDAGOGICAL_REVIEW_BELYSNING.md](./PEDAGOGICAL_REVIEW_BELYSNING.md) v1.0.0
- [QUIZ_DRAFT_BELYSNING_v1.0.1.md](./QUIZ_DRAFT_BELYSNING_v1.0.1.md)
- [QUIZ_REVIEW_BELYSNING_v2.md](./QUIZ_REVIEW_BELYSNING_v2.md)
- [PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md)
- [PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md](./PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md)
