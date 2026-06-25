# El-Teori — Vekselstrøm teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_VEKSELSTROM_REVIEW.md](./THEORY_VEKSELSTROM_REVIEW.md)  
**Måldokument:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** P1 lukket · relevante P2 lukket. Ingen SQL. Ingen quiz. Ingen mikroleksjoner. Ingen nye leksjoner.

---

## Oppsummering

| Kategori | Antall funn | Rettet | Status |
|----------|:-----------:|:------:|:------:|
| **P0** | 0 | — | ✅ Ingen funn |
| **P1** | 9 | 9 | ✅ Lukket |
| **P2** | 5 | 4 | Delvis (P2-5 bevisst beholdt) |

**Versjon:** `THEORY_VEKSELSTROM_PHASE2.md` oppdatert til **1.0.1**.

**Status etter korreksjon:** **KLAR FOR QUIZ**

---

## P0 — Kritiske rettinger

**Ingen P0 funnet i review — ingen endringer nødvendig.**

---

## P1 — Forbedringer (alle lukket)

### P1-1 — L2 spenningsfall dupliserer Phase 1 `elektriske-storrelser`

| | |
|---|---|
| **Problem** | Praktisk eksempel: 2000 W ovn, ~205 V — identisk scenario som P1 spenningsfall. |
| **Rettelse** | Nytt scenario: **garasje 3000 W**, lang kurs **3G1,5**, **U tavle 230 V** vs. **U ovn 218 V**, R fra merkeplate **U_nom²/P**. |
| **Endrede steder** | L2 praktisk eksempel, L2 «Hva kandidaten må kunne» (218 V vs. 230 V) |

---

### P1-2 — L3 sum-på-kurs overlapper Phase 1 `effekt-energi`

| | |
|---|---|
| **Problem** | Stue B16, sum **2370 W** — identisk med P1 `effekt-energi`. |
| **Rettelse** | Garasje **B16** med **cos φ < 1** (avtrekksvifte 400 W, cos φ 0,85) + resistiv last → **Ib ≈ 11,0 A**. Ib-metode utvidet med **P/(U×cos φ)**. |
| **Endrede steder** | L3 læringsmål, Ib-seksjon, praktisk eksempel |

---

### P1-3 — L1 regneeksempel 1500 W dupliserer Batch2

| | |
|---|---|
| **Problem** | Varmekabel 1500 W → 6,5 A → B10 — dupliserer P1/seed Batch2. |
| **Rettelse** | **Speilovn bad 2750 W** → **12,0 A** → **B16** dedikert kurs. |
| **Endrede steder** | L1 regneeksempel 1 |

---

### P1-4 — Overlapp NEK 400 tabelloppslag (Ib = P/U)

| | |
|---|---|
| **Problem** | NEK eier Iz-tabell; Vekselstrøm eier cos φ/√3 — risiko for identiske quiz-stems. |
| **Rettelse** | **Modulgrense-blokk** i L3: NEK = **Iz ≥ In ≥ Ib** med tabell · Vekselstrøm = regn **Ib** fra last (cos φ, √3). |
| **Endrede steder** | L3 faglig teori (Ib-seksjon) |

---

### P1-5 — L1 RMS/AC overlapper Måling L1

| | |
|---|---|
| **Problem** | RMS og AC vs. DC overlapper `maaling-feilsoking` L1. |
| **Rettelse** | **Modulgrense-blokk** i L1 integrasjonstabell: Måling = modus/CAT/prosedyre · Vekselstrøm = RMS i **P/I-regning**. |
| **Endrede steder** | L1 faglig teori (integrasjon + modulgrense) |

---

### P1-6 — B13 listet som typisk vern (L6)

| | |
|---|---|
| **Problem** | B13 er uvanlig i norske boliganlegg — forvirrende distraktor. |
| **Rettelse** | Typisk vern-liste: **B10, B16, B20, B25, B32** (B13 fjernet). |
| **Endrede steder** | L6 «Typiske tall på eksamen» |

---

### P1-7 — Spenningsfall: inkonsistent R i L2 regneeksempler

| | |
|---|---|
| **Problem** | R vekslet mellom **23 Ω** (U/I under last) og **26,5 Ω** (merkeplate); feil I/P ved spenningsfall. |
| **Rettelse** | Konsekvent modell: **R = U_nom² / P** fra merkeplate → **I = U_målt / R**. 2300 W ovn: **R = 23,0 Ω**; ved **U = 210 V** → **I ≈ 9,1 A**, **P ≈ 1910 W**. Garasje-eksempel bruker **R = 17,6 Ω** (3000 W). |
| **Endrede steder** | L2 praktisk eksempel, regneeksempel 1 og 2 |

---

### P1-8 — L3 η-tabell: glødepære «5 % virkningsgrad»

