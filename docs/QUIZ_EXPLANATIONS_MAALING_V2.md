# El-Teori — Quiz-forklaringer Måling og feilsøking v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Måling Micro Lessons  
**Kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md) (40 spørsmål)  
**Teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1  
**Review:** [QUIZ_REVIEW_MAALING_v2.md](./QUIZ_REVIEW_MAALING_v2.md)  

**Synk v1.0.1:** M05, M14, M23, M34 omskrevet · M02, M09, M11, M13, M18, M20, M35 permutert · fasitnøkkel 10/10/10/10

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
### Spørsmål M01

**Spørsmål:** Lærlingen skal måle om det er **230 V** på stikk i stue. Han setter multimeteret i **A (ampere)**-modus og kobler probene parallelt over stikket «for å være sikker på at det virker». Hva er den umiddelbare faren?

**Alternativer:**
- Lav impedans i strøm-modus gir **kortslutning** over stikket — skade på meter og fare
- Han måler for høy impedans og får 0 V
- Spenning kan bare måles med spenningsprøver, aldri multimeter
- Strømmodul gir for høy reading som ser ut som 400 V

#### 1. Riktig svar

Lav impedans i strøm-modus gir **kortslutning** over stikket — skade på meter og fare

#### 2. Hvorfor riktig svar er riktig

Strømmodul (ampere) har svært lav indre impedans — multimeteret oppfører seg som en nærmest kortslutning når probene kobles parallelt over et spenningspunkt. Ved 230 V på stikkontakt betyr det at store strømmer kan flyte gjennom instrumentet og kursen samtidig. Dette kan ødelegge multimeteret, utløse vern, gi gnist og skadepersonfare. Spenning skal alltid måles i spenningsmodus med høy impedans og parallellkobling — aldri i strømmodul over et live punkt.

#### 3. Hva konseptet betyr

Multimeterets modus bestemmer hvordan instrumentet kobles inn i kretsen. Spenning (U) måles parallelt — instrumentet «ser» potensialforskjell uten å belaste kretsen merkbart. Strøm (I) måles i serie — kretsen må brytes, og instrumentet har lav impedans slik at strømmen kan flyte gjennom det. Motstand (Ω) brukes på avspent krets. Feil modus er en av de vanligste årsakene til både målefeil og ulykker i praksis og på eksamen.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen skal sjekke 230 V på stue-stikk. Riktig rutine: velg spenningsmodus AC, sett riktig måleområde (250 V eller auto), koble sort probe til N eller PE som referanse og rød til L — parallelt over stikket. Hadde han brukt strømmodul parallelt, ville vernet sannsynligvis løst umiddelbart og multimeteret tatt skade. Regelen «modus før probene» gjelder alltid.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger «for høy avlesning som ser ut som 400 V» fordi de tror strømmodul «forsterker» spenning. Strømmodul parallelt gir kortslutning, ikke feil spenningsavlesning — faren er lav impedans og høy feilstrøm, ikke feil skala.

#### 6. Hvorfor de andre svarene er feil

- **Han måler for høy impedans og får 0 V** — Strømmodul parallelt gir ikke «for høy impedans og 0 V» — tvert imot er impedansen ekstremt lav, noe som fører til kortslutningsstrøm, ikke nullavlesning.
- **Spenning kan bare måles med spenningsprøver, aldri multimeter** — Spenning kan absolutt måles med multimeter i riktig modus. Påstanden om at spenning «aldri» kan måles med multimeter er grunnleggende feil — spenningsprøver er et supplement ved avspenning, ikke erstatning for multimeter i U-modus.
- **Strømmodul gir for høy reading som ser ut som 400 V** — Strømmodul parallelt over 230 V gir ikke «for høy reading som ser ut som 400 V». Instrumentet er ikke designet for parallell spenningsmåling — det kortslutter, det viser ikke feil spenningsverdi.

#### 7. Huskeregel

Modus før probene: U = parallelt/høy Z. I = serie/lav Z. Aldri strømmodul parallelt over spenning.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der noen kobler multimeter feil modus parallelt over live punkt. Kandidaten skal identifisere kortslutningsfaren ved lav impedans i strømmodul — ikke spenningsavlesningsfeil.
- **Ord som avslører riktig svar:** «A-modus», «parallelt over stikk», «lav impedans», «kortslutning», «modus før probene» peker mot kortslutningsfare.
- **Distraktorer som ofte lurer:** «0 V avlesning» og «400 V feil reading» forveksler strømmodul med spenningsmodus. «Kun spenningsprøver» blander avspenningsrutine med feilsøking av live spenning.
- **Slik eliminerer du feil svar:** Steg 1: Parallelt + strømmodul = kortslutning. Steg 2: Strikk spenningsavlesningsfeil. Steg 3: Strikk «aldri multimeter for spenning». Steg 4: Velg lav impedans → kortslutning og fare.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/multimeter-u-i-r` — Multimeter — spenning, strøm og motstand
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M02

**Spørsmål:** Eier melder **ingen strøm på kjøkken**. **B20** står **ut**. Montøren måler **0 V L–N** på stikk — forventet. Han slår inn vernet — det **løser umiddelbart igjen**. All last er frakoblet, **230 V L–N** ved tavle på tom kurs. Hva er riktig neste steg?

**Alternativer:**
- Bytt B20 — vernet er defekt
- **Koble til én og én last** med strømtang/multimeter — finn jordfeil eller defekt utstyr (eliminasjon)
- Mål **Zs** og regn ut kortslutningsstrøm
- Oppgrader til B25 — kursen trenger mer kapasitet

#### 1. Riktig svar

**Koble til én og én last** med strømtang/multimeter — finn jordfeil eller defekt utstyr (eliminasjon)

#### 2. Hvorfor riktig svar er riktig

Umiddelbar utløsning av B20 på tom kurs — uten tilkoblet last — tyder sterkt på feil i den faste installasjonen: isolasjonssvikt mot jord, kortslutning i kabel/boks, eller skjult defekt som gir feilstrøm ved spenningstilførsel. At det er 230 V L–N ved tavle bekrefter at forsyningen er OK; problemet sitter på kursen. Systematisk eliminasjon ved å koble til én og én kjent last avslører om feilen ligger i fast anlegg eller i spesifikt utstyr.

#### 3. Hva konseptet betyr

Feilsøking av utløst vern krever skille mellom symptom (ingen strøm, vern ut) og årsak (kort, jordfeil, overlast). Tom kurs som ikke holder inn tyder på hard feil — ikke overlast. Bytte vern uten å finne årsak er symptombehandling og kan gi gjentatt utløsning eller oversere alvorlig installasjonsfeil. Eliminasjonsmetoden halverer problemrommet effektivt.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har bekreftet 0 V ved stikk og 230 V ved tavle. Neste steg: slå inn vern, observer umiddelbar utløsning, koble fra alt permanent tilkoblet. Deretter koble til én enkelt last om gangen — først en enkel lampe, deretter stikk med kjent godt utstyr — og observer når vern løser. Finner han feilen på tom kurs uten last, må han megge L–PE og sjekke kabel/bokser.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt vernet — det er defekt» velges fordi umiddelbar utløsning «føles» som dårlig vern. Termisk eller magnetisk utløsning på defekt kurs er vernets korrekte respons — vernet er sannsynligvis OK.

#### 6. Hvorfor de andre svarene er feil

- **Bytt B20 — vernet er defekt** — Umiddelbar utløsning på tom kurs er sjelden tegn på defekt vern alene. Vernet gjør jobben ved å beskytte mot underliggende feil — bytte uten feilsøk maskerer problemet.
- **Mål Zs og regn ut kortslutningsstrøm** — Zs-beregning og kortslutningsstrøm er jording/vern-dimensjonering — relevant senere, men ikke første steg når vern løser umiddelbart på tom kurs. Her må årsaken lokaliseres først.
- **Oppgrader til B25 — kursen trenger mer kapasitet** — Oppgradering til B25 løser ikke kortslutning eller jordfeil — det kan forverre situasjonen ved å tillate høyere feilstrøm før utløsning. Kapasitetsproblemer gir termisk utløsning over tid, ikke umiddelbart på tom kurs.

#### 7. Huskeregel

Vern løser umiddelbart på tom kurs → feilsøk installasjon/last eliminasjon. Ikke bytt vern blindt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: vern løser umiddelbart, all last frakoblet, 230 V OK ved tavle. Kandidaten skal velge systematisk eliminasjon fremfor vernbytte eller dimensjonering.
- **Ord som avslører riktig svar:** «umiddelbar utløsning», «tom kurs», «230 V ved tavle», «eliminasjon», «én og én last» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Defekt vern» og «oppgrader kapasitet» appellerer til hurtigløsning. Zs-beregning høres faglig ut men er feil modul/timing.
- **Slik eliminerer du feil svar:** Steg 1: Tom kurs + umiddelbar utløsning = hard feil, ikke overlast. Steg 2: Strikk vernbytte og B25. Steg 3: Strikk Zs som første steg. Steg 4: Velg eliminasjon med strømtang/multimeter.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/multimeter-u-i-r` — Multimeter — spenning, strøm og motstand
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M03

**Spørsmål:** Beboer klager på **flimrende lys** og **ovn varmer dårlig**. Du måler ved stikk: **L–N = 230 V**, **L–PE = 228 V**, **N–PE = 42 V**. Hva peker målingen mest sannsynlig mot?

**Alternativer:**
- Frisk TN-installasjon — alt normalt
- Brudd i PE — jordleder mangler
- **Løs eller brudd i nøytral** — N flyter ikke på referansepotensial
- For lite vern — må oppgraderes til B25

#### 1. Riktig svar

**Løs eller brudd i nøytral** — N flyter ikke på referansepotensial

#### 2. Hvorfor riktig svar er riktig

I frisk TN-installasjon skal N–PE være nær 0 V fordi nøytral og beskyttelsesjord er koblet til samme referansepotensial ved jordingspunkt. N–PE på 42 V med normal L–N (230 V) og nesten normal L–PE (228 V) tyder på at nøytralleder har høy impedans eller brudd — N «flyter» ikke på referansepotensial. Dette gir spenningsfall på nøytral under last, flimrende lys og dårlig varme i ovn — klassisk nøytralfeil.

#### 3. Hva konseptet betyr

TN-spenningsmåling følger fast mønster: L–N ≈ 230 V, L–PE ≈ 230 V, N–PE ≈ 0 V. Forhøyet N–PE indikerer spenningsforskjell mellom nøytral og jordreferanse — typisk løs klemme, korroderet skrue eller brudd i N-leder et sted i kretsen. PE kan være intakt selv om N er feil — dette er ikke nødvendigvis jordingsbrudd.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler alle tre kombinasjoner ved stikk og dokumenterer avviket. Han sjekker N-klemmer i stikk, bokser og tavle — ofte finnes løs forbindelse som gir høy impedans under last. Flimring og dårlig ovnvarme bekrefter at spenningsfall skjer når last trekker strøm gjennom dårlig N. Reparer N-lederbanen før du vurderer vern eller dimensjonering.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Brudd i PE» velges fordi N–PE er forhøyet og ordet «jord» trigger jordingsrefleks. L–PE ≈ 228 V tyder på at PE faktisk er til stede — det er N som ikke sitter på referanse.

#### 6. Hvorfor de andre svarene er feil

- **Frisk TN-installasjon — alt normalt** — Frisk TN gir N–PE ≈ 0 V — ikke 42 V. Normal L–N alene er ikke nok til å konkludere «alt OK» når N–PE avviker kraftig.
- **Brudd i PE — jordleder mangler** — Brudd i PE ville typisk gi andre målebilder — blant annet høyere L–PE-avvik og sikkerhetsproblemer med berøringsspenning. Her er L–PE nesten normal; N–PE er problemet.
- **For lite vern — må oppgraderes til B25** — For lite vern og oppgradering til B25 løser ikke nøytralfeil. Symptomene (flimring, dårlig varme) skyldes spenningsfall på N, ikke overlast på vern.

#### 7. Huskeregel

TN: L–N ≈ L–PE ≈ 230 V, N–PE ≈ 0 V. Høy N–PE → mistenk løs/brudd i nøytral.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Tre-punkts spenningsmåling med flimring/varighetsproblemer. Kandidaten skal tolke N–PE-avvik som nøytralfeil — ikke frisk TN eller PE-brudd.
- **Ord som avslører riktig svar:** «N–PE = 42 V», «L–N normal», «flimrende lys», «ovn varmer dårlig», «nøytral flyter ikke» peker mot løs N.
- **Distraktorer som ofte lurer:** «Frisk TN» ignorerer N–PE. «PE-brudd» forveksles med N-problem. «Oppgrader vern» er irrelevant distraktor.
- **Slik eliminerer du feil svar:** Steg 1: Sjekk N–PE — 42 V er alvorlig avvik. Steg 2: L–PE OK → PE sannsynligvis intakt. Steg 3: Strikk frisk TN og vernbytte. Steg 4: Velg løs/brudd i nøytral.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/multimeter-u-i-r` — Multimeter — spenning, strøm og motstand
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M04

**Spørsmål:** Kaffemaskin «surler» og **varmer dårlig**. **L–N = 218 V** uten last, **195 V** når maskinen er på. **B16** står. Hva bør du mistenke **først**?

**Alternativer:**
- **Løs forbindelse** eller dårlig klemme i kurs — spenningsfall under last
- Vern er for stort — bytt til B10
- Multimeter viser feil — bruk megger
- RCD er for følsom

#### 1. Riktig svar

**Løs forbindelse** eller dårlig klemme i kurs — spenningsfall under last

#### 2. Hvorfor riktig svar er riktig

Spenningsfall fra 218 V uten last til 195 V under last tyder på høy impedans i kursen — typisk løs klemme, korroderet skrue eller dårlig forbindelse i L eller N. Vernet står, så det er ikke kortslutning eller overstrøm som utløser vern. Kaffemaskinen «surler» og varmer dårlig fordi den får for lav spenning. Dette mønsteret — normal-ish spenning uten last, kraftig fall med last — er klassisk kontaktimpedans.

#### 3. Hva konseptet betyr

Spenningsfall under last avslører impedansproblemer som ikke synes ved tomgangsmåling. Ohms lov: spenningsfall = I × R, der R er kontakt- eller ledermotstand. Multimeter uten last viser «nær normal» spenning fordi strømmen er minimal. Kombinert med strømmåling (strømtang) gir fullt bilde — høy I med lav U = høy R i kretsen.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler spenning med og uten kaffemaskin tilkoblet, deretter strøm med tang på L. Høy strøm + lav spenning under last bekrefter impedansfeil. Han inspiserer klemmer i stikk, boks og tavle — ofte finner han varm, misfarget klemme. Etter utbedring måles spenning under last på nytt og dokumenteres.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Vern er for stort — bytt til B10» velges fordi kandidater tror all feil skyldes vern. B16 som står indikerer at vernet ikke ser overlast eller kort — problemet er spenningsfall, ikke verndimensjonering.

#### 6. Hvorfor de andre svarene er feil

- **Vern er for stort — bytt til B10** — Vern som står utelukker at «for stort vern» er problemet. Spenningsfall under last uten utløsning peker mot impedans, ikke feil In.
- **Multimeter viser feil — bruk megger** — Multimeteret viser konsistent mønster (218 → 195 V) — det er sannsynligvis riktig. Megger brukes på avspent kurs for isolasjon, ikke for å verifisere spenningsfall under last.
- **RCD er for følsom** — RCD-følsomhet gir utløsning ved jordfeil/lekkasje — ikke dårlig varme og surling uten RCD-tripping. Symptomene matcher spenningsfall, ikke jordfeilvern.

#### 7. Huskeregel

Stort spenningsfall under last + vern står → mistenk løs klemme/forbindelse. Mål U og I sammen.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med spenningsfall ved belastning uten vernutløsning. Kandidaten skal koble mønsteret til høy impedans i kurs — ikke vern, megger eller RCD.
- **Ord som avslører riktig svar:** «218 V uten last», «195 V med last», «surler», «varmer dårlig», «spenningsfall under last» → løs forbindelse.
- **Distraktorer som ofte lurer:** Vernbytte og RCD distraksjoner. «Multimeter feil» uten grunn. Kandidater glemmer last-avhengig måling.
- **Slik eliminerer du feil svar:** Steg 1: Vern står → ikke overstrøm/kort. Steg 2: Spenningsfall under last → impedans. Steg 3: Strikk vern og RCD. Steg 4: Velg løs klemme/forbindelse.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/multimeter-u-i-r` — Multimeter — spenning, strøm og motstand
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M05

**Spørsmål:** Montøren skal bytte stikk på **avspente B16-kurs**. Multimeter viser **0 V L–N** på kursen han skal jobbe på. I **nabokurs** i samme tavle (fortsatt aktiv) måler han **85 V L–N uten last**. Kollegaen sier: «Din kurs er 0 V — start demontering.» Hva er riktig etter **FSE**?

