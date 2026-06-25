# El-Teori — Utvidet teori Phase 1 (Sprint B, Batch 2)

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Sprint:** Theory Expansion — Solidifiering (Batch 2)  
**Formål:** Produsere neste 10 eksamensrelevante leksjoner med samme kvalitet som Sprint A.  
**Kilde:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) · [THEORY_GAP_ANALYSIS.md](./THEORY_GAP_ANALYSIS.md) · `supabase/seed/phase1_lessons_content.sql`

**Scope:** Kun teori. Ingen kodeendringer. Ingen quiz. Ingen seed.

**Verifikasjonskonvensjon:** Påstander merket `⚠️ [VERIFISER: …]` krever kontroll mot Lovdata / NEK 400 før publisering.

**Leksjoner i denne filen:**

| # | Modul | Slug | Merknad |
|---|-------|------|---------|
| 1 | `fel-forskrifter` | `fel-innledning` | Eksisterende Phase 1 |
| 2 | `installasjon` | `inntak-kurser` | Eksisterende Phase 1 |
| 3 | `maleteknikk` | `maleinstrumenter` | Eksisterende Phase 1 |
| 4 | `maleteknikk` | `isolasjonsmotstand` | Tittel: Isolasjonsmåling |
| 5 | `maleteknikk` | `kontinuitetsmaling` | Utvidelse — verifikasjon/PE ⚠️ |
| 6 | `fel-forskrifter` | `kortslutningsvern` | Utvidelse av overstrøm — kobler til Sprint A |
| 7 | `maleteknikk` | `feilsoking-grunnleggende` | Utvidelse — K14 intro ⚠️ |
| 8 | `sikkerhet` | `risikovurdering` | Eksisterende Phase 1 |
| 9 | `installasjon` | `selektivitet-videregaende` | Utvidelse av `vern-selektivitet` (Sprint A) |
| 10 | `grunnleggende-elektrisitet` | `elektriske-storrelser` | Fokus: praksis og måling |

---

## 1. FEL — innledning

**Modul:** `fel-forskrifter/fel-innledning`  
**Kompetansemål:** K01, K02  
**Regelverk:** FEL kap. I–II (virkeområde, ansvar), FEL § 10 (NEK som metode), FEL § 12 (samsvarserklæring)

---

### Hva må kandidaten kunne?

- Forklare FELs virkeområde (lavspenningsanlegg)
- Skille **faglig** og **ukyndig** arbeid
- Kjenne plikter for installatør, eier/byggherre og bruker
- Forklare forholdet **FEL (krav) ↔ NEK 400 (metode)**
- Tolke sentrale definisjoner: lavspenning, forsvarlig, jordfeil, PE, N
- Kjenne krav til **samsvarserklæring** og **melding** ved nytt/endret anlegg

---

### Faglig teori

**FEL** (Forskrift om elektriske lavspenningsanlegg) er forskrift gitt med hjemmel i el-tilsynsloven. Den fastsetter **minimum sikkerhetsnivå** for prosjektering, utførelse, endring og drift av lavspenningsanlegg.

**Virkeområde:** Elektriske anlegg med nominell spenning opp til **1000 V vekselstrøm** / **1500 V likestrøm**. ⚠️ [VERIFISER: FEL § 1]

**Faglig vs. ukyndig arbeid:**

| | Faglig | Ukyndig |
|---|--------|---------|
| **Hvem** | Registrert elvirksomhet (Elvirksomhetsregisteret) | Privatperson uten autorisasjon |
| **Hva** | Installasjon, endring, prosjektering | **Ikke** installasjonsarbeid |
| **Unntak** | — | Enkle oppgaver etter FEL (f.eks. skifte sikring/lampe der tillatt) ⚠️ [VERIFISER: FEL veiledning] |

**FEL vs. NEK 400:**

- **FEL** = *hva* som skal oppfylles (juridisk bindende)
- **NEK 400** = *hvordan* du normalt oppfyller kravene (norm — metode)
- **§ 10:** Andre løsninger er tillatt hvis tilsvarende sikkerhetsnivå dokumenteres

**Kapittelstruktur (oversikt):**

| Kapittel | Innhold |
|----------|---------|
| I–II | Virkeområde, definisjoner, ansvar |
| III | Dokumentasjon, melding, samsvarserklæring |
| IV | Planlegging, risiko, utførelse |
| V | Sikkerhetskrav (§ 20–38: støt, overstrøm, jordfeil, spenningfall …) |

**Samsvarserklæring (§ 12):** Den som er ansvarlig for utførelse/endring skal utstede erklæring om at anlegget tilfredsstiller FEL. Dokumentasjon overleveres eier.

---

### Praktisk eksempel

Du er lærling på nytt boliganlegg. Formann ber deg «bare koble inn» ekstra stikk i bad uten tegning eller melding.

**Riktig vurdering:**

1. Bad = **våtrom** — sonekrav og RCD (NEK 400-722, FEL § 21)
2. Endring av fast installasjon = **faglig arbeid**
3. Krever **prosjektering**, riktig vern/kabel, **dokumentasjon** og **samsvarserklæring** ved ferdigstillelse
4. **Melding** til tilsyn før arbeid startes (§ 14) — med unntak for mindre endringer ⚠️ [VERIFISER: FEL § 14]

**Konklusjon:** Du skal ikke utføre arbeidet uten formell prosess — dette er kjernen i FEL og K01.

---

### Regneeksempel

*(Ikke beregningsbasert leksjon — fokus er regelverk og ansvar.)*

---

### Typiske feil på teoriprøven

- Tror NEK 400 er lov på lik linje med FEL
- Tror «alle kan skifte sikring» uten begrensning
- Forveksler eiers ansvar (drift) og installatørs ansvar (utførelse)
- Glemmer samsvarserklæring ved endringer
- Tror FEL kun gjelder nybygg

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «NEK = lov» | NEK er **norm/metode** — FEL er **forskrift** |
| «Ukyndig kan legge ny kurs» | Ny kurs = **installasjon** = faglig arbeid |
| «FEL gjelder ikke små jobber» | FEL gjelder **alle** lavspenningsanlegg |
| «Samsvarserklæring er valgfritt» | **Påkrevd** ved ferdigstilt/endret anlegg (§ 12) |
| «Eier trenger ikke dokumentasjon» | Eier skal **oppbevare** erklæring og FDV (§ 13) |

