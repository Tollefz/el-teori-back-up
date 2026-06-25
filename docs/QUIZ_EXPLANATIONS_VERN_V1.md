# El-Teori — Quiz-forklaringer Vern-modulen v1

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Vern og selektivitet Micro Lessons  
**Kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md) (40 spørsmål)  
**Teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1  

---

## Mikroleksjonsformat (9 seksjoner)

| # | Seksjon |
|---|---------|
| 1 | Riktig svar (alternativtekst) |
| 2 | Hvorfor riktig svar er riktig |
| 3 | Hva konseptet betyr |
| 4 | Praktisk eksempel fra elektrikerfaget |
| 5 | ⚠️ Typisk eksamensfelle |
| 6 | Hvorfor de andre svarene er feil |
| 7 | Huskeregel |
| 8 | Hvordan tenke på teoriprøven |
| 9 | Kobling til teori-leksjon |

---
### Spørsmål V01

**Spørsmål:** Montøren skal sette vern på ny **belysningskurs** (LED og stikk i soverom, moderat innrush). Kollegaen foreslår **C20** «fordi det er mer robust enn B». Hva er riktig faglig vurdering?

**Alternativer:**
- Velg **B** med riktig In etter Ib og Iz — C uten innrush-behov gir **senere magnetisk utløsning** ved samme If enn B
- C20 er alltid bedre — høyere In gir bedre beskyttelse
- D20 er standard boligvern når man er usikker
- Karakteristikk er valgfritt så lenge In ≥ Ib

#### 1. Riktig svar

Velg **B** med riktig In etter Ib og Iz — C uten innrush-behov gir **senere magnetisk utløsning** ved samme If enn B

#### 2. Hvorfor riktig svar er riktig

Belysningskurs med LED og stikk i soverom har moderat innrush — typisk boliglast uten dokumentert høy startstrøm. Karakteristikk B gir lavere magnetisk terskel (Im) enn C ved samme In, og utløser derfor raskere ved kortslutning. C20 «fordi det er mer robust» er feil forståelse: C er tilpasset innrush, ikke generelt «sterkere vern». Riktig prosedyre er B med In etter Ib og Iz ≥ In ≥ Ib.

#### 3. Hva konseptet betyr

MCB-karakteristikker B, C og D beskriver magnetisk utløseterskel Im — ikke «kvalitet» på vernet. B: typisk 3–5 × In, bolig/generell last. C: 5–10 × In, moderat innrush. D: 10–20 × In, høy innrush (motor, transformator). Ved samme In og samme feilstrøm utløser høyere karakteristikk senere magnetisk — det er en avveining mellom nuisance tripping og kortslutningsbeskyttelse, ikke «bedre/dårligere» generelt.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dimensjonerer ny belysningskurs: beregner Ib etter planlagt last, velger kabel og In slik at Iz ≥ In ≥ Ib, og setter B16 (eller tilsvarende) — ikke C20 fordi kollegaen «alltid bruker C». Ved kortslutning i stikk skal vernet utløse raskt; unødvendig C kan gi tregere magnetisk utløsning og økt kabelrisiko.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «C er mer robust enn B» er den vanligste distraktoren. Kandidater tror høyere karakteristikk = bedre beskyttelse — tvert imot kan C på ren boliglast gi senere kortslutningsutløsning. «D20 er standard bolig» og «karakteristikk er valgfritt» er også klassiske feil.

#### 6. Hvorfor de andre svarene er feil

- **C20 er alltid bedre — høyere In gir bedre beskyttelse** — C20 er ikke «alltid bedre» — høyere In uten kabelkontroll bryter Iz ≥ In ≥ Ib, og C uten innrush-behov gir senere magnetisk utløsning. «Mer robust» forveksles med «tryggere generelt».
- **D20 er standard boligvern når man er usikker** — D20 er ikke standard boligvern — D er for høy innrush (motor, kompressor). På vanlig stikk/belysning er B normalt riktig; D gir for treg kortslutningsutløsning uten behov.
- **Karakteristikk er valgfritt så lenge In ≥ Ib** — Karakteristikk er ikke valgfritt — B/C/D avgjør når vernet utløser magnetisk vs. tåler startstrøm. In ≥ Ib alene er ikke nok; hele kjeden In, Iz, Ib og karakteristikk må koordineres.

#### 7. Huskeregel

Bolig uten innrush → B. C/D kun ved dokumentert startstrøm. C ≠ «sterkere vern».

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der kollega foreslår C eller D «for sikkerhet» på vanlig boliglast. Kandidaten skal velge B med riktig In og forklare at C gir senere magnetisk utløsning uten innrush-behov.
- **Ord som avslører riktig svar:** «LED og stikk», «moderat innrush», «B med riktig In», «senere magnetisk utløsning» og «Iz ≥ In ≥ Ib» peker mot riktig svar.
- **Distraktorer som ofte lurer:** «C mer robust» og «høyere In = bedre beskyttelse» er hovedfeller. D som «standard bolig» og «karakteristikk valgfritt» frister usikre kandidater.
- **Slik eliminerer du feil svar:** Steg 1: Vanlig boliglast uten spesiell innrush → B. Steg 2: Strikk «C alltid bedre» og D-standard. Steg 3: Strikk «karakteristikk valgfritt». Steg 4: Velg B + koordinering.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-typer` — Overstrømsvern — typer og karakteristikker
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V02

**Spørsmål:** Kompressor er merket **startstrøm 7 × In**. Montøren har montert **B16** og eier klager på at vernet løser ved hver oppstart. Hva er riktig neste steg?

**Alternativer:**
- Skru opp til B25 uten kabelkontroll
- Bytt til D «for sikkerhets skyld» på all boliglast
- Vurder **C** eller **D** etter produsent og last — ikke bare øke In uten Iz ≥ In ≥ Ib
- Fjern vernet — kompressor har egen beskyttelse

#### 1. Riktig svar

Vurder **C** eller **D** etter produsent og last — ikke bare øke In uten Iz ≥ In ≥ Ib

#### 2. Hvorfor riktig svar er riktig

Kompressor med startstrøm 7 × In kan utløse B-vern ved hver oppstart fordi B har lav magnetisk terskel (Im typisk 3–5 × In). Løsningen er riktig karakteristikk — C eller D etter produsent og last — ikke blindt større In uten å sjekke Iz ≥ In ≥ Ib. Å skru opp til B25 uten kabelkontroll kan gi In > Iz og ubeskyttet kabel ved overlast.

#### 3. Hva konseptet betyr

Inrush og startstrøm krever høyere karakteristikk (C/D), ikke nødvendigvis høyere In. B16 som løser ved oppstart signaliserer at Im er for lav for startstrømmen — ikke at In er for lavt for drift. Karakteristikkendring (B → C/D) øker terskel for magnetisk utløsning ved kortvarig start uten å øke In. Blind In-økning uten Iz-sjekk er klassisk eksamensfelle fra L2.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier klager på at B16 løser ved kompressor-oppstart. Montøren leser merkeplate (7 × In), sjekker Ib og Iz på kabel, og vurderer C16 eller D16 etter produsent — ikke B25 «for margin». Han dokumenterer at 21 ≥ 16 ≥ Ib (typisk 2,5 mm²) fortsatt gjelder etter endring.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Skru opp In» er den vanligste feilresponsen på nuisance tripping. Kandidater glemmer karakteristikk og kabelkoordinering — de velger B25 uten Iz-sjekk eller D «på alt».

#### 6. Hvorfor de andre svarene er feil

- **Skru opp til B25 uten kabelkontroll** — B25 uten kabelkontroll ignorerer Iz ≥ In ≥ Ib. Større In løser kanskje tripping, men In > Iz gir ubeskyttet kabel ved overlast — hovedfeil på eksamen.
- **Bytt til D «for sikkerhets skyld» på all boliglast** — D på all boliglast er feil generalisering. D er for svært høy innrush — vanlig stikk og belysning skal ha B. Motor/kompressor vurderes individuelt.
- **Fjern vernet — kompressor har egen beskyttelse** — Å fjerne vernet er ulovlig og farlig — «intern motorvern» erstatter ikke kursvern og kabelbeskyttelse. Vern skal koordineres med kabel, ikke fjernes.

#### 7. Huskeregel

Tripping ved oppstart → vurder C/D, ikke bare større In. Alltid Iz ≥ In ≥ Ib.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Motorscenario med høy startstrøm og B-vern som løser ved oppstart. Kandidaten skal velge karakteristikkendring (C/D) med fortsatt kabelkoordinering.
- **Ord som avslører riktig svar:** «7 × In», «startstrøm», «C eller D etter produsent», «ikke bare øke In» og «Iz ≥ In ≥ Ib» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Skru opp til B25» er hovedfellen. «D på all boliglast» og «fjern vernet» er absurde distraktorer som tester panikk.
- **Slik eliminerer du feil svar:** Steg 1: Startstrøm-problem → karakteristikk, ikke bare In. Steg 2: Strikk blind In-økning. Steg 3: Strikk D på alt og fjern vern. Steg 4: Velg C/D med kabelkontroll.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-typer` — Overstrømsvern — typer og karakteristikker
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V03

**Spørsmål:** Hva beskriver **Im** på en automatsikring (MCB)?

**Alternativer:**
- Kortslutningsstrøm i anlegget ved feilpunktet
- Kabelens strømtålighet etter tabell
- Belastningens driftsstrøm
- Magnetisk utløseterskel — typisk 3–5 × In for B, høyere for C/D

#### 1. Riktig svar

**Magnetisk utløseterskel — typisk 3–5 × In for B, høyere for C/D**

#### 2. Hvorfor riktig svar er riktig

Im er automatsikringens magnetiske utløseterskel — den avgjør når vernet utløser ved kortslutning (svært høy feilstrøm). Typisk 3–5 × In for B, høyere for C og D. Dette skilles fra Ik, som er kortslutningsstrømmen i anlegget ved feilpunktet — et anleggsbegrep, ikke vernparameter. På ELE3030 mister mange poeng fordi de bytter om Im og Ik i scenarioer om kortslutning og selektivitet.

#### 3. Hva konseptet betyr

Symbolskille er kjernestoff ELE3030: In = nominell strøm (merking B16 → 16 A). Im = magnetisk utløser (kortslutning). Irn = termisk område (overlast). Ik = kortslutningsstrøm i installasjonen. Kandidater forveksler ofte Im og Ik — spørsmålet tester presis terminologi fra L1. Ib er belastning, Iz er kabel — ikke vernparametre. Karakteristikk B/C/D endrer Im-multiplikatoren, ikke In.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren leser merking B16 og vet at magnetisk utløsning skjer typisk ved 48–80 A (3–5 × 16). Ved kortslutning i stikk måler han Ik med loop-tester — det er anleggets feilstrøm, ikke vernets Im. Dimensjonering: Ik ved kursfeil må nå gruppevernets Im for selektiv utløsning (L3).

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Im = kortslutningsstrøm i anlegget» er den vanligste feilen — det er Ik. «Im = kabelens Iz» og «Im = belastning Ib» forveksler vern- og anleggssymboler.

#### 6. Hvorfor de andre svarene er feil

- **Kortslutningsstrøm i anlegget ved feilpunktet** — Kortslutningsstrøm i anlegget er Ik — ikke Im. Im er vernets egen terskel for magnetisk utløsning, definert av karakteristikk og In. Denne distraktoren frister fordi spørsmålet handler om kortslutning.
- **Kabelens strømtålighet etter tabell** — Kabelens strømtålighet er Iz — tabellverdi etter installasjonsforhold. Im er vernparameter, ikke kabelparameter. Dimensjonering og vernutløsning er separate steg i kjeden.
- **Belastningens driftsstrøm** — Belastningens driftsstrøm er Ib — normal drift, ikke kortslutning. Im gjelder magnetisk utløser ved svært høy feilstrøm, typisk hundrevis av ampere.

#### 7. Huskeregel

Im = vernets magnetiske terskel. Ik = anleggets kortslutningsstrøm. Ikke bytt symboler.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Rent konseptspørsmål om hva Im betyr på MCB. Kandidaten skal skille Im (vern) fra Ik (anlegg), Ib (last) og Iz (kabel).
- **Ord som avslører riktig svar:** «magnetisk utløseterskel», «3–5 × In for B», «kortslutning» peker mot Im. «Kortslutningsstrøm i anlegget» peker feilaktig mot Ik.
- **Distraktorer som ofte lurer:** Ik og Im høres like ut — hovedfelle. Iz og Ib er også distraktorer som tester symbolforståelse.
- **Slik eliminerer du feil svar:** Steg 1: Spørsmålet handler om vernparameter → Im. Steg 2: Strikk Ik (anlegg). Steg 3: Strikk Iz og Ib. Steg 4: Velg magnetisk utløseterskel.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-typer` — Overstrømsvern — typer og karakteristikker
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V04

**Spørsmål:** Montøren monterer **D10** på vanlig **stikkontaktkurs** i stue uten spesiell innrush. Hva er hovedrisikoen ved kortslutning?

**Alternativer:**
- Vernet løser for raskt og gir nuisance tripping
- Tregere magnetisk utløsning — kabel kan skades før vern utløser
- D10 har for lav In til stikkontakter
- D-vern kan ikke brukes i bolig i det hele tatt

#### 1. Riktig svar

**Tregere magnetisk utløsning — kabel kan skades før vern utløser**

#### 2. Hvorfor riktig svar er riktig

D10 på vanlig stikkontaktkurs uten spesiell innrush gir høyest magnetisk terskel (Im typisk 10–20 × In). Ved kortslutning utløser D senere enn B — kabelen kan ta skade (overoppheting) før vernet kobler ut. Bolig = typisk B når ikke dokumentert innrush. D er for transformator, stor motor og kompressor — ikke stue-stikk.

#### 3. Hva konseptet betyr

Kortslutningsbeskyttelse krever rask magnetisk utløsning. Høyere karakteristikk = høyere Im = tregere utløsning ved samme If. D10 tåler 100–200 A før magnetisk utløsning — lang tid med høy feilstrøm skader kabel og kan gi brann. «D for ekstra sikkerhet» er motsatt sannhet — det er mer toleranse for startstrøm, ikke bedre kortslutningsvern.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer stue-stikk med D10 «for sikkerhet». Ved kortslutning i stikkontakt merker han at vernet er tregt — kabel isolasjon lukter brent. Riktig valg hadde vært B16 (eller tilsvarende) etter Ib og Iz. D reserveres til kurser med dokumentert høy innrush.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «D løser for raskt» og «D kan ikke brukes i bolig» er feil retning. Hovedrisiko er treg magnetisk utløsning — kabel skades før vern. «D10 har for lav In» forveksler In med karakteristikk.

#### 6. Hvorfor de andre svarene er feil

- **Vernet løser for raskt og gir nuisance tripping** — D løser ikke for raskt — tvert imot for sent ved kortslutning uten innrush-behov. Nuisance tripping er B/C-problem ved oppstart, ikke D på stikk.
- **D10 har for lav In til stikkontakter** — D10 har ikke «for lav In» til stikk — problemet er karakteristikk D gir for høy Im, ikke at 10 A er for lite som In (dimensjoneres etter Ib).
- **D-vern kan ikke brukes i bolig i det hele tatt** — D-vern kan brukes i bolig der det er behov (motor, kompressor) — men ikke som standard på vanlig stikk uten innrush. Absolutt forbud er feil distraktor.

#### 7. Huskeregel

Vanlig stikk uten innrush → B. D = treg kortslutningsutløsning uten behov = kabelrisiko.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med D-vern på vanlig stikk/belysning uten innrush. Kandidaten skal identifisere treg magnetisk utløsning og kabelrisiko ved kortslutning.
- **Ord som avslører riktig svar:** «D10 stikkontakt», «uten spesiell innrush», «tregere magnetisk utløsning», «kabel kan skades» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Løser for raskt» snur risikoen. «For lav In» og «D forbudt i bolig» er distraktorer som avleder fra karakteristikk-logikk.
- **Slik eliminerer du feil svar:** Steg 1: D uten innrush → sen kortslutningsutløsning. Steg 2: Strikk «for raskt» og In-argument. Steg 3: Strikk absolutt boligforbud. Steg 4: Velg treg utløsning + kabelskade.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-typer` — Overstrømsvern — typer og karakteristikker
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V05