**Alternativer:**
- Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V
- Mål strøm i serie på kursen — det bekrefter avspenning
- Megger 500 V på avspente kurs erstatter spenningsprøver
- **Multimeter 0 V er ikke tilstrekkelig** — **spenningsprøver på alt du skal røre** og vurder **felles N / indusert spenning** i anlegget

#### 1. Riktig svar

Multimeter 0 V er ikke tilstrekkelig — spenningsprøver på alt du skal røre og vurder felles N / indusert spenning i anlegget

#### 2. Hvorfor riktig svar er riktig

Null volt på avspent B16-kurs betyr at vernet er ut — ikke at alle farlige spenninger er borte. Nabokurs i samme tavle viser 85 V L–N uten last, noe som kan indikere indusert eller fantomspenning i felles anlegg. FSE krever fem-stegs avspenning med godkjente spenningsprøver på alle ledere og komponenter montøren skal røre. Multimeter alene erstatter ikke dette — særlig når scenarioet viser at «0 V» og «merkelig spenning i nabolag» kan forekomme samtidig.

#### 3. Hva konseptet betyr

Sikker arbeidsrutine skiller observasjon (multimeter viser 0 V) fra verifisert spenningsløs tilstand. Indusert spenning fra nærliggende aktive kurser, kapasitiv kobling eller svak tilbakeføring kan gi villedende bilder. Kollegaens konklusjon «0 V = trygt» er falsk trygghet — akkurat det Phase 2 og ELE3030 tester sammen med L6 fantomspenning.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har slått av B16 og målt 0 V på stikk. Før demontering: spenningsprøver på L, N og PE i arbeidsområdet, sjekk at nabokurser ikke gir farlig tilbakekobling via felles N, dokumenter avspenning og sperr mot re-innkobling. 85 V på nabokurs uten last er advarsel om at anlegget kan ha indusert spenning — ikke grønt lys for å hoppe over FSE.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kollegaen har rett — 0 V = trygt» er hovedfellen fordi det føles praktisk. Eksamen kombinerer ofte 0 V med hint om villedende spenning — kandidaten må velge spenningsprøver, ikke kollegaens snarvei.

#### 6. Hvorfor de andre svarene er feil

- **Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V** — 0 V på én kurs etter utløst vern garanterer ikke trygt arbeid. Nabokurs med 85 V uten last viser at multimeter alene kan vile — FSE krever spenningsprøver.
- **Mål strøm i serie på kursen — det bekrefter avspenning** — Strømmåling i serie krever strømføring og bekrefter ikke avspenning — det er feil metode og potensielt farlig som «trygghetstest».
- **Megger 500 V på avspente kurs erstatter spenningsprøver** — Megger med høy testspenning er for isolasjonsmåling på avspent kurs — aldri erstatning for spenningsprøver ved arbeidsforberedelse.

#### 7. Huskeregel

0 V på multimeter ≠ trygt. Spenningsprøver på alt du skal røre — vurder felles N og nabolag.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med utløst vern + 0 V + villedende spenning i nabolag. Kandidaten skal velge FSE-rutine med spenningsprøver — ikke kollegaens konklusjon.
- **Ord som avslører riktig svar:** «spenningsprøver», «FSE», «0 V ikke tilstrekkelig», «indusert spenning», «felles N», «85 V nabokurs» peker mot riktig svar.
- **Distraktorer som ofte lurer:** «0 V = trygt» og «kollegaen har rett» er hovedfeller. Strøm i serie og megger som avspenningsbekreftelse er absurde.
- **Slik eliminerer du feil svar:** Steg 1: Arbeid på anlegg → FSE. Steg 2: 0 V + 85 V nabo → multimeter alene utilstrekkelig. Steg 3: Strikk strøm i serie og megger som erstatning. Steg 4: Velg spenningsprøver på alt du skal røre.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/multimeter-u-i-r` — Multimeter — spenning, strøm og motstand
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M06

**Spørsmål:** Du skal feilsøke i **hovedfordeling** (230/400 V, inntak nær nett). Multimeteret i bilen er merket **CAT II 250 V**. Hva er riktig vurdering?

**Alternativer:**
- CAT II er nok — det er bare 230 V
- Bruk instrumentet raskt — transienter varer millisekunder
- Stikk er CAT II, derfor tavle også
- **Utilstrekkelig CAT** — tavle krever typisk **CAT III** (eller høyere)

#### 1. Riktig svar

**Utilstrekkelig CAT** — tavle krever typisk **CAT III** (eller høyere)

#### 2. Hvorfor riktig svar er riktig

Overvoltageskategori (CAT) angir transienter og energi ved målepunktet — ikke bare nominell spenning. Hovedfordeling er CAT III (eller høyere) fordi kortslutningsstrømmer og overspenninger fra nett kan nå målepunktet direkte. CAT II 250 V er typisk for stikkontakt og enkeltutstyr — utilstrekkelig for tavlemåling ved 230/400 V inntak. Feil kategori kan gi katastrofal instrumentfeil og personskade.

#### 3. Hva konseptet betyr

CAT-hierarki: CAT IV (inntak/nett) > CAT III (fast installasjon/tavle) > CAT II (stikk/last) > CAT I (beskyttet elektronikk). Målepunktets plassering i anlegget bestemmer krav — ikke hvor du «føler» det er trygt. Transienter ved bryting av kortslutning i tavle kan være langt høyere enn 230 V nominelt. Instrumentets CAT-merking er en sikkerhetsgrense, ikke anbefaling.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal feilsøke i hovedfordeling og finner CAT II 250 V multimeter i bilen. Riktig: hent CAT III/IV-instrument fra verksted, eller utsett feilsøking til riktig utstyr er tilgjengelig. Å «bare måle raskt» med feil kategori er uakseptabel risiko — transienter varer kort, men konsekvensene er alvorlige.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «CAT II er nok — det er bare 230 V» forveksler nominell spenning med transientenergi. Tavle er ikke stikk — målepunkt bestemmer kategori.

#### 6. Hvorfor de andre svarene er feil

- **CAT II er nok — det er bare 230 V** — 230 V nominelt i tavle betyr ikke CAT II er tilstrekkelig. Tavle er nærmere nett og har høyere transientnivå — typisk CAT III minimum.
- **Bruk instrumentet raskt — transienter varer millisekunder** — At transienter varer millisekunder gjør dem ikke harmløse — nettopp kortvarige høyenergihendelser er det CAT-merkingen beskytter mot.
- **Stikk er CAT II, derfor tavle også** — Stikkontakt er CAT II, men tavle er et annet målepunkt i anleggshierarkiet. Du kan ikke «nedgradere» kategori fordi spenningen ser lik ut.

#### 7. Huskeregel

Målepunkt bestemmer CAT: tavle/inntak = CAT III+. Stikk = CAT II. Nominell U alene avgjør ikke.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montøren har feil CAT-instrument for tavlemåling. Kandidaten skal vurdere utilstrekkelig kategori — ikke nominell spenning alene.
- **Ord som avslører riktig svar:** «hovedfordeling», «CAT II 250 V», «tavle krever CAT III», «målepunkt bestemmer CAT», «transienter» er nøkkelord.
- **Distraktorer som ofte lurer:** «Bare 230 V» og «stikk er CAT II derfor tavle også» er klassiske feil. «Rask måling» undervurderer transientfare.
- **Slik eliminerer du feil svar:** Steg 1: Målepunkt = tavle → CAT III+. Steg 2: Instrument = CAT II → utilstrekkelig. Steg 3: Strikk nominell spenning-argumenter. Steg 4: Velg utilstrekkelig CAT.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/multimeter-u-i-r` — Multimeter — spenning, strøm og motstand
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M07

**Spørsmål:** Montøren skal bekrefte om **230 V** finnes på **L** i en gruppe i tavle (vern inne). Hvordan kobles multimeteret?

**Alternativer:**
- **Serie** — bryt krets og led strøm gjennom meter
- Ω-modus mellom L og N med kurs live
- **Parallelt** — **U-modus** mellom L og N (eller L og PE som referanse)
- Tang rundt L og N samtidig

#### 1. Riktig svar

**Parallelt** — **U-modus** mellom L og N (eller L og PE som referanse)

#### 2. Hvorfor riktig svar er riktig

Spenning måles parallelt i spenningsmodus (U-modus) mellom to punkter — typisk L og N, eller L og PE som referanse. Multimeteret kobles inn med høy impedans uten å belaste kretsen. Serie-kobling er for strømmåling og krever brudd i kretsen. Ω-modus på live kurs er meningsløst og feil. Strømtang måler strøm, ikke spenning direkte.

#### 3. Hva konseptet betyr

Grunnleggende måleprinsipper: U parallelt, I i serie, R på avspent krets. Ved live måling av spenning i tavle velges AC-spenningsmodus, korrekt område, og probene mellom fase og referanse (N eller PE). PE som referanse kan brukes når N er utilgjengelig, men L–N er standard. Feil koblingsmetode gir enten farlig feil eller meningsløse resultater.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal bekrefte 230 V på L med vern inne. Han velger U-modus AC, setter probene parallelt: rød på L-klemme, sort på N-klemme (eller PE). Avlesning skal være ca. 230 V. Serie-kobling ville kreve å bryte kursen og er feil for spenning. Tang rundt L og N samtidig måler ikke spenning.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Serie — bryt krets og led strøm gjennom meter» forveksler spennings- og strømmåling. Dette er den vanligste grunnleggende feilen på eksamen.

#### 6. Hvorfor de andre svarene er feil

- **Serie — bryt krets og led strøm gjennom meter** — bryt krets og led strøm gjennom meter** — Serie-kobling er strømmåling — kretsen må brytes og strømmen ledes gjennom instrumentet. Spenning måles parallelt uten å bryte kursen.
- **Ω-modus mellom L og N med kurs live** — Ω-modus på live kurs mellom L og N gir ikke meningsfull motstandsmåling og kan være farlig/misvisende. Motstand måles på avspent krets.
- **Tang rundt L og N samtidig** — Strømtang rundt L og N samtidig kansellerer magnetfeltet og måler ikke spenning. Tang er for strøm i én leder — multimeter U-modus er for spenning.

#### 7. Huskeregel

Spenning = U-modus, parallelt, L–N (eller L–PE). Serie = strøm. Ω = avspent.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om korrekt multimeterkobling for spenningsmåling i tavle med vern inne. Kandidaten skal velge parallell U-modus.
- **Ord som avslører riktig svar:** «parallelt», «U-modus», «L og N», «spenning måles parallelt» er fasitmarkører.
- **Distraktorer som ofte lurer:** Serie-kobling er hovedfellen. Ω live og tang på L+N er distraktorer som tester grunnleggende forståelse.
- **Slik eliminerer du feil svar:** Steg 1: Oppgaven = måle spenning → parallelt. Steg 2: Strikk serie og Ω live. Steg 3: Strikk tang. Steg 4: Velg U-modus parallelt L–N.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/multimeter-u-i-r` — Multimeter — spenning, strøm og motstand
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M08

**Spørsmål:** Lærlingen klemmer strømtangen rundt **hele kabelen** (L+N) på komfyrkurs og leser **0 A**. Han konkluderer «ingen forbruk — kursen er død». Hva er feilen?

**Alternativer:**
- **Kun én strømførende leder** (typisk L) skal gjennom tangen — L+N kansellerer magnetfeltet
- Tang måler bare DC — komfyr er AC
- 0 A betyr alltid at vern er utløst
- Han skulle brukt Ω-modus i stedet

#### 1. Riktig svar

**Kun én strømførende leder** (typisk L) skal gjennom tangen — L+N kansellerer magnetfeltet

#### 2. Hvorfor riktig svar er riktig

Strømtang måler magnetfeltet fra strøm i én enkelt leder. Når både L og N føres gjennom tangen, bærer de like store strømmer i motsatt retning — feltene kansellerer og avlesningen blir ca. 0 A. Dette betyr ikke «ingen forbruk», men feil målemetode. Kun én strømførende leder — typisk L — skal gjennom tangens klemme.

#### 3. Hva konseptet betyr

Strømtang (clamp meter) bruker induksjon til ikke-invasiv strømmåling. Enleder-prinsippet: tangen «ser» nettostrømmen i lederen den omslutter. I TN-system flyter samme strøm i L og N — begge gjennom tang gir null netto felt. Dette er grunnleggende feltteori som ofte testes med «0 A»-scenario som felle.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen skal måle komfyrforbruk. Han klemmer tangen kun rundt L-leder i kabelen (eller enkeltleder i tavle) og får faktisk strømavlesning. Hadde han inkludert N, ville han konkludert feilaktig at kursen er død. Ved tvil: sammenlign med multimeter-strømmåling i serie på avspent kurs for kalibrering av forståelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «0 A betyr kursen er død» er klassisk feiltolkning. Kandidater glemmer kansellering og velger feil konklusjon i stedet for å gjenkjenne målefeilen.

#### 6. Hvorfor de andre svarene er feil

- **Tang måler bare DC — komfyr er AC** — Strømtang måler AC-strøm i komfyrkurs uten problem — komfyr er AC-last. Feilen er kobling (L+N), ikke AC vs. DC.
- **0 A betyr alltid at vern er utløst** — 0 A ved feil kobling betyr ikke at vern er utløst — det betyr at feltene kansellerer. Vernstatus må sjekkes separat.
- **Han skulle brukt Ω-modus i stedet** — Ω-modus erstatter ikke strømtang for belastningsmåling i drift. Spørsmålet handler om tang-feil, ikke instrumentbytte til motstand.

#### 7. Huskeregel

Strømtang: kun én leder (L eller N) gjennom klemme. L+N sammen = ~0 A alltid.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der tang gir 0 A på aktiv kurs fordi hele kabelen (L+N) er klemmed. Kandidaten skal identifisere kansellering — ikke død kurs.
- **Ord som avslører riktig svar:** «hele kabelen L+N», «kansellerer magnetfelt», «kun én strømførende leder», «0 A feiltolkning» peker mot riktig svar.
- **Distraktorer som ofte lurer:** «Kursen er død» er hovedfellen. AC/DC og vernutløst er irrelevante distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: L+N i tang → felt ≈ 0. Steg 2: Strikk «død kurs» og «vern ut». Steg 3: Strikk AC/DC og Ω. Steg 4: Velg kansellering pga. feil klemme.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/stromtang-belastning` — Strømtang og belastningsmåling
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M09

**Spørsmål:** Næringskjøkken: **B32** løser **hver dag kl. 11:30**. Om morgenen holder det. Strømtang på **L** kl. 11:00 viser **28 A** steady-state. Hva er mest sannsynlig?

**Alternativer:**
- Defekt B32 — bytt vern
- **Overlast nær In** — termisk utløsning over tid; vurder fordeling av last eller kursdimensjonering
- Kortslutning — kall brannvesen
- Jordfeil — mål megger først

#### 1. Riktig svar

**Overlast nær In** — termisk utløsning over tid; vurder fordeling av last eller kursdimensjonering

#### 2. Hvorfor riktig svar er riktig

28 A steady-state på B32 (In = 32 A) ved daglig utløsning kl. 11:30 tyder på termisk overlast nær vernets nominelle strøm over lang tid. Morgentimer med lavere last holder fordi kursen er under termisk grense da. Lunsjtidspunktet matcher økt belastning i næringskjøkken — komfyr, varmebenker, oppvask. Vernet gjør jobben ved termisk utløsning — det er sannsynligvis ikke defekt.

#### 3. Hva konseptet betyr

Automatisk vern har to utløsningsmekanismer: magnetisk (instantan ved høy kortslutningsstrøm) og termisk (vedvarende overlast over tid). Termisk utløsning skjer når Ib nærmer seg eller overstiger In over lengre perioder. Strømtang dokumenterer faktisk belastning — sammenlign med In før du bytter vern. Tidspunkt og mønster er viktige feilsøkingsledetråder.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dokumenterer 28 A kl. 11:00 med tang på L. Han kartlegger tilkoblet utstyr i næringskjøkken og vurderer fordeling av last eller oppgradering av kursdimensjonering. Bytte B32 uten belastningsanalyse løser ikke overlast — nytt vern vil også løse. Eventuelt flytte del last til annen kurs.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Defekt B32 — bytt vern» velges fordi daglig utløsning «føles» som dårlig vern. Målt 28 A på 32 A-vern ved kjent tidspunkt peker mot overlast, ikke defekt.

#### 6. Hvorfor de andre svarene er feil

- **Defekt B32 — bytt vern** — Defekt vern er mindre sannsynlig når målt strøm (28 A) forklarer termisk utløsning på B32. Vernet reagerer korrekt på overlast.
- **Kortslutning — kall brannvesen** — Kortslutning gir umiddelbar magnetisk utløsning — ikke daglig termisk mønster kl. 11:30. 28 A steady-state er ikke kortslutningsnivå.
- **Jordfeil — mål megger først** — Jordfeil gir typisk RCD-utløsning, ikke B32 termisk mønster. Megger er relevant ved RCD-tripping, ikke som første tolkning av termisk vernutløsning.

