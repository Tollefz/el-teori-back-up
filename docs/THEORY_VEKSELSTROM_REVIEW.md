# El-Teori — Kvalitetsreview Vekselstrøm og effekt (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 vekselstrøm/effekt-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen omskriving. Ingen SQL. Ingen quiz.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **8,5 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,4 / 10** |
| Gjennomsnitt forklaringskvalitet | **8,9 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **9** |
| **P2 (kosmetisk)** | **5** |
| Regneeksempler kontrollert | **18 / 18** matematisk OK* |
| `⚠️ [VERIFISER]`-markeringer i kilden | **22** |

*\*Med forbehold om avrunding (1,73 vs. √3) og P1-7 pedagogisk R-konsistens i spenningsfall.*

### Samlet anbefaling

**Status: KLAR FOR QUIZ — 0 P0. P1 rettes i v1.0.1 parallelt med quiz-skriving.**

Teoriutkastet er **sterkt på ELE3030-kjernetemaer**: AC/DC, **RMS**, **P = U × I**, **√3 trefase**, **cos φ intro**, **kWh/η** og **L6 sjekkliste**. **Trefaseformler og cos φ-regning** er **faglig korrekte** for symmetrisk trefase/enfase på montør-nivå. Sprint-formatet matcher NEK/Jording/Vern/Måling/Kretsskjema-pipeline. **Hovedutfordring:** **Phase 1-overlapp** i spenningsfall og sum-på-kurs-scenarioer, **η-tabell** (glødepære) som kan forvirre, og **leksjonsslugs** som avviker fra PHASE2_CONTENT_ARCHITECTURE — ikke blokkerende formelfeil.

**Anbefalt workflow:**

1. Rett **P1-1/P1-2/P1-3** (duplikat-scenarioer mot P1) i v1.0.1
2. Presiser **P1-7** (R ved spenningsfall) og **P1-8** (η definisjon)
3. Merk **P1-4/P1-5/P1-6** i quiz-design — unngå identiske stems som P1/NEK/Måling
4. Lukk **VERIFISER**-punkter (var-enhet, B13, asymmetri, inrush)
5. Publiser **THEORY_VEKSELSTROM_CORRECTIONS.md** → **v1.0.1**
6. Start **QUIZ_DRAFT_VEKSELSTROM.md**

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **Grunnleggende elektroteknikk** | RMS, Ohm, P/UI, √3, cos φ |
| **NEK 400:2022** (struktur) | 230/400 V TN, Ib = P/U i tabelloppslag |
| **NEK EN 50160** | Spenningskvalitet (L1 header — merket VERIFISER) |
| **Phase 1-teori** | `elektriske-storrelser`, `ohms-lov`, `effekt-energi`, `serie-parallell` |
| **Phase 2-teori** | `vern-selektivitet` (Ib, cos φ), `maaling-feilsoking` (AC RMS), `nek-400-normer` (Ib uten cos φ) |
| **PHASE2_CONTENT_ARCHITECTURE** | P2-05 leksjonsplan, K05/K06 |
| **THEORY_MAALING_REVIEW.md** | AC/RMS-overlapp, spenningsfall-mønster |
| **THEORY_VERN_REVIEW.md** | Ib-formel med cos φ — komplementær rolle |

### 2.2 Prioritering

| Nivå | Betydning |
|------|-----------|
| **P0** | Faglig feil eller utdatert referanse som lærer kandidaten feil svar på ELE3030 |
| **P1** | Forenkling, overlapp, uklar terminologi, scenario-logikk, arkitekturavvik — bør rettes før seed |
| **P2** | Formulering, kosmetikk, pedagogisk presisjon |

### 2.3 Scoring per leksjon

| Score | Faglig korrekthet | ELE3030-relevans | Forklaringskvalitet |
|-------|-------------------|------------------|---------------------|
| 9–10 | Solid, få forbehold | Kjerneeksamenstema | Tydelig, komplett |
| 7–8 | Hovedsakelig korrekt | Høy relevans | God struktur |
| 5–6 | Vesentlige forbehold | Middels | Hull eller uklarhet |
| 1–4 | Alvorlige feil | Lav | Utilstrekkelig |

---

## 3. Kontrollområde 1–10 (oversikt)

