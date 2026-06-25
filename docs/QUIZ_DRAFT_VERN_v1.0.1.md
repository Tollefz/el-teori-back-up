# El-Teori — Quiz-utkast Vern-modulen (Phase 2)

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Vern og selektivitet Quiz Production  
**Status:** `REVIEW_PASS` — re-audit v2 (se [QUIZ_REVIEW_VERN_v2.md](./QUIZ_REVIEW_VERN_v2.md))  
**Kilde:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1 · [QUIZ_REVIEW_VERN.md](./QUIZ_REVIEW_VERN.md) v1.0.0

**Endringer v1.0.1:** R-BIAS lukket (10/10/10/10 A–D) · V06/V11/V22/V25/V26/V31 omskrevet · V12 presisert

**Omfang:** 6 leksjoner × variabel fordeling = **40 spørsmål**

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 7 | `vern-typer` |
| L2 | 7 | `vern-koordinering` |
| L3 | 7 | `selektivitet-grunnlag` |
| L4 | 7 | `selektivitet-rcd` |
| L5 | 6 | `hoved-gruppe` |
| L6 | 6 | `vern-feil` |

**Modul-ID:** `vern-selektivitet`  
**Leksjon-ID:** `vern-selektivitet/{lesson_slug}`

**Statistikk:** 28 situasjonsbaserte spørsmål (70 %) · 12 konseptspørsmål · alle **K05**  
**Fasitfordeling:** A = 10 · B = 10 · C = 10 · D = 10

**Iz-tabell (veiledende, oppgitte i scenario):** 1,5 mm² ref. ≈ 15 A · 2,5 mm² ref. ≈ 21 A · 4 mm² ref. ≈ 28 A

---

## L1 — Overstrømsvern — typer og karakteristikker

**Leksjon-ID:** `vern-selektivitet/vern-typer`

### Spørsmål V01 *(scenario)*

Montøren skal sette vern på ny **belysningskurs** (LED og stikk i soverom, moderat innrush). Kollegaen foreslår **C20** «fordi det er mer robust enn B». Hva er riktig faglig vurdering?

A) Velg **B** med riktig In etter Ib og Iz — C uten innrush-behov gir **senere magnetisk utløsning** ved samme If enn B  
B) C20 er alltid bedre — høyere In gir bedre beskyttelse  
C) D20 er standard boligvern når man er usikker  
D) Karakteristikk er valgfritt så lenge In ≥ Ib

**Riktig svar:** A

**Forklaring:** C har høyere magnetisk terskel (**Im**) enn B. På ren boliglast uten dokumentert innrush er B normalt riktig. C er tilpasset innrush — ikke «sterkere vern generelt».

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-typer`

---

### Spørsmål V02 *(scenario)*

Kompressor er merket **startstrøm 7 × In**. Montøren har montert **B16** og eier klager på at vernet løser ved hver oppstart. Hva er riktig neste steg?

A) Skru opp til B25 uten kabelkontroll  
B) Bytt til D «for sikkerhets skyld» på all boliglast  
C) Vurder **C** eller **D** etter produsent og last — ikke bare øke In uten Iz ≥ In ≥ Ib  
D) Fjern vernet — kompressor har egen beskyttelse

**Riktig svar:** C

**Forklaring:** Høy startstrøm kan utløse B-vern (lav Im). Løsningen er riktig **karakteristikk** (C/D) med fortsatt koordinering mot kabel — ikke blindt større In.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-typer`

---

### Spørsmål V03

Hva beskriver **Im** på en automatsikring (MCB)?

A) Kortslutningsstrøm i anlegget ved feilpunktet  
B) Kabelens strømtålighet etter tabell  
C) Belastningens driftsstrøm  
D) Magnetisk utløseterskel — typisk 3–5 × In for B, høyere for C/D

**Riktig svar:** D