---

### Huskeregler

- **FEL = must** · **NEK = how**
- Faglig arbeid = **registrert virksomhet**
- Samsvarserklæring ved endring/nytt anlegg
- Meld fra før større arbeid (§ 14)
- Ukyndig: kun det FEL ** eksplisitt** tillater

---

### Hva sensor forventer at du kan

- Forklare FELs formål og virkeområde med egne ord
- Skille faglig/ukyndig med eksempler
- Koble FEL kap. V (sikkerhetskrav) til NEK 400-kapitler
- Begrunne hvorfor dokumentasjon er nødvendig
- Referere til § 10, § 12 og § 14 ved behov

---

### Oppsummering

FEL er grunnlaget for all installasjonsvirksomhet i Norge. Eksamen tester om du forstår **ansvar**, **virkeområde** og **forholdet til NEK 400** — ikke paragrafutenskap for egen skyld. Husk: forsvarlig anlegg = oppfyller FEL, dokumentert og utført av riktig aktør.

---

## 2. Inntak og kurser

**Modul:** `installasjon/inntak-kurser`  
**Kompetansemål:** K05  
**Regelverk:** FEL § 18 (fordelingssystem), NEK 400 kap. 31 (generelt), NEK 400-312 (TN-system)

---

### Hva må kandidaten kunne?

- Beskrive kjeden fra nett → inntak → måler → hovedvern → kurser → utstyr
- Forklare TN-C-S og PEN-splitt i tavle
- Planlegge kurser etter rom, belastning og forskrifter
- Beregne belastningsstrøm (Ib) og velge vern (In)
- Kjenne krav til egne kurser (komfyr, bad, utendørs, vaskemaskin)
- Tolke kursbetegnelser på tegning og i tavle

---

### Faglig teori

**Typisk rekkefølge i enebolig:**

```
Nett (230/400 V) → inntakskabel → måler → hovedvern/hovedsikring
  → RCD (ev. 300 mA) → gruppevern (B16/B20 …) → kurs → stikk/lampe/utstyr
```

**Inntak:** Dimensjonert av nettselskap/prosjekterende. Du dimensjonerer **internt** fra tavle og ut.

**TN-C-S (Norge):** PEN fra nett → splittes til **N** og **PE** i hovedfordeling. ⚠️ [VERIFISER: NEK 400-312]

**Kursplanlegging — typiske egne kurser:**

| Forbruker | Begrunnelse |
|-----------|-------------|
| Komfyr / induksjon | Høy effekt, kontinuerlig belastning |
| Vaskemaskin / tørketrommel | Motor + fuktig miljø |
| Bad (våtrom) | RCD-krav, IP |
| Utendørs | RCD, IP, korrosjon |
| EV-lader | Dedikert, høy effekt ⚠️ [VERIFISER: NEK 400-722 / EV-krav] |

**Dimensjoneringsprosess (kort):**

1. Sum effekt på kurs → Ib = P / U (1-fase) eller Ib = P / (√3 × U) (3-fase)
2. Velg In ≥ Ib (standardverdi)
3. Velg kabel med Iz ≥ In (tabell)
4. Sjekk spenningfall og kortslutningsstrøm

---

### Praktisk eksempel

Ny hybelleilighet: stue, kjøkken, bad og soverom. Kjøkken har komfyr **7,4 kW**, 1-fase 230 V (forenklet eksamensscenario).

**Behov:** Egen komfyrs kurs — ikke del med stikk.

---

### Regneeksempel — Komfyrs kurs

Komfyr P = **7400 W**, U = **230 V**, 1-fase.

Ib = P / U

Ib = 7400 / 230

Ib = **32,2 A**

Velg **In = 32 A** (C32 eller B32 — avhengig av last) ⚠️ [VERIFISER: kurvevalg NEK 400-433]

Kabel: **3G6 mm²** eller større etter tabell og forlegning ⚠️ [VERIFISER: NEK 400 Tabell 52B]

**Stue + soverom** kan deles på 2–3 kurser (belysning 10 A / 1,5 mm², stikk 16 A / 2,5 mm²) — sum effekt per kurs under In.

---

### Regneeksempel — Total belastning bolig (forenklet)

| Rom | Effekt | Kurs |
|-----|--------|------|
| Kjøkken stikk | 2000 W | B16 |
| Komfyr | 7400 W | B32 dedikert |
| Bad | 2500 W | B16 + 30 mA RCD |
| Stue | 1500 W | B16 |
| Belysning | 300 W | B10 |

Stue Ib = 1500 / 230 = **6,5 A** → B16 OK.

---

### Typiske feil på teoriprøven

- For mange store forbrukere på én 16 A kurs
- Glemmer RCD på bad/utendørs
- Forveksler inntak og kurs dimensjonering
- Regner 3-fase effekt med 1-fase formel
- Glemmer å oppdatere kursfortegnelse

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «16 A kurs tåler 16 kW» | 16 A ≠ 16 kW — bruk P = U × I |
| «Komfyr kan deles med stikk» | Store laster → **dedikert kurs** |
| «PEN = PE overalt» | PEN **splittes** i tavle |
| «Måler er valgfritt» | Måler er **plikt** i tilknyttede anlegg |
| «Alle kurser 2,5 mm²» | Avhenger av Ib, In og forlegning |

---

### Huskeregler

- Nett → måler → hovedvern → **gruppevern** → utstyr
- **Store laster = egen kurs**
- Regn **Ib** før vern og kabel
- TN-C-S: splitt **PEN** i tavle
- Dokumenter i **kursfortegnelse**

---

### Hva sensor forventer at du kan

- Tegne enkel kursplan for bolig
- Beregne Ib og begrunne vernvalg
- Forklare TN-C-S fra inntak til stikk
- Identifisere når egen kurs kreves
- Koble til NEK 400 og FEL § 18

---

### Oppsummering

Inntak og kurser er ryggraden i installasjon (K05). Eksamen tester kjedeforståelse, enkel lastberegning og fornuftig kursfordeling. Bygg alltid fra effekt → strøm → vern → kabel.

---

## 3. Måleinstrumenter

