# El-Teori — Kvalitetsreview Verneutstyr og førstehjelp (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 verneutstyr/førstehjelp-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen omskriving. Ingen SQL. Ingen quiz.

---

## Resultat

| | |
|---|---|
| **P0** | **0** |
| **P1** | **10** |
| **P2** | **5** |

**Status: KLAR FOR QUIZ** — 0 P0. P1 rettes i v1.0.1 parallelt med quiz-skriving.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **8,3 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,3 / 10** |
| Gjennomsnitt pedagogisk kvalitet | **9,0 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **10** |
| **P2 (kosmetisk)** | **5** |
| Regneeksempler | **N/A** (modul uten beregning — bevisst) |
| `⚠️ [VERIFISER]`-markeringer i kilden | **17** |

### Samlet anbefaling

Teoriutkastet er **sterkt på ELE3030-kjernetemaer**: tiltakshierarki/PVU, arbeidsplasssikring, strømgjennomgang, **førstehjelp-sekvens ved elulykke**, near miss/varsling og **L6 modulgrense-tabell**. **Forebygging vs. skadebegrensning** og **FSE vs. førstehjelp** er tydelig og gjennomgående — dette er modulens **største pedagogiske styrke**. Sprint-formatet matcher NEK/Jording/Vern/Måling/Kretsskjema/FEL-pipeline.

**Hovedutfordring:** **Phase 1-overlapp** (`sikkerhet`, `THEORY_CONTENT_DRAFT`), **arkitekturavvik** (T05 planla 4 leksjoner / 20 spørsmål vs. 6 canonical), **17× VERIFISER** (113/112, HLR-ratio, meldeplikt Arbeidstilsynet), og **quiz-risiko** mot `sikkerhet/arbeid-ved-spenning` (LOTO) og `fel-generelt` L4 (FSE-prinsipp) — **ikke faglige blokkerere**.

**Anbefalt workflow:**

1. Rett **P1-1/P1-2** (arkitektur + P1-slug-referanser)
2. Lukk **P1-3/P1-4** (113/112/110 og HLR — én pensum-linje for quiz)
3. Presiser **P1-5/P1-6** (meldeplikt, montørens rolle)
4. Merk **P1-7/P1-8/P1-9** i quiz-design — differensier fra P1 `sikkerhet`, FEL, Måling
5. Lukk **VERIFISER** V1–V10 ved fagkontroll
6. Publiser **THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md** → **v1.0.1**
7. Start **QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP.md**

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **FSE** | Spenningsløst arbeid, arbeid ved spenning (unntak), nær spenning |
| **AML** | Verneutstyr, opplæring, arbeidsgivers plikter |
| **Internkontrollforskriften** | Near miss, HMS, systematisk oppfølging |
| **Arbeidstilsynet** | Meldeplikt ved arbeidsulykke (intro) |
| **Norsk Førstehjelpsråd / Røde Kors** | HLR, elulykke, frigjøring ⚠️ pensumavhengig |
| **Nødnummer Norge** | 113 medisinsk · 110 brann · 112 politi/nød |
| **Phase 1-teori** | `sikkerhet/internkontroll-hms`, `risikovurdering`, `arbeid-ved-spenning`, `THEORY_CONTENT_DRAFT` L4/L5 |
| **Phase 2-teori** | `fel-generelt` L4 (FSE-prinsipp), `maaling-feilsoking` (sikkerhet før måling), `vern-selektivitet` (modulgrense) |
| **THEORY_FEL_GENERELT_REVIEW.md** | FSE/FEL-skille, SJA-plassering |
| **CONTENT_ARCHITECTURE.md** T05 | Modul T05 plan vs. canonical 6 leksjoner |

### 2.2 Prioritering

| Nivå | Betydning |
|------|-----------|
| **P0** | Faglig feil eller utdatert referanse som lærer kandidaten feil svar på ELE3030 |
| **P1** | Forenkling, overlapp, uklar terminologi, scenario-logikk — bør rettes før seed |
| **P2** | Formulering, kosmetikk, pedagogisk presisjon |