**Spørsmål:** Hvilken utløsemekanisme gjelder typisk ved **overlast** (f.eks. 18 A på B16 over tid)?

**Alternativer:**
- Termisk utløser (bimetall) — sekunder til minutter
- Magnetisk utløser — millisekunder
- RCD-differansemåling
- Elektronisk overvåking uten utløsning

#### 1. Riktig svar

**Termisk utløser (bimetall) — sekunder til minutter**

#### 2. Hvorfor riktig svar er riktig

Overlast (f.eks. 18 A på B16 over tid) utløses av termisk utløser — bimetall som varmes opp over sekunder til minutter. Kortslutning utløses av magnetisk utløser på millisekunder. Eksamen tester at kandidaten skiller feiltype og utløsemekanisme — ikke bare «vernet løser» generelt.

#### 3. Hva konseptet betyr

MCB har to utløsefunksjoner: termisk (Irn-område, typisk 1,13–1,45 × In over tid) for overlast, og magnetisk (Im, typisk 3–5 × In for B) for kortslutning. RCD måler differansestrøm — det er jordfeilvern, ikke overstrømsvern. Elektronisk overvåking uten utløsning finnes i avanserte vern, ikke standard MCB-overlast. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Kurs med B16 drives med 18 A i timevis — vernet løser etter minutter (termisk). Ved kortslutning i stikk løser det på millisekunder (magnetisk). Montøren feilsøker: langsom utløsning = overlast eller feil In; øyeblikkelig = kortslutning eller jordfeil (RCD).

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Overlast = magnetisk» og «kortslutning = termisk» bytter mekanismer. «RCD ved overlast» forveksler verntyper.

#### 6. Hvorfor de andre svarene er feil

- **Magnetisk utløser — millisekunder** — Magnetisk utløser reagerer på kortslutning (svært høy strøm) på millisekunder — ikke på moderat overlast over tid. 18 A på B16 er overlast, ikke kortslutning.
- **RCD-differansemåling** — RCD måler differanse mellom inn- og utgående strøm på L/N — det er jordfeilbeskyttelse, ikke overlastbeskyttelse. Overlast håndteres av MCB termisk.
- **Elektronisk overvåking uten utløsning** — Standard MCB har faktisk utløsning — termisk og magnetisk. «Elektronisk uten utløsning» beskriver ikke vanlig automatsikring ved overlast.

#### 7. Huskeregel

Overlast = termisk (minutter). Kortslutning = magnetisk (ms). RCD = jordfeil.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om utløsemekanisme ved overlast. Kandidaten skal velge termisk bimetall — ikke magnetisk, RCD eller elektronisk uten utløsning.
- **Ord som avslører riktig svar:** «18 A på B16 over tid», «overlast», «termisk», «sekunder til minutter» og «bimetall» peker mot riktig svar.
- **Distraktorer som ofte lurer:** Magnetisk utløser frister fordi «vernet løser» — men tidsskalaen avslører feiltype. RCD er vanlig forveksling fra jordfeilmodulen.
- **Slik eliminerer du feil svar:** Steg 1: Moderat strøm over tid = overlast. Steg 2: Strikk magnetisk (kortslutning). Steg 3: Strikk RCD. Steg 4: Velg termisk bimetall.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-typer` — Overstrømsvern — typer og karakteristikker
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V06

**Spørsmål:** **Ventilasjonsvifte** i garasje er merket **4 × In** startstrøm. **B10** løser ved hver oppstart. Kabel **1,5 mm²**, oppgitt **Iz = 15 A**, **Ib ≈ 6 A**. Hva er riktig?

**Alternativer:**
- Øk til B16 uten videre sjekk — mer margin løser problemet
- Bytt til D32 på alle garasjekurser
- Vurder **C10** (eller tilsvarende) etter produsent — fortsatt **Iz ≥ In ≥ Ib**
- Fjern vernet — viften har intern motorvern

#### 1. Riktig svar

Vurder **C10** (eller tilsvarende) etter produsent — fortsatt **Iz ≥ In ≥ Ib**

#### 2. Hvorfor riktig svar er riktig

Ventilasjonsvifte med 4 × In startstrøm og B10 som løser ved oppstart krever karakteristikkendring — C10 (eller tilsvarende) etter produsent — ikke blind In-økning. Med Iz = 15 A og Ib ≈ 6 A oppfyller C10: 15 ≥ 10 ≥ 6. Løsningen er riktig kurve (B → C), ikke B16 uten videre sjekk.

#### 3. Hva konseptet betyr

Scenario tester karakteristikkvalg integrert med koordinering. B10 har Im ≈ 30–50 A — startstrøm 4 × 10 = 40 A kan utløse magnetisk ved oppstart. C10 har høyere Im (5–10 × In). B16 løser kanskje tripping, men er unødvendig stor In hvis C10 holder — og B16 uten behov gir lavere overlastmargin. Fjern vern er aldri riktig.

#### 4. Praktisk eksempel fra elektrikerfaget

Garasjevifte trippes av B10 ved hver start. Montøren sjekker merkeplate (4 × In), beregner Ib ≈ 6 A, bekrefter 1,5 mm² med Iz = 15 A, og bytter til C10 — ikke B16 «for margin» og ikke D32 «på alle garasjekurser». Dokumenterer koordinering i målerapport.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Øk til B16 uten sjekk» er hovedfellen — kandidater hopper over karakteristikk. «D32 på alle kurser» og «fjern vernet» er absurde distraktorer.

#### 6. Hvorfor de andre svarene er feil

- **Øk til B16 uten videre sjekk — mer margin løser problemet** — B16 uten videre sjekk ignorerer at C10 kan være tilstrekkelig med lavere In og riktig karakteristikk. Blind In-økning er ikke førstevalg når karakteristikk er problemet.
- **Bytt til D32 på alle garasjekurser** — D32 på alle garasjekurser er feil generalisering — D er for svært høy innrush. Én vifte med 4 × In trenger typisk C, ikke D på hele garasjen.
- **Fjern vernet — viften har intern motorvern** — Intern motorvern erstatter ikke kursvern og kabelbeskyttelse. Fjern vern er ulovlig — kabel skal beskyttes mot overlast og kortslutning.

#### 7. Huskeregel

Inrush på B → vurder C (eller D ved ekstrem start). C10: sjekk 15 ≥ 10 ≥ 6.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med moderat startstrøm (4 × In), B-vern som trippes, og oppgitte Ib/Iz. Kandidaten skal velge C10 med koordinering — ikke større B eller D generelt.
- **Ord som avslører riktig svar:** «4 × In», «B10 løser ved oppstart», «C10», «Iz ≥ In ≥ Ib» og «15 ≥ 10 ≥ 6» er fasitmarkører.
- **Distraktorer som ofte lurer:** B16 «mer margin» frister uten karakteristikkforståelse. D32 og fjern vern er panikk-distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Oppstart-tripping → karakteristikk. Steg 2: Sjekk tall: 15 ≥ 10 ≥ 6. Steg 3: Strikk B16 og D32. Steg 4: Velg C10.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-typer` — Overstrømsvern — typer og karakteristikker
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V07

**Spørsmål:** Typisk magnetisk utløseområde for **karakteristikk C** (IEC 60898) er:

**Alternativer:**
- 3–5 × In
- 5–10 × In
- 10–20 × In
- 1,13–1,45 × In

#### 1. Riktig svar

**5–10 × In**

#### 2. Hvorfor riktig svar er riktig

Karakteristikk C har typisk magnetisk utløseområde 5–10 × In etter IEC 60898. B har 3–5 × In, D har 10–20 × In. Området 1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im — det er en vanlig eksamensfelle å blande termisk og magnetisk. C20 utløser magnetisk typisk ved 100–200 A, mens B20 utløser ved 60–100 A.

#### 3. Hva konseptet betyr

Tre karakteristikker — tre Im-områder: B (bolig) 3–5 × In, C (moderat innrush) 5–10 × In, D (høy innrush) 10–20 × In. Termisk område Irn (1,13–1,45 × In) beskriver når vernet utløser ved vedvarende overlast — langsomt, over minutter. Eksamen krever at kandidaten kan tabellen uten å blande symboler. Phase 2 presiserer at karakteristikkvalg påvirker kortslutningsbeskyttelse direkte.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren tolker C20 på motor: magnetisk utløsning typisk ved 100–200 A (5–10 × 20). Han sammenligner med B20 (60–100 A) og forstår hvorfor C tåler høyere startstrøm — men også utløser senere ved kortslutning.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «1,13–1,45 × In» er termisk område — kandidater velger D fordi det «høres teknisk riktig ut» som vernparameter. «3–5 × In» er B, «10–20 × In» er D.

#### 6. Hvorfor de andre svarene er feil

- **3–5 × In** — 3–5 × In er karakteristikk B — lavest magnetisk terskel, boligstandard. C ligger høyere og tåler mer startstrøm, men utløser senere ved kortslutning.
- **10–20 × In** — 10–20 × In er karakteristikk D — høyest innrush-toleranse. C er mellom B og D — ikke det høyeste området.
- **1,13–1,45 × In** — 1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im. Dette er den klassiske blandingen av utløseområder — tallet høres riktig ut fordi det er et ekte vernparameter.

#### 7. Huskeregel

Magnetisk Im: B 3–5 · C 5–10 · D 10–20 (× In). 1,13–1,45 = termisk, ikke magnetisk.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Rent konseptspørsmål om C-karakteristikkens magnetiske utløseområde. Kandidaten skal velge 5–10 × In og skille fra termisk område.
- **Ord som avslører riktig svar:** «karakteristikk C», «magnetisk utløseområde», «IEC 60898» og «5–10 × In» er fasitmarkører.
- **Distraktorer som ofte lurer:** Termisk område 1,13–1,45 frister fordi det er et ekte vernparameter — men feil type. B- og D-områdene er nabo-distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Spørsmålet ber om magnetisk Im for C. Steg 2: Strikk termisk 1,13–1,45. Steg 3: Strikk B (3–5) og D (10–20). Steg 4: Velg 5–10 × In.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-typer` — Overstrømsvern — typer og karakteristikker
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V08

**Spørsmål:** Varmtvannsbereder **230 V, 3000 W**, cos φ ≈ 1. Montøren velger **B16** og **2,5 mm²** (oppgitt **Iz = 21 A**). Hva er riktig vurdering?

**Alternativer:**
- Ib ≈ 13 A · 21 ≥ 16 ≥ 13 — koordinering OK
- B16 er for lite — må alltid være B25 på bereder
- Iz = In er nok — Ib spiller ingen rolle
- 3000 W krever 3 A — B16 er for stort

#### 1. Riktig svar

**Ib ≈ 13 A · 21 ≥ 16 ≥ 13 — koordinering OK**

#### 2. Hvorfor riktig svar er riktig

Varmtvannsbereder 3000 W ved 230 V gir Ib = P/U = 3000/230 ≈ 13 A. Med B16 og 2,5 mm² (Iz = 21 A) oppfyller koordineringen: 21 ≥ 16 ≥ 13. Scenario tester anvendelse av Iz ≥ In ≥ Ib med tall — ikke tabelloppslag eller «B25 alltid på bereder».

#### 3. Hva konseptet betyr

Dimensjoneringskjeden: først Ib (belastning), deretter In (vern) og Iz (kabel). Regelen Iz ≥ In ≥ Ib sikrer at vernet beskytter kabelen (In ≤ Iz) og tillater normal drift (In ≥ Ib). Bereder er resistiv last — cos φ ≈ 1 gir enkel P/U-beregning. NEK-modulen dekker tabeller; ELE3030 tester anvendelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dimensjonerer berederkurs: 3000 W → Ib ≈ 13 A, velger 2,5 mm² (Iz = 21 A), setter B16. Sjekker 21 ≥ 16 ≥ 13 og dokumenterer. Han setter ikke B25 «for margin» — det ville fortsatt være OK koordinering, men B16 er tilstrekkelig og gir bedre overlastbeskyttelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B25 alltid på bereder» og «3000 W = 3 A» er klassiske feil. «Iz = In er nok — Ib spiller ingen rolle» snur hele dimensjoneringskjeden.

#### 6. Hvorfor de andre svarene er feil

- **B16 er for lite — må alltid være B25 på bereder** — B16 er ikke for lite — 21 ≥ 16 ≥ 13 er oppfylt. «Alltid B25 på bereder» er regel uten tall som ignorerer faktisk Ib og Iz.
- **Iz = In er nok — Ib spiller ingen rolle** — Ib er sentral i kjeden — In må være ≥ Ib for normal drift. Iz alene eller In alene er ikke tilstrekkelig; alle tre må koordineres.
- **3000 W krever 3 A — B16 er for stort** — 3000 W ved 230 V er ca. 13 A, ikke 3 A. Feil regning (glemmer volt eller dividerer feil) er klassisk eksamensfelle.

#### 7. Huskeregel

Ib = P/U. Sjekk Iz ≥ In ≥ Ib. Bereder ≈ 13 A → B16 på 2,5 mm² ofte OK.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med oppgitt effekt, spenning, kabel og vern. Kandidaten skal regne Ib og verifisere Iz ≥ In ≥ Ib — ikke gjette standardverdier.
- **Ord som avslører riktig svar:** «3000 W», «230 V», «Ib ≈ 13 A», «21 ≥ 16 ≥ 13» og «koordinering OK» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Alltid B25» og feil P/U-regning er hovedfeller. «Ib irrelevant» snur dimensjoneringslogikken.
- **Slik eliminerer du feil svar:** Steg 1: Regn Ib = 3000/230 ≈ 13 A. Steg 2: Sjekk 21 ≥ 16 ≥ 13. Steg 3: Strikk B25-krav og 3 A-feil. Steg 4: Velg koordinering OK.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-koordinering` — Koordinering In, Iz og Ib
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V09

**Spørsmål:** Kurs: **Ib = 14 A**, kabel **2,5 mm²** med **Iz = 21 A**. Kollegaen monterer **B25** «for margin». Hva er feilen?

**Alternativer:**
- B25 er for lite — skulle vært B32
- In må alltid være lik Ib
- 2,5 mm² kan aldri brukes over 10 A
- In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast

#### 1. Riktig svar

**In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast**

