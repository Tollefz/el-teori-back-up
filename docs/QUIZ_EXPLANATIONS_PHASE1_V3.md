# El-Teori — Quiz-forklaringer Phase 1 v3 (Sprint G)

**Versjon:** 3.0.0  
**Dato:** 2026-06-14  
**Sprint:** G — Pedagogical Upgrade  
**Kilde:** [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) (100 spørsmål, ingen nye)  
**Standard:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)  
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) (Sprint D)  

---

## Om v3 — lære å bestå, ikke bare vite fasit

Sprint G oppgraderer Sprint D-mikroleksjonene pedagogisk. Samme 8 seksjoner, samme 100 spørsmål — men forklaringene er skrevet for å hjelpe kandidaten **forstå hvorfor det betyr noe**, **hvordan det brukes i praksis**, og **hva som skjer hvis du tar feil**.

Endringer fra v2:

- Enklere, mer naturlig språk
- Tydeligere «hvorfor bør du bry deg»-perspektiv
- Konkrete eksempler fra bolig, sikringsskap, komfyrkurs, jordfeil, måling og feilsøking
- Konsekvenser av feil forståelse
- ⚠️ merket eksamensfelle-seksjon
- Handlingsorienterte huskeregler («Hvis du…»)

**Merk:** Alternativer kan stokkes i appen. Bruk **alternativtekst** som primærnøkkel.

---
### Spørsmål 1

**Spørsmål:** Hva er enheten for elektrisk spenning?

**Alternativer:**
- **A)** Volt (V)
- **B)** Ampere (A)
- **C)** Ohm (Ω)
- **D)** Watt (W)

#### 1. Riktig svar

**A) Volt (V)**

#### 2. Hvorfor riktig svar er riktig

Volt (V) er SI-enheten for elektrisk spenning, og det er det første du må ha rett på eksamen — og i praksis. Spenning er den «drivkraften» som presser strøm gjennom ledere og laster. Uten riktig enhetsbegrep kan du ikke lese målinger, tolke utstyrsmerkinger eller dimensjonere en kurs riktig. Alle spenningsprøvere, multimetre og tavlemerkinger bruker volt.

#### 3. Hva konseptet betyr

Spenning forteller hvor mye energi som driver ladningene mellom to punkter i kretsen. Symbol: U, enhet: volt (V). Dette er én av fire grunnstørrelser montøren bruker daglig — spenning (V), strøm (A), motstand (Ω) og effekt (W). Forstår du disse fire og enhetene deres, har du grunnlaget for alt videre arbeid med dimensjonering og feilsøking.

#### 4. Praktisk eksempel fra elektrikerfaget

Når montøren feilsøker en stikkontakt i stua, holder han spenningsprøveren mellom fase (L) og nøytral (N) og leser av 230 V. Det er volt. Hadde kontakten vært død, ville prøveren vist 0 V. Feiltolker montøren enheten og tror det er ampere, kan han velge feil vern eller kabel til kursen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Mange velger ampere fordi de kobler «elektrisitet» direkte til strøm, eller watt fordi det står på apparater. Spørsmålet spør om enheten for spenning — da er volt det eneste riktige svaret. Ampere, ohm og watt er enheter for helt andre størrelser.

#### 6. Hvorfor de andre svarene er feil

- **B) Ampere (A)** — Ampere (A) er enheten for strøm — altså hvor mye som flyter. En B16-sikring angir 16 A strøm, ikke 16 volt spenning. Forveksler du disse to, kan du dimensjonere kurs helt feil.
- **C) Ohm (Ω)** — Ohm (Ω) er enheten for motstand — hvor vanskelig det er for strøm å flyte gjennom en leder. Motstand begrenser strøm ved gitt spenning, men er en helt annen størrelse enn spenning.
- **D) Watt (W)** — Watt (W) er enheten for effekt — hvor mye energi som omsettes per sekund. Effekt beregnes som P = U × I, men er ikke det samme som spenning og har sin helt egen enhet.

#### 7. Huskeregel

Hvis du ser enheten volt (V) i en oppgave, handler det alltid om spenning (U). Ampere = strøm, ohm = motstand, watt = effekt.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser` — Elektriske størrelser og enheter
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § elektriske-storrelser
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 1

---

### Spørsmål 2

**Spørsmål:** Hvilken spenning er normal fase–nøytral i norske boliganlegg?

**Alternativer:**
- **A)** 230 V
- **B)** 400 V
- **C)** 110 V
- **D)** 24 V

#### 1. Riktig svar

**A) 230 V**

#### 2. Hvorfor riktig svar er riktig

I norske boliger er spenningen mellom faseleder (L) og nøytral (N) 230 V vekselstrøm. Dette er det du møter hver eneste dag — alle stikkontakter, belysningskurser og vanlige apparater er dimensjonert for 230 V L–N. Kjenner du ikke dette grunntallet, risikerer du å velge feil utstyr eller misforstå målinger i en boliginstallasjon.

#### 3. Hva konseptet betyr

Norsk lavspenningsnett leverer 230 V AC mellom fase og nøytral, og 400 V AC mellom to faser. Begge spenningsnivåene er i bruk i bolig: 230 V til stikkontakter og belysning, 400 V til trefase-kurs som komfyr og varmepumpe. Montøren må holde disse to fra hverandre for å velge riktig utstyr og lese målinger korrekt.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bytter en stikkontakt på kjøkken og forventer 230 V mellom L og N — og det stemmer. Skal han jobbe på komfyrkursen, kan han derimot måle 400 V mellom to faser (L1–L2). Forveksler han de to spenningsnivåene, risikerer han å koble til feil utstyr — med overbelastning eller sikringsutløsning som resultat.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** 400 V er fristende fordi det også er en norsk nettspenning — men 400 V gjelder mellom to faser, ikke fase–nøytral. Spørsmålet spør spesifikt om fase–nøytral i bolig, og da er 230 V det eneste riktige.

#### 6. Hvorfor de andre svarene er feil

- **B) 400 V** — 400 V er spenningen mellom to faser (L1–L2), og gjelder for eksempel komfyrkurs og trefasemotorer. Det er ikke standard fase–nøytral-spenning i bolig.
- **C) 110 V** — 110 V er standard nettspenning i USA og Japan. Norge har harmonisert med Europa og bruker 230 V som fasenøytral-spenning.
- **D) 24 V** — 24 V er en typisk styrespenning eller SELV-krets — for eksempel dørklokke eller termostat. Det er ikke spenningen du finner på vanlige boligkurser.

#### 7. Huskeregel

Hvis du måler mellom L og N i en norsk bolig, skal du alltid få 230 V. Mellom to faser er det 400 V. Spørsmålet sier fase–nøytral, så svaret er 230 V.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser` — Elektriske størrelser og enheter
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § elektriske-storrelser
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 2

---

### Spørsmål 3

**Spørsmål:** Hva måles i ampere (A)?

**Alternativer:**
- **A)** Strøm
- **B)** Spenning
- **C)** Motstand
- **D)** Effekt

#### 1. Riktig svar

**A) Strøm**

#### 2. Hvorfor riktig svar er riktig

Strøm (I) er den størrelsen vi måler i ampere (A), og det er ampere-verdien som avgjør om en sikring løser ut, om en kabel blir varm, eller om et anlegg er riktig dimensjonert. Kjenner du ikke til at strøm = ampere, kan du ikke forstå hva en B16-automat gjør eller bruke en strømtang riktig ved feilsøking.

#### 3. Hva konseptet betyr

Elektrisk strøm beskriver hvor mange ladninger som passerer et punkt i kretsen per sekund. Symbol: I, enhet: ampere (A). Det er strømmen som skaper varme i ledere, utløser vern ved overlast og gir elektrisk sjokk. Strøm henger nøye sammen med spenning og motstand via Ohms lov: I = U/R.

#### 4. Praktisk eksempel fra elektrikerfaget

En belysningskurs sikret med B10-automat tåler maksimalt 10 A. Montøren henger strømtangen rundt faseleder på komfyrkursen og leser av 16 A — da vet han at lasten er innenfor grensen for en B16-automat. Feiltolker han ampere som volt, kan han dimensjonere kursen feil og risikere overbelastning av kabelen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Strøm og spenning forveksles fordi begge «handler om elektrisitet». Spørsmålet nevner ampere eksplisitt — da er svaret strøm. Spenning måles i volt, motstand i ohm og effekt i watt.

#### 6. Hvorfor de andre svarene er feil

- **B) Spenning** — Spenning måles i volt (V) og beskriver «trykket» som driver strøm gjennom kretsen — ikke selve mengden ladning som flyter per sekund.
- **C) Motstand** — Motstand måles i ohm (Ω) og sier noe om hvor vanskelig det er for strøm å passere gjennom en leder eller last. Det er ikke det samme som strøm.
- **D) Effekt** — Effekt måles i watt (W) og er produktet av spenning og strøm (P = U × I). Det er en avledet størrelse, ikke grunnenheten for strøm.

#### 7. Huskeregel

Hvis du ser ampere (A) i en oppgave, handler det alltid om strøm (I). Husk: sikringer og strømtang opererer i ampere.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser` — Elektriske størrelser og enheter
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § elektriske-storrelser
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 3

---

### Spørsmål 4

**Spørsmål:** Hvilken type strøm leverer det norske fordelingsnettet?

**Alternativer:**
- **A)** Vekselstrøm (AC)
- **B)** Likestrøm (DC)
- **C)** Pulsstrøm
- **D)** Ingen av delene

#### 1. Riktig svar

**A) Vekselstrøm (AC)**

#### 2. Hvorfor riktig svar er riktig

Det norske fordelingsnettet leverer vekselstrøm (AC) med frekvens 50 Hz til alle boliger og næringsbygg. Dette er viktig å vite fordi all dimensjonering av installasjoner, valg av utstyr og forståelse av transformatorer bygger på at nettet er AC. Likestrøm finnes i batterier og elektronikk, men kommer ikke fra stikkontakten i veggen.

#### 3. Hva konseptet betyr

Vekselstrøm (AC) skifter retning 50 ganger per sekund i Norge. Det er denne frekvensen som gjør det mulig å transformere spenningen opp og ned effektivt i distribusjonsnettet. Likestrøm (DC) flyter konstant i én retning og brukes i batterier, solcelleanlegg og elektronikk — men ikke direkte fra nettet til stikkontakten.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren setter multimeteret i AC-modus og måler 230 V på stikkontakten — AC er riktig innstilling fordi nettet leverer vekselstrøm. Solcelleanlegget på taket produserer DC, men en inverter konverterer det til AC før strømmen kan brukes i boligen eller mates inn på nettet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Mange velger likestrøm (DC) fordi batterier, elbiler og ladetilkoblinger er synlige i hverdagen. Men spørsmålet handler om det norske fordelingsnettet — og det leverer alltid vekselstrøm (AC) til lavspenningsinstallasjoner.

#### 6. Hvorfor de andre svarene er feil

- **B) Likestrøm (DC)** — Likestrøm (DC) brukes i batterier, solcellepaneler og etter likeretting i elektronikk — men ikke i selve fordelingsnettet som leverer strøm til boligen.
- **C) Pulsstrøm** — Pulsstrøm er ikke en standard strømform i norsk fordelingsnett. Nettet leverer sinusformet vekselstrøm, ikke pulser.
- **D) Ingen av delene** — Nettet leverer definitivt elektrisk energi — alternativet «ingen av delene» er faktisk feil og finnes ikke i virkeligheten.

#### 7. Huskeregel

Hvis du kobler noe til en vanlig stikkontakt i Norge, er det alltid AC 230 V 50 Hz. DC finner du i batterier og etter omforming — ikke direkte fra nettet.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser` — Elektriske størrelser og enheter
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § elektriske-storrelser
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 4

---

### Spørsmål 5

**Spørsmål:** Ohms lov er:

**Alternativer:**
- **A)** U = I × R
- **B)** P = U × I
- **C)** R = P × I
- **D)** I = P × R

#### 1. Riktig svar

**A) U = I × R**

#### 2. Hvorfor riktig svar er riktig

Ohms lov — U = I × R — er den viktigste formelen i elektrofaget. Den beskriver sammenhengen mellom spenning, strøm og motstand, og du trenger den til dimensjonering, beregning og feilsøking. På eksamen dukker den opp i mange former, og du må kjenne den opprinnelige formelen for å avlede de andre. Vet du at U = I × R, kan du alltid finne den ukjente størrelsen.

#### 3. Hva konseptet betyr

Ohms lov sier at spenningen (U) over en motstand er lik strømmen (I) gjennom den multiplisert med motstanden (R). Formelen kan omformes til I = U/R for å finne strøm, og R = U/I for å finne motstand. Loven gjelder for resistive laster — altså varmeelementer, glødepærer og resistorer — i likestrøm og resistiv vekselstrøm.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren feilsøker en varmeovn med R = 23 Ω som er tilkoblet 230 V. Han bruker I = U/R = 230/23 = 10 A for å sjekke om B10-automaten er passende for lasten. Hadde han brukt feil formel, ville han kommet frem til feil strøm og kanskje valgt et vern som enten løser ut unødvendig eller ikke beskytter kabelen godt nok.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** P = U × I er effektformelen — den forveksles ofte med Ohms lov på eksamen. Ohms lov handler bare om spenning (U), strøm (I) og motstand (R) — ikke effekt (P). Ser du R i formelen, er det Ohms lov. Ser du P, er det effektformelen.

#### 6. Hvorfor de andre svarene er feil

- **B) P = U × I** — P = U × I er effektformelen som gir deg effekten i watt — ikke forholdet mellom spenning, strøm og motstand som Ohms lov beskriver.
- **C) R = P × I** — R = P × I er dimensjonsmessig feil. Motstand beregnes alltid med R = U/I, ikke ved å multiplisere effekt med strøm.
- **D) I = P × R** — I = P × R er feil. Strøm fra Ohms lov er I = U/R, og strøm fra effektformelen er I = P/U — ikke produktet av effekt og motstand.

#### 7. Huskeregel

Ohms lov: U = I × R. Husk trekanten: dekk over den du vil finne. Dekker du U, ser du I × R. Dekker du I, ser du U/R.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov` — Ohms lov
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § ohms-lov
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 5

---

### Spørsmål 6

**Spørsmål:** En last har R = 23 Ω og U = 230 V. Hva er strømmen?

**Alternativer:**
- **A)** 10 A
- **B)** 5 A
- **C)** 23 A
- **D)** 230 A

#### 1. Riktig svar

**A) 10 A**

#### 2. Hvorfor riktig svar er riktig

Med Ohms lov I = U/R deler vi spenningen på motstanden: 230 V ÷ 23 Ω = 10 A. Dette er en typisk regnoppgave på eksamen med norske verdier som du vil møte i hverdagen — en varmeovn eller et varmeelement med rundt 23 Ω tilkoblet 230 V trekker nøyaktig 10 A. Regner du feil, kan du velge feil automat og risikere overbelastning av kabel.

#### 3. Hva konseptet betyr

Strømberegning med Ohms lov krever at du kjenner to av tre størrelser. Her er U = 230 V og R = 23 Ω. Strømmen blir spenningen delt på motstanden: I = U/R. Husk at resultatet alltid skal oppgis i ampere, og kontroller at svaret er logisk — en last på 23 Ω ved 230 V skal ikke gi hundrevis av ampere.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren sjekker en varmeovn på 230 V med 23 Ω motstand. Han beregner I = 230/23 = 10 A og ser at en B10- eller B13-automat er riktig. Kabelvalg 1,5 mm² tåler 10 A, men hvis strømmen hadde vært feil beregnet til 23 A, ville han valgt for tynn kabel og skapt brannfare over tid.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Den vanligste feilen er å lese av motstandsverdien (23) som strøm uten å regne — da svarer man 23 A. En annen vanlig feil er å multiplisere i stedet for å dele. Husk: I = U/R betyr spenning delt på motstand, ikke omvendt.

#### 6. Hvorfor de andre svarene er feil

- **B) 5 A** — 5 A er en regnefeil — den oppstår gjerne ved å dele på feil tall (46 i stedet for 23) eller gjøre en annen feil i regnestykket. Sjekk alltid: 230 ÷ 23 = 10, ikke 5.
- **C) 23 A** — 23 A er den klassiske eksamensfellen: kandidaten tar motstandsverdien direkte som strøm uten å bruke formelen I = U/R. Det er samme tall, men en helt feil fremgangsmåte.
- **D) 230 A** — 230 A ville kreve en motstand nær 1 Ω — det tilsvarer nesten kortslutning. En normal varmelast på 23 Ω gir aldri hundrevis av ampere ved 230 V.

#### 7. Huskeregel

Hvis du kjenner spenning og motstand, er strømmen alltid U ÷ R. I = 230 ÷ 23 = 10 A. Del, ikke multipliser.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov` — Ohms lov
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § ohms-lov
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 6

---

### Spørsmål 7

**Spørsmål:** Hva skjer med strømmen hvis motstanden reduseres og spenningen er uendret?

**Alternativer:**
- **A)** Strømmen øker
- **B)** Strømmen reduseres
- **C)** Strømmen er uendret
- **D)** Strømmen blir null

#### 1. Riktig svar

**A) Strømmen øker**

#### 2. Hvorfor riktig svar er riktig

Når motstanden senkes og spenningen er den samme, øker strømmen — fordi motstanden er i nevneren i formelen I = U/R. Jo lavere nevner, jo høyere resultat. Dette forklarer hvorfor kortslutning — der motstanden er nær null — gir ekstrem strøm som løser ut automaten. Forstår du ikke dette, kan du misforstå hvorfor vern utløser og hva som er farlig.

#### 3. Hva konseptet betyr

Forholdet mellom strøm og motstand er omvendt proporsjonalt når spenningen er konstant: halverer du motstanden, dobler du strømmen. Dette er kjernen i å forstå kortslutning, overlast og inrush-strøm ved oppstart av motorer. Montøren bruker dette prinsippet daglig — enten bevisst eller intuitivt — ved dimensjonering av vern og kabel.

#### 4. Praktisk eksempel fra elektrikerfaget

En elektrisk varmeovn med 23 Ω trekker 10 A ved 230 V. Oppstår en kortslutning i kabelen slik at motstanden blir nær 0 Ω, kan strømmen bli hundrevis av ampere — og automaten utløser på millisekunder for å hindre brann. Det er nettopp fordi lav motstand gir høy strøm at vern er nødvendig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Mange svarer at strømmen reduseres når motstanden synker, fordi de tenker at motstand «begrenser» noe. Men i Ohms lov er motstanden i nevneren — lavere R gir høyere I når U er konstant. Det er det motsatte av hva intuitiv tenkning tilsier.

#### 6. Hvorfor de andre svarene er feil

- **B) Strømmen reduseres** — Strømmen reduseres bare hvis motstanden øker eller spenningen synker. Senker du motstanden med uendret spenning, øker strømmen — ikke motsatt.
- **C) Strømmen er uendret** — Strømmen endres alltid når motstanden endres ved konstant spenning. Uendret strøm ville bare skje om motstanden og spenningen begge ble stående uforandret.
- **D) Strømmen blir null** — Null strøm oppstår ved åpen krets — der motstanden er uendelig stor. Lavere motstand gir det stikk motsatte: høyere strøm.

#### 7. Huskeregel

Hvis spenningen er fast og motstanden går ned, går strømmen opp. I = U/R — lavere nevner betyr alltid høyere resultat.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov` — Ohms lov
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § ohms-lov
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 7

---

### Spørsmål 8

**Spørsmål:** Kortslutning innebærer typisk:

**Alternativer:**
- **A)** Svært lav motstand og høy strøm
- **B)** Høy motstand og lav strøm
- **C)** Ingen strøm
- **D)** Konstant effekt

#### 1. Riktig svar

**A) Svært lav motstand og høy strøm**

#### 2. Hvorfor riktig svar er riktig

Kortslutning oppstår når fase og nøytral (eller fase og jord) kobles direkte med svært lav eller ingen motstand. Da gir I = U/R en ekstrem strøm som kan bli hundrevis eller tusenvis av ampere. Det er nettopp denne farlige situasjonen vernene i sikringsskapet er laget for å stoppe — raskt og sikkert. Forstår du ikke kortslutning, forstår du heller ikke hvorfor vern er kritisk.

#### 3. Hva konseptet betyr

Ved kortslutning er strømveiens motstand nær null, og strømbegrensningen kommer nesten bare fra kabelens og nettets egne motstand (impedans). Resultatet er farlig høy strøm på svært kort tid — nok til å smelte ledere, antenne brann eller skape lysbue. Automatvern med magnetisk utløser reagerer på millisekunder for å bryte strømmen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren borer gjennom en kabel i veggen og treffer både fase og jord — kortslutning. B16-automaten i sikringsskapet utløser umiddelbart og bryter strømmen. Uten automaten ville kabelen blitt glødende varm og brannfarlig. Etter utløsning inspiserer montøren kabelen, bytter den skadet delen og tester at alt er i orden.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Noen svarer «høy motstand og lav strøm» fordi de tror kortslutning «stopper» noe. Det er det stikk motsatte: kortslutning fjerner nesten all motstand og gir maksimal strøm — det er akkurat det som gjør det farlig.

#### 6. Hvorfor de andre svarene er feil

- **B) Høy motstand og lav strøm** — Høy motstand og lav strøm beskriver en normal last eller en nesten-åpen krets — det er det stikk motsatte av en kortslutning.
- **C) Ingen strøm** — Null strøm oppstår ved brudd i kretsen, ikke kortslutning. Kortslutning gir maksimal strøm, ikke null.
- **D) Konstant effekt** — Konstant effekt er ikke noen definisjon av kortslutning. Ved kortslutning kan den øyeblikkelige effekten bli enorm, men vernet bryter raskt slik at det ikke varer.

#### 7. Huskeregel

Kortslutning = nær null motstand = farlig høy strøm. Vernet i sikringsskapet er der for å stoppe nettopp dette.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov` — Ohms lov
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § ohms-lov
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 8

---

### Spørsmål 9

**Spørsmål:** Hva er grunnformelen for effekt ved resistiv belastning?

**Alternativer:**
- **A)** P = U × I
- **B)** P = U / I
- **C)** P = R × I
- **D)** P = U² × R

#### 1. Riktig svar

**A) P = U × I**

#### 2. Hvorfor riktig svar er riktig

Grunnformelen for effekt er P = U × I — spenning ganger strøm. Dette er formelen du bruker daglig for å beregne last på kurser, dimensjonere vern og sjekke om kabelen tåler forbruket. Er du usikker på effektformelen, kan du feilberegne kurser i boliginstallasjoner og ende opp med overlast eller unødvendig store sikringer.

#### 3. Hva konseptet betyr

Effekt (P) forteller deg hvor mye energi som omsettes per sekund, og enheten er watt (W). Grunnformelen P = U × I gjelder for resistive laster som varmeovner og varmtvannsberedere. Det finnes også P = I²R og P = U²/R, som er nyttige når du kjenner enten strøm og motstand, eller spenning og motstand — men grunnformelen er alltid P = U × I.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal dimensjonere kurs til varmekabler i badet. Varmekablene er merket 2000 W. Han bruker I = P/U = 2000/230 ≈ 8,7 A og velger B10-automat med kabel 1,5 mm². Hadde han brukt feil formel og kommet frem til feil strøm, kunne han ha valgt for liten kabel — og risikert overoppheting i veggen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** P = U/I forveksles av og til med P = U × I fordi det er lett å blande divisjon og multiplikasjon. Husk at effekt øker når spenning eller strøm øker — så det gir mening å multiplisere, ikke dividere. P = U × I er grunnformelen.

#### 6. Hvorfor de andre svarene er feil

- **B) P = U / I** — P = U/I er dimensjonsmessig feil og gir en meningsløs størrelse. Effekt er alltid produktet av spenning og strøm — ikke den ene delt på den andre.
- **C) P = R × I** — P = R × I er feil. Den riktige formelen med motstand er P = I²R, der strøm er kvadrert — ikke P = R × I.
- **D) P = U² × R** — P = U² × R er feil. Den riktige formelen med spenning og motstand er P = U²/R — motstanden skal stå i nevneren, ikke multipliseres.

#### 7. Huskeregel

Hvis du vet spenning og strøm, bruker du P = U × I for å finne effekten. 230 V × 10 A = 2300 W. Multiplikasjon, ikke divisjon.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi` — Effekt og energi
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § effekt-energi
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 9

---

### Spørsmål 10

**Spørsmål:** 2000 W i 2 timer gir energiforbruk på:

**Alternativer:**
- **A)** 4 kWh
- **B)** 2 kWh
- **C)** 4000 kWh
- **D)** 1 kWh

#### 1. Riktig svar

**A) 4 kWh**

#### 2. Hvorfor riktig svar er riktig

Energiforbruk beregnes med E = P × t — effekt ganger tid. 2000 W er det samme som 2 kW. Over 2 timer gir det 2 kW × 2 t = 4 kWh. Det er denne enheten som vises på strømmåleren og strømregningen, og kandidaten må kunne denne omregningen for å hjelpe kunder og sjekke anleggsbelastning over tid.

#### 3. Hva konseptet betyr

Effekt (W) sier noe om hvor raskt energi omsettes akkurat nå. Energi (kWh) sier noe om totalt forbruk over tid. Sammenhengen er E = P × t, der P er i kilowatt og t er i timer for å få kilowattime. Det er viktig å konvertere watt til kilowatt (dele på 1000) før du ganger med timer.

#### 4. Praktisk eksempel fra elektrikerfaget

En varmtvannsbereder på 2000 W varmer opp tanken i 2 timer. Forbruket blir 2 kW × 2 t = 4 kWh. Montøren bruker dette til å anslå daglig strømforbruk for kunde og dimensjonere om kursen kan tåle planlagt bruk uten overlast eller unødvendig store sikringer.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Den vanligste feilen er å glemme å konvertere watt til kilowatt og svare 2 kWh (2000 W × 1 t feil beregnet) eller 4000 kWh (2000 × 2 uten konvertering). Husk: 2000 W = 2 kW, og 2 kW × 2 t = 4 kWh.

#### 6. Hvorfor de andre svarene er feil

- **B) 2 kWh** — 2 kWh tilsvarer 2 kW i bare én time. Her er driftstiden 2 timer, så energien dobles til 4 kWh.
- **C) 4000 kWh** — 4000 kWh er resultatet når man multipliserer 2000 W med 2 timer uten å dele på 1000 for å konvertere til kilowatt. Det er en vanlig enhetsfeil.
- **D) 1 kWh** — 1 kWh er halvparten av riktig svar. Det kunne vært riktig hvis lasten var 0,5 kW eller driftstiden bare 30 minutter — ikke 2 kW i 2 timer.

#### 7. Huskeregel

Hvis du skal beregne energiforbruk: konverter watt til kilowatt (÷1000), gang deretter med timer. 2000 W = 2 kW × 2 t = 4 kWh.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi` — Effekt og energi
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § effekt-energi
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 10

---

### Spørsmål 11

**Spørsmål:** Effekt måles i:

**Alternativer:**
- **A)** Watt (W)
- **B)** Wattime (Wh)
- **C)** Joule per time
- **D)** Voltampere time

#### 1. Riktig svar

**A) Watt (W)**

#### 2. Hvorfor riktig svar er riktig

Effekt måles i watt (W) — ikke i wattime, joule per time eller noe annet. Watt er øyeblikkets energiomsetning, mens wattime (Wh) og kilowattime (kWh) er energi over tid. Skillet mellom effekt og energi er kritisk fordi de brukes ulikt: effekt ved dimensjonering av vern og kabel, energi ved beregning av strømkostnader.

#### 3. Hva konseptet betyr

Effekt (P) og energi (E) er to forskjellige størrelser. Effekt sier noe om «nå» — hvor raskt energi omsettes — og måles i watt. Energi sier noe om «totalt» — hvor mye er omsatt over en periode — og måles i wattime (Wh) eller kilowattime (kWh). Sammenhengen er E = P × t. Du møter begge i fagfaget og må ikke blande dem.

#### 4. Praktisk eksempel fra elektrikerfaget

En varmeovn merket 2000 W har effekt på 2000 W. Strømmåleren i husets fordelingstavle teller opp kilowattime over tid og viser det totale energiforbruket. Montøren oppgir effekt i watt når han dimensjonerer kursen, og energiforbruk i kWh når han kalkulerer strømkostnader for kunden.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Wattime (Wh) forveksles med watt fordi begge inneholder ordet «watt». Men Wh er energi — det er watt multiplisert med timer. Spørsmålet spør om enheten for effekt (øyeblikkelig kraft), og da er svaret watt.

#### 6. Hvorfor de andre svarene er feil

- **B) Wattime (Wh)** — Wattime (Wh) er enheten for energi — altså effekt ganger tid. 1 Wh betyr at en last på 1 W har vært i drift i 1 time. Det er ikke det samme som øyeblikkelig effekt.
- **C) Joule per time** — Joule per time kan regnes om til watt (1 W = 1 J/s), men i elektrofaget brukes aldri «joule per time» som standard effektenhet.
- **D) Voltampere time** — Voltampere-time (VAh) brukes i sammenheng med reaktiv effekt i vekselsstrømanlegg med induktive eller kapasitive laster — ikke som grunnenheten for aktiv effekt.

#### 7. Huskeregel

Hvis du ser enheten watt (W) i en oppgave, handler det om effekt — øyeblikkelig energiomsetning. Wh og kWh = energi over tid. Ikke bland dem.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi` — Effekt og energi
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § effekt-energi
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 11

---

### Spørsmål 12

**Spørsmål:** 230 V og 10 A gir effekt:

**Alternativer:**
- **A)** 2300 W
- **B)** 23 W
- **C)** 230 W
- **D)** 0,043 W

#### 1. Riktig svar

**A) 2300 W**

#### 2. Hvorfor riktig svar er riktig

P = U × I gir 230 V × 10 A = 2300 W. Dette er en beregning montøren gjør kontinuerlig: gitt spenning og strøm, hva er effekten? Resultatet avgjør om kursen er riktig dimensjonert og om kabelen tåler belastningen. Gjøres beregningen feil, kan kursen bli overbelastet uten at automaten løser ut.

#### 3. Hva konseptet betyr

Effektberegning fra kjent spenning og strøm er kanskje den mest brukte formelen i praksis. 230 V er standard nettspenning, og 10 A er en typisk kursstrøm. Produktet gir effekten i watt. Resultatet brukes til å sjekke om valgt vern og kabeltype er passende for lasten på kursen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren setter strømtangen rundt faseleder på en kurs og leser av 10 A ved 230 V. Han beregner P = 230 × 10 = 2300 W og ser at lasten er akkurat på grensen for en B10-automat. Hadde han regnet feil og fått 230 W, ville han trodd at kursen var godt under grensen — og kanskje oversett en potensiell overbelastning.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Desimalfeil er vanlig her — kandidaten får 23 W eller 230 W i stedet for 2300 W. Det skjer gjerne ved deling i stedet for multiplikasjon, eller ved å flytte desimalen feil. Sjekk alltid: 230 × 10 = 2300, ikke 230 og ikke 23.

#### 6. Hvorfor de andre svarene er feil

- **B) 23 W** — 23 W er hundre ganger for lite. Det er typisk en desimalfeil der kandidaten har mistet ett siffer i regnestykket.
- **C) 230 W** — 230 W tilsvarer en last som trekker omtrent 1 A ved 230 V. Her er strømmen oppgitt til 10 A, ikke 1 A. Kandidaten har sannsynligvis delt i stedet for å multiplisere.
- **D) 0,043 W** — 0,043 W er absurd lavt og oppstår ved å beregne I/U (10/230) i stedet for U×I. Det tilsvarer ikke noe reelt elektrisk utstyr på en vanlig 230 V-kurs.

#### 7. Huskeregel

Hvis du kjenner spenning og strøm, multipliserer du for å finne effekt. P = 230 V × 10 A = 2300 W. Husk: produkt, ikke kvotient.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi` — Effekt og energi
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § effekt-energi
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 12

---

### Spørsmål 13

**Spørsmål:** I seriekobling er strømmen:

**Alternativer:**
- **A)** Lik gjennom alle elementer
- **B)** Delt likt
- **C)** Alltid null
- **D)** Avhengig av spenning alene

#### 1. Riktig svar

**A) Lik gjennom alle elementer**

#### 2. Hvorfor riktig svar er riktig

I en seriekrets er det bare én vei for strøm å flyte gjennom — slik at strømmen nødvendigvis er den samme gjennom hvert element. Dette følger av Kirchhoffs strømlov: all ladning som passerer ett punkt, må passere alle andre punkter i den lukkede kretsen. Forstår du dette prinsippet, forstår du også hvorfor én defekt komponent i serie slår ut hele kretsen.

#### 3. Hva konseptet betyr

Seriekobling betyr at komponenter er koplet ende for ende, slik at det bare er én strømvei. Strømmen er lik overalt i kretsen — dette er det definerende kjennetegnet. Spenningen derimot fordeles mellom elementene, proporsjonalt med motstandene. Det er motsatt av parallellkobling, der spenningen er lik og strømmen fordeles.

#### 4. Praktisk eksempel fra elektrikerfaget

