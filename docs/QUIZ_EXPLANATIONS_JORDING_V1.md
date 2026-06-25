# El-Teori — Quiz-forklaringer Jording-modulen v1

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Jording Micro Lessons  
**Kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1 (40 spørsmål)  
**Teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) v1.0.1  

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
### Spørsmål J01

**Spørsmål:** Ved verifikasjon av ny stikkontaktkurs måler montøren 0,3 Ω mellom PE-klemme i stikk og PE-skinne i tavle. Automat B16 er montert. Hva er hovedformålet med denne målingen i forhold til jordingsfunksjonen?

**Alternativer:**
- Bekrefte lav impedans i feilstrømsløyfe slik at vern kan utløse raskt ved jordfeil — ikke «måle jord» generelt
- Erstatte isolasjonsmåling L–PE
- Dokumentere at PE har samme spenning som N under normal drift
- Vise at jordelektroden alene har riktig motstand

#### 1. Riktig svar

**Bekrefte lav impedans i feilstrømsløyfe slik at vern kan utløse raskt ved jordfeil — ikke «måle jord» generelt**

#### 2. Hvorfor riktig svar er riktig

Målingen av 0,3 Ω mellom PE-klemme i stikk og PE-skinne i tavle verifiserer at beskyttelseslederen er kontinuerlig og har lav impedans hele veien. Det er nettopp denne feilstrømveien — fase → feil → PE → tilbake til jordpunkt — som gjør at automat B16 kan utløse raskt ved jordfeil. Målingen handler altså om feilstrømsløyfe og automatisk utkobling, ikke om generell «jordkvalitet» eller isolasjon.

#### 3. Hva konseptet betyr

PE-kontinuitet og lav impedans i feilstrømsløyfe er grunnlaget for beskyttelse mot indirekte berøring i TN-anlegg. Ved isolasjonssvikt skal feilstrømmen finne vei tilbake via PE/PEN slik at vern utløser innen kravtid (NEK 400 kap. 411). Kontinuitetsmåling bekrefter at lederbanen er hel; loop impedance (Zs) bekrefter at total løkke er lav nok. Jordingsmotstand på elektrode alene sier lite om PE-banen i installasjonen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har montert stikkontaktkurs og skal verifisere før overlevering etter FEL § 12. Han måler 0,3 Ω PE-kontinuitet og dokumenterer det i målerapporten — det bekrefter at grønn/gul leder er koblet riktig hele veien. Deretter måler han Zs på kursen for å bekrefte at B16 faktisk utløser ved jordfeil. Isolasjon L–PE er et separat steg som ikke erstattes av PE-kontinuitet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Mange velger «måle jordelektroden» fordi ordet «jording» står i spørsmålet. I TN-system er hovedreturveien via nettets jordede nøytral — PE-kontinuitet og sløyfeimpedans er det som verifiseres på kurs, ikke RA på spyd alene.

#### 6. Hvorfor de andre svarene er feil

- **Erstatte isolasjonsmåling L–PE** — Isolasjonsmåling L–PE sjekker om det er lekkasje mellom fase og jord — et annet målepunkt enn PE-kontinuitet. Begge inngår i verifikasjon, men erstatter ikke hverandre.
- **Dokumentere at PE har samme spenning som N under normal drift** — At PE og N har samme potensial under normal drift er et systemtrekk i TN — det er ikke det montøren verifiserer med ohmmeter mellom stikk-PE og tavle-PE.
- **Vise at jordelektroden alene har riktig motstand** — Jordelektrodens motstand (RA) dokumenterer kontakt med jordmassen. PE-kontinuitet i installasjonen er en egen måling — elektrode alene bekrefter ikke kursens feilstrømvei.

#### 7. Huskeregel

PE-kontinuitet + lav Zs = feilstrømvei for rask utkobling. Ikke forveksle med isolasjon eller RA.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Verifikasjonsscenario der montøren måler lav Ω mellom PE-punkter. Spørsmålet ber om hovedformål i forhold til jordingsfunksjonen — kandidaten skal koble målingen til feilstrømsløyfe og vernutløsning.
- **Ord som avslører riktig svar:** «PE-klemme», «PE-skinne», «kontinuitet», «lav impedans», «feilstrømsløyfe» og «automat utløser» peker mot feilstrømvei — ikke isolasjon eller elektrode alene.
- **Distraktorer som ofte lurer:** «Måle jord» uten kontekst frister til jordelektrode. «Erstatte isolasjonsmåling» blander to ulike verifikasjonssteg. «Samme spenning som N» er TN-systemtrekk, ikke måleformål.
- **Slik eliminerer du feil svar:** Steg 1: Målingen er mellom to PE-punkter — det er kontinuitet/sløyfe, ikke isolasjon. Steg 2: Strikk jordelektrode alene. Steg 3: Strikk N-potensial. Steg 4: Velg feilstrømsløyfe for rask vernutløsning.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J02

**Spørsmål:** Hva skiller beskyttelsesjord (PE) fra funksjonsjord i et TN-anlegg?

**Alternativer:**
- PE er del av feilbeskyttelsessystemet og skal føre feilstrøm — funksjonsjord er for drift/EMC og erstatter ikke PE
- PE og funksjonsjord er alltid samme leder i bolig
- Funksjonsjord kan brukes som PE hvis tverrsnittet er stort nok
- PE brukes kun i IT-system — aldri i TN

#### 1. Riktig svar

**PE er del av feilbeskyttelsessystemet og skal føre feilstrøm — funksjonsjord er for drift/EMC og erstatter ikke PE**

#### 2. Hvorfor riktig svar er riktig

Beskyttelsesjord (PE) er en integrert del av feilbeskyttelsessystemet og skal føre feilstrøm tilbake slik at vern utløser og kapsling holdes på lavt potensial. Funksjonsjord brukes til driftformål som EMC, skjerming og signalreferanse — den har ikke samme sikkerhetsfunksjon og skal ikke erstatte PE. På ELE3030 handler nesten alle jordspørsmål om PE, ikke funksjonsjord.

#### 3. Hva konseptet betyr

PE og funksjonsjord kan fysisk eksistere som separate ledere eller være adskilt i utstyr, men de har ulike roller i regelverket. PE er obligatorisk for klasse I-utstyr og kobles til jordingsanlegget via PE-skinne. Funksjonsjord skal normalt være adskilt fra PE i normal drift for å unngå at støy og signalstrøm forstyrrer feilbeskyttelsen. I bolig er de sjelden «samme leder» — selv om farge kan forveksles.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler dataskjermet kabel med skjerm (funksjonsjord) og komfyr med PE i samme rom. Skjermen kobles etter produsentens EMC-anvisning — den erstatter ikke komfyr-PE til PE-skinne. Ved verifikasjon måler han PE-kontinuitet på komfyren, ikke skjermlederens funksjon.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Alt som heter jord er det samme» er den vanligste feilen. Kandidater velger at PE og funksjonsjord «alltid er samme leder i bolig» — eller at stort tverrsnitt gjør funksjonsjord til godkjent PE.

#### 6. Hvorfor de andre svarene er feil

- **PE og funksjonsjord er alltid samme leder i bolig** — I bolig skilles PE og funksjonsjord — de er ikke automatisk samme fysiske leder. Skjerm og støyjord har driftformål, ikke feilbeskyttelsesfunksjon.
- **Funksjonsjord kan brukes som PE hvis tverrsnittet er stort nok** — Tverrsnitt alene gjør ikke funksjonsjord til godkjent PE. PE må være en definert beskyttelsesleder i systemet — funksjonsjord skal ikke brukes som erstatning.
- **PE brukes kun i IT-system — aldri i TN** — PE brukes i alle TN-systemer, inkludert norske boliger. Påstanden om at PE kun finnes i IT er grunnleggende feil — IT har PE, men annen feilstrategi.

#### 7. Huskeregel

PE = feilbeskyttelse + feilstrømvei. Funksjonsjord = drift/EMC — erstatter aldri PE.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål som ber om å skille PE fra funksjonsjord. Kandidaten skal kjenne sikkerhetsfunksjon vs. driftformål og at de ikke er utbyttbare.
- **Ord som avslører riktig svar:** «feilbeskyttelsessystem», «føre feilstrøm», «drift/EMC», «erstatter ikke PE» er nøkkelformuleringer i riktig svar.
- **Distraktorer som ofte lurer:** «Alltid samme leder i bolig» høres praktisk ut. «Stort tverrsnitt = OK som PE» appellerer til dimensjonering uten funksjon. «PE kun i IT» forveksler systemtyper.
- **Slik eliminerer du feil svar:** Steg 1: Spørsmålet skiller to jordtyper — finn sikkerhetsfunksjon vs. drift. Steg 2: Strikk «alltid samme leder». Steg 3: Strikk tverrsnittsargument. Steg 4: Strikk IT-påstand. Steg 5: Velg PE som feilbeskyttelse.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J03

**Spørsmål:** Klasse I-komfyr er koblet med 5G6. Montøren finner at grønn/gul leder er koblet til N-klemme i tavle fordi «det er jordet uansett i TN». Hva er feilen?

**Alternativer:**
- PE er koblet som N — arbeidsstrøm kan gå i beskyttelsesleder; ved brudd i N kan kapsling bli spenningssatt
- Komfyr krever alltid IT-system
- 5G6 kan ikke brukes til komfyr — kun 3G2,5
- Feilen er ufarlig fordi TN har felles jordpunkt

#### 1. Riktig svar

**PE er koblet som N — arbeidsstrøm kan gå i beskyttelsesleder; ved brudd i N kan kapsling bli spenningssatt**

#### 2. Hvorfor riktig svar er riktig

PE og N har samme potensial i normal drift i TN, men helt forskjellig funksjon: N bærer planlagt arbeidsstrøm, PE skal kun føre feilstrøm. Når grønn/gul leder kobles til N-klemme, kan arbeidsstrøm flyte i beskyttelseslederen — og ved brudd i N kan kapsling bli spenningssatt via PE. Dette er en alvorlig systemfeil som forstyrrer både MCB og RCD.

#### 3. Hva konseptet betyr

Feilkobling PE→N er en av de farligste feilene montøren kan gjøre, fordi utstyret «fungerer» i normal drift. Ved jordfeil blir feilstrømveien uforutsigbar — feilstrømmen kan bli for liten til rask MCB-utløsning. Ved N-brudd kan spenning fra L via last overføres til PE og alt tilkoblet beskyttelsesjord. NEK 400 kap. 54 og FEL § 20–21 forutsetter korrekt lederfunksjon.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren oppdager at komfyrens grønn/gul leder sitter i N-klemme «fordi det er jordet uansett». Riktig handling: koble PE til PE-klemme, mål kontinuitet og Zs, dokumenter i verifikasjonsrapport. Komfyren skal aldri kreve IT-system — det er et distraktor-argument.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «TN har felles jordpunkt, så det spiller ingen rolle» er klassisk feil. Samme potensial betyr ikke samme funksjon — PE skal aldri bære arbeidsstrøm.

#### 6. Hvorfor de andre svarene er feil

- **Komfyr krever alltid IT-system** — Komfyr krever ikke IT-system. Klasse I-utstyr i TN-anlegg skal ha korrekt PE — systemvalg endres ikke av feilkobling.
- **5G6 kan ikke brukes til komfyr — kun 3G2,5** — 5G6 er et gyldig kabelvalg for komfyr — spørsmålet handler om lederfunksjon, ikke tverrsnitt. Dimensjonering er et distraktor-tema.
- **Feilen er ufarlig fordi TN har felles jordpunkt** — At TN har felles jordpunkt gjør feilen ikke ufarlig — tvert imot skjuler det feilen i normal drift og gir farlige tilstander ved N-brudd eller jordfeil.

#### 7. Huskeregel

PE → PE-klemme. N → N-klemme. Aldri bytt — samme potensial ≠ samme funksjon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der grønn/gul leder er koblet til N-klemme med begrunnelsen «det er jordet uansett». Kandidaten skal identifisere arbeidsstrøm i PE og fare ved N-brudd.
- **Ord som avslører riktig svar:** «PE koblet som N», «arbeidsstrøm i beskyttelsesleder», «N-brudd», «kapsling spenningssatt» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Ufarlig i TN» er den vanligste feilforståelsen. IT-krav og kabeldimensjon er irrelevante distraktorer som frister usikre kandidater.
- **Slik eliminerer du feil svar:** Steg 1: Grønn/gul i N-klemme = feilkobling uansett system. Steg 2: Strikk «ufarlig fordi TN». Steg 3: Strikk IT og kabeltype. Steg 4: Velg arbeidsstrøm i PE + fare ved N-brudd.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J04

**Spørsmål:** Hvorfor er PE obligatorisk for klasse I-utstyr, men normalt unødvendig for klasse II?

**Alternativer:**
- Klasse I har bare grunnleggende isolasjon — ved feil trengs PE for feilstrømvei; klasse II har dobbelt/forsterket isolasjon uten PE-krav
- Klasse II har sterkere PE enn klasse I
- Klasse I er unntatt FEL i bolig
- Klasse II krever PEN i stedet for PE

#### 1. Riktig svar

**Klasse I har bare grunnleggende isolasjon — ved feil trengs PE for feilstrømvei; klasse II har dobbelt/forsterket isolasjon uten PE-krav**

#### 2. Hvorfor riktig svar er riktig

Klasse I-utstyr har bare grunnleggende isolasjon — ved isolasjonssvikt trengs PE som feilstrømvei for automatisk utkobling og for å holde kapsling på lavt potensial. Klasse II har dobbelt eller forsterket isolasjon og skal normalt ikke kobles til PE med mindre produkt eller norm spesifikt krever det. Beskyttelsesklasse avgjør altså om PE er påkrevd — ikke «alt trenger jord».

#### 3. Hva konseptet betyr

Beskyttelsesklasse er en produktegenskap som bestemmer hvilke tiltak som kreves i installasjonen. Klasse I: grunnleggende isolasjon + PE. Klasse II: dobbeltisolert — ingen PE-krav. Klasse III: SELV/PELV — annet prinsipp. På eksamen: «trenger stikkontakt PE?» avhenger av utstyrsklasse og romkrav — ikke av at «jording alltid er lurt».

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer dobbeltisolert støvsuger (klasse II) uten PE-tilkobling — det er korrekt. Komfyr (klasse I) skal ha PE til klemme. Han sjekker merkeplaten og kobler etter klasse — ikke etter vane om at «alt skal jordes».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Alt elektrisk utstyr trenger jord» er den vanligste feilen. Kandidater velger at klasse II har «sterkere PE» eller at klasse I er unntatt FEL — begge er feil.

#### 6. Hvorfor de andre svarene er feil

- **Klasse II har sterkere PE enn klasse I** — Klasse II har ikke «sterkere PE» — den har dobbeltisolert kapsling uten PE-krav. Det er et annet beskyttelsesprinsipp, ikke sterkere jordleder.
- **Klasse I er unntatt FEL i bolig** — Klasse I-utstyr er ikke unntatt FEL i bolig — tvert imot krever det korrekt PE som del av feilbeskyttelsen.
- **Klasse II krever PEN i stedet for PE** — PEN er et TN-systembegrep for inntak — det har ingenting med beskyttelsesklasse II å gjøre. Klasse II trenger normalt ikke PE.

#### 7. Huskeregel

Klasse I = PE påkrevd. Klasse II = dobbeltisolert, normalt uten PE. Sjekk merkeplaten.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om hvorfor PE er obligatorisk for klasse I men normalt unødvendig for klasse II. Kandidaten skal kjenne beskyttelsesklasser og deres tilknytning til PE.
- **Ord som avslører riktig svar:** «grunnleggende isolasjon», «dobbelt/forsterket isolasjon», «feilstrømvei», «klasse II uten PE-krav» er nøkkelord.
- **Distraktorer som ofte lurer:** «Alt trenger jord» og «klasse II har sterkere PE» er klassiske feil. «Klasse I unntatt FEL» og «PEN i stedet for PE» er absurde distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Skille klasse I (trenger PE) fra klasse II (dobbeltisolert). Steg 2: Strikk «sterkere PE» og «unntatt FEL». Steg 3: Strikk PEN-påstand. Steg 4: Velg isolasjonsnivå som begrunnelse.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J05

**Spørsmål:** RCD 30 mA på vaskekjøkkenkurs utløser jevnlig. Huseieren ber montøren «fjerne jordlederen så RCD-en slutter å plage». Hva er riktig faglig respons?

**Alternativer:**
- Avvise — PE skal være intakt; finn og utbedre lekkasje/isolasjonssvikt, ikke fjern feilstrømvei
- Fjern PE midlertidig og dokumenter muntlig til eier
- Bytt RCD til 300 mA i stedet for å finne feil
- Koble PE til N i stikkontakten — da forsvinner utløsningen permanent

#### 1. Riktig svar

**Avvise — PE skal være intakt; finn og utbedre lekkasje/isolasjonssvikt, ikke fjern feilstrømvei**

#### 2. Hvorfor riktig svar er riktig

RCD som utløser jevnlig signaliserer lekkasje eller isolasjonssvikt — riktig respons er feilsøking og utbedring, aldri å fjerne PE. PE er obligatorisk beskyttelse mot indirekte berøring i TN-anlegg; uten den kan kapsling forbli spenningssatt selv om RCD ikke utløser. Å fjerne jordleder er livsfarlig og i strid med FEL og NEK 400.

#### 3. Hva konseptet betyr

RCD og PE utfyller hverandre — de erstatter ikke hverandre. RCD oppdager differanse mellom strøm inn og ut på L/N (typisk 30 mA). PE sikrer feilstrømvei for indirekte berøring og lar MCB utløse ved høy feilstrøm. FEL § 21 krever jordfeilvern der relevant — det løser ikke PE-kravet. Å bytte til 300 mA RCD eller koble PE til N maskerer feilen uten å utbedre den.

#### 4. Praktisk eksempel fra elektrikerfaget

