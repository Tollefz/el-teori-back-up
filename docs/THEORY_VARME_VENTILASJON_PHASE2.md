# El-Teori — Varme og ventilasjon Phase 2

**Versjon:** 1.0.2  
**Dato:** 2026-06-14  
**Korreksjoner:** [THEORY_VARME_VENTILASJON_CORRECTIONS.md](./THEORY_VARME_VENTILASJON_CORRECTIONS.md) (v1.0.0 → v1.0.1) · **Quiz-plan v1.0.2:** 20 spørsmål ([EXAM_PRIORITY.md](./EXAM_PRIORITY.md))  
**Sprint:** Phase 2 — Varme og ventilasjon Theory Production  
**Modul:** `varme-ventilasjon`  
**Status:** **KLAR FOR QUIZ** (teori) · quiz-utkast: [QUIZ_DRAFT_VARME_VENTILASJON.md](./QUIZ_DRAFT_VARME_VENTILASJON.md)  
**Kompetansemål (autoritativ for modulen):**

| Kode | Rolle i `varme-ventilasjon` | Typiske leksjoner |
|------|----------------------------|-------------------|
| **K05** | Fagmessig utførelse — velge, montere, koble og sette i drift riktig varme- og ventilasjonsutstyr | L1–L5 |
| **K06** | Energieffektiv drift — termostat, soner, styring, varmegjenvinning og fornuftig energiøkonomi | L1, L2, L4, L6 |
| **K08** | Delvis — dokumentere valg, merking, enkel planlegging mot tegning/kursfortegnelse | L2, L3, L5, L6 |

> **Metadata (autoritativ for seed/quiz):** Bruk `competence_refs` per leksjon — se moduloppsummering. Modulen mapper **K05 + K06 + K08 (delvis)**. [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) synkroniseres ved quiz-fase (T15 listet opprinnelig kun K06 og eldre slug-navn).

