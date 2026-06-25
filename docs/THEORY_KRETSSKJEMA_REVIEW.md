# El-Teori — Kvalitetsreview Kretsskjemaer og dokumentasjon (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 tegning/dokumentasjon-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen omskriving. Ingen SQL. Ingen quiz.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **8,6 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,6 / 10** |
| Gjennomsnitt forklaringskvalitet | **9,1 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **9** |
| **P2 (kosmetisk)** | **5** |
| Regneeksempler | **N/A** (modul uten beregning — bevisst) |
| `⚠️ [VERIFISER]`-markeringer i kilden | **12** |

### Samlet anbefaling

**Status: KLAR FOR QUIZ — 0 P0. P1 rettes i v1.0.1 parallelt med quiz-skriving.**

Teoriutkastet er **sterkt på ELE3030-kjernetemaer**: enlinjeskjema vs. plantegning, dokumentasjonspakke, symbolforståelse, skjemabasert feilsøking og modulgrenser (L6). **FEL § 12** brukes konsekvent og korrekt (ikke § 9). Sprint-formatet matcher NEK/Jording/Vern/Måling-pipeline. **Hovedutfordring:** bevisst **Phase 1-overlapp** (kretsskjema-grunnlag Q17–20), **avvik fra PHASE2_CONTENT_ARCHITECTURE** (6 vs. 5 leksjoner, andre slugs), og **delvis overlapp** med NEK L3 og Måling L5 — ikke faglige feil, men quiz må teste **dybde**, ikke repetere P1-stems.

**Anbefalt workflow:**

1. Avklar **P1-2** (leksjonsplan vs. CONTENT_ARCHITECTURE) ved quiz-start
2. Rett **P1-1** og **P1-7** (scenario-logikk) i v1.0.1
3. Merk **P1-3/P1-4/P1-5** i quiz-design — unngå identiske spørsmål som P1/NEK/Måling
4. Lukk **VERIFISER**-punkter ved v1.0.1 (symbolstandard, dokumentasjonsminimum)
5. Publiser **THEORY_KRETSSKJEMA_CORRECTIONS.md** → quiz → mikroleksjoner → seed

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **FEL** (Lovdata, gjeldende) | § 12 (kontroll, samsvarserklæring, dokumentasjon) |
| **NEK 400:2022** (struktur) | Dokumentasjon, verifikasjon (NEK 400-6) |
| **NEK EN 60617 / IEC 60617** | Symbolstandard (oversikt) |
| **Phase 1-teori** | `kretsskjema-grunnlag`, `serie-parallell`, `fordelingstavle` |
| **Phase 2-teori** | `nek-400-normer`, `maaling-feilsoking`, `vern-selektivitet`, `jording-potentialutjevning` (avgrensning) |
| **PHASE2_CONTENT_ARCHITECTURE** | P2-06 leksjonsplan, K05/K08, duplikatstrategi |
| **THEORY_NEK400_REVIEW.md** | FEL § 12 vs § 9, samsvar vs. kursfortegnelse |
| **THEORY_MAALING_REVIEW.md** | Skjemareferanse i feilsøking, modulgrense |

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

## 3. Kontrollområde 1–8 (oversikt)

| # | Kontrollområde | Resultat | Merknad |
|---|----------------|:--------:|---------|
| 1 | Faglig korrekthet | **PASS*** | *P1-1, P1-7 scenario-presisjon |
| 2 | FEL-referanser | **PASS** | § 12 konsekvent · ingen § 9-feilbruk |
| 3 | Dokumentasjonskrav | **PASS*** | *12× [VERIFISER] · NEK-kapittel uspecificert (P1-8) |
| 4 | IEC/NEK-symboler | **PASS*** | *NEK EN 60617 korrekt referert · ingen symboltegninger (P1-9) |
| 5 | ELE3030-relevans | **PASS** | L6 oppgavetyper, plantegning-distraktor, top 10 |
| 6 | Duplikater Phase 1 | **PASS*** | *L1/L3/L6 overlapper P1 Q17–20 (P1-3) |
| 7 | Duplikater NEK/Jording/Vern/Måling | **PASS*** | *NEK L3 + Måling L5 (P1-4, P1-5) |
| 8 | Pedagogikk + eksamensrelevans | **PASS** | L1→L6 progresjon, modulgrense-tabell L6 |