Huseier på vaskekjøkken ber montøren «fjerne jordlederen» fordi RCD plager. Montøren avviser, finner lekkasje i vaskemaskin eller fuktighet i stikk, utbedrer feilen og tester RCD på nytt. Dokumentasjon i henhold til FEL § 12 — aldri muntlig avtale om å fjerne sikkerhet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Koble PE til N så forsvinner utløsningen» appellerer fordi det «løser problemet» — men det er en farlig feilkobling som skjuler lekkasje og bryter TN-C-S-prinsippet.

#### 6. Hvorfor de andre svarene er feil

- **Fjern PE midlertidig og dokumenter muntlig til eier** — Midlertidig fjerning av PE uten dokumentasjon er ulovlig og livsfarlig. Muntlig avtale med eier endrer ikke FEL-krav — feilsøk og utbedring er eneste forsvarlige vei.
- **Bytt RCD til 300 mA i stedet for å finne feil** — Bytte til 300 mA RCD reduserer personbeskyttelse drastisk og løser ikke isolasjonssvikten. 30 mA er typisk krav i våtrom/nasjon — ikke noe man «oppgraderer bort» for komfort.
- **Koble PE til N i stikkontakten — da forsvinner utløsningen permanent** — PE koblet til N i stikk er farlig feilkobling — utløsningen stopper, men arbeidsstrøm kan flyte i PE og kapsling kan bli spenningssatt ved N-brudd.

#### 7. Huskeregel

RCD utløser = finn feilen. Aldri fjern PE. Aldri koble PE til N. RCD erstatter ikke PE.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Etikk-/sikkerhetsscenario der kunde ber om å deaktivere beskyttelse. Kandidaten skal velge feilsøk og utbedring — avvise alle snarveier som fjerner PE eller maskerer feil.
- **Ord som avslører riktig svar:** «Avvise», «PE intakt», «finn lekkasje», «isolasjonssvikt», «ikke fjern feilstrømvei» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Koble PE til N» løser utløsning — men er farlig. «300 mA i stedet» høres teknisk ut. «Muntlig dokumentasjon» er aldri akseptabelt for sikkerhetskompromiss.
- **Slik eliminerer du feil svar:** Steg 1: Kunden ber om å fjerne sikkerhet — alltid avvis. Steg 2: Strikk midlertidig PE-fjerning og RCD-byttet. Steg 3: Strikk PE→N. Steg 4: Velg feilsøk og utbedring.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J06

**Spørsmål:** Hva er riktig om PE og RCD i TN-anlegg?

**Alternativer:**
- De supplerer hverandre — PE gir feilstrømvei; RCD oppdager differanse/lekkasje — RCD erstatter ikke PE
- RCD gjør PE overflødig i alle kurser
- PE er kun nødvendig der det ikke finnes RCD
- RCD krever at N og PE er koblet sammen i hver stikkontakt

#### 1. Riktig svar

**De supplerer hverandre — PE gir feilstrømvei; RCD oppdager differanse/lekkasje — RCD erstatter ikke PE**

#### 2. Hvorfor riktig svar er riktig

PE og RCD supplerer hverandre i TN-anlegg: PE gir definert feilstrømvei og holder kapsling på lavt potensial, mens RCD oppdager lekkasje og differansestrøm raskt. RCD erstatter ikke PE — uten riktig PE kan kapsling forbli spenningssatt ved feil som gir for liten differanse til å utløse RCD. FEL § 21 krever jordfeilvern der relevant, uavhengig av PE.

#### 3. Hva konseptet betyr

To lag beskyttelse: automatisk utkobling via MCB (krever PE for feilstrøm i TN) og tilleggsvern via RCD (30 mA der krav). RCD måler summen L/N — den erstatter ikke lavimpedans returvei. Ved indirekte berøring trengs både at spenning fjernes raskt (RCD/MCB) og at systemet er korrekt koblet (PE). «RCD = slipper PE» er en av de vanligste eksamensfallene.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer RCD 30 mA på våtromskurs — men PE skal fortsatt føres til alle stikk og fast utstyr. Ved verifikasjon måler han både RCD-funksjon (testknapp/instrument) og PE-kontinuitet. RCD alene gir ikke grønt lys for hele feilbeskyttelsen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «RCD gjør PE overflødig» velges fordi mange opplever at RCD «tar seg av jordfeil». RCD oppdager lekkasje — PE er fortsatt obligatorisk feilstrømvei i TN.

#### 6. Hvorfor de andre svarene er feil

- **RCD gjør PE overflødig i alle kurser** — RCD gjør PE ikke overflødig — i TN er PE obligatorisk uansett RCD. RCD er tillegg, ikke erstatning for feilstrømvei.
- **PE er kun nødvendig der det ikke finnes RCD** — PE er nødvendig i alle relevante TN-kurser — ikke bare der RCD mangler. Kravene er parallelle, ikke enten/eller.
- **RCD krever at N og PE er koblet sammen i hver stikkontakt** — N og PE skal aldri kobles sammen i stikkontakt etter splitt — det bryter TN-C-S og er farlig, uavhengig av RCD.

#### 7. Huskeregel

PE + RCD = begge. RCD erstatter aldri PE. MCB trenger PE for feilstrøm i TN.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om forholdet PE–RCD. Kandidaten skal vite at de utfyller hverandre og at «RCD erstatter PE» er feil.
- **Ord som avslører riktig svar:** «supplerer hverandre», «PE gir feilstrømvei», «RCD oppdager differanse», «RCD erstatter ikke PE» er nøkkelformuleringer.
- **Distraktorer som ofte lurer:** «RCD gjør PE overflødig» er hovedfellen. «PE kun uten RCD» og «N+PE sammen i stikk» er også feil — men sjeldnere valgt.
- **Slik eliminerer du feil svar:** Steg 1: Spørsmålet handler om PE vs. RCD — finn «supplerer». Steg 2: Strikk «RCD erstatter PE». Steg 3: Strikk «PE kun uten RCD». Steg 4: Strikk N–PE-kobling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J07

**Spørsmål:** Montøren skal montere utendørs stikk med metallkapsling. Kunden spør hvorfor grønn/gul leder må kobles til egen PE-klemme og ikke bare til metallkassen «som jordes via skruene». Hva er riktig svar?

**Alternativer:**
- PE skal være definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne — tilfeldig kapslingskontakt er ikke godkjent feilstrømvei
- Metallkapsling trenger aldri PE utendørs
- PE kan kobles via vannrør i stedet
- Utendørs stikk er unntatt jordingskrav i TN

#### 1. Riktig svar

**PE skal være definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne — tilfeldig kapslingskontakt er ikke godkjent feilstrømvei**

#### 2. Hvorfor riktig svar er riktig

PE skal være en definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne i tavle — ikke tilfeldig kontakt via skruer eller kapsling. Metallkapsling på utendørs stikk skal jordes via grønn/gul leder med dokumentert kontinuitet, slik at feilstrøm ved isolasjonssvikt finner vei til vern. Mekanisk feste alene er ikke godkjent feilstrømvei.

#### 3. Hva konseptet betyr

Beskyttelsesjord skal være kontrollert leder med merking, riktig tverrsnitt og verifiserbar kontinuitet (NEK 400 kap. 54). Kapsling jordes via PE-leder til PE-skinne — ikke via vannrør, skruer eller håp om kontakt. Utendørs stikk har samme jordingskrav som innendørs i TN — IP-klassifisering gjelder fukt, ikke fritak for PE.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer utendørs stikk med metalldeksel og kobler grønn/gul til egen PE-klemme — ikke bare lader kapslingen «jordes via skruene». Ved ferdigstillelse etter FEL § 12 måler han PE-kontinuitet fra stikk til tavle og sjekker at kapsling er koblet via leder.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Metallkapsling trenger aldri PE utendørs» eller «PE via vannrør» appellerer til feil erfaring. Utendørs stikk er ikke unntatt jordingskrav — tvert imot er fukt og berøring ekstra relevant.

#### 6. Hvorfor de andre svarene er feil

- **Metallkapsling trenger aldri PE utendørs** — Metallkapsling utendørs skal jordes via PE — utendørs plassering endrer ikke jordingskravet. IP-klassifisering handler om fukt, ikke fritak for PE.
- **PE kan kobles via vannrør i stedet** — Vannrør som jordforbindelse er forbudt og upålitelig — PE skal være definert leder til PE-skinne, ikke tilfeldig rør.
- **Utendørs stikk er unntatt jordingskrav i TN** — Utendørs stikk i TN-anlegg har samme krav til PE som innendørs — det finnes ikke generelt unntak for jordingskrav utendørs.

#### 7. Huskeregel

PE = definert leder til PE-skinne. Kapsling jordes via leder — ikke skruer, rør eller tilfeldig kontakt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der kunde spør hvorfor grønn/gul må til egen PE-klemme og ikke «bare kapslingen». Kandidaten skal forsvare definert, kontinuerlig beskyttelsesleder.
- **Ord som avslører riktig svar:** «definert, kontinuerlig beskyttelsesleder», «PE-skinne», «tilfeldig kapslingskontakt ikke godkjent», «verifiseres ved ferdigstillelse» peker mot riktig svar.
- **Distraktorer som ofte lurer:** «Aldri PE utendørs» og «PE via vannrør» er klassiske feil. «Utendørs unntatt jordingskrav» forveksler IP med PE.
- **Slik eliminerer du feil svar:** Steg 1: Metallkapsling = klasse I-prinsipp, trenger PE via leder. Steg 2: Strikk utendørs-unntak. Steg 3: Strikk vannrør. Steg 4: Velg definert leder til PE-skinne.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J08

**Spørsmål:** Ved jordfeil i vaskemaskin (L til kapsling) i TN-C-S-anlegg — hvilken beskrivelse av strømveien er riktig?

**Alternativer:**
- Feilstrøm: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator
- Feilstrøm går direkte i jordelektroden uten å passere vern
- Feilstrøm returnerer via avløpsrør til kommunalt vann
- Feilstrøm går kun via RCD-sensoren — ikke via PE

#### 1. Riktig svar

**Feilstrøm: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator**

#### 2. Hvorfor riktig svar er riktig

Ved jordfeil i vaskemaskin (L til kapsling) i TN-C-S går feilstrømmen: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator. Denne lukkede veien gir høy nok feilstrøm til at vern utløser. Jordspyd alene er ikke hovedreturvei i TN — nettets jordede nøytral er.

#### 3. Hva konseptet betyr

Feilstrømvei i TN-C-S er kort og effektiv fordi PE er koblet til nettets jordingspunkt via PEN (før splitt) og N/PE-system (etter splitt). Jordingsanlegg (spyd) kobles til HJK for utjevning og som del av jordingsanlegg — men feilretur går primært via nett, ikke «direkte i jorda» uten å passere vern. RCD oppdager ubalanse, men feilstrømmen flyter fortsatt via PE.

#### 4. Praktisk eksempel fra elektrikerfaget

Vaskemaskin får jordfeil — montøren feilsøker med forståelse av strømvei: han måler ikke bare «jorda», men sjekker PE-kontinuitet, Zs og vernutløsning. Feilstrømmen skal utløse kursvern — hvis ikke, er Zs for høy eller PE brutt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Feilstrøm går direkte i jordelektroden» er den vanligste feilen — kandidater tror jorda «tar strømmen» uten at den går tilbake til kilden via PEN/N.

#### 6. Hvorfor de andre svarene er feil

- **Feilstrøm går direkte i jordelektroden uten å passere vern** — Feilstrøm går ikke «direkte i jordelektroden uten vern» — den lukker kretsen via PE/PEN til transformator slik at MCB/RCD kan utløse.
- **Feilstrøm returnerer via avløpsrør til kommunalt vann** — Avløpsrør er ikke feilstrømretur — det er en absurd distraktor. Feilstrøm følger definert PE/PEN-bane, ikke rørnett.
- **Feilstrøm går kun via RCD-sensoren — ikke via PE** — Feilstrøm går via PE — RCD-sensoren oppdager ubalanse, men strømveien er gjennom beskyttelsesleder, ikke «kun via RCD uten PE».

#### 7. Huskeregel