**Forklaring:** **Im** = vernets magnetiske utløser. **Ik** = kortslutningsstrøm i anlegget — ikke forveksle symbolene på ELE3030.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-typer`

---

### Spørsmål V04 *(scenario)*

Montøren monterer **D10** på vanlig **stikkontaktkurs** i stue uten spesiell innrush. Hva er hovedrisikoen ved kortslutning?

A) Vernet løser for raskt og gir nuisance tripping  
B) Tregere magnetisk utløsning — kabel kan skades før vern utløser  
C) D10 har for lav In til stikkontakter  
D) D-vern kan ikke brukes i bolig i det hele tatt

**Riktig svar:** B

**Forklaring:** D har høyest Im (typisk 10–20 × In). Uten innrush-behov er det feil valg — kortslutningsbeskyttelsen blir for treg. Bolig = typisk **B**.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-typer`

---

### Spørsmål V05

Hvilken utløsemekanisme gjelder typisk ved **overlast** (f.eks. 18 A på B16 over tid)?

A) Termisk utløser (bimetall) — sekunder til minutter  
B) Magnetisk utløser — millisekunder  
C) RCD-differansemåling  
D) Elektronisk overvåking uten utløsning

**Riktig svar:** A

**Forklaring:** Overlast = termisk. Kortslutning = magnetisk. Eksamen tester ofte at kandidaten skiller feiltype og utløsemekanisme.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-typer`

---

### Spørsmål V06 *(scenario)*

**Ventilasjonsvifte** i garasje er merket **4 × In** startstrøm. **B10** løser ved hver oppstart. Kabel **1,5 mm²**, oppgitt **Iz = 15 A**, **Ib ≈ 6 A**. Hva er riktig?

A) Øk til B16 uten videre sjekk — mer margin løser problemet  
B) Bytt til D32 på alle garasjekurser  
C) Vurder **C10** (eller tilsvarende) etter produsent — fortsatt **Iz ≥ In ≥ Ib**  
D) Fjern vernet — viften har intern motorvern

**Riktig svar:** C

**Forklaring:** Scenario tester **karakteristikkvalg** (B → C ved innrush), ikke merking-recall. C10: 15 ≥ 10 ≥ 6 — koordinering OK. Løsningen er riktig kurve, ikke blindt større In.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-typer`

---

### Spørsmål V07

Typisk magnetisk utløseområde for **karakteristikk C** (IEC 60898) er:

A) 3–5 × In  
B) 5–10 × In  
C) 10–20 × In  
D) 1,13–1,45 × In

**Riktig svar:** B