---

## 4. P0 — Må rettes før publisering

**Ingen P0 funnet.**

Kontrollert mot kjente feilmønstre fra andre Phase 2-reviews:

| Kjent feil (andre moduler) | Status i Kretsskjema |
|----------------------------|:--------------------:|
| FEL § 9 brukt som «verifikasjon» | ✅ Ikke funnet — kun § 12 |
| NEK 400-612 (utdatert) | ✅ Ikke brukt — **NEK 400-6** i L2/L5 |
| TN L–PE spenningstolkning | ✅ Ikke relevant (måling-modul) |
| NEK 400-722 som våtrom | ✅ Ikke brukt |

---

## 5. P1 — Bør forbedres

### P1-1 — L1 praktisk eksempel: vern «står ut» vs. «slå av riktig vern»

| | |
|---|---|
| **Sted** | L1 linje ~109–115 |
| **Problem** | Scenario sier «tre gruppevern står **ut**», men steg 3 sier «**Slå av** riktig vern». Vern som allerede står ut er **avspente** — montøren skal **identifisere** hvilket vern som løste ut, ikke slå av på nytt. |
| **Konsekvens** | Kandidat lærer feil rekkefølge; parallell til [THEORY_MAALING_REVIEW.md](./THEORY_MAALING_REVIEW.md) P1-1. |
| **Anbefaling** | Endre steg 3 til «**Identifiser** riktig vern/kurs (K4 / B20) — ikke nabo-kurs K5» · ev. «**Bekreft** at riktig vern står ut før arbeid». |

---

### P1-2 — Leksjonsplan avviker fra PHASE2_CONTENT_ARCHITECTURE

| | |
|---|---|
| **Sted** | Modulheader tabell vs. [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) P2-06 |
| **Problem** | Arkitektur planlegger **5 leksjoner**: `skjematyper`, `symboler-grunnlag`, `symboler-vern`, `enlinjeskjema`, `skjema-praksis`. Teori har **6 leksjoner** med andre slugs: `enlinjeskjema`, `kursfortegnelse-dokumentasjon`, `elektriske-symboler`, `styrestromsskjema`, `feilsoking-skjema`, `tegning-eksamen`. |
| **Konsekvens** | Seed/quiz/metadata kan divergere fra arkitektur; `styrestromsskjema` finnes i teori men **ikke** i arkitektur-tabellen. |
| **Anbefaling** | **Bevisst valg:** Oppdater CONTENT_ARCHITECTURE til 6-leksjonsplan (brukerens sprint) **eller** map teori-slugs til arkitektur ved seed. Dokumenter i **THEORY_KRETSSKJEMA_CORRECTIONS.md**. |

---

### P1-3 — Phase 1-overlapp: `kretsskjema-grunnlag` (Q17–20)

| | |
|---|---|
| **Sted** | L1 skjematypetabell, L3 strømvei, L6 top 10 #1, plantegning-distraktor |
| **Problem** | Phase 1 Q17–20 tester allerede: enlinjeskjema-definisjon, L–N–PE-strømvei, «kretsskjema viser elektrisk sammenheng — ikke romplassering». Phase 2 repeterer **kjernepoeng** uten alltid tydelig «P1 intro — P2 dybde»-markør. |
| **Konsekvens** | Quiz kan bli **identisk** med P1-stems hvis ikke differensiert. |
| **Anbefaling** | Behold dybde (enlinje-hierarki, kursfortegnelse, symboler). Quiz skal teste **lesing av vern/kurs**, **dokumentvalg**, **feilsøking med skjema** — ikke «hva viser kretsskjema generelt». Eksplisitt markør i L1: «P1 Q17–20 dekket intro — her leser du **hierarki og kursidentitet**». |

---

### P1-4 — Overlapp NEK 400-modul (dokumentasjon)