#### 2. Hvorfor riktig svar er riktig

B25 på kabel med Iz = 21 A gir In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast. Vernet tillater 25 A gjennom kabel som tåler 21 A — kabelen kan overopphetes mens vernet ikke utløser. «Større vern = tryggere» er klassisk eksamensfelle.

#### 3. Hva konseptet betyr

In ≤ Iz er obligatorisk — vernet skal beskytte kabelen. In ≥ Ib sikrer normal drift. Kollegaens «margin» med B25 bryter In ≤ Iz. Riktig løsning: velg In ≤ Iz og In ≥ Ib — f.eks. B16 eller B20 på 2,5 mm² med Iz = 21 og Ib = 14. In = Ib er ikke krav — In kan være høyere enn Ib (men ≤ Iz).

#### 4. Praktisk eksempel fra elektrikerfaget

Kurs Ib = 14 A, 2,5 mm² Iz = 21 A. Kollega setter B25. Montøren stopper prosjektet: 25 > 21 — kabel ubeskyttet. Riktig: B16 eller B20 (21 ≥ 20 ≥ 14). Eier får forklaring om at «større sikring» kan gi brannfare, ikke trygghet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Større vern = tryggere» er hovedfellen. Kandidater velger B32 eller «In må lik Ib» i stedet for å se In > Iz.

#### 6. Hvorfor de andre svarene er feil

- **B25 er for lite — skulle vært B32** — B32 forsterker feilen — enda høyere In over Iz. Problemet er oversizing, ikke for lite vern.
- **In må alltid være lik Ib** — In må ikke være lik Ib — In skal være ≥ Ib og ≤ Iz. Likhet er unødvendig og forvirrer dimensjoneringskjeden.
- **2,5 mm² kan aldri brukes over 10 A** — 2,5 mm² med Iz = 21 A kan brukes til 14 A og mer — tabellbegrensning «aldri over 10 A» er feil distraktor uten grunnlag i oppgaven.

#### 7. Huskeregel

In ≤ Iz alltid. «Større vern = tryggere» er feil — In > Iz = kabelrisiko.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montør velger for stort vern «for margin». Kandidaten skal identifisere In > Iz som hovedfeil.
- **Ord som avslører riktig svar:** «B25», «Iz = 21 A», «In (25) > Iz (21)», «kabel ikke beskyttet» og «større vern = tryggere» er nøkkelord.
- **Distraktorer som ofte lurer:** Enda større vern (B32) frister. «In = Ib» og «2,5 mm² max 10 A» avleder fra hovedfeilen In > Iz.
- **Slik eliminerer du feil svar:** Steg 1: Sammenlign In og Iz — 25 > 21 = feil. Steg 2: Strikk større vern og In=Ib. Steg 3: Velg kabel ubeskyttet ved overlast.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-koordinering` — Koordinering In, Iz og Ib
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V10

**Spørsmål:** Komfyrkurs med beregnet **Ib = 16 A**. Montøren setter **B10**. Hva skjer ved normal drift?

**Alternativer:**
- Alt OK — B10 er mer konservativt
- Nuisance tripping — In (10) < Ib (16), kursen kan ikke drives normalt
- Kabelen overopphetes fordi vernet er for lite
- Vernet løser aldri — det er ønskelig

#### 1. Riktig svar

**Nuisance tripping — In (10) < Ib (16), kursen kan ikke drives normalt**

#### 2. Hvorfor riktig svar er riktig

B10 med Ib = 16 A gir In (10) < Ib (16) — kursen kan ikke drives normalt. Vernet løser ved normal belastning (nuisance tripping / permanent utløsning). Dette er motsatt problem av In > Iz: for lite vern hindrer drift, for stort vern skader kabel.

#### 3. Hva konseptet betyr

Hele kjeden Iz ≥ In ≥ Ib må oppfylles. In < Ib: utløsning ved normal last — kurset er ubrukelig. In > Iz: kabel ubeskyttet. In mellom Ib og Iz: koordinering OK. Komfyr Ib = 16 A krever minst In ≥ 16 (typisk B16 eller B20 med riktig Iz). B10 «mer konservativt» er feil — det er for lite, ikke tryggere.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren setter B10 på komfyrkurs Ib = 16 A. Komfyren tripper vernet ved normal baking. Feilsøking: In < Ib — bytt til B16/B20 etter Iz. «Konservativt» betyr lavere In, ikke bedre beskyttelse når In < Ib.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B10 er mer konservativt = bedre» forveksler lav In med trygghet. Kandidater velger «kabel overopphetes» — det er In > Iz-scenario, ikke dette.

#### 6. Hvorfor de andre svarene er feil

- **Alt OK — B10 er mer konservativt** — B10 er ikke «OK» eller «mer konservativt» når In < Ib — det hindrer normal drift. Konservativt vern har In nær Ib men ≤ Iz, ikke under Ib.
- **Kabelen overopphetes fordi vernet er for lite** — Kabel overoppheting ved for lite vern (In < Ib) skjer ikke — vernet løser ved normal last før kabel når fare. Overoppheting uten utløsning er In > Iz-problemet.
- **Vernet løser aldri — det er ønskelig** — Vernet som løser ved normal last er ikke «ønskelig» — det er feildimensionering. Kurset skal tåle Ib uten utløsning i normal drift.

#### 7. Huskeregel

In ≥ Ib for normal drift. In < Ib = tripping ved normal last. In > Iz = kabelrisiko.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med In < Ib (B10 på 16 A last). Kandidaten skal velge nuisance tripping / kurset kan ikke drives — ikke kabeloveroppheting.
- **Ord som avslører riktig svar:** «B10», «Ib = 16 A», «In (10) < Ib (16)», «nuisance tripping» og «normal drift» peker mot riktig svar.
- **Distraktorer som ofte lurer:** «Mer konservativt = OK» og «kabel overopphetes» er feil retning. «Aldri løser» er motsatt av faktisk symptom.
- **Slik eliminerer du feil svar:** Steg 1: Sammenlign In og Ib — 10 < 16. Steg 2: Strikk kabeloveroppheting (det er In > Iz). Steg 3: Strikk «konservativt OK». Steg 4: Velg tripping ved normal last.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-koordinering` — Koordinering In, Iz og Ib
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V11

**Spørsmål:** Kontroll etter montering: **Ib = 15 A**, **In = 16 A (B16)**, **Iz = 21 A** (oppgitt). Montøren konkluderer «OK». Hva er riktig?

**Alternativer:**
- Koordinering OK — 21 ≥ 16 ≥ 15
- Feil — In må være nøyaktig lik Ib
- Feil — B20 kreves alltid som margin
- Feil — Iz er irrelevant når In ≥ Ib

#### 1. Riktig svar

**Koordinering OK — 21 ≥ 16 ≥ 15**

#### 2. Hvorfor riktig svar er riktig

Med Ib = 15 A, In = 16 A (B16) og Iz = 21 A oppfyller koordineringen: 21 ≥ 16 ≥ 15. Alle tre ledd i kjeden er OK — montørens konklusjon er riktig. Scenario tester anvendelse med tall, ikke ren formel-recall.

#### 3. Hva konseptet betyr

Iz ≥ In ≥ Ib er grunnregelen for overstrømsvern og kabel. In = 16 er minimalt over Ib = 15 — god margin for normal drift. In trenger ikke være lik Ib eller «B20 for margin» når 21 ≥ 16 ≥ 15 allerede oppfylt. Iz er aldri irrelevant når In ≥ Ib — begge ledd må sjekkes. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Etter montering verifiserer montøren: Ib = 15 A (beregnet), B16 montert, 2,5 mm² Iz = 21 A. Sjekkliste: 21 ≥ 16 ≥ 15 — OK. Han dokumenterer i målerapport uten å oppgradere unødvendig til B20.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «In må være nøyaktig lik Ib» og «B20 kreves alltid som margin» er distraktorer når tall allerede stemmer. «Iz irrelevant» snur regelen.

#### 6. Hvorfor de andre svarene er feil

- **Feil — In må være nøyaktig lik Ib** — In må ikke være lik Ib — In ≥ Ib er tilstrekkelig. 16 ≥ 15 oppfylt — nøyaktig likhet er unødvendig og feil krav.
- **Feil — B20 kreves alltid som margin** — B20 er ikke «alltid» påkrevd som margin når B16 allerede oppfyller Iz ≥ In ≥ Ib. Unødvendig oversizing kan gi dårligere overlastbeskyttelse.
- **Feil — Iz er irrelevant når In ≥ Ib** — Iz er sentral — In ≤ Iz er obligatorisk. «Irrelevant når In ≥ Ib» ignorerer kabelbeskyttelse helt.

#### 7. Huskeregel

Sjekk alle tre: Iz ≥ In ≥ Ib. 21 ≥ 16 ≥ 15 = OK. In lik Ib er ikke krav.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Kontrollscenario med oppgitte Ib, In, Iz der alle tall stemmer. Kandidaten skal bekrefte koordinering OK — ikke introdusere falske krav.
- **Ord som avslører riktig svar:** «21 ≥ 16 ≥ 15», «koordinering OK», «alle tre ledd» og «anvendelse med tall» er fasitmarkører.
- **Distraktorer som ofte lurer:** In = Ib, B20-påkrevd og Iz irrelevant er distraktorer når regelen allerede er oppfylt.
- **Slik eliminerer du feil svar:** Steg 1: Regn/sjekk 21 ≥ 16 ≥ 15. Steg 2: Alle OK → konklusjon riktig. Steg 3: Strikk In=Ib og B20-krav. Steg 4: Velg koordinering OK.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-koordinering` — Koordinering In, Iz og Ib
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V12

**Spørsmål:** Montøren sier «**B20 for sikkerhets skyld**» på kurs med **Ib = 12 A** og **1,5 mm²** (oppgitt **Iz = 15 A**). Hva er **den kritiske feilen**?

**Alternativer:**
- B20 er for lite for fremtidig last
- 1,5 mm² krever alltid B10
- In (20) > Iz (15) — kabelen er ikke beskyttet forsvarlig
- Ib = 12 A krever 12 mm² kabel

#### 1. Riktig svar

**In (20) > Iz (15) — kabelen er ikke beskyttet forsvarlig**

#### 2. Hvorfor riktig svar er riktig

B20 på kurs med Ib = 12 A og 1,5 mm² (Iz = 15 A) gir In (20) > Iz (15) — den entydige hovedfeilen. Kabelen tåler 15 A, vernet tillater 20 A — ubeskyttet kabel ved overlast. «For sikkerhets skyld» med større vern er klassisk montør- og eksamensfeil.

#### 3. Hva konseptet betyr

1,5 mm² med Iz = 15 A krever In ≤ 15. Ib = 12 A tilsier In ≥ 12 — f.eks. B13/B16 (hvis tilgjengelig) eller B16 hvis 16 ≤ 15? B16 ville gi 16 > 15 — også feil. Riktig: In ≤ 15 og ≥ 12, f.eks. B13 eller B15. B20 er klart overshot. Zs/Ia er egen sjekk (jording) — ikke blandet i samme svaralternativ her.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren sier «B20 for sikkerhets skyld» på 1,5 mm² kurs. Faglig leder stopper: 20 > 15 — kabel ubeskyttet. Riktig: B13/B15 eller oppgradere kabel til 2,5 mm² før større In.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B20 for lite for fremtidig last» og «1,5 mm² krever B10» avleder fra hovedfeilen In > Iz. «12 mm² kabel» er absurd distraktor.

#### 6. Hvorfor de andre svarene er feil

- **B20 er for lite for fremtidig last** — B20 er ikke «for lite» — det er for stort i forhold til Iz. Problemet er oversizing mot kabel, ikke underdimensionering.
- **1,5 mm² krever alltid B10** — 1,5 mm² krever ikke «alltid B10» — Iz = 15 A tillater In opp til 15 A. Feilen er B20 > 15, ikke kabeltype generelt.
- **Ib = 12 A krever 12 mm² kabel** — Ib = 12 A krever ikke 12 mm² — det er absurd distraktor som tester panikk. 1,5 mm² kan tåle 12 A med riktig In ≤ Iz.

#### 7. Huskeregel

In > Iz = hovedfeil. «For sikkerhets skyld» med større vern kan gi kabelbrann.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario «B20 for sikkerhets skyld» med oppgitt Iz = 15 A. Kandidaten skal identifisere In (20) > Iz (15) som kritisk feil.
- **Ord som avslører riktig svar:** «B20», «Iz = 15 A», «In (20) > Iz (15)», «kabel ikke beskyttet» og «for sikkerhets skyld» er nøkkelord.
- **Distraktorer som ofte lurer:** «For lite for fremtid» og «alltid B10 på 1,5 mm²» avleder. «12 mm² kabel» er absurd — strikk umiddelbart.
- **Slik eliminerer du feil svar:** Steg 1: Sammenlign In og Iz — 20 > 15. Steg 2: Det er hovedfeilen. Steg 3: Strikk fremtid/mmk-absurd. Steg 4: Velg In > Iz.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-koordinering` — Koordinering In, Iz og Ib
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V13

**Spørsmål:** Hva er **Ib** i dimensjoneringskjeden?

**Alternativer:**
- Vernets nominelle strøm (merking B16 → 16 A)
- Belastningens driftsstrøm — typisk P/U for resistiv last
- Kabelens strømtålighet etter tabell
- Kortslutningsstrøm ved feilpunktet

#### 1. Riktig svar

**Belastningens driftsstrøm — typisk P/U for resistiv last**

#### 2. Hvorfor riktig svar er riktig

Ib er belastningens driftsstrøm — typisk beregnet som P/U for resistiv last. In er vernets nominelle strøm (B16 → 16 A). Iz er kabelens strømtålighet etter tabell og installasjonsforhold. Eksamen tester at kandidaten regner Ib først — ikke hopper til In.

#### 3. Hva konseptet betyr

Dimensjoneringskjeden starter med last: Ib = hvor mye strøm utstyret trekker i normal drift. Deretter velges In (vern) og kabel (Iz) slik at Iz ≥ In ≥ Ib. Ik er kortslutningsstrøm ved feilpunkt — anlegg, ikke last. Symbolforveksling Ib/In/Iz er topp 10-felle i vernmodulen. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dimensjonerer komfyr: effekt og spenning → Ib. Deretter kabel for Iz ≥ In ≥ Ib. Han sier ikke «B16 fordi komfyr» uten å beregne Ib — og forveksler ikke Ib med In på merking. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ib = vernets merking B16» forveksler Ib og In. «Ib = Iz tabell» og «Ib = Ik» er symbolfeil.

#### 6. Hvorfor de andre svarene er feil

- **Vernets nominelle strøm (merking B16 → 16 A)** — Vernets nominelle strøm er In — merking B16 betyr In = 16 A, ikke Ib. Ib kommer fra belastningen.
- **Kabelens strømtålighet etter tabell** — Kabelens strømtålighet er Iz — tabellverdi, ikke belastning. Ib er hva lasten trenger, Iz er hva kabelen tåler.
- **Kortslutningsstrøm ved feilpunktet** — Kortslutningsstrøm ved feilpunkt er Ik — feilscenario, ikke normal driftsstrøm Ib.

#### 7. Huskeregel

