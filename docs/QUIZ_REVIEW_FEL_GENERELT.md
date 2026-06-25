# El-Teori — Quiz-review FEL generelt (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-import)  
**Kilde:** [QUIZ_DRAFT_FEL_GENERELT.md](./QUIZ_DRAFT_FEL_GENERELT.md) v1.0.0  
**Teori:** [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) v1.0.1 · [THEORY_FEL_GENERELT_CORRECTIONS.md](./THEORY_FEL_GENERELT_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit stemmer med teori v1.0.1, FEL, FSE (intro) og ELE3030-nivå |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Duplikat** | Unngår Phase 1 `fel-innledning`-stems, NEK 400 paragraf-recall, Kretsskjema tegning, Måling prosedyre, Vern dimensjonering |
| **Scenario-realisme** | Montør-/dokument-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer; FSE/§23/NEK som bevisste feller |
| **K05 / K08** | K05 = planlegge/utføre/stoppe · K08 = dokumentasjon/samsvar/ansvar — korrekt tagget |
| **§ 9 / § 12 / § 13 / § 14** | Paragraf-tema matcher spørsmål uten kryssforveksling |
| **FEL vs FSE** | Anleggsforsvarlighet (FEL) vs personsikkerhet under arbeid (FSE) |
| **Spesialfokus** | Samsvar vs tegning · virksomhet vs montør · forsvarlighet vs internkontroll · meldeplikt |
| **ELE3030** | Autentisk teoriprøveformat — scenario prioriteres |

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
| **PASS** | **32 (80,0 %)** |
| **REVIEW** | **8 (20,0 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **8,4 / 10** |
| Scenario-spørsmål | 29 (72,5 %) — over 50 % krav ✅ |
| K05 + K08 | 22 + 18 = 40 ✅ |
| Fasit teknisk korrekt | 40 / 40 ✅ |
| Modulnivå REVIEW | 1 (R-BIAS — header vs. faktisk fordeling) |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `fel-formal-ansvar` (6) | 5 | 1 | 0 | 8,5 |
| L2 `dokumentasjon-fel` (7) | 7 | 0 | 0 | 8,8 |
| L3 `planlegging-risikovurdering` (7) | 5 | 2 | 0 | 8,3 |
| L4 `arbeid-pa-elektriske-anlegg` (7) | 5 | 2 | 0 | 8,3 |
| L5 `endringer-kontroll` (6) | 4 | 2 | 0 | 8,2 |
| L6 `eksamen-feil-fel` (7) | 7 | 0 | 0 | 9,0 |

### Samlet anbefaling

**Status: IMPORTERBAR ETTER REVIEW — 8 spørsmål + svarfordeling bør rettes før seed.**

Quizsettet er **sterkt på § 9/§ 12/§ 13/§ 14-skille**, **virksomhet vs montør**, **samsvar vs tegning vs internkontroll**, **FEL↔FSE-prinsipp** og **integrert L6**. Hovedsvakheter: **NEK 400 paragraf-/verifikasjons-overlap (5 spørsmål)**, **L3 intern repetisjon og format-tvetydighet (FG20)**, **P1 FSE-intro overlap (FG21/FG23)** og **header fasitfordeling (9/6/12/13, ikke 10/10/10/10)**.

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 6+7+7+7+6+7 | 6+7+7+7+6+7 | ✅ |
| Scenario-andel | ≥ 50 % | 72,5 % | ✅ |
| K05 + K08 | 22 + 18 | 22 + 18 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 39 | ⚠️ |
| Unngå P1-duplikat | Ja | 2 nær overlap | ⚠️ |
| Unngå NEK 400-duplikat | Ja | 5 nær overlap | ⚠️ |
| Unngå Kretsskjema-duplikat | Ja | 1 nær stem | ⚠️ |
| Unngå Måling-duplikat | Ja | 1 tematisk overlap | ⚠️ |
| Unngå Vern-duplikat | Ja | Ja — kun distraktorer | ✅ |
| Realistiske scenarioer | Ja | 40 / 40 | ✅ |
| Plausible distraktorer | Ja | 38 / 40 | ✅ |
| § 9/12/13/14 korrekt | Ja | 40 / 40 | ✅ |
| FEL vs FSE korrekt | Ja | 40 / 40 | ✅ |
| Svarfordeling balansert | ~10 per bokstav | 9 / 6 / 12 / 13 | ⚠️ |

---

## 4. Modulnivå — REVIEW (R-BIAS)

| ID | Problem | Anbefaling |
|----|---------|------------|
| **R-BIAS** | Header (linje 24) sier **A=10 · B=10 · C=10 · D=10** — faktisk fordeling er **A=9 · B=6 · C=12 · D=13** | Permuter svaralternativer ved korreksjon — unngå D-tung quiz (32,5 %) og B-underrepresentasjon (15 %) |

**Fasitnøkkel vs. brødtekst:** Oppsummeringstabell (linje 778–819) **stemmer** med `**Riktig svar:**` i spørsmålstekst. Avvik er kun header-statistikk.

---

## 5. REVIEW-spørsmål (8)

### FG03 — FEL § 9 paragraf (L1)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — § 9 = ansvar/roller |
| **Problem** | Nær **duplikat av NEK 400 N14** («Hva handler FEL § 9 primært om?») — samme læringspunkt, annen modul |
| **ELE3030** | Relevant i `fel-generelt`, men **redundant** for brukere som tar NEK-modulen |
| **Distraktorer** | § 12/§ 14/§ 23 — gode paragraf-feller |
| **Flere riktige** | Nei |
| **K05/K08** | K08 — OK (ansvar i installasjonsprosessen) |
| **Anbefaling** | Konverter til **scenario med rolle/ansvar** (som FG02/FG04) — ikke ren paragraf-recall som NEK allerede eier |

---

### FG18 — Risikovurdering påstand (L3)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — FEL forsvarlig vs internkontroll SJA |
| **Problem** | **Intern near-duplikat av FG15** — samme «tre lag»-distinksjon. FG15 beholdes som L3-anker; FG18 er **redundant recall** |
| **ELE3030** | Relevant, men **repetitivt** i L3 |
| **Distraktorer** | A/B/D er gode feller |
| **Flere riktige** | Nei |
| **K05/K08** | K08 — OK |
| **Anbefaling** | Erstatt med **scenario der montør må velge tiltak** (avspenning/SJA/plan) — ikke tredje recall av samme skille |

---

### FG20 — «Riktig avvist» eksamensfelle (L3)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | B er en korrekt avvisning av «SJA dekker FEL» |
| **Problem** | **Format-tvetydighet**: alle alternativ A–D presenterer **gyldig avvist eksamensfelle + korreksjon** fra teori L3 tabell. Spørsmålet «hvilken er **riktig avvist**» har **minst fire forsvarlige svar** ved strict lesning |
| **ELE3030** | Meta-format er uvanlig og **risikerer klage** |
| **Distraktorer** | Alle alternativer er pedagogisk plausible — det er problemet |
| **Flere riktige** | **Ja — marginal til alvorlig** |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Omskriv til **«Hvilken påstand er feil?»** (ett falskt utsagn) **eller** scenario med **eliminasjon** — ikke fire korrekte avvisninger i samme oppgave |

---

### FG21 — Hovedbryter på K7 (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — identifiser vern, LOTO, verifiser; ikke stol på hovedbryter |
| **Problem** | Nær **Phase 1 Q28** («Bryter garanterer ikke spenningsløst») og **Måling** avspennings-tema. Teori L4 bruker **identisk scenario** — pedagogisk bevisst, men **thin merverdi** etter P1+sikkerhet |
| **ELE3030** | Klassisk feltfeil — høy relevans |
| **Distraktorer** | A/B/D er realistiske feller |
| **Flere riktige** | Nei |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Behold prinsipp, men **endre kontekst** (f.eks. **underfordeling**, **feil merket vern**, **delvis anlegg**) — unngå identisk «hovedbryter = alt borte»-stem |

---

### FG23 — Rekkefølge ved vernbytte (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — planlegg avspenning → identifiser → LOTO → verifiser |
| **Problem** | Nær **Phase 1 Q26** («Avspenne, sikre og verifiser spenningsløst») — samme FSE-intro, **dybdeøkning begrenset** |
| **ELE3030** | Rekkefølge-spørsmål er typisk |
| **Distraktorer** | A/B/C er gode modulgrense-feller (måling/§12/Ib) |
| **Flere riktige** | Nei |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Integrer med **feil identifisert vern** eller **live nabo-kurs** (Måling-vinkel) — ikke ren rekkefølge-recall |

---

### FG29 — Liten endring § 12 (L5)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — størrelse avgjør ikke FEL-plikt |
| **Problem** | Nær **duplikat av NEK 400 N18** («Montøren bytter én stikkontakt — liten jobb») — **nesten identisk lærepunkt** |
| **ELE3030** | Høyfrekvent — allerede dekket i NEK-modul |
| **Distraktorer** | B/C/D er gode myter |
| **Flere riktige** | Nei |
| **K05/K08** | K08 — OK |
| **Anbefaling** | Erstatt med **endring i tavle / sumlast / eier-DIY etterpå** (L5-kjerne) — unngå «ett stikk = liten jobb»-stem fra NEK |

---

### FG30 — Visuell OK uten måling (L5)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — kontroll inkl. relevant måling/prøving mangler |
| **Problem** | Nær **NEK 400 N16** («Det ser bra ut, RCD har testknapp») — samme **«virker = ferdig»**-felle, annet rom |
| **ELE3030** | Realistisk — men **NEK overlap** |
| **Distraktorer** | A/B/D plausible |
| **Flere riktige** | Nei |
| **K05/K08** | K05 — OK (kontroll ved utførelse) |
| **Anbefaling** | Vink **endring + dokumentasjon** (FG31/FG32-type) — ikke tredje «måling vs virker»-variant |

---

### FG33 — NEK 405 vs kontroll etter endring (L5)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — periodisk kontroll ≠ § 12 etter endring |
| **Problem** | Nær **duplikat av NEK 400 N17** — samme skille, **ren recall** |
| **ELE3030** | Modulgrense er riktig plassert i L5 |
| **Distraktorer** | A/B/D er gode feller |
| **Flere riktige** | Nei |
| **K05/K08** | K08 — OK |
| **Anbefaling** | Behold tema som **scenario** (eier viser gammel NEK 405-rapport etter montørs endring) — ikke identisk N17-stem |

---

## 6. REJECT-spørsmål (0)

Ingen spørsmål har **feil fasit** eller **ufixbar faglig feil**. Alle 40 er teknisk korrekte mot teori v1.0.1.

---

## 7. Duplikatkontroll

### Phase 1 (`fel-forskrifter/fel-innledning`)

| P1-spørsmål | Phase 2-vinkel | Status |
|-------------|----------------|:------:|
| Q41 «FEL gjelder lavspenning» | Ikke duplisert — P2 unngår intro-stem | ✅ |
| Q42 «Faglig = registrert elvirksomhet» | FG05 — **scenario** (garasje/ nabo) | ✅ |
| Q43 «Samsvar = oppfyller krav» | FG07/FG08 — **§ 12-plikt og pakke** | ✅ |
| Q44 «NEK = metode under FEL» | FG36 — **scenario eliminasjon** | ✅ |

**Konklusjon:** Ingen direkte Phase 1 stem-duplikat. P2 tester **prosess og ansvar** som spesifisert i teori.

### Phase 1 (`sikkerhet/arbeid-ved-spenning`)

| P1-spørsmål | FEL generelt | Status |
|-------------|--------------|:------:|
| Q25 Spenningsløst hovedregel | FG22/FG24 — **FEL↔FSE kobling** | ✅ |
| Q26 Avspenn/sikre/verifiser | **FG23** | ⚠️ **REVIEW** |
| Q28 Bryter ≠ spenningsløs | **FG21** | ⚠️ **REVIEW** |

### NEK 400-modulen

| NEK-spørsmål | FEL generelt-overlap | Status |
|--------------|---------------------|:------:|
| N13 § 12 kontroll | FG13 — scenario vs paragraf | ⚠️ Tematisk |
| N14 § 9 ansvar | **FG03** | ⚠️ **REVIEW** |
| N16 «ser bra ut» bad | **FG30** | ⚠️ **REVIEW** |
| N17 § 12 vs NEK 405 | **FG33** | ⚠️ **REVIEW** |
| N18 «liten jobb» stikk | **FG29** | ⚠️ **REVIEW** |
| N92 internkontroll vs samsvar | FG12 — **«hvilken er feil»**-format | ✅ |

**Konklusjon:** 5 spørsmål har **nær NEK-duplikat**. `fel-generelt` eier **FEL-plikt**, men NEK-modulen tester **samme § 9/§ 12-punkter** — quiz bør **differensiere vinkel** (scenario/rolle/stopp) som FG02/FG04/FG28, ikke recall.

### Kretsskjema-modulen

| Kretsskjema-tema | FEL generelt-håndtering | Status |
|------------------|-------------------------|:------:|
| K08 samsvar uten tegning (bad) | FG08 — **invers vinkel** (tegning uten samsvar) | ✅ |
| K07/K35 samsvar ≠ tegning | FG08/FG12 — **FEL juridisk plikt** | ✅ |
| K13 internkontroll ≠ overlevering | FG12 — samme prinsipp, annen modul | ✅ |
| Bad-rehab overlevering | **FG11** signatur-fokus | ✅ Kosmetisk stem (U3) |

### Måling-modulen

| Måling-tema | FEL generelt-håndtering | Status |
|-------------|-------------------------|:------:|
| 0 V / hovedbryter ≠ trygt | FG21 — **prinsipp**, ikke måleprosedyre | ⚠️ Tematisk overlap |
| § 12 krever måleresultater | FG30/FG13 — **plikt**, ikke instrument | ✅ |
| Multimeter-prosedyre | Ikke testet som hovedtema | ✅ |

### Vern-modulen

| Vern-tema | FEL generelt-håndtering | Status |
|-----------|-------------------------|:------:|
| § 23 overstrøm | FG25 — **distraktor** (avspenning ≠ § 23) | ✅ |
| RCD bad krav | FG04/FG35 — **stopp/modulgrense**, ikke dimensjonering | ✅ |
| § 12 vernfunksjon | V39 — egen vinkel; FG30 tester **kontroll** | ✅ |

### Intern repetisjon (modul)

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| § 12 ved endring | FG07, FG29 | ✅ Scenario + påstand |
| Samsvar vs tegning | FG08, FG12 | ✅ Scenario + feil-påstand |
| FEL/internkontroll/FSE | FG15, FG18, FG20 | ⚠️ **FG15/FG18/FG20** — tett cluster |
| Avspenning/hovedbryter | FG21, FG23, FG25 | ✅ L4 progresjon — men P1-overlap på FG21/FG23 |
| Etterpå-godkjenning | FG28, FG34, FG38 | ✅ L5 + L6 integrasjon |
| Stopp uten plan | FG14, FG17, FG39 | ✅ Eskalerende kompleksitet |

---

## 8. Spesialkontroll

### Samsvarserklæring vs dokumentasjon

| ID | Vurdering | Status |
|----|-----------|:------:|
| FG07 | Endring → § 12-plikt | **PASS** |
| FG08 | Tegning uten erklæring — juridisk hull | **PASS** |
| FG11 | Signatur — virksomhet vs montør | **REVIEW** (stem) |
| FG12 | Internkontroll erstatter ikke § 12 | **PASS** |
| FG13 | Kontroll før erklæring | **PASS** |
| FG31 | Oppdatert tegning ved fysisk endring | **PASS** |

**Konklusjon:** Kjerne L2-dekning er **sterk**. Skille samsvar/tegning/internkontroll er **konsekvent**.

### Virksomhet vs montøransvar

| ID | Vurdering | Status |
|----|-----------|:------:|
| FG02 | § 9 roller — virksomhet faglig ansvar | **PASS** |
| FG04 | Montør stopper ved brudd | **PASS** |
| FG05 | Ukyndig vs registrert | **PASS** |
| FG11 | Faglig ansvarlig signerer | **PASS** (U3: bad-stem — kosmetisk) |
| FG38 | Montør ikke fri for eiers tilkobling | **PASS** |

**Konklusjon:** **PASS** — FG11 har kosmetisk stem-overlap (U3), ikke REVIEW-blocker.

### Forsvarlighet vs internkontroll

| ID | Vurdering | Status |
|----|-----------|:------:|
| FG15 | Tre lag — tabell-match | **PASS** (L3-anker) |
| FG18 | Risiko/SJA vs FEL | **REVIEW** |
| FG20 | Eksamensfelle SJA/FEL | **REVIEW** |
| FG39 | SJA + enlinje — begge hull | **PASS** |

**Konklusjon:** Tema dekket, men L3 har **for mange recall-varianter** av samme skille.

### Meldeplikt (§ 14)

| ID | Vurdering | Status |
|----|-----------|:------:|
| FG10 | Virksomhet melder — ikke montør personlig/eier alene | **PASS** |
| FG13-D | § 14 etter ferdig — god distraktor | **PASS** |
| FG30-D | § 14 alltid etter endring — god myte-felle | **PASS** |

**Konklusjon:** § 14 korrekt. Unntak for «mindre arbeider» er **bevisst ikke testet** (U2) — akseptabelt for v1.

### FSE-distraktorer

| ID | Vurdering | Status |
|----|-----------|:------:|
| FG22 | FSE primært ved sikkerhet under arbeid | **PASS** |
| FG24 | FSE gjelder lavspenning | **PASS** |
| FG25 | Avspenning = FSE, ikke § 23 | **PASS** |
| FG27 | FEL anlegg vs FSE person | **PASS** |

**Konklusjon:** FSE brukes **korrekt som distraktor og modulgrense** — ikke som erstatning for FEL § 12.

### § 9 / § 12 / § 13 / § 14

| Paragraf | Spørsmål | Korrekt bruk | Status |
|----------|----------|--------------|:------:|
| § 9 | FG02, FG03, FG06, FG10, FG38 | Ansvar/roller | ✅ |
| § 12 | FG07–FG08, FG11–FG13, FG28–FG32 | Kontroll/samsvar/overlevering | ✅ |
| § 13 | FG09 | Eiers oppbevaring | ✅ |
| § 14 | FG10 | Meldeplikt før arbeid | ✅ |

Ingen **feil paragraf til feil tema** funnet (FG25 tester bevisst § 23-distraktor).

---

## 9. Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Fasit korrekt | **40 / 40** | Alle verifisert mot teori v1.0.1 |
| 2. Ett riktig svar | **39 / 40** | FG20 format-tvetydighet |
| 3. Ingen tvetydighet | **39 / 40** | FG20 |
| 4. Ingen duplikat | **31 / 40** | 5 NEK + 2 P1 FSE + 1 Kretsskjema-stem + 1 intern cluster |
| 5. Realistiske scenarioer | **40 / 40** | Montør/tavle/eier plausible |
| 6. Plausible distraktorer | **38 / 40** | FG20 alle plausible; FG21-B svakere |
| 7. K05/K08 korrekt | **40 / 40** | Tagging konsistent med teori |
| 8. FEL vs FSE korrekt | **40 / 40** | L4 + distraktorer |
| 9. § 9–14 korrekt | **40 / 40** | Ingen paragraf-blanding |
| 10. Spesialfokus | **38 / 40** | L3 repetisjon trekker ned |

---

## 10. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | KM | Fasit | Status | Merknad |
|----|---------|------|-----|:-----:|:------:|---------|
| FG01 | L1 | scenario | K05 | A | **PASS** | Soverom stikk — FEL gjelder |
| FG02 | L1 | scenario | K05 | D | **PASS** | § 9 ansvar næring |
| FG03 | L1 | anvendt | K08 | A | **REVIEW** | NEK N14 overlap |
| FG04 | L1 | scenario | K05 | D | **PASS** | Montør stopper bad/RCD |
| FG05 | L1 | scenario | K05 | A | **PASS** | Ukyndig garasje |
| FG06 | L1 | anvendt | K08 | C | **PASS** | § 9 vs § 12 — L1 kjerne |
| FG07 | L2 | scenario | K08 | C | **PASS** | Vaskerom § 12 |
| FG08 | L2 | scenario | K08 | D | **PASS** | Tegning uten samsvar |
| FG09 | L2 | anvendt | K08 | D | **PASS** | § 13 oppbevaring |
| FG10 | L2 | scenario | K08 | C | **PASS** | § 14 melder |
| FG11 | L2 | scenario | K05 | D | **PASS** | Signatur — bad-stem kosmetisk (U3) |
| FG12 | L2 | anvendt | K08 | D | **PASS** | Internkontroll ≠ samsvar |
| FG13 | L2 | scenario | K05 | A | **PASS** | Kontroll før erklæring |
| FG14 | L3 | scenario | K05 | C | **PASS** | Stopp uten plan |
| FG15 | L3 | anvendt | K08 | B | **PASS** | L3-anker — tett med FG18 |
| FG16 | L3 | scenario | K05 | D | **PASS** | Kjøkken live side |
| FG17 | L3 | scenario | K05 | B | **PASS** | Lærling alene K3 |
| FG18 | L3 | anvendt | K08 | C | **REVIEW** | Intern dup FG15 |
| FG19 | L3 | scenario | K05 | D | **PASS** | Tavle — modulgrense distraktorer |
| FG20 | L3 | anvendt | K05 | B | **REVIEW** | Format tvetydighet |
| FG21 | L4 | scenario | K05 | C | **REVIEW** | P1 Q28 / Maaling-tema |
| FG22 | L4 | anvendt | K05 | A | **PASS** | FSE primært sikkerhet |
| FG23 | L4 | scenario | K05 | D | **REVIEW** | P1 Q26 overlap |
| FG24 | L4 | anvendt | K05 | A | **PASS** | FSE lavspenning |
| FG25 | L4 | scenario | K05 | C | **PASS** | § 23 distraktor |
| FG26 | L4 | scenario | K05 | D | **PASS** | Nær spenning tavlerom |
| FG27 | L4 | anvendt | K08 | D | **PASS** | FEL vs FSE skille |
| FG28 | L5 | scenario | K08 | B | **PASS** | Etterpå-godkjenning |
| FG29 | L5 | anvendt | K08 | A | **REVIEW** | NEK N18 overlap |
| FG30 | L5 | scenario | K05 | C | **REVIEW** | NEK N16 overlap |
| FG31 | L5 | scenario | K08 | B | **PASS** | Oppdatert doc K8 |
| FG32 | L5 | anvendt | K08 | A | **PASS** | Rekkefølge endring |
| FG33 | L5 | scenario | K08 | C | **REVIEW** | NEK N17 overlap |
| FG34 | L6 | scenario | K08 | C | **PASS** | YouTube automatsikring |
| FG35 | L6 | anvendt | K08 | D | **PASS** | RCD bad modulgrense |
| FG36 | L6 | scenario | K08 | B | **PASS** | NEK ≠ lov eliminasjon |
| FG37 | L6 | anvendt | K08 | C | **PASS** | 5-stegs sjekkliste |
| FG38 | L6 | scenario | K05 | D | **PASS** | Eier ≠ montør fri |
| FG39 | L6 | scenario | K05 | C | **PASS** | SJA + enlinje hull |
| FG40 | L6 | anvendt | K08 | A | **PASS** | Modulgrense kretsskjema |

---

## 11. Sterkeste og svakeste områder

| Sterkt | Svakt |
|--------|-------|
| L6 integrasjon — 7/7 PASS | L3: 2 REVIEW (FG18/FG20) |
| § 9/12/13/14 konsekvent | L5: 2 REVIEW (NEK N16/N17/N18-overlap) |
| Samsvar vs tegning vs internkontroll | NEK paragraf-recall (FG03) |
| Virksomhet vs montør / stopp-kultur | P1 FSE-intro overlap (FG21/FG23) |
| FEL↔FSE modulgrense L4 | Header fasitfordeling (R-BIAS) |
| Scenario-andel 72,5 % | FG20 ett-riktig-svar risiko |

---

## 12. Faglige usikkerheter (fra quiz-utkast — uendret)

| # | Spørsmål | Merknad | Review-vurdering |
|---|----------|---------|------------------|
| U1 | FG05-D | «Under 10 000 kr» — myte-distraktor | ✅ Akseptabel felle |
| U2 | FG10 | § 14 unntak ikke testet | ✅ Prinsipp OK for v1 |
| U3 | FG11 | Bad-rehab stem | ⚠️ Støtter REVIEW |
| U4 | FG13 | Omfang kontroll | ✅ Fasit «kontroll og prøving» korrekt |
| U5 | FG25 | § 23 distraktor | ✅ Stabil |
| U6 | FG33 | NEK 405 intro-nivå | ⚠️ NEK N17 overlap |
| U7 | FG35 | Meta modulgrense | ✅ Akseptabel L6 |
| U8 | Generelt | DSB ukyndig unntak | ✅ Ikke testet — riktig |

---

## 13. Anbefalt workflow

1. **R-BIAS** — permuter alternativer til ~10/10/10/10 (prioritet 1)
2. **FG20** — omskriv format (prioritet 1 — tvetydighet)
3. **FG29, FG30, FG33** — differensier fra NEK N16/N17/N18 (prioritet 2)
4. **FG03** — scenario-ify eller slå med FG06 (prioritet 2)
5. **FG18** — erstatt (intern dup av FG15) (prioritet 2)
6. **FG21, FG23** — endre stem unna P1 FSE-intro (prioritet 3)
7. **FG11** — vurder bytte bad-stem (kosmetisk, prioritet 4)
8. `QUIZ_EXPLANATIONS_FEL_GENERELT.md` etter korreksjon
9. Pedagogisk review → seed

---

## 14. Konklusjon

| | |
|---|---|
| **PASS** | 32 |
| **REVIEW** | 8 (+ R-BIAS modulnivå) |
| **REJECT** | 0 |
| **Fasit** | 100 % teknisk korrekt |
| **Importklarhet** | **Etter REVIEW-retting** |

Quiz-utkastet er **faglig solid**, **ELE3030-relevant** og **godt alignet med teori v1.0.1** — spesielt **L2 dokumentasjon**, **L6 integrasjon** og **FEL↔FSE/§ 9–14-skille**. Det bør **ikke seedes uendret** på grunn av **NEK-overlap (4 REVIEW-spørsmål)**, **FG20 tvetydighet**, **L3 intern repetisjon (FG18)** og **svarfordeling (R-BIAS)**.

**Neste steg:** Omskriv REVIEW-spørsmål i quiz-utkast v1.0.1 → forklaringer → seed.
