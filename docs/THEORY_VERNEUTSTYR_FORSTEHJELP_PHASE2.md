# El-Teori — Verneutstyr og førstehjelp Phase 2

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Korreksjonslogg:** [THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md) · [THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md)  
**Sprint:** Phase 2 — Verneutstyr og førstehjelp Theory Production  
**Modul:** `verneutstyr-forstehjelp`  
**Kompetansemål:** **K05** (fagmessig utførelse — planlegge, risikovurdere og utføre arbeid forsvarlig, inkl. verneutstyr og sikker arbeidsmetode) · **K08** (delvis — dokumentasjon av avvik, hendelser og oppfølging etter ulykker/nær-ulykker)  
**Kilde:** [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T05 · [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) M02 · [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) · [THEORY_FEL_GENERELT_REVIEW.md](./THEORY_FEL_GENERELT_REVIEW.md) · [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) · [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) · FSE · AML · internkontrollforskriften · Norsk Førstehjelpsråd / Røde Kors

**Modulavgrensning:** `verneutstyr-forstehjelp` = **montørens praktiske verneutstyr, arbeidsplasssikring, strømskade-forståelse, førstehjelp ved elulykker og beredskap/varsling** på **ELE3030-nivå**. **Ikke** full FSE-prosedyre (avspenning, LOTO, arbeid ved spenning) — det eier Phase 1 `sikkerhet/arbeid-ved-spenning` og `sikkerhet/risikovurdering`. **Ikke** FEL ansvar/dokumentasjon (§ 9–§ 14) — det eier `fel-generelt`. **Ikke** teknisk vern/dimensjonering — det eier `vern-selektivitet` / `fel-forskrifter`. **Ikke** multimeter-CAT og måleprosedyre — det eier `maaling-feilsoking`. **Ikke** medisinsk dypdykk eller ambulanseprotokoller utover det elektrikeren må kunne på teoriprøven.

**Scope:** Kun teori. Ingen SQL. Ingen quiz. Ingen seed.

**Forutsetninger (Phase 1):** `sikkerhet/internkontroll-hms` · `sikkerhet/risikovurdering` · `sikkerhet/arbeid-ved-spenning` · `fel-forskrifter/fel-innledning` (kort) · anbefalt: `fel-generelt/planlegging-risikovurdering` (Phase 2) for FEL↔FSE-kobling

**Verifikasjonskonvensjon:** Påstander merket `⚠️ [VERIFISER: …]` krever kontroll mot gjeldende FSE/AML, DSB veiledninger, Norsk Førstehjelpsråd og ELE3030-pensum før publisering i app.

**Phase 2 vs. Phase 1:** Phase 1 modul **`sikkerhet`**, leksjoner **`verneutstyr`** (L4, kort) og **`forstehjelp-strom`** (L5, kort) — full sti f.eks. `sikkerhet/verneutstyr` — introduserte **PPE-liste** og **«slå av strømmen først»**. Denne modulen (**`verneutstyr-forstehjelp`**, egne slugs under) går **dypere** i **valg og inspeksjon av PVU**, **arbeidsplasssikring**, **skadevirkning og symptomer**, **førstehjelp-sekvens ved elulykke**, **varsling/rapportering** og **eksamenseliminasjon** — **ikke** repetere internkontroll-systemet (P1 `sikkerhet/internkontroll-hms`) og **ikke** fem sikkerhetsregler/LOTO steg for steg (P1 `sikkerhet/arbeid-ved-spenning`). **Quiz-differensiering (vs. P1 og `THEORY_CONTENT_DRAFT`):** test **hierarki, inspeksjon, offer #2, near miss, fase-skille** — **ikke** «list opp PVU» eller «slå av strømmen» alene.

| # | Slug | Tittel |
|---|------|--------|
| L1 | `personlig-verneutstyr` | Personlig verneutstyr (PVU) |
| L2 | `arbeidsplass-sikring` | Sikring av arbeidsplass |
| L3 | `stromskader` | Strømskader og skadevirkning |
| L4 | `forstehjelp-elulykker` | Førstehjelp ved elulykker |
| L5 | `beredskap-varsling` | Beredskap, varsling og rapportering |
| L6 | `eksamen-feil-verneutstyr` | Typiske eksamensoppgaver og feil |

**Leksjonsplan v1.0.1 (canonical):** Tabellen over er **autoritativ** for Phase 2-sprinten — **6 leksjoner**, pipeline-standard **~40 spørsmål** (ca. 6–7 per leksjon). [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) **T05** planla opprinnelig **4 leksjoner / 20 spørsmål**; den **6-leksjonsstrukturen** her følger samme sprint-modell som FEL generelt, Kretsskjema og Måling. **T05 oppdateres** ved neste arkitektur-revisjon — inntil da er **denne tabellen** gjeldende for seed, quiz og mikroleksjoner. Modulen utvider T05 og supplerer — **ikke erstatter** — Phase 1 `sikkerhet`.

**Kjernebegrep modulen:**

| Begrep | Betydning på ELE3030 |
|--------|----------------------|
| **Forebygging** | Tiltak **før** skade: avspenning, plan, PVU, skilting, risikovurdering |
| **Skadebegrensning** | Tiltak **under/etter** hendelse: frakoble offer, HLR, 113, kjøling av brannskade |
| **FSE/FEL-krav** | **Hva du skal gjøre for å unngå** ulykke (lov, rutine, arbeidsgiver) |
| **Førstehjelp** | **Hva du gjør når** ulykken har skjedd — erstatter **ikke** brudd på FSE |

**ELE3030 — nødnummer (pensumlinje for quiz):**

| Nummer | Bruk | ELE3030 / teoriprøven |
|--------|------|------------------------|
| **113** | **Medisinsk nødhjelp** (Akuttmedisin) | **Primært svar** ved strømskade, bevisstløshet, manglende normal pust, alvorlig skade |
| **110** | Brann | Ved **brann** etter arc/ulykke — **ikke** erstatning for 113 ved personskade |
| **112** | Politi / nødnummer (kan videresende) | **Ikke** førstevalg ved medisinsk nød — brukes ved **kriminalitet/trafikk/politibehov**; **113** er mer direkte for helse |

**Slik testes det:** Oppgaver om **«kollega bevisstløs etter støt»** → **113**. **«Ring 112»** er typisk **distraktor** når stem handler om **medisinsk** nød. **«Ring formann først»** er nesten alltid feil ved livstruende situasjon.

**ELE3030 — HLR (pensumlinje for quiz):**

| Kandidaten forventes å kunne | Kandidaten **ikke** forventes å kunne |
|------------------------------|--------------------------------------|
| **Når** starte HLR: **manglende normal pust** etter spenning borte og **113** ringt (eller parallelt) | Avansert triage, medisinsk diagnose |
| **At** HLR **ikke** startes før offer er **frigjort** fra spenning | Eksakt kompresjon-forhold som **eneste** fasit uten kontekst |
| **At** brystkompresjoner er **kjernen** i HLR | Full ambulanseprotokoll |

**Hands-only vs. 30:2:** ELE3030 tester **rekkefølge og indikasjon** mer enn kompresjon-forhold. **Norsk praksis** vektlegger **brystkompresjoner** (hands-only) for mange førstehjelpere. **30:2** gjelder der kandidaten er opplært i munn-til-munn. **Quiz-fasit:** **Start HLR ved manglende normal pust — følg 113/AMK instruks**; alternativ «HLR før spenning borte» er **alltid feil**.

---

## L1 — Personlig verneutstyr (PVU)

**Modul:** `verneutstyr-forstehjelp/personlig-verneutstyr`  
**Varighet:** 12 min  
**Regelverk:** AML § 4-2 (krav om verneutstyr) · forskrift om bruk av verneutstyr ⚠️ [VERIFISER: paragrafhenvisning] · FSE (sikker arbeidsmetode) · internkontrollforskriften · EN/IEC-standarder for isolert verneutstyr ⚠️ [VERIFISER: EN 60903 hansker · EN 61482 buevern ved utdyping]

---

### Hva må kandidaten kunne?

- Forklare **personlig verneutstyr (PVU/PPE)** og plassering i **tiltakshierarkiet** (siste forsvar)
- Velge **egnet PVU** til typiske elektrooppdrag (tavle, kabeltrekking, måling, rehab)
- Skille **vanlige arbeidshansker** og **isolerte vernehansker** — hva beskytter mot hva
- Kjenne **inspeksjon før bruk**: skader, fukt, utløpsdato, riktig kategori/klasse
- Forstå **isolert verktøy** (1000 V-merking) som supplement — ikke erstatning for avspenning
- Unngå P1-nivå «liste over hatt og sko» uten **hvorfor** og **når** — fokus på **scenario og feilvalg**

---

### Faglig teori

> **Phase 1 intro (`sikkerhet/verneutstyr`):** PVU nevnt i risikovurdering og FSE-kontekst — **liste over utstyr**. **Phase 2 her (`verneutstyr-forstehjelp/personlig-verneutstyr`):** **valg, inspeksjon, kategorier og eksamensfeil** — ikke repetere internkontroll kapittel for kapittel.

**Tiltakshierarki (montørperspektiv):**

```
1. Eliminere faren     → spenningsløst arbeid (FSE — `sikkerhet`)
2. Substituere         → annen metode/utstyr
3. Teknisk vern        → kapsling, avskjerming, lås (L2)
4. Organisatorisk      → to personer, SJA, opplæring
5. PVU                 → siste forsvar — når 1–4 ikke er nok alene
```

**PVU er forebygging** — det **begrenser ikke** skade etter strømgjennomgang på samme måte som førstehjelp (L4). PPE **reduserer sannsynlighet/alvor** ved feil, nærhet eller uforutsett hendelse — **ikke** «lisens» til å jobbe live.

**Typisk PVU ved elektroarbeid (lavspenning, bolig/næring):**

| Utstyr | Formål | Eksamen/notat |
|--------|--------|---------------|
| **Vernesko** (S3/S1P, stål/kompositt tupp) | Støt, fall, penetrering | Minimum på bygg/anlegg |
| **Vernebriller** | Støv, gnister, lysbue | Også ved boring/kapping |
| **Hørselvern** | Støy (bor, kappsag, trafo) | Ofte glemt på teori |
| **Hjelm** | Fallende gjenstander, støt | Bygg/næring — ikke «valgfritt» |
| **Arbeidsklær** | Synlighet, flamme ⚠️ [VERIFISER: krav ved arc/arbeid i EN 61482-kontekst] | Ikke løse klær ved roterende utstyr |
| **Isolerte hansker** | **Begrenset** elektrisk beskyttelse ved **riktig klasse** og intakt isolasjon | **Ikke** erstatning for avspenning |
| **Isolert verktøy** | Redusere kontaktfare ved unntaksarbeid | 1000 V merking — FSE-unntak, ikke standard rutine |

**Isolerte hansker — det montøren må vite:**

- Beskytter ved **riktig maks spenning** (klasse/kategori) og **intakt isolasjon**
- **Fuktige, hull, utløpt test** = **ikke bruk**
- **Vanlige hansker** (kutt, olje) = **null** elektrisk sjokkvern
- Ved **230 V bolig** er hovedregelen fortsatt **spenningsløst** — hansker er **siste supplement**, ikke «jeg tør å ta på spenning»

**Isolert verktøy:**

- Skaft/verktøy merket for **1000 V** (eller annen merking) brukes ved **arbeid ved spenning** som **unntak** etter FSE og virksomhetens rutiner
- **Inspeksjon:** sprekker i isolasjon, slitt merking, feil verktøy til spenning
- Modulgrense: **prosedyre for arbeid ved spenning** → `sikkerhet/arbeid-ved-spenning` — L1 tester **utstyr og forståelse**

**Integrasjon med andre moduler:**

| Spørsmål | I denne modulen | Utdypes i |
|----------|-----------------|-----------|
| «Hvilken hanske ved 230 V nær live?» | Isolert klasse + intakt — **ikke** vanlig hanske | L1 |
| «Første steg i tavle?» | **Ikke PVU** — avspenning | `sikkerhet/arbeid-ved-spenning` |
| «Hvem signerer SJA?» | **Ikke** — pek risiko | `sikkerhet/risikovurdering` |
| «§ 12 etter jobb?» | **Ikke** | `fel-generelt` |
| «Mål spenning før berøring?» | **Ikke** — avspenning + spenningsprøver | `maaling-feilsoking` |

---

### Hvorfor regelen finnes i praksis

De fleste **elektriske ulykker** skjer når **forebygging svikter** — feil plan, live arbeid uten grunn, dårlig verktøy, manglende PVU. PVU reduserer **konsekvens** av gnister, fall og **noen** kontaktsituasjoner, men **stopper ikke** hjertestans alene hvis strøm går gjennom kroppen ved tilstrekkelig tid og vei.

Arbeidsgiver skal **sørge for** og du skal **bruke** PVU der risikovurdering krever det (AML). **Du** skal **inspisere** før bruk — brukt, ødelagt PVU er verre enn ingen (falsk trygghet).

---

### Praktisk eksempel

**Scenario:** Lærling skal **trekke kabel** i **aktiv næringstavle** — kurser ved siden av er **live**. Formann sier: «Ta vanlige hansker og vær forsiktig.»

**Faglig vurdering (L1-perspektiv):**

1. **Første tiltak** er **ikke** hansker — det er **plan/avspenning/avskjerming** (FSE + L2)
2. **PVU minimum:** vernesko, briller, hjelm etter sted — **organisatorisk** og **teknisk** sikring før «bare forsiktig»
3. **Vanlige hansker** gir **ingen** sjokkvern — distraktor på eksamen
4. Skal det **unntaksvis** arbeides nær spenning: **isolert verktøy**, **isolerte hansker riktig klasse**, **to personer** ⚠️ [VERIFISER: virksomhetens FSE-rutine] — fortsatt **ikke** standard kabeltrekk i live tavle uten tiltak

**Konklusjon:** Montøren skal **stoppe** og kreve **ordentlig arbeidsplasssikring** — ikke akseptere «vanlige hansker» som elektrisk løsning.

---

### Typiske feil på teoriprøven

- Tror **PVU erstatter avspenning**
- Velger **vanlige hansker** som «elektrisk vern»
- Glemmer **inspeksjon** og **utløpsdato** på isolert utstyr
- Tror **vernesko** beskytter mot **strøm gjennom kroppen**
- Sier **«1000 V-verktøy = trygt på 230 V live»** uten FSE-unntak og rutine
- Velger **hørselvern** når oppgaven handler om **sjokk** (irrelevant distraktor)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Isolerte hansker = kan ta på spenning» | **Unntak**, riktig klasse, intakt — **spenningsløst** er hovedregel |
| «PPE er første tiltak» | **Siste** i hierarkiet — eliminer faren først |
| «All hanske er lik» | **Arbeid** vs **isolert** — helt forskjellig formål |
| «Briller er bare for slipering» | Også **gnister/lys bue** ved elektro |
| «PVU = FSE ferdig» | FSE = **hele** arbeidsmetode — PVU er **del** |

---

### Huskeregler

- **Spenningsløst først** — PVU **sist**
- **Vanlig hanske ≠ elektrisk vern**
- **Inspiser** isolert utstyr **hver gang**
- **Riktig PVU til riktig oppgave** — ikke «det vi hadde i bilen»

---

### Hva kandidaten må kunne på teoriprøven

- Plassere **PVU i hierarkiet** i scenario
- **Avvise** vanlige hansker som sjokkvern
- Velge **minimum PVU** til oppgave (tavle, bygg, rehab)
- Skille **forebygging (PVU)** og **skadebegrensning (førstehjelp)** — pek L4
- Gjenkjenne når oppgaven egentlig tester **avspenning** (`sikkerhet`) — ikke L1

---

### Oppsummering

L1 handler om **å velge og bruke PVU riktig** som **forebygging** — ikke om å «normalisere» live arbeid. På ELE3030: hvis alternativet sier «ta hansker og fortsett på spenning» — **nesten alltid feil** uten full FSE-unntaksramme. L2 tar **arbeidsplassen** rundt deg.

---

## L2 — Sikring av arbeidsplass

**Modul:** `verneutstyr-forstehjelp/arbeidsplass-sikring`  
**Varighet:** 12 min  
**Regelverk:** FSE · AML · internkontroll · bygg/HMS på arbeidsplass ⚠️ [VERIFISER: krav til avsperring på byggeplass etter gjeldende regelverk]

---

### Hva må kandidaten kunne?

- Beskrive **sikring av arbeidsområde** — fysisk, visuell og organisatorisk
- Skille **teknisk avskjerming** (kapsling, skjerm) og **informasjon** (skilt, tape, varsling)
- Forklare **adgangskontroll** — hvem skal **ikke** inn i faresonen
- Kjenne **prinsipp for LOTO/skilt** uten full prosedyre-dybde (P1 eier steg)
- Koble arbeidsplasssikring til **risikovurdering/SJA** (referanse P1)
- Forstå **nær-soner** ved live anlegg og **feil som inviterer uinviterte**

---

### Faglig teori

> **Modulgrense — `sikkerhet` (Phase 1):** Full **avspenning, låsing, merking, spenningsprøving og 5 sikkerhetsregler** → **`sikkerhet/arbeid-ved-spenning`**. **L2** tester **arbeidsplass rundt elektrikeren** — avsperring, skilt, orden, andre personer — **ikke** steg-for-steg LOTO-prosedyre. **Quiz-differensiering:** P1 = **«hvordan avspenne trygt»** · P2 L2 = **«hva mangler når hovedbryter er av uten lås / uvedkommende kan komme inn»**.

**Arbeidsplasssikring = forebygging** (L2) — beskytter **deg, kolleger, eier, barn** mot å komme inn i **farlig sone** eller utsette **live deler**.

| Tiltak | Eksempel | Formål |
|--------|----------|--------|
| **Fysisk avsperring** | Tape, gjerde, dør låst | Hindre uvedkommende |
| **Skilting** | «Fare — spenning», «Arbeid på anlegg» | Informere |
| **Avdekking** | Isolerte skjermer på live buss | Hindre utilsiktet berøring |
| **LOTO** | Hengelås på bryter + skilt | **Ingen** re-etablerer strøm under arbeid — **prosedyre** utdypes i `sikkerhet` |
| **Ryddighet** | Kabel, verktøy, belysning | Unngå fall og feilgrep |
| **To-personers prinsipp** | Observatør ved spesielt risiko | Organisatorisk sikring |

**FSE vs. arbeidsplasssikring:**

| | **FSE (arbeidsmetode)** | **Arbeidsplasssikring (L2)** |
|---|-------------------------|------------------------------|
| **Spørsmål** | Hvordan jobbe **sikkert** på/nær anlegg? | Hvordan **sikre området** rundt jobben? |
| **Eksempel** | Avspenn, mål, LOTO | Tape, skilt, lås dør til tavlerom |
| **Utdypes** | `sikkerhet` | Denne modulen |

**Typiske situasjoner:**

- **Tavlerom i næring** — dør **låst**, skilt ut, nøkkel hos montør
- **Bolig rehab** — informere eier: **ikke rør tavle**, barn holdes unna
- **Fellesareal** — arbeid etter arbeidstid eller avsperret sone
- **Kabelgrøft** — skilt, dekkluker, fallfare

---

### Hvorfor regelen finnes i praksis

Elektrikere jobber ofte **midt i andres hverdag** — eier, andre håndverkere, barn. **Live tavle uten avsperring** har forårsaket ulykker der **uvitende** personer slår på strøm eller berører anlegg. **LOTO** beskytter mot **bevisst/uvitende** re-etablering av spenning.

Ryddig arbeidsplass er **ikke** pedantikk — det er **forebygging** av fall, feil verktøy og feil kurs.

---

### Praktisk eksempel

**Scenario:** Montør bytter **12 kurser** i **butikk** etter stengetid. Hovedbryter **av**, hengelås + skilt «Elektro arbeider — ikke slå på». **Rengjøringspersonale** kommer med nøkkel «bare for å støvsuge».

**Riktig handling:**

1. **Stoppe** personale — området er **farlig sone**
2. **Verifisere** at ingen kan **re-etablere** spenning (LOTO intakt)
3. **Eskalere** til butikkleder — **organisatorisk** sikring manglet (nøkkel/varsling)
4. **Fortsette** først når **adgang** er kontrollert

**Feil:** «De passer på» uten fysisk/organisatorisk sperring — **L2-brudd**.

---

### Typiske feil på teoriprøven

- Tror **hovedbryter av** = arbeidsplass **sikret**
- Glemmer **skilt og lås** — bare «jeg vet den er av»
- Lar **eier/barn** være i rom med **åpen live tavle**
- Forveksler **ryddig bil** og **sikret anleggsplass**
- Velger **teknisk vern (RCD)** når spørsmålet er **fysisk avsperring**

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Slå av = ferdig sikret» | **LOTO + skilt + adgangskontroll** |
| «Skilt er nok uten lås» | Skilt **supplerer** — lås hindrer **handling** |
| «Bare jobber kjapt i tavle uten lås» | **FSE-brudd** — arbeidsplass usikret |
| «Eier kan gå fritt i eget hus» | **Informere og fysisk sperre** ved fare |
| «Arbeidsplass = verneutstyr» | **PVU** er på **person** — L2 er **område** |

---

### Huskeregler

- **Avspenning + LOTO + skilt** — ikke velg én
- **Ingen uvedkommende** i faresonen
- **Live deler** — avdekke eller avskjerme
- **Usikker adgang** → **stopp** jobben

---

### Hva kandidaten må kunne på teoriprøven

- Foreslå **konkrete tiltak** for scenario (butikk, bolig, tavlerom)
- Skille **LOTO** (metode) og **avsperring** (område) — begge relevante
- Gjenkjenne **organisatorisk** svikt (nøkkel, vaktmester, eier)
- **Ikke** dra inn **§ 12** eller **RCD-dimensjonering** — feil modul

---

### Oppsummering

L2 er **forebygging for andre og for deg** — fysisk og organisatorisk. Montøren skal **se hele rommet**, ikke bare koblingen. Full LOTO-prosedyre læres i **`sikkerhet/arbeid-ved-spenning`**; her tester eksamen **forståelse og prioritering** av **arbeidsområdet** — ikke «neste steg i avspenningsrutinen». L3 tar **hva som skjer** hvis forebygging svikter.

---

## L3 — Strømskader og skadevirkning

**Modul:** `verneutstyr-forstehjelp/stromskader`  
**Varighet:** 12 min  
**Regelverk:** FSE (forebygging) · medisinsk grunnforståelse ELE3030 · Norsk Førstehjelpsråd ⚠️ [VERIFISER: pensum dybde strømvei/AC vs DC]

---

### Hva må kandidaten kunne?

- Forklare **strømgjennomgang** vs. **statisk utladning** / **induksjon** (intro — ikke fysikk-dypdykk)
- Beskrive **faktorer som påvirker skade**: spenning, strøm, vei gjennom kroppen, tid, hudmotstand, fukt
- Skille **elektrisk sjokk**, **forbrenning**, **lys/bue-skade** og **fall** etter sjokk
- Forstå **forsinkede symptomer** — «føler seg OK» etter 230 V
- Skille **forebygging** (L1–L2, FSE) og **skadebegrensning** (L4) — **når** skade allerede skjedde
- Unngå å blande **anleggets tekniske vern** (RCD) med **kroppens skade**

---

### Faglig teori

**Strømgjennomgang:** elektrisk strøm passerer **gjennom kroppen** — ofte **hjertet** og **hjerner** er mest sårbare. **230 V AC** i fuktig miljø med god kontakt kan gi **dødelig** utfall.

**Strømvei (forenklet):**

```
Hånd → hånd     (farlig — tvers hjertet)
Hånd → føtt     (fortsatt farlig)
Fot → fot       (kan være alvorlig — avhengig av strøm)
Hode → kropp    (svært alvorlig)
```

**Faktorer montøren må kjenne (ELE3030):**

| Faktor | Påvirkning |
|--------|------------|
| **Spenning** | Høyere spenning → ofte høyere strøm ved samme kontakt |
| **Tid** | Lengre tid → større skade, lettere fibrillering |
| **Fukt** | Lavere hudmotstand → **mer strøm** |
| **Kontaktflate** | Fast grep på leder = verre |
| **Frekvens (50 Hz AC)** | Påvirker muskelkontraksjon — **kan «låse» grepet** |

**Typer skade:**

| Type | Mekanisme | Typisk tegn |
|------|-----------|-------------|
| **Elektrisk sjokk** | Strøm gjennom kropp | Bevisstløshet, hjertestans, pustestopp |
| **Elektrisk forbrenning** | Strøm + varme i vev | Inngangs-/utgangssår, dyp skade |
| **Lysbue/brannskade** | Arc — ekstrem varme | Brannskader hud, øyne |
| **Fall** | Muskler låser / besvimelse | Hodeskade, brudd — **sekundær** ulykke |
| **Indre skade** | Vev, nerver, hjerte | **Kan mangle synlig sår** |

**RCD og kropp (modulgrense):**

- **RCD** i anlegg **begrenser** strøm ved jordfeil — **forebygging/teknisk vern** (`fel-forskrifter`, `jording`)
- **RCD utløst** betyr **ikke** «personen er trygg uten vurdering» — **alltid** vurder skade
- Spørsmål om **skadevirkning** → **L3** — ikke «dimensjonér 30 mA»

**Forebygging vs. skadebegrensning:**

| | **Forebygging** | **Skadebegrensning** |
|---|-----------------|----------------------|
| **Når** | Før/f under kontrollert arbeid | Etter strømgjennomgang/ulykke |
| **Eksempler** | Avspenning, PVU, RCD, LOTO | Frakoble offer, HLR, 113 |
| **Leksjon** | L1, L2, FSE | L4 |
| **Regelverk** | FSE, AML, FEL (forsvarlig) | Førstehjelp, intern varsling |

---

### Hvorfor regelen finnes i praksis

Montører undervurderer **230 V** fordi det er «hverdagsstrøm». **Lav spenning er ikke lav risiko** når strøm går **gjennom hjertet**. **Forsinkede arytmier** og **indre forbrenning** gjør at offer **ikke** skal sendes hjem uten **vurdering av helsepersonell** — **113/AMK avgjør** transport til lege/sykehus.

Forståelse av **skadevirkning** gjør at montøren **tar førstehjelp alvorlig** (L4) og **ikke** bagatelliserer «han krabbet jo opp».

---

### Praktisk eksempel

**Scenario:** Kollega berører **feilaktig live** klemme i tavle. **RCD utløser**. Kollega sier: «Det stakk litt — jeg er fin.»

**Faglig vurdering (L3 → L4-kobling):**

1. **RCD utløst** = **strøm har gått** — **ikke** «null skade»
2. **Mulig hjertepåvirkning** uten synlig sår
3. **Riktig:** **Stopp arbeid**, **113**, **vurder HLR/bevissthet**, **følg 113/AMK** om videre behandling/sykehus
4. **Feil:** «RCD reddet deg — vi fortsetter»

**Konklusjon:** **Skadebegrensning** starter med **alvorlighetsforståelse** — ikke «det gikk bra»-antagelse.

---

### Typiske feil på teoriprøven

- Tror **230 V ikke kan drepe**
- Tror **RCD = ingen skadevurdering**
- Forveksler **brannskade** og **sjokk** — ulik førstehjelp-prioritet
- Glemmer **fallskade** etter sjokk
- Sier **«statisk støt = strømgjennomgang»** uten skille (intro-nivå: statisk er **vanligvis** annen mekanisme — ⚠️ [VERIFISER: pensumformulering])

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Liten støt = ufarlig» | **Vurder strømvei, tid, fukt** |
| «Bare brannsår synlig» | **Indre skade** mulig |
| «RCD tok det — ingen 113» | **Alltid** vurder **strømgjennomgang** alvorlig |
| «Høyspenning = eneste fare» | **Lavspenning** dreper ofte i bolig/næring |
| «Skade = bare når person dør» | Overlevende kan ha **permanent skade** |

---

### Huskeregler

- **230 V kan drepe**
- **Strømvei og tid** avgjør alvor
- **RCD utløst** → **antatt kontakt** — vurder skade
- **Ingen synlig skade** ≠ **ingen fare**

---

### Hva kandidaten må kunne på teoriprøven

- Forklare **hvorfor** offer **skal vurderes av helsepersonell** etter mistenkt strømgjennomgang — **113/AMK**, ikke «send hjem hvis personen går»
- Skille **forebygging** og **skadebegrensning** i scenario
- Navngi **minst to skadetyper** (sjokk, brann, fall)
- **Ikke** svare **verndimensjonering** når spørsmålet er **medisinsk/skade**

---

### Oppsummering

L3 gir **faglig grunn** til **hvorfor L4 er så streng**. Eksamen tester ofte **«kollega sier han er OK»** — riktig svar er **nesten aldri** «fortsett jobben». L4 tar **handling**.

---

## L4 — Førstehjelp ved elulykker

**Modul:** `verneutstyr-forstehjelp/forstehjelp-elulykker`  
**Varighet:** 12 min  
**Regelverk:** Førstehjelp (generell) · AML opplæring · FSE (forebygging — **ikke** erstatning)

---

### Hva må kandidaten kunne?

- Beskrive **prioritert sekvens** ved **påvist/mulig strømgjennomgang**
- **Frakoble spenning** eller **skille offer** — **uten** å selv bli offer
- **Ringe 113** ved strømskade, bevisstløshet eller manglende normal pust (se modulheader — **113**, ikke 112, ved medisinsk nød)
- Vurdere **bevissthet og pust** — starte **HLR** ved **manglende normal pust** (brystkompresjoner; 30:2 dersom opplært i munn-til-munn)
- Kjenne **AED** (hjertestarter) som supplement
- Skille **FSE-krav** (unngå ulykke) og **førstehjelp** (når ulykke skjedde)
- **Ikke** gi «medisinsk overbehandling» utover ELE3030 — ingen avansert triage

---

### Faglig teori

> **Modulgrense:** FSE **kapittel om arbeidsmetode** = **forebygging**. **L4** = **skadebegrensning** etter hendelse. **Førstehjelp erstatter ikke** brudd på FSE — men **reduserer dødelighet** når ulykke skjer.

**Prioritert sekvens (ELE3030 — elulykke):**

```
1. Egen sikkerhet          — ikke bli offer #2
2. Frakoble spenning       — vern, hovedbryter, nødstop (hvis trygt)
   ELLER skille offer      — isolerende gjenstand (tre, plast) — IKKE metall
3. Ring 113                — medisinsk nød ved strømgjennomgang / bevisstløs / alvorlig skade
4. Bevissthet og pust      — se D-RS/ABCDE under
5. HLR                     — ved manglende normal pust (brystkompresjoner; etter 113)
6. AED                     — hvis tilgjengelig og opplært
7. Brannskade              — kjøle med vann, dekke til, **ikke** punkter blærer
8. Overvåk                 — til helsepersonell overtar
9. Helsepersonell          — etter mistenkt strømgjennomgang: **113/AMK avgjør** transport
```

**D-RS og ABCDE (ELE3030-nivå):**

| Akronym | Betydning | Montørens handling |
|---------|-----------|-------------------|
| **D** — Danger | Fare for deg | **Ikke** gå inn før spenning er borte / trygt |
| **R** — Response | Respons | Rop, rist forsiktig — **ikke** berør med spenning på |
| **S** — Send for help | Send hjelp | **113** — oppgi strømskade, sted, antall |
| **A** — Airway | Luftvei | Sørg for fri luftvei (intro) |
| **B** — Breathing | Pust | Sjekk **normal pust** — **HLR** hvis ikke |
| **C** — Circulation | Sirkulasjon | Stopp kraftig blødning (intro) |
| **D** — Disability | Bevissthet/nevrologi | Noter endring til 113 |
| **E** — Exposure | Eksponering | Dekk til, unngå nedkjøling — **ikke** overbehandle |

> **Modulgrense — `maaling-feilsoking`:** Ved **pågående ulykke** med person i kontakt med spenning er **frigjøring og 113** riktig — **ikke** «mål spenning med multimeter på offer/tavle først». Måling er **feilsøking etter avspenning** — se `maaling-feilsoking`.

**Hva du IKKE gjør:**

| Feil | Hvorfor |
|------|---------|
| **Berøre offer** mens spenning kan være på | Du blir **offer #2** |
| **Metall** for å skyve bort | Leder strøm |
| **Anta OK** fordi personen går | **Forsinket hjerteskade** |
| **Gi drikke** til bevisstløs | Kvelningsfare |
| **Stoppe ved 113** uten HLR når pust mangler | **Minutter teller** |

**FSE vs. førstehjelp — eksamenskjerne:**

| | **FSE / forsvarlig arbeid** | **Førstehjelp** |
|---|----------------------------|-----------------|
| **Mål** | **Unngå** kontakt med spenning | **Redde liv** etter kontakt |
| **Typisk spørsmål** | «Første steg før arbeid i tavle?» | «Hva gjør du når kollega er lammet i tavle?» |
| **Riktig svar-type** | Avspenn, LOTO, mål | **Slå av / skille**, **113**, HLR ved manglende pust |
| **Modul** | `sikkerhet`, `fel-generelt` L4 | **Denne modulen L4** |

> **Modulgrense — `fel-generelt`:** **FEL/FSE** = **forsvarlig anlegg og arbeidsmetode** (forebygging). **Førstehjelp** = **når skade skjedde**. Spørsmål «første steg **før** jobb i tavle» → **`sikkerhet`** / **`fel-generelt` L4** — **ikke** HLR/113.

**To-personers situasjon:**

- **En** frakobler/skilr — **en** ringer 113 / starter HLR når trygt
- **Ro** og **klare roller** — panikk = feil rekkefølge

---

### Hvorfor regelen finnes i praksis

**Offer #2** (redningsperson som selv får strøm) er en **klassisk** dødsårsak — ofte **sterkere** emosjonell impuls enn faglig disiplin. **113 og HLR** er **skadebegrensning** når **forebygging** allerede har sviktet.

Elektrobransjen forutsetter **grunnleggende førstehjelp** — ikke fordi FSE er valgfritt, men fordi **residual risiko** alltid finnes.

---

### Praktisk eksempel

**Scenario:** Montør finner **eier** bevisstløs med **hånden på live stikk** i garasje. Vern **ikke** utløst (defekt installasjon).

**Riktig sekvens:**

1. **Ikke** gripe eieren direkte
2. **Slå av** passende vern / hovedbryter — **hvis trygt og kjent**
3. Hvis **ikke** trygt: **skille** med **isolerende** gjenstand
4. **113** — oppgi **strømskade**, adresse, antall personer
5. Sjekk **pust** — **HLR** hvis nødvendig
6. **AED** hvis tilgjengelig
7. **Følg 113/AMK** — offer skal **vurderes av helsepersonell** etter strømgjennomgang; **«send hjem fordi personen går»** er feil på eksamen

**Feil svar på eksamen:** «Måle med multimeter først» — **feil modul og feil prioritet**.

---

### Typiske feil på teoriprøven

- **Berøre offer** før spenning borte
- **HLR før** spenning frakoblet (offer #2-risiko)
- **Glemme 113**
- «**Kollega kan gå** — da er alt OK»
- Velge **FSE avspenning-prosedyre** når person **allerede** er skadet — riktig er **førstehjelp**, ikke «neste steg i jobben»
- **Punktere blærer** ved brannskade

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Grip og dra» | **Frakoble/skilr først** |
| «Ring formann først» | **113** ved livstruende |
| «Mål spenning på offer» | **Absurd prioritet** — frakoble |
| «FSE = førstehjelp» | **Ulike** faser — forebygg vs. akutt |
| «Ring 112 ved strømskade» | **113** — medisinsk nød |
| «Bare bandasje på finger» | **Strøm** kan ha **skadet hjerte** — **helsepersonell** |

---

### Huskeregler

- **Du skal ikke bli offer #2**
- **Slå av / skille** — **deretter** HLR
- **113** ved strømgjennomgang — **ikke 112** som medisinsk førstevalg
- **HLR** ved manglende normal pust — **etter** spenning borte
- **113/AMK** avgjør videre behandling etter strøm gjennom kroppen

---

### Hva kandidaten må kunne på teoriprøven

- **Sortere** steg i riktig rekkefølge (scenario)
- **Avvise** berøring før spenning borte
- Skille **FSE-spørsmål** og **førstehjelp-spørsmål** i samme case (L6)
- Kjenne **HLR-indikasjon** (manglende normal pust — **ikke** ratio som eneste fasit)
- **Ikke** blande **multimeter** og **HLR**

---

### Oppsummering

L4 er **skadebegrensning** — det montøren **må** kunne selv om **målet** er å **aldri** trenge det. På ELE3030: **spenning bort → 113 → pust → HLR ved behov**. Montøren **stiller ikke medisinsk diagnose** — **bistår, varsler, følger 113**. L5 tar **hva som skjer etterpå** organisatorisk.

---

## L5 — Beredskap, varsling og rapportering

**Modul:** `verneutstyr-forstehjelp/beredskap-varsling`  
**Varighet:** 12 min  
**Regelverk:** AML · internkontrollforskriften · Arbeidstilsynet (meldeplikt arbeidsgiver) · meldeplikt ved arbeidsulykke ⚠️ [VERIFISER: alvorlighetsgrenser i gjeldende forskrift]

---

### Hva må kandidaten kunne?

- Forklare **nær-ulykke (near miss)** vs. **ulykke** vs. **alvorlig ulykke**
- Beskrive **hvem som varsles** internt (formann, HMS, faglig ansvarlig) og **eksternt** (113 ved liv; Arbeidstilsynet via **arbeidsgiver** ved meldeplikt)
- Skille **førstehjelp (L4)** og **rapportering/dokumentasjon (L5)**
- Kjenne **montørens rolle ved ulykke**: **sikre**, **varsle**, **gi førstehjelp** — **ikke** medisinsk diagnose eller Arbeidstilsynet som første ekstern kontakt
- Kjenne **elementer i ulykkesrapport**: hva skjedde, når, hvor, hvem, tiltak, årsak (forenklet)
- Forstå **beredskap på arbeidsplass**: førstehjelpsskrin, AED, nødnummer, møteplass ⚠️ [VERIFISER: krav til førstehjelpsutstyr på byggeplass]
- Koble **K08** — dokumentasjon av hendelse uten å duplisere **FEL § 14** (det eier `fel-generelt`)

---

### Faglig teori

**Faser etter hendelse:**

```
Akutt (L4)     → redde liv — minutter
Stabilisering  → helsepersonell overtar
Varsling (L5)  → intern/ekstern melding
Oppfølging     → rapport, årsak, tiltak — hindre gjentakelse
```

**Intern varsling (typisk elektrobedrift):**

| Hvem | Når |
|------|-----|
| **Kollega/nærmeste leder** | Umiddelbart ved ulykke |
| **HMS / verneombud** | Ved skade, near miss, FSE-brudd |
| **Faglig ansvarlig** | Ved faglig avvik, mulig FEL-brudd |
| **Arbeidsgiver** | Meldeplikt videre |

**Near miss — hvorfor rapportere:**

- **Ingen skade denne gangen** — men **neste gang** kan det dø
- **Læring** for bedrift og bransje
- **Ikke** «snakk ikke om det» — **internkontroll** krever **systematisk** oppfølging (P1 intro — L5 tester **elektrikerens plikt**)

**Montørens rolle ved ulykke (ELE3030):**

| Montøren **gjør** | Montøren **gjør ikke** |
|-------------------|-------------------------|
| **Sikrer** egen og andres sikkerhet (spenning borte, avsperre) | **Medisinsk diagnose** eller avansert behandling |
| **Varsler 113** ved liv og helse | Ringer **Arbeidstilsynet** som **første** ekstern kontakt ved akutt ulykke |
| **Gir førstehjelp** innen opplæring (L4) | **Skjuler** near miss eller FSE-brudd |
| **Varsler internt** (formann, HMS) og **medvirker** til rapport | Erstatning for **arbeidsgivers** meldeplikt til tilsyn |
| **Dokumenterer fakta** ærlig (K08) | Skylder på offer |

**Ekstern varsling (ELE3030-nivå):**

| Mottaker | Typisk situasjon | Hvem ringer |
|----------|------------------|-------------|
| **113** | Liv og helse — strømskade, bevisstløs, manglende pust | **Montør/nærværende** — **L4** |
| **110** | Brann etter arc/ulykke | Nærværende ved **brann** |
| **112** | Politi, kriminalitet, trafikk — **ikke** medisinsk førstevalg | Ved **ikke-medisinsk** nød |
| **Arbeidstilsynet** | **Alvorlig** arbeidsulykke — meldeplikt | **Arbeidsgiver** — montør **medvirker** |
| **DSB/tilsyn (FEL)** | Melding om **anlegg** (§ 14) | **Virksomhet** — **`fel-generelt` L2** |

**FEL § 14 vs. L5 (modulgrense — `fel-generelt`):**

- **§ 14** = **melding om elektrisk anlegg** til tilsyn ved **nytt/endret** anlegg — **`fel-generelt` L2** — **ikke** personskade
- **L5** = **arbeidsulykke/HMS/near miss** — **ikke** «meld ny kurs til DSB»
- **Quiz:** «Kollega får støt — meld § 14?» → **feil modul**. «Near miss live-kontakt — rapporter?» → **L5**

**Dokumentasjon (K08-delvis):**

- **Kort**, **sannferdig**, **rask** — hvem, hva, hvor, tid, tiltak
- **Ikke** skylde på offer — **fakta**
- Brukes til **forebygging** — ikke straff montør for å ha **meldt** near miss

---

### Hvorfor regelen finnes i praksis

Ulykker **gjentar seg** uten **varsling og læring**. **Near miss** der «ingen ble skadet» ved **nesten** live-kontakt er **gratis lærdom** — hvis **rapportert**. **Skjulte** hendelser er **bransjens** største tapskilde.

Arbeidsgiver har **meldeplikt** til **Arbeidstilsynet** ved **alvorlige** arbeidsulykker (død, varig skade, masseskade m.m. — ⚠️ [VERIFISER: gjeldende terskel]) — montøren har **plikt til å medvirke**, **varsle internt** og **ikke skjule** FSE-brudd. **113 først** ved livstruende — **aldri** bytte rekkefølge for å «melde tilsyn».

---

### Praktisk eksempel

**Scenario:** Lærling **nesten** berører **live buss** — formann **rekker** og stopper. **Ingen skade**. Formann sier: «Det blir mellom oss — du lærte.»

**Riktig (L5):**

1. **Near miss** skal **rapporteres** i **internkontrollsystem**
2. **Årsak:** live arbeid? manglende LOTO? dårlig avskjerming?
3. **Tiltak:** opplæring, endret rutine, **ikke** «pass på deg»
4. **Faglig ansvarlig/HMS** involveres

**Feil:** Skjule hendelse — **neste gang** er det **113-situasjon**.

---

### Typiske feil på teoriprøven

- Tror **near miss ikke skal meldes**
- Forveksler **113** og **Arbeidstilsynet** (når ringer hvem)
- Tror **§ 14 FEL** = **ulykkesrapport**
- Glemmer **intern** varsling — hopper til **ekstern**
- Sier **«dokumentasjon = § 12»** ved **personskade**

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Ingen skade = ingen rapport» | **Near miss** — **ja** |
| «Montør ringer Arbeidstilsynet først» | **113** ved liv — **Arbeidsgiver** melder videre |
| «FEL § 14 ved elektroskade» | **Feil tema** — HMS/ulykke |
| «Skylde lærling — da er saken lukket» | **Systemtiltak** — **ikke** personjakt |
| «Beredskap = PVU i bilen» | **AED, skrin, rutiner, nummer** |

---

### Huskeregler

- **Near miss** meldes — **læring**
- **113** = liv — **intern rapport** = system
- **§ 14 FEL** ≠ **ulykkesrapport**
- **Dokumenter fakta** — forebygg gjentakelse

---

### Hva kandidaten må kunne på teoriprøven

- Skille **113**, **112** (distraktor medisinsk), **intern HMS** og **FEL § 14**
- Forklare **montørens rolle**: sikre, varsle, førstehjelp — **ikke** diagnose/Arbeidstilsynet først
- Forklare **hvorfor** near miss rapporteres
- Foreslå **minst tre** opplysninger i **ulykkesrapport**
- Gjenkjenne **K08**-scenario (dokumentasjon) uten **§ 12**-distraktor

---

### Oppsummering

L5 er **organisatorisk skadebegrensning på lang sikt** — **etter** L4 har reddet liv. Montøren **rapporterer ærlig** og **bistår** — bedriften **endrer system** og **melder** til tilsyn der plikt. L6 samler **eksamen**.

---

## L6 — Typiske eksamensoppgaver og feil

**Modul:** `verneutstyr-forstehjelp/eksamen-feil-verneutstyr`  
**Varighet:** 12 min  
**Regelverk:** Integrert repetisjon L1–L5 · ELE3030 mønster

---

### Hva må kandidaten kunne?

- Gjenkjenne **ELE3030-mønstre** for verneutstyr og førstehjelp
- **Eliminere distraktorer** fra **FSE-prosedyre**, **FEL**, **vern**, **måling**
- Bruke **5-stegs sjekkliste** for denne modulen
- Skille **forebygging** og **skadebegrensning** i **samme scenario**
- **Modulgrense-tabell** — peke **avspenning** til `sikkerhet`, **§ 12** til `fel-generelt`

---

### Faglig teori

**ELE3030 mønster — verneutstyr og førstehjelp:**

| Type | Eksempel |
|------|----------|
| **PVU-valg** | «Hva er minimum på byggeplass ved kapping?» |
| **Hierarki** | «Første tiltak mot sjokkfare?» → **ikke** hansker |
| **Arbeidsplass** | «Hva mangler når hovedbryter er av uten lås?» |
| **Skadevirkning** | «RCD utløste — kollega OK?» |
| **Førstehjelp** | «Bevisstløs i tavle — rekkefølge?» |
| **Varsling** | «Near miss — rapporteres?» |
| **Modulgrense** | «Første steg før bytte vern?» → **`sikkerhet`** (avspenn) |

**5-stegs sjekkliste (verneutstyr-scenario):**

1. **Fase** — **forebygging** eller **skade allerede skedd**?
2. **Faretype** — sjokk, brann, fall, organisatorisk?
3. **Riktig tiltak** — hierarki / førstehjelp / varsling
4. **Feil modul** — er det **`sikkerhet`**, **`fel-generelt`**, **`vern`**, **`maaling-feilsoking`**?
5. **Eliminer** «hansker først», «mål offer», «§ 12», «Ring 112» (medisinsk), «B16» uten grunn

**Fase-markør i stem (quiz-design):**

| Stem inneholder | Riktig modul | Eksempel-svar |
|-----------------|--------------|---------------|
| «**Før** arbeid i tavle» / «første steg **planlegging**» | `sikkerhet` / `fel-generelt` L4 | Avspenn, LOTO |
| «**Kollega bevisstløs**» / «**får støt**» / «**RCD utløste**» | **Denne modulen** L3–L4 | 113, frigjøring, HLR |
| «**Finn feil** på kurs» / «mål spenning» | `maaling-feilsoking` | Avspenning + spenningsprøver |
| «**Near miss**» / «**rapportere**» | L5 | Intern HMS — **ikke** § 14 |

**Modulgrense-tabell (L6):**

| Tema | **verneutstyr-forstehjelp** | **Annen modul** |
|------|:---------------------------:|-----------------|
| PVU-valg og inspeksjon | ✅ | |
| Arbeidsplass avsperring/skilt | ✅ | |
| Strømskade, symptomer, RCD+person | ✅ | |
| Førstehjelp ved elulykke | ✅ | |
| Near miss, ulykkesrapport (intro) | ✅ | |
| Full avspenning, LOTO, 5 regler | ⚠️ prinsipp | `sikkerhet/arbeid-ved-spenning` |
| SJA, risikomatrise detalj | ⚠️ pek | `sikkerhet/risikovurdering` |
| FEL § 9, § 12, § 14 anlegg | ❌ | `fel-generelt` |
| RCD 30 mA krav, § 20–21 | ❌ | `fel-forskrifter` |
| Iz, In, B/C/D | ❌ | `vern-selektivitet` |
| Multimeter CAT, måleprosedyre | ❌ | `maaling-feilsoking` |
| «Mål offer/tavle» ved **pågående** personskade | ❌ | **L4** — frigjøring/113 først |

> **Modulgrense — tre moduler, samme ord, ulikt svar:** **«Første steg i tavle»** (planlegging) → **`sikkerhet`** · **«Kollega lammet i tavle»** (ulykke) → **L4** · **«230 V på stikk — trygt å måle?»** (feilsøking) → **`maaling-feilsoking`**. **Les fase før du svarer.**

**Typiske distraktorer:**

| Distraktor | Hvorfor feil |
|------------|--------------|
| «Ta isolerte hansker og jobb live» | **Unntak** — ikke standard svar |
| «Mål spenning på person» | **Førstehjelp**-prioritet — **`maaling`** kun etter avspenning |
| «Ring 112» (medisinsk nød) | **113** er riktig ved strømskade |
| «Signer § 12» | **FEL doc** — ikke akutt |
| «Bytt til større vern» | **Vern** — ikke førstehjelp |
| «Near miss — ingen handling» | **Brudd** på internkontroll |

**Forebygging vs. skadebegrensning — integrert case:**

**Scenario:** «Montør får **støt** i tavle. Hva er **første** riktige handling **for kollega** som ser det?»

| Alternativ | Fase | Vurdering |
|------------|------|-----------|
| «Slå av strøm / skille offer» | Skadebegrensning | ✅ **L4** |
| «Hent isolerte hansker til montør» | Forebygging feilplassert | ❌ |
| «Fullfør jobben før pause» | — | ❌ |
| «Mål tavle» | Feil modul | ❌ |
| «Melde § 14 til DSB» | Feil modul/tema | ❌ |

---

### Hvorfor regelen finnes i praksis

Eksamen **blander** «sikker jobb» og «ulykke skjedde» i **ett avsnitt**. Montøren må **lese om det skjer før eller etter** skade — **samme ord** (tavle, 230 V) — **ulikt svar**.

---

### Praktisk eksempel

**Integrert scenario (eksamenstype):**

«Lærling **nesten** berører live klemme. **Ingen skade**. Formann vil **ikke** skrive rapport. **Hva er riktig?»

**Eliminering:**

| Alternativ | Vurdering |
|------------|-----------|
| «OK — ingen skade» | ❌ **Near miss** (L5) |
| «Rapporter near miss — vurder LOTO/avskjerming» | ✅ **L5 + L2** |
| «Opplæring i HLR» | ❌ **Irrelevant** distraktor |
| «Eier signerer § 12» | ❌ **FEL** distraktor |
| «Bytt RCD til 10 mA» | ❌ **Vern** distraktor |

---

### Typiske feil på teoriprøven

- Svarer **FSE-prosedyre** når **førstehjelp** er spurt
- Svarer **førstehjelp** når **«første steg før arbeid»** er spurt
- Velger **PVU** når **LOTO** er riktig
- Glemmer **113** / **near miss**
- **Modulblind** — drar inn **NEK/vern** uten grunn

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «All sikkerhet = denne modulen» | **FSE-dybde** = `sikkerhet` |
| «All skade = HLR først» | **Spenning bort** før HLR |
| «L6 = nytt stoff» | **Integrasjon L1–L5** |
| «FEL = førstehjelp» | **FEL** = forsvarlig **anlegg** |
| «PVU = beredskap ferdig» | **AED, rapport, rutiner** (L5) |

---

### Huskeregler

- **Les fase:** før eller etter skade?
- **5 steg:** Fase → Fare → Tiltak → Modul → Eliminer
- **113** ved liv — **112** distraktor medisinsk — **rapport** ved near miss
- **Feil modul** = feil svar — uansett «nesten riktig»

---

### Hva kandidaten må kunne på teoriprøven

- Løse **minst én** oppgave per **L1–L5-type**
- **Modulgrense** — avvise **§ 12/vern/måling** i ren PVU/førstehjelp-stem
- **Sortere** førstehjelp-steg
- **Near miss** — alltid **rapportere**
- **Forebygging vs. skadebegrensning** i **ett** avsnitt

---

### Oppsummering

L6 er **integrasjon og eksamenstaktikk**. Modulen gir montøren **praktisk verneutstyr, arbeidsplasssikring, skadeforståelse, førstehjelp og varsling** — **uten** å erstatte **FSE** (`sikkerhet`) eller **FEL** (`fel-generelt`). På ELE3030: **klassifiser fase og modul**, **eliminer distraktor**.

---

## Moduloppsummering

| Leksjon | Kjerne | K05 | K08 |
|---------|--------|:---:|:---:|
| L1 Personlig verneutstyr | Hierarki, valg, inspeksjon, isolert utstyr | ✅ | |
| L2 Arbeidsplass-sikring | Avsperring, skilt, LOTO-prinsipp, adgang | ✅ | |
| L3 Strømskader | Strømvei, skadetyper, RCD+person, forsinket skade | ✅ | |
| L4 Førstehjelp elulykker | Frakoble, 113, HLR, AED — skadebegrensning | ✅ | |
| L5 Beredskap og varsling | Near miss, rapport, intern/ekstern | ✅ | ✅ |
| L6 Eksamen og feil | Sjekkliste, modulgrense, forebygging vs. akutt | ✅ | ✅ |

**Neste steg (utenfor dette dokumentet):** Quiz-produksjon → mikroleksjoner → seed for `verneutstyr-forstehjelp`.

**Status v1.0.1:** **KLAR FOR QUIZ** — se [THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md)

---

## Relatert Phase 1 (ikke dupliser i quiz)

| P1-modul / leksjon | Full sti (eksempel) | P1 dekker | P2 `verneutstyr-forstehjelp` tester i stedet |
|--------------------|---------------------|-----------|-----------------------------------------------|
| `sikkerhet` / `risikovurdering` | `sikkerhet/risikovurdering` | Sannsynlighet × konsekvens, SJA intro | **PVU som siste tiltak**, **near miss** (L1/L5) |
| `sikkerhet` / `arbeid-ved-spenning` | `sikkerhet/arbeid-ved-spenning` | FSE, avspenning, LOTO steg | **Arbeidsplass + førstehjelp** — **ikke** full 5-regler-prosedyre |
| `sikkerhet` / `internkontroll-hms` | `sikkerhet/internkontroll-hms` | Bedriftssystem | **Rapportering** etter hendelse (L5) |
| `sikkerhet` / `verneutstyr` | `sikkerhet/verneutstyr` | PVU-liste (kort) | **Valg, inspeksjon, hierarki, feilvalg** (L1) |
| `sikkerhet` / `forstehjelp-strom` | `sikkerhet/forstehjelp-strom` | Slå av, 113 (kort) | **Full sekvens, offer #2, integrasjon** (L3–L4) |
| `fel-generelt` L4 | `fel-generelt/arbeid-pa-elektriske-anlegg` | FEL↔FSE prinsipp | **FSE vs. førstehjelp fase** — **ikke** § 9/§ 12 |

---

## Referanser

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T05
- [THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_CORRECTIONS.md) · [THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md)
- [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) M02 — Phase 1 slug `sikkerhet/verneutstyr`, `sikkerhet/forstehjelp-strom`
- [THEORY_FEL_GENERELT_PHASE2.md](./THEORY_FEL_GENERELT_PHASE2.md) — FEL↔FSE, modulgrense
- [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) — sikkerhet før måling (modulgrense)
- [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) — risikovurdering, tiltakshierarki
- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md) — tidlig PVU/førstehjelp-utkast (supersedes for Phase 2)
- FSE — Forskrift om sikkerhet ved arbeid i og ved elektriske anlegg
- AML — Arbeidsmiljøloven
- Internkontrollforskriften
- Norsk Førstehjelpsråd / Røde Kors — førstehjelp ⚠️ [VERIFISER: offisiell kilde i pensum]
