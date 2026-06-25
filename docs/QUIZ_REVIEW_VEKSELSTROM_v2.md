# El-Teori — Quiz-review Vekselstrøm og effekt (Phase 2) — Re-audit v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (post-korreksjon)  
**Kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)  
**Forrige review:** [QUIZ_REVIEW_VEKSELSTROM.md](./QUIZ_REVIEW_VEKSELSTROM.md) v1.0.0  
**Teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1

**Scope:** Re-audit etter v1.0.1-korreksjoner. Ingen SQL/seed. Ingen forklaringer.

---

## 1. Oppsummering

| Metrikk | v1.0.0 | v2.0.0 |
|---------|:------:|:------:|
| **PASS** | 39 | **40** |
| **REVIEW** | 1 | **0** |
| **REJECT** | 0 | **0** |
| **Samlet score** | 9,1 / 10 | **9,3 / 10** |
| Fasitfordeling A/B/C/D | 10/10/10/10 | **10/10/10/10** |
| K05 / K06 (tag) | 35 / 5 | **35 / 5** |

### Samlet anbefaling

**Status: IMPORTKLAR — 40 PASS · 0 REVIEW · 0 REJECT**

Alle funn fra v1-review er lukket. Quizsettet er klart for forklaringer og seed.

---

## 2. Korreksjonslogg (v1 → v1.0.1)

| ID | v1-problem | v1.0.1-løsning | Status |
|----|------------|---------------|:------:|
| **VS20** | Nær P1 `effekt-energi` Q11 (W vs kWh recall) | Scenario: **panelovn 1,8 kW × 3,5 h → 6,3 kWh** | ✅ |
| **R-K06-META** | Header K06 = 14 (feil) | Header **K05 = 35 · K06 = 5** | ✅ |

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 7+7+7+7+6+6 | 7+7+7+7+6+6 | ✅ |
| Scenario-andel | ≥ 50 % | 72,5 % | ✅ |
| K05 + K06 | Ja | 35 + 5 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Fasitfordeling jevn | 10/10/10/10 | 10/10/10/10 | ✅ |
| Fasitnøkkel vs. brødtekst | 0 avvik | 0 avvik | ✅ |
| Unngå P1-duplikat | Ja | Ja | ✅ |
| Unngå NEK 400-duplikat | Ja | Ja | ✅ |
| Unngå Jording-duplikat | Ja | Ja | ✅ |
| Unngå Vern-duplikat | Ja | Ja | ✅ |
| Unngå Måling-duplikat | Ja | Ja | ✅ |
| Unngå Kretsskjema-duplikat | Ja | Ja | ✅ |

---

## 4. Duplikatkontroll (v2)

| Modul | v1 | v2 |
|-------|:--:|:--:|
| Phase 1 `effekt-energi` W/kWh recall | 1 (VS20) | **0** |
| Phase 1 sum 2370 W stue | 0 | **0** |
| NEK Iz-tabell | 0 | **0** |
| Jording Zs | 0 (distraktor) | **0** |
| Vern B/C/Im-dybde | 0 | **0** |
| Måling CAT/prosedyre | 0 | **0** |
| Kretsskjema enlinje | 0 (distraktor) | **0** |
| Intern repetisjon VS16/VS20 | — | **0** (1,8×3,5 vs 2,5×2) |

---

## 5. VS20 verifikasjon (post-korreksjon)

| Sjekk | Resultat |
|-------|:--------:|
| Regning 1,8 kW × 3,5 h | **6,3 kWh** ✅ |
| Fasit A | ✅ |
| Forskjellig fra P1 Q10 (2 kW × 2 h = 4 kWh) | ✅ |
| Forskjellig fra VS16 (2,5 kW × 2 h = 5 kWh) | ✅ |
| Type | scenario (L3 K06) ✅ |
| Distraktorer plausible | B/C/D ✅ |

---

