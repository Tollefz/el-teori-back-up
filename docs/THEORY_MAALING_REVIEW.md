# El-Teori — Kvalitetsreview Måling og feilsøking (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 måling/feilsøking-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen omskriving. Ingen SQL. Ingen quiz.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **7,6 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,3 / 10** |
| Gjennomsnitt forklaringskvalitet | **8,9 / 10** |
| **P0 (må rettes før publisering)** | **2** |
| **P1 (bør forbedres)** | **9** |
| **P2 (kosmetisk)** | **5** |
| Regneeksempler matematisk korrekte | **2 / 2** kontrollerte |
| `⚠️ [VERIFISER]`-markeringer i kilden | **8** |

### Samlet anbefaling

**Status: IKKE klar for publisering — 2 P0-avvik må rettes først.**

Teoriutkastet er **sterkt på ELE3030-scenarioer**, **systematisk feilsøking med målevalg**, **modulgrenser** (L6-tabell) og **FEL § 12** (korrekt brukt — ikke § 9). Sprint-formatet matcher NEK/Jording/Vern-pipeline. **Faglig hovedproblem:** **utdatert NEK 400-612** i alle leksjonsheadere (modulheader sier riktig **400-6**) og **feil spenningstolkning L–N / L–PE** i L1 — begge er høyfrekvente eksamenstema og vil lære feil hvis de publiseres uendret.

**Anbefalt workflow:**

1. Rett **P0-1** (NEK 400-612 → NEK 400-6) i alle leksjonsheadere og [VERIFISER]-henvisninger
2. Rett **P0-2** (L–N / L–PE / N–PE spenningstolkning i L1 og kryssreferanser i L6)
3. Rett **P1-1** (L1 praktisk eksempel — vern «in» vs. utløst)
4. Adresser **P1-2–P1-9** parallelt med quiz-skriving
5. Publiser **THEORY_MAALING_CORRECTIONS.md** → **v1.0.1**
6. Start **QUIZ_DRAFT_MAALING.md**

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **FEL** (Lovdata, gjeldende) | § 12 (kontroll/verifikasjon), § 23 (overlast) |
| **FSE** | Avspenning, spenningsprøver, sikker målerutine |
| **NEK 400:2022** (struktur, preview) | NEK 400-6 (verifikasjon), kap. 411, 543, 643 |
| **IEC 61010** | CAT II/III, instrumentkrav |
| **Phase 1-teori** | `maleteknikk/*`, `feilsoking-grunnleggende`, `sikker-maling` |
| **Phase 2-teori** | `nek-400-normer`, `jording-potentialutjevning`, `vern-selektivitet` (avgrensning) |
| **PHASE2_CONTENT_ARCHITECTURE** | Modul P2-04 `feilsoking-verifikasjon`, K14/K15 vs. bruker-K05 |
| **THEORY_NEK400_REVIEW.md** | Kjente P0-mønstre (400-612, § 9 vs § 12) |

### 2.2 Prioritering

| Nivå | Betydning |
|------|-----------|
| **P0** | Faglig feil eller utdatert referanse som lærer kandidaten feil svar på ELE3030 |
| **P1** | Forenkling, overlapp, uklar terminologi, scenario-logikk — bør rettes før seed |
| **P2** | Formulering, kosmetikk, pedagogisk presisjon |

### 2.3 Scoring per leksjon

| Score | Faglig korrekthet | ELE3030-relevans | Forklaringskvalitet |
|-------|-------------------|------------------|---------------------|
| 9–10 | Solid, få forbehold | Kjerneeksamenstema | Tydelig, komplett |
| 7–8 | Hovedsakelig korrekt | Høy relevans | God struktur |
| 5–6 | Vesentlige forbehold | Middels | Hull eller uklarhet |
| 1–4 | Alvorlige feil | Lav | Utilstrekkelig |

---

## 3. Kontrollområde 1–8 (oversikt)

