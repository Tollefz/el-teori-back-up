# El-Teori — Kvalitetsreview Varme og ventilasjon (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 varme-/ventilasjons-leksjoner før quiz-produksjon og seed-import.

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
| Gjennomsnitt faglig korrekthet | **8,4 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,5 / 10** |
| Gjennomsnitt pedagogisk kvalitet | **9,1 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **10** |
| **P2 (kosmetisk)** | **5** |
| Regneeksempler kontrollert | **1 / 1** matematisk OK · **2** kvalitative modulgrense-scenarioer |
| `⚠️ [VERIFISER]`-markeringer i kilden | **26** |

### Samlet anbefaling

Teoriutkastet er **sterkt på ELE3030-kjernetemaer**: **varmeoverføring (ledning/konveksjon/stråling)**, **panelovn/varmekabel/gulvvarme**, **termostat og gulvføler**, **tilluft/avtrekk/balansert ventilasjon**, **varmegjenvinning (prinsipp)**, **inneklima**, **energiøkonomi via styring**, **symptombasert feilsøking** og **L6 modulgrense-tabell**. **VVS-dimensjonering**, **varmepumpe-COP**, **KNX/DALI** og **m³/h-beregning** er konsekvent ekskludert — i tråd med sprint-brief og montør-nivå.

**Hovedutfordring:** **26× VERIFISER** (TEK17, NEK 400-8/712/701, W/m², gulvtemp max), **arkitekturavvik** (T15 planla 5 leksjoner / 25 spørsmål vs. 6 canonical / ~40), **COMPETENCY_MAPPING** lister `varme-ventilasjon` **kun K06** (teori sier K05+K06+K08), og **quiz-overlapp** med `vekselstrom-effekt` / `installasjon` på **kWh/W/Ib-sum** — **ikke faglige blokkerere**.

**Anbefalt workflow:**

1. Rett **P1-1/P1-2** (arkitektur + kompetansemål-metadata)
2. Lukk **P1-3/P1-4** (NEK 400-8/712/701 og TEK17 — én pensum-linje for quiz)
3. Presiser **P1-5** (W/m² og effektintervaller — quiz uten eksakte tall)
4. Merk **P1-6/P1-7/P1-8** i quiz-design — differensier fra vekselstrøm/installasjon/P1
5. Lukk **VERIFISER** V1–V12 ved fagkontroll
6. Publiser **THEORY_VARME_VENTILASJON_CORRECTIONS.md** → **v1.0.1**
7. Start **QUIZ_DRAFT_VARME_VENTILASJON.md**

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **Grunnleggende termodynamikk** | Ledning, konveksjon, stråling — definisjoner |
| **NEK 400:2022** (struktur) | 400-7-712 (varmekabel), 400-7-701 (våtrom), 400-6 (verifikasjon) ⚠️ |
| **TEK17** | Ventilasjon, luftskifte, energi — oversikt ⚠️ |
| **NS-EN 13779 / 15242** | Ventilasjon i bygg — prinsipp ⚠️ relevans ELE3030 |
| **Phase 1-teori** | `effekt-energi`, `inntak-kurser`, `kabel-dimensjonering` |
| **Phase 2-teori** | `vekselstrom-effekt` (P, Ib, kWh), `belysning` (modulgrense-mønster), `maaling-feilsoking` |
| **COMPETENCY_MAPPING.md** | K06 varme-ventilasjon · K05 spredt |
| **CONTENT_ARCHITECTURE.md** T15 | Modul T15 plan vs. canonical 6 leksjoner |
| **THEORY_BELYSNING_REVIEW.md** | Modulgrense-mønster, arkitekturavvik |
| **THEORY_VEKSELSTROM_REVIEW.md** | kWh/Ib-overlapp-mønster |

### 2.2 Prioritering

