# El-Teori — Vern og selektivitet Phase 2

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Vern Theory Production  
**Modul:** `vern-selektivitet`  
**Kompetansemål:** K05 (dimensjonere ledning, kabel og vern)  
**Kilde:** [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) · NEK 400 kap. 43 · FEL § 23

**Scope:** Kun teori. Ingen SQL. Ingen quiz. Ingen seed.

**Forutsetninger (Phase 1):** `installasjon/vern-selektivitet` (intro) · `fel-forskrifter/overstrom-beskyttelse` · `fel-forskrifter/jordfeil-rcd` · `installasjon/kabel-dimensjonering` · `installasjon/fordelingstavle` · `installasjon/inntak-kurser`

**Verifikasjonskonvensjon:** Påstander merket `⚠️ [VERIFISER: …]` krever kontroll mot gjeldende NEK 400-utgave og FEL før publisering i app.

**Phase 2 vs. Phase 1:** P1 introduserte selektivitet, hoved/gruppevern og 30 mA / 300 mA-eksempelet. Denne modulen går **dypere** i karakteristikker (B/C/D), koordinering (Iz ≥ In ≥ Ib), RCD-hierarki, tidsforsinkelse og eksamensscenarioer — **ikke** full kabeltabell (NEK 400-modulen) og **ikke** jordingsystem (jording-modulen).

| # | Slug | Tittel |
|---|------|--------|
| L1 | `vern-typer` | Overstrømsvern — typer og karakteristikker |
| L2 | `vern-koordinering` | Koordinering In, Iz og Ib |
| L3 | `selektivitet-grunnlag` | Selektivitet — grunnprinsipp |
| L4 | `selektivitet-rcd` | Selektivitet mellom RCD-er |
| L5 | `hoved-gruppe` | Hovedvern vs. gruppevern |
| L6 | `vern-feil` | Feil vernvalg — konsekvenser og eksamen |

---

## L1 — Overstrømsvern — typer og karakteristikker

**Modul:** `vern-selektivitet/vern-typer`  
**Varighet:** 12 min  
**Regelverk:** NEK 400 kap. 43 (beskyttelse mot overstrøm), FEL § 23, IEC 60898 (MCB bolig)

---

### Hva må kandidaten kunne?

- Skille **MCB-karakteristikker B, C og D** etter lasttype og innledende strømstøt (inrush)
- Tolke merking på automatsikring — f.eks. **B16**, **C20**, **D10** (karakteristikk + In)
- Velge riktig karakteristikk for **boliglast**, **motor** og **transformator** (intro-nivå)
- Forklare forskjellen mellom **overlast** og **kortslutning** i vernperspektiv
- Unngå Phase 1-nivå «B16 betyr 16 A» uten karakteristikk — fokus på **når** vernet utløser

---

### Faglig teori

Phase 1 introduserte at vern beskytter mot overstrøm. Phase 2 presiserer **hvilken type vern** og **hvilken utløsekarakteristikk** som matcher belastningen.

**Automatsikring (MCB) — hovedbegreper:**

| Symbol | Betydning |
|--------|-----------|
| **In** | Nominell strøm — vernets merkeverdi (f.eks. 16 A i B16) |
| **B / C / D** | **Utløsekarakteristikk** — hvor raskt vernet tåler innledende strømspidser |
| **Irn** | Overlastområde — termisk utløsning (typisk 1,13–1,45 × In for B, avhengig av tid) |
| **Im** | Magnetisk utløser — kortslutningsområde (typisk 3–5 × In for B, høyere for C/D) |

**Symbolskille:** **Im** = vernets magnetiske utløseterskel. **Ik** = kortslutningsstrøm i anlegget/feilpunktet (brukes i L3 og L6 om Zs).

**Karakteristikk B — «bolig» / generell last:**

- Lav terskel for magnetisk utløsning — typisk **3–5 × In**
- Passer **resistive og blandede boliglast** (belysning, stikk, ovn uten stor innrush)
- **Eksamensstandard:** B-vern er vanligste valg i norske boliganlegg når ikke annet spesifiseres

**Karakteristikk C — middels innrush:**

- Magnetisk utløsning typisk **5–10 × In**
- Passer **belysning med store innledende strømmer**, små motorer, noe elektronikk
- Feil valg: C der B holder — ved **samme In og samme feilstrøm If** utløser C **senere** magnetisk enn B (høyere Im). **C på ren boliglast uten innrush-behov** er unødvendig og kan gi **tregere kortslutningsutløsning** enn B — ikke «dårligere vern generelt», men feil tilpasset last

**Karakteristikk D — høy innrush:**

- Magnetisk utløsning typisk **10–20 × In**
- Passer **transformatorer, store motorer, kompressorer** med høy startstrøm
- **Eksamensfelle:** D-vern på vanlig stikkontaktkurs uten behov → kabel kan **brenne** før vern utløser ved kortslutning

**Overlast vs. kortslutning (vernfunksjon):**

| Feiltype | Strømnivå | Utløsningsmekanisme | Tid |
|----------|-----------|---------------------|-----|
| **Overlast** | Litt over In (f.eks. 18 A på B16) | **Termisk** (bimetall) | Sekunder til minutter |
| **Kortslutning** | Svært høy If (hundrevis–tusenvis A) | **Magnetisk** (elektromagnet) | Millisekunder |