### 2.3 Scoring per leksjon

| Score | Faglig korrekthet | ELE3030-relevans | Pedagogisk kvalitet |
|-------|-------------------|------------------|---------------------|
| 9–10 | Solid, få forbehold | Kjerneeksamenstema | Tydelig, komplett |
| 7–8 | Hovedsakelig korrekt | Høy relevans | God struktur |
| 5–6 | Vesentlige forbehold | Middels | Hull eller uklarhet |
| 1–4 | Alvorlige feil | Lav | Utilstrekkelig |

---

## 3. Kontrollområde 1–8 (oversikt)

| # | Kontrollområde | Resultat | Merknad |
|---|----------------|:--------:|---------|
| 1 | Faglig korrekthet | **PASS*** | *P1-3–P1-6 VERIFISER-punkter |
| 2 | FSE/FEL-grense | **PASS** | Modulheader + L4/L6 tabeller — sterk |
| 3 | Førstehjelp ved elulykker | **PASS*** | *P1-3 HLR · P1-4 113 |
| 4 | Strømskader og skadevirkning | **PASS** | Strømvei, RCD+person, forsinket skade |
| 5 | Varsling og beredskap | **PASS*** | *P1-5 meldeplikt · § 14-skille OK |
| 6 | PVU og arbeidsplass-sikring | **PASS*** | *P1-7 LOTO-overlapp P1 |
| 7 | ELE3030-relevans | **PASS** | L6 sjekkliste, fase-skille, modulgrense |
| 8 | Duplikater Phase 1/2 | **PASS*** | *P1-7–P1-9 quiz-risiko |

---

## 4. P0 — Må rettes før publisering

**Ingen P0 funnet.**

Kontrollert mot kjente feilmønstre og spesialfokus:

| Kjent feil / spesialfokus | Status i verneutstyr-forstehjelp |
|---------------------------|:--------------------------------:|
| **HLR før frigjøring fra spenning** | ✅ Eksplisitt avvist (L4, L6) |
| **Berøre offer med spenning på** | ✅ Offer #2 korrekt (L4) |
| **Metall for å skille offer** | ✅ Avvist — isolerende gjenstand |
| **113 vs 112 for medisinsk nød** | ✅ **113** som hovedlinje (Norge) — ⚠️ VERIFISER pensum |
| **FSE = førstehjelp** | ✅ Tydelig skilt — tabell L4/L6 |
| **FEL § 14 = ulykkesrapport** | ✅ L5 modulgrense korrekt |
| **RCD utløst = ingen skade** | ✅ L3 eksamensfelle korrekt |
| **PVU erstatter avspenning** | ✅ L1 hierarki korrekt |
| **Måle multimeter på offer først** | ✅ L4 avvist som distraktor |
| **Førstehjelp = medisinsk behandling** | ✅ Scope avgrenset — «ikke overbehandle» L4 |

### 4.1 Spesialfokus-audit (detalj)

| Tema | Vurdering i kilden | Resultat |
|------|-------------------|:--------:|
| **113 vs 112** | 113 = medisinsk ved strømskade; 110 brann; 112 politi — alle med ⚠️ VERIFISER | ✅ **PASS*** |
| **HLR-prinsipper** | Etter spenning borte; ved manglende pust; hands-only **eller** 30:2 ⚠️ VERIFISER | ✅ **PASS*** |
| **Strømgjennomgang** | Strømvei, tid, fukt, 50 Hz «låst grep», 230 V alvor | ✅ **PASS** |
| **Frigjøring fra spenning** | Slå av → ellers skille med **ikke-leder**; ikke metall | ✅ **PASS** |
| **Førstehjelp vs. medisinsk behandling** | L4: grunnleggende + 113 + lege/sykehus; ikke avansert triage | ✅ **PASS*** |
| **Arbeidstilsynet / meldeplikt** | Arbeidsgiver melder; montør **ikke** første ekstern kontakt ved alvorlig ulykke | ✅ **PASS*** |
| **FSE vs. førstehjelp** | Fase-skille: forebygging vs. akutt; L6 integrert case | ✅ **PASS** |
| **Montørens rolle ved ulykke** | Første responder, ikke behandler; rapportere near miss (L5) — delvis implisitt | ✅ **PASS*** |