| # | Kontrollområde | Resultat | Merknad |
|---|----------------|:--------:|---------|
| 1 | Faglig korrekthet | **FAIL*** | *P0-2 L–PE spenning (L1) |
| 2 | NEK/FEL-referanser | **FAIL*** | *P0-1 NEK 400-612; FEL § 12 ✅ |
| 3 | ELE3030-relevans | **PASS** | Scenario, «hva først?», sjekkliste L6 |
| 4 | Pedagogikk | **PASS** | Sprint-format konsistent, god progresjon L1→L6 |
| 5 | Duplikater Phase 1 | **PASS*** | *L4/L5 delvis overlapp (P1) |
| 6 | Duplikater NEK/Jording/Vern | **PASS** | Modulgrense L6 eksplisitt; Zs/ tabell unngått |
| 7 | Eksamensrelevans | **PASS** | Topp 10, distraktorer, sammensatte scenarioer |
| 8 | Scenario-kvalitet | **PASS*** | *L1 vern-logikk (P1); ellers 11+ solide scenarioer |
| 9 | Terminologi | **PASS*** | *Ib vs. målt I (P1) |

---

## 4. P0 — Må rettes før publisering

### P0-1 — NEK 400-612 er utdatert; modulheader og leksjoner er inkonsistente

**Alvorlighet:** Kritisk — samme avvik som [THEORY_NEK400_REVIEW.md](./THEORY_NEK400_REVIEW.md) P0-2.

**Fakta:** NEK 400:2022 har **NEK 400-6 Verifikasjon**. Betegnelsen **NEK 400-612** tilhører eldre IEC 60364-6-61-struktur (2010/2018). Modulheader (linje 8) sier korrekt **NEK 400-6**, men alle leksjonsheadere bruker **612**.

**Berørte steder i THEORY_MAALING_PHASE2.md:**

| Linje (ca.) | Sted | Feil | Rett |
|-------------|------|------|------|
| 33 | L1 header | NEK 400-612 | **NEK 400-6** |
| 175 | L2 header | NEK 400-612 | **NEK 400-6** |
| 311 | L3 header | NEK 400-612 | **NEK 400-6** |
| 345 | L3 [VERIFISER] | NEK 400-612 | **NEK 400-6** |
| 451 | L4 header | NEK 400-612 | **NEK 400-6** |
| 486 | L4 [VERIFISER] | NEK 400-612 | **NEK 400-6** |
| 597 | L5 header | NEK 400-612 | **NEK 400-6** |
| 744 | L6 header | NEK 400-612 | **NEK 400-6** |

**Anbefaling:** Erstatt **NEK 400-612** med **NEK 400-6** overalt. Behold **NEK 400-543** og **643** som kapittelhenvisninger, men verifiser mot 2022-struktur (P1-2). Phase 1 `maleteknikk/*` bruker også 612 — harmoniser ved v1.0.1.

**ELE3030-konsekvens:** Verifikasjon er standard eksamenstema — feil delnorm gir feil svaralternativ ved «hvilken NEK-del gjelder måling?».

---

### P0-2 — L1: Feil spenningstolkning for L–N og L–PE i TN-anlegg

**Alvorlighet:** Kritisk — lærer feil diagnosemetode.

**Sted:** L1 linje ~62–63, ~159, L6 linje ~774 (implisitt).

**Problem:** Teksten sier:

> **230 V L–N** + **≈ 0 V L–PE** kan tyde på **brudd i PE** eller feil referanse — ikke «anlegget er OK»

**Fakta (TN-C-S, normal drift):**

| Målepunkt | Normal verdi | Betydning |
|-----------|:------------:|-----------|
| **L–N** | ≈ 230 V | Fase til nøytral — OK |
| **L–PE** | ≈ **230 V** | Fase til jord — PE ≈ samme potensial som N |
| **N–PE** | ≈ **0 V** | Nøytral og jord på samme potensial |

Kombinasjonen **230 V L–N + ≈ 0 V L–PE** er **ikke** typisk bruddindikator — den er **fysisk inkonsistent** med frisk TN (med mindre PE er kortsluttet til N/L, som er egen feiltype). For **PE-brudd** er riktig feilsøking:

- **Kontinuitetsmåling** PE punkt-til-punkt (L3)
- **N–PE spenning** avviker fra ≈ 0 V ved nøytralfeil
- **Ikke** tolke L–PE ≈ 0 V som generell PE-indikator

**Berørte tekster:**