#### 7. Huskeregel

Termisk utløsning + målt I nær In → overlast. Dokumenter I med tang før vernbytte.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: vern løser daglig på fast tidspunkt, tang viser høy steady-state strøm nær In. Kandidaten skal velge overlast — ikke defekt vern eller kortslutning.
- **Ord som avslører riktig svar:** «28 A på B32», «kl. 11:30», «steady-state», «termisk utløsning», «overlast nær In» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Defekt vern» og «kortslutning» er klassiske feil. Jordfeil/megger er feil feiltype for termisk mønster.
- **Slik eliminerer du feil svar:** Steg 1: Tidspunkt + gjentakelse → belastningsmønster. Steg 2: 28 A/32 A → nær overlast. Steg 3: Strikk defekt vern og kortslutning. Steg 4: Velg overlast/fordeling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/stromtang-belastning` — Strømtang og belastningsmåling
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M10

**Spørsmål:** Ny **kompressor** på egen kurs. Vern **løser ved hver oppstart** i **under ett sekund**, deretter OK i drift. Strømtang viser **kortvarig 90 A**, deretter **12 A**. Hva skiller dette fra overlast?

**Alternativer:**
- Overlast gir også kortvarig 90 A — identisk
- Kompressor trenger alltid større vern uten måling
- **Kortvarig høy strøm ved start (inrush)** vs. **langvarig Ib > In** — vurder karakteristikk/vern (henvisning vern-modul), ikke bare «for mye strøm»
- Tang kan ikke brukes på motor

#### 1. Riktig svar

**Kortvarig høy strøm ved start (inrush)** vs. **langvarig Ib > In** — vurder karakteristikk/vern (henvisning vern-modul), ikke bare «for mye strøm»

#### 2. Hvorfor riktig svar er riktig

Kompressor gir kortvarig inrush (oppstartstrøm) på ca. 90 A i under ett sekund, deretter normal drift på 12 A. Vern som løser kun ved oppstart tyder på at magnetisk utløsningskarakteristikk reagerer på inrush — ikke vedvarende overlast. Overlast gir langvarig Ib > In uten kortvarig spike. Mønsteret skiller seg: inrush = sekunder/brøkdeler, overlast = minutter/timer.

#### 3. Hva konseptet betyr

Motor og kompressor har høy startstrøm pga. magnetiseringsbehov og mekanisk motstand. Vernets B/C/D-karakteristikk bestemmer tåleverdig inrush — dette hører hjemme i vern-modulen, men feilsøkeren må gjenkjenne mønsteret. Strømtang dokumenterer tidsprofil: kort spike vs. vedvarende høy strøm. Feildiagnose «overlast» ved inrush fører til feil tiltak.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dokumenterer strømprofil med tang: 90 A i <1 s, deretter 12 A. Han sammenligner med kompressorens merkeplate (startstrøm/In) og vurdér om vernkarakteristikk matcher lasten. Løsning kan være annen karakteristikk, soft-start, eller større vern etter produsent/analyse — ikke blindt «mer kapasitet» uten måling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Overlast gir også kortvarig 90 A — identisk» forveksler inrush med termisk overlast. Overlast bygger seg opp over tid — den gir ikke typisk 90 A i under ett sekund ved hver oppstart.

#### 6. Hvorfor de andre svarene er feil

- **Overlast gir også kortvarig 90 A — identisk** — Overlast og inrush er ikke identiske. Overlast er vedvarende høy strøm over tid — inrush er kortvarig oppstartsfenomen som normaliserer seg raskt.
- **Kompressor trenger alltid større vern uten måling** — Større vern uten måling og vurdering av karakteristikk er symptombehandling. Først dokumenter mønster, deretter vurder løsning med produsentdata.
- **Tang kan ikke brukes på motor** — Strømtang brukes utmerket på motor/kompressor for å dokumentere startstrøm. Påstanden om at tang «ikke kan brukes» er grunnleggende feil.

#### 7. Huskeregel

Kortvarig høy I ved start = inrush. Vedvarende Ib > In = overlast. Dokumenter tidsprofil.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: vern løser kun ved oppstart, tang viser kort 90 A spike deretter 12 A. Kandidaten skal skille inrush fra overlast.
- **Ord som avslører riktig svar:** «under ett sekund», «90 A deretter 12 A», «inrush vs. overlast», «kortvarig vs. langvarig» er nøkkelord.
- **Distraktorer som ofte lurer:** «Identisk med overlast» er hovedfellen. «Alltid større vern» og «tang kan ikke brukes» er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Løser ved oppstart + kort spike → inrush. Steg 2: 12 A drift → normal last. Steg 3: Strikk «identisk overlast». Steg 4: Velg inrush vs. vedvarende overlast.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/stromtang-belastning` — Strømtang og belastningsmåling
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M11

**Spørsmål:** Eier har koblet **2300 W** panelovn + **800 W** vannkoker på samme **B16**-kurs (alt på samtidig). Hva er **beregnet** total strøm approximativt — og hva peker det mot?

**Alternativer:**
- **≈ 13,5 A** — innen B16, men lite margin; lang drift nær In kan gi termisk utløsning
- 3 A — ingen problem
- 32 A — umiddelbar kortslutning
- Kan ikke beregnes uten cos φ-tabell fra NEK 400

#### 1. Riktig svar

**≈ 13,5 A** — innen B16, men lite margin; lang drift nær In kan gi termisk utløsning

#### 2. Hvorfor riktig svar er riktig

Total effekt 2300 W + 800 W = 3100 W. Ved 230 V gir P = U × I, altså I ≈ 3100/230 ≈ 13,5 A. B16 har In = 16 A, så beregnet strøm er innenfor vernet — men med lite margin ved samtidig drift. Langvarig bruk nær In kan gi termisk utløsning. Dette er et klassisk eksempel på hvorfor beregning og strømtang supplerer hverandre i feilsøking.

#### 3. Hva konseptet betyr

Enkel effektberegning for resistiv last: I = P/U. For B16-kurs er 13,5 A «lovlig» men tett mot grensen — særlig med samtidighet og termisk akkumulering. Feilsøking krever sammenligning av beregnet Ib med In og eventuelt målt strøm. cos φ er nær 1 for ovn og vannkoker — tabelloppslag er unødvendig for grov vurdering her.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren beregner 13,5 A og bekrefter med strømtang ved samtidig bruk. Eier bør informeres om lite margin — vurder fordeling av last (flytt vannkoker til annen kurs) eller oppgradering hvis termisk utløsning oppstår. Dokumenter beregning i feilsøkingsnotat.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «3 A — ingen problem» kommer fra grov feilberegning (kanskje bare 800 W eller feil divisjon). «32 A kortslutning» overdriver kraftig. Eksamen tester enkel P/U-beregning.

#### 6. Hvorfor de andre svarene er feil

- **3 A — ingen problem** — 3 A er grovt feil — 3100 W/230 V er ca. 13,5 A, ikke 3 A. Kandidaten har enten regnet feil effekt eller brukt feil formel.
- **32 A — umiddelbar kortslutning** — 32 A umiddelbar kortslutning er absurd for 3100 W last. Dette er normal forbrukslast, ikke kortslutningsnivå.
- **Kan ikke beregnes uten cos φ-tabell fra NEK 400** — cos φ-tabell er unødvendig for ovn og vannkoker — disse har cos φ ≈ 1. Grunnleggende I = P/U er tilstrekkelig for approximativ vurdering.

#### 7. Huskeregel

I ≈ P/U for resistiv last. Sammenlign Ib med In. 13,5 A på B16 = innenfor, lite margin.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Beregningscenario med to laster på samme kurs. Kandidaten skal regne I ≈ 13,5 A og vurdere margin mot B16.
- **Ord som avslører riktig svar:** «2300 W + 800 W», «≈ 13,5 A», «innen B16», «lite margin», «I = P/U» er fasitmarkører.
- **Distraktorer som ofte lurer:** Feil beregning (3 A) og absurd kortslutning (32 A) er distraktorer. cos φ-tabell høres faglig ut men er unødvendig.
- **Slik eliminerer du feil svar:** Steg 1: Regn 3100/230 ≈ 13,5 A. Steg 2: Sammenlign med B16 (16 A). Steg 3: Strikk 3 A og 32 A. Steg 4: Velg ≈13,5 A med lite margin.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/stromtang-belastning` — Strømtang og belastningsmåling
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M12

**Spørsmål:** Stuebelysning **flimrer**. Multimeter viser **230 V L–N** uten last. Strømtang på L viser **0,8 A** med lys på, men eier sier det er «bare LED». Du mistenker **delvis kort** eller **løs klemme**. Hva styrker hypotesen best?

**Alternativer:**
- **Kombiner U og I** — mål spenning **under samme last** som strømmen ble målt med
- Bytt alle LED-pærer før måling
- Mål isolasjon med multimeter Ω live
- Regn Zs — jording-modulen

#### 1. Riktig svar

**Kombiner U og I** — mål spenning **under samme last** som strømmen ble målt med

#### 2. Hvorfor riktig svar er riktig

Multimeter viser 230 V L–N uten last — det avslører ikke spenningsfall under belastning. Strømtang viser 0,8 A med lys på, høyere enn forventet for «bare LED». For å bekrefte delvis kort eller løs klemme må spenning måles under samme last som strømmen ble målt med. Da avslører spenningsfall (U synker når I er høy) impedansfeil i kursen.

#### 3. Hva konseptet betyr

Kombinert U- og I-måling gir fullt feilsøkingsbilde. Tomgangsspenning kan være normal selv med dårlig forbindelse — lasten trekker strøm og spenningen faller. Dette er grunnleggende feilsøkingsprinsipp: mål under samme driftsforhold. Delvis kort eller løs klemme gir unormalt høy strøm for liten last og synlig spenningsfall.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren slår på belysningen, klemmer tang på L (0,8 A), og måler samtidig L–N med multimeter. Synker spenningen til f.eks. 200 V under 0,8 A, bekreftes impedansfeil. Han inspiserer klemmer og bokser. Bytte pærer uten måling ville ikke avdekket installasjonsfeil.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt alle LED-pærer før måling» er symptombehandling uten diagnose. Eksamen tester kombinert U+I-metode — ikke utstyrbytte som første steg.

#### 6. Hvorfor de andre svarene er feil

- **Bytt alle LED-pærer før måling** — Bytte pærer uten måling under last hopper over feilsøking. Problemet kan sitte i installasjonen — ikke i pærene.
- **Mål isolasjon med multimeter Ω live** — Ω-modus på live kurs er feil og farlig. Isolasjon og impedans under last krever spenning- og strømmåling — ikke motstandsmodul live.
- **Regn Zs — jording-modulen** — Zs-beregning er jording-modulens tema — ikke første steg for flimring med målt strøm og normal tomgangsspenning.

#### 7. Huskeregel

Flimring + normal U uten last → mål U under samme last som I. Spenningsfall avslører impedansfeil.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: normal tomgangsspenning, unormal strøm med last, flimring. Kandidaten skal velge kombinert U+I under samme last.
- **Ord som avslører riktig svar:** «kombiner U og I», «under samme last», «spenningsfall», «impedansfeil» peker mot riktig svar.
- **Distraktorer som ofte lurer:** Pærebytte og Ω live er feil. Zs-beregning er feil modul.
- **Slik eliminerer du feil svar:** Steg 1: U OK uten last, I høy med last → mål U under last. Steg 2: Strikk pærebytte og Ω live. Steg 3: Strikk Zs. Steg 4: Velg kombinert U+I.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/stromtang-belastning` — Strømtang og belastningsmåling
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M13

**Spørsmål:** **RCD 30 mA** har løst ut. Kollegaen tar strømtangen og klemmer den rundt **PE-leder** «for å se jordfeilstrøm». Hva er riktig?

**Alternativer:**
- **Feil metode** — jordfeil diagnostiseres med **megger/isolasjon** og **PE-kontinuitet**, ikke tang på PE
- God idé — PE bærer feilstrøm
- Tang på L+N+PE gir sum av feilstrøm
- RCD-tripping krever Zs-måling først

#### 1. Riktig svar

**Feil metode** — jordfeil diagnostiseres med **megger/isolasjon** og **PE-kontinuitet**, ikke tang på PE

#### 2. Hvorfor riktig svar er riktig

Strømtang på PE-leder er feil metode for RCD-feildiagnose. PE skal normalt ikke bære driftstrøm — tang der gir lite meningsfull informasjon om jordfeil. RCD-utløsning diagnostiseres med isolasjonsmåling (megger L–PE, N–PE), PE-kontinuitet og eliminasjon av last — ikke strømmåling på beskyttelsesjord.

#### 3. Hva konseptet betyr

Hvert instrument har definert bruksområde. Strømtang måler strøm i strømførende leder under drift (typisk L). Jordfeil lekkasje avsløres av isolasjonssvikt mellom fase/nøytral og jord — målt med megger på avspent kurs. PE-kontinuitet måles med lav Ω. Å blande disse metodene gir feil diagnose og kan være farlig.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren ser at kollegaen har RCD 30 mA utløst. Riktig rutine: frakoble last, megge L–PE og N–PE på avspent kurs, mål PE-kontinuitet, eliminer utstyr én og én. Tang på PE gir ingen valid jordfeilstrøm — PE er referanse, ikke feilbane for normal drift.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «God idé — PE bærer feilstrøm» forveksler feilstrøm ved jordfeil (som går L→kapsling→PE) med planlagt driftstrøm i PE. PE skal ikke bære strøm i normal drift.

#### 6. Hvorfor de andre svarene er feil

- **God idé — PE bærer feilstrøm** — PE bærer ikke feilstrøm som rutinemåling — ved jordfeil er det feilbanen, men tang på PE er ikke standard diagnosemetode. Isolasjon og eliminasjon er riktig.
- **Tang på L+N+PE gir sum av feilstrøm** — Tang på L+N+PE gir ikke «sum av feilstrøm» — det kansellerer og gir meningsløse resultater. Feil kobling uansett.
- **RCD-tripping krever Zs-måling først** — RCD-tripping krever ikke Zs-måling som første steg — isolasjon og PE-kontinuitet er mer direkte. Zs er jording-modulens dimensjonering.

#### 7. Huskeregel

RCD-feil → megger/isolasjon + PE-kontinuitet + eliminasjon. Ikke tang på PE.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der kollega bruker strømtang på PE for RCD-diagnose. Kandidaten skal avvise metoden og peke mot isolasjon/kontinuitet.
- **Ord som avslører riktig svar:** «feil metode», «megger/isolasjon», «PE-kontinuitet», «ikke tang på PE» er fasitmarkører.
- **Distraktorer som ofte lurer:** «PE bærer feilstrøm» og «L+N+PE sum» appellerer til feil forståelse av PE-funksjon.
- **Slik eliminerer du feil svar:** Steg 1: RCD trippet → isolasjon + eliminasjon. Steg 2: Tang på PE → feil. Steg 3: Strikk «PE bærer feilstrøm». Steg 4: Velg megger/isolasjon.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/stromtang-belastning` — Strømtang og belastningsmåling
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M14

**Spørsmål:** Næringskjøkken: **B32** har **trippet ved lunsj** to dager på rad. Kunden vil **ikke** stenge kursen — produksjon pågår. Kl. 11:10 skal montøren **dokumentere steady-state I** på **L** og vurdere **overlast-hypotese** (sammenlign med **In = 32 A**). Hva velger han?

**Alternativer:**
- **Strømtang på L** — måler **≈28 A** uten seriebrudd; grunnlag for overlast-vurdering
- Multimeter 10 A-stikk **i serie** — krever brudd i kretsen og stopper produksjon
- Megger **L–PE** på live kurs — jordfeildiagnose, ikke belastning
- Ω-modus **L–N live** — gir spenning, ikke driftsstrøm

#### 1. Riktig svar

Strømtang på L — måler ≈28 A uten seriebrudd; grunnlag for overlast-vurdering

#### 2. Hvorfor riktig svar er riktig

Kunden krever at kursen forblir i drift — montøren må dokumentere steady-state strøm uten å bryte kretsen. Strømtang på L gir ca. 28 A uten seriebrudd, som kan sammenlignes med In = 32 A for overlast-hypotese. Dette kobler direkte til M09 (lunsj-tripping) og M31 (tripping etter tid): målt I nær In over tid gir termisk utløsning. Serie multimeter stopper produksjon; megger og Ω-modus måler ikke driftsstrøm.

#### 3. Hva konseptet betyr

Instrumentvalg i feilsøking avhenger av symptom, kontekst og om kretsen må være intakt. Overlast feilsøkes med dokumentert målt I — ikke generelt «tang vs multimeter». Tavle-kontekst med produksjon pågår gjør non-invasiv tang til riktig valg. Jordfeil og spenning er andre feiltyper med andre instrumenter.

#### 4. Praktisk eksempel fra elektrikerfaget

Kl. 11:10 klemmer montøren tangen rundt L i tavle på B32-kursen. Avlesning 28 A steady-state noteres i driftslogg sammen med klokkeslett og tilkoblet utstyr. Han sammenligner med In = 32 A og vurderer fordeling av last — uten å stenge kjøkkenet. Serie multimeter ville krevd brudd og stoppet produksjon unødvendig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Multimeter i serie» velges fordi kandidater kjenner strømmåling med multimeter — men det krever kretsbrudd og stopper produksjon, i strid med scenarioets krav.

#### 6. Hvorfor de andre svarene er feil

- **Multimeter 10 A-stikk i serie — krever brudd i kretsen og stopper produksjon** — Serie multimeter krever brudd i kretsen og stopper produksjon — motsatt av kundens krav og feil metode for steady-state dokumentasjon i drift.
- **Megger L–PE på live kurs — jordfeildiagnose, ikke belastning** — Megger L–PE på live kurs er jordfeildiagnose — ikke belastningsmåling. Feil feiltype og feil instrument for overlast-hypotese.
- **Ω-modus L–N live — gir spenning, ikke driftsstrøm** — Ω-modus L–N live gir ikke driftsstrøm — det er feil modus for å dokumentere I. Spenning og motstand erstatter ikke strømtang for belastning.

#### 7. Huskeregel

Overlast i drift → strømtang på L uten seriebrudd. Dokumenter målt I mot In.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** B32 lunsj-tripping + kurs må forbli aktiv + dokumentere I. Kandidaten skal velge strømtang non-invasiv.
- **Ord som avslører riktig svar:** «steady-state I», «uten seriebrudd», «≈28 A», «In = 32 A», «produksjon pågår», «overlast-hypotese» er fasitmarkører.
- **Distraktorer som ofte lurer:** Multimeter serie høres riktig ut for strøm, men stopper produksjon. Megger og Ω-modus er feil feiltype.
- **Slik eliminerer du feil svar:** Steg 1: Dokumentere I i drift → tang. Steg 2: Produksjon pågår → ikke seriebrudd. Steg 3: Strikk megger og Ω. Steg 4: Velg strømtang på L.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/stromtang-belastning` — Strømtang og belastningsmåling
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M15