| | |
|---|---|
| **Sted** | L2 hele leksjonen vs. [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) L3 |
| **Problem** | NEK L3 dekker **samsvarserklæring vs. kursfortegnelse vs. internkontroll vs. målerapport** — samme skille som Kretsskjema L2. |
| **Konsekvens** | **Bevisst komplement:** NEK = **FEL/NEK-hierarki** · Kretsskjema = **tegningstyper og praktisk pakke**. Risiko: doble quiz-spørsmål om «samsvar ≠ kursfortegnelse». |
| **Anbefaling** | Kretsskjema-quiz: fokus **enlinje + kursfortegnelse + merking i tavle**. NEK-quiz: fokus **FEL § 12 vs § 10 vs internkontroll**. Kryssreferer i metadata, ikke dupliser stems. |

---

### P1-5 — Overlapp Måling-modul (feilsøking)

| | |
|---|---|
| **Sted** | L5 vs. [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) L5 |
| **Problem** | L5 RCD-scenario (RCD + flere kurser, eliminasjon, megger) overlapper Måling L5 symptom→målevalg. Kretsskjema L5 legger riktig til **skjemaførst**-modell — men **eliminasjonslogikken** er lik. |
| **Konsekvens** | Quiz må skille: Kretsskjema = **«hvilket dokument / hvilket vern»** · Måling = **«hvilket instrument / målepunkt»**. |
| **Anbefaling** | Behold integrasjon (L5 linje ~654–659). Quiz: første spørsmål = **enlinje/kursfortegnelse**, deretter **henvisning** til måling — ikke full megger-prosedyre. |

---

### P1-6 — L4: «Garageport / motor» vs. modulscope

| | |
|---|---|
| **Sted** | L4 linje ~497 |
| **Problem** | Tabell nevner «Garageport / dørklokke → motor **startimpuls**». Modulheader sier **ikke motorstyring**. |
| **Konsekvens** | ELE3030-distraktorer kan introdusere motorstarter-tema i bolig-scenario. |
| **Anbefaling** | Erstatt med «**Dørklokke / ringespole**» eller «**portåpner (symbol)** — ikke dimensjonering» · fjern «motor» fra tabelltekst. Behold kontaktor/spole som **symbolnivå** uten motor-dybde. |

---

### P1-7 — L5: RCD utløst — imprecis «gruppevern står ut»

| | |
|---|---|
| **Sted** | L5 linje ~681–682 |
| **Problem** | «RCD 1 og B12 og B16 **står ut**». Ved RCD-tripping står gruppevern ofte **inne** (håndtak på) — kursene er **spenningsløse** uten at MCB har løst ut. |
| **Konsekvens** | Kandidat kan forveksle **RCD ut** med **MCB utløst** — ulikt feilsøkingsbilde. |
| **Anbefaling** | Presiser: «**RCD 1 står ut** · B12/B16 **spenningsløse** (vern kan stå inne)» · eller «**RCD + tilhørende kurser deaktiverte**». |

---

### P1-8 — NEK 400 dokumentasjon: mangler kapittelhenvisning

| | |
|---|---|
| **Sted** | L1/L2 headers — «NEK 400 (dokumentasjon av installasjon)» uten kapittel |
| **Problem** | Dokumentasjonskrav til enlinjeskjema/kursfortegnelse ligger i NEK 400 (typisk **400-5 / 400-8** eller prosjekteringsdel) — ikke spesifisert. |
| **Anbefaling** | Legg til ⚠️ [VERIFISER: NEK 400-kapittel for teknisk dokumentasjon] i L2 · pek til NEK-modulen for **FEL/NEK-hierarki**, ikke dupliser. |

---

### P1-9 — Symboler: én leksjon vs. arkitektur to (grunnlag + vern)

| | |
|---|---|
| **Sted** | L3 samler alle symboler · arkitektur skiller `symboler-grunnlag` og `symboler-vern` |
| **Problem** | MCB/RCD-symboler (L3) var planlagt egen leksjon i arkitektur. |
| **Konsekvens** | Quiz-fordeling 7+7+7+7+6+6 vs. 4×5 — planleggingsavvik. |
| **Anbefaling** | Aksepter **6-leksjonsmodell** hvis bevisst — eller splitt L3 ved v1.0.1. Quiz kan uansett ha **flere vern-symbol-spørsmål** uten egen leksjon. |

---

## 6. P2 — Kosmetisk