---

## 5. P1 — Bør forbedres

### P1-1 — Arkitekturavvik: T05 planla 4 leksjoner / 20 spørsmål

| | |
|---|---|
| **Sted** | Modulheader vs. [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T05 (~L230–238) |
| **Problem** | T05 sier **4 leksjoner · 20 spørsmål**. Teori definerer **6 canonical leksjoner** (som FEL/Kretsskjema-sprint). |
| **Konsekvens** | Seed/quiz-planlegging kan feilallokere antall spørsmål per leksjon hvis T05 leses uten canonical-tabell. |
| **Anbefaling** | Oppdater **CONTENT_ARCHITECTURE.md** T05 til 6 leksjoner / ~40 spørsmål (pipeline-standard), **eller** dokumenter bevisst avvik i **PHASE2_CONTENT_ARCHITECTURE.md**. Canonical tabell i teori er **autoritativ** for sprint. |

---

### P1-2 — Phase 1 slug-referanse: `sikkerhet/verneutstyr` vs. faktisk P1-struktur

| | |
|---|---|
| **Sted** | Modulheader (~18), «Relatert Phase 1» (~893) |
| **Problem** | Refererer `sikkerhet/verneutstyr` og `forstehjelp-strom`. I [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md) er slug **`verneutstyr`** (sikkerhet-modul) og **`forstehjelp-strom`** — ikke nødvendigvis `sikkerhet/verneutstyr` som path. |
| **Konsekvens** | Seed/metadata kan peke feil ved krysslenke til Phase 1. |
| **Anbefaling** | Avklar **eksakt Phase 1 slug** i app/seed (`verneutstyr` vs. `verneutstyr-forstehjelp/personlig-verneutstyr`) ved v1.0.1. |

---

### P1-3 — Nødnummer 113 / 110 / 112 — trenger én pensum-linje

| | |
|---|---|
| **Sted** | L4 (~454, 472), L5 (~628–634) |
| **Problem** | **113** for medisinsk nød er **korrekt for Norge** ved strømskade/bevisstløshet. **110** brann og **112** politi listes med ⚠️ VERIFISER. ELE3030-pensum varierer om **112** som «nødnummer generelt» vs. **113** direkte. |
| **Konsekvens** | Quiz-stems med «Ring 112» som distraktor vs. «Ring 113» må følge **én** offisiell linje — ellers sensor-forvirring. |
| **Anbefaling** | Lukk VERIFISER med pensum: anbefalt quiz-linje **«113 ved strømskade, bevisstløshet, alvorlig skade»** · **110 ved brann** · **112 ved politi/kriminalitet, ikke primært medisinsk**. |

---

### P1-4 — HLR hands-only vs. 30:2 — uavklart i pensum

| | |
|---|---|
| **Sted** | L4 sekvens (~474), typiske feil (~536) |
| **Problem** | «hands-only **eller** 30:2 ⚠️ [VERIFISER]» — begge er pedagogisk forsvarlig avhengig av kursår/Red Cross-retningslinjer, men **quiz må ha én fasit**. |
| **Konsekvens** | Kandidat med gammelt kurs (30:2) vs. nyere (kompressjoner alene) kan få «feil» uten pensumavklaring. |
| **Anbefaling** | Avklar med Norsk Førstehjelpsråd / ELE3030-veileder. Typisk montør-linje: **«Start HLR ved manglende normal pust etter 113»** — detalj ratio i mikroleksjon etter pensum. |

---

### P1-5 — «Alltid sykehus/lege» etter strømgjennomgang — absolutt formulering

| | |
|---|---|
| **Sted** | L3 (~375, 429), L4 (~478, 527, 561) |
| **Problem** | «**Alltid** lege/sykehus etter strømgjennomgang» er **ELE3030-sikker** og anbefales klinisk for de fleste tilfeller, men noen pensum sier «vurder transport etter AMK-råd». |
| **Konsekvens** | Eksamensalternativ «send hjem hvis personen går» skal avvises — **OK** — men teksten kan strammes til «**skal vurderes av helsepersonell** / følg 113-råd». |
| **Anbefaling** | Behold streng eksamenslinje; presiser «113/AMK avgjør transport» i v1.0.1. |

---

### P1-6 — Arbeidstilsynet meldeplikt — terskel uavklart

| | |
|---|---|
| **Sted** | L5 (~585, 633, 687) |
| **Problem** | Korrekt at **arbeidsgiver** har meldeplikt og montør **ikke** ringer Arbeidstilsynet først ved livstruende situasjon. **Alvorlighetsgrenser** (død, varig skade, etc.) er ⚠️ VERIFISER. |
| **Konsekvens** | Quiz om «hvem melder til Arbeidstilsynet» kan bli for juridisk dyp uten terskel. |
| **Anbefaling** | Quiz: test **«arbeidsgiver melder · montør varsler internt + 113 ved liv»** — ikke paragraf-nivå. Lukk VERIFISER mot Arbeidstilsynets definisjon. |

---

### P1-7 — Phase 1-overlapp: `sikkerhet/arbeid-ved-spenning` og LOTO

| | |
|---|---|
| **Sted** | L2 (~197, 214, 272–274), L6 modulgrense (~767) |
| **Problem** | L2 beskriver **LOTO-prinsipp** (hengelås, skilt) — riktig for arbeidsplass, men **identisk tema** som P1 FSE **5 sikkerhetsregler** / full avspenningsprosedyre. Modulgrense er **deklarert**, men scenario **butikk + rengjøring** ligner P1-stems. |
| **Konsekvens** | Quiz kan duplisere «hovedbryter av uten lås» fra `sikkerhet` og `fel-generelt` L4. |
| **Anbefaling** | P2-quiz: test **adgangskontroll, tredjepart, near miss etterpå** — P1 `sikkerhet` eier **steg-for-steg avspenning**. Dokumentets modulgrense er **OK**. |

---

### P1-8 — Overlapp `THEORY_CONTENT_DRAFT` L4/L5 (PVU + førstehjelp)

| | |
|---|---|
| **Sted** | L1 vs. CONTENT_DRAFT ~474–571 · L4 vs. ~525–571 |
| **Problem** | Tidlig utkast har **nesten samme** PVU-liste og førstehjelp-sekvens (slå av, 113, HLR, AED). P2 går **dypere** med hierarki, offer #2, near miss, modulgrense — men **kjerneinnhold overlapper**. |
| **Konsekvens** | Sensor kan oppleve repetisjon for kandidater som leste P1 + P2 uten differensiering. |
| **Anbefaling** | Quiz: **ikke** «list opp PVU» — test **hierarki, feil hanske, RCD+person, near miss, fase-skille**. Phase 2 vs Phase 1-blokk i header er **god** — bruk i quiz-metadata. |

---

### P1-9 — Overlapp `fel-generelt` L4 og Måling (sikkerhet først)

| | |
|---|---|
| **Sted** | L4 «mål offer» distraktor (~529) · L6 (~779) · vs. FEL L4 FSE-prinsipp · Måling L1/L6 |
| **Problem** | **«Første steg i tavle»** og **«mål før berøring»** testes i **tre moduler** med **ulike riktige svar** avhengig av **fase** (planlegging vs. ulykke vs. feilsøking). Teori håndterer dette **godt** i L6 — men quiz-design krever disiplin. |
| **Konsekvens** | Feil modul-tagging gir «riktig svar feil spørsmål». |
| **Anbefaling** | Quiz-stem må inneholde **fase-markør**: «kollega bevisstløs» → verneutstyr L4 · «før arbeid i tavle» → sikkerhet · «finn feil på kurs» → måling. |

---

### P1-10 — Montørens rolle ved ulykke — delvis implisitt

| | |
|---|---|
| **Sted** | L4, L5 — mangler eksplisitt «hva montør **ikke** gjør» |
| **Problem** | Dokumentet sier **ikke medisinsk overbehandling**, men ikke eksplisitt: montør er ** førstehjelper**, ikke **behandler**; skal **bistå** 113/AMK, **dokumentere** (L5), **ikke** skjule hendelse. |
| **Konsekvens** | Eksamensalternativ «montør fullfører jobben mens kollega hviler» — avvist i L3, men rolle kunne vært tydeligere i L5. |
| **Anbefaling** | Én setning i L5 v1.0.1: «Montørens plikt: **bistå, varsle, sikre område** — overlat medisin til 113.» |

---

## 6. P2 — Kosmetisk

| ID | Sted | Beskrivelse |
|----|------|-------------|
| P2-1 | L3 ~358 | «forebygging/**technisk** vern» — engelsk stavefeil → **teknisk** |
| P2-2 | L4 ~473 | «D-RS» og «ABCDE intro» uten full utskriving — legg til parentes ved v1.0.1 |
| P2-3 | L1 header | AML **§ 4-2** — verneutstyr krav kan også henvises via **forskrift til AML** ⚠️ — kosmetisk presisjon |
| P2-4 | Pipeline | Opprett **THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md** etter P1 (som øvrige moduler) |
| P2-5 | Modulheader | Kilde kan lenke **THEORY_FEL_GENERELT_REVIEW.md** (FSE/FEL-skille allerede etablert) |

---

## 7. Detaljert kontroll per område

### 7.1 FSE/FEL-grense

| Element | Vurdering |
|---------|-----------|
| FSE = forebygging / arbeidsmetode | ✅ Modulheader, L1 hierarki, L4 tabell |
| FEL = forsvarlig anlegg (ikke førstehjelp) | ✅ L3 forebygging-tabell · L6 «FEL ≠ førstehjelp» |
| FEL § 14 ≠ ulykkesrapport | ✅ L5 eksplisitt — **læring fra FEL-review** |
| § 12 distraktor ved personskade | ✅ L5, L6 |
| `fel-generelt` L4 overlap | ⚠️ **P1-9** — komplementær, ikke feil |

**Resultat: PASS**

---

### 7.2 Førstehjelp ved elulykker (L4)

| Element | Vurdering |
|---------|-----------|
| Egen sikkerhet først | ✅ |
| Frakoble / skille (ikke metall) | ✅ |
| 113 ved strømskade | ✅ *P1-3 |
| HLR etter spenning borte | ✅ |
| HLR ved manglende pust | ✅ *P1-4 |
| AED supplement | ✅ |
| Brannskade: kjøle, ikke punkter blærer | ✅ |
| Ikke drikke til bevisstløs | ✅ |
| Ikke måle offer (Måling-modul) | ✅ Sterk modulgrense |

**Resultat: PASS***

---

### 7.3 Strømskader og skadevirkning (L3)

| Element | Vurdering |
|---------|-----------|
| Strømvei hånd–hånd, hånd–fot | ✅ |
| Faktorer: spenning, tid, fukt, kontakt | ✅ |
| 50 Hz muskel «låst grep» | ✅ |
| Skadetyper: sjokk, brann, arc, fall, indre | ✅ |
| RCD utløst ≠ null skade | ✅ **Kjerneeksamen** |
| Forsinkede symptomer | ✅ |
| Statisk vs. strømgjennomgang | ⚠️ VERIFISER — intro OK |

**Resultat: PASS**

---

### 7.4 Varsling og beredskap (L5)

| Element | Vurdering |
|---------|-----------|
| Near miss vs. ulykke | ✅ |
| Intern varsling (HMS, formann) | ✅ |
| 113 vs. Arbeidstilsynet | ✅ *P1-5/P1-6 |
| Faser: akutt → varsling → oppfølging | ✅ |
| K08 dokumentasjon | ✅ |
| Beredskap: AED, skrin, rutiner | ✅ VERIFISER |
| Skjule near miss — feil | ✅ Sterk scenario |

**Resultat: PASS***

---

### 7.5 PVU og arbeidsplass-sikring (L1–L2)

| Element | Vurdering |
|---------|-----------|
| Tiltakshierarki 1–5 | ✅ Matcher Batch2 risikovurdering |
| PVU sist — ikke erstatter avspenning | ✅ |
| Vanlig hanske ≠ elektrisk vern | ✅ **Kjerneeksamen** |
| Isolerte hansker + inspeksjon | ✅ |
| 1000 V verktøy som unntak | ✅ |
| L2 avsperring, skilt, LOTO-prinsipp | ✅ *P1-7 |
| Butikk/rengjøring scenario | ✅ Realistisk |
| RCD som distraktor for fysisk sperring | ✅ L2 eksamensfelle |

**Resultat: PASS***

---

### 7.6 Duplikater mot andre moduler

| Modul | Overlapp | Vurdering |
|-------|----------|-----------|
| **Sikkerhet (P1)** | LOTO, 5 regler, risikomatrise, PVU-liste | ⚠️ **P1-7/P1-8** — modulgrense OK, quiz differensier |
| **FEL generelt** | FSE-prinsipp, § 14 distraktor | ✅ L5/L6 peker bort — **P1-9** fase-skille |
| **Måling** | «Mål offer/tavle» distraktor | ✅ L4/L6 — **bevisst** |
| **Vern** | RCD dimensjonering, «bytt vern» distraktor | ✅ L6 modulgrense — **unngått** |
| **Jording/NEK/Kretsskjema** | Ingen direkte duplikat | ✅ |

**Resultat: PASS*** (quiz-design avhengig)

---

## 8. ⚠️ [VERIFISER] — status (utvalg)

| # | Sted | Påstand | Status | Anbefaling |
|---|------|---------|--------|------------|
| V1 | Header | Førstehjelpsråd pensum | **Åpen** | Offisiell ELE3030-kilde |
| V2 | L1 | EN 60903 / EN 61482 | **Åpen** | Kun intro-nivå OK |
| V3 | L1 | To-personers ved unntaksarbeid | **Åpen** | FSE kapittel |
| V4 | L2 | Byggplass avsperring krav | **Åpen** | HMS-regelverk |
| V5 | L3 | Strømvei AC vs DC pensum | **Åpen** | |
| V6 | L3 | Statisk vs. strømgjennomgang | **Åpen** | **P1-quiz: unngå** |
| V7 | L3 | AMK-protokoll etter RCD | **Åpen** | |
| V8 | L4 | 113 vs 112 | **Åpen** | **P1-3** |
| V9 | L4 | HLR hands-only vs 30:2 | **Åpen** | **P1-4** |
| V10 | L5 | Meldeplikt Arbeidstilsynet | **Åpen** | **P1-6** |
| V11–V17 | L5 | Førstehjelpsutstyr byggplass, pensum | **Åpen** | Lukk ved v1.0.1 |

**17 markeringer totalt** — passende for førstehjelp/regelverksmodul uten tabellkilde.

---

## 9. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `personlig-verneutstyr` | 8,5 | 9,5 | 9 | **PASS** |
| L2 `arbeidsplass-sikring` | 8,0 | 9,0 | 8,5 | **PASS*** |
| L3 `stromskader` | 8,5 | 9,5 | 9 | **PASS** |
| L4 `forstehjelp-elulykker` | 8,0 | 10 | 9 | **PASS*** |
| L5 `beredskap-varsling` | 7,5 | 9,0 | 8,5 | **PASS*** |
| L6 `eksamen-feil-verneutstyr` | 9,0 | 10 | 9,5 | **PASS** |

*\*P1-funn — rettes i v1.0.1. Ingen leksjon blokkerer quiz alene.*

---

## 10. ELE3030-relevans (detalj)

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| PVU hierarki / feil hanske | 10/10 | L1, L6 — høyfrekvent |
| Arbeidsplass LOTO/adgang | 9/10 | L2 — overlapp P1 *P1-7 |
| Strømgjennomgang / RCD+person | 10/10 | L3 — klassiker |
| Førstehjelp rekkefølge | 10/10 | L4 — kjerne |
| Near miss / varsling | 9/10 | L5 — etter *P1-6 |
| Fase-skille forebygging/akutt | 10/10 | Modulheader + L6 |
| Modulgrense L6 | 10/10 | Tabell matcher pipeline |
| Phase 1 duplikatrisiko | 7,5/10 | P1-7/P1-8 |

**Gjennomsnitt ELE3030-relevans: 9,3 / 10**

---

## 11. Pedagogikk og progresjon

| Leksjon | Progresjon | Vurdering |
|---------|------------|-----------|
| L1 | PVU, hierarki | ✅ Fundament |
| L2 | Området rundt montøren | ✅ Bro til P1 FSE-dybde |
| L3 | Hvorfor L4 er streng | ✅ Årsak–virkning |
| L4 | Handlingssekvens | ✅ K05-kjerne |
| L5 | Etter akutt — system | ✅ K08-delvis |
| L6 | Integrasjon + sjekkliste | ✅ Matcher FEL/Kretsskjema L6 |

**Sprint-format:** Alle 10 seksjoner tilstede i alle 6 leksjoner — **konsistent** med pipeline.

**Lærling-språk:** Scenario-tungt, lite medisinsk jargon utover pensum — **PASS**.

**Sterkeste pedagogiske grep:** Tabell **forebygging vs. skadebegrensning** · tabell **FSE vs. førstehjelp** · **offer #2** · **RCD utløst ≠ OK**.

---

## 12. Anbefalt workflow

1. Rett **P1-1** (CONTENT_ARCHITECTURE T05 → 6 leksjoner)
2. Rett **P1-2** (Phase 1 slug-referanser)
3. Lukk **P1-3/P1-4** (113 og HLR — pensum-linje for quiz)
4. Presiser **P1-5/P1-6** (lege/AMK, Arbeidstilsynet)
5. Legg til **P1-10** (montørens rolle) i L5 v1.0.1
6. Merk **P1-7/P1-8/P1-9** i quiz-designguide
7. Lukk **VERIFISER** V1–V10
8. Kosmetikk **P2-1/P2-2**
9. Publiser **THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md** → **v1.0.1**
10. Start **QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP.md**

---

## 13. Konklusjon

| | |
|---|---|
| **P0** | **0** |
| **P1** | **10** |
| **P2** | **5** |
| **Faglig score (snitt)** | **8,3 / 10** |
| **ELE3030-relevans (snitt)** | **9,3 / 10** |
| **Pedagogisk kvalitet (snitt)** | **9,0 / 10** |
| **Quiz-klarhet** | **Ja** — med P1 parallelt i v1.0.1 |
| **Sterkeste områder** | FSE vs. førstehjelp, forebygging vs. skadebegrensning, L4 sekvens, L3 RCD+person, L6 modulgrense, offer #2 |
| **Svakeste områder** | VERIFISER-tetthet (113/HLR/meldeplikt), P1-overlapp sikkerhet/CONTENT_DRAFT, arkitektur T05 vs. 6 leksjoner |

**Anbefaling: KLAR FOR QUIZ** — 0 P0, på linje med FEL generelt/Kretsskjema/Vekselstrøm-review. P1 adresseres i **THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md** (v1.0.1) parallelt med quiz, slik at mikroleksjoner ikke dupliserer P1 `sikkerhet`-stems eller tester **feil fase** (planlegging vs. ulykke).

---

## Referanser

- [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md)
- [THEORY_FEL_GENERELT_REVIEW.md](./THEORY_FEL_GENERELT_REVIEW.md)
- [THEORY_VEKSELSTROM_REVIEW.md](./THEORY_VEKSELSTROM_REVIEW.md)
- [THEORY_KRETSSKJEMA_REVIEW.md](./THEORY_KRETSSKJEMA_REVIEW.md)
- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T05
- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md)
