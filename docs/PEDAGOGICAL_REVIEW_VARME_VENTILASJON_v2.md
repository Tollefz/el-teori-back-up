# El-Teori — Pedagogisk review Varme og ventilasjon mikroleksjoner v2 (Phase 2)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md) v2.0.0  
**Forrige:** [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md](./QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2  
**Faglig quiz-review:** [QUIZ_REVIEW_VARME_VENTILASJON_v2.md](./QUIZ_REVIEW_VARME_VENTILASJON_v2.md) v1.0.1  
**Forrige pedagogisk review:** [PEDAGOGICAL_REVIEW_VARME_VENTILASJON.md](./PEDAGOGICAL_REVIEW_VARME_VENTILASJON.md) v1.0.0

**Scope:** Pedagogisk re-audit etter lukking av v1-funn (VV19 §8). Ingen SQL-endringer.

**Audit-script:** `scripts/audit_pedagogical_varme_ventilasjon.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **20** |
| **PASS** | **20** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **10,0 / 10** |
| Gjennomsnitt ordtelling (§2–8) | **328 ord** |
| Min ordtelling (§2–8) | **266 ord** (VV18) |
| Max ordtelling (§2–8) | **479 ord** (VV01) |
| Spørsmål under 200 ord (§2–8) | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst §2–8 | **0** |
| Generisk distraktor-avslutning (§6) | **0** |
| Vern-style boilerplate | **0** |
| Kompetansemål K05 / K06 / K08 | **10 / 8 / 2** ✅ |
| KM-avvik quiz v1.0.1 ↔ forklaringer | **0** |

### Samlet anbefaling

**Status: PASS — SAFE TO GENERATE SEED**

Alle 20 mikroleksjoner oppfyller 9-seksjonsformatet og pedagogiske minstekrav. Mål **20 PASS · 0 REVIEW · 0 REJECT** er **nådd**.

---

## Endringer v1 → v2

| ID | Seksjon | v1-funn | v2-endring |
|----|---------|---------|------------|
| **VV19** | §8 Steg 3 | «Velg C.» | Erstattet med «Velg påstanden om at elektriker dimensjonerer alltid luftmengde i m³/h for boligaggregat.» |

**Uendret:** §1–§7, §6, §9, kompetansemål, teori-koblinger og øvrige 19 spørsmål (ordtelling VV19 §2–8: 285 → 295 etter §8-utvidelse).

---

## Spesialkontroll (10 punkter)

| # | Kontroll | v1 | v2 |
|---|----------|:--:|:--:|
| 1 | Alle spørsmål §1–§9 | ✅ | ✅ |
| 2 | Alle spørsmål §7 + §8 | ✅ | ✅ |
| 3 | Alle §2–8 > 200 ord | ✅ | ✅ |
| 4 | Ingen A/B/C/D i brødtekst §2–8 | ⚠️ 1 | ✅ **0** |
| 5 | Full alternativtekst i §6 | ✅ | ✅ |
| 6 | Unike distraktor-forklaringer | ✅ | ✅ |
| 7 | Ingen Vern-style boilerplate | ✅ | ✅ |
| 8 | Ingen identiske §6-avslutninger | ✅ | ✅ |
| 9 | K05 / K06 / K08 = 10/8/2 | ✅ | ✅ |
| 10 | §9 → korrekt teori-leksjon | ✅ | ✅ |

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 20/20 |
|---|---------|:-----:|
| 1 | Spørsmål | ✅ |
| 2 | Faglig forklaring | ✅ |
| 3 | Hvorfor riktig svar er riktig | ✅ |
| 4 | Praktisk montørperspektiv | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Forklaring av alle alternativer | ✅ |
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på prøven | ✅ |
| 9 | Kobling til teori | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat |
|---|-----------|:--------:|
| 1 | Pedagogisk kvalitet | **20 / 20** |
| 2 | Forklaringsdybde | **20 / 20** |
| 3 | Praktiske montør-eksempler | **20 / 20** |
| 4 | Eksamensrelevans | **20 / 20** |
| 5 | Feilalternativer forklart godt | **20 / 20** |
| 6 | Huskeregler hjelper | **20 / 20** |
| 7 | Språk forståelig for lærlinger | **18 / 20** (P2 meta-språk modulgrense) |
| 8 | Repetisjon unngått | **20 / 20** |

---

## Per-spørsmål — klassifisering

| ID | Status | Score | Leksjon | Ord §2–8 | KM |
|:--:|:------:|:-----:|---------|:--------:|:--:|
| VV01 | PASS | 10,0 | L1 | 479 | K06 |
| VV02 | PASS | 10,0 | L1 | 410 | K06 |
| VV03 | PASS | 10,0 | L1 | 358 | K05 |
| VV04 | PASS | 10,0 | L2 | 362 | K05 |
| VV05 | PASS | 10,0 | L2 | 340 | K05 |
| VV06 | PASS | 10,0 | L2 | 328 | K05 |
| VV07 | PASS | 10,0 | L2 | 324 | K05 |
| VV08 | PASS | 10,0 | L2 | 305 | K08 |
| VV09 | PASS | 10,0 | L3 | 333 | K05 |
| VV10 | PASS | 10,0 | L3 | 310 | K06 |
| VV11 | PASS | 10,0 | L3 | 332 | K06 |
| VV12 | PASS | 10,0 | L4 | 314 | K05 |
| VV13 | PASS | 10,0 | L4 | 308 | K06 |
| VV14 | PASS | 10,0 | L4 | 328 | K06 |
| VV15 | PASS | 10,0 | L4 | 279 | K05 |
| VV16 | PASS | 10,0 | L5 | 305 | K05 |
| VV17 | PASS | 10,0 | L5 | 305 | K08 |
| VV18 | PASS | 10,0 | L5 | 266 | K05 |
| VV19 | PASS | 10,0 | L6 | 295 | K06 |
| VV20 | PASS | 10,0 | L6 | 280 | K06 |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt ord §2–8 | Snitt score |
|---------|:--------:|:----:|:------:|:--------------:|:-----------:|
| L1 `varmeprinsipper` | 3 | 3 | 0 | 416 | 10,0 |
| L2 `elektrisk-oppvarming` | 5 | 5 | 0 | 332 | 10,0 |
| L3 `ventilasjon-grunnlag` | 3 | 3 | 0 | 325 | 10,0 |
| L4 `styring-og-regulering` | 4 | 4 | 0 | 307 | 10,0 |
| L5 `feilsoking-varme-ventilasjon` | 3 | 3 | 0 | 292 | 10,0 |
| L6 `eksamen-feil-varme` | 2 | 2 | 0 | 288 | 10,0 |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **VV01** | L1 | 479 | Konveksjon + varmetap vindu |
| **VV02** | L1 | 410 | Varmetap/atferd — K06 |
| **VV04** | L2 | 362 | Panelovn brannsikkerhet |
| **VV03** | L1 | 358 | Ledning vs. konveksjon |

---

## Svakeste mikroleksjoner (fortsatt PASS)

| ID | Leksjon | Ord §2–8 | Merknad |
|----|---------|:--------:|---------|
| **VV18** | L5 | 266 | Kortest — fortsatt ≥200 |
| **VV20** | L6 | 280 | Integrert bad-scenario |
| **VV15** | L4 | 279 | KNX distraktor |
| **VV19** | L6 | 295 | v2-fix — nå full PASS |

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review PASS | ✅ v1.0.2 |
| QUIZ review PASS (v2) | ✅ 20/20 |
| Kompetansemål synkronisert | ✅ 10/8/2 |
| **PEDAGOGICAL review v2** | ✅ **20 PASS / 0 REVIEW** |
| Seed SQL generert | ⏸️ Neste steg |
| **Database import** | ✅ **Ikke blokkert** |

---

## Konklusjon

| | v1 | v2 |
|---|:--:|:--:|
| **PASS** | 19 | **20** |
| **REVIEW** | 1 | **0** |
| **REJECT** | 0 | **0** |
| **Score** | 9,9 / 10 | **10,0 / 10** |
| **Status** | REVIEW REQUIRED | **SAFE TO GENERATE SEED** |

VV19 §8-lukking fjerner eneste blokkerende funn. Pakken er klar for seed-generering.

**Neste steg:** Preflight → seed (`phase2_varme_ventilasjon_*.sql`).

---

## Referanser

- [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md)
- [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md)
- [PEDAGOGICAL_REVIEW_VARME_VENTILASJON.md](./PEDAGOGICAL_REVIEW_VARME_VENTILASJON.md) v1.0.0
- [PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md) — lukkingsmal
- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2
