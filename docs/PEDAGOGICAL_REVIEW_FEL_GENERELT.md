# El-Teori — Pedagogisk review FEL generelt mikroleksjoner (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_FEL_GENERELT_V1.md](./QUIZ_EXPLANATIONS_FEL_GENERELT_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md](./QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_FEL_GENERELT_v2.md](./QUIZ_REVIEW_FEL_GENERELT_v2.md) v1.0.0

**Scope:** Pedagogisk audit av 40 mikroleksjoner (9 seksjoner). Ingen SQL-endringer. **Ingen omskriving.**

**Audit-script:** `scripts/audit_pedagogical_fel_generelt.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **40** |
| **PASS** | **38** |
| **REVIEW** | **2** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **9,9 / 10** |
| Gjennomsnitt ordtelling (§2–8) | **~341 ord** |
| Min ordtelling (§2–8) | **201 ord** (FG16) |
| Spørsmål under 200 ord (§2–8) | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst | **2** (FG27 §2, FG35 §8) |
| Generisk distraktor-avslutning (§6) | **0** |
| Identiske Vern-style boilerplate-setninger | **0** |
| Kompetansemål K05 / K08 | **22 / 18** ✅ |

### Samlet anbefaling

**Status: REVIEW — REVIEW REQUIRED**

Mikroleksjonspakken er pedagogisk sterk og unngår Verns hovedproblem (generisk §6), men **2 av 40** bryter spesialkontrollen «ingen A/B/C/D i brødtekst». Mål **40 PASS · 0 REVIEW · 0 REJECT** er **ikke nådd**. Etter to minimale tekstrettinger (FG27 §2, FG35 §8) forventes **SAFE TO GENERATE SEED** på nivå med Kretsskjema/Måling v2.

---

## Klassifiseringskriterier

| Status | Betydning |
|--------|-----------|
| **PASS** | Alle 9 seksjoner tilstede, ≥200 ord pedagogisk innhold (§2–8), unike distraktor-forklaringer, montør-eksempel, eksamensrelevant, ingen A/B/C/D i brødtekst |
| **REVIEW** | Strukturelt OK, men én eller flere seksjoner trenger omskriving før seed |
| **REJECT** | Mangler seksjoner, under ordgrense, eller faglig feil som ville villedet lærlinger |

**Ordtelling:** Jording/Måling/Kretsskjema-pipeline bruker §2–8 som hovedmål (ikke kun §2–4+§6).

---

## Spesialkontroll

| Kontroll | Resultat | Detalj |
|----------|:--------:|--------|
| Ingen A/B/C/D i brødtekst (§2–5, §7, §8) | ⚠️ **2 avvik** | FG27 §2: «Alternativ A/B…» · FG35 §8: «Velg modulgrense D» |
| Full alternativtekst i §6 | ✅ **40 / 40** | Alle tre distraktorer som `- **full tekst** — forklaring` |
| Ingen identiske distraktor-avslutninger (Vern F1) | ✅ **0** | Ingen «Alternativet frister kandidater som har hørt regelen halvt…» |
| Ingen Vern-style boilerplate i §3/§4 | ✅ **0** | Scenario-først, ikke copy-paste konseptblokker |
| Meta-språk dominerer ikke teksten | ✅ | ~29 interne slug/modulhenvisninger — kontekstuell L6-modulgrense (P2) |
| Alle spørsmål har §1–§9 | ✅ **360 / 360** | 9 seksjonshoder × 40 spørsmål |
| Alle spørsmål har §7 og §8 | ✅ **40 / 40** | Huskeregel + elimineringsmal |
| Alle spørsmål >200 ord faglig innhold (§2–8) | ✅ **40 / 40** | Min 201 (FG16), snitt ~341 |
| K05 / K08 korrekt | ✅ **22 / 18** | Matcher quiz v1.0.1 og teori-dekning |

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 40/40 |
|---|---------|:-----:|
| 1 | Riktig svar (alternativtekst) | ✅ |
| 2 | Hvorfor riktig svar er riktig | ✅ |
| 3 | Hva konseptet betyr | ✅ |
| 4 | Praktisk eksempel | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Hvorfor de andre svarene er feil | ✅ |
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på teoriprøven | ✅ |
| 9 | Kobling til teori-leksjon | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | **38 / 40** | Scenario-knyttet forklaring; tydelig årsak–virkning i §2; FEL↔FSE/§12-skille konsekvent. FG27/FG35 trenger bokstavfri formulering |
| 2 | Forklaringsdybde | **40 / 40** | Alle ≥201 ord i §2–8; snitt ~341; min FG16 |
| 3 | Praktiske elektriker-eksempler | **40 / 40** | Montør, lærling, eier, formann eller virksomhet i §4 — alltid feltkontekst |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 dekker ELE3030 / K05/K08 med elimineringssteg |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6-forklaringer per alternativ — **ingen** Vern-style generisk avslutning |
| 6 | Huskeregler hjelper | **40 / 40** | Korte, handlingsorienterte (4–15 ord); minnevennlige |
| 7 | Språk forståelig for lærlinger | **37 / 40** | Noe meta-språk (`modulgrense`, `fel-forskrifter`, `vern-modul`, `kretsskjemaer`) i §3/§8 — P2, ikke REVIEW alene |
| 8 | Repetisjon unngått | **39 / 40** | Bevisst tematisk repetisjon (§12 vs. elkontroll, FEL vs. FSE, modulgrense) — ikke copy-paste i §6. §8 «Steg 1–4»-mal er pipeline-standard |

---

## Sammenligning med Vern-review (læringspunkter)

| Vern-problem (17 REVIEW) | FEL generelt-status |
|--------------------------|:-------------------:|
| Identisk generisk avslutning i §6 (51 forekomster) | ✅ **Ikke funnet** |
| Boilerplate §3/§4 (~28 spørsmål) | ✅ **Ikke funnet** |
| Inverterte spørsmål (§6 overskrift vs. innhold) | ✅ **FG20 håndtert korrekt** — §6 forklarer hver feil påstand i «hvilken er feil»-kontekst |
| A/B/C/D i brødtekst | ⚠️ **2 avvik** (FG27, FG35) — Vern hadde 0 etter v2 |

FEL-pakken unngår hovedårsaken til Verns pedagogiske REVIEW. Gjenværende funn er **kosmetiske bokstavreferanser**, ikke strukturell svakhet.

---

## Hovedfunn

### F1 — P1: Bokstavreferanse i brødtekst — 2 spørsmål

**Alvorlighet:** P1 (blokkerer PASS på spesialkontroll)

| ID | Plassering | Funn | Anbefalt retning (v1.1, utenfor denne audit) |
|----|------------|------|-----------------------------------------------|
| **FG27** | §2 | «Alternativ A bytter om rollene… Alternativ B bytter også om.» | Erstatt med full alternativtekst eller «LOTO/dokumentasjon-distraktoren…» |
| **FG35** | §8 Steg 3 | «Velg modulgrense D.» | Erstatt med «Velg alternativet som peker til fel-forskrifter/vern-modul» (full tekst) |

**Pedagogisk innhold:** Begge mikroleksjonene er ellers sterke (405 og 294 ord §2–8). §6 er korrekt med full alternativtekst.

### F2 — P2: HTML-kommentarer i kildefil — 6 forekomster

**Alvorlighet:** P2 (pipeline-artefakt, blokkerer ikke pedagogisk PASS etter F1-fix)

`<!-- FG07_FG13_CONTINUE -->`, `<!-- FG14_FG20_CONTINUE -->`, `<!-- FG21_FG27_CONTINUE -->`, `<!-- FG28_FG33_CONTINUE -->`, `<!-- FG34_FG40_CONTINUE -->`, `<!-- FG36_FG40_CONTINUE -->` — fjernes ved seed/sync v1.1.

### F3 — P2: Meta-språk for lærlinger (~29 forekomster)

Interne slug-navn (`fel-forskrifter`, `måling-modul`, `vern-modul`, `kretsskjemaer`, `modulgrense`, `Phase 2`) hjelper app-kontekst og L6-modulgrense-pedagogikk. For ren ELE3030-tekst kan «annen modul» / «beskyttelseskrav-modulen» erstatte slug — kosmetisk, samme praksis som Kretsskjema (~22 forekomster).

---

## Boilerplate og repetisjon — rapport

### Generisk copy-paste (Vern P1-nivå)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| «Alternativet frister kandidater som har hørt regelen halvt…» | **0** | ✅ |
| Identisk avslutning på alle tre distraktorer i §6 | **0** | ✅ |

### Strukturell mal (akseptabel — samme som Måling v2 / Kretsskjema)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| «Slik eliminerer du feil svar:» + Steg 1–4 i §8 | **40** | ✅ Strukturmal med **unikt innhold** per spørsmål |
| «Hva kandidaten bør se etter / Ord som avslører / Distraktorer / Slik eliminerer» i §8 | **40** | ✅ Forventet pipeline-format |

### Bevisst tematisk repetisjon (pedagogisk forsterking)

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| § 12 vs. elkontroll / kontroll før erklæring | FG07, FG12, FG30, FG33 | ✅ Ulike scenarioer (plikt, signatur, eierendring, NEK 405) |
| FEL vs. FSE / personsikkerhet vs. anlegg | FG14, FG17, FG22, FG27 | ✅ Planlegging vs. arbeid vs. rent skille-spørsmål |
| Modulgrense (vern/NEK/måling/kretsskjema) | FG34–FG40 | ✅ L6 eier eliminasjon — bevisst eksamensprep |
| Internkontroll ≠ samsvar | FG10, FG13, FG36 | ✅ Dokumentasjon vs. eier uten papirer |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **FG23** | L4 | 525 | Live side / nær spenning — dybde på FSE vs. FEL uten LOTO-prosedyre-dybde |
| **FG21** | L4 | 524 | Feil kursmerking — autentisk tavle-scenario med tydelig §6 |
| **FG29** | L5 | 444 | Eierendring + kartlegging — presis endringslogikk |
| **FG26** | L4 | 443 | Nær spenning — feltrealisme og elimineringssteg |
| **FG03** | L1 | 438 | Kontorbygg rolle-scenario — unngår paragraf-recall |
| **FG01** | L1 | 433 | «Bare ett hull» — klassisk FEL-virkeområde med sterk §4 |
| **FG22** | L4 | 430 | FSE lavspenning — skiller arbeidsmetode fra dokumentasjon |
| **FG28** | L5 | 420 | Etterpå-godkjenning — tydelig stopp-logikk |

---

## Svakeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Status | Merknad |
|----|---------|:--------:|:------:|---------|
| **FG16** | L3 | 201 | **PASS** | Kortest — fortsatt ≥200 ord; kompakt planleggingspoeng |
| **FG12** | L2 | 211 | **PASS** | Kontroll før erklæring — tydelig men kort §3 |
| **FG17** | L3 | 216 | **PASS** | FEL vs. internkontroll — effektiv |
| **FG18** | L3 | 232 | **PASS** | Gammel tavle + SJA — godt scenario |
| **FG11** | L2 | 234 | **PASS** | Vaskerom §14 — ren anvendt |
| **FG27** | L4 | 405 | **REVIEW** | Sterk innholdsmessig — bokstav i §2 |
| **FG35** | L6 | 294 | **REVIEW** | Modulgrense RCD — bokstav i §8 |

Ingen faller under 200 ord. Kun FG27/FG35 blokkeres av spesialkontroll.

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt score |
|---------|:--------:|:----:|:------:|:-----------:|
| L1 `fel-formal-ansvar` | 6 | 6 | 0 | 10,0 |
| L2 `dokumentasjon-fel` | 7 | 7 | 0 | 10,0 |
| L3 `planlegging-risikovurdering` | 7 | 7 | 0 | 10,0 |
| L4 `arbeid-pa-elektriske-anlegg` | 7 | 6 | 1 | 9,8 |
| L5 `endringer-kontroll` | 6 | 6 | 0 | 10,0 |
| L6 `eksamen-feil-fel` | 7 | 6 | 1 | 9,8 |

---

## Re-audit — alle 40 spørsmål

| ID | Leksjon | Ord §2–8 | Score | Status | Merknad |
|----|---------|:--------:|:-----:|:------:|---------|
| FG01 | L1 | 433 | 10 | **PASS** | «Bare ett hull» — FEL virkeområde |
| FG02 | L1 | 406 | 10 | **PASS** | Faglig vs. ukyndig |
| FG03 | L1 | 438 | 10 | **PASS** | Kontorbygg rolle-scenario |
| FG04 | L1 | 398 | 10 | **PASS** | § 9 ansvar |
| FG05 | L1 | 360 | 10 | **PASS** | Roller i prosjekt |
| FG06 | L1 | 359 | 10 | **PASS** | Montør stopper ulovlig arbeid |
| FG07 | L2 | 345 | 10 | **PASS** | § 12 plikt |
| FG08 | L2 | 290 | 10 | **PASS** | Samsvar ≠ tegning |
| FG09 | L2 | 277 | 10 | **PASS** | § 13 oppbevaring |
| FG10 | L2 | 274 | 10 | **PASS** | § 14 melder |
| FG11 | L2 | 234 | 10 | **PASS** | Vaskerom §14 |
| FG12 | L2 | 211 | 10 | **PASS** | Kontroll før erklæring |
| FG13 | L2 | 251 | 10 | **PASS** | Internkontroll ≠ samsvar |
| FG14 | L3 | 253 | 10 | **PASS** | Stopp uten plan |
| FG15 | L3 | 239 | 10 | **PASS** | FEL vs. internkontroll |
| FG16 | L3 | 201 | 10 | **PASS** | Plan før tavle — kortest |
| FG17 | L3 | 216 | 10 | **PASS** | FEL vs. SJA |
| FG18 | L3 | 232 | 10 | **PASS** | Gammel tavle + manglende SJA |
| FG19 | L3 | 289 | 10 | **PASS** | Lærling alene |
| FG20 | L3 | 262 | 10 | **PASS** | Feil påstand — invertert OK |
| FG21 | L4 | 524 | 10 | **PASS** | Feil kursmerking |
| FG22 | L4 | 430 | 10 | **PASS** | FSE lavspenning |
| FG23 | L4 | 525 | 10 | **PASS** | Live side nær spenning |
| FG24 | L4 | 399 | 10 | **PASS** | § 23 distraktor |
| FG25 | L4 | 408 | 10 | **PASS** | Nær spenning scenario |
| FG26 | L4 | 443 | 10 | **PASS** | FSE arbeidsregler |
| FG27 | L4 | 405 | 8,5 | **REVIEW** | F1: «Alternativ A/B» i §2 |
| FG28 | L5 | 420 | 10 | **PASS** | Etterpå-godkjenning |
| FG29 | L5 | 444 | 10 | **PASS** | Eierendring kartlegging |
| FG30 | L5 | 408 | 10 | **PASS** | Signering uten kontrollgrunnlag |
| FG31 | L5 | 392 | 10 | **PASS** | Virksomhet kontrollansvar |
| FG32 | L5 | 326 | 10 | **PASS** | Oppdatert dokumentasjon |
| FG33 | L5 | 400 | 10 | **PASS** | NEK 405 vs. § 12 |
| FG34 | L6 | 338 | 10 | **PASS** | Integrert scenario |
| FG35 | L6 | 294 | 8,5 | **REVIEW** | F1: «Velg modulgrense D» i §8 |
| FG36 | L6 | 350 | 10 | **PASS** | NEK ≠ lov — eliminasjon |
| FG37 | L6 | 310 | 10 | **PASS** | Modulgrense § 21 |
| FG38 | L6 | 313 | 10 | **PASS** | 5-stegs sjekkliste |
| FG39 | L6 | 310 | 10 | **PASS** | Eier ≠ montør fri |
| FG40 | L6 | 248 | 10 | **PASS** | Sammensatt stopp-logikk |

---

## Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Pedagogisk kvalitet | **38 / 40** | 2 bokstavavvik |
| 2. Forklaringsdybde | **40 / 40** | Min 201 · snitt 341 |
| 3. Praktiske eksempler | **40 / 40** | Feltkontekst i alle §4 |
| 4. Eksamensrelevans | **40 / 40** | §5 + §8 eliminering |
| 5. Feilalternativer | **40 / 40** | 0 generisk Vern-avslutning |
| 6. Huskeregler | **40 / 40** | Handlingsorienterte |
| 7. Språk lærlinger | **37 / 40** | Meta modulnavn P2 |
| 8. Repetisjon/boilerplate | **39 / 40** | Strukturmal §8 OK · 0 §6 copy-paste |

---

## Observasjoner (P2 — valgfri v1.1, blokkerer ikke etter F1-fix)

### O1 — HTML-kommentarer (6 stk)

Pipeline-artefakter mellom leksjonsblokker. Fjern ved seed/sync.

### O2 — Meta-språk for lærlinger (~29 forekomster)

Interne modulnavn hjelper L6-modulgrense. For ren sensor-tekst: erstatt slug med beskrivende modulnavn.

### O3 — §8 elimineringsmal (40/40)

Alle har «Steg 1–4»-struktur — identisk **form**, unikt **innhold**. Samme praksis som [PEDAGOGICAL_REVIEW_MAALING_v2.md](./PEDAGOGICAL_REVIEW_MAALING_v2.md) — akseptert som pipeline-standard.

### O4 — Ordtelling kilde vs. audit

Kildefilens egen statistikk (~374 ord/snitt) avviker fra audit-script (~341). **Audit-script er autoritativ** for denne review (samme metode som Kretsskjema/Måling).

---

## Styrker

- **100 % unike §6-distraktor-forklaringer** — ingen Vern P1-problem
- **Konsekvent 9-seksjonsformat** — matcher NEK/Jording/Vern/Måling/Kretsskjema-pipeline
- **Alternativtekst** i §1 og §6 — nesten null A/B/C/D i brødtekst (2 avvik)
- **FEL↔FSE og §12-skille** pedagogisk forankret (L3/L4/L5)
- **Sterk L4/L6** — arbeid ved spenning og modulgrense med feltrealisme
- **Invertert FG20** korrekt forklart i §6
- **K05/K08** og fasit 10/10/10/10 verifisert mot quiz v1.0.1

---

## Import-gate

| Gate | Krav | Status |
|------|------|:------:|
| G1 | 40 PASS | ❌ 38/40 |
| G2 | 0 REJECT | ✅ |
| G3 | Alle §1–§9 | ✅ |
| G4 | Alle ≥200 ord §2–8 | ✅ |
| G5 | Ingen Vern §6-boilerplate | ✅ |
| G6 | Ingen A/B/C/D brødtekst | ❌ 2 avvik |
| G7 | K05=22 · K08=18 | ✅ |
| G8 | Quiz v1.0.1 konsistent | ✅ (faglig review v2) |

**Import-gate: IKKE ÅPEN** — lukkes etter F1-fix (FG27, FG35).

---

## Anbefalt workflow

1. **Påkrevd:** Rett FG27 §2 og FG35 §8 (bokstavfri formulering) → re-run `node scripts/audit_pedagogical_fel_generelt.mjs`
2. **Valgfritt:** Fjern HTML-kommentarer · myk meta-språk i L6
3. `scripts/micro_lesson_builder_fel_generelt.mjs` (ved seed-fase)
4. Pedagogisk audit re-run forventet **40 PASS · SAFE TO GENERATE SEED**

---

## Konklusjon

| | |
|---|---|
| **PASS** | **38 / 40** |
| **REVIEW** | **2** (FG27, FG35) |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Ikke nådd** |
| **Boilerplate-setninger (Vern-type)** | **0** |
| **Strukturell §8-mal** | **40** (unikt innhold) |
| **Sterkeste** | FG23, FG21, FG29, FG26, FG03 |
| **Svakeste (PASS)** | FG16, FG12, FG17 |
| **Score** | **9,9 / 10** |

**Anbefaling: REVIEW REQUIRED** — to minimale bokstavrettinger før seed. Etter fix: forvent **SAFE TO GENERATE SEED** på nivå med Kretsskjema og Måling v2.

**Audit-only — ingen omskriving utført:** 2026-06-14

---

## Referanser

- [QUIZ_EXPLANATIONS_FEL_GENERELT_V1.md](./QUIZ_EXPLANATIONS_FEL_GENERELT_V1.md)
- [QUIZ_REVIEW_FEL_GENERELT_v2.md](./QUIZ_REVIEW_FEL_GENERELT_v2.md)
- [PEDAGOGICAL_REVIEW_KRETSSKJEMA.md](./PEDAGOGICAL_REVIEW_KRETSSKJEMA.md)
- [PEDAGOGICAL_REVIEW_MAALING_v2.md](./PEDAGOGICAL_REVIEW_MAALING_v2.md)
- [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md)
- [PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md](./PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md)
