# El-Teori — Kvalitetsreview FEL generelle bestemmelser (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 FEL generelt-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen omskriving. Ingen SQL. Ingen quiz.

---

## Resultat

| | |
|---|---|
| **P0** | **0** |
| **P1** | **11** |
| **P2** | **5** |

**Status: KLAR FOR QUIZ** — 0 P0. P1 rettes i v1.0.1 parallelt med quiz-skriving.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **8,2 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,5 / 10** |
| Gjennomsnitt forklaringskvalitet | **8,8 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **11** |
| **P2 (kosmetisk)** | **5** |
| Regneeksempler | **N/A** (modul uten beregning — bevisst) |
| `⚠️ [VERIFISER]`-markeringer i kilden | **20** |

### Samlet anbefaling

Teoriutkastet er **sterkt på ELE3030-kjernetemaer**: faglig/ukyndig, § 12/13/14-plikter, planlegging/stopp, FEL↔FSE-prinsipp, endring+kontroll og L6 modulgrense-tabell. **FEL § 12** brukes konsekvent og korrekt for kontroll/samsvar (**ikke § 9 som verifikasjon** — læring fra NEK-review). Sprint-formatet matcher NEK/Jording/Vern/Måling/Kretsskjema-pipeline. **Modulavgrensning** mot P1 `fel-forskrifter`, `nek-400-normer`, `kretsskjemaer-symboler` og `sikkerhet` er **eksplisitt og god**.

**Hovedutfordring:** **Phase 1-overlapp** (`fel-innledning`), **delvis overlapp** med NEK L3 og Kretsskjema L2 (dokumentasjon), **manglende § 9-referanse** for ansvar i L1, **terminologi** (ansvarlig leder vs. faglig ansvarlig), og **SJA feilplassert under FSE** — ikke faglige blokkerere, men quiz må teste **dybde/prosess**, ikke repetere P1-stems.

**Anbefalt workflow:**

1. Rett **P1-1** (legg til FEL § 9 i L1 ansvar/roller)
2. Rett **P1-2** (signatur § 12: «faglig ansvarlig» / «den ansvarlige for utførelsen»)
3. Rett **P1-3** (SJA = internkontroll, ikke FSE)
4. Merk **P1-4/P1-5/P1-6/P1-7** i quiz-design — differensier fra P1/NEK/Kretsskjema/sikkerhet
5. Lukk **VERIFISER**-punkter (§ 14 terskler, ukyndig unntak, signatur) ved v1.0.1
6. Publiser **THEORY_FEL_GENERELT_CORRECTIONS.md** → quiz → mikroleksjoner → seed

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **FEL** (Lovdata, gjeldende struktur) | § 1, § 9–14, kap. I–V oversikt |
| **FSE** | Arbeid ved/nær anlegg, spenningsløst prinsipp |
| **Internkontrollforskriften** | Risikovurdering, SJA, bedriftssystem |
| **El-tilsynsloven / elektroforetak** | Registrert virksomhet, faglig ansvarlig |
| **Phase 1-teori** | `fel-innledning`, `internkontroll-hms`, `risikovurdering`, `arbeid-ved-spenning` |
| **Phase 2-teori** | `nek-400-normer` L1/L3, `kretsskjemaer-symboler` L2, `maaling-feilsoking`, `sikkerhet` |
| **THEORY_NEK400_REVIEW.md** | § 9 vs § 12, § 13 vs § 12, samsvar vs. tegning |
| **THEORY_KRETSSKJEMA_REVIEW.md** | Dokumentasjonspakke, modulgrense NEK |
| **THEORY_VEKSELSTROM_REVIEW.md** | L6 sjekkliste, duplikatstrategi |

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

## 3. Kontrollområde 1–10 (oversikt)