**Forklaring:** B = 3–5 × In · C = 5–10 × In · D = 10–20 × In. 1,13–1,45 × In gjelder termisk område (Irn), ikke magnetisk Im.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-typer`

---

## L2 — Koordinering In, Iz og Ib

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

### Spørsmål V08 *(scenario)*

Varmtvannsbereder **230 V, 3000 W**, cos φ ≈ 1. Montøren velger **B16** og **2,5 mm²** (oppgitt **Iz = 21 A**). Hva er riktig vurdering?

A) Ib ≈ 13 A · 21 ≥ 16 ≥ 13 — koordinering OK  
B) B16 er for lite — må alltid være B25 på bereder  
C) Iz = In er nok — Ib spiller ingen rolle  
D) 3000 W krever 3 A — B16 er for stort

**Riktig svar:** A

**Forklaring:** Ib = P/U = 3000/230 ≈ 13 A. Sjekk **Iz ≥ In ≥ Ib**: 21 ≥ 16 ≥ 13. Anvendelse, ikke tabelloppslag (NEK-modulen).

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

---

### Spørsmål V09 *(scenario)*

Kurs: **Ib = 14 A**, kabel **2,5 mm²** med **Iz = 21 A**. Kollegaen monterer **B25** «for margin». Hva er feilen?

A) B25 er for lite — skulle vært B32  
B) In må alltid være lik Ib  
C) 2,5 mm² kan aldri brukes over 10 A  
D) In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast

**Riktig svar:** D

**Forklaring:** «Større vern = tryggere» er eksamensfelle. In > Iz betyr at vernet kan tillate kabeloveroppheting. Riktig: In ≤ Iz og In ≥ Ib.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

---

### Spørsmål V10 *(scenario)*

Komfyrkurs med beregnet **Ib = 16 A**. Montøren setter **B10**. Hva skjer ved normal drift?

A) Alt OK — B10 er mer konservativt  
B) Nuisance tripping — In (10) < Ib (16), kursen kan ikke drives normalt  
C) Kabelen overopphetes fordi vernet er for lite  
D) Vernet løser aldri — det er ønskelig

**Riktig svar:** B

**Forklaring:** For lite vern (In < Ib) gir utløsning ved normal last. Motsatt problem av In > Iz. Hele kjeden Iz ≥ In ≥ Ib må oppfylles.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

---

### Spørsmål V11 *(scenario)*

Kontroll etter montering: **Ib = 15 A**, **In = 16 A (B16)**, **Iz = 21 A** (oppgitt). Montøren konkluderer «OK». Hva er riktig?

A) Koordinering OK — 21 ≥ 16 ≥ 15  
B) Feil — In må være nøyaktig lik Ib  
C) Feil — B20 kreves alltid som margin  
D) Feil — Iz er irrelevant når In ≥ Ib

**Riktig svar:** A

**Forklaring:** Scenario tester **anvendelse** av Iz ≥ In ≥ Ib med tall — ikke ren formel-recall (NEK N22 / P1). Alle tre ledd oppfylt.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

---

### Spørsmål V12 *(scenario)*

Montøren sier «**B20 for sikkerhets skyld**» på kurs med **Ib = 12 A** og **1,5 mm²** (oppgitt **Iz = 15 A**). Hva er **den kritiske feilen**?

A) B20 er for lite for fremtidig last  
B) 1,5 mm² krever alltid B10  
C) In (20) > Iz (15) — kabelen er ikke beskyttet forsvarlig  
D) Ib = 12 A krever 12 mm² kabel

**Riktig svar:** C

**Forklaring:** In > Iz er den entydige hovedfeilen. Zs/Ia er egen sjekk (jording-modul) — ikke blandet inn i samme svaralternativ.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

---

### Spørsmål V13

Hva er **Ib** i dimensjoneringskjeden?

A) Vernets nominelle strøm (merking B16 → 16 A)  
B) Belastningens driftsstrøm — typisk P/U for resistiv last  
C) Kabelens strømtålighet etter tabell  
D) Kortslutningsstrøm ved feilpunktet

**Riktig svar:** B

**Forklaring:** Ib = last · In = vern · Iz = kabel. Eksamen tester ofte at kandidaten regner Ib først, ikke hopper til In.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

---

### Spørsmål V14 *(scenario)*

Etter feilmontering oppdages: **In = 20 A (B20)**, **Iz = 21 A**, **Ib = 18 A**. Montøren sier «det er feil fordi B20 er for stort». Hva er korrekt?

A) Han har rett — B20 er alltid feil når Ib = 18 A  
B) In må være nøyaktig lik Ib  
C) Iz = 21 A betyr at B25 er riktig løsning  
D) 21 ≥ 20 ≥ 18 — koordinering er teknisk OK; B16 kan anbefales som margin

**Riktig svar:** D

**Forklaring:** Tester presis forståelse etter teori v1.0.1. B20 oppfyller regelen. Hovedfeil på eksamen er In > Iz — ikke «alt annet enn B16».

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-koordinering`

---

## L3 — Selektivitet — grunnprinsipp

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

### Spørsmål V15 *(scenario)*

Leilighet: kortslutning i **stikk på barnerom**. **B16 gruppevern** er korrekt koordinert med **B63 hovedvern**, men **hele leiligheten** blir mørk. Hva er mest sannsynlig årsak?

A) Dårlig selektivitet — hovedvern løste i stedet for (eller sammen med) gruppevern  
B) B16 er for lite — må være B63 på kurs  
C) Kortslutning krever alltid total utkobling  
D) Selektivitet gjelder bare RCD, ikke MCB

**Riktig svar:** A

**Forklaring:** Lokal feil → lokal vern. «Alt mørkt ved liten feil» = selektivitetsproblem. Større hovedvern alene gir ikke automatisk selektivitet.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

---

### Spørsmål V16

Hvilke **tre mekanismer** for selektivitet mellom vern skal kandidaten kjenne på oversiktsnivå (ELE3030)?

A) Spenning · strøm · effekt  
B) Strøm · tid · energi  
C) Ib · In · Iz  
D) 30 mA · 100 mA · 300 mA

**Riktig svar:** B