**Kilde:** [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T15 · [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) (P, Ib, kWh) · [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) (modulgrense) · NEK 400-7-712 · NEK 400-7-701 · TEK17 (oversikt) ⚠️ [VERIFISER: gjeldende krav til ventilasjon og energi for ELE3030]

**Modulavgrensning:** `varme-ventilasjon` = **varmegrunnlag, elektrisk oppvarming, ventilasjonsgrunnlag, styring/regulering, feilsøking og eksamenseliminasjon på ELE3030-nivå**. **Ikke** dimensjonering av ventilasjonsanlegg (luftmengder, kanalstørrelser, trykkfall). **Ikke** VVS-prosjektering. **Ikke** varmepumpeberegninger (COP, SCOP, kuldekjøring). **Ikke** avansert automasjon, **ikke** KNX, **ikke** DALI. Dybde **strøm/effekt/Ib/kWh** ligger i `vekselstrom-effekt`; **kabel/vern/In** i `installasjon` og `vern-selektivitet`; **måleprosedyre** i `maaling-feilsoking`; **symboler** i `kretsskjemaer-symboler`.

**Scope:** Kun teori. Ingen SQL. Ingen quiz. Ingen seed.

**Forutsetninger (Phase 1):** `grunnleggende-elektrisitet/effekt-energi` · `installasjon/inntak-kurser` (intro) · `installasjon/kabel-dimensjonering` (intro) · `installasjon/fordelingstavle` (intro). **Ingen dedikert P1-modul `varme-ventilasjon`** — P1-dekning ligger i **effekt/energi** (watt, kWh) og **inntak** (kurser og last intro).

**Verifikasjonskonvensjon:** Påstander merket `⚠️ [VERIFISER: …]` krever kontroll mot gjeldende NEK 400, TEK17, produsentdata og ELE3030-pensum før publisering i app.

**Phase 2 vs. Phase 1:** P1 introduserte at **ovn og varme er last**, **watt og kWh**, og at **store varmelaster kan kreve egen kurs**. Denne modulen går **dypere** i **varmeoverføring, elektriske varmesystemer, ventilasjonsprinsipper, styring, inneklima, energiøkonomi og feilsøking** — **ikke** «hva er en ovn» alene, **ikke** full kabeltabell (installasjon-modul).

| # | Slug | Tittel |
|---|------|--------|
| L1 | `varmeprinsipper` | Varmeprinsipper og energi i bygg |
| L2 | `elektrisk-oppvarming` | Elektrisk oppvarming — panelovn, varmekabel og gulvvarme |
| L3 | `ventilasjon-grunnlag` | Ventilasjon — tilluft, avtrekk og inneklima |
| L4 | `styring-og-regulering` | Styring, termostat og energiøkonomi |
| L5 | `feilsoking-varme-ventilasjon` | Feilsøking i varme- og ventilasjonsinstallasjoner |
| L6 | `eksamen-feil-varme` | Typiske eksamensoppgaver og feil |

**Leksjonsplan v1.0.2 (kompakt quiz — eksamensverdi-audit):** Tabellen over er **autoritativ** for leksjoner og teori — **6 leksjoner**, **20 spørsmål** totalt (ikke standard 40-spørsmål sprint). Fordeling: **3+5+3+4+3+2** per L1–L6. [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T15 og [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) synkronisert v1.0.2. **KNX/DALI/varmepumpe-dybde er utenfor scope.** **Seed, quiz og mikroleksjoner skal følge slugene i denne tabellen.**

| Sprint-element | Verdi (canonical) |
|----------------|-------------------|
| Modul-slug | `varme-ventilasjon` |
| sort_order | **15** |
| Leksjoner | **6** (L1–L6, se tabell over) |
| Spørsmål (quiz) | **20** (3+5+3+4+3+2 — kompakt modul) |
| Mikroleksjoner | ~6–7 per leksjon (ved quiz-produksjon) |
| Eksamensverdi | **7,2 / 10** · forventet **3–5** spørsmål på typisk ELE3030-prøve |
| KNX / DALI / varmepumpe-beregning | **Ikke pensum** — kun distraktor/modulgrense |
| Canonical slugs | `varmeprinsipper` · `elektrisk-oppvarming` · `ventilasjon-grunnlag` · `styring-og-regulering` · `feilsoking-varme-ventilasjon` · `eksamen-feil-varme` |

**Kjernebegrep modulen:**

| Begrep | Betydning på ELE3030 |
|--------|----------------------|
| **Varmeoverføring** | **Ledning**, **konveksjon**, **stråling** — hvordan varme når rommet |
| **Effekt (W)** | **Varmeeffekt** fra panelovn, varmekabel, vifteovn — kobles til **kWh** via tid |
| **Termostat** | **Regulerer** temperatur — **K06** via **setpunkt og tidsprogram** |
| **Tilluft / avtrekk** | **Luft inn** og **luft ut** — grunnlag for **inneklima** |
| **Balansert ventilasjon** | **Tilluft + avtrekk** koordinert — ofte med **varmegjenvinning** |
| **Varmegjenvinning** | **Gjenbruker varme** fra avtrekksluft — **K06-nøkkel** uten beregning |
| **Inneklima** | **Temperatur, luftfuktighet, luftkvalitet** — montørens **praktiske forståelse** |
| **Styring** | Termostat, **gulvføler**, **tidsur**, **soner** — **ikke** KNX-bus |

---

## L1 — Varmeprinsipper og energi i bygg

**Modul:** `varme-ventilasjon/varmeprinsipper`  
**Varighet:** 12 min  
**Regelverk:** Grunnleggende termodynamikk · TEK17 (energi og inneklima — oversikt, **uten §-påstander i quiz**) ⚠️ [VERIFISER: pensumutdrag ELE3030]

---

### Hva må kandidaten kunne?

- Forklare **tre varmeoverføringsmåter**: **ledning**, **konveksjon** og **stråling** — med **felt-eksempler**
- Skille **effekt (W)** og **energi (kWh)** i **varmekontekst** — kvalitativt, **ikke** full regning (→ `vekselstrom-effekt`)
- Forstå **setpunkt**, **romtemperatur** og **varmetap** på **oversiktsnivå**
- Kjenne **forskjellen mellom romoppvarming og tørr/varme i våtrom** (varmekabel vs. panelovn)
- Forklare **energiøkonomi** som **mindre unødvendig varme + smartere styring** — **K06**
- Unngå Phase 1-nivå «watt finnes» — fokus på **hvordan varme oppfører seg i bygg**

---

### Faglig teori

> **Phase 1 intro (`effekt-energi`):** **P = U × I**, **watt**, **kWh** som **enheter**. **Phase 2 her:** **varmeoverføring**, **bygningsmessig sammenheng** og **energiøkonomi** uten å duplisere **Ib-regning**.

**Varmeoverføring — montør-perspektiv:**

| Måte | Hva skjer | Typisk eksempel i felt |
|------|-----------|------------------------|
| **Ledning** | Varme gjennom **fast materiale** | **Gulvvarme** — varm kabel → såle → flis |
| **Konveksjon** | Varme via **bevegelig luft/væske** | **Panelovn** varmer luft → luft stiger → sirkulerer |
| **Stråling** | Varme som **elektromagnetisk bølger** | **Infrarød panelovn** — varmer **objekter/personer** direkte |

**Effekt og energi i varme (kvalitativt — ikke regneoppgave her):**

- **Effekt (W)** = hvor mye varme **nå** · **Energi (kWh)** = effekt **over tid**
- **Høyere effekt** → **raskere oppvarming** — **ikke** automatisk **lavere total energi** uten **styring**
- Montøren forstår at **ovn som står på lenge** bruker **mer energi** — **ikke** regn kWh her

> **Modulgrense — `vekselstrom-effekt` / Phase 1 `effekt-energi`:** Formelen **E = P × t (kWh)** og **alle regneeksempler** (f.eks. «2000 W i 5 timer = 10 kWh») eies av **vekselstrøm** og P1. **varme-ventilasjon-quiz** tester **varmeoverføring, systemvalg og K06-tiltak** — **ikke** identiske kWh-stems.

**Varmetap og inneklima (oversikt):**

- Bygg **mister varme** gjennom **vegger, vinduer, ventilasjon, infiltrasjon**
- **God isolasjon** → **mindre behov for tilført varme** — **K06** på **systemnivå**, ikke **U-verdi-beregning** på ELE3030
- **Inneklima** = **temperatur** + **luftfuktighet** + **luftkvalitet** (CO₂, støv, lukt) — **L3** utdyper ventilasjon

**Energiøkonomi (K06) — prinsipper uten regning:**

| Tiltak | Effekt |
|--------|--------|
| **Lavere setpunkt** (f.eks. 20 °C vs. 23 °C) | **Mindre varmebehov** |
| **Natt-/bortetid senking** | **Kortere/full effekt** færre timer |
| **Sonestyring** | Varme **der det trengs** |
| **Varmegjenvinning** (L3) | **Mindre varmetap** via avtrekk |
| **Unngå «vindu åpent + full ovn»** | **Direkte energisløsing** |

> **Modulgrense — `vekselstrom-effekt` / `installasjon`:** **P = U × I**, **Ib**, **kWh-regning**, **prosent besparelse** og **sum watt → dimensjonering** eies av vekselstrøm/installasjon/vern. **varme-ventilasjon** eier **varmeprinsipper**, **systemvalg** og **K06-tiltak kvalitativt**.

> **Modulgrense — Phase 1 `effekt-energi`:** P1 introduserte **watt og kWh**. Phase 2-quiz her tester **ledning/konveksjon/stråling**, **gulvvarme vs panelovn**, **ventilasjon** — **ikke** «hva er en watt» alene.

**Integrasjon med andre moduler:**

| Spørsmål | I denne modulen | Utdypes i |
|----------|-----------------|-----------|
| «Hvor mange ampere tåler kursen?» | **Pek** — modulgrense | `vekselstrom-effekt`, `installasjon` |
| «Symbol for ovn på skjema?» | **Ikke** | `kretsskjemaer-symboler` |
| «Hvor mye luft må inn (m³/h)?» | **Prinsipp** — modulgrense | L3 / **VVS** |
| «COP på varmepumpe?» | **Modulgrense** | **Utenfor ELE3030** |
| «Måle isolasjon på varmekabel?» | **Pek** | `maaling-feilsoking` |
| «Dimmer på belysning?» | **Modulgrense** | `belysning` |

---

### Hvorfor dette finnes i praksis

Montøren som bare tenker **«monter ovn og skru på»** uten **varmeoverføring, styring og ventilasjon** skaper **ukomfortable rom**, **høyt forbruk** og **klager** («kalde hjørner», «tåke på bad», «ovnen går hele tiden»). **K05** krever **forståelse av systemet** montøren kobler inn i. **K06** krever at du kan **forklare energitiltak**, ikke bare «elektrisk varme er dyrt».

---

### Praktiske montørscenarioer

**Scenario 1 — Stue med panelovn:** Eier klager på **kalde vinduer** selv om ovnen står på **2000 W**. Montøren forklarer at **konveksjon** varmer **luft i rommet**, men **varmetap ved vindu** kan gi **kalde soner** — **ikke** løses med **større ovn alene** uten **plassering** og **eventuelt ekstra tiltak** (tilleggsvarme, tettere vindu — **ikke elektro alene**).

**Scenario 2 — Energiøkonomi:** Eier har **22 °C hele døgnet**. Montøren anbefaler **programmerbar termostat** med **natt senking til 18 °C** — **K06** uten å regne kroner: **færre timer med full effekt** → **lavere forbruk**.

**Konklusjon:** L1 gir **språket** for **L2–L6** — varme er **fysikk + styring + luft**, ikke bare **watt på merkeplate**.

---

### Typiske feil på teoriprøven

- Tror **høyere watt alltid = lavere total regning**
- Blander **effekt (W)** og **energi (kWh)**
- Tror **strålingsvarme** og **konveksjon** er **det samme**
- Glemmer at **ventilasjon** påvirker **varmetap og inneklima**
- Velger **varmepumpe-COP** når spørsmålet handler om **panelovn**

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «2000 W ovn bruker alltid 2000 kWh per dag» | **kWh = kW × timer** — avhenger av **drifttid** |
| «Gulvvarme varmer med konveksjon alene» | **Primært ledning** gjennom gulv — **konveksjon** sekundært |
| «Varmetap = dårlig ovn» | **Bygg** og **ventilasjon** — ikke bare **varmekilde** |
| «Energiøkonomi = bytte til lavere watt uten styring» | **Styring og ventilasjon** teller like mye |

---

### Huskeregler

- **Ledning** = gjennom materiale · **Konveksjon** = via luft · **Stråling** = direkte mot flater/personer
- **W** = effekt **nå** · **kWh** = energi **over tid**
- **Inneklima** = temperatur + fukt + luftkvalitet
- **K06** = **mindre unødvendig drift** + **smartere styring**

---

### Teoriprøvekrav

- Navngi **tre varmeoverføringsmåter** med **eksempel**
- Skille **W** og **kWh** i **varmescenario**
- Forklare **energiøkonomi** med **minst to tiltak**
- Avvise **varmepumpe-beregning** som **svar** i **ren varme-oppgave**

---

### Oppsummering

L1 er **grunnmuren** for modulen. Uten **varmeoverføring og energi-forståelse** blir L2–L6 bare «monter varme». På ELE3030: hvis stem sier **kWh-regning** — sjekk om svaret hører til **`vekselstrom-effekt`**.

---

## L2 — Elektrisk oppvarming — panelovn, varmekabel og gulvvarme

**Modul:** `varme-ventilasjon/elektrisk-oppvarming`  
**Varighet:** 12 min  
**Regelverk:** NEK 400-7-712 (varmekabel — oppvarmede gulv og frostbeskyttelse) ⚠️ [VERIFISER: gjeldende utgave] · NEK 400-7-701 (våtrom — soner/IP for utstyr) ⚠️ [VERIFISER: soner 0/1/2 og IP for stativ/termostat]

> **NEK 400-8 fjernet v1.0.1:** Varmeinstallasjoner i montør-pensum håndteres via **400-7-712** (varmekabel) og **400-7-701** (våtrom). Quiz skal **ikke** teste «NEK 400-8» som fasit.

---

### Hva må kandidaten kunne?

- Sammenligne **panelovn**, **vifteovn/konvektor** og **varmekabel/gulvvarme** på **bruksområde, komfort og montasje**
- Kjenne **varmekabel** i **gulv** og **rør** (frostbeskyttelse) — **ikke** full dimensjoneringstabell
- Forstå **termostat** som **nødvendig del** av **varmekabelsystem** — kobling til L4
- Kjenne **krav til avstand, fast mounting og riktig kurs** — **K05** — detalj **Ib/kabel** → `installasjon`
- Skille **tørr varme** (stue/soverom) og **våtromsvarme** (gulvvarme bad) — **sone/IP**
- Unngå **varmepumpe-dybde** — kun **modulgrense**

---

### Faglig teori

**Elektrisk oppvarming — oversikt:**

| Type | Typisk effekt | Bruk | Montør-notat |
|------|:-------------:|------|--------------|
| **Panelovn (konvektor)** | ca. 500–2000 W ⚠️ [VERIFISER: produsent] | Stue, soverom, hytte | **Fast montering**, **avstand til brennbart** ⚠️ [VERIFISER: NEK 400 / produsent] |
| **Vifteovn** | ca. 1000–2000 W ⚠️ [VERIFISER] | Rask oppvarming, verksted | **Lyd**, **støv**, **sjelden fast løsning** i bolig |
| **Infrarød panel** | ca. 500–1500 W ⚠️ [VERIFISER] | Spot-varme, uteplass, bad | **Stråling** — varmer **objekter** |
| **Varmekabel (gulv)** | typisk ca. 80–150 W/m² ⚠️ [VERIFISER: såle, isolasjon, produsent] | Bad, entré, kjøkken | **Såle/fordeling**, **termostat med gulvføler** |
| **Varmekabel (rør)** | lav effekt per meter ⚠️ [VERIFISER] | Frostbeskyttelse rør | **Termostat rørtemp** — **ikke romkomfort** |

> **Pensum-linje W/m² (v1.0.1):** Gulvvarme **effekt per m² avhenger av såle, isolasjon og produsent** — quiz tester **systemvalg og føler/termostat**, **ikke** eksakt W/m² uten pensumbekreftelse.

**Panelovn — praktisk:**

- **Konveksjon** dominerer — **plassering under vindu** (tradisjonelt) eller **der kald trekk** er ⚠️ [VERIFISER: anbefaling i pensum]
- **Termostat innebygd** eller **ekstern** — **K06** ved **presis regulering**
- **Fast kabel** — **ikke** skjøteledning som **permanent løsning**
- **Sum effekt** på kurs — **pekes** til `installasjon` / `vekselstrom-effekt` ved **regning**

**Gulvvarme / varmekabel:**

```
Gulvvarme = varmekabel + termostat (+ gulvføler) + riktig såle/isolasjon
```

- **Varmekabel** **under flis/såle** — **ledning** opp gjennom gulv
- **Gulvføler** i **gulv** — **ikke** samme som **romføler** i termostat (L4)
- **Våtrom:** **IP**, **jordfeilvern**, **sone 0/1/2** for stativ og utstyr ⚠️ [VERIFISER: NEK 400-7-701 — sonenummer kun i quiz hvis pensum krever]
- **Overheating-beskyttelse** — **integrert** i **godkjent termostat/system** ⚠️ [VERIFISER: produsent + NEK]
- **Skjøting av kabel** — **kun** etter **produsent/NEK** — **K05**

**Varmekabel i rør (frost):**

- **Beskyttelse** av **vannrør** — **ikke** romoppvarming
- **Egen termostat** (rørtemp) — **feilsøking** L5

> **Modulgrense — `installasjon` / `vern-selektivitet`:** **Dimensjonering av kabel**, **In**, **Iz**, **B16 vs B20** og **antall kurser** eies av installasjon/vern. **varme-ventilasjon** eier **systemtype, termostat, plassering og K05-montasje**.

> **Modulgrense — varmepumpe:** **COP, SCOP, inverter, kuldekjøring** — **ikke pensum**. Distraktor i quiz: «Varmepumpe er alltid billigere» uten **kontekst**.

**Integrasjon:**

| Spørsmål | Her | Annen modul |
|----------|-----|-------------|
| «Hvilken varme i bad?» | **Gulvvarme + sone** | — |
| «Ib for 3× 2000 W?» | **Pek** | `vekselstrom-effekt` |
| «Symbol varmekabel?» | **Ikke** | `kretsskjemaer-symboler` |
| «Varmepumpe vs panelovn COP?» | **Modulgrense** | — |

---

### Hvorfor dette finnes i praksis

Feil valg gir **brannfare** (panelovn for nær gardin), **kort levetid** (varmekabel uten såle), **reklamasjon** (gulv for varmt/kaldt), og **trippede vern** (for mange ovner på **én kurs**). **K05** = **riktig produkt, montasje og sone**. **K08** = **merke effekt og type** i **dokumentasjon** ⚠️ [VERIFISER: FDV/kursfortegnelse].

---

### Praktiske montørscenarioer

**Scenario 1 — Nytt bad:** Eier vil ha **gulvvarme** under **flis**. Montøren planlegger **varmekabel**, **termostat med gulvføler**, **egnet kurs** (peker **dimensjonering** → `installasjon` / `vekselstrom-effekt`), **sone/IP for stativ/termostat** ⚠️ [VERIFISER: NEK 400-7-701 soner].

**Scenario 2 — Hytta (modulgrense-eksempel):** **2000 W panelovn** + **500 W bad-gulvvarme**. Montøren **identifiserer** at **sum effekt og kursdimensjonering** må vurderes — **beregning hører til `installasjon` / `vekselstrom-effekt`**, ikke varme-quiz. **varme-ventilasjon-quiz:** «**Hvilke systemer** og **hva må dokumenteres**» — **ikke** «tåler 10 A kurs 2500 W?».

**Scenario 3 — Frost i rør:** **Varmekabel på vannrør** i **uoppvarmet kjeller** — **termostat på rørtemp**, **ikke** romtermostat. **Feil:** koble **gulvvarme-termostat** til **rørkabel** — **L5**.

---

### Typiske feil på teoriprøven

- Tror **varmekabel** kan **klippes og skjøtes fritt**
- Blander **gulvvarme** og **panelovn** uten **bruksområde**
- Glemmer **gulvføler** ved **gulvvarme**
- Velger **varmepumpe** som **svar på ren varmekabel-oppgave**
- Tror **vifteovn** er **standard boligløsning** for **fast installasjon**

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «Gulvvarme trenger ikke termostat» | **Termostat + føler** er **system** |
| «Panelovn kan stå inntil gardin» | **Avstand til brennbart** — **K05** |
| «Varmekabel i rør = gulvvarme» | **Frostbeskyttelse** ≠ **romvarme** |
| «All elektrisk varme = varmepumpe» | **Panelovn/kabel** er **direkteelektrisk** |

---

### Huskeregler

- **Panelovn** = **konveksjon**, **fast montering**, **avstand**
- **Gulvvarme** = **kabel + såle + termostat + gulvføler**
- **Våtrom** = **sone/IP/jordfeil** ⚠️ [VERIFISER]
- **Sum W / Ib** → **`vekselstrom-effekt`** / **`installasjon`**

---

### Teoriprøvekrav

- Velge **panelovn vs gulvvarme** etter **rom/behov**
- Forklare **varmekabelsystem** med **termostat og føler**
- Kjenne **frostkabel vs gulvvarme**
- **Peke** **dimensjonering** til **riktig modul**

---

### Oppsummering

L2 er **kjernen for K05** i modulen — **hva montøren monterer** i **norske boliger**. **Regning** og **vern** er **alltid modulgrense**.

---

## L3 — Ventilasjon — tilluft, avtrekk og inneklima

**Modul:** `varme-ventilasjon/ventilasjon-grunnlag`  
**Varighet:** 12 min  
**Regelverk:** TEK17 (krav til **tilfredsstillende luftskifte** og energi — **pensum på prinsippnivå**, uten §-nummer i quiz) ⚠️ [VERIFISER: pensumutdrag ELE3030] · NEK 400-7 (installasjon i bygg — elektriker kobler utstyr) ⚠️ [VERIFISER]

> **NS-EN 13779 / 15242 nedtonet v1.0.1:** **Ikke ELE3030 pensum** for montør-quiz — behold **TEK17 + prinsipp** (tilluft, avtrekk, balansert, inneklima). Ingen quiz-stems som krever **NS-EN**-referanse.

---

### Hva må kandidaten kunne?

- Forklare **tilluft**, **avtrekk** og **balansert ventilasjon** — **uten luftmengdeberegning**
- Forstå **inneklima**: **temperatur**, **luftfuktighet**, **luftkvalitet** (CO₂, lukt, fukt)
- Kjenne **typiske avtrekksrom**: **bad, wc, kjøkken** — **tilluft** til **oppholdsrom**
- Forklare **varmegjenvinning** på **prinsipnivå** — **K06** — **ikke** effektivitetsberegning
- Skille **mekanisk** og **naturlig** ventilasjon — **montør-oversikt**
- Unngå **kanaldimensjonering** og **m³/h-tabeller** — **modulgrense**

---

### Faglig teori

**Ventilasjonsprinsipper:**

| Begrep | Betydning | Typisk i felt |
|--------|-----------|---------------|
| **Tilluft** | **Frisk luft inn** | Ventiler, **tilluftsventil**, **balansert anlegg** |
| **Avtrekk** | **Luft ut** | **Kjøkkenhette**, **bad/wc-vifte**, **sentral avtrekk** |
| **Balansert ventilasjon** | **Tilluft + avtrekk** styrt | **Boligaggregat**, **VVS-kanal** — elektriker kobler **motor/styring** |
| **Naturlig ventilasjon** | **Trykk-/temperaturdrevet** | **Spalteventiler**, **mekanisk avtrekk** supplement |

**Inneklima — det montøren møter:**

| Faktor | Hvorfor det betyr noe | Elektriker-vinkel |
|--------|----------------------|-------------------|
| **Temperatur** | Komfort, **kondens** | **Varme + ventilasjon** sammen |
| **Luftfuktighet** | **Mugg**, **tåke på speil** | **Avtrekk bad** + **tilfredsstillende luftskifte** |
| **Luftkvalitet** | **CO₂**, **lukt**, **partikler** | **Tilluft/avtrekk** — **ikke** måleprosedyre (→ `maaling-feilsoking`) |

**Typisk bolig — luftvei (forenklet):**

```
Tilluft (soverom/stue) → oppholdsrom → avtrekk (bad/kjøkken) → ut
```

- **Undertrykk i bad** (avtrekk) **uten tilluft** → **trekk fra sprekker** — **dårlig inneklima**
- **Balansert** anlegg **styrer begge** — **varmegjenvinning** mulig

**Varmegjenvinning (K06) — prinsipp:**

- **Avtrekksluft** er **varm** (innendørs vinter)
- **Varmegjenvinner** (roterende veksler, plateveksler) **overfører varme** til **innkommende tilluft**
- **Resultat:** **Mindre energi** til **oppvarming** — **ikke** regn **% gjenvinning** på ELE3030 ⚠️ [VERIFISER: om pensum har enkle tall]
- **Elektriker:** kobler **aggregat**, **styringskabel**, **sikring** — **VVS eier** **kanal og luftmengde**

> **Modulgrense — VVS-prosjektering:** **Luftmengde (m³/h)**, **kanalstørrelse**, **trykkfall**, **akustikk** — **utenfor ELE3030**. Montøren **forstår prinsipp** og **feilsøker enkelt** (L5).

> **Modulgrense — varmepumpe:** **Varmepumpe som ventilasjonsvarme** — **nevnes**, **ikke beregnes**.

**Integrasjon:**

| Spørsmål | Her | Annen modul |
|----------|-----|-------------|
| «Hvorfor avtrekk på bad?» | **Fukt/luftkvalitet** | — |
| «Hva er balansert ventilasjon?» | **Tilluft + avtrekk** | — |
| «Dimensjon kanal 125 mm?» | **Modulgrense** | VVS |
| «Måle luftmengde?» | **Pek** | `maaling-feilsoking` ⚠️ |

---

### Hvorfor dette finnes i praksis

**Dårlig ventilasjon** gir **fuktskader**, **mugg**, **dårlig luft** og **høyere varmebehov** (infiltrasjon). Montøren som **kobler avtrekksvifte** uten **forståelse av luftvei** får **klager** og **tilbakekomst**. **K08:** **merk** **aggregat og kurser** i **dokumentasjon** ⚠️ [VERIFISER].

---

### Praktiske montørscenarioer

**Scenario 1 — Bad uten avtrekk:** Eier har **kun vindu** — **kondens** på speil. Montøren anbefaler **mekanisk avtrekk** (vifte) koblet **korrekt** — **fukt ut**, **tilluft** via **ventil/spalte**. **Pensum-linje:** TEK17 stiller krav til **tilfredsstillende luftskifte** — montøren kjenner **behovet for avtrekk i våtrom** ⚠️ [VERIFISER: pensum — **ikke** test §-nummer uten bekreftelse].

**Scenario 2 — Balansert anlegg i ny bolig:** **Aggregat med varmegjenvinning** — elektriker **kobler 230 V**, **styring**, **sikring**; **VVS** **balanserer luftmengder**. Montøren **forstår** at **aggregat stopp** = **dårlig luft + høyere varmetap**.

**Scenario 3 — Kjøkken:** **Avtrekk over komfyr** — **fett/lukt** — **ikke** erstattet av **kun bad-vifte**.

---

### Typiske feil på teoriprøven

- Tror **avtrekk alene** gir **god ventilasjon** uten **tilluft**
- Blander **varmegjenvinning** og **varmepumpe**
- Prøver **regne m³/h** uten **pensum**
- Glemmer **fukt** som **inneklima-problem**
- Tror **elektriker dimensjonerer kanaler**

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «Ventilasjon = bare vifte på bad» | **System** — **tilluft + avtrekk + luftvei** |
| «Varmegjenvinning = varmepumpe» | **Gjenbruk av avtrekksvarme** — **ulike system** |
| «Balansert = tilfeldig ubalanse uten styring» | **Balansert** = **koordinert tilluft + avtrekk** — ikke bare «mer avtrekk enn tilluft» |
| «CO₂-måling er elektriker-standard» | **Prinsipp** her — **måling** annen modul |

---

### Huskeregler

- **Tilluft inn** · **Avtrekk ut** · **Oppholdsrom** mellom
- **Bad/kjøkken** = **avtrekk** · **Fukt** = **inneklima**
- **Varmegjenvinning** = **K06** — **prinsipp, ikke tabell**
- **Kanal/m³/h** = **VVS** — **ikke ELE3030-dybde**

---

### Teoriprøvekrav

- Forklare **tilluft, avtrekk, balansert**
- Beskrive **inneklima** med **tre faktorer**
- Forklare **varmegjenvinning** **kvalitativt**
- Avvise **kanaldimensjonering** som **pensum**

---

### Oppsummering

L3 gir **luft-forståelsen** som **varme (L1–L2)** og **styring (L4)** bygger på. **VVS-dybde** er **bevisst utelatt**.

---

## L4 — Styring, termostat og energiøkonomi

**Modul:** `varme-ventilasjon/styring-og-regulering`  
**Varighet:** 12 min  
**Regelverk:** NEK 400-7-712 (styring varmekabel) ⚠️ [VERIFISER] · produsentkrav termostater · TEK17 (energi) ⚠️ [VERIFISER: oversikt]

---

### Hva må kandidaten kunne?

- Skille **termostat**, **romføler**, **gulvføler** og **tidsprogram**
- Forklare **setpunkt**, **hysterese** og **natt-/bortesenkning** — **K06**
- Kjenne **sonestyring** (f.eks. **gulvvarme bad** + **panelovn stue**) — **kvalitativt**
- Forstå **styring av ventilasjon** ( **avtrekksvifte**, **aggregat modus**) — **ikke** KNX
- Velge **enkel styring** fremfor **unødvendig kompleksitet**
- Unngå **KNX/DALI/avansert automasjon** — **modulgrense**

---

### Faglig teori

**Termostat — typer og roller:**

| Type | Måler | Styrer typisk |
|------|-------|---------------|
| **Romtermostat** | **Lufttemperatur** | **Panelovn**, **konvektor** |
| **Gulvtermostat med gulvføler** | **Gulvtemp** (+ ev. rom) | **Gulvvarme** |
| **Programmerbar** | Rom + **klokke** | **Natt/dag**, **uke** — **K06** |
| **Enkel bimetall (gammel)** | Rom | **Panelovn** — **grovere regulering** |
| **Frosttermostat** | **Rør/gulv lav temp** | **Frostkabel** — **ikke komfort** |

**Setpunkt og hysterese (forenklet):**

- **Setpunkt 21 °C** — termostat **slår på** varme **under** (med **hysterese**, f.eks. **0,5 °C**)
- **Hysterese** hindrer **rask ping-pong** av/på — **komfort + levetid**
- **For høyt setpunkt** → **mer energi** — **K06**

**Energiøkonomi via styring (K06):**

| Tiltak | Mekanisme |
|--------|-----------|
| **Natt senking** | **Lavere setpunkt** 22:00–06:00 |
| **Bortemodus** | **Frost/15 °C** i hytte |
| **Sonestyring** | **Kun varme rom i bruk** |
| **Gulvvarme tidsprogram** | **Forvarming før dusj** — **ikke 24/7 full** |
| **Avtrekksvifte med fukt/tid** | **Kortere drift** ved **lav fukt** ⚠️ [VERIFISER: produkttyper] |
| **Varmegjenvinner** | **Alltid på** ved **aggregat** — **K06** |

**Styring ventilasjon (elektriker):**

- **Avtrekksvifte:** **bryter**, **fuktstyrt**, **tid** — **230 V** kobling
- **Balansert aggregat:** **modus** (normal/boost), **filtervarsel** — **styringssignal** ⚠️ [VERIFISER: enkel vs. bus]
- **Ikke KNX:** **Bus-system** for **hele huset** — **distraktor** på ELE3030

> **Modulgrense — KNX/DALI/automasjon:** **Romcontroller på bus**, **integrert smarthus**, **DALI for varme** — **utenfor pensum**. **Enkel termostat** og **relé/vifte** er **pensum**.

**Integrasjon med L2:**

- **Gulvvarme uten gulvføler** → **overhet** eller **dårlig regulering** — **K05-feil**
- **Panelovn + termostat i serie** — **korrekt kobling** — **symbol** → `kretsskjemaer-symboler`

---

### Hvorfor dette finnes i praksis

**Dårlig styring** = **full effekt hele døgnet** = **høy regning** selv med **«effektiv» varme**. **K06** på eksamen: «**Hvilket tiltak sparer mest?**» → ofte **programmerbar termostat** / **soner**, **ikke** «bytt merke på ovn» alene.

---

### Praktiske montørscenarioer

**Scenario 1 — Gulvvarme bad:** Termostat med **gulvføler** + **gulvbegrensning (max-temp)** ⚠️ [VERIFISER: produsent og NEK 400-7-712] — **typisk anbefaling ca. 27 °C maks gulv i våtrom** ⚠️ [VERIFISER: pensum/produsent — **ikke** universell fasit]. **Feil:** kun **romføler** uten **gulvbegrensning** → **for varm gulv**.

**Scenario 2 — Hytta:** **Programmerbar termostat** — **15 °C** når **borte**, **21 °C** **fredag kveld** — **K06** uten kWh-regning.

**Scenario 3 — Distraktor på eksamen:** «**KNX-termostat er standard i hytte**» — **feil** — **enkel termostat** er **normalt** pensum.

---

### Typiske feil på teoriprøven

- Blander **gulvføler** og **romføler**
- Tror **termostat på** = **alltid full effekt**
- Velger **KNX** som **normal styring**
- Glemmer **natt senking** som **K06-tiltak**
- Tror **varmegjenvinning** **slår av** behov for **oppvarming helt**

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «Termostat sparer strøm ved å gi lavere watt» | **Styrer tid/temp** — **effekt** er **ovn/kabel** |
| «Gulvvarme trenger bare romtermostat» | **Gulvføler/begrensning** ofte **påkrevd** |
| «KNX = termostat» | **Bus-system** — **modulgrense** |
| «Avtrekksvifte skal gå 24/7» | **Behov/fukt/tid** styrer — **K06** |

---

### Huskeregler

- **Romføler** = luft · **Gulvføler** = gulv — **ulike oppgaver**
- **Program + senking** = **K06**
- **Enkel styring** = **pensum** · **KNX/DALI** = **distraktor**
- **Setpunkt** høyere = **mer energi**

---

### Teoriprøvekrav

- Skille **termostattyper** og **følere**
- Foreslå **minst to K06-tiltak** via **styring**
- Forklare **natt-/bortesenkning**
- Avvise **KNX/DALI** som **standard svar**

---

### Oppsummering

L4 kobler **L2 utstyr** til **K06 i praksis**. **Automasjonsdybde** er **bevisst unngått**.

---

## L5 — Feilsøking i varme- og ventilasjonsinstallasjoner

**Modul:** `varme-ventilasjon/feilsoking-varme-ventilasjon`  
**Varighet:** 12 min  
**Regelverk:** NEK 400-7-712 · produsent feilsøkingsguider ⚠️ [VERIFISER] · NEK 400-6 (verifikasjon etter arbeid) ⚠️ [VERIFISER: relevans]

---

### Hva må kandidaten kunne?

- Gå **symptom → sannsynlig årsak → tiltak** for **vanlige feil**
- Feilsøke **ingen varme**, **for varm gulv**, **ovn går ikke av**, **vifte virker ikke**
- Kjenne **sikker rekkefølge**: **visuell sjekk → spenning → termostat/styring → last** — **måledybde** → `maaling-feilsoking`
- Skille **elektrisk feil**, **styring/feil føler**, **blokkert ventilasjon**
- **Dokumentere** funn — **K08**
- **Ikke** «feilsøk varmepumpe kuldelskrets»

---

### Faglig teori

**Feilsøkingsmodell (5 steg):**

```
1. Symptom — hva merker bruker?
2. System — ovn / gulvvarme / avtrekk / aggregat?
3. Spenning og sikring — på **berørt kurs**? (måling → maaling-modul)
4. Styring — termostat, føler, klokke, fuktbryter?
5. Mekanisk — blokkert filter, ille luftvei, kabelbrudd?
```

**Typiske feil — varme:**

| Symptom | Sannsynlig årsak | Tiltak (K05) |
|---------|------------------|--------------|
| **Ingen varme panelovn** | **Sikring**, **termostat**, **kabel** | Sjekk **spenning**, **termostat call** |
| **Gulvvarme kald** | **Termostat**, **gulvføler**, **tidsprogram** | Sjekk **innstilling**, **føler** |
| **Gulv for varmt** | **Feil føler**, **feil max temp** | **Justér/produsent** ⚠️ |
| **Ovn går ikke av** | **Fast termostat**, **lukket kontakt** | Bytt/test **termostat** |
| **RCD tripper ved gulvvarme** | **Isolasjonsfeil kabel**, **fukt** | **Stopp**, **mål isolasjon** ⚠️ [VERIFISER: prosedyre → maaling] |
| **Frostkabel virker ikke** | **Termostat frost**, **kabelbrudd** | Sjekk **rørtemp**, **kontinuitet** |

**Typiske feil — ventilasjon:**

| Symptom | Sannsynlig årsak | Tiltak |
|---------|------------------|--------|
| **Vifte går ikke** | **Sikring**, **bryter**, **motor** | **Spenning** til motor |
| **Dårlig trekk** | **Filter**, **tett kanal** | **Rengjør filter** — **kanal** → VVS |
| **Aggregat støy/vibrasjon** | **Filter**, **is i veksler** ⚠️ | **Service** — **VVS** |
| **Kondens i vindu** | **For lite luftskifte** | **Avtrekk/tilluft** — **L3-prinsipp** |

> **Modulgrense — `maaling-feilsoking`:** **Hvordan måle** spenning, isolasjon, **sikker metode** — **ikke dupliser** full **CAT/prosedyre** her.

> **Modulgrense — varmepumpe:** **Kuldemedium, compressor, defrost** — **henvis til VVS** — **distraktor** på ELE3030.

---

### Hvorfor dette finnes i praksis

**Feilsøking uten systemforståelse** → **bytte ovn** når **termostat** er feil → **dyrt og unødvendig**. **K05** krever **strukturert diagnose**. **K08:** **noter** **hva som var feil** i **service/FDV** ⚠️ [VERIFISER].

---

### Praktiske montørscenarioer

**Scenario 1 — Gulvvarme «virker ikke»:** Termostat viser **setpunkt 20 °C**, **romtemperatur allerede 22 °C** → termostat **har oppnådd setpunkt** og **slår ikke på** (normal regulering). **Alternativ årsak:** **tidsprogram** i **bortemodus** eller **feil føler** — **systematisk sjekk** før **utskifting av kabel**.

**Scenario 2:** **Bad-vifte stille** — **sikring utløst**. **Visuell:** **fukt i motor** — **utskiftning**. **Elektrisk:** **isolasjon** ⚠️ — **peker maaling-modul**.

**Scenario 3:** **Panelovn lukt brent** — **gardin for nær** — **K05 brannsikkerhet**, **ikke** «ny ovn» uten **flytting**.

---

### Typiske feil på teoriprøven

- **Bytte utstyr** før **termostat sjekket**
- **Måle** uten **sikkerhetsrekkefølge** (→ maaling-modul)
- **Varmepumpe-feilsøk** i **gulvvarme-oppgave**
- Glemmer **filter** ved **dårlig ventilasjon**
- Tror **RCD-trip** = **bytt RCD** uten **isolasjonssjekk**

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «Ingen varme = alltid kabelbrudd» | **Termostat/sikring** like ofte |
| «Vifte går tregt = mer spenning» | **Motor/filter/mekanisk** |
| «Gulvvarme feil = grav gulv med en gang» | **Systematisk** — **styring først** |
| «Luftmengde måles alltid av elektriker» | **Modulgrense** |

---

### Huskeregler

- **Termostat og føler først** ved **varme**
- **Sikring og spenning** — **sikkert** (maaling-modul)
- **Filter og luftvei** ved **ventilasjon**
- **Dokumenter funn** — **K08**

---

### Teoriprøvekrav

- Bruke **symptom → årsak → tiltak**
- Skille **elektrisk** vs **styring** vs **mekanisk**
- **Peke** **måleprosedyre** til **maaling-modul**
- **Ikke** velge **varmepumpe-diagnose** uten **kontekst**

---

### Oppsummering

L5 er **feltarbeid** — **symptombasert**. **Måling** og **VVS-dybde** er **andre moduler/roller**.

---

## L6 — Typiske eksamensoppgaver og feil

**Modul:** `varme-ventilasjon/eksamen-feil-varme`  
**Varighet:** 12 min  
**Regelverk:** ELE3030 mønster · tverrgående K05/K06/K08

---

### Hva må kandidaten kunne?

- **5-stegs sjekkliste** for varme- og ventilasjonsoppgaver
- **Modulgrense** mot **vekselstrøm, installasjon, belysning, måling, KNX, varmepumpe, VVS**
- **Integrerte scenario** — **bolig bad, hytte, balansert anlegg**
- **Eliminere distraktorer** systematisk

---

### Faglig teori

**ELE3030 mønster — varme og ventilasjon:**

| Type | Eksempel |
|------|----------|
| **Begreper** | Ledning/konveksjon/stråling, tilluft/avtrekk |
| **Utstyr** | Panelovn vs gulvvarme vs frostkabel |
| **Ventilasjon** | Balansert, varmegjenvinning, inneklima |
| **Styring** | Termostat, gulvføler, natt senking — **K06** |
| **Feilsøking** | Ingen varme, RCD, vifte |
| **Modulgrense** | «Hva hører til annen modul?» |

**5-stegs sjekkliste:**

```
1. Klassifiser: varme / ventilasjon / styring / feil / modulgrense?
2. Er det K05 (montering/valg), K06 (energi) eller K08 (dokumentasjon)?
3. Trenger du watt/Ib/kWh-regning? → vekselstrom/installasjon
4. Eliminer distraktorer: varmepumpe-COP, kanal-dim, KNX, DALI, lux
5. Velg svar med riktig fagbegrep (tilluft, gulvføler, varmegjenvinning)
```

**Modulgrense-tabell:**

| Distraktor | Riktig modul |
|------------|--------------|
| **P = U × I, Ib, kWh-regning, cos φ** | `vekselstrom-effekt` |
| **B16 holder?, sum W → Ib, Iz, kabeldimensjon** | `installasjon`, `vern-selektivitet` |
| **Symbol ovn/varme/trappe** | `kretsskjemaer-symboler` |
| **Multimeter, isolasjonsmåling, CAT** | `maaling-feilsoking` |
| **lm, lx, LED, dimmer** | `belysning` |
| **KNX, DALI, Modbus, smarthus-bus** | **Utenfor ELE3030 varme-ventilasjon** |
| **Luftmengde m³/h, kanal 160 mm, trykkfall** | **VVS — utenfor ELE3030** |
| **COP, SCOP, inverter varmepumpe** | **Utenfor ELE3030** |
| **Varmepumpe kuldekjøring, defrost dybde** | **VVS — distraktor** |

**Quiz-design — modulgrense (v1.0.1):**

| Tema | `varme-ventilasjon`-quiz | Annen modul |
|------|--------------------------|-------------|
| Varmeoverføring, W vs kWh (kvalitativt) | ✅ | Vekselstrøm: **kWh-regning** ❌ |
| Panelovn, gulvvarme, varmekabel | ✅ | — |
| Termostat, gulvføler, natt senking | ✅ | — |
| Tilluft, avtrekk, balansert, varmegjenvinning | ✅ | — |
| Inneklima, fukt, luftkvalitet (prinsipp) | ✅ | — |
| Feilsøking varme/vifte (symptom) | ✅ | Måling: **prosedyre** ❌ |
| «3× 2000 W → Ib?» / «B16 for 2500 W?» | ❌ | `vekselstrom-effekt` / `installasjon` |
| «2000 W × 5 h = ? kWh» | ❌ | `vekselstrom-effekt` |
| «Dimensjon avtrekkskanal» / «m³/h» | ❌ | **VVS** |
| «COP 4,2 vs panelovn» | ❌ | **Modulgrense** |
| «KNX-termostat standard» / DALI | ❌ | **Distraktor** |
| «lm/lx/dimmer på kjøkken» | ❌ | `belysning` |
| «Eksakt W/m² gulvvarme» uten pensum | ❌ | ⚠️ [VERIFISER] før tall-stems |

**Integrert scenario (eksempel):**

«**Nytt bad:** gulvvarme **800 W**, **avtrekksvifte**, **termostat med gulvføler**, eier vil ha **lavt forbruk** og **godt inneklima**.»

| Steg | Vurdering |
|------|-----------|
| **K05** | **Gulvvarme + føler**, **vifte**, **sone/IP** |
| **K06** | **Tidsprogram**, **ikke max temp hele døgnet**, **vifte ved behov** |
| **K08** | **Noter effekt og type** i **dokumentasjon** |
| **Elektrisk (modulgrense)** | **800 W + vifte** → **Ib/vern/dimensjonering** pekes til `installasjon` / `vekselstrom-effekt` — **ikke regn i varme-quiz** |
| **Feil svar** | «**KNX-styring påkrevd**» · «**Regn kanal 125 mm**» · «**Varmepumpe COP**» |

---

### Hvorfor dette finnes i praksis

Eksamen **blander moduler** med **samme ord** (watt, termostat, vifte, energi). **Sjekkliste** og **modulgrense** er **L6-kjerne**.

---

### Praktiske montørscenarioer

**Scenario — «Hvilken påstand er feil?»**

- A) **Varmegjenvinning** reduserer **varmetap** via **avtrekksluft**  
- B) **Gulvvarme** i bad krever **termostat med gulvføler** i **typisk løsning**  
- C) **Balansert ventilasjon** har **både tilluft og avtrekk**  
- D) **Elektriker dimensjonerer alltid luftmengde i m³/h** for **boligaggregat**

