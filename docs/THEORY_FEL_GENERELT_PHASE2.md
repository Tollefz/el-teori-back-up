# El-Teori — FEL generelle bestemmelser Phase 2

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Korreksjoner:** [THEORY_FEL_GENERELT_CORRECTIONS.md](./THEORY_FEL_GENERELT_CORRECTIONS.md) (v1.0.0 → v1.0.1)  
**Sprint:** Phase 2 — FEL generelle bestemmelser Theory Production  
**Modul:** `fel-generelt`  
**Kompetansemål:** **K05** (fagmessig utførelse — planlegge, dokumentere, risikovurdere og utføre arbeid forsvarlig) · **K08** (delvis — dokumentasjon, samsvar og ansvar i installasjonsprosessen)  
**Kilde:** [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T06 · [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) · [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) · [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) (§ 9 vs § 12) · [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) · FEL · FSE · internkontrollforskriften

**Modulavgrensning:** `fel-generelt` = **FEL som rammeverk for montørens plikter** — virkeområde, ansvar, dokumentasjon, planlegging, risikovurdering, arbeidsforhold og endringskontroll på **ELE3030-nivå**. **Ikke** detaljerte sikkerhetskrav kap. V (§ 20–38) — det eier Phase 1 `fel-forskrifter`. **Ikke** NEK 400-tabeller og normstruktur — det eier `nek-400-normer`. **Ikke** tegningstyper og enlinjeskjema — det eier `kretsskjemaer-symboler`. **Ikke** FSE-prosedyre dybde — det eier `sikkerhet`. **Ikke** måleprosedyre og feilsøkingsmetode — det eier `maaling-feilsoking` / planlagt `feilsoking-verifikasjon`.

**Scope:** Kun teori. Ingen SQL. Ingen quiz. Ingen seed.

**Forutsetninger (Phase 1):** `fel-forskrifter/fel-innledning` · `fel-forskrifter/jordfeil-rcd` · `fel-forskrifter/beskyttelse-sjokk` · `fel-forskrifter/overstrom-beskyttelse` · `sikkerhet/internkontroll-hms` · `sikkerhet/risikovurdering` · `sikkerhet/arbeid-ved-spenning` · `nek-400-normer` (intro via Phase 2 anbefales)

**Verifikasjonskonvensjon:** Påstander merket `⚠️ [VERIFISER: …]` krever kontroll mot gjeldende FEL-utgave, veiledninger fra Direktoratet for samfunnssikkerhet og beredskap (DSB) og ELE3030-pensum før publisering i app.

**Phase 2 vs. Phase 1:** Phase 1 `fel-innledning` introduserte **virkeområde, FEL ↔ NEK, faglig/ukyndig, samsvarserklæring (§ 12)** og **§ 14 intro**. Denne modulen går **dypere** i **ansvarskjede (§ 9), § 13/14-scenario, planlegging/stopp, FEL↔FSE, endring og kontroll** — **ikke** generell «Hva er FEL?» / «NEK = lov?» (P1), **ikke** «hva er RCD» (P1 `fel-forskrifter`), **ikke** FEL↔NEK-hierarki som hovedtema (`nek-400-normer` L1). **Quiz-differensiering:** P2 tester **prosess, plikt og ansvar** — P1 tester **intro og beskyttelsesteknikk**.

| # | Slug | Tittel |
|---|------|--------|
| L1 | `fel-formal-ansvar` | Formål, ansvar og roller |
| L2 | `dokumentasjon-fel` | Dokumentasjon og samsvar |
| L3 | `planlegging-risikovurdering` | Planlegging og risikovurdering |
| L4 | `arbeid-pa-elektriske-anlegg` | Arbeid på og nær elektriske anlegg |
| L5 | `endringer-kontroll` | Endringer, kontroll og ansvar |
| L6 | `eksamen-feil-fel` | Typiske eksamensoppgaver og feil |

**Leksjonsplan v1.0.1 (canonical):** Tabellen over er **autoritativ** for Phase 2-sprinten (6 leksjoner). Modulen utvider **T06** i [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) og supplerer — **ikke erstatter** — Phase 1 `fel-forskrifter`. Seed, quiz og mikroleksjoner skal følge **disse slugene**.

---

## L1 — Formål, ansvar og roller

**Modul:** `fel-generelt/fel-formal-ansvar`  
**Varighet:** 12 min  
**Regelverk:** FEL kap. I–II (virkeområde, definisjoner, ansvar) · **FEL § 9** (ansvar) · el-tilsynsloven · registrert elvirksomhet (Elvirksomhetsregisteret)

---

### Hva må kandidaten kunne?

- Forklare **FELs formål** — forsvarlige lavspenningsanlegg gjennom hele livsløpet
- Beskrive **virkeområde** (lavspenning) og hva som regnes som **elektrisk anlegg**
- Skille **faglig** og **ukyndig** arbeid med konkrete montøreksempler
- Kjenne **roller** etter **FEL § 9**: eier/bruker, prosjekterende, utførende virksomhet, tilsyn
- Referere til **§ 9** (ansvar) og skille fra **§ 12** (kontroll/samsvar — L2)
- Unngå Phase 1-nivå «FEL finnes» — fokus på **ansvar i praksis** og **eksamensscenarioer**
- Referere til **§ 10** som metode (NEK) uten å duplisere NEK-modulens hierarki-dybde

---

### Faglig teori

> **Phase 1 intro (`fel-innledning`):** Virkeområde, faglig/ukyndig, FEL ↔ NEK oversikt, § 12 intro. **Phase 2 her:** **ansvarskjede (§ 9)**, **roller i prosjekt**, **montør vs. virksomhet** — ikke repetere beskyttelseskrav kap. V og ikke «Hva er FEL?»-nivå.

**FEL i ett avsnitt:**

FEL fastsetter **minimumskrav** til at elektriske lavspenningsanlegg skal være **forsvarlige** — prosjektert, utført, endret, kontrollert og dokumentert slik at **liv, helse og materielle verdier** beskyttes. Forskriften er **bindende**; brudd kan få **tilsynsmessige og erstatningsrettslige** konsekvenser.

**Virkeområde (forenklet):**

| Tema | Innhold |
|------|---------|
| **Spenningsnivå** | Lavspenning — nominelt opp til **1000 V AC** / **1500 V DC** (FEL § 1) |
| **Hva er «anlegg»** | Fast installert utstyr + tilhørende ledninger, vern, jording, styring — **ikke** bare «tavlen» |
| **Livsløp** | Nytt, endring, vedlikehold, drift — FEL gjelder **hele tiden** |
| **Unntak** | Spesielle anlegg/landbruksunntak — sjelden ELE3030-dybde ⚠️ [VERIFISER: FEL unntak ved utdyping] |

**Faglig vs. ukyndig arbeid:**

| | **Faglig** | **Ukyndig** |
|---|------------|-------------|
| **Hvem** | **Registrert elvirksomhet** med **faglig ansvarlig** | Privatperson uten autorisasjon |
| **Typisk arbeid** | Ny kurs, endring av fast installasjon, prosjektering, verifikasjon | «Lage om» i skap uten virksomhet |
| **Unntak** | — | **Begrenset** arbeid etter FEL/veiledning (f.eks. enkle bytteoppgaver der tillatt) ⚠️ [VERIFISER: DSB veiledning om ukyndig arbeid] |

**Ansvar og roller (FEL § 9 — montørperspektiv):**

```
Eier/bruker (§ 9)     → Drift, bruk, oppbevare dokumentasjon (§ 13)
Utførende virksomhet (§ 9) → Faglig utførelse, dokumentasjon, samsvar (§ 12)
Prosjekterende (§ 9)  → Dimensjonering, valg, tegninger
Montør/lærling        → Utføre etter plan — stoppe ved avvik (på vegne av virksomhet)
Tilsyn (DSB/kommune)  → Kontroll, reaksjoner ved brudd
```

**§ 9 vs § 12 — ikke bland på eksamen:**

| | **FEL § 9** | **FEL § 12** |
|---|-------------|--------------|
| **Spørsmål** | **Hvem** er ansvarlig? | **Hva** skal gjøres ved ferdigstillelse/endring? |
| **Eksempel** | Eier vs. installatør vs. prosjekterende | Kontroll, samsvarserklæring, overlevering |
| **Utdypes** | L1 | L2 |

| Rolle | Typisk plikt på jobb |
|-------|----------------------|
| **Faglig ansvarlig (virksomhet, § 9)** | At arbeid utføres faglig; **§ 12** signeres normalt her — ikke montør som standard |
| **Montør** | Utføre etter tegning/norm på **vegne av virksomheten**, **melde avvik**, **stoppe** ved brudd |
| **Lærling** | Arbeide under **veiledning** — **plikt til å stoppe** ved fare (AML/FSE) |
| **Eier (§ 9, § 13)** | **Ikke** ukyndig arbeid; **oppbevare** samsvarserklæring og relevant dokumentasjon |

**§ 10 — kort (modulgrense mot NEK):**

Installasjon etter **NEK 400** oppfyller normalt FEL. Montøren trenger ikke memorere § 10-teksten — men må forstå: **avvik fra NEK krever dokumentert tilsvarende sikkerhet**. Detaljert hierarki → `nek-400-normer` L1.

**Integrasjon med andre moduler (referanse, ikke duplikat):**

| Spørsmål | I denne modulen | Utdypes i |
|----------|-----------------|-----------|
| «Hvem kan utføre jobben?» | Faglig/ukyndig, virksomhet | L1 |
| «Hva er sjokkvern?» | — | `fel-forskrifter/beskyttelse-sjokk` |
| «Hva er samsvarserklæring?» | Intro → L2 | L2 + NEK L3 |
| «FEL vs NEK?» | Én setning § 10 | `nek-400-normer` L1 |

---

### Hvorfor regelen finnes i praksis

Uten tydelig **ansvarsdeling** ville det være uklart hvem som skal stoppe farlig arbeid, hvem som dokumenterer, og hvem som kan utføre installasjon. **Faglig/ukyndig-skillet** beskytter både **forbrukere** (mot ufagmessig arbeid) og **seriøse bedrifter** (mot konkurransevridning).

For montøren betyr **FEL § 9** at **registrert virksomhet** bærer hovedansvaret — du **handler på vegne av** virksomheten. Du kan **ikke** si «jeg bare fulgte ordre» hvis ordren bryter forskriften — du har **plikt til å stoppe og eskalere** (AML/FSE).

---

### Praktisk eksempel

**Scenario:** Eier ber deg «bare» legge **nytt uttak på soverommet** uten tegning. «Det er jo bare ett hull.»

**Faglig vurdering (L1-perspektiv):**

1. **Fast installasjon** = omfattes av FEL — **ikke** «liten jobb uten regler»
2. **Faglig arbeid** = **registrert virksomhet** — du er der som **del av virksomhet**, ikke privat
3. **Ansvar (§ 9):** **Virksomheten** skal sikre planlegging, dokumentasjon, kontroll (L2–L5) — montøren **utfører/stopper**, signerer **ikke** § 12 som standard
4. **Lærling:** Skal **stoppe** og spørre formann hvis eier presser til uformelt arbeid uten prosess

**Konklusjon:** Størrelse på jobb avgjør **ikke** om FEL gjelder — **type arbeid** (endring av anlegg) gjør det.

---

### Typiske feil på teoriprøven

- Tror FEL **bare** gjelder nybygg eller store prosjekter
- Tror **NEK 400** er lov på lik linje med FEL (full duplikat-feil — kortversjon i L1)
- Forveksler **eiers driftsansvar** og **installatørs utførelsesansvar**
- Tror **lærling** har null ansvar — skal **varsle** og **stoppe** ved fare
- Sier «faglig = hvem som helst med erfaring» — **registrert virksomhet** er nøkkel
- Tror **§ 10** betyr «NEK er valgfritt»

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Privatperson kan legge ny kurs hvis han er flink» | Ny kurs = **installasjon** = **faglig arbeid** |
| «FEL gjelder ikke ved reparasjon» | **Endring/reparasjon** av fast anlegg omfattes |
| «Eier trenger aldri dokumentasjon» | Eier skal **oppbevare** erklæring og relevant FDV (§ 13) |
| «Montøren følger bare sjefen — FEL er ikke hans problem» | Montør **handler for virksomheten** — skal **stoppe** ved brudd (§ 9) |
| «Primært ansvarlig = montøren alene» | **Registrert virksomhet** (§ 9) — montør **utfører** |
| «Lavspenning = ufarlig — FEL er formalitet» | Lavspenning kan **drepe og brenne** — FEL er **sikkerhetsforskrift** |

---

### Huskeregler

- **§ 9 = ansvar (hvem)** · **§ 12 = kontroll/samsvar (hva)** (L2)
- **Faglig = registrert virksomhet** — ikke «flink nabo»
- **Eier = drift og oppbevaring (§ 13)** · **Virksomhet = utførelse og § 12**
- Ved tvil om **hvem som kan gjøre hva** → tenk **faglig/ukyndig** først

---

### Hva kandidaten må kunne på teoriprøven

- Skille **faglig/ukyndig** i **scenario** (eier, lærling, håndverker uten registrering)
- Navngi **minst tre roller** og én plikt hver
- Forklare **virkeområde** uten å blande inn høyspenning/industri
- Gjenkjenne når oppgaven tester **ansvar** vs. **teknisk vern** (send til P1/vern-modul)
- Referere til **§ 9** når oppgaven handler om **ansvar/roller**
- Referere til **§ 10** når alternativ sier «NEK er valgfritt uten grunn»

---

### Oppsummering

L1 er **fundamentet** for resten av modulen: FEL handler om **forsvarlige anlegg** og **klare roller**. På ELE3030 møter du ofte «**hvem kan/h skal**»-spørsmål — ikke paragrafnummer for egen skyld. L2 tar **dokumentasjon**, L3 **planlegging og risiko**.

---

## L2 — Dokumentasjon og samsvar

**Modul:** `fel-generelt/dokumentasjon-fel`  
**Varighet:** 12 min  
**Regelverk:** FEL kap. III (dokumentasjon, melding, samsvarserklæring) · FEL § 12 · FEL § 13 · FEL § 14

---

### Hva må kandidaten kunne?

- Skille **samsvarserklæring**, **teknisk dokumentasjon**, **FDV** og **internkontroll**
- Forklare **hva § 12 krever** — erklæring om at anlegget tilfredsstiller FEL
- Kjenne **eiers plikt** til å oppbevare dokumentasjon (§ 13)
- Forstå **melding til tilsyn** (§ 14) — **når**, **hvem** melder, unntak for mindre arbeider ⚠️ [VERIFISER: § 14 unntak og DSB veiledning]
- Skille **FEL-dokumentasjon** fra **NEK/teknisk tegning** og **kursfortegnelse**
- Unngå duplikat med NEK L3 og Kretsskjema L2 — fokus på **juridisk/faglig plikt**

---

### Faglig teori

> **Modulgrense — quiz-differensiering:**
>
> | Modul | Eier | Eksempel quiz-tema |
> |-------|------|-------------------|
> | **`fel-generelt` L2** | **§ 12/13/14-plikt**, hvem signerer, eiers oppbevaring, meldeplikt | «Må eier ha samsvarserklæring etter endring?» |
> | **`nek-400-normer` L3** | FEL § 10/hierarki, skal/bør, verifikasjon **NEK 400-6** | «Hva er forskjellen samsvar vs. internkontroll?» |
> | **`kretsskjemaer-symboler` L2** | Enlinje, kursfortegnelse, **tegningstyper** | «Hvilket dokument finner du kurs K4?» |
>
> **Denne leksjonen** eier **FEL kap. III som plikt** — *hva skal finnes*, *hvem signerer*, *hvem oppbevarer* — ikke symbolstandard, tabelloppslag eller tegningslesing.

**Dokumenttyper montøren møter:**

| Dokument | Hva det er | Hjemmel / formål |
|----------|------------|------------------|
| **Samsvarserklæring** | Erklæring om at anlegg **tilfredsstiller FEL** | **§ 12** — overleveres eier ved ferdigstillelse/endring |
| **Teknisk dokumentasjon** | Enlinje, kursfortegnelse, beregninger, tegninger | Bevis + grunnlag for drift/feilsøking — **NEK/god praksis** + § 12 kontroll |
| **Målerapport / protokoll** | Resultater fra måling og prøving | Dokumenterer at **kontroll** er utført (FEL § 12 · NEK 400-6) |
| **FDV-dokumentasjon** | Drift, vedlikehold, reservedeler | Eiers **langtids** bruk — supplerer samsvar |
| **Internkontroll (HMS)** | Bedriftens rutiner, sjekklister | **Pålagt system** — erstatter **ikke** samsvarserklæring |

**§ 12 — samsvarserklæring (montørperspektiv):**

1. Anlegg/endring skal **tilfredsstille krav** i FEL
2. **Kontroll** skal være utført før erklæring utstedes
3. Erklæring utstedes av **faglig ansvarlig** / den som er **ansvarlig for utførelsen** (§ 12) — montør **leverer grunnlag**, signerer normalt **ikke**
4. Erklæring + **nødvendig dokumentasjon** overleveres **eier**
5. Erklæringen er **ikke** «kursfortegnelse» — den **bekrefter** at krav er oppfylt

**§ 13 — eiers oppbevaring:**

Eier (bruker/byggherre) skal **ha tilgjengelig** samsvarserklæring og dokumentasjon som grunnlag for **sikker drift** og **fremtidige endringer**. Montøren skal **levere** pakken — ikke **beholde** den eneste kopien.

**§ 14 — melding til tilsyn (oversikt):**

Ved **nytt** eller **vesentlig endret** anlegg skal det **meldes** til tilsynsmyndighet **før** arbeid — med **unntak** for mindre arbeider ⚠️ [VERIFISER: § 14 unntak og DSB veiledning]. **Meldeplikt** ligger hos den som **etablerer eller vesentlig endrer** anlegget — typisk **registrert utførende** eller **prosjekterende virksomhet** (§ 9). Montøren **følger bedriftens melderutine** — men må **vite at plikten finnes**.

**Samsvar vs. teknisk tegning (ELE3030-klassiker):**

| | **Samsvarserklæring** | **Kursfortegnelse / enlinje** |
|---|----------------------|-------------------------------|
| **Svarer på** | «Oppfyller anlegget **FEL**?» | «**Hva** er koblet hvor?» |
| **Type** | Juridisk/faglig **erklæring** | **Teknisk** oppslag |
| **Typisk feil på eksamen** | Bytte om / «samme dokument» | Velge plantegning når enlinje trengs (kretsskjema-modul) |

---

### Hvorfor regelen finnes i praksis

Dokumentasjon gjør anlegget **forståelig for neste montør**, **etterprøvbar for tilsyn**, og **trygg for eier** over decades. Uten § 12 ville det være uklart om noen **står inne for** at anlegget er forsvarlig — «det virker» er ikke nok.

---

### Praktisk eksempel

**Oppdrag (FEL-plikt — ikke tegningspakke):** Etter **ombygging av vaskerom** (nytt uttak, ny kurs i tavle) sier eier: «Alt fungerer — trenger vi **samsvarserklæring**? Det er jo bare vaskerom.»

**Faglig svar (L2-perspektiv — juridisk plikt, ikke «måleprosedyre»):**

1. **Endring av fast installasjon** → **§ 12** gjelder — størrelse på rom avgjør **ikke** plikten
2. **Kontroll** skal være utført **før** erklæring — «det virker» er **ikke** dokumentasjon
3. **Samsvarserklæring** signeres av **faglig ansvarlig** i virksomheten — bekrefter **FEL-oppfyllelse**
4. **Overlevering til eier** (§ 12) + eiers **oppbevaring** (§ 13)
5. **Teknisk tegning** (enlinje/kursfortegnelse) supplerer — eies av **kretsskjema-modulen** · **verifikasjonsmåling** av **måling-modulen**

**Feil:** «Vaskerom er lite — ingen § 12.» **Feil:** «Tegning er nok uten erklæring.»

---

### Typiske feil på teoriprøven

- Tror **samsvarserklæring** = **kursfortegnelse**
- Tror **målerapport** er **valgfritt** når § 12 krever **kontroll**
- Tror **internkontroll** erstatter **samsvarserklæring**
- Glemmer **eiers oppbevaringsplikt** (§ 13)
- Tror **melding § 14** aldri gjelder ved **ombygging**
- Velger **«tegning er nok uten erklæring»** — tegning **underbygger**, erklæring **bekrefter** FEL-oppfyllelse

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Samsvar = enlinjeskjema» | **Ulike dokument** — begge kan være nødvendige |
| «Kun nybygg trenger § 12» | **Endring** av anlegg omfattes |
| «Montøren signerer alltid § 12» | **Faglig ansvarlig** / ansvarlig for utførelsen — montør **dokumenterer grunnlag** |
| «FDV = samsvarserklæring» | **FDV** = drift/vedlikehold · **§ 12** = oppfyller FEL ved ferdigstillelse |
| «Ingen melding ved små endringer» | **Alltid sjekk § 14** — unntak finnes, men er **ikke** f.eks. «under 10 000 kr» (myte — ikke FEL-terskel) |

---

### Huskeregler

- **§ 12 = anlegget oppfyller FEL** · **Tegning = hva som er bygget**
- **Overlever til eier** — samsvar + nødvendig teknisk doc
- **Kontroll før erklæring** — måling der det hører hjemme
- **§ 14** — sjekk meldeplikt **før** start · **virksomheten** melder (§ 9)

---

### Hva kandidaten må kunne på teoriprøven

- Velge riktig dokumenttype i **scenario** (erklæring vs. tegning vs. internkontroll)
- Koble **§ 12** til **kontroll og overlevering**
- Forklare **§ 13** i **ett setning** til eier
- Unngå **NEK-dybde** (tabell, kapittelnavn) når spørsmålet er **FEL-plikt**
- Gjenkjenne **«hvilken er feil om samsvar»**-oppgaver

---

### Oppsummering

L2 handler om **papirer med juridisk vekt** — ikke tegningsteknikk. Montøren leverer **grunnlag**; virksomheten **erklærer samsvar**. På eksamen: spør «Er dette **krav** (FEL) eller **teknisk oversikt** (tegning)?»

---

## L3 — Planlegging og risikovurdering

**Modul:** `fel-generelt/planlegging-risikovurdering`  
**Varighet:** 12 min  
**Regelverk:** FEL kap. IV (planlegging, forsvarlig utførelse) · internkontrollforskriften · `sikkerhet/risikovurdering` (Phase 1)

---

### Hva må kandidaten kunne?

- Forklare at **planlegging** skal skje **før** utførelse — tegning, dimensjonering, valg av metode
- Skille **FEL-planlegging** (forsvarlig utførelse) fra **internkontroll** (systematisk risikovurdering, SJA) og **FSE** (sikkerhet ved arbeid på/nær anlegg)
- Beskrive **typisk planleggingsinnhold** for enkel bolig/næring (ikke industridimensionering)
- Kjenne **montørens plikt** til å **stoppe** ved mangelfull planlegging
- Koble **risikovurdering** til **konkrete tiltak** (avspenning, verktøy, kompetanse)
- Unngå Phase 1-duplikat «generell risiko» uten FEL-kobling

---

### Faglig teori

> **Phase 1 intro (`risikovurdering`):** 5-trinns risiko, fare/konsekvens/tiltak. **Phase 2 her:** **FEL kap. IV krever forsvarlig planlegging og utførelse** · **internkontrollforskriften krever systematisk risikovurdering/SJA** — *når* plan skal ligge klar, *hva* montør skal stoppe for.

**Planlegging i FEL-perspektiv:**

| Element | Innhold |
|---------|---------|
| **Prosjektering** | Valg av system, dimensjonering, vern, kabel — **NEK metode** under FEL |
| **Arbeidsplan** | Rekkefølge, avspenning, tilgang, koordinering med andre fag |
| **Farevurdering (praktisk)** | Identifisere **elektrisk fare** + **tiltak** før arbeid — ofte via **SJA** (internkontroll) |
| **Kompetanse** | Riktig person på riktig oppgave (faglig, instruert lærling) |

**Tre lag montøren møter (ikke bland):**

| Lag | Hva | Eksempel |
|-----|-----|----------|
| **FEL kap. IV** | Planlegg og utfør **forsvarlig** | Tegning godkjent før boring i vegg |
| **Internkontroll** | Bedriftens **system** — **SJA**, risikovurdering | Obligatorisk skjema før arbeid i tavle |
| **FSE** | **Sikkerhet** ved arbeid på/nær spenning | Avspenning, LOTO, spenningsfri bekreftelse |

**Typisk planlegging før «ny kurs garasje»:**

1. **Behov:** last, samtidighet, plassering i tavle
2. **Tegning:** enlinje/kursfortegnelse — **hvilken kurs**, **hvilket vern**
3. **Dimensjonering:** vern + kabel — **vern-modul / NEK** (referanse)
4. **Risiko:** arbeid i **tavle med spenning**, kabelgjennomføring, **usikker avspenning**
5. **Tiltak:** **planlagt avspenning**, LOTO, riktig **PPE**, verktøy
6. **Dokumentasjon etterpå:** § 12-pakke (L2)

**Når skal montøren stoppe?**

- **Ingen tegning** / uklart hvilket vern som skal røres
- **Uklart** om kursen kan avspennes trygt
- **Motstrid** mellom eiers ønske og FEL/NEK (f.eks. bad uten RCD-krav oppfylt)
- **Manglende kompetanse** for oppgaven (f.eks. arbeid nær spenning uten instruks)

> **Modulgrense:** Detalj **dimensjonering Iz/In/Ib** → `vern-selektivitet` / `nek-400-normer`. Denne leksjonen: **var planlegging gjort før hammer/bor startet?**

---

### Hvorfor regelen finnes i praksis

De fleste alvorlige hendelser i elektrofaget starter med **«vi tok det på impuls»** — arbeid i **live tavle**, **feil kurs**, **manglende tegning**. **FEL kap. IV** krever **forsvarlig** planlegging; **internkontroll** krever at bedriften **systematisk** vurderer risiko — planlegging er **lovfestet**, ikke «paperwork».

---

### Praktisk eksempel

**Scenario:** Formann sender lærling alene til **utvidelse av kjøkkenkurs** — «skru ut gammel bryter, sett inn dobbel, kursen er K3.»

**Planleggingssjekk (L3):**

| Spørsmål | OK? |
|----------|:---:|
| Finnes **enlinje/kursfortegnelse** for endringen? | ? |
| Er **Ib** etter endring vurdert (sum last)? | ? |
| Er **avspenning** planlagt — hvilket vern, hvordan LOTO? | ? |
| Er **SJA/risiko** utfylt for arbeid i tavle? | ? |
| Skal **lærling** jobbe **alene** i tavle — tillatt i bedriftens rutiner? | ? |

**Riktig:** Lærling **stopper** til planlegging og **tilsyn** er avklart — FEL krever **forsvarlig utførelse**, ikke «hurtig ferdig».

---

### Typiske feil på teoriprøven

- Tror **planlegging** = «munnlig avtale med eier»
- Blander **internkontroll skjema** med **FEL-planleggingsplikt** — begge relevante, **ulike spørsmål**
- Tror **risikovurdering** er **valgfritt** på små jobber
- Sier «dimensjonering er planlegging nok» — **arbeidsmetode og avspenning** mangler
- Velger **«start arbeid og tegn etterpå»** som riktig praksis

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «SJA dekker FEL — trenger ikke tenke FEL» | SJA er **internkontroll** — **FEL** krever fortsatt **forsvarlig** planlegging |
| «Planlegging = kun prosjekterende» | **Utførende** skal **ikke starte** uten tilstrekkelig plan |
| «Risiko = bare elektrisk støt» | Inkluder **brann**, **feil kobling**, **feil dokumentasjon** |
| «Lærling trenger ikke plan — formann planla» | Lærling skal **forstå plan** og **stoppe** ved hull |
| «FEL planlegging = NEK beregning» | NEK er **del** av planlegging — **ikke** hele |

---

### Huskeregler

- **Ingen plan → ikke start**
- **FEL = forsvarlig planlegging** · **Internkontroll = systematisk risiko/SJA** · **FSE = sikker arbeidsmetode**
- **Risiko → tiltak** — ikke bare «vær forsiktig»
- **Stoppe** er **faglig handling**, ikke «å være vanskelig»

---

### Hva kandidaten må kunne på teoriprøven

- Velge **«stoppe og avklare»** når plan/tegning/avspenning mangler
- Skille **planlegging (FEL kap. IV)** vs. **SJA (internkontroll)** vs. **FSE (avspenning)** i scenario
- Navngi **3 elementer** som må være klare før arbeid i tavle
- **Ikke** regne **Iz** når oppgaven handler om **planleggingsplikt**

---

### Oppsummering

L3 kobler **lovkrav om planlegging** til **montørens hverdag** — tegning, risiko, stoppeklarhet. På eksamen: «**Hva må være på plass før arbeid starter?**» — ikke «regne vern» med mindre oppgaven sier det.

---

## L4 — Arbeid på og nær elektriske anlegg

**Modul:** `fel-generelt/arbeid-pa-elektriske-anlegg`  
**Varighet:** 12 min  
**Regelverk:** FEL kap. IV (forsvarlig utførelse) · **FSE** (sikkerhet ved arbeid på anlegg) · `sikkerhet/arbeid-ved-spenning` (Phase 1)

---

### Hva må kandidaten kunne?

- Skille **arbeid på anlegg** (endring, montering) fra **generell byggdrift**
- Kjenne **grunnprinsipp**: **spenningsløst arbeid** er normalregel — **arbeid ved spenning** krever **særlige vilkår**
- Forklare **avspenning, LOTO, spenningstesting** som **knyttede steg** (intro — FSE eier dybde)
- Forstå **«nær spenning»** — arbeid i nærheten av spenning uten direkte berøring
- Koble **forsvarlig utførelse (FEL)** til **sikker arbeidsmetode (FSE)**
- Unngå **FSE-paragraf-pugging** — fokus **scenario og prinsipp**

---

### Faglig teori

> **Modulgrense mot `sikkerhet`:** FSE **prosedyre**, **LOTO-detaljer**, **5 sikkerhetsregler** eies av sikkerhetsmodulen. **Denne leksjonen:** **FEL↔FSE-prinsipp** — når spenningsløs skal prioriteres · **ikke** full LOTO-prosedyre (overlapp P1 `arbeid-ved-spenning`).

**To regelverk — ett arbeid:**

| | **FEL** | **FSE** |
|---|---------|---------|
| **Fokus** | Anlegget skal være **forsvarlig** (design, utførelse, dokumentasjon) | Personer skal **ikke skades** under arbeid |
| **Typisk spørsmål** | «Er kursen riktig dimensjonert og dokumentert?» | «Er kursen **avspent** og **låst**?» |
| **Montør** | Følger **NEK/FEL** ved utførelse | Følger **FSE + rutiner** ved **sikkerhet** |

**Normal rekkefølge (spenningsløst arbeid):**

```
1. Planlegg (L3) — hvilken kurs, hvordan avspenne
2. Identifiser riktig kurs (skjema + måling — kretsskjema/måling-modul)
3. Avspenn og LOTO (FSE)
4. Verifiser spenningsløs (mål L–N, L–PE — måling-modul)
5. Utfør arbeid
6. Fjern LOTO, gjenopprett drift, test
7. Dokumenter (L2/L5)
```

**Arbeid ved spenning (kun når nødvendig):**

- Krever **særlig begrunnelse** — f.eks. **ikke praktisk** å avspenne ⚠️ [VERIFISER: FSE vilkår for arbeid ved spenning]
- Krever **instruks**, **metode**, **verktøy**, **kompetanse**
- **Lærling:** Normalt **ikke** arbeid ved spenning **uten** direkte tilsyn ⚠️ [VERIFISER: bedrift + FSE praksis]

**«Nær spenning»-scenario:**

Montør skal **trekke kabel** i **tavlerom** der **andre kurser er live**. **Ikke** berøre spenning — men **fare** ved nærhet, feil verktøy, manglende avdekking. **Tiltak:** avskjerming, PPE, **bevissthet**, **begrenset arbeidsområde**.

> **Modulgrense mot `maaling-feilsoking`:** **Hvordan** måle spenning og tolke L–N/N–PE → måling-modul. **Her:** **må** verifisere spenningsløs **før** du tar i ledere.

---

### Hvorfor regelen finnes i praksis

Elektrisk arbeid **uten** avspenning og verifikasjon er en **hovedårsak** til alvorlige ulykker. FEL krever **forsvarlig anlegg** — det inkluderer at **endringer ikke gjøres live** «fordi det går raskere», med mindre **FSE** tillater det med **stramme vilkår**.

---

### Praktisk eksempel

**Scenario (FEL/FSE-prinsipp — ikke LOTO-dybde):** Montør skal **bytte defekt automatsikring** på kurs **K7** etter meldt endring. Kollega sier: «Slå av **hovedbryteren** og bytt — da er alt borte.»

**Faglig sjekk — regelverk først:**

1. **Spørsmålet er FSE/FEL-metode**, ikke verndimensjonering — **spenningsløst + verifiser** er normalregel
2. **Hovedbryter av** ≠ garantert spenningsløst på **K7** (feil merking, andre inntak, delvis anlegg)
3. **Identifiser K7** på enlinje — **ikke** «ser ut som riktig vern»
4. **LOTO på riktig gruppevern** + **mål spenningsløs** — detaljer i `sikkerhet` / `maaling-feilsoking`
5. **Bytt vern**, test, **dokumenter** (L2/L5)

**Feil:** Stole på «hoved av» uten **identifikasjon og måling** — klassisk **eksamens- og ulykkesfelle**.

---

### Typiske feil på teoriprøven

- Tror **hovedbryter av** = garantert spenningsløst overalt
- Tror **arbeid ved spenning** er **normalt** for montører
- Forveksler **FEL** og **FSE** — svarer **dimensjonering** når spørsmålet er **avspenning**
- Tror **lærling** kan **jobbe alene** i tavle med **live side**
- Undervurderer **«nær spenning»** — kun fokus på direkte berøring

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Skru av lyset = kursen er dead» | **Verifiser** med måler — **bryter ≠ alltid hele kursen** |
| «FSE gjelder bare høyspenning» | **FSE gjelder** ved arbeid på **elektriske anlegg** — lavspenning inkludert |
| «LOTO er valgfritt på kjente anlegg» | **LOTO** er **standard** ved avspenning |
| «Arbeid ved spenning sparer tid — alltid OK med erfaring» | **Unntak** med **vilkår** — ikke **standard** |
| «FEL § 23 overstrøm = avspenning» | **Feil modul** — § 23 er **vern**, ikke **FSE-prosedyre** |

---

### Huskeregler

- **Normalt: spenningsløst** — planlegg, LOTO, **mål**, jobb
- **FEL = forsvarlig anlegg** · **FSE = ingen skade under arbeid**
- **Hoved av ≠ målt dead** uten verifikasjon
- **Ved tvil — stopp** (L3)

---

### Hva kandidaten må kunne på teoriprøven

- Velge **spenningsløs + verifiser** som **første** riktige handling
- Skille **FEL-spørsmål** og **FSE-spørsmål** i **samme scenario**
- Forklare **hvorfor LOTO** — ikke bare «det står i rutinen»
- **Peke** dimensjonering/RCD til **P1/vern** når distraktor handler om **§ 21**

---

### Oppsummering

L4 binder **FELs krav om forsvarlig utførelse** til **FSE i praksis**. Montøren **planlegger avspenning**, **verifiserer**, **dokumenterer**. På eksamen vinner **spenningsløs** nesten alltid når alternativet er «jobb live fordi det er kjapt».

---

## L5 — Endringer, kontroll og ansvar

**Modul:** `fel-generelt/endringer-kontroll`  
**Varighet:** 12 min  
**Regelverk:** FEL § 12 (kontroll ved endring) · FEL kap. III–IV · NEK 400-6 (verifikasjon — intro)

---

### Hva må kandidaten kunne?

- Forklare at **endring** av anlegg trigger **samme prinsipper** som nytt anlegg — **planlegging, utførelse, kontroll, dokumentasjon**
- Skille **mindre endring** og **vesentlig endring** (melding § 14 — pek til L2) ⚠️ [VERIFISER: § 14 terskler ved tvil]
- Beskrive **kontroll etter endring** — visuell, måling, funksjonstest
- Forstå **ansvar ved overlevering** — hva montør/virksomhet **overlater** til eier
- Kjenne **oppdatering av dokumentasjon** som **del av ferdig endring**
- Unngå **full verifikasjonsprotokoll** — det eier planlagt `feilsoking-verifikasjon`

---

### Faglig teori

**Endring vs. nytt — samme logikk:**

| Fase | Nytt anlegg | Endring (f.eks. ny kurs) |
|------|-------------|--------------------------|
| Planlegging | Tegning, dimensjonering | **Oppdatert** tegning, **påvirkning** på tavle/last |
| Utførelse | Montere etter NEK | **Integrere** i eksisterende — **ikke «løs øy»** |
| Kontroll | Måling, prøving | **Relevant del** + **påvirket** anlegg (NEK 400-6 / § 12) |
| Dokumentasjon | § 12 + tegning | **Ny/oppdatert § 12** + **revidert** kursfortegnelse |

**Typiske endringer montøren møter:**

- **Ny kurs** (garasje, bad, kjøkken)
- **Utvidelse av kurs** (flere stikk, større last)
- **Bytte vern/kabel** (rehab, oppgradering)
- **Flytting av tavle** (større — ofte **melding**)

**Kontroll — hva betyr det i praksis?**

| Kontrolltype | Eksempel |
|--------------|----------|
| **Visuell** | Klemmer, merking, riktig vern, **ingen løse ledere** |
| **Måling** | **Isolasjon**, **kontinuitet PE**, **RCD-test** der relevant — måling-modul |
| **Funksjon** | **RCD utløser**, ovn varmer, **ingen unormal varmgang** |
| **Dokumentasjon** | Enlinje **stemmer** med **ferdig anlegg** |

**Ansvar etter endring:**

- **Virksomheten (§ 9)** skal **ikke** overlate anlegg i **ukjent tilstand** — **faglig ansvarlig** utsteder **§ 12**
- **Eier** får **oppdatert** samsvarserklæring + **FDV-relevant** info
- **Montør** leverer **grunnlag** (kontroll, tegning) — **oppdaterer** merking/kursfortegnelse i tavle som del av jobben

> **Modulgrense mot `feilsoking-verifikasjon` (planlagt):** Full **tilstandsvurdering**, **periodisk kontroll** — **kompetansemål K14/K15** (modul `feilsoking-verifikasjon`). **Her:** **kontroll etter endring** — minimum **inspeksjon/måling + oppdatert doc**.

---

### Hvorfor regelen finnes i praksis

Endringer er **majoriteten** av montørens arbeid — ikke grønne felt-prosjekter. **Dårlig integrerte endringer** (overbelastet kurs, **manglende RCD**, **feil merking**) er **hovedkilde** til brann og ulykker i **eksisterende bolig**.

---

### Praktisk eksempel

**Scenario:** Eier har **koblet selv** på **vannvarmer** på **kjøkkenkurs** (ukyndig). Ber **registrert firma** «bare få det godkjent etterpå».

**Montørens vurdering (L5):**

1. **Eksisterende tilkobling** er **ukjent kvalitet** — **inspeksjon** nødvendig, ikke bare «signer papir»
2. **Sum last** på kurs — **Ib** vurdert (vern-modul)
3. **Eventuelt ny kurs** hvis **B16** overskredet
4. **Kontroll:** klemmer, **PE**, **isolasjon**, **RCD**-funksjon
5. **Oppdatert dokumentasjon** + **ny § 12** for **hele endringen** — **ikke** «godkjenne ukyndig arbeid uten kontroll»

---

### Typiske feil på teoriprøven

- Tror **«godkjenne»** ukyndig arbeid = **signere uten kontroll**
- Tror **liten endring** = **ingen § 12**
- Glemmer **oppdatere tegning** etter fysisk endring
- Tror **kontroll** = «skru på og se om det virker» — **måling** mangler
- Blander **periodisk kontroll** (planlagt modul) med **kontroll etter endring**

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Etterpå-godkjenning uten inspeksjon» | **Kontroll** må **dokumentere** forsvarlig tilstand |
| «Endring = bare ny kursfortegnelse» | **Fysisk utførelse** må **oppfylle FEL** — papir alene |
| «Eier kan beholde gammel § 12» | **Ny/endret** → **ny/oppdatert** erklæring |
| «Kontroll = kun visuell» | Ofte **måling** påkrevd — **NEK 400-6** / FEL kontekst |
| «Flytting av stikk = ingen endring» | **Endring av fast installasjon** |

---

### Huskeregler

- **Endring = plan → utfør → kontroller → dokumenter**
- **Aldri** «signer bare» uten **inspeksjon**
- **Oppdater tegning** når fysisk anlegg endres
- **§ 12** reflekterer **ferdig** tilstand

---

### Hva kandidaten må kunne på teoriprøven

- Velge **inspeksjon + eventuell utbedring** fremfor **blind godkjenning**
- Forklare **rekkefølge** etter endring i **scenario**
- Skille **kontroll etter endring** vs. **periodisk inspeksjon**
- Koble **oppdatert dokumentasjon** til **§ 12**

---

### Oppsummering

L5 samler **livsløp for endringer** — det montøren gjør mest. **Kontroll og oppdatert dokumentasjon** er **ikke ekstra**, det er **del av ferdig jobb**. Neste steg L6: **eksamensmønstre** på tvers.

---

## L6 — Typiske eksamensoppgaver og feil

**Modul:** `fel-generelt/eksamen-feil-fel`  
**Varighet:** 12 min  
**Regelverk:** Integrert repetisjon L1–L5 · FEL · ELE3030 mønster

---

### Hva må kandidaten kunne?

- Gjenkjenne **ELE3030-mønstre** for FEL generelt: ansvar, dokumentasjon, planlegging, arbeidsmetode, endring
- **Eliminere distraktorer** som blander **FEL**, **NEK**, **FSE**, **internkontroll**
- Bruke **5-stegs sjekkliste** for FEL-spørsmål
- **Modulgrense-tabell** — peke teknisk krav til **P1 fel-forskrifter** / **NEK** / **vern**
- Unngå **paragraf-pugging** uten **scenarioforståelse**

---

### Faglig teori

**ELE3030 mønster — FEL generelt:**

| Type | Eksempel |
|------|----------|
| **Faglig/ukyndig** | «Kan eier legge ny kurs?» |
| **Dokumentasjon** | «Hva er samsvarserklæring?» / «Hva overleveres eier?» |
| **Planlegging** | «Hva gjør montøren før arbeid i tavle?» |
| **Arbeidsmetode** | «Første steg ved bytte vern?» |
| **Endring** | «Eier har koblet selv — hva nå?» |
| **Modulgrense** | «Hvilken paragraf krever RCD på bad?» → **P1/NEK**, ikke denne modulens kjerne |

**5-stegs sjekkliste (FEL-scenario):**

1. **Hvem** — faglig/ukyndig? **Rolle (§ 9)?**
2. **Hva** — nytt, endring, drift?
3. **Plan og risiko** — tegning, avspenning, stopp?
4. **Dokumentasjon** — § 12, tegning, måling?
5. **Riktig modul** — er det **FEL generelt**, **NEK**, **vern**, **måling**?

**Modulgrense-tabell (L6):**

| Tema | **fel-generelt** | **Annen modul** |
|------|:----------------:|-----------------|
| Virkeområde, faglig/ukyndig | ✅ | |
| § 12, § 13, § 14 (plikt) | ✅ | |
| Planlegging, risiko, stopp | ✅ | `sikkerhet` (SJA-detalj · internkontroll) |
| Avspenning, LOTO, spenningsløs | ✅ (prinsipp) | `sikkerhet` (FSE-dybde) |
| Endring + kontroll + oppdatert doc | ✅ | |
| FEL vs NEK hierarki (dybde) | ⚠️ kort | `nek-400-normer` L1 |
| Enlinje, kursfortegnelse | ⚠️ pek | `kretsskjemaer-symboler` |
| § 20–21 sjokk, § 23 overstrøm, RCD | ❌ | `fel-forskrifter` |
| Iz, In, Ib, B/C/D | ❌ | `vern-selektivitet` |
| Multimeter CAT, L–N måling | ❌ | `maaling-feilsoking` |
| Full verifikasjon / periodisk kontroll (K14/K15) | ❌ | `feilsoking-verifikasjon` (planlagt) |

**Typiske distraktorer:**

| Distraktor | Hvorfor feil |
|------------|--------------|
| «NEK 400 er lov» | **NEK = metode** — testes i **NEK-modul** eller **L1 kort** |
| «Internkontroll = samsvar» | **Ulike dokument/formål** |
| «Hoved av = trygt nok» | **FSE krever verifikasjon** |
| «§ 23 = avspenning» | **§ 23 = overstrøm** — **feil paragraftema** |
| «Godkjenne ukyndig arbeid uten kontroll» | **Brudd på forsvarlighet** |

---

### Hvorfor regelen finnes i praksis

Eksamen **blander** regelverk med vilje — montøren må **navigere** mellom **FEL generelt**, **FSE**, **NEK** og **teknikk**. L6 trener **eliminasjon**, ikke **paragrafliste**.

---

### Praktisk eksempel

**Integrert scenario (eksamenstype):**

«Boligeier har byttet **automatsikring** selv etter **YouTube**. Kurset **virker**, men **merking** stemmer ikke. Hva er **første** riktige **faglige** handling for **registrert montør**?»

**Eliminering:**

| Alternativ | Vurdering |
|------------|-----------|
| «Signer ny § 12 med en gang» | ❌ **Kontroll** mangler |
| «Bytt til større vern uten måling» | ❌ **Dimensjonering** — vern-modul; **ikke første** |
| «Inspeksjon, vurder tilstand, utbedre, kontroller, dokumenter» | ✅ **L5 + L2** |
| «Melde eier til politiet» | ❌ **Irrelevant** |
| «Ignorer — eiers ansvar» | ❌ **Montør** skal **ikke** la **ukjent** anlegg stå |

---

### Typiske feil på teoriprøven

- Svarer **teknisk vern** når spørsmålet er **ansvar/dokumentasjon**
- Svarer **NEK kapittel** når spørsmålet er **§ 12**
- Velger **«rask løsning»** uten **kontroll**
- Glemmer **modulgrense** — **drar inn** RCD-detaljer fra P1 uten grunn
- **Paragrafnummer** uten **forståelse** — feil § til feil tema

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «All FEL-spørsmål = NEK» | **Del** av FEL er **ikke** NEK — bruk **sjekkliste** |
| «All sikkerhet = FSE only» | **FEL** krever også **forsvarlig anlegg** |
| «§ 12 uten kontroll» | **Kontroll først** |
| «Eier ansvar = montør fri» | **Utførende** har **egne plikter** |
| «L6 = nytt stoff» | L6 = **integrasjon L1–L5** |

---

### Huskeregler

- **5 steg:** Hvem → Hva → Plan → Doc → Modul
- **FEL generelt** = **plikt og prosess** · **P1/NEK/vern** = **teknikk**
- **Eliminer** «raskt/valgfritt/lov=NEK»
- **Kontroll før erklæring** — alltid

---

### Hva kandidaten må kunne på teoriprøven

- Løse **minst én** oppgave per **L1–L5-type**
- **Modulgrense** — avvise **§ 21/23/NEK-tabell** når oppgaven handler om **§ 12/14/faglig**
- **Første steg**-spørsmål: **plan/spenningsløs/inspeksjon** før **signering/bytte**
- **Eksamenseliminasjon** uten **regneoppgaver** med mindre oppgaven krever det

---

### Oppsummering

L6 er **integrasjon og eksamenstaktikk**. Modulen `fel-generelt` gir montøren **FEL-rammeverk** for **ansvar, papir, plan, sikker metode og endringer** — **uten** å duplisere **beskyttelsesteknikk** fra Phase 1. På ELE3030: **les scenarioet**, **klassifiser**, **eliminer feil modul**.

---

## Moduloppsummering

| Leksjon | Kjerne | K05 | K08 |
|---------|--------|:---:|:---:|
| L1 Formål og ansvar | § 9, faglig/ukyndig, roller | ✅ | |
| L2 Dokumentasjon | § 12, § 13, § 14, samsvar vs. tegning | ✅ | ✅ |
| L3 Planlegging og risiko | FEL forsvarlig · internkontroll/SJA · stopp | ✅ | |
| L4 Arbeid på/nær anlegg | Spenningsløs, FSE-prinsipp, LOTO | ✅ | |
| L5 Endringer og kontroll | Endring = kontroll + oppdatert doc | ✅ | ✅ |
| L6 Eksamen og feil | Sjekkliste, modulgrense | ✅ | ✅ |

**Neste steg (utenfor dette dokumentet):** Quiz-produksjon → mikroleksjoner → seed for `fel-generelt`.

**Status v1.0.1:** **KLAR FOR QUIZ** — se [THEORY_FEL_GENERELT_CORRECTIONS.md](./THEORY_FEL_GENERELT_CORRECTIONS.md).

---

## Relatert Phase 1 (ikke dupliser i quiz)

| P1-leksjon | P1 dekker | P2 `fel-generelt` tester i stedet |
|------------|-----------|-------------------------------------|
| `fel-innledning` | Intro virkeområde, FEL↔NEK, § 12 intro | **§ 9 ansvarskjede, § 13–14-scenario, stopp, etterpå-godkjenning** |
| `jordfeil-rcd` | RCD, jordfeil | **Ikke** — pek til P1 |
| `beskyttelse-sjokk` | § 20–21 | **Ikke** — pek til P1 |
| `overstrom-beskyttelse` | § 23 | **Ikke** — pek til P1 |
| `internkontroll-hms` | Bedriftssystem | **FEL-plikt vs internkontroll** (L2/L3) |
| `arbeid-ved-spenning` | FSE intro | **FEL↔FSE kobling** (L4) — FSE-detalj i sikkerhet |

---

## Referanser

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T06
- [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) — FEL↔NEK hierarki (modulgrense L1/L2)
- [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) — teknisk dokumentasjon (modulgrense L2)
- [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) — `fel-innledning`
- [SEED_CONTENT_PLAN.md](./SEED_CONTENT_PLAN.md) §3.2 — `fel-generelt` (planlagt sort_order 9)
- FEL — Forskrift om elektriske lavspenningsanlegg (Lovdata)
- FSE — Forskrift om sikkerhet ved arbeid i og ved elektriske anlegg
