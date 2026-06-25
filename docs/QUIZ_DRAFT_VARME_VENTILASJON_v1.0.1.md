# El-Teori — Quiz-utkast Varme og ventilasjon (Phase 2)

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Varme og ventilasjon Quiz Production  
**Status:** **KLAR FOR FORKLARINGER**  
**Kilde:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2 · [THEORY_VARME_VENTILASJON_CORRECTIONS.md](./THEORY_VARME_VENTILASJON_CORRECTIONS.md)  
**Review:** [QUIZ_REVIEW_VARME_VENTILASJON.md](./QUIZ_REVIEW_VARME_VENTILASJON.md) v1.0.0 → lukket i v1.0.1

**Endringer v1.0.1:** VV02 omskrevet (varmetap/komfort — ikke W vs kWh) · VV14 omskrevet (programmerbar termostat/natt senking — ikke termostat≠watt) · VV16 omskrevet (setpunkt oppnådd uten «lunkent gulv») · VV16 tagg K05 · VV17 tagg K08 (dokumentasjon funn) · L1/L5 dekningstabell oppdatert · fasit 5/5/5/5 uendret

**Omfang:** 6 leksjoner = **20 spørsmål** (kompakt modul — ikke standard 40-spørsmål sprint)

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 3 | `varmeprinsipper` |
| L2 | 5 | `elektrisk-oppvarming` |
| L3 | 3 | `ventilasjon-grunnlag` |
| L4 | 4 | `styring-og-regulering` |
| L5 | 3 | `feilsoking-varme-ventilasjon` |
| L6 | 2 | `eksamen-feil-varme` |

**Modul-ID:** `varme-ventilasjon`  
**Leksjon-ID:** `varme-ventilasjon/{lesson_slug}`

**Statistikk:** 20 situasjonsbaserte spørsmål (**100 %**) · **K05** = 10 · **K06** = 8 · **K08** = 2  
**Fasitfordeling:** A = 5 · B = 5 · C = 5 · D = 5

**Modulgrense:** Ingen VVS (m³/h, kanal, trykkfall) · ingen COP/SCOP/varmepumpe-beregning · ingen KNX/DALI/Modbus · ingen kWh/Ib-regning (`vekselstrom-effekt` / `installasjon`) · ingen multimeter-prosedyre (`maaling-feilsoking`). VVS, varmepumpe, KNX og regning brukes som **distraktorer** der modul avgjør riktig svar.

---

## Dekningstabell per leksjon

| Leksjon | Spørsmål | Kjerne tema dekket |
|---------|:--------:|-------------------|
| **L1** | VV01–VV03 | ledning/konveksjon/stråling · varmetap · unngå varme+tap (K06) |
| **L2** | VV04–VV08 | panelovn · varmekabel · gulvvarme · frostkabel · våtrom · modulgrense dimensjonering |
| **L3** | VV09–VV11 | avtrekk · tilluft/balansert · varmegjenvinning · inneklima (fukt) |
| **L4** | VV12–VV15 | gulvføler/romføler · termostat · natt senking · KNX-distraktor |
| **L5** | VV16–VV18 | gulvvarme feilsøk · RCD/isolasjon · avtrekksvifte |
| **L6** | VV19–VV20 | «hvilken påstand er feil» · integrert bad-scenario · modulgrense |

---

## Fordeling K05 / K06 / K08

| Leksjon | K05 | K06 | K08 | Sum |
|---------|:---:|:---:|:---:|:---:|
| L1 | 1 | 2 | 0 | 3 |
| L2 | 4 | 0 | 1 | 5 |
| L3 | 1 | 2 | 0 | 3 |
| L4 | 2 | 2 | 0 | 4 |
| L5 | 2 | 0 | 1 | 3 |
| L6 | 0 | 2 | 0 | 2 |
| **Sum** | **10** | **8** | **2** | **20** |

> VV16 **K05** (feilsøking) · VV17 **K08** (dokumenter funn før utbedring). L6 VV19/VV20 **K06**. K08: L2 VV08 · L5 VV17.

---

## L1 — Varmeprinsipper og energi i bygg

**Leksjon-ID:** `varme-ventilasjon/varmeprinsipper`

### Spørsmål VV01 *(scenario)*

Eier har **2000 W panelovn** i stue, men klager på **kalde vinduer** selv om ovnen går på full effekt. Montøren ser at ovnen står **sentralt i rommet**, langt fra vinduene. Hva er **mest riktig** forklaring?

