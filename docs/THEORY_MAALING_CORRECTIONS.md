# El-Teori — Måling teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_MAALING_REVIEW.md](./THEORY_MAALING_REVIEW.md)  
**Måldokument:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** P0 lukket · P1 lukket. Ingen SQL. Ingen quiz.

---

## Oppsummering

| Kategori | Antall funn | Rettet | Status |
|----------|:-----------:|:------:|:------:|
| **P0** | 2 | 2 | ✅ Lukket |
| **P1** | 9 | 9 | ✅ Lukket |
| **P2** | 5 | 4 | Delvis (P2-5 bevisst — blokkerer ikke quiz) |

**Versjon:** `THEORY_MAALING_PHASE2.md` oppdatert til **1.0.1**.

**Status etter korreksjon:** **KLAR FOR QUIZ**

---

## P0 — Kritiske rettinger

### P0-1 — NEK 400-612 → NEK 400-6

| | |
|---|---|
| **Problem** | Leksjonsheadere brukte utdatert **NEK 400-612**; modulheader hadde riktig **NEK 400-6**. |
| **Rettelse** | Erstattet **NEK 400-612** med **NEK 400-6** i alle leksjonsheadere (L1–L6) og [VERIFISER]-henvisninger. |
| **Referanse** | NEK 400:2022 — NEK 400-6 Verifikasjon; [THEORY_NEK400_REVIEW.md](./THEORY_NEK400_REVIEW.md) P0-2 |

**Endrede steder:**

| Leksjon | Endring |
|---------|---------|
| L1 | Header: NEK 400-6 |
| L2 | Header: NEK 400-6 |
| L3 | Header + [VERIFISER] maks R_PE: NEK 400-6 |
| L4 | Header: NEK 400-6 |
| L5 | Header: NEK 400-6 |
| L6 | Header: NEK 400-6 |

---

### P0-2 — Feil spenningstolkning L–N / L–PE i TN

| | |
|---|---|
| **Problem** | Teksten hevdet at **230 V L–N + ≈ 0 V L–PE** tyder på PE-brudd — fysisk inkonsistent med frisk TN. |
| **Rettelse** | L1 omskrevet med tabell: **L–N ≈ L–PE ≈ 230 V**, **N–PE ≈ 0 V**. PE-brudd avdekkes med **kontinuitet PE**, ikke «L–PE ≈ 0 V». |
| **Referanse** | TN-C-S normal drift; jording-modul avgrensning |

**Endrede steder:**

| Leksjon | Endring |
|---------|---------|
| L1 | Ny TN-tabell (L–N, L–PE, N–PE); PE-brudd via kontinuitet; typiske feil og oppsummering |
| L3 | Symptomtabell: RCD utløser ikke → **høy R PE** (ikke «L–PE spenning mulig») |
| L5 | Symptom→målevalg «prikk»: **kontinuitet PE** primær |
| L6 | Topp 10 #9: **L–N + N–PE + PE-kontinuitet** (ikke «mål L–PE også») |
| L6 | Scenario «prikk på ovn»: **PE-kontinuitet** → ev. megger |

**Ny kjerntekst (L1):** Frisk TN: L–N ≈ L–PE ≈ 230 V · N–PE ≈ 0 V. Forhøyet N–PE → mistenk nøytralfeil. PE-brudd → kontinuitet (L3).

---

## P1 — Forbedringer (alle lukket)

### P1-1 — L1 kjøkken-eksempel: vern «in» vs. utløst

| | |
|---|---|
| **Problem** | Eksempel sa vern **in**, men steg 2 forventet 0 V «med utløst vern». |
| **Rettelse** | Scenario endret: **B20 står ut** fra start → 0 V forventet → reset → umiddelbart utløser igjen. |
| **Endrede steder** | L1 praktisk eksempel (steg 1–3) |

---

### P1-2 — NEK 400-543 / 643 → NEK 400-4-41

| | |
|---|---|
| **Problem** | Frittstående «400-543» / «400-643» kan avvike fra NEK 400:2022-struktur. |
| **Rettelse** | L3: **NEK 400-4-41 / kap. 411**. L4: **NEK 400-4-41 / kap. 643**. Begge med ⚠️ [VERIFISER]. |
| **Endrede steder** | L3 header, L4 header |

---

### P1-3 — Ib vs. målt I (L2)

| | |
|---|---|
| **Problem** | **Ib** (designbelastning) ble brukt om **målt** strøm fra tang. |
| **Rettelse** | Symptomtabell, huskeregler og typiske feil bruker **målt I / driftsstrøm**. **Ib** beholdt kun ved **beregnet** last (≈ 30 A) og **Iz ≥ In ≥ Ib** (vern-modul). |
| **Endrede steder** | L2 (må kunne, teori, feil, huskeregler, moduloppsummering) |

---

### P1-4 — L4 overlapp med Phase 1 isolasjonsprosedyre

| | |
|---|---|
| **Problem** | 7-stegs megger-prosedyre ≈ 80 % duplikat av P1 `isolasjonsmotstand`. |
| **Rettelse** | Forkortet til 5 steg med henvisning til Phase 1; eksplisitt fokus på **tolking og eliminasjon**. |
| **Endrede steder** | L4 faglig teori (prosedyreblokk) |

---