FEL § 23 krever at anlegget er beskyttet mot overstrøm. NEK 400 kap. 43 viser **hvordan** vern velges og koordineres — karakteristikk er del av dette.

**Typiske merkingseksempler:**

| Merking | Tolkning |
|---------|----------|
| **B16** | Type B, In = 16 A |
| **C20** | Type C, In = 20 A |
| **D10** | Type D, In = 10 A (høy innrush-toleranse, lavere In) |

⚠️ [VERIFISER: eksakte multiplikatorer for B/C/D mot gjeldende IEC 60898 / NEK 400-tabeller ved seed]

---

### Hvorfor regelen finnes i praksis

En **eneste** utløsekurve passer ikke alle laster. Motor og transformator trenger høyere korttidsterskel for **startstrøm** — uten C eller D ville vernet løse ut ved hver oppstart. Boliglast trenger **rask** kortslutningsutløsning — derfor B når innrush er moderat.

Feil karakteristikk gir enten **nuisance tripping** (for lav terskel) eller **utilstrekkelig beskyttelse** (for høy terskel).

---

### Praktisk eksempel

Montøren skal sette vern på ny **belysningskurs** (kun LED og stikk i soverom). Kollegaen foreslår **C20** «fordi det er mer robust». Riktig faglig vurdering: dimensjoner **Ib** etter last, velg **In** og kabel etter Iz ≥ In ≥ Ib, velg **B** med mindre lasten har dokumentert høy innrush. C20 uten behov kan gi **for treg** magnetisk utløsning ved kortslutning sammenlignet med B med riktig In.

**Motorexempel (intro):** Kompressor merket startstrøm 7 × In. **B-vern** kan løse ut ved start → vurder **C** eller **D** etter produsent og NEK 400 — **ikke** «bare skru opp In» uten kabelkontroll.

---

### Typiske feil på teoriprøven

- Tror **B16** bare betyr «16 ampere» — glemmer **B** = karakteristikk
- Velger **D** «for sikkerhets skyld» på all boliglast
- Forveksler **In** (vern) med **Ib** (belastning) og **Iz** (kabel)
- Tror **større vern alltid er tryggere** — oversizing gir dårlig overlastbeskyttelse
- Sier **C og D er like** — D tåler **betydelig høyere** innrush

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «C20 er alltid bedre enn B16» | Karakteristikk + In må matche **last og kabel** |
| «D på stikkontakt er standard» | Bolig = typisk **B** med mindre spesielt innrush |
| «Overlast og kortslutning løses likt» | Overlast = **termisk**, kortslutning = **magnetisk** |
| «In = max last jeg kan ha» | **Ib** kan være lavere; **Iz** og koordinering avgjør |
| «Vernkarakteristikk er valgfritt» | Feil B/C/D = feil beskyttelse eller nuisance tripping |

---

### Huskeregler

- **B = bolig/generell** · **C = moderat innrush** · **D = høy innrush**
- Les **hele merkingen** — bokstav + tall
- **Større In er ikke alltid riktig** — sjekk Iz ≥ In ≥ Ib
- Kortslutning skal utløses **raskt** — feil karakteristikk = brannfare

---

### Hva kandidaten må kunne på teoriprøven

- Tolke **B16 / C20 / D10** uten å glemme bokstav
- Velge karakteristikk i **scenario** (motor vs. belysning vs. ovn)
- Skille **overlast** og **kortslutning** i vernperspektiv
- Forklare **hvorfor** D ikke er standard boligvern
- Koble til L2 for **In**-valg etter Ib og Iz

---

### Oppsummering

Vernkarakteristikk (B/C/D) bestemmer **hvordan** automaten reagerer på strøm — ikke bare **når** nominell grense nås. På ELE3030 møter du typisk scenarioer der montøren må velge riktig bokstav for lasttype, og unngå «D for alt» eller «større vern løser alt». Neste leksjon kobler **In** til kabel (**Iz**) og belastning (**Ib**).

---

## L2 — Koordinering In, Iz og Ib

**Modul:** `vern-selektivitet/vern-koordinering`  
**Varighet:** 12 min  
**Regelverk:** NEK 400 kap. 43, kap. 52 / Tillegg 52B (Iz), FEL § 23

---

### Hva må kandidaten kunne?

- Anvende grunnregelen **Iz ≥ In ≥ Ib** konsekvent
- Forklare konsekvens av **for stort vern** (In > Iz) og **for lite vern** (In < Ib ved normal drift)
- Skille **Ib** (designbelastning), **In** (vernnominell) og **Iz** (kabel strømtålighet)
- Koble vernvalg til kabel dimensjon uten full tabellregning (referanse til P1/NEK-modul)
- Vurdere **oppvarming av kabel** ved overlast når In er for høyt

---

### Faglig teori

Koordinering mellom kabel og vern er **kjernen i K05** på eksamen. Phase 1 ga intro til Iz ≥ In ≥ Ib. Phase 2 bruker regelen aktivt i **scenario og feilvalg**.

**Definisjoner:**