A) **Konveksjon varmer luft i rommet**, men **varmetap ved vindu** kan gi kalde soner — **større ovn alene** løser ikke uten **plassering** og eventuelle **tilleggstiltak**  
B) Bytt til **varmepumpe** — COP 4,2 gir alltid bedre komfort ved vindu  
C) **2000 W = 2000 kWh per dag** — ovnen er for liten til rommet  
D) **Gulvvarme** er eneste riktige varmeform i stue — panelovn er ulovlig

**Riktig svar:** A

**Forklaring:** L1 **varmeoverføring + varmetap**. Panelovn = **konveksjon**. **kWh-regning** og **COP** er modulgrense. Fokus: **fysikk og plassering**, ikke større watt alene.

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/varmeprinsipper`

---

### Spørsmål VV02 *(scenario)*

Eier har **ytterdør stående åpen** en **vinterkveld** mens **2000 W panelovn** går på **full effekt**. Han klager på **kalde soner** og at «**varmen forsvinner ut**». Hva er riktig råd?

A) Bytt til **varmepumpe** — COP 4,2 gir bedre komfort i stue  
B) **Steng dør/vindu** og vurder **setpunkt og styring** — unngå **full varme samtidig som stort varmetap** (K06 prinsipp)  
C) Regn **kWh** for kvelden — da finner du riktig ovnstørrelse  
D) **Gulvvarme** er eneste komfortable løsning i stue

**Riktig svar:** B

**Forklaring:** L1 **varmetap + energiøkonomi** uten **W/kWh-regning**. **kWh/COP** er modulgrense (`vekselstrom-effekt`). Fokus: **komfort og fornuftig drift**, ikke enhetsforveksling.

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/varmeprinsipper`

---

### Spørsmål VV03 *(scenario)*

Kunde spør hvorfor **gulvvarme** føles annerledes enn **panelovn** i samme rom. Montøren skal forklare **varmeoverføring**. Hva er riktig?

A) Gulvvarme varmer **primært med stråling** som infrarød panelovn  
B) Begge bruker **kun konveksjon** — ingen forskjell  
C) **Gulvvarme overfører varme primært via ledning** gjennom gulv/såle; **panelovn** dominerer **konveksjon** i luft  
D) Varmepumpens **COP** avgjør om gulvet blir varmt

**Riktig svar:** C

**Forklaring:** Kjerne **L1 distraktor** på eksamen. **Ledning vs konveksjon** med felt-eksempler — **kjernestoff** for modulen.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/varmeprinsipper`

---

## L2 — Elektrisk oppvarming

**Leksjon-ID:** `varme-ventilasjon/elektrisk-oppvarming`

### Spørsmål VV04 *(scenario)*

Ved befaring ligger **2000 W panelovn** med **toppen 15 cm fra gardin** som nesten berører ovnen. Eier sier: «Den har gått slik i årevis.» Hva bør montøren prioritere?

A) Regn **Ib** — kanskje B10 er nok  
B) Bytt til **500 W** — da er avstanden ufarlig  
C) Anbefal **KNX-styring** for sikker drift  
D) **Øk avstand til brennbart** / flytt ovn eller gardin — **K05 brannsikkerhet** og produsentkrav

**Riktig svar:** D

**Forklaring:** **Panelovn + avstand** er høy eksamensverdi. **Ib/KNX** er distraktorer fra andre moduler.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/elektrisk-oppvarming`

---

### Spørsmål VV05 *(scenario)*

Lærlingen klipper **varmekabel** på gulv for å «passe lengden» og skjøter med **vanlig koblingsboks** uten produsentgodkjenning. Hva er riktig?

A) **Feil** — **skjøting/klipping** av varmekabel **kun etter produsent og NEK 400-7-712**  
B) OK hvis koblingsboksen er IP44  
C) OK hvis du **regner Ib på nytt** etter kortere kabel  
D) Gulvvarme trenger **ikke termostat** når kabelen er kort

**Riktig svar:** A

**Forklaring:** **Varmekabel** — klassisk K05-feil på prøve. **Ib-regning** er modulgrense.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/elektrisk-oppvarming`

---

### Spørsmål VV06 *(scenario)*

I **uoppvarmet kjeller** skal **varmekabel på vannrør** monteres. Eier vil bruke **samme romtermostat** som stuen. Hva er riktig?

A) Romtermostat i stue styrer **alle** varmekabler i huset  
B) **Egen frosttermostat** (rørtemp) — **frostbeskyttelse** er **ikke** romoppvarming  
C) Dette er **gulvvarme** — koble til gulvføler i gangen  
D) Dimensjoner **avtrekkskanal** for kjelleren først

**Riktig svar:** B

**Forklaring:** **Frostkabel ≠ gulvvarme** (L2). **Kanal/m³/h** = VVS-distraktor.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/elektrisk-oppvarming`