Ib = last (P/U). In = vern. Iz = kabel. Regn Ib først.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Rent konseptspørsmål om hva Ib er i dimensjoneringskjeden. Kandidaten skal velge belastningens driftsstrøm.
- **Ord som avslører riktig svar:** «belastningens driftsstrøm», «P/U», «dimensjoneringskjede» og «regn Ib først» peker mot riktig svar.
- **Distraktorer som ofte lurer:** In (B16) frister fordi det er et tall i oppgaven. Iz og Ik er nabo-distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Ib = belastning. Steg 2: Strikk In (vern). Steg 3: Strikk Iz (kabel) og Ik (feil). Steg 4: Velg driftsstrøm P/U.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-koordinering` — Koordinering In, Iz og Ib
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V14

**Spørsmål:** Etter feilmontering oppdages: **In = 20 A (B20)**, **Iz = 21 A**, **Ib = 18 A**. Montøren sier «det er feil fordi B20 er for stort». Hva er korrekt?

**Alternativer:**
- Han har rett — B20 er alltid feil når Ib = 18 A
- In må være nøyaktig lik Ib
- Iz = 21 A betyr at B25 er riktig løsning
- 21 ≥ 20 ≥ 18 — koordinering er teknisk OK; B16 kan anbefales som margin

#### 1. Riktig svar

**21 ≥ 20 ≥ 18 — koordinering er teknisk OK; B16 kan anbefales som margin**

#### 2. Hvorfor riktig svar er riktig

Med In = 20 A, Iz = 21 A og Ib = 18 A oppfyller koordineringen: 21 ≥ 20 ≥ 18 — teknisk OK. B16 kan anbefales som margin, men B20 er ikke feil etter regelen. Eksamensfelle er In > Iz — ikke «alt annet enn minste mulige vern».

#### 3. Hva konseptet betyr

Presis forståelse etter teori v1.0.1: koordinering er matematisk regel, ikke «alltid velg lavest In». B20 med Ib = 18 gir smal margin (20 vs 18) men oppfyller krav. In = Ib er ikke påkrevd. B25 ville bryte Iz (21 ≥ 25 false). Montøren som sier «B20 er for stort» uten In > Iz har misforstått regelen.

#### 4. Praktisk eksempel fra elektrikerfaget

Etter feilmontering verifiseres: B20, Iz = 21, Ib = 18. 21 ≥ 20 ≥ 18 — godkjent, men montøren anbefaler B16 for bedre overlastmargin. Feilen var ikke B20 — eventuelt annet (Zs, RCD) må sjekkes separat.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B20 alltid feil når Ib = 18» og «In må lik Ib» er distraktorer. «B25 er riktig» forveksler med In > Iz-scenario.

#### 6. Hvorfor de andre svarene er feil

- **Han har rett — B20 er alltid feil når Ib = 18 A** — B20 er ikke «alltid feil» når 21 ≥ 20 ≥ 18 oppfylt — regelen er oppfylt. «For stort» uten In > Iz er feil vurdering.
- **In må være nøyaktig lik Ib** — In må ikke være nøyaktig lik Ib — In ≥ Ib er tilstrekkelig. 20 ≥ 18 oppfylt.
- **Iz = 21 A betyr at B25 er riktig løsning** — B25 ville gi In > Iz (25 > 21) — det er feil, ikke riktig løsning. Iz = 21 begrenser In til maks 21 A.

#### 7. Huskeregel

21 ≥ 20 ≥ 18 = OK. Hovedfeil = In > Iz, ikke «B20 for stort» uten tall.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montør feilaktig sier B20 er for stort. Kandidaten skal verifisere Iz ≥ In ≥ Ib og konkludere teknisk OK.
- **Ord som avslører riktig svar:** «21 ≥ 20 ≥ 18», «koordinering teknisk OK», «B16 kan anbefales» og « ikke In > Iz» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Alltid feil B20» og In=Ib frister. B25 som «riktig» er motsatt av regelen.
- **Slik eliminerer du feil svar:** Steg 1: Sjekk 21 ≥ 20 ≥ 18 — OK. Steg 2: Strikk «B20 alltid feil». Steg 3: Strikk B25. Steg 4: Velg koordinering OK.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-koordinering` — Koordinering In, Iz og Ib
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V15

**Spørsmål:** Leilighet: kortslutning i **stikk på barnerom**. **B16 gruppevern** er korrekt koordinert med **B63 hovedvern**, men **hele leiligheten** blir mørk. Hva er mest sannsynlig årsak?

**Alternativer:**
- Dårlig selektivitet — hovedvern løste i stedet for (eller sammen med) gruppevern
- B16 er for lite — må være B63 på kurs
- Kortslutning krever alltid total utkobling
- Selektivitet gjelder bare RCD, ikke MCB

#### 1. Riktig svar

**Dårlig selektivitet — hovedvern løste i stedet for (eller sammen med) gruppevern**

#### 2. Hvorfor riktig svar er riktig

Lokal kortslutning på barnerom skal tas av B16 gruppevern — ikke hele leiligheten. «Alt mørkt ved liten feil» tyder på dårlig selektivitet: hovedvern B63 løste i stedet for (eller sammen med) gruppevern. Større hovedvern alene gir ikke automatisk selektivitet — koordinering av In, Im og tid må planlegges ved tavleprosjektering.

#### 3. Hva konseptet betyr

Selektivitet = lokal feil → lokal utkobling. Strømselektivitet: kortslutningsstrøm ved kursfeil skal nå gruppevernets Im før hovedvernets Im. B63 over B16 er nødvendig, ikke tilstrekkelig — koordinering av In, Im og tid kreves. Selektivitet gjelder MCB-hierarki, ikke bare RCD (L4). Cascade (begge løser) er dårligere enn selektivt — brukeropplevelse og driftssikkerhet lider.

#### 4. Praktisk eksempel fra elektrikerfaget

Leilighet mørkner totalt ved kortslutning i ett stikk. Montøren sjekker om både B63 og B16 løste (cascade) — da er selektivitet dårlig. Riktig opplegg: gruppevern tar feilen, hoved står. Han dokumenterer funn og anbefaler prosjektrevisjon — ikke større gruppevern eller «det må være slik».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B16 for lite — må B63 på kurs» og «kortslutning krever total utkobling» er feil. «Selektivitet bare RCD» ignorerer MCB-hierarki (L3).

#### 6. Hvorfor de andre svarene er feil

- **B16 er for lite — må være B63 på kurs** — B63 på kurs er feil dimensjonering — gruppevern skal matche kurs, ikke hovedvern. Problemet er selektivitet, ikke for lite gruppevern. Større gruppe løser ikke cascade-problemet.
- **Kortslutning krever alltid total utkobling** — Kortslutning krever ikke total utkobling — ideelt skal lokal feil tas lokalt. Total mørklegging er symptom på dårlig selektivitet, ikke krav.
- **Selektivitet gjelder bare RCD, ikke MCB** — Selektivitet gjelder absolutt MCB-hierarki — ikke bare RCD. L3 handler om strøm/tid/energi mellom vern generelt; L4 utdyper RCD-hierarki.

#### 7. Huskeregel

Lokal feil → gruppevern. «Alt mørkt» = selektivitetsproblem. Størrelse alene ≠ selektivitet.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: liten feil, hele leilighet mørk. Kandidaten skal velge dårlig selektivitet — hoved løste i stedet for gruppe.
- **Ord som avslører riktig svar:** «hele leiligheten mørk», «gruppevern B16», «hovedvern B63», «selektivitet» og «lokal feil» er nøkkelord.
- **Distraktorer som ofte lurer:** Større gruppevern og total utkobling er distraktorer. «Bare RCD» blander L3 og L4.
- **Slik eliminerer du feil svar:** Steg 1: Lokal feil + total mørk = selektivitet. Steg 2: Strikk B63 på kurs og total utkobling. Steg 3: Strikk «bare RCD». Steg 4: Velg dårlig selektivitet.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-grunnlag` — Selektivitet — grunnprinsipp
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V16

**Spørsmål:** Hvilke **tre mekanismer** for selektivitet mellom vern skal kandidaten kjenne på oversiktsnivå (ELE3030)?

**Alternativer:**
- Spenning · strøm · effekt
- Strøm · tid · energi
- Ib · In · Iz
- 30 mA · 100 mA · 300 mA

#### 1. Riktig svar

**Strøm · tid · energi**

#### 2. Hvorfor riktig svar er riktig

ELE3030 krever oversikt over tre selektivitetsmekanismer: strømselektivitet (In/Im-forskjell), tidsselektivitet (forsinket hovedvern) og energiselektivitet (industri, begrenset pensum). Spenning/strøm/effekt er fysikk — ikke selektivitetsbegreper. Ib/In/Iz er dimensjonering (L2), og 30/100/300 mA er RCD-nivåer (L4).

#### 3. Hva konseptet betyr

Strømselektivitet: underordnet vern utløser ved lavere feilstrøm (mindre In/Im). Tidsselektivitet: hovedvern forsinket slik at gruppe rekker først (MCB eller RCD S-type). Energiselektivitet: fuse/vern koordinering i industri. 30/100/300 mA er RCD-nivåer — relatert, men ikke definisjonen av selektivitetsmekanismer generelt. Phase 2 skiller L3 (MCB) fra L4 (RCD) bevisst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren planlegger tavle: B63 hoved, B16 grupper — strømselektivitet. 300 mA S-type hoved-RCD + 30 mA grupper — tidsselektivitet. I næring kan energiselektivitet med sikringer komme — bolig fokuserer på strøm og tid. Han bruker riktig begrep i rapport og muntlig eksamen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ib · In · Iz» er dimensjoneringskjede (L2), ikke selektivitet. «30/100/300 mA» er RCD-nivåer — frister fra P1 uten L3-kontekst.

#### 6. Hvorfor de andre svarene er feil

- **Spenning · strøm · effekt** — Spenning, strøm og effekt er grunnleggende elektriske størrelser — ikke selektivitetsmekanismer mellom vern. De brukes i beregninger, men er ikke selve koordineringsgrepene.
- **Ib · In · Iz** — Ib, In og Iz er dimensjoneringskjede for kabel og vern — koordinering, ikke selektivitetsmekanismer mellom hierarkinivåer. Dette er L2-stoff.
- **30 mA · 100 mA · 300 mA** — 30/100/300 mA er RCD-terskelnivåer — viktig i L4, men spørsmålet ber om generelle selektivitetsmekanismer (strøm, tid, energi) på oversiktsnivå.

#### 7. Huskeregel

Selektivitet ELE3030: strøm · tid · energi. Ikke Ib/In/Iz eller RCD-mA alene.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om tre selektivitetsmekanismer på oversiktsnivå. Kandidaten skal velge strøm, tid, energi.
- **Ord som avslører riktig svar:** «tre mekanismer», «oversiktsnivå», «strømselektivitet», «tidsselektivitet», «energiselektivitet» er fasitmarkører.
- **Distraktorer som ofte lurer:** Ib/In/Iz frister fra L2. RCD mA-nivåer frister fra P1/L4.
- **Slik eliminerer du feil svar:** Steg 1: Selektivitet mellom vern → strøm/tid/energi. Steg 2: Strikk dimensjoneringskjede. Steg 3: Strikk RCD-nivåer som full definisjon. Steg 4: Velg B.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-grunnlag` — Selektivitet — grunnprinsipp
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V17

**Spørsmål:** Påstand: «**Automatisk selektivitet** oppnås når hovedvern er større enn gruppevern.» Hva er riktig?

**Alternativer:**
- Alltid sant i bolig
- Sant bare for RCD
- Feil — selektivitet krever bevisst koordinering (In, Im, tid) — størrelse alene er ikke garanti
- Sant bare i næring

#### 1. Riktig svar

**Feil — selektivitet krever bevisst koordinering (In, Im, tid) — størrelse alene er ikke garanti**

#### 2. Hvorfor riktig svar er riktig

Påstanden «automatisk selektivitet når hovedvern er større enn gruppevern» er feil. B63 over B16 er nødvendig, ikke tilstrekkelig — selektivitet krever bevisst koordinering av In, Im og tid ved tavleprosjektering. Størrelse alene er ikke garanti.

#### 3. Hva konseptet betyr

Klassisk eksamensdistraktor: «større hoved = selektivt». Virkeligheten: kortslutningsstrøm må nå gruppevernets Im, tidsforsinkelse kan være nødvendig, og cascade (begge løser) er dårligere enn selektivt. Gjelder bolig og næring — ikke «bare RCD» eller «bare næring». På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Prosjekterende velger B63 hoved og B16 grupper — men sjekker også Ik ved kursfeil og Im-verdier, eventuelt tidsforsinkelse. Montøren installerer etter prosjekt — han antar ikke selektivitet «automatisk» fordi hoved er større. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Alltid sant i bolig» frister fordi mange boliger har større hoved. «Sant bare RCD/næring» deler feil påstand i stedet for å avvise den.

#### 6. Hvorfor de andre svarene er feil

- **Alltid sant i bolig** — Ikke alltid sant i bolig — mange boliger opplever cascade nettopp fordi størrelse alene ikke garanterer selektivitet.
- **Sant bare for RCD** — Selektivitet gjelder ikke bare RCD — MCB-hierarki har egne prinsipper. Påstanden er feil for MCB også.
- **Sant bare i næring** — Gjelder ikke «bare næring» — prinsippet om koordinering gjelder bolig og næring. Påstanden er generelt feil.

#### 7. Huskeregel

