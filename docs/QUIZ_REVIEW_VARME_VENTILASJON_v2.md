# El-Teori — Quiz-review Varme og ventilasjon (Phase 2) — re-audit v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (post v1.0.1)  
**Kilde:** [QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md](./QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md)  
**Forrige review:** [QUIZ_REVIEW_VARME_VENTILASJON.md](./QUIZ_REVIEW_VARME_VENTILASJON.md) v1.0.0  
**Teori:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2

**Scope:** Re-audit etter lukking av 3 REVIEW-funn. Ingen omskriving. Ingen SQL/seed.

---

## 1. Lukkede REVIEW-funn (v1.0.0 → v1.0.1)

| ID | v1.0.0 problem | v1.0.1 rettelse | Status |
|----|----------------|-----------------|:------:|
| **VV02** | W vs kWh overlap `vekselstrom-effekt` / P1 | Omskrevet: **ytterdør åpen + full ovn** — varmetap/komfort/K06; kWh kun distraktor (C) | ✅ **LUKKET** |
| **VV14** | Cluster med VV02 (termostat≠watt) | Omskrevet: **programmerbar termostat + natt senking** i bolig; skilt fra VV02 og VV13 (hytte bortemodus) | ✅ **LUKKET** |
| **VV16** | K08-tagg + «lunkent gulv» tvetydighet | **Romføler 22 °C > setpunkt 20 °C** uten gulvtekst; tagg **K05**; VV17 bærer **K08** (dokumenter funn) | ✅ **LUKKET** |

---

## 2. Oppsummering

| Metrikk | v1.0.0 | v1.0.1 |
|---------|:------:|:------:|
| **Totalt spørsmål** | 20 | 20 |
| **PASS** | 17 (85 %) | **20 (100 %)** |
| **REVIEW** | 3 (15 %) | **0 (0 %)** |
| **REJECT** | 0 | **0** |
| **Samlet score** | 8,7 / 10 | **9,2 / 10** |
| Scenario-andel | 100 % | 100 % ✅ |
| K05 + K06 + K08 | 10 + 8 + 2 | 10 + 8 + 2 ✅ |
| Fasit korrekt | 20 / 20 | 20 / 20 ✅ |
| Fasit A/B/C/D | 5 / 5 / 5 / 5 | 5 / 5 / 5 / 5 ✅ |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `varmeprinsipper` (3) | 3 | 0 | 0 | 9,0 |
| L2 `elektrisk-oppvarming` (5) | 5 | 0 | 0 | 9,0 |
| L3 `ventilasjon-grunnlag` (3) | 3 | 0 | 0 | 9,0 |
| L4 `styring-og-regulering` (4) | 4 | 0 | 0 | 9,2 |
| L5 `feilsoking-varme-ventilasjon` (3) | 3 | 0 | 0 | 9,2 |
| L6 `eksamen-feil-varme` (2) | 2 | 0 | 0 | 9,5 |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER** — 0 REVIEW, 0 REJECT, alle fasit korrekte. Quiz kan gå videre til **QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md** og seed uten ytterligere quiz-omskriving.

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 20 | 20 | ✅ |
| Fordeling L1–L6 | 3+5+3+4+3+2 | 3+5+3+4+3+2 | ✅ |
| Scenario-andel | ≥ 80 % | 100,0 % | ✅ |
| K05 + K06 + K08 | 10 + 8 + 2 | 10 + 8 + 2 | ✅ |
| Fasit korrekt | 20 | 20 | ✅ |
| Ett riktig svar | 20 | 20 | ✅ |
| Unngå vekselstrom-dup | Ja | Ja — kWh kun distraktor | ✅ |
| Unngå installasjon-dup | Ja | Ja | ✅ |
| Unngå belysning-dup | Ja | Ja | ✅ |
| Unngå måling-dup | Ja | Ja — VV17 defer | ✅ |
| Intern duplikat | Minimal | VV13/VV14 natt senking — **akseptabelt** (hytte vs bolig) | ✅ |
| Svarfordeling | 5/5/5/5 | 5/5/5/5 | ✅ |

### K05 / K06 / K08 — re-telling v1.0.1

| Leksjon | K05 | K06 | K08 | Sum |
|---------|:---:|:---:|:---:|:---:|
| L1 | 1 | 2 | 0 | 3 |
| L2 | 4 | 0 | 1 | 5 |
| L3 | 1 | 2 | 0 | 3 |
| L4 | 2 | 2 | 0 | 4 |
| L5 | 2 | 0 | 1 | 3 |
| L6 | 0 | 2 | 0 | 2 |
| **Sum** | **10** | **8** | **2** | **20** |

**Endring v1.0.1:** VV16 **K05** (var K08) · VV17 **K08** (var K05) — sum uendret.

### Fasitnøkkel — uendret

| Bokstav | Antall | Spørsmål |
|---------|:------:|----------|
| **A** | **5** | VV01, VV05, VV09, VV13, VV17 |
| **B** | **5** | VV02, VV06, VV10, VV14, VV18 |
| **C** | **5** | VV03, VV07, VV11, VV15, VV19 |
| **D** | **5** | VV04, VV08, VV12, VV16, VV20 |

---

## 4. Re-audit endrede spørsmål

### VV02 — PASS

| | |
|---|---|
| **Faglig** | Korrekt — varmetap ved åpen dør + full ovn; styring/setpunkt som K06 |
| **Modulgrense** | kWh (C), COP (A) — distraktorer only |
| **Overlap vekselstrom** | **Lukket** — ikke lærepunkt, kun distraktor |
| **K06** | OK |