---

### Spørsmål VV07 *(scenario)*

**Nytt bad** skal ha **gulvvarme under flis**. Hva beskriver et **typisk korrekt system** montøren skal planlegge?

A) Varmekabel alene — termostat er valgfritt  
B) **Panelovn** under servant — enklere enn gulv  
C) **Varmekabel + termostat med gulvføler + egnet såle/isolasjon** (dimensjonering av kurs → annen modul)  
D) **DALI-gateway** styrer gulvtemp standard i våtrom

**Riktig svar:** C

**Forklaring:** **Gulvvarme-system** — høy eksamensverdi. **KNX/DALI** distraktor. **Ib/kabel** pekes bort.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/elektrisk-oppvarming`

---

### Spørsmål VV08 *(scenario)*

**Hytta:** **2000 W panelovn** i stue og **500 W gulvvarme** i bad skal dokumenteres etter jobb. Lærlingen starter med **«Tåler 10 A kurs 2500 W?»** Hva er riktig **prioritet for varme-ventilasjon-pensum**?

A) Full **Ib-beregning** — det er hovedoppgaven  
B) **COP** på varmepumpe før du ser anlegget  
C) **Dimensjon avtrekkskanal 125 mm** for hytta  
D) **Identifiser systemtype**, **termostat/føler** og **dokumenter effekt og type** — **dimensjonering** pekes til `installasjon` / `vekselstrom-effekt`

**Riktig svar:** D

**Forklaring:** **Modulgrense-eksempel** (L2/L6). Quiz i denne modulen: **system og K08** — **ikke** sum W → Ib.

**Kompetansemål:** K08

**Leksjon-ID:** `varme-ventilasjon/elektrisk-oppvarming`

---

## L3 — Ventilasjon — tilluft, avtrekk og inneklima

**Leksjon-ID:** `varme-ventilasjon/ventilasjon-grunnlag`

### Spørsmål VV09 *(scenario)*

**Bad** uten **mekanisk avtrekk** — eier har bare **lite vindu**. **Kondens** på speil og **mugg** i hjørne. Hva er montørens **mest relevante** elektriker-tiltak?

A) **Mekanisk avtrekk** (vifte) koblet riktig — **fukt ut**; **tilluft** via ventil/spalte  
B) Regn **luftmengde 120 m³/h** med tabell — det er elektrikerens jobb  
C) **Varmepumpe** med høy **COP** fjerner fukt uten avtrekk  
D) **Tilluft er unødvendig** når avtrekk er kraftig nok

**Riktig svar:** A

**Forklaring:** **Avtrekk + inneklima** (L3). **m³/h** og **COP** distraktorer. **Tilluft + avtrekk** — ikke avtrekk alene uten luftvei.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/ventilasjon-grunnlag`

---

### Spørsmål VV10 *(scenario)*

I **ny bolig** monteres **boligaggregat** med **varmegjenvinning**. VVS har planlagt kanaler. Hva beskriver **balansert ventilasjon** på pensum-nivå?

A) **Kun avtrekksvifte** på bad — resten ordner seg via sprekker  
B) **Tilluft og avtrekk koordinert** — elektriker kobler aggregat; **luftmengde** er VVS  
C) **KNX-bus** styrer all ventilasjon — standard i bolig  
D) Elektriker **dimensjonerer kanalnett** i **m³/h** etter TEK17-tabell

**Riktig svar:** B

**Forklaring:** **Balansert** = definisjon + rollefordeling. **KNX/m³/h** = modulgrense.

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/ventilasjon-grunnlag`

---

### Spørsmål VV11 *(scenario)*

Eier spør: «Er **varmegjenvinner** det samme som **varmepumpe** på taket?» Hva er riktig svar?

A) Ja — begge har **COP** som må regnes  
B) Ja — begge **kjører kuldekjøring** om vinteren  
C) **Nei — varmegjenvinner overfører varme fra avtrekksluft til tilluft** (prinsipp); **varmepumpe** er **annet system** — modulgrense på ELE3030  
D) Nei — varmegjenvinner **slår av** behov for oppvarming helt

**Riktig svar:** C

**Forklaring:** **Varmegjenvinning vs varmepumpe** — klassisk distraktor (L3/L6). **COP/%** testes ikke her.

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/ventilasjon-grunnlag`

---

## L4 — Styring, termostat og energiøkonomi