Gammel type julelyslenke er bygget i serie: alle pærene er koplet etter hverandre. Samme strøm flyter gjennom alle pærene. Ryker én pære, brytes kretsen og hele strengen slukner. I boliginstallasjoner brukes parallellkobling — men serieprinsippet er grunnleggende teori som eksamen alltid tester.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Delt likt» forveksles med serie fordi man vet at «noe deles» i kretser. Men strøm deles i parallellkobling — i serie er strømmen lik overalt. Det er spenningen som fordeles i serie.

#### 6. Hvorfor de andre svarene er feil

- **B) Delt likt** — Strøm deles likt mellom grener i parallellkobling, ikke i serie. I en seriekrets er det bare én strømvei, og strømmen er identisk overalt.
- **C) Alltid null** — Null strøm betyr åpen krets — ikke seriekobling. I en lukket seriekrets flyter det alltid strøm (med mindre én komponent svikter og bryter kretsen).
- **D) Avhengig av spenning alene** — Strøm avhenger av både spenning og motstand via Ohms lov (I = U/R), ikke av spenning alene. Å si at strøm bare avhenger av spenning er direkte feil.

#### 7. Huskeregel

I serie: strømmen er lik overalt. Tenk én enkelt vei — strømmen har ingen valgmuligheter og må passere alle komponentene.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell` — Seriekobling og parallellkobling
**Utvidet teori:** Leksjon *serie-parallell* + grunnleggende kretsteori
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 13

---

### Spørsmål 14

**Spørsmål:** I parallellkobling er spenningen over hver gren:

**Alternativer:**
- **A)** Den samme
- **B)** Delt likt
- **C)** Alltid 0 V
- **D)** Summen av alle spenninger

#### 1. Riktig svar

**A) Den samme**

#### 2. Hvorfor riktig svar er riktig

I parallellkobling er alle grener koblet mellom de samme to punktene, og spenningen over hver gren er identisk. Det er dette som gjør parallellkobling til standardmetoden i boliginstallasjoner — hver stikkontakt og lampe får full 230 V, uavhengig av hva andre kurser trekker. Forstår du ikke dette, vil du ha vanskeligheter med å forklare hvorfor stue og bad ikke påvirker hverandre.

#### 3. Hva konseptet betyr

Parallellkobling betyr at alle grener deler de samme to tilkoblingspunktene. Spenningen er alltid den samme over alle grenene — det er det definerende kjennetegnet. Strømmen derimot fordeler seg mellom grenene etter motstandene i hver gren. Total strøm er summen av alle grenstrømmene.

#### 4. Praktisk eksempel fra elektrikerfaget

I sikringsskapet er alle kurser parallelt koblet mellom faseleder og nøytral. Stue, kjøkken og bad får alle 230 V, uavhengig av hverandre. Slår du av belysningskursen, mister du lyset — men stikkontaktene og komfyrkursen fortsetter å virke uforstyrret. Montøren tegner dette som parallelle grener i enlinjeskjemaet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Mange svarer «delt likt» fordi de vet at noe deles i parallellkobling. Men det er strømmen som deles — ikke spenningen. Spenningen er den samme over alle grener i parallell.

#### 6. Hvorfor de andre svarene er feil

- **B) Delt likt** — Spenning deles mellom elementer i seriekobling, ikke i parallell. I serie summeres spenningsfall over elementene til totalspennigen.
- **C) Alltid 0 V** — 0 V oppstår bare ved brudd eller avkobling. I en fungerende parallellkrets er spenningen lik over alle grener — ikke null.
- **D) Summen av alle spenninger** — Spenninger summeres i seriekobling. I parallell er spenningen identisk over alle grener — det er ikke en sum, men ett og samme potensial.

#### 7. Huskeregel

Parallell = samme spenning over alle grener. Tenk på det som at alle grener «ser» den samme spenningskilden direkte.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell` — Seriekobling og parallellkobling
**Utvidet teori:** Leksjon *serie-parallell* + grunnleggende kretsteori
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 14

---

### Spørsmål 15

**Spørsmål:** Boligkurser er normalt koblet:

**Alternativer:**
- **A)** Parallelt
- **B)** Serielt
- **C)** Blandet serie kun
- **D)** Utelukkende i serie

#### 1. Riktig svar

**A) Parallelt**

#### 2. Hvorfor riktig svar er riktig

Alle boligkurser er parallelt koblet fra fordelingstavlen — det er grunnprinsippet bak hele boliginstallasjoner i henhold til NEK 400. Hver kurs er en selvstendig gren med egen automat, og den får full 230 V uavhengig av de andre kursene. Faller én kurs ut, påvirkes ikke de andre. Forstår du dette, forstår du logikken bak sikringsskap og kursoppsett.

#### 3. Hva konseptet betyr

Parallellkobling av kurser betyr at hver kurs er en selvstendig gren fra fordelingstavlen til lasten, med sin egen automat som vern. Alle kursene deler fase og nøytral i tavlen, men strøm flyter uavhengig i hver kurs. Seriekobling av boligkurser ville betydd felles strøm og spenningsdeling — upraktisk, farlig og umulig i en vanlig bolig.

#### 4. Praktisk eksempel fra elektrikerfaget

I sikringsskapet har belysningskursen B10, stikkontaktkursen B16 og komfyrkursen B16/B25. Alle er parallelle grener. Koker sikringen på kjøkkenet ut, mister du komfyren — men lyset i gangen og stikkontakten i stua fungerer like bra som før. Montøren ser dette tydelig i enlinjeskjemaet der alle kursene er tegnet parallelt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Noen velger seriekobling fordi de husker serie fra teorien om julelys eller enkel kretslære. Men i bolig er kursene alltid parallelt koblet — det er NEK 400-praksis og selve grunnen til at boliginstallasjoner fungerer praktisk.

#### 6. Hvorfor de andre svarene er feil

- **B) Serielt** — Seriekobling av boligkurser ville betydd at alle kurser delte samme strøm og at én defekt kurs ville slått ut alle andre. Det er upraktisk og farlig — brukes ikke i bolig.
- **C) Blandet serie kun** — «Blandet serie kun» finnes ikke som standard boligpraksis. Alle kurser fra fordelingstavlen er parallelt koblet — det er ingen unntak for normal boliginstallasjon.
- **D) Utelukkende i serie** — Utelukkende serie er det samme som alternativ B — det ville gjort boligen fullstendig ufunksjonal ved minste feil på én kurs.

#### 7. Huskeregel

Boligkurser: alle parallelt koblet fra fordelingstavlen. Én kurs = én gren med egen automat. Feil på én påvirker ikke de andre.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell` — Seriekobling og parallellkobling
**Utvidet teori:** Leksjon *serie-parallell* + grunnleggende kretsteori
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 15

---

### Spørsmål 16

**Spørsmål:** Totalmotstand i serie:

**Alternativer:**
- **A)** Øker (sum av motstander)
- **B)** Synker
- **C)** Er alltid 0
- **D)** Er uavhengig av antall

#### 1. Riktig svar

**A) Øker (sum av motstander)**

#### 2. Hvorfor riktig svar er riktig

I seriekobling summeres motstandene: R_total = R1 + R2 + R3 + ... Legger du til flere motstander i serie, øker totalmotstand og strømmen i kretsen synker (ved samme spenning). Det er motsatt i parallellkobling, der totalmotstand synker når du legger til grener. Forveksler du disse to, vil du beregne kretser feil og potensielt misforstå hvordan laster påvirker en kurs.

#### 3. Hva konseptet betyr

Seriekoblet totalmotstand øker fordi strømmen tvinges gjennom alle motstandene etter hverandre — summen av dem utgjør den totale barrieren. I parallell får strømmen flere veier, noe som gjør det lettere for ladningene å flyte — og totalmotstand synker. Husk: serie = summering, parallell = «deling» av motstanden.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren analyserer en krets med to elementer i serie — for eksempel en kabel med 2 Ω motstand og en varmelast med 23 Ω. Totalmotstand blir 25 Ω. Strøm blir I = 230/25 ≈ 9,2 A — litt lavere enn de 10 A ved bare 23 Ω. Det er spenningsfallet over kabelmotstand som er problemet montøren beregner ved lange kurser.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Mange svarer at totalmotstand synker i serie fordi de blander serie og parallell. I parallell synker R — i serie øker R. Husk: serie = summering av motstander.

#### 6. Hvorfor de andre svarene er feil

- **B) Synker** — Totalmotstand synker i parallellkobling, ikke i serie. Når strømmen får flere parallelle veier, blir det lettere å flyte — og totalmotstand blir lavere enn den minste grenmotstand.
- **C) Er alltid 0** — R = 0 oppstår bare ved ideell kortslutning uten last. Normal seriekobling med ekte motstander gir alltid positiv og reell totalmotstand.
- **D) Er uavhengig av antall** — Totalmotstand er alltid avhengig av antall og verdier på motstandene. Å si at den er uavhengig av antall, er direkte feil — hvert element bidrar til totalen.

#### 7. Huskeregel

Hvis du kobler motstander i serie, legger du dem alle sammen: R_total = R1 + R2 + ... Jo flere i serie, jo høyere totalmotstand og lavere strøm.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell` — Seriekobling og parallellkobling
**Utvidet teori:** Leksjon *serie-parallell* + grunnleggende kretsteori
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 16

---

### Spørsmål 17

**Spørsmål:** Enlinjeskjema viser:

**Alternativer:**
- **A)** Oversikt over kretser og komponenter
- **B)** Kun fysisk plassering
- **C)** Kun jordingsmotstand
- **D)** Kun priser

#### 1. Riktig svar

**A) Oversikt over kretser og komponenter**

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjema gir en oversikt over kretser, vern og komponenter i et elektrisk anlegg — altså den elektriske sammenhengen, ikke den fysiske plasseringen. Det er dokumentasjonen montøren bruker for å forstå anlegget, finne riktig kurs i sikringsskapet og planlegge arbeid. Uten evne til å lese enlinjeskjema vil du slite med både planlegging og feilsøking.

#### 3. Hva konseptet betyr

Et enlinjeskjema er et forenklet kretsskjema som viser hovedstrømveiene fra inntaket gjennom vern og kurser til lastene. Det bruker standardsymboler for komponenter og linjer for forbindelser. Skjemaet er grunnleggende dokumentasjon — det viser hva som er koblet til hva elektrisk, men sier ingenting om fysisk avstand eller plassering i rommet.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren åpner sikringsskapet i en bolig og ser enlinjeskjemaet festet på innsiden av dekselet. Han ser at bad-kursen er sikret med B16 og jordfeilvern 30 mA, og at den går til det nordre badet. Han bruker skjemaet for å slå av riktig kurs — uten å slå av noe som ikke skal av. Det er enlinjeskjemaet som gir ham denne oversikten.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Fysisk plassering forveksles med enlinjeskjema fordi begge «viser noe om anlegget». Husk at enlinjeskjema viser den elektriske sammenhengen — hvem er koblet til hvem. Fysisk plassering hører til plantegning.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun fysisk plassering** — Fysisk plassering av utstyr i rommet vises i installasjonstegning eller plantegning — ikke i enlinjeskjema. Enlinjeskjema viser elektrisk, ikke geometrisk, oppbygning.
- **C) Kun jordingsmotstand** — Jordingsmotstand dokumenteres i målerapporter og er ett målepunkt — det er ikke hovedformålet med enlinjeskjema, som gir hele kretsoverlikten.
- **D) Kun priser** — Priser og kostnader hører til anbudsunderlag og økonomi. Et kretsskjema inneholder ingen prisinformasjon.

#### 7. Huskeregel

Enlinjeskjema = hvem er koblet til hvem, elektrisk. Vil du vite fysisk plassering, trenger du en plantegning.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag` — Grunnleggende kretsskjemaer
**Utvidet teori:** Leksjon *kretsskjema-grunnlag*
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 17

---

### Spørsmål 18

**Spørsmål:** Hovedstrømvei i en enkel krets går fra:

**Alternativer:**
- **A)** Fase (L) via last til nøytral (N)
- **B)** N til PE uten last
- **C)** PE til L direkte
- **D)** Jord til jord

#### 1. Riktig svar

**A) Fase (L) via last til nøytral (N)**

#### 2. Hvorfor riktig svar er riktig

Normal strømvei i en enkel krets går fra faseleder (L) gjennom lasten og tilbake via nøytral (N). PE (beskyttelsesjord) bærer ikke arbeidsstrøm under normal drift — den er der bare for beskyttelse ved jordfeil. Forstår du dette, forstår du grunnlaget for kabeltyper, kobling av stikkontakter og sikker arbeidsmetode.

#### 3. Hva konseptet betyr

Arbeidsstrømmen er den strømmen som faktisk utfører arbeid — varmer, lyser eller driver en motor. Den trenger en lukket strømvei fra spenningssatt leder (L) gjennom lasten og tilbake via nøytral (N). PE (grønn/gul) kobles til utstyrets metalldeler, men er ikke del av arbeidsstrømkretsen — den leder bare strøm ved jordfeil.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler en lampe i stuen: faseleder (L) går inn i bryteren og videre til lampefatningen, nøytral (N) kobles direkte til lampefatningen, og PE klemmes til armaturets metalldeksel. Under normal drift flyter strøm L → lyspære → N. PE er tilkoblet men leder ingenting — helt til det eventuelt oppstår en jordfeil.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** PE forveksles med normal strømvei fordi «jord» høres relevant ut for elektrisk strøm. Men PE er en beskyttende leder, ikke en arbeidsstrømleder. Normal strøm går alltid L → last → N.

#### 6. Hvorfor de andre svarene er feil

- **B) N til PE uten last** — N til PE uten last er ikke en normal strømvei — det ville ført strøm direkte mellom nøytral og jord uten å gå gjennom en last. Det bryter TN-prinsippet og kan gi jordfeil.
- **C) PE til L direkte** — PE til L direkte er en jordfeil eller kortslutning — ikke en normal strømvei. Det ville løst ut jordfeilbryteren umiddelbart.
- **D) Jord til jord** — «Jord til jord» er ikke en definert eller meningsfull strømvei i elektriske installasjoner. Det er ikke en kategori i kretslære.

#### 7. Huskeregel

Arbeidsstrøm går alltid: L → gjennom lasten → N. PE er tilkoblet men leder ingen strøm under normal drift — bare ved feil.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag` — Grunnleggende kretsskjemaer
**Utvidet teori:** Leksjon *kretsskjema-grunnlag*
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 18

---

### Spørsmål 19

**Spørsmål:** Bryter skal normalt plasseres i:

**Alternativer:**
- **A)** Faseleder (L)
- **B)** Nøytralleder (N) alene
- **C)** PE
- **D)** PEN etter splitt

#### 1. Riktig svar

**A) Faseleder (L)**

#### 2. Hvorfor riktig svar er riktig

Bryter skal alltid plasseres i faseleder (L) slik at lasten og lederne etter bryteren blir spenningsløse når bryteren slår av. Bryter kun i nøytral etterlater fasen spenningssatt inne i armaturet og lederne — en livstruende situasjon for den som tror at «av er av». Dette er en grunnleggende sikkerhetsregel som eksamen alltid tester.

#### 3. Hva konseptet betyr

En bryter bryter tilførselen til lasten. Plasseres den i fase, er hele lastens krets spenningsløs mot jord når bryteren er av — trygt å jobbe på. Plasseres den kun i nøytral, slukner lampen, men fasen er fortsatt spenningssatt inne i fatningen og lederne. Det ser trygt ut, men er det ikke.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer en veggbryter til taklampe. Han kobler faslederen i bryteren, nøytral kobles direkte til lampen. Slår noen av bryteren og deretter skrur ut lyspæren, er det ingen spenning i fatningen — trygt. Hadde nøytral vært i bryteren og fase koblet direkte, ville fatningen hatt 230 V selv med bryteren av — farlig berøring.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Nøytral-plassering velges fordi «det slår jo av lampen». Men lampen slukner uansett — det viktige er om lasten er spenningsløs. Kun bryter i nøytral etterlater fase spenningssatt, noe som er forbudt etter NEK 400.

#### 6. Hvorfor de andre svarene er feil

- **B) Nøytralleder (N) alene** — Bryter kun i nøytral bryter ikke fase fra lasten. Fasen er fortsatt spenningssatt inne i armaturet — livsfarlig ved vedlikehold og utskifting av pære.
- **C) PE** — PE skal aldri brytes for av/på-betjening. PE er en permanent beskyttende forbindelse som aldri skal avbrytes under normal drift.
- **D) PEN etter splitt** — PEN-lederen splittes til N og PE ved inntaket, og etter splittepunktet skal verken N eller PE brukes alene som bryterleder. Bryteren skal alltid kobles i L.

#### 7. Huskeregel

Bryter alltid i faseleder (L). Hvis du er i tvil om hvilken leder som er fase, mål med spenningsprøver — og plasser bryteren der.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag` — Grunnleggende kretsskjemaer
**Utvidet teori:** Leksjon *kretsskjema-grunnlag*
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 19

---

### Spørsmål 20

**Spørsmål:** Kretsskjema viser:

**Alternativer:**
- **A)** Elektrisk sammenheng, ikke nødvendigvis fysisk plassering
- **B)** Kun romplassering
- **C)** Kun kabelpris
- **D)** Kun arbeidstid

#### 1. Riktig svar

**A) Elektrisk sammenheng, ikke nødvendigvis fysisk plassering**

#### 2. Hvorfor riktig svar er riktig

Et kretsskjema viser den elektriske sammenhengen mellom komponenter — symboler, forbindelser og kobling — men ikke nødvendigvis den fysiske plasseringen i rommet. En lampe kan stå øverst i skjemaet, men henge midt i stua. Forstår du dette skillet, kan du lese og tegne dokumentasjon riktig og ikke bli forvirret av at skjema og virkelighet ser forskjellig ut.

#### 3. Hva konseptet betyr

Kretsskjema er en abstrakt, elektrisk representasjon av et anlegg. Det fokuserer på hva som er koblet til hva, ikke på avstander eller geometri. Enlinjeskjema, koblingsskjema og oppbygningsskjema er ulike typer — alle viser elektrisk logikk, ikke romlig plassering. Plantegning er det riktige dokumentet for fysisk plassering.

#### 4. Praktisk eksempel fra elektrikerfaget

Koblingsskjema for en stikkontakt viser L, N og PE tilkoblet de riktige klemmene — uavhengig av om stikket sitter i gulvlinja eller over kjøkkenbenken. Montøren bruker skjemaet for å koble riktig, og plantegningen for å finne ut hvor i rommet stikket skal plasseres. Blander han disse to, kan han ende opp med å koble feil.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kretsskjema forveksles med plantegning fordi begge er «tegninger av anlegget». Husk: kretsskjema viser hvordan det er koblet elektrisk — plantegning viser hvor det er plassert fysisk.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun romplassering** — Romplassering hører til plantegningen eller installasjonstegningen. Kretsskjema sier ingenting om hvor i rommet komponenter befinner seg fysisk.
- **C) Kun kabelpris** — Kabelpriser og materialkostnader hører til anbudsunderlag og prosjektøkonomi — ikke til tekniske kretsskjemaer.
- **D) Kun arbeidstid** — Arbeidstid og ressursplanlegging hører til prosjektledelse og fremdriftsplaner — ikke til elektriske kretsskjemaer.

#### 7. Huskeregel

Kretsskjema = elektrisk logikk. Plantegning = fysisk plassering. Disse er to forskjellige dokumenttyper med ulike formål.

#### 8. Kobling til teori-leksjon

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag` — Grunnleggende kretsskjemaer
**Utvidet teori:** Leksjon *kretsskjema-grunnlag*
**Kompetansemål:** foundation
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 20

---

### Spørsmål 21

**Spørsmål:** Formålet med risikovurdering er å:

**Alternativer:**
- **A)** Identifisere farer og velge tiltak før arbeid
- **B)** Unngå all dokumentasjon
- **C)** Alltid arbeide ved spenning
- **D)** Erstatte vern i tavle

#### 1. Riktig svar

**A) Identifisere farer og velge tiltak før arbeid**

#### 2. Hvorfor riktig svar er riktig

Formålet med risikovurdering er å identifisere farer og velge tiltak før arbeidet starter — ikke etterpå. Det er proaktivt HMS-arbeid som er lovpålagt gjennom internkontrollforskriften. Gjøres ikke risikovurdering, kan montøren gå inn i en farlig situasjon uten å vite hvilke tiltak som trengs — med potensielt fatale konsekvenser.

#### 3. Hva konseptet betyr

Risikovurdering er en systematisk gjennomgang av hva som kan gå galt, hvor sannsynlig det er, og hva konsekvensen vil være — slik at du kan velge tiltak som reduserer risikoen til et akseptabelt nivå. Den skal gjøres før arbeid, dokumenteres skriftlig og være tilpasset den konkrete oppgaven — ikke generisk.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal jobbe i en gammel fordelingstavle i et næringsbygg. Han gjennomfører risikovurdering: spenningssatte deler nær arbeidsstedet, ukjent kablingshistorikk og trange arbeidsforhold. Tiltak: avspenning, LOTO-merking, spenningsprøve og bruk av isolert verktøy. Vurderingen noteres i arbeidsordren og kan fremvises ved tilsyn.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Noen svarer at vern i tavle «er nok» fordi de tenker at tekniske sikringer erstatter risikovurdering. Men vern beskytter anlegget ved feil — risikovurdering beskytter montøren ved arbeid. De to erstatter ikke hverandre.

#### 6. Hvorfor de andre svarene er feil

- **B) Unngå all dokumentasjon** — Å unngå dokumentasjon er det motsatte av hva internkontroll krever. Risikovurdering skal dokumenteres skriftlig for å være sporbar og etterprøvbar — muntlig er ikke tilstrekkelig.
- **C) Alltid arbeide ved spenning** — Risikovurdering er ikke et argument for å alltid arbeide ved spenning — det er tvert imot en prosess som oftest konkluderer med at spenningsløst arbeid er det riktige tiltaket.
- **D) Erstatte vern i tavle** — Vern i tavlen beskytter mot overstrøm og jordfeil i anlegget — ikke mot risikoen ved selve arbeidsutførelsen. Risikovurdering adresserer arbeidsmiljøet og arbeidsmetoden.

#### 7. Huskeregel

Risikovurdering gjøres alltid før arbeid starter: identifiser farer, vurder risiko, velg tiltak, dokumenter. Ikke etter.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/risikovurdering` — Risikovurdering
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § risikovurdering
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 21

---

### Spørsmål 22

**Spørsmål:** Risiko vurderes som kombinasjon av:

**Alternativer:**
- **A)** Sannsynlighet og konsekvens
- **B)** Spenning og strøm
- **C)** Kabel og vern
- **D)** Pris og tid

#### 1. Riktig svar

**A) Sannsynlighet og konsekvens**

#### 2. Hvorfor riktig svar er riktig

Risiko vurderes alltid som kombinasjonen av sannsynlighet for at noe skjer og konsekvensen hvis det skjer. En lav sannsynlighet med svært høy konsekvens (for eksempel elektrisk sjokk med dødelig utfall) krever likevel tiltak. Dette er standardmodellen i HMS og den du vil møte på eksamen og i arbeidslivet.

#### 3. Hva konseptet betyr

Risiko er ikke én enkeltstående faktor — det er en kombinasjon av to dimensjoner. Sannsynlighet beskriver hvor ofte eller trolig en uønsket hendelse kan inntreffe. Konsekvens beskriver alvorlighetsgraden av utfallet. Produktet gir risikoen. Høy konsekvens (som elektrisk sjokk) betyr at selv lav sannsynlighet ikke er akseptabelt uten tiltak.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren jobber nær en spenningssatt toppskjerm i en tavle. Sannsynligheten for berøring er lav med gode rutiner — men konsekvensen ved berøring er potensielt fatal. Risikovurderingen konkluderer med avspenning og LOTO selv om risikoen «statistisk» er liten. Det er slik elektrisk HMS fungerer i praksis.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Spenning og strøm» velges fordi de er elektriske størrelser som høres relevante ut. Men spørsmålet handler om risikomodell i HMS — ikke om fysikkformlene. Risiko = sannsynlighet × konsekvens er svaret.

#### 6. Hvorfor de andre svarene er feil

- **B) Spenning og strøm** — Spenning og strøm er fysiske størrelser i kretsen — de inngår i risikovurderingen som farekilder, men de er ikke selve definisjonen av risiko i HMS-sammenheng.
- **C) Kabel og vern** — Kabel og vern er tekniske tiltak som reduserer risiko — men definisjonen av risiko handler om sannsynlighet og konsekvens, ikke om tiltakene alene.
- **D) Pris og tid** — Pris og tid er prosjektøkonomiske faktorer. De er irrelevante for risikovurdering, som handler om helse, sikkerhet og konsekvens for personell og anlegg.

#### 7. Huskeregel

Risiko = sannsynlighet × konsekvens. Høy konsekvens krever tiltak selv ved lav sannsynlighet. Husk dette prinsippet — det er grunnlaget for all HMS i elektrofaget.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/risikovurdering` — Risikovurdering
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § risikovurdering
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 22

---

### Spørsmål 23

**Spørsmål:** Typisk fare i elektroarbeid inkluderer:

**Alternativer:**
- **A)** Elektrisk sjokk og brann
- **B)** Kun ergonomiske belastninger uten elektrisk risiko
- **C)** Kun administrative forsinkelser
- **D)** Kun kosmetiske skader på utstyr

#### 1. Riktig svar

**A) Elektrisk sjokk og brann**

#### 2. Hvorfor riktig svar er riktig

Typiske farer ved elektroarbeid er elektrisk sjokk, brann og lysbue. Disse er alvorlige og potensielt fatale farer som risikovurdering og FSE-regler er laget for å håndtere. Kjenner du de reelle farene, kan du ta riktige tiltak — ikke bare generelle HMS-tiltak som ikke er spesifikke nok for elektroarbeid.

#### 3. Hva konseptet betyr

Elektrofaget har særskilte farer som skiller seg fra andre håndverksfag. Elektrisk sjokk kan gi hjertestans, forbrenninger og nevrologiske skader. Brann kan oppstå ved overlast, kortslutning og feilkobling. Lysbue ved kortslutning i tavle er ekstremt varm og kan gi alvorlige brannsår. Alle tre krever spesifikke tiltak i risikovurderingen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal koble i en tett fordelingstavle i et næringsbygg med spenningssatte tilkoblingsskinner i nærheten. Farene er: berøring av spenningssatt del (sjokk), kortslutning med lysbue (brannskade), og feilkobling med overbelastning (brann). Tiltak: avspenning, vernebriller, isolert verktøy og riktig rekkefølge. Uten kjennskap til disse spesifikke farene vil risikovurderingen mangle viktige tiltak.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ergonomiske belastninger» velges fordi det er et HMS-tema. Men spørsmålet spør om typiske farer spesifikt ved elektroarbeid. Sjokk, brann og lysbue er de sentrale og livstruende farene — ikke ryggbelastning eller ergonomi.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun ergonomiske belastninger uten elektrisk risiko** — Ergonomiske belastninger er et viktig HMS-tema generelt, men spørsmålet spør om typiske farer ved elektroarbeid spesifikt. Sjokk og brann er de livstruende farene som kjennetegner akkurat dette faget.
- **C) Kun administrative forsinkelser** — Administrative forsinkelser er ikke en sikkerhetsfare i risikovurdering av elektroarbeid. Det er en prosjektledelsesutfordring — ikke en fysisk fare for personell.
- **D) Kun kosmetiske skader på utstyr** — Kosmetiske skader på utstyr (ripete kapsling, etc.) er ikke typiske hoveddarer ved elektroarbeid. Sjokk, brann og lysbue er de farene som kan ta liv.

#### 7. Huskeregel

Husk de tre typiske elektrofarene: elektrisk sjokk, brann og lysbue. Disse skal alltid adresseres i risikovurdering før arbeid i tavle eller ved spenningssatte anlegg.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/risikovurdering` — Risikovurdering
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § risikovurdering
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 23

---

### Spørsmål 24

**Spørsmål:** Risikovurdering skal:

**Alternativer:**
- **A)** Dokumenteres
- **B)** Kun gjøres muntlig uten etterprøvbarhet
- **C)** Erstattes av vern i fordelingstavle
- **D)** Utelates ved rutineoppgaver

#### 1. Riktig svar

**A) Dokumenteres**

#### 2. Hvorfor riktig svar er riktig

Risikovurdering skal dokumenteres — det er et krav i internkontrollforskriften. Dokumentasjonen er bevis på at bedriften har tatt risikoen på alvor, og den kan kreves fremlagt ved tilsyn fra Arbeidstilsynet eller ved etterforskning etter en hendelse. Muntlig vurdering uten spor holder ikke — og «vi gjør det alltid slik» er ikke tilstrekkelig dokumentasjon.

#### 3. Hva konseptet betyr

Dokumentert risikovurdering er en skriftlig oversikt over identifiserte farer, vurdert risiko og valgte tiltak — signert av ansvarlig person. Den gjør det mulig å etterprøve at rutiner ble fulgt, og den gir bedriften et grunnlag for å lære av hendelser og forbedre praksis over tid. Internkontroll krever skriftlighet.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren fyller ut risikovurderingsskjema før arbeid i en eksisterende tavle: han noterer identifiserte farer (spenningssatte deler, trang plass), valgte tiltak (avspenning, LOTO, spenningsprøve) og skriver under. Skjemaet arkiveres i prosjektmappen. Skulle det oppstå en hendelse, eller tilsynet dukke opp, kan han vise at rutinene ble fulgt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Rutineoppgaver trenger ikke dokumentasjon» velges fordi enkle jobber føles unødvendig å dokumentere. Men internkontroll krever systematisk dokumentasjon — spesielt av arbeidsoppgaver med risiko. Selv kjente og rutinepregede oppgaver skal vurderes.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun gjøres muntlig uten etterprøvbarhet** — Kun muntlig vurdering uten etterprøvbarhet bryter internkontrollforskriften. Dokumentasjon skal være skriftlig slik at bedriften kan vise at de har hatt kontroll over risikoen.
- **C) Erstattes av vern i fordelingstavle** — Vern i fordelingstavlen beskytter anlegget mot overstrøm og jordfeil — det erstatter ikke risikovurdering av selve arbeidsmetoden og arbeidsforholdene rundt jobben.
- **D) Utelates ved rutineoppgaver** — Rutineoppgaver krever også risikovurdering. Det at du har gjort noe mange ganger betyr ikke at risikoen er borte — og det gir deg heller ikke fritak fra dokumentasjonskravet.

#### 7. Huskeregel

Risikovurdering skal alltid dokumenteres skriftlig. Ingen unntak for «rutineoppgaver». Arkiver skjemaet slik at det kan fremvises ved tilsyn.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/risikovurdering` — Risikovurdering
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § risikovurdering
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 24

---

### Spørsmål 25

**Spørsmål:** Hovedregelen for arbeid i elektriske anlegg er:

**Alternativer:**
- **A)** Spenningsløst arbeid
- **B)** Alltid arbeid ved spenning
- **C)** Arbeid uten verktøy
- **D)** Arbeid uten HMS

#### 1. Riktig svar

**A) Spenningsløst arbeid**

#### 2. Hvorfor riktig svar er riktig

Hovedregelen for alt arbeid i elektriske anlegg er spenningsløst arbeid — det er lovfestet i FSE og FEL. Arbeid ved spenning er et strengt regulert unntak som krever særskilte rutiner, dokumentert kompetanse og risikovurdering. Forstår du dette, forstår du grunnmuren i sikker arbeidsmetode for elektrikere.

#### 3. Hva konseptet betyr

Spenningsløst arbeid betyr at anlegget er avspent (strøm brutt), sikret mot utilsiktet gjeninnkobling (LOTO), og verifisert spenningsløst med godkjent spenningsprøver — før noe berøres. Dette er den tryggeste og lovpålagte standardmetoden. Arbeid ved spenning er et unntak som bare tillates under strenge vilkår, og aldri som standard.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal bytte en stikkontakt i stua. Han slår av riktig kurs i sikringsskapet, henger et LOTO-skilt på automaten, og måler med spenningsprøver at det er null volt mellom L og N — og mellom L og PE — i kontaktdåsen. Først etter bekreftet nullmåling begynner han å jobbe. Det er spenningsløst arbeid i praksis.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Alltid arbeid ved spenning» velges fordi det «går raskere». Men eksamen tester om du kjenner hovedregelen — og det er alltid spenningsløst arbeid. Arbeid ved spenning er unntaket, ikke normen.

#### 6. Hvorfor de andre svarene er feil

- **B) Alltid arbeid ved spenning** — Alltid arbeid ved spenning er feil — det bryter FSE og FEL. Arbeid ved spenning er et strengt regulert unntak og krever skriftlig rutine, risikovurdering og dokumentert kompetanse.
- **C) Arbeid uten verktøy** — Arbeid uten verktøy er meningsløst og ikke en reell arbeidsmetode. Isolert verktøy brukes som et tilleggstiltak ved godkjente unntak — ikke som alternativ til spenningsløst arbeid.
- **D) Arbeid uten HMS** — Arbeid uten HMS er aldri et alternativ — hverken som unntak eller som normal praksis. HMS-krav gjelder alltid og for alle oppgaver, uansett størrelse eller varighet.

#### 7. Huskeregel