**Modul:** `maleteknikk/maleinstrumenter`  
**Kompetansemål:** K14, K15  
**Regelverk:** NEK 400-612 (verifikasjon), FSE § 2 (forskriftens formål — sikker arbeidsmetode) ⚠️ [VERIFISER: FSE]

---

### Hva må kandidaten kunne?

- Velge riktig instrument for måleoppgaven
- Skille multimeter, megger, spenningsprøver, strømtang og jordingsmåler
- Forklare **CAT-kategorier** (II, III, IV) og plassering i anlegg
- Kjenne krav til kalibrering og internkontroll
- Vurdere begrensninger og feilkilder ved måling

---

### Faglig teori

| Instrument | Måler | Typisk bruk |
|------------|-------|-------------|
| **Multimeter** | U, I, R, kontinuitet | Feilsøking, enkle sjekker |
| **Spenningsprøver (two-pole)** | Spenning til stede / fravær | **Avspenning** — obligatorisk rutine (FSE) |
| **Isolasjonstester (megger)** | Isolasjonsmotstand MΩ | Verifikasjon ny/endret kurs |
| **Jordingsmåler / loop tester** | Zs, jordingsmotstand | Verifikasjon feilbeskyttelse |
| **Strømtang** | AC-strøm | Belastningsmåling uten seriebrudd |

**CAT-kategorier (IEC 61010):** Angir instrumentets tålighet for **transient overspenning** ved målepunkt.

| Kategori | Typisk målepunkt |
|----------|------------------|
| **CAT II** | Stikkontakt, utstyr — enkelt forbruk |
| **CAT III** | Fordelingstavle, fast installasjon |
| **CAT IV** | Inntak / målepunkt nær nett |

**Regel:** Målepunkt bestemmer **minimum CAT** — ikke «det jeg har i bilen».

**Kalibrering:** Instrumenter skal kontrolleres periodisk etter produsent og bedriftens internkontroll. ⚠️ [VERIFISER: internkontrollforskriften + bedriftsrutine]

---

### Praktisk eksempel

Du skal måle spenning i **hovedfordeling** (CAT III) med et multimeter merket **CAT II 250 V**.

**Vurdering:** **Utilstrekkelig** — transienter ved tavle kan være høyere. Bruk **CAT III** (eller høyere) instrument. Feil kategori kan gi **eksplosjon i meter** og personskade.

---

### Regneeksempel

*(Instrumentvalg er kvalitativt — ingen standard beregning. Eksamen kan spørre: «Hvilket instrument måler isolasjon?» → Megger.)*

---

### Typiske feil på teoriprøven

- Måler spenning i **strøm-modus** (kortslutning)
- Megger på **live** krets med elektronikk
- Stoler på multimeter alene ved avspenning (ikke spenningsprøver)
- CAT II ved tavlearbeid
- Glemmer å notere målepunkt og instrument i protokoll

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Multimeter = alt» | Isolasjon krever **megger** |
| «Spenningsprøver = luksus» | **Påkrevd** ved avspenning (FSE rutine) |
| «CAT IV på stikk» | Stikk = typisk **CAT II** |
| «Megger 500 V på PC» | **Frakoble elektronikk** først |
| «Kalibrering valgfritt» | **Internkontroll** krever kontroll |

---

### Huskeregler

- **Hva** skal måles → **hvilket** instrument
- **CAT** etter målepunkt — tavle = minst CAT III
- **Spenningsprøver** ved avspenning — alltid
- Megger kun **avspent** krets
- Sjekk **siste kontroll** på instrument

---

### Hva sensor forventer at du kan

- Matche instrument til oppgave (tabell)
- Forklare CAT II/III/IV med eksempler
- Begrunne hvorfor feil instrument er farlig
- Koble måling til verifikasjon (NEK 400-612)
- Referere til FSE ved arbeidsrutiner

---

### Oppsummering

Riktig instrument er grunnlaget for sikker feilsøking og verifikasjon. Eksamen tester instrumentvalg, CAT-forståelse og sammenhengen med avspenning. Feil instrument gir feil konklusjon — eller skade.

---

## 4. Isolasjonsmåling

**Modul:** `maleteknikk/isolasjonsmotstand`  
**Kompetansemål:** K14, K15  
**Regelverk:** NEK 400-612, NEK 400-643 (isolasjonssystemer) ⚠️ [VERIFISER: paragrafnummer i gjeldende NEK-utgave]

---

### Hva må kandidaten kunne?

- Forklare hva isolasjonsmotstand måler
- Gjennomføre isolasjonsmåling sikkert (avspent krets)
- Velge testspenning (typisk 500 V DC for lavspenning)
- Måle mellom L–N, L–PE, N–PE
- Tolke resultater (MΩ) og minimumskrav
- Dokumentere i protokoll

---

### Faglig teori

**Isolasjonsmotstand** måler hvor godt isolasjonen skiller ledere fra hverandre og jord. Lav verdi = fukt, skade, aldring, feil kobling.

**Typisk prosedyre:**

1. **Slå av** og **lås** kurs — verifiser spenningsløs med spenningsprøver
2. **Koble fra** elektronikk (TV, PC, dimmere, UPS)
3. Koble **alle ledere** sammen unntatt den du tester (eller følg produsent/NEK-metode)
4. Megger **500 V DC** (lavspenning) ⚠️ [VERIFISER: NEK 400 tabell for testspenning]
5. Mål og **noter** alle kombinasjoner

**Typiske minimumskrav (nytt/endret anlegg):**

- Ofte **≥ 1 MΩ** som absolutt minimum ⚠️ [VERIFISER: NEK 400-612 / 643]
- Ny installasjon: ofte **betydelig høyere** (10 MΩ+ er ikke uvanlig)

**Tolkning:**

| Verdi | Vurdering |
|-------|-----------|
| > 1 MΩ (min. krav) | Godkjent (sjekk spesifikt krav) |
| 0,5–1 MΩ | **Gråsone** — feilsøk, tørk, reparer |
| < 0,5 MΩ | **Under minimum** — ikke idriftsett |

---

### Praktisk eksempel

Ny kurs til garasje. Etter trekking måler du **0,3 MΩ** mellom L og PE.

**Handling:**