## 6. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | K | Status |
|----|---------|------|:-----:|---|:------:|
| VS01 | L1 `strom-spenning-effekt` | scenario | B | K05 | **PASS** |
| VS02 | L1 | scenario | C | K05 | **PASS** |
| VS03 | L1 | scenario | D | K05 | **PASS** |
| VS04 | L1 | scenario | A | K05 | **PASS** |
| VS05 | L1 | scenario | B | K05 | **PASS** |
| VS06 | L1 | anvendt | C | K05 | **PASS** |
| VS07 | L1 | anvendt | D | K05 | **PASS** |
| VS08 | L2 `ohms-lov-praksis` | scenario | A | K05 | **PASS** |
| VS09 | L2 | scenario | B | K05 | **PASS** |
| VS10 | L2 | scenario | C | K05 | **PASS** |
| VS11 | L2 | scenario | D | K05 | **PASS** |
| VS12 | L2 | scenario | A | K05 | **PASS** |
| VS13 | L2 | anvendt | B | K05 | **PASS** |
| VS14 | L2 | anvendt | C | K05 | **PASS** |
| VS15 | L3 `effekt-energi-virkningsgrad` | scenario | D | K05 | **PASS** |
| VS16 | L3 | scenario | A | K06 | **PASS** |
| VS17 | L3 | scenario | B | K06 | **PASS** |
| VS18 | L3 | scenario | C | K06 | **PASS** |
| VS19 | L3 | scenario | D | K05 | **PASS** |
| VS20 | L3 | scenario | A | K06 | **PASS** |
| VS21 | L3 | anvendt | B | K06 | **PASS** |
| VS22 | L4 `enfase-trefase` | scenario | C | K05 | **PASS** |
| VS23 | L4 | scenario | D | K05 | **PASS** |
| VS24 | L4 | scenario | A | K05 | **PASS** |
| VS25 | L4 | scenario | B | K05 | **PASS** |
| VS26 | L4 | scenario | C | K05 | **PASS** |
| VS27 | L4 | anvendt | D | K05 | **PASS** |
| VS28 | L4 | anvendt | A | K05 | **PASS** |
| VS29 | L5 `cos-fi-reaktiv-effekt` | scenario | B | K05 | **PASS** |
| VS30 | L5 | scenario | C | K05 | **PASS** |
| VS31 | L5 | scenario | D | K05 | **PASS** |
| VS32 | L5 | scenario | A | K05 | **PASS** |
| VS33 | L5 | anvendt | B | K05 | **PASS** |
| VS34 | L5 | anvendt | C | K05 | **PASS** |
| VS35 | L6 `eksamen-feil` | scenario | D | K05 | **PASS** |
| VS36 | L6 | scenario | A | K05 | **PASS** |
| VS37 | L6 | scenario | B | K05 | **PASS** |
| VS38 | L6 | scenario | C | K05 | **PASS** |
| VS39 | L6 | scenario | D | K05 | **PASS** |
| VS40 | L6 | anvendt | A | K05 | **PASS** |

---

## 7. Fasit verifikasjon

Kompakt fasitnøkkel validert mot `**Riktig svar:**` i hvert spørsmål — **0 avvik**.

| Faktisk fordeling | A | B | C | D |
|-----------------|:--:|:-:|:-:|:-:|
| Spørsmålstekst | **10** | **10** | **10** | **10** |
| Header v1.0.1 | 10 | 10 | 10 | 10 | ✅ |

---

## 8. Per kriterium (aggregert)

| Kriterium | v1 | v2 |
|-----------|:--:|:--:|
| 1. Fasit korrekt | 40/40 | **40/40** |
| 2. Ett riktig svar | 40/40 | **40/40** |
| 3. Ingen tvetydighet | 40/40 | **40/40** |
| 4. Ingen duplikat | 39/40 | **40/40** |
| 5. Realistiske scenarioer | 40/40 | **40/40** |
| 6. Plausible distraktorer | 40/40 | **40/40** |
| 7. ELE3030-relevans | 40/40 | **40/40** |
| 8. K05/K06-dekning | ⚠️ header | **40/40** |

---

## 9. Konklusjon

| | |
|---|---|
| **PASS** | **40 / 40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Nådd** |

**Anbefaling: IMPORTKLAR** — quiz v1.0.1 oppfyller alle audit-kriterier. Neste steg: forklaringer → seed for `vekselstrom-effekt`.

**Godkjent for videre produksjon:** 2026-06-14

---

## Referanser

- [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)
- [QUIZ_REVIEW_VEKSELSTROM.md](./QUIZ_REVIEW_VEKSELSTROM.md) v1.0.0
- [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1
