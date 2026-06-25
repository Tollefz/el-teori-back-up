/** Phase 2 Jording — quiz explanations J01–J20 (QUIZ_DRAFT_JORDING.md v1.0.0) */

export const EXPLANATIONS_PART1 = {
  J01: {
    whyCorrect:
      "Målingen av 0,3 Ω mellom PE-klemme i stikk og PE-skinne i tavle verifiserer at beskyttelseslederen er kontinuerlig og har lav impedans hele veien. Det er nettopp denne feilstrømveien — fase → feil → PE → tilbake til jordpunkt — som gjør at automat B16 kan utløse raskt ved jordfeil. Målingen handler altså om feilstrømsløyfe og automatisk utkobling, ikke om generell «jordkvalitet» eller isolasjon.",
    concept:
      "PE-kontinuitet og lav impedans i feilstrømsløyfe er grunnlaget for beskyttelse mot indirekte berøring i TN-anlegg. Ved isolasjonssvikt skal feilstrømmen finne vei tilbake via PE/PEN slik at vern utløser innen kravtid (NEK 400 kap. 411). Kontinuitetsmåling bekrefter at lederbanen er hel; loop impedance (Zs) bekrefter at total løkke er lav nok. Jordingsmotstand på elektrode alene sier lite om PE-banen i installasjonen.",
    practical:
      "Montøren har montert stikkontaktkurs og skal verifisere før overlevering etter FEL § 12. Han måler 0,3 Ω PE-kontinuitet og dokumenterer det i målerapporten — det bekrefter at grønn/gul leder er koblet riktig hele veien. Deretter måler han Zs på kursen for å bekrefte at B16 faktisk utløser ved jordfeil. Isolasjon L–PE er et separat steg som ikke erstattes av PE-kontinuitet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Mange velger «måle jordelektroden» fordi ordet «jording» står i spørsmålet. I TN-system er hovedreturveien via nettets jordede nøytral — PE-kontinuitet og sløyfeimpedans er det som verifiseres på kurs, ikke RA på spyd alene.",
    wrong: {
      B: "Isolasjonsmåling L–PE sjekker om det er lekkasje mellom fase og jord — et annet målepunkt enn PE-kontinuitet. Begge inngår i verifikasjon, men erstatter ikke hverandre.",
      C: "At PE og N har samme potensial under normal drift er et systemtrekk i TN — det er ikke det montøren verifiserer med ohmmeter mellom stikk-PE og tavle-PE.",
      D: "Jordelektrodens motstand (RA) dokumenterer kontakt med jordmassen. PE-kontinuitet i installasjonen er en egen måling — elektrode alene bekrefter ikke kursens feilstrømvei.",
    },
    rule: "PE-kontinuitet + lav Zs = feilstrømvei for rask utkobling. Ikke forveksle med isolasjon eller RA.",
    examStrategy: {
      lookFor:
        "Verifikasjonsscenario der montøren måler lav Ω mellom PE-punkter. Spørsmålet ber om hovedformål i forhold til jordingsfunksjonen — kandidaten skal koble målingen til feilstrømsløyfe og vernutløsning.",
      keywords:
        "«PE-klemme», «PE-skinne», «kontinuitet», «lav impedans», «feilstrømsløyfe» og «automat utløser» peker mot feilstrømvei — ikke isolasjon eller elektrode alene.",
      traps:
        "«Måle jord» uten kontekst frister til jordelektrode. «Erstatte isolasjonsmåling» blander to ulike verifikasjonssteg. «Samme spenning som N» er TN-systemtrekk, ikke måleformål.",
      elimination:
        "Steg 1: Målingen er mellom to PE-punkter — det er kontinuitet/sløyfe, ikke isolasjon. Steg 2: Strikk jordelektrode alene. Steg 3: Strikk N-potensial. Steg 4: Velg feilstrømsløyfe for rask vernutløsning.",
    },
  },

  J02: {
    whyCorrect:
      "Beskyttelsesjord (PE) er en integrert del av feilbeskyttelsessystemet og skal føre feilstrøm tilbake slik at vern utløser og kapsling holdes på lavt potensial. Funksjonsjord brukes til driftformål som EMC, skjerming og signalreferanse — den har ikke samme sikkerhetsfunksjon og skal ikke erstatte PE. På ELE3030 handler nesten alle jordspørsmål om PE, ikke funksjonsjord.",
    concept:
      "PE og funksjonsjord kan fysisk eksistere som separate ledere eller være adskilt i utstyr, men de har ulike roller i regelverket. PE er obligatorisk for klasse I-utstyr og kobles til jordingsanlegget via PE-skinne. Funksjonsjord skal normalt være adskilt fra PE i normal drift for å unngå at støy og signalstrøm forstyrrer feilbeskyttelsen. I bolig er de sjelden «samme leder» — selv om farge kan forveksles.",
    practical:
      "Montøren kobler dataskjermet kabel med skjerm (funksjonsjord) og komfyr med PE i samme rom. Skjermen kobles etter produsentens EMC-anvisning — den erstatter ikke komfyr-PE til PE-skinne. Ved verifikasjon måler han PE-kontinuitet på komfyren, ikke skjermlederens funksjon.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Alt som heter jord er det samme» er den vanligste feilen. Kandidater velger at PE og funksjonsjord «alltid er samme leder i bolig» — eller at stort tverrsnitt gjør funksjonsjord til godkjent PE.",
    wrong: {
      B: "I bolig skilles PE og funksjonsjord — de er ikke automatisk samme fysiske leder. Skjerm og støyjord har driftformål, ikke feilbeskyttelsesfunksjon.",
      C: "Tverrsnitt alene gjør ikke funksjonsjord til godkjent PE. PE må være en definert beskyttelsesleder i systemet — funksjonsjord skal ikke brukes som erstatning.",
      D: "PE brukes i alle TN-systemer, inkludert norske boliger. Påstanden om at PE kun finnes i IT er grunnleggende feil — IT har PE, men annen feilstrategi.",
    },
    rule: "PE = feilbeskyttelse + feilstrømvei. Funksjonsjord = drift/EMC — erstatter aldri PE.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål som ber om å skille PE fra funksjonsjord. Kandidaten skal kjenne sikkerhetsfunksjon vs. driftformål og at de ikke er utbyttbare.",
      keywords:
        "«feilbeskyttelsessystem», «føre feilstrøm», «drift/EMC», «erstatter ikke PE» er nøkkelformuleringer i riktig svar.",
      traps:
        "«Alltid samme leder i bolig» høres praktisk ut. «Stort tverrsnitt = OK som PE» appellerer til dimensjonering uten funksjon. «PE kun i IT» forveksler systemtyper.",
      elimination:
        "Steg 1: Spørsmålet skiller to jordtyper — finn sikkerhetsfunksjon vs. drift. Steg 2: Strikk «alltid samme leder». Steg 3: Strikk tverrsnittsargument. Steg 4: Strikk IT-påstand. Steg 5: Velg PE som feilbeskyttelse.",
    },
  },

  J03: {
    whyCorrect:
      "PE og N har samme potensial i normal drift i TN, men helt forskjellig funksjon: N bærer planlagt arbeidsstrøm, PE skal kun føre feilstrøm. Når grønn/gul leder kobles til N-klemme, kan arbeidsstrøm flyte i beskyttelseslederen — og ved brudd i N kan kapsling bli spenningssatt via PE. Dette er en alvorlig systemfeil som forstyrrer både MCB og RCD.",
    concept:
      "Feilkobling PE→N er en av de farligste feilene montøren kan gjøre, fordi utstyret «fungerer» i normal drift. Ved jordfeil blir feilstrømveien uforutsigbar — feilstrømmen kan bli for liten til rask MCB-utløsning. Ved N-brudd kan spenning fra L via last overføres til PE og alt tilkoblet beskyttelsesjord. NEK 400 kap. 54 og FEL § 20–21 forutsetter korrekt lederfunksjon.",
    practical:
      "Montøren oppdager at komfyrens grønn/gul leder sitter i N-klemme «fordi det er jordet uansett». Riktig handling: koble PE til PE-klemme, mål kontinuitet og Zs, dokumenter i verifikasjonsrapport. Komfyren skal aldri kreve IT-system — det er et distraktor-argument.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «TN har felles jordpunkt, så det spiller ingen rolle» er klassisk feil. Samme potensial betyr ikke samme funksjon — PE skal aldri bære arbeidsstrøm.",
    wrong: {
      B: "Komfyr krever ikke IT-system. Klasse I-utstyr i TN-anlegg skal ha korrekt PE — systemvalg endres ikke av feilkobling.",
      C: "5G6 er et gyldig kabelvalg for komfyr — spørsmålet handler om lederfunksjon, ikke tverrsnitt. Dimensjonering er et distraktor-tema.",
      D: "At TN har felles jordpunkt gjør feilen ikke ufarlig — tvert imot skjuler det feilen i normal drift og gir farlige tilstander ved N-brudd eller jordfeil.",
    },
    rule: "PE → PE-klemme. N → N-klemme. Aldri bytt — samme potensial ≠ samme funksjon.",
    examStrategy: {
      lookFor:
        "Scenario der grønn/gul leder er koblet til N-klemme med begrunnelsen «det er jordet uansett». Kandidaten skal identifisere arbeidsstrøm i PE og fare ved N-brudd.",
      keywords:
        "«PE koblet som N», «arbeidsstrøm i beskyttelsesleder», «N-brudd», «kapsling spenningssatt» er fasitmarkører.",
      traps:
        "«Ufarlig i TN» er den vanligste feilforståelsen. IT-krav og kabeldimensjon er irrelevante distraktorer som frister usikre kandidater.",
      elimination:
        "Steg 1: Grønn/gul i N-klemme = feilkobling uansett system. Steg 2: Strikk «ufarlig fordi TN». Steg 3: Strikk IT og kabeltype. Steg 4: Velg arbeidsstrøm i PE + fare ved N-brudd.",
    },
  },

  J04: {
    whyCorrect:
      "Klasse I-utstyr har bare grunnleggende isolasjon — ved isolasjonssvikt trengs PE som feilstrømvei for automatisk utkobling og for å holde kapsling på lavt potensial. Klasse II har dobbelt eller forsterket isolasjon og skal normalt ikke kobles til PE med mindre produkt eller norm spesifikt krever det. Beskyttelsesklasse avgjør altså om PE er påkrevd — ikke «alt trenger jord».",
    concept:
      "Beskyttelsesklasse er en produktegenskap som bestemmer hvilke tiltak som kreves i installasjonen. Klasse I: grunnleggende isolasjon + PE. Klasse II: dobbeltisolert — ingen PE-krav. Klasse III: SELV/PELV — annet prinsipp. På eksamen: «trenger stikkontakt PE?» avhenger av utstyrsklasse og romkrav — ikke av at «jording alltid er lurt».",
    practical:
      "Montøren monterer dobbeltisolert støvsuger (klasse II) uten PE-tilkobling — det er korrekt. Komfyr (klasse I) skal ha PE til klemme. Han sjekker merkeplaten og kobler etter klasse — ikke etter vane om at «alt skal jordes».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Alt elektrisk utstyr trenger jord» er den vanligste feilen. Kandidater velger at klasse II har «sterkere PE» eller at klasse I er unntatt FEL — begge er feil.",
    wrong: {
      B: "Klasse II har ikke «sterkere PE» — den har dobbeltisolert kapsling uten PE-krav. Det er et annet beskyttelsesprinsipp, ikke sterkere jordleder.",
      C: "Klasse I-utstyr er ikke unntatt FEL i bolig — tvert imot krever det korrekt PE som del av feilbeskyttelsen.",
      D: "PEN er et TN-systembegrep for inntak — det har ingenting med beskyttelsesklasse II å gjøre. Klasse II trenger normalt ikke PE.",
    },
    rule: "Klasse I = PE påkrevd. Klasse II = dobbeltisolert, normalt uten PE. Sjekk merkeplaten.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om hvorfor PE er obligatorisk for klasse I men normalt unødvendig for klasse II. Kandidaten skal kjenne beskyttelsesklasser og deres tilknytning til PE.",
      keywords:
        "«grunnleggende isolasjon», «dobbelt/forsterket isolasjon», «feilstrømvei», «klasse II uten PE-krav» er nøkkelord.",
      traps:
        "«Alt trenger jord» og «klasse II har sterkere PE» er klassiske feil. «Klasse I unntatt FEL» og «PEN i stedet for PE» er absurde distraktorer.",
      elimination:
        "Steg 1: Skille klasse I (trenger PE) fra klasse II (dobbeltisolert). Steg 2: Strikk «sterkere PE» og «unntatt FEL». Steg 3: Strikk PEN-påstand. Steg 4: Velg isolasjonsnivå som begrunnelse.",
    },
  },

  J05: {
    whyCorrect:
      "RCD som utløser jevnlig signaliserer lekkasje eller isolasjonssvikt — riktig respons er feilsøking og utbedring, aldri å fjerne PE. PE er obligatorisk beskyttelse mot indirekte berøring i TN-anlegg; uten den kan kapsling forbli spenningssatt selv om RCD ikke utløser. Å fjerne jordleder er livsfarlig og i strid med FEL og NEK 400.",
    concept:
      "RCD og PE utfyller hverandre — de erstatter ikke hverandre. RCD oppdager differanse mellom strøm inn og ut på L/N (typisk 30 mA). PE sikrer feilstrømvei for indirekte berøring og lar MCB utløse ved høy feilstrøm. FEL § 21 krever jordfeilvern der relevant — det løser ikke PE-kravet. Å bytte til 300 mA RCD eller koble PE til N maskerer feilen uten å utbedre den.",
    practical:
      "Huseier på vaskekjøkken ber montøren «fjerne jordlederen» fordi RCD plager. Montøren avviser, finner lekkasje i vaskemaskin eller fuktighet i stikk, utbedrer feilen og tester RCD på nytt. Dokumentasjon i henhold til FEL § 12 — aldri muntlig avtale om å fjerne sikkerhet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Koble PE til N så forsvinner utløsningen» appellerer fordi det «løser problemet» — men det er en farlig feilkobling som skjuler lekkasje og bryter TN-C-S-prinsippet.",
    wrong: {
      B: "Midlertidig fjerning av PE uten dokumentasjon er ulovlig og livsfarlig. Muntlig avtale med eier endrer ikke FEL-krav — feilsøk og utbedring er eneste forsvarlige vei.",
      C: "Bytte til 300 mA RCD reduserer personbeskyttelse drastisk og løser ikke isolasjonssvikten. 30 mA er typisk krav i våtrom/nasjon — ikke noe man «oppgraderer bort» for komfort.",
      D: "PE koblet til N i stikk er farlig feilkobling — utløsningen stopper, men arbeidsstrøm kan flyte i PE og kapsling kan bli spenningssatt ved N-brudd.",
    },
    rule: "RCD utløser = finn feilen. Aldri fjern PE. Aldri koble PE til N. RCD erstatter ikke PE.",
    examStrategy: {
      lookFor:
        "Etikk-/sikkerhetsscenario der kunde ber om å deaktivere beskyttelse. Kandidaten skal velge feilsøk og utbedring — avvise alle snarveier som fjerner PE eller maskerer feil.",
      keywords:
        "«Avvise», «PE intakt», «finn lekkasje», «isolasjonssvikt», «ikke fjern feilstrømvei» er fasitmarkører.",
      traps:
        "«Koble PE til N» løser utløsning — men er farlig. «300 mA i stedet» høres teknisk ut. «Muntlig dokumentasjon» er aldri akseptabelt for sikkerhetskompromiss.",
      elimination:
        "Steg 1: Kunden ber om å fjerne sikkerhet — alltid avvis. Steg 2: Strikk midlertidig PE-fjerning og RCD-byttet. Steg 3: Strikk PE→N. Steg 4: Velg feilsøk og utbedring.",
    },
  },

  J06: {
    whyCorrect:
      "PE og RCD supplerer hverandre i TN-anlegg: PE gir definert feilstrømvei og holder kapsling på lavt potensial, mens RCD oppdager lekkasje og differansestrøm raskt. RCD erstatter ikke PE — uten riktig PE kan kapsling forbli spenningssatt ved feil som gir for liten differanse til å utløse RCD. FEL § 21 krever jordfeilvern der relevant, uavhengig av PE.",
    concept:
      "To lag beskyttelse: automatisk utkobling via MCB (krever PE for feilstrøm i TN) og tilleggsvern via RCD (30 mA der krav). RCD måler summen L/N — den erstatter ikke lavimpedans returvei. Ved indirekte berøring trengs både at spenning fjernes raskt (RCD/MCB) og at systemet er korrekt koblet (PE). «RCD = slipper PE» er en av de vanligste eksamensfallene.",
    practical:
      "Montøren monterer RCD 30 mA på våtromskurs — men PE skal fortsatt føres til alle stikk og fast utstyr. Ved verifikasjon måler han både RCD-funksjon (testknapp/instrument) og PE-kontinuitet. RCD alene gir ikke grønt lys for hele feilbeskyttelsen.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «RCD gjør PE overflødig» velges fordi mange opplever at RCD «tar seg av jordfeil». RCD oppdager lekkasje — PE er fortsatt obligatorisk feilstrømvei i TN.",
    wrong: {
      B: "RCD gjør PE ikke overflødig — i TN er PE obligatorisk uansett RCD. RCD er tillegg, ikke erstatning for feilstrømvei.",
      C: "PE er nødvendig i alle relevante TN-kurser — ikke bare der RCD mangler. Kravene er parallelle, ikke enten/eller.",
      D: "N og PE skal aldri kobles sammen i stikkontakt etter splitt — det bryter TN-C-S og er farlig, uavhengig av RCD.",
    },
    rule: "PE + RCD = begge. RCD erstatter aldri PE. MCB trenger PE for feilstrøm i TN.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om forholdet PE–RCD. Kandidaten skal vite at de utfyller hverandre og at «RCD erstatter PE» er feil.",
      keywords:
        "«supplerer hverandre», «PE gir feilstrømvei», «RCD oppdager differanse», «RCD erstatter ikke PE» er nøkkelformuleringer.",
      traps:
        "«RCD gjør PE overflødig» er hovedfellen. «PE kun uten RCD» og «N+PE sammen i stikk» er også feil — men sjeldnere valgt.",
      elimination:
        "Steg 1: Spørsmålet handler om PE vs. RCD — finn «supplerer». Steg 2: Strikk «RCD erstatter PE». Steg 3: Strikk «PE kun uten RCD». Steg 4: Strikk N–PE-kobling.",
    },
  },

  J07: {
    whyCorrect:
      "PE skal være en definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne i tavle — ikke tilfeldig kontakt via skruer eller kapsling. Metallkapsling på utendørs stikk skal jordes via grønn/gul leder med dokumentert kontinuitet, slik at feilstrøm ved isolasjonssvikt finner vei til vern. Mekanisk feste alene er ikke godkjent feilstrømvei.",
    concept:
      "Beskyttelsesjord skal være kontrollert leder med merking, riktig tverrsnitt og verifiserbar kontinuitet (NEK 400 kap. 54). Kapsling jordes via PE-leder til PE-skinne — ikke via vannrør, skruer eller håp om kontakt. Utendørs stikk har samme jordingskrav som innendørs i TN — IP-klassifisering gjelder fukt, ikke fritak for PE.",
    practical:
      "Montøren monterer utendørs stikk med metalldeksel og kobler grønn/gul til egen PE-klemme — ikke bare lader kapslingen «jordes via skruene». Ved ferdigstillelse etter FEL § 12 måler han PE-kontinuitet fra stikk til tavle og sjekker at kapsling er koblet via leder.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Metallkapsling trenger aldri PE utendørs» eller «PE via vannrør» appellerer til feil erfaring. Utendørs stikk er ikke unntatt jordingskrav — tvert imot er fukt og berøring ekstra relevant.",
    wrong: {
      B: "Metallkapsling utendørs skal jordes via PE — utendørs plassering endrer ikke jordingskravet. IP-klassifisering handler om fukt, ikke fritak for PE.",
      C: "Vannrør som jordforbindelse er forbudt og upålitelig — PE skal være definert leder til PE-skinne, ikke tilfeldig rør.",
      D: "Utendørs stikk i TN-anlegg har samme krav til PE som innendørs — det finnes ikke generelt unntak for jordingskrav utendørs.",
    },
    rule: "PE = definert leder til PE-skinne. Kapsling jordes via leder — ikke skruer, rør eller tilfeldig kontakt.",
    examStrategy: {
      lookFor:
        "Scenario der kunde spør hvorfor grønn/gul må til egen PE-klemme og ikke «bare kapslingen». Kandidaten skal forsvare definert, kontinuerlig beskyttelsesleder.",
      keywords:
        "«definert, kontinuerlig beskyttelsesleder», «PE-skinne», «tilfeldig kapslingskontakt ikke godkjent», «verifiseres ved ferdigstillelse» peker mot riktig svar.",
      traps:
        "«Aldri PE utendørs» og «PE via vannrør» er klassiske feil. «Utendørs unntatt jordingskrav» forveksler IP med PE.",
      elimination:
        "Steg 1: Metallkapsling = klasse I-prinsipp, trenger PE via leder. Steg 2: Strikk utendørs-unntak. Steg 3: Strikk vannrør. Steg 4: Velg definert leder til PE-skinne.",
    },
  },

  J08: {
    whyCorrect:
      "Ved jordfeil i vaskemaskin (L til kapsling) i TN-C-S går feilstrømmen: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator. Denne lukkede veien gir høy nok feilstrøm til at vern utløser. Jordspyd alene er ikke hovedreturvei i TN — nettets jordede nøytral er.",
    concept:
      "Feilstrømvei i TN-C-S er kort og effektiv fordi PE er koblet til nettets jordingspunkt via PEN (før splitt) og N/PE-system (etter splitt). Jordingsanlegg (spyd) kobles til HJK for utjevning og som del av jordingsanlegg — men feilretur går primært via nett, ikke «direkte i jorda» uten å passere vern. RCD oppdager ubalanse, men feilstrømmen flyter fortsatt via PE.",
    practical:
      "Vaskemaskin får jordfeil — montøren feilsøker med forståelse av strømvei: han måler ikke bare «jorda», men sjekker PE-kontinuitet, Zs og vernutløsning. Feilstrømmen skal utløse kursvern — hvis ikke, er Zs for høy eller PE brutt.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Feilstrøm går direkte i jordelektroden» er den vanligste feilen — kandidater tror jorda «tar strømmen» uten at den går tilbake til kilden via PEN/N.",
    wrong: {
      B: "Feilstrøm går ikke «direkte i jordelektroden uten vern» — den lukker kretsen via PE/PEN til transformator slik at MCB/RCD kan utløse.",
      C: "Avløpsrør er ikke feilstrømretur — det er en absurd distraktor. Feilstrøm følger definert PE/PEN-bane, ikke rørnett.",
      D: "Feilstrøm går via PE — RCD-sensoren oppdager ubalanse, men strømveien er gjennom beskyttelsesleder, ikke «kun via RCD uten PE».",
    },
    rule: "TN jordfeil: L → kapsling → PE → PEN/N → trafo. Nett er returvei — ikke spyd alene.",
    examStrategy: {
      lookFor:
        "Scenario om strømvei ved jordfeil i TN-C-S. Kandidaten skal tegne/ beskrive feilstrøm via PE/PEN til nett — ikke «ned i jorda» eller via rør.",
      keywords:
        "«fase → kapsling → PE → PE-skinne → PEN/inntak → jordpunkt» er eksakt feilstrømvei i TN-C-S.",
      traps:
        "«Direkte i jordelektrode» er hovedfellen. «Via avløpsrør» er absurd men tester om kandidaten panikker. «Kun via RCD» forveksler deteksjon med strømvei.",
      elimination:
        "Steg 1: TN = retur via nett/PEN. Steg 2: Strikk «direkte i electrode». Steg 3: Strikk avløpsrør. Steg 4: Strikk «kun RCD». Steg 5: Velg PE → PEN → trafo.",
    },
  },

  J09: {
    whyCorrect:
      "TN-C-S er dominerende i norske bolig- og småhusanlegg fra lavspenningsnett: PEN i inntak, splitt til separate N og PE i hovedfordeling. Nettleverandør leverer jordet nøytralsystem med PEN — montøren splitter i tavle og fører N og PE adskilt ut i installasjonen. TN-S fra transformator hele veien finnes i industri, men er ikke standard boligform fra gaten.",
    concept:
      "Norske TN-undergrupper: TN-C-S (PEN → splitt → N+PE) er boligstandard; TN-S (N og PE separate fra trafo); TN-C (PEN hele veien — sjelden i sluttbruker). TT har lokal jordelektrode som returvei — ikke dominerende fra nett. IT har isolert nøytral — sykehus/spesial, ikke bolig. Systemvalg bestemmer feilstrategi — det er ikke montørens frie valg ved standard nettinntak.",
    practical:
      "Ny enebolig får 230/400 V inntak med PEN i kabel. Montøren prosjekterer splitt i hovedtavle, N-skinne og PE-skinne adskilt, og måler Zs på kurser. Han sier ikke «TN-S fra gaten» — nettet leverer TN-C-S.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Norge = TN-S» er den klassiske feilen. Kandidater velger TN-S fordi N og PE er «separate i boligen» — men de ble separate ved splitt, ikke fra transformator.",
    wrong: {
      B: "TT med lokal jordelektrode som eneste returvei er typisk hytte/isolert anlegg — ikke dominerende fra lavspenningsnett i boligstrøk.",
      C: "IT med isolert nett uten jordfeilreturvei brukes i spesialanlegg — aldri standard bolig fra nett.",
      D: "TN-S fra transformator med separate N og PE hele veien finnes i næring/industri — men norsk boligstandard fra nett er TN-C-S med PEN i inntak.",
    },
    rule: "Norge bolig ≈ TN-C-S: PEN inn → splitt i tavle → N + PE ut.",
    examStrategy: {
      lookFor:
        "Spørsmål om dominerende jordingsarrangement i norske boliger fra nett. Kandidaten skal svare TN-C-S — ikke TN-S, TT eller IT.",
      keywords:
        "«TN-C-S», «PEN i inntak», «splitt til N og PE i hovedfordeling», «dominerende bolig» er fasitmarkører.",
      traps:
        "TN-S frister fordi N og PE er separate «i huset». TT og IT er andre systemer — gjenkjenn, men ikke som boligstandard fra nett.",
      elimination:
        "Steg 1: «Fra lavspenningsnett» + «bolig» = TN-C-S. Steg 2: Strikk TT og IT. Steg 3: Strikk TN-S fra trafo. Steg 4: Velg PEN → splitt.",
    },
  },

  J10: {
    whyCorrect:
      "Isolert hytte uten TN-inntak med lokal jordelektrode og solcelle er typisk TT-scenario: all feilstrøm returnerer via lokal jord, og RCD 30 mA er tilleggsvern. TN-C-S krever PEN fra nett — utilgjengelig her. IT krever galvanisk adskilt/isolert forsyning — annet prinsipp enn «jordspyd + RCD».",
    concept:
      "TT: N ikke koblet til nettjord; egen jordelektrode som feilreturvei; RCD ofte sentralt. TN-C-S: PEN fra nett, splitt i tavle. IT: isolert nøytral, første jordfeil gir lav strøm. Valg av system følger inntak og prosjektering — hytte uten nett → vurder TT (eller IT ved spesialkrav), ikke TN-C-S.",
    practical:
      "Eier vil ha solcelle og jordspyd uten nettilknytning. Montøren prosjekterer TT: dokumenterer RA på elektrode, monterer RCD 30 mA foran kurser, skiller TN-logikk (PEN, Zs mot nett) fra TT-logikk (RA, RCD-fokus).",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Kandidater velger TN-C-S «fordi det er Norge» — men uten nettinntak finnes ikke PEN. TT vs. TN er et av de mest testede temaene på ELE3030.",
    wrong: {
      B: "TN-C-S krever PEN fra nett — uten offentlig TN-inntak er dette systemet ikke relevant som hovedvalg.",
      C: "IT krever isolert forsyning og overvåking — det er ikke «solcelle + jordspyd + RCD»-standard; det er spesialanlegg.",
      D: "TN-C med PEN hele veien uten splitt er sjelden i sluttbruker og krever uansett nett — ikke isolert hytte.",
    },
    rule: "Uten nettinntak + lokal electrode → TT. TN-C-S krever PEN fra nett.",
    examStrategy: {
      lookFor:
        "Scenario: isolert anlegg, lokal jordelektrode, ingen TN-nett. Kandidaten skal identifisere TT som mest relevant.",
      keywords:
        "«lokal jordelektrode», «ingen tilknytning TN-nett», «RCD tilleggsvern», «TT» hører sammen.",
      traps:
        "«TN-C-S fordi Norge» er hovedfellen. IT forveksles med «isolert» generelt. TN-C uten splitt er irrelevant uten nett.",
      elimination:
        "Steg 1: Ingen nett = ikke TN-C-S. Steg 2: Strikk IT (spesial). Steg 3: Strikk TN-C. Steg 4: Velg TT med lokal electrode + RCD.",
    },
  },

  J11: {
    whyCorrect:
      "IT-system har nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm og utløser normalt ikke vern umiddelbart. Drift kan fortsette kort tid, men krever overvåking og rask utbedring. IT brukes i spesialanlegg som sykehus og kritisk UPS-drift — ikke som standard i norske eneboliger fra nett.",
    concept:
      "IEC-betegnelser: I = isolert/impedansjordet nøytral; T = ledende deler koblet til lokal jord (IT) eller nettjord (TN). IT gir at første feil ikke skal slippe ut kritisk utstyr — andre feil kan bli farlig. PEN er TN-begrep — finnes ikke i IT. Gjenkjennelse på eksamen er nok; detaljprosjektering av IT er utenfor vanlig montøreksamen.",
    practical:
      "Montøren møter IT kun i sykehus eller datasenter — han gjenkjenner at nøytral ikke er direkte jordet og at feil krever inspeksjon. I boligprosjekter arbeider han med TN-C-S — han forveksler ikke IT med «isolert hytte» (som oftere er TT).",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «IT = vanlig bolig» eller «PEN hele veien» forveksler IT med TN. Kandidater må skille isolert nøytral (IT) fra PEN (TN) og fra TT (lokal electrode).",
    wrong: {
      B: "Nøytral og PE kombinert i PEN er TN-system (TN-C/TN-C-S) — ikke IT. IT har isolert nøytral, ikke PEN.",
      C: "All feilstrøm via offentlig TN-PEN er TN-system — IT har bevisst begrenset feilstrøm ved første jordfeil.",
      D: "IT er ikke standard i norske eneboliger fra nett — det er TN-C-S som dominerer.",
    },
    rule: "IT = isolert nøytral, lav feilstrøm ved 1. jordfeil, overvåking. Ikke boligstandard.",
    examStrategy: {
      lookFor:
        "Oversiktsspørsmål om IT-systemets kjennetegn. Kandidaten skal beskrive isolert/impedansjordet nøytral og første jordfeil — ikke PEN eller boligstandard.",
      keywords:
        "«isolert eller høy impedans», «første jordfeil lav feilstrøm», «overvåking/utbedring» er IT-kjennetegn.",
      traps:
        "PEN (TN) og «IT i bolig» er klassiske feil. «Feilstrøm via TN-PEN» beskriver TN, ikke IT.",
      elimination:
        "Steg 1: IT = I i IEC (isolert nøytral). Steg 2: Strikk PEN. Steg 3: Strikk TN-returvei. Steg 4: Strikk boligstandard. Steg 5: Velg isolert nøytral + overvåking.",
    },
  },

  J12: {
    whyCorrect:
      "I TT-anlegg er jordelektroden feilreturvei — høy RA (> 200 Ω) gir høyere Zs og lavere feilstrøm ved jordfeil, som kan hindre rask MCB-utløsning. RCD 30 mA kan fortsatt verne person ved lekkasje, men montøren må vurdere loop og feilstrøm samlet — ikke ignorere dårlig electrode. TN og TT har ikke samme krav til RA.",
    concept:
      "TT: If ved jordfeil avhenger sterkt av RA og PE-impedans — nettets PEN er ikke returvei. Høy RA → høy Zs → lav If → langsom eller manglende MCB-utløsning. RCD er sentralt i TT for personbeskyttelse. I TN er RA supplement — feilretur går via nett. Konverterer ikke hytta til TN-C-S automatisk ved dårlig måling.",
    practical:
      "Montøren måler RA = 250 Ω på hytte-TT og vurderer: RCD 30 mA er montert — personvern OK ved lekkasje, men MCB ved jordfeil i kapsling kan være for langsom. Han dokumenterer, vurderer forbedring av jordingsanlegg, og skiller TT-logikk fra TN-prosedyre han kjenner fra bolig.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Ingen konsekvens — TN og TT har samme krav» eller «fjern PE når RA er høy» er farlige feil. RA er kritisk i TT — det er ikke «pynt» som i typisk TN-C-S.",
    wrong: {
      B: "TN og TT har ikke samme krav til RA — i TT er electrode hovedreturvei og RA direkte påvirker feilstrøm og Zs.",
      C: "Hytta konverteres ikke automatisk til TN-C-S ved høy RA — systemtype følger inntak/prosjektering, ikke måleresultat.",
      D: "PE skal aldri fjernes — høy RA er grunn til å forbedre jordingsanlegg, ikke til å fjerne beskyttelsesleder.",
    },
    rule: "TT: høy RA → høy Zs → lav If. RCD hjelper person — MCB kan sløve. Forbedre electrode.",
    examStrategy: {
      lookFor:
        "TT-scenario med høy jordingsmotstand og RCD montert. Kandidaten skal vurdere konsekvens for feilstrøm/vernutløsning — ikke behandle som TN.",
      keywords:
        "«TT-anlegg», «RA > 200 Ω», «feilstrøm for lav», «RCD kan fortsatt verne person», «loop må vurderes samlet».",
      traps:
        "«Samme krav TN/TT» er hovedfellen. «Konverteres til TN-C-S» og «fjern PE» er absurde distraktorer.",
      elimination:
        "Steg 1: TT + høy RA = problem for If. Steg 2: Strikk «samme krav». Steg 3: Strikk auto-konvertering. Steg 4: Strikk fjern PE. Steg 5: Velg lav If + RCD vurdering.",
    },
  },

  J13: {
    whyCorrect:
      "Ved indirekte berøring er hovedforskjellen mellom TN og TT hvor feilstrømmen returnerer: i TN via nettets jordede nøytral (PEN/PE-system), i TT via lokal jordelektrode og jord. Dette bestemmer Zs, vernutløsningstid, feilsøkingsstrategi og hvilke målinger som er mest relevante — kjerneprinsipp på ELE3030.",
    concept:
      "TN: kort feilstrømvei via felles nettjord — effektiv for MCB. TT: feilstrøm via lokal RA — ofte høyere Zs, RCD sentralt. Begge har PE til utstyr — forskjellen er returvei til kilde, ikke «TN uten jordelektrode» eller «TT uten PE». Navnene er ikke interchangeable — funksjonen er forskjellig.",
    practical:
      "Montøren feilsøker jordfeil i vaskemaskin: i bolig (TN) sjekker han PE-kontinuitet og Zs mot nett. På hytte (TT) legger han vekt på RA, RCD og total feilstrøm — samme symptom, annen systemforståelse.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Forskjellen er kun navn» eller «TN har ingen jordelektrode» forveksler systemene. TN kan ha jordspyd for utjevning — men feilretur er via nett, ikke electrode alene.",
    wrong: {
      B: "TN har ofte jordelektrode (utjevning) — den er ikke «uten electrode». TT har alltid PE — påstanden om «TT uten PE» er feil.",
      C: "TN kan ha RCD der FEL/NEK krever det — det er ikke «aldri RCD». TT krever ikke IT-trafo — det er et annet system.",
      D: "TN og TT har identisk funksjon er grunnleggende feil — returvei er definisjonen av forskjellen.",
    },
    rule: "TN = feilretur via nett. TT = feilretur via lokal jord. Hvor returnerer feilstrømmen?",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om TN vs. TT ved indirekte berøring. Kandidaten skal peke på feilstrømmens returvei — nett vs. lokal electrode.",
      keywords:
        "«feilstrøm returnerer via nettets jordede nøytral» vs. «lokal jordelektrode og jord» er definisjonen.",
      traps:
        "«Kun navn» og «TN uten electrode / TT uten PE» er feil. «TN aldri RCD» og «TT krever IT» blander systemer.",
      elimination:
        "Steg 1: Spørsmålet ber om hovedforskjell ved indirekte berøring. Steg 2: Strikk «kun navn». Steg 3: Strikk electrode/PE-feil. Steg 4: Velg returvei nett vs. lokal jord.",
    },
  },

  J14: {
    whyCorrect:
      "I TN-S er N og PE aldri kombinert — det er ikke PEN i fordeling. Regler for PEN og splittpunkt i TN-C-S gjelder annerledes: TN-S har adskilte ledere fra transformator, ingen PEN i inntak som skal splittes. Montøren fra boligbakgrunn må ikke anta at «alt TN er likt».",
    concept:
      "TN-S: N ‖ PE separate fra kilde — industri/næringsbygg fra egen trafo. TN-C-S: PEN inn → splitt i hovedfordeling. TN-C: PEN hele veien (sjelden sluttbruker). «To ledere ekstra» oversimplifiserer — det er strukturelt forskjellig system uten PEN i fordelingsnettet. PEN-regler, RCD-plassering og splitt gjelder spesifikt TN-C-S-inntak.",
    practical:
      "Montøren bygger tavle i næringsbygg med TN-S fra trafo. Han splitter ikke PEN — det finnes ikke. N-skinne og PE-skinne er separate fra start; han kobler aldri N og PE sammen i underfordeling «som i bolig etter splitt».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «TN-S og TN-C-S er identiske etter hovedtavle» er feil — TN-S hadde aldri PEN. «TN-S tillater N og PE sammen i underfordeling» bryter TN-S-prinsippet like fullt som etter splitt i TN-C-S.",
    wrong: {
      B: "TN-S og TN-C-S er ikke identiske — TN-S har aldri hatt PEN i fordeling; splittpunkt-regler for TN-C-S gjelder ikke.",
      C: "TN-S krever ikke IT-trafo — det er fortsatt TN-system med jordet nøytral, bare med separate N og PE fra kilde.",
      D: "N og PE skal ikke sammen i underfordeling i noe TN-system — verken TN-S eller etter splitt i TN-C-S.",
    },
    rule: "TN-S: N + PE fra trafo — aldri PEN. TN-C-S: PEN inn → splitt. Ikke «alt TN likt».",
    examStrategy: {
      lookFor:
        "Scenario der montør oversimplifiserer TN-S som «TN-C-S med ekstra ledere». Kandidaten skal presisere at N og PE aldri kombineres i TN-S.",
      keywords:
        "«N og PE aldri kombinert», «ikke PEN i fordeling», «PEN/splitt gjelder annerledes enn TN-C-S».",
      traps:
        "«Identiske etter tavle» frister boligmontører. «IT-trafo nødvendig» og «N+PE sammen i underfordeling» er feil.",
      elimination:
        "Steg 1: TN-S = separate N/PE fra trafo. Steg 2: Strikk «identiske med TN-C-S». Steg 3: Strikk IT-trafo. Steg 4: Strikk N–PE sammen. Steg 5: Velg aldri kombinert i TN-S.",
    },
  },

  J15: {
    whyCorrect:
      "Lav sløyfeimpedans (Zs) gir høy feilstrøm (If ≈ U/Zs) som utløser MCB/vern innen tillatt tid ved jordfeil. Høy Zs gir for lav If og langsom eller manglende utkobling — kapsling kan stå spenningssatt. Zs er derfor kritisk i TN for automatisk utkobling etter NEK 400 kap. 411.",
    concept:
      "Zs = total impedans i feilløkke fase → feil → PE → tilbake via PEN/N. Zs måles ved verifikasjon (NEK 400-6) og sammenlignes med maksverdi for valgt vern (veiledende: B16 ≈ 2,88 Ω ved 230 V). Zs er ikke «bare jordelektrodens RA» — det er hele løkken. Gjelder TN, ikke «bare IT».",
    practical:
      "Montøren måler Zs = 1,2 Ω på B16-kurs — If ≈ 192 A, tilstrekkelig for rask utløsning. Han dokumenterer i målerapport etter FEL § 12. Høy Zs utløser undersøkelse av PE-kontinuitet, klemmer og kabel lengde — ikke bare «det er TN, så Zs spiller ingen rolle».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Zs måler kun jordelektrodens RA» eller «Zs gjelder bare IT» — kandidater forveksler RA (TT-fokus) med Zs (TN-hovedparameter for vernutløsning).",
    wrong: {
      B: "Zs er hele feilløkkens impedans — ikke bare RA på electrode. I TN er Zs hovedparameter for MCB-utløsning.",
      C: "Zs er sentralt i TN-system for vernutløsning — IT har annen feilstrategi, men Zs-spørsmålet i TN er ikke «bare IT».",
      D: "Høy Zs er ikke ønskelig — det gir lav feilstrøm og langsom utkobling, ikke energibesparelse.",
    },
    rule: "Zs lav → If høy → rask utkobling. If ≈ U/Zs. Verifiser Zs i TN — skille fra RA.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om hvorfor lav Zs er kritisk i TN. Kandidaten skal koble Zs til feilstrøm og vernutløsningstid.",
      keywords:
        "«lav Zs», «høy feilstrøm», «MCB utløser innen tillatt tid», «høy Zs langsom utkobling».",
      traps:
        "«Zs = RA» og «Zs bare IT» er hovedfeller. «Høy Zs ønskelig» er absurd men tester panikk.",
      elimination:
        "Steg 1: Zs → If → utkoblingstid. Steg 2: Strikk «Zs = RA». Steg 3: Strikk «bare IT». Steg 4: Strikk «høy Zs bra». Steg 5: Velg lav Zs for rask vern.",
    },
  },

  J16: {
    whyCorrect:
      "I typisk TN-C-S bolig er jordspyd/fundamentjord del av jordingsanlegget (utjevning, ekvipotential) koblet til HJK — men feilreturvei ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode. Elektrode er ikke pynt; den er heller ikke hovedreturvei som i TT.",
    concept:
      "TN feilstrøm: L → PE → PEN/N → transformator. Jordingsanlegg kobles til PE/HJK for utjevning mot jord og som del av total jordingsanlegg. Eksamensfelle: «jordspyd = all jordning» vs. «jordspyd = pynt». Sannheten er begge deler delvis feil — electrode har rolle, men PEN er hovedretur i TN.",
    practical:
      "Elevarbeider lærer at fundamentjord kobles til HJK og dokumenteres ved verifikasjon — samtidig som han forstår at Zs-måling reflekterer nett-returvei, ikke RA alene. Han feilsøker jordfeil via PE/PEN-logikk, ikke «alt går i spydet».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Jordspyd er alltid feilreturvei — PEN spiller ingen rolle» er motsatt feil av «spyd er pynt». Kandidaten må holde begge roller samtidig: electrode for anlegg, PEN for feilretur.",
    wrong: {
      B: "Jordspyd er ikke hovedfeilreturvei i TN — PEN/nettjord er. Electrode supplementerer jordingsanlegg, erstatter ikke PEN.",
      C: "TN-C-S har normalt jordelektrode koblet til HJK — påstanden om «aldri jordelektrode» er feil.",
      D: "Fundamentjord erstatter ikke PE-skinne — PE-skinne forgrener beskyttelsesjord til kurser; electrode kobles til HJK.",
    },
    rule: "TN: feilretur via PEN/nett. Jordspyd → HJK for anlegg/utjevning — ikke erstatning for PEN.",
    examStrategy: {
      lookFor:
        "Scenario der elev sier jordelektrode «bare er pynt» i TN. Kandidaten skal korrigere: electrode har rolle, men feilretur er via nett.",
      keywords:
        "«del av jordingsanlegg», «utjevning», «feilreturvei primært via PEN til nett», «ikke bare lokal electrode».",
      traps:
        "«Spyd = all jordning» og «spyd = pynt» er to ytterpunkter — riktig svar er begge deler. «Aldri electrode» og «erstatter PE-skinne» er feil.",
      elimination:
        "Steg 1: TN = PEN hovedretur. Steg 2: Electrode har rolle — strikk «pynt alene». Steg 3: Strikk «spyd = eneste retur». Steg 4: Velg begge: anlegg + PEN-retur.",
    },
  },

  J17: {
    whyCorrect:
      "PEN skal splittes til separate N og PE i hovedfordeling — splittpunktet der PEN deles er hjertet i TN-C-S. Etter splitt skal N og PE være adskilt hele veien ut i installasjonen — aldri kobles sammen igjen. Dette er kjernestoff ELE3030.",
    concept:
      "TN-C-S: PEN fra inntak → splitt i hovedfordeling → N-skinne + PE-skinne. PEN skal ikke fortsette som én leder til kurser etter tavle. PEN skal ikke splittes i hver stikk «for enkelhet» — ett klart splittpunkt. Nettstation er for tidlig; byggets hovedfordeling er riktig sted.",
    practical:
      "Montøren mottar 4-leder inntak (L, L, L, PEN) og etablerer splitt ved hovedbryter/inntakssikring: PEN inn, N ut på N-skinne, PE ut på PE-skinne koblet til HJK. Kurser får L+N+PE — aldri PEN videre.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «PEN skal aldri splittes — fortsett til alle kurser» er direkte motsatt av TN-C-S. Kandidater glemmer at splitt er obligatorisk, ikke valgfri.",
    wrong: {
      B: "Splitt i hver stikkontakt er feil — splitt skjer én gang i hovedfordeling, deretter N og PE adskilt.",
      C: "PEN skal splittes — å fortsette PEN til alle kurser er TN-C, ikke TN-C-S boligstandard.",
      D: "Splitt skjer i byggets hovedfordeling — ikke bare i nettstation. Montøren etablerer splittpunkt i tavle.",
    },
    rule: "TN-C-S: PEN inn → splitt i hovedfordeling → N + PE ut. Aldri PEN etter tavle.",
    examStrategy: {
      lookFor:
        "Spørsmål om hvor PEN splittes i TN-C-S bolig. Kandidaten skal svare hovedfordeling — ett splittpunkt.",
      keywords:
        "«hovedfordeling», «splittpunkt», «PEN deles», «deretter N og PE separate».",
      traps:
        "«Aldri splittes» er motsatt fasit. «Hver stikk» og «kun nettstation» er feil plassering.",
      elimination:
        "Steg 1: TN-C-S krever splitt. Steg 2: Strikk «aldri splitt». Steg 3: Strikk «hver stikk». Steg 4: Strikk nettstation alene. Steg 5: Velg hovedfordeling.",
    },
  },

  J18: {
    whyCorrect:
      "Etter splittpunkt skal N og PE være separate ledere — å videreføre PEN som grønn/gul til alle kurser bryter TN-C-S-prinsippet. Farge alene avgjør ikke funksjon: PEN før splitt har dobbelt ansvar (retur + feilstrøm), etter splitt skal det være ren PE til kurser og ren N på N-skinne.",
    concept:
      "PEN før splitt: kombinert nøytral og beskyttelsesjord. Etter splitt: 3-leder + faser med L, N, PE — aldri PEN i kurs. Grønn/gul farge på PEN-inntak forveksles med «det er PE» — montøren må forstå systempunkt, ikke bare farge. Unntak før splitt er spesielle tilfeller — generelt PEN stopper i tavle.",
    practical:
      "Montøren finner gammel tavle der PEN fortsettes som grønn/gul til kurser. Ved ombygging etablerer han korrekt splitt, N-skinne og PE-skinne, og trekker kurser med separate N (blå) og PE (grønn/gul) — ikke PEN videre.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Grønn/gul = PE, så det er OK» er klassisk fargefeil. PEN har PE-funksjon, men etter splitt skal det være adskilte ledere — farge før splitt er ikke «PE i kurs».",
    wrong: {
      B: "PEN skal ikke byttes til rød etter tavle — det skal splittes til N (blå) og PE (grønn/gul), ikke erstattes med fasefarge.",
      C: "Merking «PE» på PEN i kurs etter splitt endrer ikke at PEN i kurs er feil — funksjonen krever adskilte N og PE.",
      D: "Boligens størrelse endrer ikke TN-C-S-krav — feilen er like alvorlig under 50 m².",
    },
    rule: "Etter splitt: N + PE — aldri PEN i kurs. Farge ≠ funksjon før splitt.",
    examStrategy: {
      lookFor:
        "Scenario der montør viderefører PEN som grønn/gul til kurser. Kandidaten skal identifisere brudd på splittprinsippet.",
      keywords:
        "«PEN etter splitt skal være separate N og PE», «PEN videreført bryter TN-C-S», «grønn/gul farge ≠ PE i kurs».",
      traps:
        "«Farge = PE» er hovedfellen. «Bytt til rød» og «merket PE» løser ikke systemfeil. «Under 50 m² OK» er feil.",
      elimination:
        "Steg 1: Etter tavle = N + PE, ikke PEN. Steg 2: Strikk fargeargument. Steg 3: Strikk merking/fargebytte. Steg 4: Velg separate ledere.",
    },
  },

  J19: {
    whyCorrect:
      "PEN skal normalt ikke passere RCD (jordfeilvern) — RCD monteres etter splitt, på kurser med L, N og PE. PEN gjennom RCD gir feil drift fordi summert strøm aldri balanserer (PE-strøm og PEN-funksjon forvirrer sensoren). Typisk TN-C-S: splitt PEN ved tavle; RCD på utgående kurser der krav.",
    concept:
      "RCD måler differanse inn/ut på strømførende ledere den omfatter. PEN fører både arbeidsstrøm og feilstrøm — den skal ikke gjennom 30 mA RCD i inntak. Splittpunkt og RCD-plassering hører sammen i tavleoppsett. RCD erstatter ikke splitt — tvert imot forutsetter splitt at N og PE er adskilt der RCD sitter.",
    practical:
      "Montøren kobler hoved-RCD etter splitt på individuelle kurser (L+N+PE), ikke på PEN-inntak. PEN går til splittpunkt; derfra N til RCD-kurser og PE direkte til PE-skinne — aldri PEN gjennom RCD.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «PEN skal alltid gjennom 30 mA RCD i inntak» er vanlig feil — kandidater tror RCD «beskytter hele huset» ved å putte den på PEN.",
    wrong: {
      B: "PEN skal ikke gjennom 30 mA RCD i inntak — RCD etter splitt på kurser med L, N, PE.",
      C: "N og PE skal ikke kobles sammen etter RCD — det bryter TN-C-S og er farlig uansett.",
      D: "RCD erstatter ikke splittpunkt — splitt er obligatorisk i TN-C-S; RCD er tilleggsvern på kurser.",
    },
    rule: "PEN ikke gjennom RCD. Splitt først → RCD på L+N+PE-kurser der krav.",
    examStrategy: {
      lookFor:
        "Spørsmål om PEN og RCD. Kandidaten skal vite at PEN normalt ikke passerer RCD — splitt først.",
      keywords:
        "«PEN skal ikke passere RCD», «RCD etter splitt», «L, N og PE», «feil drift summen strømmer».",
      traps:
        "«PEN gjennom RCD i inntak» er hovedfellen. «N+PE etter RCD» og «RCD erstatter splitt» er også feil.",
      elimination:
        "Steg 1: PEN og RCD = nei. Steg 2: Strikk inntak-RCD på PEN. Steg 3: Strikk N–PE-kobling. Steg 4: Velg RCD etter splitt på kurser.",
    },
  },

  J20: {
    whyCorrect:
      "Bryter skal ikke plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med intakt PE gi farlige tilstander (spenning på kapsling via last). Bruk 2-pol bryter (L+N) eller kursvern for sikker utkobling. PE skal aldri brytes for «å slå av lyset».",
    concept:
      "NEK/FEL krever forsvarlig kobling — typisk bryter i L, eller 2-pol som bryter L og N. 1-pol i N alene: lampe kan fortsatt være spenningssatt via fase; ved visse feil kan PE/kapsling få farlig potensial. Bryter i PE er forbudt — brutt PE = ubeskyttet utstyr uten synlig tegn. Eksamensfelle: «bryter i N er trygt når PE er intakt».",
    practical:
      "Montøren skal montere bryter for belysning i underfordeling — han velger 2-pol bryter (L+N) eller plasserer bryter i L, aldri 1-pol i N alene. PE forblir uavbrutt hele veien.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Bryter i N er OK når PE er intakt» er den vanligste feilen — PE intakt hjelper ikke når N brytes og fase fortsatt er tilkoblet.",
    wrong: {
      B: "Bryter i N alene er ikke trygt selv med intakt PE — L kan fortsatt være spenningssatt og gi farlige tilstander.",
      C: "Bryter i PE er forbudt — PE skal aldri brytes; det fjerner beskyttelse uten at bruker merker det.",
      D: "N skal ikke fjernes fra belysning — belysning krever L og N for drift; PE er tillegg for beskyttelse, ikke erstatning for N.",
    },
    rule: "Aldri bryter i N alene. Aldri bryter i PE. Bruk 2-pol (L+N) eller bryter i L.",
    examStrategy: {
      lookFor:
        "Scenario med 1-pol bryter i N for «å slå av lyset helt». Kandidaten skal avvise — L kan fortsatt være aktiv.",
      keywords:
        "«bryter skal ikke i N alene», «N-brudd + L aktiv», «2-pol bryter eller kursvern», «PE intakt hjelper ikke».",
      traps:
        "«N-bryter OK med PE» er hovedfellen. «Bryter i PE bedre» er absurd men tester PE-regel. «Fjern N» er feil.",
      elimination:
        "Steg 1: Bryter i N alene = farlig. Steg 2: Strikk «OK med PE intakt». Steg 3: Strikk PE-bryter. Steg 4: Velg 2-pol eller kursvern.",
    },
  },
};