**Riktig feil:** **D** — **luftmengde** er **VVS**, **ikke** elektriker **pensum**.

---

### Typiske feil på teoriprøven

- **Hoppe modul** uten sjekkliste
- **Watt/Ib-regning** i **ren ventilasjons-stem**
- **KNX/varmepumpe** som **normal**
- **Kanal-dimensjon** som **svar**
- **Belysning/dimmer** i **varme-scenario** uten **grunn**

---

### Eksamensfeller

| # | Felle | Riktig |
|:-:|-------|--------|
| 1 | COP = panelovn | **Ulike system** — **modulgrense** |
| 2 | Avtrekk uten tilluft OK alltid | **Luftvei** — **L3** |
| 3 | Termostat = lavere watt | **Styrer tid/temp** |
| 4 | KNX = pensum | **Enkel styring** |
| 5 | m³/h = elektriker | **VVS** |

---

### Huskeregler

- **Sjekkliste før svar**
- **Regning** → **vekselstrøm/installasjon**
- **Kanal/luftmengde/COP** = **felle**
- **K06** = **styring + varmegjenvinning + senking**

---

### Teoriprøvekrav

- Løse **minst én** oppgave per **L1–L5-type**
- **Modulgrense** — avvis **4 distraktorer**
- **Integrert scenario** — **K05 + K06 + K08**
- **Peke** **Ib/vern/måling/VVS** til **riktig modul**