1. **Ikke** idriftsett
2. Sjekk om kabel er **skadet** (klemme, spiker)
3. Sjekk **fukt** i boks/distribution
4. Reparer — **mål på nytt**
5. Dokumenter i **protokoll** med dato, testspenning, temperatur

---

### Regneeksempel — Tolking (ikke beregning av R)

Målt **R_iso = 2,5 MΩ**. Minimumskrav **≥ 1 MΩ**.

2,5 MΩ > 1 MΩ → **bestått** isolasjonstest (minimum)

Hvis krav var **≥ 5 MΩ** (spesialtilfelle): **ikke bestått** → feilsøk.

---

### Typiske feil på teoriprøven

- Megger på live krets
- Elektronikk tilkoblet under test
- Glemmer N–PE måling
- Tror 0,2 MΩ er «bra nok»
- Ingen dokumentasjon

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Multimeter ohms = megger» | Megger bruker **høy testspenning** (500 V DC) |
| «1 MΩ er dårlig» | 1 MΩ er ofte **minimumskrav** — ikke målverdi |
| «Megger på live for rask sjekk» | **Farlig** — kun avspent |
| «Bare mål L–N» | Mål **L–N, L–PE, N–PE** |
| «Høy MΩ = jordfeil» | Høy MΩ = **god** isolasjon |

---

### Huskeregler

- **Avspent, låst, verifisert** før megger
- **Frakoble elektronikk**
- Dokumenter **alle** målepunkt
- Lav MΩ → **feilsøk** — ikke bare «mål igjen»
- Testspenning etter **NEK/produsent**

---

### Hva sensor forventer at du kan

- Gjennomføre isolasjonsmåling steg for steg
- Tolke MΩ mot minimumskrav
- Forklare hvorfor fukt senker isolasjon
- Koble til verifikasjon ved ny installasjon
- Fylle ut enkel protokoll

---

### Oppsummering

Isolasjonsmåling er obligatorisk ved verifikasjon og sentral i K14/K15. Eksamen tester prosedyre, sikkerhet og tolking — ikke avansert fysikk. Husk: megger = avspent krets, høy testspenning, dokumentert resultat.

---

## 5. Kontinuitetsmåling

**Modul:** `maleteknikk/kontinuitetsmaling` *(utvidelse — ikke egen seed-leksjon i Phase 1)*  
**Kompetansemål:** K14, K05  
**Regelverk:** NEK 400-612, NEK 400-543 (beskyttelsesledere) ⚠️ [VERIFISER]

---

### Hva må kandidaten kunne?

- Forklare formålet med kontinuitetsmåling (PE, N, potentialutjevning)
- Skille **kontinuitet** (lav R) og **isolasjon** (høy R)
- Måle PE kontinuitet fra utstyr til tavle
- Vurdere når kontinuitetsmåling kreves (verifikasjon, feilsøking)
- Tolke resultater (typisk nær 0 Ω — under maks grense)

---

### Faglig teori

**Kontinuitet** bekrefter at beskyttelsesleder (PE) og andre utjevningsledere er **elektrisk forbundet** gjennom hele banen — uten brudd.

**Måles typisk med:**

- Multimeter på **Ω/ kontinuitet** (lav ohms-skala)
- **Strøm + spenning** metode (mer nøyaktig — loop tester)

**Typiske målepunkt:**

| Måling | Forventet |
|--------|-----------|
| PE utstyr → PE tavle | **Lav R** (<< 1 Ω) ⚠️ [VERIFISER: maksverdi NEK 400-612] |
| Potentialutjevning våtrom → PE | Kontinuitet |
| N kontinuitet (feilsøking) | Lav R langs nøytral |

**Forskjell isolasjon vs. kontinuitet:**

| | Kontinuitet | Isolasjon |
|---|-------------|-----------|
| **Forventet** | Nær **0 Ω** | **MΩ** (høy) |
| **Instrument** | Multimeter / loop | Megger |
| **Krets** | Avspent | Avspent |
| **Feil** | Brutt PE | Lekkasje til jord |

---

### Praktisk eksempel

Vaskemaskin gir «prikk». Du mistenker **brutt PE** i stikk.

**Test:**

1. Kurs **avspent**, verifisert
2. Multimeter: **PE-pinne stikk** → **PE-skinne tavle**
3. Resultat: **> 10 Ω** (skulle være << 1 Ω)

**Konklusjon:** Brudd eller løs forbindelse i PE — reparer. **Ikke** bruk maskin.

---

### Regneeksempel — Maks motstand PE

⚠️ [VERIFISER: NEK 400-612 — typisk maks R for PE kontinuitet ved verifikasjon]

Anta maks tillatt **R_PE = 1,0 Ω** (illustrativt — sjekk norm).

Målt **R = 0,15 Ω**

0,15 Ω < 1,0 Ω → **OK**

Målt **R = 2,5 Ω**

2,5 Ω > 1,0 Ω → **Ikke OK** — finn brudd

---

### Typiske feil på teoriprøven

- Forveksler kontinuitet og isolasjon
- Måler PE med **megger 500 V** som «kontinuitetstest» uten metodeforståelse
- Tror høy Ω på PE er bra
- Glemmer potentialutjevning i våtrom
- Måler live

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «PE kan være 100 Ω» | PE skal ha **svært lav** motstand |
| «Kontinuitet = isolasjon» | Motsatte krav — lav vs. høy R |
| «N og PE er like» | Samme potensial i drift, **forskjellig funksjon** |
| «Kontinuitet valgfritt» | **Verifikasjon** krever PE-kontroll |
| «Multimeter pip = nok» | Dokumenter **verdi**, ikke bare lyd |

---

### Huskeregler

- PE kontinuitet = **lav R** hele veien
- **Avspent** før måling
- Skille **kontinuitet** og **isolasjon**
- Våtrom: sjekk **utjevningsledere**
- Dokumenter målt verdi

---

### Hva sensor forventer at du kan

- Forklare hvorfor brutt PE er livsfarlig
- Gjennomføre enkel PE-kontinuitetstest
- Tolke resultat mot norm ⚠️ [VERIFISER]
- Koble til indirekte berøring og feilbeskyttelse
- Skille feilsøking (kontinuitet) og verifikasjon (isolasjon + loop)

---

### Oppsummering