TN jordfeil: L → kapsling → PE → PEN/N → trafo. Nett er returvei — ikke spyd alene.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario om strømvei ved jordfeil i TN-C-S. Kandidaten skal tegne/ beskrive feilstrøm via PE/PEN til nett — ikke «ned i jorda» eller via rør.
- **Ord som avslører riktig svar:** «fase → kapsling → PE → PE-skinne → PEN/inntak → jordpunkt» er eksakt feilstrømvei i TN-C-S.
- **Distraktorer som ofte lurer:** «Direkte i jordelektrode» er hovedfellen. «Via avløpsrør» er absurd men tester om kandidaten panikker. «Kun via RCD» forveksler deteksjon med strømvei.
- **Slik eliminerer du feil svar:** Steg 1: TN = retur via nett/PEN. Steg 2: Strikk «direkte i electrode». Steg 3: Strikk avløpsrør. Steg 4: Strikk «kun RCD». Steg 5: Velg PE → PEN → trafo.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jording-formaal` — Formål med jording og beskyttelsesjord
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J09

**Spørsmål:** Hvilket jordingsarrangement er **dominerende** i norske bolig- og småhusanlegg fra lavspenningsnett?

**Alternativer:**
- TN-C-S — PEN i inntak, splitt til N og PE i hovedfordeling
- TT — lokal jordelektrode som eneste returvei
- IT — isolert nett uten jordfeilreturvei
- TN-S fra nett med separate N og PE hele veien fra transformator til stikk

#### 1. Riktig svar

**TN-C-S — PEN i inntak, splitt til N og PE i hovedfordeling**

#### 2. Hvorfor riktig svar er riktig

TN-C-S er dominerende i norske bolig- og småhusanlegg fra lavspenningsnett: PEN i inntak, splitt til separate N og PE i hovedfordeling. Nettleverandør leverer jordet nøytralsystem med PEN — montøren splitter i tavle og fører N og PE adskilt ut i installasjonen. TN-S fra transformator hele veien finnes i industri, men er ikke standard boligform fra gaten.

#### 3. Hva konseptet betyr

Norske TN-undergrupper: TN-C-S (PEN → splitt → N+PE) er boligstandard; TN-S (N og PE separate fra trafo); TN-C (PEN hele veien — sjelden i sluttbruker). TT har lokal jordelektrode som returvei — ikke dominerende fra nett. IT har isolert nøytral — sykehus/spesial, ikke bolig. Systemvalg bestemmer feilstrategi — det er ikke montørens frie valg ved standard nettinntak.

#### 4. Praktisk eksempel fra elektrikerfaget

Ny enebolig får 230/400 V inntak med PEN i kabel. Montøren prosjekterer splitt i hovedtavle, N-skinne og PE-skinne adskilt, og måler Zs på kurser. Han sier ikke «TN-S fra gaten» — nettet leverer TN-C-S.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Norge = TN-S» er den klassiske feilen. Kandidater velger TN-S fordi N og PE er «separate i boligen» — men de ble separate ved splitt, ikke fra transformator.

#### 6. Hvorfor de andre svarene er feil

- **TT — lokal jordelektrode som eneste returvei** — TT med lokal jordelektrode som eneste returvei er typisk hytte/isolert anlegg — ikke dominerende fra lavspenningsnett i boligstrøk.
- **IT — isolert nett uten jordfeilreturvei** — IT med isolert nett uten jordfeilreturvei brukes i spesialanlegg — aldri standard bolig fra nett.
- **TN-S fra nett med separate N og PE hele veien fra transformator til stikk** — TN-S fra transformator med separate N og PE hele veien finnes i næring/industri — men norsk boligstandard fra nett er TN-C-S med PEN i inntak.

#### 7. Huskeregel

Norge bolig ≈ TN-C-S: PEN inn → splitt i tavle → N + PE ut.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om dominerende jordingsarrangement i norske boliger fra nett. Kandidaten skal svare TN-C-S — ikke TN-S, TT eller IT.
- **Ord som avslører riktig svar:** «TN-C-S», «PEN i inntak», «splitt til N og PE i hovedfordeling», «dominerende bolig» er fasitmarkører.
- **Distraktorer som ofte lurer:** TN-S frister fordi N og PE er separate «i huset». TT og IT er andre systemer — gjenkjenn, men ikke som boligstandard fra nett.
- **Slik eliminerer du feil svar:** Steg 1: «Fra lavspenningsnett» + «bolig» = TN-C-S. Steg 2: Strikk TT og IT. Steg 3: Strikk TN-S fra trafo. Steg 4: Velg PEN → splitt.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J10

**Spørsmål:** Eier av eldre hytte uten innlagt strøm vil ha solcelle med lokal jordelektrode og **ingen** tilknytning til offentlig TN-nett. Jordfeil skal begrenses via RCD og lav spenning. Hvilket system er mest relevant å vurdere?

**Alternativer:**
- TT — lokal jordelektrode som feilreturvei; RCD som tilleggsvern
- TN-C-S — krever PEN fra nett
- IT — krever galvanisk adskilt fordeling uten jordelektrode
- TN-C — PEN hele veien til alle kurser uten splitt

#### 1. Riktig svar

**TT — lokal jordelektrode som feilreturvei; RCD som tilleggsvern**

#### 2. Hvorfor riktig svar er riktig

Isolert hytte uten TN-inntak med lokal jordelektrode og solcelle er typisk TT-scenario: all feilstrøm returnerer via lokal jord, og RCD 30 mA er tilleggsvern. TN-C-S krever PEN fra nett — utilgjengelig her. IT krever galvanisk adskilt/isolert forsyning — annet prinsipp enn «jordspyd + RCD».

#### 3. Hva konseptet betyr

TT: N ikke koblet til nettjord; egen jordelektrode som feilreturvei; RCD ofte sentralt. TN-C-S: PEN fra nett, splitt i tavle. IT: isolert nøytral, første jordfeil gir lav strøm. Valg av system følger inntak og prosjektering — hytte uten nett → vurder TT (eller IT ved spesialkrav), ikke TN-C-S.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier vil ha solcelle og jordspyd uten nettilknytning. Montøren prosjekterer TT: dokumenterer RA på elektrode, monterer RCD 30 mA foran kurser, skiller TN-logikk (PEN, Zs mot nett) fra TT-logikk (RA, RCD-fokus).

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger TN-C-S «fordi det er Norge» — men uten nettinntak finnes ikke PEN. TT vs. TN er et av de mest testede temaene på ELE3030.

#### 6. Hvorfor de andre svarene er feil

- **TN-C-S — krever PEN fra nett** — TN-C-S krever PEN fra nett — uten offentlig TN-inntak er dette systemet ikke relevant som hovedvalg.
- **IT — krever galvanisk adskilt fordeling uten jordelektrode** — IT krever isolert forsyning og overvåking — det er ikke «solcelle + jordspyd + RCD»-standard; det er spesialanlegg.
- **TN-C — PEN hele veien til alle kurser uten splitt** — TN-C med PEN hele veien uten splitt er sjelden i sluttbruker og krever uansett nett — ikke isolert hytte.

#### 7. Huskeregel

Uten nettinntak + lokal electrode → TT. TN-C-S krever PEN fra nett.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: isolert anlegg, lokal jordelektrode, ingen TN-nett. Kandidaten skal identifisere TT som mest relevant.
- **Ord som avslører riktig svar:** «lokal jordelektrode», «ingen tilknytning TN-nett», «RCD tilleggsvern», «TT» hører sammen.
- **Distraktorer som ofte lurer:** «TN-C-S fordi Norge» er hovedfellen. IT forveksles med «isolert» generelt. TN-C uten splitt er irrelevant uten nett.
- **Slik eliminerer du feil svar:** Steg 1: Ingen nett = ikke TN-C-S. Steg 2: Strikk IT (spesial). Steg 3: Strikk TN-C. Steg 4: Velg TT med lokal electrode + RCD.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J11

**Spørsmål:** Hva kjennetegner et **IT-system** på oversiktsnivå?

**Alternativer:**
- Nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm; overvåking/utbedring kreves
- Nøytral og PE er kombinert i PEN hele veien
- All feilstrøm returnerer via offentlig TN-PEN
- IT er standard i norske eneboliger fra nett

#### 1. Riktig svar

**Nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm; overvåking/utbedring kreves**

#### 2. Hvorfor riktig svar er riktig

IT-system har nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm og utløser normalt ikke vern umiddelbart. Drift kan fortsette kort tid, men krever overvåking og rask utbedring. IT brukes i spesialanlegg som sykehus og kritisk UPS-drift — ikke som standard i norske eneboliger fra nett.

#### 3. Hva konseptet betyr

IEC-betegnelser: I = isolert/impedansjordet nøytral; T = ledende deler koblet til lokal jord (IT) eller nettjord (TN). IT gir at første feil ikke skal slippe ut kritisk utstyr — andre feil kan bli farlig. PEN er TN-begrep — finnes ikke i IT. Gjenkjennelse på eksamen er nok; detaljprosjektering av IT er utenfor vanlig montøreksamen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren møter IT kun i sykehus eller datasenter — han gjenkjenner at nøytral ikke er direkte jordet og at feil krever inspeksjon. I boligprosjekter arbeider han med TN-C-S — han forveksler ikke IT med «isolert hytte» (som oftere er TT).

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «IT = vanlig bolig» eller «PEN hele veien» forveksler IT med TN. Kandidater må skille isolert nøytral (IT) fra PEN (TN) og fra TT (lokal electrode).

#### 6. Hvorfor de andre svarene er feil

- **Nøytral og PE er kombinert i PEN hele veien** — Nøytral og PE kombinert i PEN er TN-system (TN-C/TN-C-S) — ikke IT. IT har isolert nøytral, ikke PEN.
- **All feilstrøm returnerer via offentlig TN-PEN** — All feilstrøm via offentlig TN-PEN er TN-system — IT har bevisst begrenset feilstrøm ved første jordfeil.
- **IT er standard i norske eneboliger fra nett** — IT er ikke standard i norske eneboliger fra nett — det er TN-C-S som dominerer.

#### 7. Huskeregel

IT = isolert nøytral, lav feilstrøm ved 1. jordfeil, overvåking. Ikke boligstandard.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Oversiktsspørsmål om IT-systemets kjennetegn. Kandidaten skal beskrive isolert/impedansjordet nøytral og første jordfeil — ikke PEN eller boligstandard.
- **Ord som avslører riktig svar:** «isolert eller høy impedans», «første jordfeil lav feilstrøm», «overvåking/utbedring» er IT-kjennetegn.
- **Distraktorer som ofte lurer:** PEN (TN) og «IT i bolig» er klassiske feil. «Feilstrøm via TN-PEN» beskriver TN, ikke IT.
- **Slik eliminerer du feil svar:** Steg 1: IT = I i IEC (isolert nøytral). Steg 2: Strikk PEN. Steg 3: Strikk TN-returvei. Steg 4: Strikk boligstandard. Steg 5: Velg isolert nøytral + overvåking.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J12

**Spørsmål:** Montøren måler høy jordingsmotstand (RA > 200 Ω) på hyttens jordelektrode i **TT-anlegg**. RCD 30 mA er montert. Hva er hovedkonsekvensen?

**Alternativer:**
- Feilstrøm ved jordfeil kan bli for lav til rask vernutløsning — RCD kan fortsatt verne person, men loop/feilstrøm må vurderes samlet
- Ingen konsekvens — TN og TT har samme krav til RA
- Hytta konverteres automatisk til TN-C-S
- PE kan fjernes når RA er høy

#### 1. Riktig svar

**Feilstrøm ved jordfeil kan bli for lav til rask vernutløsning — RCD kan fortsatt verne person, men loop/feilstrøm må vurderes samlet**

#### 2. Hvorfor riktig svar er riktig

I TT-anlegg er jordelektroden feilreturvei — høy RA (> 200 Ω) gir høyere Zs og lavere feilstrøm ved jordfeil, som kan hindre rask MCB-utløsning. RCD 30 mA kan fortsatt verne person ved lekkasje, men montøren må vurdere loop og feilstrøm samlet — ikke ignorere dårlig electrode. TN og TT har ikke samme krav til RA.

#### 3. Hva konseptet betyr

TT: If ved jordfeil avhenger sterkt av RA og PE-impedans — nettets PEN er ikke returvei. Høy RA → høy Zs → lav If → langsom eller manglende MCB-utløsning. RCD er sentralt i TT for personbeskyttelse. I TN er RA supplement — feilretur går via nett. Konverterer ikke hytta til TN-C-S automatisk ved dårlig måling.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler RA = 250 Ω på hytte-TT og vurderer: RCD 30 mA er montert — personvern OK ved lekkasje, men MCB ved jordfeil i kapsling kan være for langsom. Han dokumenterer, vurderer forbedring av jordingsanlegg, og skiller TT-logikk fra TN-prosedyre han kjenner fra bolig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ingen konsekvens — TN og TT har samme krav» eller «fjern PE når RA er høy» er farlige feil. RA er kritisk i TT — det er ikke «pynt» som i typisk TN-C-S.

#### 6. Hvorfor de andre svarene er feil

- **Ingen konsekvens — TN og TT har samme krav til RA** — TN og TT har ikke samme krav til RA — i TT er electrode hovedreturvei og RA direkte påvirker feilstrøm og Zs.
- **Hytta konverteres automatisk til TN-C-S** — Hytta konverteres ikke automatisk til TN-C-S ved høy RA — systemtype følger inntak/prosjektering, ikke måleresultat.
- **PE kan fjernes når RA er høy** — PE skal aldri fjernes — høy RA er grunn til å forbedre jordingsanlegg, ikke til å fjerne beskyttelsesleder.

#### 7. Huskeregel

TT: høy RA → høy Zs → lav If. RCD hjelper person — MCB kan sløve. Forbedre electrode.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** TT-scenario med høy jordingsmotstand og RCD montert. Kandidaten skal vurdere konsekvens for feilstrøm/vernutløsning — ikke behandle som TN.
- **Ord som avslører riktig svar:** «TT-anlegg», «RA > 200 Ω», «feilstrøm for lav», «RCD kan fortsatt verne person», «loop må vurderes samlet».
- **Distraktorer som ofte lurer:** «Samme krav TN/TT» er hovedfellen. «Konverteres til TN-C-S» og «fjern PE» er absurde distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: TT + høy RA = problem for If. Steg 2: Strikk «samme krav». Steg 3: Strikk auto-konvertering. Steg 4: Strikk fjern PE. Steg 5: Velg lav If + RCD vurdering.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J13

**Spørsmål:** Hva er hovedforskjellen mellom TN og TT ved **indirekte berøring**?

**Alternativer:**
- TN: feilstrøm returnerer via nettets jordede nøytral (PEN/PE) · TT: via lokal jordelektrode og jord
- TN har ingen jordelektrode · TT har ingen PE
- TN krever aldri RCD · TT krever alltid IT-trafo
- Forskjellen er kun navn — funksjonen er identisk

#### 1. Riktig svar

**TN: feilstrøm returnerer via nettets jordede nøytral (PEN/PE) · TT: via lokal jordelektrode og jord**

#### 2. Hvorfor riktig svar er riktig

Ved indirekte berøring er hovedforskjellen mellom TN og TT hvor feilstrømmen returnerer: i TN via nettets jordede nøytral (PEN/PE-system), i TT via lokal jordelektrode og jord. Dette bestemmer Zs, vernutløsningstid, feilsøkingsstrategi og hvilke målinger som er mest relevante — kjerneprinsipp på ELE3030.

#### 3. Hva konseptet betyr

TN: kort feilstrømvei via felles nettjord — effektiv for MCB. TT: feilstrøm via lokal RA — ofte høyere Zs, RCD sentralt. Begge har PE til utstyr — forskjellen er returvei til kilde, ikke «TN uten jordelektrode» eller «TT uten PE». Navnene er ikke interchangeable — funksjonen er forskjellig.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren feilsøker jordfeil i vaskemaskin: i bolig (TN) sjekker han PE-kontinuitet og Zs mot nett. På hytte (TT) legger han vekt på RA, RCD og total feilstrøm — samme symptom, annen systemforståelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Forskjellen er kun navn» eller «TN har ingen jordelektrode» forveksler systemene. TN kan ha jordspyd for utjevning — men feilretur er via nett, ikke electrode alene.

#### 6. Hvorfor de andre svarene er feil

- **TN har ingen jordelektrode · TT har ingen PE** — TN har ofte jordelektrode (utjevning) — den er ikke «uten electrode». TT har alltid PE — påstanden om «TT uten PE» er feil.
- **TN krever aldri RCD · TT krever alltid IT-trafo** — TN kan ha RCD der FEL/NEK krever det — det er ikke «aldri RCD». TT krever ikke IT-trafo — det er et annet system.
- **Forskjellen er kun navn — funksjonen er identisk** — TN og TT har identisk funksjon er grunnleggende feil — returvei er definisjonen av forskjellen.

#### 7. Huskeregel

TN = feilretur via nett. TT = feilretur via lokal jord. Hvor returnerer feilstrømmen?

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om TN vs. TT ved indirekte berøring. Kandidaten skal peke på feilstrømmens returvei — nett vs. lokal electrode.
- **Ord som avslører riktig svar:** «feilstrøm returnerer via nettets jordede nøytral» vs. «lokal jordelektrode og jord» er definisjonen.
- **Distraktorer som ofte lurer:** «Kun navn» og «TN uten electrode / TT uten PE» er feil. «TN aldri RCD» og «TT krever IT» blander systemer.
- **Slik eliminerer du feil svar:** Steg 1: Spørsmålet ber om hovedforskjell ved indirekte berøring. Steg 2: Strikk «kun navn». Steg 3: Strikk electrode/PE-feil. Steg 4: Velg returvei nett vs. lokal jord.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J14

**Spørsmål:** Nytt næringsbygg får TN-S fra transformatorrom — separate N og PE fra trafo hele veien. Montør fra boligbakgrunn sier: «Det er som TN-C-S, bare to ledere extra.» Hva er riktig presisering?

**Alternativer:**
- I TN-S er N og PE **aldri** kombinert — det er ikke PEN i fordeling; regler for PEN og splittpunkt gjelder annerledes enn TN-C-S-inntak
- TN-S og TN-C-S er identiske etter hovedtavle
- TN-S krever IT-trafo i tillegg
- TN-S tillater N og PE sammen i underfordelinger

#### 1. Riktig svar

**I TN-S er N og PE **aldri** kombinert — det er ikke PEN i fordeling; regler for PEN og splittpunkt gjelder annerledes enn TN-C-S-inntak**

#### 2. Hvorfor riktig svar er riktig

I TN-S er N og PE aldri kombinert — det er ikke PEN i fordeling. Regler for PEN og splittpunkt i TN-C-S gjelder annerledes: TN-S har adskilte ledere fra transformator, ingen PEN i inntak som skal splittes. Montøren fra boligbakgrunn må ikke anta at «alt TN er likt».

#### 3. Hva konseptet betyr

TN-S: N ‖ PE separate fra kilde — industri/næringsbygg fra egen trafo. TN-C-S: PEN inn → splitt i hovedfordeling. TN-C: PEN hele veien (sjelden sluttbruker). «To ledere ekstra» oversimplifiserer — det er strukturelt forskjellig system uten PEN i fordelingsnettet. PEN-regler, RCD-plassering og splitt gjelder spesifikt TN-C-S-inntak.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bygger tavle i næringsbygg med TN-S fra trafo. Han splitter ikke PEN — det finnes ikke. N-skinne og PE-skinne er separate fra start; han kobler aldri N og PE sammen i underfordeling «som i bolig etter splitt».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «TN-S og TN-C-S er identiske etter hovedtavle» er feil — TN-S hadde aldri PEN. «TN-S tillater N og PE sammen i underfordeling» bryter TN-S-prinsippet like fullt som etter splitt i TN-C-S.

#### 6. Hvorfor de andre svarene er feil

- **TN-S og TN-C-S er identiske etter hovedtavle** — TN-S og TN-C-S er ikke identiske — TN-S har aldri hatt PEN i fordeling; splittpunkt-regler for TN-C-S gjelder ikke.
- **TN-S krever IT-trafo i tillegg** — TN-S krever ikke IT-trafo — det er fortsatt TN-system med jordet nøytral, bare med separate N og PE fra kilde.
- **TN-S tillater N og PE sammen i underfordelinger** — N og PE skal ikke sammen i underfordeling i noe TN-system — verken TN-S eller etter splitt i TN-C-S.

#### 7. Huskeregel

TN-S: N + PE fra trafo — aldri PEN. TN-C-S: PEN inn → splitt. Ikke «alt TN likt».

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montør oversimplifiserer TN-S som «TN-C-S med ekstra ledere». Kandidaten skal presisere at N og PE aldri kombineres i TN-S.
- **Ord som avslører riktig svar:** «N og PE aldri kombinert», «ikke PEN i fordeling», «PEN/splitt gjelder annerledes enn TN-C-S».
- **Distraktorer som ofte lurer:** «Identiske etter tavle» frister boligmontører. «IT-trafo nødvendig» og «N+PE sammen i underfordeling» er feil.
- **Slik eliminerer du feil svar:** Steg 1: TN-S = separate N/PE fra trafo. Steg 2: Strikk «identiske med TN-C-S». Steg 3: Strikk IT-trafo. Steg 4: Strikk N–PE sammen. Steg 5: Velg aldri kombinert i TN-S.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J15

**Spørsmål:** Hvorfor er lav **sløyfeimpedans (Zs)** kritisk i TN-system for vernutløsning?

**Alternativer:**
- Lav Zs gir høy feilstrøm som utløser MCB/vern innen tillatt tid — høy Zs kan gi for langsom utkobling ved jordfeil
- Zs måler kun jordelektrodens RA — irrelevant for TN
- Zs gjelder bare IT-system
- Høy Zs er alltid ønskelig for å spare energi

#### 1. Riktig svar

**Lav Zs gir høy feilstrøm som utløser MCB/vern innen tillatt tid — høy Zs kan gi for langsom utkobling ved jordfeil**

#### 2. Hvorfor riktig svar er riktig

Lav sløyfeimpedans (Zs) gir høy feilstrøm (If ≈ U/Zs) som utløser MCB/vern innen tillatt tid ved jordfeil. Høy Zs gir for lav If og langsom eller manglende utkobling — kapsling kan stå spenningssatt. Zs er derfor kritisk i TN for automatisk utkobling etter NEK 400 kap. 411.

#### 3. Hva konseptet betyr

Zs = total impedans i feilløkke fase → feil → PE → tilbake via PEN/N. Zs måles ved verifikasjon (NEK 400-6) og sammenlignes med maksverdi for valgt vern (veiledende: B16 ≈ 2,88 Ω ved 230 V). Zs er ikke «bare jordelektrodens RA» — det er hele løkken. Gjelder TN, ikke «bare IT».

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler Zs = 1,2 Ω på B16-kurs — If ≈ 192 A, tilstrekkelig for rask utløsning. Han dokumenterer i målerapport etter FEL § 12. Høy Zs utløser undersøkelse av PE-kontinuitet, klemmer og kabel lengde — ikke bare «det er TN, så Zs spiller ingen rolle».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Zs måler kun jordelektrodens RA» eller «Zs gjelder bare IT» — kandidater forveksler RA (TT-fokus) med Zs (TN-hovedparameter for vernutløsning).

#### 6. Hvorfor de andre svarene er feil

- **Zs måler kun jordelektrodens RA — irrelevant for TN** — Zs er hele feilløkkens impedans — ikke bare RA på electrode. I TN er Zs hovedparameter for MCB-utløsning.
- **Zs gjelder bare IT-system** — Zs er sentralt i TN-system for vernutløsning — IT har annen feilstrategi, men Zs-spørsmålet i TN er ikke «bare IT».
- **Høy Zs er alltid ønskelig for å spare energi** — Høy Zs er ikke ønskelig — det gir lav feilstrøm og langsom utkobling, ikke energibesparelse.

#### 7. Huskeregel

Zs lav → If høy → rask utkobling. If ≈ U/Zs. Verifiser Zs i TN — skille fra RA.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om hvorfor lav Zs er kritisk i TN. Kandidaten skal koble Zs til feilstrøm og vernutløsningstid.
- **Ord som avslører riktig svar:** «lav Zs», «høy feilstrøm», «MCB utløser innen tillatt tid», «høy Zs langsom utkobling».
- **Distraktorer som ofte lurer:** «Zs = RA» og «Zs bare IT» er hovedfeller. «Høy Zs ønskelig» er absurd men tester panikk.
- **Slik eliminerer du feil svar:** Steg 1: Zs → If → utkoblingstid. Steg 2: Strikk «Zs = RA». Steg 3: Strikk «bare IT». Steg 4: Strikk «høy Zs bra». Steg 5: Velg lav Zs for rask vern.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J16

**Spørsmål:** Elevarbeider sier: «Vi har TN fra nett, så jordelektroden i fundamentet brukes bare som pynt.» Hva er riktig i typisk TN-C-S bolig?

**Alternativer:**
- Jordspyd/fundamentjord er del av jordingsanlegg (utjevning, ekvipotential) — men **feilreturvei** ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode
- Jordspyd er alltid feilreturvei — PEN spiller ingen rolle
- TN-C-S har aldri jordelektrode
- Fundamentjord erstatter PE-skinne i tavle

#### 1. Riktig svar

**Jordspyd/fundamentjord er del av jordingsanlegg (utjevning, ekvipotential) — men **feilreturvei** ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode**

#### 2. Hvorfor riktig svar er riktig

I typisk TN-C-S bolig er jordspyd/fundamentjord del av jordingsanlegget (utjevning, ekvipotential) koblet til HJK — men feilreturvei ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode. Elektrode er ikke pynt; den er heller ikke hovedreturvei som i TT.

#### 3. Hva konseptet betyr

TN feilstrøm: L → PE → PEN/N → transformator. Jordingsanlegg kobles til PE/HJK for utjevning mot jord og som del av total jordingsanlegg. Eksamensfelle: «jordspyd = all jordning» vs. «jordspyd = pynt». Sannheten er begge deler delvis feil — electrode har rolle, men PEN er hovedretur i TN.

#### 4. Praktisk eksempel fra elektrikerfaget

Elevarbeider lærer at fundamentjord kobles til HJK og dokumenteres ved verifikasjon — samtidig som han forstår at Zs-måling reflekterer nett-returvei, ikke RA alene. Han feilsøker jordfeil via PE/PEN-logikk, ikke «alt går i spydet».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Jordspyd er alltid feilreturvei — PEN spiller ingen rolle» er motsatt feil av «spyd er pynt». Kandidaten må holde begge roller samtidig: electrode for anlegg, PEN for feilretur.

#### 6. Hvorfor de andre svarene er feil

- **Jordspyd er alltid feilreturvei — PEN spiller ingen rolle** — Jordspyd er ikke hovedfeilreturvei i TN — PEN/nettjord er. Electrode supplementerer jordingsanlegg, erstatter ikke PEN.
- **TN-C-S har aldri jordelektrode** — TN-C-S har normalt jordelektrode koblet til HJK — påstanden om «aldri jordelektrode» er feil.
- **Fundamentjord erstatter PE-skinne i tavle** — Fundamentjord erstatter ikke PE-skinne — PE-skinne forgrener beskyttelsesjord til kurser; electrode kobles til HJK.

#### 7. Huskeregel

TN: feilretur via PEN/nett. Jordspyd → HJK for anlegg/utjevning — ikke erstatning for PEN.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der elev sier jordelektrode «bare er pynt» i TN. Kandidaten skal korrigere: electrode har rolle, men feilretur er via nett.
- **Ord som avslører riktig svar:** «del av jordingsanlegg», «utjevning», «feilreturvei primært via PEN til nett», «ikke bare lokal electrode».
- **Distraktorer som ofte lurer:** «Spyd = all jordning» og «spyd = pynt» er to ytterpunkter — riktig svar er begge deler. «Aldri electrode» og «erstatter PE-skinne» er feil.
- **Slik eliminerer du feil svar:** Steg 1: TN = PEN hovedretur. Steg 2: Electrode har rolle — strikk «pynt alene». Steg 3: Strikk «spyd = eneste retur». Steg 4: Velg begge: anlegg + PEN-retur.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/tn-tt-it` — TN-, TT- og IT-systemer (oversikt)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J17

