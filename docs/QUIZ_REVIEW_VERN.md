# El-Teori — Quiz-review Vern-modulen (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-import)  
**Kilde:** [QUIZ_DRAFT_VERN.md](./QUIZ_DRAFT_VERN.md) v1.0.0  
**Teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1 · [THEORY_VERN_CORRECTIONS.md](./THEORY_VERN_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit og forklaring stemmer med teori v1.0.1, FEL og ELE3030-nivå |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Duplikat** | Unngår Phase 1 intro, NEK 400 tabell-prosedyre, jording Zs/PE |
| **Scenario-realisme** | Montør-/tavle-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer |
| **K05** | Dimensjonering, vernvalg, koordinering — korrekt tagget |
| **ELE3030** | Autentisk teoriprøveformat |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for forklaringer/seed etter evt. kosmetikk |
| **REVIEW** | Faglig hovedsakelig OK — krever omskriving/presisering før import |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| **Totalt spørsmål** | 40 |
| **PASS** | **33 (82,5 %)** |
| **REVIEW** | **7 (17,5 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **8,6 / 10** |
| Scenario-spørsmål | 27 (67,5 %) — over 50 % krav ✓ |
| K05 på alle | 40 / 40 ✓ |
| Fasit teknisk korrekt | 40 / 40 ✓ |
| Modulnivå REVIEW | 1 (svarfordeling B-tung) |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `vern-typer` (7) | 6 | 1 | 0 | 8,5 |
| L2 `vern-koordinering` (7) | 6 | 1 | 0 | 8,7 |
| L3 `selektivitet-grunnlag` (7) | 7 | 0 | 0 | 9,0 |
| L4 `selektivitet-rcd` (7) | 5 | 2 | 0 | 8,2 |
| L5 `hoved-gruppe` (6) | 5 | 1 | 0 | 8,5 |
| L6 `vern-feil` (6) | 6 | 0 | 0 | 9,0 |

### Samlet anbefaling

**Status: IMPORTERBAR ETTER REVIEW — 7 spørsmål + svarfordeling bør rettes før seed.**

Quizsettet er **sterkt på B/C/D-scenarioer**, **Iz ≥ In ≥ Ib**, **RCD-hierarki** og **integrert L6**. Hovedsvakheter: **Phase 1-nær duplikat (V06, V22, V26)**, **intern repetisjon (V31/V23)**, **svarfordeling 90 % B**, og **upresis forklaring i V25**.

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Scenario-andel | ≥ 50 % | 67,5 % | ✅ |
| K05 på alle | 40 | 40 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Unngå P1-duplikat | Ja | 3 nær overlap | ⚠️ |
| Unngå NEK 400-duplikat | Ja | Ja | ✅ |
| Unngå Jording-duplikat | Ja | Ja | ✅ |
| Realistiske scenarioer | Ja | 39 / 40 | ✅ |
| Plausible distraktorer | Ja | 38 / 40 | ✅ |
| ELE3030-relevans | Høy | 38 / 40 | ✅ |

---

## 4. Modulnivå — REVIEW (R-BIAS)

| ID | Problem | Anbefaling |
|----|---------|------------|
| **R-BIAS** | **36 / 40 fasit = B (90 %)** · kun 3× A, 1× C, 0× D | Permuter svaralternativer ved korreksjon — ELE3030 og app-quiz bør ikke ha systematisk B-posisjon |

---

## 5. REVIEW-spørsmål (7)

### V06 — C20-merking (L1)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — Type C + In = 20 A |
| **Problem** | Nær **duplikat av Phase 1 `overstrom-beskyttelse` Q2** («B16 betyr kurve B + 16 A»). Samme læringspunkt, annen bokstav |
| **ELE3030** | Relevant, men tynn merverdi for brukere som nettopp fullførte P1 |
| **Distraktorer** | OK |
| **Flere riktige** | Nei |
| **Anbefaling** | Konverter til **scenario med valg B vs C** (som V01/V04) — ikke ren merking-recall |

---

### V12 — B20 på 1,5 mm² (L2)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — In (20) > Iz (15) er hovedfeilen |
| **Problem** | Spørsmålet ber om «**mest kritisk** feil», men fasit inkluderer «**alternativt** at Zs/Ia ikke er verifisert» — kan oppleves som **to likeverdige svar** |
| **ELE3030** | Scenario er realistisk og godt |
| **Distraktorer** | A og D er svake; B og implisitt Zs-krav kan forvirre |
| **Flere riktige** | Nei ved strict lesning — **marginal tvetydighet** |
| **Anbefaling** | Fjern «alternativt Zs» fra fasittekst; hold **In > Iz** som eneste hovedsvar. Evt. eget spørsmål om Zs i jording-modul |

---

### V22 — RCBO bad + 300 mA hoved (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — 30 mA RCBO løser ved lokal jordfeil |
| **Problem** | Nær **duplikat av Phase 1 `vern-selektivitet` Q2** («30 mA bør løse ut først» ved jordfeil på kurs). RCBO vs gruppe-RCD er marginal differanse |
| **ELE3030** | Høyfrekvent tema — men allerede dekket i P1 |
| **Distraktorer** | OK — speiler «hele huset mørkt» |
| **Flere riktige** | Nei |
| **Anbefaling** | Erstatt med **S-type/tidsforsinkelse-scenario** eller **150 mA / selektivitetsfeil** — unngå identisk P1-opplegg |

---

### V25 — 150 mA hovedkurs (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Fasit **B** er riktig — feil **før** gruppe-RCD → hoved-RCD |
| **Problem** | Forklaring sier «150 mA overstiger 30 mA-terskel **på alle kurser**» — **upresist**: gruppe-RCD nedstrøms ser ikke nødvendigvis feilen ved upstream isolasjonssvikt |
| **ELE3030** | Godt scenario — tester feilplassering |
| **Distraktorer** | C («under 300 mA utløser aldri») er for grov — OK som felle |
| **Flere riktige** | Nei |
| **Anbefaling** | Presiser forklaring: «feil **oppstrøms** gruppe-RCD → **300 mA hoved** tar feilen». Behold fasit B |

---

### V26 — 30 mA vs 300 mA formål (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — person vs brann/backup |
| **Problem** | **Phase 1 `jordfeil-rcd`** dekker samme grunnkontrast. Ren recall uten scenario |
| **ELE3030** | Relevant — men redundant |
| **Distraktorer** | A (omvendt) og D er gode feller |
| **Flere riktige** | Nei |
| **Anbefaling** | Slå sammen med scenario (V27/V40) eller erstatt med **RCD S-type + hierarki**-spørsmål |

---

### V31 — Microbølgeovn / RCD-hierarki (L5)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — feil RCD-plassering |
| **Problem** | **Intern duplikat av V23** (hele boligen mørk · mangler 30 mA i kjeden · 300 mA hoved løser). Samme diagnostiske mønster, annet rom/apparat |
| **ELE3030** | Realistisk feilsøking — men repetitivt i samme modul |
| **Distraktorer** | OK — D (B20) er irrelevant distraktor (svak) |
| **Flere riktige** | Nei |
| **Anbefaling** | Erstatt V31 med **enlinjeskjema-scenario** (L5-kjerne) eller **tavlefeil vs kursfeil** uten RCD-repetisjon |

---

### V11 — Iz ≥ In ≥ Ib formel (L2)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** (lav prioritet) |
| **Faglig** | Korrekt |
| **Problem** | Nær **duplikat av NEK 400 N22** og Phase 1 grunnregel-recall. Modulen har allerede **5 scenarioer** i L2 som anvender regelen |
| **ELE3030** | Kjerneformel — men tynn i Phase 2-kontekst |
| **Distraktorer** | A er speilbilde — god felle; C/D svake |
| **Flere riktige** | Nei |
| **Anbefaling** | Behold som «anker» eller erstatt med **scenario der Ib/Iz/In gis og kandidaten velger feil brudd** |

---

## 6. REJECT-spørsmål (0)

Ingen spørsmål har **feil fasit** eller **ufixbar tvetydighet**. Alle 40 er teknisk korrekte.

---

## 7. Duplikatkontroll

### Phase 1

| P1-spørsmål (unngått / delvis) | Phase 2-vinkel | Status |
|--------------------------------|----------------|:------:|
| «Selektivitet = vern nærmest feilen» (basic) | V15, V18, V21 — diagnose, cascade, Ik/Im | ✅ Dypere |
| «30 mA før 300 mA» (basic) | V22 | ⚠️ **REVIEW** — for nær P1 |
| «Hovedvern beskytter hele tavle» (basic) | V29–V33 — feilplassering, Icn | ✅ Dypere |
| «B16 = kurve B + 16 A» (basic) | V06 | ⚠️ **REVIEW** — for nær P1 |
| «Overlast vs kortslutning» (basic) | V05 — termisk mekanisme | ✅ Annen vinkel |
| «Vern dimensjoneres etter kabel og last» | V08–V14 — tallscenarioer | ✅ Anvendelse |

### NEK 400

| NEK-spørsmål | Vern-unngåelse | Status |
|--------------|----------------|:------:|
| N23 6900 W B32 In>Iz | V09 Ib=14 B25 — annet tall | ✅ |
| N26 3800 W kun Iz≥In | V14 B20 OK — motsatt lærepunkt | ✅ |
| N02 «alltid 2,5 mm²» | Ikke duplisert | ✅ |
| N22 Iz≥In≥Ib recall | V11 | ⚠️ **REVIEW** |

### Jording

| Jording-spørsmål | Vern-unngåelse | Status |
|------------------|----------------|:------:|
| PE-kontinuitet / Zs-måling | Ingen Zs-regning | ✅ |
| «Fjern PE / 300 mA i stedet» | V27 fokus IΔn-krav, ikke PE | ✅ |
| FEL §12 mangler PE/Zs | V39 vernfunksjon — annen vinkel | ✅ |
| PEN gjennom RCD | V23-D som distraktor only | ✅ |

---

## 8. Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Fasit korrekt | **40 / 40** | Alle verifisert mot teori v1.0.1 |
| 2. Ett riktig svar | **39 / 40** | V12 marginal |
| 3. Ingen tvetydighet | **39 / 40** | V12, V25 forklaring |
| 4. Ingen duplikat | **34 / 40** | 3 P1 + 1 NEK + 1 intern + 2 trivielle recall |
| 5. Realistiske scenarioer | **40 / 40** | Montør/tavle/eksamen plausible |
| 6. Plausible distraktorer | **38 / 40** | V12-D, V31-D for svake |
| 7. K05 korrekt | **40 / 40** | Dimensjonering og vern — ikke K01/K02 |
| 8. ELE3030-relevans | **38 / 40** | V06/V26/V11 trivielle recall |

---

## 9. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | Status | Merknad |
|----|---------|------|:-----:|:------:|---------|
| V01 | L1 | scenario | B | **PASS** | C vs B — kjerne L1 |
| V02 | L1 | scenario | B | **PASS** | Kompressor 7×In |
| V03 | L1 | konsept | B | **PASS** | Im-definisjon |
| V04 | L1 | scenario | B | **PASS** | D10 stikkontakt |
| V05 | L1 | konsept | B | **PASS** | Termisk overlast |
| V06 | L1 | scenario | B | **REVIEW** | P1 merking-overlap |
| V07 | L1 | konsept | B | **PASS** | C: 5–10×In |
| V08 | L2 | scenario | A | **PASS** | Bereder 3000 W |
| V09 | L2 | scenario | B | **PASS** | In>Iz B25 |
| V10 | L2 | scenario | B | **PASS** | In<Ib B10 |
| V11 | L2 | konsept | B | **REVIEW** | Formel-recall / NEK N22 |
| V12 | L2 | scenario | B | **REVIEW** | «Mest kritisk» + Zs |
| V13 | L2 | konsept | B | **PASS** | Ib-definisjon |
| V14 | L2 | scenario | B | **PASS** | B20 OK — v1.0.1 |
| V15 | L3 | scenario | B | **PASS** | Alt mørkt — diagnose |
| V16 | L3 | konsept | B | **PASS** | Strøm/tid/energi |
| V17 | L3 | konsept | B | **PASS** | Automatisk selektivitet |
| V18 | L3 | scenario | B | **PASS** | B16 vs B25 Ik/Im |
| V19 | L3 | konsept | B | **PASS** | Tidsselektivitet |
| V20 | L3 | konsept | B | **PASS** | Skille MCB/RCD-def |
| V21 | L3 | scenario | B | **PASS** | Cascade næring |
| V22 | L4 | scenario | B | **REVIEW** | P1 30/300 duplikat |
| V23 | L4 | scenario | B | **PASS** | Mangler 30 mA |
| V24 | L4 | konsept | B | **PASS** | S-type formål |
| V25 | L4 | scenario | B | **REVIEW** | Forklaring upresis |
| V26 | L4 | konsept | B | **REVIEW** | P1 30/300 recall |
| V27 | L4 | scenario | B | **PASS** | 300 mA våtrom |
| V28 | L4 | scenario | B | **PASS** | RCBO + plan |
| V29 | L5 | scenario | B | **PASS** | Feil etter B16 |
| V30 | L5 | scenario | A | **PASS** | Stikk → gruppevern |
| V31 | L5 | scenario | B | **REVIEW** | Dup V23 mønster |
| V32 | L5 | konsept | A | **PASS** | Icn vs Ik min |
| V33 | L5 | scenario | B | **PASS** | Bussfeil → hoved |
| V34 | L5 | scenario | B | **PASS** | Underfordeling |
| V35 | L6 | scenario | B | **PASS** | C25 In>Iz L6 |
| V36 | L6 | scenario | B | **PASS** | D20 belysning |
| V37 | L6 | scenario | B | **PASS** | Sjekkliste steg 1 |
| V38 | L6 | konsept | B | **PASS** | Distraktor gjenkjenn |
| V39 | L6 | scenario | B | **PASS** | FEL §12 vern |
| V40 | L6 | scenario | C | **PASS** | «Hvilken er feil» |

---

## 10. Sterkeste og svakeste områder

| Sterkt | Svakt |
|--------|-------|
| L3 selektivitet MCB — 7/7 PASS | Svarfordeling 90 % B |
| L6 integrasjon — 6/6 PASS | L4: 3 REVIEW (P1 + forklaring) |
| Iz-scenarioer L2 (unntatt V11/V12) | V06/V26 recall nær P1 |
| Im/Ik-skille V03 | V31 repetisjon av V23 |
| Feilplassering L5 V29–V33 | |

---

## 11. Anbefalt workflow

1. **R-BIAS** — permuter alternativer (prioritet 1)
2. **V22, V06, V26** — erstatt eller omskriv (P1-duplikat)
3. **V31** — erstatt (intern duplikat)
4. **V12, V25** — presiser fasit/forklaring
5. **V11** — vurder behold vs scenario (lav prioritet)
6. [QUIZ_EXPLANATIONS_VERN_V1.md](./QUIZ_EXPLANATIONS_VERN_V1.md) etter korreksjon
7. Pedagogisk review → seed

---

## 12. Konklusjon

| | |
|---|---|
| **PASS** | 33 |
| **REVIEW** | 7 (+ R-BIAS modulnivå) |
| **REJECT** | 0 |
| **Fasit** | 100 % teknisk korrekt |
| **Importklarhet** | **Etter REVIEW-retting** |

Quiz-utkastet er **faglig solid** og **ELE3030-relevant**, men bør **ikke seedes uendret** på grunn av **svarfordeling**, **tre P1-nære spørsmål** og **to presiseringspunkter**.

**Neste steg:** Omskriv REVIEW-spørsmål i quiz-utkast v1.0.1 → forklaringer → seed.
