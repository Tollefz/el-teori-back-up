# El-Teori — Kvalitetsreview Vern og selektivitet (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 vern-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen omskriving. Ingen quiz.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **8,7 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,5 / 10** |
| Gjennomsnitt forklaringskvalitet | **9,0 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **5** |
| **P2 (kosmetisk)** | **4** |
| Regneeksempler matematisk korrekte | **3 / 4** kontrollerte |
| `⚠️ [VERIFISER]`-markeringer i kilden | **3** |

### Samlet anbefaling

**Status: KLAR FOR QUIZ — 0 P0. Rett P1 i v1.0.1 før seed.**

Teoriutkastet er **sterkt på ELE3030-scenarioer**, **Iz ≥ In ≥ Ib**, **RCD-hierarki (30/300 mA)** og **selektivitetsprinsipper**. FEL § 12 brukes korrekt for verifikasjon (ikke § 9). Bygger riktig videre på Phase 1 `vern-selektivitet` uten å duplisere intro-nivå. Hovedproblem: **symbolforvirring (Ik)** og **ett regneeksempel (L6 B20)** som bør presiseres.

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **FEL** (Lovdata) | § 12 (kontroll), § 21 (automatisk utkobling/RCD), § 23 (overstrøm) |
| **NEK 400:2022** (struktur) | kap. 41, 43, 52 / Tillegg 52B, 411, 531, 536 |
| **IEC 60898** | MCB B/C/D utløsemultipler |
| **Phase 1-teori** | `vern-selektivitet`, `overstrom-beskyttelse`, `kabel-dimensjonering` |
| **Phase 2** | `nek-400-normer`, `jording-potentialutjevning` (avgrensning) |
| **PHASE2_CONTENT_ARCHITECTURE** | Læringsmål, K05, leksjonsplan |

### 2.2 Prioritering

| Nivå | Betydning |
|------|-----------|
| **P0** | Faglig feil som lærer kandidaten feil svar på ELE3030 |
| **P1** | Forenkling, uklar symbolbruk, feil tall i ett eksempel — bør rettes før seed |
| **P2** | Formulering, kosmetikk, pedagogisk presisjon |

---

## 3. Kontrollområde 1–10 (oversikt)

| # | Kontrollområde | Resultat | Merknad |
|---|----------------|:--------:|---------|
| 1 | FEL-referanser | **PASS** | § 12, § 21, § 23 korrekt brukt |
| 2 | NEK 400-referanser | **PASS*** | *kap. 531/536 bør verifiseres mot 2022-struktur (P1) |
| 3 | B/C/D-karakteristikker | **PASS*** | *Ik-symbol i L1 tabell (P1) |
| 4 | Iz ≥ In ≥ Ib | **PASS*** | *L6 B20-formulering (P1) |
| 5 | Selektivitet mellom vern | **PASS** | L3 solid, riktig avgrensning mot RCD |
| 6 | Selektivitet mellom RCD-er | **PASS** | 30/300 mA, S-type, [VERIFISER] på tider |
| 7 | Hovedvern vs gruppevern | **PASS*** | *Ik min vs Icn (P1) |
| 8 | Praktiske eksempler | **PASS** | 12+ scenarioer, montør-vinkel |
| 9 | Regneeksempler | **PASS*** | *3/4 OK, L6 parentes feil (P1) |
| 10 | ELE3030-relevans | **PASS** | Høy; sjekkliste L6, topp 10-feller |

---

## 4. P0 — Kritiske avvik

**Ingen P0 funnet.**

Kontrollert mot kjente feil fra NEK 400-review (FEL § 9 vs § 12): dokumentet bruker **§ 12** korrekt for verifikasjon (L6), **§ 23** for overstrøm, **§ 21** for RCD/automatisk utkobling (L4).

---

## 5. P1 — Bør forbedres

### P1-1 — L1: Symbol **Ik** brukt om magnetisk utløsningsområde