| Nivå | Betydning |
|------|-----------|
| **P0** | Faglig feil eller utdatert referanse som lærer kandidaten feil svar på ELE3030 |
| **P1** | Forenkling, overlapp, uklar terminologi, scenario-logikk, arkitekturavvik — bør rettes før seed |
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
| 1 | Faglig korrekthet | **PASS*** | *P1-3 NEK 400-8 · P1-5 W/m² |
| 2 | ELE3030-relevans | **PASS** | L6 sjekkliste · montør-scenario · modulgrense |
| 3 | Kompetansemål K05/K06/K08 | **PASS*** | *P1-2 COMPETENCY_MAPPING-avvik |
| 4 | Modulgrenser | **PASS** | VVS, varmepumpe, KNX/DALI konsekvent |
| 5 | Overlapp vekselstrøm/installasjon/måling/belysning | **PASS*** | *P1-6/P1-7 quiz-risiko |
| 6 | Regneeksempler | **PASS** | 1/1 OK · bevisst kvalitativ modul |
| 7 | Praktiske montørscenarioer | **PASS** | 18 scenarioer · stue, bad, hytte, aggregat |
| 8 | Typiske eksamensfeller | **PASS** | L1–L6 tabeller + L6 integrert |

---

## 4. P0 — Må rettes før publisering

**Ingen P0 funnet.**

Kontrollert mot kjente feilmønstre og spesialfokus:

| Kjent feil / spesialfokus | Status i varme-ventilasjon |
|----------------------------|:--------------------------:|
| **Watt = alltid høy regning** | ✅ Eksplisitt avvist (L1, L6) |
| **kWh uten tid (2000 W = 2000 kWh/dag)** | ✅ Eksamensfelle (L1) |
| **Gulvvarme uten termostat/føler** | ✅ Avvist (L2, L4, L6) |
| **Varmekabel fritt klippes/skjøtes** | ✅ Avvist (L2) |
| **Frostkabel = gulvvarme** | ✅ Skilt (L2, L5) |
| **Avtrekk alene uten tilluft** | ✅ Avvist (L3) |
| **Varmegjenvinning = varmepumpe** | ✅ Skilt (L3, L6) |
| **Termostat = lavere watt** | ✅ Avvist (L4, L6) |
| **KNX/DALI som pensum** | ✅ Modulgrense konsekvent |
| **m³/h / kanaldim = elektriker** | ✅ Avvist (L3, L6) |
| **COP/SCOP varmepumpe** | ✅ Modulgrense konsekvent |
| **VVS-prosjektering** | ✅ Ekskludert i header + L3 |

### 4.1 Regneeksempler — full audit

| Sted | Beregning | Dokument | Beregnet | OK |
|------|-----------|:--------:|:--------:|:--:|
| L1 teori | 2000 W × 5 h → 10 kWh | E = P × t, 2 kW × 5 h | 10 kWh | ✅ |
| L2 scenario | 2000 W + 500 W = 2500 W | Modulgrense — peker dimensjonering | — | ✅* |
| L6 integrert | 800 W gulvvarme + vifte | Ib/vern deferred | — | ✅* |

*\*Kvalitative modulgrense-scenarioer — korrekt at **Ib ikke regnes** i denne modulen.*

**Ingen matematiske feil.** Modulen er **bevisst kvalitativ** på regning (som Verneutstyr) — **kWh-formel** vises som **forståelse**, ikke **eksamensberegning**.

### 4.2 Spesialfokus-audit (detalj)