Kontinuitetsmåling bekrefter at jordleder fungerer — uten den utløser ikke vern ved jordfeil. Eksamen tester forskjellen mot isolasjonsmåling og praktisk feilsøking. PE skal ha nesten null motstand, ikke megohm.

---

## 6. Kortslutningsvern

**Modul:** `fel-forskrifter/kortslutningsvern` *(utvidelse — kobler til Sprint A `overstrom-beskyttelse`)*  
**Kompetansemål:** K02, K05  
**Regelverk:** FEL § 23, NEK 400-434 (kortslutning), NEK 400 Tabell 41 ⚠️ [VERIFISER]

---

### Hva må kandidaten kunne?

- Skille **overlast** (termisk) og **kortslutning** (magnetisk utløsning)
- Forklare **kortslutningsstrøm (Ik)** og betydning for vern
- Vurdere om vern løser **magnetisk** raskt nok
- Kjenne sammenhengen Ik → Zs → utkoblingstid
- Koble kortslutningsvern til kabelbeskyttelse (I²t)

---

### Faglig teori

**Kortslutning:** Svært lav impedans → ekstrem strøm (hundrevis–tusenvis A) i brøkdel av sekund.

**Vernets oppgaver ved kortslutning:**

1. **Bryte** strømmen raskt (magnetisk utløser)
2. Beskytte **kabel** mot I²t (varme/ brann)
3. Sikre **utkoblingstid** for feilbeskyttelse (indirekte berøring)

**Kortslutningsstrøm (Ik):** Tilgjengelig strøm ved feil i punktet. Avhenger av transformator, kabel lengde og tverrsnitt.

**Magnetisk utløsning MCB (kurve B):**

Ia (magnetisk) ≈ **3–5 × In** ⚠️ [VERIFISER: IEC 60898]

For **B16:** Ia ≈ **48–80 A** (typisk 5 × In = 80 A brukt i beregning)

**Krav:** Ik ved feilpunkt > Ia → **magnetisk utløsning**

**Zs (jordfeilløkkeimpedans):**

Ik ≈ U₀ / Zs (forenklet)

Lavere Zs → høyere Ik → raskere/bedre utkobling

---

### Praktisk eksempel

Lang kurs i hytte. Ved kortslutning i stikk måler du **Ik = 65 A**. Vern **B16**.

Ia (5 × 16) = **80 A**

65 A < 80 A → vern utløser **kanskje ikke magnetisk** umiddelbart → **brannfare**, langsom utkobling.

**Tiltak:** Kortere kabel, større tverrsnitt, annen vern, eller annen løsning — prosjekteres på nytt.

---

### Regneeksempel — Ik og magnetisk utløsning

U₀ = **230 V**, Zs = **1,5 Ω** (målt)

Ik = U₀ / Zs

Ik = 230 / 1,5

Ik = **153 A**

B16, Ia = 5 × 16 = **80 A**

153 A > 80 A → **magnetisk utløsning OK**

---

### Regneeksempel — Zs-grense (forenklet)

B16, U₀ = 230 V, krever Ia = 80 A.

Zs max = U₀ / Ia

Zs max = 230 / 80

Zs max = **2,875 Ω**

⚠️ [VERIFISER: NEK 400 Tabell 41.2 — bruk tabellverdi ved eksamen]

Målt Zs = **3,2 Ω** → **Ik for lav** → magnetisk utløsning **ikke garantert**

---

### Typiske feil på teoriprøven

- Tror overlast og kortslutning utløses likt
- Ignorerer Ik ved lang kurs
- Forveksler In og Ik
- Tror liten kortslutning «ikke er farlig»
- Glemmer I²t kabeltålighet

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «B16 løser alltid ved kortslutning» | Krever **Ik > Ia** |
| «Kortslutning = overlast» | Kortslutning = **umiddelbar**, ekstrem strøm |
| «Lang kabel = ingen problem» | Lang kabel → **lav Ik** |
| «RCD løser kortslutning» | **MCB** — RCD ved jordfeil |
| «Zs er irrelevant» | Zs bestemmer **Ik** og utkoblingstid |

---

### Huskeregler

- **Kortslutning** = magnetisk · **Overlast** = termisk
- **Ik må være høy nok** for MCB
- **Zs** måles ved verifikasjon
- Vern beskytter **kabel** — I²t
- Se Sprint A: `overstrom-beskyttelse` for kurver B/C/D

---

### Hva sensor forventer at du kan

- Beregne Ik = U₀/Zs (forenklet)
- Vurdere magnetisk utløsning mot Ia
- Forklare brannfare ved lav Ik
- Koble til FEL § 23 og NEK 400-434
- Skille MCB (kortslutning/overlast) og RCD (jordfeil)

---

### Oppsummering

Kortslutningsvern handler om at vern **bryter raskt nok** når feilstrømmen er ekstrem. Eksamen tester Ik, Zs og magnetisk utløsning — typiske regneoppgaver. Uten tilstrekkelig Ik kan vern «henge» — kabel branner.

---

## 7. Feilsøking grunnleggende

**Modul:** `maleteknikk/feilsoking-grunnleggende` *(utvidelse — K14, Phase 2 preview)*  
**Kompetansemål:** K14  
**Regelverk:** FSE (sikker arbeidsrutine), NEK 400-612 ⚠️ [VERIFISER]

---

### Hva må kandidaten kunne?

- Beskrive **systematisk feilsøkingsmetode**
- Skille **symptom** (f.eks. «ingen strøm») og **årsak** (f.eks. utløst vern)
- Bruke **eliminasjon** og **halvering** av krets
- Kjenne typiske feil: brudd, kortslutning, jordfeil, løs nøytral
- Dokumentere funn og tiltak

---

### Faglig teori

**Systematisk feilsøking (generell modell):**

1. **Innsamling** — hva er symptomet? Når startet det? Endringer nylig?
2. **Observasjon** — visuell sjekk (svidd, lukt, utløst vern)
3. **Sikkerhet** — avspenning, PPE, FSE-rutiner
4. **Hypotese** — mest sannsynlige årsaker
5. **Test** — mål, isoler, verifiser én ting om gangen
6. **Reparasjon** — rett feil, test på nytt
7. **Dokumentasjon** — noter funn og løsning

**Typiske symptomer og retning:**