**Spørsmål:** Beboer kjenner **svak støt** på **vaskemaskin**. **RCD har ikke løst**. Kurs avspent: **PE stikk → PE tavle = 8 Ω**. Hva er konklusjonen?

**Alternativer:**
- 8 Ω er OK — RCD ville løst ved feil
- Mål **isolasjon** — PE er irrelevant
- Bytt RCD til 10 mA
- **Brudd/løs PE** — skal være **<< 1 Ω**; reparer før bruk

#### 1. Riktig svar

**Brudd/løs PE** — skal være **<< 1 Ω**; reparer før bruk

#### 2. Hvorfor riktig svar er riktig

PE-kontinuitet stikk til tavle skal være svært lav motstand — typisk << 1 Ω, ofte under 0,5 Ω avhengig av lengde og tverrsnitt. 8 Ω indikerer brudd, løs klemme eller korrosjon i PE-banen. Svak støt på vaskemaskin uten RCD-utløsning er mulig ved høy PE-impedans — feilstrøm finner dårlig vei. Reparer PE før bruk.

#### 3. Hva konseptet betyr

PE-kontinuitet verifiserer uavbrutt beskyttelsesleder fra utstyrspunkt tilbake til PE-skinne. Lav R er krav — ikke «høy MΩ» som isolasjon. RCD utløser ved differanse L/N — den erstatter ikke PE. Dårlig PE gir dårlig feilbeskyttelse og potensial for berøringsspenning på kapsling uten rask utløsning.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler 8 Ω på avspent kurs og finner løs PE-klemme i stikk. Han utbedrer, måler på nytt (f.eks. 0,2 Ω), dokumenterer i protokoll. Vaskemaskin skal ikke brukes før PE er OK. Isolasjon er separat måling — PE-kontinuitet må være lav først.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «8 Ω er OK — RCD ville løst ved feil» undervurderer PE-krav. RCD og PE utfyller hverandre — dårlig PE gir dårlig beskyttelse uansett RCD.

#### 6. Hvorfor de andre svarene er feil

- **8 Ω er OK — RCD ville løst ved feil** — 8 Ω er langt fra OK for PE-kontinuitet. Krav er << 1 Ω — ikke «RCD tar resten». Svak støt uten tripping bekrefter problemet.
- **Mål isolasjon — PE er irrelevant** — PE er irrelevant** — Isolasjon er relevant som tillegg, men 8 Ω PE-kontinuitet er allerede kritisk funn — PE er ikke «irrelevant» her.
- **Bytt RCD til 10 mA** — Bytte RCD til 10 mA løser ikke brudd i PE — det er feil tiltak som maskerer grunnleggende sikkerhetsfeil.

#### 7. Huskeregel

PE-kontinuitet << 1 Ω. 8 Ω = brudd/løs PE → reparer før bruk.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: svak støt, RCD ikke utløst, PE-kontinuitet 8 Ω. Kandidaten skal konkludere brudd/løs PE.
- **Ord som avslører riktig svar:** «8 Ω», «<< 1 Ω», «brudd/løs PE», «svak støt», «reparer før bruk» peker mot riktig svar.
- **Distraktorer som ofte lurer:** «8 Ω OK» og «bytt RCD» er klassiske feil. «PE irrelevant» ignorerer måleresultat.
- **Slik eliminerer du feil svar:** Steg 1: PE 8 Ω → alvorlig avvik. Steg 2: Strikk «OK» og RCD-byttet. Steg 3: Strikk «PE irrelevant». Steg 4: Velg brudd/løs PE.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/kontinuitet-pe` — Kontinuitetsmåling og PE-kontroll
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M16

**Spørsmål:** Ved sluttkontroll sier lærlingen: «**PE har 50 MΩ** — utmerket jord.» Han brukte **megger L–PE** og kaller det «PE-kontinuitet». Hva er feilen?

**Alternativer:**
- 50 MΩ er for lavt — bytt kabel
- PE skal ha **høy MΩ** — han har rett
- **Kontinuitet = lav Ω (≈ 0)** · **Isolasjon = høy MΩ** — han har målt feil størrelse for «PE OK»
- PE måles med tang i drift

#### 1. Riktig svar

**Kontinuitet = lav Ω (≈ 0)** · **Isolasjon = høy MΩ** — han har målt feil størrelse for «PE OK»

#### 2. Hvorfor riktig svar er riktig

Lærlingen har målt isolasjon (høy MΩ mellom L og PE) og kalt det «PE-kontinuitet». Kontinuitet krever lav Ω mellom PE-punkter — typisk pip eller tall under 1 Ω. Isolasjon og kontinuitet har motsatte forventninger: høy MΩ = god isolasjon, lav Ω = uavbrutt leder. Han har målt feil størrelse for det han skulle verifisere.

#### 3. Hva konseptet betyr

To grunnleggende måletyper: kontinuitet (leder hel? → lav R) og isolasjon (lekkasje? → høy R). Megger L–PE gir isolasjon — ikke bevis for uavbrutt PE-leder. PE kan være brutt og L–PE kan fortsatt vise høy MΩ hvis fase ikke når bruddet. Kontinuitet måles mellom PE-punkter med lavspennings ohmmeter/pip.

#### 4. Praktisk eksempel fra elektrikerfaget

Ved sluttkontroll skal montøren måle PE-kontinuitet stikk–tavle med ohmmeter (f.eks. 0,15 Ω) og isolasjon L–PE med megger (f.eks. >1 MΩ) — to separate målinger, to separate kriterier. Lærlingen må lære forskjellen før protokoll signeres.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «PE skal ha høy MΩ — han har rett» forveksler isolasjon med kontinuitet. Høy MΩ på L–PE er god isolasjon — ikke PE-kontinuitet.

#### 6. Hvorfor de andre svarene er feil

- **50 MΩ er for lavt — bytt kabel** — 50 MΩ isolasjon sier ingenting om at PE-leder er uavbrutt. 50 MΩ er god isolasjon — feil måletype for «PE OK» som kontinuitet.
- **PE skal ha høy MΩ — han har rett** — han har rett** — PE skal ha lav Ω for kontinuitet — ikke høy MΩ. Påstanden om at høy MΩ bekrefter «utmerket jord» som kontinuitet er grunnleggende feil.
- **PE måles med tang i drift** — Tang i drift måler strøm — ikke PE-kontinuitet. Kontinuitet krever ohmmeter på avspent krets mellom PE-punkter.

#### 7. Huskeregel

Kontinuitet = lav Ω (PE–PE). Isolasjon = høy MΩ (L–PE). Ikke bytt om.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der noen kaller megger L–PE «PE-kontinuitet» med høy MΩ. Kandidaten skal identifisere måletype-forveksling.
- **Ord som avslører riktig svar:** «kontinuitet = lav Ω», «isolasjon = høy MΩ», «målt feil størrelse», «50 MΩ ≠ kontinuitet» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Høy MΩ = utmerket jord» er hovedfellen. «For lavt 50 MΩ» og «tang i drift» er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: 50 MΩ = isolasjon, ikke kontinuitet. Steg 2: Strikk «PE skal ha høy MΩ». Steg 3: Strikk «for lavt» og tang. Steg 4: Velg måletype-forveksling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/kontinuitet-pe` — Kontinuitetsmåling og PE-kontroll
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M17

**Spørsmål:** Nytt **våtrom** — inspektør spør om **utjevningsforbindelser** er kontrollert. Hvilken måling dokumenterer at **rør/kummer** er koblet til jordnett?

**Alternativer:**
- **Spenning L–N** ved stikk
- Zs ved stikk — full jording-modul
- **Kontinuitet (lav Ω)** mellom utjevningspunkt og **PE/ hovedjord** — avspent kurs
- Megger 500 V på live armatur

#### 1. Riktig svar

**Kontinuitet (lav Ω)** mellom utjevningspunkt og **PE/ hovedjord** — avspent kurs

#### 2. Hvorfor riktig svar er riktig

Utjevningsforbindelser i våtrom kobler ledende deler (rør, kummer, armatur) til jordnett for lik potensial. Dette verifiseres med kontinuitetsmåling — lav Ω mellom utjevningspunkt og PE/hovedjord — på avspent kurs. Spenning L–N sier ingenting om utjevning. Zs er feilsløkke for utkobling — annet mål.

#### 3. Hva konseptet betyr

Utjevning er supplementær beskyttelse i våtrom — alle ledende deler skal ha definert forbindelse til PE. Målemetode: ohmmeter mellom utjevningsklemme og PE-skinne/hovedjord. Krav er lav impedans. Jording-modulen dekker Zs-teori — denne modulen eier målemetoden i praksis.

#### 4. Praktisk eksempel fra elektrikerfaget

Inspektør på nytt våtrom ber om dokumentasjon. Montøren måler f.eks. 0,08 Ω mellom rørutjevningspunkt og PE-skinne med ohmmeter, noterer i verifikasjonsrapport. Ikke megger live, ikke spenning L–N som «bevis».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Zs ved stikk — full jording-modul» velges fordi «jord» trigger Zs-refleks. Utjevning verifiseres med kontinuitet — Zs er dimensjonering av feilsløkke, ikke utjevningsdokumentasjon.

#### 6. Hvorfor de andre svarene er feil

- **Spenning L–N ved stikk** — Spenning L–N ved stikk bekrefter forsyning — ikke at rør/kummer er koblet til jordnett via utjevningsforbindelse.
- **Zs ved stikk — full jording-modul** — Zs måler total feilsløkkeimpedans for utkobling — ikke punkt-til-punkt utjevning. Feil modul og feil måleformål.
- **Megger 500 V på live armatur** — Megger 500 V på live armatur er farlig og feil. Utjevning måles med kontinuitet på avspent kurs.

#### 7. Huskeregel

Utjevning våtrom → kontinuitet lav Ω til PE/hovedjord. Avspent. Ikke Zs, ikke spenning.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om dokumentere utjevningsforbindelser i våtrom. Kandidaten skal velge kontinuitet lav Ω til PE.
- **Ord som avslører riktig svar:** «utjevningsforbindelser», «kontinuitet lav Ω», «PE/hovedjord», «avspent kurs» er fasitmarkører.
- **Distraktorer som ofte lurer:** Zs og spenning L–N er klassiske feil. Megger live er farlig distraktor.
- **Slik eliminerer du feil svar:** Steg 1: Utjevning = lik potensial via PE → kontinuitet. Steg 2: Strikk Zs og spenning. Steg 3: Strikk megger live. Steg 4: Velg kontinuitet lav Ω.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/kontinuitet-pe` — Kontinuitetsmåling og PE-kontroll
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M18

**Spørsmål:** Montøren får **pip** på multimeter i kontinuitetsmodus PE stikk–tavle. Protokollen krever **tall**. Hva dokumenterer han?

**Alternativer:**
- **Målt Ω-verdi** (f.eks. 0,15 Ω) — pip er rask sjekk, ikke verifikasjonsdokumentasjon alene
- «Pip = OK» — ingen tall nødvendig
- «PE finnes» — uten verdi
- Spenning L–PE = 230 V

#### 1. Riktig svar

**Målt Ω-verdi** (f.eks. 0,15 Ω) — pip er rask sjekk, ikke verifikasjonsdokumentasjon alene

#### 2. Hvorfor riktig svar er riktig

Pip på multimeter i kontinuitetsmodus er rask felt-sjekk — nyttig for montør, men utilstrekkelig for verifikasjonsdokumentasjon etter FEL § 12. Protokoll krever dokumenterte tall, f.eks. 0,15 Ω mellom PE stikk og PE tavle. Pip alene gir ingen sporbarhet, ingen sammenligning med krav, og ingen revisjon.

#### 3. Hva konseptet betyr

FEL og NEK 400-6 krever dokumenterte måleresultater ved verifikasjon. Kontinuitetsmodus med pip er binær (under/ over terskel) — ikke erstatning for numerisk Ω-verdi. Profesjonell praksis: mål, noter tall, sammenlign med krav/retningslinjer. Pip kan brukes som forhåndssjekk før formell måling.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren hører pip, men tar deretter ohmmeter-måling og skriver «0,15 Ω» i protokoll. Inspektør godkjenner tall — ikke «pip = OK». Ved avvik (f.eks. 2 Ω) dokumenteres avvik og utbedring før signering.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Pip = OK — ingen tall nødvendig» appellerer til hurtig feltpraksis. Eksamen tester FEL-dokumentasjonskrav — pip er supplement, ikke protokoll.

#### 6. Hvorfor de andre svarene er feil

- **«Pip = OK» — ingen tall nødvendig** — Pip alene oppfyller ikke verifikasjonsdokumentasjon. FEL § 12 krever måleresultater — ikke bare lydsignal.
- **«PE finnes» — uten verdi** — «PE finnes» uten verdi gir ingen sporbarhet eller sammenligning med krav. Verifikasjon krever tall.
- **Spenning L–PE = 230 V** — Spenning L–PE = 230 V bekrefter fase-til-jord spenning i TN — ikke PE-kontinuitet eller dokumentasjon av lav Ω.

#### 7. Huskeregel

Verifikasjon: dokumenter målt Ω-verdi. Pip = rask sjekk, ikke protokoll alene.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der montør vil dokumentere «pip = OK» uten tall. Kandidaten skal velge numerisk Ω-dokumentasjon.
- **Ord som avslører riktig svar:** «målt Ω-verdi», «pip er rask sjekk», «FEL § 12», «dokumenterte måleresultater» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Pip = OK alene» er hovedfellen. «PE finnes uten verdi» og spenning L–PE er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Protokoll krever tall → Ω-verdi. Steg 2: Strikk pip alene og «PE finnes». Steg 3: Strikk spenning. Steg 4: Velg målt Ω dokumentert.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/kontinuitet-pe` — Kontinuitetsmåling og PE-kontroll
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M19

**Spørsmål:** Kollegaen vil «raskt sjekke PE» ved å kjøre **megger 500 V** på **live stikk** «uten å slå av — det går jo bra med riktig hansker». Hva er riktig?

**Alternativer:**
- Aldri — **avspent, låst, spenningsprøver** før megger; live test er farlig og feil
- OK med PPE klasse 00
- Megger på live er standard for PE-kontinuitet
- Bare L–N trenger avspenning

#### 1. Riktig svar

Aldri — **avspent, låst, spenningsprøver** før megger; live test er farlig og feil

#### 2. Hvorfor riktig svar er riktig

Megger bruker høy testspenning (typisk 500 V DC) og skal kun brukes på avspent, verifisert spenningsløs krets etter FSE-rutine. Live meggering er livsfarlig — testspenning på 230 V AC gir kortslutning, skade på instrument og person, og ugyldige resultater. Hansker erstatter ikke avspenning.

#### 3. Hva konseptet betyr