**Spørsmål:** Hvor skal PEN normalt **splittes** til separate N og PE i et TN-C-S boliganlegg?

**Alternativer:**
- I hovedfordeling — splittpunkt der PEN deles; deretter skal N og PE være separate
- I hver stikkontakt for enkelthets skyld
- PEN skal aldri splittes — fortsett som PEN til alle kurser
- Kun i nettstation — ikke i bygget

#### 1. Riktig svar

**I hovedfordeling — splittpunkt der PEN deles; deretter skal N og PE være separate**

#### 2. Hvorfor riktig svar er riktig

PEN skal splittes til separate N og PE i hovedfordeling — splittpunktet der PEN deles er hjertet i TN-C-S. Etter splitt skal N og PE være adskilt hele veien ut i installasjonen — aldri kobles sammen igjen. Dette er kjernestoff ELE3030.

#### 3. Hva konseptet betyr

TN-C-S: PEN fra inntak → splitt i hovedfordeling → N-skinne + PE-skinne. PEN skal ikke fortsette som én leder til kurser etter tavle. PEN skal ikke splittes i hver stikk «for enkelhet» — ett klart splittpunkt. Nettstation er for tidlig; byggets hovedfordeling er riktig sted.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren mottar 4-leder inntak (L, L, L, PEN) og etablerer splitt ved hovedbryter/inntakssikring: PEN inn, N ut på N-skinne, PE ut på PE-skinne koblet til HJK. Kurser får L+N+PE — aldri PEN videre.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «PEN skal aldri splittes — fortsett til alle kurser» er direkte motsatt av TN-C-S. Kandidater glemmer at splitt er obligatorisk, ikke valgfri.

#### 6. Hvorfor de andre svarene er feil

- **I hver stikkontakt for enkelthets skyld** — Splitt i hver stikkontakt er feil — splitt skjer én gang i hovedfordeling, deretter N og PE adskilt.
- **PEN skal aldri splittes — fortsett som PEN til alle kurser** — PEN skal splittes — å fortsette PEN til alle kurser er TN-C, ikke TN-C-S boligstandard.
- **Kun i nettstation — ikke i bygget** — Splitt skjer i byggets hovedfordeling — ikke bare i nettstation. Montøren etablerer splittpunkt i tavle.

#### 7. Huskeregel

TN-C-S: PEN inn → splitt i hovedfordeling → N + PE ut. Aldri PEN etter tavle.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om hvor PEN splittes i TN-C-S bolig. Kandidaten skal svare hovedfordeling — ett splittpunkt.
- **Ord som avslører riktig svar:** «hovedfordeling», «splittpunkt», «PEN deles», «deretter N og PE separate».
- **Distraktorer som ofte lurer:** «Aldri splittes» er motsatt fasit. «Hver stikk» og «kun nettstation» er feil plassering.
- **Slik eliminerer du feil svar:** Steg 1: TN-C-S krever splitt. Steg 2: Strikk «aldri splitt». Steg 3: Strikk «hver stikk». Steg 4: Strikk nettstation alene. Steg 5: Velg hovedfordeling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J18

**Spørsmål:** Montøren finner 4-leder inntak (L, L, L, PEN) i gammel tavle. Han fortsetter PEN som grønn/gul leder til alle kurser «fordi det er PE-farge». Hva er feilen?

**Alternativer:**
- PEN etter splittpunkt skal være **separate** N og PE — PEN videreført som enkeltleder til kurser bryter TN-C-S-prinsippet
- PEN skal alltid byttes til rød leder etter tavle
- PEN kan brukes som PE i kurser hvis merket «PE»
- Feilen er ufarlig i bolig under 50 m²

#### 1. Riktig svar

**PEN etter splittpunkt skal være **separate** N og PE — PEN videreført som enkeltleder til kurser bryter TN-C-S-prinsippet**

#### 2. Hvorfor riktig svar er riktig

Etter splittpunkt skal N og PE være separate ledere — å videreføre PEN som grønn/gul til alle kurser bryter TN-C-S-prinsippet. Farge alene avgjør ikke funksjon: PEN før splitt har dobbelt ansvar (retur + feilstrøm), etter splitt skal det være ren PE til kurser og ren N på N-skinne.

#### 3. Hva konseptet betyr

PEN før splitt: kombinert nøytral og beskyttelsesjord. Etter splitt: 3-leder + faser med L, N, PE — aldri PEN i kurs. Grønn/gul farge på PEN-inntak forveksles med «det er PE» — montøren må forstå systempunkt, ikke bare farge. Unntak før splitt er spesielle tilfeller — generelt PEN stopper i tavle.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren finner gammel tavle der PEN fortsettes som grønn/gul til kurser. Ved ombygging etablerer han korrekt splitt, N-skinne og PE-skinne, og trekker kurser med separate N (blå) og PE (grønn/gul) — ikke PEN videre.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Grønn/gul = PE, så det er OK» er klassisk fargefeil. PEN har PE-funksjon, men etter splitt skal det være adskilte ledere — farge før splitt er ikke «PE i kurs».

#### 6. Hvorfor de andre svarene er feil

- **PEN skal alltid byttes til rød leder etter tavle** — PEN skal ikke byttes til rød etter tavle — det skal splittes til N (blå) og PE (grønn/gul), ikke erstattes med fasefarge.
- **PEN kan brukes som PE i kurser hvis merket «PE»** — Merking «PE» på PEN i kurs etter splitt endrer ikke at PEN i kurs er feil — funksjonen krever adskilte N og PE.
- **Feilen er ufarlig i bolig under 50 m²** — Boligens størrelse endrer ikke TN-C-S-krav — feilen er like alvorlig under 50 m².

#### 7. Huskeregel

Etter splitt: N + PE — aldri PEN i kurs. Farge ≠ funksjon før splitt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montør viderefører PEN som grønn/gul til kurser. Kandidaten skal identifisere brudd på splittprinsippet.
- **Ord som avslører riktig svar:** «PEN etter splitt skal være separate N og PE», «PEN videreført bryter TN-C-S», «grønn/gul farge ≠ PE i kurs».
- **Distraktorer som ofte lurer:** «Farge = PE» er hovedfellen. «Bytt til rød» og «merket PE» løser ikke systemfeil. «Under 50 m² OK» er feil.
- **Slik eliminerer du feil svar:** Steg 1: Etter tavle = N + PE, ikke PEN. Steg 2: Strikk fargeargument. Steg 3: Strikk merking/fargebytte. Steg 4: Velg separate ledere.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J19

**Spørsmål:** Hva er riktig om **penetrering av PEN** gjennom RCD (jordfeilvern)?

**Alternativer:**
- PEN skal normalt **ikke** passere RCD — RCD monteres etter splitt, på kurser med L, N og PE
- PEN skal alltid gjennom 30 mA RCD i inntak
- PEN og PE skal kobles sammen etter RCD for å spare ledere
- RCD erstatter splittpunkt

#### 1. Riktig svar

**PEN skal normalt **ikke** passere RCD — RCD monteres etter splitt, på kurser med L, N og PE**

#### 2. Hvorfor riktig svar er riktig

PEN skal normalt ikke passere RCD (jordfeilvern) — RCD monteres etter splitt, på kurser med L, N og PE. PEN gjennom RCD gir feil drift fordi summert strøm aldri balanserer (PE-strøm og PEN-funksjon forvirrer sensoren). Typisk TN-C-S: splitt PEN ved tavle; RCD på utgående kurser der krav.

#### 3. Hva konseptet betyr

RCD måler differanse inn/ut på strømførende ledere den omfatter. PEN fører både arbeidsstrøm og feilstrøm — den skal ikke gjennom 30 mA RCD i inntak. Splittpunkt og RCD-plassering hører sammen i tavleoppsett. RCD erstatter ikke splitt — tvert imot forutsetter splitt at N og PE er adskilt der RCD sitter.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler hoved-RCD etter splitt på individuelle kurser (L+N+PE), ikke på PEN-inntak. PEN går til splittpunkt; derfra N til RCD-kurser og PE direkte til PE-skinne — aldri PEN gjennom RCD.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «PEN skal alltid gjennom 30 mA RCD i inntak» er vanlig feil — kandidater tror RCD «beskytter hele huset» ved å putte den på PEN.

#### 6. Hvorfor de andre svarene er feil

- **PEN skal alltid gjennom 30 mA RCD i inntak** — PEN skal ikke gjennom 30 mA RCD i inntak — RCD etter splitt på kurser med L, N, PE.
- **PEN og PE skal kobles sammen etter RCD for å spare ledere** — N og PE skal ikke kobles sammen etter RCD — det bryter TN-C-S og er farlig uansett.
- **RCD erstatter splittpunkt** — RCD erstatter ikke splittpunkt — splitt er obligatorisk i TN-C-S; RCD er tilleggsvern på kurser.

#### 7. Huskeregel

PEN ikke gjennom RCD. Splitt først → RCD på L+N+PE-kurser der krav.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om PEN og RCD. Kandidaten skal vite at PEN normalt ikke passerer RCD — splitt først.
- **Ord som avslører riktig svar:** «PEN skal ikke passere RCD», «RCD etter splitt», «L, N og PE», «feil drift summen strømmer».
- **Distraktorer som ofte lurer:** «PEN gjennom RCD i inntak» er hovedfellen. «N+PE etter RCD» og «RCD erstatter splitt» er også feil.
- **Slik eliminerer du feil svar:** Steg 1: PEN og RCD = nei. Steg 2: Strikk inntak-RCD på PEN. Steg 3: Strikk N–PE-kobling. Steg 4: Velg RCD etter splitt på kurser.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J20

**Spørsmål:** I underfordeling monteres 1-pol bryter i blå (N) leder for å kunne «slå av lyset helt». PE er intakt. Hva er riktig vurdering?

**Alternativer:**
- Bryter skal **ikke** plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med PE gi farlige tilstander; bruk 2-pol bryter eller kursvern
- Bryter i N er alltid OK når PE er intakt
- Bryter i PE er bedre alternativ
- N skal alltid fjernes — kun L og PE i belysning

#### 1. Riktig svar

**Bryter skal **ikke** plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med PE gi farlige tilstander; bruk 2-pol bryter eller kursvern**

#### 2. Hvorfor riktig svar er riktig

Bryter skal ikke plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med intakt PE gi farlige tilstander (spenning på kapsling via last). Bruk 2-pol bryter (L+N) eller kursvern for sikker utkobling. PE skal aldri brytes for «å slå av lyset».

#### 3. Hva konseptet betyr

NEK/FEL krever forsvarlig kobling — typisk bryter i L, eller 2-pol som bryter L og N. 1-pol i N alene: lampe kan fortsatt være spenningssatt via fase; ved visse feil kan PE/kapsling få farlig potensial. Bryter i PE er forbudt — brutt PE = ubeskyttet utstyr uten synlig tegn. Eksamensfelle: «bryter i N er trygt når PE er intakt».

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal montere bryter for belysning i underfordeling — han velger 2-pol bryter (L+N) eller plasserer bryter i L, aldri 1-pol i N alene. PE forblir uavbrutt hele veien.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bryter i N er OK når PE er intakt» er den vanligste feilen — PE intakt hjelper ikke når N brytes og fase fortsatt er tilkoblet.

#### 6. Hvorfor de andre svarene er feil

- **Bryter i N er alltid OK når PE er intakt** — Bryter i N alene er ikke trygt selv med intakt PE — L kan fortsatt være spenningssatt og gi farlige tilstander.
- **Bryter i PE er bedre alternativ** — Bryter i PE er forbudt — PE skal aldri brytes; det fjerner beskyttelse uten at bruker merker det.
- **N skal alltid fjernes — kun L og PE i belysning** — N skal ikke fjernes fra belysning — belysning krever L og N for drift; PE er tillegg for beskyttelse, ikke erstatning for N.

#### 7. Huskeregel

Aldri bryter i N alene. Aldri bryter i PE. Bruk 2-pol (L+N) eller bryter i L.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med 1-pol bryter i N for «å slå av lyset helt». Kandidaten skal avvise — L kan fortsatt være aktiv.
- **Ord som avslører riktig svar:** «bryter skal ikke i N alene», «N-brudd + L aktiv», «2-pol bryter eller kursvern», «PE intakt hjelper ikke».
- **Distraktorer som ofte lurer:** «N-bryter OK med PE» er hovedfellen. «Bryter i PE bedre» er absurd men tester PE-regel. «Fjern N» er feil.
- **Slik eliminerer du feil svar:** Steg 1: Bryter i N alene = farlig. Steg 2: Strikk «OK med PE intakt». Steg 3: Strikk PE-bryter. Steg 4: Velg 2-pol eller kursvern.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J21

**Spørsmål:** Hvilken leder i 3G2,5 mm² til stikkontakt fører **arbeidsstrøm tilbake** i normal drift?

**Alternativer:**
- N (nøytral) — blå
- PE (grønn/gul) — feilstrøm og utjevning, ikke planlagt arbeidsstrøm
- L og PE deler returstrøm likt
- PEN i hver stikkontakt

#### 1. Riktig svar

**N (nøytral) — blå**

#### 2. Hvorfor riktig svar er riktig

I normal drift fører nøytrallederen planlagt returstrøm fra lasten tilbake til kilden. Faseleder leverer strøm inn; nøytral tar den tilbake. Beskyttelsesjord skal være strømløs i normal drift og aktiveres først ved feil — den er ikke returleder for arbeidsstrøm.

#### 3. Hva konseptet betyr