| Symptom | Mulige årsaker |
|---------|----------------|
| Ingen strøm, vern utløst | Overlast, kortslutning, jordfeil |
| RCD utløser | Jordfeil, fukt, feil N/PE, defekt utstyr |
| Delvis strøm | Brudd i fase, feil i felles nøytral |
| Vern løser ved belastning | Overlast, løs kontakt, feil dimensjonering |
| «Prikk» på kapsling | Jordfeil, svak isolasjon, brutt PE |

**Eliminasjonsprinsipp:** Koble fra **halvparten** av lasten — feil forsvinner? → feilen i frakoblet del.

---

### Praktisk eksempel

«Stue har ingen strøm. Bad virker.»

**Feilsøking:**

1. **Tavle:** Er **gruppevern stue** utløst? → Ja → reset
2. Utløser igjen? → **Kortslutning eller jordfeil** på kurs
3. **Koble fra** alle stikk og lamper i stue (eliminasjon)
4. Reset — holder? → **Nei** → feil i **fast installasjon** (kabel, boks)
5. **Ja** → koble til én og én — finn defekt **utstyr**

**Funn:** Defekt lampe med jordfeil → skift lampe → test RCD.

---

### Regneeksempel — Overlast som «feil»

Stuekurs B16. Total last **3800 W**.

Ib = 3800 / 230 = **16,5 A**

16,5 > 16 → **Overlast** → vern løser termisk etter tid.

**Feilsøkingskonklusjon:** Ikke defekt vern — **for høy belastning**. Reduser last eller ny kurs.

---

### Typiske feil på teoriprøven

- Bytter vern uten å finne årsak
- Reset RCD uten feilsøk
- Ingen systematikk — «prøver tilfeldig»
- Måler live uten rutine
- Ingen dokumentasjon

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Nytt vern fikser alt» | Finn **årsak** først |
| «RCD er defekt» | Ofte **jordfeil** på kurs |
| «0 V = avspent» | Kan være **brudd** med induksjon — verifiser |
| «Feilsøk live» | **Avspenning** er hovedregel |
| «Gjetting er metode» | **Systematisk** eliminasjon |

---

### Huskeregler

- **Symptom ≠ årsak** — grav dypere
- **Avspent** før inngrep
- **Eliminer** halvparten om gangen
- **Dokumenter** funn
- Reset uten feilsøk = **farlig**

---

### Hva sensor forventer at du kan

- Beskrive 5–7 stegs feilsøkingsmodell
- Koble symptom til sannsynlig feil
- Gi eksempel på eliminasjon
- Skille overlast, kortslutning og jordfeil
- Referere til FSE ved arbeidsrutine

---

### Oppsummering

Grunnleggende feilsøking er planlagt arbeid — ikke gjetting. Eksamen tester metode, typiske feiltyper og sikkerhet. Bygg hypoteser, test én variabel om gangen, dokumenter resultatet.

---

## 8. Risikovurdering

**Modul:** `sikkerhet/risikovurdering`  
**Kompetansemål:** K01, K02, K03, K04  
**Regelverk:** FEL § 16 (planlegging og risiko), Arbeidsmiljøloven, internkontrollforskriften, FSE ⚠️ [VERIFISER: FSE kap. om risiko]

---

### Hva må kandidaten kunne?

- Forklare formålet med risikovurdering
- Identifisere farer ved elektroarbeid
- Bruke **sannsynlighet × konsekvens** (risikomatrise)
- Foreslå **tiltak** etter hierarki (eliminere → verne → PPE)
- Dokumentere risikovurdering (SJA) i tråd med internkontroll

---

### Faglig teori

**Risiko** = sannsynlighet for at noe skjer × konsekvens hvis det skjer.

**Typiske farer i elektroarbeid:**

| Fare | Eksempel |
|------|----------|
| Elektrisk sjokk | Arbeid i tavle, feil avspenning |
| Brann / lysbue | Kortslutning, feil verktøy |
| Fall | Stige, loft, tak |
| Ergonomi | Tung løft, vanskelig stilling |
| Påkjørsel | Arbeid langs vei |

**Tiltakshierarki (prioritet):**

1. **Eliminere** — arbeid spenningsløst
2. **Substituere** — annen metode/utstyr
3. **Tekniske tiltak** — kapsling, lås, skilt
4. **Organisatorisk** — rutiner, to personer
5. **PPE** — verneutstyr (siste forsvar)

**SJA (sikker jobbanalyse):** Kort dokumentasjon før oppdrag — hvem, hva, farer, tiltak, ansvar.

---

### Praktisk eksempel

**Oppdrag:** Bytte gruppevern B16 i aktiv boligtavle.

| Fare | S | K | Risiko | Tiltak |
|------|---|---|--------|--------|
| Sjokk ved live tavle | Medium | Alvorlig | **Høy** | Spenningsløst, lås, spenningsprøver |
| Lysbue ved feil kobling | Lav | Alvorlig | Medium | Riktig verktøy, avspenning |
| Fall fra stige | Lav | Moderat | Lav | Stige, to personer |

**Beslutning:** Arbeid **spenningsløst** etter 5-stegs rutine. SJA signeres av formann og lærling.

---

### Regneeksempel — Enkel risikomatrise

Fare: **Sjokk ved arbeid i tavle uten avspenning**

Sannsynlighet = **3** (middels)  
Konsekvens = **5** (død/alvorlig skade)

Risiko = 3 × 5 = **15** → **Høy** (typisk skala 1–25)

**Tiltak:** Avspenning → ny sannsynlighet = **1**

Risiko etter tiltak = 1 × 5 = **5** → **Akseptabel** med rutiner

*(Skalaer varierer mellom bedrifter — prinsippet er det samme.)*

---

### Typiske feil på teoriprøven

- Hopper over risikovurdering «fordi det går raskt»
- Tror PPE alene er nok
- Ingen dokumentasjon
- Glemmer ikke-elektriske farer (fall, ergonomi)
- Forveksler risiko og fare

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «PPE først» | **Eliminer** faren først (spenningsløst) |
| «Risiko = ulykke skjedde» | Risiko = **vurdering før** arbeid |
| «SJA er papirarbeid» | **Lovkrav** / internkontroll |
| «Erfaring erstatter SJA» | Erfaring **supplerer** — dokumenter likevel |
| «Bare farer med strøm» | Inkluder **fall, ergonomi, brann** |