### VV14 — PASS

| | |
|---|---|
| **Faglig** | Korrekt — programmerbar termostat, natt senking |
| **Skille VV02** | VV02 = atferd/varmetap · VV14 = **styring/produktvalg** |
| **Skille VV13** | VV13 = hytte **bortemodus** · VV14 = bolig **natt senking** — komplementært, ikke duplikat |
| **Energi-beregning** | **Unngått** som fasit — kWh kun distraktor (C) |
| **K06** | OK |

### VV16 — PASS

| | |
|---|---|
| **Faglig** | Korrekt — romtemp 22 °C > setpunkt 20 °C → ingen call |
| **Tvetydighet** | **Lukket** — «lunkent gulv» fjernet; **romføler** eksplisitt |
| **K05/K08** | **K05** feilsøking — korrekt |
| **Flere riktige** | Nei |

### VV17 — PASS (tagg-justering)

| | |
|---|---|
| **Faglig** | Uendret fasit — stopp, dokumenter, isolasjon defer |
| **K08** | **K08** tagg etter v1.0.1 — dokumentasjon eksplisitt i stem |
| **K05/K08 balanse** | Compenserer VV16 K05-endring — sum 10/8/2 OK |

---

## 5. Ekstern duplikatkontroll (v1.0.1)

| Modul | v1.0.0 | v1.0.1 |
|-------|:------:|:------:|
| `vekselstrom-effekt` | ⚠️ VV02 | ✅ **LUKKET** |
| `installasjon` | ✅ | ✅ |
| `belysning` | ✅ | ✅ |
| `maaling-feilsoking` | ✅ | ✅ |

---

## 6. Spesialfokus-audit (uendret dekning)

| Tema | Spørsmål | Status |
|------|----------|:------:|
| Panelovn | VV01, VV02, VV03, VV04 | ✅ |
| Varmekabel | VV05, VV06 | ✅ |
| Gulvvarme | VV03, VV07, VV12, VV16, VV19B, VV20 | ✅ |
| Termostat | VV06, VV13, VV14, VV16 | ✅ |
| Romføler | VV12, VV16 | ✅ |
| Gulvføler | VV07, VV12, VV19B, VV20 | ✅ |
| Ventilasjon | VV09, VV10, VV18, VV19D, VV20 | ✅ |
| Varmegjenvinning | VV10, VV11, VV19A | ✅ |
| Energiøkonomi | VV01, VV02, VV13, VV14, VV20 | ✅ |

---

## 7. Per-spørsmål — kort status (20)

| ID | Status | Merknad |
|----|:------:|---------|
| VV01 | PASS | Konveksjon + varmetap vindu |
| VV02 | PASS | **v1.0.1** — varmetap/komfort, ikke W/kWh |
| VV03 | PASS | Ledning vs konveksjon |
| VV04 | PASS | Panelovn avstand |
| VV05 | PASS | Varmekabel skjøting |
| VV06 | PASS | Frostkabel |
| VV07 | PASS | Gulvvarme-system |
| VV08 | PASS | Modulgrense Ib + K08 |
| VV09 | PASS | Bad avtrekk |
| VV10 | PASS | Balansert |
| VV11 | PASS | Varmegjenvinner ≠ VP |
| VV12 | PASS | Gulvføler vs romføler |
| VV13 | PASS | Hytte bortesenkning |
| VV14 | PASS | **v1.0.1** — bolig natt senking |
| VV15 | PASS | KNX distraktor |
| VV16 | PASS | **v1.0.1** — setpunkt oppnådd, K05 |
| VV17 | PASS | **v1.0.1** — RCD + K08 doc |
| VV18 | PASS | Vifte feilsøk |
| VV19 | PASS | Feil påstand m³/h |
| VV20 | PASS | Integrert bad K06 |

---

## 8. Sterkeste og svakeste områder

### Sterkeste områder

1. **Modulgrense** — VV08, VV19, VV20; kWh/COP/KNX/m³/h konsekvent distraktor
2. **L2 elektrisk oppvarming** — 5/5 PASS, høy eksamensverdi
3. **Gulvføler/romføler** — VV12 + VV16 (entydig etter v1.0.1)
4. **100 % scenario** · **5/5/5/5 fasit** · **0 REVIEW**
5. **Kompakt 20-spørsmål** uten filler etter v1.0.1

### Svakeste områder (ikke REVIEW)

1. **VV13/VV14** — begge natt senking (ulik kontekst: hytte vs bolig) — akseptabelt
2. **Romføler** — fortsatt mest eksplisitt i VV12/VV16 — OK for 20Q
3. **Gjentatte COP/KNX-distraktorer** — bevisst modulgrep

---

## 9. Konklusjon

| | |
|---|---|
| **PASS** | **20** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Score** | **9,2 / 10** |
| **Status** | **KLAR FOR FORKLARINGER** |

**Seed/import:** **IMPORTERBAR ETTER FORKLARINGER** — quiz v1.0.1 klar; følg pipeline: forklaringer → pedagogisk review → seed.

---

## Referanser

- [QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md](./QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md)
- [QUIZ_REVIEW_VARME_VENTILASJON.md](./QUIZ_REVIEW_VARME_VENTILASJON.md) v1.0.0
- [QUIZ_REVIEW_BELYSNING.md](./QUIZ_REVIEW_BELYSNING.md) — re-audit-mal
- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2