3G2,5 mm² til stikk har tre ledere: fase (brun/sort/grå), nøytral (blå) og beskyttelsesjord (grønn/gul). Nøytral er en strømførende arbeidsleder som bærer returstrøm under normal belastning. PE har sikkerhetsfunksjon: feilstrømvei og potentialutjevning. Samme potensial mellom N og PE i TN betyr ikke at de er utbyttbare — funksjonen er helt forskjellig. PEN finnes kun før splittpunkt i inntak, aldri som enkeltleder i stikk etter tavle.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler stikk med 3G2,5: brun til faseklemme, blå til nøytral, grønn/gul til PE. Ved feilsøking måler han spenning fase–nøytral (~230 V) og bekrefter at PE er strømløs i normal drift. Feiler han ved å koble grønn/gul til nøytral «fordi det er jordet uansett», skaper han farlig feilkobling som kan gi arbeidsstrøm i beskyttelsesleder.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Mange velger beskyttelsesjord fordi den heter «jord» og føles som returvei. PE fører kun feilstrøm — aldri planlagt arbeidsstrøm. Alternativet om at fase og PE deler retur likt er fysisk feil.

#### 6. Hvorfor de andre svarene er feil

- **PE (grønn/gul) — feilstrøm og utjevning, ikke planlagt arbeidsstrøm** — Beskyttelsesjord er feilstrømvei og utjevning — ikke returleder for normal belastning. At den er grønn/gul og «jordet» gjør den ikke til nøytral. Arbeidsstrøm i PE er et alvorlig avvik.
- **L og PE deler returstrøm likt** — Fase og beskyttelsesjord deler ikke returstrøm i normal drift. Kun nøytral har den rollen. Denne distraktoren tester om kandidaten forstår at PE skal være strømløs i drift.
- **PEN i hver stikkontakt** — PEN er kombinert nøytral og beskyttelsesjord i inntak før splitt — den finnes ikke i hver stikkontakt. Etter hovedfordeling er det separate N- og PE-ledere.

#### 7. Huskeregel

Normal drift: fase inn → last → nøytral tilbake. PE = feilstrøm, ikke arbeidsstrøm.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om lederroller i stikkontaktkabel. Kandidaten skal identifisere nøytral som returleder og avvise at PE eller PEN har den funksjonen i normal drift.
- **Ord som avslører riktig svar:** «arbeidsstrøm tilbake», «normal drift», «3G2,5» og «nøytral/blå» peker mot riktig svar. «PE som retur» og «PEN i stikk» er røde flagg.
- **Distraktorer som ofte lurer:** Beskyttelsesjord frister fordi den er «jordet» og knyttet til jordingsanlegg. PEN i stikk høres teknisk ut, men gjelder kun før splitt i TN-C-S.
- **Slik eliminerer du feil svar:** Steg 1: Spørsmålet handler om normal drift — ikke feil. Steg 2: Strikk PE og PEN som returleder. Steg 3: Strikk delt retur mellom fase og PE. Steg 4: Velg nøytral.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J22

**Spørsmål:** Ved ombygging kobles nytt utstyr: montøren jumper N-skinne og PE-skinne i underfordeling «for bedre jording». Hovedfordeling har allerede splittet PEN. Hva er konsekvensen?

**Alternativer:**
- Brudd på TN-C-S — N og PE skal være adskilt etter splitt; jumper skaper uønsket arbeidsstrøm i PE og farlige feiltilstander
- Tillatt hvis jumper er 6 mm²
- Påkrevd i alle underfordelinger
- Kun problem i IT-system

#### 1. Riktig svar

**Brudd på TN-C-S — N og PE skal være adskilt etter splitt; jumper skaper uønsket arbeidsstrøm i PE og farlige feiltilstander**

#### 2. Hvorfor riktig svar er riktig

Etter at PEN er splittet i hovedfordeling, skal nøytral og beskyttelsesjord følge separate baner — de skal aldri kobles sammen igjen i underfordeling. En jumper mellom N-skinne og PE-skinne bryter TN-C-S-prinsippet, kan gi arbeidsstrøm i PE og skape farlige potensialer på rør og kapslinger ved nøytralfeil.

#### 3. Hva konseptet betyr

TN-C-S: PEN fra nett → splitt i hovedtavle → separate N og PE ut i anlegget. Eneste tillatte N–PE-forbindelse er ved splittpunkt og hovedutjevning — ikke i underfordelinger. Jumper i garasje eller kjeller «for bedre jording» er klassisk montørfeil. Konsekvenser: uforutsigbar feilstrømfordeling, RCD kan feilutløse eller ikke utløse, potensial på ledende deler ved visse feiltyper.

#### 4. Praktisk eksempel fra elektrikerfaget

Ved ombygging finner montøren bro mellom N-skinne og PE-skinne i garasjetavle. Selv om hovedtavle har korrekt splitt, gjør denne broen hele anlegget ugyldig med hensyn til NEK 400 kap. 54. Riktig handling: fjern jumper, sørg for at PE-skinne har egen forbindelse til hoved-PE, og verifiser kontinuitet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Større tverrsnitt gjør det OK» og «påkrevd i underfordelinger» appellerer til praktisk erfaring — men ingen dimensjon eller plassering rettferdiggjør N–PE-gjenforening etter splitt.

#### 6. Hvorfor de andre svarene er feil

- **Tillatt hvis jumper er 6 mm²** — 6 mm² eller annet tverrsnitt endrer ikke regelen. N–PE-forbindelse etter splitt er forbudt uansett lederstørrelse — det er et systemprinsipp, ikke et dimensjoneringsspørsmål.
- **Påkrevd i alle underfordelinger** — Underfordelinger skal ikke ha N–PE-jumper — tvert imot skal PE fortsette uavbrutt og adskilt fra N. Dette alternativet snur logikken helt.
- **Kun problem i IT-system** — Problemet er spesifikt for TN-systemer med splittet PEN — ikke begrenset til IT. I IT gjelder andre regler, men jumper etter TN-C-S-splitt er feil uansett.

#### 7. Huskeregel

Etter splitt: N og PE adskilt — aldri jumper i underfordeling.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montøren kobler N-skinne til PE-skinne etter at hovedfordeling allerede har splittet PEN. Kandidaten skal gjenkjenne brudd på TN-C-S og konsekvenser for feilbeskyttelse.
- **Ord som avslører riktig svar:** «jumper N og PE», «etter splitt», «underfordeling» og «TN-C-S» i oppgaven. «Tillatt med 6 mm²» og «påkrevd i underfordelinger» avslører distraktorer.
- **Distraktorer som ofte lurer:** Tverrsnittsargumentet frister montører som tenker «tykk leder = tryggere jord». «Kun problem i IT» tester om kandidaten blander systemtyper.
- **Slik eliminerer du feil svar:** Steg 1: Etter splitt = N og PE aldri sammen. Steg 2: Strikk tverrsnitts-unntak og «påkrevd jumper». Steg 3: Strikk IT-begrensning. Steg 4: Velg brudd på TN-C-S med feilkonsekvenser.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J23

**Spørsmål:** Hva kjennetegner PEN-leder **før** splittpunkt i TN-C-S?

**Alternativer:**
- Kombinert funksjon som både nøytral (arbeidsstrøm) og beskyttelsesjord (feilstrøm) — derfor strengere regler enn ren PE
- Kun beskyttelsesjord — ingen arbeidsstrøm
- Kun nøytral — PE er separat i inntak
- PEN brukes bare i TT-system

#### 1. Riktig svar

**Kombinert funksjon som både nøytral (arbeidsstrøm) og beskyttelsesjord (feilstrøm) — derfor strengere regler enn ren PE**

#### 2. Hvorfor riktig svar er riktig

Før splittpunkt i TN-C-S bærer PEN dobbelt ansvar: den fungerer som nøytral med planlagt returstrøm og som beskyttelsesjord ved feil. Derfor gjelder strengere krav til dimensjonering, kontinuitet og at lederen ikke brytes for «service» — splitt isolerer funksjonene til separate N og PE.

#### 3. Hva konseptet betyr

PEN (Protective Earth Neutral) finnes fra nett/transformator til hovedfordeling. Normal drift: returstrøm som nøytral. Ved jordfeil: feilstrøm tilbake via samme leder. Merkes typisk blå med grønn/gul striper i Norge. Etter splitt har N kun arbeidsstrøm og PE kun feilstrøm — PEN skal ikke fortsette ut i installasjonen. PEN er et TN-begrep, ikke TT.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren ser 4-leder inntak (L, L, L, PEN) i hovedtavle og forstår at grønn/gul-striper på blå leder betyr PEN — ikke ren PE. Ved splitt kobles PEN til både N-skinne og PE-skinne/hovedjordingsklemme. Feil: å fortsette PEN som enkeltleder ut til kurser etter tavle.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «PEN = bare jord» eller «PEN = bare nøytral» — begge halve sannheter. PEN kombinerer begge funksjoner. «PEN bare i TT» forveksler systemtyper.

#### 6. Hvorfor de andre svarene er feil

- **Kun beskyttelsesjord — ingen arbeidsstrøm** — PEN er ikke kun beskyttelsesjord — den bærer også normal returstrøm som nøytral. Ren PE etter splitt har ikke den doble rollen.
- **Kun nøytral — PE er separat i inntak** — I TN-C-S-inntak er PE ikke separat fra nøytral — de er kombinert i PEN til splittpunkt. Separat PE og N finnes først etter hovedfordeling.
- **PEN brukes bare i TT-system** — PEN er typisk for TN-systemer (TN-C, TN-C-S), ikke TT. TT har separat N og PE uten PEN fra nett.

#### 7. Huskeregel

PEN før splitt = nøytral + beskyttelsesjord i én leder. Strengere regler enn ren PE.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om PEN-lederens karakteristikk før splitt i TN-C-S. Kandidaten skal beskrive dobbelt funksjon — ikke redusere PEN til kun jord eller kun nøytral.
- **Ord som avslører riktig svar:** «før splittpunkt», «PEN», «kombinert funksjon» og «arbeidsstrøm og feilstrøm» i riktig svar. «Kun beskyttelsesjord» og «PEN i TT» er feil.
- **Distraktorer som ofte lurer:** «Kun beskyttelsesjord» frister fordi PEN har «Earth» i navnet. «PE separat i inntak» forveksler TN-C-S med TN-S.
- **Slik eliminerer du feil svar:** Steg 1: PEN = dobbelt ansvar. Steg 2: Strikk «kun jord» og «kun nøytral». Steg 3: Strikk «PEN i TT». Steg 4: Velg kombinert funksjon.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J24

**Spørsmål:** Skapleverandør leverer ferdig koblet tavle med PEN-inntak, men PE- og N-skinner er allerede forbundet med removable link merket «fabrikktest». Montøren installerer i bolig med TN-C-S. Hva skal gjøres?

**Alternativer:**
- Følg dokumentasjon for splittpunkt — link/jumper skal håndteres slik at PEN splittes korrekt til N og PE; ikke la N og PE forbli sammen etter splitt unødig
- La link sitte — fabrikktest overstyrer NEK
- Fjern PE-skinne helt
- Koble PEN direkte til jordelektrode uten N-skinne

#### 1. Riktig svar

**Følg dokumentasjon for splittpunkt — link/jumper skal håndteres slik at PEN splittes korrekt til N og PE; ikke la N og PE forbli sammen etter splitt unødig**

#### 2. Hvorfor riktig svar er riktig

Tavler leveres ofte med midlertidig forbindelse mellom N-skinne og PE-skinne for fabrikktest. Ved installasjon i TN-C-S bolig må montøren sikre korrekt splitt av PEN og håndtere linken slik at N og PE ikke forblir unødig sammen etter splittpunkt — i tråd med leverandørens dokumentasjon og NEK 400 kap. 54.

#### 3. Hva konseptet betyr

Splittpunkt er hjertet i TN-C-S: PEN deles til N og PE ved hovedfordeling. Fabrikklink er ikke permanent løsning i ferdig anlegg — den må fjernes eller omkobles etter prosedyre. Hovedjordingsklemme kobler PE-skinne, jordleder fra elektrode og hovedutjevning. Å koble PEN direkte til jordelektrode uten N-skinne bryter systemet.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren monterer ferdig koblet tavle og leser installasjonsveiledning: «Fjern removable link etter PEN er splittet og hovedutjevning er koblet.» Han splitter PEN, kobler jordleder til hovedjordingsklemme, og tar ut fabrikklinken. Glemmer han dette, har han i praksis PEN hele veien — klassisk feil ved tavleleveranser.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Fabrikktest overstyrer NEK» — leverandørens testoppsett gjelder ikke ferdig installasjon. «Fjern PE-skinne helt» er absurd, men tester om kandidaten forstår at begge skinner trengs etter splitt.

#### 6. Hvorfor de andre svarene er feil

- **La link sitte — fabrikktest overstyrer NEK** — Fabrikktest er midlertidig — den overstyrer ikke NEK 400. Montøren har ansvar for korrekt splitt og endelig kobling ved ferdigstillelse etter FEL § 12.
- **Fjern PE-skinne helt** — PE-skinne skal ikke fjernes — den er nødvendig for beskyttelsesjord til alle kurser og utjevning. Kun fabrikklinken skal håndteres, ikke hele PE-systemet.
- **Koble PEN direkte til jordelektrode uten N-skinne** — PEN skal splittes til N og PE — ikke kobles direkte til jordelektrode uten N-skinne. Nøytral må forgrenes til kurser via N-skinne.

#### 7. Huskeregel