| Symbol | Hva det er | Typisk kilde |
|--------|------------|--------------|
| **Ib** | Belastningens **driftsstrøm** (hva kursen trenger) | P = U × I × cos φ → I |
| **In** | Vernets **nominelle strøm** (merking B16 → In = 16 A) | Automatsikring |
| **Iz** | Kabelens **strømtålighet** etter tabell + derating | NEK 400 Tillegg 52B |

**Grunnregelen:**

```
Iz ≥ In ≥ Ib
```

**Tolkning i praksis:**

1. Beregn eller estimer **Ib** for kursen
2. Velg **In** ≥ Ib (med margin — vern skal ikke ligge på 100 % kontinuerlig)
3. Velg kabel slik at **Iz** ≥ In
4. Verifiser **kortslutningsutløsning** separat (Zs / Ik min) — jording-modulen og NEK 400 kap. 41

**For stort vern (In for høy i forhold til Iz eller Ib):**

| Problem | Konsekvens |
|---------|------------|
| **In > Iz** | Kabel kan **overopphetes** — vern beskytter ikke kabelen ved overlast |
| **In >> Ib** | Kabel kan bære overlast **lenge** før termisk utløsning — brannfare |
| Eksamen: «B25 på 2,5 mm² med Ib = 14 A, Iz = 21 A» | **In = 25 > Iz = 21** → **UFORSVARLIG** |

**For lite vern (In for lav):**

| Problem | Konsekvens |
|---------|------------|
| **In < Ib** | **Nuisance tripping** — vern løser ved normal drift |
| Eksamen: «B10 på komfyrkurs Ib = 16 A» | Uakseptabelt — kursen kan ikke drives |

**Typisk god praksis (bolig, veiledende):**

- **In** litt over **Ib** (f.eks. Ib = 14 A → B16)
- **Iz** ≥ In med margin (2,5 mm² ref. B1/B2 ≈ 21 A → B16 OK)

⚠️ [VERIFISER: Iz-verdier mot aktuell NEK 400-tabell og forlegning i oppgavetekst]

**Koordinering er ikke «velg største vern»:**

Montøren sier «B20 for sikkerhets skyld» på kurs med Ib = 12 A og 1,5 mm² (lav Iz). Vernet **løser ikke** ved kortslutning raskt nok, eller In > Iz — **to separate feil** som eksamen tester.

---

### Hvorfor regelen finnes i praksis

Kabel og vern må **jobbe sammen**. Vernet er kabelens «siste forsvar» ved overlast. Hvis vernet er for stort, er kabelen **forsvarsløs** mot termisk skade. Hvis vernet er for lite, er anlegget **ubrukelig**.

FEL krever forsvarlig vern; NEK 400 gir **tallregelen** montøren slår opp og dokumenterer.

---

### Praktisk eksempel

**Varmtvannsbereder 230 V, 3000 W, cos φ ≈ 1:**

Ib = P / U = 3000 / 230 ≈ **13 A**

Montøren velger **B16** og **2,5 mm²** (Iz ≈ 21 A etter tabell for valgt forlegning).

Sjekk: Iz (21) ≥ In (16) ≥ Ib (13) → **OK**

Feil kollegaforslag: **B25** «for margin» uten å sjekke — In = 25 nærmer seg eller overstiger Iz avhengig av forlegning → **avvis**.

---

### Typiske feil på teoriprøven

- Sjekker bare **In ≥ Ib** og glemmer **Iz ≥ In**
- Tror **B20 alltid OK** på 2,5 mm²
- Forveksler **sikring 20 A** med **automat B20** uten karakteristikk (samme In-prinsipp, ulik standard)
- Glemmer at **oppvarming** er problemet — ikke «strømmen går»
- Bruker **Ib = In** som mål — ingen driftsmargin

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «In = 20 A, da holder 2,5 mm²» | Må sjekke **Iz** for forlegning — ikke anta |
| «Større vern = tryggere» | **In > Iz** = kabel ubeskyttet |
| «Vern løser ut, så det er OK» | **Nuisance tripping** = In for lavt |
| «Iz er det samme som In» | **Iz** = kabel · **In** = vern |
| «Bare regn P/U, resten ordner seg» | Full kjede: **Ib → In → Iz** |

---

### Huskeregler

- **Iz ≥ In ≥ Ib** — memorer rekkefølgen
- Regn **Ib** først · velg **In** · verifiser **Iz**
- **In > Iz** = avvis alltid
- Kortslutning krever **egen sjekk** (Zs) — ikke bare denne regelen

---

### Hva kandidaten må kunne på teoriprøven

- Løse **scenario** med P, U, kabel og vernvalg
- Identifisere **In > Iz** og **In < Ib** i distraktorer
- Forklare **konsekvens** (brann vs. nuisance tripping)
- Referere til tabell uten å regne full NEK-oppgave — bruke oppgitte Iz
- Koble til selektivitet (L3) — koordinering gjelder **hele vernkjeden**

---

### Oppsummering

Iz ≥ In ≥ Ib er **eksamensformelen** for kabel/vern-koordinering. Phase 2 tester om du kan **anvende** den i scenario, ikke bare recitere den. Feil vern størrelse er enten **for stor** (kabel brann) eller **for liten** (tripping). L3 flytter fokus til **hvilken vern** som skal løse når flere vern er i serie.

---