Isolasjonsmåling krever at kretsen er spenningsløs: slå av, lås, spenningsprøver, deretter megger. PPE beskytter ved uhell — det er ikke tillatelse til å megge live. Megger på live gir meningsløse resultater fordi nettspenning interfererer. Phase 2 skiller «megger finnes» (P1) fra «megger brukes riktig» (P2).

#### 4. Praktisk eksempel fra elektrikerfaget

Kollegaen foreslår live meggering — montøren avviser, slår av kurs, verifiserer med spenningsprøver, låser, deretter megger L–PE og N–PE. Dokumenterer MΩ-verdier i protokoll. Ingen PPE gjør live megger akseptabelt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «OK med PPE klasse 00» og «megger på live er standard» appellerer til «jeg har verneutstyr». PPE er siste forsvar — avspenning er obligatorisk.

#### 6. Hvorfor de andre svarene er feil

- **OK med PPE klasse 00** — PPE klasse 00 beskytter ikke mot live meggering med 500 V testspenning på 230 V AC-anlegg. Avspenning er obligatorisk — hansker er ikke løsning.
- **Megger på live er standard for PE-kontinuitet** — Megger på live er aldri standard for PE-kontinuitet eller isolasjon. Det er farlig og gir ugyldige resultater.
- **Bare L–N trenger avspenning** — Bare L–N trenger ikke avspenning er absurd — all meggering krever avspent krets. Alle ledere skal verifiseres spenningsløse.

#### 7. Huskeregel

Megger = avspent + låst + spenningsprøver. Aldri live. PPE erstatter ikke avspenning.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der kollega vil megge live «med hansker». Kandidaten skal avvise — avspenning obligatorisk.
- **Ord som avslører riktig svar:** «aldri live megger», «avspent låst spenningsprøver», «farlig og feil», «500 V testspenning» er fasitmarkører.
- **Distraktorer som ofte lurer:** PPE og «standard live megger» er klassiske feil. «Bare L–N» er absurd.
- **Slik eliminerer du feil svar:** Steg 1: Megger + live = farlig. Steg 2: Strikk PPE og «standard live». Steg 3: Strikk «bare L–N». Steg 4: Velg aldri — avspenning først.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/kontinuitet-pe` — Kontinuitetsmåling og PE-kontroll
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M20

**Spørsmål:** Etter **stikkbytte** på bad trippes **RCD** når hårføner brukes. **230 V L–N** OK. **PE-kontinuitet stikk–tavle = 0,3 Ω**. **Megger L–PE = 0,8 MΩ** (lav). Hva er mest sannsynlig feil?

**Alternativer:**
- Defekt hårføner alene — ingen installasjonsfeil
- **Feil kobling i stikk** — f.eks. **N og PE byttet** eller PE på feil klemme
- RCD for følsom
- Zs for høy — beregn i jording-modul

#### 1. Riktig svar

**Feil kobling i stikk** — f.eks. **N og PE byttet** eller PE på feil klemme

#### 2. Hvorfor riktig svar er riktig

Etter stikkbytte på bad trippes RCD ved hårføner. L–N OK, PE-kontinuitet 0,3 Ω (OK), men megger L–PE = 0,8 MΩ (lav). Lav L–PE isolasjon etter eget arbeid tyder sterkt på feilkobling i stikk — typisk N og PE byttet eller PE på feil klemme. PE-kontinuitet kan være OK mens isolasjon avslører feil kobling.

#### 3. Hva konseptet betyr

Etter endringsarbeid på stikk skal både kontinuitet og isolasjon verifiseres. Feil kobling gir ofte: normal spenning L–N (apparent OK), OK PE-kontinuitet (PE-leder finnes), men lav L–PE isolasjon og RCD-tripping ved belastning. Hårføner alene som årsak er mindre sannsynlig rett etter montørens stikkarbeid.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren åpner stikk, finner N og PE byttet på klemmene, retter kobling, megger på nytt (>1 MΩ L–PE), tester RCD med hårføner. Dokumenterer i protokoll. Ikke skyld på utstyr uten å sjekke eget arbeid først.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Defekt hårføner alene» velges fordi hårføner er i scenarioet. Timing etter stikkbytte + lav L–PE peker mot installasjonsfeil — ikke tilfeldig utstyr.

#### 6. Hvorfor de andre svarene er feil

- **Defekt hårføner alene — ingen installasjonsfeil** — Defekt hårføner alene er mulig, men rett etter stikkbytte med lav L–PE isolasjon er feilkobling mer sannsynlig. Sjekk eget arbeid først.
- **RCD for følsom** — RCD «for følsom» er sjelden årsak når isolasjon L–PE er 0,8 MΩ — det er faktisk lekkasje/feil, ikke følsomhetsproblem.
- **Zs for høy — beregn i jording-modul** — Zs for høy er jording-modulens dimensjonering — ikke første forklaring på RCD-tripping etter stikkarbeid med lav L–PE.

#### 7. Huskeregel

RCD etter stikkarbeid + lav L–PE → sjekk kobling (N/PE byttet). Kontinuitet alene holder ikke.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: RCD etter stikkbytte, OK PE-kontinuitet, lav L–PE. Kandidaten skal mistenke feilkobling — ikke utstyr alene.
- **Ord som avslører riktig svar:** «etter stikkbytte», «lav L–PE 0,8 MΩ», «N og PE byttet», «feil kobling i stikk» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Defekt hårføner» og «RCD for følsom» er klassiske feil. Zs er feil modul.
- **Slik eliminerer du feil svar:** Steg 1: Etter eget arbeid + lav L–PE → kobling. Steg 2: Strikk hårføner alene og RCD-følsom. Steg 3: Strikk Zs. Steg 4: Velg feilkobling N/PE.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/kontinuitet-pe` — Kontinuitetsmåling og PE-kontroll
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M21

**Spørsmål:** Lærlingen sier: «**PE-kontinuitet 0,2 Ω** og **Zs-måling 1,8 Ω** er det samme — begge måler jord.» Hva er riktig?

**Alternativer:**
- Han har rett — begge er jordingsmotstand
- **Kontinuitet** = uavbrutt PE **punkt-til-punkt** · **Zs** = **total feilsløkke** for utkobling — ulike mål (jording-modul dekker Zs-teori)
- Zs måles med multimeter pip
- Kontinuitet krever megger 500 V

#### 1. Riktig svar

**Kontinuitet** = uavbrutt PE **punkt-til-punkt** · **Zs** = **total feilsløkke** for utkobling — ulike mål (jording-modul dekker Zs-teori)

#### 2. Hvorfor riktig svar er riktig

PE-kontinuitet 0,2 Ω og Zs 1,8 Ω måler ulike ting. Kontinuitet verifiserer uavbrutt PE-leder punkt-til-punkt (stikk–tavle) med lav impedans. Zs er total impedans i feilsløyfen (fase → feil → PE → tilbake til kilde) og avgjør om vern utløser ved jordfeil. Begge er «jordrelatert», men de svarer på forskjellige spørsmål — ikke samme måling.

#### 3. Hva konseptet betyr

Modulgrense i El-Teori: måling-modulen eier kontinuitet som feilsøkingsverktøy; jording-modulen eier Zs-teori og dimensjonering. Kontinuitet kan være OK (0,2 Ω) mens Zs er for høy (1,8 Ω) hvis resten av feilsløyfen er svak. Å blande begrepene gir feil diagnose og feil tiltak ved verifikasjon.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen måler 0,2 Ω PE-kontinuitet og tror jobben er ferdig. Montøren forklarer at Zs også må måles for å bekrefte rask utkobling — to separate målinger, to separate kriterier i protokoll. Kontinuitet med multimeter/pip; Zs med loop impedance meter etter metode.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Han har rett — begge er jordingsmotstand» forveksler PE-kontinuitet med loop impedance. Zs inkluderer hele feilsløyfen — ikke bare PE-leder mellom to punkter.

#### 6. Hvorfor de andre svarene er feil

- **Han har rett — begge er jordingsmotstand** — Kontinuitet og Zs er ikke «det samme». 0,2 Ω punkt-til-punkt PE er ikke 1,8 Ω feilsløkke — ulike måleformål og ulike instrumenter/metoder.
- **Zs måles med multimeter pip** — Zs måles ikke med multimeter pip — det krever loop impedance meter eller beregnet metode. Pip er for kontinuitet.
- **Kontinuitet krever megger 500 V** — Kontinuitet krever ikke megger 500 V — det er isolasjon. Kontinuitet = lavspennings ohmmeter mellom PE-punkter.

#### 7. Huskeregel

Kontinuitet = PE punkt-til-punkt (lav Ω). Zs = total feilsløkke. Ulike mål.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Konseptspørsmål som sammenligner PE-kontinuitet og Zs. Kandidaten skal skille punkt-til-punkt leder vs. total feilsløkke.
- **Ord som avslører riktig svar:** «kontinuitet punkt-til-punkt», «Zs total feilsløkke», «ulike mål», «jording-modul dekker Zs» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Begge er jordingsmotstand» er hovedfellen. «Zs med pip» og «kontinuitet med megger» forveksler instrumenter.
- **Slik eliminerer du feil svar:** Steg 1: 0,2 Ω vs 1,8 Ω → ulike størrelser og formål. Steg 2: Strikk «samme måling». Steg 3: Strikk pip for Zs og megger for kontinuitet. Steg 4: Velg ulike mål.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/kontinuitet-pe` — Kontinuitetsmåling og PE-kontroll
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M22

**Spørsmål:** **RCD 30 mA** utløser når det **regner**. Inne tørt. **Utelys-kurs** mistenkes. Avspent: **L–PE = 0,4 MΩ**, **L–N = 18 MΩ**. Hva er neste steg?

**Alternativer:**
- Reset RCD og observer
- Bytt RCD — den er gammel
- **Feilsøk utelys/boks** — fukt og **L–PE lekkasje**; reparer og **mål på nytt**
- Øk vern til B20

#### 1. Riktig svar

**Feilsøk utelys/boks** — fukt og **L–PE lekkasje**; reparer og **mål på nytt**

#### 2. Hvorfor riktig svar er riktig

RCD utløser ved regn, tørt inne, utelys-kurs mistenkt. Avspent: L–PE = 0,4 MΩ (lav), L–N = 18 MΩ (OK). Lav L–PE med normal L–N peker mot lekkasje fra fase til jord — typisk fukt i utendørs boks, armatur eller kabel. Neste steg er feilsøk utelys, reparasjon og ny isolasjonsmåling — ikke reset uten å finne lekkasje.

#### 3. Hva konseptet betyr

Isolasjonsmåling avgrenser feil: L–PE lav + L–N OK = feil mot jord, ikke kort mellom fase og nøytral. Fukt utendørs gir klassisk sesong-/væravhengig RCD-utløsning. Reset uten utbedring gir gjentatt tripping og uadressert sikkerhetsrisiko.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren inspiserer utelys-armatur og boks, finner fukt/inngress, tørker og utbedrer tetning. Megger på nytt til L–PE ≥ krav (typisk ≥1 MΩ). Reset RCD og observer over flere regndager. Dokumenter i feilsøkingsrapport.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Reset RCD og observer» velges som enkel løsning. Regn + lav L–PE krever fysisk feilsøk — reset maskerer lekkasje.

#### 6. Hvorfor de andre svarene er feil

- **Reset RCD og observer** — Reset uten å finne og utbedre lekkasje gir gjentatt tripping og etterlater jordfeil uadressert.
- **Bytt RCD — den er gammel** — Bytte RCD uten å finne fukt/lekkasje løser ikke isolasjonssvikten — ny RCD vil også trippe.
- **Øk vern til B20** — Øke vern til B20 løser ikke jordfeil/isolasjonssvikt — feil vern-type og feil tiltak for RCD-problem.

#### 7. Huskeregel

Regn + lav L–PE + OK L–N → feilsøk utendørs fukt/lekkasje. Reparer, megger på nytt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: RCD ved regn, utelys mistenkt, lav L–PE. Kandidaten skal velge feilsøk utendørs — ikke reset eller RCD-byttet.
- **Ord som avslører riktig svar:** «L–PE 0,4 MΩ», «L–N 18 MΩ OK», «fukt utelys», «reparer og mål på nytt» er fasitmarkører.
- **Distraktorer som ofte lurer:** Reset og RCD-byttet er klassiske feil. Vernoppgradering er irrelevant for jordfeil.
- **Slik eliminerer du feil svar:** Steg 1: Lav L–PE + regn → lekkasje mot jord. Steg 2: L–N OK → avgrenset til L–PE. Steg 3: Strikk reset og RCD-byttet. Steg 4: Velg feilsøk utelys.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/isolasjon-feilsoking` — Isolasjonsmåling og feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M23

**Spørsmål:** Stuekurs etter ny installasjon. Eier krever: «**Megge med TV og ruteren tilkoblet** — dere er ferdige på fem minutter.» Første test med alt på: **L–PE = 0,35 MΩ** (minimum oppgitt **≥ 1 MΩ**). **Avspent**, elektronikk **frakoblet**: **L–PE = 22 MΩ**. Hva er riktig konklusjon?

**Alternativer:**
- Kursen har **permanent jordfeil** — ikke idriftsett
- Multimeter Ω gir samme svar — megger er unødvendig
- **Tilkoblet elektronikk ga falskt lav MΩ** — frakoble før megger; **OK etter riktig prosedyre**
- 0,35 MΩ er akseptabelt i bolig når elektronikk står på

#### 1. Riktig svar

Tilkoblet elektronikk ga falskt lav MΩ — frakoble før megger; OK etter riktig prosedyre

#### 2. Hvorfor riktig svar er riktig

Første måling med TV og ruter tilkoblet ga 0,35 MΩ — under oppgitt minimum 1 MΩ. Etter avspenning og frakobling av elektronikk: 22 MΩ, godt over kravet. Tilkoblet elektronikk kan gi villedende lav isolasjon pga. parallellbaner i utstyr — ikke permanent jordfeil i installasjonen. Riktig konklusjon: frakoble elektronikk før megger; kursen er OK etter riktig prosedyre.

#### 3. Hva konseptet betyr

Isolasjonsmåling krever at kursen er avspent og fri for komponenter som kan gi feilavlesning eller ta skade. Phase 2 tester tolking av motstridende måleresultater — ikke bare regelen «frakoble elektronikk» som isolert prosedyresteg. Sammenligning før/etter frakobling er diagnostisk verktøy.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier presser på tidsbesparelse. Montøren forklarer at 0,35 MΩ med elektronikk tilkoblet er upålitelig, frakobler TV og ruter, megger på nytt og får 22 MΩ. Protokoll signeres — eier informeres om at «rask megger med alt på» gir feil konklusjon og kan ødelegge utstyr.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Permanent jordfeil — ikke idriftsett» velges fordi 0,35 MΩ er under minimum — uten å vurdere at elektronikk kan gi falskt lav verdi. Eksamen tester tolking, ikke bare grenseverdi.

#### 6. Hvorfor de andre svarene er feil

- **Kursen har permanent jordfeil — ikke idriftsett** — 22 MΩ etter frakobling viser at installasjonen oppfyller krav — 0,35 MΩ med elektronikk på var villedende, ikke permanent jordfeil.
- **Multimeter Ω gir samme svar — megger er unødvendig** — Multimeter Ω gir ikke samme resultat som megger med høy testspenning — det avslører ikke samme isolasjonssvikt og er ikke erstatning.
- **0,35 MΩ er akseptabelt i bolig når elektronikk står on** — 0,35 MΩ under oppgitt 1 MΩ minimum er aldri akseptabelt — uansett elektronikk. Riktig prosedyre er frakoble og måle på nytt.

#### 7. Huskeregel