| Linje (ca.) | Problem |
|-------------|---------|
| 62–63 | Feil L–PE-tolkning |
| 128 | «Måler L–N alene» — OK, men bør presisere **N–PE** / **kontinuitet**, ikke L–PE alene |
| 774 | «Mål L–PE også» — oversimplifisert; L–PE ≈ 230 V normalt |

**Anbefaling:**

- Erstatt L1-påstand med: **Healthy TN: L–N ≈ 230 V, N–PE ≈ 0 V, L–PE ≈ 230 V**
- PE-feil: **høy R kontinuitet**, ev. **N–PE ≠ 0 V**, **ikke** «L–PE ≈ 0 V»
- Oppdater L6 topp 10 #9 til **N–PE + kontinuitet**, ikke bare «L–PE spenning»

**ELE3030-konsekvens:** Spenningsmåling i TN er **kjerneeksamen** — feil tolkning gir systematiske feilsvar på scenariooppgaver.

---

## 5. P1 — Bør forbedres

### P1-1 — L1 praktisk eksempel: vern «in» vs. utløst — logisk brudd

| | |
|---|---|
| **Sted** | L1 linje ~104–113 |
| **Problem** | Eksempel sier «Gruppevern B20 står **in**», men steg 2 måler 0 V «**forventet med utløst vern**», og steg 3 «**Slå inn vern**» — vernet er allerede inne. |
| **Konsekvens** | Kandidat lærer feil rekkefølge; scenario er internt motstridende. |
| **Anbefaling** | Enten: (A) vern **ut** fra start → 0 V forventet → reset → umiddelbart utløser, eller (B) vern **in** → 230 V ved tavle → last gir utløsning. |

---

### P1-2 — NEK 400-543 og NEK 400-643 — verifiser mot 2022-struktur

| | |
|---|---|
| **Sted** | L3 header (543), L4 header (643) |
| **Problem** | I NEK 400:2022 ligger beskyttelsesledere under **NEK 400-4-41 / kap. 411** og isolasjon under **4-41 / 643**-serien — ikke nødvendigvis som frittstående «400-543» / «400-643» i samme form. |
| **Anbefaling** | Verifiser kapittelnummer mot 2022 innholdsfortegnelse. Legg til ⚠️ [VERIFISER] i header eller bruk **NEK 400-4-41** som primærreferanse. |

---

### P1-3 — Terminologi: **Ib** brukt om **målt** belastningsstrøm

| | |
|---|---|
| **Sted** | L2 throughout (Ib vs. In), L2 linje ~182, ~206, ~250 |
| **Problem** | **Ib** = **designbelastning** (beregnet/planlagt). Strømtang gir **målt I** i drift. På ELE3030 skilles ofte Ib (dimensjonering) og faktisk strøm. |
| **Anbefaling** | Bruk «**målt I**» eller «**driftsstrøm**» ved tang, og **Ib** kun ved beregnet last (P ≈ U × I). Vern-modulen eier Ib/In/Iz-koordinering. |

---

### P1-4 — Phase 1-overlapp: L4 isolasjonsmåling

| | |
|---|---|
| **Sted** | L4 feilsøkingsprosedyre linje ~472–480 |
| **Problem** | Steg 1–6 ligner **nærmest identisk** Phase 1 `maleteknikk/isolasjonsmotstand` (avspent, elektronikk frakoblet, 500 V, L–N/L–PE/N–PE). Phase 2-vinkling (RCD/fukt/feilsøking) er **til stede**, men prosedyreblokken er **80 % duplikat**. |
| **Anbefaling** | Behold feilsøkingsvinkling og symptomtabell. Forkort prosedyre til «jf. P1 — her fokus på **tolking og eliminasjon**». Unngå at quiz blir identisk med P1 isolasjonsspørsmål. |

---

### P1-5 — Phase 1-overlapp: L5 systematisk feilsøking

| | |
|---|---|
| **Sted** | L5 linje ~616–627 vs. P1 `feilsoking-grunnleggende` |
| **Problem** | 8-stegs modell ≈ P1 7-stegs + verifikasjon. Symptomtabell og eliminasjon **overlapper** P1 kap. 7. Måleintegrasjonen (L1–L4) er **Phase 2-verdien** — men generell metode er repetert. |
| **Anbefaling** | Eksplisitt markør: «P1 ga generell metode — P2 legger til **målevalg-kolonne** (tabell linje 629–638)». Quiz bør teste **målevalg**, ikke «list opp 8 steg». |