## L3 — Selektivitet — grunnprinsipp

**Modul:** `vern-selektivitet/selektivitet-grunnlag`  
**Varighet:** 10 min  
**Regelverk:** NEK 400 kap. 43, IEC 60947-2 (oversikt)

---

### Hva må kandidaten kunne?

- Forklare **selektivitet** — vernet nærmest feilen skal løse ut først
- Skille **strøms-**, **tids-** og **energiselektivitet** (oversikt)
- Begrunne hvorfor **hele tavle** ikke skal mørklegges ved lokal kortslutning
- Gjenkjenne selektivitetskrav i **bolig og næring** (oversikt)
- Unngå Phase 1-nivå «30 mA før 300 mA» alene — det er **RCD-selektivitet** (L4)

---

### Faglig teori

**Selektivitet (selectivity)** = koordinert utløsning slik at **minst mulig** av anlegget kobles ut ved feil.

**Mål:**

- **Lokal feil** → **lokal vern** løser
- **Oppstrøms vern** skal **ikke** løse samtidig (ideelt) eller senere (akseptabelt backup)

**Tre mekanismer (oversikt til ELE3030):**

| Type | Prinsipp | Typisk bruk |
|------|----------|-------------|
| **Strømselektivitet** | Oppstrøms vern har **høyere In** eller **høyere terskel** — kortslutningsstrøm i grenseland løser bare gruppevern | MCB-hierarki |
| **Tidsselektivitet** | Oppstrøms vern har **forsinkelse** (tidsforsinkelse, selektiv hovedvern) | Tavle, næring |
| **Energiselektivitet** | Spesialvern begrenser **let-through energy** — industri, kraftige kortslutninger | Utover vanlig bolig |

**Enkel boligmodell:**

```
Inntak/hovedvern (høyere In, evt. forsinkelse)
    └── Gruppevern kurs 1 (lavere In)
    └── Gruppevern kurs 2
    └── ...
```

Ved kortslutning **på kurs 2** skal **gruppevernet for kurs 2** løse — ikke hovedvern (forutsatt riktig koordinering).

**Ikke-selektivt (dårlig):**

- Kortslutning i **ett soverom** → **hele leiligheten** mørk
- Vanskelig **feilsøking** — hvilken kurs feilet?
- Lengre **nedetid** for hele anlegget

**Selektivitet vs. backup:**

- **Selektivt:** Bare gruppevern løser
- **Backup (cascade):** Gruppe + hoved løser — **dårligere**, men hoved skal tåle kortslutning uten skade
- Eksamen: «Hovedvern skal **ikke** løse ved feil på enkeltkurs» = **selektivitetskrav**

**Kobling til karakteristikk (L1):**

Hvis gruppevern er **B16** og hovedvern **B25**, kan strømselektivitet oppnås fordi kortslutningsstrøm **Ik** ved kursfeil er **høy nok** til å nå B16s magnetiske utløser (**Im**), mens B25 **ikke** når Im — **avhengig av Ik, Im og kurser**. Full beregning er utover ELE3030 — **prinsipp** er eksamensnivå.

---

### Hvorfor regelen finnes i praksis

Uten selektivitet mister **hele bygningen** strøm ved **en liten feil**. For næring betyr det produksjonsstopp; for bolig at kjøleskap og alarm mister strøm når **stikkontakt kortsluttes**.

Selektivitet begrenser **omfang** og gjør **feilsøking** mulig — du vet hvilken kurs som løste ut.

---

### Praktisk eksempel

Leilighet: kortslutning i **stikk på barnerom**. **B16 gruppevern** løser — kun barnerom mister strøm. Resten av leiligheten har strøm. Montøren finner feilen lokalt.

**Uten selektivitet:** **Hovedvern 63 A** løser også → hele leiligheten mørk → eier ringer «alt er borte» → feilsøking tar lengre tid.

---

### Typiske feil på teoriprøven

- Tror selektivitet = **«minst mulig strøm»** (forveksler med energieffektivitet)
- Sier **«automatisk selektivitet»** finnes uten koordinering — **feil**
- Forveksler **selektivitet** med **redundans** (to vern på samme kurs)
- Glemmer at **tidsforsinkelse** er et selektivitetsverktøy
- Tror **alle vern skal løse** ved kortslutning — **motsatt** av selektivitet

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Selektivitet = 30 mA før 300 mA» | Det er **RCD-selektivitet** — egen leksjon (L4) |
| «Større hovedvern = automatisk selektivt» | Krever **koordinering** (In, tid, energi) |
| «Hele huset mørkt er OK» | **Dårlig selektivitet** — lokal feil skal være lokal |
| «Selektivitet gjelder bare industri» | Også **bolig** — MCB + RCD hierarki |
| «Kortslutning løser alltid alt» | **Kun riktig vern** skal løse først |

---

### Huskeregler

- **Lokal feil → lokal vern**
- Strøm · tid · energi — **tre veier** til selektivitet
- Selektivitet ≠ RCD — men **RCD kan** koordineres selektivt (L4)
- «Alt mørkt» = **rødt flagg** i scenario

---

### Hva kandidaten må kunne på teoriprøven

