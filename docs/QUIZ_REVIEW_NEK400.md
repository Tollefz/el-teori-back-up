# El-Teori — Quiz-review NEK 400-modulen (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-import)  
**Kilde:** [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.0  
**Teori:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1 · [THEORY_NEK400_CORRECTIONS.md](./THEORY_NEK400_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit og forklaring stemmer med FEL, NEK 400:2022 og modulteori v1.0.1 |
| **FEL/NEK-referanser** | Korrekte § og delnormer (§ 12 verifikasjon, 400-6, 7-701 våtrom, 512/522 IP) |
| **ELE3030-relevans** | Realistisk teoriprøveformat — ikke meta-/strategispørsmål uten faglig kjerne |
| **Distraktorkvalitet** | Minst 2 plausible feilalternativer; feller speiler typiske montør-/eksamenfeil |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Språk og presisjon** | Tydelig norsk, konsistent Ib/In/Iz, ikke for lange svaralternativer |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for import etter evt. kosmetikk |
| **REVIEW** | Faglig hovedsakelig OK — krever omskriving/presisering før import |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes/ erstattes |

---

## 2. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| **Totalt spørsmål** | 40 |
| **PASS** | 34 (85 %) |
| **REVIEW** | 6 (15 %) |
| **REJECT** | 0 (0 %) |
| **Samlet score** | **8,4 / 10** |
| Situasjonsbaserte | 18 (45 %) — over 30 % krav ✓ |
| FEL/NEK v1.0.1-korrekt | 38 / 40 (N24, N39 forbehold) |
| Phase 1-nær duplikat | 2 (N06, N22) |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 (6) | 5 | 1 | 0 | 8,5 |
| L2 (6) | 6 | 0 | 0 | 9,0 |
| L3 (6) | 6 | 0 | 0 | 9,0 |
| L4 (8) | 6 | 2 | 0 | 7,5 |
| L5 (8) | 8 | 0 | 0 | 8,8 |
| L6 (6) | 5 | 1 | 0 | 8,3 |

### Samlet anbefaling

**Status: IMPORTERBAR ETTER REVIEW — 6 spørsmål bør omskrives før seed.**

Quizsettet er **sterkt på NEK 400:2022-navigasjon**, **§ 12/§ 9-skille** og **Iz-scenarioer**. Hovedsvakheter: **ett regneeksempel med feil kabelanbefaling (N24)**, **Phase 1-overlapp (N06, N22)** og **ett metaspørsmål (N39)** som ikke matcher typisk ELE3030-format.

---

## 3. REVIEW-spørsmål (6)

### N06 — Samsvarserklæring (L1)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — FEL § 12, NEK som metode |
| **Problem** | Nær **duplikat av Phase 1 Q43** («Samsvarserklæring dokumenterer at: Anlegg oppfyller krav»). Samme læringspunkt, annen formulering |
| **ELE3030** | Relevant, men redundant i appen hvis Phase 1 allerede er aktiv |
| **Distraktorer** | OK — internkontroll, «kun NEK», pris |
| **Flere riktige** | Nei |
| **Anbefaling** | Erstatt med spørsmål om **FEL § 10 avvik** eller **hierarki-diagram** — ikke ren samsvarserklæring-recall |

---

### N22 — Dimensjoneringsrekkefølge (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — Iz ≥ In ≥ Ib-prosess |
| **Problem** | Nær **duplikat av Phase 1 Q95** («Grunnregel: Iz ≥ In ≥ Ib»). Modulintern L4 kan teste prosess dypere |
| **ELE3030** | Kjerne tema, men allerede dekket i Phase 1 |
| **Distraktorer** | Svake — B/C/D er åpenbart feil for målgruppe som har fullført Phase 1 |
| **Flere riktige** | Nei |
| **Anbefaling** | Konverter til **scenario med tall** (som N23/N26) eller test **hva som skjer når kun Iz ≥ In sjekkes** |

---

### N24 — Bereder 7200 W (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | **Delvis feil** — hovedpoeng (2,5 mm² utilstrekkelig) er riktig, men fasit anbefaler **4 mm² (Iz ≈ 28 A)** for Ib ≈ **31,3 A**. **28 A < 31,3 A** — 4 mm² oppfyller ikke Iz ≥ In for denne lasten |
| **Korrekt løsning** | **6 mm²** (Iz ≈ 36 A) + vern In ≥ 32 A (typisk B32), eller annen dimensjonering etter tabell |
| **Problem** | Spørsmålstekst («minimum riktig In») matcher ikke svaralternativ (lang forklaring). Fasit inneholder **feil eksempeltverrsnitt** |
| **ELE3030** | Bereder-scenario er høy relevans — **behold tema, rett tall** |
| **Distraktorer** | B/C/D OK |
| **Flere riktige** | Nei — men **forklaring undergraver tillit** |
| **Anbefaling** | **P0 før import:** Endre fasit til **6 mm²** (eller senk effekt til f.eks. 5500 W der 4 mm² holder). Kort ned alternativ A til MCQ-format |

---

### N27 — Referansemetode lavest Iz (L5)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** (lav prioritet) |
| **Faglig** | **A** er riktig i modulens forenklede modell (A < B < C). **Metode D** (jord) har egen tabell — kan i noen tilfeller gi høyere Iz enn A, men spørsmålet sier «normalt lavest» blant alternativene |
| **Problem** | Distraktor **D** kan forvirre elever som har sett jordtabell med god ampacity. Spørsmålet bør presisere «blant A/B/C for veggforlegning» eller fjerne D |
| **ELE3030** | Relevant intro |
| **Anbefaling** | Presiser «innebygget i isolasjon (A) vs rør (B) vs klamret (C)» — dropp D som alternativ eller merk «typisk i bolig» |

---

### N39 — Eksamenssvarstrategi (L6)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Råd i A er korrekt pedagogikk |
| **Problem** | **Ikke typisk ELE3030-spørsmål** — «Beste svarstrategi» er meta-instruksjon, ikke faglig kunnskap. Hører hjemme i teori §8, ikke quiz |
| **ELE3030** | Lav autentisitet — eksamen tester **løsning**, ikke **strategitekst** |
| **Distraktorer** | B/C/D er karikaturer — for lette |
| **Flere riktige** | Nei |
| **Anbefaling** | Erstatt med **konkret scenario** der kandidaten skal anvende Iz ≥ In ≥ Ib (f.eks. «Hvilken dimensjonering er feil?» med tall) |

---

### N01 — FEL vs NEK (L1)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** (lav prioritet) |
| **Faglig** | Korrekt |
| **Problem** | **Overlapp Phase 1 Q44** og modulintern redundans med N03/N05. Akseptabelt som modul-intro, men tynn verdi for brukere som har Phase 1 |
| **Anbefaling** | Behold hvis modul kan tas isolert; ellers vurder **vinkling på § 10** i stedet for generell definisjon |

---

## 4. REJECT-spørsmål (0)

Ingen spørsmål anbefales **avvist** uten omskriving. **N24** er nærmest REJECT-kriterium (feil fasit-detalj), men er **rettbar** — klassifisert som REVIEW.

---

## 5. PASS-spørsmål — kompakt oversikt (34)

| ID | Leksjon | Kort vurdering | Score |
|----|---------|----------------|:-----:|
| N02 | L1 | Garasje-scenario; FEL § 23 + tabell — solid | 9 |
| N03 | L1 | FEL § 10 — presis, gode feller | 9 |
| N04 | L1 | Internkontroll vs FEL — tydelig | 9 |
| N05 | L1 | Byggherre-scenario; «vanlig praksis»-felle | 8 |
| N07 | L2 | 7-701 våtrom — korrekt 2022 | 10 |
| N08 | L2 | Iz kap. 52/52B — kjerne navigasjon | 9 |
| N09 | L2 | Kap. 54 jording — korrekt | 9 |
| N10 | L2 | Terrasse-scenario; 512/522 + 41 | 9 |
| N11 | L2 | NEK 400-6 — korrekt post-korreksjon | 9 |
| N12 | L2 | 701 vs 722 elbil — sterk 2022-test | 10 |
| N13 | L3 | § 12 verifikasjon — kritisk post-P0 | 10 |
| N14 | L3 | § 9 ansvar — parret med N13 | 10 |
| N15 | L3 | skal/bør — klar normspråk-test | 9 |
| N16 | L3 | Bad-scenario; visuell ≠ verifikasjon | 9 |
| N17 | L3 | 400-6 vs NEK 405 — god K01-differensiering | 9 |
| N18 | L3 | «Liten jobb»-felle; § 12 ved endring | 9 |
| N19 | L4 | Opvaskmaskin 2300 W; Ib=In=10 A — OK | 8 |
| N20 | L4 | Panelovn Ib > In — tydelig scenario | 9 |
| N21 | L4 | B32 på 2,5 mm²; Iz < In — klassisk felle | 10 |
| N23 | L4 | El-kjele 4600 W; In < Ib — god variasjon | 9 |
| N25 | L4 | Iz-definisjon — enkel, korrekt | 8 |
| N26 | L4 | Positivt OK-eksempel (22/25/28) — balanserer L4 | 9 |
| N28 | L5 | Effektiv Iz-formel — korrekt | 9 |
| N29 | L5 | Gruppering 0,65 + B16 — matcher teori | 10 |
| N30 | L5 | Feil ref.metode A/B — god felle | 9 |
| N31 | L5 | To derating-faktorer — klar | 8 |
| N32 | L5 | C vs B — korrekt sammenligning | 8 |
| N33 | L5 | Fem kabler i rør — realistisk næring | 9 |
| N34 | L5 | Sol + kapsling — god utendørs-vinkel | 9 |
| N35 | L6 | Negasjon «NEK = lov» — effektiv felle-test | 9 |
| N36 | L6 | B10→B20 vaskemaskin — matcher teori v1.0.1 | 10 |
| N37 | L6 | Muntlig overlevering — § 12-brudd | 9 |
| N38 | L6 | IP 512/522 — korrekt 2022 | 9 |
| N40 | L6 | Spenningsfall § 27 — viktig supplement til Iz | 9 |

---

## 6. Spørsmål-for-spørsmål (alle 40)

| ID | Status | Faglig | FEL/NEK | ELE3030 | Distraktorer | Ett svar | Språk | Merknad |
|----|:------:|:------:|:-------:|:-------:|:------------:|:--------:|:-----:|---------|
| N01 | REVIEW | ✓ | ✓ | △ | ✓ | ✓ | ✓ | Overlapp Q44 |
| N02 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N03 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N04 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N05 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | Litt lik N03 |
| N06 | REVIEW | ✓ | ✓ | △ | ✓ | ✓ | ✓ | Duplikat Q43 |
| N07 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N08 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N09 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N10 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N11 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N12 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N13 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N14 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N15 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N16 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N17 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N18 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N19 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | △ | A litt lang |
| N20 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N21 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N22 | REVIEW | ✓ | ✓ | △ | △ | ✓ | ✓ | Duplikat Q95 |
| N23 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N24 | REVIEW | ✗ | ✓ | ✓ | ✓ | ✓ | △ | 4 mm² feil for 31 A |
| N25 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N26 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N27 | REVIEW | △ | ✓ | ✓ | △ | ✓ | ✓ | Metode D uklar |
| N28 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N29 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N30 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N31 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N32 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N33 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N34 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N35 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N36 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N37 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N38 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| N39 | REVIEW | ✓ | ✓ | ✗ | △ | ✓ | △ | Meta-spørsmål |
| N40 | PASS | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |

---

## 7. Styrker

1. **NEK 400:2022-korrekt** etter P0-retting — 7-701/722, 400-6, § 12/§ 9 konsekvent i L2–L3 og L6.
2. **Scenario-andel 45 %** — over krav; L4/L5 regneoppgaver er realistiske montørfeil.
3. **Distraktorer** speiler modulens eksamensfeller (bestefar-regler, små jobber, NEK=lov, kap. 43 for kabel).
4. **L2 og L3** er modulens sterkeste sett — navigasjon og normkrav klart importklare.
5. **N36** matcher teori v1.0.1 presist (B10→B20: årsakssøk, ikke blind vernøkning).

---

## 8. Svakheter

1. **N24 faglig feil** — 4 mm² holder ikke for 7200 W / 31,3 A Ib.
2. **Phase 1-duplikater** — N06 (samsvar), N22 (Iz-regel).
3. **N39** — strategispørsmål, ikke fagoppgave.
4. **L4 overvekt** på «vern for lite / Iz for lite» — mangler ett scenario med **kun spenningfall** eller **for lite vern pga. gruppering** i L4 (gruppering er L5).
5. **Modulintern redundans** L1 — N01/N03/N05 tester alle FEL↔NEK-hierarki.

---

## 9. Anbefalte forbedringer (prioritert)

### P0 — Før import

| # | Spørsmål | Tiltak |
|---|----------|--------|
| 1 | **N24** | Rett fasit: **6 mm²** (Iz ≈ 36 A) + B32, eller reduser effekt til ~5500 W der 4 mm² strekker til. Kort alternativ A. |

### P1 — Bør omskrives

| # | Spørsmål | Tiltak |
|---|----------|--------|
| 2 | **N06** | Erstatt — unngå duplikat Q43. Forslag: «Hva krever FEL § 10 ved avvik fra NEK 400?» |
| 3 | **N22** | Erstatt — unngå duplikat Q95. Forslag: scenario «Ib=18 A, B16, Iz=21 A — hva er neste sjekk?» |
| 4 | **N39** | Erstatt med konkret dimensjoneringsscenario — behold L6-syntese uten meta-strategi |

### P2 — Kosmetisk / presisjon

| # | Spørsmål | Tiltak |
|---|----------|--------|
| 5 | **N27** | Fjern alternativ D eller presiser «typisk boligforlegning A/B/C» |
| 6 | **N19** | Kort ned A — flytt «Iz må kontrolleres» til forklaring |
| 7 | **N01** | Vurder vinkling mot § 10 hvis Phase 1 alltid er forutsetning |

### Generelt

- Legg til **⚠️ tabell forutsetning** i N19–N26 (ref. B, veiledende Iz) — som i quiz-header.
- Vurder **§8 eksamensstrategi** i forklaringer (ikke egne spørsmål) ved V4-integrering.
- Etter omskriving: bump `QUIZ_DRAFT_NEK400.md` til v1.0.1 og re-review **N24** alene.

---

## 10. FEL/NEK-referanse-audit (modul)

| Tema | Spørsmål | Korrekt v1.0.1? |
|------|----------|:---------------:|
| FEL § 10 metode | N03, N05 | ✓ |
| FEL § 12 kontroll | N13, N16, N18, N37 | ✓ |
| FEL § 9 ansvar | N14 | ✓ |
| FEL § 23 overstrøm | N02, N20, N36 | ✓ |
| FEL § 27 spenningfall | N40 | ✓ |
| NEK 400-7-701 våtrom | N07, N12 | ✓ |
| NEK 400-7-722 elbil | N12 | ✓ |
| NEK 400-6 verifikasjon | N11, N16, N17 | ✓ |
| NEK 400-5 kap. 512/522 | N10, N38 | ✓ |
| Kap. 52/52B Iz | N08, N19–N26 | ✓ |
| Kap. 54 jording | N09 | ✓ |
| Iz ≥ In ≥ Ib | N22, N26, N29 | ✓ (N22 duplikat) |

**Ingen feil § 9 som verifikasjon** — post-korreksjon OK.

---

## 11. Konklusjon

Quizutkastet er **85 % importklart** med samlet score **8,4/10**. **L2, L3 og L5** er faglig solide og ELE3030-relevante. **Én regneoppgave (N24)** må rettes før publisering; **tre spørsmål (N06, N22, N39)** bør erstattes for å unngå duplikater og meta-format.

**Anbefalt workflow:**

1. Rett **N24** (P0)  
2. Omskriv **N06, N22, N39** (P1)  
3. Valgfri presisjon **N27, N19** (P2)  
4. Re-review → seed-import

---

## Referanser

- [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md)
- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) — Q43, Q44, Q95 duplikatsjekk
- [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1
- [THEORY_NEK400_REVIEW.md](./THEORY_NEK400_REVIEW.md)
- [QUIZ_REVIEW.md](./QUIZ_REVIEW.md) — audit-mal Phase 1