Lav MΩ med elektronikk på → mål på nytt avspent uten elektronikk før konklusjon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** To måleresultater: 0,35 MΩ med elektronikk, 22 MΩ uten. Kandidaten skal tolke falskt lav verdi — ikke permanent feil.
- **Ord som avslører riktig svar:** «falskt lav MΩ», «elektronikk frakoblet», «22 MΩ OK», «frakoble før megger», «tolking» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Permanent jordfeil» ved første lav verdi uten å se andre måling. «Akseptabelt med elektronikk på» under oppgitt minimum.
- **Slik eliminerer du feil svar:** Steg 1: To målinger — sammenlign kontekst. Steg 2: 22 MΩ uten elektronikk → OK. Steg 3: Strikk permanent jordfeil. Steg 4: Velg falskt lav med elektronikk på.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/isolasjon-feilsoking` — Isolasjonsmåling og feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M24

**Spørsmål:** Sluttkontroll: montøren har målt **L–N = 8 MΩ** og skriver «isolasjon OK». Inspektør avviser. Hva mangler mest sannsynlig?

**Alternativer:**
- Han skulle brukt spenning L–N live
- **L–PE og N–PE** — alle kombinasjoner skal måles ved verifikasjon/feilsøking
- 8 MΩ er for høyt
- Kun Zs gjenstår

#### 1. Riktig svar

**L–PE og N–PE** — alle kombinasjoner skal måles ved verifikasjon/feilsøking

#### 2. Hvorfor riktig svar er riktig

Sluttkontroll med kun L–N = 8 MΩ gir ufullstendig bilde. Feil kan sitte i L–PE eller N–PE uten at L–N avslører det. Verifikasjon og feilsøking krever alle relevante kombinasjoner: L–N, L–PE og N–PE — dokumentert i protokoll. Inspektør avviser korrekt fordi måleprogrammet er ufullstendig.

#### 3. Hva konseptet betyr

Isolasjonsmåling er systematisk: hver lederkombinasjon testes mot jord og hverandre. L–N OK alene utelukker ikke L–PE lekkasje (jordfeil) eller N–PE feil. NEK 400-6 og FEL § 12 forutsetter full serie ved verifikasjon.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren supplerer med L–PE og N–PE. Finner kanskje L–PE = 0,5 MΩ som forklarer RCD-problemer — noe L–N alene ikke viste. Full protokoll signeres først når alle kombinasjoner er OK.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «8 MΩ er for høyt» forveksler verdi med ufullstendighet. 8 MΩ kan være OK for L–N — problemet er manglende L–PE og N–PE.

#### 6. Hvorfor de andre svarene er feil

- **Han skulle brukt spenning L–N live** — Spenning L–N live er ikke isolasjonsverifikasjon — det er feil metode og farlig som erstatning for megger på avspent kurs.
- **8 MΩ er for høyt** — 8 MΩ L–N er ikke «for høyt» — det er typisk god isolasjon. Inspektøren avviser pga. ufullstendig måleprogram, ikke for høy verdi.
- **Kun Zs gjenstår** — Zs kan gjenstå som eget steg, men det umiddelbare mangler er L–PE og N–PE — ikke Zs som erstatning for full isolasjonsserie.

#### 7. Huskeregel

Isolasjon: mål L–N + L–PE + N–PE. L–N alene = ufullstendig protokoll.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: montør har kun L–N i protokoll, inspektør avviser. Kandidaten skal identifisere manglende L–PE og N–PE.
- **Ord som avslører riktig svar:** «L–PE og N–PE mangler», «alle kombinasjoner», «ufullstendig protokoll», «verifikasjon» er fasitmarkører.
- **Distraktorer som ofte lurer:** «8 MΩ for høyt» misforstår avvisningen. Spenning live og «kun Zs» er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Kun L–N målt → ufullstendig. Steg 2: Strikk «for høyt» og spenning live. Steg 3: Strikk Zs som erstatning. Steg 4: Velg manglende L–PE og N–PE.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/isolasjon-feilsoking` — Isolasjonsmåling og feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M25

**Spørsmål:** Ny garasjekurs: **L–PE = 0,3 MΩ** (minimumskrav oppgitt **≥ 1 MΩ**). Eier vil ha strøm «til helgen». Hva er riktig?

**Alternativer:**
- Idriftsett — 0,3 MΩ er nok for garasje
- Bytt RCD — da holder det
- Legg til extra PE — da slipper du megger
- **Ikke idriftsett** — **reparer, tørk, megger på nytt** til krav oppfylt

#### 1. Riktig svar

**Ikke idriftsett** — **reparer, tørk, megger på nytt** til krav oppfylt

#### 2. Hvorfor riktig svar er riktig

L–PE = 0,3 MΩ er under minimumskrav ≥ 1 MΩ. Under minimum betyr feil — fukt, skade, klemme eller degradering. Eier kan ikke få strøm «til helgen» uten forsvarlig anlegg. Riktig: reparer, tørk, megger på nytt til krav oppfylt — deretter idriftsettelse med dokumentasjon.

#### 3. Hva konseptet betyr

FEL § 12 krever at anlegg er forsvarlig og verifisert. Isolasjonskrav er absolutte minimumsgrenser — «nær nok» er ikke akseptabelt. Garasje med fukt/kondens kan gi midlertidig lav isolasjon som krever utbedring, ikke unntak.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren finner fukt i boks, tørker og varmer, utbedrer tetning, megger på nytt til f.eks. 5 MΩ L–PE. Først da idriftsetter han og signerer protokoll. Eier informeres om forsinkelse — sikkerhet går foran deadline.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Idriftsett — 0,3 MΩ er nok for garasje» appellerer til kundepress og «garasje er mindre kritisk». Krav gjelder uansett romtype.

#### 6. Hvorfor de andre svarene er feil

- **Idriftsett — 0,3 MΩ er nok for garasje** — 0,3 MΩ under 1 MΩ minimum er aldri «nok» — verken for garasje eller bolig. Idriftsettelse er ulovlig/uforsvarlig.
- **Bytt RCD — da holder det** — Bytte RCD løser ikke lav isolasjon — lekkasje forblir og RCD vil trippe eller verre: feil forblir uadressert.
- **Legg til extra PE — da slipper du megger** — Extra PE uten å utbedre isolasjonssvikt løser ikke 0,3 MΩ — og «slippe megger» er brudd på verifikasjon.

#### 7. Huskeregel

Isolasjon under minimum → ikke idriftsett. Reparer, megger på nytt til krav oppfylt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: 0,3 MΩ vs ≥1 MΩ krav, eier vil ha strøm raskt. Kandidaten skal velge utbedring før idriftsettelse.
- **Ord som avslører riktig svar:** «under minimum», «ikke idriftsett», «reparer tørk megger på nytt», «FEL § 12 forsvarlig» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Nok for garasje» og RCD-byttet er klassiske feil under kundepress.
- **Slik eliminerer du feil svar:** Steg 1: 0,3 < 1 MΩ → feil. Steg 2: Strikk idriftsett og RCD-byttet. Steg 3: Strikk extra PE uten megger. Steg 4: Velg reparer og mål på nytt.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/isolasjon-feilsoking` — Isolasjonsmåling og feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M26

**Spørsmål:** **RCD trippes** på stuekurs. Ved **tavle** med **alle stikk frakoblet**: **L–PE = 25 MΩ** OK. Koble til **lampe A** — tripping. **Lampe B** — OK. Hva peker dette mot?

**Alternativer:**
- Feil i **fast installasjon** i vegg
- Defekt **RCD** — bytt
- **Defekt utstyr (lampe A)** eller tilkobling — eliminasjon lokaliserte feilen
- Zs for høy i hele boligen

#### 1. Riktig svar

**Defekt utstyr (lampe A)** eller tilkobling — eliminasjon lokaliserte feilen

#### 2. Hvorfor riktig svar er riktig

RCD trippes på stuekurs. Ved tavle med alle stikk frakoblet: L–PE = 25 MΩ OK. Koble til lampe A → tripping. Lampe B → OK. Eliminasjon lokaliserte feilen til lampe A (eller dens tilkobling) — ikke fast installasjon i vegg eller defekt RCD.

#### 3. Hva konseptet betyr

Systematisk eliminasjon halverer problemrommet. God isolasjon ved tavle uten last utelukker fast installasjon som primær årsak. Feil ved én spesifikk last peker mot utstyr eller stikk den er koblet til. Dette er kjernemetode i L5 feilsøking.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler fra lampe A, inspiserer ledning og stikk, finner kanskje skade i lampeledning eller feil i stikk A er koblet til. Utbedrer eller kasserer lampe A. Reset RCD, test med lampe B og andre laster. Dokumenterer eliminasjonslogg.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Feil i fast installasjon i vegg» ignorerer eliminasjonsresultatet. 25 MΩ ved tavle + feil kun med lampe A peker mot utstyr — ikke kabel i vegg.

#### 6. Hvorfor de andre svarene er feil

- **Feil i fast installasjon i vegg** — Fast installasjon i vegg er usannsynlig når isolasjon ved tavle er OK og kun én last gir tripping.
- **Defekt RCD — bytt** — bytt** — Defekt RCD er usannsynlig når én lampe konsekvent gir tripping og annen lampe ikke — RCD reagerer korrekt på feil.
- **Zs for høy i hele boligen** — Zs for høy i hele boligen forklarer ikke selektiv tripping med lampe A alene — eliminasjon peker mot lokal utstyr/feil.

#### 7. Huskeregel

Eliminasjon: OK ved tavle + feil med én last → defekt utstyr/tilkobling.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: RCD, OK isolasjon ved tavle, tripping kun med lampe A. Kandidaten skal velge defekt utstyr via eliminasjon.
- **Ord som avslører riktig svar:** «eliminasjon», «lampe A tripping lampe B OK», «25 MΩ ved tavle», «defekt utstyr» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Fast installasjon i vegg» og «defekt RCD» ignorerer eliminasjonsdata.
- **Slik eliminerer du feil svar:** Steg 1: OK ved tavle uten last → installasjon sannsynligvis OK. Steg 2: Kun lampe A → utstyr. Steg 3: Strikk vegg og RCD. Steg 4: Velg defekt utstyr/tilkobling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/isolasjon-feilsoking` — Isolasjonsmåling og feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M27

**Spørsmål:** Kunde: «**RCD trippes bare om vinteren** når det er kaldt i garasje.» Inne i garasje: **L–PE varierer 0,6–1,2 MΩ** avhengig av temperatur. Hva er sannsynlig?

**Alternativer:**
- RCD er for følsom — bytt til 300 mA
- **Fukt/kondens** påvirker isolasjon — feilsøk varme/kabel/boks, ikke bare reset
- Høy MΩ betyr jordfeil
- Vern B16 er for lite

#### 1. Riktig svar

**Fukt/kondens** påvirker isolasjon — feilsøk varme/kabel/boks, ikke bare reset

#### 2. Hvorfor riktig svar er riktig

RCD trippes bare om vinteren i kald garasje. L–PE varierer 0,6–1,2 MΩ med temperatur tyder på fukt/kondens som påvirker isolasjon — ikke følsom RCD eller «høy MΩ = jordfeil». Intermittent sesongfeil krever feilsøk av varme/kabel/boks — ikke blind reset eller RCD-byttet.

#### 3. Hva konseptet betyr

Isolasjon er temperatur- og fuktavhengig. Kondens på kald kabel/boks i uisolert garasje gir midlertidig lav L–PE som trigger RCD. Variasjon 0,6–1,2 MΩ er rødt flagg — ikke «OK fordi noen ganger over 1 MΩ». Feilsøk fysisk tilstand, forbedre tetning/varme.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren inspiserer garasje-boks og kabelinngang, finner kondens, installerer varme/kappe eller flytter boks, tørker og megger ved kald temperatur til stabil OK. Dokumenterer sesongtest. Ikke bytt til 300 mA RCD for å «løse» problemet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «RCD for følsom — bytt til 300 mA» maskerer isolasjonssvikt og svekker personbeskyttelse drastisk.

#### 6. Hvorfor de andre svarene er feil

- **RCD er for følsom — bytt til 300 mA** — 300 mA RCD reduserer personbeskyttelse — løser ikke fukt/kondens og er feil tiltak for intermittent jordfeil i garasje.
- **Høy MΩ betyr jordfeil** — Høy MΩ betyr god isolasjon — ikke jordfeil. Variasjon ned til 0,6 MΩ om vinteren er problemet, ikke «høy MΩ».
- **Vern B16 er for lite** — B16 for lite er irrelevant for RCD-tripping pga. isolasjon — dette er jordfeil/lekkasje, ikke overlast.

#### 7. Huskeregel

Sesong-RCD + variabel L–PE → fukt/kondens. Feilsøk fysisk — ikke bytt RCD blindt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: vinter-RCD i garasje, L–PE varierer med temperatur. Kandidaten skal velge fukt/kondens-feilsøk.
- **Ord som avslører riktig svar:** «vinteren kald garasje», «L–PE varierer 0,6–1,2 MΩ», «fukt/kondens», «intermittent» er fasitmarkører.
- **Distraktorer som ofte lurer:** «RCD for følsom 300 mA» er hovedfellen. «Høy MΩ = jordfeil» og B16 er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Sesong + variabel isolasjon → fukt. Steg 2: Strikk RCD 300 mA og B16. Steg 3: Strikk «høy MΩ = jordfeil». Steg 4: Velg fukt/kondens-feilsøk.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/isolasjon-feilsoking` — Isolasjonsmåling og feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M28

**Spørsmål:** Multimeter i **Ω** viser **2 MΩ** mellom L og PE på **avspent** kurs. Kollegaen sier «2 MΩ er bra — ingen megger nødvendig». Inspektør krever megger. Hvem har rett?

**Alternativer:**
- Kollegaen — multimeter er nok
- Begge — samme måling
- Ingen — kun visuell inspeksjon gjelder
- **Inspektør** — **megger** med **høy testspenning** avslører **svak isolasjon** multimeter ikke ser

#### 1. Riktig svar

**Inspektør** — **megger** med **høy testspenning** avslører **svak isolasjon** multimeter ikke ser

#### 2. Hvorfor riktig svar er riktig

Multimeter i Ω viser 2 MΩ mellom L og PE på avspent kurs — kollegaen sier «bra, ingen megger nødvendig». Inspektør krever megger med rette: megger 500 V DC avslører svak isolasjon som lavspennings ohmmeter ikke ser. Verifikasjon og feilsøking krever riktig instrument — ikke «good enough» multimeter.

#### 3. Hva konseptet betyr

Testspenning bestemmer følsomhet. Multimeter Ω bruker typisk noen volt — tåler ikke avdekke fuktighet, kondens eller marginal isolasjon. Megger 500 V er standard for isolasjonsverifikasjon. 2 MΩ på multimeter kan skjule 0,5 MΩ på megger — under krav.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren henter megger, megger L–PE og finner kanskje 0,4 MΩ — under krav. Utbedrer, megger på nytt til OK. Inspektør godkjenner megger-resultat — ikke multimeter 2 MΩ alene.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Multimeter er nok» sparer tid men gir falsk trygghet. Eksamen tester instrumentvalg — megger vs. multimeter for isolasjon.

#### 6. Hvorfor de andre svarene er feil

- **Kollegaen — multimeter er nok** — Multimeter lav testspenning er ikke tilstrekkelig for verifikasjons-isolasjon — megger kreves.
- **Begge — samme måling** — De er ikke «samme måling» — testspenning og følsomhet er fundamentalt forskjellige.
- **Ingen — kun visuell inspeksjon gjelder** — Kun visuell inspeksjon erstatter ikke isolasjonsmåling — absurd distraktor.

#### 7. Huskeregel

Isolasjonsverifikasjon → megger 500 V. Multimeter Ω avslører ikke svak isolasjon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: multimeter 2 MΩ vs. inspektør krever megger. Kandidaten skal støtte inspektør — riktig instrument for isolasjon.
- **Ord som avslører riktig svar:** «megger høy testspenning», «multimeter lav spenning», «svak isolasjon multimeter ikke ser», «verifikasjon» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Multimeter nok» og «samme måling» er klassiske feil.
- **Slik eliminerer du feil svar:** Steg 1: Verifikasjon isolasjon → megger. Steg 2: Strikk multimeter alene og «samme måling». Steg 3: Strikk visuell alene. Steg 4: Velg inspektør har rett.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/isolasjon-feilsoking` — Isolasjonsmåling og feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M29

**Spørsmål:** **Hele kontorfløy** mister strøm kl. 08:00. **Kantine** (egen kurs) har strøm. **Felles RCD/hoved** for kontor står ut. Hvor starter du?

**Alternativer:**
- Feilsøk **enkelt kontorrom** tilfeldig
- Mål **Zs** på hvert kontor
- Bytt alle gruppevern
- **Tavle + enlinjeskjema** — avgrense **felles nivå** vs. lokal kurs; deretter **hypotese → måling**

#### 1. Riktig svar

**Tavle + enlinjeskjema** — avgrense **felles nivå** vs. lokal kurs; deretter **hypotese → måling**

#### 2. Hvorfor riktig svar er riktig

Hele kontorfløy mister strøm, kantine (egen kurs) har strøm, felles RCD/hoved for kontor står ut. Symptomet sitter på felles nivå — ikke enkelt kontorrom. Feilsøking starter ved tavle og enlinjeskjema for å avgrense hierarki: hva deles, hva er separat. Deretter hypotese → måling systematisk.

#### 3. Hva konseptet betyr

Systematisk feilsøking følger anleggets struktur. Kantine OK + kontorfløy ute tyder på felles beskyttelse/forsyning for kontor — ikke tilfeldig rom. Enlinjeskjema viser kurs hierarki. Feilsøk der symptommet oppstår i hierarkiet — deretter nedover.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren åpner hovedtavle, leser enlinjeskjema, ser at kontorfløy går via felles RCD som står ut. Kantine har egen kurs før RCD. Han feilsøker kurser bak utløst RCD med eliminasjon — ikke tilfeldig rom eller Zs på hvert kontor som første steg.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Feilsøk enkelt kontorrom tilfeldig» ignorerer hierarki. Symptom på felles nivå krever tavle-start — ikke rom-lotteri.

#### 6. Hvorfor de andre svarene er feil