Hovedregel: alltid spenningsløst arbeid. Slå av, lås (LOTO), mål med spenningsprøver — i den rekkefølgen. Arbeid ved spenning er unntaket og krever spesielle rutiner.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/arbeid-ved-spenning` — Arbeid ved spenning vs. spenningsløst
**Utvidet teori:** FSE + leksjon *arbeid-ved-spenning*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 25

---

### Spørsmål 26

**Spørsmål:** Før berøring av ledere skal du:

**Alternativer:**
- **A)** Avspenne, sikre og verifisere spenningsløst
- **B)** Kun slå av lysbryter
- **C)** Anta at kursen er død
- **D)** Måle isolasjon først uten avspenning

#### 1. Riktig svar

**A) Avspenne, sikre og verifisere spenningsløst**

#### 2. Hvorfor riktig svar er riktig

Før du rører ledere må du avspenne i tavlen, sikre mot gjeninnkobling (LOTO) og verifisere spenningsløst med godkjent spenningsprøver. Fem-stegs-regelen er grunnlaget for sikker arbeidsmetode. Gjøres dette feil, kan du berøre en spenningssatt leder og få livstruende strømgjennomgang.

#### 3. Hva konseptet betyr

Verifisering av spenningsløs tilstand er obligatorisk i henhold til FSE. Rekkefølgen er: avspenn, sikre (LOTO), verifiser spenningsløst med spenningsprøver, jord og kortslut ved behov, dekk til og merk. Spenningsprøver skal alltid testes på kjent spenning før og etter bruk for å bekrefte at den virker.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal bytte en lampe i stue. Riktig fremgangsmåte: slå av B16 for belysningskursen i tavlen, heng LOTO-skilt, ta med spenningsprøver og mål mellom L–N og L–PE i veggboksen — bekreft null volt — før lederne berøres. Aldri anta at bryteren har slått av riktig kurs.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Å velge «kun slå av lysbryter» fordi lampen slukker. En lysbryter bryter kun lasten, ikke nødvendigvis alle spenningssatte ledere. Feilkobling, delt kurs eller spenning fra annen fase kan gjøre lederne spenningssatte selv om lyset er av.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun slå av lysbryter** — Kun lysbryter gir ingen garanti mot spenning. Bryteren kan være feil koblet, betjene feil kurs, eller fasen kan ha spenning fra en annen kilde.
- **C) Anta at kursen er død** — Å anta at kursen er død uten verifikasjon er årsaken til mange alvorlige elektroulykker. Alltid verifiser med spenningsprøver — antakelser er farlige.
- **D) Måle isolasjon først uten avspenning** — Isolasjonsmåling på live anlegg er feil rekkefølge og livsfarlig. Avspenning og verifikasjon kommer alltid før isolasjonsmåling.

#### 7. Huskeregel

Hvis du skal røre ledere: avspenn i tavle → sikre med LOTO → mål spenningsløst med spenningsprøver. Aldri anta — alltid verifiser.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/arbeid-ved-spenning` — Arbeid ved spenning vs. spenningsløst
**Utvidet teori:** FSE + leksjon *arbeid-ved-spenning*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 26

---

### Spørsmål 27

**Spørsmål:** Arbeid ved spenning er:

**Alternativer:**
- **A)** Unntak med særskilte rutiner
- **B)** Standard uten krav
- **C)** Tillatt for alle med isolerte verktøy
- **D)** Normal praksis uten risikovurdering

#### 1. Riktig svar

**A) Unntak med særskilte rutiner**

#### 2. Hvorfor riktig svar er riktig

Arbeid ved spenning er et begrenset unntak som krever særskilte rutiner, dokumentert risikovurdering og godkjent kompetanse. Det er ikke tillatt for alle med isolerte verktøy — FSE og FEL regulerer vilkårene strengt. Misforståelse her kan gi ufaglig arbeid på spenningssatte anlegg med livsfare.

#### 3. Hva konseptet betyr

Unntak fra spenningsløst arbeid kan gjelde der avspenning er umulig eller medfører urimelig risiko, for eksempel ved nødvendig måling i drift. Da kreves skriftlige rutiner, spesialutstyr merket for spenningsnivå, opplæring og godkjent risikovurdering. Det er ikke noe alle montører kan gjøre med ordinært verktøy.

#### 4. Praktisk eksempel fra elektrikerfaget

En montør skal feilsøke spenningsfall i en industriell tavle som ikke kan avspenningssettes uten driftsstans. Bedriften har skriftlig rutine, og montøren bruker isolerte prober godkjent for spenningsnivået. En annen person er til stede. Uten disse kravene er arbeid ved spenning forbudt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Tillatt for alle med isolerte verktøy» høres riktig ut fordi isolasjon er viktig — men isolert verktøy alene er ikke nok. Unntak krever skriftlige rutiner, kompetanse og risikovurdering utover bare verktøy.

#### 6. Hvorfor de andre svarene er feil

- **B) Standard uten krav** — Arbeid ved spenning uten krav bryter FSE. Unntak har strenge vilkår — ikke fri adgang for alle som har lyst til å unngå avspenning.
- **C) Tillatt for alle med isolerte verktøy** — Isolerte verktøy er en forutsetning, men gir ikke generell tillatelse. Rutiner, kompetanse og godkjent vurdering er like nødvendig.
- **D) Normal praksis uten risikovurdering** — Normal praksis uten risikovurdering er forbudt etter FSE. Arbeid ved spenning er alltid unntaket, ikke regelen.

#### 7. Huskeregel

Hvis du arbeider ved spenning: det er et dokumentert unntak, ikke standard. Sjekk at bedriften har rutine, du har kompetanse og risikovurdering er gjort.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/arbeid-ved-spenning` — Arbeid ved spenning vs. spenningsløst
**Utvidet teori:** FSE + leksjon *arbeid-ved-spenning*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 27

---

### Spørsmål 28

**Spørsmål:** Bryter i stue garanterer ikke alltid:

**Alternativer:**
- **A)** At anlegget er spenningsløst
- **B)** At lyset er av
- **C)** At rommet er mørkt
- **D)** At bryteren ser pen ut

#### 1. Riktig svar

**A) At anlegget er spenningsløst**

#### 2. Hvorfor riktig svar er riktig

En bryter i stuen bryter strøm til lasten, men garanterer ikke at alle ledere i kretsen er spenningsløse. Feilkobling, delt nøytral eller spenning fra en annen kurs kan etterlate lederne spenningssatte selv om lyset er av. Konsekvensen av å anta det motsatte kan være livstruende strømgjennomgang.

#### 3. Hva konseptet betyr

«Lys av» betyr ikke «spenningsløst». En bryter bryter normalt kun faseleder til lasten. Spenning kan likevel finnes på grunn av feilkobling i veggboks, krysskobling mellom kurser eller spenning fra en tilgrensende leder. Verifikasjon med spenningsprøver er den eneste sikre metoden å bekrefte spenningsløs tilstand.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal bytte stikkontakt i stue. Bryter er slått av, men spenningsprøver viser 230 V på faseleder. Årsak: feilkobling i veggboksen der fase og nøytral er byttet om. Uten spenningsprøver hadde montøren berørt en spenningssatt leder. Arbeidet utsettes til kursen er avspent i tavlen og verifisert.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Å velge «at lyset er av» som bevis på at anlegget er spenningsløst. Spørsmålet handler om verifisert spenningsløs tilstand — ikke om hva lyspæren gjør. Spenning er usynlig og kan finnes i ledere selv om lasten ikke er aktiv.

#### 6. Hvorfor de andre svarene er feil

- **B) At lyset er av** — At lyset er av viser kun at strøm gjennom lasten er brutt. Faseleder kan fortsatt ha 230 V fra tavlen eller via feilkobling.
- **C) At rommet er mørkt** — Mørkt rom gir ingen informasjon om om lederne er spenningsløse. Spenning måles — den sees ikke med øynene.
- **D) At bryteren ser pen ut** — At bryteren ser pen ut er irrelevant. Estetikk forteller ingenting om elektrisk tilstand i lederne.

#### 7. Huskeregel

Hvis bryter er av: det er ikke nok. Avspenn alltid i tavlen og verifiser spenningsløst med spenningsprøver på alle poler.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/arbeid-ved-spenning` — Arbeid ved spenning vs. spenningsløst
**Utvidet teori:** FSE + leksjon *arbeid-ved-spenning*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 28

---

### Spørsmål 29

**Spørsmål:** Internkontroll innebærer at bedriften skal:

**Alternativer:**
- **A)** Systematisk kartlegge farer og ha rutiner
- **B)** Kun dokumentere etter ulykker
- **C)** Overlate all HMS til den enkelte montør
- **D)** Kun følge leverandørmanualer uten egne rutiner

#### 1. Riktig svar

**A) Systematisk kartlegge farer og ha rutiner**

#### 2. Hvorfor riktig svar er riktig

Internkontroll er et system der bedriften systematisk kartlegger farer og har rutiner for å forebygge skader. Det er et proaktivt HMS-arbeid — ikke noe som kun dokumenteres etter ulykker. Bedriften bærer det juridiske ansvaret for at systemet fungerer og at ansatte kjenner rutinene.

#### 3. Hva konseptet betyr

Internkontroll er bedriftens eget system for å sikre at lover og forskrifter overholdes. Det inkluderer risikovurdering, prosedyrer, opplæring og avvikshåndtering. Formålet er forebygging — ikke bare reaksjon på hendelser. Arbeidstilsynet kan be om dokumentasjon på internkontrollen ved tilsyn.

#### 4. Praktisk eksempel fra elektrikerfaget

En elvirksomhet har skriftlige rutiner for arbeid i tavler, regelmessige vernerunder og obligatorisk innføring for nye montører. Avvik fra prosedyrer registreres og følges opp. Når Arbeidstilsynet kommer på tilsyn, fremvises dokumentasjonen som bevis på systematisk HMS-arbeid.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Å velge «kun dokumentere etter ulykker». Det høres logisk ut fordi ulykker utløser rapporter — men internkontroll er forebyggende og systematisk, ikke reaktivt. Riktig internkontroll hindrer ulykken, ikke bare dokumenterer den.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun dokumentere etter ulykker** — Kun dokumentere etter ulykker er reaktivt og bryter formålet med internkontroll. Forebygging er kjernen — ikke etterpåklokskap.
- **C) Overlate all HMS til den enkelte montør** — HMS-ansvaret kan ikke overlates til den enkelte montør alene. Bedriften har et overordnet systemansvar som ikke delegeres bort.
- **D) Kun følge leverandørmanualer uten egne rutiner** — Leverandørmanualer beskriver produkt — ikke bedriftens egne rutiner for HMS og arbeidsutførelse. Internkontroll er bedriftens eget system.

#### 7. Huskeregel

Hvis du tenker på internkontroll: det er bedriftens forebyggende HMS-system med rutiner, risikovurdering og dokumentasjon — ikke bare skjemaer etter ulykker.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/internkontroll-hms` — Internkontroll og HMS
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § internkontroll-hms
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 29

---

### Spørsmål 30

**Spørsmål:** FEL sier hva som skal oppfylles; internkontroll sier:

**Alternativer:**
- **A)** Hvordan bedriften gjør det i praksis
- **B)** Kun pris
- **C)** Kun farge på verktøy
- **D)** Ingenting

#### 1. Riktig svar

**A) Hvordan bedriften gjør det i praksis**

#### 2. Hvorfor riktig svar er riktig

FEL definerer hva som skal oppfylles — lovkravene. Internkontroll sier hvordan bedriften gjør det i praksis — konkrete rutiner og prosedyrer som implementerer kravene. Disse to er komplementære: FEL er rammeverket, internkontroll er det praktiske svaret. Uten internkontroll er det uklart om FEL faktisk følges.

#### 3. Hva konseptet betyr

Forskrift (FEL) angir minstekrav til elektriske anlegg. Bedriftens internkontroll beskriver hvordan de oppfyller disse kravene gjennom prosedyrer, opplæring og dokumentasjon. FEL sier for eksempel «spenningsløst arbeid» — internkontrollen beskriver den konkrete fem-stegsprosedyren montørene bruker.

#### 4. Praktisk eksempel fra elektrikerfaget

FEL krever verifikasjon av spenningsløs tilstand. Bedriftens internkontroll har et LOTO-skjema, opplæringsplan og sjekklisteutfylling ved hvert oppdrag. Når tilsyn kontrollerer om FEL-kravet er oppfylt, viser bedriften internkontrolldokumentasjonen som bevis på systematisk etterlevelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ingenting» velges fordi internkontroll kan virke abstrakt og diffust. Men internkontroll er et konkret og viktig dokument som beskriver akkurat hvordan bedriften implementerer FEL-kravene i det daglige arbeidet.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun pris** — Pris er ikke relatert til forholdet mellom FEL og internkontroll. FEL handler om tekniske og sikkerhetsmessige krav — internkontroll om implementering.
- **C) Kun farge på verktøy** — Farge på verktøy er irrelevant. Internkontroll handler om systemer, rutiner og dokumentasjon — ikke utstyrsfarge.
- **D) Ingenting** — Internkontroll sier definitivt noe — den sier nøyaktig hvordan bedriften etterlever kravene i FEL og annet regelverk.

#### 7. Huskeregel

Hvis noen spør om internkontroll vs. FEL: FEL = hva som kreves. Internkontroll = hvordan bedriften gjør det i praksis.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/internkontroll-hms` — Internkontroll og HMS
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § internkontroll-hms
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 30

---

### Spørsmål 31

**Spørsmål:** HMS står for:

**Alternativer:**
- **A)** Helse, miljø og sikkerhet
- **B)** Høy spenning og motstand
- **C)** Hurtig montasje standard
- **D)** Hovedsikring og måler

#### 1. Riktig svar

**A) Helse, miljø og sikkerhet**

#### 2. Hvorfor riktig svar er riktig

HMS er en etablert norsk og internasjonal forkortelse for Helse, Miljø og Sikkerhet. Det er det overordnede rammeverket for arbeidsmiljøarbeid. I elektrobransjen er sikkerhetsdelen særlig viktig på grunn av fare for strøm, fall og brann. HMS-arbeid er lovpålagt etter arbeidsmiljøloven og internkontrollforskriften.

#### 3. Hva konseptet betyr

HMS dekker tre dimensjoner: Helse (fysisk og psykisk arbeidsmiljø), Miljø (ytre miljøpåvirkning som avfall og utslipp) og Sikkerhet (forebygging av ulykker og skader). Elvirksomheter har et spesielt ansvar for sikkerhetsdelen fordi elektroarbeid innebærer potensielt livsfarlige risikoer.

#### 4. Praktisk eksempel fra elektrikerfaget

I en elvirksomhet inkluderer HMS-arbeid vernerunder på anlegg, risikovurdering ved tavlearbeid, håndtering av kabelavfall etter forskrifter, og oppfølging av montører som arbeider i trange og ergonomisk belastende stillinger. Montøren melder avvik i HMS-systemet etter enhver nestenulykke.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Fabrikkerte forkortelser som «Høy spenning og motstand» eller «Hurtig montasje standard» lager distraktorer som høres faglig relevante. HMS er en fast og etablert forkortelse — ikke noe man gjetter seg til.

#### 6. Hvorfor de andre svarene er feil

- **B) Høy spenning og motstand** — «Høy spenning og motstand» er fabrikkert for å lure. Det finnes ingen slik forkortelse i norsk elektrobransje eller HMS-regelverk.
- **C) Hurtig montasje standard** — «Hurtig montasje standard» finnes ikke som begrep. HMS er Helse, Miljø og Sikkerhet — en fast norsk og internasjonal definisjon.
- **D) Hovedsikring og måler** — «Hovedsikring og måler» er elektrotekniske komponenter — ikke relatert til HMS som arbeidsmiljøbegrep.

#### 7. Huskeregel

Hvis du ser HMS: det betyr alltid Helse, Miljø og Sikkerhet. Lær denne som et fast faktum — den er ikke til diskusjon.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/internkontroll-hms` — Internkontroll og HMS
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § internkontroll-hms
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 31

---

### Spørsmål 32

**Spørsmål:** Dokumentasjon av arbeidsoppdrag er viktig fordi:

**Alternativer:**
- **A)** Det viser at rutiner er fulgt
- **B)** Det erstatter behov for opplæring
- **C)** Det gjør FEL-krav overflødige
- **D)** Det kun er et salgsargument

#### 1. Riktig svar

**A) Det viser at rutiner er fulgt**

#### 2. Hvorfor riktig svar er riktig

Dokumentasjon av arbeidsoppdrag er bevis på at rutiner er fulgt og at anlegget er utført faglig. Dette er viktig ved tilsyn, reklamasjon og ved eventuelle tvister. Uten dokumentasjon er det umulig å bevise i ettertid at kravene i FEL og internkontroll ble overholdt.

#### 3. Hva konseptet betyr

Dokumentasjon kan inkludere risikovurderingsskjema, måleprotokoll, samsvarserklæring og arbeidsordre. Det er en del av K01-kravene til internkontroll og K20-kravene til verifikasjon. Juridisk sett er dokumentasjon bedriftens forsvar og kundens garanti for faglig utførelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Etter installasjon av ny kurs på kjøkken dokumenterer montøren koblingsskjema, isolasjons- og kontinuitetsmåling, og utsteder samsvarserklæring. Kunden får kopi. Tre år senere oppstår en skade i anlegget — dokumentasjonen viser at alt ble utført korrekt, og bedriften er beskyttet mot urettmessig reklamasjon.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Erstatter behov for opplæring» høres plausibelt ut fordi begge er HMS-krav. Men dokumentasjon og opplæring er separate krav — god dokumentasjon erstatter ikke kompetansen man trenger for å utføre arbeidet sikkert.

#### 6. Hvorfor de andre svarene er feil

- **B) Det erstatter behov for opplæring** — Dokumentasjon og opplæring er komplementære — ikke alternativer. Dokumentasjon viser etterlevelse; opplæring gir kompetansen til å utføre arbeidet.
- **C) Det gjør FEL-krav overflødige** — FEL-krav gjelder uansett. Dokumentasjon er bevis på at kravene er oppfylt — ikke et argument for å fjerne dem.
- **D) Det kun er et salgsargument** — Dokumentasjon er langt mer enn et salgsargument. Det er juridisk bevis, internkontrolldokumentasjon og grunnlag for samsvarserklæring.

#### 7. Huskeregel

Hvis du fullfører et installasjonsoppdrag: dokumenter alltid. Uten dokumentasjon kan du ikke bevise at rutiner ble fulgt.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/internkontroll-hms` — Internkontroll og HMS
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § internkontroll-hms
**Kompetansemål:** K01
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 32

---

### Spørsmål 33

**Spørsmål:** PPE står for:

**Alternativer:**
- **A)** Personlig verneutstyr
- **B)** Potensiell parallell effekt
- **C)** Primær parallell enhet
- **D)** Permanent pen jording

#### 1. Riktig svar

**A) Personlig verneutstyr**

#### 2. Hvorfor riktig svar er riktig

PPE er en etablert internasjonal forkortelse for Personal Protective Equipment — på norsk personlig verneutstyr. Det er utstyr som beskytter den enkelte arbeidstaker mot identifiserte farer: hansker mot kutt, hjelm mot fall, vernebriller mot lysbue. PPE er siste forsvarslinje etter tekniske og organisatoriske tiltak.

#### 3. Hva konseptet betyr

Personlig verneutstyr velges på grunnlag av risikovurdering. Det skal dekke den spesifikke risikoen — mekanisk, termisk, elektrisk eller kjemisk. PPE erstatter ikke spenningsløst arbeid eller andre sikkerhetstiltak, men supplerer dem. Defekt PPE skal kasseres og erstattes umiddelbart.

#### 4. Praktisk eksempel fra elektrikerfaget

Ved arbeid i tavlerom bruker montøren vernebriller mot lysbue, vernesko merket S3, og arbeidsklær mot eventuelle lysbue-eksponeringer. Ved kabelarbeid brukes hansker mot kutt fra kabelplugg og kappe. Alt inspiseres for skade og gyldighet før bruk.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** De fabrikkerte alternativene «Potensiell parallell effekt» og «Primær parallell enhet» ligner på fagterminologi. PPE er en fast og kjent forkortelse — lær den som faktum, ikke noe du gjetter basert på lydlikhet.

#### 6. Hvorfor de andre svarene er feil

- **B) Potensiell parallell effekt** — «Potensiell parallell effekt» er fabrikkert for å line opp bokstavene P-P-E. Det er ikke et reelt begrep i elektrofaget.
- **C) Primær parallell enhet** — «Primær parallell enhet» finnes ikke. PPE er personlig verneutstyr — knytt forkortelsen til verneutstyr, ikke elektriske kretskonsepter.
- **D) Permanent pen jording** — «Permanent pen jording» er også fabrikkert. PE (Protective Earth) er jordingsbegrepet — ikke PPE.

#### 7. Huskeregel

Hvis du ser PPE: personlig verneutstyr, alltid. Lær dette som fast kunnskap — P-P-E = Personal Protective Equipment.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/verneutstyr` — Personlig verneutstyr
**Utvidet teori:** Leksjon *verneutstyr*
**Kompetansemål:** K04
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 33

---

### Spørsmål 34

**Spørsmål:** Vanlige arbeidshansker beskytter:

**Alternativer:**
- **A)** Mot kutt — ikke primært mot elektrisk sjokk
- **B)** Mot all høyspenning
- **C)** Mot alt
- **D)** Ikke noe

#### 1. Riktig svar

**A) Mot kutt — ikke primært mot elektrisk sjokk**

#### 2. Hvorfor riktig svar er riktig

Vanlige arbeidshansker beskytter mot kutt og mekanisk skade — ikke mot elektrisk sjokk. De er ikke testet eller godkjent for spenning. Å stole på vanlige hansker ved spenningssatt arbeid gir falsk trygghet og kan gi dødelig strømgjennomgang. Elektrisk beskyttelse krever spesialhansker med dokumentert spenningsklasse.

#### 3. Hva konseptet betyr

Hansker har ulike beskyttelsesklasser for ulike risikoer. Mekaniske hansker beskytter mot kutt og slitasje. Elektrisk isolerende hansker er testet og merket etter IEC 60903 og angir spenningsnivå. Vanlige hansker oppfyller ikke kravene til elektrisk isolasjon. Spenningsløst arbeid er alltid første forsvar — hansker er ikke erstatning.

#### 4. Praktisk eksempel fra elektrikerfaget

Under kabelarbeid i kabelkanal bruker montøren hansker mot kutt fra kabelens metalltape og kappe. Hvis montøren deretter skal berøre ledere i tavlen, er det ikke hanskene som beskytter — det er verifikasjon av spenningsløs tilstand som gjelder. Hansker for kabelarbeid er aldri godkjent som elektrisk beskyttelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Mot all høyspenning» velges fordi hansker ser robuste og beskyttende ut. Vanlige hansker gir kun mekanisk beskyttelse — de er ikke testet for elektrisk spenning og gir livsfarlig falsk trygghet ved spenningssatt arbeid.

#### 6. Hvorfor de andre svarene er feil

- **B) Mot all høyspenning** — Vanlige hansker beskytter ikke mot elektrisk sjokk, verken ved lavspenning eller høyspenning. For elektrisk beskyttelse kreves hansker merket etter IEC 60903.
- **C) Mot alt** — Hansker beskytter mot kutt og mekanisk skade — ikke «alt». At de beskytter mot elektrisk sjokk er direkte feil og livsfarlig misforståelse.
- **D) Ikke noe** — Hansker har et klart og viktig vernformål ved kabelarbeid — men det er mekanisk vern, ikke elektrisk vern.

#### 7. Huskeregel

Hvis du bruker vanlige hansker: de beskytter mot kutt, ikke strøm. For elektrisk arbeid gjelder spenningsløst — ikke hanskene.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/verneutstyr` — Personlig verneutstyr
**Utvidet teori:** Leksjon *verneutstyr*
**Kompetansemål:** K04
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 34

---

### Spørsmål 35

**Spørsmål:** Før bruk av verneutstyr skal du:

**Alternativer:**
- **A)** Inspisere tilstand og gyldighet
- **B)** Bruke det uten kontroll hvis det ser rent ut
- **C)** Dele med kollega uten merking
- **D)** Lagre det sammen med skarpe verktøy

#### 1. Riktig svar

**A) Inspisere tilstand og gyldighet**

#### 2. Hvorfor riktig svar er riktig

Før bruk av verneutstyr skal du alltid inspisere tilstand, merking og gyldighet. Defekt PPE — hull i hansker, sprukket visir, utløpt testdato — gir falsk trygghet som er farligere enn å ikke bruke utstyr. Inspeksjon tar sekunder og kan redde liv.

#### 3. Hva konseptet betyr

Inspeksjon av verneutstyr inkluderer visuell kontroll for skader, sjekk av CE-merking og spesifikasjonsetiketter, og kontroll av at utstyr ikke er utløpt dersom det har testdatoer (f.eks. isolerte hansker etter IEC 60903). Utstyr som ikke passerer inspeksjon tas ut av bruk og erstattes.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren tar frem isolerte hansker fra verktøykassa. Før bruk: hold dem opp mot lys og sjekk for hull, kontroller testdato på etiketten, og kjenn etter at materialet er intakt. Hannske med hull kastes. Nye hansker er billige — ulykken er dyr. Vernebriller sjekkes for riper som svekker sikt og beskyttelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bruke det uten kontroll hvis det ser rent ut» virker tilstrekkelig fordi rent utstyr ser brukbart ut. Renhet er irrelevant for elektrisk isolasjon — et rent hull i hanskens isolasjon er like farlig som et skittent ett.

#### 6. Hvorfor de andre svarene er feil

- **B) Bruke det uten kontroll hvis det ser rent ut** — Å bruke utstyr fordi det ser rent ut er utilstrekkelig. Rent og fungerende er ulike ting — sjekk isolasjon, merking og holdbarhet, ikke bare renhet.
- **C) Dele med kollega uten merking** — Dele PPE med kollega uten merking og kontroll betyr at ingen vet hva utstyret har vært utsatt for — ukjent slitasje og risiko.
- **D) Lagre det sammen med skarpe verktøy** — Lagring med skarpe verktøy kan lage mikrohull i hanskeisolasjon som ikke sees uten nøye inspeksjon, men som svekker den elektriske beskyttelsen vesentlig.

#### 7. Huskeregel

Hvis du tar frem verneutstyr: inspiser det alltid — hull, sprekker, utløpt dato. Defekt PPE kastes, ikke brukes.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/verneutstyr` — Personlig verneutstyr
**Utvidet teori:** Leksjon *verneutstyr*
**Kompetansemål:** K04
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 35

---

### Spørsmål 36

**Spørsmål:** Vernesko på byggeplass er:

**Alternativer:**
- **A)** Grunnleggende PPE
- **B)** Valgfritt for korte oppdrag
- **C)** Kun nødvendig ved høyspenning
- **D)** Erstattet av vanlige joggesko utendørs

#### 1. Riktig svar

**A) Grunnleggende PPE**

#### 2. Hvorfor riktig svar er riktig

Vernesko er grunnleggende PPE på alle byggeplasser og er obligatorisk — ikke valgfritt. De beskytter mot fallende gjenstander, stikk gjennom sålen og sklisikring. HMS-regelverket gir ingen unntak for «korte oppdrag», og brudd på kravet er et avvik i internkontrollen.

#### 3. Hva konseptet betyr

Vernesko er merket etter EN ISO 20345. S3-klassen (vanligst) har forsterket tåhette, punkteringsbestandig såle og sklisikring. Disse egenskapene gir beskyttelse mot de typiske byggeplassfarer: nedfallende redskaper, spikre i gulv og glatt underlag. Joggesko og sneakers oppfyller ikke noen av disse kravene.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren ankommer et nybygg for å trekke kabel i etasjedekkene. Byggelederen kontrollerer ved inngangen: riktige vernesko, hjelm og refleksvest. Har montøren bare sneakers, stoppes arbeidet til riktig utstyr er på plass. Regelen gjelder fra første steg inn på byggeplassen — uansett om jobben tar fem minutter.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Valgfritt for korte oppdrag» virker rimelig — en rask jobb på fem minutter, er da vernesko nødvendig? Ja. HMS-kravene har ingen «under X minutter»-unntak. Fallende gjenstand tar like lang tid å forårsake skade uavhengig av oppdragets varighet.

#### 6. Hvorfor de andre svarene er feil

- **B) Valgfritt for korte oppdrag** — Korte oppdrag fritar ikke fra HMS-krav. En fallende drill tar 0,1 sekunder å skade en usikret fot — uavhengig av om du er der fem minutter eller fem timer.
- **C) Kun nødvendig ved høyspenning** — Vernesko gjelder all bygge- og anleggsvirksomhet — ikke bare ved høyspenning. Lavspenning og mekanisk fare eksisterer uavhengig av spenningsnivå.
- **D) Erstattet av vanlige joggesko utendørs** — Vanlige joggesko mangler tåhette og punkteringsbestandig såle. De er ikke godkjent verneutstyr på byggeplass etter noen HMS-standard.

#### 7. Huskeregel

Hvis du er på byggeplass: vernesko er obligatorisk fra første steg. Ingen unntak for korte oppdrag.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/verneutstyr` — Personlig verneutstyr
**Utvidet teori:** Leksjon *verneutstyr*
**Kompetansemål:** K04
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 36

---

### Spørsmål 37

**Spørsmål:** Første tiltak ved strømgjennomgang er:

**Alternativer:**
- **A)** Slå av strømmen / skille offeret fra spenning
- **B)** Gi vann for å «lade ut» kroppen
- **C)** Berøre offeret for å vurdere puls
- **D)** Flytte offeret umiddelbart uten å sikre strøm

#### 1. Riktig svar

**A) Slå av strømmen / skille offeret fra spenning**

#### 2. Hvorfor riktig svar er riktig

Det første tiltaket ved strømgjennomgang er å fjerne spenningskilden eller skille offeret fra den — uten selv å bli offer. Berøring av et offer som fortsatt er koblet til spenning gjør redderen til offer nummer to. Bruk av isolert gjenstand, avstand, eller å slå av strøm er alternativene.

#### 3. Hva konseptet betyr

Ved strømgjennomgang holder muskelkramper offeret fast i spenningskilden. Redderen kan ikke berøre offeret direkte uten risiko. Prioritet: sikre strøm fra kilden (slå av bryter, utløs vern, trekk støpsel) eller skille med et isolerende objekt. Deretter vurder pust, ring 113, start HLR om nødvendig.

#### 4. Praktisk eksempel fra elektrikerfaget

En montør får strøm fra et defekt skjøtelederstikk og klarer ikke slippe. Kollegaen slår umiddelbart av stikkontakten i veggen — strøm borte — og deretter vurderes pust og 113 ringes. Hadde kollegaen tatt tak i montørens arm, ville kollegaen fått strøm gjennom seg selv.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Berøre offeret for å vurdere puls» virker som riktig førstehjelp. Det er riktig — etter at strøm er fjernet. Å vurdere puls på et offer som fortsatt er koblet til spenning gir strømgjennomgang til deg. Strøm av alltid først.

#### 6. Hvorfor de andre svarene er feil

- **B) Gi vann for å «lade ut» kroppen** — Å gi vann for å «lade ut» kroppen er en farlig folkemyte. Vann leder strøm og forvandler hjelpen til en ytterligere fare. Fjern strøm fra kilden.
- **C) Berøre offeret for å vurdere puls** — Å berøre offer som fortsatt er koblet til spenning vil gi strømgjennomgang til redderen og gjøre situasjonen dobbelt så farlig. Aldri berør før strøm er av.
- **D) Flytte offeret umiddelbart uten å sikre strøm** — Å flytte offer uten å sikre strøm betyr at spenningskilden fortsatt er aktiv. Offer kan fortsatt ha spenning i kroppen, og berøring er farlig.

#### 7. Huskeregel

Hvis noen får strøm: slå av strøm først — berør aldri offer direkte før strøm er sikret borte.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/forstehjelp-strom` — Førstehjelp ved strømgjennomgang
**Utvidet teori:** Leksjon *forstehjelp-strom*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 37

---

### Spørsmål 38

**Spørsmål:** Ved strømgjennomgang skal du ringe:

**Alternativer:**
- **A)** 113
- **B)** 110
- **C)** 1881
- **D)** Ingen

#### 1. Riktig svar

**A) 113**

#### 2. Hvorfor riktig svar er riktig

113 er det norske nødnummeret for medisinsk akutthjelp. Ved strømgjennomgang er det dette nummeret som brukes — ikke 110 (brann) og ikke politiet. Å ringe feil nummer forsinker livreddende hjelp. Nummeret må sitte automatisk.

#### 3. Hva konseptet betyr

Norske nødnumre: 113 medisinsk nød, 110 brannvesen, 112 politi (og europeisk nød). Ved strømgjennomgang er medisinsk nød alltid prioritet. Ring 113 umiddelbart etter at strøm er sikret borte og offer er fri fra spenning. Gi adresse, beskriv hendelsen, og følg instruksjoner fra AMK.

#### 4. Praktisk eksempel fra elektrikerfaget

Etter at kollegaen er skilt fra spenningskilden sjekker montøren pust. Ingen normal pust — ring 113, oppgi adresse og beskriv strømgjennomgang, start HLR etter instruksjoner fra AMK. Hold linjen åpen. AMK kan guide HLR i sanntid.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** 110 velges fordi det er et kjent nødnummer man husker fra brannøvelser. 110 er brannvesenet — ikke medisinsk nød. Strømgjennomgang krever medisinsk respons, og da er 113 det eneste riktige.

#### 6. Hvorfor de andre svarene er feil

- **B) 110** — 110 er brannvesenet. I nødsituasjoner med strømgjennomgang og potensielt hjertestans trenger du medisinsk personell — ring 113.
- **C) 1881** — 1881 er opplysningen/telefoni-katalogen — ikke et nødnummer i det hele tatt. Aldri relevant ved medisinsk nød.
- **D) Ingen** — Å ringe ingen er direkte livsfarlig. Strømgjennomgang kan gi hjertestans og skjulte skader som krever medisinsk behandling.

#### 7. Huskeregel

Hvis noen har fått strøm: 113 er nummeret for medisinsk nød. Husk: 110 = brann, 113 = medisin, 112 = politi.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/forstehjelp-strom` — Førstehjelp ved strømgjennomgang
**Utvidet teori:** Leksjon *forstehjelp-strom*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 38