| # | Kontrollområde | Resultat | Merknad |
|---|----------------|:--------:|---------|
| 1 | Faglig korrekthet | **PASS*** | *P1-7 R-konsistens spenningsfall |
| 2 | ELE3030-relevans | **PASS** | L6 sjekkliste, √3, cos φ, distraktorer |
| 3 | Trefaseformler (√3) | **PASS** | Alle 6 √3-eksempler matematisk OK |
| 4 | Cos φ og reaktiv effekt | **PASS*** | *P1-8 η/var presisjon |
| 5 | Virkningsgrad (η) | **PASS*** | *P1-8 glødepære-tabell |
| 6 | RMS-begrepet | **PASS** | L1 korrekt: 230 V RMS, √2 topp |
| 7 | Ohms lov-eksempler | **PASS*** | *P1-7 målt R vs. fast R |
| 8 | Praktiske regneeksempler | **PASS** | 18/18 OK med 1,73 |
| 9 | Duplikater P1/NEK/Vern/Måling | **PASS*** | *P1-1–P1-6 quiz-risiko |
| 10 | Pedagogikk | **PASS** | L1→L6 progresjon, modulgrense L6 |

---

## 4. P0 — Må rettes før publisering

**Ingen P0 funnet.**

### 4.1 Kritisk formel-audit (spesialfokus)

| Tema | Formel i kilden | Verifisert | Kommentar |
|------|-----------------|:----------:|-----------|
| **Enfase resistiv** | P = U × I | ✅ | Standard |
| **Enfase cos φ** | P = U × I × cos φ | ✅ | L5 enfase — korrekt |
| **Trefase symmetrisk** | P = √3 × U_L-L × I × cos φ | ✅ | **Montør-standard** — I = linjestrøm |
| **I trefase** | I = P / (√3 × U × cos φ) | ✅ | L4, L6 — alle tall stemmer |
| **RMS topp** | U_top ≈ U_RMS × √2 | ✅ | 230 × 1,41 ≈ 325 V |
| **S enfase** | S = U × I | ✅ | L5 |
| **cos φ** | cos φ = P / S | ✅ | L5 eksempel 2: 2000/2300 ≈ 0,87 |
| **Energi** | E = P × t (kW × h = kWh) | ✅ | L3, L6 |
| **η** | η = P_ut / P_in | ✅ | Definisjon OK — **tolkning** P1-8 |

**√3-regning — alle kontrollerte:**

| Sted | Beregning | Dokument | Beregnet | OK |
|------|-----------|:--------:|:--------:|:--:|
| L4 praktisk | 11000/(1,73×400) | 15,9 A | 15,9 A | ✅ |
| L4 ex.3 trefase | 3000/(1,73×400) | 4,3 A | 4,34 A | ✅ |
| L6 kompressor | 5500/(1,73×400×0,85) | 9,4 A | 9,35 A | ✅ |
| L6 ex.2 | 8000/(1,73×400×0,9) | 12,9 A | 12,84 A | ✅ |

**Cos φ-regning — alle kontrollerte:**

| Sted | Beregning | Dokument | Beregnet | OK |
|------|-----------|:--------:|:--------:|:--:|
| L5 tabell | 2300/(230×0,8) | 12,5 A | 12,5 A | ✅ |
| L5 praktisk | 1500/(230×0,8) | 8,2 A | 8,15 A | ✅ |
| L5 ex.1 | 3680/(230×0,85) | 18,8 A | 18,82 A | ✅ |
| L5 ex.3 motor | 2300/(230×0,75) | 13,3 A | 13,33 A | ✅ |

**Enheter (W, kW, Wh, kWh, var, VA):**

| Enhet | Bruk i kilden | Vurdering |
|-------|---------------|-----------|
| **W / kW** | P, effekt | ✅ Konsekvent |
| **Wh / kWh** | E, energi | ✅ Konsekvent |
| **VA** | S, tilsynelatende | ✅ Korrekt |
| **var** | Q, reaktiv | ⚠️ Merket VERIFISER — riktig SI-symbol, men sjelden regnet på ELE3030 |
| **kvar** | — | ✅ **Ikke brukt** — unngår industridybde |
| **A** | I, strøm | ✅ Skilt fra Hz |

Kontrollert mot kjente P0-mønstre fra andre Phase 2-reviews:

| Kjent feil (andre moduler) | Status i Vekselstrøm |
|----------------------------|:--------------------:|
| NEK 400-612 (utdatert) | ✅ Ikke brukt |
| L–PE ≈ 0 V som TN-indikator | ✅ Ikke relevant |
| FEL § 9 som verifikasjon | ✅ Ikke brukt |
| √3 glemt på trefase | ✅ **Ikke funnet** — konsekvent |
| P = U×I på motor uten cos φ som «fasit» | ✅ L5 adresserer eksplisitt |