Fabrikklink = midlertidig. Splitt PEN korrekt — N-skinne og PE-skinne adskilt etter tavle.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med ferdig koblet tavle og removable link. Kandidaten skal vite at montøren må sikre korrekt splitt — ikke la fabrikkoppsett stå uendret i TN-C-S.
- **Ord som avslører riktig svar:** «fabrikktest», «removable link», «splitt PEN» og «dokumentasjon» i oppgaven. «Fabrikktest overstyrer NEK» er klassisk distraktor.
- **Distraktorer som ofte lurer:** «La link sitte» frister fordi tavle «virker» ved test. «Fjern PE-skinne» og «PEN direkte til elektrode» er ekstreme alternativer som avslører feilforståelse.
- **Slik eliminerer du feil svar:** Steg 1: Fabrikklink er midlertidig. Steg 2: Strikk «fabrikktest overstyrer NEK». Steg 3: Strikk fjerne PE og direkte PEN–elektrode. Steg 4: Velg korrekt splitt etter dokumentasjon.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/pen-pe-n` — PEN, PE og N — roller og splittpunkt
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J25

**Spørsmål:** Hva skiller **hovedutjevning** fra **supplerende utjevning**?

**Alternativer:**
- Hovedutjevning kobler hovedjordingsklemme til innkommende ledende deler (rør, konstruksjon) i bygg · Supplerende utjevning kobler lokalt i rom (f.eks. våtrom) mellom utstyr, rør og PE
- Hovedutjevning gjelder kun industri · supplerende kun utendørs
- Supplerende utjevning erstatter PE i kurser
- Begge er identiske — bare ulike navn

#### 1. Riktig svar

**Hovedutjevning kobler hovedjordingsklemme til innkommende ledende deler (rør, konstruksjon) i bygg · Supplerende utjevning kobler lokalt i rom (f.eks. våtrom) mellom utstyr, rør og PE**

#### 2. Hvorfor riktig svar er riktig

Hovedutjevning binder hovedjordingsklemme til innkommende ledende deler i bygget — typisk metall vannrør, avløp og gass ved inntak. Supplerende utjevning kobler lokalt i rom som våtrom ledende deler bruker kan berøre samtidig — armatur, kar og rør — til utjevningspunkt som er koblet til PE-systemet.

#### 3. Hva konseptet betyr

Potentialutjevning (bonding) sikrer lik potensial mellom ledende deler — ikke identisk med jording alene. Hovedutjevning ved inntak/tavle: byggets hovedledende strukturer og tjenester. Supplerende utjevning: tillegg der hovedutjevning alene ikke er nok — NEK 400-7-701 for våtrom. Supplerende utjevning erstatter ikke PE i kurser — den supplerer. Begge ender på PE/hovedjordingsklemme.

#### 4. Praktisk eksempel fra elektrikerfaget

Ved ny enebolig kobler montøren hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør og metall avløp. I badet kobler han supplerende utjevning mellom dusjarmatur, badekar og tilgjengelige metallrør — alt via lokal utjevningsklemme tilbake til PE. To nivåer, ett jordingsanlegg.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Supplerende erstatter PE» — PE fra kurs til utstyr og utjevning mellom deler er begge nødvendige. «Kun industri/utendørs» blander plassering med funksjon.

#### 6. Hvorfor de andre svarene er feil

- **Hovedutjevning gjelder kun industri · supplerende kun utendørs** — Hovedutjevning gjelder alle byggtyper med ledende inntak — ikke bare industri. Supplerende utjevning er typisk innendørs i våtrom, ikke «kun utendørs».
- **Supplerende utjevning erstatter PE i kurser** — Supplerende utjevning erstatter ikke PE i kurser. PE fører feilstrøm fra utstyr; utjevning binder ledende deler til hverandre og til PE — begge trengs.
- **Begge er identiske — bare ulike navn** — Hoved- og supplerende utjevning har ulike omfang og plassering — de er ikke bare ulike navn på det samme. Hoved = bygginngang, supplerende = lokalt i risikozoner.

#### 7. Huskeregel

Hovedutjevning = inntak/bygg · Supplerende = våtrom/lokalt · Begge → PE.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Definisjonsspørsmål som skiller hovedutjevning og supplerende utjevning. Kandidaten skal plassere hoved ved inntak og supplerende i rom som bad — og vite at supplerende ikke erstatter PE.
- **Ord som avslører riktig svar:** «hovedjordingsklemme», «innkommende rør», «våtrom» og «lokal utjevning» i riktig svar. «Erstatter PE» og «identiske» er feil.
- **Distraktorer som ofte lurer:** «Erstatter PE» er vanligste feil — montører tror utjevning i bad gjør stikk-PE overflødig. Industri/utendørs-begrensning forveksler typisk plassering.
- **Slik eliminerer du feil svar:** Steg 1: To nivåer — hoved vs supplerende. Steg 2: Strikk «erstatter PE» og «identiske». Steg 3: Strikk feil plassering (kun industri/utendørs). Steg 4: Velg inntak vs våtrom.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J26

**Spørsmål:** Nytt bad etter NEK 400-7-701. Montøren kobler dusjarmatur, badekar og vannrør til **supplerende utjevningsklemme** med 4 mm² grønn/gul. Mangler kobling til PE i tavle. Hva er hovedavviket?

**Alternativer:**
- Supplerende utjevning skal kobles til **hovedutjevning/PE-system** — lokal klemme alene uten forbindelse til hovedjordingsklemme er ufullstendig
- 4 mm² er for stort — kun 1,5 mm² tillatt
- Våtrom krever ingen utjevning når RCD finnes
- Kun avløpsrør skal utjevnes — ikke dusjarmatur

#### 1. Riktig svar

**Supplerende utjevning skal kobles til **hovedutjevning/PE-system** — lokal klemme alene uten forbindelse til hovedjordingsklemme er ufullstendig**

#### 2. Hvorfor riktig svar er riktig

Supplerende utjevning er del av det totale utjevningssystemet og må være koblet til hovedutjevning og PE-system via hovedjordingsklemme. En lokal utjevningsklemme i bad uten forbindelse tilbake til hovedjord gir isolert «øy» — den oppfyller ikke NEK 400-7-701 og NEK 400 kap. 54.

#### 3. Hva konseptet betyr

Utjevningskjede: ledende deler i dusjsonen → supplerende utjevningsleder → utjevningsklemme → PE → hovedjordingsklemme → jordingsanlegg. 4 mm² grønn/gul er ofte riktig dimensjon for supplerende utjevning i våtrom — problemet er manglende tilknytning til hovedsystem, ikke tverrsnittet alene. RCD erstatter ikke utjevning — de løser ulike risikoer.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har koblet dusjarmatur, kar og vannrør til lokal klemme med 4 mm² — men glemt leder tilbake til PE-skinne i tavle. Ved verifikasjon måler han brudd i utjevningskjeden. Riktig: trekke utjevningsleder fra lokal klemme til PE/hovedjordingsklemme og dokumentere kontinuitet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «4 mm² er for stort» — dimensjon er sjelden hovedpoeng; manglende kobling til hovedsystem er avviket. «RCD gjør utjevning overflødig» er livsfarlig feilforståelse.

#### 6. Hvorfor de andre svarene er feil

- **4 mm² er for stort — kun 1,5 mm² tillatt** — 4 mm² er normalt akseptabelt for supplerende utjevning i våtrom — hovedavviket er manglende kobling til hovedjordingsklemme/PE, ikke at lederen er for tykk.
- **Våtrom krever ingen utjevning når RCD finnes** — RCD oppdager lekkasje/differanse — den erstatter ikke krav om potentialutjevning mellom ledende deler i våtrom. NEK 400-7-701 krever utjevning uavhengig av RCD.
- **Kun avløpsrør skal utjevnes — ikke dusjarmatur** — Utjevning gjelder ikke «kun avløpsrør» — dusjarmatur, badekar og tilgjengelige vannrør inngår typisk. Begrenset til avløp er feil forståelse av 7-701.

#### 7. Huskeregel

Supplerende utjevning må kobles til hovedjordingsklemme — lokal klemme alene holder ikke.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario i nytt bad der supplerende utjevning er delvis utført men ikke koblet til hovedsystem. Kandidaten skal identifisere manglende forbindelse til PE/hovedjord — ikke dimensjon eller RCD-unntak.
- **Ord som avslører riktig svar:** «supplerende utjevningsklemme», «mangler kobling til PE/tavle» og «hovedutjevning» i oppgaven. «RCD erstatter utjevning» er distraktor.
- **Distraktorer som ofte lurer:** 4 mm² «for stort» tester dimensjonering uten grunnlag. «Kun avløpsrør» snevrer inn kravene feil.
- **Slik eliminerer du feil svar:** Steg 1: Supplerende må kobles til hovedsystem. Steg 2: Strikk tverrsnitts-distraktor. Steg 3: Strikk RCD-unntak og «kun avløp». Steg 4: Velg manglende tilknytning til hovedjord.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J27

**Spørsmål:** Hvilke ledende deler skal typisk inngå i **supplerende utjevning** i dusjsonen (NEK 400-7-701)?

**Alternativer:**
- Dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør, og annet fast utstyr i sonen — koblet til utjevningsklemme
- Kun L og N i kursen
- Kun synlige PE-ledere i stikk — ikke rør
- Kun plast avløpsrør — metall unntatt

#### 1. Riktig svar

**Dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør, og annet fast utstyr i sonen — koblet til utjevningsklemme**

#### 2. Hvorfor riktig svar er riktig

NEK 400-7-701 krever at ledende deler i dusjsonen som kan berøres samtidig, kobles med supplerende utjevning: dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør av metall, og annet fast utstyr i sonen — alt til utjevningsklemme koblet til PE.

#### 3. Hva konseptet betyr

Våtrom: redusert kroppsimpedans gjør selv moderate potensialforskjeller farlige. Supplerende utjevning reduserer spenning mellom det du berører samtidig — f.eks. armatur og rør. Plastrør er normalt ikke ledende og utjevnes ikke. PE i stikk dekker utstyrets feilstrømvei — utjevning binder ledende deler i rommet. Fase- og nøytralledere i kursen er ikke utjevningsobjekter.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren planlegger bad etter 7-701: identifiserer metall dusjarmatur med utjevningsklemme, innfelte blandebatterier med metallrør synlige, og gulvvarmeskjerm der relevant. Alt kobles til supplerende utjevningsklemme med grønn/gul leder til PE. Plast avløp utelates — det leder ikke strøm.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Alt rør skal utjevnes» uten å skille metall og plast. «Kun synlig PE i stikk» — utjevning gjelder ledende installasjonsdeler, ikke bare kursets beskyttelsesjord.

#### 6. Hvorfor de andre svarene er feil

- **Kun L og N i kursen** — Fase- og nøytralledere i kursen er arbeidsledere — de er ikke objekter for supplerende utjevning. Utjevning gjelder ledende deler bruker kan berøre, koblet til PE.
- **Kun synlige PE-ledere i stikk — ikke rør** — Synlig PE i stikk dekker utstyrets jord — supplerende utjevning gjelder i tillegg rør, armatur og kar i dusjsonen. PE alene i stikk er ikke nok for full 7-701-etterlevelse.
- **Kun plast avløpsrør — metall unntatt** — Plast avløpsrør er normalt ikke ledende og skal ikke utjevnes. Metall avløp og vannrør skal — «kun plast» snur kravene.

#### 7. Huskeregel

7-701 dusj: armatur, kar, metall rør og fast utstyr → supplerende utjevning. Plast rør unntatt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om hvilke deler som inngår i supplerende utjevning i dusjsonen. Kandidaten skal liste armatur, kar, metall rør — og skille fra plast og kursets L/N.
- **Ord som avslører riktig svar:** «dusjarmatur», «badekar», «vann- og avløpsrør», «utjevningsklemme» og «7-701» i riktig svar.
- **Distraktorer som ofte lurer:** «Alt rør» uten materialskille. «Kun PE i stikk» undervurderer romkrav. «Kun plast avløp» er direkte feil.
- **Slik eliminerer du feil svar:** Steg 1: Ledende deler i dusjsonen. Steg 2: Strikk L/N i kurs. Steg 3: Strikk «kun stikk-PE» og «kun plast». Steg 4: Velg armatur, kar og metall rør.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J28

**Spørsmål:** Eier vil ha speil med integrert lys og **ikke** trekke ekstra jordleder «fordi speilet henger på flis». Armaturen har utjevningsklemme. Hva er riktig?

**Alternativer:**
- Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning — «henger på flis» er ikke godkjent jordforbindelse
- Flis er ledende nok — ekstra leder unødvendig
- Speil med lys er klasse II — alltid uten utjevning
- Utjevning i våtrom gjelder kun badekar

#### 1. Riktig svar

**Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning — «henger på flis» er ikke godkjent jordforbindelse**

#### 2. Hvorfor riktig svar er riktig

Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning med definert leder — «henger på flis» gir ikke dokumentert elektrisk forbindelse. Mekanisk feste via flis og mur er ikke godkjent jordforbindelse; potensialforskjell kan oppstå mellom armatur og andre ledende deler i våtrommet.

#### 3. Hva konseptet betyr

Utjevningsklemme på armatur er produsentens signal om at utjevning kreves. NEK 400-7-701: ledende deler i våtrom skal ha felles potensial. Flis er isolerende — den leder ikke strøm pålitelig. Klasse II (dobbeltisolert) kan være uten PE-krav, men metallarmatur med utjevningsklemme er klasse I eller har utjevningskrav — ikke automatisk klasse II.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier vil spare kabel ved speil med integrert belysning i bad. Montøren ser utjevningsklemme på armatur og forklarer at grønn/gul utjevningsleder må føres til supplerende utjevningsklemme — uavhengig av at speilet henger på flisvegg. Verifiserer kontinuitet ved ferdigstillelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Flis er ledende nok» — flis og fugemasse er ikke dokumentert utjevning. «Klasse II alltid uten utjevning» — utjevningsklemme tilsier noe annet. «Utjevning kun for badekar» snevrer 7-701 feil.

#### 6. Hvorfor de andre svarene er feil

- **Flis er ledende nok — ekstra leder unødvendig** — Fliser og fugemasse er ikke godkjent erstatning for utjevningsleder. Potensialutjevning krever definert, verifiserbar elektrisk forbindelse — ikke tilfeldig mekanisk kontakt.
- **Speil med lys er klasse II — alltid uten utjevning** — Klasse II har dobbelt/forsterket isolasjon uten PE-krav — men armatur med utjevningsklemme indikerer behov for utjevning. Ikke alle speil med lys er klasse II.
- **Utjevning i våtrom gjelder kun badekar** — Supplerende utjevning i våtrom gjelder alle relevante ledende deler i sonen — ikke bare badekar. Dusjarmatur og annet fast utstyr inngår.

#### 7. Huskeregel

Utjevningsklemme = koble til supplerende utjevning. Flis/feste er ikke jordforbindelse.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der eier/montør vil droppe utjevningsleder til speil/armatur i bad. Kandidaten skal avvise «flis som jord» og kreve kobling til supplerende utjevning.
- **Ord som avslører riktig svar:** «utjevningsklemme», «henger på flis», «våtrom» og «ekstra jordleder» i oppgaven.
- **Distraktorer som ofte lurer:** Flis som leder frister fordi det «ser solid ut». Klasse II-unntak brukes feilaktig på utstyr med utjevningsklemme.
- **Slik eliminerer du feil svar:** Steg 1: Utjevningsklemme = krav. Steg 2: Strikk flis og klasse II-generalisering. Steg 3: Strikk «kun badekar». Steg 4: Velg kobling til supplerende utjevning.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J29

**Spørsmål:** Hva er formålet med **hovedutjevningsleder** mellom hovedjordingsklemme og innkommende vannrør (metall)?

**Alternativer:**
- Sikre felles potensial mellom eksterne ledende deler og anleggets PE — redusere spenning ved feil på inntak
- Føre arbeidsstrøm fra vannrør
- Erstatte hovedsikring
- Koble vannrør direkte til N-skinne

#### 1. Riktig svar

**Sikre felles potensial mellom eksterne ledende deler og anleggets PE — redusere spenning ved feil på inntak**

#### 2. Hvorfor riktig svar er riktig

Hovedutjevningsleder sikrer felles potensial mellom innkommende ledende tjenester — som metall vannrør — og anleggets PE/jordingsanlegg. Ved feil utenfor anlegget unngås farlig potensialforskjell inn i bygget mellom rør og jordet utstyr bruker kan berøre samtidig.

#### 3. Hva konseptet betyr

Hovedutjevning (main protective bonding) ved inntak: kobler hovedjordingsklemme til ledende deler fra utenfor — vann, gass, varme (metall) der relevant. Formål: lik potensial ved feil, ikke å føre arbeidsstrøm. Vannrør kobles til PE/hovedjordingsklemme — aldri til N-skinne. Erstatter ikke hovedsikring — det er vern, ikke utjevning.

#### 4. Praktisk eksempel fra elektrikerfaget

Ved ny enebolig kobler montøren 6 mm² (typisk) hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør rett etter vannmåler. Ved feil på nettsiden av inntak heves ikke røret til farlig potensial i forhold til vaskemaskinens kapsling — begge er utjevnet til samme jordingsanlegg.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Vannrør fører strøm» eller «koble til nøytral» — hovedutjevning er sikkerhetsforbindelse, ikke arbeidsleder. «Erstatter sikring» blander vern og utjevning.

#### 6. Hvorfor de andre svarene er feil

- **Føre arbeidsstrøm fra vannrør** — Hovedutjevning fører ikke arbeidsstrøm fra vannrør — den sikrer felles potensial ved feil. Vannrør er ikke returleder for elektrisk last.
- **Erstatte hovedsikring** — Hovedutjevning erstatter ikke hovedsikring eller kursvern — den er beskyttelsestiltak mot potensialforskjell, ikke overstrømsvern.
- **Koble vannrør direkte til N-skinne** — Vannrør utjevnes til PE/hovedjordingsklemme — aldri til N-skinne. Kobling til nøytral ville blande arbeids- og beskyttelsessystem.

#### 7. Huskeregel

Hovedutjevning: ledende inntak → hovedjordingsklemme. Potensialutjevning — ikke arbeidsstrøm.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om formål med hovedutjevningsleder til vannrør. Kandidaten skal velge felles potensial/redusert spenning ved feil — ikke strømføring eller vernerstatning.
- **Ord som avslører riktig svar:** «felles potensial», «hovedjordingsklemme», «innkommende vannrør» og «redusere spenning ved feil».
- **Distraktorer som ofte lurer:** Arbeidsstrøm i rør og nøytral-kobling er klassiske feil. «Erstatter sikring» tester blanding av kap. 43 og kap. 54.
- **Slik eliminerer du feil svar:** Steg 1: Utjevning = potensial, ikke strøm. Steg 2: Strikk arbeidsstrøm og N-kobling. Steg 3: Strikk sikringserstatning. Steg 4: Velg felles potensial med PE.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J30

**Spørsmål:** Ved renovering byttes kobber vannrør med **plast** (PEX). Gammel hovedutjevning til vannrør er intakt. Hva bør montøren vurdere?

**Alternativer:**
- Plastrør er normalt ikke ledende — hovedutjevning til vann kan **bortfalle**; dokumenter endring; øvrig utjevning i våtrom gjelder fortsatt
- Hovedutjevning til plastrør er obligatorisk med 16 mm²
- All utjevning i huset kan fjernes
- PEX krever kobling til N i stedet for PE

#### 1. Riktig svar

**Plastrør er normalt ikke ledende — hovedutjevning til vann kan **bortfalle**; dokumenter endring; øvrig utjevning i våtrom gjelder fortsatt**

#### 2. Hvorfor riktig svar er riktig

Plastrør (PEX) er normalt ikke ledende — hovedutjevning til vanninntak kan da bortfalle fordi det ikke finnes ledende vannrør å utjevne. Montøren bør dokumentere endringen. Supplerende utjevning i våtrom for armatur, kar og metallrør gjelder fortsatt uavhengig av plast inntak.

#### 3. Hva konseptet betyr

Hovedutjevning gjelder ledende deler — typisk metall vann-, gass- og avløpsrør ved inntak. Bytte til PEX fjerner det ledende inntaksobjektet. Det betyr ikke at all utjevning i huset kan fjernes — bad har egne 7-701-krav. Plastrør kobles ikke til nøytral — det er ikke en erstatning for PE. Obligatorisk 16 mm² til plast finnes ikke.

#### 4. Praktisk eksempel fra elektrikerfaget

Ved renovering byttes kobber vannrør med PEX hele veien til vannmåler. Montøren vurderer om gammel hovedutjevningsklemme til vann kan fjernes — dokumenterer i rapport at inntak ikke lenger er ledende. I badet fortsetter han supplerende utjevning til dusjarmatur og synlige metallrør.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Rør = alltid utjevnes» — material må vurderes. «All utjevning kan fjernes» overgeneralisering fra ett plastinntak. «PEX til nøytral» er absurd men tester systemforståelse.

#### 6. Hvorfor de andre svarene er feil

- **Hovedutjevning til plastrør er obligatorisk med 16 mm²** — Det finnes ikke krav om obligatorisk hovedutjevning til plastrør med 16 mm² — plast leder normalt ikke og utjevnes ikke.
- **All utjevning i huset kan fjernes** — At vanninntak blir plast fjerner ikke supplerende utjevning i våtrom eller andre ledende deler i bygget. «All utjevning» er feil generalisering.
- **PEX krever kobling til N i stedet for PE** — PEX kobles ikke til nøytral — plastrør er ikke en elektrisk leder. Utjevning skjer via PE, ikke nøytral.

#### 7. Huskeregel

Hovedutjevning gjelder ledende inntak. Plast vann → ofte bortfall. Bad-utjevning gjelder uansett.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med bytte fra kobber til PEX vannrør. Kandidaten skal vurdere bortfall av hovedutjevning til vann, dokumentasjon, og at våtromsutjevning består.
- **Ord som avslører riktig svar:** «PEX/plast», «ikke ledende», «hovedutjevning bortfaller», «dokumenter» og «våtrom gjelder fortsatt».
- **Distraktorer som ofte lurer:** «Alltid utjevne rør» uten materialskille. «Fjern all utjevning» og «PEX til nøytral» er ekstreme distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Plast = ikke ledende inntak. Steg 2: Strikk obligatorisk plast-utjevning og «fjern alt». Steg 3: Strikk nøytral-kobling. Steg 4: Velg bortfall hovedutjevning vann + våtrom gjelder.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J31

**Spørsmål:** Elevarbeider måler 0,8 V mellom dusjarmatur og avløpsrør i ferdig bad med supplerende utjevning. Begge er koblet til samme klemme. Hva er best faglig tolkning?

**Alternativer:**
- Lav spenning kan skyldes strøm i PE/utjevning under drift eller dårlig kontakt — utjevning skal gi **nær samme potensial**; undersøk koblinger og kontinuitet til hovedjord
- 0,8 V er alltid akseptabelt — ingen handling
- Målingen beviser at utjevning er unødvendig
- Koble avløp direkte til L for utjevning

#### 1. Riktig svar

**Lav spenning kan skyldes strøm i PE/utjevning under drift eller dårlig kontakt — utjevning skal gi **nær samme potensial**; undersøk koblinger og kontinuitet til hovedjord**

#### 2. Hvorfor riktig svar er riktig

I et korrekt utjevnet system skal samtidig berørbare deler ha nær samme potensial — 0,8 V mellom armatur og avløp som begge er koblet til samme klemme tyder på dårlig kontakt, løs kobling eller strøm i PE/utjevning under drift. Det utløser undersøkelse av klemmer, lederdimensjon og kontinuitet til hovedjord — ikke passiv aksept.

#### 3. Hva konseptet betyr

Potentialutjevning skal minimere spenning mellom deler bruker berører samtidig. Selv «lave» volt i våtrom kan gi mer strøm gjennom kroppen pga. redusert hudmotstand. Målt spenning kan skyldes: dårlig klemme, delt strøm i utjevningsleder, induktiv/kapasitiv kopling, eller feil i koblingsskjema. 0,8 V er ikke automatisk «OK» uten kontekst — verifikasjon krever vurdering.

#### 4. Praktisk eksempel fra elektrikerfaget

Elevarbeider måler 0,8 V mellom dusjarmatur og avløpsrør — begge skal være utjevnet. Han sjekker klemmene, strammer løse forbindelser, måler kontinuitet til hovedjordingsklemme og vurderer om strøm flyter i utjevningsleder under drift. Finner løs klemme og utbedrer — spenningen faller til nesten null.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «0,8 V er alltid akseptabelt» — utjevning skal gi minimal forskjell; måling trigger sjekk. «Beviser at utjevning er unødvendig» snur logikken. «Koble avløp til fase» er livsfarlig distraktor.

#### 6. Hvorfor de andre svarene er feil

- **0,8 V er alltid akseptabelt — ingen handling** — 0,8 V er ikke automatisk akseptabelt mellom utjevnede deler i våtrom — det indikerer at noe bør undersøkes. Passiv aksept uten feilsøk er feil faglig praksis.
- **Målingen beviser at utjevning er unødvendig** — Målt potensialforskjell tyder på at utjevningen ikke fungerer optimalt — det beviser ikke at utjevning er overflødig, tvert imot at den bør forbedres.
- **Koble avløp direkte til L for utjevning** — Kobling av avløp til fase er livsfarlig og absurd — det løser ingen utjevningsproblem og skaper direkte berøringsfare.

#### 7. Huskeregel

Utjevnet system = minimal potensialforskjell. Målt spenning → sjekk klemmer og kontinuitet til hovedjord.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med spenningsmåling mellom utjevnede deler i ferdig bad. Kandidaten skal tolke avvik som tegn på feil — ikke akseptere eller fjerne utjevning.
- **Ord som avslører riktig svar:** «0,8 V», «samme klemme», «utjevning», «undersøk koblinger» og «kontinuitet til hovedjord».
- **Distraktorer som ofte lurer:** «Alltid akseptabelt» frister kandidater som vil unngå arbeid. «Unødvendig utjevning» og fase-kobling er feil retning.
- **Slik eliminerer du feil svar:** Steg 1: Utjevnet = lav forskjell. Steg 2: 0,8 V → undersøk. Steg 3: Strikk «akseptabelt uten handling» og «fjern utjevning». Steg 4: Velg feilsøk av koblinger.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J32

**Spørsmål:** Hvilket regelverk angir **spesifikke krav** til elektriske installasjoner i våtrom (soner, utjevning, IP)?

**Alternativer:**
- NEK 400-7-701
- NEK 400-7-722
- NEK 400 kap. 43 alene
- FEL § 27 alene

#### 1. Riktig svar

**NEK 400-7-701**

#### 2. Hvorfor riktig svar er riktig

NEK 400-7-701 er delstandarden for elektriske installasjoner i våtrom — badekar og dusj — med krav til soner, IP-grad, utjevning og tillatt utstyr. Dette er riktig regelverk for bad/dusj — ikke 7-722 (elbillading), ikke kap. 43 alene (overstrømsvern), og ikke FEL § 27 isolert.

#### 3. Hva konseptet betyr

NEK 400:2022 del 7 har spesialinstallasjoner: 7-701 = våtrom, 7-722 = elbillading, 7-712 = solceller osv. Kap. 54 (jording/utjevning) gjelder generelt, men våtromsspesifikke soner og utjevningskrav står i 7-701. Kap. 43 = overstrømsvern. FEL § 20–21 krever sjokkbeskyttelse, men detaljkrav for bad finnes i NEK 400-7-701.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal prosjektere nytt bad og slår opp NEK 400-7-701 for sone 0, 1 og 2, IP-krav på armaturer og krav til supplerende utjevning. Finner han 7-722, leser han krav for ladeboks — feil rom, feil norm. Kombinerer 7-701 med kap. 54 for utjevningsprinsipper.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** 7-722 = elbillading i 2022-struktur — mange forveksler med våtrom fra eldre materiell. Kap. 43 frister fordi «vern» føles relevant. FEL alene gir ikke soneplan.

#### 6. Hvorfor de andre svarene er feil

- **NEK 400-7-722** — NEK 400-7-722 gjelder lading av elbil — ikke våtrom. I 2022-utgaven er dette en av de vanligste kapittelforvekslingene på ELE3030.
- **NEK 400 kap. 43 alene** — Kap. 43 dekker overstrømsvern og beskyttelse mot overlast — ikke våtromsoner, IP i dusj eller supplerende utjevning.
- **FEL § 27 alene** — FEL § 27 og generelle FEL-paragrafer krever forsvarlig anlegg, men spesifikke krav til bad/dusj (soner, IP, utjevning) står i NEK 400-7-701 — ikke FEL alene.

#### 7. Huskeregel

Våtrom/bad/dusj → NEK 400-7-701. 722 = elbil. Kap. 43 = vern — ikke våtrom.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Navigasjonsoppgave: hvilket regelverk for våtrom? Kandidaten skal plassere bad/dusj i 7-701 og skille fra 7-722, kap. 43 og FEL isolert.
- **Ord som avslører riktig svar:** «våtrom», «soner», «utjevning», «IP» og «7-701» hører sammen. «722» og «kap. 43» er feil sted.
- **Distraktorer som ofte lurer:** 7-722 er sterkeste distraktor — sjekk alltid 2022-nummerering. Kap. 43 frister for alt «elektrisk sikkerhet».
- **Slik eliminerer du feil svar:** Steg 1: Våtrom = del 7. Steg 2: Strikk 722 (elbil). Steg 3: Strikk kap. 43 og FEL alene. Steg 4: Velg 7-701.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/potentialutjevning` — Potentialutjevning og utjevningsledere
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J33