---

### Spørsmål 39

**Spørsmål:** Person som har fått strømgjennomgang skal:

**Alternativer:**
- **A)** Alltid vurderes av helsepersonell
- **B)** Aldri til lege
- **C)** Kun sendes hjem uten kontroll
- **D)** Ignoreres hvis de kan gå

#### 1. Riktig svar

**A) Alltid vurderes av helsepersonell**

#### 2. Hvorfor riktig svar er riktig

Person som har fått strømgjennomgang skal alltid vurderes av helsepersonell — selv om de virker upåvirket og kan gå. Strøm kan gi indre forbrenninger, hjertearytmi og nerveskade som ikke vises umiddelbart. Skader kan opptre timer etter hendelsen.

#### 3. Hva konseptet betyr

Strøm gjennom kroppen kan forstyrre hjertets elektriske rytme (arytmi), gi forbrenning langs strømbanen, skade nerver og muskler, og føre til nyresvikt i alvorlige tilfeller. Disse skadene er ikke alltid synlige på utsiden. Medisinsk overvåking og EKG er nødvendig for å utelukke hjertepåvirkning.

#### 4. Praktisk eksempel fra elektrikerfaget

En montør arbeider ved 230 V og berører en spenningssatt leder. Han slipper raskt og virker normal — litt rystet, men kan gå. Kollegaen slår av strøm, ringer 113 og sørger for at offeret kjøres til legevakt. Legen tar EKG og blodprøver. Å sende ham hjem hadde vært livsfarlig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun sendes hjem uten kontroll» velges fordi offeret virker ok. Dette er en klassisk og farlig feil — et upåvirket offer etter strømgjennomgang er ikke nødvendigvis uskadt. Indre skader krever medisinsk vurdering, ikke sunn fornuft.

#### 6. Hvorfor de andre svarene er feil

- **B) Aldri til lege** — «Aldri til lege» er direkte livsfarlig råd. Strømgjennomgang er alltid en medisinsk hendelse som krever faglig vurdering.
- **C) Kun sendes hjem uten kontroll** — «Kun sendes hjem» kan koste liv. Arytmi og indre forbrenninger kan opptre timer etter hendelsen — i hjemmet, uten medisinsk overvåking.
- **D) Ignoreres hvis de kan gå** — Å ignorere offeret fordi de kan gå er alvorlig omsorgssvikt. Strøm er usynlig — skadene er det også.

#### 7. Huskeregel

Hvis noen har fått strøm: alltid til helsepersonell for vurdering — uansett om de virker uskadde og kan gå selv.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/forstehjelp-strom` — Førstehjelp ved strømgjennomgang
**Utvidet teori:** Leksjon *forstehjelp-strom*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 39

---

### Spørsmål 40

**Spørsmål:** HLR skal startes når:

**Alternativer:**
- **A)** Personen ikke puster normalt
- **B)** Personen har smerter i finger
- **C)** Personen er trøtt
- **D)** Personen ber om det uten nød

#### 1. Riktig svar

**A) Personen ikke puster normalt**

#### 2. Hvorfor riktig svar er riktig

HLR (hjerte-lungeredning) starter når en person ikke puster normalt. Ved strømgjennomgang kan hjertestans oppstå. Manglende normal pust er tegnet på at hjertet ikke pumper blod effektivt og at HLR er nødvendig for å holde offeret i live til ambulansen kommer.

#### 3. Hva konseptet betyr

Indikasjonen for HLR er fravær av normal pust etter strømgjennomgang eller annen hendelse. Sjekk: person reagerer ikke, puster ikke normalt (eventuelt snorkelyder). Ring 113, start HLR med 30 kompresjoner etterfulgt av 2 innblåsinger (eller kun kompresjoner). Fortsett til hjelp ankommer eller offeret begynner å puste normalt.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren finner kollegaen bevisstløs etter strømgjennomgang. Sjekker respons — ingen. Sjekker pust — ingen normal pust. Ringer 113, starter HLR umiddelbart: 30 hjertekompresjoner, 2 innblåsinger, gjentar. AMK-operatøren holder linjen åpen og gir instruksjoner. Dette er livreddende trening som gjelder i praksis.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Smerter i finger» velges fordi det høres ut som skade etter strøm. Smerter i finger er en skade som krever behandling — men ikke HLR. HLR starter kun ved fravær av normal pust. Forveksling kan gi unødvendig HLR eller — verre — utelatt HLR ved faktisk hjertestans.

#### 6. Hvorfor de andre svarene er feil

- **B) Personen har smerter i finger** — Smerter i finger er lokal skade som behandles som sår eller forbrenning. HLR er ikke indisert ved bevisst person med smerter.
- **C) Personen er trøtt** — Trøtthet etter strøm er mulig symptom, men ikke indikasjon for HLR. Fravær av normal pust er kriteriet.
- **D) Personen ber om det uten nød** — HLR skal aldri startes på bevisst person uten behov. Indikasjon er bevisstløs person uten normal pust — ikke verbal forespørsel.

#### 7. Huskeregel

Hvis du finner noen etter strøm: sjekk pust. Ingen normal pust → ring 113 og start HLR umiddelbart.

#### 8. Kobling til teori-leksjon

**Leksjon:** `sikkerhet/forstehjelp-strom` — Førstehjelp ved strømgjennomgang
**Utvidet teori:** Leksjon *forstehjelp-strom*
**Kompetansemål:** K03
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 40

---

### Spørsmål 41

**Spørsmål:** FEL gjelder for:

**Alternativer:**
- **A)** Elektriske lavspenningsanlegg
- **B)** Kun høyspenningsanlegg over 22 kV
- **C)** Kun tele- og datanett uten strøm
- **D)** Kun mobile batterianlegg

#### 1. Riktig svar

**A) Elektriske lavspenningsanlegg**

#### 2. Hvorfor riktig svar er riktig

FEL (Forskrift om elektriske lavspenningsanlegg) gjelder elektriske lavspenningsanlegg — bolig, næring og generelle installasjoner opp til fastsatt grense (typisk 1000 V AC). Dette er den sentrale forskriften for det meste av det elektrikere installerer daglig. Høyspenning er regulert av egne forskrifter.

#### 3. Hva konseptet betyr

FEL definerer krav til prosjektering, utførelse, drift og vedlikehold av lavspenningsanlegg. Virkeområdet er bredt: boliger, kontorer, industri, yrkesbygg — alle med lavspenningsinstallasjoner. FEL er hjemmelsgrunnlaget for mye av det NEK 400 spesifiserer praktisk.

#### 4. Praktisk eksempel fra elektrikerfaget

Ny bolig med fordelingstavle, stikkontakter, belysningskurser, jordfeilbrytere og jordingssystem faller under FEL. Montøren må kjenne FEL fordi den definerer kravene til beskyttelse, dokumentasjon og samsvarserklæring ved ferdigstillelse. Uten FEL-kunnskap vet ikke montøren hva anlegget faktisk må oppfylle.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun høyspenningsanlegg over 22 kV» velges fordi «elektriske anlegg» høres teknisk og kraftig ut. FEL handler nettopp om lavspenning — det lavspente anlegget vi installerer i boliger og næringsbygg. Høyspenning har helt egne forskrifter.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun høyspenningsanlegg over 22 kV** — Høyspenning over 22 kV reguleres av egne forskrifter (FEH) — FEL gjelder lavspenning, typisk til 1000 V AC.
- **C) Kun tele- og datanett uten strøm** — Tele- og datainstallasjoner uten strømforsyning faller utenfor FELs kjernevirkeområde, selv om noen grensetilfeller kan finnes.
- **D) Kun mobile batterianlegg** — Mobile batterianlegg kan falle inn under FEL når de er del av et lavspenningsanlegg — men FEL er ikke avgrenset til dette.

#### 7. Huskeregel

Hvis du husker FEL: det gjelder lavspenningsanlegg — det meste av det en elektriker installerer i boliger og næringsbygg.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/fel-innledning` — FEL — virkeområde og definisjoner
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § fel-innledning
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 41

---

### Spørsmål 42

**Spørsmål:** Faglig arbeid på elektriske anlegg skal utføres av:

**Alternativer:**
- **A)** Registrert elvirksomhet
- **B)** Enhver uten krav
- **C)** Kun bruker
- **D)** Kun nettselskap

#### 1. Riktig svar

**A) Registrert elvirksomhet**

#### 2. Hvorfor riktig svar er riktig

Faglig arbeid på elektriske anlegg skal utføres av registrert elvirksomhet med ansvarlig person og nødvendig kompetanse. Ukyndig arbeid — uten registrering og faglig kompetanse — er forbudt for de fleste installasjonsarbeider. Dette er et krav i FEL og Elsikkerhetsloven.

#### 3. Hva konseptet betyr

Registrert elvirksomhet er en virksomhet godkjent av DSB (Direktoratet for samfunnssikkerhet og beredskap) med ansvarlig søker som har dokumentert faglig kompetanse. Faglig arbeid inkluderer installasjon, endring og vedlikehold. Bruker (boligeier) har kun begrenset rett til egeninnsats.

#### 4. Praktisk eksempel fra elektrikerfaget

Huseier ønsker ny kurs til garasjen. Han ringer en registrert elvirksomhet som sender en faglig kvalifisert montør. Montøren installerer kursen, måler og dokumenterer, og virksomheten utsteder samsvarserklæring. Huseier kan bytte lyspære selv — men ikke installere ny kurs.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Enhver uten krav» velges fordi begrenset egeninnsats finnes. Det er riktig at boligeier kan gjøre enkle ting — men faglig installasjonsarbeid krever registrert elvirksomhet. Grensen kan virke uklar, men faglig = registrert.

#### 6. Hvorfor de andre svarene er feil

- **B) Enhver uten krav** — Enhver uten krav er ukyndig arbeid og direkte brudd på FEL og Elsikkerhetsloven. Faglig installasjon krever kompetanse og registrering.
- **C) Kun bruker** — Bruker (boligeier) har begrenset rett til egeninnsats i egen bolig — men ikke til alle faglige installasjonsoppgaver. Det er ikke «kun bruker» som gjør alt.
- **D) Kun nettselskap** — Nettselskapet eier og drifter distribusjonsnettet — ikke installasjonen inne i bygget. Elvirksomheten installerer i bygget.

#### 7. Huskeregel

Hvis du spørres hvem som kan utføre faglig elektroarbeid: registrert elvirksomhet — ikke enhver, ikke bare bruker.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/fel-innledning` — FEL — virkeområde og definisjoner
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § fel-innledning
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 42

---

### Spørsmål 43

**Spørsmål:** Samsvarserklæring dokumenterer at:

**Alternativer:**
- **A)** Anlegg oppfyller krav
- **B)** Anlegg er gratis
- **C)** Anlegg er gammelt
- **D)** Anlegg ikke trenger vedlikehold

#### 1. Riktig svar

**A) Anlegg oppfyller krav**

#### 2. Hvorfor riktig svar er riktig

Samsvarserklæring er et juridisk dokument som erklærer at anlegget oppfyller kravene i FEL og NEK 400 ved ferdigstillelse eller ved vesentlig endring. Den er montørens og virksomhetens formelle bekreftelse på faglig utførelse. Uten samsvarserklæring mangler anlegget nødvendig dokumentasjon.

#### 3. Hva konseptet betyr

Samsvarserklæring utstedes av ansvarlig søker (registrert elvirksomhet) ved ferdigstillelse av nytt anlegg eller ved vesentlig endring av eksisterende. Den bekrefter at alle krav til beskyttelse, dimensjonering, jording og dokumentasjon er oppfylt. Kunden skal motta et eksemplar som del av leveransen.

#### 4. Praktisk eksempel fra elektrikerfaget

Etter nyinstallasjon av baderomsoppvarming med gulvvarme og ny kurs utsteder elvirksomheten samsvarserklæring. Huseier får kopi. Fem år senere skal boligen selges — eiendomsmegleren spør etter dokumentasjon. Samsvarserklæringen er bevis på at anlegget er faglig installert og lovlig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Anlegg er gratis» og «anlegg er gammelt» er distraktorer som spiller på at «samsvar» kan høres ut som noe annet. Samsvarserklæring handler utelukkende om kravoppfyllelse — ikke pris, alder eller vedlikehold.

#### 6. Hvorfor de andre svarene er feil

- **B) Anlegg er gratis** — Gratis og samsvar har ingenting med hverandre å gjøre. Samsvarserklæring er en teknisk og juridisk bekreftelse — ikke en prislapp.
- **C) Anlegg er gammelt** — Alder er irrelevant for samsvar. En ny installasjon kan mangle samsvarserklæring; en gammel kan ha en. Samsvar gjelder ved ferdigstillelse.
- **D) Anlegg ikke trenger vedlikehold** — Samsvarserklæring dokumenterer at kravene var oppfylt da anlegget ble levert — vedlikeholdsbehov i fremtiden er et separat spørsmål.

#### 7. Huskeregel

Hvis du installerer nytt anlegg eller gjør vesentlige endringer: samsvarserklæring er obligatorisk dokumentasjon til kunden.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/fel-innledning` — FEL — virkeområde og definisjoner
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § fel-innledning
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 43

---

### Spørsmål 44

**Spørsmål:** NEK 400 er:

**Alternativer:**
- **A)** Norm som viser hvordan FEL oppfylles praktisk
- **B)** Erstatning for arbeidsmiljøloven
- **C)** Valgfri veiledning uten teknisk status
- **D)** Norm kun for industrielle motoranlegg

#### 1. Riktig svar

**A) Norm som viser hvordan FEL oppfylles praktisk**

#### 2. Hvorfor riktig svar er riktig

NEK 400 er den norske normen som viser i praksis hvordan FEL-kravene oppfylles — med tabeller for strømføringsevne, dimensjoneringsregler, beskyttelsestiltak og installasjonsmetoder. FEL angir hva som kreves; NEK 400 sier konkret hvordan du gjør det. Uten NEK 400-kunnskap er det vanskelig å vite om en installasjon faktisk oppfyller lovkravene.

#### 3. Hva konseptet betyr

NEK 400 er Norges nasjonale norm for lavspenningsinstallasjoner, basert på IEC 60364. Den er normativ referanse i FEL og regnes som den tekniske metoden for å oppfylle forskriftskravene. NEK 400 brukes ved prosjektering, utførelse og verifikasjon. Nytt sett utgis jevnlig — siste versjon er den gjeldende.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dimensjonerer en ny kurs til en varmepumpe. NEK 400 gir tabeller for tillatt strømbelastning per kabeltype og installasjonsmetode. Montøren velger 3G4 kabel etter tabellene, og B20-automat som oppfyller koordineringskravet Iz ≥ In ≥ Ib. Dette er NEK 400 i daglig bruk.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Valgfri veiledning uten teknisk status» velges fordi normer høres ut som anbefalinger man kan ignorere. NEK 400 er normativ referanse for FEL-oppfyllelse — å ignorere den betyr i praksis å ikke kjenne til hvordan kravene oppfylles.

#### 6. Hvorfor de andre svarene er feil

- **B) Erstatning for arbeidsmiljøloven** — NEK 400 omhandler elektriske installasjoner — ikke arbeidsmiljøforhold. Arbeidsmiljøloven og internkontrollforskriften er separate regelverk.
- **C) Valgfri veiledning uten teknisk status** — NEK 400 er normativ referanse med sterk juridisk forankring i FEL — ikke valgfri brosjyre. Brudd på NEK 400 er i praksis brudd på FEL.
- **D) Norm kun for industrielle motoranlegg** — NEK 400 gjelder hele lavspenningsinstallasjoner i alle bygningstyper — bolig, kontor og industri — ikke bare motorer.

#### 7. Huskeregel

Hvis du spørres om NEK 400: det er normen som viser how du oppfyller FEL-kravene i praksis. FEL = krav, NEK 400 = metode.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/fel-innledning` — FEL — virkeområde og definisjoner
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § fel-innledning
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 44

---

### Spørsmål 45

**Spørsmål:** Grunnleggende beskyttelse mot sjokk inkluderer:

**Alternativer:**
- **A)** Isolasjon og kapsling
- **B)** Kun maling
- **C)** Kun merking
- **D)** Ingen tiltak

#### 1. Riktig svar

**A) Isolasjon og kapsling**

#### 2. Hvorfor riktig svar er riktig

Grunnleggende beskyttelse mot elektrisk sjokk skal hindre berøring av spenningssatte deler under normal drift. Dette oppnås gjennom isolasjon av ledere og kapsling av utstyr. Uten disse barrierene kan hvem som helst ved en feiltakelse berøre spenningssatte deler. Isolasjon og kapsling er ikke valg — de er obligatoriske basistiltak.

#### 3. Hva konseptet betyr

Grunnleggende beskyttelse (tidl. 'direkte berøringsbeskyttelse') er det første forsvarslagene. Isolasjon på ledere hindrer berøring av kobber under plast. Kapsling på utstyr hindrer innsetting av fingre eller gjenstander. Feilbeskyttelse (f.eks. RCD, automatisk utkobling) er det andre laget og griper inn ved isolasjonssvikt.

#### 4. Praktisk eksempel fra elektrikerfaget

Stikkontakten du setter inn plassen i veggen har isolerte ledere bak plastfronten — det er grunnleggende beskyttelse. Når isolasjon svikter (fukt, alder, mekanisk skade) og du berører metallkapslingen, er det 30 mA jordfeilvernet som griper inn — det er feilbeskyttelse. Begge lag er nødvendige.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun merking» velges fordi merking er tydelig og viktig som informasjon. Advarselsmerking hindrer ikke fysisk berøring. Grunnleggende beskyttelse er fysiske barrierer — isolasjon og kapsling — ikke informasjonsskilt.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun maling** — Maling alene er ikke godkjent isolasjonstiltak. Isolasjon krever testet og klassifisert materiale — ikke overflatebehandling.
- **C) Kun merking** — Merking informerer brukere om fare, men hindrer ikke at en person berører spenningssatte deler. Merking er supplement — ikke beskyttelse.
- **D) Ingen tiltak** — Ingen tiltak er direkte brudd på FEL og NEK 400. Grunnleggende beskyttelse er obligatorisk for alt elektrisk utstyr.

#### 7. Huskeregel

Hvis du tenker på grunnleggende sjokk-beskyttelse: isolasjon av ledere + kapsling av utstyr. Det er de fysiske barrierene — ikke skilting.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk` — Beskyttelse mot elektrisk sjokk
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § beskyttelse-sjokk
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 45

---

### Spørsmål 46

**Spørsmål:** Feilbeskyttelse i TN-anlegg omfatter blant annet typisk:

**Alternativer:**
- **A)** Automatisk utkobling ved jordfeil
- **B)** Kun synlig advarselsmerking
- **C)** Kun bruk av 230 V i alle soner
- **D)** Kun ekstra tykk kabel uten vern

#### 1. Riktig svar

**A) Automatisk utkobling ved jordfeil**

#### 2. Hvorfor riktig svar er riktig

Feilbeskyttelse i TN-anlegg skal sikre at en farlig situasjon — isolasjonssvikt som gir spenning på berørbare deler — kobles ut automatisk og raskt. Automatisk utkobling via jordfeilvern (RCD) og god PE-forbindelse er det sentrale tiltaket. Uten dette vil en person som berører defekt utstyr ikke beskyttes.

#### 3. Hva konseptet betyr

I TN-system skal jordfeil utløse automatisk utkobling innen kravtid fastsatt i NEK 400. Jordfeilvern (RCD med 30 mA) er vanligst i bolig. Feilstrøm returnerer via PE og utløser RCD. TN-S gir best separasjon mellom N og PE. Manglende utkobling betyr at spenning forblir på berørbare deler.

#### 4. Praktisk eksempel fra elektrikerfaget

Vaskemaskinen i kjelleren har slitt kabel — fase berører metallkabinettet. Kunden berører maskinen og blir eksponert for spenning. Dersom 30 mA RCD er installert, kobler den ut på under 40 ms og begrenser strømgjennomgangen. Uten RCD er kunden eksponert til vernet utløser, noe som kan ta mye lenger tid.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Synlig advarselsmerking» velges fordi merking er en kjent HMS-tiltak. Advarselsmerking er ikke feilbeskyttelse — det er informasjon. Feilbeskyttelse er noe som faktisk kobler ut spenningen ved isolasjonssvikt.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun synlig advarselsmerking** — Advarselsmerking informerer, men beskytter ikke. Feilbeskyttelse er aktiv utkobling — ikke passiv informasjon til brukere.
- **C) Kun bruk av 230 V i alle soner** — 230 V i alle soner bryter NEK 400-kravene for våtrom. Det er ikke et beskyttelsestiltak — det er et krav om tilpasset spenningsnivå.
- **D) Kun ekstra tykk kabel uten vern** — Tykk kabel begrenser spenningsfall, men er ikke feilbeskyttelse. RCD og PE er nødvendige komponenter i feilbeskyttelsessystemet.

#### 7. Huskeregel

Hvis du tenker på feilbeskyttelse i TN-anlegg: automatisk utkobling via RCD (jordfeilvern) ved jordfeil er kjernen.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk` — Beskyttelse mot elektrisk sjokk
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § beskyttelse-sjokk
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 46

---

### Spørsmål 47

**Spørsmål:** SELV er:

**Alternativer:**
- **A)** Sikker ekstra lav spenning
- **B)** Alltid 230 V
- **C)** Samme som PEN
- **D)** Kun for motor

#### 1. Riktig svar

**A) Sikker ekstra lav spenning**

#### 2. Hvorfor riktig svar er riktig

SELV (Safety Extra Low Voltage — sikker ekstra lav spenning) er et beskyttelsestiltak der spenningen er så lav at direkte berøring ikke medfører farlig sjokk under normale betingelser og ved isolasjonssvikt. Typisk ≤ 50 V AC, og ≤ 12 V AC i sone 0 i våtrom. Strøm fra separat transformator med dobbelt isolasjon.

#### 3. Hva konseptet betyr

SELV er et av beskyttelsestiltakene i NEK 400 for situasjoner der lavere spenning er nødvendig, for eksempel i våtrom og lekeapparater. SELV-krets har isolert strømsystem (separat fra jordede deler), og spenningen holdes lav nok til at strøm gjennom kroppen ikke er farlig. PELV er en variant med jording av en pol.

#### 4. Praktisk eksempel fra elektrikerfaget

Downlights i dusjsonen (sone 1) krever SELV 12 V via en separat sikkerhetstransformator. 230 V er forbudt i sone 0 og sone 1 i norske våtrom. Montøren installerer en SELV-krets med transformator plassert utenfor våtsonen, og kun 12 V-ledere går inn i sonen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Alltid 230 V» velges fordi det er norsk standardspenning og det man er vant til. SELV er nettopp det motsatte — definert av at spenningen er LAVERE enn normalt, og spesielt brukt der 230 V er forbudt som i sone 0 og 1 i våtrom.

#### 6. Hvorfor de andre svarene er feil

- **B) Alltid 230 V** — 230 V er standard nettspenning — det er det SELV beskytter mot i farlige soner. SELV er lav spenning, typisk 12–50 V, ikke nettspennning.
- **C) Samme som PEN** — PEN er kombinasjonen av nøytral- og jordleder i inntakssystemet — ikke et beskyttelsestiltak. Forveksling av PEN og SELV er en faktafeil.
- **D) Kun for motor** — SELV brukes i mange situasjoner utover motorer: våtrom, leker, porttelefoner, medisinsk utstyr, etc.

#### 7. Huskeregel

Hvis du ser SELV: sikker ekstra lav spenning — typisk 12–50 V fra separat transformator. Brukes der 230 V er forbudt.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk` — Beskyttelse mot elektrisk sjokk
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § beskyttelse-sjokk
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 47

---

### Spørsmål 48

**Spørsmål:** Dobbelt eller forsterket isolasjon er:

**Alternativer:**
- **A)** Beskyttelsestiltak
- **B)** Kun dekor
- **C)** Kun for høyspenning uten regler
- **D)** Forbudt

#### 1. Riktig svar

**A) Beskyttelsestiltak**

#### 2. Hvorfor riktig svar er riktig

Dobbelt eller forsterket isolasjon er et etablert og godkjent beskyttelsestiltak i henhold til FEL og NEK 400. Klasse II-utstyr har to isolasjonslag mellom spenningssatte deler og berørbare overflater — slik at svikt i første lag ikke gir farlig spenning utenpå. PE er ikke nødvendig i slike konstruksjoner.

#### 3. Hva konseptet betyr

Klasse II-utstyr er merket med symbol for to kvadrater (□□). Det har enten to separate isolasjonslag (dobbelt isolasjon) eller ett lag med ekvivalent tykkelse (forsterket isolasjon). Typiske eksempler: håndverktøy, ladekabler, elektrisk hårtørker. Forveksles gjerne med klasse I som krever PE.

#### 4. Praktisk eksempel fra elektrikerfaget

En sirkelsag merket med to kvadrater er klasse II — den trenger ikke PE-tilkobling. Montøren kan bruke den med forlengelsesledning uten jord. En vinkelslipper uten klasse II-merking trenger PE. Å vite forskjellen er viktig ved valg av forlengelsesledning og kontroll av utstyr på byggeplass.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Forbudt» velges fordi to isolasjonslag virker overdrevet og mistenkelig. Tvert imot — dobbelt isolasjon er et anerkjent og vidt utbredt beskyttelsesdesign som eksplisitt er godkjent i FEL og NEK 400 som alternativ til PE.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun dekor** — Dobbelt isolasjon er et teknisk beskyttelsestiltak med dokumentert effekt — ikke estetisk dekor på utstyr.
- **C) Kun for høyspenning uten regler** — Det finnes detaljerte og strenge regler for dobbelt isolasjon i lavspenning. Klasse II er standardisert i IEC 60335 og mange andre normer.
- **D) Forbudt** — Dobbelt isolasjon er lovlig, vanlig og anbefalt i mange brukstilfeller. Det er ikke forbudt.

#### 7. Huskeregel

Hvis du ser to kvadrater (□□) på utstyr: klasse II, dobbelt isolasjon — ingen PE nødvendig. Godkjent beskyttelsestiltak.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk` — Beskyttelse mot elektrisk sjokk
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § beskyttelse-sjokk
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 48

---

### Spørsmål 49

**Spørsmål:** Overstrømsvern skal beskytte mot:

**Alternativer:**
- **A)** Overlast og kortslutning
- **B)** Kun overspenning fra lyn
- **C)** Kun jordfeil uten overstrøm
- **D)** Kun spenningsfall i lange kurser

#### 1. Riktig svar

**A) Overlast og kortslutning**

#### 2. Hvorfor riktig svar er riktig

Overstrømsvern (automatsikringer og smeltesikringer) beskytter mot to typer overstrøm: overlast (for høy strøm over tid, som overbelaster kabel termisk) og kortslutning (momentan svært høy strøm ved direkte forbindelse mellom fase og nøytral). Disse er ulike farer med ulike vernmekanismer.

#### 3. Hva konseptet betyr

Automatbrytere (MCB) har to utløsemekanismer: termisk (bimetallelement) for overlast over tid, og magnetisk (spole) for kortslutning momentant. Smeltesikringer smelter ved overstrøm. RCD (jordfeilvern) er et separat prinsipp som reagerer på differansestrøm — ikke overstrøm. Disse kan kombineres men er ikke det samme.

#### 4. Praktisk eksempel fra elektrikerfaget

En B16-automat på stuekursen beskytter mot overlast om du kobler for mange varmeovner (f.eks. 20 A over tid), og mot kortslutning om en kabel borer gjennom en vegg (momentan høy strøm). Begge tilfeller løses av overstrømsvernet. En jordfeil uten overstrøm krever et RCD i tillegg.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun jordfeil uten overstrøm» velges fordi jordfeilbeskyttelse er et nærliggende tema. Overstrømsvern og jordfeilvern er fundamentalt ulike — overstrøm er for mye strøm totalt, jordfeil er lekkasje til jord. Forveksling her er en gjenganger på eksamen.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun overspenning fra lyn** — Overspenning fra lyn beskyttes med dedikerte overspenningsvern (SPD/OV) — ikke overstrømsvern. Overstrøm handler om strømmengde, ikke spenningsnivå.
- **C) Kun jordfeil uten overstrøm** — Jordfeil uten overstrøm beskyttes med RCD (jordfeilvern som måler differansestrøm). Overstrømsautomaten alene reagerer ikke på rent jordfeil under nominell strøm.
- **D) Kun spenningsfall i lange kurser** — Spenningsfall bestemmer kabeldimensjon men utløser ikke overstrømsvern. Vern reagerer på strøm over nominell — ikke spenningsfall.

#### 7. Huskeregel

Hvis du tenker overstrømsvern: det beskytter mot overlast (for høy strøm over tid) og kortslutning (momentan ekstremstrøm). Jordfeil er noe annet — det er RCD.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse` — Overstrømsbeskyttelse
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § overstrom-beskyttelse
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 49

---

### Spørsmål 50

**Spørsmål:** B16 på automatsikring betyr typisk:

**Alternativer:**
- **A)** Kurve B, 16 A nominell strøm
- **B)** 16 kW
- **C)** 16 V
- **D)** 16 mm kabel alltid

#### 1. Riktig svar

**A) Kurve B, 16 A nominell strøm**

#### 2. Hvorfor riktig svar er riktig

B16 på automatsikring betyr to ting: kurve-karakteristikk B og nominell strøm In = 16 A. Bokstaven B angir utløsekurven (B-kurve kobler ut ved 3–5 × In magnetisk), og tallet 16 er grenseverdien i ampere. Feil tolkning her kan gi valg av feil vern til kursen.

#### 3. Hva konseptet betyr

Automatmerking følger IEC 60898: bokstav angir magnetisk utløsekarakteristikk (B = 3–5 × In, C = 5–10 × In, D = 10–20 × In), og tall angir nominell strøm In i ampere. B-kurve brukes til bolig og generell belastning. C-kurve til motorer med inrush. D-kurve til spesielle laster. In 16 A betyr vernet tåler 16 A kontinuerlig.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal velge vern til en ny belysningskurs med beregnet belastningsstrøm Ib = 10 A. Kabel 3G1,5 med Iz = 15,5 A. Riktig valg: B10 (Iz ≥ In ≥ Ib: 15,5 ≥ 10 ≥ 10). Velges B16 har In = 16 A som er ≤ Iz, men er overdimensjonert for lasten. Å lese B16 som «16 kW» ville gi feil dimensjonering.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «16 kW», «16 V» eller «16 mm kabel alltid» velges fordi tallet 16 er det eneste kjente de fester seg ved. B16 betyr kurve B + 16 A nominell strøm — bokstaven sier karakteristikk, tallet sier ampere. Effekt, spenning og kabel er helt andre størrelser.

#### 6. Hvorfor de andre svarene er feil

- **B) 16 kW** — 16 kW er effekt, ikke automatmerking. Effekten ved 16 A og 230 V er 230 × 16 = 3680 W — men det er ikke det B16 angir.
- **C) 16 V** — 16 V er spenning — irrelevant for automatmerking. Automaten velges etter strøm og last, ikke spenning.
- **D) 16 mm kabel alltid** — 16 mm² er tverrsnitt for kabel — ikke direkte bestemt av automatverdien alene. Koordinering Iz ≥ In avgjør valget.

#### 7. Huskeregel