| # | Kontrollområde | Resultat | Merknad |
|---|----------------|:--------:|---------|
| 1 | Faglig korrekthet | **PASS*** | *P1-1, P1-2, P1-3 |
| 2 | FEL-referanser | **PASS*** | *§ 12 korrekt · § 9 mangler L1 · ingen § 9-feilbruk |
| 3 | § 12, § 13, § 14 | **PASS*** | *20× VERIFISER · P1-2 signatur · P1-9 melder |
| 4 | FEL vs FSE | **PASS*** | *P1-3 SJA-plassering |
| 5 | FEL vs NEK 400 | **PASS** | Modulgrense L1/L2 eksplisitt · § 10 kort |
| 6 | Roller og ansvar | **PASS*** | *P1-1 § 9 · P1-2 terminologi · P1-11 montør/virksomhet |
| 7 | ELE3030-relevans | **PASS** | L6 mønstre, sjekkliste, modulgrense-tabell |
| 8 | Duplikater Phase 1 | **PASS*** | *P1-4 fel-innledning |
| 9 | Duplikater Phase 2 | **PASS*** | *P1-5/P1-6/P1-7 scenario |
| 10 | L6 eksamensråd | **PASS** | 5-stegs sjekkliste og eliminering faglig korrekt |

---

## 4. P0 — Må rettes før publisering

**Ingen P0 funnet.**

Kontrollert mot kjente feilmønstre fra andre Phase 2-reviews:

| Kjent feil (andre moduler) | Status i FEL generelt |
|----------------------------|:---------------------:|
| FEL § 9 brukt som «verifikasjon» | ✅ Ikke funnet — § 12 konsekvent for kontroll/samsvar |
| NEK 400-612 (utdatert) | ✅ Ikke brukt — **NEK 400-6** korrekt i L2/L5 |
| NEK 400-722 som våtrom | ✅ Ikke brukt |
| FEL § 11 feilaktig som faglig/ukyndig | ✅ Ikke funnet — § 11 ikke referert (§ 11 = dispensasjon i FEL) |
| § 13 brukt for overlevering til eier | ✅ Korrekt skille — overlevering § 12, oppbevaring § 13 |
| § 23 brukt som avspenning | ✅ L4 eksamensfelle korrekt avviser dette |

---

## 5. P1 — Bør forbedres

### P1-1 — L1 mangler FEL § 9 for ansvar og roller

| | |
|---|---|
| **Sted** | L1 hele leksjonen (~77–92, 155–160) |
| **Problem** | **Ansvar og roller** beskrives riktig i innhold, men **FEL § 9** (ansvar — hvem forskriften retter seg mot: eier, prosjekterende, utførende) **siteres ikke**. Jordingsmodulen og NEK L3 skiller eksplisitt **§ 9 = ansvar** vs **§ 12 = kontroll**. |
| **Konsekvens** | ELE3030 kan spørre «Hvilken paragraf regulerer **ansvar**?» — kandidat lærer innhold uten paragrafanker. |
| **Anbefaling** | Legg **§ 9** i L1 header og rolletabell: «Eier/bruker (§ 9) · Utførende virksomhet (§ 9) · …». Behold § 12 i L2 for dokumentasjon. |

---

### P1-2 — Signatur på samsvarserklæring: «ansvarlig leder» vs. faglig ansvarlig

| | |
|---|---|
| **Sted** | L2 (~216, 252, 276), L2 eksamensfeller |
| **Problem** | Teksten sier «**ansvarlig leder**» / «**ansvarlig** i virksomheten». FEL § 12 krever erklæring fra **den som er ansvarlig for utførelsen**. I praksis/DSB-register: **faglig ansvarlig** (elektroforetak) — ikke nødvendigvis generell «daglig leder». |
| **Konsekvens** | Eksamensalternativer bruker ofte «**faglig ansvarlig**» eller «**registrert installatør**» — terminologi kan mismatch quiz-stems. |
| **Anbefaling** | Erstatt med «**faglig ansvarlig** / den som er **ansvarlig for utførelsen** (§ 12)» · eksamensfelle: «Montøren signerer alltid» beholdes. ⚠️ [VERIFISER: DSB/Elvirksomhetsregisteret signaturkrav]. |

