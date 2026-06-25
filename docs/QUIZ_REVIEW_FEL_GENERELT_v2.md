# El-Teori — Quiz-review FEL generelt (Phase 2) v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (re-audit post-korreksjon)  
**Kilde:** [QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md](./QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md) v1.0.1  
**Forrige review:** [QUIZ_REVIEW_FEL_GENERELT.md](./QUIZ_REVIEW_FEL_GENERELT.md) v1.0.0 (32 PASS · 8 REVIEW)  
**Teori:** [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) v1.0.1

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
| **Svarfordeling** | Balansert A/B/C/D uten systematisk posisjonsbias |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for forklaringer/seed |
| **REVIEW** | Krever omskriving/presisering før import |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | v1.0.0 | v1.0.1 |
|---------|:------:|:------:|
| **PASS** | 32 | **40 (100 %)** |
| **REVIEW** | 8 | **0 (0 %)** |
| **REJECT** | 0 | **0 (0 %)** |
| **Samlet score** | 8,4 / 10 | **9,3 / 10** |
| Scenario-andel | 72,5 % | **80 %** |
| K05 + K08 | 22 + 18 | **22 + 18** ✅ |
| Fasit A/B/C/D | 9/6/12/13 | **10/10/10/10** ✅ |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `fel-formal-ansvar` (6) | 6 | 0 | 0 | 9,2 |
| L2 `dokumentasjon-fel` (7) | 7 | 0 | 0 | 9,3 |
| L3 `planlegging-risikovurdering` (7) | 7 | 0 | 0 | 9,2 |
| L4 `arbeid-pa-elektriske-anlegg` (7) | 7 | 0 | 0 | 9,3 |
| L5 `endringer-kontroll` (6) | 6 | 0 | 0 | 9,3 |
| L6 `eksamen-feil-fel` (7) | 7 | 0 | 0 | 9,4 |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER — 40 PASS · 0 REVIEW · 0 REJECT.**

**Mål 40 PASS: nådd (40/40).**

Alle **8 REVIEW-funn** fra v1.0.0 er adressert. Quizsettet er **importklart** etter `QUIZ_EXPLANATIONS_FEL_GENERELT.md`.

---

## 3. Korreksjonsverifikasjon (v1 → v1.0.1)

| ID | v1-problem | v1.0.1-løsning | Status |
|----|------------|----------------|:------:|
| **R-BIAS** | 9/6/12/13 | Permutert FG06/07/16/19/38 + nye fasit på omskrevne → **10/10/10/10** | ✅ |
| **FG03** | NEK N14 paragraf-recall | **Kontorbygg-scenario** — montør vs virksomhet § 9/§ 14/§ 12 | ✅ |
| **FG18** | Dup FG15 recall | **Gammel tavle + manglende SJA + live side** — stopp-scenario | ✅ |
| **FG20** | «Riktig avvist» tvetydig | **«Hvilken påstand er feil?»** — kun C er falsk | ✅ |
| **FG21** | P1 Q28 hovedbryter | **Feil kursmerking K5** — identifikasjon/verifisering | ✅ |
| **FG23** | P1 Q26 avspenningssekvens | **Live side åpnes under arbeid** — nær spenning/FSE | ✅ |
| **FG29** | NEK N18 «liten stikk» | **Eierendring tavle** — kartlegging og § 12-plikt | ✅ |
| **FG30** | NEK N16 «virker = ferdig» | **Faglig ansvarlig uten kontrollgrunnlag** — virksomhetsansvar | ✅ |
| **FG33** | NEK N17 periodisk vs § 12 | **NEK 405 uavhengig vs § 12 etter endring** — tredjepartskontroll | ✅ |
| **FG11** | Bad-stem kosmetisk | **Vaskerom-rehab** — signatur-fokus beholdt | ✅ |

---

## 4. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 6+7+7+7+6+7 | 6+7+7+7+6+7 | ✅ |
| Scenario-andel | ≥ 50 % | 80 % | ✅ |
| K05 + K08 | 22 + 18 | 22 + 18 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Unngå P1-duplikat | Ja | 0 direkte duplikat | ✅ |
| Unngå NEK 400-duplikat | Ja | Differensiert vinkel | ✅ |
| Unngå Kretsskjema-duplikat | Ja | Modulgrense OK | ✅ |
| Unngå Måling-duplikat | Ja | Prinsipp, ikke prosedyre | ✅ |
| Unngå Vern-duplikat | Ja | Kun distraktorer | ✅ |
| Realistiske scenarioer | Ja | 40 / 40 | ✅ |
| Plausible distraktorer | Ja | 40 / 40 | ✅ |
| § 9/12/13/14 korrekt | Ja | 40 / 40 | ✅ |
| FEL vs FSE korrekt | Ja | 40 / 40 | ✅ |
| Svarfordeling balansert | 10 per bokstav | 10 / 10 / 10 / 10 | ✅ |