Hvis du leser B16: kurve B + nominell strøm 16 A. Bokstav = kurvekarakteristikk, tall = ampere. Ikke effekt, ikke spenning.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse` — Overstrømsbeskyttelse
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § overstrom-beskyttelse
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 50

---

### Spørsmål 51

**Spørsmål:** Kortslutning gir:

**Alternativer:**
- **A)** Svært høy strøm på kort tid
- **B)** Ingen strøm
- **C)** Kun lav strøm over lang tid
- **D)** Kun høy spenning uten strøm

#### 1. Riktig svar

**A) Svært høy strøm på kort tid**

#### 2. Hvorfor riktig svar er riktig

Kortslutning oppstår når fase og nøytral kobles direkte med nær null motstand — strømmen eksploderer momentant til mange ganger nominell verdi. Dette betyr i praksis at automatsikringen må reagere på millisekunder med den magnetiske utløseren, ellers kan kabelen antenne eller utstyret ødelegges. Å forstå dette skiller kortslutning fra overlast på eksamen.

#### 3. Hva konseptet betyr

Dette betyr i praksis at kortslutning og overlast er to helt ulike feil. Overlast er for høy strøm over tid — kabelen varmes gradvis opp og termisk utløser reagerer. Kortslutning er momentan og ekstrem — motstanden nærmer seg null, strømmen blir enorm, og magnetisk utløser er eneste løsning. Hvis du forveksler disse to vil du velge feil verntype og responstid.

#### 4. Praktisk eksempel fra elektrikerfaget

Tenk deg at en montør skrur en løs kabelende i sikringsskapet og fase og nøytral berører hverandre. B16-automaten utløser med et klikk og lysglimt på millisekunder. Etterpå måler montøren med multimeter mellom L og N — lav ohm bekrefter kortslutning. Uten riktig vern ville kobberlederen i kabelen smeltet og brann kunne oppstått.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «lav strøm over lang tid» fordi de husker at overstrømsvern beskytter mot begge deler. Men kortslutning er det motsatte — plutselig og ekstrem strøm, ikke gradvis. Sjekk alltid: kortslutning = momentan og høy, overlast = gradvis og moderat.

#### 6. Hvorfor de andre svarene er feil

- **B) Ingen strøm** — Ingen strøm er fysisk umulig ved kortslutning — nettopp for mye strøm er problemet. Kortslutning gir maksimal strøm begrenset kun av kretsimpedans og vernets bryteevne, ikke null strøm.
- **C) Kun lav strøm over lang tid** — Lav strøm over lang tid er definisjonen på overlast, ikke kortslutning. Overlast utløser termisk del av vernet sakte; kortslutning utløser magnetisk del øyeblikkelig og gir en helt annen faresituasjon.
- **D) Kun høy spenning uten strøm** — Høy spenning uten strøm er det motsatte av kortslutning. Ved kortslutning er spenningen normal nettverdi, men strømmen er farlig høy fordi impedansen er nær null.

#### 7. Huskeregel

Hvis du ser kortslutning på eksamen: tenk momentan, ekstrem strøm — ikke gradvis. Overlast er gradvis, kortslutning er momentan.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse` — Overstrømsbeskyttelse
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § overstrom-beskyttelse
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 51

---

### Spørsmål 52

**Spørsmål:** Vern skal dimensjoneres i forhold til:

**Alternativer:**
- **A)** Kabel og belastning
- **B)** Kun farge
- **C)** Kun merke på verktøy
- **D)** Kun romstørrelse

#### 1. Riktig svar

**A) Kabel og belastning**

#### 2. Hvorfor riktig svar er riktig

Overstrømsvern dimensjoneres alltid etter to tekniske størrelser: kabelens tillatte strøm (Iz) og belastningens strøm (Ib). For stort vern gir for dårlig kabelbeskyttelse — kabelen kan overopphetes uten at vernet løser ut. For lite vern gir unødvendige utløsninger ved normal last. Koordinering mellom vern, kabel og belastning er kjernen i NEK 400 og en klassisk eksamenstema.

#### 3. Hva konseptet betyr

Dette betyr i praksis at montøren må beregne Ib (belastningsstrøm fra effekt og spenning), velge vern med In som passer, og verifisere at kabelen tåler In (Iz ≥ In ≥ Ib). Vernkarakteristikk B, C eller D velges ut fra lasttype. Hvis du dimensjonerer etter romstørrelse eller kabelens farge, er anlegget verken trygt eller forskriftsmessig.

#### 4. Praktisk eksempel fra elektrikerfaget

Tenk deg en montør som installerer komfyrkurs: komfyren tar 7200 W på 230 V = 31 A. Montøren velger 4 mm² kabel (Iz ~36 A) og B32 automatsikring. Stuekurs med 2000 W belastning (8,7 A) får 2,5 mm² og B16. Feil vernvalg her kan gi brann eller hyppige utfall.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater ser alternativene «farge» og «romstørrelse» og velger dem fordi de virker spesifikke. Husk: vern dimensjoneres alltid etter elektriske størrelser — strøm og kabelkapasitet — ikke estetikk eller rom.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun farge** — Kabelens isolasjonsfarge følger standard, men har absolutt null påvirkning på vernvalg. Dimensjonering baseres utelukkende på kabelens strømkapasitet Iz og belastningsstrøm Ib — ikke fargevalg.
- **C) Kun merke på verktøy** — Merke på verktøy er irrelevant for verndimensjonering. Det handler om Ib, Iz og In — elektriske størrelser beregnet fra belastning og kabeltype, ikke produsentpreferanser.
- **D) Kun romstørrelse** — Romstørrelse alene sier ingenting om elektrisk strømbehov. Det er antall og type forbrukere som bestemmer Ib, ikke kvadratmeter — en stor kjeller trenger ikke nødvendigvis stort vern.

#### 7. Huskeregel

Hvis du dimensjonerer vern: start med Ib (belastning), velg In (vern), kontroller Iz (kabel). Regelen er Iz ≥ In ≥ Ib.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse` — Overstrømsbeskyttelse
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § overstrom-beskyttelse
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 52

---

### Spørsmål 53

**Spørsmål:** RCD/HI måler:

**Alternativer:**
- **A)** Differansestrøm (lekkasje)
- **B)** Kun total strøm uten differanse
- **C)** Kun temperatur
- **D)** Kun luftfuktighet

#### 1. Riktig svar

**A) Differansestrøm (lekkasje)**

#### 2. Hvorfor riktig svar er riktig

RCD (jordfeilvern) er fundamentalt annerledes enn en automatsikring. Det måler ikke total strøm, men differansen mellom strøm inn og strøm ut på de strømførende lederne. Denne differansen avslører lekkasjestrøm til jord — som kan gå gjennom en person. 30 mA er standard personbeskyttelse fordi det er under den livsfarlige grensen for hjertestans.

#### 3. Hva konseptet betyr

Dette betyr i praksis at RCD har en ringkjernetransformator som summerer strømmene i L og N. Er de like, er differansen null og alt er greit. Lekker noe til jord via feil isolasjon eller via en person, er differansen plutselig 30 mA eller mer — og vernet utløser på under 40 ms. Overstrømsvern reagerer ikke på denne typen feil.

#### 4. Praktisk eksempel fra elektrikerfaget

Tenk deg en vaskemaskin med skadet kabel som lekker strøm til metallkabinettet. Noen berører maskinen og strøm går gjennom kroppen til gulvet. 30 mA RCD oppdager differansen og utløser på millisekunder — beskytter personen. Uten RCD ville automatsikringen (som kun reagerer ved mye høyere strøm) ikke utløse i tide.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater forveksler RCD med automatsikring og velger «total strøm». RCD måler differanse mellom inn og ut — ikke total strøm. Temperatur og fuktighet er distraktorer uten relevans for RCD-prinsippet.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun total strøm uten differanse** — Total strøm uten differanse er det automatsikringen overvåker. RCD reagerer spesifikt på lekkasje — differansen mellom strøm inn og ut — ikke det absolutte strømnivået i kretsen.
- **C) Kun temperatur** — Temperatur har ingen rolle i RCD-målingen. RCD reagerer utelukkende på elektrisk differansestrøm mellom L og N, ikke på omgivelsestemperatur eller varmeutvikling i utstyret.
- **D) Kun luftfuktighet** — Luftfuktighet påvirker ikke selve RCD-funksjonen direkte. Det er differansestrøm — elektrisk lekkasje til jord — som utløser vernet, ikke fuktighetsnivå i luften.

#### 7. Huskeregel

Hvis noen spør om RCD: differansestrøm (lekkasje) — ikke total strøm. RCD og automat beskytter mot ulike farer.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/jordfeil-rcd` — Jordfeil og RCD
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jordfeil-rcd
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 53

---

### Spørsmål 54

**Spørsmål:** Typisk personvern i bolig er RCD med:

**Alternativer:**
- **A)** 30 mA
- **B)** 300 A
- **C)** 30 A
- **D)** 3000 mA

#### 1. Riktig svar

**A) 30 mA**

#### 2. Hvorfor riktig svar er riktig

30 mA er standardverdien for personbeskyttelse i norske boliganlegg fordi det er under terskelen for livstruende hjertepåvirkning. Strøm over 30–50 mA som går gjennom brystet kan forårsake hjertestans. RCD-vernet reagerer raskt nok til å begrense eksponeringstiden. 300 mA brukes som brannvern på et overordnet nivå — ikke som personvern på enkelt kurser.

#### 3. Hva konseptet betyr

Dette betyr i praksis at det er en faktor 1000 forskjell mellom mA (milliampere) og A (ampere). Forveksler du disse på eksamen, er svaret alltid feil. 30 mA personvern utløser ved 30/1000 = 0,03 A lekkasje — en svært lav verdi som stopper sjokk. 300 mA er branngrense for hoved-RCD i store anlegg, ikke enkelt kursvern.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren installerer 30 mA RCD på bad og stue i boligen og merker hvert vern i kursfortegnelsen. Kunden informeres om å teste månedlig med testknappen. Hvis montøren ved feil skulle montere 300 mA RCD på personvernskurs, ville ikke vernet beskytte mot strømgjennomgang — farlig feil.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Alternativene 300 A og 30 A inneholder tallet 30 og kan virke riktige. Men RCD angis alltid i mA — milliampere — ikke A. 3000 mA = 3 A er alt for høyt for personbeskyttelse, 30 A er en automatsikrings nominelle strøm.

#### 6. Hvorfor de andre svarene er feil

- **B) 300 A** — 300 A er en overstrømsverdi som passer for store industrianlegg — fullstendig feil for RCD personvern. En slik RCD ville aldri utløse ved jordfeil på en person, noe som ville være livsfarlig.
- **C) 30 A** — 30 A er nominell strøm for en automatsikring — ikke RCD-følsomhet. Forveksling av enheter (A vs. mA) er en klassisk eksamensfeil som gir svar som er faktor 1000 for høyt.
- **D) 3000 mA** — 3000 mA er 3 A — alt for høyt for personbeskyttelse. Standard personvern er 30 mA, en faktor 100 lavere. Et 3000 mA-vern ville ikke reagere i tide ved strøm gjennom en persons kropp.

#### 7. Huskeregel

Hvis du ser RCD-spørsmål: personvern = 30 mA. Ikke miks mA og A — faktor 1000 forskjell.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/jordfeil-rcd` — Jordfeil og RCD
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jordfeil-rcd
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 54

---

### Spørsmål 55

**Spørsmål:** Jordfeil oppstår når strøm:

**Alternativer:**
- **A)** Lekker til jord via feil
- **B)** Kun går i nøytral planlagt
- **C)** Alltid er null
- **D)** Kun er DC

#### 1. Riktig svar

**A) Lekker til jord via feil**

#### 2. Hvorfor riktig svar er riktig

Jordfeil oppstår når strøm tar en uønsket vei til jord — typisk via skadet isolasjon, fukt, eller direkte berøring av en spenningssatt del. Dette er ikke planlagt drift, men en feiltilstand. RCD-vernet er designet spesifikt for å oppdage og bryte denne lekkasjestrømmen raskt, slik at personer og utstyr beskyttes.

#### 3. Hva konseptet betyr

Dette betyr i praksis at jordfeil er en uønsket strømvei fra aktiv leder (L) til jord via noe som ikke skal lede strøm. Normal strøm i nøytral er planlagt returvei — ikke jordfeil. Årsaker til jordfeil: slitt isolasjon, fukt i kabelinnføring, mekanisk skade, eller at noen berører spenningssatt del. Konsekvens uten vern: brann eller elektrisk sjokk.

#### 4. Praktisk eksempel fra elektrikerfaget

Tenk deg en eldre vaskemaskin med slitt kabel i kjelleren. Fukt trenger inn og strøm lekker via kabelmantel til gulvet. 30 mA RCD oppdager differansestrøm og utløser. Montøren måler isolasjon med megger og finner lav MΩ — bytter kabelen og verifiserer isolasjon før gjeninnkobling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun går i nøytral planlagt» beskrives som jordfeil — men det er normal drift. Jordfeil er uplanlagt lekkasje til jord, ikke planlagt returstrøm i N. Les alternativene nøye og tenk: er dette planlagt eller uønsket?

#### 6. Hvorfor de andre svarene er feil

- **B) Kun går i nøytral planlagt** — Planlagt strøm i nøytral er normal returvei i kretsen — absolutt ikke jordfeil. Jordfeil er uønsket lekkasje utenom planlagt strømbane, der strøm går via feil til jord i stedet for via N tilbake.
- **C) Alltid er null** — Strøm er sjelden null under drift. Jordfeil handler om feil strømvei og uønsket lekkasje til jord — ikke om fravær av strøm. Null strøm i kretsen er åpen krets, ikke jordfeil.
- **D) Kun er DC** — Jordfeil kan oppstå i både AC- og DC-anlegg. Det er ikke begrenset til likestrøm — AC jordfeil er faktisk vanligst i norske boliganlegg og det RCD-systemet er primært dimensjonert for.

#### 7. Huskeregel

Jordfeil = uønsket strøm til jord. Planlagt N-strøm er ikke jordfeil. Hvis du ser 'lekker til jord', tenk RCD.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/jordfeil-rcd` — Jordfeil og RCD
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jordfeil-rcd
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 55

---

### Spørsmål 56

**Spørsmål:** RCD testknapp skal brukes:

**Alternativer:**
- **A)** Regelmessig (typisk månedlig av bruker)
- **B)** Aldri
- **C)** Kun ved installasjon uten videre
- **D)** Kun når vernet er defekt

#### 1. Riktig svar

**A) Regelmessig (typisk månedlig av bruker)**

#### 2. Hvorfor riktig svar er riktig

RCD testknapp simulerer differansestrøm internt og kontrollerer at utløsemekanismen faktisk fungerer. NEK 400 og produsentene anbefaler månedlig test av bruker. Dette er viktig fordi RCD kan blokkeres mekanisk over tid og se intakt ut uten å fungere. Regelmessig test er det enkleste sikkerhetstiltaket huseier kan gjøre.

#### 3. Hva konseptet betyr

Dette betyr i praksis at testknappen ikke er et alternativ til å la elektriker verifisere anlegget — men det er et enkelt og effektivt vedlikeholdstiltak som alle kan gjøre. Vernet kan låse seg i «på»-posisjon uten å detektere feil. Testen tar fem sekunder og bekrefter at mekanisme og elektronikk responderer. Uteblitt utløsning = defekt vern, bytt umiddelbart.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren informerer kunden ved overtakelse: «Trykk testknappen på RCD i sikringsskapet en gang i måneden — vernet skal utløse og du reaktiverer det igjen.» Huseier logger dato. Ved utskiftning av bolig informeres ny eier om samme rutine. Et vern som ikke utløser ved test, byttes ut — ingen unntak.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «kun ved installasjon» fordi de tenker at elektriker allerede har testet det. Men RCD kan feile etter installasjon — regelmessig brukertest er separat krav for å oppdage dette over tid.

#### 6. Hvorfor de andre svarene er feil

- **B) Aldri** — Aldri teste er direkte imot anbefaling og sunn fornuft. RCD kan låse seg mekanisk uten synlig skade — uten regelmessig testknapp-bruk vet man ikke om vernet faktisk ville fungert ved en jordfeil.
- **C) Kun ved installasjon uten videre** — Test kun ved installasjon er langt fra tilstrekkelig. Løpende bruk over måneder og år kan degradere RCD-mekanismen — periodisk test avdekker dette i tide og forhindrer at en stille defekt oppstår.
- **D) Kun når vernet er defekt** — Vente til vernet åpenbart er defekt betyr at man aldri tester preventivt. Da er det stor sjanse for å ikke oppdage feilen før en farlig jordfeilsituasjon faktisk oppstår.

#### 7. Huskeregel

Hvis du installerer RCD: instruer kunde om månedlig testknapp-test. Uteblitt utløsning = defekt vern — bytt umiddelbart.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/jordfeil-rcd` — Jordfeil og RCD
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jordfeil-rcd
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 56

---

### Spørsmål 57

**Spørsmål:** IP-grad angir beskyttelse mot:

**Alternativer:**
- **A)** Faste partikler og vann
- **B)** Kun pris
- **C)** Kun spenning
- **D)** Kun strøm

#### 1. Riktig svar

**A) Faste partikler og vann**

#### 2. Hvorfor riktig svar er riktig

IP-grad (Ingress Protection) er en internasjonal kode som beskriver hvor godt en kapsling hindrer at partikler og vann trenger inn. Første siffer angir beskyttelse mot fast stoff (støv, fingre, verktøy), andre siffer angir vannbeskyttelse. Dette er avgjørende for å velge riktig utstyr til riktig rom — feil IP kan gi kortslutning, jordfeil eller brann.

#### 3. Hva konseptet betyr

Dette betyr i praksis at IP20 er vanlig innendørs i tørre rom (kun beskyttelse mot fingre), IP44 tåler sprut og brukes i våtrom og utendørs, og IPX7 tåler nedsenking. Montøren slår alltid opp i NEK 400-sonetabellen for å finne minimum IP per rom og sone. Pris, spenning og strøm har ingenting med IP-koden å gjøre.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal installere downlight i bad sone 1. NEK 400 krever minimum IP44. Han velger armatur merket IP44, monterer og dokumenterer. Et armatur merket IP20 ville vært lovstridig og farlig — fukt kunne trenge inn og gi jordfeil eller brann i tak.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater blander IP-grad med elektriske størrelser som spenning, strøm eller pris. IP beskriver utelukkende fysisk inntrengning av partikler og vann — ikke elektriske parametere.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun pris** — IP har absolutt ingenting med pris å gjøre. IP er en teknisk standardkode (IEC 60529) for kapslingstetthet mot støv og vann — ikke et kostnadsmål eller priskategori.
- **C) Kun spenning** — Spenning er en elektrisk størrelse målt i volt og angir potensialforskjell. IP angir derimot fysisk beskyttelse mot vanninntrengning og partikler — de to er helt urelaterte begreper.
- **D) Kun strøm** — Strøm måles i ampere og er en elektrisk størrelse som beskriver ladningsflyt. IP er en mekanisk og fysisk kapslingsklasse — de to tingene er fundamentalt separate og må ikke blandes.

#### 7. Huskeregel

Hvis du velger utstyr til våtrom eller utendørs: sjekk alltid IP-grad. Første siffer = støv/partikler, andre siffer = vann.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/rom-soner-ip` — Rom, soner og IP-grad
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § rom-soner-ip
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 57

---

### Spørsmål 58

**Spørsmål:** I våtrom sone 0 gjelder:

**Alternativer:**
- **A)** 230 V er forbudt — kun SELV ≤ 12 V AC
- **B)** Alle stikk uten krav
- **C)** Ingen regler
- **D)** Kun høyspenning

#### 1. Riktig svar

**A) 230 V er forbudt — kun SELV ≤ 12 V AC**

#### 2. Hvorfor riktig svar er riktig

Våtrom sone 0 er det innerste området — inne i selve dusjkabinen eller badekar. Her er risikoen for direkte vannkontakt maksimal. Derfor er 230 V absolutt forbudt i sone 0. Kun SELV (sikker ekstra lav spenning) med maks 12 V AC er tillatt. Dette er NEK 400 sitt strengeste sonekrav og en klassisk eksamenstema.

#### 3. Hva konseptet betyr

Dette betyr i praksis at våtrom deles i fire soner: 0 (inne i kar/dusj), 1 (over kar), 2 (60 cm ut fra dusjsone) og utenfor. Kravene er strengest i sone 0 og lempes gradvis utover. 230 V stikkontakter er forbudt i sone 0 og 1. SELV-transformatorer gir 12 V for dusjbelysning eller spesielle armaturer i sone 0.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren renoverer et bad. Kunden vil ha belysning inne i dusjkabinen. Montøren forklarer at 230 V er forbudt der — kun 12 V SELV-armatur er lovlig. Transformatoren plasseres utenfor sone 1. Feil installasjon med 230 V i sone 0 er et alvorlig avvik som gir ansvarsansvar og livsfare.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «ingen regler» eller «alle stikk uten krav» fordi de tror at sone 0 er «inne» og dermed «trygt». Faktisk er sone 0 det strengeste — ikke det mest liberale. Husk: jo nærmere vann, jo strengere krav.

#### 6. Hvorfor de andre svarene er feil

- **B) Alle stikk uten krav** — Stikkontakter i sone 0 er absolutt forbudt — langt fra «uten krav». 230 V i sone 0 er livsfarlig ved direkte vannkontakt og er direkte lovstridig etter NEK 400 kapittel 701.
- **C) Ingen regler** — Det finnes svært detaljerte regler for våtrom i NEK 400 kapittel 701. «Ingen regler» er direkte feil og farlig — soneinndelingen er obligatorisk grunnlagskunnskap for enhver montør.
- **D) Kun høyspenning** — Høyspenning i sone 0 er absurd og totalt forbudt. Sone 0 krever det laveste mulige spenningsnivået — 12 V SELV — ikke høyere. Høyere spenning = høyere risiko ved vannsplask.

#### 7. Huskeregel

Sone 0 = SELV ≤ 12 V AC, 230 V forbudt. Husk: strengere jo nærmere vann.

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/rom-soner-ip` — Rom, soner og IP-grad
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § rom-soner-ip
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 58

---

### Spørsmål 59

**Spørsmål:** IP44 betyr blant annet beskyttelse mot:

**Alternativer:**
- **A)** Sprut fra alle retninger
- **B)** Nedsenking i vann (IPX7)
- **C)** Kun støv uten vannbeskyttelse
- **D)** Eksplosive atmosfærer (ATEX)

#### 1. Riktig svar

**A) Sprut fra alle retninger**

#### 2. Hvorfor riktig svar er riktig

IP44 betyr: første siffer 4 = beskyttelse mot objekter > 1 mm og begrenset støv; andre siffer 4 = beskyttelse mot sprut fra alle retninger. Dette er standardkravet for sone 1 i våtrom og mange utendørsinstallasjoner. Å kjenne IP-kodens oppbygging er nødvendig for å velge riktig utstyr på eksamen og i felt.

#### 3. Hva konseptet betyr

Dette betyr i praksis at IP-kodens to siffer leses separat. Siffer 1: 0=ingen, 1=store gjenstander, 4=verktøy/ledninger, 6=støvtett. Siffer 2: 0=ingen, 4=sprut allretninger, 5=vannstråle, 7=nedsenking. IP44 er altså sprut (ikke nedsenking). IPX7 gjelder nedsenking — strengere enn IP44. ATEX er en helt annen standard for eksplosive atmosfærer.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren velger armatur til dusj sone 1 — sjekker at IP44 er påskrevet på armaturen. En armatur med bare IP20 er ulovlig der — fuktig luft og sprut ville trenge inn. IP65 (støvtett + vannstråle) er overkill men akseptabelt. IPX7 brukes for nedsenkbar belysning i bassenger.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger IPX7 (nedsenking) og tror det er det samme som sprut. Les begge sifrene! IP44 = sprut (siffer 4), IPX7 = nedsenking (siffer 7). ATEX gjelder kun eksplosive atmosfærer og er et eget fagfelt.

#### 6. Hvorfor de andre svarene er feil

- **B) Nedsenking i vann (IPX7)** — IPX7 beskriver nedsenking i vann opp til 1 meter — det er strengere enn IP44 sprutbeskyttelse og gjelder bassenger og undervannsutstyr, ikke standard bad sone 1.
- **C) Kun støv uten vannbeskyttelse** — Kun støv uten vann ville vært IP4X (manglende andre siffer). IP44 har eksplisitt vannsiffer 4 som angir sprutbeskyttelse fra alle retninger — begge sifrene er relevante.
- **D) Eksplosive atmosfærer (ATEX)** — ATEX er en standard for utstyr i eksplosive atmosfærer (brennbare gasser og støv) — et helt eget fagfelt uten sammenheng med IP-kode for våtrom eller standard installasjoner.

#### 7. Huskeregel

IP44 = sprut fra alle retninger. Husk: andre siffer 4 = sprut, 7 = nedsenking. Les begge sifrene!

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/rom-soner-ip` — Rom, soner og IP-grad
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § rom-soner-ip
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 59

---

### Spørsmål 60

**Spørsmål:** Utendørs utstyr bør typisk ha:

**Alternativer:**
- **A)** Høyere IP-grad enn innendørs tørt rom
- **B)** Lavere IP enn innendørs
- **C)** IP00
- **D)** Ingen kapsling

#### 1. Riktig svar

**A) Høyere IP-grad enn innendørs tørt rom**

#### 2. Hvorfor riktig svar er riktig

Utendørs utstyr utsettes for regn, sludd, snø, støv, insekter og temperatursvingninger. Innendørs tørt rom krever typisk bare IP20. Utendørs trenger utstyret høyere IP — minimum IP44 for veggstikk, IP65 for fasadelamper i utsatt posisjon. Feil IP utendørs fører til fuktinntrengning, kortslutning og brann.

#### 3. Hva konseptet betyr

Dette betyr i praksis at miljøet alltid styrer minimum IP-krav. Tørt innerom: IP20. Fuktig rom eller utendørs: IP44 minimum. Marint miljø eller nedsunket: IP67–IP68. Montøren leser alltid miljøbeskrivelse og velger IP deretter. Å montere IP20 utendørs er en typisk nybegynnerfeil som kan gi alvorlig feil.

#### 4. Praktisk eksempel fra elektrikerfaget

Kunde vil ha stikkontakt på terrasseveggen. Montøren velger veggboks og stikkontakt merket IP44, med lokk som beskytter mot sprut. Hagelampe på pergola velges med IP65 for full beskyttelse mot regn og støv. En IP20 stikkontakt utendørs ville blitt fylt med vann ved første regnvær — kortslutning og brannfare.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «lavere IP» eller «IP00» fordi de ikke tenker på miljøet. Utendørs betyr alltid høyere IP enn innendørs tørt rom — aldri lavere. Tenk: hva utsettes utstyret for?

#### 6. Hvorfor de andre svarene er feil

- **B) Lavere IP enn innendørs** — Lavere IP utendørs enn innendørs er direkte farlig feil — fukt, partikler og regn trenger inn og gir kortslutning eller jordfeil. Utendørs krever alltid høyere, ikke lavere beskyttelse enn innendørs.
- **C) IP00** — IP00 gir absolutt ingen beskyttelse mot hverken støv eller vann — totalt uakseptabelt utendørs og faktisk uegnet overalt unntatt i svært beskyttede, tørre, utilgjengelige rom.
- **D) Ingen kapsling** — Ingen kapsling utendørs er livsfarlig — regn, fukt og insekter ville trenge direkte inn i spenningssatte deler og skape kortslutning, jordfeil eller berøringsfare for brukere.

#### 7. Huskeregel

Utendørs = alltid høyere IP enn innendørs tørt rom. Tenk: hva utsettes utstyret for i dette miljøet?

#### 8. Kobling til teori-leksjon

**Leksjon:** `fel-forskrifter/rom-soner-ip` — Rom, soner og IP-grad
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § rom-soner-ip
**Kompetansemål:** K02
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 60

---

### Spørsmål 61

**Spørsmål:** For isolasjonsmåling brukes typisk:

**Alternativer:**
- **A)** Isolasjonstester (megger)
- **B)** Kun ohmmeter på live kurs
- **C)** Kun termometer
- **D)** Kun barometer

#### 1. Riktig svar

**A) Isolasjonstester (megger)**

#### 2. Hvorfor riktig svar er riktig

Isolasjonstesting med megger (isolasjonstester) er obligatorisk ved ferdigstillelse av nye anlegg og ved feilsøking. Megger påfører høy DC testspenning (typisk 500 V) på avspent kurs og måler resulterende strøm — resultatet gis i MΩ. Et vanlig ohmmeter kan ikke brukes på live kurs, og ville heller ikke avsløre svak isolasjon som bare viser seg under høy spenning.

#### 3. Hva konseptet betyr

Dette betyr i praksis at megger er det eneste riktige verktøyet for isolasjonsmåling. Den er designet for å stresse isolasjonen med høy spenning og avdekke svakheter som ikke er synlige med lavere spenning. Termometer og barometer er instrumenter for temperatur og lufttrykk — uten relevans for elektrisk isolasjon.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren avslutter installasjon av ny bolig. Før innkobling måler han isolasjon mellom L og PE på alle kurser med 500 V megger — minimum 1 MΩ kreves. Kurs med 0,3 MΩ feilsøkes videre. Alle resultater dokumenteres i protokoll og legges ved samsvarserklæringen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «ohmmeter på live kurs» fordi ohmmeter måler motstand. Men ohms-modus på live kurs er farlig og gir upålitelig resultat — isolasjon måles med megger på avspent kurs. Termometer og barometer er åpenbare distraktorer.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun ohmmeter på live kurs** — Ohmmeter på live kurs kan kortslutte internt i instrumentet og skade både meter og person. Isolasjonsmåling krever spesialisert megger med høy DC testspenning på et komplett avspent anlegg.
- **C) Kun termometer** — Termometer måler temperatur i grader Celsius og brukes i HVAC og temperaturlogging — det har absolutt ingen funksjon for måling av elektrisk isolasjonsmotstand i kabler og ledere.
- **D) Kun barometer** — Barometer måler lufttrykk i pascal eller millibar og brukes i meteorologi og HVAC — fullstendig irrelevant for elektrisk isolasjonsmåling og feilsøking av kabler og anlegg.

#### 7. Huskeregel

Isolasjonsmåling = megger på avspent kurs. Aldri ohms-modus live. Dokumenter alltid i protokoll.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/maleinstrumenter` — Måleinstrumenter og valg
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § maleinstrumenter
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 61

---

### Spørsmål 62

**Spørsmål:** Multimeter brukes blant annet til:

**Alternativer:**
- **A)** Spenning, strøm og motstand
- **B)** Kun jordingsmotstand uten riktig instrument
- **C)** Kun fukt
- **D)** Kun trykk

#### 1. Riktig svar

**A) Spenning, strøm og motstand**

#### 2. Hvorfor riktig svar er riktig

Multimeter er standardinstrumentet for daglig elektrikerarbeid og måler spenning (V), strøm (A) og motstand (Ω) ved valg av riktig modus og område. Det er allsidig, men har begrensninger — for eksempel krever jordingsmotstand og loop impedance spesialiserte instrumenter. Å kjenne multimeterets bruksområde er grunnleggende for sikker og korrekt måling.

#### 3. Hva konseptet betyr

Dette betyr i praksis at multimeter er godt egnet til: måle 230 V på stikkontakt, sjekke kontinuitet i PE-leder, avlese strøm med tang-funksjon. Det er ikke godt egnet til: isolasjonsmåling (trenger megger), jordingsmotstand (trenger loop-tester), fuktmåling (trenger fuktmeter), trykk (trenger manometer). CAT-kategori på multimeter angir trygg bruk ved ulike spenningsnivåer.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bruker multimeter i V AC-modus for å verifisere 230 V på stikkontakt, bytter til Ω-modus (avspent kurs) for å sjekke kontinuitet i PE-leder fra uttak til klemme i sikringsskap. Til isolasjonsmåling tar han frem megger. Feil instrument til feil oppgave gir upålitelige resultater og sikkerhetsrisiko.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «jordingsmotstand» for multimeter fordi begge er elektriske størrelser. Men jordingsmotstand og loop impedance krever egne instrumenter. Multimeter alene er ikke tilstrekkelig for denne målingen.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun jordingsmotstand uten riktig instrument** — Jordingsmotstand måles med dedikert jordingsmåler eller loop-impedance-tester — ikke standard multimeter alene. Multimeter mangler funksjonalitet for korrekt og pålitelig jordingsmåling i felt.
- **C) Kun fukt** — Fuktmåling krever fuktmeter med spesielle elektroder og sensorer for materialfuktighet — multimeter måler elektriske størrelser og ikke fuktinnhold i betong, tre eller mur.
- **D) Kun trykk** — Trykk måles med manometer eller trykktransducer — multimeter har ingen sensorikk for å måle mekanisk trykk i rør, beholdere eller luft. Disse er fundamentalt forskjellige instrumenttyper.

#### 7. Huskeregel

Multimeter = U, I, R. Isolasjon = megger. Jordingsmotstand = loop-tester. Velg riktig instrument til riktig oppgave.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/maleinstrumenter` — Måleinstrumenter og valg
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § maleinstrumenter
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 62

---

### Spørsmål 63

**Spørsmål:** Spenningsprøver brukes til:

**Alternativer:**
- **A)** Verifisere spenningsløs tilstand
- **B)** Måle isolasjon
- **C)** Skjøte kabel
- **D)** Male tavle

#### 1. Riktig svar

**A) Verifisere spenningsløs tilstand**

#### 2. Hvorfor riktig svar er riktig

Spenningsprøver er et dedikert to-polet instrument som brukes for å verifisere at en kurs faktisk er spenningsløs før man begynner å arbeide. FSE-regelverket krever at spenningsløs tilstand bekreftes med spenningsprøver — ikke antakelser, ikke bare å slå av bryteren. Feil her kan koste livet.

#### 3. Hva konseptet betyr