**Forklaring:** Strømselektivitet (In/Im), tidsselektivitet (forsinkelse), energiselektivitet (industri). Siste alternativ er RCD-nivåer — egen leksjon (L4).

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

---

### Spørsmål V17

Påstand: «**Automatisk selektivitet** oppnås når hovedvern er større enn gruppevern.» Hva er riktig?

A) Alltid sant i bolig  
B) Sant bare for RCD  
C) Feil — selektivitet krever bevisst koordinering (In, Im, tid) — størrelse alene er ikke garanti  
D) Sant bare i næring

**Riktig svar:** C

**Forklaring:** Klassisk eksamensdistraktor. B63 over B16 er nødvendig, ikke tilstrekkelig. Planlegging ved tavleprosjektering.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

---

### Spørsmål V18 *(scenario)*

Tavle: **B25 hovedvern** · **B16 gruppevern** stue. Kortslutning gir høy **Ik** på stuekursen. Ideelt selektivt opplegg — hva skjer?

A) B25 løser alltid først fordi den er nærmest nett  
B) Begge skal alltid løse  
C) Ingen vern skal løse — kortslutning er ufarlig  
D) B16 løser — hovedvern skal stå (forutsatt tilstrekkelig Ik for B16s Im)

**Riktig svar:** D

**Forklaring:** Strømselektivitet: kortslutningsstrøm ved kursfeil skal nå gruppevernets Im før hovedvernets Im. Full beregning utover ELE3030 — prinsipp er eksamensnivå.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

---

### Spørsmål V19

Hva er **tidsselektivitet** mellom vern?

A) Oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først  
B) Vern utløser raskere jo høyere In er  
C) RCD måler tid siden siste utløsning  
D) Selektivitet måles i millisekunder på kWh-måler

**Riktig svar:** A

**Forklaring:** Tidsforsinkelse på hovedvern (MCB eller RCD S-type) er selektivitetsgrep. Skilles fra strømselektivitet (Im/In).

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

---

### Spørsmål V20

«Selektivitet = **30 mA før 300 mA**» — er dette fullstendig riktig som definisjon av selektivitet?

A) Ja — selektivitet handler bare om RCD  
B) Nei — det er RCD-selektivitet; MCB-hierarki har egne prinsipper (L3 vs L4)  
C) Ja — gjelder både MCB og RCD identisk  
D) Nei — selektivitet finnes ikke i bolig

**Riktig svar:** B

**Forklaring:** Phase 2 skiller L3 (MCB/vern generelt) fra L4 (RCD-hierarki). P1 introduserte 30/300 mA — P2 går dypere uten å blande alt i én definisjon.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

---

### Spørsmål V21 *(scenario)*

Næringsbygg: kortslutning i **en enkelt maskinkurs**. Eier klager: «Hele hallen mørk.» Montøren finner at **hovedvern og gruppevern** løste ut (cascade). Hva er faglig vurdering?

A) Normalt og ønskelig backup  
B) Selektivitet er ulovlig i næring  
C) Dårligere enn selektivt — ideelt skal gruppevern ta feilen alene; hoved skal tåle kortslutning (Icn)  
D) Kun RCD kan gi selektivitet

**Riktig svar:** C