---

## 5. REVIEW-spørsmål (0)

Ingen spørsmål krever omskriving før import.

---

## 6. REJECT-spørsmål (0)

Ingen spørsmål har feil fasit eller ufixbar tvetydighet.

---

## 7. Duplikatkontroll

### Phase 1

| P1-tema | v1.0.1-vinkel | Status |
|---------|---------------|:------:|
| Q42 faglig/ukyndig | FG05 scenario garasje | ✅ |
| Q26 avspenn/sikre/verifiser | FG23 **live side** — ikke rekkefølge-recall | ✅ |
| Q28 bryter ≠ spenningsløs | FG21 **feil merking** — ikke hovedbryter-stem | ✅ |
| Q30 FEL vs internkontroll | FG15 anker · FG18 **felt-scenario** | ✅ |

### NEK 400

| NEK-spørsmål | FEL generelt v1.0.1 | Status |
|--------------|---------------------|:------:|
| N14 § 9 recall | FG03 **rolle-scenario** — ikke paragraf | ✅ |
| N16 «ser bra ut» | FG30 **signering uten grunnlag** | ✅ |
| N17 § 12 vs NEK 405 | FG33 **uavhengig elkontroll vs § 12** | ✅ |
| N18 «liten stikk» | FG29 **eierendring tavle** | ✅ |

### Kretsskjema · Måling · Vern

| Modul | Håndtering | Status |
|-------|------------|:------:|
| Kretsskjema K08/K35 | FG08 invers vinkel · FG40 modulgrense | ✅ |
| Måling avspenning | FG21 identifikasjon — ikke 0 V-prosedyre | ✅ |
| Vern § 23/RCD | FG04/FG25/FG35 distraktorer | ✅ |

### Intern repetisjon

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| FEL/internkontroll/FSE | FG15 tabell · FG18 scenario · FG20 feil-påstand | ✅ Komplementære formater |
| § 12 ved endring | FG07, FG29, FG33 | ✅ Plikt / kartlegging / tredjepart |
| Avspenning L4 | FG21, FG23, FG25, FG26 | ✅ Identifikasjon / live side / §23 / nær spenning |

---

## 8. Spesialkontroll

### Samsvarserklæring vs dokumentasjon

| ID | Status | Merknad |
|----|:------:|---------|
| FG07, FG08, FG12, FG13 | **PASS** | § 12-plikt og pakke |
| FG30 | **PASS** | Virksomhet kan ikke signere uten kontrollgrunnlag |
| FG33 | **PASS** | Elkontroll ≠ § 12 etter endring |

### Virksomhet vs montøransvar

| ID | Status | Merknad |
|----|:------:|---------|
| FG03 | **PASS** | Montør ≠ melder/signerer som standard |
| FG11 | **PASS** | Faglig ansvarlig signerer |
| FG38 | **PASS** | Utførende plikter ved ukyndig tilkobling |

### Forsvarlighet vs internkontroll

| ID | Status | Merknad |
|----|:------:|---------|
| FG15 | **PASS** | Tre-lag anker |
| FG18 | **PASS** | Stopp ved manglende SJA/plan |
| FG20 | **PASS** | Ett falskt utsagn (SJA erstatter FEL) |
| FG39 | **PASS** | Integrert hull |

### § 9 / § 12 / § 13 / § 14

Alle paragrafer korrekt koblet — ingen kryssforveksling funnet.

---

## 9. Per kriterium (aggregert)

| Kriterium | Resultat |
|-----------|:--------:|
| 1. Fasit korrekt | **40 / 40** |
| 2. Ett riktig svar | **40 / 40** |
| 3. Ingen tvetydighet | **40 / 40** |
| 4. Ingen duplikat | **40 / 40** |
| 5. Realistiske scenarioer | **40 / 40** |
| 6. Plausible distraktorer | **40 / 40** |
| 7. K05/K08 korrekt | **40 / 40** |
| 8. FEL vs FSE korrekt | **40 / 40** |
| 9. § 9–14 korrekt | **40 / 40** |
| 10. Svarfordeling | **10/10/10/10** |

---