---

### P1-3 — SJA feilplassert under FSE (L3)

| | |
|---|---|
| **Sted** | L3 (~318, 345, 405), L3 «Hva kandidaten må kunne» (~425) |
| **Problem** | **SJA (sikker jobb analyse)** listes under «**FSE/internkontroll**». SJA er **internkontroll/HMS-praksis** (Arbeidstilsynet), **ikke** FSE-krav. FSE har egne krav (arbeidstillatelse, spenningsløst, instruks ved spenning). |
| **Konsekvens** | Kandidat kan tro SJA = FSE, eller at FSE «dekker» planlegging alene. |
| **Anbefaling** | Tre-lags-tabell L3: **FEL kap. IV** = forsvarlig planlegging · **Internkontroll/SJA** = bedriftens risiko · **FSE** = sikkerhet ved arbeid på/nær anlegg. Rett L3 linje 425 til «SJA (**internkontroll**) vs. planlegging (**FEL**)». |

---

### P1-4 — Phase 1-overlapp: `fel-innledning`

| | |
|---|---|
| **Sted** | L1–L2 vs. [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) `fel-innledning` |
| **Problem** | P1 dekker allerede: virkeområde, faglig/ukyndig, FEL↔NEK, § 12 intro, § 14 intro, samsvarserklæring. P2 repeterer **kjernepoeng** med noe dybde (roller, § 13, modulgrense). |
| **Konsekvens** | Quiz kan bli **identisk** med P1-stems («Hva er FEL?», «NEK = lov?») hvis ikke differensiert. |
| **Anbefaling** | Quiz: test **ansvarskjede, § 13/14-scenario, stopp ved manglende plan, etterpå-godkjenning** — ikke generell FEL-intro. Dokumentet har «Phase 2 vs Phase 1»-blokk — **behold**; bruk i quiz-metadata. |

---

### P1-5 — Overlapp NEK 400-modul (dokumentasjon)

| | |
|---|---|
| **Sted** | L2 vs. [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) L3 |
| **Problem** | NEK L3 og FEL L2 deler **samsvarserklæring vs. kursfortegnelse vs. internkontroll vs. målerapport**. Modulgrense-blokk i L2 er **bevisst og god**. |
| **Konsekvens** | Risiko for **doble quiz-spørsmål** om «samsvar ≠ kursfortegnelse». |
| **Anbefaling** | FEL-quiz: fokus **§ 12/13/14-plikt, hvem signerer, eiers oppbevaring, meldeplikt**. NEK-quiz: fokus **normhierarki § 10, skal/bør, verifikasjon NEK 400-6**. Kryssreferer, ikke dupliser stems. |

---

### P1-6 — Overlapp Kretsskjema-modul (dokumentasjonspakke)

| | |
|---|---|
| **Sted** | L2 praktisk eksempel (bad) vs. [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) L2 |
| **Problem** | Begge har **dokumentasjonspakke ved bad/endring**: enlinje, målerapport, samsvarserklæring. Kretsskjema eier **tegningstyper**; FEL eier **juridisk plikt**. |
| **Konsekvens** | Scenario **nesten parallelle** — quiz kan føles repetitiv. |
| **Anbefaling** | FEL-quiz: spør om **§ 12 ved endring**, **eier uten papir**, **internkontroll ≠ samsvar**. Kretsskjema-quiz: **hvilket dokument finner du kurs K4 på**. |

---

### P1-7 — Scenario-duplikater på tvers av Phase 2