---

### Oppsummering

L6 er **integrasjon og eksamenstaktikk**. Modulen `varme-ventilasjon` gir **praktisk varme- og ventilasjonsforståelse** for **montør på ELE3030** — **uten** VVS-dimensjonering, **uten** varmepumpe-beregning og **uten** automasjonsdybde.

---

## Moduloppsummering

| Leksjon | Kjerne | K05 | K06 | K08 |
|---------|--------|:---:|:---:|:---:|
| L1 Varmeprinsipper | Ledning/konveksjon/stråling, W vs kWh (kvalitativt) | ✅ | ✅ | (inneklima-oversikt → L3) |
| L2 Elektrisk oppvarming | Panelovn, varmekabel, gulvvarme | ✅ | ✅ | ✅ |
| L3 Ventilasjon | Tilluft, avtrekk, balansert, varmegjenvinning | ✅ | ✅ | ✅ |
| L4 Styring | Termostat, føler, program, soner | ✅ | ✅ | |
| L5 Feilsøking | Symptom → årsak | ✅ | | ✅ |
| L6 Eksamen | Sjekkliste, modulgrense | ✅ | ✅ | ✅ |

**Dekningsmatrise (pensumemner):**

| Emne | Primær leksjon |
|------|----------------|
| Panelovn | L2 |
| Varmekabel | L2, L5 |
| Termostat | L2, L4 |
| Gulvvarme | L2, L4 |
| Ventilasjon | L3 |
| Avtrekk / tilluft | L3 |
| Balansert ventilasjon | L3 |
| Varmegjenvinning | L3, L4 |
| Styring | L4 |
| Energiøkonomi | L1, L4, L6 |
| Inneklima | L1, L3 |