**Spørsmål:** Hva er **hovedjordingsklemme** (HJK) i fordelingstavle?

**Alternativer:**
- Sentralt tilkoblingspunkt for PE-skinne, hovedutjevningsledere og jordingsleder til jordelektrode
- Klemme kun for N-ledere
- Valgfri klemme for signalkabler
- Samme som PEN-inntak — ingen separat funksjon

#### 1. Riktig svar

**Sentralt tilkoblingspunkt for PE-skinne, hovedutjevningsledere og jordingsleder til jordelektrode**

#### 2. Hvorfor riktig svar er riktig

Hovedjordingsklemme (HJK) er det sentrale tilkoblingspunktet i hovedfordeling der PE-skinne, hovedutjevningsledere og jordleder fra jordelektrode møtes. Det er knutepunktet for hele byggets jordings- og utjevningssystem — ikke nøytralskinne, ikke valgfri signalklemme, og ikke identisk med PEN-inntak.

#### 3. Hva konseptet betyr

Komponenter i jordingskjede: jordelektrode → jordleder → hovedjordingsklemme → PE-skinne → PE til kurser og utjevning. HJK skiller seg fra N-skinne — nøytral forgrenes separat etter splitt. PEN-inntak er før splitt; HJK er etter splitt der PE-systemet samles. Signalkabler har ikke sikkerhetsfunksjon som HJK.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren terminerer jordleder fra fundamentjordspyd på hovedjordingsklemme, kobler PE-skinne dit, og kobler hovedutjevning fra vannrør til samme klemme. N-skinne har egen bane — han forveksler ikke HJK med nøytralinjen «fordi begge er i tavle».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «HJK = N-skinne» — de er nære hverandre fysisk, men helt forskjellig funksjon. «HJK = PEN-inntak» forveksler før og etter splitt.

#### 6. Hvorfor de andre svarene er feil

- **Klemme kun for N-ledere** — Hovedjordingsklemme er for PE, jordleder og utjevning — ikke for nøytralledere. N-skinne har eget tilkoblingspunkt etter splitt.
- **Valgfri klemme for signalkabler** — HJK er obligatorisk knutepunkt for jordingsanlegg — ikke valgfri klemme for signalkabler. Sikkerhetsjording og signaljord skilles.
- **Samme som PEN-inntak — ingen separat funksjon** — PEN-inntak er kombinert leder før splitt. Hovedjordingsklemme er knutepunkt for PE-system etter splitt — de har ulike roller.

#### 7. Huskeregel

HJK = knutepunkt: PE-skinne + jordleder + hovedutjevning. Ikke N-skinne.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Definisjonsspørsmål om hovedjordingsklemme i fordelingstavle. Kandidaten skal beskribe sentralt PE/utjevnings/jordingspunkt — ikke nøytral eller PEN.
- **Ord som avslører riktig svar:** «hovedjordingsklemme», «PE-skinne», «jordelektrode», «hovedutjevning» i riktig svar.
- **Distraktorer som ofte lurer:** N-skinne forveksling er #1 — begge i tavle. «PEN-inntak» tester splittforståelse.
- **Slik eliminerer du feil svar:** Steg 1: HJK = jordings/PE-knutepunkt. Steg 2: Strikk N-skinne og signalklemme. Steg 3: Strikk PEN-inntak. Steg 4: Velg PE + jordleder + utjevning.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J34

**Spørsmål:** Ved ferdigstillelse av ny bolig skal jordingsanlegg verifiseres. Montøren har målt isolasjon og RCD, men ikke jordingsmotstand eller PE-kontinuitet. Hva mangler i forhold til FEL § 12?

**Alternativer:**
- FEL § 12 krever kontroll og prøving — jordingsanlegg/PE-kontinuitet inngår i verifikasjon etter NEK 400-6, ikke bare funksjonstest av utstyr
- Kun RCD-test er nok i bolig
- Jordingsmotstand måles bare i TT — aldri TN
- Verifikasjon er eiers ansvar — installatør leverer kun tavle

#### 1. Riktig svar

**FEL § 12 krever kontroll og prøving — jordingsanlegg/PE-kontinuitet inngår i verifikasjon etter NEK 400-6, ikke bare funksjonstest av utstyr**

#### 2. Hvorfor riktig svar er riktig

FEL § 12 krever kontroll og prøving ved ferdigstillelse — jordingsanlegg, PE-kontinuitet og relevante målinger inngår i verifikasjon etter NEK 400-6, ikke bare isolasjon og RCD-funksjonstest. «RCD har testknapp» erstatter ikke full verifikasjon av jordings- og utjevningsanlegg.

#### 3. Hva konseptet betyr

FEL § 12 = kontroll og prøving før idriftsettelse. NEK 400-6 spesifiserer: visuell inspeksjon, kontinuitet PE, isolasjon, funksjon RCD, loop impedance (Zs) der relevant, jordingsanlegg. Jordingsmotstand (RA) er særlig kritisk i TT, men jordingsanlegg verifiseres også i TN. Verifikasjon er installatørens leveranse — ikke bare eiers ansvar.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har målt isolasjon og testet RCD, men glemt PE-kontinuitet og Zs på stikkontaktkurs. Ved sluttkontroll avvises rapporten — han går tilbake, måler lav Ω PE-kontinuitet og loop impedance, og oppdaterer verifikasjonsrapport etter FEL § 12.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «RCD-test er nok i bolig» — halv verifikasjon. «Jordingsmotstand bare TT» — jordingsanlegg verifiseres i TN også. «Verifikasjon er eiers ansvar» — installatør leverer dokumentert kontroll.

#### 6. Hvorfor de andre svarene er feil

- **Kun RCD-test er nok i bolig** — RCD-test alene dekker ikke jordingsanlegg, PE-kontinuitet eller loop impedance. Testknapp bekrefter RCD-funksjon — ikke hele jordingsystemet.
- **Jordingsmotstand måles bare i TT — aldri TN** — Jordingsanlegg og PE-kontinuitet verifiseres i TN også — ikke bare TT. RA kan ha annen vekt, men jordingsanlegg er del av systemet.
- **Verifikasjon er eiers ansvar — installatør leverer kun tavle** — Installatør har ansvar for verifikasjon ved ferdigstillelse etter FEL § 12 — eier mottar dokumentasjon, men utførende skal kontrollere og prøve.

#### 7. Huskeregel

FEL § 12 + NEK 400-6: full verifikasjon — PE-kontinuitet, jordingsanlegg, Zs — ikke bare RCD.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montøren har hoppet over jordingsrelaterte målinger. Kandidaten skal identifisere mangler i forhold til FEL § 12 og NEK 400-6.
- **Ord som avslører riktig svar:** «FEL § 12», «verifikasjon», «PE-kontinuitet», «jordingsanlegg» og «NEK 400-6».
- **Distraktorer som ofte lurer:** RCD alene frister fordi det er «enkel test». TT-begrensning på jordingsmotstand er halv sannhet.
- **Slik eliminerer du feil svar:** Steg 1: § 12 = full kontroll. Steg 2: Strikk «RCD nok» og «bare TT». Steg 3: Strikk «eiers ansvar». Steg 4: Velg jordingsanlegg/PE inngår.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J35

**Spørsmål:** Hva er typisk funksjon til **fundamentjordspyd / jordelektrode** i TN-C-S enebolig?

**Alternativer:**
- Del av jordingsanlegget koblet til HJK — utjevning mot jord og supplement til jordingsanlegg; feilreturvei går primært via nett
- Erstatning for PEN fra nettleverandør
- Kun lynvern — ingen kobling til PE
- Kobles til N-skinne — ikke PE

#### 1. Riktig svar

**Del av jordingsanlegget koblet til HJK — utjevning mot jord og supplement til jordingsanlegg; feilreturvei går primært via nett**

#### 2. Hvorfor riktig svar er riktig

Fundamentjordspyd eller jordelektrode i TN-C-S enebolig er del av jordingsanlegget koblet til hovedjordingsklemme — for utjevning mot jord og som supplement til jordingsanlegg. Feilreturvei ved jordfeil går primært via nettets jordede nøytral (PEN), ikke «bare» via lokal elektrode.

#### 3. Hva konseptet betyr

TN-C-S: nett/transformator jord ─ PEN ─ splitt ─ PE ─ jordleder ─ jordelektrode. Elektroden bidrar til jordingsanlegg og potentialutjevning mot jord. Ved jordfeil i kapsling lukkes kretsen hovedsakelig via PE → PEN → transformator — jordspyd alene er ikke hovedreturvei. Elektrode kobles til PE/hovedjord — aldri til N-skinne. Ikke kun lynvern.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler jordleder fra fundamentjordspyd til hovedjordingsklemme i hovedtavle sammen med PE-skinne og hovedutjevning. Elevarbeider som sier «jordspyd er pynt i TN» får forklaring: det er del av jordingsanlegg, men feilstrøm returnerer via nett — ikke primært via spyd alene.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Jordspyd = all jordning» eller «jordspyd erstatter PEN» — motsatte feil. «Kun lynvern» og «koble til N» er direkte feil.

#### 6. Hvorfor de andre svarene er feil

- **Erstatning for PEN fra nettleverandør** — Jordelektrode erstatter ikke PEN fra nettleverandør — PEN er feilreturvei i TN. Elektrode supplerer jordingsanlegg, den erstatter ikke nettjord.
- **Kun lynvern — ingen kobling til PE** — Fundamentjord er koblet til jordingsanlegg for feilbeskyttelse og utjevning — ikke «kun lynvern» uten kobling til PE.
- **Kobles til N-skinne — ikke PE** — Jordelektrode kobles til hovedjordingsklemme/PE — aldri til N-skinne. N og jordingsanlegg har adskilte funksjoner etter splitt.

#### 7. Huskeregel

TN-C-S: jordspyd → HJK (utjevning/anlegg). Feilretur = primært via nett/PEN.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål om jordelektrodes rolle i TN-C-S bolig. Kandidaten skal skille jordingsanlegg (elektrode) fra feilreturvei (nett/PEN).
- **Ord som avslører riktig svar:** «fundamentjordspyd», «hovedjordingsklemme», «feilreturvei via nett» og «supplement».
- **Distraktorer som ofte lurer:** «Erstatter PEN» og «kun lynvern» er motsatte feil. N-kobling forveksler jordings- og nøytralsystem.
- **Slik eliminerer du feil svar:** Steg 1: Elektrode = jordingsanlegg. Steg 2: Feilretur = nett. Steg 3: Strikk PEN-erstatning og N-kobling. Steg 4: Velg HJK + nett som hovedretur.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J36

**Spørsmål:** Loop impedance Zs målt ved komfyrkurs: Zs = 1,2 Ω. Kurs B20, 230 V. Omtrentlig feilstrøm If ≈ 230/1,2 ≈ 192 A. Hva er riktig vurdering for TN-system?

