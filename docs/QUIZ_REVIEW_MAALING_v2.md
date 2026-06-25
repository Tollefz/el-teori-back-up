# El-Teori — Quiz-review Måling og feilsøking (Phase 2) — Re-audit v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (post-korreksjon)  
**Kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)  
**Forrige review:** [QUIZ_REVIEW_MAALING.md](./QUIZ_REVIEW_MAALING.md) v1.0.0  
**Teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1

**Scope:** Re-audit etter v1.0.1-korreksjoner. Ingen SQL/seed/mikroleksjoner.

---

## 1. Oppsummering

| Metrikk | v1.0.0 | v2.0.0 |
|---------|:------:|:------:|
| **PASS** | 36 | **40** |
| **REVIEW** | 4 | **0** |
| **REJECT** | 0 | **0** |
| **Samlet score** | 8,8 / 10 | **9,4 / 10** |
| Fasitfordeling A/B/C/D | 6/13/11/10 | **10/10/10/10** |
| Fasitnøkkel synkronisert | ❌ (6 avvik) | **✅ (0 avvik)** |

### Samlet anbefaling

**Status: IMPORTKLAR — 40 PASS · 0 REVIEW · 0 REJECT**

Alle funn fra v1-review er lukket. Quizsettet er klart for mikroleksjonsproduksjon (oppdater M05/M14/M23/M34 i forklaringer før seed).

---

## 2. Korreksjonslogg (v1 → v1.0.1)

| ID | v1-problem | v1.0.1-løsning | Status |
|----|------------|---------------|:------:|
| **M05** | P1 «0 V = trygt?»-duplikat | Scenario: **0 V + 85 V nabokurs** — falsk trygghet + **spenningsprøver** (FSE) | ✅ |
| **M14** | P1 tang vs multimeter-recall | **B32 lunsj-tripping** — dokumentere **≈28 A** uten seriebrudd (kobler M09/M31) | ✅ |
| **M23** | P1 «frakoble elektronikk»-prosedyre | **Falsk lav MΩ (0,35) med TV på** → **22 MΩ** etter frakobling — tolking | ✅ |
| **M34** | Meta symptom/årsak uten målehandling | **B16 umiddelbar utløsning uten last** → **megger/PE** som første målevalg | ✅ |
| **R-FASIT** | 6 feil i kompakt nøkkel | Synkronisert mot `**Riktig svar:**` i alle 40 spørsmål | ✅ |
| **R-BIAS** | B = 13/40 (32,5 %) | Permutert alternativer — **10/10/10/10** A–D | ✅ |

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Scenario-andel | ≥ 50 % | 70 % (28/40) | ✅ |
| K05 på alle | 40 | 40 | ✅ |
| Fasit korrekt (spørsmålstekst) | 40 | 40 | ✅ |
| Fasitnøkkel = spørsmålstekst | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Ingen tvetydighet | 40 | 40 | ✅ |
| Fasitfordeling jevn | ~10 per bokstav | 10/10/10/10 | ✅ |
| Unngå P1-duplikat | Ja | Ja | ✅ |
| Unngå NEK 400-duplikat | Ja | Ja | ✅ |
| Unngå Jording-duplikat | Ja | Ja | ✅ |
| Unngå Vern-duplikat | Ja | Ja | ✅ |
| Realistiske scenarioer | Ja | 40/40 | ✅ |
| Plausible distraktorer | Ja | 40/40 | ✅ |
| ELE3030-relevans | Høy | 40/40 | ✅ |

---

## 4. Duplikatkontroll (v2)

| Modul | v1 | v2 |
|-------|:--:|:--:|
| Phase 1 spenningsprøver-recall (M05) | ⚠️ | **0** |
| Phase 1 tang-instrumentvalg (M14) | ⚠️ | **0** |
| Phase 1 megger-prosedyre (M23) | ⚠️ | **0** |
| Phase 1 feilsøking-meta (M34) | ⚠️ | **0** |
| NEK 400 tabell/hierarki | 0 | **0** |
| Jording Zs/PE-teori | 0 | **0** |
| Vern B/C/D/selektivitet | 0 | **0** |

**Intern repetisjon (modul):** RCD→megger/PE (M22, M30, M35), stikkbytte+RCD (M20, M35), reset uten feilsøk (M38) — **ulike kontekster**, akseptabelt.

---