| | |
|---|---|
| **Sted** | L1 tabell linje ~58: «**Ik** — Kortslutningsområde — magnetisk utløsning» |
| **Problem** | I faglig norsk/NEK-språk er **Ik** normalt **kortslutningsstrøm** i anlegget/feilpunktet — ikke vernets magnetiske utløseterskel. Magnetisk utløsning omtales typisk som **Im** eller «magnetisk utløser». |
| **Eksamensrisiko** | Kandidat forveksler **feilstrøm Ik** med **3–5 × In** i samme leksjon som L2/L6 omtaler Zs/Ik. |
| **Anbefaling** | Endre tabellsymbol til **Im** / «magnetisk utløser (3–5 × In for B)» eller fjern **Ik** fra L1-tabellen. Behold **Ik** kun der det betyr kortslutningsstrøm (L3, L6). |

---

### P1-2 — L6: Regneeksempel **B20 (fortsatt > Iz!)** er feil

| | |
|---|---|
| **Sted** | L6 praktisk eksempel, linje ~768–770 |
| **Scenario** | C25 på 2,5 mm², **Iz = 21 A**, **Ib = 18 A** |
| **Problem** | Teksten sier «Nedgrader In til **B20 max** (**fortsatt > Iz!**) → faktisk **B16**». Med Iz = 21 A er **In = 20 A (B20) IKKE > Iz** — tvert imot oppfyller B20 regelen: **21 ≥ 20 ≥ 18**. |
| **Riktig analyse** | **C25/B25:** In (25) > Iz (21) → **UFORSVARLIG**. **B20:** Iz ≥ In ≥ Ib → **teknisk OK** (B16 anbefales som margin, ikke som eneste løsning). |
| **Anbefaling** | Rett til: «In = 25 > Iz = 21 → uforsvarlig. Velg In ≤ Iz, f.eks. **B16** (21 ≥ 16 ≥ 18) eller **B20** (21 ≥ 20 ≥ 18).» Fjern «fortsatt > Iz!» for B20. |

---

### P1-3 — L5: **Ik min** vs bryteevne (**Icn**)

| | |
|---|---|
| **Sted** | L5 linje ~597: «Skal **tåle** kortslutningsstrøm … **Ik min** oppfylt» |
| **Problem** | **Ik min** (minimum utløsestrøm / disconnection) brukes om **Zs-betinget** rask utkobling — ikke hovedvernets **bryteevne** ved kortslutning i tavle. For det siste er **Icn** / **Icu** (rated breaking capacity) riktig begrep. |
| **Anbefaling** | Skille: «**Icn** tilstrekkelig for kortslutningsstrøm i tavle» vs «**Zs/Ia** for rask utkobling på kurs» (→ jording-modul). |

---

### P1-4 — L4/L5: NEK **kap. 531** og **kap. 536** — verifiser mot 2022

| | |
|---|---|
| **Sted** | L4 header: «kap. 41, **531**» · L5 header: «kap. 43, **536**» |
| **Problem** | NEK 400:2022 følger IEC 60364-struktur. RCD-krav finnes primært under **411**-serien; **531** var eldre nummerering. **536** (tavler) kan være **536** eller annen plassering avhengig av utgave. |
| **Anbefaling** | Verifiser mot NEK 400:2022 innholdsfortegnelse. Legg til fotnote «531 → 411-x i 2022» hvis nødvendig, eller bruk **NEK 400-4-411** som primærreferanse for RCD. Merk med ⚠️ [VERIFISER] i header. |

---

### P1-5 — L1: C gir «dårligere beskyttelse mot kortslutning» — presiser

| | |
|---|---|
| **Sted** | L1 linje ~70 |
| **Problem** | Formuleringen er **pedagogisk OK** men teknisk upresis: C har **høyere** magnetisk terskel, så ved **samme feilstrøm** kan C utløse **senere** enn B — korrekt. Men C er ikke «dårligere vern» generelt — den er **tilpasset innrush**. |
| **Anbefaling** | Presiser: «C på ren boliglast uten innrush → **senere magnetisk utløsning ved samme If** enn B ved samme In.» Unngå absolutt «dårligere vern». |

---

## 6. P2 — Kosmetisk

| ID | Sted | Beskrivelse |
|----|------|-------------|
| P2-1 | L2 linje ~235 | Skrivefeil: «**u brukelig**» → «**ubrukelig**» |
| P2-2 | L1 | **Irn** introdusert uten senere bruk — kan forkortes eller brukes i L2 |
| P2-3 | L3 | **IEC 60947-2** nevnt uten kobling — OK som «industri» hint; kan utelates |
| P2-4 | Modul | Kun **ett** fullt regneeksempel (L2 bereder); L6 er analyse — vurder **ett Zs/Ib-eksempel** i quiz, ikke nødvendig i teori |