Større hoved ≠ automatisk selektivt. Planlegg In, Im, tid bevisst.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Påstandsspørsmål om «automatisk selektivitet ved større hoved». Kandidaten skal avvise — koordinering kreves.
- **Ord som avslører riktig svar:** «størrelse alene ikke garanti», «bevisst koordinering», «In, Im, tid» og «nødvendig, ikke tilstrekkelig» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Alltid sant i bolig» er hovedfellen. «Bare RCD» og «bare næring» deler feil logikk.
- **Slik eliminerer du feil svar:** Steg 1: Påstand = større = selektivt? Nei. Steg 2: Strikk «alltid sant». Steg 3: Strikk RCD/næring-unntak. Steg 4: Velg feil — koordinering kreves.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-grunnlag` — Selektivitet — grunnprinsipp
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V18

**Spørsmål:** Tavle: **B25 hovedvern** · **B16 gruppevern** stue. Kortslutning gir høy **Ik** på stuekursen. Ideelt selektivt opplegg — hva skjer?

**Alternativer:**
- B25 løser alltid først fordi den er nærmest nett
- Begge skal alltid løse
- Ingen vern skal løse — kortslutning er ufarlig
- B16 løser — hovedvern skal stå (forutsatt tilstrekkelig Ik for B16s Im)

#### 1. Riktig svar

**B16 løser — hovedvern skal stå (forutsatt tilstrekkelig Ik for B16s Im)**

#### 2. Hvorfor riktig svar er riktig

Ved kortslutning på stuekurs med høy Ik skal B16 gruppevern løse — hovedvern B25 skal stå (forutsatt tilstrekkelig Ik for B16s Im). Strømselektivitet: feilstrøm ved kursfeil når gruppevernets Im før hovedvernets Im.

#### 3. Hva konseptet betyr

Ideelt selektivt opplegg: lokal feil → lokal vern. B25 hoved har høyere Im enn B16 gruppe — ved kortslutning på stuekursen er If høy nok for B16, men hoved skal tåle kortslutning (Icn) uten å løse først. Full beregning er utover ELE3030 — prinsippet er eksamensnivå. «Hoved løser alltid først» er feil — nærmest nett ≠ først utløst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Stuekurs kortslutning — B16 løser, B25 står. Montøren bekrefter selektivitet ved inspeksjon: kun én kurs mørk. Hvis begge løste, er selektivitet dårlig — prosjekt må revideres. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B25 løser først fordi nærmest nett» og «begge skal alltid løse» er feil. «Kortslutning ufarlig» er absurd.

#### 6. Hvorfor de andre svarene er feil

- **B25 løser alltid først fordi den er nærmest nett** — Hovedvern løser ikke «alltid først» — selektivitet sikrer at gruppevern tar lokal feil. Nærmest nett er feil logikk.
- **Begge skal alltid løse** — Begge skal ikke alltid løse — cascade er dårligere enn selektivt. Ideelt: kun gruppevern.
- **Ingen vern skal løse — kortslutning er ufarlig** — Kortslutning er farlig — vern skal utløse raskt. «Ingen vern skal løse» er livsfarlig distraktor.

#### 7. Huskeregel

Kortslutning på kurs → gruppevern løser. Hoved står ved selektivitet.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med B25 hoved, B16 gruppe, kortslutning på gruppekurs. Kandidaten skal velge B16 løser, hoved står.
- **Ord som avslører riktig svar:** «B16 løser», «hovedvern skal stå», «strømselektivitet», «tilstrekkelig Ik for Im» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Hoved først» og «begge løser» er hovedfeller. «Ufarlig kortslutning» er absurd.
- **Slik eliminerer du feil svar:** Steg 1: Feil på kurs → gruppevern. Steg 2: Strikk hoved først og begge løser. Steg 3: Strikk ufarlig. Steg 4: Velg B16 løser.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-grunnlag` — Selektivitet — grunnprinsipp
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V19

**Spørsmål:** Hva er **tidsselektivitet** mellom vern?

**Alternativer:**
- Oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først
- Vern utløser raskere jo høyere In er
- RCD måler tid siden siste utløsning
- Selektivitet måles i millisekunder på kWh-måler

#### 1. Riktig svar

**Oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først**

#### 2. Hvorfor riktig svar er riktig

Tidsselektivitet betyr at oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først. Gjelder MCB med tidsforsinkelse og RCD S-type (L4). Skilles fra strømselektivitet (Im/In) og energiselektivitet.

#### 3. Hva konseptet betyr

Tidsforsinkelse på hovedvern gir underordnet vern tid til å utløse ved samme feil. RCD type S (300 mA selektiv) er klassisk tidsselektivt hovedvern mot 30 mA grupper. «Vern utløser raskere jo høyere In» er feil. RCD måler differanse, ikke «tid siden sist utløsning» som hovedfunksjon. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Tavle med 300 mA S-type hoved-RCD og 30 mA gruppe-RCD: ved jordfeil på bad løser 30 mA umiddelbart — S-type venter. Montøren forstår at tidsselektivitet er planlagt grep, ikke tilfeldig. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Høyere In = raskere utløsning» og «RCD måler tid siden utløsning» forveksler mekanismer. kWh-måler er absurd distraktor.

#### 6. Hvorfor de andre svarene er feil

- **Vern utløser raskere jo høyere In er** — Høyere In gir ikke automatisk raskere utløsning — karakteristikk og Im avgjør kortslutningsutløsning. Tidsselektivitet handler om forsinkelse, ikke In-størrelse.
- **RCD måler tid siden siste utløsning** — RCD måler differansestrøm — ikke «tid siden siste utløsning» som hovedfunksjon. S-type har innebygd tidsforsinkelse, men det er ikke det samme som denne påstanden.
- **Selektivitet måles i millisekunder på kWh-måler** — Selektivitet måles ikke på kWh-måler — absurd distraktor. Tidsselektivitet er vernkoordinering, ikke energimåling.

#### 7. Huskeregel

Tidsselektivitet = forsinket hovedvern → underordnet rekker først.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om definisjon av tidsselektivitet. Kandidaten skal velge forsinket oppstrøms utløsning.
- **Ord som avslører riktig svar:** «oppstrøms vern», «forsinket utløsning», «underordnet rekker først» og «tidsselektivitet» er fasitmarkører.
- **Distraktorer som ofte lurer:** In-størrelse og RCD-tid siden utløsning er distraktorer. kWh-måler er absurd — strikk raskt.
- **Slik eliminerer du feil svar:** Steg 1: Tid + selektivitet → forsinket hoved. Steg 2: Strikk In-raskere. Steg 3: Strikk RCD-tid og kWh. Steg 4: Velg forsinket oppstrøms.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-grunnlag` — Selektivitet — grunnprinsipp
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V20

**Spørsmål:** «Selektivitet = **30 mA før 300 mA**» — er dette fullstendig riktig som definisjon av selektivitet?

**Alternativer:**
- Ja — selektivitet handler bare om RCD
- Nei — det er RCD-selektivitet; MCB-hierarki har egne prinsipper (L3 vs L4)
- Ja — gjelder både MCB og RCD identisk
- Nei — selektivitet finnes ikke i bolig

#### 1. Riktig svar

**Nei — det er RCD-selektivitet; MCB-hierarki har egne prinsipper (L3 vs L4)**

#### 2. Hvorfor riktig svar er riktig

«Selektivitet = 30 mA før 300 mA» er RCD-selektivitet (L4) — ikke fullstendig definisjon av selektivitet generelt. MCB-hierarki har egne prinsipper: strømselektivitet (Im/In), tidsselektivitet og energiselektivitet (L3). Phase 2 skiller L3 og L4 bevisst.

#### 3. Hva konseptet betyr

P1 introduserte 30/300 mA som eksempel. P2 går dypere: L3 = MCB/vern generelt, L4 = RCD-hierarki og S-type. Å redusere all selektivitet til RCD-nivåer er eksamensfelle. Selektivitet finnes absolutt i bolig — både MCB og RCD. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren planlegger tavle: B63/B16-selektivitet (L3) og 300 mA S + 30 mA grupper (L4). Han blander ikke begrepene — MCB cascade og RCD-hierarki er relaterte, men ikke identiske definisjoner. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Selektivitet bare RCD» og «gjelder MCB og RCD identisk» er feil. «Finnes ikke i bolig» er absurd.

#### 6. Hvorfor de andre svarene er feil

- **Ja — selektivitet handler bare om RCD** — Selektivitet handler ikke bare om RCD — MCB-hierarki har strøm- og tidsselektivitet. 30/300 mA er ett delsett. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Ja — gjelder både MCB og RCD identisk** — MCB og RCD har relaterte, men ikke identiske selektivitetsprinsipper — L3 vs L4 skilles bevisst. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Nei — selektivitet finnes ikke i bolig** — Selektivitet finnes i bolig — både MCB og RCD. Påstanden om at det ikke finnes er grunnleggende feil. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

L3: MCB selektivitet (strøm/tid/energi). L4: RCD (30/300 mA, S-type). Ikke én definisjon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Påstandsspørsmål om «30 mA før 300 mA» som full selektivitetsdefinisjon. Kandidaten skal avvise — MCB har egne prinsipper (L3 vs L4).
- **Ord som avslører riktig svar:** «RCD-selektivitet», «MCB-hierarki egne prinsipper», «L3 vs L4» og «ikke fullstendig definisjon» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Bare RCD» og «identisk MCB/RCD» frister fra P1. «Finnes ikke bolig» er absurd.
- **Slik eliminerer du feil svar:** Steg 1: 30/300 = RCD-delsystem. Steg 2: MCB har L3-prinsipper. Steg 3: Strikk «bare RCD» og «identisk». Steg 4: Velg L3 vs L4.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-grunnlag` — Selektivitet — grunnprinsipp
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V21

**Spørsmål:** Næringsbygg: kortslutning i **en enkelt maskinkurs**. Eier klager: «Hele hallen mørk.» Montøren finner at **hovedvern og gruppevern** løste ut (cascade). Hva er faglig vurdering?

**Alternativer:**
- Normalt og ønskelig backup
- Selektivitet er ulovlig i næring
- Dårligere enn selektivt — ideelt skal gruppevern ta feilen alene; hoved skal tåle kortslutning (Icn)
- Kun RCD kan gi selektivitet

#### 1. Riktig svar

**Dårligere enn selektivt — ideelt skal gruppevern ta feilen alene; hoved skal tåle kortslutning (Icn)**

#### 2. Hvorfor riktig svar er riktig

Når både hovedvern og gruppevern løser ved kortslutning på én maskinkurs (cascade), er resultatet dårligere enn selektivt opplegg. Ideelt skal gruppevern ta lokal feil alene — hovedvern skal tåle kortslutning (Icn) uten å koble ut hele hallen. «Backup» er at hoved tåler feilen, ikke at alt mørklegges.

#### 3. Hva konseptet betyr

Cascade = begge nivåer utløser — dårlig brukeropplevelse og unødvendig utkobling. Selektivt = kun gruppevern. Strømselektivitet krever koordinering av In, Im og Ik. Selektivitet er ikke ulovlig i næring — tvert imot ofte krav. RCD er ett verktøy — MCB-selektivitet er like viktig. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier klager: «Hele hallen mørk ved én maskinfeil.» Montøren finner B100 hoved og B25 gruppe begge utløst. Faglig vurdering: dårlig selektivitet — prosjekt bør revideres med riktig Im-koordinering eller tidsforsinkelse. Ikke «normalt backup».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Normalt og ønskelig backup» er hovedfellen — kandidater tror dobbel utløsning er «sikrere». «Selektivitet ulovlig næring» og «kun RCD» er distraktorer.

#### 6. Hvorfor de andre svarene er feil

- **Normalt og ønskelig backup** — Cascade er ikke «normalt og ønskelig» — det er dårligere enn selektivt. Backup betyr hoved tåler feil, ikke at alt kobles ut.
- **Selektivitet er ulovlig i næring** — Selektivitet er ikke ulovlig i næring — hierarki gjelder bolig og næring. Cascade er uønsket, ikke påkrevd.
- **Kun RCD kan gi selektivitet** — RCD kan gi selektivitet, men MCB-hierarki har egne prinsipper — «kun RCD» ignorerer strømselektivitet mellom automater.

#### 7. Huskeregel

Cascade = dårlig. Lokal feil → kun gruppevern. Hoved tåler (Icn).

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Næringsscenario: lokal feil, hele hall mørk, begge vern utløst. Kandidaten skal velge dårligere enn selektivt — gruppe skal ta feilen alene.
- **Ord som avslører riktig svar:** «cascade», «gruppe + hoved løste», «hele hallen mørk», «gruppevern tar feilen alene» og «Icn» er nøkkelord.
- **Distraktorer som ofte lurer:** «Normalt backup» er hovedfellen. «Ulovlig næring» og «kun RCD» avleder.
- **Slik eliminerer du feil svar:** Steg 1: Begge løste = cascade = dårlig. Steg 2: Strikk «normalt backup». Steg 3: Strikk ulovlig/kun RCD. Steg 4: Velg dårligere enn selektivt.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-grunnlag` — Selektivitet — grunnprinsipp
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V22

**Spørsmål:** Tavle: **300 mA type S** (selektiv/tidsforsinket) hoved-RCD · **30 mA** gruppe-RCD på våtrom. Ved **jordfeil 25 mA** på badkurs under gruppe-RCD — hva er forventet?

**Alternativer:**
- Type S løser umiddelbart — hele boligen mørk
- Ingen løser — under 300 mA
- Begge deaktiveres permanent
- 30 mA gruppe-RCD løser; type S venter (tidsselektivitet)

#### 1. Riktig svar

**30 mA gruppe-RCD løser; type S venter (tidsselektivitet)**

#### 2. Hvorfor riktig svar er riktig

Ved jordfeil 25 mA på bad under 30 mA gruppe-RCD skal 30 mA gruppe-RCD løse umiddelbart — 300 mA type S hoved-RCD venter pga. tidsselektivitet. Tester S-type/tidsselektivitet, ikke bare P1 «30 mA før 300 mA»-intro.

#### 3. Hva konseptet betyr

S-type (selektiv/tidsforsinket) hoved-RCD har forsinket utløsning — underordnet 30 mA rekker å koble ut først. Ved lokal jordfeil under gruppe-RCD skal ikke hoved ta hele boligen umiddelbart. 300 mA terskel gjelder hoved — ikke at «ingen løser under 300 mA» ved lokal feil. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Jordfeil på våtrom — kun bad mister strøm, resten av boligen står. Montøren bekrefter S-type hoved ikke løste — tidsselektivitet fungerer. Feilsøker badkurs, ikke hele inntak. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Type S løser umiddelbart — hele boligen mørk» snur S-type logikk. «Ingen løser — under 300 mA» forveksler hovedterskel med gruppe.

#### 6. Hvorfor de andre svarene er feil

- **Type S løser umiddelbart — hele boligen mørk** — Type S løser ikke umiddelbart ved lokal jordfeil under gruppe-RCD — den venter (tidsselektivitet). Umiddelbar hovedutløsning = dårlig selektivitet.
- **Ingen løser — under 300 mA** — Jordfeil 25 mA utløser typisk 30 mA gruppe-RCD — «ingen løser» er feil. Hoved ser ikke nødvendigvis lokal feil først.
- **Begge deaktiveres permanent** — RCD deaktiveres ikke permanent ved én utløsning — de resettes. Permanent deaktivering er feil forståelse.

#### 7. Huskeregel

S-type hoved venter. 30 mA gruppe tar lokal jordfeil først.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** RCD-hierarki: 300 mA S-type hoved + 30 mA gruppe, jordfeil på bad. Kandidaten skal velge gruppe løser, S-type venter.
- **Ord som avslører riktig svar:** «300 mA type S», «30 mA gruppe», «tidsselektivitet», «underordnet kobler ut først» er fasitmarkører.
- **Distraktorer som ofte lurer:** S-type umiddelbar hovedutløsning og «under 300 mA ingen» er hovedfeller.
- **Slik eliminerer du feil svar:** Steg 1: Lokal jordfeil under 30 mA RCD → gruppe løser. Steg 2: S-type venter. Steg 3: Strikk hoved umiddelbart og ingen løser. Steg 4: Velg D.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-rcd` — Selektivitet mellom RCD-er
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V23

**Spørsmål:** Ved jordfeil på vaskemaskin mister **hele boligen** strøm. Tavlen har **300 mA hoved-RCD**, men **ingen 30 mA** foran vaskemaskinkursen. Hva er hovedproblemet?

**Alternativer:**
- Feil RCD-hierarki — lokal jordfeil tas av hoved-RCD i stedet for gruppe-RCD
- Vaskemaskinen er defekt — ingen vern kan hjelpe
- 300 mA er for følsomt
- Selektivitet krever at PEN går gjennom RCD

#### 1. Riktig svar

**Feil RCD-hierarki — lokal jordfeil tas av hoved-RCD i stedet for gruppe-RCD**

#### 2. Hvorfor riktig svar er riktig