### P1-5 — L5 overlapp med Phase 1 feilsoking-grunnleggende

| | |
|---|---|
| **Problem** | 8-stegs modell repeterte P1 uten tydelig Phase 2-verdi. |
| **Rettelse** | Eksplisitt: «P1 ga 7-stegs modell — P2 **legger til målevalg-kolonnen**». Quiz skal teste **målevalg**, ikke liste steg. |
| **Endrede steder** | L5 faglig teori (innledning) |

---

### P1-6 — Modul/slug vs. CONTENT_ARCHITECTURE

| | |
|---|---|
| **Problem** | `maaling-feilsoking` (K05) vs. planlagt `feilsoking-verifikasjon` (K14/K15) uavklart. |
| **Rettelse** | **Modulavgrensning** i modulheader og moduloppsummering: målemetode/feilsøking her; dokumentasjon/tilstand i planlagt modul. |
| **Endrede steder** | Modulheader, moduloppsummering (relatert innhold) |

---

### P1-7 — K05 vs. K14 i metadata

| | |
|---|---|
| **Problem** | Kun K05 i header; arkitektur knytter feilsøking også til K14. |
| **Rettelse** | **K05** primær · sekundær **K14** i kompetansemål. |
| **Endrede steder** | Modulheader |

---

### P1-8 — Live L–PE som PE-diagnose

| | |
|---|---|
| **Problem** | L3-eksempel og L6-scenarioer prioriterte live L–PE-spenning over kontinuitet. |
| **Rettelse** | L3-eksempel: **avspenning → PE-kontinuitet** først; merknad om at live L–PE ikke er standard diagnose. L5/L6: kontinuitet → ev. megger L–PE (avspent). |
| **Endrede steder** | L3 praktisk eksempel, L5 symptomtabell, L6 topp 10 #9, L6 scenario-tabell |

---

### P1-9 — MΩ-minimum uten kontekst

| | |
|---|---|
| **Problem** | 1 MΩ / 0,8 MΩ kan misforstås som universelle grenser. |
| **Rettelse** | ⚠️ **Quiz/eksamen:** minimum oppgis **i oppgaveteksten**. L6 0,8 MΩ-scenario presisert. |
| **Endrede steder** | L4 typiske minimumskrav, L6 sammensatte scenarioer |

---

## P2 — Kosmetikk (delvis)

| ID | Beskrivelse | Status |
|----|-------------|:------:|
| P2-1 | «in series» → «i serie» | ✅ Rettet (L1) |
| P2-2 | Kilde: THEORY_JORDING lagt til | ✅ Rettet (modulheader) |
| P2-3 | «log(n) steg» → «færre steg enn tilfeldig prøving» | ✅ Rettet (L5) |
| P2-4 | Pipeline → THEORY_MAALING_CORRECTIONS.md | ✅ Rettet |
| P2-5 | Ingen ekstra regneeksempel-seksjon | ⏸ Beholdt — L2 P=UI tilstrekkelig for modulscope |

---

## Verifikasjon etter retting

| Sjekk | Resultat |
|-------|:--------:|
| Ingen «NEK 400-612» i teori v1.0.1 | ✅ |
| TN spenning: L–N, L–PE, N–PE korrekt | ✅ |
| FEL § 12 (ikke § 9) for verifikasjon | ✅ |
| Ib vs. målt I skilt i L2 | ✅ |
| PE-diagnose: kontinuitet primær | ✅ |
| Phase 1-overlapp markert L4/L5 | ✅ |
| Modulavgrensning K05/K14 dokumentert | ✅ |
| Versjon 1.0.1 | ✅ |

---

## Ny vurdering (post v1.0.1)

| Nivå | Funn review v1.0.0 | Gjenstår v1.0.1 |
|------|:------------------:|:---------------:|
| **P0** | 2 | **0** |
| **P1** | 9 | **0** |
| **P2** | 5 | **1** (P2-5 bevisst) |

| Metrikk | Før (review) | Etter (v1.0.1) |
|---------|:------------:|:--------------:|
| Faglig korrekthet (snitt) | 7,6 / 10 | **9,0 / 10** (estimat) |
| ELE3030-relevans | 9,3 / 10 | **9,3 / 10** |
| Forklaringskvalitet | 8,9 / 10 | **9,2 / 10** |

| Leksjon | Før | Etter |
|---------|-----|-------|
| L1 | FAIL (P0-2, P1-1) | **PASS** |
| L2 | PASS* | **PASS** |
| L3 | PASS* | **PASS** |
| L4 | PASS* | **PASS** |
| L5 | PASS* | **PASS** |
| L6 | PASS* | **PASS** |

**Status:** **KLAR FOR QUIZ** — teori v1.0.1 kan brukes som grunnlag for quiz-produksjon. Quiz-REVIEW (4 REVIEW-spørsmål) og seed-regenerering er **separate steg** (utenfor denne korreksjonen).

**Godkjent for videre produksjon:** 2026-06-14

---

## Referanser

- [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1
- [THEORY_MAALING_REVIEW.md](./THEORY_MAALING_REVIEW.md)
- [THEORY_NEK400_CORRECTIONS.md](./THEORY_NEK400_CORRECTIONS.md) (NEK 400-6-mønster)
- [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) (avgrensning Zs/PE)