- **Feilsøk enkelt kontorrom tilfeldig** — Tilfeldig enkeltrom ignorerer at hele fløy er ute og kantine OK — feil nivå i hierarkiet.
- **Mål Zs på hvert kontor** — Zs på hvert kontor er jording-modul dimensjonering — ikke første steg ved felles RCD ut.
- **Bytt alle gruppevern** — Bytte alle gruppevern uten diagnose er symptombehandling og dyrt — finn årsak først.

#### 7. Huskeregel

Symptom på felles nivå → start tavle + enlinjeskjema. Hypotese → måling.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: hele fløy ute, annen kurs OK, felles RCD ut. Kandidaten skal velge tavle/hierarki-start.
- **Ord som avslører riktig svar:** «tavle + enlinjeskjema», «felles nivå vs lokal kurs», «hypotese → måling», «kantine egen kurs OK» er fasitmarkører.
- **Distraktorer som ofte lurer:** Tilfeldig rom, Zs på hvert kontor, og vernbytte er klassiske feil.
- **Slik eliminerer du feil svar:** Steg 1: Hele fløy + felles RCD → felles nivå. Steg 2: Kantine OK → avgrenset. Steg 3: Strikk tilfeldig rom og Zs. Steg 4: Velg tavle + skjema.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/systematisk-feilsoking` — Systematisk feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M30

**Spørsmål:** **RCD 30 mA** utløser ved vaskemaskin. Montørens **første handling**?

**Alternativer:**
- Bytt RCD
- Reset og «se om det holder»
- Skru opp vern
- **Eliminer utstyr** + **megger L–PE** / **PE-kontinuitet** — bekreft jordfeil/isolasjon før komponentbytte

#### 1. Riktig svar

**Eliminer utstyr** + **megger L–PE** / **PE-kontinuitet** — bekreft jordfeil/isolasjon før komponentbytte

#### 2. Hvorfor riktig svar er riktig

RCD 30 mA utløser ved vaskemaskin. Første handling: eliminer utstyr (frakoble vaskemaskin, test andre laster) og megger L–PE / PE-kontinuitet — bekreft jordfeil/isolasjon før komponentbytte. Bytte RCD, reset eller skru opp vern er symptombehandling uten diagnose.

#### 3. Hva konseptet betyr

L5-tabell for RCD-utløsning: megger/PE og eliminasjon først — ikke reset eller bytte RCD. Symptom ≠ defekt RCD. Vaskemaskin kan ha lekkasje, eller installasjon kan ha feil — måling avgjør.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren frakobler vaskemaskin. RCD holder → vaskemaskin mistenkt. Megger vaskemaskin og kurs L–PE. Finner lekkasje i maskin eller feil i stikk. Utbedrer, reset, funksjonstest. RCD byttes kun hvis måling bekrefter defekt RCD etter eliminering.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt RCD» og «reset og se om det holder» er hurtigløsninger som maskerer jordfeil.

#### 6. Hvorfor de andre svarene er feil

- **Bytt RCD** — Bytte RCD uten feilsøk løser ikke lekkasje i vaskemaskin eller installasjon — ny RCD vil også trippe.
- **Reset og «se om det holder»** — Reset uten feilsøk er farlig — gjentatt tripping og uadressert jordfeil.
- **Skru opp vern** — Skru opp vern løser ikke RCD-problem — feil vern-type og farlig tiltak.

#### 7. Huskeregel

RCD utløser → eliminer utstyr + megger L–PE + PE-kontinuitet. Ikke bytt RCD først.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: RCD ved vaskemaskin, spør om første handling. Kandidaten skal velge eliminasjon + isolasjon/PE — ikke reset eller RCD-byttet.
- **Ord som avslører riktig svar:** «eliminer utstyr», «megger L–PE», «PE-kontinuitet», «før komponentbytte», «symptom ≠ defekt RCD» er fasitmarkører.
- **Distraktorer som ofte lurer:** RCD-byttet, reset, og vernoppgradering er klassiske feil.
- **Slik eliminerer du feil svar:** Steg 1: RCD trippet → finn årsak. Steg 2: Strikk bytt RCD og reset. Steg 3: Strikk skru opp vern. Steg 4: Velg eliminasjon + megger/PE.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/systematisk-feilsoking` — Systematisk feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M31

**Spørsmål:** **B16** løser **etter 20–30 minutter** med ovn og varmeovn på samme kurs. Umiddelbar utløsning **skjer ikke**. Første **målevalg**?

**Alternativer:**
- Megger L–PE
- **Strømtang på L** — bekreft **vedvarende høy I** nær/over **In** (overlast)
- Zs-beregning
- Bytt til B25 umiddelbart

#### 1. Riktig svar

**Strømtang på L** — bekreft **vedvarende høy I** nær/over **In** (overlast)

#### 2. Hvorfor riktig svar er riktig

B16 løser etter 20–30 minutter med ovn og varmeovn — ikke umiddelbart. Dette tyder på termisk overlast: vedvarende Ib nær eller over In over tid. Første målevalg: strømtang på L for å bekrefte vedvarende høy strøm. Megger L–PE og Zs er feil første steg for termisk mønster.

#### 3. Hva konseptet betyr

Tidsprofil skiller feiltyper: umiddelbart = kort/jordfeil; etter 20–30 min = termisk overlast. Strømmåling dokumenterer faktisk Ib vs. In. To ovner på B16 kan gi 13–16 A+ vedvarende — termisk akkumulering utløser vern.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren klemmer tang på L med begge ovner på, leser f.eks. 15,5 A over 20 min, dokumenterer. Anbefaler fordeling av last eller oppgradering. Megger er irrelevant når mønsteret er termisk overlast.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Megger L–PE» velges fordi «feilsøk = megger». Termisk utløsning etter tid krever strømmåling — ikke isolasjon som første steg.

#### 6. Hvorfor de andre svarene er feil

- **Megger L–PE** — Megger L–PE er for jordfeil/isolasjon — ikke termisk overlast etter 20–30 min med kjente varmelaster.
- **Zs-beregning** — Zs-beregning er jording-modul — ikke første målevalg for termisk vernutløsning.
- **Bytt til B25 umiddelbart** — Bytt til B25 uten å måle og bekrefte overlast er symptombehandling — må Ib først.

#### 7. Huskeregel

Vern løser etter tid → termisk overlast. Første måling: strømtang Ib vs. In.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: B16 etter 20–30 min med ovner, ikke umiddelbart. Kandidaten skal velge strømtang som første måling.
- **Ord som avslører riktig svar:** «20–30 minutter», «termisk overlast», «strømtang på L», «vedvarende høy I nær In» er fasitmarkører.
- **Distraktorer som ofte lurer:** Megger, Zs, og B25 er feil for termisk tidsmønster.
- **Slik eliminerer du feil svar:** Steg 1: Etter tid + ovner → termisk. Steg 2: Strikk megger og Zs. Steg 3: Strikk B25 uten måling. Steg 4: Velg strømtang.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/systematisk-feilsoking` — Systematisk feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M32

**Spørsmål:** Du har reparert **løs PE-klemme** etter «prikk»-meldings. Hva krever **FEL § 12** før overskjøt til eier?

**Alternativer:**
- Kun «fikset» på SMS
- **Relevante målinger på nytt** (kontinuitet, ev. isolasjon) + **funksjonstest** — dokumentert
- RCD testknapp alene
- Ingen kontroll ved reparasjon

#### 1. Riktig svar

**Relevante målinger på nytt** (kontinuitet, ev. isolasjon) + **funksjonstest** — dokumentert

#### 2. Hvorfor riktig svar er riktig

Etter reparert løs PE-klemme krever FEL § 12 relevante målinger på nytt — kontinuitet, eventuelt isolasjon — pluss funksjonstest, dokumentert. «Fikset» på SMS eller RCD testknapp alene oppfyller ikke verifikasjon etter reparasjon. Måling bekrefter at tiltaket løste problemet.

#### 3. Hva konseptet betyr

Reparasjon uten re-verifikasjon er uprofesjonelt og ulovlig. FEL krever at endringer og reparasjoner verifiseres. PE-klemme utbedret → mål PE-kontinuitet på nytt (skal være << 1 Ω), test at «prikk» er borte, dokumenter i rapport.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren strammer PE-klemme, måler 0,12 Ω stikk–tavle, tester berøring med spenningssatt kurs (forsvarlig metode) eller isolasjon, signerer protokoll. Eier får dokumentert rapport — ikke SMS.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «RCD testknapp alene» og «ingen kontroll ved reparasjon» undervurderer FEL § 12. Testknapp sjekker RCD — ikke PE-kontinuitet etter reparasjon.

#### 6. Hvorfor de andre svarene er feil

- **Kun «fikset» på SMS** — SMS «fikset» uten måledokumentasjon oppfyller ikke FEL § 12 verifikasjonskrav.
- **RCD testknapp alene** — RCD testknapp verifiserer RCD-funksjon — ikke PE-kontinuitet etter reparert klemme.
- **Ingen kontroll ved reparasjon** — Ingen kontroll ved reparasjon er direkte brudd på FEL — alltid re-mål etter utbedring.

#### 7. Huskeregel

Etter reparasjon: mål på nytt (kontinuitet/isolasjon) + funksjonstest + dokumenter.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: PE-klemme reparert etter «prikk». Kandidaten skal velge re-måling dokumentert — ikke SMS eller testknapp alene.
- **Ord som avslører riktig svar:** «FEL § 12», «målinger på nytt», «kontinuitet ev. isolasjon», «funksjonstest dokumentert» er fasitmarkører.
- **Distraktorer som ofte lurer:** SMS, RCD testknapp alene, og «ingen kontroll» er klassiske feil.
- **Slik eliminerer du feil svar:** Steg 1: Reparasjon → re-verifiser. Steg 2: Strikk SMS og testknapp alene. Steg 3: Strikk «ingen kontroll». Steg 4: Velg mål på nytt + dokumenter.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/systematisk-feilsoking` — Systematisk feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M33

**Spørsmål:** **RCD** i tavle med **8 kurser** tripper. Du kobler fra **4 kurser** — RCD holder. Koble fra **2 til** av de gjenværende — tripper igjen. Hva har du gjort?

**Alternativer:**
- Tilfeldig prøving uten metode
- **Halvering/eliminasjon** — innsnevret feil til **2 aktive kurser**
- Ødelagt RCD ved testing
- Full Zs-kontroll nødvendig først

#### 1. Riktig svar

**Halvering/eliminasjon** — innsnevret feil til **2 aktive kurser**

#### 2. Hvorfor riktig svar er riktig

RCD med 8 kurser tripper. Frakoble 4 kurser → RCD holder. Frakoble 2 til av de gjenværende → tripper igjen. Dette er halvering/eliminasjon — problemrommet innsnevret til 2 aktive kurser blant de 4 som var tilkoblet. Systematisk metode — ikke tilfeldig prøving.

#### 3. Hva konseptet betyr

Eliminasjon (halvering) er kjernemetode i L5: del problemsettet, observer, halver igjen til én kurs gjenstår. 8 → 4 OK → 4 mistenkt → 2 av → 2 aktive kurser igjen som bærer feil. Effektiv og dokumenterbar feilsøking.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dokumenterer hvilke 4 kurser som var frakoblet første gang, hvilke 2 som ble frakoblet andre gang. Feilsøker de 2 gjenværende aktive med megger og inspeksjon til feil lokaliseres på én kurs.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Tilfeldig prøving uten metode» undervurderer den systematiske halveringen som faktisk ble utført.

#### 6. Hvorfor de andre svarene er feil

- **Tilfeldig prøving uten metode** — Frakobling i halveringsmønster med observasjon av RCD-status er definert eliminasjon — ikke tilfeldig.
- **Ødelagt RCD ved testing** — RCD tåler normal eliminasjon — testing ødelegger ikke vern med mindre det er defekt (usannsynlig når mønster er konsistent).
- **Full Zs-kontroll nødvendig først** — Full Zs-kontroll før eliminasjon er unødvendig tidsbruk — eliminasjon lokaliserer kurs først.

#### 7. Huskeregel

RCD + flere kurser → halver/eliminer til én kurs. Dokumenter hvert steg.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: RCD, 8 kurser, halveringsmønster beskrevet. Kandidaten skal gjenkjenne eliminasjon — innsnevret til 2 kurser.
- **Ord som avslører riktig svar:** «halvering/eliminasjon», «4 frakoblet holder», «2 til av tripper», «innsnevret til 2 kurser» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Tilfeldig prøving» og «ødelagt RCD» undervurderer metoden.
- **Slik eliminerer du feil svar:** Steg 1: Systematisk frakobling + observasjon = eliminasjon. Steg 2: Strikk «tilfeldig». Steg 3: Strikk Zs først. Steg 4: Velg halvering til 2 kurser.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/systematisk-feilsoking` — Systematisk feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M34

**Spørsmål:** **B16** står **ut** på soveromskurs. Eier: «**ingen strøm.**» **230 V L–N** ved tavle på kurs (kabel OK). **Ingen last** tilkoblet. Vern **løser umiddelbart** ved innkobling. Første **målevalg**?

**Alternativer:**
- Strømtang på L — finn **overlast** (typisk ved tripping **etter tid**)
- Bytt B16 — vernet er defekt
- Reset og «se om det holder» — symptom er «løst»
- **Megger L–PE / PE-kontinuitet** — umiddelbar utløsning **uten last** tyder **kort/jordfeil**, ikke overlast

#### 1. Riktig svar

Megger L–PE / PE-kontinuitet — umiddelbar utløsning uten last tyder kort/jordfeil, ikke overlast

#### 2. Hvorfor riktig svar er riktig

Utløst B16 er observasjon (symptom) — ikke diagnose. 230 V L–N ved tavle bekrefter forsyning til kurs; ingen last tilkoblet; vern løser umiddelbart ved innkobling. Dette mønsteret tyder på hard feil (kortslutning, jordfeil, isolasjonssvikt) — ikke overlast som typisk gir termisk utløsning etter tid med last. Første målevalg: megger L–PE og PE-kontinuitet — ikke strømtang for overlast eller blindt vernbytte.

#### 3. Hva konseptet betyr

Systematisk feilsøking kobler symptom til målevalg. Umiddelbar utløsning uten last skiller seg fra M31 (tripping etter 20–30 min med ovn). Symptom ≠ årsak — men på eksamen testes det via konkret målehandling, ikke bare meta-definisjon. L5-tabell: hard feil → isolasjon/PE, ikke tang.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bekrefter 230 V ved tavle og at kabel er OK. Ingen last på soveromskurs. Ved innkobling løser B16 umiddelbart. Han velger avspenning, megger L–PE og PE-kontinuitet — finner kanskje 0,2 MΩ L–PE eller brudd i PE. Strømtang ville vært feil første steg uten tilkoblet last som gir overlast.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Strømtang på L — finn overlast» velges fordi tripping «føles» som overlast — men umiddelbar utløsning uten last peker mot kort/jordfeil, ikke termisk overlast.

#### 6. Hvorfor de andre svarene er feil

- **Strømtang på L — finn overlast (typisk ved tripping etter tid)** — Strømtang for overlast er feil når vern løser umiddelbart uten last — overlast gir typisk tripping etter tid med last på (jf. M31).
- **Bytt B16 — vernet er defekt** — Bytte B16 uten måling er symptombehandling — vernet reagerer sannsynligvis korrekt på underliggende kort/jordfeil.
- **Reset og «se om det holder» — symptom er «løst»** — Reset uten feilsøk behandler observasjon som løsning — vern vil sannsynligvis løse igjen umiddelbart.

#### 7. Huskeregel

Umiddelbar utløsning uten last → megger/PE — ikke overlast-tang. Symptom ≠ årsak.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** B16 ut, ingen last, umiddelbar utløsning, 230 V ved tavle. Kandidaten skal velge megger/PE — ikke tang eller reset.
- **Ord som avslører riktig svar:** «umiddelbart uten last», «kort/jordfeil», «megger L–PE», «PE-kontinuitet», «ikke overlast» er fasitmarkører.
- **Distraktorer som ofte lurer:** Strømtang/overlast og «bytt vern» er klassiske feil. Reset uten feilsøk er symptombehandling.
- **Slik eliminerer du feil svar:** Steg 1: Umiddelbart + ingen last → hard feil. Steg 2: Strikk overlast-tang. Steg 3: Strikk vernbytte og reset. Steg 4: Velg megger/PE.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/systematisk-feilsoking` — Systematisk feilsøking
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L5
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M35

**Spørsmål:** Montøren byttet **stikk på bad**. Eier: «**RCD tripper** med hårføner.» Montøren viser **230 V L–N** og sier «anlegget er OK». Hva er **faglig mangler**?

**Alternativer:**
- **230 V L–N sier ingenting om PE-kobling/isolasjon** — mål **PE-kontinuitet** og **megger L–PE** etter stikkarbeid
- 230 V L–N beviser full **NEK 400-6**-verifikasjon
- Han skulle målt Zs
- RCD testknapp er nok dokumentasjon