| Tema | Vurdering i kilden | Resultat |
|------|-------------------|:--------:|
| **Panelovn** | L2 tabell, konveksjon, avstand, fast montering | ✅ **PASS*** |
| **Varmekabel** | L2 gulv + rør, skjøting, frost vs. rom | ✅ **PASS** |
| **Gulvvarme** | L2 system, L4 føler, L5 feilsøking | ✅ **PASS*** |
| **Termostat** | L2, L4 typer, hysterese, program | ✅ **PASS** |
| **Ventilasjon (generelt)** | L3 prinsipper, mekanisk/naturlig | ✅ **PASS** |
| **Avtrekk** | L3 bad/kjøkken, fukt, undertrykk | ✅ **PASS** |
| **Tilluft** | L3 oppholdsrom, luftvei | ✅ **PASS** |
| **Balansert ventilasjon** | L3 definisjon, aggregat, elektriker/VVS-rolle | ✅ **PASS** |
| **Varmegjenvinning** | L3 prinsipp, K06, ingen %-regning | ✅ **PASS*** |
| **Inneklima** | L1 oversikt, L3 temp/fukt/luftkvalitet | ✅ **PASS** |
| **Energiøkonomi** | L1, L4 senking/soner, L6 K06 | ✅ **PASS** |
| **TEK17-referanser** | Header, L1, L3, L4 — alle ⚠️ VERIFISER | ✅ **PASS*** |
| **NEK-referanser** | 400-7-712, 400-7-701, 400-8, 400-6 | ✅ **PASS*** |
| **Scope VVS** | m³/h, kanal, trykkfall ekskludert | ✅ **PASS** |
| **Scope varmepumpe** | COP/SCOP/kulde distraktor | ✅ **PASS** |
| **Scope KNX/DALI** | L4, L6 modulgrense | ✅ **PASS** |
| **Modulgrense vekselstrøm** | P, Ib, kWh deferred · L6-tabell | ✅ **PASS*** |
| **Modulgrense installasjon** | Ib/kabel deferred · sum W pekes | ✅ **PASS*** |
| **Modulgrense måling** | Isolasjon/CAT deferred | ✅ **PASS** |
| **Modulgrense belysning** | lm/lx/dimmer i L6 distraktor | ✅ **PASS** |

*\*Se P1-funn — ikke blokkerende.*

---

## 5. P1 — Bør forbedres

### P1-1 — Arkitekturavvik: T15 planla 5 leksjoner / 25 spørsmål