---

## 7. Detaljert kontroll per område

### 7.1 FEL-referanser

| Paragraf | Bruk i dokument | Vurdering |
|----------|-----------------|-----------|
| **§ 23** | L1, L2, L6 — overstrømsbeskyttelse | ✅ Korrekt |
| **§ 21** | L4 — RCD / automatisk utkobling | ✅ Korrekt (ikke § 20 alene) |
| **§ 12** | L6 — verifikasjon ved ferdigstillelse | ✅ Korrekt (ikke § 9) |
| **§ 9** | Ikke brukt | ✅ Ingen feilbruk |

---

### 7.2 NEK 400-referanser

| Referanse | Leksjon | Vurdering |
|-----------|---------|-----------|
| kap. **43** | L1, L2, L3, L5, L6 | ✅ Overstrøm — korrekt hovedreferanse |
| kap. **52** / Tillegg **52B** | L2 | ✅ Iz-tabell — korrekt |
| kap. **41** | L2 (Zs), L4, L6 | ✅ Sjokk / utkobling — korrekt |
| kap. **531** | L4 | ⚠️ P1 — verifiser 2022-nummerering |
| kap. **536** | L5 | ⚠️ P1 — verifiser tavler/distribution |

---

### 7.3 B/C/D-karakteristikker

| Karakteristikk | Dokument | IEC 60898 (typisk) | Vurdering |
|----------------|----------|-------------------|-----------|
| **B** | 3–5 × In magnetisk | 3–5 × In | ✅ |
| **C** | 5–10 × In | 5–10 × In | ✅ |
| **D** | 10–20 × In | 10–20 × In | ✅ |
| Termisk B | 1,13–1,45 × In | ~1,13–1,45 × In | ✅ (med [VERIFISER]) |
| Bolig = B standard | L1 | Bransjepraksis Norge | ✅ ELE3030-relevant |

**Eksamensfeller** (L1 tabell): solide og korrekte.

---

### 7.4 Iz ≥ In ≥ Ib

| Element | Vurdering |
|---------|-----------|
| Formel og rekkefølge | ✅ |
| In > Iz konsekvens | ✅ |
| In < Ib konsekvens | ✅ |
| L2 bereder: Ib≈13, B16, Iz≈21 | ✅ **21 ≥ 16 ≥ 13** |
| L6: In=25, Iz=21 | ✅ In > Iz korrekt identifisert |
| L6: B20 parentes | ❌ **P1-2** |
| Zs nevnt separat (L2, L6) | ✅ Korrekt avgrensning til jording-modul |

---

### 7.5 Selektivitet mellom vern (MCB)

| Element | Vurdering |
|---------|-----------|
| Definisjon «lokal feil → lokal vern» | ✅ |
| Strøm / tid / energi | ✅ oversikt ELE3030 |
| B16 vs B63 hoved/gruppe | ✅ med forbehold «prinsipp, ikke garanti» |
| «Automatisk selektivitet» distraktor | ✅ L3, L6 |
| Skille fra RCD-selektivitet | ✅ L3 eksplisitt |

---

### 7.6 Selektivitet mellom RCD-er

| Element | Vurdering |
|---------|-----------|
| 30 mA person / 300 mA brann-backup | ✅ |
| 30 mA før 300 mA ved kursfeil | ✅ |
| S-type / tidsforsinkelse | ✅ med [VERIFISER] |
| Jordfeil 25 mA / 150 mA scenario | ✅ med [VERIFISER] toleranse |
| RCBO + hierarki | ✅ |
| «300 mA erstatter ikke 30 mA» våtrom | ✅ |

---

### 7.7 Hovedvern vs gruppevern

| Element | Vurdering |
|---------|-----------|
| Rolle hoved vs gruppe | ✅ |
| Feilplassering → riktig vern (tabell L5) | ✅ |
| Enlinjeskjema lesetips | ✅ ELE3030 |
| RCD i hierarki-diagram | ✅ |
| Ik min / Icn | ⚠️ **P1-3** |
| Underfordeling intro | ✅ |

---

### 7.8 Praktiske eksempler