---

### P1-6 — Modul/slug avvik mot PHASE2_CONTENT_ARCHITECTURE

| | |
|---|---|
| **Sted** | Modulheader `maaling-feilsoking` vs. arkitektur P2-04 `feilsoking-verifikasjon` |
| **Problem** | Arkitekturen planlegger **5 leksjoner** under `feilsoking-verifikasjon` (K14/K15/K20), mens dette dokumentet har **6 leksjoner** under `maaling-feilsoking` (K05). Innholdet overlapper **delvis** (L5 ≈ feilsoking-metode, verifikasjon ≈ L4/L5). |
| **Anbefaling** | Avklar i arkitektur: `maaling-feilsoking` = **målemetode/feilsøking (K05)**, `feilsoking-verifikasjon` = **dokumentasjon/tilstand (K14/K15)**. Dokumenter i moduloppsummering (linje 906) er allerede notert — **bekreft i CONTENT_ARCHITECTURE** ved neste revisjon. |

---

### P1-7 — Kompetansemål K05 vs. arkitektur K14/K15

| | |
|---|---|
| **Sted** | Modulheader linje 7 |
| **Problem** | Måling/feilsøking i læreplan knyttes ofte til **K14** (feilsøking) og **K15** (tilstand). **K05** er forsvarlig for «fagmessig utførelse / verifikasjon i installasjon», men arkitektur P2-04 bruker K14/K15. |
| **Anbefaling** | Behold K05 hvis bevisst valg — legg til sekundær tag **K14** i metadata ved seed. Quiz bør dekke **K05-utførelse**, ikke K15 tilstandsvurdering (deles med planlagt `feilsoking-verifikasjon`). |

---

### P1-8 — L3/L6: «Mål L–PE spenning» som PE-diagnose — upresist

| | |
|---|---|
| **Sted** | L3 linje ~388, L6 linje ~789, ~774 |
| **Problem** | L3 praktisk eksempel: «merkelig høy spenning L–PE» er vag (med [tolkes med forsiktighet] — bra). L6 sier «PE-kontinuitet + spenning L–PE» for «prikk»-scenario — **kontinuitet** er riktig primærmetode; L–PE spenning alene er **ikke** standard diagnose. |
| **Anbefaling** | Prioriter **kontinuitet PE** → deretter **isolasjon L–PE (megger)**. Flytt live L–PE til «observasjon, ikke konklusjon». |

---

### P1-9 — Minimum MΩ og R_PE uten tabellhenvisning

| | |
|---|---|
| **Sted** | L3 linje ~345, L4 linje ~486–488, L6 linje ~790 |
| **Problem** | **≥ 1 MΩ**, **0,5 MΩ gråsone**, **<< 1 Ω PE** brukes som illustrative tall — korrekt merket [VERIFISER], men L6 scenario «0,8 MΩ — under minimum» kan være **bestått** avhengig av testtype/anlegg ⚠️. |
| **Anbefaling** | Behold [VERIFISER]. Ved quiz: oppgi **minimum i oppgavetekst** — ikke la kandidat memorere 1 MΩ uten kontekst. |

---

## 6. P2 — Kosmetisk

| ID | Sted | Beskrivelse |
|----|------|-------------|
| P2-1 | L1 linje ~69 | Engelsk «**in series**» — bruk «**i serie**» for konsistens med resten av dokumentet |
| P2-2 | Modulheader linje 8 | Kilde lenker **THEORY_VERN** — vurder også **THEORY_JORDING** / NEK-review som avgrensningsreferanse |
| P2-3 | L5 linje ~664 | «log(n) steg» — pedagogisk OK; kan erstattes med «færre steg enn tilfeldig prøving» |
| P2-4 | Pipeline linje ~898 | «pedagogisk review» — opprett **THEORY_MAALING_CORRECTIONS.md** etter P0/P1 (som Vern/Jording) |
| P2-5 | Modul | Ingen dedikert **regneeksempel**-seksjon — L2 P=UI er tilstrekkelig for modulscope; vurder ett til i quiz |

---

## 7. Detaljert kontroll per område