Hele boligen mister strøm ved jordfeil på vaskemaskin fordi kun 300 mA hoved-RCD finnes — ingen 30 mA gruppe-RCD foran vaskemaskinkursen. Lokal jordfeil tas av hoved-RCD i stedet for gruppe — feil RCD-hierarki/plassering.

#### 3. Hva konseptet betyr

«Alt mørkt ved jordfeil» = typisk feil plassering eller manglende gruppe-RCD. 300 mA er brannvern/selektivitet mot hoved — ikke erstatning for 30 mA personvern på utsatte kurser. Skiller seg fra jording-modulens PE/PEN — her er vernhierarki. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Vaskemaskin jordfeil — hele huset mørk. Montøren ser 300 mA hoved uten 30 mA foran maskin. Løsning: RCBO 30 mA eller gruppe-RCD 30 mA foran vaskemaskin — ikke «bytt vaskemaskin alene». Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Vaskemaskin defekt — ingen vern hjelper» og «300 mA for følsomt» avleder fra hierarki. «PEN gjennom RCD» er jording-tema.

#### 6. Hvorfor de andre svarene er feil

- **Vaskemaskinen er defekt — ingen vern kan hjelpe** — Defekt maskin kan være årsak til jordfeil — men riktig RCD-hierarki begrenser utkobling til kurs. Vern kan gi selektiv utkobling.
- **300 mA er for følsomt** — 300 mA er mindre følsomt enn 30 mA — problemet er manglende gruppe-RCD, ikke at 300 mA er «for følsomt».
- **Selektivitet krever at PEN går gjennom RCD** — Selektivitet krever ikke PEN gjennom RCD — det er jording-modulens fokus. Her er feil RCD-nivå/plassering.

#### 7. Huskeregel

Lokal jordfeil → lokal RCD. Kun 300 mA hoved = hele huset mørk.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: jordfeil på én kurs, hele bolig mørk, kun 300 mA hoved. Kandidaten skal velge feil RCD-hierarki.
- **Ord som avslører riktig svar:** «hele boligen», «300 mA hoved», «ingen 30 mA foran», «feil hierarki» og «lokal jordfeil» er nøkkelord.
- **Distraktorer som ofte lurer:** Defekt maskin og «for følsomt» avleder. PEN/RCD er feil modul.
- **Slik eliminerer du feil svar:** Steg 1: Én kurs feil + helt mørk = manglende gruppe-RCD. Steg 2: Strikk defekt alene og følsomhet. Steg 3: Velg feil hierarki.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-rcd` — Selektivitet mellom RCD-er
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V24

**Spørsmål:** Hva er hovedformålet med **S-type / tidsforsinket hoved-RCD** i vernhierarki?

**Alternativer:**
- Redusere energiforbruk
- Tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD
- Erstatte 30 mA på alle kurser
- Unngå behov for PE

#### 1. Riktig svar

**Tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD**

#### 2. Hvorfor riktig svar er riktig

S-type / tidsforsinket hoved-RCD gir tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD. Det er planlagt grep i vernhierarki (NEK 400-5-53 kap. 536), ikke energisparing eller erstatning for 30 mA på alle kurser.

#### 3. Hva konseptet betyr

300 mA S-type ved inntak + 30 mA på grupper er standard selektivt opplegg. S-type venter typisk 150–500 ms — gruppe 30 mA utløser raskere. Erstatter ikke 30 mA der personvern kreves — supplerer hierarkiet. PE er fortsatt obligatorisk. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer 300 mA S-type hoved og 30 mA på våtrom/stikk etter NEK. Ved jordfeil på bad: 30 mA løser, S-type står. Han dokumenterer hierarki i enlinjeskjema. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Redusere energiforbruk» og «erstatte 30 mA på alle kurser» forveksler formål. «Unngå PE» er livsfarlig distraktor.

#### 6. Hvorfor de andre svarene er feil

- **Redusere energiforbruk** — S-type reduserer ikke energiforbruk — den gir tidsforsinkelse for selektivitet. Formål er vernkoordinering, ikke økonomi.
- **Erstatte 30 mA på alle kurser** — S-type erstatter ikke 30 mA på kurser der personvern kreves — den koordinerer med 30 mA grupper, erstatter dem ikke.
- **Unngå behov for PE** — PE er obligatorisk uavhengig av RCD-type — S-type «unngår behov for PE» er farlig feil.

#### 7. Huskeregel

S-type = tidsselektivitet. 30 mA grupper + 300 mA S hoved. PE fortsatt påkrevd.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om hovedformål med S-type hoved-RCD. Kandidaten skal velge tidsselektivitet for underordnet 30 mA.
- **Ord som avslører riktig svar:** «tidsselektivitet», «underordnet 30 mA rekker først», «S-type», «vernhierarki» er fasitmarkører.
- **Distraktorer som ofte lurer:** Energi, erstatte 30 mA og unngå PE er distraktorer — strikk livsfarlige og irrelevante.
- **Slik eliminerer du feil svar:** Steg 1: S-type → tid. Steg 2: Strikk energi og erstatte 30 mA. Steg 3: Strikk unngå PE. Steg 4: Velg tidsselektivitet.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-rcd` — Selektivitet mellom RCD-er
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V25

**Spørsmål:** **Isolasjonssvikt på inntaksleder** mellom **300 mA hoved-RCD** og **30 mA gruppe-RCD-er** gir jordfeilstrøm **~150 mA**. Hvilket vern skal primært løse?

**Alternativer:**
- 30 mA gruppe-RCD på bad
- RCBO på stue alene
- 300 mA hoved-RCD — feilen er oppstrøms gruppe-RCD-ene
- Ingen — 150 mA er under 300 mA terskel alltid

#### 1. Riktig svar

**300 mA hoved-RCD — feilen er oppstrøms gruppe-RCD-ene**

#### 2. Hvorfor riktig svar er riktig

Isolasjonssvikt på inntaksleder mellom 300 mA hoved-RCD og 30 mA gruppe-RCD-er plasserer feilen oppstrøms gruppe-RCD-ene. Jordfeilstrøm ~150 mA utløser primært 300 mA hoved-RCD — gruppe-RCD nedstrøms ser ikke denne feilen.

#### 3. Hva konseptet betyr

Feilplassering avgjør hvilket vern som løser. Oppstrøms feil → hoved-RCD. Nedstrøms feil → gruppe-RCD. 150 mA > 30 mA terskel, men bad-RCD ser ikke inntaksfeil. Feil oppstrøms underordnet RCD → hoved tar feilen. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Jordfeil på inntak mellom hoved og gruppe-RCD — hoved 300 mA løser. Montøren feilsøker inntak, ikke bad-RCD. Enlinjeskjema viser feilplassering. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «30 mA bad tar 150 mA» — feilplassering. «150 mA under 300 mA ingen» ignorerer oppstrøms feil synlig for hoved.

#### 6. Hvorfor de andre svarene er feil

- **30 mA gruppe-RCD på bad** — 30 mA gruppe-RCD på bad ser ikke isolasjonssvikt oppstrøms på inntak — feilen er før gruppe-RCD i kjeden. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **RCBO på stue alene** — RCBO på stue ser heller ikke inntaksfeil oppstrøms alle grupper — feilplassering er nøkkel. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Ingen — 150 mA er under 300 mA terskel alltid** — 150 mA er under 300 mA terskel, men feil oppstrøms gruppe gir at hoved-RCD er riktig vern — ikke «ingen». Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Feil oppstrøms gruppe-RCD → hoved-RCD. Feilplassering avgjør vern.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: feil på inntak mellom 300 mA hoved og 30 mA grupper. Kandidaten skal velge 300 mA hoved — feil oppstrøms grupper.
- **Ord som avslører riktig svar:** «oppstrøms gruppe-RCD», «inntaksleder», «300 mA hoved», «feilplassering» er nøkkelord.
- **Distraktorer som ofte lurer:** Gruppe-RCD på bad og «under 300 mA ingen» er hovedfeller.
- **Slik eliminerer du feil svar:** Steg 1: Tegn hierarki — feil mellom hoved og grupper. Steg 2: Oppstrøms feil → hoved. Steg 3: Strikk bad-RCD. Steg 4: Velg 300 mA hoved.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-rcd` — Selektivitet mellom RCD-er
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V26

**Spørsmål:** Montøren monterer **300 mA RCD** som **eneste** jordfeilvern på **utendørs stikk** der NEK krever **30 mA personvern**. Hva er riktig vurdering?

**Alternativer:**
- OK — 300 mA er mer robust
- OK hvis PE er intakt — RCD er valgfritt
- Personbeskyttelse mangler — 300 mA erstatter ikke 30 mA der det kreves
- Selektivt nok med 300 mA alene

#### 1. Riktig svar

**Personbeskyttelse mangler — 300 mA erstatter ikke 30 mA der det kreves**

#### 2. Hvorfor riktig svar er riktig

300 mA RCD som eneste jordfeilvern på utendørs stikk der NEK krever 30 mA personvern gir manglende personbeskyttelse. 300 mA erstatter ikke 30 mA der det kreves — uavhengig av «robusthet» eller intakt PE.

#### 3. Hva konseptet betyr

IΔn-nivå: 30 mA = personvern (utsatte kurser, utendørs stikk etter NEK). 300 mA = brannvern/selektivitet mot hoved — grovere terskel. PE intakt erstatter ikke 30 mA der RCD kreves. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer utendørs stikk med kun 300 mA hoved — inspektør avviser. Riktig: RCBO 30 mA B16 eller 30 mA gruppe-RCD foran utendørs kurs. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «300 mA mer robust» og «PE intakt = RCD valgfritt» er hovedfeller. «Selektivt nok alene» ignorerer personvernskrav.

#### 6. Hvorfor de andre svarene er feil

- **OK — 300 mA er mer robust** — 300 mA er ikke «mer robust» for personvern — det er grovere terskel med svakere personbeskyttelse. 30 mA kreves der NEK/FEL sier det. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **OK hvis PE er intakt — RCD er valgfritt** — PE intakt erstatter ikke 30 mA RCD der det kreves — PE og RCD supplerer hverandre. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Selektivt nok med 300 mA alene** — 300 mA alene er ikke selektivt nok for personvern — 30 mA må suppleres på utsatt kurs. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Utendørs stikk: 30 mA personvern. 300 mA erstatter ikke 30 mA der krav.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: kun 300 mA på utendørs stikk med NEK-krav 30 mA. Kandidaten skal velge manglende personbeskyttelse.
- **Ord som avslører riktig svar:** «utendørs stikk», «NEK krever 30 mA», «300 mA erstatter ikke», «personbeskyttelse mangler» er fasitmarkører.
- **Distraktorer som ofte lurer:** Robusthet, PE intakt og selektiv alene er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: NEK krever 30 mA utendørs. Steg 2: Kun 300 mA = feil. Steg 3: Strikk robust/PE-valgfritt. Steg 4: Velg personvern mangler.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-rcd` — Selektivitet mellom RCD-er
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V27

**Spørsmål:** Montøren monterer **kun 300 mA hoved-RCD** på **badekurs** uten 30 mA der FEL/NEK krever personvern. Hva er riktig vurdering?

**Alternativer:**
- OK — 300 mA er mer robust
- Brudd på personbeskyttelse — 300 mA er ikke primær personvern på utsatte kurser
- OK hvis PE er intakt — RCD er valgfritt
- Selektivt nok med 300 mA alene

#### 1. Riktig svar

**Brudd på personbeskyttelse — 300 mA er ikke primær personvern på utsatte kurser**

#### 2. Hvorfor riktig svar er riktig

Kun 300 mA hoved-RCD på badekurs uten 30 mA der FEL/NEK krever personvern er brudd på personbeskyttelse. 300 mA er ikke primær personvern på utsatte kurser som våtrom — uavhengig av PE.

#### 3. Hva konseptet betyr

Lovkrav 30 mA våtrom vs selektivitetsplanlegging 300 mA S hoved. V26 (utendørs) og V27 (våtrom) tester IΔn-nivå og krav — ikke jording-modulens PE-fokus. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer badekurs bak 300 mA hoved uten 30 mA — avvik ved sluttkontroll. Riktig: 30 mA RCBO eller gruppe-RCD foran bad, 300 mA S-type hoved for selektivitet. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Identiske distraktorer som V26 — «300 mA robust», «PE intakt valgfritt», «selektivt nok alene».

#### 6. Hvorfor de andre svarene er feil

- **OK — 300 mA er mer robust** — 300 mA er ikke «mer robust» for personvern på våtrom — 30 mA er krav der FEL/NEK krever det. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **OK hvis PE er intakt — RCD er valgfritt** — PE intakt gjør ikke RCD valgfritt på våtrom — 30 mA personvern kreves i tillegg. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Selektivt nok med 300 mA alene** — 300 mA alene dekker ikke personvernskrav — selektiv plan bruker 30 mA + 300 mA S, ikke 300 mA alene på bad. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Våtrom = 30 mA personvern. 300 mA hoved ≠ erstatning for 30 mA på bad.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: badekurs kun bak 300 mA hoved. Kandidaten skal velge brudd på personbeskyttelse.
- **Ord som avslører riktig svar:** «badekurs», «FEL/NEK 30 mA», «300 mA ikke personvern», «våtrom» er fasitmarkører.
- **Distraktorer som ofte lurer:** Samme distraktorer som V26 — les kravkontekst (våtrom vs utendørs).
- **Slik eliminerer du feil svar:** Steg 1: Våtrom krever 30 mA. Steg 2: Kun 300 mA = brudd. Steg 3: Strikk robust/PE/selektiv alene. Steg 4: Velg personbeskyttelse brudd.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-rcd` — Selektivitet mellom RCD-er
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V28

**Spørsmål:** Montøren setter **RCBO 30 mA B16** på hver stikkontaktkurs og mener da at **300 mA hoved-RCD** og selektivitetsplan er «unødvendig». Hva er riktig?

**Alternativer:**
- RCBO på kurs + hoved krever fortsatt plan — selektivitet gjelder hele kjeden
- RCBO eliminerer behov for all RCD-koordinering
- Hoved-RCD skal alltid fjernes når RCBO brukes
- RCBO erstatter behov for MCB

#### 1. Riktig svar

**RCBO på kurs + hoved krever fortsatt plan — selektivitet gjelder hele kjeden**

#### 2. Hvorfor riktig svar er riktig

RCBO 30 mA B16 på hver stikkontaktkurs eliminerer ikke behov for selektivitetsplan mot 300 mA hoved-RCD. RCBO = kombi MCB+RCD på kurs — hierarki mot hoved må fortsatt vurderes. «RCBO = ferdig plan» er eksamensfelle.

#### 3. Hva konseptet betyr

RCBO forenkler kursnivå — men hoved-RCD og selektivitet (S-type, tidsforsinkelse) gjelder hele kjeden. RCBO erstatter ikke MCB alene — det kombinerer dem. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren setter RCBO 30 mA på alle stikk og hopper over 300 mA S hoved — ved jordfeil kan feil konfigurasjon gi uønsket utkobling. Riktig: RCBO per kurs + 300 mA S hoved med selektivitetsplan. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «RCBO eliminerer all RCD-koordinering» og «hoved-RCD alltid fjernes» er hovedfeller.

#### 6. Hvorfor de andre svarene er feil

- **RCBO eliminerer behov for all RCD-koordinering** — RCBO eliminerer ikke behov for RCD-koordinering i hele hierarkiet — selektivitet gjelder fortsatt mot hoved. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Hoved-RCD skal alltid fjernes når RCBO brukes** — Hoved-RCD skal ikke alltid fjernes ved RCBO — avhenger av prosjekt og NEK-krav for brannvern/selektivitet. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **RCBO erstatter behov for MCB** — RCBO kombinerer MCB og RCD — erstatter ikke MCB-funksjon, den integrerer den. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

RCBO på kurs + plan mot hoved-RCD. RCBO ≠ ferdig selektivitetsplan.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: RCBO på alle kurser, montør mener 300 mA hoved unødvendig. Kandidaten skal avvise — selektivitet gjelder hele kjeden.
- **Ord som avslører riktig svar:** «RCBO + hoved krever plan», «selektivitet hele kjeden», «RCBO ≠ ferdig plan» er fasitmarkører.
- **Distraktorer som ofte lurer:** RCBO eliminerer koordinering og fjern hoved er hovedfeller.
- **Slik eliminerer du feil svar:** Steg 1: RCBO = kursnivå. Steg 2: Hoved-hierarki gjelder fortsatt. Steg 3: Strikk eliminerer koordinering. Steg 4: Velg plan fortsatt nødvendig.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/selektivitet-rcd` — Selektivitet mellom RCD-er
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V29