| Leksjon | Eksempel | Vurdering |
|---------|----------|-----------|
| L1 | Belysning vs C20; kompressor 7×In | ✅ |
| L2 | Varmtvannsbereder + kollega B25 | ✅ |
| L3 | Kortslutning barnerom vs hele leilighet | ✅ |
| L4 | Bad RCBO + 300 mA hoved | ✅ |
| L5 | Microbølgeovn + RCD-feilsøking | ✅ |
| L6 | C25 varm tavle — integrert | ✅ (etter P1-2 retting) |

---

### 7.9 Regneeksempler

| Eksempel | Beregning | Resultat |
|----------|-----------|----------|
| L2 Ib | 3000 W / 230 V | **≈ 13 A** ✅ |
| L2 kjede | Iz 21, In 16, Ib 13 | **21 ≥ 16 ≥ 13** ✅ |
| L6 In vs Iz | In 25, Iz 21 | **25 > 21** ✅ |
| L6 B20 | In 20, Iz 21, Ib 18 | **21 ≥ 20 ≥ 18** ✅ (tekst sier feil — P1-2) |

**Merk:** Full Zs-beregning bevisst utelatt → jording-modul. OK for modulavgrensning.

---

### 7.10 ELE3030-relevans

| Styrke | Eksempler |
|--------|-----------|
| Scenario-format | Montør/kollega/feilsøking gjennomgående |
| Distraktorer | «Større vern tryggere», «automatisk selektivitet», «300 mA overalt» |
| 5-stegs sjekkliste L6 | Eksamensstrategi |
| Topp 10-feller L6 | Repeterbar |
| Phase 1-utvidelse | Eksplisitt markert — unngår duplikat |
| K05-fokus | Konsekvent |

**Gjennomsnitt ELE3030-relevans: 9,5 / 10**

---

## 8. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `vern-typer` | 8,5 | 9,5 | 9 | **PASS*** |
| L2 `vern-koordinering` | 9 | 10 | 9 | **PASS** |
| L3 `selektivitet-grunnlag` | 9 | 9,5 | 9 | **PASS** |
| L4 `selektivitet-rcd` | 8,5 | 10 | 9 | **PASS*** |
| L5 `hoved-gruppe` | 8,5 | 9 | 9 | **PASS*** |
| L6 `vern-feil` | 8,5 | 10 | 9,5 | **PASS*** |

*\*P1-funn i leksjon — rettes i v1.0.1, ikke blokkerende for quiz-start.*

---

## 9. Duplikatkontroll

| Sjekk | Resultat |
|-------|----------|
| Phase 1 `installasjon/vern-selektivitet` | **Unngått** — P2 går dypere (B/C/D, Iz, scenario) |
| Phase 1 `overstrom-beskyttelse` | **Unngått** — utvider med karakteristikk og koordinering |
| Phase 2 `nek-400-normer` | **Unngått** — henviser tabell, regner ikke full Iz |
| Phase 2 `jording-potentialutjevning` | **Unngått** — Zs/Ik min henvises, ikke utregnes |
| Phase 1 `kabel-dimensjonering` | **Komplementær** — L2 anvender regelen P1 introduserte |

---

## 10. Anbefalt workflow

1. Rett **P1-2** (L6 B20) og **P1-1** (Ik-symbol L1) — høyest eksamensrisiko
2. Rett **P1-3** (Icn vs Ik min L5) og **P1-4** (NEK kapittelnummer)
3. Presiser **P1-5** (C vs B formulering)
4. Kosmetikk **P2-1** (skrivefeil)
5. Publiser **THEORY_VERN_CORRECTIONS.md** → **v1.0.1**
6. Start **QUIZ_DRAFT_VERN.md**

---

## 11. Konklusjon

| | |
|---|---|
| **P0** | **0** |
| **P1** | **5** (ingen blokkerende) |
| **P2** | **4** |
| **Quiz-klarhet** | **Ja** — etter P1-retting i v1.0.1 |
| **Sterkeste områder** | Iz ≥ In ≥ Ib, RCD-hierarki, selektivitet, L6 sjekkliste |
| **Svakeste områder** | Symbolbruk Ik/Im/Icn, L6 B20-formulering, NEK kapittelnummer 531/536 |

**Anbefaling: GODKJENT FOR QUIZ-PRODUKSJON** med P1-rettinger dokumentert i [THEORY_VERN_CORRECTIONS.md](./THEORY_VERN_CORRECTIONS.md).