## 5. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | Status | Merknad |
|----|---------|------|:-----:|:------:|---------|
| M01 | L1 `multimeter-u-i-r` | scenario | A | **PASS** | Strømmodus på spenning |
| M02 | L1 | scenario | B | **PASS** | Kjøkken eliminasjon |
| M03 | L1 | scenario | C | **PASS** | N–PE 42 V — løs N |
| M04 | L1 | scenario | A | **PASS** | Spenningsfall under last |
| M05 | L1 | scenario | D | **PASS** | Falsk 0 V + indusert/nabo — FSE |
| M06 | L1 | scenario | D | **PASS** | CAT II vs III tavle |
| M07 | L1 | scenario | C | **PASS** | U-modus parallelt |
| M08 | L2 `stromtang-belastning` | scenario | A | **PASS** | Tang L+N = 0 A |
| M09 | L2 | scenario | B | **PASS** | B32 lunsj 28 A overlast |
| M10 | L2 | scenario | C | **PASS** | Inrush vs overlast |
| M11 | L2 | scenario | A | **PASS** | P/U ≈ 13,5 A |
| M12 | L2 | scenario | A | **PASS** | U+I under last |
| M13 | L2 | scenario | A | **PASS** | Tang på PE feil |
| M14 | L2 | scenario | A | **PASS** | B32 dokumentere I uten seriebrudd |
| M15 | L3 `kontinuitet-pe` | scenario | D | **PASS** | PE 8 Ω — prikk uten RCD |
| M16 | L3 | scenario | C | **PASS** | Kontinuitet vs isolasjon |
| M17 | L3 | scenario | C | **PASS** | Våtrom utjevning |
| M18 | L3 | scenario | A | **PASS** | Pip vs dokumentert Ω |
| M19 | L3 | scenario | A | **PASS** | Live megger — kollega |
| M20 | L3 | scenario | B | **PASS** | Stikkbytte N/PE |
| M21 | L3 | scenario | B | **PASS** | Kontinuitet ≠ Zs |
| M22 | L4 `isolasjon-feilsoking` | scenario | C | **PASS** | Regn + utelys L–PE |
| M23 | L4 | scenario | C | **PASS** | Falsk lav MΩ med elektronikk |
| M24 | L4 | scenario | B | **PASS** | Alle L–N/L–PE/N–PE |
| M25 | L4 | scenario | D | **PASS** | 0,3 MΩ under krav |
| M26 | L4 | scenario | C | **PASS** | Eliminasjon lampe A |
| M27 | L4 | scenario | B | **PASS** | Vinter/fukt intermittent |
| M28 | L4 | scenario | D | **PASS** | Multimeter vs megger følsomhet |
| M29 | L5 `systematisk-feilsoking` | scenario | D | **PASS** | Kontorfløy vs kantine |
| M30 | L5 | scenario | D | **PASS** | RCD vaskemaskin — første steg |
| M31 | L5 | scenario | B | **PASS** | Tripping etter tid → tang |
| M32 | L5 | scenario | B | **PASS** | FEL § 12 etter reparasjon |
| M33 | L5 | scenario | B | **PASS** | Halvering 8 kurser |
| M34 | L5 | scenario | D | **PASS** | B16 umiddelbar utløsning → megger/PE |
| M35 | L6 `malefeil-eksamen` | scenario | A | **PASS** | 230 V ≠ verifisert etter stikk |
| M36 | L6 | scenario | C | **PASS** | Finn feil påstand — megger live |
| M37 | L6 | scenario | C | **PASS** | Fantomspenning åpen N |
| M38 | L6 | scenario | D | **PASS** | Reset uten feilsøk |
| M39 | L6 | scenario | B | **PASS** | Modulgrense Zs |
| M40 | L6 | scenario | D | **PASS** | 5-stegs sjekkliste |

---

## 6. Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 (7) | 7 | 0 | 0 | 9,2 |
| L2 (7) | 7 | 0 | 0 | 9,3 |
| L3 (7) | 7 | 0 | 0 | 9,1 |
| L4 (7) | 7 | 0 | 0 | 9,3 |
| L5 (6) | 6 | 0 | 0 | 9,4 |
| L6 (6) | 6 | 0 | 0 | 9,4 |

---

## 7. Fasit verifikasjon

| Sjekk | Resultat |
|-------|:--------:|
| `**Riktig svar:**` i alle 40 spørsmål | ✅ |
| Kompakt fasitnøkkel = brødtekst | ✅ (0 avvik) |
| Fordeling A/B/C/D | **10 / 10 / 10 / 10** |

---

## 8. Per kriterium (aggregert)

| Kriterium | v1 | v2 |
|-----------|:--:|:--:|
| 1. Fasit korrekt | 40/40 | **40/40** |
| 2. Ett riktig svar | 40/40 | **40/40** |
| 3. Ingen tvetydighet | 40/40 | **40/40** |
| 4. Ingen duplikat | 36/40 | **40/40** |
| 5. Realistiske scenarioer | 39/40 | **40/40** |
| 6. Plausible distraktorer | 38/40 | **40/40** |
| 7. K05 korrekt | 40/40 | **40/40** |
| 8. ELE3030-relevans | 38/40 | **40/40** |
| 9. Svarfordeling | ⚠️ | **✅** |

---

## 9. Konklusjon

| | |
|---|---|
| **PASS** | **40 / 40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Nådd** |
| **Sterkeste områder** | TN N–PE (M03), tang/overlast (M09/M14/M31), PE/isolasjon (L3/L4), L6 modulgrense |
| **Svakeste områder** | Ingen åpne funn |

**Anbefaling: IMPORTKLAR** — oppdater mikroleksjoner for M05, M14, M23, M34 (og permuterte M02, M09, M11, M13, M18, M20, M35) før seed.

**Godkjent for videre produksjon:** 2026-06-14

---

## Referanser

- [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)
- [QUIZ_REVIEW_MAALING.md](./QUIZ_REVIEW_MAALING.md) v1.0.0
- [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1
- [THEORY_MAALING_CORRECTIONS.md](./THEORY_MAALING_CORRECTIONS.md)