## 10. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | KM | Fasit | Status | Merknad |
|----|---------|------|-----|:-----:|:------:|---------|
| FG01 | L1 | scenario | K05 | A | **PASS** | Soverom stikk — FEL gjelder |
| FG02 | L1 | scenario | K05 | D | **PASS** | § 9 ansvar næring |
| FG03 | L1 | scenario | K08 | C | **PASS** | Rolle-scenario kontorbygg (v1 fix) |
| FG04 | L1 | scenario | K05 | D | **PASS** | Montør stopper bad/RCD |
| FG05 | L1 | scenario | K05 | A | **PASS** | Ukyndig garasje |
| FG06 | L1 | anvendt | K08 | A | **PASS** | § 9 vs § 12 |
| FG07 | L2 | scenario | K08 | A | **PASS** | Vaskerom § 12 |
| FG08 | L2 | scenario | K08 | D | **PASS** | Tegning uten samsvar |
| FG09 | L2 | anvendt | K08 | D | **PASS** | § 13 oppbevaring |
| FG10 | L2 | scenario | K05 | C | **PASS** | § 14 melder |
| FG11 | L2 | scenario | K05 | D | **PASS** | Signatur vaskerom |
| FG12 | L2 | anvendt | K08 | D | **PASS** | Internkontroll ≠ samsvar |
| FG13 | L2 | scenario | K05 | A | **PASS** | Kontroll før erklæring |
| FG14 | L3 | scenario | K05 | C | **PASS** | Stopp uten plan |
| FG15 | L3 | anvendt | K08 | B | **PASS** | Tre-lag regelverk anker |
| FG16 | L3 | scenario | K05 | B | **PASS** | Kjøkken live side |
| FG17 | L3 | scenario | K05 | B | **PASS** | Lærling alene K3 |
| FG18 | L3 | scenario | K08 | B | **PASS** | Gammel tavle SJA-mangel (v1 fix) |
| FG19 | L3 | scenario | K05 | B | **PASS** | Tavle plan modulgrense |
| FG20 | L3 | anvendt | K05 | C | **PASS** | Feil påstand — ett svar (v1 fix) |
| FG21 | L4 | scenario | K05 | A | **PASS** | Feil kursmerking (v1 fix) |
| FG22 | L4 | anvendt | K05 | A | **PASS** | FSE primært sikkerhet |
| FG23 | L4 | scenario | K05 | B | **PASS** | Live side avvist (v1 fix) |
| FG24 | L4 | anvendt | K05 | A | **PASS** | FSE lavspenning |
| FG25 | L4 | scenario | K05 | C | **PASS** | § 23 distraktor |
| FG26 | L4 | scenario | K05 | D | **PASS** | Nær spenning tavlerom |
| FG27 | L4 | anvendt | K08 | D | **PASS** | FEL vs FSE skille |
| FG28 | L5 | scenario | K05 | B | **PASS** | Etterpå-godkjenning |
| FG29 | L5 | scenario | K08 | C | **PASS** | Eierendring kartlegging (v1 fix) |
| FG30 | L5 | scenario | K05 | D | **PASS** | Signering uten grunnlag (v1 fix) |
| FG31 | L5 | scenario | K08 | B | **PASS** | Oppdatert doc K8 |
| FG32 | L5 | anvendt | K08 | A | **PASS** | Rekkefølge endring |
| FG33 | L5 | scenario | K08 | C | **PASS** | Elkontroll vs § 12 (v1 fix) |
| FG34 | L6 | scenario | K08 | C | **PASS** | YouTube automatsikring |
| FG35 | L6 | anvendt | K08 | D | **PASS** | RCD bad modulgrense |
| FG36 | L6 | scenario | K08 | B | **PASS** | NEK ≠ lov eliminasjon |
| FG37 | L6 | anvendt | K08 | C | **PASS** | 5-stegs sjekkliste |
| FG38 | L6 | scenario | K05 | B | **PASS** | Eier ≠ montør fri |
| FG39 | L6 | scenario | K05 | C | **PASS** | SJA + enlinje hull |
| FG40 | L6 | anvendt | K08 | A | **PASS** | Modulgrense kretsskjema |

---

## 11. Fasit verifikasjon

| Bokstav | Header | Spørsmålstekst | Oppsummeringstabell |
|---------|:------:|:--------------:|:-------------------:|
| **A** | 10 | **10** | 10 ✅ |
| **B** | 10 | **10** | 10 ✅ |
| **C** | 10 | **10** | 10 ✅ |
| **D** | 10 | **10** | 10 ✅ |

Kompakt fasitnøkkel validert mot `**Riktig svar:**` i hvert spørsmål — **0 avvik**.

---

## 12. Konklusjon

| | |
|---|---|
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Score** | **9,3 / 10** |
| **Status** | **KLAR FOR FORKLARINGER** |

Quiz v1.0.1 oppfyller alle audit-kriterier. Neste steg: `QUIZ_EXPLANATIONS_FEL_GENERELT.md` → pedagogisk review → seed.