---

### Huskeregler

- **Risiko = sannsynlighet × konsekvens**
- **Spenningsløst** først — PPE sist
- **Dokumenter** (SJA)
- Risikovurdering **før** arbeid starter
- Alle farer — ikke bare elektriske

---

### Hva sensor forventer at du kan

- Gjennomføre enkel risikovurdering for gitt scenario
- Foreslå konkrete tiltak
- Skille fare, risiko og tiltak
- Koble til FEL § 16 og internkontroll
- Referere til FSE ved arbeidsrutiner

---

### Oppsummering

Risikovurdering er lovpålagt planlegging — ikke ekstra papir. Eksamen tester om du identifiserer farer, prioriterer tiltak riktig og dokumenterer. Spenningsløst arbeid er nesten alltid førstevalg ved tavlearbeid.

---

## 9. Selektivitet videregående

**Modul:** `installasjon/selektivitet-videregaende` *(utvidelse av Sprint A `vern-selektivitet`)*  
**Kompetansemål:** K05  
**Regelverk:** NEK 400-533 (selektivitet) ⚠️ [VERIFISER: kapittelnummer 2022-utgave]

---

### Hva må kandidaten kunne?

- Forklare **strøm-, tids- og energi-selektivitet** utover intro-nivå
- Koordinere **MCB og RCD** i hierarki
- Vurdere **selektiv RCD** (100/300 mA, tidsforsinkelse)
- Feilsøke **total utkobling** vs. **lokal utkobling**
- Kjenne begrensninger i bolig vs. industri

---

### Faglig teori

**Sprint A intro:** Gruppevern skal løse før hovedvern.

**Videregående — tids-selektivitet (RCD):**

| Nivå | Type | Typisk |
|------|------|--------|
| Gruppe | 30 mA, type A | Utkobling ≤ 300 ms |
| Hoved | 300 mA selektiv (S-type) | Forsinkelse **typisk 150–500 ms** ⚠️ [VERIFISER: produsentdata] |

**Prinsipp:** Ved 40 mA jordfeil på kurs → **30 mA** løser først. Hoved **300 mA** ser fortsatt < 300 mA differanse (hvis kun lekkasje på én kurs) → står.

**Strøm-selektivitet (MCB):**

Hoved **B63** vs. gruppe **B16**. Ved kortslutning på kurs: **I >> 80 A** lokalt → B16 løser. Hoved krever **høyere** strøm/tid → står.

**Energi-selektivitet:** Industri — vern koordineres med **I²t-kurver** fra produsent. ⚠️ [VERIFISER: NEK 400-533 og vern datablad]

**Grenser i bolig:** Full selektivitet krever **planlagt** tavle — ikke «tilfeldig» vernvalg.

---

### Praktisk eksempel

Et næringsbygg får **total utkobling** ved jordfeil i ett kontor — men gruppe-RCD i kontor **ser ut til å stå**.

**Mulig årsak:**

1. Jordfeil **før** gruppe-RCD (felles PE-feil, hovedkabel)
2. **Feil koblet N/PE** — differanse på hovednivå
3. Gruppe-RCD **defekt** — hoved tar alt
4. **Ikke selektiv** hoved-RCD (300 mA uten forsinkelse)

**Feilsøking:** Mål jordfeilstrøm per kurs, verifiser **RCD-type** og **koordinering**.

---

### Regneeksempel — RCD selektivitet

Jordfeilstrøm **If = 150 mA** på kurs A.

**Gruppe-RCD 30 mA:** 150 >> 30 → **utløser** (≈ 50 ms)

**Hoved-RCD 300 mA selektiv (500 ms forsinkelse):**

Ved t = 100 ms: gruppe har koblet ut → feil isolert.

Hoved ser **150 mA < 300 mA** → **utløser ikke**.

**Resultat:** Kun kurs A mørkt → **selektivitet OK**

Ved **If = 350 mA** (alvorlig feil):

Begge kan utløse — hoved som **backup**.

---

### Typiske feil på teoriprøven

- Tror 300 mA erstatter 30 mA
- Forveksler selektivitet og overbelastning
- Ignorerer tidsforsinkelse på selektiv RCD
- Antar automatisk selektivitet uten koordinering
- Feilsøker ikke N/PE-feil ved total utkobling

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «300 mA = personvern» | 300 mA = **brann/hoved** — 30 mA = person |
| «Selektivitet = automatisk» | Må **planlegges** (vernvalg, type) |
| «MCB og RCD uavhengig» | Koordineres i **samme hierarki** |
| «Total utkobling = overlast» | Ofte **jordfeil** eller **kortslutning** foran grupper |
| «Industri = bolig» | Industri bruker **energi-selektivitet** oftere |

---

### Huskeregler

- **30 mA før 300 mA** — tid og strøm
- Selektiv RCD har **forsinkelse** — ikke bytt vilkårlig
- **Gruppevern** nærmest feil
- Total utkobling → sjekk **hoved** og **felles feil**
- Sprint A intro + denne = full boligforståelse

---

### Hva sensor forventer at du kan

- Skille strøm/tids/energi-selektivitet
- Forklare 30/300 mA med tidsforsinkelse
- Feilsøke total vs. lokal utkobling
- Koble til NEK 400-533
- Vurdere når produsentdata kreves

---

### Oppsummering

Videregående selektivitet handler om **koordinert vern** — ikke tilfeldig rekkefølge i tavle. Eksamen tester 30/300 mA-logikk, tidsforsinkelse og feilsøking ved total utkobling. Planlegg tavle med selektivitet fra start.

---

## 10. Spenning, strøm og motstand i praksis

**Modul:** `grunnleggende-elektrisitet/elektriske-storrelser`  
**Kompetansemål:** foundation → K05, K14  
**Regelverk:** Grunnleggende fysikk · kobler til Sprint A `ohms-lov` og `effekt-energi`

---

### Hva må kandidaten kunne?

- Måle og tolke **U, I, R, P** i praksis
- Bruke **prefiks** (mA, kW, MΩ, kV)
- Skille **AC 230/400 V, 50 Hz** og DC
- Koble størrelser til **sikring, kabel og feilsøking**
- Utføre enhetssjekk og omregninger