| ID | Sted | Beskrivelse |
|----|------|-------------|
| P2-1 | L5 linje ~658 | Skrivefeil: «Skjema ** erstatter ikke**» — ekstra mellomrom |
| P2-2 | L6 linje ~801 | «**konkrret**» → «**konkret**» |
| P2-3 | Modulheader | Kilde kan også lenke **THEORY_JORDING_PHASE2.md** (PEN/N/PE-split i L1) |
| P2-4 | L4 linje ~563 | «styrestrøm er **valgfri dokumentasjon** alltid» — dobbel negasjon; omformuler |
| P2-5 | Pipeline | Opprett **THEORY_KRETSSKJEMA_CORRECTIONS.md** etter P1 ved v1.0.1 (som øvrige moduler) |

---

## 7. Detaljert kontroll per område

### 7.1 FEL-referanser

| Paragraf | Bruk i dokument | Vurdering |
|----------|-----------------|-----------|
| **§ 12** | L1, L2, L5, L6 — kontroll, verifikasjon, samsvarserklæring, dokumentasjon | ✅ Korrekt (læring fra NEK-review) |
| **§ 9** | Ikke brukt | ✅ Ingen feilbruk |
| **§ 10** | Ikke brukt | ✅ (NEK-modulens tema) |
| **§ 13** | Ikke brukt | ✅ |

**L2 FEL § 12 (forenklet 4-punktsliste):** Pedagogisk akseptabel for ELE3030 — presiser at **teknisk tegning** (enlinje/kursfortegnelse) følger av **NEK/god praksis** + § 12 dokumentasjonsplikt, ikke at § 12 **definerer** symboler.

---

### 7.2 Dokumentasjonskrav

| Element | Vurdering |
|---------|-----------|
| Enlinjeskjema + kursfortegnelse som par | ✅ Supplerer hverandre — korrekt |
| Samsvarserklæring ≠ teknisk tegning | ✅ Konsistent med NEK L1/L3 |
| Målerapport ved verifikasjon | ✅ FEL § 12 + NEK 400-6 |
| Merking i tavle = dokumentasjon | ✅ Sterk K05-vinkel |
| Minimum ved «mindre endring» | ⚠️ [VERIFISER] — korrekt markert |
| Internkontroll vs. FEL-dokumentasjon | ✅ L2 skiller tydelig |

---

### 7.3 IEC/NEK-symboler

| Element | Vurdering |
|---------|-----------|
| NEK EN 60617 / IEC 60617 referanse | ✅ Riktig norsk henvisning |
| L, N, PE i skjema | ✅ Konsistent med jording-modul (funksjon, ikke duplikat) |
| MCB vs. RCD symbolskille | ✅ L3, L6 |
| Nodeprikk / kryss uten kobling | ✅ Standard IEC-praksis for ELE3030 |
| Eldre tegning vs. ny standard | ✅ [VERIFISER] — god strategi |
| Ingen faktiske symboltegninger i teori | ⚠️ Quiz må inkludere **figurer** — utenfor teori-scope |
| Motor/PLS-symboler unngått | ✅ Modulgrense L3/L6 — unntak P1-6 (ord «motor») |

---

### 7.4 Enlinjeskjema (L1)

| Element | Vurdering |
|---------|-----------|
| Skille enlinje / kobling / plantegning / kursfortegnelse | ✅ **Kjerneeksamen** |
| TN-C-S hierarki inntak → RCD → gruppe | ✅ Forenklet OK |
| In / kursnavn / kabel på tegning | ✅ |
| Fysisk vs. logisk rekkefølge | ✅ Viktig presisering |
| Integrasjon vern/måling-moduler | ✅ Referanse, ikke duplikat |
| Praktisk eksempel vern-logikk | ⚠️ **P1-1** |

---

### 7.5 Kursfortegnelse og dokumentasjon (L2)

| Element | Vurdering |
|---------|-----------|
| Dokumentasjonspakke-tabell | ✅ Sterk |
| K05 + K08 mapping | ✅ |
| Overleveringsscenario (bad/forsikring) | ✅ Realistisk |
| «Samsvar alene holder» distraktor (L6) | ✅ Eksamen-klassisk |
| NEK kapittel for tegning | ⚠️ **P1-8** |

