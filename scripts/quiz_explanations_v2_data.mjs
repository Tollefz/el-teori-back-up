/** Sprint D — deep mikroleksjon data for Phase 1 quiz (questions 1–100) */

export const DEEP = {
  1: {
    whyCorrect:
      "Spenning er potensialforskjellen som driver ladning gjennom en krets, og den internasjonale SI-enheten er volt (V). På teoriprøven må kandidaten skille spenning fra strøm, motstand og effekt fordi hver størrelse har egen enhet og fysisk betydning. Volt brukes i målinger, merking av utstyr og dimensjonering av installasjoner.",
    concept:
      "Elektrisk spenning (U) beskriver energipotensialet per ladningsenhet mellom to punkter i en krets. Sammen med strøm, motstand og effekt utgjør spenning en av de fire grunnstørrelsene elektrikere arbeider med daglig. Symbol U, enhet volt (V). Høyere spenning betyr større drivkraft for strøm gjennom en gitt motstand.",
    practical:
      "Ved feilsøking på stikkontakt i stue måler montøren 230 V mellom fase (L) og nøytral (N) med godkjent spenningsprøver. Resultatet oppgis i volt. Feiltolkning av enheten kan føre til valg av feil vern eller utstyr dimensjonert for annen spenning.",
    examTrap:
      "Kandidater velger ofte ampere fordi de assosierer «elektrisitet» med strøm, eller watt fordi effekt står på apparater. Spørsmålet handler uttrykkelig om enhet for spenning — da er volt det eneste riktige svaret.",
    wrong: {
      B: "Ampere (A) er enheten for strøm — hvor mye ladning som passerer et punkt per sekund. B16-sikring angir 16 A, ikke volt.",
      C: "Ohm (Ω) måler motstand, altså hvor vanskelig det er for strøm å flyte. Motstand begrenser strøm ved gitt spenning etter Ohms lov.",
      D: "Watt (W) måler effekt — energiomsetning per sekund. Effekt beregnes som P = U × I, men er ikke spenningsenheten.",
    },
    rule: "Volt = spenning (U). Ampere = strøm. Ohm = motstand. Watt = effekt.",
  },
  2: {
    whyCorrect:
      "Norske boliganlegg får 230 V vekselstrøm mellom fase og nøytral (L–N) fra fordelingsnettet. Dette er standard nettspenning for stikkontakter, belysning og vanlige kurser. 400 V er fase–fase og gjelder spesialkurser som komfyr, ikke normal stikkontakt.",
    concept:
      "Nettspenning i bolig beskriver forholdet mellom faseleder og nøytralleder. I Norge er dette 230 V AC ved 50 Hz. Mellom to faser (L–L) er spenningen 400 V. Elektrikeren må kjenne begge for å velge riktig utstyr, tolke målinger og dimensjonere kurser korrekt.",
    practical:
      "Ved utskifting av stikkontakt på kjøkken forventer montøren 230 V mellom L og N. Komfyrkurs med tre faser kan ha 230 V fase–nøytral per fase, men spenning mellom L1 og L2 er 400 V — derfor skilles kursene i tavlen.",
    examTrap:
      "400 V er fristende fordi det også er norsk nettspenning, men det gjelder mellom to faser — ikke fase–nøytral i bolig. 110 V og 24 V er utenlandske eller styrespenninger, ikke hovednett.",
    wrong: {
      B: "400 V er spenning mellom to faser (L1–L2), brukt på komfyrkurs og industrimotorer — ikke standard fase–nøytral i bolig.",
      C: "110 V brukes i USA og Japan. Norge har 230 V som standard etter europeisk lavspenningsnivå.",
      D: "24 V er typisk styrespenning, dørklokke eller SELV — ikke nettspenning fra fordelingstavle til vanlige kurser.",
    },
    rule: "Bolig: 230 V L–N. 400 V L–L. Spør alltid mellom hvilke ledere.",
  },
  3: {
    whyCorrect:
      "Strøm (I) er ladningstransport per tidsenhet og måles i ampere (A). Sikringer, kabeldimensjonering og strømtang angir alle verdier i ampere. Spenning driver strømmen, men det er ampere som flyter i ledningene og som vern skal bryte ved feil.",
    concept:
      "Elektrisk strøm beskriver hvor mye elektrisk ladning som passerer et punkt i kretsen hvert sekund. Symbol I, enhet ampere (A). Strøm er den størrelsen som skaper varme i ledere, utløser vern og kan gi elektrisk sjokk. Den henger sammen med spenning og motstand via Ohms lov.",
    practical:
      "En belysningskurs med B10-automat tåler maksimalt 10 A kontinuerlig strøm. Montøren beregner lastens strøm ved P = U × I for å sjekke om kursen er riktig dimensjonert. Strømtang på kompressor i garasje viser faktisk forbruk i ampere.",
    examTrap:
      "Kandidater forveksler ofte strøm med spenning fordi begge «handler om elektrisitet». Husk: spørsmålet nevner ampere eksplisitt — da er svaret strøm, ikke spenning, motstand eller effekt.",
    wrong: {
      B: "Spenning måles i volt og beskriver potensialforskjell — drivkraften — ikke ladning per sekund.",
      C: "Motstand måles i ohm og beskriver hvor vanskelig strøm flyter, ikke selve strømmengden.",
      D: "Effekt måles i watt og er produktet av spenning og strøm (P = U × I), ikke grunnenheten for strøm.",
    },
    rule: "Ampere (A) = strøm (I). «Hvor mye som flyter» → alltid ampere.",
  },
  4: {
    whyCorrect:
      "Norsk fordelingsnett leverer vekselstrøm (AC) med 50 Hz frekvens til boliger og næringsbygg. AC gjør transformasjon og effektiv distribusjon mulig. Likestrøm finnes i batterier og elektronikk, men ikke som hovedform fra nettselskapet til installasjonen.",
    concept:
      "Vekselstrøm (AC) skifter retning periodisk — i Norge 50 ganger per sekund (50 Hz). Likestrøm (DC) flyter konstant i én retning. Norsk lavspenning er AC fordi hele distribusjonssystemet, transformatorer og de fleste forbrukere er dimensjonert for vekselstrøm.",
    practical:
      "Multimeter i AC-modus brukes for å måle 230 V på stikkontakt. Elektriske ovner, varmtvann og belysning i bolig er laget for 230 V AC. Solcelleinverter konverterer likestrøm fra paneler til AC før nettilkobling.",
    examTrap:
      "Kandidater velger likestrøm fordi batterier og elbiler bruker DC, men spørsmålet gjelder det norske fordelingsnettet — som alltid leverer vekselstrøm til lavspenningsinstallasjoner.",
    wrong: {
      B: "Likestrøm (DC) finnes i batterier, ladere og etter likeretting — ikke i hovednettet til boliginstallasjoner.",
      C: "Pulsstrøm er ikke standard nettform i norsk fordelingsnett. Nettet leverer sinusformet vekselstrøm.",
      D: "Nettet leverer definitivt elektrisk energi — alternativet «ingen av delene» er faktisk feil.",
    },
    rule: "Norsk nett = AC 50 Hz. DC = batteri, lader og elektronikk.",
  },
  5: {
    whyCorrect:
      "Ohms lov sier at spenning er produktet av strøm og motstand: U = I × R. Dette er grunnformelen for alle strømberegninger i resistive kretser. Kjenner du to av størrelsene, finner du den tredje. Teoriprøven tester denne fordi den ligger til grunn for dimensjonering og feilsøking.",
    concept:
      "Ohms lov beskriver forholdet mellom spenning (U), strøm (I) og motstand (R) i en krets. Ved konstant temperatur er spenningen proporsjonal med strømmen. Formelen U = I × R kan omformes til I = U/R og R = U/I. Loven gjelder for resistive laster i likestrøm og resistiv vekselstrøm.",
    practical:
      "Varmeovn med 23 Ω tilkoblet 230 V trekker I = 230/23 = 10 A. Montøren bruker Ohms lov for å beregne strøm ved feilsøking, verifisere last og kontrollere om sikring er riktig dimensjonert for kretsens motstand.",
    examTrap:
      "P = U × I er effektformelen — ofte forvekslet med Ohms lov på eksamen. Ohms lov handler kun om spenning, strøm og motstand — ikke effekt. Se etter U, I og R i formelen.",
    wrong: {
      B: "P = U × I er effektformelen, ikke Ohms lov. Effekt handler om energiomsetning, ikke U–I–R-forholdet.",
      C: "R = P × I er dimensjonsmessig feil. Motstand beregnes med R = U/I, ikke produktet av effekt og strøm.",
      D: "I = P × R er feil. Riktig strøm fra effekt er I = P/U, og fra Ohms lov er I = U/R.",
    },
    rule: "Ohms lov: U = I × R. Avled: I = U/R, R = U/I.",
  },
  6: {
    whyCorrect:
      "Med Ohms lov I = U/R får vi 230 V delt på 23 Ω, som gir nøyaktig 10 A. Dette er typisk eksamensregning med norske nettspenning og realistisk lastmotstand. Kandidaten må kunne dele spenning på motstand og tolke resultatet i ampere.",
    concept:
      "Strømberegning med Ohms lov krever at to størrelser er kjent. Her er spenning 230 V og motstand 23 Ω. Strømmen blir spenningen delt på motstanden. Resultatet uttrykkes i ampere og viser hvor mye strøm varmelasten trekker fra nettet ved full drift.",
    practical:
      "Elektrisk varmeovn eller vannvarmeelement med 23 Ω tilkoblet 230 V-kurs trekker 10 A. Montøren sjekker at B10 eller B13-automat er passende og at kabeldimensjon tåler strømmen uten overlast over tid.",
    examTrap:
      "Vanlig feil er å ta motstandsverdien 23 som strøm uten å regne, eller å multiplisere i stedet for å dele. Husk: I = U/R betyr spenning delt på motstand — ikke omvendt.",
    wrong: {
      B: "5 A er regnefeil, ofte fra feil divisor eller å dele på 46 i stedet for 23. Kontroller alltid at U/R gir riktig tall.",
      C: "23 A er klassisk eksamensfelle: kandidaten tar R-verdien direkte som strøm uten å bruke formelen I = U/R.",
      D: "230 A ville kreve motstand nær 1 Ω — det tilsvarer nesten kortslutning, ikke en normal varmelast på 23 Ω.",
    },
    rule: "Strøm = spenning ÷ motstand. 230 ÷ 23 = 10 A.",
  },
  7: {
    whyCorrect:
      "Fra I = U/R følger det at lavere motstand ved uendret spenning gir høyere strøm. Motstanden er nevneren i formelen — reduserer du den, øker resultatet. Dette forklarer inrush ved oppstart og den ekstreme strømmen ved kortslutning.",
    concept:
      "Forholdet mellom strøm og motstand er omvendt proporsjonalt når spenningen holdes konstant. Mindre motstand betyr lettere vei for ladningene, og strømmen øker tilsvarende. Dette er grunnleggende kretsfysikk som elektrikere bruker ved dimensjonering av vern og analyse av feil.",
    practical:
      "Glødetråden i gammel lyspære har lav motstand når den er kald — kortvarig høy inrush-strøm ved tænding. Ved kortslutning i kabel blir motstanden nær null og strømmen kan bli tusenvis av ampere før automat utløser.",
    examTrap:
      "Mange tror lavere motstand «begrenser» strømmen fordi de assosierer motstand med begrensning generelt. Men i Ohms lov er motstand i nevneren — lavere R gir høyere I ved samme spenning.",
    wrong: {
      B: "Strømmen reduseres bare hvis motstanden øker eller spenningen synker — ikke når R reduseres ved konstant spenning.",
      C: "Strømmen endres alltid når motstanden endres. «Uendret» gjelder bare når R og U begge er konstante.",
      D: "Null strøm oppstår ved åpen krets der motstanden tilnærmer seg uendelig — ikke ved redusert motstand.",
    },
    rule: "Samme spenning + lavere motstand = høyere strøm.",
  },
  8: {
    whyCorrect:
      "Kortslutning betyr at strømveien har svært lav impedans — ofte nær 0 Ω — mellom spenningssatte punkter. Da gir I = U/R ekstremt høy strøm. Vern må bryte raskt med magnetisk utløsning for å begrense skade og brannfare.",
    concept:
      "En kortslutning oppstår når fase og nøytral (eller fase og jord) kobles sammen med minimal motstand. Strømmen begrenses nesten bare av nettimpedans og kabelmotstand. Resultatet er farlig høy strøm, varmeutvikling og risiko for lysbue og brann.",
    practical:
      "Boret gjennom kabel i vegg kan koble fase til jordleder — kortslutning som utløser B16-automat på millisekunder. Montøren inspiserer skader, bytter kabel og verifiserer at vern har riktig kortslutningskapasitet.",
    examTrap:
      "Kandidater velger «høy motstand og lav strøm» fordi de tror kortslutning «stopper» strømmen. Motsatt: kortslutning gir maksimal strøm fordi motstanden er minimal.",
    wrong: {
      B: "Høy motstand og lav strøm beskriver normal last eller åpen krets — det motsatte av kortslutning.",
      C: "Kortslutning gir maksimal strøm i kretsen, ikke null strøm. Null strøm oppstår ved brudd i kretsen.",
      D: "Konstant effekt er ikke definisjonen av kortslutning. Ved kortslutning kan effekten bli enorm i kort tid før vern bryter.",
    },
    rule: "Kortslutning = nær null ohm → farlig høy strøm.",
  },
  9: {
    whyCorrect:
      "For resistiv belastning er grunnformelen for effekt P = U × I. Den gjelder likestrøm og resistiv vekselstrøm der cos φ ≈ 1. Effekten viser hvor mye energi som omsettes per sekund — avgjørende for dimensjonering av kurser og vern.",
    concept:
      "Effekt (P) måler energiomsetning per tidsenhet og uttrykkes i watt. For ren resistiv last er effekten produktet av spenning og strøm. Alternative formler er P = I²R og P = U²/R. Effekt skiller seg fra energi (Wh/kWh) som måler total forbruk over tid.",
    practical:
      "Varmekabler i bad med 2000 W på 230 V trekker I = P/U ≈ 8,7 A. Montøren velger B10 eller B13-automat og dimensjonerer kabel etter effektforbruket. Effektmåling med wattmeter bekrefter faktisk last.",
    examTrap:
      "P = U²/R og P = U/I forveksles ofte med grunnformelen. Spørsmålet ber om grunnformelen — da er P = U × I riktig. Husk også at P = U² × R er dimensjonsfeil (R skal være i nevner).",
    wrong: {
      B: "P = U/I er dimensjonsmessig feil. Effekt er produkt av spenning og strøm, ikke spenning delt på strøm.",
      C: "P = R × I er feil formel. Riktige varianter er P = I²R eller P = U²/R, der motstand inngår kvadrert.",
      D: "P = U² × R er feil — motstand skal stå i nevneren: P = U²/R, ikke multiplisert med R.",
    },
    rule: "Effekt: P = U × I. Også P = I²R og P = U²/R.",
  },
  10: {
    whyCorrect:
      "Energi er effekt ganger tid: E = P × t. 2000 W tilsvarer 2 kW. Over 2 timer gir det 2 kW × 2 h = 4 kWh. Dette er standard strømregningsenhet på faktura og det kandidaten må kunne beregne på teoriprøven.",
    concept:
      "Energiforbruk måler total elektrisk energi over en tidsperiode. Enheten er wattime (Wh) eller kilowattime (kWh). Sammenhengen E = P × t krever at effekt og tid bruker kompatible enheter — watt med timer, eller kilowatt med timer for kWh.",
    practical:
      "Varmtvannsbereder på 2000 W som går i 2 timer per dag bruker 4 kWh per oppvarmingssyklus. Montøren beregner årsforbruk for kunde og vurderer om kurs og sikring tåler tidsplanlagt drift uten overlast.",
    examTrap:
      "Kandidater glemmer å konvertere watt til kilowatt (2000 W = 2 kW) og svarer 2 kWh i stedet for 4 kWh. Eller de multipliserer 2000 × 2 direkte uten enhetskonvertering og får 4000 kWh.",
    wrong: {
      B: "2 kWh tilsvarer 2 kW i én time — her er tiden 2 timer, så energien dobles til 4 kWh.",
      C: "4000 kWh er regnefeil fra å multiplisere watt direkte med timer uten å konvertere til kilowatt først.",
      D: "1 kWh tilsvarer halvparten av beregnet energi — enten halv effekt eller halv tid, ikke begge.",
    },
    rule: "kWh = kW × timer. 2 kW × 2 t = 4 kWh.",
  },
  11: {
    whyCorrect:
      "Effekt måles i watt (W) og beskriver øyeblikkelig energiomsetning per sekund. Wattime (Wh) og kilowattime (kWh) måler energi over tid — en annen størrelse. På teoriprøven skilles dette konsekvent, og kandidaten må kjenne grunnenheten for effekt.",
    concept:
      "Effekt og energi er relaterte, men ulike størrelser. Effekt (P) forteller hvor raskt energi omsettes akkurat nå — enheten er watt. Energi (E) forteller total mengde over en periode — enheten er Wh eller kWh. Forholdet er E = P × t.",
    practical:
      "Ovn merket 2000 W har effekt på 2000 watt. Strømmåleren registrerer energi i kWh over tid. Montøren oppgir effekt i watt ved dimensjonering, men energiforbruk i kWh ved kalkyle av strømkostnader for kunde.",
    examTrap:
      "Wattime (Wh) forveksles ofte med watt fordi begge inneholder «watt». Wh er energi — watt er effekt. Se på spørsmålet: det spør om effekt, ikke energi over tid.",
    wrong: {
      B: "Wattime (Wh) er enhet for energi — effekt ganger tid — ikke for øyeblikks effekt. 1 Wh = 1 W i 1 time.",
      C: "Joule per sekund tilsvarer watt, men «joule per time» er ikke standard effektenhet i elektrofaget.",
      D: "Voltampere-time (VAh) brukes ved reaktiv last og skjev belastning — grunnenheten for effekt er watt.",
    },
    rule: "W = effekt nå. Wh og kWh = energi over tid.",
  },
  12: {
    whyCorrect:
      "Med P = U × I blir effekten 230 V multiplisert med 10 A, som gir 2300 W. Dette er typisk last på en 10 A-kurs og en regning elektrikere gjør daglig ved dimensjonering og kontroll av kursbelastning.",
    concept:
      "Effektberegning fra kjente spenning og strøm er en av de mest brukte formlene i praksis. Spenning i volt ganger strøm i ampere gir effekt i watt. Resultatet viser om en kurs med gitt sikring kan drive lasten uten overlast.",
    practical:
      "Kompressor på garasjekurs med 10 A målt strøm ved 230 V forbruker 2300 W. Montøren sammenligner med kursens maksimale kapasitet (2300 W ved 10 A) og vurderer om kabel og sikring er tilstrekkelig.",
    examTrap:
      "Desimalfeil gir 23 W eller 230 W — ofte fra å dele i stedet for å multiplisere, eller å flytte desimalen feil. 230 × 10 = 2300, ikke 230 eller 23.",
    wrong: {
      B: "23 W er 100 ganger for lite — typisk desimalfeil. Riktig produkt av 230 og 10 er 2300.",
      C: "230 W tilsvarer omtrent 1 A ved 230 V, ikke 10 A. Kandidaten har sannsynligvis delt i stedet for multiplisert.",
      D: "0,043 W er absurd lavt for en 10 A-kurs og viser invertert regning (I/U i stedet for U×I).",
    },
    rule: "230 V × 10 A = 2300 W.",
  },
  13: {
    whyCorrect:
      "I seriekobling er det bare én strømvei — strømmen må være lik gjennom alle elementer i kretsen. Dette følger av Kirchhoffs første lov om ladningsbevaring. Strømmen er den samme ved hvert punkt i en seriekoblet krets.",
    concept:
      "Seriekobling betyr at komponenter er koblet ende-til-ende slik at samme strøm passerer gjennom alle. Spenningen deles mellom elementene, men strømmen er identisk. Dette er motsatt av parallellkobling der spenningen er lik og strømmen deles.",
    practical:
      "Julelys (gammel type) i serie har samme strøm gjennom hver pære. Brytes én pære, blir kretsen åpen og strømmen stopper i hele kjeden. I boliginstallasjoner seriekobling av kurser er uaktuelt — men prinsippet gjelder for enkelte komponenter.",
    examTrap:
      "«Delt likt» forveksles med parallellkobling der strømmen fordeles. I serie er strømmen lik — det er spenningen som deles (med mindre motstandene er like).",
    wrong: {
      B: "Strøm deles likt i parallellkobling, ikke i serie. I serie er det spenningen som fordeles mellom elementene.",
      C: "Strøm er null bare ved åpen krets. I lukket seriekobling flyter strøm — den er lik overalt.",
      D: "Strøm avhenger av både spenning og motstand (I = U/R), ikke av spenning alene.",
    },
    rule: "Serie: samme strøm overalt. Parallell: samme spenning over grener.",
  },
  14: {
    whyCorrect:
      "I parallellkobling er alle grener koblet mellom samme to punkter, og spenningen over hver gren er identisk. Dette er grunnlaget for boliginstallasjoner der hver kurs får 230 V uavhengig av andre kurser.",
    concept:
      "Parallellkobling betyr at komponenter deler samme tilkoblingspunkter. Spenningen er lik over alle grener, mens strømmen fordeler seg etter hver gres motstand. Total strøm er summen av grenstrømmene. I bolig er dette standard for kurser fra fordelingstavle.",
    practical:
      "Stikkontakt og lampe på samme kurs i stue er parallelt koblet — begge får 230 V L–N. Slås én av, påvirker det ikke spenningen til den andre. Montøren tegner parallellkobling i enlinjeskjema for hver kurs.",
    examTrap:
      "Kandidater tror spenning «deles» i parallell fordi de husker at noe deles i kretser. I parallell deles strømmen — spenningen er den samme over alle grener.",
    wrong: {
      B: "Spenning deles i seriekobling, ikke parallell. I serie summeres spenningene over elementene.",
      C: "0 V oppstår bare ved brudd eller avkobling — ikke i normal parallellkoblet krets med spenning.",
      D: "Spenninger summeres i seriekobling. I parallell er spenningen lik, ikke summert.",
    },
    rule: "Parallell = samme spenning. Serie = samme strøm.",
  },
  15: {
    whyCorrect:
      "Boligkurser er normalt parallelle fra fordelingstavle — hver kurs får 230 V L–N uavhengig. Én kurs kan slås ut uten at alle mister spenning. Dette er standard praksis i alle norske boliginstallasjoner etter NEK 400.",
    concept:
      "Parallellkobling av kurser betyr at hver kurs er en egen gren fra sikring til last. Kurser deler spenning men har uavhengig strømvei. Seriekobling av boligkurser ville vært upraktisk og farlig — alle laster ville påvirket hverandre.",
    practical:
      "I fordelingstavle har hver kurs egen automat (f.eks. B16 for stue, B10 for bad). Komfyrkurs, belysning og stikk er parallelle grener. Feil på én kurs slår bare ut den kursens sikring — ikke hele boligen.",
    examTrap:
      "Seriekobling velges fordi kandidaten husser serie fra julelys eller teorioppgaver. I bolig er kurser alltid parallelle — det er NEK 400-praksis og grunnleggende installasjonskunnskap.",
    wrong: {
      B: "Seriekobling av boligkurser ville gitt spenningsdeling og felles strømgrense — uaktuelt og farlig i praksis.",
      C: "«Blandet serie kun» finnes ikke som standard boligpraksis. Alle kurser er parallelle fra tavle.",
      D: "Serie alene ville slått ut hele kjeden ved én feil — upraktisk for bolig med mange uavhengige laster.",
    },
    rule: "Boligkurser = parallelt fra fordelingstavle.",
  },
  16: {
    whyCorrect:
      "I seriekobling summeres motstandene: R_total = R1 + R2 + R3 + ... Flere motstander i serie gir høyere totalmotstand fordi strømmen må gjennom alle. Dette er grunnleggende for feilsøking og kretsanalyse.",
    concept:
      "Seriekoblet totalmotstand øker fordi hver motstand bidrar til å begrense strømmen. Jo flere elementer i serie, desto vanskeligere for strømmen å flyte. Motsatt synker totalmotstand i parallellkobling fordi strømmen får flere parallelle veier.",
    practical:
      "To varmeovner i serie (sjelden i bolig, men i teori) med 10 Ω og 15 Ω gir R_total = 25 Ω. Lavere totalstrøm enn ved parallell. Montøren bruker dette ved analyse av kretser og beregning av spenningsfall.",
    examTrap:
      "Kandidater velger «synker» fordi de forveksler serie med parallell. I parallell synker R — i serie øker den. Husk: serie = summering av motstander.",
    wrong: {
      B: "Motstand synker i parallellkobling, ikke serie. I parallell gir flere grener lavere totalmotstand.",
      C: "R = 0 bare ved ideell kortslutning uten last. Normal serie har alltid positiv totalmotstand.",
      D: "Totalmotstand avhenger alltid av antall og verdi på motstandene — aldri uavhengig av dem.",
    },
    rule: "Serie: R summeres. Parallell: 1/R_total = 1/R1 + 1/R2.",
  },
  17: {
    whyCorrect:
      "Enlinjeskjema gir oversikt over kretser, komponenter og vern — den elektriske sammenhengen i anlegget. Det viser ikke fysisk plassering i bygget, men hvordan alt er koblet elektrisk. Dette er standard dokumentasjon i elektrofaget.",
    concept:
      "Enlinjeskjema er et forenklet kretsskjema som viser hovedstrømveier fra inntak via vern til kurser og laster. Symboler representerer komponenter, og linjer viser elektriske forbindelser. Det er grunnlaget for planlegging, installasjon og feilsøking.",
    practical:
      "Montøren leser enlinjeskjema i fordelingstavle for å finne hvilken automat som beskytter badkursen. Skjemaet viser B16-automat, 30 mA jordfeilvern og kurs til våtrom — uten å vise at tavlen står i gangen.",
    examTrap:
      "Fysisk plassering forveksles med enlinjeskjema fordi begge «viser noe om anlegget». Plassering hører til plantegning — enlinje viser elektrisk sammenheng og kobling.",
    wrong: {
      B: "Fysisk plassering vises i installasjonstegning eller plantegning — ikke i enlinjeskjema.",
      C: "Jordingsmotstand dokumenteres i målerapport og protokoll — ikke som hovedformål i enlinjeskjema.",
      D: "Priser og kostnader hører til anbud og økonomi — ikke til tekniske kretsskjemaer.",
    },
    rule: "Enlinje = hva er koblet til hva, elektrisk.",
  },
  18: {
    whyCorrect:
      "Normal strømvei i en enkel krets går fra fase (L) via lasten til nøytral (N). PE (beskyttelsesjord) skal ikke bære arbeidsstrøm under normal drift. Dette er grunnleggende for forståelse av kretser og sikker arbeidsmetode.",
    concept:
      "Arbeidsstrømmen er den strømmen som går gjennom lasten og utfører arbeid. Den krever en lukket krets fra spenningssatt leder (L) tilbake via nøytral (N). PE gir beskyttelsesjording ved feil, men er ikke del av normal strømvei.",
    practical:
      "Lampe i stue: strøm fra L via lyspære til N. Montøren måler spenning L–N og strøm i faseleder. PE er tilkoblet lampearmatur for feilbeskyttelse, men bærer ikke strøm under normal drift.",
    examTrap:
      "PE forveksles med strømvei fordi «jord» høres relevant ut. PE er beskyttelse — arbeidsstrøm går L → last → N, aldri L → PE under normal drift.",
    wrong: {
      B: "N til PE uten last er feil kobling. PE skal ikke brukes som arbeidsleder — det bryter TN-prinsippet.",
      C: "PE til L direkte er kortslutning eller jordfeil — ikke normal strømvei.",
      D: "«Jord til jord» er ikke definert arbeidsstrømvei i elektriske installasjoner.",
    },
    rule: "Arbeidsstrøm: L → last → N. PE = beskyttelse ved feil.",
  },
  19: {
    whyCorrect:
      "Bryter skal plasseres i faseleder (L) slik at lasten blir spenningsløs ved avstenging. Bryter kun i nøytral etterlater fase spenningssatt — livsfarlig ved vedlikehold. Dette er grunnleggende sikkerhetsregel i alle installasjoner.",
    concept:
      "Bryterens oppgave er å bryte strømtilførselen til lasten. Plassering i fase sikrer at både bryter og last er spenningsløse mot nøytral ved av. Bryter i nøytral alene etterlater fase spenningssatt på last og ledninger — alvorlig sikkerhetsbrudd.",
    practical:
      "Ved montering av bryter til taklampe kobles den alltid i faseleder — aldri kun i nøytral. Montøren verifiserer med spenningsprøver at L er brutt ved av, før arbeid på armatur.",
    examTrap:
      "Nøytral-bryter velges fordi det «slår av strømmen» til lampen. Lampen slukker, men fase kan fortsatt være spenningssatt inne i bryter og armatur — livsfarlig ved berøring.",
    wrong: {
      B: "Bryter kun i nøytral etterlater fase spenningssatt — forbudt som eneste avstenging etter NEK 400.",
      C: "PE skal aldri brytes for normal av/på-betjening. PE er permanent beskyttelsesjord.",
      D: "PEN splittes til N og PE i inntak. Bryter plasseres i L — ikke i PEN etter splitt som eneste sikring.",
    },
    rule: "Bryter alltid i fase (L) — aldri kun i nøytral.",
  },
  20: {
    whyCorrect:
      "Kretsskjema viser elektrisk sammenheng mellom komponenter — symboler og forbindelser — ikke nødvendigvis fysisk plassering i rommet. Skjema og virkelighet kan ha helt ulik rekkefølge. Dette er grunnleggende for å lese og tegne dokumentasjon.",
    concept:
      "Kretsskjema er abstrakt representasjon av et elektrisk anlegg. Det fokuserer på hvordan komponenter er koblet, ikke hvor de står fysisk. Enlinjeskjema, koblingsskjema og oppbygningsskjema er ulike typer med ulike formål.",
    practical:
      "Koblingsskjema for stikkontakt viser L, N og PE tilkoblet — uavhengig av om stikket sitter i vegg ved gulv eller benk. Montøren følger skjemaet for kobling, og plantegning for fysisk plassering.",
    examTrap:
      "Romplassering forveksles med kretsskjema fordi begge er «tegninger». Plantegning viser hvor — kretsskjema viser hvordan det er koblet elektrisk.",
    wrong: {
      B: "Romplassering vises i plantegning eller installasjonstegning — ikke i kretsskjema.",
      C: "Kabelpris og materialkostnader hører til anbudsunderlag — ikke kretsskjema.",
      D: "Arbeidstid og produksjon planlegges i prosjektledelse — ikke i tekniske kretsskjemaer.",
    },
    rule: "Skjema viser elektrisk sammenheng — ikke fysisk plassering.",
  },
  21: {
    whyCorrect:
      "Risikovurdering skal identifisere farer og velge tiltak før arbeid starter — ikke etter ulykken. Det er grunnlaget for trygg utførelse og del av internkontroll (K01). Uten risikovurdering kan montøren ikke vite hvilke tiltak som trengs.",
    concept:
      "Risikovurdering er en systematisk prosess der farer kartlegges, risiko vurderes og tiltak velges for å redusere risiko til akseptabelt nivå. Den skal gjøres før arbeid ved spenning eller spenningsløst, og dokumenteres som del av HMS-arbeidet.",
    practical:
      "Før arbeid i gammel fordelingstavle vurderer montøren risiko for spenningssatte deler, manglende merking og ukjent kobling. Tiltak: avspenning, sikring, spenningsprøver og verktøy med isolasjon. Vurderingen noteres i arbeidsordre.",
    examTrap:
      "Kandidater tror vern i tavle «er nok» og at risikovurdering handler om utstyr — ikke arbeidsmetode. Risikovurdering gjelder den konkrete arbeidsoppgaven og farer ved utførelse.",
    wrong: {
      B: "Å unngå dokumentasjon er motsatt av kravet. Risikovurdering skal dokumenteres for sporbarhet og internkontroll.",
      C: "Arbeid ved spenning er unntak — ikke formålet med risikovurdering. Hovedregel er spenningsløst arbeid.",
      D: "Vern i tavle beskytter anlegget, men erstatter ikke risikovurdering av arbeidsmetode og arbeidsmiljø.",
    },
    rule: "Risikovurdering før arbeid: identifiser farer, velg tiltak.",
  },
  22: {
    whyCorrect:
      "Risiko vurderes som kombinasjon av sannsynlighet for at noe skjer og konsekvens hvis det skjer. Lav sannsynlighet med høy konsekvens kan fortsatt kreve tiltak. Dette er standard risikomodell i HMS og internkontroll.",
    concept:
      "Risiko er ikke én enkelt faktor — det er produktet av to dimensjoner. Sannsynlighet beskriver hvor ofte noe kan inntreffe. Konsekvens beskriver hvor alvorlig utfallet er. Elektrisk sjokk har høy konsekvens selv ved lav sannsynlighet.",
    practical:
      "Arbeid nær spenningssatt skap i tavlerom: sannsynlighet lav med gode rutiner, men konsekvens dødsfall. Tiltak: avspenning, LOTO, spenningsprøver. Risikovurdering dokumenterer begge dimensjoner og valgte tiltak.",
    examTrap:
      "Spenning og strøm velges fordi de er «elektriske størrelser» — men spørsmålet handler om risikomodell, ikke fysikk. Risiko = sannsynlighet × konsekvens.",
    wrong: {
      B: "Spenning og strøm er fysiske størrelser i kretser — ikke definisjonen av risiko i HMS-sammenheng.",
      C: "Kabel og vern er tiltak som reduserer risiko — ikke selve definisjonen av risiko.",
      D: "Pris og tid er økonomiske faktorer — ikke risikovurderingens to dimensjoner.",
    },
    rule: "Risiko = sannsynlighet × konsekvens.",
  },
  23: {
    whyCorrect:
      "Typiske farer ved elektroarbeid er elektrisk sjokk, brann og lysbue. Disse adresseres i risikovurdering, FSE og FEL. Kandidaten må kjenne de reelle farene — ikke administrative eller kosmetiske problemer.",
    concept:
      "Elektrofaget har særskilte farer knyttet til spenning, strøm og energi. Elektrisk sjokk kan gi hjertestans og forbrenninger. Brann og lysbue oppstår ved kortslutning, overlast og feilkobling. Risikovurdering skal identifisere og redusere disse.",
    practical:
      "Ved kobling i tett tavle vurderes risiko for lysbue ved kortslutning og berøring av spenningssatte deler. Tiltak: avspenning, verktøy med isolasjon, vernebriller og riktig arbeidsrekkefølge.",
    examTrap:
      "Ergonomi velges fordi det er HMS — men spørsmålet spør om typisk elektrofare. Sjokk og brann er de sentrale farene, ikke ryggplager eller forsinkelser.",
    wrong: {
      B: "Ergonomiske belastninger er HMS-tema, men spørsmålet handler om typisk elektrisk fare — sjokk og brann.",
      C: "Administrative forsinkelser er ikke sikkerhetsfare i risikovurdering av elektroarbeid.",
      D: "Kosmetiske skader på utstyr er ikke typisk hovedfare — sjokk og brann er livstruende.",
    },
    rule: "Elektrofarer: sjokk, brann og lysbue.",
  },
  24: {
    whyCorrect:
      "Risikovurdering skal dokumenteres for sporbarhet og etterprøvbarhet i internkontroll (K01). Muntlig vurdering uten logg holder ikke ved tilsyn eller etter hendelse. Dokumentasjon viser at rutiner er fulgt.",
    concept:
      "Dokumentert risikovurdering er bevis på at bedriften har vurdert farer systematisk. Den kan kreves ved tilsyn, reklamasjon eller ulykkesetterforskning. Internkontroll krever skriftlighet — ikke bare muntlig avtale.",
    practical:
      "Montøren fyller ut risikovurderingsskjema før arbeid i eksisterende anlegg: identifiserte farer, tiltak og signatur. Skjema arkiveres i prosjektmappe og kan fremvises ved tilsyn fra Arbeidstilsynet.",
    examTrap:
      "«Rutineoppgaver» unntas ofte feilaktig fra dokumentasjonskrav. Selv enkle oppgaver krever vurdering — og viktige funn skal dokumenteres.",
    wrong: {
      B: "Kun muntlig uten etterprøvbarhet bryter internkontroll. Dokumentasjon skal være skriftlig og sporbar.",
      C: "Vern i tavle erstatter ikke risikovurdering av den konkrete arbeidsoppgaven og arbeidsmetoden.",
      D: "Rutineoppgaver krever også vurdering. «Vi gjør det alltid sånn» må dokumenteres som del av systematisk HMS.",
    },
    rule: "Risikovurdering skal dokumenteres — skriftlig og sporbar.",
  },
  25: {
    whyCorrect:
      "Hovedregelen for arbeid i elektriske anlegg er spenningsløst arbeid — i henhold til FSE og FEL. Arbeid ved spenning er unntak som krever særskilte rutiner, risikovurdering og dokumentert kompetanse.",
    concept:
      "Spenningsløst arbeid betyr at anlegget er avspent, sikret mot gjeninnkobling og verifisert spenningsløst før berøring. Dette er den tryggeste metoden og skal brukes som standard. Unntak krever skriftlig tillatelse og spesialrutiner.",
    practical:
      "Ved bytte av stikkontakt slår montøren av kurs i tavle, låser med LOTO, måler med spenningsprøver at L og N er spenningsløse — før demontering. Ingen berøring av ledere uten verifisering.",
    examTrap:
      "Arbeid ved spenning velges fordi det «går raskere» — men det er unntak, ikke hovedregel. Teoriprøven tester at kandidaten kjenner hovedregelen: spenningsløst.",
    wrong: {
      B: "Arbeid ved spenning er unntak med særskilte krav — ikke hovedregel eller standard praksis.",
      C: "Verktøy alene erstatter ikke spenningsløs metode. Isolerte verktøy brukes ved unntak, ikke som standard.",
      D: "HMS kreves alltid — arbeid uten HMS er ikke et alternativ i noen situasjon.",
    },
    rule: "Hovedregel: spenningsløst arbeid. Ved spenning = unntak.",
  },
  26: {
    whyCorrect:
      "Før berøring av ledere skal du avspenne, sikre mot gjeninnkobling og verifisere spenningsløst med godkjent spenningsprøver. Fem-stegs-regelen er grunnlaget for sikker arbeidsmetode. Lysbryter alene er ikke tilstrekkelig.",
    concept:
      "Verifisering av spenningsløs tilstand er obligatorisk før berøring av ledere. Rekkefølgen er: avspenn, sikre (LOTO), verifiser spenningsløst, jord og kortslut (ved behov), dekk til. Spenningsprøver skal testes på kjent spenning før og etter måling.",
    practical:
      "Montøren slår av B16 for stuekurs, henger LOTO-skilt på tavle, måler mellom L–N og L–PE med spenningsprøver — null volt bekreftet — før kobling av ny lampe. Ingen antakelser om at bryter har slått av riktig kurs.",
    examTrap:
      "Lysbryter velges fordi lampen slukker — men bryter kan være feil koblet, eller det kan være flere kilder. Alltid avspenn i tavle og verifiser med spenningsprøver.",
    wrong: {
      B: "Kun lysbryter gir ingen sikring mot feilkobling, feil kurs eller spenning fra annen fase.",
      C: "Å anta at kursen er død uten måling har forårsaket alvorlige ulykker — alltid verifiser.",
      D: "Isolasjonsmåling på live anlegg er feil rekkefølge og farlig. Først avspenn, deretter mål.",
    },
    rule: "Avspenn → sikre → mål spenningsløst før berøring.",
  },
  27: {
    whyCorrect:
      "Arbeid ved spenning er unntak som krever særskilte rutiner, risikovurdering og dokumentert kompetanse. Det er ikke standard for alle, og ikke tillatt uten oppfylte vilkår. FSE og FEL regulerer unntakene strengt.",
    concept:
      "Unntak fra spenningsløst arbeid gjelder situasjoner der avspenning er umulig eller urimelig vanskelig — f.eks. måling i drift. Da kreves skriftlige rutiner, spesialverktøy, opplæring og risikovurdering. Generell tillatelse finnes ikke.",
    practical:
      "Måling av spenning i drift på industrielt anlegg kan kreves med isolerte verktøy og to montører — etter skriftlig risikovurdering og godkjent rutine. Ikke noe alle kan gjøre med vanlig verktøy.",
    examTrap:
      "«Alle med isolerte verktøy» velges fordi verktøy virker beskyttende — men unntak krever rutiner, kompetanse og tillatelse — ikke bare verktøy.",
    wrong: {
      B: "Arbeid ved spenning uten krav bryter FSE. Unntak har strenge vilkår — ikke fri adgang.",
      C: "Isolerte verktøy alene gir ikke generell tillatelse til arbeid ved spenning for alle.",
      D: "Normal praksis uten risikovurdering er forbudt. Unntak krever alltid dokumentert vurdering.",
    },
    rule: "Ved spenning = unntak med rutine og kompetanse.",
  },
  28: {
    whyCorrect:
      "Bryter i stue garanterer ikke at anlegget er spenningsløst. Feilkobling, feil kurs eller flere spenningskilder kan gi spenning på ledere selv om lyset er av. Alltid avspenn i tavle og verifiser med spenningsprøver.",
    concept:
      "En bryter bryter strømtilførselen til lasten — men feil i kobling, delt nøytral eller krysskobling kan etterlate spenning. «Lys av» betyr ikke «spenningsløst». Verifisering med måleinstrument er obligatorisk før berøring.",
    practical:
      "Montøren skal bytte stikk i stue. Bryter slått av, men spenningsprøver viser 230 V på L — feilkobling i veggboks. Arbeid utsettes til kurs er avspent i tavle og verifisert spenningsløst.",
    examTrap:
      "«Lyset er av» velges fordi det virker logisk — men spørsmålet handler om spenningsløst anlegg, ikke synlig lys. Spenning kan være til stede uten at lampen lyser.",
    wrong: {
      B: "Lyset av betyr ikke at alle ledere er spenningsløse — fase kan fortsatt være spenningssatt.",
      C: "Mørkt rom betyr ikke sikker kurs. Spenning er usynlig — måles med spenningsprøver.",
      D: "At bryteren ser pen ut er irrelevant for om anlegget er spenningsløst.",
    },
    rule: "Bryter av ≠ verifisert spenningsløst. Mål alltid.",
  },
  29: {
    whyCorrect:
      "Internkontroll innebærer at bedriften systematisk kartlegger farer og har rutiner for å forebygge skader. Det er proaktivt HMS-arbeid (K01) — ikke reaktivt etter ulykker. Bedriften har ansvar for system og oppfølging.",
    concept:
      "Internkontroll er bedriftens system for å sikre at lover og forskrifter overholdes. Det inkluderer risikovurdering, rutiner, opplæring og dokumentasjon. Målet er å forebygge — ikke bare reagere på hendelser.",
    practical:
      "Elvirksomheten har rutine for risikovurdering før arbeid i tavle, årlig vernerunde og opplæring i FSE. Nye montører får innføring i rutiner. Avvik registreres og følges opp systematisk.",
    examTrap:
      "«Kun etter ulykker» velges fordi dokumentasjon ofte skrives etter hendelser — men internkontroll er proaktivt og systematisk, ikke reaktivt.",
    wrong: {
      B: "Kun dokumentere etter ulykker er reaktivt — internkontroll krever forebyggende systematisk arbeid.",
      C: "HMS er bedriftens ansvar — ikke noe som overlates helt til den enkelte montør uten rutiner.",
      D: "Leverandørmanualer supplerer — men erstatter ikke bedriftens egne rutiner og internkontroll.",
    },
    rule: "Internkontroll = systematisk kartlegging og rutiner.",
  },
  30: {
    whyCorrect:
      "FEL sier hva som skal oppfylles — lovkrav og minstekrav. Internkontroll sier hvordan bedriften gjør det i praksis — rutiner, prosedyrer og dokumentasjon. FEL er ekstern norm; internkontroll er intern implementering.",
    concept:
      "Forskrift og internkontroll har ulike roller. FEL definerer krav til elektriske anlegg. Internkontroll beskriver bedriftens system for å oppfylle kravene — inkludert HMS, opplæring og etterlevelse. Begge er nødvendige.",
    practical:
      "FEL krever spenningsløst arbeid. Bedriftens internkontroll beskriver fem-stegs-prosedyre, LOTO-skjema og opplæring. Montøren følger bedriftens rutine som implementerer FEL-kravet. Ved tilsyn fremvises rutinedokumentasjon som systematisk bevis på etterlevelse av FEL-krav i praksis på alle arbeidssteder og prosjekter i bedriften over tid.",
    examTrap:
      "«Ingenting» velges fordi internkontroll kan virke abstrakt — men den sier definitivt hvordan bedriften oppfyller krav i praksis.",
    wrong: {
      B: "Pris er ikke forskjellen mellom FEL og internkontroll — det handler om krav versus implementering.",
      C: "Farge på verktøy er irrelevant for forholdet mellom forskrift og internkontroll.",
      D: "Internkontroll sier definitivt noe — den beskriver hvordan bedriften oppfyller krav i praksis.",
    },
    rule: "FEL = krav. Internkontroll = hvordan i praksis.",
  },
  31: {
    whyCorrect:
      "HMS står for Helse, Miljø og Sikkerhet — det overordnede begrepet for arbeidsmiljøarbeid i Norge. Det omfatter fysisk og psykisk helse, miljøpåvirkning og sikkerhet mot skader. K01 og internkontroll bygger på HMS.",
    concept:
      "HMS er rammeverket for systematisk arbeid med arbeidsmiljø. Helse dekker fysisk og psykisk belastning. Miljø dekker utslipp og avfall. Sikkerhet dekker forebygging av ulykker og skader. Elektrobransjen har sterkt fokus på sikkerhet.",
    practical:
      "Bedriftens HMS-rutiner omfatter vernerunder, risikovurdering ved elektroarbeid, avfallshåndtering av kabel og emballasje, og oppfølging av montørers helse ved ergonomisk belastning. Montøren melder avvik i HMS-systemet etter hendelser på anlegg og deltar i årlig opplæring i sikker arbeidsmetode på byggeplass og tavlerom.",
    examTrap:
      "Fabrikkerte forkortelser som «Høy spenning og motstand» eller «Hurtig montasje standard» fanges kandidater som gjettar — HMS er etablert og står for Helse, Miljø og Sikkerhet.",
    wrong: {
      B: "«Høy spenning og motstand» er fabrikkert — ikke riktig forklaring av HMS.",
      C: "«Hurtig montasje standard» finnes ikke — HMS er etablert norsk og internasjonal forkortelse.",
      D: "«Hovedsikring og måler» er feil — HMS handler om arbeidsmiljø, ikke tekniske komponenter.",
    },
    rule: "HMS = Helse, Miljø og Sikkerhet.",
  },
  32: {
    whyCorrect:
      "Dokumentasjon av arbeidsoppdrag viser at rutiner er fulgt — viktig ved tilsyn, reklamasjon og læring. Den underbygger K01 og K20. Uten dokumentasjon er det vanskelig å bevise etterlevelse av krav og rutiner.",
    concept:
      "Dokumentasjon er bevis på systematisk arbeid. Den kan inkludere risikovurdering, målerapporter, samsvarserklæring og arbeidsordre. Ved tilsyn eller tvist kan dokumentasjon vise at bedriften har fulgt god praksis.",
    practical:
      "Etter installasjon av ny kurs dokumenteres koblingsskjema, måleresultater og samsvarserklæring. Ved reklamasjon kan montøren vise at rutiner ble fulgt og at anlegget oppfyller krav.",
    examTrap:
      "«Erstatter opplæring» velges fordi dokumentasjon og opplæring begge er HMS — men dokumentasjon viser etterlevelse, den erstatter ikke opplæring.",
    wrong: {
      B: "Dokumentasjon supplerer opplæring — den erstatter ikke behov for kompetanse og trening.",
      C: "FEL-krav forblir uansett — dokumentasjon viser etterlevelse, ikke at krav er overflødige.",
      D: "Dokumentasjon er mer enn salgsargument — den er juridisk og kvalitetssikrende bevis.",
    },
    rule: "Dokumentasjon = bevis på at rutiner er fulgt.",
  },
  33: {
    whyCorrect:
      "PPE står for personlig verneutstyr — hansker, hjelm, vernesko, vernebriller og annet utstyr som beskytter den enkelte. Det er siste forsvarslinje etter tekniske og organisatoriske tiltak. K04 omfatter riktig bruk av PPE.",
    concept:
      "Personlig verneutstyr (PPE) beskytter brukeren mot identifiserte farer. Det skal velges etter risikovurdering og brukes korrekt. PPE erstatter ikke spenningsløst arbeid eller andre tiltak — det supplerer dem.",
    practical:
      "Ved arbeid i tavle bruker montøren vernebriller mot lysbue, vernesko og isolerte hansker (ved unntak). Hansker for kutt ved kabelarbeid. Alt inspiseres før bruk.",
    examTrap:
      "Fabrikkerte forkortelser fanger gjettende kandidater. PPE er etablert internasjonalt og betyr personlig verneutstyr — ikke tekniske begreper som parallell effekt.",
    wrong: {
      B: "«Potensiell parallell effekt» er fabrikkert — ikke riktig forklaring av PPE.",
      C: "«Primær parallell enhet» finnes ikke — PPE er personlig verneutstyr.",
      D: "«Permanent pen jording» er feil — PPE beskytter personen, ikke jordingsprinsippet.",
    },
    rule: "PPE = personlig verneutstyr. Siste forsvarslinje.",
  },
  34: {
    whyCorrect:
      "Vanlige arbeidshansker beskytter mot kutt og mekanisk skade — ikke primært mot elektrisk sjokk ved spenning. PPE erstatter ikke spenningsløst arbeid. Elektrisk beskyttelse krever spesialhansker og riktig spenningsklasse.",
    concept:
      "Hansker har ulike beskyttelsesfunksjoner. Mekaniske hansker beskytter mot kutt og slitasje. Elektrisk isolasjon krever hansker testet og merket for spenning — og brukes kun ved godkjent unntak. Vanlige hansker gir falsk trygghet ved spenning.",
    practical:
      "Ved trekking av kabel i kabelkanal bruker montøren hansker mot kutt fra kabelkappe. Ved arbeid på spenningssatt anlegg: avspenn først — ikke stol på vanlige hansker for elektrisk beskyttelse.",
    examTrap:
      "«Mot all høyspenning» velges fordi hansker virker beskyttende — men vanlige hansker er ikke godkjent for elektrisk sjokk. Spenningsløst arbeid er hovedregel.",
    wrong: {
      B: "Vanlige hansker beskytter ikke mot høyspenning eller generell elektrisk sjokk ved spenning.",
      C: "Hansker beskytter mot noe — kutt og mekanisk skade — ikke «alt» inkludert elektrisk sjokk.",
      D: "Hansker har klart vernformål — kutt og mekanisk beskyttelse — ikke «ikke noe».",
    },
    rule: "Vanlige hansker = kutt, ikke elektrisk sjokk.",
  },
  35: {
    whyCorrect:
      "Før bruk av verneutstyr skal du inspisere tilstand, merking og gyldighet. Defekt PPE kan gi falsk trygghet. Sertifikat, hull, elde og slitasje må sjekkes. Inspeksjon er obligatorisk hver gang.",
    concept:
      "Verneutstyr må være i god stand for å fungere. Inspeksjon inkluderer visuell kontroll, sjekk av merking (spenningsklasse, CE), og at utstyr ikke er utløpt. Defekt utstyr skal kasseres og erstattes.",
    practical:
      "Før bruk av isolerte hansker sjekker montøren hull, sprekker og gyldighet på testmerke. Vernesko inspiseres for skadet tåhette. Vernebriller for riper som svekker beskyttelse.",
    examTrap:
      "«Ser rent ut» velges fordi det virker tilstrekkelig — men inspeksjon krever sjekk av isolasjon, merking og sertifikat — ikke bare renhet.",
    wrong: {
      B: "Å bruke utstyr uten kontroll fordi det ser rent ut er utilstrekkelig — sjekk isolasjon og gyldighet.",
      C: "Dele PPE med kollega uten merking og kontroll gir ukjent slitasje og risiko.",
      D: "Lagring med skarpe verktøy kan skade isolasjon på hansker og svekke beskyttelse.",
    },
    rule: "Inspiser PPE hver gang før bruk.",
  },
  36: {
    whyCorrect:
      "Vernesko er grunnleggende PPE på byggeplass og ved elektroarbeid. De beskytter mot fallende gjenstander, punktering og slip. Krav gjelder uavhengig av oppdragets lengde — HMS gjelder alltid på anlegg.",
    concept:
      "Vernesko har forsterket tåhette og såle som tåler belastning og stikk. De er minimum på byggeplass etter HMS-regelverk. Joggesko og vanlige sko oppfyller ikke kravene. Vernesko er del av grunnleggende personlig verneutstyr.",
    practical:
      "Montøren ankommer byggeplass med vernesko merket S3 — forsterket tåhette og punkteringsbestandig såle. Ved arbeid i garasje under oppføring gjelder samme krav som på hovedanlegg.",
    examTrap:
      "«Valgfritt for korte oppdrag» velges fordi man tror raske jobber unntas — men vernesko er obligatorisk på byggeplass uansett varighet.",
    wrong: {
      B: "Korte oppdrag fritar ikke fra HMS-krav. Vernesko gjelder alltid på byggeplass og anlegg.",
      C: "Vernesko gjelder all byggeplass — ikke bare ved høyspenning. Lavspenning krever også vernesko.",
      D: "Joggesko oppfyller ikke krav til vernesko — mangler tåhette og godkjent såle.",
    },
    rule: "Byggeplass = vernesko minimum, alltid.",
  },
  37: {
    whyCorrect:
      "Første tiltak ved strømgjennomgang er å slå av strømmen eller skille offeret fra spenning — uten selv å bli offer. Avstand, isolert gjenstand eller hovedbryter brukes. Berøring av offer som kan være spenningssatt er livsfarlig.",
    concept:
      "Ved strømgjennomgang er offeret koblet til spenningskilden. Redderen må først sikre at spenningen fjernes — ellers kan berøring av offer gi strømgjennomgang til redderen. Rekkefølgen er: sikre strøm, deretter førstehjelp.",
    practical:
      "Kollega får strømgjennomgang fra defekt stikk. Redderen slår av hovedbryter eller bruker isolert gjenstand til å skyve offer bort — uten direkte berøring. Deretter vurderes pust og 113 ringes.",
    examTrap:
      "«Berøre for å vurdere puls» velges fordi det virker som førstehjelp — men berøring kan gi strømgjennomgang til redderen. Strøm av først.",
    wrong: {
      B: "Vann «lader ikke ut» kroppen — det er farlig og feil. Strøm må fjernes ved kilden.",
      C: "Berøre offer som kan være spenningssatt gjør deg til offer nummer to — aldri berør før strøm er av.",
      D: "Flytte offer uten å sikre strøm etterlater fare for fortsatt strømgjennomgang.",
    },
    rule: "Strøm av først — beskytt deg selv.",
  },
  38: {
    whyCorrect:
      "Ved strømgjennomgang og akutt medisinsk nødsituasjon ringer du 113 i Norge. Det er nødnummeret for medisinsk hjelp. 110 er politi, 1881 er katalog — ikke akutt medisinsk nød.",
    concept:
      "Nødnumre i Norge: 113 for medisinsk nød, 110 for politi, 112 for europeisk nød (videresender). Ved strømgjennomgang med bevissthetstap, pustestans eller alvorlig skade skal 113 ringes umiddelbart.",
    practical:
      "Etter at strøm er slått av og offer er frakoblet spenning, vurderes pust. Ved manglende normal pust ringes 113 mens HLR startes. Oppgi adresse og hva som har skjedd.",
    examTrap:
      "110 velges fordi det er kjent nødnummer — men 110 er politi. Medisinsk nød = 113. 1881 er opplysningen, ikke nød.",
    wrong: {
      B: "110 er politi — ikke akutt medisinsk nød. Ved strømgjennomgang med skade ringes 113.",
      C: "1881 er opplysningen/katalog — ikke nødnummer for medisinsk hjelp.",
      D: "Ved alvorlig strømgjennomgang skal nødnummer alltid ringes — ikke «ingen».",
    },
    rule: "Medisinsk nød i Norge = 113.",
  },
  39: {
    whyCorrect:
      "Person som har fått strømgjennomgang skal alltid vurderes av helsepersonell. Indre skader — arytmi, forbrenninger, nerveskade — kan komme timer senere. «Kan gå» betyr ikke frisk.",
    concept:
      "Strømgjennomgang kan gi skjulte skader som ikke er synlige umiddelbart. Hjertarytme kan forstyrres. Indre forbrenninger kan utvikle seg. Derfor kreves alltid medisinsk vurdering — selv ved tilsynelatende mild hendelse.",
    practical:
      "Montør får strømgjennomgang fra 230 V, slipper taket og kan gå. Kollega slår av strøm og ringer 113. Offer transporteres til legevakt — indre skader kan oppstå senere.",
    examTrap:
      "«Kan gå» eller «kun sendes hjem» velges fordi offer virker ok — men strømgjennomgang krever alltid medisinsk vurdering. Klassisk feil på eksamen.",
    wrong: {
      B: "Å aldri sende til lege er farlig — strømgjennomgang krever medisinsk vurdering.",
      C: "Å sende hjem uten kontroll er livsfarlig — indre skader kan komme senere.",
      D: "Å ignorere offer fordi de kan gå er alvorlig feil — alltid helsepersonell.",
    },
    rule: "Strømgjennomgang → alltid vurdering av helsepersonell.",
  },
  40: {
    whyCorrect:
      "HLR (hjerte-lungeredning) skal startes når personen ikke puster normalt. Det er indikasjonen for livredende førstehjelp ved strømgjennomgang. Smerter i finger eller tretthet alene krever ikke HLR.",
    concept:
      "HLR er livredende teknikk for å opprettholde sirkulasjon og pusting til profesjonell hjelp kommer. Indikasjon er fravær av normal pust etter strømgjennomgang eller annen hendelse. Sjekk pust, ring 113, start HLR.",
    practical:
      "Etter strømgjennomgang og frakobling fra spenning sjekkes pust. Ingen normal pust — 113 ringes og HLR startes med 30 kompresjoner og 2 innblåsinger (eller kun kompresjoner). Fortsett til hjelp kommer.",
    examTrap:
      "«Ber om det uten nød» velges som absurd alternativ — men kandidater velger ofte «smerter i finger» fordi det høres ut som skade. HLR krever pustestans.",
    wrong: {
      B: "Smerter i finger krever førstehjelp for sår — ikke HLR. HLR ved pustestans.",
      C: "Trøtthet alene er ikke indikasjon for HLR. Fravær av normal pust er kriteriet.",
      D: "HLR skal ikke startes uten nød — kun når personen ikke puster normalt.",
    },
    rule: "HLR når personen ikke puster normalt.",
  },
  41: {
    whyCorrect:
      "FEL (Forskrift om elektriske lavspenningsanlegg) gjelder elektriske lavspenningsanlegg — bolig, næring og installasjoner opp til definert grense (typisk 1000 V AC). Det er hovedforskriften for elektroinstallasjoner i Norge.",
    concept:
      "FEL definerer krav til prosjektering, utførelse og vedlikehold av lavspenningsanlegg. Virkeområdet omfatter de fleste bolig- og næringsinstallasjoner. Høyspenning har egne forskrifter. FEL er lovfestet og må følges.",
    practical:
      "Ny boliginstallasjon med 230 V kurser, fordelingstavle og jordfeilvern omfattes av FEL. Montøren må kjenne krav til beskyttelse, dokumentasjon og samsvarserklæring ved ferdigstillelse.",
    examTrap:
      "«Kun høyspenning» velges fordi FEL høres teknisk — men FEL er nettopp for lavspenning. Høyspenning har egne forskrifter.",
    wrong: {
      B: "Høyspenning over 22 kV har egne forskrifter — FEL gjelder lavspenning, ikke høyspenning.",
      C: "Tele- og datanett uten strømforsyning er utenfor FELs kjernevirkeområde.",
      D: "Mobile batterianlegg kan omfattes når del av lavspenningsanlegg — FEL er ikke begrenset til dette unntaket.",
    },
    rule: "FEL = elektriske lavspenningsanlegg.",
  },
  42: {
    whyCorrect:
      "Faglig arbeid på elektriske anlegg skal utføres av registrert elvirksomhet med ansvarlig søker og riktig kompetanse. Ukyndig arbeid er forbudt for de fleste installasjoner. K01 og K02 regulerer dette.",
    concept:
      "Registrert elvirksomhet har godkjennelse fra myndigheter og ansvarlig søker med dokumentert kompetanse. Faglig arbeid omfatter prosjektering, installasjon og vedlikehold som krever fagkunnskap. Bruker har begrenset egeninnsats.",
    practical:
      "Ny kurs til garasje installeres av registrert elvirksomhet. Samsvarserklæring utstedes ved ferdigstillelse. Bruker kan bytte pære — ikke installere ny kurs uten fagperson.",
    examTrap:
      "«Enhver uten krav» velges fordi egeninnsats finnes — men faglig installasjon krever registrert elvirksomhet. Egeninnsats er begrenset.",
    wrong: {
      B: "Enhver uten krav er ukyndig arbeid — forbudt for de fleste installasjoner etter FEL.",
      C: "Bruker kan gjøre begrenset egeninnsats — ikke alt faglig arbeid på anlegg.",
      D: "Nettselskap eier nett — ikke all installasjon i bygget. Elvirksomhet installerer i bygget.",
    },
    rule: "Faglig installasjon = registrert elvirksomhet.",
  },
  43: {
    whyCorrect:
      "Samsvarserklæring dokumenterer at anlegget oppfyller krav ved ferdigstillelse eller endring. Det er juridisk og praktisk bevis på at installasjonen er utført faglig og i henhold til FEL og NEK 400.",
    concept:
      "Samsvarserklæring utstedes av ansvarlig søker ved ferdigstillelse. Den bekrefter at anlegget oppfyller forskriftskrav. Den er påkrevd ved ny installasjon og vesentlige endringer. Uten den mangler dokumentasjon på lovlighet.",
    practical:
      "Etter nytt bad med oppvarmet gulv og ny kurs utstedes samsvarserklæring. Kunde får kopi. Ved salg av bolig kan dokumentasjon fremvises som bevis på faglig utført arbeid.",
    examTrap:
      "«Gratis» eller «gammelt» velges som distraktorer — samsvarserklæring handler om kravoppfyllelse, ikke pris eller alder.",
    wrong: {
      B: "Gratis er irrelevant — samsvarserklæring dokumenterer kravoppfyllelse, ikke kostnad.",
      C: "Alder dokumenteres ikke som samsvar — samsvar gjelder oppfyllelse av krav ved utlevering.",
      D: "Vedlikehold kreves uansett — samsvar gjelder at anlegget oppfylte krav ved ferdigstillelse.",
    },
    rule: "Samsvarserklæring = anlegget oppfyller krav.",
  },
  44: {
    whyCorrect:
      "NEK 400 er normen som viser hvordan FEL oppfylles praktisk — dimensjonering, vern, jording og installasjonsmetoder. FEL er lovkrav; NEK 400 er den tekniske metoden for å oppfylle kravene.",
    concept:
      "NEK 400 er Norges nasjonale norm for lavspenningsinstallasjoner. Den er normativ referanse og brukes ved prosjektering og utførelse. FEL sier hva som skal oppfylles; NEK 400 sier hvordan. Begge er nødvendige for faglig arbeid.",
    practical:
      "Montøren dimensjonerer kabel etter NEK 400 kapittel om strømføringsevne. Valg av B16-automat, 30 mA RCD og kabel 3G2,5 følger normen. Samsvarserklæring bekrefter oppfyllelse.",
    examTrap:
      "«Valgfri veiledning» velges fordi normer kan virke anbefalende — men NEK 400 er normativ referanse for å oppfylle FEL, ikke valgfri brochure.",
    wrong: {
      B: "NEK 400 erstatter ikke arbeidsmiljøloven — den gjelder teknisk utførelse av elektriske anlegg.",
      C: "NEK 400 er normativ referanse — ikke valgfri veiledning uten teknisk status.",
      D: "NEK 400 gjelder lavspenning generelt — ikke kun industrielle motoranlegg.",
    },
    rule: "FEL = krav. NEK 400 = hvordan oppfylle.",
  },
  45: {
    whyCorrect:
      "Grunnleggende beskyttelse mot sjokk inkluderer isolasjon og kapsling — tiltak som hindrer direkte berøring av spenningssatte deler. Feilbeskyttelse (RCD, automatisk utkobling) er tillegg ved feil.",
    concept:
      "Grunnleggende beskyttelse forhindrer kontakt med spenningssatte deler under normal drift. Isolasjon på ledere og kapsling av utstyr er hovedtiltak. Feilbeskyttelse griper inn ved isolasjonssvikt. Begge lag er nødvendige.",
    practical:
      "Stikkontakt har isolerte ledere og plastkapsling — grunnleggende beskyttelse. Ved brudd på isolasjon utløser 30 mA jordfeilvern — feilbeskyttelse. Montøren sjekker at kapsling er intakt.",
    examTrap:
      "«Kun merking» velges fordi merking er viktig — men merking er informasjon, ikke fysisk beskyttelse. Isolasjon og kapsling er grunnleggende.",
    wrong: {
      B: "Maling alene er ikke godkjent beskyttelse — isolasjon og kapsling kreves.",
      C: "Merking er informasjon til bruker — ikke fysisk beskyttelse mot berøring.",
      D: "Ingen tiltak bryter FEL — grunnleggende beskyttelse er obligatorisk.",
    },
    rule: "Grunnleggende = isolasjon og kapsling.",
  },
  46: {
    whyCorrect:
      "Feilbeskyttelse i TN-anlegg omfatter automatisk utkobling ved jordfeil — typisk via RCD (jordfeilvern) og PE-leder. Rask utkobling begrenser sjokkvarighet. Dette er sentralt i norske boliganlegg.",
    concept:
      "Feilbeskyttelse griper inn når grunnleggende beskyttelse svikter — f.eks. ved isolasjonssvikt. I TN-system utløser jordfeilvern ved differansestrøm og kobler ut. Utkoblingstid skal være kort nok til å begrense sjokk.",
    practical:
      "Badkurs med 30 mA RCD utløser ved jordfeil — f.eks. person berører spenningssatt del via vann. Automatisk utkobling på millisekunder begrenser sjokk. Montøren tester RCD månedlig.",
    examTrap:
      "«Kun merking» eller «tykk kabel» velges — men feilbeskyttelse er automatisk utkobling ved jordfeil, ikke informasjon eller kabeldimensjon.",
    wrong: {
      B: "Advarselsmerking alene er informasjon — ikke feilbeskyttelse som utkobler ved jordfeil.",
      C: "230 V i alle soner er feil — våtrom sone 0 forbyr 230 V. Ikke feilbeskyttelse.",
      D: "Tykk kabel uten vern løser ikke feilbeskyttelse — RCD og PE er nødvendig.",
    },
    rule: "TN feilbeskyttelse = automatisk utkobling ved jordfeil.",
  },
  47: {
    whyCorrect:
      "SELV (Safety Extra Low Voltage) er sikker ekstra lav spenning — typisk ≤ 50 V AC generelt, strengere i våtrom (12 V i sone 0). Isolasjon og separat transformator gir sikkerhet uten PE.",
    concept:
      "SELV er beskyttelsestiltak der spenningen er så lav at farlig sjokk ikke oppstår under normal og feilforhold. Styrespenning fra separat transformator, dobbelt isolasjon. Brukes i våtrom, leker og elektronikk.",
    practical:
      "Downlights i dusj sone 1 krever SELV 12 V via transformator. 230 V er forbudt i sone 0 og 1. Montøren installerer SELV-krets med separat transformator og dobbelt isolasjon.",
    examTrap:
      "«Alltid 230 V» velges fordi det er norsk nettspenning — men SELV er ekstra lav spenning, ikke 230 V. 230 V er forbudd i våtrom soner.",
    wrong: {
      B: "230 V er hovedspenning — ikke SELV. SELV er typisk 12–50 V avhengig av sone.",
      C: "PEN er jord/nøytral-kombinasjon i inntak — ikke SELV-beskyttelse.",
      D: "SELV brukes også utenfor motor — våtrom, leker, elektronikk.",
    },
    rule: "SELV = sikker ekstra lav spenning.",
  },
  48: {
    whyCorrect:
      "Dobbelt eller forsterket isolasjon er godkjent beskyttelsestiltak — brukt i klasse II-utstyr uten PE. To isolasjonslag gir feilbeskyttelse ved svikt i første lag. Utbredt i ladekabler og verktøy.",
    concept:
      "Klasse II-utstyr har dobbelt eller forsterket isolasjon mellom spenningssatte deler og berørbare overflater. PE er ikke nødvendig. Symbolet er to kvadrater. Beskyttelse ved isolasjonssvikt i første lag.",
    practical:
      "Ladekabel til elbil uten PE-krav har dobbelt isolasjon. Håndverktøy klasse II har forsterket isolasjon. Montøren velger utstyr merket med to kvadrater der PE ikke er tilgjengelig.",
    examTrap:
      "«Kun dekor» eller «forbudt» velges — men dobbelt isolasjon er etablert og godkjent tiltak i FEL og NEK 400.",
    wrong: {
      B: "Dekor er irrelevant — dobbelt isolasjon er teknisk beskyttelsestiltak.",
      C: "Regler finnes for lavspenning — klasse II er utbredt i bolig og verktøy.",
      D: "Ikke forbudt — dobbelt isolasjon er godkjent og vanlig i moderne utstyr.",
    },
    rule: "Klasse II = dobbelt isolasjon, ingen PE.",
  },
  49: {
    whyCorrect:
      "Overstrømsvern beskytter mot overlast (for høy strøm over tid) og kortslutning (svært høy momentanstrøm). Automatisk sikring og automater er overstrømsvern. RCD beskytter mot jordfeil — annet prinsipp.",
    concept:
      "Overstrøm er strøm høyere enn nominell. Overlast gir termisk utløsning over tid. Kortslutning gir magnetisk utløsning på millisekunder. Vern dimensjoneres etter kabel og belastning. Koordinering med RCD er viktig.",
    practical:
      "B16-automat på stuekurs beskytter mot overlast over 16 A og kortslutning. Ved 20 A langvarig last utløser termisk del. Ved kortslutning utløser magnetisk del umiddelbart.",
    examTrap:
      "«Kun jordfeil» velges fordi RCD er viktig — men overstrømsvern og jordfeilvern er ulike. Overstrøm = overlast og kortslutning.",
    wrong: {
      B: "Overspenning fra lyn beskyttes med overspenningsvern (OV) — ikke overstrømsvern.",
      C: "Jordfeil uten overstrøm beskyttes med RCD — ikke automat alene for differansestrøm.",
      D: "Spenningsfall dimensjonerer kabel — vern utløser på strøm, ikke spenningsfall.",
    },
    rule: "Overstrømvern = overlast og kortslutning.",
  },
  50: {
    whyCorrect:
      "B16 på automatsikring betyr kurve B og 16 A nominell strøm (In). B-kurve er standard for bolig og generell bruk. Tallet 16 er ampere — ikke kW, volt eller mm².",
    concept:
      "Automatmerking: bokstav (B, C, D) angir utløsekarakteristikk — hvor raskt magnetisk utløsning skjer. Tallet angir nominell strøm In i ampere. B16 tåler 16 A kontinuerlig og utløser ved kortslutning etter B-kurve.",
    practical:
      "Stuekurs med B16 tåler opptil 16 A — ca. 3680 W ved 230 V. Ved valg av automat sjekker montøren at In matcher kabelens strømføringsevne og lastens strøm.",
    examTrap:
      "16 kW, 16 V eller 16 mm kabel velges fordi tallet 16 forekommer — men B16 betyr kurve B og 16 A, ikke effekt, spenning eller kabeldimensjon.",
    wrong: {
      B: "16 kW er effekt — ikke automatmerking. B16 angir 16 A nominell strøm.",
      C: "16 V er spenning — ikke relevant for automatmerking B16.",
      D: "16 mm² er kabeldimensjon — ikke automatmerking. B16 = kurve B, 16 A.",
    },
    rule: "B16 = kurve B + 16 A nominell strøm.",
  },
  51: {
    whyCorrect:
      "Kortslutning oppstår når fase og nøytral (eller to faser) kobles sammen med svært lav impedans. Strømmen blir da ekstremt høy på brøkdelen av et sekund fordi motstanden i kretsen nærmer seg null. Overstrømsvernet må utløse magnetisk og raskt — ellers risikerer man brann i kabel og utstyr.",
    concept:
      "Kortslutning er en feiltilstand der strømmen finner en direkte vei med minimal motstand. I motsetning til overlast, som bygger seg opp over tid med moderat forhøyet strøm, gir kortslutning momentanstrøm mange ganger høyere enn nominell. Automatsikringer har magnetisk utløser nettopp for å bryte slik strøm raskt.",
    practical:
      "Ved skruing av løs kabelende i tavle kan fase og nøytral kortsluttes — B16-automat utløser på millisekunder med hørbar klikk og lysglimt. Montøren inspiserer kabel og vern etter hendelsen. Feilsøking med multimeter avslører kortslutning ved lav ohmmåling mellom L og N.",
    examTrap:
      "Kandidater velger «lav strøm over lang tid» fordi de forveksler kortslutning med overlast. Overlast er gradvis for høy strøm; kortslutning er plutselig og ekstrem. «Ingen strøm» er fysisk feil — det er nettopp for mye strøm som er problemet.",
    wrong: {
      B: "Ingen strøm er feil — kortslutning gir maksimal strøm, ikke null. Strømmen er begrenset kun av kretsimpedans og vernets kapasitet.",
      C: "Lav strøm over lang tid beskriver overlast, ikke kortslutning. Overlast utløser termisk del av vern over tid.",
      D: "Høy spenning uten strøm er ikke kortslutning. Kortslutning gir høy strøm ved normal nettspenning og lav impedans.",
    },
    rule: "Kortslutning = svært høy momentanstrøm. Overlast = for høy strøm over tid.",
  },
  52: {
    whyCorrect:
      "Overstrømsvern skal beskytte kabel og utstyr mot overlast og kortslutning, men også tillate normal drift. Derfor dimensjoneres vern etter kabelens strømføringsevne (Iz) og belastningens strøm (Ib). For stort vern gir dårlig beskyttelse; for lite vern gir utilsiktede utløsninger. Koordinering mellom vern, kabel og last er kjernen i NEK 400.",
    concept:
      "Dimensjonering av vern innebærer at nominell strøm In velges i forhold til kabel og belastning. Kabelen må tåle strømmen kontinuerlig; vernet skal beskytte kabelen uten å utløse ved normal last. Regelen Iz ≥ In ≥ Ib er grunnleggende. Vernkarakteristikk (B, C) og koordinering med RCD er også viktig.",
    practical:
      "Stuekurs med 3G2,5 har Iz ca. 20 A — montøren velger B16 fordi belastningen er under 16 A og vernet beskytter kabelen. Ved komfyrkurs med høyere Ib velges større kabel og tilsvarende vern.",
    examTrap:
      "«Kun farge» eller «romstørrelse» virker absurd, men kandidater kan overse spørsmålet og velge irrelevante alternativer. Husk: vern dimensjoneres alltid etter kabel og belastning — tekniske størrelser, ikke estetikk.",
    wrong: {
      B: "Kabel- eller ledningsfarge har ingen betydning for verndimensjonering. Farge følger standard, men Iz og Ib styrer valget.",
      C: "Merke på verktøy er irrelevant for vernvalg. Dimensjonering følger kabeldata og beregnet belastningsstrøm.",
      D: "Romstørrelse påvirker ikke verndimensjonering direkte. Antall og type forbrukere bestemmer Ib, ikke kvadratmeter alene.",
    },
    rule: "Vern dimensjoneres etter kabel (Iz) og belastning (Ib).",
  },
  53: {
    whyCorrect:
      "RCD (jordfeilvern/HI) overvåker differansestrøm — differansen mellom strøm inn og strøm ut på de strømførende lederne. Ved jordfeil lekker strøm til jord, differansen øker, og vernet utløser. Dette er fundamentalt annerledes enn overstrømsvern som måler total strøm. 30 mA RCD er standard personbeskyttelse i bolig.",
    concept:
      "Differansestrøm (lekkasjestrøm) oppstår når ikke all strøm returnerer via nøytral — noe lekker til jord via feil. RCD summastrømtransformator detekterer denne differansen. Utløsestrøm IΔn (typisk 30 mA) angir følsomhet. RCD beskytter mot jordfeil og elektrisk sjokk, ikke overlast.",
    practical:
      "Ved jordfeil på vaskemaskin øker differansestrømmen — 30 mA RCD utløser på under 40 ms. Montøren feilsøker med isolasjonsmåling og visuell inspeksjon. Testknapp simulerer differansestrøm for å verifisere mekanisme.",
    examTrap:
      "«Kun total strøm» forveksles med overstrømsvern. RCD måler differanse, ikke absolutt strømnivå. Temperatur og luftfuktighet er distraktorer uten relevans for RCD-prinsippet.",
    wrong: {
      B: "Total strøm uten differanse er overstrømsvernets domene. RCD reagerer spesifikt på lekkasje/differanse mellom inn- og utgående leder.",
      C: "Temperatur måles med termometer — RCD har ingen temperatursensor for utløsning.",
      D: "Luftfuktighet påvirker ikke RCD-måling direkte. Differansestrøm er det avgjørende.",
    },
    rule: "RCD måler differansestrøm (lekkasje), ikke total strøm.",
  },
  54: {
    whyCorrect:
      "30 mA er standard utløsestrøm for personbeskyttelse i norske boliganlegg. Ved denne nivået begrenses sjokkvarighet og -styrke slik at personer beskyttes. 300 mA brukes som hoved-RCD for brannbeskyttelse, ikke som enkelt personvern på hver kurs. 30 A og 300 A er helt feil størrelsesorden — de forveksler mA med A.",
    concept:
      "RCD utløsestrøm IΔn angir differansestrøm som utløser vernet. 30 mA er terskel for personbeskyttelse — strøm gjennom kropp til jord over dette utløser raskt. 300 mA er branngrense for hovedvern. Forskjellen mellom mA (milliampere) og A (ampere) er kritisk — faktor 1000.",
    practical:
      "Badkurs og stuekurs i bolig beskyttes med 30 mA RCD. Montøren merker vernet og tester månedlig. Ved valg av RCD sjekker montøren at IΔn er 30 mA for personvern, ikke 300 mA.",
    examTrap:
      "300 A og 30 A frister fordi tallet 30 forekommer — men RCD-personvern angis i mA, ikke A. 3000 mA (3 A) er for høyt for personbeskyttelse.",
    wrong: {
      B: "300 A er overstrømsvern-nivå, ikke RCD utløsestrøm. 300 A ville aldri utløse ved jordfeil — livsfarlig.",
      C: "30 A er nominell strøm for automat, ikke RCD følsomhet. Forveksling av enheter er vanlig eksamensfeil.",
      D: "3000 mA (3 A) er alt for høyt for personbeskyttelse. 30 mA er standard.",
    },
    rule: "Personvern RCD = 30 mA. Ikke forveksle mA med A.",
  },
  55: {
    whyCorrect:
      "Jordfeil oppstår når strøm tar en uønsket vei til jord — typisk via skadet isolasjon, vann eller berøring av spenningssatte deler. Planlagt strøm i nøytral er normal drift, ikke jordfeil. RCD og PE-systemet er dimensjonert for å oppdage og begrense slike lekkasjer.",
    concept:
      "Jordfeil er uønsket strømvei fra aktiv leder til jord. Årsaker: isolasjonssvikt, fukt, mekanisk skade. Feilstrøm returnerer via jord og PE til transformator. RCD detekterer differanse; TN-system krever rask utkobling. Null strøm og DC er irrelevante for definisjonen av jordfeil.",
    practical:
      "Eldre vaskemaskin med slitt kabel kan lekke strøm til jord via fuktig gulv — 30 mA RCD utløser. Montøren måler isolasjon og reparerer feilen før gjeninnkobling.",
    examTrap:
      "«Kun går i nøytral planlagt» beskriver normal drift — ikke feil. «Alltid null» og «kun DC» er distraktorer som ignorerer definisjonen av jordfeil som lekkasje til jord.",
    wrong: {
      B: "Planlagt strøm i nøytral er normal returvei — ikke jordfeil. Jordfeil er uønsket lekkasje utenom planlagt bane.",
      C: "Strøm er sjelden null i drift. Jordfeil handler om feilvei, ikke fravær av strøm.",
      D: "Jordfeil kan oppstå i både AC og DC-anlegg. Spørsmålet begrenser seg ikke til likestrøm.",
    },
    rule: "Jordfeil = strøm lekker til jord via feil.",
  },
  56: {
    whyCorrect:
      "RCD testknapp simulerer differansestrøm og verifiserer at utløsemekanismen fungerer. NEK 400 og bruksanvisninger anbefaler regelmessig test — typisk månedlig av bruker. Testen sjekker ikke full funksjonstest alene, men er viktig for å oppdage låst eller defekt vern.",
    concept:
      "RCD testknapp skaper kunstig differansestrøm internt i vernet. Utløsning bekrefter at mekanisme og elektronikk responderer. Full verifikasjon krever også måling, men brukertest er enkel og viktig. «Aldri» og «kun ved defekt» er feil — vernet kan være defekt uten at man vet det uten test.",
    practical:
      "Huseier trykker testknapp på RCD i tavle månedlig — vernet skal utløse og kunne reaktiveres. Montøren informerer kunde om rutine ved overtakelse. Ved uteblitt utløsning byttes vernet.",
    examTrap:
      "«Kun ved installasjon» eller «aldri» undervurderer vedlikehold. RCD kan feile over tid — regelmessig test er enkel sikkerhetstiltak.",
    wrong: {
      B: "Aldri teste er direkte imot anbefaling. RCD kan låse seg eller miste funksjon uten synlig skade.",
      C: "Test kun ved installasjon er utilstrekkelig. Løpende bruk krever periodisk verifikasjon av mekanisme.",
      D: "Vente til defekt er for sent — test skal oppdage problemer før jordfeil oppstår.",
    },
    rule: "RCD testknapp — regelmessig, typisk månedlig.",
  },
  57: {
    whyCorrect:
      "IP-kode (Ingress Protection) angir beskyttelsesgrad mot faste partikler (første siffer) og vann (andre siffer). IP44 i våtrom betyr blant annet beskyttelse mot sprut. IP er ikke pris, spenning eller strøm — det beskriver kapslingens tetthet.",
    concept:
      "IP-grad følger IEC 60529. Første siffer: støv/partikler (0–6). Andre siffer: vann (0–9). IP20 er standard innendørs tørt; IP44 tåler sprut; IPX7 tåler nedsenking. Valg av IP avhenger av rom, sone og miljø.",
    practical:
      "Downlight i bad sone 1 krever minimum IP44. Utendørs stikk i veggboks trenger høyere IP enn innendørs. Montøren sjekker merking på armatur og boks mot NEK 400 sonetabell.",
    examTrap:
      "Pris, spenning og strøm er distraktorer. IP handler utelukkende om fysisk beskyttelse mot partikler og vann i kapsling.",
    wrong: {
      B: "IP har ingenting med pris å gjøre. Det er en teknisk kode for kapslingsbeskyttelse.",
      C: "Spenning er elektrisk størrelse — IP beskriver fysisk inntrengning av partikler og vann.",
      D: "Strøm måles i ampere — IP angir ikke strømnivå, men kapslingstetthet.",
    },
    rule: "IP = beskyttelse mot partikler (1. siffer) og vann (2. siffer).",
  },
  58: {
    whyCorrect:
      "Våtrom sone 0 er inne i dusj-/badekar — direkte vannkontakt. Her er 230 V forbudt. Kun SELV med maks 12 V AC er tillatt. Dette er strengeste sone i NEK 400 for våtrom. 230 V er tillatt i sone 2 og utenfor, med riktig IP og vern.",
    concept:
      "Våtrom deles i soner 0, 1, 2 og utenfor. Sone 0: inne i kar/dusj. Sone 1: over kar. Sone 2: 60 cm ut. Kravene strammes innover — sone 0 krever SELV ≤ 12 V AC. 230 V stikk og belysning er forbudt i sone 0 og 1.",
    practical:
      "Dusjhode og armatur i sone 0 drives via SELV-transformator 12 V. Montøren installerer aldri 230 V stikk i dusjsonen. Ved renovering sjekkes soner mot plantegning.",
    examTrap:
      "«Alle stikk uten krav» og «ingen regler» er farlig feil. Sone 0 har de strengeste kravene — ikke de svakeste.",
    wrong: {
      B: "Stikk i sone 0 er forbudt — ikke «uten krav». 230 V er direkte forbudt i sone 0.",
      C: "Det finnes detaljerte regler for våtrom. NEK 400 kapittel om våtrom er omfattende.",
      D: "Høyspenning er irrelevant og forbudt. Sone 0 krever SELV, ikke høyere spenning.",
    },
    rule: "Sone 0 = SELV ≤ 12 V AC. 230 V forbudt.",
  },
  59: {
    whyCorrect:
      "IP44: første siffer 4 = beskyttelse mot objekter større enn 1 mm og begrenset støv. Andre siffer 4 = beskyttelse mot sprut fra alle retninger. Dette er vanlig krav i våtrom sone 1 og 2. IPX7 er nedsenking; IP uten vannsiffer har ingen vannbeskyttelse. ATEX gjelder eksplosive atmosfærer — annet fagområde.",
    concept:
      "IP-kodens andre siffer angir vannbeskyttelse. 4 = sprut fra alle retninger. 5 = vannstråle. 7 = nedsenking. Første siffer 4 betyr også beskyttelse mot små objekter. Kombinasjonen IP44 er standard for fuktige rom.",
    practical:
      "Taklampe over dusj sone 1 merkes IP44 minimum. Montøren velger armatur med riktig IP mot fukt og sprut. IP20 lampe er ulovlig i våtsone.",
    examTrap:
      "IPX7 (nedsenking) og ATEX forveksles med IP44. Les begge sifrene — 44 betyr sprut, ikke nedsenking eller eksplosjon.",
    wrong: {
      B: "IPX7 beskriver nedsenking i vann — langt strengere enn IP44 sprutbeskyttelse.",
      C: "Kun støv uten vann ville vært IP4X — IP44 har eksplisitt vannsiffer 4 (sprut).",
      D: "ATEX gjelder eksplosive atmosfærer — ikke standard IP-klassifisering for våtrom.",
    },
    rule: "IP44 = sprut fra alle retninger (siffer 4 vann).",
  },
  60: {
    whyCorrect:
      "Utendørs utstyr utsettes for regn, snø, støv og temperatursvingninger. Høyere IP-grad enn innendørs tørt rom (typisk IP20) er nødvendig for å beskytte mot fukt og partikler. IP00 eller ingen kapsling er uakseptabelt utendørs.",
    concept:
      "Miljøet bestemmer minimum IP. Innendørs tørt: IP20 ofte tilstrekkelig. Utendørs vegg, fasade, hage: typisk IP44 eller høyere. Nedgravd eller marint miljø krever enda høyere grad. Lavere IP utendørs øker risiko for fuktinntrengning og kortslutning.",
    practical:
      "Utendørs stikkontakt i veggboks merkes IP44 minimum. Havelampe på fasade velges med IP65 for regn og støv. Montøren sammenligner alltid utendørs krav med innendørs IP20.",
    examTrap:
      "«Lavere IP» eller «IP00» virker illogisk, men kandidater kan undervurdere utendørs krav. Utendørs = alltid høyere IP enn tørt innendørs.",
    wrong: {
      B: "Lavere IP utendørs gir fuktinntrengning og feil. Utendørs krever høyere, ikke lavere beskyttelse.",
      C: "IP00 gir ingen beskyttelse — helt uegnet utendørs.",
      D: "Ingen kapsling er livsfarlig utendørs — fukt og berøring krever kapslet utstyr.",
    },
    rule: "Utendørs = høyere IP enn innendørs tørt rom.",
  },
  61: {
    whyCorrect:
      "Isolasjonsmotstand måles med isolasjonstester (megger) som påfører høy DC testspenning (typisk 500 V) på avspent kurs. Dette avslører svak isolasjon som vanlig ohmmeter på live kurs ikke kan måle sikkert. Megger er standard verktøy ved verifikasjon og feilsøking.",
    concept:
      "Isolasjonstester genererer høy testspenning for å måle motstand mellom ledere og jord, eller mellom ledere. Resultat uttrykkes i MΩ. Måling krever avspent anlegg uten tilkoblet elektronikk. Multimeter i ohms-modus på live kurs er farlig og gir upålitelige resultater.",
    practical:
      "Ved overtakelse av nytt anlegg måler montøren isolasjon mellom L og PE — krav typisk minimum 1 MΩ. Megger 500 V brukes på avspent kurs. Resultat dokumenteres i protokoll.",
    examTrap:
      "Ohmmeter på live kurs er farlig og feil. Termometer og barometer er distraktorer — isolasjon måles med megger på avspent kurs.",
    wrong: {
      B: "Ohmmeter på live kurs kan kortslutte og skade meter og person. Isolasjonsmåling krever megger på avspent anlegg.",
      C: "Termometer måler temperatur — ikke isolasjonsmotstand.",
      D: "Barometer måler lufttrykk — irrelevant for elektrisk isolasjon.",
    },
    rule: "Isolasjon = megger på avspent kurs. Aldri ohms-modus live.",
  },
  62: {
    whyCorrect:
      "Multimeter er allround-instrument for spenning (V), strøm (A) og motstand (Ω). Riktig modus og område velges for hver måling. Det er ikke riktig verktøy for jordingsmotstand (krever spesialinstrument) eller fukt/trykk.",
    concept:
      "Multimeter måler flere elektriske størrelser ved valg av funksjon. Spenning parallelt, strøm serielt eller med tang. Motstand med ohms-modus kun på avspent kurs. CAT-kategori angir sikker bruk ved spenning. Jordingsmotstand krever jordingsmåler eller loop impedance-tester.",
    practical:
      "Montøren måler 230 V AC på stikkontakt i V-modus, strøm på kompressor med tang i A-modus, og kontrollerer kontinuitet på PE i Ω-modus på avspent kurs.",
    examTrap:
      "Multimeter brukes til jordingsmotstand uten riktig instrument — det krever spesialmåler. Fukt og trykk er distraktorer.",
    wrong: {
      B: "Jordingsmotstand måles med dedikert jordingsmåler eller loop-tester — ikke standard multimeter alene.",
      C: "Fukt måles med fuktmåler — ikke multimeter.",
      D: "Trykk måles med manometer — irrelevant for multimeter.",
    },
    rule: "Multimeter = U, I, R. Velg riktig modus og område.",
  },
  63: {
    whyCorrect:
      "Spenningsprøver er dedikert to-polet instrument for å verifisere spenningsløs tilstand før berøring. Den er mer pålitelig enn multimeter for sikkerhetskontroll ved arbeid på anlegg. FSE krever verifikasjon av spenningsløs tilstand.",
    concept:
      "Spenningsprøver bekrefter fravær av farlig spenning på alle poler. To-polet design tvinger måling mellom alle kombinasjoner. Brukes etter avspenning og før jording/berøring. Er ikke isolasjonsmåler, kabelskjøt eller maleutstyr.",
    practical:
      "Før arbeid på belysningskurs kobler montøren fra vern, tester spenningsprøver mellom L-N, L-PE og N-PE — alle skal vise spenningsløst. Først da jordes og arbeides.",
    examTrap:
      "Isolasjonsmåling og kabelskjøt forveksles med spenningsprøver. Spenningsprøver = verifisere spenningsløst, ikke måle isolasjon.",
    wrong: {
      B: "Isolasjonsmåling bruker megger — spenningsprøver verifiserer spenningsløs tilstand.",
      C: "Kabelskjøt er installasjonsarbeid — ikke funksjonen til spenningsprøver.",
      D: "Maling av tavle er irrelevant for spenningsprøver.",
    },
    rule: "Spenningsprøver = verifisere spenningsløst før berøring.",
  },
  64: {
    whyCorrect:
      "Måleinstrumenter skal være egnet for målepunktet (CAT II/III/IV) og kalibrert eller kontrollert. CAT angir transientbeskyttelse ved spenning. Kalibrering sikrer pålitelige avlesninger. Ohms-modus på live kurs er farlig. Deling uten merking bryter sporbarhet.",
    concept:
      "CAT-kategori (IEC 61010) angir hvor instrumentet trygt kan brukes — CAT II for stikkontakt, CAT III for tavle, CAT IV for inntak. Kalibrering/kontroll dokumenterer nøyaktighet. Feil CAT eller utløpt kalibrering gir usikre målinger og personrisiko.",
    practical:
      "Montøren bruker CAT III multimeter i tavle og sjekker kalibreringsmerke. Ved måling på inntak velges CAT IV. Instrument uten gyldig kontroll tas ut av bruk.",
    examTrap:
      "«Aldri kontrolleres» og «ohms-modus live» er direkte farlige. CAT og kalibrering er obligatoriske krav, ikke valgfritt.",
    wrong: {
      B: "Instrumenter skal kontrolleres/kalibreres regelmessig — ikke brukes uten verifikasjon.",
      C: "Deling uten merking bryter sporbarhet og kan gi feil målinger.",
      D: "Ohms-modus på live kurs er farlig — kan kortslutte og skade.",
    },
    rule: "Måleinstrument: riktig CAT + kalibrert/kontrollert.",
  },
  65: {
    whyCorrect:
      "Spenning måles parallelt med kretsen — probene kobles mellom de to punktene der spenningen skal måles (f.eks. L og N). Strøm måles serielt eller med tang. Parallellkobling påvirker ikke kretsstrøm. Seriekobling for spenning ville forstyrre kretsen.",
    concept:
      "Spenningsmåling krever høy impedans i meteret — kobles parallelt for å lese potensialforskjell uten å belaste kretsen. Strømmåling krever lav impedans — serielt eller tang rundt én leder. Forveksling av koblingsmetode gir feil avlesning eller farlige tilstander.",
    practical:
      "Montøren setter multimeter-prober på L og N i stikkontakt — parallelt, avleser 230 V. Strøm på samme kurs måles med tang rundt L-leder alene.",
    examTrap:
      "Seriell kobling for spenning er klassisk feil. Megger på live og hammer er absurde distraktorer.",
    wrong: {
      B: "Seriell kobling brukes for strømmåling, ikke spenning. Spenning måles parallelt.",
      C: "Megger på live er farlig — isolasjonsmåling krever avspent kurs.",
      D: "Hammer er ikke måleinstrument.",
    },
    rule: "Spenning = parallelt. Strøm = serielt/tang.",
  },
  66: {
    whyCorrect:
      "Strømtang måler magnetfelt rundt én leder. Klemmer man hele kabelen med L og N, oppheves feltene og avlesningen blir feil (ca. null). Én leder om gangen gir korrekt strømverdi.",
    concept:
      "Strømtang (clamp meter) utnytter induksjon fra magnetfelt rundt strømførende leder. Symmetrisk kabel med L og N gir motsatte felt som kansellerer. Kun én leder skal omsluttes. PE alene gir ikke arbeidsstrøm i normal drift.",
    practical:
      "Montøren klemmer tangen kun rundt faseleder på kompressorkabel — avleser 8,5 A. Hele kabelen gir ~0 A. Ved feilsøking isoleres én leder for korrekt måling.",
    examTrap:
      "Hele kabelen med begge ledere er vanlig feltfeil. PE og jordspyd uten leder gir ikke arbeidsstrøm.",
    wrong: {
      B: "Hele kabelen med L og N kansellerer felt — feil avlesning.",
      C: "PE bærer feilstrøm, ikke normal arbeidsstrøm — feil valg for tangmåling av last.",
      D: "Jordspyd uten leder gir ingen strømmåling med tang.",
    },
    rule: "Strømtang = én leder om gangen.",
  },
  67: {
    whyCorrect:
      "Feil modus på multimeter ved spenning — f.eks. ohms-modus eller ampere-modus på live kurs — kan gi kortslutning, skade på meter og personskade. Alltid bekreft modus (V AC/DC) og område før måling.",
    concept:
      "Multimeter har ulike interne impedanser per modus. Ohms-modus har lav impedans — kortslutter spenning. Ampere-modus har enda lavere — farlig ved feil kobling. Spenningsmodus har høy impedans — trygg for parallellmåling. Feil modus = farlig.",
    practical:
      "Montøren sjekker alltid at multimeter står på V AC før måling i stikkontakt. Kollega som målte i ohms-modus på live fikk gnist og ødelagt sikring — lærdom om modus.",
    examTrap:
      "«Alltid ufarlig» og «ingen betydning» undervurderer risiko. Feil modus har forårsaket alvorlige ulykker.",
    wrong: {
      B: "Feil modus er aldri ufarlig — ohms på live er dokumentert farlig.",
      C: "Feil modus gir dårligere, ikke bedre resultat — og er farlig.",
      D: "Modus har stor betydning for sikkerhet og korrekt avlesning.",
    },
    rule: "Bekreft alltid modus og område før spenningmåling.",
  },
  68: {
    whyCorrect:
      "0 V målt kan bety spenningsløst anlegg, åpen kurs, feil målepunkt eller defekt instrument. Kontekst og flere målinger (L-N, L-PE, N-PE) er nødvendig. 0 V betyr ikke automatisk trygt å berøre uten verifikasjon med spenningsprøver.",
    concept:
      "Spenningsmåling må tolkes i sammenheng. Åpen kurs: ingen strøm, men kan være spenning ved annet punkt. Spenningsløst etter avspenning: 0 V ved korrekt måling. Multimeter med lavt batteri kan vise 0 feilaktig. Alltid spenningsprøver og flere punkter.",
    practical:
      "Montøren måler 0 V på kurs etter avkobling — verifiserer med spenningsprøver på alle poler før arbeid. 0 V på én leder med spenning på annen indikerer åpen krets, ikke trygg tilstand.",
    examTrap:
      "«Alltid trygt å berøre» er livsfarlig antakelse. 0 V kan også bety åpen krets — ikke nødvendigvis spenningsløst anlegg.",
    wrong: {
      B: "0 V betyr ikke automatisk trygt — verifiser med spenningsprøver på alle poler.",
      C: "0 V er ikke kortslutning — kortslutning gir høy strøm, ikke nødvendigvis 0 V målt.",
      D: "0 V er ikke jordfeil — jordfeil gir differansestrøm, ikke nødvendigvis 0 V.",
    },
    rule: "0 V må tolkes i kontekst — verifiser med spenningsprøver.",
  },
  69: {
    whyCorrect:
      "Isolasjonsmotstand uttrykkes i megohm (MΩ) — millioner ohm. God isolasjon gir høy MΩ-verdi (typisk >1 MΩ). kW, km og Hz er helt andre enheter for effekt, lengde og frekvens.",
    concept:
      "Isolasjonsmotstand beskriver hvor godt isolasjon skiller ledere fra hverandre og jord. Høy verdi = god isolasjon. MΩ er standard enhet ved megger-måling. NEK 400 stiller minimumskrav ved verifikasjon.",
    practical:
      "Megger viser 250 MΩ mellom L og PE — god isolasjon. Under 1 MΩ krever feilsøk. Montøren noterer MΩ i protokoll.",
    examTrap:
      "kW, km og Hz er distraktorer med tall som kan forvirre. Isolasjon = alltid MΩ ved standard måling.",
    wrong: {
      B: "kW (kilowatt) er effektenhet — ikke isolasjonsmotstand.",
      C: "km (kilometer) er lengdeenhet — irrelevant for isolasjon.",
      D: "Hz (hertz) er frekvensenhet — ikke motstand.",
    },
    rule: "Isolasjonsmotstand måles i MΩ (megohm).",
  },
  70: {
    whyCorrect:
      "Isolasjonsmåling utføres på avspent kurs uten tilkoblet sensitive elektronikk. Live måling med megger er farlig og kan ødelegge utstyr. Alt utstyr kobles fra; vern utløst.",
    concept:
      "Megger påfører høy DC spenning (500 V typisk). På live anlegg er dette livsfarlig. Elektronikk (styringer, LED-drivere) tåler ikke testspenning. Avspenn, isoler utstyr, mål, dokumenter.",
    practical:
      "Før isolasjonsmåling på ny kurs kobler montøren fra alle uttak og utløser vern. Megger mellom L og PE på avspent kabel.",
    examTrap:
      "«Live med alt tilkoblet» og «kun med spenning på» er direkte farlige. Isolasjonsmåling = alltid avspent.",
    wrong: {
      B: "Live anlegg med tilkoblet utstyr — farlig og kan ødelegge elektronikk.",
      C: "Regn er irrelevant — måling krever avspent kurs uansett vær.",
      D: "Spenning på under isolasjonsmåling er forbudt og farlig.",
    },
    rule: "Isolasjonsmåling = avspent kurs, utstyr frakoblet.",
  },
  71: {
    whyCorrect:
      "Lav isolasjonsmotstand (f.eks. under 1 MΩ) indikerer svak eller skadet isolasjon — fare for jordfeil, lekkasjestrøm og brann. Krever feilsøk før idriftsettelse. Det er ikke kosmetisk eller uten betydning.",
    concept:
      "Isolasjon skal begrense lekkasjestrøm. Fukt, alder, mekanisk skade senker MΩ. Lav verdi → RCD kan utløse, jordfeilfare øker. Verifikasjon krever akseptable verdier før drift.",
    practical:
      "Megger viser 0,3 MΩ på eldgammel kabel i kjeller — montøren feilsøker fukt og skade, bytter kabel før idrift.",
    examTrap:
      "«Perfekt anlegg» og «kosmetisk feil» bagatelliserer lav MΩ. Lav isolasjon er alvorlig teknisk funn.",
    wrong: {
      B: "Lav MΩ indikerer ikke perfekt anlegg — tvert imot, isolasjonssvikt.",
      C: "Isolasjonsfeil er ikke kosmetisk — den er sikkerhetskritisk.",
      D: "Lav isolasjon har stor betydning for jordfeil og brannrisiko.",
    },
    rule: "Lav MΩ = mulig isolasjonsfeil — feilsøk før idrift.",
  },
  72: {
    whyCorrect:
      "Resultat av isolasjonsmåling skal dokumenteres i protokoll eller samsvarserklæring. Verifikasjon krever sporbar dokumentasjon (K14/K20). Glemmes eller kun muntlig er ikke godkjent.",
    concept:
      "Dokumentasjon av måleresultater er del av kvalitetssikring og juridisk sporbarhet. Ved hendelse eller reklamasjon viser protokoll hva som ble målt. NEK 400 og internkontroll krever registrering.",
    practical:
      "Montøren fyller ut måleprotokoll med MΩ-verdier, dato og signatur ved overtakelse. Kunde får kopi med samsvarserklæring.",
    examTrap:
      "«Glemmes» og «aldri noteres» bryter krav til verifikasjon. Dokumentasjon er obligatorisk, ikke valgfritt.",
    wrong: {
      B: "Glemme resultater bryter verifikasjonskrav og sporbarhet.",
      C: "Aldri notere er direkte imot NEK 400 og god praksis.",
      D: "Kun muntlig uten logg gir ingen dokumentasjon ved tvist eller hendelse.",
    },
    rule: "Isolasjonsmåling skal dokumenteres.",
  },
  73: {
    whyCorrect:
      "Jordingsmåling verifiserer at feilstrøm har tilstrekkelig vei til jord slik at vern utløser raskt. Lav loop impedance og god PE-forbindelse er nødvendig for TN-system. Spenning, effekt og belysning er andre målinger.",
    concept:
      "Ved jordfeil må feilstrøm returnere via PE til transformator med lav impedans. Høy jordingsmotstand eller loop impedance gir langsom eller manglende utkobling. Jordingsmåler verifiserer at systemet oppfyller krav.",
    practical:
      "Montøren måler loop impedance på stikkontakt — verifiserer at vern utløser innen kravtid ved jordfeil. Dårlig jordspyd eller løs PE gir høy verdi.",
    examTrap:
      "Spenning, effekt og belysning er distraktorer. Jordingsmåling handler om feilstrømvei og vernutløsning.",
    wrong: {
      B: "Spenning på fase er annen måling — jordingsmåling verifiserer feilstrømvei.",
      C: "Effektforbruk måles med P=UI — ikke jordingsmåling.",
      D: "Belysningsnivå (lux) er helt annet fagområde.",
    },
    rule: "Jordingsmåling = feilstrøm har vei til jord, vern utløser.",
  },
  74: {
    whyCorrect:
      "PE-leder (Protective Earth) er beskyttelsesjord — fører feilstrøm til jord og utløser vern. Den er ikke fase, nøytral med arbeidstrøm eller signalleder. Grønngul farge i Norge.",
    concept:
      "PE er dedikert jordleder for sikkerhet. Fase (L) bærer arbeidsstrøm. Nøytral (N) bærer returstrøm. PE skal ikke bære arbeidsstrøm under normal drift — kun feilstrøm. Forveksling av PE og N er livsfarlig.",
    practical:
      "Montøren kobler grønngul PE til jordklemme i stikkontakt og tavle. Kontinuitetstest bekrefter PE fra uttak til jordspyd.",
    examTrap:
      "PE forveksles med N (returstrøm) eller L (fase). PE = beskyttelsesjord, aldri arbeidsleder.",
    wrong: {
      B: "Faseleder (L) bærer arbeidsstrøm — ikke PE.",
      C: "Nøytral (N) bærer planlagt returstrøm — PE er kun for feilstrøm.",
      D: "Signalleder for styring er ikke PE — PE er beskyttelsesjord.",
    },
    rule: "PE = beskyttelsesjord (Protective Earth).",
  },
  75: {
    whyCorrect:
      "Jordingsmåling er del av verifikasjon ved ferdigstillelse og feilsøking — ikke kun visuell kontroll eller teoretisk prosjektering. Feltmåling med riktig instrument er obligatorisk for å bekrefte at anlegget fungerer ved jordfeil.",
    concept:
      "Verifikasjon (K14/K15) inkluderer måling av isolasjon, jording og kontinuitet. Visuell kontroll alene er utilstrekkelig. Jordingsmåling dokumenteres i protokoll. Feilsøking ved mistanke om dårlig jord krever også måling.",
    practical:
      "Ved overtakelse måler montøren loop impedance og jordingsmotstand — dokumenterer i protokoll. Ved RCD som ikke utløser ved jordfeil feilsøkes jordingsvei med måling.",
    examTrap:
      "«Kun visuell» og «kun prosjektering» uten feltmåling er utilstrekkelig. Verifikasjon krever faktisk måling.",
    wrong: {
      B: "Visuell kontroll av kabel farge er ikke jordingsmåling — måling krever instrument.",
      C: "Prosjektering uten feltmåling verifiserer ikke faktisk jordingskvalitet.",
      D: "Intern revisjon uten teknisk måling erstatter ikke jordingsverifikasjon.",
    },
    rule: "Jordingsmåling = verifikasjon ved ferdigstillelse/feilsøking.",
  },
  76: {
    whyCorrect:
      "Dårlig jordforbindelse gir høy impedans i feilstrømkretsen — vern utløser ikke tilstrekkelig raskt eller ikke i det hele tatt. Person kan utsettes for farlig spenning på kapslinger. Lavere regning og bedre isolasjon er irrelevante.",
    concept:
      "TN-system forutsetter lav impedans mellom feilpunkt og jord. Dårlig jordspyd, korrosjon, løs PE eller for høy loop impedance svekker feilbeskyttelse. Utløsningstid økes — sjokkrisko.",
    practical:
      "Eldre anlegg med rustent jordspyd — loop impedance for høy, automat utløser ikke ved jordfeil. Montøren forbedrer jordforbindelse og måler på nytt.",
    examTrap:
      "«Lavere regning» og «ingen konsekvens» bagatelliserer dårlig jord. Feilbeskyttelse kan være helt ute av funksjon.",
    wrong: {
      B: "Lavere regning har ingen sammenheng med jordingskvalitet.",
      C: "Dårlig jord gir ikke bedre isolasjon — feilbeskyttelse svekkes.",
      D: "Dårlig jord har alvorlig konsekvens for feilbeskyttelse og personsikkerhet.",
    },
    rule: "Dårlig jord = feilbeskyttelse fungerer ikke tilstrekkelig.",
  },
  77: {
    whyCorrect:
      "Før berøring av anlegg etter antatt avspenning skal spenningsløs tilstand verifiseres med spenningsprøver — ikke anta, se på bryter eller spørre kollega. FSE krever dette som obligatorisk steg.",
    concept:
      "Spenningsprøver er det siste sikkerhetsnettet før berøring. Bryter kan være feil merket; kollega kan ha koblet inn igjen. To-polet spenningsprøver på alle poler. Først etter 0 V på alle kombinasjoner: jord og arbeid.",
    practical:
      "Montøren kobler fra B16, låser med LOTO, tester L-N, L-PE, N-PE med spenningsprøver — alle spenningsløse. Først da tas hansker av og arbeid påbegynnes.",
    examTrap:
      "«Anta spenningsløst» og «spørre kollega» har forårsaket dødsulykker. Spenningsprøver er obligatorisk — ingen unntak.",
    wrong: {
      B: "Anta spenningsløst bryter FSE — alltid verifiser med spenningsprøver.",
      C: "Se på bryter viser ikke om annen har koblet inn eller kabel er feil merket.",
      D: "Spørre kollega uten måling er ikke godkjent verifikasjon.",
    },
    rule: "Etter avspenning: verifiser spenningsløst med spenningsprøver.",
  },
  78: {
    whyCorrect:
      "Sikker målerutine følger strukturert prosess: planlegge, avspenne, verifisere spenningsløst, måle, dokumentere. Hoppe over steg eller måle live uten grunn øker risiko.",
    concept:
      "Systematisk tilnærming reduserer menneskelige feil. Planlegging inkluderer risikovurdering og valg av instrument. Avspenning med LOTO. Verifikasjon med spenningsprøver. Måling med riktig modus. Dokumentasjon av resultater.",
    practical:
      "Montøren følger sjekkliste: LOTO → spenningsprøver → isolasjonsmåling → protokoll. Kollega kontrollerer at ingen steg hoppes over.",
    examTrap:
      "«Kun måle live» og «hoppe over verifikasjon» er farlige snarveier. Full rutine er standard.",
    wrong: {
      B: "Kun måle live uten avspenning er unødvendig risiko ved de fleste arbeider.",
      C: "Dokumentere uten måling gir ingen teknisk verifikasjon.",
      D: "Hoppe over verifikasjon bryter FSE og god måleteknikk.",
    },
    rule: "Sikker måling: planlegg → avspenn → verifiser → mål → dokumenter.",
  },
  79: {
    whyCorrect:
      "Ohm-modus på multimeter på live kurs er farlig og feil — lav impedans kortslutter spenning, kan skade meter, utløse gnist og gi personskade. Aldri bruk ohms-modus på spenningssatt anlegg.",
    concept:
      "Ohms-modus er designet for avspent krets med begrenset testspenning fra batteri. Ved tilkobling til 230 V nett kortsluttes spenningen gjennom meteret. Kan ødelegge sikring, meter og forårsake brannskade.",
    practical:
      "Uerfarne montører har ødelagt multimeter og fått brannskade ved ohms-modus på stikkontakt. Rutine: alltid sjekk modus før probene settes til.",
    examTrap:
      "«Anbefalt» og «påkrevd» på live er livsfarlig feil. Ohms-modus live er aldri tillatt.",
    wrong: {
      B: "Ohms-modus på live er aldri anbefalt — det er farlig.",
      C: "Ohms-modus på live er ikke påkrevd — det er forbudt.",
      D: "Ohms-modus på live er aldri ufarlig.",
    },
    rule: "Aldri ohms-modus på live kurs.",
  },
  80: {
    whyCorrect:
      "LOTO står for Lock-Out Tag-Out — lås og merk utstyr som er avspent for å hindre gjeninnkobling under arbeid. Sentralt sikkerhetstiltak ved arbeid på anlegg.",
    concept:
      "LOTO innebærer fysisk lås på bryter/vern, merkelapp med navn og tid, og verifisering at ingen kan koble inn. Hindrer at kollega eller automatisk system reaktiverer spenning under arbeid. FSE og HMS krever lignende tiltak.",
    practical:
      "Montøren låser hovedbryter med personlig hengelås og merkelapp «Arbeid på kurs 3 — Rollo — 14.06». Først etter ferdig arbeid fjernes lås.",
    examTrap:
      "Falske akronymer (Low ohm test only, Light on terminal) forveksles. LOTO = Lock-Out Tag-Out.",
    wrong: {
      B: "Low ohm test only er ikke LOTO — det er en falsk tolkning.",
      C: "Light on terminal open er ikke LOTO.",
      D: "Long operation time out er ikke LOTO.",
    },
    rule: "LOTO = Lock-Out Tag-Out (lås og merk).",
  },
  81: {
    whyCorrect:
      "Hovedbryterens hovedfunksjon er å kunne frakoble hele fordelingen fra spenning — for service, brann, nødsituasjon eller total vedlikehold. Den er ikke primært for måling, merking eller jording alene.",
    concept:
      "Hovedbryter (hovedvern) sitter etter inntak/måler og foran gruppevern. Kobler fra alle kurser samtidig. Kan være automat eller sikringsswitch. Uskiftbar funksjon i tavle. PE-jording skjer via jordklemme, ikke via hovedbryterens hovedformål.",
    practical:
      "Ved total renovering kobler montøren hovedbryter fra og LOTO — hele boligen spenningsløs. Brannvesen kan be om frakobling via hovedbryter.",
    examTrap:
      "Måling, merking og jording er viktige, men ikke hovedbryterens primære funksjon. Hovedbryter = frakoble hele fordeling.",
    wrong: {
      B: "Måling av spenning gjøres med multimeter — ikke hovedbryterens funksjon.",
      C: "Merking av kurser er kursfortegnelse — ikke hovedbryterens hovedoppgave.",
      D: "Jording skjer via PE og jordklemme — hovedbryter kobler fra spenning.",
    },
    rule: "Hovedbryter = frakoble hele fordelingen.",
  },
  82: {
    whyCorrect:
      "Gruppevern (MCB/automat per kurs) beskytter enkeltkurs mot overlast og kortslutning. Hovedvern beskytter hele inntaket. OV beskytter mot overspenning. Gruppevern er ikke for hele bygget eller kun jordspyd.",
    concept:
      "Tavle hierarki: hovedvern → eventuelt RCD → gruppevern per kurs. Hvert gruppevern beskytter sin kabel og last. Selektivitet sikrer at kun feilkurs kobles ut.",
    practical:
      "Stuekurs har B16, kjøkken B16, komfyr B20/25 — hvert gruppevern beskytter én kurs. Ved kortslutning på stue slås kun stuekurs ut.",
    examTrap:
      "«Hele inntaket» er hovedvern, ikke gruppevern. «Kun OV» og «kun jordspyd» forveksler komponenter.",
    wrong: {
      B: "Hele inntaket beskyttes av hovedvern — gruppevern er per kurs.",
      C: "OV beskytter mot overspenning — ikke overlast per kurs.",
      D: "Jordspyd er jordelektrode — ikke gruppevern.",
    },
    rule: "Gruppevern = beskytter enkeltkurs.",
  },
  83: {
    whyCorrect:
      "Overspenningsvern (OV) beskytter mot transienter og overspenning — typisk fra lyn og bryteroperasjoner. Det er ikke overlastvern (langsom) eller jordfeilvern.",
    concept:
      "Overspenning er spenningstopper over normal nivå — varer millisekunder til mikrosekunder. OV leder overspenning til jord. Beskytter utstyr og installasjon. Overlast og jordfeil håndteres av andre vern.",
    practical:
      "OV monteres typisk ved inntak i tavle. Lynnedslag i nærheten kan indusere overspenning — OV begrenser skade på elektronikk.",
    examTrap:
      "Overlast og jordfeil forveksles med overspenning. OV = transienter/lyn, ikke overstrøm eller lekkasje.",
    wrong: {
      B: "Overlast håndteres av automat/sikring over tid — ikke OV.",
      C: "Jordfeil håndteres av RCD — ikke overspenningsvern.",
      D: "Mørke er irrelevant distraktor.",
    },
    rule: "OV = beskyttelse mot overspenning/transienter.",
  },
  84: {
    whyCorrect:
      "Kursfortegnelse i tavle skal være tydelig og oppdatert — viser hvilken kurs som betjener hvilke rom og utstyr. Krav i NEK 400 for merking og oversikt. Muntlig eller skjult er ikke godkjent.",
    concept:
      "Kursfortegnelse er kart over tavlens kurser. Ved feilsøking og nødsituasjon sparer tydelig merking tid og feil. Oppdateres ved endringer. Inkluderer kursnummer, rom, vern-type og eventuelt RCD-gruppe.",
    practical:
      "Montøren merker «Kurs 4 — Bad — B10 — 30 mA RCD» på kursfortegnelse og vern. Ved tilbygg oppdateres listen.",
    examTrap:
      "«Mangler alltid» og «kun muntlig» bryter krav. Kursfortegnelse skal være synlig og oppdatert.",
    wrong: {
      B: "Kursfortegnelse skal ikke mangle — det er krav til merking.",
      C: "Kun muntlig gir ingen varig oversikt for andre brukere.",
      D: "Skjult kursfortegnelse er ugyldig — skal være tydelig tilgjengelig.",
    },
    rule: "Kursfortegnelse = tydelig og oppdatert.",
  },
  85: {
    whyCorrect:
      "Typisk rekkefølge fra nett: inntak → måler → hovedvern → kurser. Strømmen kommer fra nettselskap via inntakskabel, gjennom måler for avregning, hovedvern for total frakobling, deretter gruppevern og kurser.",
    concept:
      "Fordelingskjeden beskriver hvordan spenning fordeles fra nett til forbrukere. Inntak er tilknytningspunkt. Måler måler forbruk. Hovedvern beskytter og frakobler alt. Gruppevern per kurs.",
    practical:
      "Montøren installerer tavle med inntak øverst, måler, hovedbryter B25, deretter RCD og gruppevern for hver kurs. Feilsøking starter fra inntak og nedover.",
    examTrap:
      "«Kurs → inntak» og «PE → L direkte» er fysisk feil rekkefølge. Standard er inntak først fra nett.",
    wrong: {
      B: "Kurs kommer etter inntak — ikke før. Inntak er nett-tilknytning.",
      C: "Kurs uten inntak har ingen nett-tilknytning.",
      D: "PE og L direkte er kortslutning — ikke fordelingsrekkefølge.",
    },
    rule: "Rekkefølge: inntak → måler → hovedvern → kurser.",
  },
  86: {
    whyCorrect:
      "Komfyr har høy effekt og krever typisk egen kurs med høyere vern og kabeldimensjon — ofte tre faser. Delt kurs med lamper eller 6 A vern er utilstrekkelig.",
    concept:
      "Store laster krever dedikert kurs dimensjonert for Ib. Komfyr kan trekke 20–32 A per fase. Egen kurs unngår overlast på andre forbrukere og muliggjør riktig vern. NEK 400 har krav til komfyrkurs.",
    practical:
      "Nytt kjøkken får 5G6 eller 5G10 komfyrkurs med B20/25 og egen automat. Aldri delt med belysning.",
    examTrap:
      "«Delt med lamper» og «6 A alltid» undervurderer komfyrlast. Komfyr = egen kurs, høyere dimensjon.",
    wrong: {
      B: "Delt kurs med lamper gir overlastrisiko — komfyr trenger egen kurs.",
      C: "Ingen vern er ulovlig — alltid vern på kurs.",
      D: "6 A vern er for lavt for komfyr — typisk B20/25 eller høyere.",
    },
    rule: "Komfyr = egen kurs, høyere vern/dimensjon.",
  },
  87: {
    whyCorrect:
      "Belastningsstrøm Ib brukes til å dimensjonere vern og kabel — beregnet fra P/U og samtidighetsfaktor. Det er ikke for kabel farge, målerplassering eller antall stikk uten belastningsberegning.",
    concept:
      "Ib er strømmen kretsen faktisk belastes med under normal drift. Grunnregel Iz ≥ In ≥ Ib. Beregning: Ib = P/(√3×U×cos φ) for trefase, Ib = P/U for enfase. Samtidighet reduserer Ib ved mange kurser.",
    practical:
      "Komfyr 7,4 kW enfase: Ib = 7400/230 ≈ 32 A — krever B32 og 5G6. Stue med lamper og TV: Ib beregnes med samtidighet.",
    examTrap:
      "Farge, plassering og antall stikk uten beregning er distraktorer. Ib = dimensjonering av vern og kabel.",
    wrong: {
      B: "Kabel farge følger standard — Ib styrer dimensjon, ikke farge.",
      C: "Målerplassering er installasjonsvalg — ikke Ib-beregning.",
      D: "Antall stikk krever Ib-beregning for total last — ikke fastsettelse uten belastning.",
    },
    rule: "Ib = belastningsstrøm → dimensjoner vern og kabel.",
  },
  88: {
    whyCorrect:
      "TN-C-S innebærer at PEN (kombinert jord/nøytral) splittes til N og PE i fordelingstavle — typisk norsk inntakssystem. Etter tavle er N og PE separat.",
    concept:
      "TN-C-S: inntak har PEN. I tavle splittes PEN til N (nøytral) og PE (beskyttelsesjord). Fra tavle ut er systemet TN-S (separate N og PE). PEN splittes ikke i hver stikkontakt.",
    practical:
      "Inntakskabel 4G16 eller 5G16 har PEN. I tavle kobles PEN til N-skinne og PE-skinne via kortslutningsplate eller separat klemme. Montøren sjekker at PE aldri bærer arbeidsstrøm.",
    examTrap:
      "«Hver stikkontakt» og «aldri» er feil. Splitt skjer i tavle — standard norsk praksis.",
    wrong: {
      B: "PEN splittes ikke i hver stikk — det skjer i fordelingstavle.",
      C: "Solcelle er irrelevant — TN-C-S gjelder inntak generelt.",
      D: "TN-C-S splittes alltid i tavle i norsk praksis — ikke «aldri».",
    },
    rule: "TN-C-S: PEN splittes til N og PE i tavle.",
  },
  89: {
    whyCorrect:
      "Formål med jording (PE) er feilstrømvei og beskyttelse mot farlig spenning på kapslinger — ved jordfeil fører PE strøm til jord og utløser vern. PE erstatter ikke RCD; øker ikke spenning i N; reduserer ikke kabel uten beregning.",
    concept:
      "PE skaper lavimpedans vei for feilstrøm. Metallkapslinger kobles til PE — ved isolasjonssvikt utløses vern før person berører spenningssatt kapsling. Utjevner potensial. Komplementerer RCD, erstatter ikke.",
    practical:
      "Vaskemaskin kobles med L, N og PE. Ved jordfeil i motor går strøm via PE — automat/RCD utløser. Montøren verifiserer PE-kontinuitet.",
    examTrap:
      "«Erstatte RCD» og «redusere kabel» forveksler PEs rolle. PE = feilstrømvei og kapslingsbeskyttelse.",
    wrong: {
      B: "PE øker ikke spenning i nøytral — den fører feilstrøm til jord.",
      C: "PE erstatter ikke jordfeilvern — begge er nødvendige i TN.",
      D: "PE reduserer ikke kabeldimensjon — dimensjonering følger Ib og Iz.",
    },
    rule: "PE = feilstrømvei + beskyttelse mot spenning på kapsling.",
  },
  90: {
    whyCorrect:
      "Potentialutjevning kobler ledende deler (rør, kummer, armaturer) for å unngå potensialforskjell ved feil — alt på samme potensial reduserer sjokkrisko. Det er ikke kobling av L-L eller L-N.",
    concept:
      "Ved feil kan ledende deler få spenning. Utjevning binder dem til PE slik at potensialforskjell mellom f.eks. dusjarmatur og rør er minimal. Supplerende og hovedutjevning.",
    practical:
      "I bad kobles rør, dusjstang og eventuelt badekar til utjevningsskinne og PE. Montøren måler kontinuitet mellom deler.",
    examTrap:
      "«Kun fase og fase» og «kun N og L» forveksler utjevning med strømkobling. Utjevning = ledende deler til samme potensial.",
    wrong: {
      B: "Fase og fase er strømforsyning — ikke potentialutjevning.",
      C: "N og L er arbeidsledere — utjevning kobler ledende deler til PE.",
      D: "Utjevning kobler definitivt — «ingenting» er feil.",
    },
    rule: "Potentialutjevning = koble ledende deler, unngå potensialforskjell.",
  },
  91: {
    whyCorrect:
      "I TN-system returnerer feilstrøm via PE/PEN til transformatorens jordede nøytralpunkt — det er derfor «TN» (Terra, jordet nøytral). Ikke via luft, isolasjon eller batteri.",
    concept:
      "TN: nøytral er jordet ved transformator. Ved jordfeil går strøm L → feil → PE/PEN → N → transformator. Loop må ha lav impedans for rask utkobling. Forskjell TN-C, TN-S, TN-C-S.",
    practical:
      "Ved jordfeil i komfyr går strøm via PE til tavle, videre via PEN/N til transformator — B20 utløser. Montøren forstår returvei ved feilsøking.",
    examTrap:
      "Luft, isolasjon og batteri er absurde returveier. TN = jord tilbake via PE/PEN.",
    wrong: {
      B: "Feilstrøm returnerer ikke via luft — den trenger ledende vei.",
      C: "Isolasjon hindrer strøm — ikke returvei.",
      D: "Batteri er ikke del av nettjordingsystemet.",
    },
    rule: "TN: feilstrøm retur via PE/PEN til transformator.",
  },
  92: {
    whyCorrect:
      "PE-leder skal aldri brytes for å «fikse» jordfeil — brudd fjerner feilstrømvei og kan gjøre kapslinger livsfarlige. PE skal aldri fjernes, byttes med N eller brukes som fase.",
    concept:
      "Å bryte PE for å stoppe RCD-utløsning er livsfarlig juks. RCD utløser av god grunn — feilen må repareres. PE er permanent del av sikkerhetssystemet. Forveksling PE/N er forbudt.",
    practical:
      "Huseier som klapper ut PE for å unngå RCD-utløsning utsetter seg for dødelig spenning på vaskemaskinkapsling. Montøren reparerer isolasjonsfeil — aldri bryter PE.",
    examTrap:
      "«Alltid fjernes» og «byttes med N» er direkte farlige. PE skal aldri brytes som løsning.",
    wrong: {
      B: "PE skal aldri fjernes — det er obligatorisk sikkerhetsleder.",
      C: "PE og N skal aldri byttes — forskjellige funksjoner.",
      D: "PE skal aldri brukes som fase — det er beskyttelsesjord.",
    },
    rule: "PE skal aldri brytes for å «fikse» jordfeil.",
  },
  93: {
    whyCorrect:
      "Kabeldimensjon velges etter belastning (Ib) og forlegning (installasjonsmetode som påvirker Iz) — ikke farge, verktøymerke eller lengde uten strøm. NEK 400 tabeller gir Iz.",
    concept:
      "Kabeldimensjon (mm²) bestemmer strømføringsevne Iz. Forlegning (i rør, på kabelbro, i isolasjon) reduserer eller øker Iz. Ib fra belastning styrer minimum. Regel Iz ≥ In ≥ Ib.",
    practical:
      "Stuekurs 16 A i rør i vegg: 3G2,5 har Iz tilstrekkelig. Komfyr 32 A: 5G6. Montøren slår opp Iz i NEK 400 etter forlegning.",
    examTrap:
      "Farge, merke og lengde uten strøm er distraktorer. Dimensjon = belastning + forlegning.",
    wrong: {
      B: "Kabel farge er standardisert — ikke dimensjoneringsgrunnlag.",
      C: "Verktøymerke påvirker ikke kabelvalg.",
      D: "Lengde alene uten strøm gir ikke dimensjon — Ib og Iz styrer.",
    },
    rule: "Kabeldimensjon etter belastning (Ib) og forlegning (Iz).",
  },
  94: {
    whyCorrect:
      "3G2,5 betyr 3 ledere med 2,5 mm² tverrsnitt — standard kabelmerking i Norge. G = jord (grønngul), tallet = antall ledere, 2,5 = mm². Ikke kW, volt, ampere eller meter.",
    concept:
      "Kabelmerking: antall ledere + G (med jord) + tverrsnitt. 3G2,5 = L, N, PE med 2,5 mm². 5G6 = tre faser + N + PE med 6 mm². Vanlig for stikkontaktkurser.",
    practical:
      "Montøren bestiller 3G2,5 for stuekurs — tre ledere, 2,5 mm². Komfyr får 5G6 eller 5G10. Merking leses på kabeldrum og i prosjekt.",
    examTrap:
      "3 kW, 3 V, 3 kurs forveksles med 3 ledere. G2,5 = 3 ledere, 2,5 mm².",
    wrong: {
      B: "3 kW og 2,5 timer er effekt og tid — ikke kabelmerking.",
      C: "3 V og 2,5 A er spenning og strøm — ikke kabelbetegnelse.",
      D: "3 kurs og 2,5 m er antall kurser og lengde — ikke standard merking.",
    },
    rule: "3G2,5 = 3 ledere, 2,5 mm² tverrsnitt.",
  },
  95: {
    whyCorrect:
      "Grunnregel for dimensjonering: Iz ≥ In ≥ Ib — kabelens strømføringsevne minst like stor som vernets nominelle strøm, som minst dekker belastningsstrømmen. Forenklet men fundamental.",
    concept:
      "Iz fra NEK 400 tabell etter forlegning. In = automatmerking (B16 = 16 A). Ib = beregnet laststrøm. Kabel må tåle In; vern må beskytte kabel og tillate Ib. Koordinert valg.",
    practical:
      "Stue Ib=14 A: velg B16 (In=16), 3G2,5 med Iz≥20 A. Alt koordinert. Montøren dokumenterer valg i kursfortegnelse.",
    examTrap:
      "«Minst mulig kabel» og «størst vern uten kontroll» er farlige snarveier. Iz ≥ In ≥ Ib er grunnregelen.",
    wrong: {
      B: "Minst mulig kabel uten beregning gir overoppheting.",
      C: "Størst vern uten kontroll gir dårlig kabelbeskyttelse.",
      D: "Det finnes klare regler — Iz ≥ In ≥ Ib.",
    },
    rule: "Dimensjonering: Iz ≥ In ≥ Ib.",
  },
  96: {
    whyCorrect:
      "For liten kabel ved høy strøm gir overoppheting og brannfare — lederen tåler ikke termisk belastning. I²R-tap blir varme. Kabel må dimensjoneres for Ib og forlegning.",
    concept:
      "Kabel har maksimal strøm den kan føre uten overoppheting — avhengig av tverrsnitt og forlegning. Overbelastning over tid øker temperatur, svekker isolasjon, kan antenne. Vern skal utløse, men undersized kabel er farlig.",
    practical:
      "1,5 mm² kabel på 20 A last overopphetes — isolasjon smelter, brannfare. Montøren oppgraderer til 2,5 mm² og B16.",
    examTrap:
      "«Lavere risiko» og «bedre isolasjon» er feil. For liten kabel = overoppheting, ikke forbedring.",
    wrong: {
      B: "Overoppheting øker risiko — ikke senker den.",
      C: "Overoppheting svekker isolasjon — forbedrer den ikke.",
      D: "For liten kabel har stor effekt — termisk skade og brann.",
    },
    rule: "For liten kabel + høy strøm = overoppheting/brannfare.",
  },
  97: {
    whyCorrect:
      "Selektivitet betyr at vern nærmest feilen løser ut først — lokal utkobling minimerer påvirkning. Hele anlegget skal ikke slås ut ved feil på én kurs.",
    concept:
      "Vern hierarki: hovedvern → undervern → gruppevern. Ved feil skal lavest nivå med tilstrekkelig beskyttelse utløse først. Tid- og strømselektivitet. Koordinering ved prosjektering.",
    practical:
      "Kortslutning på stuekurs — kun B16 for stue utløser, ikke hovedvern eller alle RCD-grupper. Montøren velger vern med selektivitet i mente.",
    examTrap:
      "«Hele anlegget alltid» og «ingen vern» er motsatt av selektivitet. Lokal utkobling er målet.",
    wrong: {
      B: "Hele anlegget ut uten selektivitet — dårlig prosjektering.",
      C: "Vern skal løse ut ved feil — selektivitet styrer hvilket.",
      D: "Kun hovedvern gir ingen lokal beskyttelse.",
    },
    rule: "Selektivitet = vern nærmest feilen løser først.",
  },
  98: {
    whyCorrect:
      "Ved selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD skal 30 mA løse ut først ved jordfeil på kurs — lokal utkobling. 300 mA er tregere/høyere terskel for brannbeskyttelse.",
    concept:
      "Selektivitet i RCD: gruppe-RCD (30 mA) følsommere og nærmere forbruker. Hoved-RCD (300 mA) som backup. Ved jordfeil på én kurs utløser 30 mA — ikke hele huset via 300 mA med mindre feilen er før gruppe-RCD.",
    practical:
      "Jordfeil på vaskemaskin — 30 mA RCD for vaskerom utløser, øvrige kurser forblir på. Montøren forstår hierarki ved feilsøking.",
    examTrap:
      "«300 mA alltid slår ut alle» ignorerer selektivitet. 30 mA gruppe skal gripe inn først ved lokal jordfeil.",
    wrong: {
      B: "300 mA skal ikke alltid slå ut alle ved lokal jordfeil — 30 mA gruppe først.",
      C: "Vern skal løse ut ved jordfeil — spørsmålet handler om rekkefølge.",
      D: "Deaktivering er ikke løsning — selektivitet krever riktig opplegg.",
    },
    rule: "Selektiv RCD: 30 mA gruppe løser først ved kursfeil.",
  },
  99: {
    whyCorrect:
      "Feil vernvalg kan gi brann (for stort vern, kabel ikke beskyttet), utilsiktede utløsninger (for lite vern) eller dårlig beskyttelse. Koordinering mellom vern, kabel og last er nødvendig.",
    concept:
      "Vern må matche kabel Iz og belastning Ib. Feil kurve (B vs C) kan gi feil utløsning. Manglende RCD gir ingen jordfeilbeskyttelse. Koordinering med OV og selektivitet.",
    practical:
      "B16 på 1,5 mm² lang kurs med 18 A last — vern utløser ikke, kabel overopphetes. Montøren velger riktig vern og kabel.",
    examTrap:
      "«Lavere energiforbruk» og «automatisk bedre selektivitet» er feil. Feil vern gir sikkerhetsproblemer.",
    wrong: {
      B: "Feil vern gir ikke lavere energiforbruk — det gir sikkerhetsrisiko.",
      C: "Selektivitet krever bevisst koordinering — ikke automatisk.",
      D: "Feil vern øker termisk risiko — unngår ikke belastning.",
    },
    rule: "Feil vern = brann, feilutløsning eller dårlig beskyttelse.",
  },
  100: {
    whyCorrect:
      "Hovedvern beskytter hele tavle/inntak — før gruppevern som beskytter enkeltkurser. Hierarki: nett → hovedvern → gruppevern → forbruker.",
    concept:
      "Hovedvern (hovedsikring/automat) har høyere In enn gruppevern og beskytter hele fordelingen. Gruppevern beskytter én kurs. Ved total overbelastning eller kortslutning før fordeling kan hovedvern utløse.",
    practical:
      "Tavle med hovedbryter B25 og gruppevern B10/B16/B20 — hovedvern beskytter alt, gruppevern hver kurs. Ved kortslutning på én kurs utløser gruppevern først (selektivitet).",
    examTrap:
      "«Kun én lampe» og «kun PE» forveksler hovedvern med gruppevern. Hovedvern = hele tavle/inntak.",
    wrong: {
      B: "Én lampe er én forbruker — gruppevern, ikke hovedvern.",
      C: "PE er jordleder — ikke vern.",
      D: "Datakurs har gruppevern — hovedvern beskytter hele tavlen.",
    },
    rule: "Hovedvern = beskytter hele tavle/inntak.",
  },
};