---

## 5. P1 — Bør forbedres

### P1-1 — L2 spenningsfall dupliserer Phase 1 `elektriske-storrelser`

| | |
|---|---|
| **Sted** | L2 praktisk eksempel (~277–293) · Batch2 ~1196–1211 |
| **Problem** | **Nesten identisk scenario:** varmeovn merket 2000 W / 230 V, målt **U ≈ 205–210 V**, lavere P, konklusjon **spenningsfall** — ikke defekt ovn. P1 Batch2 bruker 210 V og 2000 W merkeplate; P2 bruker 205 V og 2000 W. |
| **Konsekvens** | Quiz som tester «svak ovn» uten AC-dybde **dupliserer P1 Q-stems**. |
| **Anbefaling** | Behold spenningsfall i P2, men **endre scenario** i v1.0.1 (f.eks. **garasjeovn lang kurs 3G1,5**, eller **målt U ved tavle vs. ved uttak**). Merk i quiz: P2 = **regning + Ib-konsekvens**, P1 = **gjenkjenning**. |

---

### P1-2 — L3 sum-på-kurs overlapper Phase 1 `effekt-energi`

| | |
|---|---|
| **Sted** | L3 praktisk (~449–468) vs. P1 `effekt-energi` (~1323–1347) |
| **Problem** | Samme mønster: **B16 stuekurs**, summer **TV + PC + ovn + lys**, Ib = P/230, vurder mot In. P1: 2550 W → 11,1 A · P2: 2370 W → 10,3 A. |
| **Konsekvens** | Identisk oppgaveform — sensor kan oppleves repetitiv. |
| **Anbefaling** | P2-versjon: inkluder **cos φ < 1**-last (vifter) i sum, eller **trefase del-last** — eller flytt ren sum til **L6 integrert**. Quiz: minst **50 %** scenario med **cos φ / √3**. |

---

### P1-3 — L1 regneeksempel 1500 W dupliserer Batch2

| | |
|---|---|
| **Sted** | L1 regneeksempel 1 (~127–133) · Batch2 ~1227–1237 |
| **Problem** | **1500 W / 230 V → 6,5 A → B10** — identisk tall og konklusjon. |
| **Anbefaling** | Erstatt med annen last (f.eks. **2750 W speilovn → 12 A → B13/B16**) eller behold med eksplisitt «P2 dybde = AC + RMS-kontekst» i quiz-metadata. |

---

### P1-4 — Overlapp NEK 400 tabelloppslag (Ib = P/U uten cos φ)

| | |
|---|---|
| **Sted** | L3 Ib (~417–421) · NEK L4 `tabelloppslag-iz` (~475–487) |
| **Problem** | Begge bruker **Ib = P/U** resistivt og **sum vs. In**. NEK eier **Iz ≥ In ≥ Ib**; Vekselstrøm eier **cos φ og √3**. |
| **Konsekvens** | **Komplementær**, ikke feil — men quiz må **ikke** teste «2550 W på B16» identisk i begge moduler. |
| **Anbefaling** | Vekselstrøm-quiz: **cos φ** eller **√3** i minst 60 % av Ib-oppgaver · NEK-quiz: **Iz/ tabell**. |

---

### P1-5 — L1 RMS/AC overlapper Måling L1

| | |
|---|---|
| **Sted** | L1 RMS, AC-modus (~73–78) · `maaling-feilsoking` L1 AC RMS (~91–95) |
| **Problem** | Begge forklarer **230 V RMS** og **multimeter AC**. |
| **Konsekvens** | Modulgrense **deklarert** (L1 henviser til måling-modul) — OK i teori, men quiz kan duplisere «hva viser multimeteret?». |
| **Anbefaling** | Vekselstrøm-quiz: RMS i **regne-/effekt-kontekst** · Måling-quiz: **modus, CAT, L–N/N–PE**. |

---

### P1-6 — B13 listet som typisk vern (L6)

