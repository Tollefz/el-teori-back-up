# El-Teori — Quiz-review Verneutstyr og førstehjelp (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-forklaringer)  
**Kilde:** [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP.md) v1.0.0  
**Teori:** [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1 · [THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit stemmer med teori v1.0.1, FSE (intro), førstehjelp-pensum og ELE3030-nivå |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Intern duplikat** | Unngår repetisjon av samme lærepunkt i samme modul uten ny vinkel |
| **Ekstern duplikat** | Unngår Phase 1 `sikkerhet`, `fel-generelt`, `maaling-feilsoking`, `vern-selektivitet` |
| **Scenario-realisme** | Montør-/ulykke-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer; FSE/FEL/vern/måling som bevisste feller |
| **K05 / K08** | K05 = PVU/arbeidsmetode/skadebegrensning · K08 = varsling/dokumentering/near miss |
| **Førstehjelp** | 113, frigjøring, HLR-rekkefølge, offer #2, ikke medisinsk overbehandling |
| **FSE/FEL** | Brukt som distraktor/modulgrense — ikke forvekslet med førstehjelp |
| **Spesialfokus** | 113/112/110 · HLR · offer #2 · frigjøring · strømgjennomgang · Arbeidstilsynet · PVU · arbeidsplass |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for forklaringer/seed etter evt. kosmetikk |
| **REVIEW** | Faglig hovedsakelig OK — krever omskriving/presisering før seed |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| **Totalt spørsmål** | 40 |
| **PASS** | **32 (80,0 %)** |
| **REVIEW** | **8 (20,0 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **8,5 / 10** |
| Scenario-spørsmål | 35 (87,5 %) — over 65 % krav ✅ |
| K05 + K08 | 22 + 18 = 40 ✅ |
| Fasit teknisk korrekt | 40 / 40 ✅ |
| Fasitfordeling A/B/C/D | 10 / 10 / 10 / 10 ✅ |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `personlig-verneutstyr` (7) | 7 | 0 | 0 | 9,0 |
| L2 `arbeidsplass-sikring` (7) | 7 | 0 | 0 | 8,8 |
| L3 `stromskader` (7) | 6 | 1 | 0 | 8,5 |
| L4 `forstehjelp-elulykker` (7) | 5 | 2 | 0 | 8,3 |
| L5 `beredskap-varsling` (6) | 6 | 0 | 0 | 8,7 |
| L6 `eksamen-feil-verneutstyr` (6) | 4 | 2 | 0 | 8,0 |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER** — 0 REJECT, alle fasit korrekte. **8 REVIEW** (overlap/tvetydighet) bør rettes i `QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP` v1.0.1 **parallelt** med forklaringer; **seed/import etter v1.0.1**.

Quizsettet er **sterkt på PVU-hierarki**, **arbeidsplasssikring**, **RCD+person**, **113/offer #2/HLR-rekkefølge**, **near miss**, **§ 14-distraktor**, **L6 fase-skille** og **FSE/FEL/vern/måling som distraktorer**. Hovedsvakheter: **nær Phase 1-duplikat (VF25, VF18, VF26, VF35)**, **intern repetisjon near miss (VF29/VF37)** og **VF22/VF35 frigjøring-stem**.

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 7+7+7+7+6+6 | 7+7+7+7+6+6 | ✅ |
| Scenario-andel | ≥ 65 % | 87,5 % | ✅ |
| K05 + K08 | 22 + 18 | 22 + 18 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 38 | ⚠️ |
| Ingen intern duplikat | Ja | 3 par | ⚠️ |
| Unngå P1 `sikkerhet`-dup | Ja | 4 nær overlap | ⚠️ |
| Unngå FEL-generelt-dup | Ja | Ja — kun distraktorer | ✅ |
| Unngå Måling-dup | Ja | Ja — kun distraktorer | ✅ |
| Unngå Vern-dup | Ja | Ja — kun distraktorer | ✅ |
| Realistiske scenarioer | Ja | 40 / 40 | ✅ |
| Plausible distraktorer | Ja | 39 / 40 | ✅ |
| Førstehjelp faglig korrekt | Ja | 38 / 40 | ⚠️ |
| FSE/FEL distraktor korrekt | Ja | 40 / 40 | ✅ |
| Svarfordeling balansert | 10 per bokstav | 10 / 10 / 10 / 10 | ✅ |

---

## 4. REVIEW-spørsmål (8)

### REVIEW VF22 — «Første» handling inkluderer 113 (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Frakoble/skilre er korrekt kjerne |
| **Problem** | Stem spør om **«første»** handling, men fasit **B** inkluderer **«deretter 113»**. Teori v1.0.1 sekvens: steg 2 = frigjøring, steg 3 = 113. Strict lesning: **113 er ikke «første»** |
| **ELE3030** | A/C/D er klart feil — **beste svar** i praksis |
| **Distraktorer** | A (offer #2), D (måling) — gode |
| **Flere riktige** | **Marginal** — kun ved strict «første = ett steg» |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Presiser stem til **«første kritische handling»** eller fjern «deretter 113» fra fasittekst (113 eget steg i oppfølgingsspørsmål VF25) |

---

### REVIEW VF25 — 113 recall (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — **113** ved medisinsk nød |
| **Problem** | Nær **duplikat av Phase 1 Q38** (`forstehjelp-strom`: «Ved strømgjennomgang skal du ringe: 113»). **Tynn merverdi** — samme lærepunkt uten ny vinkel |
| **ELE3030** | Høyfrekvent — allerede dekket i P1 |
| **Distraktorer** | 110, 112, Arbeidstilsynet — **gode** per teori |
| **Flere riktige** | Nei |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Integrer i **scenario** (VF22/VF28-type) eller test **112 som distraktor** i større case — ikke ren 113-recall |

---

### REVIEW VF35 — Frigjøring først (L6)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — slå av / skille offer |
| **Problem** | **Nesten identisk** med **Phase 1 Q37** («Første tiltak ved strømgjennomgang: slå av / skille») og **intern duplikat av VF22**. L6 skal teste **integrasjon/modulgrense**, ikke gjenta P1-kjerne |
| **ELE3030** | Klassisk — men **redundant** etter P1 + VF22 |
| **Distraktorer** | Hansker, måling, § 14 — **gode modulgrense-feller** |
| **Flere riktige** | Nei |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Erstatt med **fase-markør-case** (som VF38) eller scenario med **to feil i samme avsnitt** — ikke tredje «frigjøring først»-stem |

---

### REVIEW VF29 — Near miss skjul (L5)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — near miss skal rapporteres |
| **Problem** | **Intern near-duplikat av VF37** — samme mønster: formann vil skjule near miss, riktig = rapport. VF14 dekker **L2 adgang**-vinkel |
| **ELE3030** | Relevant — **repetitivt** i L5+L6 |
| **Distraktorer** | § 14, bytt vern — gode |
| **Flere riktige** | Nei |
| **K05/K08** | K08 — OK |
| **Anbefaling** | Behold **VF37** (integrert L6) eller **VF29** (L5) — **ikke begge** uten differensiering. VF29 kan vinkles mot **HMS-system/årsak** |

---

### REVIEW VF37 — Near miss integrert (L6)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — near miss + LOTO/avskjerming |
| **Problem** | **Intern duplikat av VF29** — «formann vil ikke skrive rapport» vs «det blir mellom oss». L6-integrasjon er **god**, men **VF29 bør endres** |
| **ELE3030** | Sterk integrasjon — **behold VF37** |
| **Distraktorer** | HLR, § 12 — gode irrelevante feller |
| **Flere riktige** | Nei |
| **K05/K08** | K08 — OK |
| **Anbefaling** | Behold VF37; omskriv **VF29** til annen L5-vinkel (f.eks. **skjule FSE-brudd etter faktisk skade**) |

---

### REVIEW VF18 — Helsepersonell etter støt (L3)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — 113/AMK, ikke send hjem |
| **Problem** | Nær **duplikat av Phase 1 Q39** («Person som har fått strømgjennomgang skal: alltid vurderes av helsepersonell»). Scenario-tillegg er **tynt** |
| **ELE3030** | Viktig — allerede P1 |
| **Distraktorer** | A/B/D — gode |
| **Flere riktige** | Nei |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Vink mot **RCD utløst + «jeg er fin»** (VF15 dekker delvis) — slå sammen eller **endre til fall/skade uten synlig sår** uten å repetere P1-recall |

---

### REVIEW VF26 — Ingen medisinsk diagnose (L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — 113/AMK avgjør; montør diagnostiserer ikke |
| **Problem** | **Cluster med VF18 og P1 Q39** — tre spørsmål tester «ikke send hjem / helsepersonell». VF26 legger til diagnose-linje — **marginal nytt** |
| **ELE3030** | God ELE3030-linje fra teori |
| **Distraktorer** | § 12, send hjem — gode |
| **Flere riktige** | Nei |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Behold **VF26** som L4-anker; **VF18** bør endres (se over) |

---

### REVIEW VF40 — 110 + 113 ved våken person (L6)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Delvis korrekt — 110 ved brann, kjøling, ikke punkter blærer |
| **Problem** | Scenario: person **frigjort**, **puster**, **våken** — **113/AMK** for personskade er **mindre entydig** enn ved bevisstløshet/strømgjennomgang. **110** ved brann er riktig; om **113 også skal ringes** kan debatteres uten at offer er i akutt respirasjonsstans |
| **ELE3030** | Arc kan innebære støt — **113-vurdering forsvarlig**, men **ikke like klart** som VF25 |
| **Distraktorer** | § 12, megger, RCD — gode |
| **Flere riktige** | **Marginal** — «kun kjøl og fortsett» vs «110 + vurder 113» |
| **K05/K08** | K05 — OK |
| **Anbefaling** | Presiser stem: **«mulig strømgjennomgang/arc»** eller endre til **bevisst + brannskade etter arc** med tydelig **113 ved tvil** |

---

## 5. REJECT-spørsmål (0)

Ingen spørsmål har **feil fasit** eller **ufixbar faglig feil**. Alle 40 er teknisk korrekte mot [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1.

---

## 6. Duplikatkontroll

### Phase 1 — `sikkerhet/verneutstyr`

| P1-spørsmål | Phase 2-vinkel | Status |
|-------------|----------------|:------:|
| Q33 PPE = ? | Ikke duplisert | ✅ |
| Q34 Vanlige hansker | **VF01** — scenario, avspenning/L2-kobling | ✅ |
| Q35 Inspeksjon | **VF03, VF07** — hull/testdato scenario | ✅ |
| Q36 Vernesko | **VF06** — strøm gjennom kroppen-felle | ✅ |

**Konklusjon:** P1 intro dekkes med **dybde-scenario** — ingen ren recall-duplikat unntatt tynn overlap Q34→VF01 (akseptabel).

### Phase 1 — `sikkerhet/forstehjelp-strom`

| P1-spørsmål | Phase 2-vinkel | Status |
|-------------|----------------|:------:|
| Q37 Frigjøring først | **VF22, VF35** | ⚠️ **REVIEW** (VF35) |
| Q38 Ring 113 | **VF25** | ⚠️ **REVIEW** |
| Q39 Helsepersonell | **VF18, VF26** | ⚠️ **REVIEW** |
| Q40 HLR ved manglende pust | **VF27** — kontekst (spenning borte, 113 ringt) | ✅ |

**Konklusjon:** L4/L6 bør **ikke repetere** P1 recall — VF27 er **god differensiering**; VF25/VF35/VF18 bør omskrives.

### Phase 1 — `sikkerhet/arbeid-ved-spenning`

| P1-spørsmål | Phase 2-vinkel | Status |
|-------------|----------------|:------:|
| Q25 Spenningsløst hovedregel | **VF02** — hierarki/PVU, ikke ren recall | ✅ |
| Q26 Avspenn/sikre/verifiser | **VF02** — «første tiltak» i hierarki | ✅ |
| Q28 Bryter ≠ spenningsløs | **VF11** — arbeidsplass, ikke identifikasjon | ✅ |
| LOTO steg-for-steg | **VF08–VF10** — prinsipp/adgang, ikke 5-regler | ✅ |

**Konklusjon:** Modulgrense **bevisst** — P2 tester **arbeidsområde/adgang**, ikke full FSE-prosedyre. **PASS**.

### FEL generelt

| FEL-tema | Verneutstyr-håndtering | Status |
|----------|------------------------|:------:|
| § 12 samsvar | VF08, VF12, VF31 — **distraktor** | ✅ |
| § 14 melding anlegg | VF14, VF29, VF31, VF35 — **distraktor/feil modul** | ✅ |
| FEL vs FSE | **VF36** — modulgrense meta | ✅ |
| FSE avspenning | **VF36** peker til `sikkerhet` | ✅ |

**Konklusjon:** FEL brukes **korrekt som distraktor** — ingen FEL-hovedtema-duplikat.

### Måling

| Måling-tema | Verneutstyr-håndtering | Status |
|-------------|------------------------|:------:|
| «Mål offer/tavle» ved ulykke | VF22, VF24, VF28, VF35, VF38 — **avvist** | ✅ |
| Avspenning før måling | **VF36, VF38** — fase-skille | ✅ |
| Multimeter/CAT | Ikke hovedtema | ✅ |

**Konklusjon:** **PASS** — måling kun som **feil prioritet/modul**.

### Vern

| Vern-tema | Verneutstyr-håndtering | Status |
|-----------|------------------------|:------:|
| RCD dimensjonering | VF12, VF15, VF21 — **person/skade**, ikke 30 mA-krav | ✅ |
| Bytt vern | VF14, VF29, VF40 — distraktor | ✅ |
| Iz/In | **VF38** — distraktor | ✅ |

**Konklusjon:** **PASS** — RCD testes som **skadevirkning**, ikke dimensjonering.

### Intern repetisjon (modul)

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| Near miss skjul | VF14, VF29, VF37 | ⚠️ **VF29/VF37** — tett; VF14 OK (L2) |
| Frigjøring først | VF22, VF23, VF24, VF35 | ⚠️ **VF35** redundant |
| RCD + person OK? | VF15, VF18, VF21 | ✅ Ulike vinkler (113, stopp, rapport) |
| 113 / helsepersonell | VF15, VF18, VF25, VF26 | ⚠️ **VF25/VF18** — P1-overlap |
| PVU hierarki | VF01, VF02, VF05 | ✅ Scenario + anker |
| L2 LOTO/adgang | VF08–VF11 | ✅ Progresjon |
| L6 modulgrense | VF36, VF38, VF39 | ✅ Sterk |

---

## 7. Spesialkontroll

### 113 / 112 / 110

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF15 | 113 ved RCD+person | **PASS** |
| VF25 | 113 primært medisinsk | **REVIEW** (P1-dup) |
| VF24-B | 112 som feil før HLR | **PASS** (god distraktor) |
| VF30 | 113 før Arbeidstilsynet | **PASS** |
| VF40 | 110 ved brann + 113-vurdering | **REVIEW** (marginal) |

**Konklusjon:** Pensumlinje **113 medisinsk / 112 distraktor / 110 brann** er **konsekvent** — unntak VF40.

### HLR

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF24 | HLR **ikke** før frigjøring | **PASS** |
| VF27 | HLR ved manglende pust etter 113 | **PASS** |
| VF28 | Roller: frigjøring + 113/HLR | **PASS** |
| VF37-C | HLR irrelevant distraktor | **PASS** |

**Konklusjon:** **PASS** — rekkefølge/indikasjon testet; ratio bevisst utelatt (teori U1).

### Offer #2 / frigjøring

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF22 | Ikke grip — frakoble/skilre | **REVIEW** (første vs 113) |
| VF23 | Ikke metall | **PASS** |
| VF24 | HLR etter spenning borte | **PASS** |
| VF35 | Frigjøring kollega | **REVIEW** (dup) |

**Konklusjon:** Kjerne **korrekt** — stem-presisering og dedup nødvendig.

### Strømgjennomgang

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF15 | RCD utløst ≠ null skade | **PASS** |
| VF16 | Hånd–hånd farlig | **PASS** |
| VF17 | 230 V + fukt | **PASS** |
| VF19 | Faktorer | **PASS** |
| VF20 | Fall sekundær | **PASS** |

**Konklusjon:** **PASS** — L3 dekning sterk.

### Arbeidstilsynet / varsling

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF30 | Arbeidsgiver melder — montør 113 | **PASS** |
| VF32 | Montør rolle etter L4 | **PASS** |
| VF33 | Rapportinnhold | **PASS** |
| VF31 | § 14 ≠ ulykkesrapport | **PASS** |

**Konklusjon:** **PASS**.

### PVU / arbeidsplass-sikring

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF01–VF07 | Hierarki, hansker, inspeksjon | **PASS** |
| VF08–VF14 | LOTO, adgang, near miss L2 | **PASS** |
| VF13 | PVU vs område | **PASS** |

**Konklusjon:** **PASS** — L1/L2 uten REVIEW.

### FSE/FEL som distraktorer

| ID | Vurdering | Status |
|----|-----------|:------:|
| VF08-D | § 12 ved akutt | **PASS** |
| VF12-C | § 12 vs avsperring | **PASS** |
| VF31 | § 14 feil tema | **PASS** |
| VF36 | Modul eier avspenning | **PASS** |
| VF26-D | § 12 etter støt | **PASS** |

**Konklusjon:** **PASS** — fase/modul-skille fungerer.

---

## 8. K05 / K08-tagging

| Spørsmål | Tag | Vurdering | Status |
|----------|-----|-----------|:------:|
| VF07 | K08 | Avvik defekt PVU — dokumentasjon | ✅ |
| VF14 | K08 | Near miss rapport | ✅ |
| VF21 | K08 | Stopp/rutine etter hendelse | ✅ |
| VF27 | K08 | HLR i organisatorisk kontekst | ⚠️ Grense K05 — akseptabelt |
| VF28 | K08 | Rollefordeling | ✅ |
| VF29–VF34 | K08 | L5 kjerne | ✅ |
| VF36–VF38 | K08 | Modulgrense/integrasjon | ✅ |
| Øvrige 22 | K05 | PVU/skadebegrensning | ✅ |

**Konklusjon:** **22 + 18 = 40** — tagging **korrekt** etter teori K05/K08-fordeling.

---

## 9. Per-spørsmål — kort status (40)

| ID | Status | Merknad |
|----|:------:|---------|
| VF01 | PASS | PVU scenario — P1-dypde |
| VF02 | PASS | Hierarki |
| VF03 | PASS | Inspeksjon hull |
| VF04 | PASS | 1000 V-unntak |
| VF05 | PASS | Hierarki anker |
| VF06 | PASS | Vernesko |
| VF07 | PASS | K08 avvik |
| VF08 | PASS | Butikk LOTO |
| VF09 | PASS | Eier/barn adgang |
| VF10 | PASS | Vaktmester |
| VF11 | PASS | Av ≠ sikret |
| VF12 | PASS | Fysisk avsperring |
| VF13 | PASS | PVU vs område |
| VF14 | PASS | Near miss L2 |
| VF15 | PASS | RCD+person |
| VF16 | PASS | Strømvei |
| VF17 | PASS | 230 V |
| VF18 | **REVIEW** | P1 Q39-overlap |
| VF19 | PASS | Faktorer |
| VF20 | PASS | Fall |
| VF21 | PASS | Stopp arbeid K08 |
| VF22 | **REVIEW** | «Første» vs 113 i fasit |
| VF23 | PASS | Metall |
| VF24 | PASS | HLR rekkefølge |
| VF25 | **REVIEW** | P1 Q38-overlap |
| VF26 | **REVIEW** | Cluster VF18/P1 |
| VF27 | PASS | HLR indikasjon |
| VF28 | PASS | To personer |
| VF29 | **REVIEW** | Dup VF37 |
| VF30 | PASS | Arbeidstilsynet |
| VF31 | PASS | § 14 distraktor |
| VF32 | PASS | Montør rolle |
| VF33 | PASS | Rapport |
| VF34 | PASS | Beredskap |
| VF35 | **REVIEW** | Dup P1 Q37/VF22 |
| VF36 | PASS | Modulgrense |
| VF37 | **REVIEW** | Dup VF29 |
| VF38 | PASS | Fase-skille |
| VF39 | PASS | 5-stegs sjekkliste |
| VF40 | **REVIEW** | 110+113 marginal |

---

## 10. Anbefalt workflow

1. Omskriv **VF25, VF35** — unngå P1-recall
2. Differensier **VF29** vs **VF37** — behold én near-miss «skjul»-stem
3. Presiser **VF22** stem/fasit (første = frigjøring alene)
4. Endre **VF18** eller slå med VF15 — unngå tredje «helsepersonell»-recall
5. Presiser **VF40** stem (arc/strømgjennomgang-tvil)
6. Publiser **QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP v1.0.1**
7. Start **QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md** (kan starte nå — fasit korrekt)
8. Seed etter v1.0.1 + pedagogisk review

---

## 11. Konklusjon

| | |
|---|---|
| **PASS** | **32** |
| **REVIEW** | **8** |
| **REJECT** | **0** |
| **Score** | **8,5 / 10** |
| **Status** | **KLAR FOR FORKLARINGER** |

**Seed/import:** **IMPORTERBAR ETTER REVIEW** — rett 8 stems i v1.0.1 parallelt med forklaringer.

Quizsettet er **faglig solid** (40/40 korrekt fasit), **høyt scenario-andel** (87,5 %), **balansert fasitfordeling** og **sterk modulgrense**. REVIEW-funn gjelder **overlap og marginal tvetydighet** — ikke feil læring. Spesialfokus (113, HLR, offer #2, PVU, varsling) er **dekket**. Sterkeste leksjoner: **L1, L2, L5**. Svakeste: **L6** (P1-duplikat VF35) og **L4** (VF25-recall).

---

## Referanser

- [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP.md)
- [QUIZ_REVIEW_FEL_GENERELT.md](./QUIZ_REVIEW_FEL_GENERELT.md)
- [QUIZ_REVIEW_VEKSELSTROM.md](./QUIZ_REVIEW_VEKSELSTROM.md)
- [QUIZ_REVIEW_VERN.md](./QUIZ_REVIEW_VERN.md)
- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) — Q34–Q40, Q25–Q28
- [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1