**Forklaring:** Cascade (gruppe + hoved) er dårligere enn selektivt. Backup er at hoved tåler feilen — ikke at alt mørklegges ved lokal feil.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-grunnlag`

---

## L4 — Selektivitet mellom RCD-er

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

### Spørsmål V22 *(scenario)*

Tavle: **300 mA type S** (selektiv/tidsforsinket) hoved-RCD · **30 mA** gruppe-RCD på våtrom. Ved **jordfeil 25 mA** på badkurs under gruppe-RCD — hva er forventet?

A) Type S løser umiddelbart — hele boligen mørk  
B) Ingen løser — under 300 mA  
C) Begge deaktiveres permanent  
D) 30 mA gruppe-RCD løser; type S venter (tidsselektivitet)

**Riktig svar:** D

**Forklaring:** Tester **S-type/tidsselektivitet** — ikke P1 «30 mA før 300 mA»-intro alene. Underordnet RCD kobler ut før forsinket hoved-RCD.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

---

### Spørsmål V23 *(scenario)*

Ved jordfeil på vaskemaskin mister **hele boligen** strøm. Tavlen har **300 mA hoved-RCD**, men **ingen 30 mA** foran vaskemaskinkursen. Hva er hovedproblemet?

A) Feil RCD-hierarki — lokal jordfeil tas av hoved-RCD i stedet for gruppe-RCD  
B) Vaskemaskinen er defekt — ingen vern kan hjelpe  
C) 300 mA er for følsomt  
D) Selektivitet krever at PEN går gjennom RCD

**Riktig svar:** A

**Forklaring:** «Alt mørkt ved jordfeil» = typisk feil plassering/nivå. Skiller seg fra jording-modulens PE/PEN-fokus — her er vernhierarki.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

---

### Spørsmål V24

Hva er hovedformålet med **S-type / tidsforsinket hoved-RCD** i vernhierarki?

A) Redusere energiforbruk  
B) Tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD  
C) Erstatte 30 mA på alle kurser  
D) Unngå behov for PE

**Riktig svar:** B

**Forklaring:** S-type = tid-selektivitet mellom RCD-er. NEK 400-5-53 kap. 536 omhandler koordinering. Ikke «pynt» — planlagt grep.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

---

### Spørsmål V25 *(scenario)*

**Isolasjonssvikt på inntaksleder** mellom **300 mA hoved-RCD** og **30 mA gruppe-RCD-er** gir jordfeilstrøm **~150 mA**. Hvilket vern skal primært løse?

A) 30 mA gruppe-RCD på bad  
B) RCBO på stue alene  
C) 300 mA hoved-RCD — feilen er oppstrøms gruppe-RCD-ene  
D) Ingen — 150 mA er under 300 mA terskel alltid

**Riktig svar:** C

**Forklaring:** Feil **oppstrøms** underordnet RCD → hoved-RCD tar feilen. Gruppe-RCD nedstrøms ser ikke nødvendigvis denne feilen. 150 mA > 30 mA, men feilplassering avgjør.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

---

### Spørsmål V26 *(scenario)*

Montøren monterer **300 mA RCD** som **eneste** jordfeilvern på **utendørs stikk** der NEK krever **30 mA personvern**. Hva er riktig vurdering?

A) OK — 300 mA er mer robust  
B) OK hvis PE er intakt — RCD er valgfritt  
C) Personbeskyttelse mangler — 300 mA erstatter ikke 30 mA der det kreves  
D) Selektivt nok med 300 mA alene

**Riktig svar:** C

**Forklaring:** Scenario tester **IΔn-nivå og lovkrav** — ikke ren recall «30 vs 300». Skiller seg fra V27 (våtrom) og P1 grunnintro.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

---

### Spørsmål V27 *(scenario)*

Montøren monterer **kun 300 mA hoved-RCD** på **badekurs** uten 30 mA der FEL/NEK krever personvern. Hva er riktig vurdering?

A) OK — 300 mA er mer robust  
B) Brudd på personbeskyttelse — 300 mA er ikke primær personvern på utsatte kurser  
C) OK hvis PE er intakt — RCD er valgfritt  
D) Selektivt nok med 300 mA alene

**Riktig svar:** B

**Forklaring:** Lovkrav (30 mA våtrom) vs selektivitetsplanlegging. Fokus på IΔn-nivå — ikke jording-modulens «fjern PE»-scenario.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

---

### Spørsmål V28 *(scenario)*

Montøren setter **RCBO 30 mA B16** på hver stikkontaktkurs og mener da at **300 mA hoved-RCD** og selektivitetsplan er «unødvendig». Hva er riktig?

A) RCBO på kurs + hoved krever fortsatt plan — selektivitet gjelder hele kjeden  
B) RCBO eliminerer behov for all RCD-koordinering  
C) Hoved-RCD skal alltid fjernes når RCBO brukes  
D) RCBO erstatter behov for MCB

**Riktig svar:** A

**Forklaring:** RCBO = kombi MCB+RCD på kurs. Hierarki mot hoved-RCD må fortsatt vurderes. Eksamensfelle: «RCBO = ferdig plan».

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/selektivitet-rcd`

---

## L5 — Hovedvern vs. gruppevern

**Leksjon-ID:** `vern-selektivitet/hoved-gruppe`

### Spørsmål V29 *(scenario)*

