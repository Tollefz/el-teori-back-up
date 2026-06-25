# El-Teori — Quiz-review Vern-modulen (Phase 2) — Re-audit v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (post-korreksjon)  
**Kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)  
**Forrige review:** [QUIZ_REVIEW_VERN.md](./QUIZ_REVIEW_VERN.md) v1.0.0  
**Teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1

**Scope:** Re-audit etter v1.0.1-korreksjoner. Ingen SQL/seed.

---

## 1. Oppsummering

| Metrikk | v1.0.0 | v2.0.0 |
|---------|:------:|:------:|
| **PASS** | 33 | **40** |
| **REVIEW** | 7 | **0** |
| **REJECT** | 0 | **0** |
| **Samlet score** | 8,6 / 10 | **9,3 / 10** |
| Fasitfordeling A/B/C/D | 3/36/1/0 | **10/10/10/10** |

### Samlet anbefaling

**Status: IMPORTKLAR — 40 PASS · 0 REVIEW · 0 REJECT**

Alle funn fra v1-review er lukket. Quizsettet er klart for mikroleksjonsproduksjon.

---

## 2. Korreksjonslogg (v1 → v1.0.1)

| ID | v1-problem | v1.0.1-løsning | Status |
|----|------------|---------------|:------:|
| **R-BIAS** | 36/40 fasit B | Permutert alternativer — **10/10/10/10** A–D | ✅ |
| **V06** | P1 merking-duplikat | Nytt scenario: ventilasjonsvifte 4×In, B10 → **C10** | ✅ |
| **V11** | NEK N22 formel-recall | Scenario: Ib=15, In=16, Iz=21 → **OK** | ✅ |
| **V12** | Tvetydighet (Zs i svar) | «Den kritiske feilen» — kun **In > Iz** | ✅ |
| **V22** | P1 30/300 bad-duplikat | **300 mA type S** + 30 mA — tidsselektivitet | ✅ |
| **V25** | Upresis forklaring | Feil **oppstrøms** gruppe-RCD → 300 mA hoved | ✅ |
| **V26** | P1 30/300 recall | Scenario: **300 mA alene på utendørs stikk** | ✅ |
| **V31** | Dup V23 RCD-mønster | Enlinjeskjema: **bussfeil før B20** → hovedvern | ✅ |

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Scenario-andel | ≥ 50 % | 70 % | ✅ |
| K05 på alle | 40 | 40 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Fasitfordeling jevn | Ja | 10/10/10/10 | ✅ |
| Unngå P1-duplikat | Ja | Ja | ✅ |
| Unngå NEK 400-duplikat | Ja | Ja | ✅ |
| Unngå Jording-duplikat | Ja | Ja | ✅ |

---

## 4. Duplikatkontroll (v2)

| Modul | v1 | v2 |
|-------|:--:|:--:|
| Phase 1 intro-overlap | 3 | **0** |
| NEK 400 tabell/recall | 1 | **0** |
| Jording Zs/PE | 0 | **0** |
| Intern repetisjon (V23/V31) | 1 | **0** |

---

## 5. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | Status |
|----|---------|------|:-----:|:------:|
| V01 | L1 `vern-typer` | scenario | A | **PASS** |
| V02 | L1 | scenario | C | **PASS** |
| V03 | L1 | konsept | D | **PASS** |
| V04 | L1 | scenario | B | **PASS** |
| V05 | L1 | konsept | A | **PASS** |
| V06 | L1 | scenario | C | **PASS** |
| V07 | L1 | konsept | B | **PASS** |
| V08 | L2 `vern-koordinering` | scenario | A | **PASS** |
| V09 | L2 | scenario | D | **PASS** |
| V10 | L2 | scenario | B | **PASS** |
| V11 | L2 | scenario | A | **PASS** |
| V12 | L2 | scenario | C | **PASS** |
| V13 | L2 | konsept | B | **PASS** |
| V14 | L2 | scenario | D | **PASS** |
| V15 | L3 `selektivitet-grunnlag` | scenario | A | **PASS** |
| V16 | L3 | konsept | B | **PASS** |
| V17 | L3 | konsept | C | **PASS** |
| V18 | L3 | scenario | D | **PASS** |
| V19 | L3 | konsept | A | **PASS** |
| V20 | L3 | konsept | B | **PASS** |
| V21 | L3 | scenario | C | **PASS** |
| V22 | L4 `selektivitet-rcd` | scenario | D | **PASS** |
| V23 | L4 | scenario | A | **PASS** |
| V24 | L4 | konsept | B | **PASS** |
| V25 | L4 | scenario | C | **PASS** |
| V26 | L4 | scenario | C | **PASS** |
| V27 | L4 | scenario | B | **PASS** |
| V28 | L4 | scenario | A | **PASS** |
| V29 | L5 `hoved-gruppe` | scenario | C | **PASS** |
| V30 | L5 | scenario | A | **PASS** |
| V31 | L5 | scenario | D | **PASS** |
| V32 | L5 | konsept | A | **PASS** |
| V33 | L5 | scenario | B | **PASS** |
| V34 | L5 | scenario | D | **PASS** |
| V35 | L6 `vern-feil` | scenario | C | **PASS** |
| V36 | L6 | scenario | B | **PASS** |
| V37 | L6 | scenario | D | **PASS** |
| V38 | L6 | konsept | D | **PASS** |
| V39 | L6 | scenario | D | **PASS** |
| V40 | L6 | scenario | C | **PASS** |

---

## 6. Per kriterium (v2)

| Kriterium | Resultat |
|-----------|:--------:|
| 1. Fasit korrekt | 40 / 40 |
| 2. Ett riktig svar | 40 / 40 |
| 3. Ingen tvetydighet | 40 / 40 |
| 4. Ingen duplikat P1/NEK/Jording | 40 / 40 |
| 5. Realistiske scenarioer | 40 / 40 |
| 6. Plausible distraktorer | 40 / 40 |
| 7. K05 korrekt | 40 / 40 |
| 8. ELE3030-relevans | 40 / 40 |

---

## 7. Score per leksjon

| Leksjon | PASS | Snitt |
|---------|:----:|:-----:|
| L1 `vern-typer` (7) | 7/7 | 9,2 |
| L2 `vern-koordinering` (7) | 7/7 | 9,3 |
| L3 `selektivitet-grunnlag` (7) | 7/7 | 9,3 |
| L4 `selektivitet-rcd` (7) | 7/7 | 9,2 |
| L5 `hoved-gruppe` (6) | 6/6 | 9,3 |
| L6 `vern-feil` (6) | 6/6 | 9,4 |

---

## 8. Konklusjon

| | |
|---|---|
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Importklarhet** | **Ja** |

Quiz v1.0.1 oppfyller alle mål. Neste steg: [QUIZ_EXPLANATIONS_VERN_V1.md](./QUIZ_EXPLANATIONS_VERN_V1.md) → pedagogisk review → seed.
