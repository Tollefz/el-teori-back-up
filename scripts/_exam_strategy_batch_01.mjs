/** Sprint H3 — ELE3030 exam strategy batch 1 (questions 1–25) */

export const EXAM_STRATEGY = {
  1: {
    lookFor:
      "Kandidaten møter en ren enhetsoppgave der spørsmålet eksplisitt kobler størrelsesnavnet «spenning» til riktig SI-enhet. Dette er grunnleggende gjenkjenningskunnskap som ELE3030 ofte tester tidlig — fire elektriske størrelser presentert som fire enheter. Les nøyaktig hva som spørres om: ikke strøm, motstand eller effekt.",
    keywords:
      "«enheten for elektrisk spenning», «Volt (V)» og bokstaven V i alternativ A peker direkte mot fasit. Spenning symboliseres med U i formler, men på eksamen er det enhetsnavnet som avgjør. Riktig alternativ nevner volt eksplisitt.",
    traps:
      "Ampere (A) frister fordi strøm føles som «kjernen» i elektrisitet og sikringer merkes i ampere. Watt (W) frister fordi apparater viser watt på merkelapp. Ohm (Ω) frister når kandidaten blander motstand med spenning. Alle tre er elektriske enheter — men for helt andre størrelser.",
    elimination:
      "Steg 1: Bekreft at spørsmålet handler om spenning (U), ikke I, R eller P. Steg 2: Strikk Ampere — det er strømens enhet. Steg 3: Strikk Ohm — det er motstand. Steg 4: Strikk Watt — det er effekt. Steg 5: Volt (V) er det eneste alternativet som matcher spenning.",
  },
  2: {
    lookFor:
      "Kandidaten skal skille mellom to norske nettspenninger: fase–nøytral (L–N) og fase–fase (L–L). Spørsmålet presiserer «fase–nøytral» og «boliganlegg» — det begrenser svaret til vanlig stikkontakt- og belysningsspenning, ikke komfyrkurs eller trefase. Tallene 230 og 400 er begge norske, så presis lesing avgjør.",
    keywords:
      "«fase–nøytral», «norske boliganlegg» og «230 V» hører sammen. Kandidaten som måler mellom L og N i stue eller kjøkken forventer 230 V AC. 400 V nevnes aldri i riktig svar fordi det gjelder mellom to faser.",
    traps:
      "400 V er den sterkeste distraktoren — det er også norsk nettspenning, men mellom L1 og L2 (komfyr, trefase). 110 V minner om amerikansk standard og virker «kjent» fra media. 24 V høres faglig ut som styrespenning eller SELV, men er ikke boligkursspänning.",
    elimination:
      "Steg 1: Noter at spørsmålet sier fase–nøytral, ikke fase–fase. Steg 2: Strikk 400 V — det er L–L-spenning. Steg 3: Strikk 110 V og 24 V — verken USA-standard eller SELV. Steg 4: 230 V er standard L–N i norsk bolig.",
  },
  3: {
    lookFor:
      "En enkel størrelse-til-enhet-oppgave der ampere allerede er gitt i spørsmålsteksten. Kandidaten skal matche enheten A med riktig fysisk størrelse blant fire grunnbegreper. Eksamen tester om kandidaten kan skille de fire grunnstørrelsene uten å regne.",
    keywords:
      "«måles i ampere (A)» og alternativ A «Strøm» er det direkte paret. Symbol I og sikringsbetegnelser som B16 (16 A) støtter samme svar. Spørsmålet gir enheten — kandidaten skal finne størrelsen.",
    traps:
      "Spenning frister fordi volt og ampere ofte måles med samme multimeter. Motstand (ohm) og effekt (watt) er de to andre grunnstørrelsene og virker like «elektriske». Alle fire alternativer er reelle størrelser — bare én måles i ampere.",
    elimination:
      "Steg 1: Ampere er oppgitt — finn hva A betyr. Steg 2: Strikk spenning (volt). Steg 3: Strikk motstand (ohm). Steg 4: Strikk effekt (watt). Steg 5: Strøm er det eneste som måles i ampere.",
  },
  4: {
    lookFor:
      "Kandidaten skal vite hva slags strømform som kommer fra det norske fordelingsnettet til lavspenningsinstallasjoner — ikke fra batterier, solceller eller elektronikk. Spørsmålet skiller nettleveranse fra lokal DC-kilde. Dette er praksiskunnskap montøren bruker ved valg av AC/DC på multimeter.",
    keywords:
      "«fordelingsnettet», «leverer» og «Vekselstrøm (AC)» peker mot fasit. Norsk nett er 230 V AC 50 Hz. Stikkontakt, ikke batteri, er konteksten.",
    traps:
      "Likestrøm (DC) frister sterkt fordi elbiler, powerbanks og solceller dominerer hverdagsbildet. Pulsstrøm høres teknisk ut men er ikke norsk nettstandard. «Ingen av delene» virker forsiktig, men nettet leverer definitivt strøm.",
    elimination:
      "Steg 1: Spørsmålet gjelder fordelingsnett, ikke batteri. Steg 2: Strikk DC — det finnes etter omforming, ikke fra veggstikk. Steg 3: Strikk pulsstrøm og «ingen av delene». Steg 4: Vekselstrøm (AC) er norsk nettleveranse.",
  },
  5: {
    lookFor:
      "Formelgjenkjenningsoppgave der kandidaten skal identifisere Ohms lov blant lignende formler. Nøkkelen er at U, I og R inngår — ikke P (effekt). Eksamen blander ofte Ohms lov med effektformelen for å teste presis formelkunnskap.",
    keywords:
      "«Ohms lov», «U = I × R» og tilstedeværelsen av R (motstand) i formelen peker mot A. Trekanten U = I × R er standard. Alternativ B inneholder P, som avslører at det er effekt, ikke Ohm.",
    traps:
      "P = U × I er den vanligste fellen — effektformelen ligner og inneholder U og I. R = P × I og I = P × R er dimensjonsmessig feil men ser «formellike» ut. Kandidaten som ikke skiller P fra R velger feil.",
    elimination:
      "Steg 1: Ohms lov handler om U, I og R — ikke P. Steg 2: Strikk alle alternativer med P (B, C, D). Steg 3: Bekreft at A har U, I og R i riktig forhold. Steg 4: U = I × R er Ohms lov.",
  },
  6: {
    lookFor:
      "Typisk regneoppgave med norske standardverdier: U = 230 V og R = 23 Ω. Kandidaten skal bruke I = U/R og velge riktig ampereverdi blant fire tall. Eksamen tester om kandidaten regner eller bare leser av tall fra oppgaveteksten.",
    keywords:
      "«R = 23 Ω», «U = 230 V» og svaret «10 A» hører sammen via I = 230 ÷ 23. Tallet 10 er det eneste som følger av deling, ikke av motstandsverdien direkte.",
    traps:
      "23 A er den klassiske fellen — kandidaten tar motstandsverdien (23) som strøm uten å regne. 230 A og 5 A kommer fra feil regneoperasjon. Alle tallene finnes i oppgaven, noe som forsterker fristelsen.",
    elimination:
      "Steg 1: Skriv I = U/R. Steg 2: Sett inn 230/23. Steg 3: Regn ut 10 A. Steg 4: Strikk 23 A (motstand ≠ strøm). Steg 5: Strikk 230 A og 5 A som urealistiske/feilregnet. Steg 6: Velg 10 A.",
  },
  7: {
    lookFor:
      "Konseptoppgave om omvendt proporsjonalitet i I = U/R når U er konstant. Kandidaten skal forutsi retning på strømendring når motstand reduseres — uten å regne tall. Dette tester forståelse av nevneren i formelen, ikke bare hukommelse.",
    keywords:
      "«motstanden reduseres», «spenningen er uendret» og «strømmen øker» er det logiske treklang. Lavere R i nevner gir høyere I. Kortslutning er det ekstreme eksempelet.",
    traps:
      "«Strømmen reduseres» frister fordi motstand intuitivt «bremser» strøm. «Uendret» og «null» virker som trygge svar for kandidaten som er usikker. Eksamen utnytter denne intuitive feilen aktivt.",
    elimination:
      "Steg 1: U er fast — da styrer R strømmen via I = U/R. Steg 2: Lavere R i nevner → høyere resultat. Steg 3: Strikk «reduseres» og «uendret». Steg 4: Strikk «null» (det er åpen krets). Steg 5: Velg «øker».",
  },
  8: {
    lookFor:
      "Definisjonsoppgave om kortslutning — hva skjer med motstand og strøm. Kandidaten skal kjenne det motsatte av normal last: nær null Ω og ekstrem strøm. Dette kobles til vern, brannfare og Ohms lov i praksis.",
    keywords:
      "«kortslutning», «svært lav motstand» og «høy strøm» beskriver samme tilstand. Vern i tavle er laget for å stoppe nettopp dette. I = U/R med R ≈ 0 gir farlig høy I.",
    traps:
      "«Høy motstand og lav strøm» er det stikk motsatte av kortslutning, men frister kandidaten som tror kortslutning «stopper» strømmen. «Ingen strøm» beskriver brudd, ikke kortslutning. «Konstant effekt» er irrelevant.",
    elimination:
      "Steg 1: Kortslutning = R nær null. Steg 2: I = U/R → ekstrem strøm. Steg 3: Strikk «høy motstand og lav strøm». Steg 4: Strikk «ingen strøm» og «konstant effekt». Steg 5: Velg lav motstand + høy strøm.",
  },
  9: {
    lookFor:
      "Formeloppgave for effekt ved resistiv belastning — kandidaten skal gjenkjenne grunnformelen P = U × I blant varianter. «Resistiv belastning» signaliserer at P = U × I gjelder uten cos φ-komplikasjoner. Eksamen skiller effekt fra Ohms lov.",
    keywords:
      "«grunnformelen for effekt», «P = U × I» og «resistiv belastning» peker mot A. Multiplikasjon av spenning og strøm gir watt. Alternativ B har divisjon — det avslører feil.",
    traps:
      "P = U/I forveksles med P = U × I ved å blande multiplikasjon og divisjon. P = R × I og P = U² × R er feil varianter som ser formellignende ut. Kandidaten som nettopp har hatt Ohms lov-oppgaver kan blande formler.",
    elimination:
      "Steg 1: Effekt = P, ikke U/I/R-forhold alene. Steg 2: Grunnformel = multiplikasjon U × I. Steg 3: Strikk B (divisjon), C og D (feil R-kombinasjoner). Steg 4: Velg P = U × I.",
  },
  10: {
    lookFor:
      "Energiberegning E = P × t med enhetskonvertering fra watt til kilowatt. Kandidaten må multiplisere effekt med tid og konvertere W til kW først. Dette er en av de vanligste regnefellene på grunnleggende elektro-eksamen.",
    keywords:
      "«2000 W», «2 timer», «kWh» og svaret «4 kWh» hører sammen: 2 kW × 2 t = 4 kWh. Konvertering ÷1000 er obligatorisk. Energi, ikke effekt, er det som spørres om.",
    traps:
      "2 kWh frister når kandidaten glemmer at tiden er 2 timer, ikke 1. 4000 kWh kommer av å gange 2000 × 2 uten å dele på 1000. 1 kWh er halvparten og virker «lite» men er feil.",
    elimination:
      "Steg 1: Konverter 2000 W → 2 kW. Steg 2: Multipliser med 2 timer. Steg 3: 2 × 2 = 4 kWh. Steg 4: Strikk 2 kWh (feil tid), 4000 kWh (manglende konvertering), 1 kWh. Steg 5: Velg 4 kWh.",
  },
  11: {
    lookFor:
      "Enhetsoppgave som skiller effekt (øyeblikkelig) fra energi (over tid). Kandidaten skal identifisere watt som effektenhet — ikke wattime eller andre varianter. Eksamen tester om kandidaten blander W med Wh/kWh.",
    keywords:
      "«Effekt måles i», «Watt (W)» og skillet mot Wh/kWh peker mot A. Effekt sier noe om «nå» — energi sier noe om «totalt over tid». Symbol P, enhet W.",
    traps:
      "Wattime (Wh) frister fordi ordet «watt» inngår — men Wh er energi (W × t). Joule per time og voltampere-time høres faglig ut men er ikke standard effektenhet i denne konteksten.",
    elimination:
      "Steg 1: Spørsmålet spør om effekt, ikke energi. Steg 2: Strikk Wh, VAh og joule per time. Steg 3: Watt (W) er øyeblikkelig effekt. Steg 4: Velg A.",
  },
  12: {
    lookFor:
      "Enkel effektberegning P = U × I med standard norske tall: 230 V og 10 A. Kandidaten skal multiplisere og velge riktig wattverdi. Desimalfeil og divisjon i stedet for multiplikasjon er typiske feilkilder.",
    keywords:
      "«230 V», «10 A» og «2300 W» — produktet av spenning og strøm. 230 × 10 = 2300. Ingen konvertering nødvendig fordi svaret er i watt, ikke kWh.",
    traps:
      "23 W og 230 W kommer fra desimalfeil eller deling i stedet for multiplikasjon. 0,043 W er absurd lavt (I/U i stedet for U×I) men kan friste ved panikkregning.",
    elimination:
      "Steg 1: P = U × I. Steg 2: 230 × 10 = 2300. Steg 3: Strikk 23 W og 230 W (100× og 10× for lite). Steg 4: Strikk 0,043 W. Steg 5: Velg 2300 W.",
  },
  13: {
    lookFor:
      "Konseptoppgave om seriekoblingens definerende egenskap: strømmen. Kandidaten skal skille hva som er likt i serie versus hva som deles i parallell. Eksamen bytter ofte mellom «strøm» og «spenning» for å teste presis forståelse.",
    keywords:
      "«seriekobling», «strømmen» og «lik gjennom alle elementer» er nøkkeluttrykk. Én strømvei betyr samme I overalt. Spenning fordeles i serie — ikke strøm.",
    traps:
      "«Delt likt» frister fordi noe deles i kretser — men i serie deles spenning, ikke strøm. «Alltid null» og «avhengig av spenning alene» er vagt/feil og tester grunnforståelse.",
    elimination:
      "Steg 1: Serie = én strømvei. Steg 2: Samme strøm gjennom alle elementer. Steg 3: Strikk «delt likt» (det er parallell/strøm). Steg 4: Strikk «null» og «spenning alene». Steg 5: Velg «lik gjennom alle elementer».",
  },
  14: {
    lookFor:
      "Konseptoppgave om parallellkoblingens definerende egenskap: lik spenning over hver gren. Kandidaten skal ikke forveksle med seriekobling der spenning deles. Boliginstallasjon bygger på dette prinsippet.",
    keywords:
      "«parallellkobling», «spenningen over hver gren» og «den samme» peker mot A. Alle grener kobles mellom samme to punkter — full spenning i hver gren.",
    traps:
      "«Delt likt» frister fordi strøm deles i parallell — men spørsmålet spør om spenning. «Summen av alle spenninger» og «0 V» beskriver serie eller brudd, ikke fungerende parallell.",
    elimination:
      "Steg 1: Parallell = felles tilkoblingspunkter. Steg 2: Spenning er lik, strøm deles. Steg 3: Strikk «delt likt» (det gjelder strøm). Steg 4: Strikk «0 V» og «summen». Steg 5: Velg «den samme».",
  },
  15: {
    lookFor:
      "Praksisspørsmål om hvordan boligkurser er koblet fra fordelingstavlen — ikke teoretisk julelys i serie. Kandidaten skal kjenne NEK 400-standard: hver kurs er selvstendig gren med egen automat og 230 V.",
    keywords:
      "«Boligkurser», «normalt koblet» og «Parallelt» hører sammen. Når én kurs løser ut, virker resten — det bekrefter parallellkobling i praksis.",
    traps:
      "Serielt frister fra grunnskoleelektrisitet (julelys) der alle pærer deler strøm. «Blandet serie kun» og «utelukkende i serie» høres tekniske ut men beskriver ikke norsk boligpraksis.",
    elimination:
      "Steg 1: Tenk sikringsskap — hver kurs er egen gren. Steg 2: Én kurs ut, resten virker → parallell. Steg 3: Strikk serielt og serie-varianter. Steg 4: Velg parallelt.",
  },
  16: {
    lookFor:
      "Regeloppgave om totalmotstand i seriekobling — kandidaten skal vite at R summeres, ikke reduseres. Eksamen tester om kandidaten forveksler serie og parallell. Ingen tallregning nødvendig, bare retning.",
    keywords:
      "«Totalmotstand i serie», «øker» og «sum av motstander» (R_total = R1 + R2 + ...) peker mot A. Flere motstander i serie gir høyere total R og lavere strøm.",
    traps:
      "«Synker» er riktig for parallell, ikke serie — den vanligste forvekslingen. «Alltid 0» beskriver kortslutning. «Uavhengig av antall» er direkte feil — hvert element bidrar.",
    elimination:
      "Steg 1: Serie = strømmen gjennom alle etter hverandre. Steg 2: Motstander summeres. Steg 3: Strikk «synker» (parallell). Steg 4: Strikk «0» og «uavhengig». Steg 5: Velg «øker (sum)».",
  },
  17: {
    lookFor:
      "Dokumenttype-spørsmål: hva viser et enlinjeskjema? Kandidaten skal skille elektrisk logikk fra fysisk plassering, økonomi og måleresultater. Dette er praktisk kunnskap ved åpning av sikringsskap.",
    keywords:
      "«Enlinjeskjema», «oversikt over kretser og komponenter» og «elektrisk sammenheng» peker mot A. Brukes for å finne riktig kurs og vern — ikke romgeometri.",
    traps:
      "«Kun fysisk plassering» frister fordi alle tegninger «viser noe» — men det er plantegningens rolle. Jordingsmotstand, priser og arbeidstid er helt andre dokumenttyper.",
    elimination:
      "Steg 1: Enlinjeskjema = elektrisk logikk i tavle. Steg 2: Strikk fysisk plassering (plantegning). Steg 3: Strikk jordingsmotstand (målerapport). Steg 4: Strikk priser og irrelevante alternativer. Steg 5: Velg oversikt over kretser.",
  },
  18: {
    lookFor:
      "Grunnleggende strømvei-spørsmål: hvor flyter arbeidsstrøm i en enkel krets? Kandidaten skal skille L→last→N fra PE, som er beskyttelse, ikke arbeidsstrøm. Eksamen tester om kandidaten forveksler jordleder med nøytral.",
    keywords:
      "«Fase (L) via last til nøytral (N)» er normal arbeidsstrømvei. PE er tilkoblet men leder ikke strøm under normal drift. Symbolene L, N og «last» er sentrale.",
    traps:
      "«N til PE uten last» og «PE til L direkte» frister fordi «jord» høres relevant — men det er jordfeil/kortslutning, ikke normal drift. «Jord til jord» er meningsløst.",
    elimination:
      "Steg 1: Arbeidsstrøm trenger last mellom L og N. Steg 2: PE er beskyttelse, ikke arbeidsvei. Steg 3: Strikk alle PE-varianter. Steg 4: Velg L → last → N.",
  },
  19: {
    lookFor:
      "Sikkerhetsregel om bryterplassering — kandidaten skal vite at bryter alltid skal i faseleder (L), aldri kun i nøytral. Spørsmålet tester NEK 400-prinsipp: av betyr spenningsløs, ikke bare mørkt. Lampen slukner uansett, men fase kan fortsatt være spenningssatt.",
    keywords:
      "«Bryter», «normalt plasseres i» og «Faseleder (L)» er fasitmarkører. Nøytral alene etterlater 230 V i fatning — livsfarlig ved pæreskifte.",
    traps:
      "«Nøytralleder (N) alene» frister fordi lampen slukner — kandidaten ser effekten, ikke spenningen. PE og PEN høres faglig ut men skal aldri brukes som bryterleder.",
    elimination:
      "Steg 1: Bryter skal gjøre lasten spenningsløs. Steg 2: Kun L-bryting oppnår det. Steg 3: Strikk N alene (fase fortsatt spenningssatt). Steg 4: Strikk PE og PEN. Steg 5: Velg faseleder (L).",
  },
  20: {
    lookFor:
      "Dokumenttype-spørsmål om kretsskjema generelt — hva viser det? Kandidaten skal forstå at kretsskjema er abstrakt elektrisk logikk, ikke fysisk layout. Ligner spørsmål 17, men bredere (alle kretsskjematyper).",
    keywords:
      "«Elektrisk sammenheng, ikke nødvendigvis fysisk plassering» er presist riktig. Kretsskjema viser hvem er koblet til hvem — plantegning viser hvor i rommet.",
    traps:
      "«Kun romplassering» frister fordi tegninger assosieres med rom. «Kabelpris» og «arbeidstid» er økonomi/prosjektledelse — ikke tekniske kretsskjemaer.",
    elimination:
      "Steg 1: Kretsskjema = elektrisk logikk. Steg 2: Strikk romplassering. Steg 3: Strikk kabelpris og arbeidstid. Steg 4: Velg elektrisk sammenheng uten fysisk plassering.",
  },
  21: {
    lookFor:
      "HMS-spørsmål om formålet med risikovurdering — proaktivt arbeid før oppstart, ikke teknisk vern eller snarveier. Kandidaten skal kjenne internkontroll-logikken: identifiser farer, velg tiltak, dokumenter. Dette er K01-kompetanse.",
    keywords:
      "«Identifisere farer», «velge tiltak før arbeid» og «før arbeid» peker mot A. Risikovurdering beskytter montøren — vern i tavle beskytter anlegget.",
    traps:
      "«Erstatte vern i tavle» frister fordi vern er synlig sikkerhet — men det er anleggsbeskyttelse, ikke arbeidsbeskyttelse. «Unngå dokumentasjon» og «alltid arbeide ved spenning» er motsatt av HMS.",
    elimination:
      "Steg 1: Risikovurdering = før arbeid, proaktivt. Steg 2: Strikk unngå dokumentasjon. Steg 3: Strikk arbeid ved spenning som hovedregel. Steg 4: Strikk erstatte vern. Steg 5: Velg identifisere farer og velge tiltak.",
  },
  22: {
    lookFor:
      "Definisjonsoppgave om risikomodell i HMS — ikke om elektriske størrelser. Kandidaten skal kjenne at risiko = sannsynlighet × konsekvens. Eksamen legger elektriske distraktorer for å teste om kandidaten skiller fysikk fra HMS.",
    keywords:
      "«Sannsynlighet og konsekvens» er standard risikodefinisjon. Høy konsekvens (elektrisk sjokk) krever tiltak selv ved lav sannsynlighet.",
    traps:
      "«Spenning og strøm» frister som faglig relevante størrelser — men de er fareårsak, ikke risikodefinisjon. «Kabel og vern» er tiltak, ikke risikomodell. «Pris og tid» er prosjektøkonomi.",
    elimination:
      "Steg 1: Spørsmålet definerer risiko, ikke måler den. Steg 2: Strikk elektriske størrelser (spenning/strøm). Steg 3: Strikk tiltak (kabel/vern) og økonomi. Steg 4: Velg sannsynlighet og konsekvens.",
  },
  23: {
    lookFor:
      "Spørsmål om typiske farer spesifikt ved elektroarbeid — ikke generelt HMS. Kandidaten skal navngi de tre livstruende farene: sjokk, brann og lysbue. Ergonomi og administrative forsinkelser er distraktorer.",
    keywords:
      "«Elektrisk sjokk og brann» er kjernefarene. Lysbue ved kortslutning i tavle er tredje typiske fare. Alle tre adresseres i risikovurdering før tavlearbeid.",
    traps:
      "«Kun ergonomiske belastninger» frister som HMS-tema men uten elektrisk risiko. «Administrative forsinkelser» og «kosmetiske skader» er ikke sikkerhetsfarer i risikovurdering.",
    elimination:
      "Steg 1: Elektro = livstruende elektriske farer. Steg 2: Strikk ergonomi uten elektrisk risiko. Steg 3: Strikk administrative og kosmetiske alternativer. Steg 4: Velg elektrisk sjokk og brann.",
  },
  24: {
    lookFor:
      "Kravspørsmål om dokumentasjon av risikovurdering — internkontroll krever skriftlighet. Kandidaten skal vite at muntlig vurdering og rutineunntak ikke holder. Vern i tavle erstatter ikke risikovurdering av arbeidsmetode.",
    keywords:
      "«Dokumenteres» er nøkkelordet. Skriftlig, sporbar og etterprøvbar — kan fremvises ved tilsyn. Ingen unntak for rutineoppgaver.",
    traps:
      "«Kun muntlig uten etterprøvbarhet» frister fordi erfarne montører «vet» risikoen. «Erstattes av vern i fordelingstavle» blander anleggsvern med arbeidsvern. «Utelates ved rutineoppgaver» virker praktisk men er feil.",
    elimination:
      "Steg 1: Internkontroll = skriftlig dokumentasjon. Steg 2: Strikk muntlig uten spor. Steg 3: Strikk erstatte vern. Steg 4: Strikk rutineunntak. Steg 5: Velg dokumenteres.",
  },
  25: {
    lookFor:
      "Hovedregel-spørsmål om arbeidsmetode i elektriske anlegg — FSE/FEL-grunnprinsipp. Kandidaten skal vite at spenningsløst arbeid er normen, og arbeid ved spenning er strengt regulert unntak. Eksamen tester sikkerhetskultur, ikke effektivitet.",
    keywords:
      "«Hovedregelen», «Spenningsløst arbeid» og sekvensen avspenn–LOTO–spenningsprøver peker mot A. Arbeid ved spenning krever særskilte rutiner og kompetanse.",
    traps:
      "«Alltid arbeid ved spenning» frister som «raskest» men bryter hovedregelen. «Arbeid uten verktøy» og «uten HMS» er absurde distraktorer som tester om kandidaten kjenner minimumskrav.",
    elimination:
      "Steg 1: Finn ordet «hovedregelen» — det er normen, ikke unntaket. Steg 2: Strikk alltid ved spenning. Steg 3: Strikk uten verktøy og uten HMS. Steg 4: Velg spenningsløst arbeid.",
  },
};
