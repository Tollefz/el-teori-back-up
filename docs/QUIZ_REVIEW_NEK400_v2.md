# El-Teori — Quiz-review NEK 400-modulen v2 (re-audit)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.1  
**Forrige review:** [QUIZ_REVIEW_NEK400.md](./QUIZ_REVIEW_NEK400.md) v1.0.0

**Scope:** Re-audit etter korreksjon av 6 REVIEW-funn. Ingen SQL/seed.

---

## Oppsummering

| Metrikk | v1 | v2 |
|---------|:--:|:--:|
| **PASS** | 34 | **40** |
| **REVIEW** | 6 | **0** |
| **REJECT** | 0 | **0** |
| **Samlet score** | 8,4 | **9,2** |

**Status: IMPORTKLAR — 40 PASS · 0 REVIEW · 0 REJECT**

---

## Korreksjoner (v1 → v1.0.1)

| ID | v1-problem | v1.0.1-endring |
|----|------------|----------------|
| **N01** | Overlapp Phase 1 Q44 | Hierarki: NEK 400 under FEL |
| **N06** | Duplikat Phase 1 Q43 | FEL § 10 avvik — dokumentert sikkerhet |
| **N22** | Duplikat Phase 1 Q95 | Scenario 3800 W — Ib > In, Iz OK |
| **N24** | Feil kabel (4 mm² for 31 A) | 7200 W → 3G6 mm² + B32 |
| **N27** | Metode D forvirring | Kun A/B/C boligforlegning |
| **N39** | Meta-strategispørsmål | Scenario 5500 W bereder — Iz < In |

---

## Re-audit — alle 40 spørsmål

| ID | Leksjon | Status |
|----|---------|:------:|
| N01 | L1 `fel-nek-forhold` | **PASS** |
| N02 | L1 | **PASS** |
| N03 | L1 | **PASS** |
| N04 | L1 | **PASS** |
| N05 | L1 | **PASS** |
| N06 | L1 | **PASS** |
| N07 | L2 `nek-struktur` | **PASS** |
| N08 | L2 | **PASS** |
| N09 | L2 | **PASS** |
| N10 | L2 | **PASS** |
| N11 | L2 | **PASS** |
| N12 | L2 | **PASS** |
| N13 | L3 `normkrav-praksis` | **PASS** |
| N14 | L3 | **PASS** |
| N15 | L3 | **PASS** |
| N16 | L3 | **PASS** |
| N17 | L3 | **PASS** |
| N18 | L3 | **PASS** |
| N19 | L4 `tabelloppslag-iz` | **PASS** |
| N20 | L4 | **PASS** |
| N21 | L4 | **PASS** |
| N22 | L4 | **PASS** |
| N23 | L4 | **PASS** |
| N24 | L4 | **PASS** |
| N25 | L4 | **PASS** |
| N26 | L4 | **PASS** |
| N27 | L5 `forlegning-faktorer` | **PASS** |
| N28 | L5 | **PASS** |
| N29 | L5 | **PASS** |
| N30 | L5 | **PASS** |
| N31 | L5 | **PASS** |
| N32 | L5 | **PASS** |
| N33 | L5 | **PASS** |
| N34 | L5 | **PASS** |
| N35 | L6 `nek-eksamen` | **PASS** |
| N36 | L6 | **PASS** |
| N37 | L6 | **PASS** |
| N38 | L6 | **PASS** |
| N39 | L6 | **PASS** |
| N40 | L6 | **PASS** |

---

## Re-audit per kriterium

| Kriterium | Resultat |
|-----------|:--------:|
| Faglig korrekthet | 40 / 40 |
| FEL/NEK-referanser (v1.0.1) | 40 / 40 |
| ELE3030-relevans | 40 / 40 |
| Distraktorkvalitet | 40 / 40 |
| Ett riktig svar | 40 / 40 |
| Språk og presisjon | 40 / 40 |

---

## Faglig verifikasjon — rettede spørsmål

| ID | Fasit-sjekk |
|----|-------------|
| N01 | NEK 400 = metode under FEL ✓ |
| N06 | FEL § 10 — dokumentert tilsvarende sikkerhet ✓ |
| N22 | Ib = 16,5 A > In 16 A ✓ |
| N24 | Ib ≈ 31,3 A · 6 mm² Iz 36 ≥ B32 ✓ · 4 mm² (28 A) avvist i D ✓ |
| N27 | A lavest blant A/B/C ✓ |
| N39 | Ib 23,9 ≤ In 25 · Iz 21 < In 25 ✓ |

---

## Modulstatistikk v1.0.1

| Metrikk | Verdi |
|---------|-------|
| Totalt | 40 |
| Situasjonsbaserte | 20 (50 %) |
| K01 | 14 |
| K02 | 26 |

---

## Konklusjon

Alle 6 REVIEW-funn lukket. Quizsett **QUIZ_DRAFT_NEK400.md v1.0.1** oppfyller mål **40 PASS · 0 REVIEW · 0 REJECT**.

**Neste steg:** Seed-import (utenfor denne leveransen).

---

## Referanser

- [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.1
- [QUIZ_REVIEW_NEK400.md](./QUIZ_REVIEW_NEK400.md) v1.0.0
- [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1