| Scenario | FEL generelt | Annen modul | Vurdering |
|----------|--------------|-------------|-----------|
| Bad rehab + dokumentasjon | L2 (~245–255) | NEK L3 (~333–346) | **Overlapp** — ulik vinkel OK, quiz differensier |
| Ny kurs garasje + planlegging | L3 (~347–354) | NEK L1 (~85–94) | **Komplementær** — plan vs. dimensjonering |
| Hovedbryter = alt av | L4 (~502–512) | P1 `arbeid-ved-spenning`, Måling | **Overlapp** — FEL/FSE-prinsipp OK, quiz én modul eier prosedyre |
| Eier koblet selv / etterpå-godkjenning | L5 (~626–634), L6 (~761–771) | — | **Intern duplikat** L5≈L6 — akseptabelt (L6 integrasjon) |
| Bytte automatsikring | L4, L6 | Vern (vernfunksjon) | **Komplementær** — FEL = avspenning først |

**Anbefaling:** Behold scenarioer — de er **faglig riktige**. Quiz-design: **tag modul** per stem; unngå identisk ordlyd som NEK L3 bad-eksempel.

---

### P1-8 — «FEL krever risikovurdering» — presisering (L3)

| | |
|---|---|
| **Sted** | L3 (~328, 336, 369) |
| **Problem** | FEL kap. IV krever **forsvarlig planlegging og utførelse**. **Formell risikovurdering/SJA** er primært **internkontrollforskriften** — ikke egen FEL-paragraf med «risikovurdering» i ordlyden. |
| **Konsekvens** | Pedagogisk akseptabel for montør, men paragraf-spørsmål kan forveksle **FEL** og **internkontroll**. |
| **Anbefaling** | Formuler: «FEL krever **forsvarlig** utførelse · **internkontroll** krever **systematisk risikovurdering**». Behold ⚠️ [VERIFISER: FEL § planlegging]. |

---

### P1-9 — § 14 meldeplikt: hvem melder?

| | |
|---|---|
| **Sted** | L2 (~224–226), L2 huskeregler (~287) |
| **Problem** | Meldeplikt beskrives (**før arbeid**, unntak mindre arbeider) — **hvem** som har plikten (typisk den som etablerer/endrer anlegget / registrert virksomhet) **ikke** navngitt. |
| **Konsekvens** | Eksamen kan spørre «Hvem skal melde?» — hull i L2. |
| **Anbefaling** | Én setning: «**Utførende/registrert virksomhet** (eller prosjekterende) melder via bedriftens prosess — montør **følger** rutine.» ⚠️ [VERIFISER: FEL § 14 + DSB veiledning]. |

---

### P1-10 — K14/K15 i modulgrense — tvetydig (L5, L6)

| | |
|---|---|
| **Sted** | L5 (~614), L6 modulgrense-tabell (~737) |
| **Problem** | «**K14/K15**-dokumentasjon» / «Full verifikasjonsprotokoll **K14**» kan leses som **dokumenttype** — i prosjektet betyr K14/K15 **kompetansemål** for planlagt `feilsoking-verifikasjon`. |
| **Konsekvens** | Forvirring for redaktør/quiz-forfatter — ikke direkte ELE3030-feil. |
| **Anbefaling** | Skriv «**kompetansemål K14/K15** (modul `feilsoking-verifikasjon`)» — ikke «protokoll K14». |

---

### P1-11 — Montørens vs. virksomhetens ansvar — nyanser (L1, L4, L5)

| | |
|---|---|
| **Sted** | L1 (~90–91, 113), L5 (~612) |
| **Problem** | «Montør har **faglig plikt**» og «skal stoppe» er **pedagogisk riktig** (AML + FSE), men **juridisk hovedansvar** for FEL-oppfyllelse ligger på **registrert virksomhet** (§ 9). Lærling «begrenset ansvar» er forenklet. |
| **Konsekvens** | Eksamen kan spørre «Hvem er **primært** ansvarlig?» — svar = **virksomhet**, ikke montør alene. |
| **Anbefaling** | Presiser: «Montør **handler på vegne av** virksomheten · **stoppe** er plikt · **§ 12 signeres** av virksomhetens faglig ansvarlige.» |

---

## 6. P2 — Kosmetisk