**Neste steg (utenfor dette dokumentet):** Quiz-review → mikroleksjoner → seed for `varme-ventilasjon` (**20 spørsmål**).

**Status v1.0.2:** **KLAR FOR QUIZ** — teori komplett · quiz: [QUIZ_DRAFT_VARME_VENTILASJON.md](./QUIZ_DRAFT_VARME_VENTILASJON.md) (**20 spørsmål**, eksamensverdi-audit).

---

## Relatert Phase 1 (ikke dupliser i quiz)

| P1-modul / leksjon | Full sti (eksempel) | P1 dekker | P2 `varme-ventilasjon` tester i stedet |
|--------------------|---------------------|-----------|----------------------------------------|
| `grunnleggende-elektrisitet` / `effekt-energi` | `grunnleggende-elektrisitet/effekt-energi` | P, kWh, watt intro | **Varmeoverføring**, **systemvalg**, **ventilasjon** — **ikke** «hva er watt» alene |
| `installasjon` / `inntak-kurser` | `installasjon/inntak-kurser` | Kurser, last intro | **Panelovn/gulvvarme**, **termostat**, **vifte** |
| `installasjon` / `kabel-dimensjonering` | `installasjon/kabel-dimensjonering` | Kabel intro | **Peke modulgrense** — **ikke dupliser Ib** |

> **Ingen dedikert P1-modul `varme-ventilasjon`**. P2 eier **full dybde L1–L6**.

---

## Referanser

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T15
- [THEORY_VARME_VENTILASJON_CORRECTIONS.md](./THEORY_VARME_VENTILASJON_CORRECTIONS.md) v1.0.1
- [THEORY_VARME_VENTILASJON_REVIEW.md](./THEORY_VARME_VENTILASJON_REVIEW.md)
- [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) — P, Ib, kWh (modulgrense)
- [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) — modulgrense-mønster
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) — K05/K06/K08 (metadata ved quiz)
- NEK 400-7-712 (varmekabel) ⚠️ [VERIFISER: gjeldende utgave]
- NEK 400-7-701 (våtrom — soner/IP) ⚠️ [VERIFISER]
- NEK 400-6 (verifikasjon etter arbeid) ⚠️ [VERIFISER: relevans L5]
- TEK17 (ventilasjon og energi — pensum på prinsippnivå) ⚠️ [VERIFISER: pensumutdrag ELE3030]