| | |
|---|---|
| **Sted** | L6 typiske tall (~987) |
| **Problem** | **B13** er **u vanlig** i norske automatsikrings-serier (B10, B16, B20, B25, B32). Nevnt i P1 `effekt-energi` review som forbehold. |
| **Konsekvens** | Kandidater kan velge **ikke-eksisterende** vern i felt — lav risiko på eksamen hvis oppgave gir alternativer. |
| **Anbefaling** | Erstatt **B13** med **B16** i typisk-liste, eller merk «⚠️ oppgaveavhengig / eldre anlegg». |

---

### P1-7 — Spenningsfall: inkonsistent R i L2 regneeksempler

| | |
|---|---|
| **Sted** | L2 praktisk (~293) · regneeksempel 2 (~309–315) |
| **Problem** | Merkeplate **2300 W → R ≈ 23 Ω** (ved nominelt). Ved **U = 210 V** regnes **I = 210/23 = 9,1 A**. For **fast resistiv last** burde **I = 210/26,5 ≈ 7,9 A** (R fra merkeplate). Praktisk eksempel beregner **R = 205/8,6 = 23,8 Ω** fra **målte** verdier — blander **varm/kald motstand** og **fast R-modell**. |
| **Konsekvens** | Pedagogisk forvirring for lærlinger — ikke nødvendigvis feil eksamenssvar, men **intern inkonsistens**. |
| **Anbefaling** | v1.0.1: Velg én modell — enten **«R ≈ konstant fra merkeplate»** eller **«målt R ved drift»** — og bruk konsekvent. Anbefalt: **R = U_nom²/P** fra merkeplate, deretter **I = U_målt/R**. |

---

### P1-8 — L3 η-tabell: glødepære «5 % virkningsgrad»

| | |
|---|---|
| **Sted** | L3 (~429–433) |
| **Problem** | **η = P_ut/P_in** med **5 W lys / 100 W** = **5 %** er **lysutbytte**, ikke «elektrisk virkningsgrad» i samme forstand som motor. Elektrisk sett blir **100 W → 100 W varme+llys** (η ≈ 100 % energiomsetning). Tabellen **blander η-typer**. |
| **Konsekvens** | Kandidat kan blande **K06 energieffektivitet** (lux per W) med **η-formel**. Eksamensfelle rad 522 sier «LED gir mer lys per W (η)» — **delvis motsigelse** med η-definisjon. |
| **Anbefaling** | Skille **«lysutbytte / energieffektivitet (K06)»** fra **«motor η = P_mek/P_el»**. Omdøp glødepære-rad til **«nytte per W (belysning)»** eller fjern η-symbol for pære. |

---

### P1-9 — Leksjonsplan avviker fra PHASE2_CONTENT_ARCHITECTURE

| | |
|---|---|
| **Sted** | Modulheader (~29) |
| **Problem** | Canonical slugs (`strom-spenning-effekt`, `ohms-lov-praksis`, …) **erstatter** P2-05-slugs (`ac-grunnlag`, `sinus-frekvens`, `ac-effekt`, …). **Bevisst** dokumentert — samme mønster som Kretsskjema P1-2. |
| **Konsekvens** | Seed/quiz **må** følge **THEORY_VEKSELSTROM**-slugs, ikke architecture-tabell. |
| **Anbefaling** | Oppdater **PHASE2_CONTENT_ARCHITECTURE** P2-05 ved v1.0.1 sync — ikke endre teori tilbake. |

---

## 6. P2 — Kosmetisk / pedagogisk presisjon

### P2-1 — L1 «batteri/ solcelle» dobbelt mellomrom

**Sted:** L1 (~43). Kosmetisk.

---

### P2-2 — L4 «Ingen nøytral nødvendig for ren trefase-last»

**Sted:** L4 (~584). Forenklet — i **TN** finnes **N** i de fleste tavler uansett. Presiser «**ren delta-last uten N-leder i tilkobling**» vs. «**anlegg uten N**» — eller behold med VERIFISER.

---

### P2-3 — L1 «blink» og LED/dimmer

**Sted:** L1 (~76). Allerede VERIFISER — kan strykes fra kjerne pensum.

---

### P2-4 — L3 eksamensfelle LED vs. η-tabell

**Sted:** L3 (~522) vs. tabell (~431–432). Begge er **faglig forsvarlig** (samme kWh ved samme W; ulikt **nytte**), men kan **strammes** i v1.0.1 etter P1-8.

---

### P2-5 — L5 «cos φ = 0 er teoretisk ekstrem»

**Sted:** L5 eksamensfeller (~889). God — men **cos φ = 0** distraktor sjelden brukt; beholde.

---