Enlinjeskjema: kortslutning mellom fase og nøytral **i tavle rett etter B16** (på kurs-side av gruppevernet). Hvilket vern skal primært løse?

A) Hovedvern B63 — feil er i tavle  
B) 300 mA RCD alltid  
C) B16 gruppevern — feil er etter gruppevern på den kursen  
D) Hovedbryter uten vernfunksjon

**Riktig svar:** C

**Forklaring:** Feilplassering avgjør vern. «I tavle etter B16» = fortsatt den kursens gruppevern. Hovedvern ved buss/hovedside.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/hoved-gruppe`

---

### Spørsmål V30 *(scenario)*

Kortslutning i **stikkontakt på kjøkken** (nedstrøms kabel i vegg). Tavle: B63 hoved · B20 kjøkken. Hvilket vern skal løse ved ideal selektivitet?

A) B20 kjøkken-gruppevern  
B) B63 hovedvern  
C) Hovedbryter isolasjon  
D) Måleren i inntak

**Riktig svar:** A

**Forklaring:** Feil på kurs → gruppevern. Tester **feilplassering**, ikke P1-definisjon av hovedvern.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/hoved-gruppe`

---

### Spørsmål V31 *(scenario)*

Enlinjeskjema: **kortslutning L–N på samleskinne** etter hovedvern B63, men **før** B20 kjøkken-gruppevern. Hvilket vern skal primært løse?

A) B20 kjøkken — nærmest uttak  
B) 30 mA RCD kjøkken  
C) Gruppevern med lavest In i tavlen  
D) Hovedvern B63 — feilen er foran gruppevernet

**Riktig svar:** D

**Forklaring:** Erstatter microbølgeovn/RCD-repetisjon (V23). Tester **enlinjeskjema og feilplassering** på hovedside vs kurs — L5-kjerne.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/hoved-gruppe`

---

### Spørsmål V32

Hva kreves av **hovedvern** ved kortslutning **i tavlen** (bryteevne)?

A) Icn dimensjonert for forventet kortslutningsstrøm Ik i tavle  
B) Ik min via Zs på hver enkeltkurs  
C) In = sum av alle Ib  
D) Hovedvern trenger ikke bryte kortslutning

**Riktig svar:** A

**Forklaring:** Icn = bryteevne (L5 v1.0.1). Zs/Ia gjelder rask utkobling på kurs — jording-modul. Ikke forveksle begrepene.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/hoved-gruppe`

---

### Spørsmål V33 *(scenario)*

Kortslutning på **samleskinne / hovedside** foran alle gruppevern. Hva er forventet utløsning?

A) Gruppevern B16 for stue — nærmest feilen  
B) Hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil  
C) Ingen vern — buss er beskyttet av nett  
D) Kun RCD 30 mA

**Riktig svar:** B

**Forklaring:** Tabell feilplassering fra teori. Gruppevern beskytter nedstrøms kurs — ikke hovedsiden.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/hoved-gruppe`

---

### Spørsmål V34 *(scenario)*

Underfordeling i næring: **Hoved → Underfordeling hovedvern → Gruppevern**. Kortslutning på maskinkurs. Hva gjelder?

A) Selektivitet trengs bare i bolig  
B) Kun ett vern i hele bygget er nok  
C) Underfordeling fjerner behov for gruppevern  
D) Selektivitet kreves på hvert nivå — gruppevern skal ta lokal feil

**Riktig svar:** D

**Forklaring:** Hierarki gjentas per nivå. Samme prinsipp som bolig — utvidet scenario.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/hoved-gruppe`

---

## L6 — Feil vernvalg — konsekvenser og eksamen

**Leksjon-ID:** `vern-selektivitet/vern-feil`

### Spørsmål V35 *(scenario)*

Montøren har montert **C25** på **2,5 mm²** (oppgitt **Iz = 21 A**). Belastning **Ib = 18 A**. Eier klager på **varm luft i tavlen**. Hva er hovedfeilen?

A) C-karakteristikk er alltid feil på bereder  
B) Ib = 18 A krever 4 mm² minimum  
C) In (25) > Iz (21) — kabel ubeskyttet; vern løser ikke ved 18 A overlast  
D) C25 er for lite — skulle vært C32