| ID | Sted | Beskrivelse |
|----|------|-------------|
| P2-1 | L3 ~319 | Mellomrom: «( ikke industridimensionering)» → «(ikke …)» |
| P2-2 | L5 ~604 | Ekstra mellomrom: «** kontinuitet PE**» |
| P2-3 | L1 | Kilde kan lenke **THEORY_JORDING_PHASE2.md** § 9 vs § 12-tabell (parallell pedagogikk) |
| P2-4 | Pipeline | Opprett **THEORY_FEL_GENERELT_CORRECTIONS.md** etter P1 ved v1.0.1 |
| P2-5 | L2 ~278 | «alt under 10 000 kr» — god debunking; kan merkes «eksempel på myte, ikke FEL-terskel» |

---

## 7. Spesialfokus 1–7

### 7.1 FEL § 12, § 13 og § 14

| Paragraf | Bruk i dokument | Vurdering |
|----------|-----------------|-----------|
| **§ 12** | L2, L5, L6 — kontroll, samsvarserklæring, overlevering, kontroll før erklæring | ✅ **Korrekt** — konsekvent, ikke § 9-feilbruk |
| **§ 13** | L1 (~92), L2 (~220–222), L2 eksamensfeller — **eiers oppbevaring** | ✅ **Korrekt** — ikke brukt for overlevering (NEK-review P1-3 unngått) |
| **§ 14** | L2 (~224–226), L2 huskeregler — melding før arbeid, unntak | ✅ **Prinsipp korrekt** — terskler ⚠️ VERIFISER · **P1-9** hvem melder |

**§ 12 fire-punktsliste (L2):** Pedagogisk akseptabel. Punkt 2 (kontroll før erklæring) og punkt 3 (overlevering) matcher Lovdata-tekst i hovedtrekk.

**Dokumentasjon ved endring (L5):** «Ny/oppdatert § 12» — ✅ korrekt; FEL krever kontroll **etter hver endring** før bruk.

---

### 7.2 Hvem signerer samsvarserklæring?

| Påstand i kilden | Vurdering |
|------------------|-----------|
| «Signert av **ansvarlig** i virksomheten» (L2 eksempel) | ⚠️ **P1-2** — presiser **faglig ansvarlig** |
| «Ofte **ansvarlig leder** — montør dokumenterer grunnlag» (L2 eksamensfelle) | ⚠️ **P1-2** — «ansvarlig leder» upresist |
| «Montøren signerer alltid § 12» som **feil** alternativ | ✅ **Korrekt** eksamensfelle |
| Montør leverer grunnlag, virksomhet erklærer | ✅ **Korrekt** arbeidsdeling |

**ELE3030:** Kandidat skal velge **ikke montør automatisk**, **ikke eier**, **ikke uten kontroll** — dokumentet støtter dette.

---

### 7.3 Dokumentasjon ved endringer

| Element | L5 | Vurdering |
|---------|-----|-----------|
| Plan → utfør → kontroller → dokumenter | ✅ | Rekkefølge korrekt |
| Oppdatert enlinje/kursfortegnelse | ✅ | Peeker til kretsskjema-modul |
| Måling ved kontroll | ✅ | NEK 400-6 + § 12 |
| «Etterpå-godkjenning uten inspeksjon» avvist | ✅ | L5 + L6 scenario |
| Minimum vs. full protokoll | ✅ | Modulgrense `feilsoking-verifikasjon` |

---

### 7.4 Risikovurdering vs. internkontroll

| Lag | Dokument | Vurdering |
|-----|----------|-----------|
| FEL kap. IV | L3 — planlegging, forsvarlig | ✅ |
| Internkontroll | L2, L3 — rutiner, SJA | ✅ Skilt fra samsvarserklæring |
| FSE | L3, L4 — avspenning, arbeid | ⚠️ **P1-3** SJA under FSE |

**Eksamensfelle L3:** «Internkontroll = samsvar» og «SJA dekker FEL» — ✅ **korrekte** avvisninger.