**Leksjon-ID:** `varme-ventilasjon/styring-og-regulering`

### Spørsmål VV12 *(scenario)*

**Gulvvarme bad** er koblet med **kun romtermostat i vegg** (ingen **gulvføler**). Eier klager: «**Gulvet blir for varmt**, men luften føles OK.» Hva er sannsynlig årsak?

A) Bytt til **høyere watt** kabel — mer effekt jevner ut  
B) **KNX-scene** «bad komfort» løser reguleringen  
C) Regn **kWh-besparelse** med lavere setpunkt — da blir gulvet kaldere  
D) **Gulvføler/begrensning mangler** — **romføler alene** er **ofte utilstrekkelig** for gulvvarme

**Riktig svar:** D

**Forklaring:** **Gulvføler vs romføler** — **høyeste eksamensverdi** i L4. **KNX/kWh** distraktorer.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/styring-og-regulering`

---

### Spørsmål VV13 *(scenario)*

**Hytta** står **tom** store deler av uken. Eier vil **senke strømregningen** uten å fryse innbo. Hvilket tiltak er **mest K06-relevant**?

A) **Programmerbar termostat** med **natt-/bortesenkning** (f.eks. 15 °C borte, 21 °C ved ankomst)  
B) Bytt **merke** på panelovn uten å endre innstillinger  
C) Installer **KNX/DALI** for hele hytta  
D) **Høyere setpunkt** om vinteren — jevnere temperatur sparer alltid energi

**Riktig svar:** A

**Forklaring:** **Energiøkonomi via styring** — K06-kjerne. **KNX** distraktor. **kWh-regning** unngås.

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/styring-og-regulering`

---

### Spørsmål VV14 *(scenario)*

**Bolig — stue:** **Gammel termostat uten klokke** holder **22 °C hele døgnet**. Eieren våkner ofte **for varmt om natten** og vil **spare** uten å fryse om morgenen. Hva bør montøren anbefale?

A) Bytt til **lavere watt** panelovn — da brukes mindre strøm automatisk  
B) **Programmerbar termostat med natt senking** (lavere setpunkt når husstanden sover)  
C) Regn **kWh** for ukeforbruk og sammenlign ovnmerker  
D) **KNX/DALI** er eneste løsning for temperaturstyring i bolig

**Riktig svar:** B

**Forklaring:** L4 **K06 via styring** — skilt fra **VV02** (varmetap/atferd) og **VV13** (hytte **bortemodus**). **kWh-regning** og **KNX** er modulgrense. **Ikke** «termostat = lavere watt».

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/styring-og-regulering`

---

### Spørsmål VV15 *(scenario)*

Eksamensspørsmål-stil: «**KNX-termostat er standard** i norsk hytte — enkel termostat er utdatert.» Hva er riktig?

A) Ja — **KNX** er **påkrevd** i TEK17 for bolig  
B) Ja — **DALI** styrer **gulvvarme** som standard  
C) **Nei — enkel termostat og viftebryter er normalt pensum**; **KNX/DALI** er **modulgrense**  
D) Montør må **alltid** programmere **bus** for panelovn

**Riktig svar:** C

**Forklaring:** **KNX/DALI distraktor** (L4/L6). Matcher pipeline for andre Phase 2-moduler.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/styring-og-regulering`

---

## L5 — Feilsøking i varme- og ventilasjonsinstallasjoner

**Leksjon-ID:** `varme-ventilasjon/feilsoking-varme-ventilasjon`

### Spørsmål VV16 *(scenario)*

Eier ringer: «**Gulvvarme virker ikke.**» Montøren leser termostat: **setpunkt 20 °C**, **romtemperatur (romføler) 22 °C** — **ingen call for varme**. Første vurdering?

A) **Kabelbrudd** — bestill nytt gulv med en gang  
B) **Ib for liten** — regn dimensjonering på nytt  
C) **Varmepumpe defekt** — henvis til VVS  
D) **Termostat har oppnådd setpunkt** — **normal regulering**; sjekk **tidsprogram/føler** før utskifting av kabel

**Riktig svar:** D