### 7.1 FEL-referanser

| Paragraf | Bruk i dokument | Vurdering |
|----------|-----------------|-----------|
| **§ 12** | L1, L3, L5, L6 — kontroll/verifikasjon etter reparasjon | ✅ Korrekt (ikke § 9) |
| **§ 23** | L2 header — overlastbeskyttelse | ✅ Korrekt i kontekst overlast-feilsøking |
| **§ 9** | Ikke brukt | ✅ Ingen feilbruk (læring fra NEK-review) |
| **§ 13** | Ikke brukt | ✅ Ingen feilbruk |

---

### 7.2 NEK 400-referanser

| Referanse | Leksjon | Vurdering |
|-----------|---------|-----------|
| **NEK 400-6** | Modulheader | ✅ Korrekt |
| **NEK 400-612** | L1–L6 headers | ❌ **P0-1** — utdatert |
| **NEK 400-543** | L3 | ⚠️ **P1-2** — verifiser 2022 |
| **NEK 400-643** | L4 | ⚠️ **P1-2** — verifiser 2022 |
| **IEC 61010 (CAT)** | L1, L2 | ✅ Korrekt; detalj i P1 |

---

### 7.3 FSE og sikker målerutine

| Element | Vurdering |
|---------|-----------|
| Spenningsprøver ved avspenning | ✅ Konsekvent (L1, L3, L4, L5, L6) |
| Avspenning før megger/kontinuitet | ✅ |
| CAT II (stikk) / CAT III (tavle) | ✅ Kort referanse til P1 — ikke duplikat |
| Multimeter alene ≠ avspenning | ✅ L1, L6 topp 10 #4 |

---

### 7.4 Multimeter (L1)

| Element | Vurdering |
|---------|-----------|
| U parallelt / I serie / R avspent | ✅ |
| Strømmodul på spenning → kortslutning | ✅ |
| Inngangsimpedans / spenningsfall | ✅ |
| RMS 50 Hz | ✅ med [VERIFISER] true-RMS |
| L–N / L–PE tolkning | ❌ **P0-2** |
| Praktisk eksempel vern-logikk | ⚠️ **P1-1** |

---

### 7.5 Strømtang (L2)

| Element | Vurdering |
|---------|-----------|
| Kun én leder | ✅ |
| L+N → 0 A | ✅ |
| Overlast vs. inrush vs. kortslutning | ✅ |
| P = U × I (2300 W → 10 A) | ✅ |
| 28 A på B32 termisk | ✅ |
| Ib-terminologi | ⚠️ **P1-3** |
| Henvisning vern-modul (Iz ≥ In ≥ Ib) | ✅ kort referanse, ikke duplikat |

---

### 7.6 Kontinuitet og PE (L3)

| Element | Vurdering |
|---------|-----------|
| Kontinuitet vs. isolasjon | ✅ |
| Lav R PE vs. høy MΩ | ✅ |
| Skille multimeter vs. loop (Zs) | ✅ avgrenset mot jording-modul |
| RCD erstatter ikke PE | ✅ |
| Symptom «prikk» uten RCD | ✅ |
| Live L–PE måling | ⚠️ **P1-8** — vag, merket forsiktighet |
| Zs-dybde unngått | ✅ |

---

### 7.7 Isolasjon og feilsøking (L4)

| Element | Vurdering |
|---------|-----------|
| Megger som feilsøkingsverktøy | ✅ Phase 2-vinkel |
| L–N, L–PE, N–PE | ✅ |
| Fukt/RCD-scenario | ✅ sterkt |
| Eliminasjon med megger | ✅ |
| Overlapp P1 prosedyre | ⚠️ **P1-4** |
| 1 MΩ minimum | ⚠️ [VERIFISER] **P1-9** |

---

### 7.8 Systematisk feilsøking (L5)

| Element | Vurdering |
|---------|-----------|
| Symptom → målevalg-tabell | ✅ **kjernestyrke** |
| Eliminasjon / halvering | ✅ |
| Enlinjeskjema / vern-nivå | ✅ uten selektivitetsdybde |
| FEL § 12 etter reparasjon | ✅ |
| Næringsscenario (kontor vs. kantine) | ✅ |
| Overlapp P1 feilsoking-grunnleggende | ⚠️ **P1-5** |

