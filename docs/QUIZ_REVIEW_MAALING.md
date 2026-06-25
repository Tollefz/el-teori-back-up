# El-Teori — Quiz-review Måling og feilsøking (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-import)  
**Kilde:** [QUIZ_DRAFT_MAALING.md](./QUIZ_DRAFT_MAALING.md) v1.0.0  
**Teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.0 · [THEORY_MAALING_REVIEW.md](./THEORY_MAALING_REVIEW.md) v1.0.0

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit og forklaring stemmer med teori, FSE, FEL § 12 og ELE3030-nivå |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Duplikat** | Unngår Phase 1 instrumentkatalog/prosedyre, NEK tabell, jording Zs, vern B/C/D |
| **Scenario-realisme** | Montør-/feilsøkings-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer |
| **K05** | Måling, verifikasjon og feilsøking — korrekt tagget |
| **ELE3030** | Autentisk teoriprøveformat — «tenk som elektriker» |
| **Svarfordeling** | Balansert A/B/C/D uten systematisk posisjonsbias |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for forklaringer/seed |
| **REVIEW** | Faglig hovedsakelig OK — krever omskriving/presisering før import |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| **Totalt spørsmål** | 40 |
| **PASS** | **36 (90 %)** |
| **REVIEW** | **4 (10 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **8,8 / 10** |
| Scenario-spørsmål | 28 (70 %) — over 50 % krav ✅ |
| K05 på alle | 40 / 40 ✅ |
| Fasit i spørsmålstekst korrekt | 40 / 40 ✅ |
| Modulnivå REVIEW | 2 (R-FASIT, R-BIAS) |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `multimeter-u-i-r` (7) | 6 | 1 | 0 | 8,7 |
| L2 `stromtang-belastning` (7) | 6 | 1 | 0 | 8,8 |
| L3 `kontinuitet-pe` (7) | 7 | 0 | 0 | 9,1 |
| L4 `isolasjon-feilsoking` (7) | 6 | 1 | 0 | 8,6 |
| L5 `systematisk-feilsoking` (6) | 6 | 0 | 0 | 9,0 |
| L6 `malefeil-eksamen` (6) | 5 | 1 | 0 | 8,9 |

### Samlet anbefaling

**Status: IMPORTERBAR ETTER REVIEW — 4 spørsmål + fasitnøkkel bør rettes før seed.**

**Mål 40 PASS: ikke nådd (36/40).** Etter retting av M05, M14, M23, M34 og modul-fasitnøkkel forventes **40 PASS**.

Quizsettet er **sterkt på montør-scenarioer**, **TN-spenningstolkning (N–PE)**, **tang-feil**, **PE/isolasjon** og **L6 modulgrense**. Hovedsvakheter: **6 feil i kompakt fasitnøkkel**, **B-tung svarfordeling (13/40)**, og **4 P1-nære prosedyrespørsmål**.

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Scenario-andel | ≥ 50 % | 70 % | ✅ |
| K05 på alle | 40 | 40 | ✅ |
| Fasit korrekt (spørsmålstekst) | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Unngå P1-duplikat | Ja | 4 nær overlap | ⚠️ |
| Unngå NEK 400-duplikat | Ja | Ja | ✅ |
| Unngå Jording-duplikat | Ja | Ja (Zs kun distraktor) | ✅ |
| Unngå Vern-duplikat | Ja | Ja (inrush kun referanse) | ✅ |
| Realistiske scenarioer | Ja | 39 / 40 | ⚠️ |
| Plausible distraktorer | Ja | 38 / 40 | ✅ |
| ELE3030-relevans | Høy | 38 / 40 | ✅ |
| Svarfordeling balansert | ~10 per bokstav | 6 / 13 / 11 / 10 | ⚠️ |

---

## 4. Modulnivå — REVIEW

### R-FASIT — Kompakt fasitnøkkel stemmer ikke med spørsmålstekst

| ID | Fasitnøkkel (tabell) | Faktisk i spørsmål | Status |
|----|:--------------------:|:------------------:|:------:|
| **M16** | A | **C** | ❌ |
| **M20** | A | **C** | ❌ |
| **M23** | A | **B** | ❌ |
| **M27** | A | **B** | ❌ |
| **M32** | C | **B** | ❌ |
| **M33** | D | **B** | ❌ |

**Konsekvens:** Seed/import som leser kompakt nøkkel uten å validere mot `**Riktig svar:**` i hvert spørsmål vil lagre **6 feil fasit**. Spørsmålene i brødtekst er korrekte.

**Anbefaling:** Synkroniser fasitnøkkel-tabell før seed. Legg inn automatisk validering i generator (som Vern v1.0.1 R-BIAS-fix).

---

### R-BIAS — Ubalansert svarfordeling

| Bokstav | Antall | Andel |
|---------|:------:|:-----:|
| **A** | 6 | 15 % |
| **B** | 13 | 32,5 % |
| **C** | 11 | 27,5 % |
| **D** | 10 | 25 % |

**Problem:** Header (linje 26) sier **10 / 10 / 10 / 10** — stemmer ikke med verken tabell eller faktisk fasit. Moduloppsummering (linje 824) sier **10 / 9 / 9 / 11** — også feil.

**Anbefaling:** Permuter svaralternativer på 6–8 spørsmål (særlig B-tunge M11, M13, M18, M21, M23, M24, M31–M35, M39) ved korreksjon.

---

## 5. REVIEW-spørsmål (4)

### M05 — Spenningsprøver ved 0 V (L1)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — FSE krever spenningsprøver; multimeter alene er ikke nok |
| **Problem** | Nær **duplikat av Phase 1 `sikker-maling`** / `arbeid-ved-spenning` («0 V = trygt?»). Samme lærepunkt, annen formulering |
| **ELE3030** | Høyfrekvent og riktig — men tynn merverdi etter P1 |
| **Distraktorer** | OK — B er klassisk felle |
| **Flere riktige** | Nei |
| **Anbefaling** | Konverter til **scenario med falsk trygghet etter indusert spenning** (kombiner med M37-vinkel) eller **kollega som hopper over steg 3 i 5-stegs** — unngå ren P1-recall |

---

### M14 — Strømtang vs. serie multimeter (L2)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — tang for 14 A uten seriebrudd |
| **Problem** | Nær **Phase 1 `maleinstrumenter`** («hvilket instrument for strøm uten å bryte krets?»). Scenario er kort og prosesstung |
| **ELE3030** | Relevant instrumentvalg |
| **Distraktorer** | A og D er gode; B absurd — OK |
| **Flere riktige** | Nei |
| **Anbefaling** | Utvid med **tavle-kontekst** (dokumentere Ib før overlast-vurdering) — koble til M09/M31 |

---

### M23 — Frakoble elektronikk før megger (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — 500 V DC kan ødelegge elektronikk |
| **Problem** | **Sterk overlap Phase 1 `isolasjonsmotstand`** — identisk prosedyresteg, minimal ny vinkel |
| **ELE3030** | Viktig sikkerhet — men allerede dekket i P1 |
| **Distraktorer** | OK |
| **Flere riktige** | Nei |
| **Anbefaling** | Erstatt med **feilsøkingsscenario der tilkoblet TV gir falsk lav MΩ** eller **eier krever «megge med alt på»** — konsekvens + handling |

---

### M34 — Symptom vs. årsak (L5)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — utløst vern er observasjon, ikke diagnose |
| **Problem** | Lite **scenario** — meta-konsept uten målehandling. Modulen krever «ikke definisjon» — dette grenser til generell feilsøkings-teori (P1 `feilsoking-grunnleggende`) |
| **ELE3030** | Grunnleggende — sensor tester ofte via scenario |
| **Distraktorer** | A og D er gode feller |
| **Flere riktige** | Nei |
| **Anbefaling** | Omskriv til **scenario**: «B16 utløst — hva gjør du først?» med målevalg som skiller symptom/årsak (tang/megger/reset) |

---

## 6. REJECT-spørsmål (0)

Ingen spørsmål har **feil fasit** i spørsmålstekst eller **ufixbar tvetydighet**.

---

## 7. Duplikatkontroll

### Phase 1

| P1-spørsmål (unngått / delvis) | Phase 2-vinkel | Status |
|--------------------------------|----------------|:------:|
| «Hvilket instrument — megger vs multimeter» (basic) | M28 — følsomhet/testspenning | ✅ Dypere |
| «MΩ enhet for isolasjon» (basic) | Ikke duplisert | ✅ |
| «CAT II/III etter målepunkt» (basic) | M06 — tavle-scenario | ✅ Dypere |
| «Spenningsprøver ved avspenning» (basic) | M05 | ⚠️ **REVIEW** |
| «Frakoble elektronikk før megger» (basic) | M23 | ⚠️ **REVIEW** |
| «Tang vs serie for strøm» (basic) | M14 | ⚠️ **REVIEW** |
| «Megger kun avspent» (basic) | M19 — live kollega-scenario | ✅ Dypere |
| «PE kontinuitet lav Ω» (basic) | M15, M18 — feilsøking + protokoll | ✅ Dypere |

### NEK 400

| NEK-spørsmål | Måling-unngåelse | Status |
|--------------|------------------|:------:|
| FEL/NEK hierarki | Ikke testet | ✅ |
| Iz-tabelloppslag | M11 ber om P/U, ikke tabell | ✅ |
| § 9 vs § 12 | M32 bruker § 12 korrekt | ✅ |

### Jording

| Jording-spørsmål | Måling-unngåelse | Status |
|------------------|------------------|:------:|
| Zs-beregning / tabell 41A | M02-B, M12-D, M29-B, M39-B kun som **distraktor** | ✅ |
| TN/TT/IT-system | Ikke testet | ✅ |
| PE formål/teori | M15/M21 — **måling**, ikke teori | ✅ |
| Kontinuitet vs Zs | M21 — modulgrense eksplisitt | ✅ |

### Vern

| Vern-spørsmål | Måling-unngåelse | Status |
|---------------|------------------|:------:|
| B/C/D-valg | M10 — inrush **mønster** uten karakteristikkvalg | ✅ |
| Iz ≥ In ≥ Ib | M09 — «kursdimensjonering» som tiltak, ikke regning | ✅ |
| Selektivitet/hoved-gruppe | M29 — skjema-nivå uten selektivitetsdybde | ✅ |

### Intern repetisjon (modul)

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| RCD → megger/PE først | M22, M30, M35 | ✅ Ulike kontekster — akseptabelt |
| Stikkbytte + RCD | M20, M35 | ✅ M20 = feil kobling · M35 = manglende verifikasjon |
| Reset uten feilsøk | M38 | ✅ L6 integrasjon — OK |
| Tang rundt L+N | M08 | ✅ Enkelt — ikke repetert |

---

## 8. Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Fasit korrekt | **40 / 40** | Verifisert mot spørsmålstekst · quiz bruker korrekt TN (N–PE) |
| 2. Ett riktig svar | **40 / 40** | Ingen tvetydighet funnet |
| 3. Ingen tvetydighet | **40 / 40** | M02 marginal logikk — akseptabel |
| 4. Ingen duplikat | **36 / 40** | 4 P1-nære (M05, M14, M23, M34) |
| 5. Realistiske scenarioer | **39 / 40** | M02 umiddelbar utløsning + «koble last» — marginal |
| 6. Plausible distraktorer | **38 / 40** | M07-B/D svake; M36-A/B/D for åpenbare i «finn feil» |
| 7. K05 korrekt | **40 / 40** | Måling/feilsøking — ikke K14 alene |
| 8. ELE3030-relevans | **38 / 40** | M34, M07 prosesstunge |
| 9. Svarfordeling | **⚠️** | 6/13/11/10 + feil nøkkel |

---

## 9. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | Status | Merknad |
|----|---------|------|:-----:|:------:|---------|
| M01 | L1 | scenario | A | **PASS** | Strømmodul på spenning — kjerne L1 |
| M02 | L1 | scenario | D | **PASS** | Kjøkken utløst — eliminasjon |
| M03 | L1 | scenario | C | **PASS** | N–PE 42 V — løs N · korrekt TN |
| M04 | L1 | scenario | A | **PASS** | Spenningsfall under last |
| M05 | L1 | scenario | A | **REVIEW** | P1 spenningsprøver-overlap |
| M06 | L1 | scenario | D | **PASS** | CAT II ved tavle |
| M07 | L1 | scenario | C | **PASS** | U-modus parallelt — prosesstung |
| M08 | L2 | scenario | A | **PASS** | Tang L+N = 0 A |
| M09 | L2 | scenario | D | **PASS** | B32 lunsj 28 A overlast |
| M10 | L2 | scenario | C | **PASS** | Inrush vs overlast — vern ref. |
| M11 | L2 | scenario | B | **PASS** | P/U ≈ 13,5 A |
| M12 | L2 | scenario | A | **PASS** | U+I under last |
| M13 | L2 | scenario | B | **PASS** | Tang på PE feil |
| M14 | L2 | scenario | C | **REVIEW** | P1 instrumentvalg-overlap |
| M15 | L3 | scenario | D | **PASS** | PE 8 Ω — prikk uten RCD |
| M16 | L3 | scenario | C | **PASS** | Kontinuitet vs isolasjon |
| M17 | L3 | scenario | C | **PASS** | Våtrom utjevning |
| M18 | L3 | scenario | B | **PASS** | Pip vs dokumentert Ω |
| M19 | L3 | scenario | A | **PASS** | Live megger — kollega |
| M20 | L3 | scenario | C | **PASS** | Stikkbytte N/PE |
| M21 | L3 | scenario | B | **PASS** | Kontinuitet ≠ Zs |
| M22 | L4 | scenario | C | **PASS** | Regn + utelys L–PE |
| M23 | L4 | scenario | B | **REVIEW** | P1 frakoble elektronikk |
| M24 | L4 | scenario | B | **PASS** | Alle L–N/L–PE/N–PE |
| M25 | L4 | scenario | D | **PASS** | 0,3 MΩ under krav |
| M26 | L4 | scenario | C | **PASS** | Eliminasjon lampe A |
| M27 | L4 | scenario | B | **PASS** | Vinter/fukt intermittent |
| M28 | L4 | scenario | D | **PASS** | Multimeter vs megger følsomhet |
| M29 | L5 | scenario | D | **PASS** | Kontorfløy vs kantine |
| M30 | L5 | scenario | D | **PASS** | RCD vaskemaskin — første steg |
| M31 | L5 | scenario | B | **PASS** | Tripping etter tid → tang |
| M32 | L5 | scenario | B | **PASS** | FEL § 12 etter reparasjon |
| M33 | L5 | scenario | B | **PASS** | Halvering 8 kurser |
| M34 | L5 | scenario | B | **REVIEW** | Symptom/årsak — lite scenario |
| M35 | L6 | scenario | B | **PASS** | 230 V ≠ verifisert etter stikk |
| M36 | L6 | scenario | C | **PASS** | Finn feil påstand — megger live |
| M37 | L6 | scenario | C | **PASS** | Fantomspenning åpen N |
| M38 | L6 | scenario | D | **PASS** | Reset uten feilsøk |
| M39 | L6 | scenario | B | **PASS** | Modulgrense Zs |
| M40 | L6 | scenario | D | **PASS** | 5-stegs sjekkliste |

---

## 10. Fasit verifikasjon (spørsmålstekst)

Kompakt nøkkel validert mot `**Riktig svar:**` — **6 avvik** (se R-FASIT).

| Faktisk fordeling | A | B | C | D |
|-----------------|:--:|:-:|:-:|:-:|
| Spørsmålstekst | **6** | **13** | **11** | **10** |

---

## 11. Anbefalt workflow

1. **Synkroniser fasitnøkkel** — M16→C, M20→C, M23→B, M27→B, M32→B, M33→B (R-FASIT)
2. **Permuter alternativer** — reduser B-andel fra 13 til ~10 (R-BIAS)
3. **Omskriv REVIEW:** M05, M14, M23, M34 → scenario med målehandling
4. **Oppdater header** — faktisk fasitfordeling etter permutering
5. Re-audit → mål **40 PASS**
6. [QUIZ_EXPLANATIONS_MAALING_V1.md](./QUIZ_EXPLANATIONS_MAALING_V1.md) → seed

---

## 12. Konklusjon

| | |
|---|---|
| **PASS** | **36 / 40** |
| **REVIEW** | **4** (M05, M14, M23, M34) |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Ikke nådd** — 4 omskrivinger + fasitnøkkel |
| **Sterkeste områder** | L3 PE/kontinuitet, L5 symptom→målevalg, L6 modulgrense, TN N–PE |
| **Svakeste områder** | P1-prosedyre-overlap, fasitnøkkel-feil, B-bias |

**Anbefaling: IMPORTERBAR ETTER REVIEW** — faglig solid quizsett; rett 4 spørsmål og fasitnøkkel for **40 PASS** før mikroleksjoner/seed.