Dette betyr i praksis at spenningsprøver er obligatorisk steg i arbeidssikkerhet. To-polet design tvinger montøren til å måle mellom alle kombinasjoner: L-N, L-PE og N-PE. Alle tre skal vise null volt. Kun deretter kan man starte arbeidet. Spenningsprøver er ikke isolasjonstester, kabelskjøteverktøy eller malerutstyr.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal skifte en stikkontakt. Han slår av kursvernet, tar frem spenningsprøver og tester mellom L og N, L og PE, N og PE — alle viser 0 V. Deretter kan han starte. Uten dette steget kan kursen fortsatt ha spenning fra nabokurs, feil kobling eller tilbakemating — livsfarlig å ignorere.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «måle isolasjon» fordi spenningsprøver og megger begge er måleinstrumenter. Men spenningsprøver verifiserer fravær av spenning — megger måler isolasjonskvalitet. To helt ulike formål.

#### 6. Hvorfor de andre svarene er feil

- **B) Måle isolasjon** — Isolasjonsmåling bruker megger og måler isolasjonskvalitet i MΩ på avspent kurs. Spenningsprøvers eneste funksjon er å verifisere at det ikke er farlig spenning tilstede — to helt forskjellige oppgaver.
- **C) Skjøte kabel** — Kabelskjøt er en installasjonsteknikk for å forbinde to kabelender — spenningsprøvers funksjon er sikkerhetsmessig verifisering av spenningsløs tilstand, ikke et monteringsverktøy for kabler.
- **D) Male tavle** — Maling av tavle er vedlikehold og estetikk uten tilknytning til elektrisk måling. Spenningsprøvers funksjon er utelukkende å bekrefte sikker arbeidstilstand — fravær av farlig spenning.

#### 7. Huskeregel

Hvis du skal arbeide på kurs: spenningsprøver på alle poler (L-N, L-PE, N-PE) før du rører noe. Null volt = arbeid kan starte.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/maleinstrumenter` — Måleinstrumenter og valg
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § maleinstrumenter
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 63

---

### Spørsmål 64

**Spørsmål:** Måleinstrumenter skal:

**Alternativer:**
- **A)** Være egnet for målepunkt (CAT) og kalibrert/kontrollert
- **B)** Aldri kontrolleres
- **C)** Deles uten merking
- **D)** Brukes i ohms-modus på live kurs

#### 1. Riktig svar

**A) Være egnet for målepunkt (CAT) og kalibrert/kontrollert**

#### 2. Hvorfor riktig svar er riktig

Måleinstrumenter er sikkerhetskritisk utstyr og må være riktig egnet for bruksstedet (CAT-kategori) og ha gyldig kalibrering eller kontroll. CAT II passer for stikkontakter, CAT III for tavler og fast installasjon, CAT IV for inntak og nettnivå. Feil CAT-kategori eller utløpt kalibrering kan gi instrumentsvikt og personskade ved bruk i høyenergi-punkter.

#### 3. Hva konseptet betyr

Dette betyr i praksis at CAT-kategori (IEC 61010) angir transientbeskyttelse — jo høyere kategori, jo bedre beskyttelse mot spenningstopper ved bryteroperasjoner. Kalibrering sikrer at avlesningene er pålitelige. Ohms-modus på live kurs er farlig fordi instrumentet har lav intern impedans i den modusen og kan kortslutte kretsen. Sporbarhet krever registrering av instrument og kalibreringsdata.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bruker CAT III multimeter i sikringsskap og sjekker kalibreringsmerket. Instrumentet har gyldig kontroll fra i år. Kollega med CAT II instrument i tavle avvises — ikke egnet. Instrument uten kontrollmerke tas ut av bruk inntil kontrollert. Feil instrument i tavle har ført til instrumenteksplosjon og personskade.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «aldri kontrolleres» eller «ohms-modus live» fordi de glemmer vedlikeholdsaspektet og modusfaren. CAT og kalibrering er obligatoriske krav — ikke valgfritt. Ohms-modus live er en av de vanligste farlige feilene.

#### 6. Hvorfor de andre svarene er feil

- **B) Aldri kontrolleres** — Instrumenter skal kontrolleres og kalibreres regelmessig for å sikre pålitelighet og sporbarhet. Ukontrollert instrument kan gi farlig feilavlesning som fører til feilvurdering av spenningsnivå eller strøm.
- **C) Deles uten merking** — Deling av instrument uten merking bryter sporbarhet — man vet ikke hvem som brukte det, i hvilken tilstand det var, eller om det er kalibrert og egnet for oppgaven. Merking er obligatorisk.
- **D) Brukes i ohms-modus på live kurs** — Ohms-modus på live kurs har svært lav intern impedans — kortslutter spenning direkte, kan skade instrument og gi personskade. Alltid avspenn kurs fullstendig før motstandsmåling.

#### 7. Huskeregel

Instrument = riktig CAT for stedet + gyldig kalibrering. Ohms-modus live er farlig. Kontroller alltid merket.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/maleinstrumenter` — Måleinstrumenter og valg
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § maleinstrumenter
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 64

---

### Spørsmål 65

**Spørsmål:** Spenning måles:

**Alternativer:**
- **A)** Parallelt med kretsen
- **B)** Serielt i kretsen
- **C)** Kun med megger på live
- **D)** Kun med hammer

#### 1. Riktig svar

**A) Parallelt med kretsen**

#### 2. Hvorfor riktig svar er riktig

Spenning er en potensialforskjell mellom to punkter og måles alltid parallelt med den kretsdelen man vil undersøke. Kobler man prober mellom for eksempel L og N i en stikkontakt, leser man spenningsfallet over kretsen uten å forstyrre strømmen. Seriekobling for spenning ville brutt kretsen og gitt meningsløs avlesning — en klassisk nybegynnerfeil.

#### 3. Hva konseptet betyr

Dette betyr i praksis at multimeter i V-modus har svært høy intern impedans — det trekker nesten ingen strøm og påvirker ikke kretsen. Strøm måles derimot serielt (bryt kretsen og sett meter i serie) eller med tang rundt én leder. Megger på live kurs er farlig og gjelder isolasjonsmåling, ikke spenningmåling. Hammer er ikke måleinstrument.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren vil sjekke at stikkontakten leverer 230 V. Han setter multimeter på V AC, holder én probe mot L og én mot N i kontakten — parallelt — og leser 230 V. For å måle strøm på samme kurs bruker han tang rundt faseleder alene. De to metodene er prinsipielt ulike.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «serielt i kretsen» fordi de husker at noe måles serielt. Strøm måles serielt — spenning måles parallelt. Ikke bland disse to.

#### 6. Hvorfor de andre svarene er feil

- **B) Serielt i kretsen** — Seriell kobling brukes for strømmåling — ikke spenning. Koblet serielt for spenning vil multimeter med høy impedans effektivt bryte kretsen, og avlesningen gir ingenting meningsfullt.
- **C) Kun med megger på live** — Megger på live kurs er direkte farlig og uakseptabelt. Megger er et isolasjonsmåleinstrument som påfører høy DC testspenning på avspent kurs — ikke egnet for spenningsavlesning i drift.
- **D) Kun med hammer** — Hammer er et mekanisk håndverktøy for slagging og montering — absolutt ikke et måleinstrument for elektrisk spenning. Dette er en åpenbar distraktor som ikke bør forvirre noen.

#### 7. Huskeregel

Spenning = parallelt (prober over kretsdelen). Strøm = serielt eller tang rundt én leder. Aldri bland disse.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/male-spenning-strom` — Måling av spenning og strøm
**Utvidet teori:** Leksjon *male-spenning-strom*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 65

---

### Spørsmål 66

**Spørsmål:** Strøm måles best med strømtang ved:

**Alternativer:**
- **A)** Én leder om gangen
- **B)** Hele kabelen med begge ledere
- **C)** Kun PE
- **D)** Kun jordspyd uten leder

#### 1. Riktig svar

**A) Én leder om gangen**

#### 2. Hvorfor riktig svar er riktig

Strømtang (clamp meter) bruker elektromagnetisk induksjon rundt én strømførende leder for å måle strøm uten å bryte kretsen. Klemmer man tang rundt hele kabelen med både L og N inne, kansellerer de motstatte magnetfeltene hverandre — avlesningen blir nær null, helt feil. Én leder om gangen er eneste måte å få riktig avlesning på.

#### 3. Hva konseptet betyr

Dette betyr i praksis at tangen må omslutte nøyaktig én leder. Faseleder alene gir arbeidsstrøm i kretsen. Hele kabelen med L og N gir kansellering. PE alene gir kun feilstrøm i unntakssituasjoner, ikke normal arbeidsstrøm. Jordspyd uten leder gir ingen relevante avlesninger. Forstår man dette prinsippet, unngår man den vanligste feltfeilen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal måle strøm på en varmepumpe. Han åpner kabelkanalen, isolerer faseleder fra resten og legger tangen rundt den alene — avleser 8,5 A. Kollega som la tangen rundt hele kabelen fikk 0,2 A — lavt restnivå pga asymmetri — og misforsto at maskinen trakk liten strøm. Feilen: hele kabelen ga kansellering.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «hele kabelen med begge ledere» fordi det virker praktisk og man slipper å skille lederne. Men motstående felt kansellerer — avlesningen er feil. Én leder = korrekt strøm.

#### 6. Hvorfor de andre svarene er feil

- **B) Hele kabelen med begge ledere** — Hele kabelen med L og N inne i tangen gir kansellering av motstatte magnetfelt — avlesningen nærmer seg null og gir et fundamentalt feil bilde av faktisk strøm i kretsen.
- **C) Kun PE** — PE bærer feilstrøm, ikke normal arbeidsstrøm under normal drift. Tangmåling rundt PE alene gir null eller neglisjerbar avlesning i et feilfritt anlegg — ikke et meningsfullt mål av laststrøm.
- **D) Kun jordspyd uten leder** — Jordspyd utenfor bygget leder ikke normal arbeidsstrøm under drift. Tangmåling rundt jordspydforbindelsen gir ingen strømmåling relevant for lastanalyse med strømtang.

#### 7. Huskeregel

Strømtang = én leder om gangen. Hele kabelen gir kansellering og feil avlesning.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/male-spenning-strom` — Måling av spenning og strøm
**Utvidet teori:** Leksjon *male-spenning-strom*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 66

---

### Spørsmål 67

**Spørsmål:** Feil modus på multimeter ved spenning kan:

**Alternativer:**
- **A)** Gi farlig feil eller kortslutning
- **B)** Alltid være ufarlig
- **C)** Gi bedre resultat
- **D)** Ikke ha betydning

#### 1. Riktig svar

**A) Gi farlig feil eller kortslutning**

#### 2. Hvorfor riktig svar er riktig

Multimeter i feil modus ved spenningmåling er en reell sikkerhetsfaktor. Ohms-modus har lav intern impedans — kobler man prober i stikkontakt i ohms-modus, kortslutter instrumentet kretsen. Ampere-modus er enda farligere — instrumentet er designet for lav impedans seriemåling og kan gi store strømmer og eksplosjon. Feil modus er en dokumentert årsak til instrumentsulykker.

#### 3. Hva konseptet betyr

Dette betyr i praksis at bekreftelse av modus og måleområde er obligatorisk steg før enhver måling. V AC for vekselspenning, V DC for likestrøm. Velger man ohms- eller ampere-modus på live kurs, risikerer man kortslutning, sikringsbrenning i instrumentet, bogbrann og personskade. Gode rutiner forebygger dette.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal måle spenning i en tavle. Han sjekker at multimeter står på V AC og 600 V-området, deretter plasserer han probene. En kollega som glemte å bytte fra Ω til V fikk gnist og ødelagt instrument da han berørte live skinne — dyr og farlig leksjon. Feil modus tar sekunder å unngå.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «alltid ufarlig» eller «ingen betydning» fordi de ikke har sett konsekvenser av feil modus. Feil modus har forårsaket ulykker. Bekreft alltid modus og område — det tar to sekunder.

#### 6. Hvorfor de andre svarene er feil

- **B) Alltid være ufarlig** — Feil modus er aldri ufarlig — ohms-modus på live kurs er dokumentert farlig og kan gi kortslutning, instrumentskade og personskade. «Alltid ufarlig» er en farlig antakelse.
- **C) Gi bedre resultat** — Feil modus gir verken bedre avlesning eller bedre resultat — tvert imot, det er direkte farlig og gir meningsløse eller ufullstendige avlesninger som kan misforstås.
- **D) Ikke ha betydning** — Modus har svært stor betydning for sikkerhet og korrekthet. Det avgjør instrumentets interne impedans og dermed om det er trygt å koble til den aktuelle kretsen.

#### 7. Huskeregel

Bekreft alltid modus (V AC/DC) og område FØR du setter probene på. To sekunder kan forhindre ulykke.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/male-spenning-strom` — Måling av spenning og strøm
**Utvidet teori:** Leksjon *male-spenning-strom*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 67

---

### Spørsmål 68

**Spørsmål:** 0 V målt kan bety:

**Alternativer:**
- **A)** Spenningsløst eller åpen krets — må tolkes i sammenheng
- **B)** Alltid trygt å berøre
- **C)** Alltid kortslutning
- **D)** Alltid jordfeil

#### 1. Riktig svar

**A) Spenningsløst eller åpen krets — må tolkes i sammenheng**

#### 2. Hvorfor riktig svar er riktig

0 V på multimeter kan bety spenningsløst anlegg — eller det kan bety åpen krets, defekt instrument, lavt batteri, eller at man har målt på feil punkt. Det er farlig å anta at 0 V alltid betyr trygt. FSE-regelverket krever verifikasjon med spenningsprøver og måling på alle poler — ikke bare en enkelt avlesning.

#### 3. Hva konseptet betyr

Dette betyr i praksis at 0 V på én avlesning ikke er tilstrekkelig verifikasjon. En åpen kurs kan vise 0 V mellom L og N, men likevel ha 230 V mellom L og PE via en annen feil. Instrument med dårlig batteri kan vise 0 feilaktig. Korrekt prosedyre: spenningsprøver på L-N, L-PE og N-PE — alle tre skal vise 0 V.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler 0 V mellom L og N etter avkobling — men sjekker også L-PE og N-PE med spenningsprøver. L-PE viser 115 V — spenning finnes likevel pga. feil i anlegget. Uten den ekstra kontrollen hadde han berørt spenningssatt del. 0 V i én måling = ikke nok.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «alltid trygt å berøre» ved 0 V. Men 0 V kan bety åpen krets — spenning kan finnes på andre poler. Alltid verifiser med spenningsprøver på alle tre kombinasjoner.

#### 6. Hvorfor de andre svarene er feil

- **B) Alltid trygt å berøre** — 0 V betyr ikke automatisk trygt å berøre. Åpen krets kan gi 0 V på én polkombinasjon men fortsatt ha farlig spenning på en annen. Verifiser alltid med spenningsprøver på alle poler.
- **C) Alltid kortslutning** — 0 V er ikke kortslutning. Kortslutning gir høy strøm, og spenningen over kortslutningspunktet kollapser til nær null — men dette er en aktiv feiltilstand, ikke det samme som spenningsløs avspent kurs.
- **D) Alltid jordfeil** — 0 V indikerer ikke nødvendigvis jordfeil. Jordfeil gir differansestrøm, ikke nødvendigvis 0 V målt på noen lederkombinasjon — disse to tingene er ikke direkte knyttet til hverandre.

#### 7. Huskeregel

0 V på én måling = ikke nok. Verifiser alltid med spenningsprøver på L-N, L-PE og N-PE. Alle tre skal vise 0 V.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/male-spenning-strom` — Måling av spenning og strøm
**Utvidet teori:** Leksjon *male-spenning-strom*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 68

---

### Spørsmål 69

**Spørsmål:** Isolasjonsmotstand måles typisk i:

**Alternativer:**
- **A)** MΩ (megohm)
- **B)** kW
- **C)** km
- **D)** Hz

#### 1. Riktig svar

**A) MΩ (megohm)**

#### 2. Hvorfor riktig svar er riktig

Isolasjonsmotstand er elektrisk motstand mellom ledere og jord, eller mellom ledere. God isolasjon motstår strøm svært effektivt — verdiene er i millioner ohm, altså megohm (MΩ). Et nytt anlegg bør typisk vise > 100 MΩ; NEK 400 setter nedre grense på minimum 1 MΩ. kW, km og Hz er for henholdsvis effekt, lengde og frekvens — helt irrelevante enheter her.

#### 3. Hva konseptet betyr

Dette betyr i praksis at MΩ (megohm) = 1 000 000 Ω. Jo høyere MΩ-verdi, jo bedre isolasjon. Megger (isolasjonstester) måler og viser direkte i MΩ. Montøren dokumenterer MΩ-verdier per kurs i protokoll. Lav MΩ krever feilsøk. Enheten MΩ er grunnleggende kunnskap for alle som jobber med elektriske installasjoner.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler megger mellom L og PE på en ny kurs og trykker start. Displayet viser 450 MΩ — excellent isolasjon. En annen kurs viser 0,4 MΩ — under grensen, feilsøk kreves. Montøren noterer verdiene i protokoll med kursnummer, dato og signatur, og legger det ved samsvarserklæringen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger kW, km eller Hz fordi de er kjente enheter fra elektriker-verdenen. Isolasjonsmotstand måles alltid i MΩ — sjekk enheten i alternativene, ikke bare tallet.

#### 6. Hvorfor de andre svarene er feil

- **B) kW** — kW (kilowatt) er effektenhet og beskriver energiomsetning per tidsenhet — ikke elektrisk motstand i isolasjon. Effekt og isolasjonsmotstand er to helt urelaterte størrelser.
- **C) km** — km (kilometer) er lengdeenhet for avstand og brukes i kabelberegninger for spenningsfall — fullstendig irrelevant som enhet for isolasjonsmotstand som alltid angis i MΩ.
- **D) Hz** — Hz (hertz) er frekvensenhet for vekselspenning og angir svingninger per sekund — ikke en motstandsenhet. Isolasjonsmotstand måles i MΩ, ikke i frekvens.

#### 7. Huskeregel

Isolasjonsmotstand = MΩ (megohm). Høy MΩ = god isolasjon. Under 1 MΩ = feilsøk.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/isolasjonsmotstand` — Isolasjonsmotstand
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § isolasjonsmotstand
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 69

---

### Spørsmål 70

**Spørsmål:** Isolasjonsmåling utføres på:

**Alternativer:**
- **A)** Avspent kurs uten tilkoblet elektronikk
- **B)** Live anlegg med alt tilkoblet
- **C)** Kun under regn
- **D)** Kun med spenning på

#### 1. Riktig svar

**A) Avspent kurs uten tilkoblet elektronikk**

#### 2. Hvorfor riktig svar er riktig

Isolasjonsmåling med megger utføres alltid på avspent kurs uten tilkoblet sensitiv elektronikk. Megger påfører 500 V DC testspenning — på et live anlegg ville dette vært livsfarlig. Sensitiv elektronikk som LED-drivere, frekvensomformere og styreenheter kan ødelegges av testspenningen og må kobles fra.

#### 3. Hva konseptet betyr

Dette betyr i praksis at prosedyren for isolasjonsmåling alltid er: 1) Avspenn kursen (slå av vern). 2) Koble fra all sensitiv elektronikk. 3) Koble megger mellom ledere og jord. 4) Start test. 5) Dokumenter resultat. Live anlegg med alt tilkoblet er en kombinasjon av farlig og destruktiv — aldri gjøres.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal måle isolasjon på en kurs med LED-belysning. Han slår av kursvernet, kobler løs LED-driverne fra klemme, kobler megger mellom L og PE og starter test. Uten frakoblingen ville 500 V ha brent LED-driverelektronikken. Med korrekt prosedyre er resultatet pålitelig og utstyret uskadet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «live anlegg med alt tilkoblet» fordi de tenker at man måler anlegget «som det er i drift». Men megger-testspenning på live anlegg er farlig og ødelegger elektronikk — alltid avspenn og isoler sensitiv elektronikk.

#### 6. Hvorfor de andre svarene er feil

- **B) Live anlegg med alt tilkoblet** — Live anlegg med tilkoblet utstyr er direkte farlig — megger 500 V på live kurs kan gi elektrisk støt til person og ødelegge all sensitiv elektronikk som styreenheter, LED-drivere og frekvensomformere.
- **C) Kun under regn** — Regn eller vær har ingen innvirkning på om kursen skal avspennes for måling. Isolasjonsmåling krever alltid fullstendig avspent kurs uansett utendørs forhold og årstid.
- **D) Kun med spenning på** — Spenning på under isolasjonsmåling er absolutt forbudt. Da adderes nettspenning og megger-testspenning og gir livsfarlig høy spenning som kan skade person og ødelegge instrument.

#### 7. Huskeregel

Isolasjonsmåling = avspent kurs + sensitiv elektronikk frakoblet. Aldri live. Dokumenter resultatet.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/isolasjonsmotstand` — Isolasjonsmotstand
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § isolasjonsmotstand
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 70

---

### Spørsmål 71

**Spørsmål:** Lav isolasjonsmotstand indikerer:

**Alternativer:**
- **A)** Mulig feil i isolasjon — fare for jordfeil
- **B)** Perfekt anlegg alltid
- **C)** Kun kosmetisk feil
- **D)** Ingen betydning

#### 1. Riktig svar

**A) Mulig feil i isolasjon — fare for jordfeil**

#### 2. Hvorfor riktig svar er riktig

Lav isolasjonsmotstand — typisk under 1 MΩ — er et alvorlig teknisk funn som indikerer at isolasjonen er svekket, fuktskadet eller mekanisk skadet. Konsekvensene kan være jordfeil, lekkasjestrøm, brann eller elektrisk sjokk. Anlegget skal ikke settes i drift med lav isolasjon — feilsøk og utbedring er obligatorisk.

#### 3. Hva konseptet betyr

Dette betyr i praksis at lav MΩ aldri er «perfekt» og aldri kun kosmetisk. Isolasjon degraderes av alder, fukt, termisk stress og mekanisk skade. Lav isolasjonsmotstand øker lekkasjestrøm som kan utløse RCD unødvendig, men er også direkte brann- og sjokkrisiko ved mer alvorlig svikt. NEK 400 setter minimum 1 MΩ for nye anlegg.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler isolasjon i en gammel kjellerkurs og får 0,3 MΩ. Han feilsøker: sjekker for fukt i kabler, løse tilkoblinger og skadet kabelisolasjon. Finner fuktig kabel bak gammel veggpanel — bytter kabelen, måler på nytt og får 250 MΩ. Først da er det forsvarlig å sette kursen i drift igjen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «perfekt anlegg» eller «kosmetisk feil» fordi lavt tall kan misforstås som «nesten null = bra». Men lav MΩ er dårlig — høy MΩ er bra. Tenk: motstand mot lekkasjestrøm — mer er bedre.

#### 6. Hvorfor de andre svarene er feil

- **B) Perfekt anlegg alltid** — Lav MΩ er det stikk motsatte av perfekt anlegg. Det er et alvorlig teknisk funn som indikerer isolasjonssvikt og krever feilsøk og utbedring før kursen settes i drift.
- **C) Kun kosmetisk feil** — Isolasjonsfeil er på ingen måte kosmetisk — det er en sikkerhetskritisk feil med direkte potensiale for jordfeil, uønsket RCD-utløsning, brann og elektrisk sjokk.
- **D) Ingen betydning** — Lav isolasjon har stor og umiddelbar praktisk betydning for jordfeilrisiko, RCD-utløsningsrisiko og brannsikkerhet. Det er aldri uten konsekvenser og skal alltid følges opp.

#### 7. Huskeregel

Lav MΩ = isolasjonsfeil — feilsøk og utbedre FØR idrift. Høy MΩ = god isolasjon.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/isolasjonsmotstand` — Isolasjonsmotstand
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § isolasjonsmotstand
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 71

---

### Spørsmål 72

**Spørsmål:** Resultat av isolasjonsmåling skal:

**Alternativer:**
- **A)** Dokumenteres
- **B)** Glemmes
- **C)** Aldri noteres
- **D)** Kun sies muntlig uten logg

#### 1. Riktig svar

**A) Dokumenteres**

#### 2. Hvorfor riktig svar er riktig

Isolasjonsmålinger skal dokumenteres i måleprotokoll som legges ved samsvarserklæringen. Dette er krav i internkontroll og NEK 400. Dokumentasjon gir sporbarhet: ved hendelse, klage eller tilsyn kan man vise hva som ble målt, av hvem og når. Kun muntlig eller ingen dokumentasjon er ikke akseptabelt.

#### 3. Hva konseptet betyr

Dette betyr i praksis at måleprotokoll er juridisk og faglig dokumentasjon av at verifikasjon er utført. Protokollen skal inneholde: kursnummer, måledato, instrument brukt, MΩ-verdi, og montørens signatur. Samsvarserklæringen er ugyldig uten dokumenterte målinger. Glemmer man dette, mister man sporbarhet og bryter internkontrollkrav.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren avslutter installasjon i en enebolig. Han fyller ut måleprotokoll for alle 12 kurser med MΩ-verdier, signerer og gir kopi til kunden med samsvarserklæringen. To år senere oppstår en jordfeil — med protokollen kan man dokumentere at isolasjonen var god ved overtakelse og feilen er ny. Uten protokoll er bevisbyrden uklar.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «glemmes» eller «kun muntlig» fordi dokumentasjon virker byråkratisk. Men uten skriftlig protokoll har man ingen sporbarhet — det er brudd på internkontrollkrav og NEK 400. Dokumentasjon er obligatorisk, ikke valgfritt.

#### 6. Hvorfor de andre svarene er feil

- **B) Glemmes** — Glemme resultatene bryter sporbarhetskrav og gjør verifikasjonen rettslig ubrukelig ved tvist eller hendelse. Målinger som ikke dokumenteres skriftlig, eksisterer ikke som faglig bevis.
- **C) Aldri noteres** — Aldri notere måleresultater er direkte i strid med NEK 400 og internkontrollkrav. Verifikasjon uten skriftlig dokumentasjon er en alvorlig mangel i fagarbeidet.
- **D) Kun sies muntlig uten logg** — Kun muntlig uten logg gir absolutt ingen sporbarhet ved tvist, forsikringssak, klage eller tilsyn. Skriftlig signert protokoll er obligatorisk del av leveransen.

#### 7. Huskeregel

Isolasjonsmåling = dokumenter alltid i protokoll. Kurs, dato, MΩ-verdi, signatur. Legges ved samsvarserklæring.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/isolasjonsmotstand` — Isolasjonsmotstand
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § isolasjonsmotstand
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 72

---

### Spørsmål 73

**Spørsmål:** Formålet med jordingsmåling er å verifisere:

**Alternativer:**
- **A)** At feilstrøm har vei til jord slik at vern utløser
- **B)** Kun spenning på fase
- **C)** Kun effektforbruk
- **D)** Kun belysningsnivå

#### 1. Riktig svar

**A) At feilstrøm har vei til jord slik at vern utløser**

#### 2. Hvorfor riktig svar er riktig

Jordingsmåling (loop impedance-test) verifiserer at det finnes en tilstrekkelig lav impedanssvei for feilstrøm tilbake til transformatoren via PE. Uten dette vil ikke automatsikringen utløse raskt nok ved jordfeil. Lav loop impedance = høy feilstrøm = rask utkobling. Dette er fundamentalt for sikkerheten i TN-anlegget.

#### 3. Hva konseptet betyr

Dette betyr i praksis at TN-systemets sikkerhet avhenger av at feilstrøm kan flyte fritt tilbake via PE. Høy jordingsmotstand eller lang, tynn PE-leder øker impedansen og reduserer feilstrøm. Vernet utløser kanskje ikke innen kravtid, og spenningssatte kapsler kan forbli farlig spenningssatte i sekunder. Spenning, effekt og lux er urelaterte målinger.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler loop impedance på stikkontakt med loop-tester og får 0,45 Ω. Han beregner forventet kortslutningsstrøm: 230/0,45 = 511 A — godt over B16-automatens magnetiske utløsergrense på 80 A. Vernet vil utløse raskt. Dårlig jordingsforbindelse gir høyere impedans og kan føre til at vernet ikke utløser i tide.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «spenning på fase» fordi jordingsmåling høres ut som noe med jord og spenning. Jordingsmåling handler om feilstrøm og vernutløsning — ikke om å avlese nettspenning.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun spenning på fase** — Spenning på fase måles med multimeter på stikkontakt — en helt annen måleopgave enn jordingsmåling som verifiserer at feilstrøm har lav impedansvei tilbake for å utløse vernet.
- **C) Kun effektforbruk** — Effektforbruk beregnes fra P = U × I og er driftsdata for energianalyse — ikke verifikasjon av jordingssystemets evne til å sikre rask vernutløsning ved jordfeil.
- **D) Kun belysningsnivå** — Belysningsnivå måles i lux med luxmeter og tilhører lysplanlegging — absolutt ikke relevant for jordingsmåling som handler om elektrisk impedans og vernets utløsningsevne.

#### 7. Huskeregel

Jordingsmåling = verifiser at feilstrøm har lav impedansvei tilbake, slik at vernet utløser i tide ved jordfeil.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/jordingsmotstand` — Jordingsmotstand
**Utvidet teori:** Leksjon *jordingsmotstand*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 73

---

### Spørsmål 74

**Spørsmål:** PE-leder er:

**Alternativer:**
- **A)** Beskyttelsesjord
- **B)** Faseleder
- **C)** Nøytralleder som bærer arbeidstrøm
- **D)** Signalleder for styring

#### 1. Riktig svar

**A) Beskyttelsesjord**

#### 2. Hvorfor riktig svar er riktig

PE-leder (Protective Earth) er beskyttelsesjordens leder i anlegget. Den er ikke en arbeidsleder — den fører ikke normal driftsstrøm. PE kobler alle metalliske kapsler og utsatt-for-berøring-deler til jord. Ved jordfeil leder PE feilstrømmen trygt tilbake slik at vern utløser og kapslingen ikke forblir spenningssatt. Forveksling av PE og N er livsfarlig.

#### 3. Hva konseptet betyr

Dette betyr i praksis at PE skiller seg fra N (nøytral) på et viktig punkt: N bærer planlagt returstrøm under normal drift; PE bærer kun feilstrøm. Under normal drift er PE-strøm neglisjerbar. Grønngul farge i Norge. PEN kombinerer begge — brukes i TN-C frem til splitting i boligen. PE-leder skal aldri brytes eller brukes som faseerstatning.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler tre-lederkabel i stikkontakt: brun til L, blå til N, grønngul til PE-klemme. PE kobles videre til metallkappen på kontakten. Hvis vaskemaskinen kobles til og isolasjonssvikt oppstår, går strøm via PE og automaten utløser. Uten PE ville kabinettet stå spenningssatt — berøringsfaren ville vært stor.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater forveksler PE med N fordi begge er «tilbakegående» ledere. Men N bærer arbeidstrøm; PE kun feilstrøm. Grønngul farge er alltid PE — blå er N. Kobles disse feil, er anlegget livsfarlig.

#### 6. Hvorfor de andre svarene er feil

- **B) Faseleder** — Faseleder (L) bærer arbeidsstrøm fra nettet til forbrukeren — PE er jordforbindelsen for sikkerhetsbeskyttelse og bærer ikke arbeidsstrøm under normal drift.
- **C) Nøytralleder som bærer arbeidstrøm** — Nøytral (N) bærer planlagt returstrøm under normal drift og er en arbeidsleder. PE derimot bærer kun feilstrøm ved svikt i isolasjonen — de to har helt ulike funksjoner i anlegget.
- **D) Signalleder for styring** — Signalleder for styring, f.eks. busskommunikasjon (KNX, Modbus), er lavspent lavstrøm-leder for dataoverføring mellom komponenter. PE er kraftelektrikk-jording for personbeskyttelse — fundamentalt forskjellige roller og kabeltyper.

#### 7. Huskeregel

PE = beskyttelsesjord — grønngul. Bærer ikke arbeidsstrøm, kun feilstrøm. Aldri forveksle med N (blå).

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/jordingsmotstand` — Jordingsmotstand
**Utvidet teori:** Leksjon *jordingsmotstand*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 74

---

### Spørsmål 75

**Spørsmål:** Jordingsmåling er del av:

**Alternativer:**
- **A)** Verifikasjon ved ferdigstillelse/feilsøking
- **B)** Kun visuell kontroll av kabel farge
- **C)** Kun prosjekteringsfase uten feltmåling
- **D)** Kun intern revisjon uten teknisk måling

#### 1. Riktig svar

**A) Verifikasjon ved ferdigstillelse/feilsøking**

#### 2. Hvorfor riktig svar er riktig

Jordingsmåling er en obligatorisk del av verifikasjonen ved ferdigstillelse av nye anlegg og ved feilsøking av driftsfeil. Visuell kontroll alene kan ikke bekrefte at impedansen er lav nok for rask utkobling. Feltmåling med loop-tester og jordingsmåler er det eneste som gir faktisk, dokumenterbar bekreftelse på at jordingssystemet fungerer som det skal.

#### 3. Hva konseptet betyr