---

### 7.9 Målefeil og eksamen (L6)

| Element | Vurdering |
|---------|-----------|
| Topp 10 målefeil | ✅ |
| Modulgrense-tabell | ✅ **sterk** — unngår NEK/jording/vern |
| 5-stegs sjekkliste | ✅ |
| Sammensatte scenarioer | ✅ |
| Bad/stikk etter feilmontering | ✅ ELE3030-klassisk |
| L–PE i topp 10 #9 | ⚠️ **P0-2** / **P1-8** |

---

## 8. Regneeksempler — verifikasjon

| Leksjon | Eksempel | Beregning | Resultat |
|---------|----------|-----------|:--------:|
| L2 | Ovn 2300 W | I = 2300 / 230 | **10 A** ✅ |
| L2 | Næring last | 4×2,3 kW + maskiner ≈ 30 A | **≈ 30 A** ✅ (ordre størrelse) |

**Ingen matematiske feil funnet.** Modulen har bevisst få regneeksempler — målemodul, ikke dimensjonering.

---

## 9. Duplikatkontroll

| Sjekk | Resultat |
|-------|----------|
| Phase 1 `maleinstrumenter` (CAT, instrumentvalg) | **Unngått** — kort referanse L1 |
| Phase 1 `male-spenning-strom` (grunnprosedyrer) | **Delvis** — L1 utvider feilsøking; **P0-2** må skilles fra P1 |
| Phase 1 `isolasjonsmotstand` | **Delvis overlapp** — L4 prosedyre **P1-4** |
| Phase 1 `jordingsmotstand` (målemetode) | **Unngått** — Zs kun referanse L3 |
| Phase 1 `sikker-maling` | **Komplementær** — L1/L6 repeterer spenningsprøver uten full duplikat |
| Phase 1 `feilsoking-grunnleggende` | **Delvis overlapp** — L5 **P1-5** |
| Phase 2 `nek-400-normer` | **Unngått** — ingen tabelloppslag |
| Phase 2 `jording-potentialutjevning` | **Unngått** — PE-teori kort; Zs ikke utregnet |
| Phase 2 `vern-selektivitet` | **Unngått** — In/Iz/Ib og B/C/D kun referanse L2 |
| Planlagt `feilsoking-verifikasjon` | **Delvis scope-overlapp** — **P1-6** |

---

## 10. ELE3030-relevans

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| «Hva gjør du først?»-scenarioer | 10/10 | L5-tabell + L6 sammensatt |
| Målemodus-feil som distraktor | 10/10 | L1, L6 topp 10 |
| RCD/fukt/PE «prikk» | 9/10 | L3, L4, L6 — etter P0-2/P1-8 |
| Overlast/tripping på tidspunkt | 10/10 | L2 næringsscenario |
| Verifikasjon FEL § 12 | 9/10 | Korrekt paragraf |
| Modulgrense på eksamen | 10/10 | L6-tabell unikt verdifull |
| K05-fokus | 8/10 | K14-overlapp **P1-7** |

**Gjennomsnitt ELE3030-relevans: 9,3 / 10**

---

## 11. Scenario-kvalitet

| Leksjon | Scenario | Vurdering |
|---------|----------|-----------|
| L1 | Kjøkken uten strøm, jordfeil vannkoker | ⚠️ Vern-logikk **P1-1**; ellers god eliminasjon |
| L2 | B32 næring lunsj-tripping | ✅ Sterk — tidspunkt + tang + lastberegning |
| L3 | Vaskemaskin «prikk», RCD ikke utløst | ✅ Realistisk; L–PE måling vag |
| L4 | RCD ved regn, utelys fukt | ✅ Klassisk ELE3030 |
| L5 | Kontorfløy vs. kantine, ny kabel fukt | ✅ God systematikk + megger |
| L6 | Bad stikk byttet, hårføner tripping | ✅ Eksamen-klassisk N/PE-feil |

**Antall scenarioer:** 6 hoved + 5 i L6-tabell = **11** — på nivå med Vern-modulen.

---

## 12. Terminologi