- Definere selektivitet uten å blande med **Iz/In/Ib**
- Navngi **strøm-, tids- og energiselektivitet** (oversikt)
- Forklare **hvorfor** gruppevern skal løse ved kursfeil
- Gjenkjenne **dårlig selektivitet** i scenario
- Skille L3 (MCB-hierarki) fra L4 (RCD-hierarki)

---

### Oppsummering

Selektivitet handler om **omfang** — hvor mye av anlegget som kobles ut. På eksamen tester de om du forstår at **gruppevern** skal ta lokal feil, og at «automatisk selektivitet» uten planlegging er en **distraktor**. RCD-spesifikke hierarkier behandles i L4.

---

## L4 — Selektivitet mellom RCD-er

**Modul:** `vern-selektivitet/selektivitet-rcd`  
**Varighet:** 12 min  
**Regelverk:** NEK 400-4-41 (kap. 411, automatisk utkobling), NEK 400-5-53 (kap. 531, RCD-utstyr; kap. 536, koordinering/selektivitet), FEL § 21, IEC 61008/61009

---

### Hva må kandidaten kunne?

- Beskrive **300 mA hoved-RCD** vs. **30 mA gruppe-RCD** — ulike formål
- Forklare **tidsforsinkelse (S-type / selektiv RCD)** i vernhierarki
- Løse **scenario** med jordfeil på én kurs — hvilket vern løser?
- Skille **personvern (30 mA)** fra **brannvern (300 mA)** — oversikt
- Unngå Phase 1-gjenkalling uten dybde — **hvorfor** og **når** feil hierarki feiler

---

### Faglig teori

Phase 1 introduserte: «30 mA gruppe før 300 mA hoved ved jordfeil på kurs.» Phase 2 utdyper **formål**, **tidsforsinkelse** og **feilscenarier**.

I NEK 400:2022 ligger **funksjonelle krav** til beskyttelse mot sjokk i **NEK 400-4-41** (kap. 411). **Valg og montasje** av RCD — inkl. krav til selektiv koordinering mellom jordfeilvern — er i **NEK 400-5-53** (kap. **531** for utstyr, kap. **536** for koordinering/selektivitet).

**RCD — grunnleggende (repeter kort):**

RCD utløser ved **differanse** mellom strøm inn og ut på L/N (typisk IΔn = 30 mA eller 300 mA).

**Typisk bolighierarki:**

| Nivå | IΔn | Formål |
|------|-----|--------|
| **Gruppe-RCD** | **30 mA** | **Personbeskyttelse** — rask utkobling ved jordfeil på utsatte kurser |
| **Hoved-RCD** | **300 mA** (ev. 100 mA) | **Brannbeskyttelse** — oppdager større jordfeil, backup, ikke primær personvern på gruppe |

**Selektivt RCD-opplegg (ideal):**

Jordfeil **på bad-kurs** (under 30 mA RCD):

1. **30 mA gruppe-RCD** løser — kun bad mister strøm
2. **300 mA hoved-RCD** står (feilstrøm under 300 mA terskel, eller tidsforsinkelse)

**Uten selektivitet:**

- Jordfeil på bad → **300 mA hoved** løser først → **hele boligen** mister strøm
- Dårligere personbeskyttelse og feilsøking

**Tidsforsinkelse (S-type / selektiv):**

Hoved-RCD kan ha **forsinket utløsning** (typisk **40 ms** for 30 mA-feil i underordnet vern — ⚠️ [VERIFISER: tider mot aktuell norm]) slik at **underordnet 30 mA RCD** rekker å koble ut først.

**Viktig skille:**

| RCD-type | Ikke forveksle med |
|----------|-------------------|
| 30 mA | «Brann-RCD alene er nok» — **personvern krever 30 mA** der FEL/NEK krever det |
| 300 mA | «Personvern» — **300 mA er for brann/feilbegrensning**, ikke direkte berøringssbeskyttelse |

**Scenario — jordfeilstrøm 25 mA:**

- Oppstår på kurs bak **30 mA RCD** → **30 mA løser** (25 mA > terskel med toleranse — ⚠️ [VERIFISER: utløsegrense 0,5×–1× IΔn])
- **300 mA hoved** løser **ikke** (under 300 mA)

**Scenario — jordfeilstrøm 150 mA (isolasjonssvikt hovedkurs):**

- Kan løse **300 mA hoved** — riktig nivå for **større feil**
- Gruppe-RCD kan også løse hvis i samme gren

**Kombinasjon MCB + RCD:**

Typisk **RCBO** (kombi) på enkeltkurs eller **RCD + MCB** i serie. Selektivitet gjelder **hele kjeden** — feil vern rekkefølge kan gi **total utkobling**.

---

### Hvorfor regelen finnes i praksis

30 mA gir **rask utkobling** ved farlig berøringsspenning — 300 mA alene er **for grov** for personvern på de fleste kurser. 300 mA fanger **større jordfeil** og begrenser brann. **Hierarki** sikrer at **minst mulig** kobles ut og **riktig vern** tar riktig feil.

---

### Praktisk eksempel

**Nytt bad, våtrom:** Montøren plasserer **30 mA RCBO** på badekurs. **300 mA hoved-RCD** står i inntak. Ved jordfeil i varmekabler på bad skal **RCBO** løse — resten av boligen har strøm. Verifiser **selektivitet** mot produsentdata ved tvil (næring).