---

### 7.6 Elektriske symboler (L3)

| Element | Vurdering |
|---------|-----------|
| Serie/parallell i symboltegning | ✅ Bygger på P1 |
| Strømvei L → bryter → last → N | ✅ |
| Trappautomat eksempel | ✅ Praktisk |
| Modulgrense motor/PLS | ✅ |

---

### 7.7 Styrestrømsskjema (L4)

| Element | Vurdering |
|---------|-----------|
| Kraft vs. styre skille | ✅ **Unikt bidrag** vs. P1 |
| 230 V bryterstyring (ikke «alt 24 V») | ✅ Viktig eksamensfelle |
| Trappelys-scenario vern inne | ✅ Komplementerer Måling |
| PLS/motorstarter eksplisitt unngått | ✅ |
| Garageport/motor i tabell | ⚠️ **P1-6** |

---

### 7.8 Feilsøking med skjema (L5)

| Element | Vurdering |
|---------|-----------|
| 5-stegs skjema→måling-modell | ✅ **Kjerneintegrasjon** |
| Symptom→dokument-tabell | ✅ |
| FSE: skjema erstatter ikke avspenning | ✅ |
| RCD + flere kurser scenario | ⚠️ **P1-7** ordlyd |
| Overlapp Måling L5 | ⚠️ **P1-5** (quiz-design) |

---

### 7.9 Eksamen (L6)

| Element | Vurdering |
|---------|-----------|
| Top 10 skjemafeil | ✅ |
| 6 oppgavetyper | ✅ Matcher ELE3030 |
| 5-stegs sjekkliste | ✅ |
| Modulgrense-tabell | ✅ **Sterk** — samme mønster som Måling L6 |
| Inverterte spørsmål («hvilken er feil») | ✅ |
| Sammensatt overleveringsscenario | ✅ |

---

## 8. Duplikatkontroll

| Sjekk | Resultat |
|-------|----------|
| Phase 1 `kretsskjema-grunnlag` (Q17–20) | **Delvis overlapp** — L1/L3/L6 **P1-3** · quiz må differensiere |
| Phase 1 `serie-parallell` | **Unngått** — kort referanse L3 |
| Phase 1 `fordelingstavle` | **Komplementær** — enlinje leser tavle |
| Phase 2 `nek-400-normer` L3 dokumentasjon | **Delvis** — **P1-4** |
| Phase 2 `jording-potentialutjevning` | **Unngått** — PE-symbol kun |
| Phase 2 `vern-selektivitet` | **Unngått** — In/hierarki referanse |
| Phase 2 `maaling-feilsoking` L5 | **Delvis** — **P1-5** · komplementær rolle |
| Planlagt `feilsoking-verifikasjon` | **Svak overlapp** L2 dokumentasjon — scope K14/K15 vs. K05/K08 her |

---

## 9. ELE3030-relevans

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| Enlinje vs. plantegning | 10/10 | Kjerneeksamen — L1, L6 #1 |
| Samsvar vs. kursfortegnelse | 10/10 | L2, L6 type 6 |
| Symbolgjenkjenning MCB/RCD | 9/10 | L3 — figurer trengs i quiz |
| Dokumentvalg under tidspress | 10/10 | L6 sjekkliste |
| Skjemabasert feilsøking | 9/10 | L5 — skille fra måling i quiz |
| Modulgrense (måling/vern/jording/NEK) | 10/10 | L6-tabell |
| Ingen motor/PLS-industri | 9/10 | P1-6 ord «motor» |

**Gjennomsnitt ELE3030-relevans: 9,6 / 10**

---

## 10. Scenario-kvalitet

| Leksjon | Scenario | Vurdering |
|---------|----------|-----------|
| L1 | Kjøkken uten strøm, tre vern ut | ⚠️ **P1-1** vern-logikk |
| L2 | Nytt bad — papirer til forsikring | ✅ Sterk dokumentasjon |
| L3 | Trappelysbryter etter koblingsskjema | ✅ Nodeprikk-felle |
| L4 | Trappelys død, B16 inne | ✅ Styre vs. vern |
| L5 | RCD 1 + bad/vaskerom, kjøkken OK | ⚠️ **P1-7** ordlyd |
| L6 | Samsvar uten kursfortegnelse | ✅ Eksamen-klassisk |