#### 1. Riktig svar

**230 V L–N sier ingenting om PE-kobling/isolasjon** — mål **PE-kontinuitet** og **megger L–PE** etter stikkarbeid

#### 2. Hvorfor riktig svar er riktig

Montøren viser 230 V L–N etter stikkbytte på bad og sier «anlegget er OK». Faglig mangler: spenning L–N sier ingenting om PE-kobling eller isolasjon. Etter stikkarbeid skal PE-kontinuitet og megger L–PE verifiseres — klassisk NEK 400-6 / ELE3030-krav. RCD-tripping med hårføner bekrefter at noe mangler.

#### 3. Hva konseptet betyr

Spenning alene ≠ verifisert installasjon. Stikkarbeid kan gi feilkobling (N/PE byttet) med normal L–N. Full verifikasjon etter endring: kontinuitet PE, isolasjon L–PE/N–PE, funksjonstest RCD. L6 integrert scenario — typisk eksamensfelle.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler PE-kontinuitet stikk–tavle og megger L–PE. Finner feilkobling, retter, dokumenterer. Hårføner-test uten tripping. 230 V L–N alene var utilstrekkelig «bevis».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «230 V L–N beviser full NEK 400-6-verifikasjon» er den vanligste feilen — spenning er ett av mange målepunkter.

#### 6. Hvorfor de andre svarene er feil

- **230 V L–N beviser full NEK 400-6-verifikasjon** — 230 V L–N alene oppfyller ikke NEK 400-6 verifikasjon — kontinuitet og isolasjon kreves etter stikkarbeid.
- **Han skulle målt Zs** — Zs er jording-modul — relevant som eget steg, men umiddelbar mangler etter stikkarbeid er PE/isolasjon, ikke Zs alene.
- **RCD testknapp er nok dokumentasjon** — RCD testknapp er ett funksjonstest-element — erstatter ikke PE-kontinuitet og isolasjon etter endringsarbeid.

#### 7. Huskeregel

Etter stikkarbeid: PE-kontinuitet + megger L–PE. 230 V L–N alene holder ikke.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: stikkbytte bad, RCD tripping, montør viser bare L–N. Kandidaten skal identifisere manglende PE/isolasjon-verifikasjon.
- **Ord som avslører riktig svar:** «230 V L–N sier ingenting om PE/isolasjon», «PE-kontinuitet + megger L–PE», «etter stikkarbeid» er fasitmarkører.
- **Distraktorer som ofte lurer:** «L–N = full verifikasjon» er hovedfellen. Zs og testknapp alene er distraktorer.
- **Slik eliminerer du feil svar:** Steg 1: Stikkarbeid + RCD tripping → mer enn L–N. Steg 2: Strikk «L–N = full verifikasjon». Steg 3: Strikk Zs/testknapp alene. Steg 4: Velg PE + isolasjon.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/malefeil-eksamen` — Målefeil og eksamensfeller
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M36

**Spørsmål:** Fire påstander om måling. Hvilken er **feil**?

**Alternativer:**
- Tang rundt **kun L** gir riktig I
- Megger krever **avspent** krets
- **Megger på live sparer tid** — alltid tillatt med hansker
- 0 V på multimeter krever **spenningsprøver** før inngrep

#### 1. Riktig svar

**Megger på live sparer tid** — alltid tillatt med hansker

#### 2. Hvorfor riktig svar er riktig

Spørsmålet ber om hvilken påstand som er FEIL. «Megger på live sparer tid — alltid tillatt med hansker» er livsfarlig og faglig absurd. Megger krever avspent krets. De andre påstandene er korrekte: tang kun L, megger avspent, 0 V krever spenningsprøver.

#### 3. Hva konseptet betyr

L6 «finn feil påstand» tester sikkerhetsgrunnlag. Megger live = brudd på FSE og meningsløse resultater. Hansker er ikke tillatelse. Dette er topp 10 målefeil på eksamen.

#### 4. Praktisk eksempel fra elektrikerfaget

Kandidaten skal raskt eliminere tre korrekte påstander og velge den livsfarlige. I praksis: alltid avspenning før megger — ingen unntak for «hansker».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater leser for fort og velger en «riktig» påstand i stedet for den feilaktige. Spørsmålet ber eksplisitt om FEIL påstand.

#### 6. Hvorfor de andre svarene er feil

- **Tang rundt kun L gir riktig I** — Tang rundt kun L gir riktig strøm — dette er korrekt påstand, ikke den feilaktige.
- **Megger krever avspent krets** — Megger krever avspent krets — korrekt påstand.
- **0 V på multimeter krever spenningsprøver før inngrep** — 0 V på multimeter krever spenningsprøver før inngrep — korrekt FSE-påstand.

#### 7. Huskeregel

Finn feil påstand: megger live = alltid feil. Les «hvilken er FEIL» nøye.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Fire påstander, spør hvilken er FEIL. Kandidaten skal velge megger-live-påstanden.
- **Ord som avslører riktig svar:** «hvilken er feil», «megger på live», «alltid tillatt med hansker», «L6 topp 10» er markører.
- **Distraktorer som ofte lurer:** Velge riktig påstand (tang, avspent, spenningsprøver) fordi man leser for fort.
- **Slik eliminerer du feil svar:** Steg 1: Les «FEIL» i oppgaven. Steg 2: Megger live = absurd. Steg 3: Strikk de tre korrekte påstandene om tang, avspenning og spenningsprøver. Steg 4: Velg megger live-påstanden.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/malefeil-eksamen` — Målefeil og eksamensfeller
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M37

**Spørsmål:** Stikk viser **90 V L–N** uten last — «rar» middels spenning. Ingen vern utløst. Under **liten last** faller spenningen til **0 V**. Hva er sannsynlig?

**Alternativer:**
- Normal variasjon i nett
- Defekt multimeter
- **Fantom-/indusert spenning** ved **åpen eller høyimpedans nøytral** — test under last og sjekk **N–PE**
- For lav Zs

#### 1. Riktig svar

**Fantom-/indusert spenning** ved **åpen eller høyimpedans nøytral** — test under last og sjekk **N–PE**

#### 2. Hvorfor riktig svar er riktig

90 V L–N uten last som faller til 0 V under liten last tyder på fantom-/indusert spenning ved åpen eller høyimpedans nøytral. Kapasitiv kobling kan gi «villedende» spenning uten fungerende krets. Test under last og sjekk N–PE avslører nøytralfeil — spenning alene ≠ fungerende forsyning.

#### 3. Hva konseptet betyr

Høyimpedans N gir spenningsdeling og indusert spenning som forsvinner når last trekker strøm og «laster ned» kretsen. N–PE forhøyet bekrefter nøytralproblem. Ingen vern utløst fordi strømmen er minimal — men kretsen er ikke brukbar.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler liten last (lampe), ser spenning falle til 0 V, måler N–PE (f.eks. 50 V+). Finner løs N-klemme i boks. Etter reparasjon: 230 V L–N med og uten last, N–PE ≈ 0 V.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Normal variasjon i nett» og «defekt multimeter» undervurderer klassisk fantomspenning ved åpen N.

#### 6. Hvorfor de andre svarene er feil

- **Normal variasjon i nett** — 90 V → 0 V under liten last er ikke normal nettvariasjon — det tyder på åpen/høyimpedans N.
- **Defekt multimeter** — Konsistent mønster (90 V uten last, 0 V med last) er sannsynligvis riktig multimeter — ikke defekt instrument.
- **For lav Zs** — For lav Zs er jording-tema — ikke forklaring på fantomspenning uten last.

#### 7. Huskeregel

Villedende U uten last + fall med last → sjekk N–PE, mistenk åpen N.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: 90 V uten last, 0 V med liten last, ingen vern ut. Kandidaten skal velge fantomspenning/åpen N.
- **Ord som avslører riktig svar:** «fantom/indusert spenning», «åpen høyimpedans nøytral», «test under last», «N–PE» er fasitmarkører.
- **Distraktorer som ofte lurer:** Nettvariasjon og defekt multimeter er klassiske feil.
- **Slik eliminerer du feil svar:** Steg 1: U uten last, 0 med last → ikke ekte forsyning. Steg 2: Strikk nettvariasjon og defekt meter. Steg 3: Strikk Zs. Steg 4: Velg fantomspenning/åpen N.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/malefeil-eksamen` — Målefeil og eksamensfeller
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M38

**Spørsmål:** **RCD** trippes i bolig. Eier ber deg «**bare resette** — vi har dårlig tid». Hva er riktig?

**Alternativer:**
- Reset er nok — RCD er selvtestet
- Reset 3 ganger — da holder det statistisk
- Bytt RCD — raskere enn feilsøk
- Reset uten feilsøk er **farlig** — **finn årsak** med **isolasjon/PE/eliminasjon** først

#### 1. Riktig svar

Reset uten feilsøk er **farlig** — **finn årsak** med **isolasjon/PE/eliminasjon** først

#### 2. Hvorfor riktig svar er riktig

Reset uten feilsøk er farlig — gjentatt tripping, uadressert jordfeil og brannrisiko. RCD indikerer feil som må finnes med isolasjon, PE-kontinuitet og eliminasjon før normal drift gjenopptas. Kundepress endrer ikke faglig plikt.

#### 3. Hva konseptet betyr

L6 #8: reset uten feilsøk er eksamensfelle og praksisfelle. RCD er indikator — ikke «bare reset og glem». Jordfeil kan eskalere. FEL krever forsvarlig anlegg — reset maskerer feil.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren forklarer eier at reset uten diagnose er uakseptabelt, feilsøker med megger og eliminasjon, utbedrer feil, deretter reset og funksjonstest. Dokumenterer — selv under tidspress.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Reset 3 ganger — da holder det statistisk» og «bytt RCD — raskere» appellerer til tidspress — begge er feil.

#### 6. Hvorfor de andre svarene er feil

- **Reset er nok — RCD er selvtestet** — Reset alene er aldri nok — RCD testknapp er selvtest av vern, ikke feilsøk av jordfeil.
- **Reset 3 ganger — da holder det statistisk** — Gjentatt reset uten feilsøk er farlig — statistikk erstatter ikke diagnose.
- **Bytt RCD — raskere enn feilsøk** — Bytte RCD er raskere men løser ikke lekkasje — ny RCD vil også trippe.

#### 7. Huskeregel

RCD trippet → finn årsak (isolasjon/PE/eliminasjon) før reset. Aldri reset alene under press.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario: eier vil bare resette under tidspress. Kandidaten skal avvise reset uten feilsøk.
- **Ord som avslører riktig svar:** «reset uten feilsøk farlig», «finn årsak», «isolasjon/PE/eliminasjon», «L6 #8» er fasitmarkører.
- **Distraktorer som ofte lurer:** Reset 3 ganger og RCD-byttet for hastighet er klassiske feil.
- **Slik eliminerer du feil svar:** Steg 1: Tripping = feil finnes. Steg 2: Strikk reset alene og «3 ganger». Steg 3: Strikk RCD-byttet for hastighet. Steg 4: Velg feilsøk først.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/malefeil-eksamen` — Målefeil og eksamensfeller
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M39

**Spørsmål:** Eksamensspørsmål om **tripping på kjøkkenkurs**. Hvilken **første handling** hører **ikke** hjemme i **måling/feilsøking**-modulen som riktig svar?

**Alternativer:**
- Strømtang for overlast
- **Regn Zs og sammenlign med tabell 41A** — jording/vern-dimensjonering, ikke første feilsøkingssteg her
- Megger L–PE ved RCD-tripping
- PE-kontinuitet ved «prikk»

#### 1. Riktig svar

**Regn Zs og sammenlign med tabell 41A** — jording/vern-dimensjonering, ikke første feilsøkingssteg her

#### 2. Hvorfor riktig svar er riktig

Eksamensspørsmål om tripping på kjøkkenkurs — hvilken første handling hører IKKE hjemme i måling/feilsøking-modulen. «Regn Zs og sammenlign med tabell 41A» er jording/vern-dimensjonering — ikke standard første feilsøkingssteg her. Strømtang, megger L–PE og PE-kontinuitet er modulens kjerneverktøy ved praktisk feilsøking.

#### 3. Hva konseptet betyr

Modulgrense L6: Zs-tabell og B/C/D-valg hører til jording/vern-modul. Feilsøking starter med symptom, instrumentvalg (tang, megger, kontinuitet), eliminasjon — ikke loop impedance-beregning som første steg ved tripping.

#### 4. Praktisk eksempel fra elektrikerfaget

Ved kjøkken-tripping starter montøren med strømtang for overlast, megger ved RCD-tripping og PE-kontinuitet ved «prikk». Zs kan måles senere i verifikasjon — ikke som første feilsøkingshandling i denne modulens kontekst.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Zs høres faglig ut og velges fordi «jord» er i temaet — men modulgrense ekskluderer det som første steg her.

#### 6. Hvorfor de andre svarene er feil

- **Strømtang for overlast** — Strømtang for overlast er riktig første handling i modulen — ikke «hører ikke hjemme».
- **Megger L–PE ved RCD-tripping** — Megger L–PE ved RCD-tripping er kjernemetode — hører hjemme.
- **PE-kontinuitet ved «prikk»** — PE-kontinuitet ved «prikk» er modulens tema — hører hjemme.

#### 7. Huskeregel

Modulgrense: Zs-tabell = jording/vern. Feilsøking her = tang/megger/PE/eliminasjon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spør hvilken handling IKKE hører hjemme — modulgrense mot Zs-beregning.
- **Ord som avslører riktig svar:** «hører ikke hjemme», «regn Zs tabell 41A», «jording/vern-dimensjonering», «modulgrense L6» er markører.
- **Distraktorer som ofte lurer:** Velge tang/megger/PE fordi de høres riktige ut — spørsmålet ber om unntaket.
- **Slik eliminerer du feil svar:** Steg 1: «IKKE hjemme» = finn jording-modul-tema. Steg 2: Zs-tabell = jording. Steg 3: Tang, megger, PE = denne modulen. Steg 4: Velg Zs-beregning.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/malefeil-eksamen` — Målefeil og eksamensfeller
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
### Spørsmål M40

**Spørsmål:** Du har **2 minutter** på eksamen og skal velge **målerutine** før probene settes på **ukjent feil** i tavle. Hva er **beste rekkefølge**?

**Alternativer:**
- Mål alt tilfeldig — tid spart
- Start med megger live
- Bytt vern først — så mål
- **Symptom → instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter**

#### 1. Riktig svar

**Symptom → instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter**

#### 2. Hvorfor riktig svar er riktig

Under tidspress på eksamen: beste rekkefølge før probene settes på ukjent feil i tavle er systematikk — symptom → riktig instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter. L6 fem-stegs sjekkliste slår gjetting og tilfeldig måling.

#### 3. Hva konseptet betyr

Eksamen tester prosess, ikke bare enkeltmåling. Ukjent feil krever: forstå symptom, velg instrument, vurder sikkerhet (CAT III for tavle, avspenning ved inngrep), deretter mål med dokumentasjon. Megger live, vernbytte først, og tilfeldig måling er farlige/feil.

#### 4. Praktisk eksempel fra elektrikerfaget

Kandidaten leser scenario, identifiserer symptom (f.eks. vern ut), velger U-modus for spenning eller tang for strøm avhengig av hypotese, sjekker CAT III, noterer verdier. Ved inngrep: avspenning og spenningsprøver først.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Mål alt tilfeldig — tid spart» og «start med megger live» er feller under tidspress — systematikk er raskere på eksamen.

#### 6. Hvorfor de andre svarene er feil

- **Mål alt tilfeldig — tid spart** — Tilfeldig måling gir kaos og farlige feil — systematikk er effektiv under tidspress.
- **Start med megger live** — Megger live i tavle er livsfarlig — aldri startpunkt.
- **Bytt vern først — så mål** — Bytt vern først uten diagnose er symptombehandling — feil rekkefølge.

#### 7. Huskeregel

Eksamen/tavle: symptom → instrument → sikkerhet (CAT/avspenning) → mål og noter.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om beste målerutine-rekkefølge under tidspress i tavle. Kandidaten skal velge L6 systematikk.
- **Ord som avslører riktig svar:** «symptom → instrument → sikkerhet → mål og noter», «5-stegs sjekkliste», «CAT avspenning», «systematikk» er fasitmarkører.
- **Distraktorer som ofte lurer:** Tilfeldig måling, megger live, og vernbytte først er klassiske feil under tidspress.
- **Slik eliminerer du feil svar:** Steg 1: Tavle + ukjent feil → systematikk. Steg 2: Strikk tilfeldig og megger live. Steg 3: Strikk vernbytte først. Steg 4: Velg symptom-instrument-sikkerhet-mål.

#### 9. Kobling til teori-leksjon

**Leksjon:** `maaling-feilsoking/malefeil-eksamen` — Målefeil og eksamensfeller
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L6
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)

---