**Riktig svar:** C

**Forklaring:** Integrert scenario fra teori L6. In > Iz = klassisk eksamensfelle. B20/B16 ville oppfylt Iz ≥ In ≥ Ib — hovedpoeng er oversizing mot kabel.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-feil`

---

### Spørsmål V36 *(scenario)*

Ny **belysningskurs** (kun LED). Montøren velger **D20** «for ekstra sikkerhet». Hva er mest sannsynlig konsekvens ved kortslutning?

A) Raskere utløsning enn B20  
B) Treg kortslutningsutløsning — feil karakteristikk uten innrush-behov  
C) Nuisance tripping ved oppstart  
D) D20 er standard i norske boliger

**Riktig svar:** B

**Forklaring:** D uten behov = senere magnetisk utløsning (høy Im). «Større/sterkere vern» distraktor.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-feil`

---

### Spørsmål V37 *(scenario)*

Eksamensscenario med flere symptomer: «Sikringen løser hele tiden» på vaskemaskinkurs. Hva bør være **første steg** i sjekklisten?

A) Bytt til større vern umiddelbart  
B) Ignorer karakteristikk — kun In  
C) Anta at tripping alltid betyr for lite vern  
D) Avklar feiltype — overlast · kortslutning · jordfeil — før vern byttes

**Riktig svar:** D

**Forklaring:** L6 5-stegs sjekkliste: feiltype først. Tripping kan være jordfeil, ikke bare In for lavt. Symptom ≠ automatisk årsak.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-feil`

---

### Spørsmål V38

Hvilken påstand er en typisk **eksamensdistraktor** om vern?

A) Iz ≥ In ≥ Ib må oppfylles  
B) Lokal feil bør tas av gruppevern  
C) 30 mA og 300 mA har ulikt formål  
D) «Større vern er alltid tryggere»

**Riktig svar:** D

**Forklaring:** Topp 10-felle L6. A, B og C er korrekte påstander — D er distraktoren. Oversizing gir In > Iz og dårlig kabelbeskyttelse.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-feil`

---

### Spørsmål V39 *(scenario)*

Montøren verifiserer nytt anlegg etter **FEL § 12**. Han har testet RCD med testknapp, men **ikke** funksjonstest av vern/koordinering i praksis. Hva mangler?

A) Ingenting — testknapp er nok  
B) § 12 krever kun dokumentasjon uten måling  
C) Verifikasjon er valgfritt i bolig  
D) Vern skal prøves — funksjon, ikke bare visuell inspeksjon; måling der relevant

**Riktig svar:** D

**Forklaring:** § 12 verifikasjon — ikke § 9. Fokus på **vernfunksjon** — skiller seg fra jording-modulens manglende Zs/PE-måling.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-feil`

---

### Spørsmål V40 *(scenario)*

Fire montører diskuterer feilmontering. Hvilken påstand er **feil**?

A) B16 på motor med 8 × In start kan gi tripping — vurder C/D  
B) In > Iz på 2,5 mm² gir kabelrisiko  
C) 300 mA RCD på våtrom erstatter 30 mA personvern  
D) «Automatisk selektivitet» uten koordinering er upålitelig

**Riktig svar:** C

**Forklaring:** Integrert «hvilken er feil»-oppgave. 300 mA erstatter ikke 30 mA der personvern kreves.

**Kompetansemål:** K05

**Leksjon-ID:** `vern-selektivitet/vern-feil`

---

## Moduloppsummering

| Metrikk | Verdi |
|---------|-------|
| Totalt spørsmål | **40** |
| Scenario | **28 (70 %)** |
| Konsept | **12 (30 %)** |
| Kompetansemål | **K05 (100 %)** |
| Fasit A/B/C/D | **10 / 10 / 10 / 10** |

**Korreksjonslogg v1.0.1:** [QUIZ_REVIEW_VERN.md](./QUIZ_REVIEW_VERN.md) · Re-audit: [QUIZ_REVIEW_VERN_v2.md](./QUIZ_REVIEW_VERN_v2.md)

**Neste steg:** [QUIZ_EXPLANATIONS_VERN_V1.md](./QUIZ_EXPLANATIONS_VERN_V1.md) → seed