**Antall scenarioer:** 6 hoved + L6 top 10 = **16** — solid for modulen.

---

## 11. ⚠️ [VERIFISER] — status per markering

| # | Sted | Påstand | Status | Anbefaling |
|---|------|---------|--------|------------|
| V1 | Modulheader | Symbolstandard Norge | **Åpen** | Bekreft NEK EN 60617 gjeldende |
| V2 | L1 header | NEK minimum dokumentasjon | **Åpen** | P1-8 — kapittel |
| V3 | L1 tabell | Kabelbetegnelse 3G2,5 | **OK** | Standard notation |
| V4 | L2 header | Minimum dokumentasjonssett | **Åpen** | FEL + NEK praksis |
| V5 | L2 tabell | Samsvar signatur/oppbevaring | **Åpen** | FEL § 12 + § 13? |
| V6 | L2 tabell | Kabel detaljnivå eksamen | **OK** | Oppgi i oppgavetekst |
| V7 | L2 brødtekst | Mindre endring vs. ny dok. | **Åpen** | Juridisk/faglig avklaring |
| V8 | L2 eksempel | Målerapport krav bad | **OK** | Kontekstavhengig |
| V9 | L3 header | Symbolavvik eldre tegninger | **OK** | Behold |
| V10 | L3 brødtekst | ELE3030 symbolavvik | **Åpen** | Ved quiz-design |
| V11 | L4 header | Styrespänning/adskillelse | **Åpen** | Presiser 230 V vs SELV |
| V12 | L6 eksempel | Sensor formulering overlevering | **OK** | Pedagogisk |

---

## 12. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `enlinjeskjema` | 8 | 10 | 9 | **PASS*** |
| L2 `kursfortegnelse-dokumentasjon` | 8,5 | 10 | 9,5 | **PASS*** |
| L3 `elektriske-symboler` | 8,5 | 9,5 | 9 | **PASS*** |
| L4 `styrestromsskjema` | 8,5 | 9,5 | 9 | **PASS*** |
| L5 `feilsoking-skjema` | 8,5 | 9,5 | 9,5 | **PASS*** |
| L6 `tegning-eksamen` | 9 | 10 | 9,5 | **PASS** |

*\*P1-funn — rettes i v1.0.1. Ingen leksjon blokkerer quiz alene.*

---

## 13. Anbefalt workflow

1. Avklar **P1-2/P1-9** leksjonsplan mot CONTENT_ARCHITECTURE
2. Rett **P1-1** (L1 kjøkken-scenario) og **P1-7** (L5 RCD ordlyd)
3. Rett **P1-6** (fjern «motor» fra L4-tabell)
4. Merk **P1-3/P1-4/P1-5** i quiz-designguide — differensier fra P1/NEK/Måling
5. Lukk **V2/V4/V7/V11** ved v1.0.1
6. Kosmetikk **P2-1/P2-2**
7. Publiser **THEORY_KRETSSKJEMA_CORRECTIONS.md** → **v1.0.1**
8. Start **QUIZ_DRAFT_KRETSSKJEMA.md**

---

## 14. Konklusjon

| | |
|---|---|
| **P0** | **0** |
| **P1** | **9** |
| **P2** | **5** |
| **Quiz-klarhet** | **Ja** — med P1 parallelt i v1.0.1 |
| **Sterkeste områder** | L2 dokumentasjonspakke, L6 oppgavetyper/modulgrense, plantegning-distraktor, FEL § 12, L4 kraft/styre |
| **Svakeste områder** | P1-overlapp kretsskjema-grunnlag, arkitekturavvik 5 vs. 6 leksjoner, L1/L5 scenario-ordlyd |

**Anbefaling: KLAR FOR QUIZ-PRODUKSJON** — 0 P0, på linje med Jording/Vern-review. P1 adresseres i **THEORY_KRETSSKJEMA_CORRECTIONS.md** (v1.0.1) parallelt med quiz, slik at mikroleksjoner og seed ikke dupliserer Phase 1 Q17–20 eller NEK/Måling-stems.