---

### Faglig teori

**Norske nettverdier:**

| Størrelse | Typisk verdi |
|-----------|--------------|
| Fase–nøytral (L–N) | **230 V AC** |
| Fase–fase (L–L) | **400 V AC** |
| Frekvens | **50 Hz** |
| TN-system | **TN-C-S** |

**Prefiks:**

| Prefiks | Symbol | Faktor |
|---------|--------|--------|
| milli | m | 10⁻³ |
| kilo | k | 10³ |
| mega | M | 10⁶ |

**Praktiske sammenhenger:**

| Størrelse | Praktisk betydning |
|-----------|-------------------|
| **U = 230 V** | Standard stikk/spenning |
| **I = 16 A** | Typisk maks på B16 kurs |
| **P = 3680 W** | ≈ 16 A × 230 V (maks på B16) |
| **R lav** | Kortslutning, varm kabel |
| **R høy** | Brudd, dårlig kontakt |

**Måling i praksis:**

- **Spenning:** Parallelt (L–N, L–PE)
- **Strøm:** Tang eller serie (forsiktig)
- **Motstand:** Avspent — isolasjon (MΩ) vs. kontinuitet (Ω)

---

### Praktisk eksempel

Feilsøking: «Varmeovn virker dårlig.» Merket **2000 W, 230 V**.

**Måling:**

U (L–N) = **210 V** (lavt!)  
I = **8,5 A**

Forventet I = P / U_nom = 2000 / 230 = **8,7 A** — strøm stemmer.

**P målt** = U × I = 210 × 8,5 = **1785 W** — ovner underpresterer.

**Årsak:** **Spenningsfall** på lang kurs eller svak nettspenning — ikke defekt ovn.

**Tiltak:** Sjekk spenning ved tavle vs. ved ovn. Vurder kabeldimensjon (Sprint A).

---

### Regneeksempel 1 — Prefiks

Isolasjon **R = 2,5 MΩ**

2,5 MΩ = 2,5 × 10⁶ Ω = **2 500 000 Ω**

Minimum **1 MΩ** = 1 × 10⁶ Ω

2,5 MΩ > 1 MΩ → **OK**

---

### Regneeksempel 2 — Strøm fra effekt

Varmekabel **1500 W**, **230 V**.

I = P / U

I = 1500 / 230

I = **6,5 A**

→ **B10** eller **B13** (om tilgjengelig) — typisk **B10** for dedikert liten last ⚠️ [VERIFISER: min In ≥ Ib]

---

### Regneeksempel 3 — Praktisk Ohms lov

Målt over varmeelement: **U = 230 V**, **I = 10 A**.

R = U / I

R = 230 / 10

R = **23 Ω**

Sammenlign med merkeplate — stemmer med **2300 W** (P = 230 × 10).

---

### Typiske feil på teoriprøven

- Blander mA og A (1000 mA = 1 A)
- Tror 400 V er fase–nøytral i bolig
- Glemmer enhetssjekk
- Forveksler W og kWh
- Måler strøm parallelt

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «230 V = DC» | Norge = **230 V AC, 50 Hz** |
| «400 V på stikk» | 400 V = **fase–fase** — stikk = 230 V |
| «2 kW = 2 kWh» | kW = **effekt** · kWh = **energi over tid** |
| «Høy R = høy strøm» | **Høy R = lav strøm** (ved samme U) |
| «MΩ på multimeter for PE» | PE = **kontinuitet (Ω)** · isolasjon = **MΩ (megger)** |

---

### Huskeregler

- **230 V L–N** · **400 V L–L** · **50 Hz**
- **m** = milli (10⁻³) · **k** = kilo (10³) · **M** = mega (10⁶)
- **P = U × I** — dimensjonering starter her
- Mål **U og I** — regn **R og P**
- Koble til Sprint A: Ohms lov og effekt

---

### Hva sensor forventer at du kan

- Omregne med prefiks
- Beregne I fra P og U
- Tolke måleresultater i feilsøkingssammenheng
- Skille AC norske nettverdier
- Enhetssjekk på alle beregninger

---

### Oppsummering

Størrelser i praksis er verktøyet du bruker hver dag — ikke bare formelark. Eksamen kobler enheter, nettverdier og måling til dimensjonering og feilsøking. Master **230 V, 50 Hz, P = U × I** — resten bygger derfra.

---

## Vedlegg

### Kryssreferanser Sprint A ↔ Batch 2

| Batch 2 | Relatert Sprint A |
|---------|-------------------|
| `kortslutningsvern` | `overstrom-beskyttelse`, `jording-potential`, `kabel-dimensjonering` |
| `selektivitet-videregaende` | `vern-selektivitet`, `jordfeil-rcd` |
| `elektriske-storrelser` (praksis) | `ohms-lov`, `effekt-energi` |
| `isolasjonsmotstand` / `kontinuitetsmaling` | Sprint A `beskyttelse-sjokk` (indirekte berøring) |

### Slugs uten egen Phase 1 seed

Følgende batch 2-leksjoner er **teoriutvidelser** som kan integreres i seed ved import (ny slug eller utvidelse av eksisterende `content`):

- `maleteknikk/kontinuitetsmaling`
- `fel-forskrifter/kortslutningsvern`
- `maleteknikk/feilsoking-grunnleggende`
- `installasjon/selektivitet-videregaende`

### Neste steg

1. Faglig review (menneske) — spesielt ⚠️ [VERIFISER]-punkter
2. Sprint B0/P1-retting der overlapp med Sprint A
3. Sprint C (5 gjenstående leksjoner fra gap-analyse)
4. Seed-import etter godkjenning (`content_version: "2.0.0"`)

### Referanser

- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md)
- [THEORY_REVIEW_PHASE1.md](./THEORY_REVIEW_PHASE1.md)
- [THEORY_GAP_ANALYSIS.md](./THEORY_GAP_ANALYSIS.md)
- [Lovdata — FEL](https://lovdata.no/dokument/SF/forskrift/1998-11-06-1060)
- [Lovdata — FSE](https://lovdata.no/dokument/SF/forskrift/2006-04-26-482)
- NEK 400 (lavspenningsanlegg)