---

### 7.5 FEL vs FSE

| Tema | FEL generelt | Vurdering |
|------|--------------|-----------|
| FEL = forsvarlig **anlegg** | L4 tabell | ✅ |
| FSE = **personsikkerhet** under arbeid | L4 tabell | ✅ |
| Spenningsløst = normalregel | L4, L6 | ✅ — matcher FSE-prinsipp |
| LOTO, spenningstesting | L4 — intro, peker sikkerhet | ✅ Modulgrense OK |
| «FSE bare høyspenning» avvist | L4 eksamensfelle | ✅ **Korrekt** |
| «§ 23 = avspenning» avvist | L4, L6 distraktor | ✅ **Korrekt** |

**FEL krever forsvarlig utførelse** som **indirekte** forutsetter sikker arbeidsmetode — dokumentet kobler dette **tydelig** uten å blande paragrafer.

---

### 7.6 Meldeplikt og terskler (§ 14)

| Påstand | Vurdering |
|---------|-----------|
| Melding **før** arbeid ved nytt/vesentlig endret anlegg | ✅ Prinsipp korrekt |
| Unntak for **mindre arbeider** | ✅ Korrekt — ⚠️ VERIFISER detaljer |
| «Ikke generelt under 10 000 kr» (L2 eksamensfelle) | ✅ God myte-debunking |
| Montør følger bedriftens prosess | ✅ Praktisk |
| **Hvem** har meldeplikt | ⚠️ **P1-9** — ikke spesifisert |

---

### 7.7 Montørens ansvar vs. virksomhetens ansvar

| Aktør | Plikter i dokument | Vurdering |
|-------|-------------------|-----------|
| **Registrert virksomhet** | Utførelse, dokumentasjon, samsvar, rutiner | ✅ |
| **Faglig ansvarlig / leder** | Signatur § 12 (upresist navn) | ⚠️ P1-2 |
| **Montør** | Følge tegning, melde avvik, stoppe, dokumentere grunnlag | ✅ — ⚠️ P1-11 nyanser |
| **Lærling** | Veiledning, stoppe ved fare | ✅ Pedagogisk |
| **Eier** | Drift, oppbevaring § 13, ikke ukyndig arbeid | ✅ |
| «Eier ansvar = montør fri» avvist (L6) | ✅ | Korrekt — utførende har egne plikter |

---

## 8. Detaljert FEL-referanseaudit

| Paragraf | Steder | Korrekt bruk? | Merknad |
|----------|--------|:-------------:|---------|
| **§ 1** | L1 virkeområde | ✅ | VERIFISER spenningsterskel |
| **§ 9** | — | ⚠️ | **Mangler L1** — P1-1 |
| **§ 10** | L1 kort | ✅ | Modulgrense NEK — ikke duplikat |
| **§ 11** | — | ✅ | Ikke brukt (riktig — § 11 = dispensasjon) |
| **§ 12** | L2, L5, L6 | ✅ | Kontroll, samsvar, overlevering |
| **§ 13** | L1, L2 | ✅ | Oppbevaring hos eier |
| **§ 14** | L2 | ✅* | *P1-9 hvem melder |
| **§ 20–21** | L6 modulgrense ❌ | ✅ | Peeker P1 — ikke duplisert |
| **§ 23** | L4, L6 distraktor | ✅ | Kun som **feil** alternativ for avspenning |

**Kapittelhenvisninger:**

| Kapittel | Dokument | Vurdering |
|----------|----------|-----------|
| I–II | L1 | ✅ Virkeområde, ansvar |
| III | L2 | ✅ Dokumentasjon, § 12–14 |
| IV | L3, L5 | ✅ Planlegging, utførelse |
| V | Modulgrense → P1 | ✅ Ikke duplisert |

---

## 9. L6 eksamensråd — kontroll