**Feil:** Kun **300 mA hoved** på badkurs uten 30 mA der krevd → **brudd på personbeskyttelse** — ikke «selektivitetsproblem» alene, men **lovbrudd**.

---

### Typiske feil på teoriprøven

- Tror **300 mA erstatter 30 mA** på våtrom
- Sier **«RCD er RCD»** — **IΔn** avgjør formål
- Glemmer **tidsforsinkelse** ved selektiv hoved-RCD
- Tror **jordfeil alltid løser hoved** — feil hierarki
- Forveksler **RCD** med **MCB** selektivitet

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «300 mA er nok overalt» | **30 mA** der FEL/NEK krever personvern |
| «30 mA hoved er best» | Kan gi **nuisance** + **mister brannnivå** i hierarki |
| «S-type er valgfritt pynt» | **Tidsselektivitet** for koordinering |
| «Jordfeil = alltid alt ut» | **Gruppe-RCD** skal ta lokal jordfeil |
| «RCBO gjør selektivitet unødvendig» | RCBO på kurs + hoved krever fortsatt **plan** |

---

### Huskeregler

- **30 mA = person** · **300 mA = brann/backup** (oversikt)
- **Lokal jordfeil → lokal RCD**
- **S-type / forsinkelse** = tid-selektivitet mellom RCD
- Sjekk **FEL/NEK** for hvor 30 mA er **påkrevd**

---

### Hva kandidaten må kunne på teoriprøven

- Løse **jordfeil-scenario** med 30 mA og 300 mA i hierarki
- Forklare **hvorfor** hele huset mister strøm (feil selektivitet)
- Skille **person-** og **brann-RCD** formål
- Nevne **tidsforsinkelse** som selektivitetsgrep
- Koble til **jording-modulen** (PE-feilstrømvei) uten å repetere Zs-regning

---

### Oppsummering

RCD-selektivitet er **high-frequency** på ELE3030 — ofte som scenario «hva skjer ved jordfeil på kurs X?». Husk **30 mA før 300 mA** med **formål**, ikke bare som slogan. L5 plasserer dette i **hoved- vs. gruppevern**-strukturen i tavlen.

---

## L5 — Hovedvern vs. gruppevern

**Modul:** `vern-selektivitet/hoved-gruppe`  
**Varighet:** 10 min  
**Regelverk:** NEK 400-4-43 (kap. 43, overstrøm), NEK 400-5-53 (kap. 536, koordinering/selektivitet) · `installasjon/fordelingstavle`

---

### Hva må kandidaten kunne?

- Skille **hovedverns** og **gruppeverns** rolle i fordelingstavle
- Vurdere selektivitet ved **kortslutning i tavle** vs. **kortslutning på kurs**
- Tolke **enlinjeskjema** med vernhierarki (hoved → underfordeling → gruppe)
- Plassere **RCD og MCB** riktig i hierarki (oversikt)
- Koble til Phase 1 `fordelingstavle` og `inntak-kurser` uten å repetere tavleoppbygging

---

### Faglig teori

**Vernhierarki — typisk bolig:**

```
Nett → Måler → Hovedbryter/hovedvern (In høy, f.eks. 63 A)
              → [300 mA RCD hoved] (valg/struktur)
              → Gruppevern 1 (B16) → [30 mA RCD] → Kurser
              → Gruppevern 2 (B10)
              → ...
```

**Hovedvern — funksjoner:**

- Beskytter **hele installasjonen** mot overbelastning
- **Isolerer** anlegg for vedlikehold (hovedbryter)
- **Koordinerer** med nett/inntak (kabel dimensjon inntak)
- Skal **bryte** kortslutningsstrøm ved feil i tavle — **Icn** (bryteevne) dimensjonert for forventet **Ik** i tavlen. **Rask utkobling på kurs** (Zs / **Ia**) er egen sjekk — se jording-modulen

**Gruppevern — funksjoner:**

- Beskytter **en kurs** eller **gruppe kurser**
- **Selektivt** skal løse ved feil **nedstrøms** uten at hoved løser
- Typisk **lavere In** enn hoved

**Kortslutning i tavle vs. på kurs:**

| Feilplassering | Forventet utløsning |
|----------------|---------------------|
| **På kurs** (stikk, kabel i vegg) | **Gruppevern** for den kursen |
| **Mellom gruppevern og uttak** | **Gruppevern** |
| **I tavle** på kurs-side av gruppevern | **Gruppevern** (kortslutning høy nok) |
| **På hovedsiden** / buss | **Hovedvern** — kan ikke forvente gruppevern selektivt |

**Enlinjeskjema — lesetips til eksamen:**

1. Identifiser **inntak** og **hovedvern** (øverst/venstre)
2. Følg **grener** til **gruppevern**
3. Se **RCD-plassering** — før eller etter MCB, felles eller per kurs
4. Ved feil: «Hvor i skjemaet er feilen?» → bestem **hvilket vern**

**Typisk spørsmål:** «Kortslutning mellom fase og nøytral **i tavle etter B16**» → **B16 løser**, hoved står (ideal selektivitet).

**Underfordeling (næring, intro):**

```
Hoved → Underfordeling hovedvern → Gruppevern
```