Dette betyr i praksis at verifikasjon (K14/K15) alltid inneholder tre elementer: visuell inspeksjon, funksjonsprøving og instrumentell måling. Jordingsmåling er instrumentell måling — den kan ikke erstattes av visuell kontroll eller prosjekteringsberegninger alene. Feilsøking av RCD som ikke utløser, løs PE-forbindelse eller dårlig jordspyd krever måling.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren fullfører ny enebolig. I verifikasjonsprotokollen dokumenterer han: visuell kontroll av PE-forbindelser, kontinuitetstest på alle PE-ledere, loop impedance-måling på representative uttak. Alt dokumenteres og legges ved samsvarserklæringen. Uten feltmåling kan anlegget se riktig ut, men ha for høy loop impedance som gjør at vernet ikke utløser i tide.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «kun visuell kontroll» eller «kun prosjektering» fordi disse høres fornuftige ut. Men jordingsmåling krever faktisk instrumentell måling i felt — det er ikke valgfritt og kan ikke erstattes av beregning eller øyetest.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun visuell kontroll av kabel farge** — Visuell kontroll av kabelfarger bekrefter korrekt kobling, men sier absolutt ingenting om faktisk loop impedanse. Jordingsmåling krever instrument og feltmåling — ikke øye og farge.
- **C) Kun prosjekteringsfase uten feltmåling** — Prosjekteringsberegninger er teoretiske estimater basert på antakelser om kabeldata og jordkvalitet — de kan ikke bekrefte faktisk installert jordingskvalitet. Kun feltmåling gir dette.
- **D) Kun intern revisjon uten teknisk måling** — Intern revisjon uten teknisk måling er administrativ og dokumentasjonsmessig kontroll — den erstatter absolutt ikke instrumentell verifikasjon av at jordingssystemet faktisk fungerer som krevd.

#### 7. Huskeregel

Jordingsmåling = obligatorisk feltmåling ved ferdigstillelse og feilsøking. Visuell kontroll og prosjektering er ikke nok.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/jordingsmotstand` — Jordingsmotstand
**Utvidet teori:** Leksjon *jordingsmotstand*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 75

---

### Spørsmål 76

**Spørsmål:** Dårlig jordforbindelse kan gi:

**Alternativer:**
- **A)** At feilbeskyttelse ikke fungerer tilstrekkelig raskt
- **B)** Lavere regning alltid
- **C)** Bedre isolasjon
- **D)** Ingen konsekvens

#### 1. Riktig svar

**A) At feilbeskyttelse ikke fungerer tilstrekkelig raskt**

#### 2. Hvorfor riktig svar er riktig

Dårlig jordforbindelse gir høy impedans i feilstrømkretsen. Det betyr at når noe går galt — for eksempel isolasjon svikter på en vaskemaskin — får ikke feilstrømmen rask nok vei tilbake, og vernet utløser for sent eller ikke i det hele tatt. Da kan kapslinger stå spenningssatte lenge nok til å skade eller drepe. Lavere strømregning og bedre isolasjon er helt irrelevant for denne sammenhengen.

#### 3. Hva konseptet betyr

TN-systemet forutsetter lav impedans hele veien fra feilpunktet, gjennom PE og tilbake til transformatoren. Dårlig jordspyd, korrosjon i klemmer, løs PE-leder eller for høy loop impedance svekker feilbeskyttelsen alvorlig. Utløsningstiden for automaten økes kraftig — og personen som tilfeldigvis berører det feilede utstyret kan få et fatalt sjokk.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren sjekker et eldre anlegg med rustent jordspyd. Loop impedance-måleren viser 8 Ω — langt over grensen for at B16 skal utløse innen kravtid. Montøren bytter jordspyd, strammer PE-klemmer og måler på nytt til under 1 Ω. Uten denne jobben ville personvernet ikke fungert.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Alternativene «lavere regning» og «ingen konsekvens» frister fordi de høres rimelige ut. Men jordingskvalitet påvirker kun feilbeskyttelsen — ikke kostnader eller isolasjonstilstand. Dårlig jord kan gjøre hele feilbeskyttelsen virkningsløs.

#### 6. Hvorfor de andre svarene er feil

- **B) Lavere regning alltid** — Lavere strømregning har ingen sammenheng med jordingskvalitet. Jordingssystemet bruker ikke strøm i normal drift og påvirker ikke forbruket.
- **C) Bedre isolasjon** — Dårlig jord svekker feilbeskyttelsen — det forbedrer ikke isolasjonen. Isolasjonsmotstand og jordingskvalitet er to uavhengige egenskaper.
- **D) Ingen konsekvens** — Dårlig jordforbindelse har svært alvorlig konsekvens — feilbeskyttelsen kan slutte å virke, og person kan dø av elektrisk sjokk.

#### 7. Huskeregel

Hvis jordspydet er dårlig eller PE er løs, kan automaten la det gå sekunder — eller aldri løse ut — ved jordfeil. Mål loop impedance og bytt jordspyd ved for høy verdi.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/jordingsmotstand` — Jordingsmotstand
**Utvidet teori:** Leksjon *jordingsmotstand*
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 76

---

### Spørsmål 77

**Spørsmål:** Før berøring av anlegg etter avspenning skal du:

**Alternativer:**
- **A)** Verifisere spenningsløst med spenningsprøver
- **B)** Anta spenningsløst
- **C)** Kun se på bryter
- **D)** Spørre kollega uten måling

#### 1. Riktig svar

**A) Verifisere spenningsløst med spenningsprøver**

#### 2. Hvorfor riktig svar er riktig

Etter avspenning av en kurs er det ikke nok å se at bryteren er slått av. Kabelen kan være feil merket, en kollega kan ha koblet inn igjen uten å si fra, eller det kan være spenning fra annen retning. Spenningsprøver gir deg bevis — ikke antakelser — om at lederen er trygg å ta på.

#### 3. Hva konseptet betyr

Spenningsprøver er det siste sikkerhetsnettet i FSE-prosessen. Du skal måle mellom alle kombinasjoner: L-N, L-PE og N-PE — alle tre skal vise 0 V. To-polet instrument er obligatorisk fordi et pol ikke er nok. Kun etter at alle kombinasjoner er verifisert spenningsløse, kan du starte arbeid.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal bytte en stikkontakt. Han kobler fra B16 i tavlen, låser med LOTO, og tester deretter L-N, L-PE og N-PE med spenningsprøver — alle viser 0 V. Først da åpner han boks og starter arbeid. Kollegaen hans som bare «sjekket bryteren» ble utsatt for strøm da en annen kurs gikk til samme boks.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Anta spenningsløst» og «spørre kollega» virker som en rask løsning i eksamenssituasjonen. Men disse metodene har forårsaket dødsulykker i virkeligheten. Spenningsprøver er ikke valgfritt — det er obligatorisk i alle situasjoner.

#### 6. Hvorfor de andre svarene er feil

- **B) Anta spenningsløst** — Å anta spenningsløst etter avspenning bryter direkte med FSE. Kabelen kan ha spenning fra annen kilde, feil merking eller etter gjeninnkobling av kollega.
- **C) Kun se på bryter** — Å se på bryterposisjonen gir ingen garanti. Bryteren kan være feil koblet, defekt eller referere til feil kurs.
- **D) Spørre kollega uten måling** — Å spørre kollega uten å måle er ikke akseptert verifikasjon. Kun spenningsprøver gir pålitelig bekreftelse på spenningsløs tilstand.

#### 7. Huskeregel

Hvis du ikke bruker spenningsprøver etter avspenning, vet du ikke om anlegget er spenningsløst. Mål alltid L-N, L-PE og N-PE med to-polet instrument.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/sikker-maling` — Sikker måleteknikk
**Utvidet teori:** Leksjon *sikker-maling* + FSE
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 77

---

### Spørsmål 78

**Spørsmål:** Sikker målerutine inkluderer:

**Alternativer:**
- **A)** Planlegge, avspenne, verifisere, måle, dokumentere
- **B)** Kun måle live
- **C)** Kun dokumentere uten måling
- **D)** Hoppe over verifikasjon

#### 1. Riktig svar

**A) Planlegge, avspenne, verifisere, måle, dokumentere**

#### 2. Hvorfor riktig svar er riktig

En strukturert målerutine finnes ikke for å gjøre jobben tregere — den finnes fordi hvert steg fjerner én risiko. Planlegger du ikke, velger du feil instrument. Avspenne du ikke, måler du live. Verifiserer du ikke, vet du ikke om kabelen er spenningsløs. Dokumenterer du ikke, kan ingen kontrollere arbeidet. Hopp over ett steg og ulykken kan skje.

#### 3. Hva konseptet betyr

Den fullstendige sikre målerutinen er: 1) Planlegg (vurder risiko, velg riktig instrument og CAT-kategori), 2) Avspenn med LOTO, 3) Verifiser spenningsløst med spenningsprøver, 4) Mål med riktig modus og område, 5) Dokumenter resultater i protokoll. Alle fem steg er obligatoriske for faglig og sikker gjennomføring.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal isolasjonsmåle en ny kurs. Han fyller ut sjekkliste: risikovurdering gjort ✓, LOTO satt ✓, spenningsprøver bekreftet 0 V ✓, megger valgt for avspent kurs ✓, protokoll klar ✓. Kollegaen kan gå gjennom listen etterpå. Ingen steg hoppes over, og ingen tar sjanser.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Alternativet «kun måle live» høres effektivt ut, men det er unødvendig risikotaking ved de fleste arbeider. «Dokumentere uten måling» gir falsk trygghet. Full rutine er standarden — ikke en tungvint ekstra prosess.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun måle live** — Å kun måle live uten avspenning øker risikoen unødvendig ved de fleste elektroarbeider. Spenningsløst arbeid er hovedregelen.
- **C) Kun dokumentere uten måling** — Å dokumentere uten å faktisk måle gir ingen teknisk verifikasjon. Protokoll uten målte verdier er verdiløs.
- **D) Hoppe over verifikasjon** — Å hoppe over verifikasjonssteget bryter FSE og god målepraksis. Hvert steg i rutinen er der av en grunn.

#### 7. Huskeregel

Hvis du hopper over ett steg i målerutinen, fjerner du et sikkerhetsnett. Følg alltid: planlegg → avspenn → verifiser → mål → dokumenter.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/sikker-maling` — Sikker måleteknikk
**Utvidet teori:** Leksjon *sikker-maling* + FSE
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 78

---

### Spørsmål 79

**Spørsmål:** Ohm-modus på multimeter på live kurs er:

**Alternativer:**
- **A)** Farlig og feil
- **B)** Anbefalt alltid
- **C)** Påkrevd
- **D)** Ufarlig alltid

#### 1. Riktig svar

**A) Farlig og feil**

#### 2. Hvorfor riktig svar er riktig

Ohms-modus på et multimeter er designet for å måle motstand i en avspent krets — den bruker et lite batteri internt. Kobler du probene til en spenningssatt kurs på 230 V, kortslutter du nettspenningen gjennom meterens lave ohms-impedans. Resultatet er en kraftig lysbue, ødelagt meter, brent sikring og potensielt brannskade på hendene.

#### 3. Hva konseptet betyr

Multimeter har ulike interne impedanser per modus. I spenningsmodus (V) er impedansen høy — trygt å koble parallelt. I ohms-modus (Ω) er impedansen lav — internt batteri forutsetter ingen ekstern spenning. I amperemodus (A) er impedansen nær null — ekstremt farlig mot 230 V. Alltid kontroller modus og område før du setter probene til.

#### 4. Praktisk eksempel fra elektrikerfaget

En lærling sjekker en stikkontakt og tenker at han vil måle «motstand» — men har glemt å bytte modus fra Ω til V. Han setter probene til. Gnist, klikk, meter røyker. Hendene slipper raskt. Leksjonen er lært. Rutinen er nå: alltid se på displayet og bekreft modus FØR probene rører noe.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Alternativene «anbefalt alltid» og «påkrevd» i eksamensspørsmål frister som om ohms-modus er en slags grundigere metode. Det er det stikk motsatte — det er forbudt og farlig å bruke ohms-modus på spenningssatt anlegg.

#### 6. Hvorfor de andre svarene er feil

- **B) Anbefalt alltid** — Ohms-modus på spenningssatt kurs er aldri anbefalt — det er dokumentert farlig og kan forårsake alvorlig personskade.
- **C) Påkrevd** — Ohms-modus på live kurs er ikke påkrevd. Det er forbudt. Spenning skal måles i V-modus parallelt.
- **D) Ufarlig alltid** — Ohms-modus på spenningssatt kurs er aldri ufarlig. Lav intern impedans i Ω-modus kortslutter nettspenningen.

#### 7. Huskeregel

Hvis du setter multimeter i Ω-modus på en spenningssatt kurs, kortslutter du 230 V gjennom meteret. Bekreft alltid V-modus og riktig område FØR probene tilkobles.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/sikker-maling` — Sikker måleteknikk
**Utvidet teori:** Leksjon *sikker-maling* + FSE
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 79

---

### Spørsmål 80

**Spørsmål:** LOTO står for:

**Alternativer:**
- **A)** Lock-out tag-out (lås og merk)
- **B)** Low ohm test only
- **C)** Light on terminal open
- **D)** Long operation time out

#### 1. Riktig svar

**A) Lock-out tag-out (lås og merk)**

#### 2. Hvorfor riktig svar er riktig

LOTO — Lock-Out Tag-Out — er prosedyren som hindrer at noen kobler inn strømmen igjen mens du arbeider på anlegget. Fysisk lås på bryteren, pluss merkelapp med navn og tidspunkt, betyr at selv en velmenende kollega ikke kan reaktivere spenningen ved en feil. Uten LOTO er du avhengig av at ingen andre gjør noe galt.

#### 3. Hva konseptet betyr

LOTO innebærer tre trinn: 1) Isoler energikilden (slå av vern/bryter), 2) Lås med personlig hengelås, 3) Merk med navn, dato og hva du jobber med. Flere montører på samme anlegg setter sin egen lås — tavlen kan ikke kobles inn før alle låser er fjernet. FSE og HMS-forskrifter krever lignende tiltak.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal skifte en stikkontakt i et leilighetsbygg. Han slår av kurs 3, setter personlig hengelås på bryteren og henger merkelapp: «Arbeid på stue, kurs 3 — Ole — 14.06 kl. 11:15». Naboens elektriker ser låsen og skjønner at kursen ikke skal røres. Etter arbeidet fjernes låsen og kursen kobles inn igjen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** LOTO-akronymet presenteres med falske alternativer som «Low ohm test only» eller «Light on terminal open». Disse er konstruert for å forveksle. LOTO = Lock-Out Tag-Out — lås og merk. Ingenting annet.

#### 6. Hvorfor de andre svarene er feil

- **B) Low ohm test only** — «Low ohm test only» er ikke LOTO og finnes ikke som etablert prosedyre. Det er en konstruert distraktor.
- **C) Light on terminal open** — «Light on terminal open» er ikke LOTO. Det er en meningsløs frase laget for å forveksle deg.
- **D) Long operation time out** — «Long operation time out» er ikke LOTO. LOTO handler om fysisk sikring, ikke tidsgrenser.

#### 7. Huskeregel

Hvis du ikke låser bryteren med LOTO, kan en kollega koble inn strømmen mens du jobber. Lås alltid med personlig hengelås og merk med navn og tidspunkt.

#### 8. Kobling til teori-leksjon

**Leksjon:** `maleteknikk/sikker-maling` — Sikker måleteknikk
**Utvidet teori:** Leksjon *sikker-maling* + FSE
**Kompetansemål:** K14
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 80

---

### Spørsmål 81

**Spørsmål:** Hovedbryterens hovedfunksjon er å:

**Alternativer:**
- **A)** Kunne frakoble hele fordelingen
- **B)** Kun måle spenning
- **C)** Kun merke kurser
- **D)** Kun jorde anlegget alene

#### 1. Riktig svar

**A) Kunne frakoble hele fordelingen**

#### 2. Hvorfor riktig svar er riktig

Hovedbryteren — eller hovedvernet — sitter mellom inntak/måler og alle kursene i tavlen. Dens eneste hensikt er å koble fra absolutt alt i fordelingen med ett grep. Det er dette brannvesenet ber om, det er dette montøren trenger ved totalservice, og det er dette som gir trygghet ved nødsituasjoner. Måling, merking og jording er andre funksjoner med egne komponenter.

#### 3. Hva konseptet betyr

Fordelingstransmisjon: nett → inntak → måler → hovedvern → RCD og gruppevern. Hovedvernet har høyere In enn gruppevern og beskytter hele fordelingen og inntakskabelen. Det kan være en automat, en sikringsswitch eller en kombiovern. PE-jord kobles til jordklemme — ikke via hovedbryterens funksjon.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal renovere hele boligen og trenger at alt er spenningsløst. Han slår av hovedbryteren B25 og setter LOTO. Hele tavlen, alle kursene og alt elektrisk i boligen er nå uten spenning. Han trenger ikke gå kurs for kurs — ett grep tar alt. Uten en tydelig og fungerende hovedbryter ville dette vært mye mer tidkrevende og risikofylt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Alternativene «kun måle spenning», «kun merke kurser» og «kun jorde» høres faglige ut, men er funksjoner som tilhører andre komponenter. Ikke la fagbegrepene forvirre deg — spørsmålet er om HOVEDbryterens HOVEDfunksjon.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun måle spenning** — Måling av spenning gjøres med multimeter — det er ikke en funksjon som er bygget inn i hovedbryteren.
- **C) Kun merke kurser** — Merking og kursfortegnelse er separate krav til tavle-dokumentasjon — ikke hovedbryterens rolle.
- **D) Kun jorde anlegget alene** — Jording skjer via PE-skinne og jordklemme. Hovedbryterens oppgave er frakobling, ikke jording.

#### 7. Huskeregel

Hvis du trenger å koble fra hele fordelingen — service, nød, brann — er det hovedbryteren du bruker. Den kobler alt fra i ett grep.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/fordelingstavle` — Fordelingstavle og oppbygging
**Utvidet teori:** Leksjon *fordelingstavle*
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 81

---

### Spørsmål 82

**Spørsmål:** Gruppevern beskytter:

**Alternativer:**
- **A)** Enkeltkurs
- **B)** Hele inntaket uten unntak
- **C)** Kun overspenningsvern for hele bygget
- **D)** Kun jordspydet utenfor tavle

#### 1. Riktig svar

**A) Enkeltkurs**

#### 2. Hvorfor riktig svar er riktig

Gruppevernet — én MCB/automat per kurs — beskytter nettopp den ene kursen det sitter foran. Ikke hele tavlen, ikke hele inntaket, ikke OV-funksjonen og ikke jordspydet. Tanken er at kortslutning eller overlast på stuekursen ikke skal slå ut kjøkkenkursen, badet eller kjøleskapets kurs.

#### 3. Hva konseptet betyr

Tavlehierarkiet er: nett → inntak → måler → hovedvern → (RCD) → gruppevern per kurs. Hvert gruppevern har In tilpasset kabelens Iz og belastningens Ib. Selektivitet sikrer at ved feil på én kurs, løser kun det kursets gruppevern ut. Resten av boligen beholder strøm.

#### 4. Praktisk eksempel fra elektrikerfaget

Stuekursen på B16 med 3G2,5 kortslutter ved feil i en lampe. B16 løser ut — kun stuelyset slukker. Kjøkken, bad og gang beholder strøm. Montøren finner utløst B16 i tavlen, feilsøker lampen, reparerer feilen og kobler inn igjen. God selektivitet betyr minimal forstyrrelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Hele inntaket» tilhører hovedvernet, ikke gruppevernet. «Kun OV» forveksler overspenningsvern med overstrømsvern. Hold styr på hvilken komponent som gjør hva.

#### 6. Hvorfor de andre svarene er feil

- **B) Hele inntaket uten unntak** — Hele inntaket beskyttes av hovedvernet — ikke gruppevernet. Gruppevern er alltid for én enkelt kurs.
- **C) Kun overspenningsvern for hele bygget** — OV (overspenningsvern) beskytter mot transienter og lyn — ikke mot overlast på enkelt kurs.
- **D) Kun jordspydet utenfor tavle** — Jordspyd er jordelektroden i bakken — ikke et vern og ikke et gruppevern.

#### 7. Huskeregel

Hvis det er feil på én kurs, skal kun den kursens gruppevern løse ut. Hvert gruppevern beskytter sin kurs og sin kurs alene.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/fordelingstavle` — Fordelingstavle og oppbygging
**Utvidet teori:** Leksjon *fordelingstavle*
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 82

---

### Spørsmål 83

**Spørsmål:** Overspenningsvern (OV) beskytter mot:

**Alternativer:**
- **A)** Transienter/overspenning
- **B)** Kun overlast langsomt
- **C)** Kun jordfeil
- **D)** Kun mørke

#### 1. Riktig svar

**A) Transienter/overspenning**

#### 2. Hvorfor riktig svar er riktig

Overspenningsvern (OV) monteres for å beskytte mot kortvarige spenningstopper — transienter — som oppstår ved lynnedslag i nærheten eller ved inn- og utkobling av store laster. Disse toppene varer mikrosekunder til millisekunder, men er kraftige nok til å ødelegge PCer, varmepumper og styreelektronikk. Overlast og jordfeil håndteres av helt andre vern.

#### 3. Hva konseptet betyr

Overspenning er spenning vesentlig over normalt nettnivå, men svært kortvarig. OV er koblet mellom fasene og jord, og leder overspenningspulsen bort til jord — i stedet for inn i utstyret. Overlast håndteres av automaten over tid. Jordfeil håndteres av RCD. OV håndterer impuls.

#### 4. Praktisk eksempel fra elektrikerfaget

Lynet slår ned 200 meter fra huset. Indusert overspenning i strømnettet treffer inntaket — OV ved inntak i tavlen leder transientpulsen til jord. Varmepumpen og PC-ene overlever. Uten OV hadde styrekortet i varmepumpen brent ut på millisekunder.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Overlast og jordfeil er langt mer kjente begreper, og kandidater blander dem med overspenning. Husk: OV = transient/lyn, MCB/automat = overlast/kortslutning, RCD = jordfeil. Tre ulike komponenter — tre ulike farer.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun overlast langsomt** — Overlast (langsom, for høy strøm over tid) håndteres av automaten — ikke av OV. OV reagerer på raske spenningstopper, ikke strømøkning.
- **C) Kun jordfeil** — Jordfeil håndteres av RCD. OV har ingen differansestrømsensor og vil ikke utløse ved jordfeil.
- **D) Kun mørke** — Mørke (lyset slukker) skjer ved strømbrudd — det er ikke hva OV beskytter mot og ikke relevant som distraktor.

#### 7. Huskeregel

Hvis lyn eller bryteroperasjon skaper en kort spenningstopp, er det OV som absorberer den. Installer OV ved inntak for å beskytte elektronikk mot transienter.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/fordelingstavle` — Fordelingstavle og oppbygging
**Utvidet teori:** Leksjon *fordelingstavle*
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 83

---

### Spørsmål 84

**Spørsmål:** Kursfortegnelse i tavle skal:

**Alternativer:**
- **A)** Være tydelig og oppdatert
- **B)** Manglers alltid
- **C)** Kun være muntlig
- **D)** Skjules

#### 1. Riktig svar

**A) Være tydelig og oppdatert**

#### 2. Hvorfor riktig svar er riktig

Kursfortegnelsen i tavlen er kartet over anlegget. Uten den vet ikke montøren, eieren eller brannvesenet hvilken bryter som styrer hva. NEK 400 krever tydelig og oppdatert merking. Muntlig overleverig er ikke tilstrekkelig — neste person som jobber på anlegget trenger skriftlig informasjon.

#### 3. Hva konseptet betyr

Kursfortegnelsen skal inkludere kursnummer, hva det betjener (rom/utstyr), verntype (B10/B16), RCD-gruppe hvis relevant, og eventuelt kabeldimensjon. Den skal henge på tavledøren, leses tydelig, og oppdateres hver gang anlegget endres. Feil eller utdatert merking gir farlig feilsøking og kan forsinke redningspersonell.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren ferdigstiller et tilbygg med tre nye kurser. Han oppdaterer kursfortegnelsen: «Kurs 12 — Tilbygg belysning — B10», «Kurs 13 — Tilbygg stikk — B16», «Kurs 14 — Tilbygg komfyr — B25». Kunden signerer samsvarserklæringen med kursfortegnelse som vedlegg. Neste montør vet nøyaktig hva alt er.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Mangler alltid» og «kun muntlig» høres ut som smarte snarveier i en travel hverdag, men bryter direkte krav i NEK 400. Kursfortegnelse er ikke et valgfritt tillegg — det er obligatorisk dokumentasjon.

#### 6. Hvorfor de andre svarene er feil

- **B) Manglers alltid** — Kursfortegnelse skal ikke mangle — den er et krav etter NEK 400. Et anlegg uten kursfortegnelse er ikke godkjent levert.
- **C) Kun være muntlig** — Kun muntlig overlevering holder ikke. Neste person på anlegget, som kanskje møter opp år senere, trenger skriftlig informasjon.
- **D) Skjules** — Skjult kursfortegnelse er ulovlig. Den skal alltid være lett tilgjengelig på tavledøren.

#### 7. Huskeregel

Hvis kursfortegnelsen mangler eller er utdatert, er anlegget ikke korrekt levert. Oppdater alltid fortegnelsen etter endringer og fest den tydelig på tavledøren.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/fordelingstavle` — Fordelingstavle og oppbygging
**Utvidet teori:** Leksjon *fordelingstavle*
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 84

---

### Spørsmål 85

**Spørsmål:** Typisk rekkefølge fra nett er:

**Alternativer:**
- **A)** Inntak → måler → hovedvern → kurser
- **B)** Kurs → inntak → sol
- **C)** Kun kurs uten inntak
- **D)** PE → L direkte

#### 1. Riktig svar

**A) Inntak → måler → hovedvern → kurser**

#### 2. Hvorfor riktig svar er riktig

Fra strømnettet til forbruker er det alltid én bestemt rekkefølge: inntak (tilknytningspunktet fra nettet) → måler (registrerer forbruk) → hovedvern (frakobler alt) → kursene (fordeler til rom og utstyr). Å snu rekkefølgen gir enten ingenting å måle, ingenting å beskytte, eller kortslutning.

#### 3. Hva konseptet betyr

Fordelingskjeden sikrer at: nettselskapets kabel kobles til inntaket, forbruket kan avleses via måler, hele anlegget kan kobles fra via hovedvern, og at hvert rom/utstyr beskyttes av sitt eget gruppevern. Rekkefølgen er logisk: energi inn → mål → beskytt → fordel.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren installerer ny tavle i nybygg. Fra inntaksskapet øverst monterer han måler, deretter B25 som hovedvern, så fire 30 mA RCD-er, og til slutt B16 og B10 per kurs. Han starter feilsøking fra inntaket og jobber nedover i hierarkiet. Rekkefølgen er ikke tilfeldig — den er logisk og lovpålagt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kurs → inntak» høres ut som å gå «baklengs», og «PE → L direkte» er åpenbart kortslutning — men i stresset eksamenssituasjon kan ulogiske alternativer forvirre. Husk: energi kommer alltid inn via inntaket FØRST.

#### 6. Hvorfor de andre svarene er feil

- **B) Kurs → inntak → sol** — Kursene kommer etter inntak, ikke før. Inntak er tilknytningspunktet fra nettselskapet — det må alltid komme først.
- **C) Kun kurs uten inntak** — Kurser uten inntak har ingen nett-tilknytning og ingen spenningsforsyning. Det gir ingenting.
- **D) PE → L direkte** — PE direkte til L er kortslutning — ikke en fordelingsrekkefølge. PE er beskyttelsesjord, ikke faseleder.

#### 7. Huskeregel

Rekkefølgen er alltid: inntak → måler → hovedvern → kurser. Energi inn → mål → beskytt → fordel.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/inntak-kurser` — Inntak og kurser
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § inntak-kurser
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 85

---

### Spørsmål 86

**Spørsmål:** Komfyr har typisk:

**Alternativer:**
- **A)** Egen kurs med høyere vern/dimensjon
- **B)** Delt kurs med 10 lamper
- **C)** Ingen vern
- **D)** Kun 6 A vern alltid

#### 1. Riktig svar

**A) Egen kurs med høyere vern/dimensjon**

#### 2. Hvorfor riktig svar er riktig

Komfyren er en av de høyeste enkeltlastene i en bolig — typisk 6–12 kW, som gir 26–52 A ved enfase eller 9–16 A per fase ved trefase. Den trenger en dedikert kurs dimensjonert for nettopp dette. Deler du komfyrkursen med belysning, vil den kursen raskt bli overbelastet — vernet løser ut eller kabelen overopphetes.

#### 3. Hva konseptet betyr

Store laster krever dedikert kurs av tre grunner: 1) Kabelen dimensjoneres for Ib uten å ta hensyn til andre forbrukere, 2) Vernet settes riktig uten å gå for lavt for andre, 3) Feil på komfyrkursen stopper bare komfyren — ikke belysning og øvrig elektrisk. NEK 400 har egne krav til komfyrkurs.

#### 4. Praktisk eksempel fra elektrikerfaget

Nytt kjøkken — montøren legger 5G6 fra tavlen til komfyrkontakten med B25 som vern. Kunden spør om man kan koble kaffemaskin og mikrobølgeovn på samme kurs. Nei — komfyren alene bruker full kapasitet. Kaffe og mikro får egne kurser på stikkontaktstripe.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Delt kurs med 10 lamper» og «kun 6 A vern» undervurderer enormt komfyrens strømbehov. 6 A gir bare 1380 W ved 230 V — komfyren trenger typisk 10–20 ganger mer enn det.

#### 6. Hvorfor de andre svarene er feil

- **B) Delt kurs med 10 lamper** — Delt kurs med lamper og komfyr gir overlastrisiko. Komfyren alene fyller kursen — andre forbrukere har ingenting å gå på.
- **C) Ingen vern** — Ingen vern på komfyrkurs er ulovlig. Alle kurser skal ha overstrømsvern.
- **D) Kun 6 A vern alltid** — 6 A vern gir bare 1380 W ved 230 V. En komfyr trenger typisk B20–B32. 6 A ville løse ut umiddelbart.

#### 7. Huskeregel

Komfyren skal alltid ha sin egen kurs. Hvis du deler komfyrkursen med andre forbrukere, vil den bli overbelastet og vernet løser ut.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/inntak-kurser` — Inntak og kurser
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § inntak-kurser
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 86

---

### Spørsmål 87

**Spørsmål:** Belastningsstrøm Ib brukes til:

**Alternativer:**
- **A)** Dimensjonere vern og kabel
- **B)** Bestemme farge på kabelisolasjon
- **C)** Beregne målerens visuelle plassering
- **D)** Fastsette antall stikk uten belastning

#### 1. Riktig svar

**A) Dimensjonere vern og kabel**

#### 2. Hvorfor riktig svar er riktig

Belastningsstrøm Ib er strømmen kretsen faktisk vil trekke under normal drift. Det er utgangspunktet for alt: du velger vern (In ≥ Ib) og kabel (Iz ≥ In) basert på Ib. Uten riktig Ib som grunnlag, kan du ende opp med for lite kabel som overopphetes, eller vern som løser ut unødvendig.

#### 3. Hva konseptet betyr

Ib beregnes fra effekt og spenning: enfase Ib = P/U, trefase Ib = P/(√3 × U × cos φ). Samtidighetsfaktor brukes når mange kurser sjelden trekker full last samtidig. Dimensjoneringsregelen er Iz ≥ In ≥ Ib — kabelen tåler vernets strøm, som igjen tillater belastningsstrømmen.

#### 4. Praktisk eksempel fra elektrikerfaget

Komfyr 7400 W enfase: Ib = 7400/230 = 32,2 A → velg B32 (In=32) og 5G6 mm² (Iz ≥ 36 A). Stue med lamper og TV samlet 1500 W: Ib = 1500/230 = 6,5 A → B16 er romslig. Begge dimensjoneringene starter med Ib.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Alternativene «kabel farge», «målerplassering» og «antall stikk uten belastning» handler ikke om dimensjonering. Ib handler utelukkende om strøm — elektriske størrelser, ikke estetikk eller fysisk plassering.

#### 6. Hvorfor de andre svarene er feil

- **B) Bestemme farge på kabelisolasjon** — Kabel farge er standardisert i NEK 400 og sier ingenting om dimensjoneringsbehov. Ib styrer tverrsnitt, ikke farge.
- **C) Beregne målerens visuelle plassering** — Målerens plassering er et installasjonsvalg basert på plass og tilgjengelighet — ikke beregnet fra Ib.
- **D) Fastsette antall stikk uten belastning** — Antall stikk uten belastningsberegning gir ingen informasjon om faktisk strømbehov. Ib krever kjent effekt og spenning.

#### 7. Huskeregel

Ib er utgangspunktet for all dimensjonering. Beregn Ib fra P/U, velg In ≥ Ib og Iz ≥ In.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/inntak-kurser` — Inntak og kurser
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § inntak-kurser
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 87

---

### Spørsmål 88

**Spørsmål:** TN-C-S innebærer at PEN splittes til N og PE i:

**Alternativer:**
- **A)** Fordelingstavle
- **B)** Hver stikkontakt
- **C)** Kun solcelle
- **D)** Aldri

#### 1. Riktig svar

**A) Fordelingstavle**

#### 2. Hvorfor riktig svar er riktig

TN-C-S er det vanligste norske inntakssystemet. PEN-lederen i inntakskabelen fra nettet bærer både jord og nøytralen i én leder. I fordelingstavlen splittes den til to separate ledere: N (nøytral, arbeidsstrøm tilbake) og PE (beskyttelsesjord, kun feilstrøm). Etter tavlen er de alltid to separate ledere.

