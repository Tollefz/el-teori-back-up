# El-Teori — Quiz-review Verneutstyr og førstehjelp (Phase 2) — Re-audit v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (post-korreksjon)  
**Kilde:** [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md)  
**Forrige review:** [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md) v1.0.0  
**Teori:** [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1

**Scope:** Re-audit etter v1.0.1-korreksjoner. Ingen SQL/seed. Ingen forklaringer.

---

## 1. Oppsummering

| Metrikk | v1.0.0 | v2.0.0 |
|---------|:------:|:------:|
| **PASS** | 32 | **40** |
| **REVIEW** | 8 | **0** |
| **REJECT** | 0 | **0** |
| **Samlet score** | 8,5 / 10 | **9,2 / 10** |
| Scenario-andel | 87,5 % | **87,5 %** |
| K05 / K08 | 22 / 18 | **22 / 18** |
| Fasitfordeling A/B/C/D | 10/10/10/10 | **10/10/10/10** |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER — 40 PASS · 0 REVIEW · 0 REJECT**

Alle 8 REVIEW-funn fra v1-review er lukket. Quizsettet er klart for `QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md` og seed etter preflight.

---

## 2. Korreksjonslogg (v1 → v1.0.1)

| ID | v1-problem | v1.0.1-løsning | Status |
|----|------------|---------------|:------:|
| **VF22** | «Første» inkluderte 113 | Kun **frigjøring/avspenning** som steg 1; 113 eksplisitt feil i C | ✅ |
| **VF25** | Ren 113-recall (P1 Q38) | Scenario **etter frigjøring** + tilskuer foreslår **112** | ✅ |
| **VF35** | Duplikat frigjøring (P1 Q37/VF22) | **Integrert case** — feil fase (PVU vs frigjøring) | ✅ |
| **VF29** | Dup VF37 (skjul near miss) | **Forsinket near miss-logging** ved HMS-gjennomgang | ✅ |
| **VF37** | Dup VF29 | **Uendret** — akutt skjul-scenario | ✅ |
| **VF18** | P1 Q39 helsepersonell-recall | **Fot–fot-strømvei**-misforståelse (L3) | ✅ |
| **VF26** | Tredje «send hjem»-variant | **Ikke gi drikke** til bevisstløs | ✅ |
| **VF40** | 110+113 tvetydighet | **Kjøling + ikke punkter blærer + 113 ved tvil** (ingen pågående ild) | ✅ |
| **VF10** | — | Permutert for **10/10/10/10** etter VF18/VF40 | ✅ |

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 7+7+7+7+6+6 | 7+7+7+7+6+6 | ✅ |
| Scenario-andel | ≥ 65 % | 87,5 % (35/40) | ✅ |
| K05 + K08 | 22 + 18 | 22 + 18 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Fasitfordeling jevn | 10/10/10/10 | 10/10/10/10 | ✅ |
| Fasitnøkkel vs. brødtekst | 0 avvik | 0 avvik | ✅ |
| Unngå P1-duplikat | Ja | Ja | ✅ |
| Unngå FEL-generelt-dup | Ja | Ja | ✅ |
| Unngå Måling-dup | Ja | Ja | ✅ |
| Unngå Vern-dup | Ja | Ja | ✅ |
| Intern duplikat | 0 par | 0 par | ✅ |
| Førstehjelp faglig korrekt | Ja | 40/40 | ✅ |
| FSE/FEL distraktor korrekt | Ja | 40/40 | ✅ |

---

## 4. Duplikatkontroll (v2)

| Modul | v1 | v2 |
|-------|:--:|:--:|
| P1 `forstehjelp-strom` Q37 frigjøring | VF35 | **0** — VF35 integrasjon |
| P1 Q38 ring 113 | VF25 | **0** — scenario med 112-distraktor |
| P1 Q39 helsepersonell | VF18/VF26 | **0** — VF18 fot–fot, VF26 drikke |
| P1 `verneutstyr` hansker | VF01 | **0** — scenario-dybde |
| P1 `arbeid-ved-spenning` LOTO | VF08–11 | **0** — prinsipp/adgang, ikke 5-regler |
| FEL § 12/§ 14 | distraktor | **0** — korrekt modulgrense |
| Måling «mål offer» | distraktor | **0** |
| Vern RCD-dim | distraktor | **0** |
| Intern near miss VF29/VF37 | 1 par | **0** — VF29 forsinket logg |
| Intern frigjøring VF22/VF35 | 1 par | **0** — VF35 feil fase |

---

## 5. Spesialkontroll (v2)

### 113 / 112 / 110

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF25 | 113 vs tilskuer 112 — etter frigjøring | **PASS** |
| VF30 | 113 før Arbeidstilsynet | **PASS** |
| VF40 | 113 ved tvil — ikke 110+113 tvetydig | **PASS** |

### HLR / offer #2 / frigjøring

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF22 | Kun frigjøring som «første» | **PASS** |
| VF23 | Ikke metall | **PASS** |
| VF24 | HLR etter spenning borte | **PASS** |
| VF27 | HLR ved manglende pust | **PASS** |
| VF28 | Rollefordeling | **PASS** |

### PVU / arbeidsplass / varsling

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF01–VF07 | PVU hierarki, inspeksjon | **PASS** |
| VF08–VF14 | LOTO, adgang, near miss L2 | **PASS** |
| VF29 | Forsinket near miss | **PASS** |
| VF37 | Akutt near miss skjul | **PASS** |
| VF35 | PVU feil fase i integrert case | **PASS** |

---

## 6. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | K | Status |
|----|---------|------|:-----:|---|:------:|
| VF01 | L1 `personlig-verneutstyr` | scenario | D | K05 | **PASS** |
| VF02 | L1 | scenario | C | K05 | **PASS** |
| VF03 | L1 | scenario | A | K05 | **PASS** |
| VF04 | L1 | scenario | C | K05 | **PASS** |
| VF05 | L1 | anvendt | D | K05 | **PASS** |
| VF06 | L1 | scenario | B | K05 | **PASS** |
| VF07 | L1 | scenario | A | K08 | **PASS** |
| VF08 | L2 `arbeidsplass-sikring` | scenario | C | K05 | **PASS** |
| VF09 | L2 | scenario | B | K05 | **PASS** |
| VF10 | L2 | scenario | A | K05 | **PASS** |
| VF11 | L2 | scenario | A | K05 | **PASS** |
| VF12 | L2 | scenario | D | K05 | **PASS** |
| VF13 | L2 | anvendt | C | K05 | **PASS** |
| VF14 | L2 | scenario | B | K08 | **PASS** |
| VF15 | L3 `stromskader` | scenario | A | K05 | **PASS** |
| VF16 | L3 | scenario | D | K05 | **PASS** |
| VF17 | L3 | scenario | B | K05 | **PASS** |
| VF18 | L3 | scenario | B | K05 | **PASS** |
| VF19 | L3 | anvendt | A | K05 | **PASS** |
| VF20 | L3 | scenario | D | K05 | **PASS** |
| VF21 | L3 | scenario | B | K08 | **PASS** |
| VF22 | L4 `forstehjelp-elulykker` | scenario | B | K05 | **PASS** |
| VF23 | L4 | scenario | A | K05 | **PASS** |
| VF24 | L4 | scenario | D | K05 | **PASS** |
| VF25 | L4 | scenario | C | K05 | **PASS** |
| VF26 | L4 | scenario | C | K05 | **PASS** |
| VF27 | L4 | scenario | A | K08 | **PASS** |
| VF28 | L4 | scenario | D | K08 | **PASS** |
| VF29 | L5 `beredskap-varsling` | scenario | B | K08 | **PASS** |
| VF30 | L5 | scenario | C | K08 | **PASS** |
| VF31 | L5 | scenario | A | K08 | **PASS** |
| VF32 | L5 | scenario | D | K08 | **PASS** |
| VF33 | L5 | anvendt | C | K08 | **PASS** |
| VF34 | L5 | scenario | B | K08 | **PASS** |
| VF35 | L6 `eksamen-feil-verneutstyr` | scenario | A | K05 | **PASS** |
| VF36 | L6 | scenario | D | K08 | **PASS** |
| VF37 | L6 | scenario | B | K08 | **PASS** |
| VF38 | L6 | scenario | C | K08 | **PASS** |
| VF39 | L6 | anvendt | D | K05 | **PASS** |
| VF40 | L6 | scenario | C | K05 | **PASS** |

---

## 7. Score per leksjon (v2)

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 (7) | 7 | 0 | 0 | 9,0 |
| L2 (7) | 7 | 0 | 0 | 9,0 |
| L3 (7) | 7 | 0 | 0 | 9,0 |
| L4 (7) | 7 | 0 | 0 | 9,2 |
| L5 (6) | 6 | 0 | 0 | 9,0 |
| L6 (6) | 6 | 0 | 0 | 9,3 |

---

## 8. REVIEW / REJECT (v2)

**Ingen REVIEW. Ingen REJECT.**

---

## 9. Konklusjon

| | |
|---|---|
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Score** | **9,2 / 10** |
| **Status** | **KLAR FOR FORKLARINGER** |

**Neste steg:** `QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md` → preflight → seed.

---

## Referanser

- [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md)
- [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md) v1.0.0
- [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1