**Spørsmål:** Enlinjeskjema: kortslutning mellom fase og nøytral **i tavle rett etter B16** (på kurs-side av gruppevernet). Hvilket vern skal primært løse?

**Alternativer:**
- Hovedvern B63 — feil er i tavle
- 300 mA RCD alltid
- B16 gruppevern — feil er etter gruppevern på den kursen
- Hovedbryter uten vernfunksjon

#### 1. Riktig svar

**B16 gruppevern — feil er etter gruppevern på den kursen**

#### 2. Hvorfor riktig svar er riktig

Kortslutning mellom fase og nøytral i tavle rett etter B16 (på kurs-side av gruppevernet) skal tas av B16 gruppevern — feilen er etter gruppevern på den kursen. Hovedvern B63 beskytter hovedside/busser foran gruppevern.

#### 3. Hva konseptet betyr

Feilplassering avgjør vern — L5-kjerne. «I tavle» er ikke automatisk hovedvern — se om feilen er før eller etter gruppevern på enlinjeskjema. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren tegner enlinjeskjema: B63 → B16 → kabel → stikk. Kortslutning rett etter B16 = gruppevernets side. B16 løser — B63 står ved selektivitet. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Feil i tavle = hovedvern» uten presis plassering. «300 mA RCD alltid» forveksler verntyper.

#### 6. Hvorfor de andre svarene er feil

- **Hovedvern B63 — feil er i tavle** — Hovedvern B63 tar feil foran gruppevern — feil etter B16 på kurs-side er gruppevernets ansvar. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **300 mA RCD alltid** — RCD utløser ved jordfeil/differanse — ikke ved L-N kortslutning (MCB tar det). Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Hovedbryter uten vernfunksjon** — Hovedbryter uten vernfunksjon utløser ikke ved kortslutning — det er ikke overstrømsvern. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Etter gruppevern på kurs → gruppevern løser. Før gruppevern → hoved.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Enlinjeskjema: kortslutning rett etter B16. Kandidaten skal velge B16 gruppevern — feil etter gruppe på kurs.
- **Ord som avslører riktig svar:** «rett etter B16», «kurs-side», «gruppevern», «feilplassering» er nøkkelord.
- **Distraktorer som ofte lurer:** «I tavle = hoved» og RCD for kortslutning er hovedfeller.
- **Slik eliminerer du feil svar:** Steg 1: Tegn posisjon — etter B16 = kurs. Steg 2: Strikk hoved og RCD. Steg 3: Velg B16.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/hoved-gruppe` — Hovedvern vs. gruppevern
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V30

**Spørsmål:** Kortslutning i **stikkontakt på kjøkken** (nedstrøms kabel i vegg). Tavle: B63 hoved · B20 kjøkken. Hvilket vern skal løse ved ideal selektivitet?

**Alternativer:**
- B20 kjøkken-gruppevern
- B63 hovedvern
- Hovedbryter isolasjon
- Måleren i inntak

#### 1. Riktig svar

**B20 kjøkken-gruppevern**

#### 2. Hvorfor riktig svar er riktig

Kortslutning i stikkontakt på kjøkken (nedstrøms kabel i vegg) skal ved ideal selektivitet løses av B20 kjøkken-gruppevern — feil på kurs, ikke i tavle foran gruppe. B63 hoved skal stå. Dette er kjernestoff i vern- og selektivitetsmodulen og går igjen i scenarioer på prøven.

#### 3. Hva konseptet betyr

Feil på kurs → gruppevern. L5 tester feilplassering, ikke P1-definisjon av hovedvern alene. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Kjøkkenstikk kortslutning — kun kjøkken mørk. Montøren bekrefter B20 løste, B63 står. Feilsøker stikk/kabel, ikke hovedvern. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B63 hoved alltid ved kortslutning» uten feilplassering.

#### 6. Hvorfor de andre svarene er feil

- **B63 hovedvern** — B63 hoved skal ikke løse ved feil nedstrøms på kjøkkenkurs ved selektivitet — B20 tar feilen. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Hovedbryter isolasjon** — Hovedbryter isolerer — utløser ikke ved kortslutning som overstrømsvern. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Måleren i inntak** — Måleren har ikke vernfunksjon — den måler forbruk. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Feil i stikk på kurs → gruppevern (B20). Hoved står ved selektivitet.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: kortslutning i kjøkkenstikk, B63 hoved + B20 kjøkken. Kandidaten skal velge B20.
- **Ord som avslører riktig svar:** «stikkontakt kjøkken», «nedstrøms kabel», «B20 gruppevern», «selektivitet» er fasitmarkører.
- **Distraktorer som ofte lurer:** Hoved alltid og hovedbryter/måler er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Feil på kurs utenfor tavle → gruppe. Steg 2: Strikk B63 og hovedbryter. Steg 3: Velg B20.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/hoved-gruppe` — Hovedvern vs. gruppevern
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V31

**Spørsmål:** Enlinjeskjema: **kortslutning L–N på samleskinne** etter hovedvern B63, men **før** B20 kjøkken-gruppevern. Hvilket vern skal primært løse?

**Alternativer:**
- B20 kjøkken — nærmest uttak
- 30 mA RCD kjøkken
- Gruppevern med lavest In i tavlen
- Hovedvern B63 — feilen er foran gruppevernet

#### 1. Riktig svar

**Hovedvern B63 — feilen er foran gruppevernet**

#### 2. Hvorfor riktig svar er riktig

Kortslutning L-N på samleskinne etter hovedvern B63, men før B20 kjøkken-gruppevern, skal primært løses av hovedvern B63 — feilen er foran gruppevernet på hovedside, ikke på kjøkkenkurs.

#### 3. Hva konseptet betyr

L5 enlinjeskjema: hovedside (busser, samleskinne) vs kurs (nedstrøms gruppevern). «Nærmest uttak» er feil logikk — feilplassering i forhold til gruppevern avgjør. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren feilsøker kortslutning på samleskinne — B63 løste, B20 stod. Hele tavle/kurser mister strøm via hoved — riktig for bussfeil. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B20 nærmest uttak» og «lavest In» er hovedfeller. RCD for L-N er feil verntype.

#### 6. Hvorfor de andre svarene er feil

- **B20 kjøkken — nærmest uttak** — B20 kjøkken er etter feilpunktet på samleskinne — feilen er foran B20. Gruppevern beskytter nedstrøms kurs, ikke buss. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **30 mA RCD kjøkken** — 30 mA RCD utløser ved jordfeil — ikke L-N kortslutning på samleskinne. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Gruppevern med lavest In i tavlen** — Lavest In i tavle er feil regel — feilplassering avgjør, ikke minste vern. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Feil på samleskinne før gruppevern → hovedvern B63.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Enlinjeskjema: L-N på samleskinne etter B63, før B20. Kandidaten skal velge B63 hoved.
- **Ord som avslører riktig svar:** «samleskinne», «før B20», «foran gruppevern», «hovedvern B63» er fasitmarkører.
- **Distraktorer som ofte lurer:** Nærmest uttak, RCD og lavest In er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Feil før gruppevern → hoved. Steg 2: Strikk B20 og RCD. Steg 3: Velg B63.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/hoved-gruppe` — Hovedvern vs. gruppevern
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V32

**Spørsmål:** Hva kreves av **hovedvern** ved kortslutning **i tavlen** (bryteevne)?

**Alternativer:**
- Icn dimensjonert for forventet kortslutningsstrøm Ik i tavle
- Ik min via Zs på hver enkeltkurs
- In = sum av alle Ib
- Hovedvern trenger ikke bryte kortslutning

#### 1. Riktig svar

**Icn dimensjonert for forventet kortslutningsstrøm Ik i tavle**

#### 2. Hvorfor riktig svar er riktig

Hovedvern ved kortslutning i tavle må ha Icn (bryteevne) dimensjonert for forventet kortslutningsstrøm Ik i tavle — den skal kunne bryte feilstrømmen ved bussfeil. Zs/Ia gjelder rask utkobling på kurs (jording-modul), ikke hovedvernets bryteevne.

#### 3. Hva konseptet betyr

Icn = kortslutningsbryteevne — vernet skal tåle og bryte Ik ved feil i tavle. In = sum av Ib er feil. Ik min via Zs per kurs er kursnivå. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Prosjekterende velger B63 med Icn ≥ Ik i tavle (f.eks. 6 kA). Montøren installerer etter prosjekt — han forveksler ikke Icn med Zs/Ia på enkeltkurser. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ik min via Zs per kurs» og «In = sum Ib» forveksler Icn med kursdimensjonering.

#### 6. Hvorfor de andre svarene er feil

- **Ik min via Zs på hver enkeltkurs** — Zs/Ia gjelder rask utkobling på enkeltkurs — jording-modul. Hovedvernets bryteevne er Icn mot Ik i tavle. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **In = sum av alle Ib** — In er ikke sum av alle Ib — hoved In velges etter lastfordeling og selektivitet, ikke enkel summering. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Hovedvern trenger ikke bryte kortslutning** — Hovedvern må bryte kortslutning — det er grunnleggende. «Trenger ikke» er livsfarlig feil. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Hovedvern Icn ≥ Ik i tavle. Zs/Ia = kursnivå (jording). Ikke bland begrep.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om hovedvern bryteevne ved tavle-kortslutning. Kandidaten skal velge Icn dimensjonert for Ik i tavle.
- **Ord som avslører riktig svar:** «Icn», «bryteevne», «Ik i tavle», «kortslutning i tavle» er fasitmarkører.
- **Distraktorer som ofte lurer:** Zs/Ia, sum Ib og «trenger ikke bryte» er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Tavle kortslutning → Icn. Steg 2: Strikk Zs/Ia og sum Ib. Steg 3: Velg Icn ≥ Ik.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/hoved-gruppe` — Hovedvern vs. gruppevern
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V33

**Spørsmål:** Kortslutning på **samleskinne / hovedside** foran alle gruppevern. Hva er forventet utløsning?

**Alternativer:**
- Gruppevern B16 for stue — nærmest feilen
- Hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil
- Ingen vern — buss er beskyttet av nett
- Kun RCD 30 mA

#### 1. Riktig svar

**Hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil**

#### 2. Hvorfor riktig svar er riktig

Kortslutning på samleskinne/hovedside foran alle gruppevern skal utløse hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil. Gruppevern beskytter nedstrøms kurs, ikke hovedsiden. Dette er kjernestoff i vern- og selektivitetsmodulen og går igjen i scenarioer på prøven.

#### 3. Hva konseptet betyr

Tabell feilplassering fra teori L5. Bussfeil = hovedvern. Kursfeil = gruppevern. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Kortslutning på samleskinne — B63 løser, alle grupper mister strøm. Montøren reparerer hovedside — ikke bytter B16 stue «fordi nærmest». Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «B16 stue nærmest» og «ingen vern — buss beskyttet av nett» er hovedfeller.

#### 6. Hvorfor de andre svarene er feil

- **Gruppevern B16 for stue — nærmest feilen** — B16 stue er gruppevern nedstrøms — feil på hovedside foran alle grupper tas av hovedvern. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Ingen vern — buss er beskyttet av nett** — Buss er ikke beskyttet av nett alene — hovedvern skal utløse ved buss-kortslutning. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Kun RCD 30 mA** — RCD 30 mA utløser ved jordfeil — ikke L-N kortslutning på samleskinne. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Bussfeil foran gruppe → hovedvern. Gruppevern = nedstrøms kurs only.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: kortslutning samleskinne/hovedside. Kandidaten skal velge hovedvern — feil foran gruppe.
- **Ord som avslører riktig svar:** «samleskinne», «hovedside», «foran gruppevern», «hovedvern» er nøkkelord.
- **Distraktorer som ofte lurer:** Nærmest gruppe og nett-beskyttelse er hovedfeller.
- **Slik eliminerer du feil svar:** Steg 1: Feil foran alle grupper → hoved. Steg 2: Strikk B16 og nett. Steg 3: Velg hovedvern.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/hoved-gruppe` — Hovedvern vs. gruppevern
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V34

**Spørsmål:** Underfordeling i næring: **Hoved → Underfordeling hovedvern → Gruppevern**. Kortslutning på maskinkurs. Hva gjelder?

**Alternativer:**
- Selektivitet trengs bare i bolig
- Kun ett vern i hele bygget er nok
- Underfordeling fjerner behov for gruppevern
- Selektivitet kreves på hvert nivå — gruppevern skal ta lokal feil

#### 1. Riktig svar

**Selektivitet kreves på hvert nivå — gruppevern skal ta lokal feil**

#### 2. Hvorfor riktig svar er riktig

Underfordeling i næring: Hoved → UF hovedvern → Gruppevern — selektivitet kreves på hvert nivå. Gruppevern skal ta lokal maskinkurs-feil uten å koble ut hele bygget. Samme prinsipp som bolig, utvidet hierarki. Dette er kjernestoff i vern- og selektivitetsmodulen og går igjen i scenarioer på prøven.

#### 3. Hva konseptet betyr

Hierarki gjentas per nivå — ikke «selektivitet bare bolig» eller «ett vern nok». På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Næringsbygg med hoved, underfordeling og maskinkurser — montøren sjekker at lokal feil kun mørklegger én kurs. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Selektivitet bare bolig» og «ett vern nok» er hovedfeller.

#### 6. Hvorfor de andre svarene er feil

- **Selektivitet trengs bare i bolig** — Selektivitet gjelder ikke bare bolig — næring har ofte strengere krav til hierarki. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Kun ett vern i hele bygget er nok** — Kun ett vern i hele bygget er utilstrekkelig — hierarki med gruppevern per kurs/nivå. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Underfordeling fjerner behov for gruppevern** — Underfordeling legger til nivå — fjerner ikke behov for gruppevern på maskinkurser. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Selektivitet på hvert nivå: hoved → UF → gruppe. Lokal feil → lokal vern.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Næringsscenario med underfordeling og maskinkurs. Kandidaten skal velge selektivitet på hvert nivå.
- **Ord som avslører riktig svar:** «underfordeling», «hvert nivå», «gruppevern lokal feil», «hierarki» er fasitmarkører.
- **Distraktorer som ofte lurer:** Bare bolig, ett vern og UF fjerner gruppe er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Hierarki = selektivitet per nivå. Steg 2: Strikk bolig-only og ett vern. Steg 3: Velg gruppe tar lokal feil.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/hoved-gruppe` — Hovedvern vs. gruppevern
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V35