| Råd / element | Vurdering |
|---------------|-----------|
| **5-stegs sjekkliste** (Hvem → Hva → Plan → Doc → Modul) | ✅ Systematisk og faglig |
| **Modulgrense-tabell** | ✅ Stemmer med modulheader og Phase 2-avgrensning |
| **§ 23 distraktor** | ✅ Korrekt |
| **«Kontroll før erklæring»** | ✅ Kjerne § 12 |
| **Integrert scenario** (YouTube/bytte sikring) | ✅ Riktig svar = inspeksjon før signering |
| **«Første steg» = plan/spenningsløs/inspeksjon** | ✅ Konsistent L3–L5 |
| **Eliminer «NEK = lov»** | ✅ |
| **Peke § 21/RCD til P1** | ✅ |

**Ingen feil eksamensråd identifisert** som ville lære kandidaten systematisk feil strategi.

---

## 10. Duplikatkontroll

| Sjekk | Resultat | Merknad |
|-------|:--------:|---------|
| Phase 1 `fel-innledning` | **Overlapp** | P1-4 — quiz differensier |
| Phase 1 `internkontroll-hms` | **Komplementær** | L2/L3 FEL vs. internkontroll |
| Phase 1 `arbeid-ved-spenning` | **Overlapp** | L4 prinsipp — sikkerhet eier FSE-dybde |
| NEK L1 FEL↔NEK | **Unngått*** | L1 én setning § 10 |
| NEK L3 dokumentasjon | **Overlapp** | P1-5 — modulgrense dokumentert |
| Kretsskjema L2 dokumentasjon | **Overlapp** | P1-6 — bad-scenario |
| Måling L1/L4 spenningsløs | **Delvis** | P1-7 hovedbryter |
| Vern L4 hovedbryter | **Referanse** | Forskjellig vinkel (isolasjon vs. avspenning) |
| Vekselstrøm / Jording / Vern | **Unngått** | L6 modulgrense |

---

## 11. ⚠️ [VERIFISER] — status (utvalg)

| # | Sted | Påstand | Status | Anbefaling |
|---|------|---------|--------|------------|
| V1 | L1 | FEL § 1 spenningsterskel | **Åpen** | Bekreft Lovdata |
| V2 | L1 | DSB ukyndig unntak | **Åpen** | Veiledning elektro |
| V3 | L2 header | § 12/13/14 nummer | **Sannsynlig OK** | Lovdata-sjekk |
| V4 | L2 | Hvem signerer § 12 | **Åpen** | **P1-2** — faglig ansvarlig |
| V5 | L2 | § 14 terskler/unntak | **Åpen** | DSB meldeplikt |
| V6 | L2 | NEK 400-6 kobling målerapport | **OK** | Konsistent med NEK-review |
| V7 | L3 | FEL § planlegging | **Åpen** | Kap. IV paragraf |
| V8 | L4 | FSE vs FSE ansvarsfordeling sensor | **Åpen** | Pensumavklaring |
| V9 | L4 | FSE arbeid ved spenning vilkår | **Åpen** | FSE kapittel |
| V10 | L5 | Kontrollomfang etter endring | **Åpen** | NEK 400-6 scope |
| V11–V20 | Diverse | Elvirksomhet, FSE utgave, Lovdata | **Åpen** | Lukk ved v1.0.1 |

**20 markeringer totalt** — høyere enn Kretsskjema (12), passende for regelverksmodul uten fast tabellkilde.

---

## 12. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `fel-formal-ansvar` | 7,5 | 10 | 9 | **PASS*** |
| L2 `dokumentasjon-fel` | 8,5 | 10 | 9 | **PASS*** |
| L3 `planlegging-risikovurdering` | 7,5 | 9,5 | 8,5 | **PASS*** |
| L4 `arbeid-pa-elektriske-anlegg` | 8,5 | 10 | 9 | **PASS*** |
| L5 `endringer-kontroll` | 8,5 | 9,5 | 9 | **PASS*** |
| L6 `eksamen-feil-fel` | 9 | 10 | 9,5 | **PASS** |