Selektivitet kreves **på hvert nivå** — ikke bare bolig.

---

### Hvorfor regelen finnes i praksis

Tavlen er **senteret** for vernkoordinering. Hovedvern beskytter **inntakskabel** og **total belastning**. Gruppevern **segmenterer** feil. Uten tydelig hierarki blir **feilsøking** og **drift** dyrere.

---

### Praktisk eksempel

Montøren feilsøker: «Hele leiligheten mister strøm når jeg kobler inn microbølgeovn på kjøkken.» Sjekkliste: **Er det jordfeil eller overlast?** Mål **jordfeilstrøm**. Hvis **hoved-RCD 300 mA** løser, men **gruppe-RCD 30 mA** ikke er i kjeden for kjøkken → **feil RCD-plassering** eller **feil i hierarki** — ikke «ovnen er defekt» alene.

---

### Typiske feil på teoriprøven

- Plasserer **hovedvern** som svar på **kursfeil** i scenario
- Forveksler **hovedbryter** (isolasjon) med **vernfunksjon** alene
- Leser **enlinjeskjema** uten å følge **strømvei**
- Glemmer **RCD** i hierarki — ser bare MCB
- Tror **ett vern** kan dekke alt selektivt uten **undervern**

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Hovedvern ved stikkfeil» | **Gruppevern** — med mindre feil er i tavle foran gruppe |
| «RCD alltid etter hoved» | Avhenger av **selektiv plan** — tegn skjema |
| «B16 og B63 er selektive automatisk» | Krever **Ik, Im, tid, In**-vurdering — prinsipp, ikke garanti |
| «Underfordeling = bolig» | Næring — **samme prinsipp** |
| «Hovedvern = størst mulig» | Hoved dimensjoneres etter **inntak og total Ib** |

---

### Huskeregler

- **Hoved** = hele anlegg · **Gruppe** = en kurs/gruppe
- **Feil på kurs → gruppevern**
- Les **enlinjeskjema** fra inntak nedover
- **RCD** inngår i hierarki — ikke separat «magisk» lag

---

### Hva kandidaten må kunne på teoriprøven

- Tegne/ lese **enkelt hierarki** hoved → gruppe
- Bestemme **hvilket vern løser** gitt feilplassering
- Skille **tavlefeil** vs. **kursfeil**
- Integrere **RCD** i svar (L4)
- Unngå å **oversize hoved** som «løsning» på selektivitet

---

### Oppsummering

Hoved- og gruppevern er **roller**, ikke bare størrelser. Eksamen tester **plassering i hierarki** — særlig med enlinjeskjema og «hva skjer ved feil her?». L6 samler **typiske feil** og **sjekkliste** for prøven.

---

## L6 — Feil vernvalg — konsekvenser og eksamen

**Modul:** `vern-selektivitet/vern-feil`  
**Varighet:** 10 min  
**Regelverk:** FEL § 23 · NEK 400 kap. 41, 43 · FEL § 12 (verifikasjon)

---

### Hva må kandidaten kunne?

- Identifisere **typiske feil**: oversized vern, feil B/C/D, manglende RCD, dårlig selektivitet
- Kjenne **konsekvenser**: brann, nuisance tripping, manglende beskyttelse, total utkobling
- Gjenkjenne **eksamensdistraktorer** («automatisk selektivitet», «større vern er tryggere»)
- Anvende **sjekkliste for vernvalg** under prøve
- Skille **symptom** (tripping) fra **årsak** (feil vern vs. feil last vs. jordfeil)

---

### Faglig teori

**Typiske feil vernvalg — oppslagstabell:**

| Feil | Symptom/konsekvens | Eksamen |
|------|-------------------|---------|
| **In > Iz** | Kabel brann ved overlast | «B25 på 2,5 mm², Iz=21» |
| **In << Ib** | Nuisance tripping | «B10 på 16 A last» |
| **D på bolig uten innrush** | Treg kortslutningsutløsning | «D20 på belysning» |
| **B på motor med høy start** | Tripping ved start | «B16 på kompressor» |
| **Kun 300 mA, mangler 30 mA** | Personvern mangler | Våtrom, utendørs |
| **300 mA løser før 30 mA** | Hele huset mørkt | Jordfeil-scenario |
| **«Automatisk selektivitet»** | Ingen plan — cascade | Distraktor |
| **Vern uten kortslutningssjekk** | Zs / **Ia** (Ik min) ikke oppfylt | Zs for høy (jording-modul) |

**Sjekkliste — vernvalg på eksamen (5 steg):**

1. **Hva er feiltypen?** Overlast · kortslutning · jordfeil
2. **Ib?** Regn last (P/U) eller oppgitt
3. **Iz ≥ In ≥ Ib?** Kabel og vern koordinert
4. **B/C/D?** Lasttype og innrush
5. **Selektivitet?** Hvilket vern skal løse — MCB og RCD

**Verifikasjon (FEL § 12):**

Ved ferdigstillelse skal vern **prøves** — funksjon, ikke bare visuell inspeksjon. Feil vern oppdages ved **måling** (loop, RCD-test) — ikke alltid ved første drift.

**Symptom vs. årsak — eksamensstrategi:**