| | |
|---|---|
| **Problem** | Glødepære «η 5 %» blander **lysutbytte** med motor-**η = P_ut/P_in**. |
| **Rettelse** | Tabell delt: **Motor η**, **Energieffektivitet (K06)**, **Varmeovn**. Eksamensfelle og huskeregler presisert. |
| **Endrede steder** | L3 læringsmål, faglig teori, «Hvorfor regelen», eksamensfeller, huskeregler, «Hva kandidaten må kunne» |

---

### P1-9 — Leksjonsplan avviker fra PHASE2_CONTENT_ARCHITECTURE

| | |
|---|---|
| **Problem** | Canonical slugs (`strom-spenning-effekt`, …) erstatter P2-05-slugs (`ac-grunnlag`, …). |
| **Rettelse** | **Leksjonsplan v1.0.1 (canonical)** i modulheader: seed/quiz/mikroleksjoner skal følge **teori-slugene**. CONTENT_ARCHITECTURE-sync ved seed-fase — utenfor denne korreksjonen. |
| **Endrede steder** | Modulheader |

---

## P2 — Kosmetisk og presisering

| ID | Problem | Rettelse | Status |
|----|---------|----------|:------:|
| P2-1 | L1 «batteri/ solcelle» dobbelt mellomrom | «batteri/solcelle» | ✅ |
| P2-2 | L4 «Ingen nøytral nødvendig» upresist | Presisert: ren trefase-last uten N i **selve lasten**; N i **TN** for enfase/ubalanse | ✅ |
| P2-3 | L1 LED/dimmer flimmer-linje | Fjernet — 50 Hz som **varme** for resistiv last | ✅ |
| P2-4 | L3 eksamensfelle LED vs. η-tabell | Strammet etter P1-8: K06 energieffektivitet, **ikke** motor-η | ✅ |
| P2-5 | L5 «cos φ = 0 teoretisk ekstrem» | **Beholdt** — gyldig distraktor på ELE3030 | ➖ Beholdt |

---

## Re-vurdering etter v1.0.1

| Metrikk | v1.0.0 (review) | v1.0.1 (etter korreksjon) |
|---------|:---------------:|:-------------------------:|
| **P0** | 0 | **0** |
| **P1** | 9 | **0** |
| **P2** | 5 | **0*** |
| Faglig korrekthet (snitt) | 8,4 | **9,1** |
| Phase 1-duplikater | P1-1–P1-3 | **Lukket** |
| Modulgrenser (NEK/Måling/Vern) | P1-4–P1-6 | **Dokumentert i teori** |
| R-konsistens spenningsfall | P1-7 | **Lukket** |
| η vs. K06 | P1-8 | **Lukket** |
| Leksjonsplan vs. arkitektur | P1-9 | **Canonical dokumentert** |

\* P2-5 bevisst uendret (gyldig pensum-distraktor).

### Leksjonsscore (re-vurdert)

| Leksjon | v1.0.0 | v1.0.1 |
|---------|:------:|:------:|
| L1 Strøm, spenning, effekt | PASS* | **PASS** |
| L2 Ohms lov i praksis | PASS* | **PASS** |
| L3 Effekt, energi, virkningsgrad | PASS* | **PASS** |
| L4 Enfase og trefase | PASS* | **PASS** |
| L5 Cos φ og reaktiv effekt | PASS | **PASS** |
| L6 Eksamen og feil | PASS* | **PASS** |

**Status:** **KLAR FOR QUIZ** — teori v1.0.1 kan brukes som grunnlag for quiz-produksjon. Quiz-design skal følge modulgrense-notater (P1-4, P1-5) og unngå P1-identiske stems.

**Godkjent for videre produksjon:** 2026-06-14

---

## Endringsoversikt (fil)

| Område | Endring |
|--------|---------|
| Modulheader | v1.0.1, CORRECTIONS-lenke, leksjonsplan v1.0.1 canonical + seed/quiz-notat |
| L1 | Modulgrense Måling, speilovn 2750 W, batteri/solcelle, fjernet LED/dimmer |
| L2 | Garasje spenningsfall, R = U²/P, regneeksempler 23,0 Ω |
| L3 | Ib med cos φ, modulgrense NEK, η/K06-tabell, garasje B16, eksamensfelle |
| L4 | Presisert N-leder i TN vs. ren trefase-last |
| L6 | B13 fjernet fra typisk vern-liste |
| Modulfooter | Status KLAR FOR QUIZ |

---

## Referanser

- [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1
- [THEORY_VEKSELSTROM_REVIEW.md](./THEORY_VEKSELSTROM_REVIEW.md)
- [THEORY_KRETSSKJEMA_CORRECTIONS.md](./THEORY_KRETSSKJEMA_CORRECTIONS.md) (mal)
- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) § P2-05