## 7. Regneeksempler — full audit (18/18)

| Leksjon | Eksempel | Kontroll | Status |
|---------|----------|----------|:------:|
| L1 | 1500/230 = 6,5 A | 6,52 | ✅ |
| L1 | 228×12 = 2736 W | OK | ✅ |
| L1 | T = 1/50 = 0,02 s | OK | ✅ |
| L2 | 2300/230 = 10 A; R = 23 Ω | OK | ✅ |
| L2 | 210/23 → 9,1 A; P ≈ 1911 W | OK* | ✅* |
| L2 | 230/0,1 = 2300 A (illustr.) | OK | ✅ |
| L3 | 3 kW × 2 h = 6 kWh/dag | OK | ✅ |
| L3 | 4100/230 = 17,8 A | 17,83 | ✅ |
| L3 | 0,8×400 = 320 W | OK | ✅ |
| L4 | 11000/(1,73×400) = 15,9 A | OK | ✅ |
| L4 | 5000/230 = 21,7 A | 21,74 | ✅ |
| L4 | 3000/230 vs 3000/(692) | 13,0 / 4,3 A | ✅ |
| L5 | 3680/(230×0,85) = 18,8 A | OK | ✅ |
| L5 | cos φ = 2000/2300 ≈ 0,87 | OK | ✅ |
| L5 | 2300/(230×0,75) = 13,3 A | OK | ✅ |
| L6 | 3000/230 = 13 A; 9 kWh/dag | OK | ✅ |
| L6 | 8000/(622) = 12,9 A | OK | ✅ |
| L6 | Zs modulgrense | Konsept | ✅ |

*\*L2 ex.2 forutsetter R = 23 Ω fra kald merkeplate — se P1-7.*

---

## 8. Duplikatkontroll

| Sjekk | Resultat | Merknad |
|-------|:--------:|---------|
| Phase 1 `elektriske-storrelser` | **Overlapp** | 230/400/50 Hz, spenningsfall, 1500 W — **P1-1, P1-3** |
| Phase 1 `ohms-lov` | **Unngått*** | P2 = spenningsfall + felt · P1 = formel |
| Phase 1 `effekt-energi` | **Overlapp** | Sum på kurs, kWh — **P1-2** |
| Phase 1 `serie-parallell` | **Unngått** | Kort repetisjon L2 — OK |
| NEK 400 `tabelloppslag-iz` | **Komplementær** | NEK = Iz · VS = cos φ/√3 — **P1-4** |
| Vern `vern-koordinering` | **Unngått** | Vern bruker cos φ én gang — VS eier dybde |
| Måling `multimeter-u-i-r` | **Overlapp** | RMS AC — **P1-5** |
| Kretsskjema / Jording | **Unngått** | Modulgrense L6 |

---

## 9. Pedagogikk og progresjon

| Leksjon | Progresjon | Vurdering |
|---------|------------|-----------|
| L1 | AC, RMS, P=UI | ✅ Solid fundament |
| L2 | Ohm + spenningsfall | ✅ Diagnose — ⚠️ P1-1 duplikat |
| L3 | kWh, η, sum kurs | ✅ K06 — ⚠️ P1-2, P1-8 |
| L4 | 230 vs 400, √3 | ✅ **Sterkest regneleksjon** |
| L5 | cos φ, S, Q intro | ✅ Grense mot industri tydelig |
| L6 | Integrasjon + sjekkliste | ✅ Matcher Måling/Kretsskjema L6 |

**Sprint-format:** Alle 10 seksjoner tilstede i alle 6 leksjoner — **konsistent** med pipeline.

**Lærling-språk:** Klart, lite ingeniør-jargon — **PASS**. Unntak: **var**, **VA**, **√3** — introdusert med forklaring.

---

## 10. ELE3030-relevans (detalj)

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| AC vs. DC distraktor | 10/10 | L1, L6 |
| RMS vs. topp | 10/10 | L1 — klassisk felle |
| P = U × I / cos φ | 10/10 | L1, L5 |
| √3 trefase 11 kW komfyr | 10/10 | L4, L6 |
| kWh / K06 | 9/10 | L3 — sterk |
| Spenningsfall | 9/10 | L2 — P1 duplikat |
| Modulgrense Zs/vern/måling | 10/10 | L6-tabell |
| Ingen transformator/motor-dybde | 10/10 | Modulavgrensning header |

**Gjennomsnitt ELE3030-relevans: 9,4 / 10**

