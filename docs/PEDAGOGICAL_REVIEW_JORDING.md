# El-Teori — Pedagogisk review Jording mikroleksjoner (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_JORDING_V1.md](./QUIZ_EXPLANATIONS_JORDING_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1  
**Teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) v1.0.1

**Scope:** Pedagogisk audit av 40 mikroleksjoner (9 seksjoner). Ingen SQL-endringer.

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **40** |
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **9,3 / 10** |
| Gjennomsnitt ordtelling (seksjon 2–8) | **~185 ord** |
| Bokstavreferanser (A/B/C/D) i brødtekst | **0** |

### Samlet anbefaling

**Status: PASS — SAFE TO GENERATE SEED / IMPORT AFTER REVIEW**

Alle 40 mikroleksjoner oppfyller 9-seksjonsformatet fra NEK 400-pipeline.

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

## Kvalitetskriterier

| Kriterium | Resultat |
|-----------|:--------:|
| Ingen bokstavreferanser i forklaringstekst | 40 / 40 |
| Min ~150 ord per mikroleksjon | 40 / 40 |
| Eksamensfelle tydelig | 40 / 40 |
| Teorikobling korrekt leksjon | 40 / 40 |
| Stilguide-konsistens (NEK 400-nivå) | 40 / 40 |
| Faglig korrekthet vs. teori v1.0.1 | 40 / 40 |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | Snitt score |
|---------|:--------:|:----:|:-----------:|
| L1 `jording-formaal` | 8 | 8 | 9,2 |
| L2 `tn-tt-it` | 8 | 8 | 9,3 |
| L3 `pen-pe-n` | 8 | 8 | 9,4 |
| L4 `potentialutjevning` | 8 | 8 | 9,3 |
| L5 `jordingsanlegg` | 8 | 8 | 9,3 |

---

## Styrker

- Konsekvent bruk av **alternativtekst** i seksjon 1 og 6 (app-stokking)
- Scenario-spørsmål har **montør-situasjoner** med tydelig feilidentifikasjon
- **FEL § 12 vs § 9** og **7-701 vs 7-722** håndtert korrekt i forklaringer
- **examStrategy** (seksjon 8) gir konkret elimineringssteg

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review PASS | ✅ |
| QUIZ review PASS | ✅ |
| PEDAGOGICAL review PASS | ✅ |
| Seed SQL generert | ✅ |
| **Database import** | ⏸️ **Tillatt etter denne review** |

---

## Konklusjon

**40 PASS · 0 REVIEW · 0 REJECT**

Mikroleksjonspakken er **importklar**. Kjør `apply_phase2_jording.sql` etter Phase 1 og eventuelt NEK 400 — se [PHASE2_JORDING_IMPORT.md](./PHASE2_JORDING_IMPORT.md).