| Term | Bruk | Vurdering |
|------|------|-----------|
| **Ib** | Målt strøm (L2) | ⚠️ **P1-3** — skal være designbelastning |
| **In** | Vernmerking | ✅ |
| **Kontinuitet vs. isolasjon** | L3, L4 | ✅ konsekvent |
| **Megger / isolasjonstester** | L4 | ✅ |
| **Spenningsprøver** | FSE-rutine | ✅ ikke «spenningstester» |
| **RCD testknapp** | L3, L5, L6 | ✅ skilt fra full verifikasjon |
| **Loop / Zs** | L3 referanse | ✅ ikke utdypet |

---

## 13. ⚠️ [VERIFISER] — status per markering

| # | Sted | Påstand | Status | Anbefaling |
|---|------|---------|--------|------------|
| V1 | L1:33 | Paragrafhenvisninger NEK/FSE | **Åpen** | Følger P0-1 (400-6) |
| V2 | L1:84 | true-RMS vs. average-responding | **OK** | Behold — elektronikklast |
| V3 | L2:229 | Strømgrenser instrument | **OK** | Behold |
| V4 | L3:345 | maks R_PE NEK 400-612 | **Feil ref** | Endre til **400-6** + tabell |
| V5 | L4:451 | kap. 643 nummer | **Åpen** | P1-2 |
| V6 | L4:478 | testspenning 500 V DC | **Sannsynlig OK** | Standard LV — verifiser tabell |
| V7 | L4:486 | minimum 1 MΩ | **Sannsynlig OK** | P1-9 — oppgi i quiz |
| V8 | L6:780 | fantomspenning forenkling | **OK** | Pedagogisk akseptabelt |
| V9 | L6:790 | 0,8 MΩ under minimum | **Kontekst** | Avhengig av krav — P1-9 |

---

## 14. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `multimeter-u-i-r` | 5,5 | 9 | 8,5 | **FAIL** (P0-2, P1-1) |
| L2 `stromtang-belastning` | 8,5 | 9,5 | 9 | **PASS*** |
| L3 `kontinuitet-pe` | 8 | 9 | 9 | **PASS*** |
| L4 `isolasjon-feilsoking` | 8 | 9 | 9 | **PASS*** |
| L5 `systematisk-feilsoking` | 8,5 | 9,5 | 9,5 | **PASS*** |
| L6 `malefeil-eksamen` | 8 | 10 | 9,5 | **PASS*** |

*\*P0/P1-funn — rettes i v1.0.1. L1 blokkerer publisering til P0-2 er løst.*

---

## 15. Anbefalt workflow

1. Rett **P0-1** (612 → 400-6) — alle leksjoner + V4
2. Rett **P0-2** (L–N / N–PE / L–PE) — L1, L6 #9, L3/L6 PE-diagnose
3. Rett **P1-1** (L1 kjøkken-scenario vern-logikk)
4. Adresser **P1-3** (Ib-terminologi) i L2
5. Reduser **P1-4/P1-5** overlapp ved v1.0.1 (forkort prosedyre, marker P1-referanse)
6. Avklar **P1-6/P1-7** i CONTENT_ARCHITECTURE (K05 vs. K14, modul-slug)
7. Kosmetikk **P2-1** (in series)
8. Publiser **THEORY_MAALING_CORRECTIONS.md** → **v1.0.1**
9. Start **QUIZ_DRAFT_MAALING.md**

---

## 16. Konklusjon

| | |
|---|---|
| **P0** | **2** (NEK 400-612, L–PE spenningstolkning) |
| **P1** | **9** |
| **P2** | **5** |
| **Quiz-klarhet** | **Nei** — P0 må rettes først |
| **Sterkeste områder** | L5 symptom→målevalg, L6 modulgrense/sjekkliste, FEL § 12, scenarioer L2/L4/L5 |
| **Svakeste områder** | L1 spenningstolkning TN, NEK-delnorm inkonsistens, P1-overlapp L4/L5 |

**Anbefaling: IKKE KLAR FOR QUIZ-PRODUKSJON** før P0-1 og P0-2 er rettet og dokumentert i THEORY_MAALING_CORRECTIONS.md (v1.0.1).

**Etter P0-retting:** Forventet status **KLAR FOR QUIZ** med P1 parallelt — på linje med Vern-review (0 P0 → quiz med P1 i v1.0.1).