#### 3. Hva konseptet betyr

TN = jordet nøytralpunkt ved transformator. C = PEN-kombinert leder fra transformator til tavle. S = separate N og PE fra tavle ut til forbrukerne. Splitten skjer én gang, ved tavlen — ikke ved hver stikkontakt. Etter splitten er det forbudt å koble N og PE sammen igjen (ville tilbakeføre til TN-C).

#### 4. Praktisk eksempel fra elektrikerfaget

Inntakskabelen 4G16 ankommer tavlen. Montøren kobler PEN til kombinert N/PE-skinne via kortslutningsplate. Derfra går separate N-ledere (blå) og PE-ledere (grønngul) ut til kursene. Montøren sjekker med multimeter at PE-skinnen og N-skinnen ikke bærer arbeidsstrøm på PE etter splitten.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Hver stikkontakt» er et klassisk feil svar — splitting ved stikkontaktene ville bety at PEN-leder gikk hele veien, noe som er forbudt etter inntaket. «Aldri» er totalt galt for norsk standard.

#### 6. Hvorfor de andre svarene er feil

- **B) Hver stikkontakt** — PEN splittes ikke i hver stikkontakt. Det skjer én gang — i fordelingstavlen. Fra tavlen er N og PE alltid separate.
- **C) Kun solcelle** — Solcelleanlegg har sin egen tilknytningsproblematikk. TN-C-S gjelder det ordinære nettilknyttede inntakssystemet.
- **D) Aldri** — I norsk standard praksis splittes alltid PEN i tavlen. «Aldri» er direkte feil.

#### 7. Huskeregel

I TN-C-S splittes PEN én gang — i fordelingstavlen — til N og PE. Fra tavlen og ut er de alltid to separate ledere.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/inntak-kurser` — Inntak og kurser
**Utvidet teori:** [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § inntak-kurser
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 88

---

### Spørsmål 89

**Spørsmål:** Formål med jording (PE) er:

**Alternativer:**
- **A)** Feilstrømvei og beskyttelse mot farlig spenning på kapsling
- **B)** Øke spenningen i nøytralleder
- **C)** Erstatte jordfeilvern fullt ut
- **D)** Redusere kabeldimensjon uten beregning

#### 1. Riktig svar

**A) Feilstrømvei og beskyttelse mot farlig spenning på kapsling**

#### 2. Hvorfor riktig svar er riktig

PE-lederens formål er todelt: 1) Den gir feilstrøm en lavimpedans returvei til transformatoren, slik at vernet utløser raskt ved isolasjonssvikt. 2) Den holder metallkapslinger (vaskemaskiner, stekeovner, sikringsskapet) på jordpotensial, slik at en person som berører dem ikke får sjokk. PE erstatter ikke RCD — de to jobber sammen.

#### 3. Hva konseptet betyr

PE skaper en ledende sti fra metallkapsling → PE-leder → tavle → PEN → transformator. Ved isolasjonssvikt i en motor går feilstrøm gjennom denne veien og utløser automaten eller RCD. Uten PE ville kapslinger kunnet stå spenningssatt lenge — og personen som berørte dem ville blitt en del av kretsen.

#### 4. Praktisk eksempel fra elektrikerfaget

Vaskemaskinen får isolasjonssvikt i motoren — fase berører metallkassen. Siden kassen er koblet til PE (grønngul leder i stikkontakten), renner feilstrøm gjennom PE-lederen og utløser 30 mA RCD på under 40 ms. Ingen sjokk for personen. Uten PE hadde kassen stått på 230 V til noen tok i den.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Erstatte RCD» og «redusere kabeldimensjon» er helt feil formål for PE. PE og RCD utfyller hverandre — de erstatter ikke hverandre. PE uten RCD er ikke tilstrekkelig personvern alene.

#### 6. Hvorfor de andre svarene er feil

- **B) Øke spenningen i nøytralleder** — PE øker ikke spenningen i nøytralen — den fører feilstrøm til jord. Disse er to fullstendig ulike funksjoner.
- **C) Erstatte jordfeilvern fullt ut** — PE erstatter ikke RCD. PE er feilstrømveien; RCD er sensoren som oppdager lekkasjen. Begge er nødvendige i TN.
- **D) Redusere kabeldimensjon uten beregning** — PE reduserer ikke kabeldimensjon. Kabel dimensjoneres fra Ib og Iz — PE er en sikkerhetsleder, ikke en dimensjoneringsparameter.

#### 7. Huskeregel

PE gir to ting: feilstrømvei som utløser vernet, og sikker kapsling for alle metalloverflater. Begge deler er livsviktige.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/jording-potential` — Jording og potentialutjevning
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jording-potential
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 89

---

### Spørsmål 90

**Spørsmål:** Potentialutjevning kobler:

**Alternativer:**
- **A)** Ledende deler for å unngå potensialforskjell
- **B)** Kun fase og fase
- **C)** Kun N og L
- **D)** Ingenting

#### 1. Riktig svar

**A) Ledende deler for å unngå potensialforskjell**

#### 2. Hvorfor riktig svar er riktig

Potentialutjevning binder alle ledende deler i et rom — vannrør, avløpsrør, dusjarmatur, badekar — til same potensial via PE. Poenget er at selv om én del uventet får spenning ved en feil, skal det ikke oppstå farlig potensialforskjell mellom de delene et menneske kan berøre samtidig. Det er ikke en kobling av strømledere.

#### 3. Hva konseptet betyr

Ved isolasjonssvikt kan metallrør få spenning på seg. Uten utjevning kan det være 230 V mellom dusjhodet og avløpsrøret — begge deler du berører i dusjen. Med supplerende utjevning (lokalt i bad) og hovedutjevning (til tavle) er alle deler på samme potensial, og potensialforskjellen er nær null.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren installerer ny dusj. Han kobler grønngul utjevningsleder fra kobberrøret under badekaret, rørfestet og dusjstangen til utjevningsskinnen under vasken, som igjen er koblet til PE-skinnen i tavlen. Kontinuitetstest bekrefter under 1 Ω mellom alle deler. Farlig potensialforskjell er eliminert.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun fase og fase» og «kun N og L» høres ut som kobling av strøm — men potentialutjevning handler om å binde passive ledende konstruksjonsdeler til samme potensial. Det er ingen arbeidsstrøm i utjevningslederne under normal drift.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun fase og fase** — Kobling av fase og fase er kortslutning eller trefasekobling — ingenting med utjevning. Utjevning kobler passive metallkonstruksjoner.
- **C) Kun N og L** — N og L er arbeidslederne — utjevning kobler rør, armaturer og kapper til PE, ikke arbeidslederne til hverandre.
- **D) Ingenting** — Utjevningsledere kobler definitivt noe — alle ledende deler i badet til PE. «Ingenting» er direkte galt.

#### 7. Huskeregel

Potentialutjevning binder alle metalloverflater du kan berøre i en sone til PE. Hvis du ikke gjør dette, kan det oppstå dødelig potensialforskjell ved feil.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/jording-potential` — Jording og potentialutjevning
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jording-potential
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 90

---

### Spørsmål 91

**Spørsmål:** I TN-system kommer jord tilbake via:

**Alternativer:**
- **A)** PE/PEN til transformator
- **B)** Kun luft
- **C)** Kun isolasjon
- **D)** Kun batteri

#### 1. Riktig svar

**A) PE/PEN til transformator**

#### 2. Hvorfor riktig svar er riktig

I TN-systemet er transformatorens nøytralpunkt jordet. Det betyr at jordfeilstrøm kan returnere via PE (og PEN) hele veien tilbake til transformatoren — og lukke kretsen med lav impedans. Denne lukkede sløyfen er hele grunnlaget for at automaten kan utløse raskt ved jordfeil. Luft, isolasjon og batteri kan ikke lede strøm tilbake.

#### 3. Hva konseptet betyr

TN = Terra (jord) + Nøytral jordet. Returveien ved jordfeil er: feilsted → PE-leder i kursen → PE-skinne i tavle → PEN i inntakskabel → jordpunkt ved transformator. Lav impedans i sløyfen gir høy feilstrøm som utløser automaten raskt. Sløyfeimpedans måles for å verifisere dette.

#### 4. Praktisk eksempel fra elektrikerfaget

Jordfeil i komfyr på bad — feilstrøm går fra isolasjonssvikt, via metallkassen til PE-lederen, gjennom tavlen, via inntaks-PEN til transformatoren, og tilbake via faselederen. B25 løser ut på under 0,4 sekunder. Montøren forstår dette ved feilsøking — høy sløyfeimpedans ville ha forsinket utløsningen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Via luft», «isolasjon» og «batteri» er konstruert for å virke absurde — men under eksamen kan distraksjon føre til at man velger feil alternativ. TN-jord returnerer alltid via PE/PEN som ledende metall — ikke gjennom luft.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun luft** — Feilstrøm returnerer ikke via luft. Luft er isolator og leder ikke strøm under normale betingelser.
- **C) Kun isolasjon** — Isolasjon hindrer strøm — det er dens hensikt. Det kan ikke fungere som returvei for feilstrøm.
- **D) Kun batteri** — Batteri er ikke del av nettjordingssystemet. Det er en separat energikilde.

#### 7. Huskeregel

I TN-systemet returnerer jordfeilstrøm via PE/PEN til transformatoren. Denne ledende sløyfen er forutsetningen for at automaten utløser raskt.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/jording-potential` — Jording og potentialutjevning
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jording-potential
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 91

---

### Spørsmål 92

**Spørsmål:** PE-leder skal:

**Alternativer:**
- **A)** Aldri brytes for å «fikse» jordfeil
- **B)** Alltid fjernes
- **C)** Byttes med N
- **D)** Kun brukes som fase

#### 1. Riktig svar

**A) Aldri brytes for å «fikse» jordfeil**

#### 2. Hvorfor riktig svar er riktig

PE-lederen er sikkerhetssystemets ryggrad. Bryter du PE — selv med godt formål, som å stoppe en irriterende RCD — fjerner du feilstrømveien. Neste gang det oppstår isolasjonssvikt, vil kapslinger stå spenningssatt uten at noen vern utløser. Det er direkte livsfarlig.

#### 3. Hva konseptet betyr

PE er obligatorisk og permanent. Å bryte PE for å «fikse» en utløsende RCD er en livsfarlig kortsiktig løsning — feilen som utløser RCD-en finnes fortsatt, men nå er det ingen som varsler om den. Riktig handling er å reparere isolasjonsfeil, bytte defekt utstyr eller finne lekkasjestrøm.

#### 4. Praktisk eksempel fra elektrikerfaget

RCD løser ut på vaskekjøkkenet. Huseieren klipper PE-lederne i vaskemaskinstikkontakten for å «fikse» problemet. RCD slutter å løse ut — men neste gang motoren lekker, er metallkassen på vaskemaskinen på 230 V. Den neste som åpner luken risikerer elektrokusjon. Montøren som kommer inn etterpå finner isolasjonssvikten, bytter vaskemaskinen og gjenoppretter PE.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Alltid fjernes», «byttes med N» og «brukes som fase» er alle direkte farlige. I praksis skjer slike feil — særlig bytte av PE og N — hos folk som ikke vet bedre. Hold disse funksjonene klart adskilt.

#### 6. Hvorfor de andre svarene er feil

- **B) Alltid fjernes** — PE skal aldri fjernes. Den er obligatorisk sikkerhetsleder og ikke et tillegg som kan hoppes over.
- **C) Byttes med N** — PE og N skal aldri byttes om. N fører arbeidsstrøm; PE fører kun feilstrøm. Forveksling er direkte farlig.
- **D) Kun brukes som fase** — PE skal aldri brukes som fase. Den er beskyttelsesjord og ikke en strømleder.

#### 7. Huskeregel

Hvis RCD-en løser ut, er det et symptom på en feil — finn og reparer feilen. Å bryte PE er livsfarlig og forbudt.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/jording-potential` — Jording og potentialutjevning
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jording-potential
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 92

---

### Spørsmål 93

**Spørsmål:** Kabeldimensjon velges blant annet etter:

**Alternativer:**
- **A)** Belastning og forlegning
- **B)** Kun farge
- **C)** Kun merke på verktøy
- **D)** Kun lengde uten strøm

#### 1. Riktig svar

**A) Belastning og forlegning**

#### 2. Hvorfor riktig svar er riktig

Kabeldimensjonen (mm²) bestemmer kabelens strømføringsevne Iz. For å velge riktig dimensjon trenger du to ting: hvor mye strøm kretsen faktisk trekker (Ib) og hvilken installasjonsmetode som brukes (forlegning påvirker kjøling og dermed Iz). Farge, verktøymerke og lengde uten strøm gir ingenting av dette.

#### 3. Hva konseptet betyr

Iz er hentet fra tabeller i NEK 400 etter installasjonsmetode: kabel i luft har høyere Iz enn kabel i rør i isolert vegg. Regelen Iz ≥ In ≥ Ib binder dem sammen: kabelen tåler vernets strøm, vernet beskytter kabelen og er satt til å tillate belastningsstrøm. Alle tre størrelser henger sammen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal legge kurs for badstue: P = 3000 W, U = 230 V, Ib = 13 A. Kabelen legges i rør i isolert vegg — NEK 400 tabell gir Iz for 2,5 mm² i rør i vegg ≈ 16 A. B16 som vern. Iz(16) ≥ In(16) ≥ Ib(13) — alle krav oppfylt. Uten riktig Iz fra forleggingstabellen kan kabelen dimensjoneres feil.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Farge, verktøymerke og «lengde uten strøm» er konstruerte distraktorer. Tenk alltid: hva sier noe om STRØM og VARME? Det er Ib og forlegning. Lengde kan påvirke spenningsfall, men ikke dimensjoneringen av Iz mot Ib.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun farge** — Kabel farge følger standard (grønngul = PE, blå = N, brun/svart = fase) — fargen sier ingenting om tverrsnitt og dimensjonering.
- **C) Kun merke på verktøy** — Merke på verktøy er helt irrelevant for kabelvalg. Ib og Iz styrer kabeltverrsnitt.
- **D) Kun lengde uten strøm** — Lengde alene uten kjent strøm gir ikke dimensjon. Spenningsfall er en separat beregning som kan krevere større kabel, men utgangspunktet er alltid Ib og Iz.

#### 7. Huskeregel

Kabeldimensjon velges fra to ting: belastningsstrøm Ib og forlegning (Iz). Slå opp Iz i tabell etter installasjonsmetode og pass at Iz ≥ In ≥ Ib.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/kabel-dimensjonering` — Kabel og dimensjonering (grunnlag)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § kabel-dimensjonering
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 93

---

### Spørsmål 94

**Spørsmål:** 3G2,5 betyr:

**Alternativer:**
- **A)** 3 ledere, 2,5 mm²
- **B)** 3 kW, 2,5 timer
- **C)** 3 V, 2,5 A
- **D)** 3 kurs, 2,5 m

#### 1. Riktig svar

**A) 3 ledere, 2,5 mm²**

#### 2. Hvorfor riktig svar er riktig

Kabelmerking er en standardisert kode: antall ledere, G (med grønngul jord) og tverrsnitt i mm². 3G2,5 betyr altså tre ledere (L, N og PE) med 2,5 mm² tverrsnitt. Ikke kilowatt, ikke volt, ikke antall kurs og ikke meter.

#### 3. Hva konseptet betyr

Systemet fungerer slik: første tall = antall ledere, G = inkludert jord (grønngul PE), siste tall = tverrsnitt mm². 3G2,5 = L + N + PE, alle 2,5 mm². 5G6 = L1 + L2 + L3 + N + PE, alle 6 mm² (til komfyr). Uten G = ingen grønngul jordleder inkludert (sjeldnere i installasjonskabel).

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bestiller materiell til tre nye kurser: stue og gang (3G2,5), komfyr (5G6), varmepumpe utvendig enhet (3G4). Han leser merkingen på kabeldrum og sjekker mot prosjekteringstegningen. Feil bestilling av kabel koster tid og ekstra arbeid.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Tallene i 3G2,5 ligner på kilowatt, volt, ampere og meter — og kandidater kan assosiere feil. Nøkkelregelen: kabelmerking handler alltid om ANTALL LEDERE og TVERRSNITT, aldri om effekt, spenning eller lengde.

#### 6. Hvorfor de andre svarene er feil

- **B) 3 kW, 2,5 timer** — 3 kW og 2,5 timer er effekt og tid — helt andre fysiske størrelser. Kabelmerking handler ikke om disse.
- **C) 3 V, 2,5 A** — 3 V og 2,5 A er spenning og strøm — ikke kabelens tverrsnittsmerking.
- **D) 3 kurs, 2,5 m** — 3 kurs og 2,5 m er antall kurser og lengde — ikke hva 3G2,5 betyr.

#### 7. Huskeregel

3G2,5 = 3 ledere med jord (G), 2,5 mm² tverrsnitt. Antall ledere × G × tverrsnitt — aldri effekt, spenning eller lengde.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/kabel-dimensjonering` — Kabel og dimensjonering (grunnlag)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § kabel-dimensjonering
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 94

---

### Spørsmål 95

**Spørsmål:** Grunnregel for dimensjonering:

**Alternativer:**
- **A)** Iz ≥ In ≥ Ib (forenklet)
- **B)** Kabel alltid minst mulig
- **C)** Vern alltid størst mulig uten kontroll
- **D)** Ingen regler

#### 1. Riktig svar

**A) Iz ≥ In ≥ Ib (forenklet)**

#### 2. Hvorfor riktig svar er riktig

Grunnregelen Iz ≥ In ≥ Ib sikrer at systemet er koordinert: kabelen tåler vernets utløsningsstrøm, og vernet er satt til å beskytte kabelen mens det tillater den faktiske belastningsstrømmen. Bryter du denne regelen — f.eks. for stor vern mot liten kabel — kan kabelen overopphetes og brenne før vernet løser ut.

#### 3. Hva konseptet betyr

Iz = kabelens strømføringsevne fra tabell etter forlegning. In = vernets nominelle strøm (merket på automaten, f.eks. B16 = 16 A). Ib = beregnet belastningsstrøm fra P/U. Regelen er at alle tre er koordinert: Iz ≥ In betyr kabel tåler vernets strøm; In ≥ Ib betyr vernet tillater normal drift uten unødig utløsning.

#### 4. Praktisk eksempel fra elektrikerfaget

Stue: Ib = 14 A, velg B16 (In = 16 A), 3G2,5 i rør gir Iz ≈ 20 A. Sjekk: Iz(20) ≥ In(16) ≥ Ib(14) ✓. Badstue: Ib = 13 A, velg B16, 3G2,5 frittvil Iz ≈ 23 A. Sjekk: Iz(23) ≥ In(16) ≥ Ib(13) ✓. Regelen er enkel å sjekke når du har tre tall.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Minst mulig kabel» virker kostnadseffektivt, og «størst mulig vern» virker som ekstra sikkerhet. Begge er farlige — for liten kabel overopphetes, for stort vern beskytter ikke kabelen. Koordinering er obligatorisk.

#### 6. Hvorfor de andre svarene er feil

- **B) Kabel alltid minst mulig** — Minst mulig kabel uten beregning gir overoppheting. Kabelen må dimensjoneres etter Ib og forlegning — ikke etter ønske om å spare.
- **C) Vern alltid størst mulig uten kontroll** — Størst mulig vern uten koordinering gir dårlig kabelbeskyttelse. Vernet løser ikke ut ved overbelastning av kabelen.
- **D) Ingen regler** — Det finnes klare regler — Iz ≥ In ≥ Ib er fundamentet for all dimensjonering i NEK 400.

#### 7. Huskeregel

Sjekk alltid: Iz ≥ In ≥ Ib. Kabelen tåler vernets strøm; vernet er satt til å tillate belastningen.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/kabel-dimensjonering` — Kabel og dimensjonering (grunnlag)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § kabel-dimensjonering
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 95

---

### Spørsmål 96

**Spørsmål:** For liten kabel ved høy strøm gir:

**Alternativer:**
- **A)** Overoppheting og brannfare
- **B)** Lavere risiko
- **C)** Bedre isolasjon alltid
- **D)** Ingen effekt

#### 1. Riktig svar

**A) Overoppheting og brannfare**

#### 2. Hvorfor riktig svar er riktig

En for liten kabel har for høy elektrisk motstand. Når strøm over kabelens kapasitet løper gjennom, omdannes den ekstra elektriske energien til varme (P = I²R). Over tid økes temperaturen, isolasjonen brytes ned, og det kan starte brann i veggen — uten at noe vern nødvendigvis har løst ut, fordi feilen er i kabelen, ikke i vernet.

#### 3. Hva konseptet betyr

Kabelens strømføringsevne Iz er det øvre grensen for kontinuerlig strøm uten termisk skade. Over Iz stiger temperaturen over isolasjonens grense. Et for lite vern beskytter kabelen; et for stort vern beskytter ikke kabelen og lar overbelastning skje. Derfor er Iz ≥ In obligatorisk.

#### 4. Praktisk eksempel fra elektrikerfaget

1,5 mm² kabel (Iz ≈ 13 A i rør) brukt på en kurs med B20 vern og faktisk last på 18 A. B20 løser ikke ut — strømmen er under In. Men kabelen er over Iz og varmes opp. Etter måneder med slik overbelastning begynner isolasjonen å smelte bak en veggplate. Brann oppstår uten noen advarsel. Montøren oppgraderer til 2,5 mm² og B16.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Lavere risiko» og «bedre isolasjon» er direkte motsatt av hva som faktisk skjer. For liten kabel gir alltid høyere risiko — aldri lavere. Overoppheting er det grunnleggende problemet.

#### 6. Hvorfor de andre svarene er feil

- **B) Lavere risiko** — Overoppheting øker risikoen — den senker den ikke. For liten kabel er en av de vanligste branntårsakene i norske boliger.
- **C) Bedre isolasjon alltid** — Overoppheting svekker isolasjonen — den forbedrer den ikke. Høy temperatur bryter ned polymerene i isolasjonsmaterialet over tid.
- **D) Ingen effekt** — For liten kabel har svært stor effekt — termisk nedbrytning og brannfare. «Ingen effekt» er direkte feil.

#### 7. Huskeregel

Hvis kabelen er for liten for strømmen som løper, overopphetes den og kan starte brann. Sørg alltid for at Iz ≥ In.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/kabel-dimensjonering` — Kabel og dimensjonering (grunnlag)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § kabel-dimensjonering
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 96

---

### Spørsmål 97

**Spørsmål:** Selektivitet betyr at:

**Alternativer:**
- **A)** Vern nærmest feilen løser ut først
- **B)** Hele anlegget alltid slås ut
- **C)** Ingen vern noensinne løser ut
- **D)** Kun hovedvern brukes

#### 1. Riktig svar

**A) Vern nærmest feilen løser ut først**

#### 2. Hvorfor riktig svar er riktig

Selektivitet betyr at kun vernet nærmest feilen — det som sitter rett foran den feilede kretsen — løser ut. Resten av anlegget forblir i drift. I en bolig betyr det at kortslutning i stuelyset bare slår ut stuekursen, ikke kjøkken, bad og gang. Uten selektivitet mister du alt strøm ved enhver liten feil.

#### 3. Hva konseptet betyr

Selektivitet oppnås ved at undergruppevernene har lavere In og raskere utløsningstid enn overliggende vern. Automaten nærmest feilen ser mest strøm og reagerer raskest. Hovedvernet ser samme strøm, men er satt til høyere terskel og er tregere — det sitter stille. Selektivitet planlegges ved tavleprosjektering.

#### 4. Praktisk eksempel fra elektrikerfaget

Kortslutning i lampe på stue. B16 for stuekursen løser ut — kun stuelyset slukker. Kjøkken, bad og gang forblir på. Montøren finner utløst B16 i tavlen, feilsøker og reparerer lampen. Uten selektivitet ville kortslutningen ha løst ut hovedvern B25 — hele huset spenningsløst.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Hele anlegget alltid» og «ingen vern løser ut» er begge gale ytterpunkter. Selektivitet er akkurat midtveien: riktig vern løser ut, resten forblir upåvirket.

#### 6. Hvorfor de andre svarene er feil

- **B) Hele anlegget alltid slås ut** — Hele anlegget ut ved enhver feil er manglende selektivitet — dårlig prosjektering. I et selektivt system isoleres feilen lokalt.
- **C) Ingen vern noensinne løser ut** — Vern skal løse ut ved feil. Selektivitet handler om HVILKET vern som løser ut — ikke at ingen gjør det.
- **D) Kun hovedvern brukes** — Kun ett hovedvern uten undergruppeselektivitet gir alltid totalbortfall ved enhver feil, uansett størrelse.

#### 7. Huskeregel

Selektivitet betyr at vernet nærmest feilen løser ut — resten forblir på. Hvis hele anlegget slås ut av en liten kursfeil, mangler selektivitet.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/vern-selektivitet` — Vern og selektivitet (intro)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § vern-selektivitet
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 97

---

### Spørsmål 98

**Spørsmål:** Typisk selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD gir ved jordfeil på kurs at:

**Alternativer:**
- **A)** 30 mA bør løse ut først
- **B)** 300 mA alltid slår ut alle kurser uten unntak
- **C)** Ingen av vernene skal løse ut
- **D)** Begge vernene permanent deaktiveres

#### 1. Riktig svar

**A) 30 mA bør løse ut først**

#### 2. Hvorfor riktig svar er riktig

Med 30 mA gruppe-RCD og 300 mA hoved-RCD er prinsippet at 30 mA-vernet reagerer raskere og ved lavere differansestrøm. Ved jordfeil på en kurs (f.eks. vaskemaskin) ser 30 mA gruppe-RCD feilen direkte og løser ut — resten av boligen beholder strøm. 300 mA-vernet skal bare gripe inn hvis feilen er i fellesanlegget foran gruppe-RCD-ene.

#### 3. Hva konseptet betyr

Selektivitet i RCD-hierarki fungerer på to måter: følsomhet (30 mA vs. 300 mA) og tid (gruppe-RCD er raskere, hoved-RCD er tidsforsinkede 'S-type'). Ved lokal jordfeil på kurs: 30 mA gruppe-RCD reagerer → 300 mA hoved-RCD sitter stille. Hvis feilen er i inntaksledningen: 300 mA hoved-RCD reagerer → alle gruppe-RCD-er avhengig av hoved-RCD slukker.

#### 4. Praktisk eksempel fra elektrikerfaget

Jordfeil i vaskemaskin: 30 mA RCD for vaskekjøkken utløser. Stue, bad og kjøkken beholder strøm. Montøren isolerer vaskemaskin, måler isolasjon og finner feilen. 300 mA hoved-RCD har ikke rørt seg. Uten selektivitet i RCD hadde hele boligen mistet strøm ved vaskemaskinens jordfeil.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «300 mA alltid slår ut alle» ignorerer det selektive prinsippet. 300 mA-vernet er der for feil FØR gruppevern — ikke for feil etter. Husk hierarkiet: 30 mA gruppe → 300 mA hoved.

#### 6. Hvorfor de andre svarene er feil

- **B) 300 mA alltid slår ut alle kurser uten unntak** — 300 mA hoved-RCD skal ikke løse ut ved lokal jordfeil på en kurs — da har 30 mA gruppe-RCD-en gjort jobben sin. 300 mA er backup for fellesfeil.
- **C) Ingen av vernene skal løse ut** — RCD-ene skal løse ut ved jordfeil — det er hele poenget. Spørsmålet handler om rekkefølge og hierarki, ikke om å unngå utløsning.
- **D) Begge vernene permanent deaktiveres** — Permanent deaktivering av RCD er forbudt og livsfarlig. Selektivitet løser problemet på riktig måte.

#### 7. Huskeregel

30 mA gruppe-RCD løser ut lokalt ved kursfeil. 300 mA hoved-RCD er backup for feil i fellesanlegget. De arbeider hierarkisk — ikke begge på én gang.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/vern-selektivitet` — Vern og selektivitet (intro)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § vern-selektivitet
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 98

---

### Spørsmål 99

**Spørsmål:** Feil vernvalg kan gi:

**Alternativer:**
- **A)** Brann, utilsiktede utløsninger eller dårlig beskyttelse
- **B)** Alltid lavere energiforbruk
- **C)** Automatisk bedre selektivitet
- **D)** Unngåelse av all termisk belastning

#### 1. Riktig svar

**A) Brann, utilsiktede utløsninger eller dårlig beskyttelse**

#### 2. Hvorfor riktig svar er riktig

Feil vernvalg er en av de viktigste praksisfeilene i elektrofaget. For stort vern beskytter ikke kabelen og lar overbelastning skje. For lite vern løser ut unødvendig og gir klager fra kunden. Feil karakteristikk (B vs. C) gir feil utløsningstid for lasten. Manglende RCD gir ingen jordfeilbeskyttelse. Alt dette er koordineringsfeil.

#### 3. Hva konseptet betyr

Vernvalg er tredelt: 1) Overstrømskarakteristikk — B (bolig, lys), C (motor, transformator), D (ekstremt høy innrushstrøm). 2) Nominell strøm In koordinert med kabel Iz og belastning Ib. 3) RCD med riktig utløsestrøm (30 mA personvern, 300 mA brannvern). Feil på ett av disse punktene gir sikkerhetsproblem.

#### 4. Praktisk eksempel fra elektrikerfaget

Ny kurs for varmepumpe: montøren velger B16, men motoren har høy innrushstrøm og utløser B16 ved oppstart. Han bytter til C16 — motoren starter uten problem, og kabelen er fortsatt beskyttet. En annen montør har satt B32 på en 2,5 mm² kurs — vernet beskytter ikke kabelen som kan overopphetes.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Lavere energiforbruk» og «automatisk bedre selektivitet» er feil — vernvalg påvirker ikke energiforbruk, og selektivitet krever bevisst prosjektering, ikke tilfeldig vernstørrelse.

#### 6. Hvorfor de andre svarene er feil

- **B) Alltid lavere energiforbruk** — Feil vernvalg gir ikke lavere energiforbruk. Vernet kontrollerer sikring — ikke forbruk. Energiforbruk styres av utstyret, ikke vernets karakteristikk.
- **C) Automatisk bedre selektivitet** — Selektivitet oppnås ved bevisst koordinering av vern i hierarki — det skjer ikke automatisk av seg selv.
- **D) Unngåelse av all termisk belastning** — Feil vern øker den termiske risikoen — det unngår den ikke. Et oversized vern beskytter ikke kabelen.

#### 7. Huskeregel

Velg alltid vern med riktig karakteristikk (B/C/D), koordinert In mot kabelens Iz og belastningens Ib, og med RCD der det kreves.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/vern-selektivitet` — Vern og selektivitet (intro)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § vern-selektivitet
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 99

---

### Spørsmål 100

**Spørsmål:** Hovedvern vs gruppevern — hovedvern:

**Alternativer:**
- **A)** Beskytter hele tavle/inntak
- **B)** Kun én lampe
- **C)** Kun PE
- **D)** Kun data

#### 1. Riktig svar

**A) Beskytter hele tavle/inntak**

#### 2. Hvorfor riktig svar er riktig

Hovedvernet beskytter hele fordelingen — alle kurser, alle RCD-er, alle kabler fra tavlen og ut. Det sitter mellom inntaket og resten, og ved kortslutning eller overbelastning i fellesanlegget løser det ut og frakobler alt. Gruppevernet beskytter kun sin ene kurs. De er i hierarki, ikke likestilte.

#### 3. Hva konseptet betyr

Hierarkiet er: nett → inntak → (måler) → hovedvern → (RCD) → gruppevern per kurs → forbruker. Hovedvernet har høyere In enn alle gruppevern og er normalt tregere (selektivitet). Det sikrer inntakskabelen og tavlen mot totalfeil. Gruppevernet sikrer kun sin kurs.

#### 4. Praktisk eksempel fra elektrikerfaget

Tavlen har B25 som hovedvern og B10, B16, B20 som gruppevern. Kortslutning på stuekurs: B16 løser ut (selektivt). Kortslutning ved inntaket: B25 løser ut — hele tavlen av. Montøren vet at ved feil på én kurs er det gruppevernet som løser ut; ved feil i tavlen er det B25.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun én lampe» hører til én forbruker — det er kursens gruppevern som beskytter det, ikke hovedvernet. «Kun PE» og «kun data» er distraktorer. Husk: hoved = hele tavlen, gruppe = én kurs.

#### 6. Hvorfor de andre svarene er feil

- **B) Kun én lampe** — Én lampe beskyttes av sin kurs' gruppevern — ikke av hovedvernet. Hovedvernet er for hele fordelingen.
- **C) Kun PE** — PE er beskyttelseslederen — det er ikke et vern. PE og vern er to ulike ting med ulike funksjoner.
- **D) Kun data** — En datakurs beskyttes av sitt eget gruppevern. Hovedvernet er ikke spesifikt for noen enkelt kurs.

#### 7. Huskeregel

Hovedvern = beskytter hele tavlen og inntakskabelen. Gruppevern = beskytter kun sin ene kurs. Aldri bland dem.

#### 8. Kobling til teori-leksjon

**Leksjon:** `installasjon/vern-selektivitet` — Vern og selektivitet (intro)
**Utvidet teori:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § vern-selektivitet
**Kompetansemål:** K05
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)
**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål 100

---