| Symptom bruker beskriver | Mulige årsaker (ikke bare én) |
|--------------------------|-------------------------------|
| «Sikringen løser hele tiden» | Overlast (In for lavt) · jordfeil · feil RCD · delvis kortslutning |
| «Alt mørkt ved liten feil» | Dårlig selektivitet · feil RCD-nivå |
| «Vern løser ikke ved kortslutning» | In > Iz · feil D · Zs for høy |
| «Det lufter brent» | In >> Ib · In > Iz · termisk skade |

**Phase 2-modulens avgrensning:**

| Dekkes her | Dekkes andre steder |
|------------|---------------------|
| Vern B/C/D, In/Ib/Iz, selektivitet | **NEK 400:** full Iz-tabell |
| RCD-hierarki | **Jording:** Zs, PE |
| Feil vern konsekvens | **P1:** intro selektivitet |

---

### Hvorfor regelen finnes i praksis

Feil vern er **silent killer** — anlegget kan «virke» til det **ikke** gjør det. Oversized vern **skjuler** overlast inntil kabel er skadet. Undersized vern **maskerer** ikke feil — men gir **driftsproblemer**. Eksamen tester om montøren **gjenkjenner** feilen før den bygges inn.

---

### Praktisk eksempel — Eksamensscenario

«Montøren har montert **C25** på **2,5 mm²** kabel (Iz = 21 A etter oppgave). Belastning Ib = 18 A. Eier klager på at «det lufter varmt i tavlen». Hva er feilen?»

**Analyse:**

- In (25) > Iz (21) → **kabel ubeskyttet** ved overlast — **hovedfeilen**
- Ib (18) < In (25) → vern løser **ikke** ved 18 A overlast → **oppvarming**
- **Riktig:** Velg In ≤ Iz. **B20** oppfyller **21 ≥ 20 ≥ 18**. **B16** gir mer margin (**21 ≥ 16 ≥ 18**). **B25/C25** er fortsatt **uforsvarlig** (In > Iz).

**Svar på eksamen:** **In > Iz** — vern for stort i forhold til kabel. Nedgrader In eller oppgrader kabel.

---

### Typiske feil på teoriprøven

- Velger **første svar** som nevner «vern» uten å sjekke **In/Iz**
- Biter på **«automatisk selektivitet»**
- Glemmer **RCD** i jordfeil-scenario
- Tror **tripping = for lite vern** alltid — kan være **jordfeil** eller **kortslutning**
- Ignorerer **karakteristikk** (B/C/D) i feilvalg-spørsmål

---

### Eksamensfeller — topp 10 modulen

| # | Felle |
|---|-------|
| 1 | «Større vern = tryggere» |
| 2 | «Automatisk selektivitet uten koordinering» |
| 3 | In > Iz |
| 4 | D-vern på all boliglast |
| 5 | 300 mA erstatter 30 mA |
| 6 | Glemmer Ib — regner bare In |
| 7 | Hovedvern løser ved kursfeil = OK |
| 8 | RCD og MCB selektivitet = samme regler |
| 9 | «Vern løser = vern OK» (nuisance vs. beskyttelse) |
| 10 | Symptomdiagnose uten **feiltype** |

---

### Huskeregler — eksamensdag

- **5-stegs sjekkliste** — Ib · Iz/In · B/C/D · selektivitet · verifikasjon
- **In > Iz** = nesten alltid feil i scenario
- **«Automatisk»** uten plan = distraktor
- **30 mA vs 300 mA** — formål først
- **Lokal feil → lokal vern**

---

### Hva kandidaten må kunne på teoriprøven

- Finne **feil påstand** blant 4 alternativer («hvilken er feil om vern?»)
- Løse **montør-scenario** med konsekvens
- Bruke **sjekkliste** systematisk under tidspress
- Skille modulens tema fra **NEK tabell** og **jording Zs**
- Referere **FEL § 23** (overstrøm) og **§ 12** (kontroll) korrekt

---

### Oppsummering

L6 er **integrasjon** — eksamen blander ofte vern, kabel, RCD og selektivitet i **ett scenario**. Modulen gir deg **gjenkjenningsmønstre** og **sjekkliste**, ikke alle tall i hodet. Gå tilbake til L1–L5 for detaljer; på prøven vinner **systematisk eliminering** av distraktorer.

---

## Moduloppsummering

| Leksjon | Kjerne |
|---------|--------|
| L1 `vern-typer` | B/C/D · overlast vs. kortslutning |
| L2 `vern-koordinering` | Iz ≥ In ≥ Ib |
| L3 `selektivitet-grunnlag` | Strøm · tid · energi — lokal feil |
| L4 `selektivitet-rcd` | 30 mA / 300 mA · S-type |
| L5 `hoved-gruppe` | Hierarki · enlinjeskjema |
| L6 `vern-feil` | Eksamen · sjekkliste · distraktorer |

**Neste steg i pipeline:** [THEORY_VERN_REVIEW.md](./THEORY_VERN_REVIEW.md) → quiz → mikroleksjoner → seed.

**Relatert innhold (ikke dupliser):**

- Phase 1: `installasjon/vern-selektivitet` — intro
- Phase 2: `nek-400-normer` — tabeller og FEL/NEK
- Phase 2: `jording-potentialutjevning` — Zs og PE