**Spørsmål:** Montøren har montert **C25** på **2,5 mm²** (oppgitt **Iz = 21 A**). Belastning **Ib = 18 A**. Eier klager på **varm luft i tavlen**. Hva er hovedfeilen?

**Alternativer:**
- C-karakteristikk er alltid feil på bereder
- Ib = 18 A krever 4 mm² minimum
- In (25) > Iz (21) — kabel ubeskyttet; vern løser ikke ved 18 A overlast
- C25 er for lite — skulle vært C32

#### 1. Riktig svar

**In (25) > Iz (21) — kabel ubeskyttet; vern løser ikke ved 18 A overlast**

#### 2. Hvorfor riktig svar er riktig

C25 på 2,5 mm² (Iz = 21 A) med Ib = 18 A gir In (25) > Iz (21) — kabel ubeskyttet. Vern løser ikke ved 18 A overlast — varm luft i tavle tyder på kabeloveroppheting. Hovedfeil er In > Iz, ikke C-karakteristikk alene.

#### 3. Hva konseptet betyr

Integrert L6-scenario: oversizing + feil karakteristikk. B20/B16 ville oppfylt 21 ≥ In ≥ 18. Hovedpoeng er In > Iz. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier klager varm tavle — montøren finner C25 på 2,5 mm², Ib = 18 A. 25 > 21 — kabel driven uten vernutløsning. Riktig: B16 eller B20. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «C alltid feil på bereder» og «C25 for lite — C32» avleder fra In > Iz.

#### 6. Hvorfor de andre svarene er feil

- **C-karakteristikk er alltid feil på bereder** — C-karakteristikk er ikke «alltid feil» på bereder — hovedfeilen er In > Iz. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Ib = 18 A krever 4 mm² minimum** — Ib = 18 A krever ikke 4 mm² — 2,5 mm² Iz = 21 A holder med In ≤ 21. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **C25 er for lite — skulle vært C32** — C32 forsterker In > Iz-problemet — større vern er ikke løsningen. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Varm tavle + In > Iz = kabel overopphetet. Sjekk 21 ≥ In ≥ Ib først.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** L6-scenario: C25, Iz = 21, Ib = 18, varm tavle. Kandidaten skal velge In > Iz som hovedfeil.
- **Ord som avslører riktig svar:** «In (25) > Iz (21)», «varm luft tavle», «kabel ubeskyttet» er nøkkelord.
- **Distraktorer som ofte lurer:** C-karakteristikk og 4 mm² avleder fra In > Iz.
- **Slik eliminerer du feil svar:** Steg 1: 25 > 21 = hovedfeil. Steg 2: Strikk C-alltid-feil og 4 mm². Steg 3: Velg kabel ubeskyttet.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-feil` — Feil vernvalg — konsekvenser og eksamen
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V36

**Spørsmål:** Ny **belysningskurs** (kun LED). Montøren velger **D20** «for ekstra sikkerhet». Hva er mest sannsynlig konsekvens ved kortslutning?

**Alternativer:**
- Raskere utløsning enn B20
- Treg kortslutningsutløsning — feil karakteristikk uten innrush-behov
- Nuisance tripping ved oppstart
- D20 er standard i norske boliger

#### 1. Riktig svar

**Treg kortslutningsutløsning — feil karakteristikk uten innrush-behov**

#### 2. Hvorfor riktig svar er riktig

D20 på ren LED-belysning uten innrush gir treg kortslutningsutløsning — feil karakteristikk uten behov. D har Im 10–20 × In — kabel kan skades før vern ved kortslutning. «Ekstra sikkerhet» med D er motsatt sannhet.

#### 3. Hva konseptet betyr

L6 gjentar L1-prinsipp: D uten innrush = sen magnetisk utløsning. D20 er ikke standard norske boliger — B er. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bytter D20 til B16 på LED-kurs etter kortslutningsincident — kabel skadet ved treg utløsning. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Raskere utløsning enn B20» og «nuisance tripping oppstart» snur D-logikk.

#### 6. Hvorfor de andre svarene er feil

- **Raskere utløsning enn B20** — D20 gir tregere, ikke raskere, kortslutningsutløsning enn B20 — høyere Im = senere magnetisk. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Nuisance tripping ved oppstart** — Nuisance tripping ved oppstart er ikke D-problem på LED — LED har lav innrush. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **D20 er standard i norske boliger** — D20 er ikke standard i norske boliger — B er default for vanlig last. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

LED uten innrush → B. D = treg kortslutning uten behov.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** L6: D20 på LED «ekstra sikkerhet». Kandidaten skal velge treg kortslutningsutløsning.
- **Ord som avslører riktig svar:** «D20 LED», «uten innrush», «treg kortslutning», «feil karakteristikk» er fasitmarkører.
- **Distraktorer som ofte lurer:** Raskere enn B og nuisance tripping snur risiko.
- **Slik eliminerer du feil svar:** Steg 1: D uten innrush → sen kortslutning. Steg 2: Strikk raskere og tripping. Steg 3: Velg treg utløsning.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-feil` — Feil vernvalg — konsekvenser og eksamen
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V37

**Spørsmål:** Eksamensscenario med flere symptomer: «Sikringen løser hele tiden» på vaskemaskinkurs. Hva bør være **første steg** i sjekklisten?

**Alternativer:**
- Bytt til større vern umiddelbart
- Ignorer karakteristikk — kun In
- Anta at tripping alltid betyr for lite vern
- Avklar feiltype — overlast · kortslutning · jordfeil — før vern byttes

#### 1. Riktig svar

**Avklar feiltype — overlast · kortslutning · jordfeil — før vern byttes**

#### 2. Hvorfor riktig svar er riktig

Ved «sikringen løser hele tiden» skal første steg være avklare feiltype — overlast, kortslutning eller jordfeil — før vern byttes. L6 5-stegs sjekkliste: feiltype først. Tripping kan være jordfeil (RCD), ikke bare In for lavt.

#### 3. Hva konseptet betyr

Symptom ≠ automatisk årsak. Bytte til større vern uten diagnose kan gi In > Iz. Ignorere karakteristikk og anta «for lite vern» er feil. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Vaskemaskin trippes — montøren starter sjekkliste: jordfeil? overlast? kortslutning? Finner jordfeil — utbedrer, bytter ikke blindt til B25. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt større vern umiddelbart» og «tripping = alltid for lite vern» er hovedfeller.

#### 6. Hvorfor de andre svarene er feil

- **Bytt til større vern umiddelbart** — Større vern umiddelbart uten diagnose kan gi In > Iz og maskere jordfeil — feil prosedyre. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Ignorer karakteristikk — kun In** — Karakteristikk er relevant etter feiltype er avklart — ikke ignoreres, men heller ikke første steg alene. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Anta at tripping alltid betyr for lite vern** — Tripping er ikke alltid for lite vern — jordfeil, kortslutning og feil karakteristikk gir også tripping. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Tripping → diagnose feiltype først. Deretter vern/karakteristikk.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** L6 sjekkliste-scenario: repeterende tripping. Kandidaten skal velge avklare feiltype før vernbytte.
- **Ord som avslører riktig svar:** «første steg», «overlast · kortslutning · jordfeil», «før vern byttes» er fasitmarkører.
- **Distraktorer som ofte lurer:** Større vern umiddelbart og «alltid for lite vern» er hovedfeller.
- **Slik eliminerer du feil svar:** Steg 1: Repeterende tripping → diagnose. Steg 2: Strikk større vern og for lite antagelse. Steg 3: Velg avklare feiltype.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-feil` — Feil vernvalg — konsekvenser og eksamen
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V38

**Spørsmål:** Hvilken påstand er en typisk **eksamensdistraktor** om vern?

**Alternativer:**
- Iz ≥ In ≥ Ib må oppfylles
- Lokal feil bør tas av gruppevern
- 30 mA og 300 mA har ulikt formål
- «Større vern er alltid tryggere»

#### 1. Riktig svar

**«Større vern er alltid tryggere»**

#### 2. Hvorfor riktig svar er riktig

«Større vern er alltid tryggere» er typisk eksamensdistraktor — oversizing gir In > Iz og dårlig kabelbeskyttelse. A, B og C er korrekte påstander: Iz ≥ In ≥ Ib, lokal feil via gruppevern, 30 mA og 300 mA har ulikt formål.

#### 3. Hva konseptet betyr

L6 topp 10-felle: større vern = tryggere. Riktige påstander brukes som distraktorer i «hvilken er feil»-oppgaver. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren avviser kollega som «alltid bruker størst mulig vern» — forklarer In > Iz-risiko. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger A, B eller C fordi de «høres viktige ut» — oppgaven ber om distraktoren.

#### 6. Hvorfor de andre svarene er feil

- **Iz ≥ In ≥ Ib må oppfylles** — Iz ≥ In ≥ Ib er korrekt regel — dette er ikke distraktoren. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Lokal feil bør tas av gruppevern** — Lokal feil bør tas av gruppevern er korrekt selektivitetsprinsipp — ikke distraktoren. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **30 mA og 300 mA har ulikt formål** — 30 mA og 300 mA har ulikt formål er korrekt — personvern vs brann/selektivitet. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

Distraktor: «større vern = tryggere». Riktig: Iz ≥ In ≥ Ib.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om typisk eksamensdistraktor. Kandidaten skal velge «større vern alltid tryggere».
- **Ord som avslører riktig svar:** «eksamensdistraktor», «større vern alltid tryggere», «oversizing In > Iz» er fasitmarkører.
- **Distraktorer som ofte lurer:** A, B, C er korrekte — velg D som eneste feil generell påstand.
- **Slik eliminerer du feil svar:** Steg 1: Les «distraktor». Steg 2: A, B, C korrekte — strikk. Steg 3: Velg D.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-feil` — Feil vernvalg — konsekvenser og eksamen
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V39

**Spørsmål:** Montøren verifiserer nytt anlegg etter **FEL § 12**. Han har testet RCD med testknapp, men **ikke** funksjonstest av vern/koordinering i praksis. Hva mangler?

**Alternativer:**
- Ingenting — testknapp er nok
- § 12 krever kun dokumentasjon uten måling
- Verifikasjon er valgfritt i bolig
- Vern skal prøves — funksjon, ikke bare visuell inspeksjon; måling der relevant

#### 1. Riktig svar

**Vern skal prøves — funksjon, ikke bare visuell inspeksjon; måling der relevant**

#### 2. Hvorfor riktig svar er riktig

FEL § 12 krever verifikasjon — vern skal prøves for funksjon, ikke bare visuell inspeksjon og RCD testknapp. Måling der relevant (loop, isolasjon) inngår. Testknapp alene dekker ikke vernutløsning og koordinering i praksis.

#### 3. Hva konseptet betyr

§ 12 verifikasjon vs § 9. Vernfunksjon: test av utløsning, koordinering der mulig. RCD testknapp sjekker RCD — ikke MCB overlast/magnetisk. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren etter FEL § 12: visuell inspeksjon, RCD testknapp, funksjonstest av vern, relevante målinger — dokumenterer alt. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Testknapp er nok» og «§ 12 kun dokumentasjon» er hovedfeller.

#### 6. Hvorfor de andre svarene er feil

- **Ingenting — testknapp er nok** — Testknapp alene er ikke nok — vernutløsning og koordinering krever bredere verifikasjon. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **§ 12 krever kun dokumentasjon uten måling** — § 12 krever mer enn dokumentasjon uten måling — funksjon og relevante målinger. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **Verifikasjon er valgfritt i bolig** — Verifikasjon er ikke valgfritt i bolig — FEL § 12 gjelder. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

§ 12: vern prøves + måling der relevant. Testknapp ≠ full verifikasjon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: kun RCD testknapp, mangler vern/koordinering-test. Kandidaten skal velge funksjonstest + måling.
- **Ord som avslører riktig svar:** «FEL § 12», «vern prøves», «funksjon», «måling der relevant» er fasitmarkører.
- **Distraktorer som ofte lurer:** Testknapp nok, kun dokumentasjon og valgfritt bolig er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: § 12 = full verifikasjon. Steg 2: Strikk testknapp alene. Steg 3: Velg funksjon + måling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-feil` — Feil vernvalg — konsekvenser og eksamen
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---

### Spørsmål V40

**Spørsmål:** Fire montører diskuterer feilmontering. Hvilken påstand er **feil**?

**Alternativer:**
- B16 på motor med 8 × In start kan gi tripping — vurder C/D
- In > Iz på 2,5 mm² gir kabelrisiko
- 300 mA RCD på våtrom erstatter 30 mA personvern
- «Automatisk selektivitet» uten koordinering er upålitelig

#### 1. Riktig svar

**300 mA RCD på våtrom erstatter 30 mA personvern**

#### 2. Hvorfor riktig svar er riktig

Påstand C er feil: 300 mA RCD på våtrom erstatter ikke 30 mA personvern der det kreves. A, B og D er korrekte: motor 8×In kan tripping B → vurder C/D; In > Iz gir kabelrisiko; «automatisk selektivitet» uten koordinering er upålitelig.

#### 3. Hva konseptet betyr

Integrert «hvilken er feil»-oppgave L6 — kombinerer L1–L5. 300 mA vs 30 mA er gjentatt tema. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Fire montører diskuterer — faglig leder peker på C som feil: bad krever 30 mA uavhengig av 300 mA hoved. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger A eller B — oppgaven ber om den feil påstanden C om 300 mA på våtrom.

#### 6. Hvorfor de andre svarene er feil

- **B16 på motor med 8 × In start kan gi tripping — vurder C/D** — Korrekt — motor 8×In kan gi tripping på B, vurder C/D. Ikke den feil påstanden. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **In > Iz på 2,5 mm² gir kabelrisiko** — Korrekt — In > Iz gir kabelrisiko. Ikke oppgavens feil påstand. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.
- **«Automatisk selektivitet» uten koordinering er upålitelig** — Korrekt — selektivitet krever koordinering. Ikke feil påstand. Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.

#### 7. Huskeregel

300 mA erstatter aldri 30 mA på våtrom. Finn feil påstand i integrert oppgave.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Hvilken påstand er feil» med fire montøruttalelser. Kandidaten skal velge C — 300 mA erstatter ikke 30 mA personvern.
- **Ord som avslører riktig svar:** «300 mA våtrom», «erstatter ikke 30 mA», «hvilken er feil» er fasitmarkører.
- **Distraktorer som ofte lurer:** A, B, D er korrekte — ikke velg dem. C er eneste feil.
- **Slik eliminerer du feil svar:** Steg 1: Evaluer hver påstand. Steg 2: A, B, D korrekte. Steg 3: C feil om 300 mA våtrom. Steg 4: Velg C.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vern-selektivitet/vern-feil` — Feil vernvalg — konsekvenser og eksamen
**Utvidet teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)

---