---

## 11. ⚠️ [VERIFISER] — status (utvalg)

| # | Sted | Påstand | Anbefaling |
|---|------|---------|------------|
| V1 | L1 header | NEK EN 50160 relevans ELE3030 | Vurder om nødvendig i header |
| V2 | L1 | LED/dimmer flimmer | P2 — kan strykes |
| V3 | L1 ex.1 | B10 min In/Iz | Standard quiz-oppgave |
| V4 | L2 header | NEK overlast henvisning | OK |
| V5 | L3 | K06 læreplan | Bekreft mot kompetansemål |
| V6 | L3 | Glødepære η 5 % | **P1-8** |
| V7 | L4 | 230/400 TN-C-S | Standard — bekreft |
| V8 | L4 | B32 enfase komfyr | OK som eksempel |
| V9 | L4 | Asymmetri pensum | Quiz: ikke regn |
| V10 | L5 | var-enhet for Q | Bekreft lærebok |
| V11 | L5 | LED cos φ 0,9–1,0 | OK veiledende |
| V12 | L5 | Inntak cos φ krav | Henvis installasjon-modul |
| V13 | L5 | Kompensering hvem dim. | Intro OK |
| V14 | L6 | inrush kompressor | Ofte «OK» uten inrush på ELE3030 |
| V15 | L6 | Zs quiz-formulering | Modulgrense |

**Totalt ~22 markeringer** — høyere enn Kretsskjema (12), passende for **regningstung** modul.

---

## 12. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `strom-spenning-effekt` | 8,5 | 9,5 | 9 | **PASS*** |
| L2 `ohms-lov-praksis` | 8 | 9 | 8,5 | **PASS*** |
| L3 `effekt-energi-virkningsgrad` | 8 | 9 | 8,5 | **PASS*** |
| L4 `enfase-trefase` | 9 | 10 | 9,5 | **PASS** |
| L5 `cos-fi-reaktiv-effekt` | 8,5 | 9,5 | 9 | **PASS** |
| L6 `eksamen-feil` | 9 | 10 | 9,5 | **PASS** |

*\*P1-funn — rettes i v1.0.1. Ingen leksjon blokkerer quiz alene.*

**Sterkeste leksjoner:** L4 (trefase/√3), L6 (integrasjon), L5 (cos φ-grense)  
**Svakeste leksjoner:** L2 (R-konsistens + P1-duplikat), L3 (η-tabell + sum-duplikat)

---

## 13. Anbefalt workflow

1. Publiser **THEORY_VEKSELSTROM_CORRECTIONS.md** med P1-1–P1-9
2. **v1.0.1:** nye scenario-tall (L2, L3), η-presisering (L3), B13→B16 (L6)
3. Sync **PHASE2_CONTENT_ARCHITECTURE** P2-05 slugs (P1-9)
4. Quiz-designguide: **min 60 %** cos φ eller √3 · **unngå** P1-identiske stems (P1-2, P1-3)
5. Lukk **V6, V10, V12** ved quiz-skriving
6. Start **QUIZ_DRAFT_VEKSELSTROM.md**

---

## 14. Konklusjon

| | |
|---|---|
| **P0** | **0** |
| **P1** | **9** |
| **P2** | **5** |
| **Quiz-klarhet** | **Ja** — etter P1-retting i v1.0.1 (parallelt med quiz) |
| **√3 / trefase** | **PASS** — ingen formelfeil |
| **cos φ / reaktiv** | **PASS** — intro-nivå korrekt |
| **RMS** | **PASS** |
| **Regneeksempler** | **18/18 OK** |
| **Sterkeste områder** | L4 trefase, L5 modulgrense cos φ, L6 sjekkliste |
| **Svakeste områder** | P1-duplikater, η-tabell glødepære, R ved spenningsfall |

**Status: KLAR FOR QUIZ** — ingen P0 blokkerer. Anbefalt **THEORY_VEKSELSTROM_CORRECTIONS.md** før seed, som øvrige Phase 2-moduler.

---

## Referanser

- [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.0
- [THEORY_KRETSSKJEMA_REVIEW.md](./THEORY_KRETSSKJEMA_REVIEW.md)
- [THEORY_MAALING_REVIEW.md](./THEORY_MAALING_REVIEW.md)
- [THEORY_VERN_REVIEW.md](./THEORY_VERN_REVIEW.md)
- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) § P2-05