**Alternativer:**
- Høy nok feilstrøm til rask utløsning av B20 ved jordfeil — forutsatt at måling og kobling er korrekt; Zs dokumenteres ved verifikasjon
- Zs er irrelevant når RCD finnes på annen kurs
- 192 A er for lavt — alltid minimum 1000 A
- Zs gjelder bare TT — målingen er meningsløs i TN

#### 1. Riktig svar

**Høy nok feilstrøm til rask utløsning av B20 ved jordfeil — forutsatt at måling og kobling er korrekt; Zs dokumenteres ved verifikasjon**

#### 2. Hvorfor riktig svar er riktig

Med Zs = 1,2 Ω og 230 V gir omtrentlig feilstrøm If ≈ 192 A — det er tilstrekkelig for rask magnetisk utløsning av B20 (typisk krav ~5 × In = 100 A). Forutsatt korrekt måling og kobling, dokumenteres Zs ved verifikasjon som OK for automatisk utkobling ved jordfeil i TN-system.

#### 3. Hva konseptet betyr

Loop impedance Zs = total impedans i feilløkke fase → feil → PE → tilbake. If ≈ U₀/Zs. For B20 ved 230 V: If ≈ 192 A >> 100 A (5 × 20 A) — rask utløsning. Zs gjelder TN — det er hovedparameter for vernutløsning, ikke «bare TT». RCD på annen kurs erstatter ikke Zs-krav på denne kursen. 192 A er ikke «for lavt» — det er høyt nok for B20.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler Zs = 1,2 Ω ved komfyrkurs med B20. Han regner If ≈ 230/1,2 ≈ 192 A, sammenligner med magnetisk utløsning (~100 A for B20), og dokumenterer OK i verifikasjonsrapport. Hadde Zs vært 3 Ω, ville If ≈ 77 A — under utløsningsgrense for B20.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Zs bare i TT» — feil; Zs er hovedparameter i TN. «192 A for lavt — minimum 1000 A» blander kortslutningsstrøm med feilstrøm. «RCD på annen kurs» er irrelevant.

#### 6. Hvorfor de andre svarene er feil

- **Zs er irrelevant når RCD finnes på annen kurs** — RCD på annen kurs endrer ikke Zs-krav for komfyrkursen med B20. Hver kurs vurderes for egen feilstrømvei og vernutløsning.
- **192 A er for lavt — alltid minimum 1000 A** — 192 A er mer enn tilstrekkelig for B20 magnetisk utløsning (~100 A). Minimum 1000 A er ikke generelt krav for alle kurser — det avhenger av vern og Zs.
- **Zs gjelder bare TT — målingen er meningsløs i TN** — Loop impedance Zs er sentral i TN-system for verifikasjon av automatisk utkobling — målingen er meningsfull og ofte påkrevd, ikke «bare TT».

#### 7. Huskeregel

If ≈ U/Zs. Lav Zs → høy If → rask vern. Zs dokumenteres ved verifikasjon i TN.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med Zs-måling, vern (B20) og enkel If-beregning. Kandidaten skal vurdere tilstrekkelig feilstrøm for rask utløsning — ikke avvise Zs i TN.
- **Ord som avslører riktig svar:** «Zs = 1,2 Ω», «B20», «If ≈ 192 A», «rask utløsning» og «TN-system».
- **Distraktorer som ofte lurer:** «Zs bare TT» er klassisk ELE3030-felle. «1000 A minimum» og «RCD på annen kurs» fanger kandidater uten Zs-forståelse.
- **Slik eliminerer du feil svar:** Steg 1: Regn If = U/Zs. Steg 2: Sammenlign med 5×In for B20. Steg 3: Strikk TT-begrensning og 1000 A-krav. Steg 4: Velg tilstrekkelig feilstrøm.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J37

**Spørsmål:** Montøren finner korrosjon på jordingsklemme ved jordelektrode. PE-skinne i tavle er OK. Han utelater reparasjon «fordi TN har nett-jord». Hva er riktig?

**Alternativer:**
- Jordingsanlegg skal være intakt — korrosjon ved HJK/electrode svekker utjevning og kan øke Zs; utbedre og dokumentere
- Korrosjon på jordelektrode er alltid ufarlig i TN
- Fjern jordelektrode helt i TN
- Koble jordelektrode til N i stedet

#### 1. Riktig svar

**Jordingsanlegg skal være intakt — korrosjon ved HJK/electrode svekker utjevning og kan øke Zs; utbedre og dokumentere**

#### 2. Hvorfor riktig svar er riktig

Jordingsanlegg skal være intakt uansett TN eller TT — korrosjon ved jordelektrode eller hovedjordingsklemme svekker utjevning og kan øke impedans i jordingskjeden. Selv om feilretur primært går via nett i TN-C-S, må electrode og klemmer vedlikeholdes, utbedres og dokumenteres — «nett-jord» er ikke unnskyldning for dårlig lokal jordingsanlegg.

#### 3. Hva konseptet betyr

Jordingsanlegg er permanent sikkerhetsinstallasjon: jordelektrode, jordleder, hovedjordingsklemme. Korrosjon gir dårlig kontakt → høyere impedans → svekket utjevning mot jord og potensielt høyere Zs. FEL § 12 ved ny/endret installasjon krever forsvarlig tilstand. Fjerning av elektrode eller kobling til N er feil.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren finner korrosjon på jordingsklemme ved fundamentjordspyd. PE-skinne i tavle er OK, men han utbedrer klemme og jordleder, måler RA eller kontinuitet, og dokumenterer i verifikasjonsrapport — ikke utelater reparasjon med henvisning til TN-inntak.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Korrosjon ufarlig i TN» — jordingsanlegg skal være intakt. «Fjern elektrode i TN» og «koble til N» er direkte feil tiltak.

#### 6. Hvorfor de andre svarene er feil

- **Korrosjon på jordelektrode er alltid ufarlig i TN** — Korrosjon ved jordelektrode er ikke «alltid ufarlig» i TN — den svekker jordingsanlegget og skal utbedres. Nett-jord erstatter ikke lokal electrode vedlikehold.
- **Fjern jordelektrode helt i TN** — Jordelektrode skal ikke fjernes i TN — den er del av jordingsanlegget koblet til hovedjordingsklemme, selv om feilretur går via nett.
- **Koble jordelektrode til N i stedet** — Jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne. N-kobling ville være systemfeil.

#### 7. Huskeregel

Jordingsanlegg intakt i TN og TT. Korrosjon → utbedre og dokumentere — ikke ignorere.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montøren vil utelate reparasjon av jordingsklemme «fordi TN har nettjord». Kandidaten skal avvise dette og kreve utbedring.
- **Ord som avslører riktig svar:** «korrosjon», «jordelektrode», «jordingsanlegg intakt», «utbedre» og «dokumentere».
- **Distraktorer som ofte lurer:** «Ufarlig i TN» er hoveddistraktor. «Fjern elektrode» og «koble til N» er ekstreme feil.
- **Slik eliminerer du feil svar:** Steg 1: Jordingsanlegg = alltid vedlikehold. Steg 2: Strikk «ufarlig i TN». Steg 3: Strikk fjerne elektrode og N-kobling. Steg 4: Velg utbedre og dokumentere.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J38

**Spørsmål:** Hva måles typisk med **jordingsmotstand (RA)** for jordelektrode?

**Alternativer:**
- Motstand mellom electrode og jord — verifiserer at jordingsanlegget har tilstrekkelig kontakt med jord
- Motstand mellom L og N under last
- Isolasjon mellom PE og L
- Spenningsfall på PEN i inntak

#### 1. Riktig svar

**Motstand mellom electrode og jord — verifiserer at jordingsanlegget har tilstrekkelig kontakt med jord**

#### 2. Hvorfor riktig svar er riktig

Jordingsmotstand (RA) måler motstanden mellom jordelektrode og jord — den verifiserer at jordingsanlegget har tilstrekkelig elektrisk kontakt med jordmassen. Det skiller seg fra loop impedance (hele feilløkke), PE-kontinuitet (lav Ω leder) og isolasjon eller spenningsfall på nøytral.

#### 3. Hva konseptet betyr

RA-måling (fall-of-potential e.l.) dokumenterer electrodekvalitet. Særlig kritisk i TT der lokal jord er feilreturvei. I TN supplerer RA total jordingsanlegg — feilretur går via nett, men electrode skal fortsatt ha god jordkontakt. Skille: RA = electrode↔jord · Zs = fase→feil→PE→tilbake · PE-kontinuitet = leder uavbrutt · L–N-motstand = arbeidskrets, ikke jord.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler RA på hyttens jordspyd i TT-anlegg og dokumenterer f.eks. 80 Ω. I TN-bolig kan han måle RA som del av verifikasjon av jordingsanlegg — men vurderer loop impedance separat for vernutløsning. Han forveksler ikke RA med Zs eller PE-kontinuitet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Forveksle RA med Zs eller PE-kontinuitet — tre ulike målinger med ulike formål. «L–N under last» og «isolasjon PE–L» er feil måleobjekt.

#### 6. Hvorfor de andre svarene er feil

- **Motstand mellom L og N under last** — Motstand mellom fase og nøytral under last er arbeidskrets/impedans — ikke jordingsmotstand. RA måler electrode mot jord, ikke L–N.
- **Isolasjon mellom PE og L** — Isolasjon mellom PE og fase er isolasjonsmåling — ikke jordingsmotstand. RA gjelder electrode og jordmasse.
- **Spenningsfall på PEN i inntak** — Spenningsfall på PEN i inntak er nett-/forbruksmåling — ikke RA. Jordingsmotstand er electrode-spesifikk.

#### 7. Huskeregel

RA = electrode mot jord. Skille fra Zs (feilløkke) og PE-kontinuitet (leder).

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Definisjonsspørsmål om hva jordingsmotstand RA måler. Kandidaten skal velge electrode–jord og skille fra Zs, kontinuitet og isolasjon.
- **Ord som avslører riktig svar:** «jordingsmotstand RA», «elektrode og jord», «tilstrekkelig kontakt med jord».
- **Distraktorer som ofte lurer:** L–N-motstand og isolasjon PE–L frister fordi de også er «ohm-målinger». PEN-spenningsfall er tredje distraktor.
- **Slik eliminerer du feil svar:** Steg 1: RA = electrode ↔ jord. Steg 2: Strikk L–N og isolasjon. Steg 3: Strikk PEN-spenningsfall. Steg 4: Velg electrode mot jordmasse.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J39

**Spørsmål:** Ny garasje med egen underfordeling får PE fra hovedtavle via 16 mm² grønn/gul. Montøren vurderer separat jordelektrode i garasjefundament **i tillegg**, koblet til lokal PE-skinne. Hovedtavle har TN-C-S. Hva er riktig prinsipp?

**Alternativer:**
- Garasje-PE skal føres fra hovedjordingsklemme — lokal electrode kan kobles som **supplement** til samme jordingsanlegg, ikke erstatte hoved-PE; unngå jordingsløkker og spenningsforskjell
- Garasje skal alltid ha helt separat TT-system
- Lokal electrode skal kobles til N i garasje
- PE fra hovedtavle er unødvendig når garasje har jordspyd

#### 1. Riktig svar

**Garasje-PE skal føres fra hovedjordingsklemme — lokal electrode kan kobles som **supplement** til samme jordingsanlegg, ikke erstatte hoved-PE; unngå jordingsløkker og spenningsforskjell**

#### 2. Hvorfor riktig svar er riktig

Garasje-PE skal føres fra hovedjordingsklemme via definert jordleder — lokal jordelektrode kan kobles som supplement til samme jordingsanlegg for utjevning, men erstatter ikke hoved-PE. Koordinert tilkobling unngår jordingsløkker og spenningsforskjell mellom bygg — garasje skal ikke bli isolert TT uten grunn.

#### 3. Hva konseptet betyr

Underbygg er del av samme TN-C-S-anlegg: PE fra hoved-HJK til garasje-PE-skinne. Lokal electrode kobles typisk til lokal PE/HJK for utjevning mot grunn — parallelt med hoved-PE, ikke i stedet for. Separat TT i garasje uten grunn er feil. PE fra hovedtavle er alltid nødvendig. Lokal electrode kobles aldri til N.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren legger 16 mm² grønn/gul PE fra hovedjordingsklemme til garasjetavle og kobler i tillegg jordspyd i garasjefundament til lokal PE-skinne — begge del av samme jordingsanlegg. Han sørger for at det ikke oppstår spenningsforskjell mellom hovedhus og garasje ved feil.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Garasje = eget TT-system» uten grunn — eller «PE unødvendig med jordspyd». «Lokal electrode til N» er systemfeil.

#### 6. Hvorfor de andre svarene er feil

- **Garasje skal alltid ha helt separat TT-system** — Garasje skal ikke automatisk ha helt separat TT-system når hovedtavle har TN-C-S — den skal være del av samme jordingsanlegg med PE fra hoved-HJK.
- **Lokal electrode skal kobles til N i garasje** — Lokal jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne i garasje. N og jordingsanlegg skal holdes adskilt.
- **PE fra hovedtavle er unødvendig når garasje har jordspyd** — PE fra hovedtavle er nødvendig for feilstrømvei og utjevning — lokal jordspyd supplerer, den erstatter ikke hoved-PE.

#### 7. Huskeregel

Garasje = samme jordingsanlegg. PE fra hoved-HJK + lokal electrode som supplement.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med garasje-underfordeling, PE fra hoved og lokal jordelektrode. Kandidaten skal velge koordinert supplement — ikke separat TT eller N-kobling.
- **Ord som avslører riktig svar:** «PE fra hovedjordingsklemme», «supplement», «samme jordingsanlegg», «unngå jordingsløkker».
- **Distraktorer som ofte lurer:** «Alltid eget TT» og «PE unødvendig med spyd» er motsatte feil. N-kobling i garasje er klassisk felle.
- **Slik eliminerer du feil svar:** Steg 1: Garasje = del av hovedanlegg. Steg 2: PE fra hoved alltid. Steg 3: Strikk separat TT og «PE unødvendig». Steg 4: Velg supplement koordinert.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---

### Spørsmål J40

**Spørsmål:** Eksamensspørsmål: «Hvilken påstand om jording i TN-C-S er **feil**?»

**Alternativer:**
- PE kan brytes med bryter for service akkurat som N
- PEN splittes i hovedfordeling til N og PE
- Lav Zs er nødvendig for rask vernutløsning ved jordfeil
- Hovedutjevning kobler ledende inntak (vannrør) til hovedjordingsklemme

#### 1. Riktig svar

**PE kan brytes med bryter for service akkurat som N**

#### 2. Hvorfor riktig svar er riktig

Påstanden om at beskyttelsesjord kan brytes med bryter for service «akkurat som nøytral» er feil — PE skal være permanent til stede og aldri brytes for drift eller feilsøking. De andre påstandene er korrekte: PEN splittes i hovedfordeling, lav Zs er nødvendig for rask vernutløsning, og hovedutjevning kobler ledende inntak til hovedjordingsklemme.

#### 3. Hva konseptet betyr

Type «finn feil påstand»-oppgave. PE: kontinuerlig, ubrytelig, ubyttelig — vern bryter fase (og ev. nøytral med 2-pol), aldri PE. Unntak finnes for spesialtilfeller med tydelig merking og sikkerhet — ikke generell «service-bryter». TN-C-S: splitt PEN → N + PE. Zs lav → høy If → rask MCB. Hovedutjevning: vannrør etc. → HJK.

#### 4. Praktisk eksempel fra elektrikerfaget

Elevarbeider møter «smart» løsning med bryter i PE for «sikker feilsøking». Faglærer avviser: bryt fase med korrekt vern — PE skal aldri brytes. Ved eksamen: les alle påstander, identifiser den som bryter grunnregelen om ubrytelig PE.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Ved «finn feil påstand» velger mange en korrekt påstand fordi de ikke leser «feil» i spørsmålet. PE-bryter høres «praktisk» ut — men er direkte forbudt som normal løsning.

#### 6. Hvorfor de andre svarene er feil

- **PEN splittes i hovedfordeling til N og PE** — PEN splittes i hovedfordeling til separate nøytral og beskyttelsesjord — dette er korrekt TN-C-S-praksis, ikke feil påstand.
- **Lav Zs er nødvendig for rask vernutløsning ved jordfeil** — Lav loop impedance (Zs) er nødvendig for tilstrekkelig feilstrøm og rask vernutløsning ved jordfeil i TN — korrekt påstand.
- **Hovedutjevning kobler ledende inntak (vannrør) til hovedjordingsklemme** — Hovedutjevning kobler ledende inntak som vannrør til hovedjordingsklemme — korrekt beskrivelse av hovedutjevning.

#### 7. Huskeregel

PE aldri brytes for service. Ved «finn feil»: les alle påstander — PE-bryter er feil.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Finn feil påstand» om TN-C-S jording. Kandidaten må lese «feil» i spørsmålet og identifisere PE-bryter som den uriktige — ikke velge en korrekt påstand.
- **Ord som avslører riktig svar:** «feil påstand», «PE brytes», «splitt PEN», «lav Zs», «hovedutjevning» — kun PE-bryter er feil.
- **Distraktorer som ofte lurer:** Velge korrekt påstand (splitt, Zs, hovedutjevning) fordi den «høres riktig ut» — spørsmålet ber om den som er FEIL.
- **Slik eliminerer du feil svar:** Steg 1: Les «feil påstand» to ganger. Steg 2: PE-bryter = grunnregelbrudd. Steg 3: Bekreft at splitt, Zs og hovedutjevning er korrekte. Steg 4: Velg PE kan brytes som service.

#### 9. Kobling til teori-leksjon

**Leksjon:** `jording-potentialutjevning/jordingsanlegg` — Jordingsanlegg, jordelektrode og måling (teori)
**Utvidet teori:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_JORDING.md](./QUIZ_DRAFT_JORDING.md) v1.0.1

---