*\*P1-funn — rettes i v1.0.1. Ingen leksjon blokkerer quiz alene.*

---

## 13. ELE3030-relevans (detalj)

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| Faglig/ukyndig scenario | 10/10 | L1, L6 — kjerneeksamen |
| § 12 samsvar vs. tegning | 10/10 | L2 — klassiker |
| § 13 eier oppbevaring | 9/10 | L2 — etter P1-1 § 9 styrkes L1 |
| § 14 meldeplikt | 8/10 | Prinsipp OK — P1-9 hvem |
| Planlegging / stopp | 10/10 | L3 — sterk montørvinkel |
| FEL vs FSE | 10/10 | L4 — høyfrekvent |
| Endring + etterpå-godkjenning | 10/10 | L5, L6 |
| Modulgrense L6 | 10/10 | Tabell matcher pipeline |
| Phase 1 duplikatrisiko | 7/10 | P1-4 — quiz må differensiere |

**Gjennomsnitt ELE3030-relevans: 9,5 / 10**

---

## 14. Pedagogikk og progresjon

| Leksjon | Progresjon | Vurdering |
|---------|------------|-----------|
| L1 | Ansvar, roller, faglig/ukyndig | ✅ Fundament — ⚠️ legg til § 9 |
| L2 | § 12/13/14, dokumenttyper | ✅ Sterk — modulgrense NEK/Kretsskjema |
| L3 | Plan, risiko, stopp | ✅ K05-kjerne — ⚠️ SJA/FSE |
| L4 | FEL↔FSE, spenningsløs | ✅ Bro til sikkerhetsmodul |
| L5 | Endringslivssyklus | ✅ Praktisk hverdag |
| L6 | Integrasjon + sjekkliste | ✅ Matcher Vekselstrøm/Kretsskjema L6 |

**Sprint-format:** Alle 10 seksjoner tilstede i alle 6 leksjoner — **konsistent** med pipeline.

**Lærling-språk:** Klart, scenario-tungt, lite paragraf-pugging — **PASS**.

---

## 15. Anbefalt workflow

1. Rett **P1-1** (§ 9 i L1) og **P1-2** (faglig ansvarlig signatur)
2. Rett **P1-3** (SJA ≠ FSE) i L3
3. Presiser **P1-8/P1-9/P1-11** i v1.0.1
4. Merk **P1-4/P1-5/P1-6/P1-7** i quiz-designguide
5. Rett **P1-10** (K14/K15 kompetansemål-ordlyd)
6. Lukk **VERIFISER** V3–V10 ved fagkontroll
7. Kosmetikk **P2-1/P2-2**
8. Publiser **THEORY_FEL_GENERELT_CORRECTIONS.md** → **v1.0.1**
9. Start **QUIZ_DRAFT_FEL_GENERELT.md**

---

## 16. Konklusjon

| | |
|---|---|
| **P0** | **0** |
| **P1** | **11** |
| **P2** | **5** |
| **Faglig score (snitt)** | **8,2 / 10** |
| **ELE3030-relevans (snitt)** | **9,5 / 10** |
| **Quiz-klarhet** | **Ja** — med P1 parallelt i v1.0.1 |
| **Sterkeste områder** | § 12 konsekvent, FEL↔FSE L4, L6 sjekkliste/modulgrense, endring+ kontroll L5, modulavgrensning header |
| **Svakeste områder** | Manglende § 9 L1, signaturterminologi, SJA/FSE, P1/NEK/Kretsskjema-overlapp |

**Anbefaling: KLAR FOR QUIZ** — 0 P0, på linje med Kretsskjema/Vekselstrøm-review. P1 adresseres i **THEORY_FEL_GENERELT_CORRECTIONS.md** (v1.0.1) parallelt med quiz, slik at mikroleksjoner og seed ikke dupliserer Phase 1 `fel-innledning` eller NEK/Kretsskjema dokumentasjons-stems.