| | |
|---|---|
| **Sted** | Modulheader (~39) vs. [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T15 (~357–358) |
| **Problem** | T15 sier **5 leksjoner · 25 spørsmål**. Teori definerer **6 canonical leksjoner · ~40 spørsmål** med nye slugs (`varmeprinsipper`, `elektrisk-oppvarming`, osv.). |
| **Konsekvens** | Seed/quiz-planlegging kan divergere fra T15 hvis arkitektur leses uten canonical-tabell. |
| **Anbefaling** | Oppdater **CONTENT_ARCHITECTURE.md** T15 til 6 leksjoner / ~40 spørsmål. Canonical tabell i teori er **autoritativ** for sprint — samme mønster som Belysning P1-1. |

---

### P1-2 — Kompetansemål: teori K05+K06+K08 vs. COMPETENCY_MAPPING kun K06

| | |
|---|---|
| **Sted** | Modulheader (~8–14) vs. [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) (~581) |
| **Problem** | Teori mapper **K05** (montering/valg), **K06** (energi/styring) og **K08** (dokumentasjon). COMPETENCY_MAPPING lister `varme-ventilasjon` **kun under K06**. Planlagte leksjons-slugs (`varmekretser`, `termostat-sikkerhet`) **matcher ikke** canonical slugs i teori. |
| **Konsekvens** | Quiz-metadata og kompetanse-audit kan feilallokere K05/K08-tagger. |
| **Anbefaling** | Oppdater COMPETENCY_MAPPING: `varme-ventilasjon` → **K05, K06, K08 (delvis)** + canonical slugs. Én linje må være **autoritativ** før quiz. |

---

### P1-3 — NEK 400-8 og kapittelhenvisninger uspecificerte

| | |
|---|---|
| **Sted** | L1 (~69), L2 (~199), Referanser (~897–899) |
| **Problem** | **NEK 400-8 (varme/varmeanlegg)** referert **tre ganger** — i NEK 400:2022-strukturen er **varmeinstallasjoner** typisk under **400-7-712** (varmekabel) og **400-7-xxx**, ikke et eget «del 8 varme»-kapittel på samme måte som dokumentet antyder. **400-7-701/712** er mer presise, men **kapittel/punkt** mangler. |
| **Konsekvens** | Fagperson kan **mistruste** referansen; quiz med «NEK 400-8» som fasit kan feile. |
| **Anbefaling** | v1.0.1: verifiser mot **NEK 400:2022 innholdsfortegnelse** — enten **fjern 400-8** til fordel for **400-7-712 + 400-7-701**, eller presiser **eksakt del/kapittel**. Quiz: **ikke** test «400-8» uten pensumbekreftelse. |

---

### P1-4 — TEK17: ventilasjonskrav uten §-henvisning

| | |
|---|---|
| **Sted** | L3 (~330), L3 scenario (~403), Header (~18) |
| **Problem** | TEK17 nevnt for **luftskifte**, **energi** og **inneklima** — **alle** merket ⚠️ VERIFISER uten **§-referanse** (f.eks. TEK17 § 13-7 ventilasjon ⚠️). |
| **Konsekvens** | Quiz med «TEK17 krever mekanisk avtrekk bad» uten **verifisert §** kan gi **feil fasit**. |
| **Anbefaling** | Lukk VERIFISER med **gjeldende TEK17** (eller **pensum-utdrag ELE3030**) — velg **én pensum-linje**: «TEK17 stiller krav til luftskifte — elektriker kjenner **behovet for avtrekk i våtrom**» uten paragrafnummer hvis pensum ikke krever det. |

---

### P1-5 — W/m² og effektintervaller uverifisert

| | |
|---|---|
| **Sted** | L2 tabell (~218–224): panelovn 500–2000 W, gulvvarme **80–150 W/m²**, IR 500–1500 W |
| **Problem** | Intervaller er **pedagogisk plausible** og merket ⚠️, men **ikke låst** mot produsentdata/NEK 400-7-712 eller pensum. **80–150 W/m²** varierer med **såle, isolasjon, romtype**. |
| **Konsekvens** | Quiz med **eksakte tall** («typisk gulvvarme W/m²») kan gi **feil fasit**. |
| **Anbefaling** | Quiz: test **prinsipp og systemvalg**, ikke **eksakt W/m²**. v1.0.1: presiser «**typisk område — avhenger av såle/produsent**» eller bruk **ett pensum-anker** etter VERIFISER. |

---

### P1-6 — Overlapp `vekselstrom-effekt` (kWh / W vs kWh)

| | |
|---|---|
| **Sted** | L1 (~98–103, ~164) · L4 (~529) vs. [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) L3 |
| **Problem** | Vekselstrøm eier **E = P × t**, **kWh-regning** og **prosent besparelse**. Varme-ventilasjon L1 viser **2000 W × 5 h = 10 kWh** og **W vs kWh**-distraktorer — **modulgrense er deklarert**, men **narrativet overlapper** P1 `effekt-energi` og vekselstrøm L3. |
| **Konsekvens** | Quiz kan **duplisere** «hvilken formel for energi» / «2000 W i 5 timer»-stems. |
| **Anbefaling** | Varme-ventilasjon-quiz: test **varmeoverføring, termostat, ventilasjon, inneklima, feilsøking** · Vekselstrøm-quiz: test **kWh-regning**. Unngå identisk «10 kWh»-stem med **samme tall** som vekselstrøm. |

---

### P1-7 — Overlapp installasjon/vekselstrøm: sum W → Ib

| | |
|---|---|
| **Sted** | L2 scenario (~275–276) · L6 integrert (~776) — «2500 W på 10 A», «800 W + vifte → Ib» |
| **Problem** | **Sum watt og Ib** hører til `vekselstrom-effekt` + `installasjon`. Teori **peker riktig**, men scenario **inviterer** til Ib-quiz i varme-modul. |
| **Konsekvens** | Feil modul-tagging: «Tåler 10 A kurs 2500 W?» → **installasjon/vekselstrøm**, ikke varme-ventilasjon. |
| **Anbefaling** | Behold som **modulgrense-eksempel** i L6 · quiz: **ikke** regn Ib i `varme-ventilasjon`-taggede spørsmål — bruk «**dimensjonering pekes til annen modul**» som eksamensstil. |

---

### P1-8 — Overlapp Phase 1 `effekt-energi` / `inntak-kurser`

| | |
|---|---|
| **Sted** | L1 (~86) · «Relatert Phase 1» (~879–885) vs. P1 intro |
| **Problem** | P1 dekker **watt, kWh, varme som last, egen kurs**. L1 **gjentar enhetsskille** W/kWh og «ovn er last» på **høyere nivå** — komplementært, men **quiz-risiko** for identiske intro-stems. |
| **Konsekvens** | Phase 2-quiz kan føles som **repetisjon** av P1 uten **varmeoverføring/ventilasjon-vinkel**. |
| **Anbefaling** | Phase 2-quiz: test **ledning vs konveksjon**, **gulvvarme vs panelovn**, **avtrekk/fukt** — **ikke** «hva er en watt» alene. |

---

### P1-9 — NS-EN 13779 / 15242 relevans uklar

| | |
|---|---|
| **Sted** | L3 (~330) |
| **Problem** | **NS-EN 13779** (ventilasjon ikke-bolig) og **15242** referert med ⚠️ «kun prinsipp» — **ELE3030-pensum** for montør **ukjent**. |
| **Konsekvens** | Over-ingeniør-referanse kan **forvirre** hvis quiz ikke bruker dem; under-spec hvis pensum **krever** dem. |
| **Anbefaling** | v1.0.1: bekreft mot pensum — **behold TEK17 + prinsipp**, **fjern eller nedton** NS-EN hvis ikke i ELE3030. |

---

### P1-10 — Gulvtemp max 27 °C og L5 feilsøksscenario

| | |
|---|---|
| **Sted** | L4 (~527) · L5 scenario (~645) |
| **Problem** | **27 °C maks gulv våtrom** er **vanlig anbefaling** (NS/ produsent ⚠️), men **ikke verifisert** i review. L5-scenario: «gulvføler max 28 °C, rom 22 °C → ingen call» — **logisk**, men **kan forvirre** hvis leser tolker «max» som **nåværende gulvtemp** i stedet for **grenseverdi**. |
| **Konsekvens** | Eksamen: «hvorfor ingen varme» — **flere gyldige årsaker** (setpunkt, romtemp over setpunkt, tidsprogram) — scenarioet er **ett av flere**. |
| **Anbefaling** | v1.0.1: presiser scenario (**rom 22 °C > setpunkt 20 °C → termostat satisfied**) · quiz: unngå **for snever** fasit på **ett teknisk detalj**. |

---

## 6. P2 — Kosmetisk

| ID | Sted | Beskrivelse |
|----|------|-------------|
| P2-1 | L2 tabell (~218) | Kolonne «Typisk effekt ⚠️» — **⚠️ uten [VERIFISER]-tekst** i tabellcelle (avviker fra konvensjon) |
| P2-2 | Moduloppsummering (~848–855) | L1 lister **K06** men ikke **K08** — korrekt per moduloppsummering, men L1 nevner inneklima (K08-lignende) uten markering |
| P2-3 | L3 eksamensfelle (~427) | «Balansert = mer avtrekk enn tilluft alltid OK» — **formulering tung**; meningen er riktig (tilfeldig ubalanse ≠ balansert) |
| P2-4 | Pipeline | Opprett **THEORY_VARME_VENTILASJON_CORRECTIONS.md** etter P1 (som øvrige moduler) |
| P2-5 | L5 (~606) | «affected kurs» — **engelsk** i ellers norsk tekst |

---

## 7. Detaljert kontroll per område

### 7.1 Varmeoverføring og energi (L1)

| Element | Vurdering |
|---------|-----------|
| Ledning / konveksjon / stråling med eksempler | ✅ |
| Gulvvarme = ledning, panelovn = konveksjon, IR = stråling | ✅ |
| W vs kWh skille | ✅ |
| E = P × t (10 kWh-eksempel) | ✅ matematisk |
| Energiøkonomi kvalitativ (setpunkt, senking, soner) | ✅ K06 |
| Varmetap + ventilasjon koblet | ✅ Bro til L3 |
| Varmepumpe modulgrense | ✅ |

**Resultat: PASS**

---

### 7.2 Panelovn, varmekabel, gulvvarme (L2)

| Element | Vurdering |
|---------|-----------|
| Panelovn konvektor — effekt, plassering, avstand | ✅ *P1-5 |
| Varmekabel gulv vs rør (frost) | ✅ |
| Gulvvarme = kabel + termostat + gulvføler + såle | ✅ |
| Våtrom sone/IP/jordfeil | ✅ *P1-3 VERIFISER |
| Skjøting kun etter produsent/NEK | ✅ K05 |
| Sum W / Ib deferred | ✅ Modulgrense |
| Varmepumpe distraktor | ✅ |

**Resultat: PASS***

---

### 7.3 Ventilasjon, tilluft, avtrekk, inneklima (L3)

| Element | Vurdering |
|---------|-----------|
| Tilluft / avtrekk definert | ✅ |
| Balansert = tilluft + avtrekk koordinert | ✅ |
| Luftvei soverom/stue → avtrekk bad/kjøkken | ✅ |
| Inneklima: temp, fukt, luftkvalitet | ✅ |
| Varmegjenvinning prinsipp (veksler) | ✅ *VERIFISER % |
| m³/h / kanal = VVS | ✅ Modulgrense |
| TEK17 krav | ✅ *P1-4 |
| CO₂-måling deferred til måling | ✅ |

**Resultat: PASS***

---

### 7.4 Termostat, styring, energiøkonomi (L4)

| Element | Vurdering |
|---------|-----------|
| Romtermostat vs gulvtermostat vs frost | ✅ |
| Gulvføler vs romføler | ✅ **Kjerne** |
| Setpunkt, hysterese, natt/bortesenkning | ✅ K06 |
| Sonestyring kvalitativ | ✅ |
| Avtrekksvifte fukt/tid | ✅ *VERIFISER |
| KNX/DALI modulgrense | ✅ |
| Varmegjenvinner «alltid på» ved aggregat | ⚠️ Forenkling — akseptabel montør-nivå |

**Resultat: PASS**

---

### 7.5 Feilsøking (L5)

| Element | Vurdering |
|---------|-----------|
| 5-stegs modell symptom → system → spenning → styring → mekanisk | ✅ |
| Panelovn: sikring, termostat, kabel | ✅ |
| Gulvvarme: føler, program, max temp | ✅ *P1-10 |
| RCD + gulvvarme → isolasjon deferred | ✅ |
| Vifte: sikring, motor, filter | ✅ |
| Varmepumpe feilsøk avvist | ✅ |
| Måling deferred | ✅ Modulgrense |
| K08 dokumentasjon | ✅ |

**Resultat: PASS**

---

### 7.6 Modulgrenser (L1–L6, spesielt L6)

| Grense | Vurdering |
|--------|-----------|
| `vekselstrom-effekt` — P, Ib, kWh, cos φ | ✅ L6-tabell + L1 peker |
| `installasjon` / `vern-selektivitet` — B16, Iz, kabel | ✅ L6-tabell |
| `kretsskjemaer-symboler` — ovn/varme | ✅ L4 peker |
| `maaling-feilsoking` — multimeter, isolasjon, CAT | ✅ L5, L6 |
| `belysning` — lm, lx, dimmer | ✅ L6 distraktor |
| VVS — m³/h, kanal, trykkfall | ✅ Konsekvent |
| Varmepumpe — COP, SCOP, kulde | ✅ Konsekvent |
| KNX / DALI / Modbus | ✅ Utenfor pensum |

**Resultat: PASS** — **sterkeste modulgrep** sammen med L3 ventilasjon og L6.

---

## 8. Duplikatkontroll

| Sjekk | Resultat | Merknad |
|-------|:--------:|---------|
| Phase 1 `effekt-energi` | **Delvis** | W/kWh intro — P2 eier varmeoverføring/system |
| Phase 1 `inntak-kurser` | **Komplementær** | P1 kurser · P2 panelovn/gulvvarme/vifte |
| `vekselstrom-effekt` kWh/E=P×t | **Overlapp** | **P1-6** — peker riktig |
| `vekselstrom-effekt` Ib-sum | **Overlapp** | **P1-7** — peker riktig |
| `installasjon` / vern | **Unngått*** | Sum W som modulgrense-eksempel |
| `maaling-feilsoking` | **Unngått** | Isolasjon/CAT deferred konsekvent |
| `belysning` | **Unngått** | L6 lux/dimmer distraktor |
| CONTENT_ARCHITECTURE T15 5/25 | **Avvik** | **P1-1** |
| COMPETENCY_MAPPING slugs | **Avvik** | **P1-2** |

---

## 9. ⚠️ [VERIFISER] — status (utvalg)

| # | Sted | Påstand | Status | Anbefaling |
|---|------|---------|--------|------------|
| V1 | Header | TEK17 ventilasjon/energi | **Åpen** | **P1-4** |
| V2 | L1 | NEK 400-8 varme | **Åpen** | **P1-3** — verifiser eksistens |
| V3 | L2 | NEK 400-7-712 varmekabel | **Åpen** | Kritisk for K05-quiz |
| V4 | L2 | NEK 400-7-701 våtrom soner/IP | **Åpen** | **P1-3** |
| V5 | L2 | 80–150 W/m² gulvvarme | **Åpen** | **P1-5** |
| V6 | L2 | Panelovn avstand brennbart | **Åpen** | Brannsikkerhet — pensumlinje |
| V7 | L3 | TEK17 luftskifte bad | **Åpen** | **P1-4** |
| V8 | L3 | Varmegjenvinning %-tall i pensum | **Åpen** | Quiz: prinsipp, ikke % |
| V9 | L4 | Gulv max 27 °C våtrom | **Åpen** | **P1-10** |
| V10 | L4 | Avtrekksvifte fuktstyrt | **OK** | Generell praksis |
| V11 | L5 | Isolasjonsmåling RCD-gulvvarme | **Åpen** | Defer til maaling-modul |
| V12 | L6 | COP varmepumpe distraktor | **OK** | Modulgrense |

**26 markeringer totalt** — på linje med Belysning (26), passende for **norm-tung** modul **uten dyp regning**.

---

## 10. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `varmeprinsipper` | 8,5 | 9,5 | 9,0 | **PASS** |
| L2 `elektrisk-oppvarming` | 8,0 | 9,5 | 9,0 | **PASS*** |
| L3 `ventilasjon-grunnlag` | 8,0 | 9,5 | 9,0 | **PASS*** |
| L4 `styring-og-regulering` | 8,5 | 9,5 | 9,5 | **PASS** |
| L5 `feilsoking-varme-ventilasjon` | 8,5 | 9,5 | 9,0 | **PASS*** |
| L6 `eksamen-feil-varme` | 9,0 | 10 | 9,5 | **PASS** |

*\*P1-funn — rettes i v1.0.1. Ingen leksjon blokkerer quiz alene.*

**Sterkeste leksjoner:** L6 (sjekkliste + modulgrense), L4 (termostat/føler/program), L3 (tilluft/avtrekk/balansert/varmegjenvinning)  
**Svakeste leksjoner:** L2 (NEK 400-8 + W/m² uverifisert), L3 (TEK17/NS-EN uavklart)

---

## 11. ELE3030-relevans (detalj)

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| Varmeoverføring distraktor | 10/10 | L1, L6 — klassiker |
| W vs kWh uten regning | 9/10 | L1 — *P1-6 overlapp VS |
| Panelovn vs gulvvarme valg | 10/10 | L2 — **kjerne** |
| Termostat / gulvføler | 10/10 | L4 — **kjerne** |
| Tilluft / avtrekk / balansert | 10/10 | L3 |
| Varmegjenvinning prinsipp | 9/10 | L3 — *VERIFISER |
| Inneklima fukt/kondens | 9,5/10 | L1, L3 |
| Energiøkonomi via styring | 10/10 | L1, L4, L6 |
| Feilsøking symptom→årsak | 9,5/10 | L5 |
| Modulgrense L6 | 10/10 | Matcher pipeline |
| Ingen VVS/COP/KNX/m³/h | 10/10 | Modulheader |
| Montør-scenarioer | 9,5/10 | Stue, bad, hytte, aggregat, «feil påstand» |

**Gjennomsnitt ELE3030-relevans: 9,5 / 10**

---

## 12. Pedagogikk og progresjon

| Leksjon | Progresjon | Vurdering |
|---------|------------|-----------|
| L1 | Varmefysikk + energi-språk | ✅ Fundament for L2–L6 |
| L2 | Utstyr + montasje | ✅ K05-kjerne |
| L3 | Luft + inneklima | ✅ Bro varme ↔ ventilasjon |
| L4 | Styring + K06 | ✅ Praktisk energi |
| L5 | Feilsøking | ✅ Symptom→årsak |
| L6 | Integrasjon | ✅ Sjekkliste |

**Sprint-format:** Alle **10 seksjoner** tilstede i alle 6 leksjoner — **konsistent** med Belysning/Vekselstrøm/Verneutstyr-pipeline.

**Lærling-språk:** Montør-scenario-tungt, lite VVS-jargon — **PASS**. Unntak: **hysterese**, **roterende veksler** — introdusert med kontekst.

**Sterkeste pedagogiske grep:** L1 varmeoverføring-eksempler · L2 frostkabel≠gulvvarme · L3 luftvei-diagram · L4 romføler≠gulvføler · L6 modulgrense-tabell · varmepumpe/KNX konsekvent distraktor.

---

## 13. Anbefalt workflow

1. Rett **P1-1** (CONTENT_ARCHITECTURE T15 → 6 leksjoner / ~40 spørsmål)
2. Rett **P1-2** (COMPETENCY_MAPPING K05/K06/K08 + canonical slugs)
3. Lukk **P1-3/P1-4** (NEK 400-712/701 og TEK17 — pensum-linje)
4. Presiser **P1-5** (W/m² — quiz uten eksakte tall)
5. Merk **P1-6/P1-7/P1-8** i quiz-designguide
6. Avklar **P1-9** (NS-EN 13779/15242 i pensum eller fjern)
7. Presiser **P1-10** (L5 gulvvarme-scenario)
8. Kosmetikk **P2-1/P2-5**
9. Publiser **THEORY_VARME_VENTILASJON_CORRECTIONS.md** → **v1.0.1**
10. Start **QUIZ_DRAFT_VARME_VENTILASJON.md**

---

## 14. Konklusjon

| | |
|---|---|
| **P0** | **0** |
| **P1** | **10** |
| **P2** | **5** |
| **Faglig score (snitt)** | **8,4 / 10** |
| **ELE3030-relevans (snitt)** | **9,5 / 10** |
| **Pedagogisk kvalitet (snitt)** | **9,1 / 10** |
| **Quiz-klarhet** | **Ja** — med P1 parallelt i v1.0.1 |
| **Sterkeste områder** | L6 modulgrense (VVS/varmepumpe/KNX/COP), L3 ventilasjon/inneklima, L4 termostat/gulvføler, L2 utstyrssammenligning, montør-scenarioer, feilsøkingsrekkefølge L5, VVS-scope konsekvent |
| **Svakeste områder** | NEK 400-8 usikker referanse, TEK17 uten §, 26× VERIFISER, COMPETENCY_MAPPING-avvik, W/m²-tabell uverifisert, overlap vekselstrøm/installasjon på kWh/Ib, arkitektur T15 vs. 6-leksjons sprint |

**Anbefaling: KLAR FOR QUIZ** — 0 P0, på linje med Belysning/Vekselstrøm/Verneutstyr-review. P1 adresseres i **THEORY_VARME_VENTILASJON_CORRECTIONS.md** (v1.0.1) parallelt med quiz, slik at mikroleksjoner **låser normreferanser** og **ikke dupliserer** `vekselstrom-effekt`-stems om kWh/Ib.

---

## Referanser

- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.0
- [THEORY_BELYSNING_REVIEW.md](./THEORY_BELYSNING_REVIEW.md)
- [THEORY_VEKSELSTROM_REVIEW.md](./THEORY_VEKSELSTROM_REVIEW.md)
- [THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md)
- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T15
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) — K06 varme-ventilasjon