**Forklaring:** **L5 scenario** (teori P1-10). **Romtemp over setpunkt** → ingen behov for tilført varme. **Systematisk feilsøking** før kostbar utskifting — **K05**.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/feilsoking-varme-ventilasjon`

---

### Spørsmål VV17 *(scenario)*

**Gulvvarme bad** — **jordfeilbryter** løser ut når gulvvarmen **slås på**. Forrige montør foreslår «**bytt til 30 mA** — da tripper den ikke». Montøren skal **stoppe**, **dokumentere symptomet** og vurdere **isolasjonsfeil** (måling → `maaling-feilsoking`). Hva er riktig?

A) **Stopp arbeid** — **dokumenter funn** og mistenkt **isolasjonsfeil** i kabel/fukt; **mål isolasjon** etter prosedyre — **ikke** «bytt RCD» alene  
B) Bytt RCD til **300 mA** — da er problemet borte  
C) Regn **cos φ** på varmekabel — feil effektfaktor  
D) **Dimensjon avtrekkskanal** — fukt kommer fra dårlig ventilasjon

**Riktig svar:** A

**Forklaring:** **RCD + gulvvarme** — symptom→årsak + **K08 dokumentasjon** før utbedring. **Måleprosedyre** deferred; **VVS-dim** distraktor.

**Kompetansemål:** K08

**Leksjon-ID:** `varme-ventilasjon/feilsoking-varme-ventilasjon`

---

### Spørsmål VV18 *(scenario)*

**Bad-vifte** er **helt stille**. Eier sier det **ikke trengs luftskifte** — «jeg vasker sjelden.» Montøren skal feilsøke **elektrisk**. Første steg?

A) Mål **m³/h** med anemometer — elektriker-standard  
B) **Sjekk sikring, bryter og spenning** til motor — **systematisk** før du bytter vifte  
C) **COP** på ventilasjonsaggregat må være feil  
D) **KNX-gateway** må resettes

**Riktig svar:** B

**Forklaring:** L5 **symptom → spenning → styring**. **m³/h/COP/KNX** distraktorer. **Måledybde** → annen modul.

**Kompetansemål:** K05

**Leksjon-ID:** `varme-ventilasjon/feilsoking-varme-ventilasjon`

---

## L6 — Typiske eksamensoppgaver og feil

**Leksjon-ID:** `varme-ventilasjon/eksamen-feil-varme`

### Spørsmål VV19 *(scenario)*

**Hvilken påstand er feil?**

A) **Varmegjenvinning** kan redusere varmetap via **avtrekksluft**  
B) **Gulvvarme** i bad krever i **typisk løsning** **termostat med gulvføler**  
C) **Elektriker dimensjonerer alltid luftmengde i m³/h** for **boligaggregat**  
D) **Balansert ventilasjon** har **både tilluft og avtrekk**

**Riktig svar:** C

**Forklaring:** Klassisk **L6 «feil påstand»** — **m³/h = VVS**. A, B, D er riktige prinsipper.

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/eksamen-feil-varme`

---

### Spørsmål VV20 *(scenario)*

**Nytt bad:** **800 W gulvvarme**, **avtrekksvifte**, **termostat med gulvføler**. Eier vil ha **lavt forbruk** og **godt inneklima**. Hvilket svar er **best K06-tiltak** (uten regning)?

A) **KNX-programmering** er påkrevd  
B) **Regn kanal 160 mm** og trykkfall  
C) **Varmepumpe COP 3,5** før panelovn  
D) **Tidsprogram på gulvvarme** + **avtrekksvifte ved behov/fukt** — ikke **max drift 24/7**

**Riktig svar:** D

**Forklaring:** **Integrert scenario** (L6). **KNX/kanal/COP** distraktorer. **Dokumentasjon** (K08) noteres ved utførelse — utenfor MCQ-fasit her.

**Kompetansemål:** K06

**Leksjon-ID:** `varme-ventilasjon/eksamen-feil-varme`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål | **20** (VV01–VV20) |
| Scenario | **20 / 20 (100 %)** |
| Fasit A/B/C/D | **5 / 5 / 5 / 5** |
| K05 / K06 / K08 | **10 / 8 / 2** |
| Modulgrense-distraktorer | VVS · COP · KNX/DALI · kWh/Ib · m³/h |
| Status | **KLAR FOR FORKLARINGER** |

**Neste steg:** QUIZ_EXPLANATIONS → mikroleksjoner → seed (`phase2_varme_ventilasjon_*.sql`)

---

## Referanser

- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2
- [THEORY_VARME_VENTILASJON_CORRECTIONS.md](./THEORY_VARME_VENTILASJON_CORRECTIONS.md)
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) — T15: 20 spørsmål MVP-2
- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) — T15
- [QUIZ_DRAFT_BELYSNING_v1.0.1.md](./QUIZ_DRAFT_BELYSNING_v1.0.1.md) — formatmal
- [QUIZ_REVIEW_VARME_VENTILASJON_v2.md](./QUIZ_REVIEW_VARME_VENTILASJON_v2.md) v1.0.1 re-audit
