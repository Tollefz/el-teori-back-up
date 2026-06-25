/** Sprint H3 — ELE3030 exam strategy batch 04 (questions 76–100) */

export const EXAM_STRATEGY = {
  76: {
    lookFor:
      "Spørsmålstype om konsekvens av dårlig jordforbindelse — kandidaten skal koble jordingskvalitet til feilbeskyttelse, ikke til drift eller økonomi. Nøkkelord «dårlig jordforbindelse» peker mot høy loop impedance og forsinket eller uteblitt utløsning av vern.",
    keywords:
      "«feilbeskyttelse», «ikke fungerer tilstrekkelig raskt», «jordforbindelse», «feilstrøm», «loop impedance», «PE», «jordspyd» — riktig svar handler om sikkerhet ved jordfeil, ikke strømregning.",
    traps:
      "«Lavere regning alltid» og «ingen konsekvens» frister fordi de høres uskyldige ut — jordingskvalitet påvirker ikke forbruk. «Bedre isolasjon» forveksler jording med isolasjonsmotstand; dårlig jord svekker faktisk beskyttelsen.",
    elimination:
      "Stryk B og D med én gang: jord har ingenting med strømregning eller «ingen konsekvens» å gjøre. Stryk C fordi isolasjon og jord er uavhengige egenskaper. Velg A når alternativet kobler dårlig jord direkte til at vernet ikke utløser raskt nok.",
  },
  77: {
    lookFor:
      "FSE-spørsmål om obligatorisk prosedyre etter avspenning og før berøring. Kandidaten skal gjenkjenne at spenningsprøver er det eneste aksepterte verifikasjonssteget — ikke antakelser, visuell sjekk eller kollega-bekreftelse.",
    keywords:
      "«etter avspenning», «før berøring», «verifisere spenningsløst», «spenningsprøver», «L-N», «L-PE», «N-PE», «to-polet instrument» — alt dette peker mot alternativ A.",
    traps:
      "«Anta spenningsløst», «kun se på bryter» og «spørre kollega uten måling» virker raske i stresset eksamen, men har forårsaket reelle ulykker. ELE3030 tester om kandidaten kjenner det obligatoriske siste sikkerhetsnettet.",
    elimination:
      "Stryk B, C og D fordi ingen av dem innebærer faktisk måling. Bryterposisjon, antagelse og muntlig bekreftelse gir null garanti for spenningsløs tilstand. Velg A — eneste alternativ med konkret verifikasjon via spenningsprøver.",
  },
  78: {
    lookFor:
      "Spørsmål om komplett sikker målerutine — kandidaten skal gjenkjenne alle fem steg i riktig rekkefølge: planlegge, avspenne, verifisere, måle, dokumentere. Dette er prosesskunnskap fra FSE og god målepraksis.",
    keywords:
      "«sikker målerutine», «planlegge», «avspenne», «verifisere», «måle», «dokumentere», «LOTO», «spenningsprøver», «protokoll» — se etter hele kjeden, ikke ett enkelt steg.",
    traps:
      "«Kun måle live» høres effektivt ut, men er unødvendig risiko ved de fleste arbeider. «Kun dokumentere uten måling» og «hoppe over verifikasjon» gir falsk trygghet uten teknisk verdi.",
    elimination:
      "Stryk B og C fordi de utelater enten avspenning/verifikasjon eller faktisk måling. Stryk D fordi verifikasjon er obligatorisk etter FSE. Velg A som eneste alternativ med alle fem steg i én sammenhengende prosess.",
  },
  79: {
    lookFor:
      "Spørsmål om riktig multimetermodus — kandidaten skal skille mellom V-modus (trygt parallelt) og Ω-modus (lav impedans, farlig mot nettspenning). Spørsmålet tester instrumentbruk, ikke kabeldimensjonering.",
    keywords:
      "«Ohm-modus», «multimeter», «live kurs», «farlig og feil», «kortslutning», «230 V», «lav impedans» — riktig svar er alltid negativt om Ω-modus på spenningssatt anlegg.",
    traps:
      "«Anbefalt alltid», «påkrevd» og «ufarlig alltid» frister fordi de høres som «gründig» eller «trygg» metode. I Ω-modus kortslutter kandidaten faktisk nettspenningen gjennom meteret.",
    elimination:
      "Stryk B, C og D — alle tre antyder at ohms-modus på live kurs er akseptabelt. Ingen av dem er riktige; Ω-modus forutsetter avspent krets. Velg A som eneste alternativ som beskriver den reelle faren.",
  },
  80: {
    lookFor:
      "Akronym-spørsmål om LOTO — kandidaten skal kjenne Lock-Out Tag-Out (lås og merk), ikke falle for fonetisk liknende falske forkortelser. Dette er HMS/FSE-prosedyre mot gjeninnkobling under arbeid.",
    keywords:
      "«LOTO», «Lock-out tag-out», «lås og merk», «hengelås», «merkelapp», «gjeninnkobling», «LOTO-prosedyre» — se etter fysisk sikring av bryter, ikke tekniske målinger.",
    traps:
      "«Low ohm test only», «Light on terminal open» og «Long operation time out» er konstruerte distraktorer som ligner på akronymer. ELE3030 bruker ofte slike fonetiske feller på HMS-begreper.",
    elimination:
      "Stryk B, C og D — alle er meningsløse eller fabrikerte uten faglig grunnlag. Ingen handler om fysisk låsing av energikilde. Velg A som eneste alternativ med etablert internasjonal prosedyre.",
  },
  81: {
    lookFor:
      "Funksjonsspørsmål om hovedbryterens rolle i tavlehierarkiet — kandidaten skal skille hovedbryter (frakobler alt) fra måling, merking og jording som tilhører andre komponenter eller prosesser.",
    keywords:
      "«hovedbryter», «hovedfunksjon», «frakoble hele fordelingen», «hovedvern», «B25», «nød», «service», «ett grep» — riktig svar handler om total frakobling.",
    traps:
      "«Kun måle spenning», «kun merke kurser» og «kun jorde anlegget alene» høres faglige ut, men er funksjoner som tilhører multimeter, kursfortegnelse og PE-skinne — ikke hovedbryteren.",
    elimination:
      "Stryk B og C fordi de beskriver dokumentasjon og måling, ikke frakobling. Stryk D fordi jording skjer via PE, ikke via hovedbryterens funksjon. Velg A når alternativet handler om å koble fra hele fordelingen.",
  },
  82: {
    lookFor:
      "Spørsmål om selektivitet og tavlehierarki — kandidaten skal vite at gruppevern (MCB) beskytter én enkelt kurs, mens hovedvern beskytter hele inntaket. Ikke forveksle med OV eller jordspyd.",
    keywords:
      "«gruppevern», «enkeltkurs», «MCB per kurs», «B16», «selektivitet», «én kurs» — se etter presis avgrensning til én kurs, ikke hele anlegget.",
    traps:
      "«Hele inntaket uten unntak» høres mer «beskyttende» og helhetlig, men det er hovedvernets oppgave. «Overspenningsvern for hele bygget» og «jordspyd utenfor tavle» er helt andre komponenter.",
    elimination:
      "Stryk B fordi hele inntaket = hovedvern. Stryk C og D fordi OV og jordspyd ikke er gruppevern. Velg A — eneste alternativ som presiserer én kurs og én kurs alene.",
  },
  83: {
    lookFor:
      "Spørsmål om overspenningsvern (OV) og hvilken fare det håndterer — kandidaten skal skille transienter/overspenning fra overlast (MCB), jordfeil (RCD) og irrelevante distraktorer.",
    keywords:
      "«overspenningsvern», «OV», «transienter», «overspenning», «lyn», «bryteroperasjoner», «spenningstopp», «elektronikk» — riktig svar handler om kortvarige spenningstopper.",
    traps:
      "«Kun overlast langsomt» og «kun jordfeil» er langt mer kjente sikkerhetsbegreper fra kurset, og derfor frister de. «Kun mørke» er absurd distraktor som noen velger i stress.",
    elimination:
      "Stryk B fordi langsom overlast = automat (MCB). Stryk C fordi jordfeil = RCD. Stryk D fordi mørke skyldes strømbrudd, ikke OV-funksjon. Velg A når alternativet nevner transienter eller overspenning.",
  },
  84: {
    lookFor:
      "NEK 400-krav om kursfortegnelse — kandidaten skal vite at merking skal være tydelig, oppdatert og skriftlig tilgjengelig på tavledøren, ikke muntlig eller skjult.",
    keywords:
      "«kursfortegnelse», «tydelig og oppdatert», «tavledøren», «NEK 400», «merking», «kursnummer», «skriftlig» — se etter krav om dokumentasjon, ikke snarveier.",
    traps:
      "«Mangler alltid», «kun muntlig» og «skjules» frister som «praktiske snarveier» i travel hverdag, men bryter direkte krav i NEK 400 og gjør feilsøking farlig.",
    elimination:
      "Stryk B, C og D — alle tre bryter med krav om skriftlig, tilgjengelig og oppdatert merking. Velg A som eneste alternativ som beskriver korrekt praksis etter standard.",
  },
  85: {
    lookFor:
      "Spørsmål om fordelingskjede fra nett — kandidaten skal kjenne rekkefølgen inntak → måler → hovedvern → kurser. Energi inn, mål, beskytt, fordel.",
    keywords:
      "«typisk rekkefølge fra nett», «inntak», «måler», «hovedvern», «kurser», «fordelingskjede», «energi inn» — se etter logisk strømning fra nettselskap til forbruker.",
    traps:
      "«Kurs → inntak → sol» og «kun kurs uten inntak» er ulogiske rekkefølger. «PE → L direkte» er åpenbart kortslutning, men kan forvirre kandidaten som leter etter «leder-rekkefølge».",
    elimination:
      "Stryk B og C fordi kurser ikke kan komme før inntak. Stryk D fordi PE til L er kortslutning, ikke fordelingsrekkefølge. Velg A som eneste logiske kjede fra nett til forbruker.",
  },
  86: {
    lookFor:
      "Praktisk dimensjoneringsspørsmål om komfyr — kandidaten skal vite at store laster (6–12 kW) krever dedikert kurs med riktig vern og kabeldimensjon, ikke delt kurs med småforbrukere.",
    keywords:
      "«komfyr», «egen kurs», «høyere vern/dimensjon», «dedikert kurs», «B20–B32», «5G6», «store laster» — se etter separat kurs for høy effekt.",
    traps:
      "«Delt kurs med 10 lamper» undervurderer komfyrens strømbehov. «Ingen vern» og «kun 6 A vern alltid» er ulovlig eller absurd — 6 A gir bare ca. 1380 W, langt under komfyr.",
    elimination:
      "Stryk C og D fordi alle kurser skal ha vern, og 6 A er altfor lite. Stryk B fordi delt kurs gir overlast. Velg A når alternativet krever egen kurs med tilstrekkelig dimensjon.",
  },
  87: {
    lookFor:
      "Dimensjoneringsspørsmål om belastningsstrøm Ib — kandidaten skal vite at Ib er utgangspunktet for valg av vern (In ≥ Ib) og kabel (Iz ≥ In), beregnet fra P/U.",
    keywords:
      "«belastningsstrøm Ib», «dimensjonere vern og kabel», «P/U», «In ≥ Ib», «Iz ≥ In», «effekt og spenning» — se etter strømberegning, ikke estetikk eller fysisk plassering.",
    traps:
      "«Bestemme farge på kabelisolasjon», «beregne målerens visuelle plassering» og «fastsette antall stikk uten belastning» er distraktorer som høres tekniske ut, men handler ikke om dimensjonering.",
    elimination:
      "Stryk B, C og D fordi farge, plassering og antall stikk uten belastning ikke gir Ib. Velg A når alternativet kobler Ib direkte til valg av vern og kabel.",
  },
  88: {
    lookFor:
      "Spørsmål om TN-C-S og PEN-splitting — kandidaten skal vite at PEN splittes én gang i fordelingstavlen til N og PE, ikke ved hver stikkontakt og ikke «aldri».",
    keywords:
      "«TN-C-S», «PEN splittes», «N og PE», «fordelingstavle», «kombinert leder», «inntakssystem» — se etter tavle som splittpunkt.",
    traps:
      "«Hver stikkontakt» er klassisk feil svar — PEN skal ikke gå hele veien til forbruker. «Kun solcelle» og «aldri» er distraktorer som tester om kandidaten kjenner norsk standard praksis.",
    elimination:
      "Stryk B fordi splitting ved hver stikkontakt er forbudt etter inntak. Stryk C og D fordi TN-C-S gjelder ordinært nettilknyttet inntak, og splitting skjer alltid i tavle. Velg A.",
  },
  89: {
    lookFor:
      "Spørsmål om PE-lederens doble funksjon — kandidaten skal vite at PE gir feilstrømvei til jord og holder kapslinger på trygt potensial. PE og RCD er komplementære, ikke erstatninger.",
    keywords:
      "«jording (PE)», «feilstrømvei», «beskyttelse mot farlig spenning på kapsling», «grønngul leder», «jordpotensial» — se etter sikkerhetsfunksjon, ikke dimensjonering.",
    traps:
      "«Erstatte jordfeilvern fullt ut» frister fordi både PE og RCD handler om jordfeil — men PE er feilstrømveien og RCD er sensoren. «Øke spenningen i nøytralleder» og «redusere kabeldimensjon» er teknisk meningsløse.",
    elimination:
      "Stryk B og D fordi de er teknisk usanne eller irrelevante. Stryk C fordi PE erstatter ikke RCD — de jobber sammen. Velg A som beskriver begge hovedfunksjonene til PE.",
  },
  90: {
    lookFor:
      "Spørsmål om potentialutjevning — kandidaten skal vite at utjevning kobler ledende deler (rør, armaturer, kapslinger) til samme potensial via PE, ikke arbeidsledere (L, N).",
    keywords:
      "«potentialutjevning», «ledende deler», «potensialforskjell», «PE», «rør», «armatur», «bad/dusj» — se etter binding av metallkonstruksjoner, ikke strømledere.",
    traps:
      "«Kun fase og fase» og «kun N og L» høres som kobling av strøm, men utjevning handler om passive ledende deler uten arbeidsstrøm. «Ingenting» er direkte galt.",
    elimination:
      "Stryk B og C fordi de beskriver arbeidsledere eller kortslutning, ikke utjevning. Stryk D fordi utjevning definitivt kobler noe. Velg A når alternativet handler om å unngå potensialforskjell.",
  },
  91: {
    lookFor:
      "Spørsmål om TN-systemets jordfeilsløyfe — kandidaten skal vite at jordfeilstrøm returnerer via PE/PEN som ledende metall tilbake til transformator, ikke via luft, isolasjon eller batteri.",
    keywords:
      "«TN-system», «jord tilbake via», «PE/PEN til transformator», «jordet nøytralpunkt», «feilstrømsløyfe», «lav impedans» — se etter lukket krets via jordledere.",
    traps:
      "«Via luft», «via isolasjon» og «via batteri» er absurde distraktorer som noen velger under stress eller distraksjon. Isolasjon stopper strøm — det er ikke returvei.",
    elimination:
      "Stryk B, C og D — luft leder ikke strøm, isolasjon er designet for å stoppe strøm, og batteri er uavhengig energikilde. Velg A som eneste fysisk mulig returvei i TN.",
  },
  92: {
    lookFor:
      "Spørsmål om PE-lederens permanente rolle — kandidaten skal vite at PE aldri skal brytes for å «fikse» utløsende RCD. Riktig handling er å finne og reparere isolasjonsfeilen.",
    keywords:
      "«PE-leder», «aldri brytes», «fikse jordfeil», «RCD utløser», «obligatorisk sikkerhetsleder», «grønngul» — se etter forbud mot å manipulere PE.",
    traps:
      "«Alltid fjernes», «byttes med N» og «kun brukes som fase» er direkte livsfarlige praksisfeil som dessverre forekommer i virkeligheten. ELE3030 tester at kandidaten aldri velger disse.",
    elimination:
      "Stryk B, C og D — alle beskriver farlig manipulering av PE. Velg A som eneste alternativ som bekrefter at PE er permanent og aldri skal brytes for å stoppe RCD.",
  },
  93: {
    lookFor:
      "Grunnleggende dimensjoneringsspørsmål — kandidaten skal vite at kabeldimensjon velges ut fra belastningsstrøm (Ib) og forlegning (som bestemmer Iz fra NEK 400-tabell).",
    keywords:
      "«kabeldimensjon», «belastning og forlegning», «Ib», «Iz», «installasjonsmetode», «NEK 400 tabell», «rør i vegg» — se etter strøm og varme, ikke farge eller merke.",
    traps:
      "«Kun farge», «kun merke på verktøy» og «kun lengde uten strøm» er konstruerte distraktorer. Lengde kan påvirke spenningsfall, men utgangspunktet for Iz er alltid Ib og forlegning.",
    elimination:
      "Stryk B og C fordi farge og verktøymerke er irrelevant. Stryk D fordi lengde alene uten strøm gir ingen dimensjon. Velg A når alternativet nevner både belastning og forlegning.",
  },
  94: {
    lookFor:
      "Spørsmål om kabelmerking — kandidaten skal dekode 3G2,5 som antall ledere (3), med jord (G), og tverrsnitt (2,5 mm²). Ikke forveksle med effekt, spenning eller lengde.",
    keywords:
      "«3G2,5», «3 ledere, 2,5 mm²», «G = jord», «tverrsnitt», «kabelmerking», «L + N + PE» — se etter antall ledere og mm², aldri kW eller meter.",
    traps:
      "«3 kW, 2,5 timer», «3 V, 2,5 A» og «3 kurs, 2,5 m» utnytter at tallene i merkingen ligner på andre enheter. ELE3030 tester om kandidaten kjenner kabelkodesystemet.",
    elimination:
      "Stryk B, C og D — alle tolker tallene som effekt, spenning/strøm eller antall kurser/lengde. Velg A som eneste alternativ med riktig tolkning: ledere og tverrsnitt.",
  },
  95: {
    lookFor:
      "Spørsmål om grunnregelen for dimensjonering — kandidaten skal kjenne Iz ≥ In ≥ Ib som koordinert valg av kabel og vern. Ikke «minst mulig» eller «størst mulig» uten kontroll.",
    keywords:
      "«grunnregel for dimensjonering», «Iz ≥ In ≥ Ib», «koordinert valg», «vern-kabel», «NEK 400» — se etter denne trekantregelen.",
    traps:
      "«Kabel alltid minst mulig» virker kostnadseffektivt, og «vern alltid størst mulig uten kontroll» virker som ekstra sikkerhet — begge gir brannfare ved miskoordinering.",
    elimination:
      "Stryk B og C fordi de bryter koordinering — for liten kabel overopphetes, for stort vern beskytter ikke kabelen. Stryk D fordi klare regler finnes. Velg A med Iz ≥ In ≥ Ib.",
  },
  96: {
    lookFor:
      "Konsekvens-spørsmål om underdimensjonert kabel — kandidaten skal vite at for liten kabel ved høy strøm gir overoppheting og brannfare via P = I²R, ikke lavere risiko eller bedre isolasjon.",
    keywords:
      "«for liten kabel», «høy strøm», «overoppheting», «brannfare», «I²R», «termisk nedbrytning», «Iz» — se etter varme og brann, ikke forbedring.",
    traps:
      "«Lavere risiko», «bedre isolasjon alltid» og «ingen effekt» er direkte motsatt av virkeligheten. For liten kabel er en av de vanligste branntårsakene i norske boliger.",
    elimination:
      "Stryk B, C og D — alle antyder positiv eller nøytral effekt av underdimensjonering. Velg A som eneste alternativ som beskriver overoppheting og brannfare.",
  },
  97: {
    lookFor:
      "Spørsmål om selektivitet — kandidaten skal vite at vernet nærmest feilen løser ut først, slik at resten av anlegget forblir i drift. Ikke total utkobling ved hver liten feil.",
    keywords:
      "«selektivitet», «vern nærmest feilen løser ut først», «lokal utkobling», «gruppevern», «hovedvern sitter stille» — se etter hierarkisk utløsning.",
    traps:
      "«Hele anlegget alltid slås ut» og «ingen vern noensinne løser ut» er ytterpunkter som tester om kandidaten forstår midtveien: riktig vern ut, resten på. «Kun hovedvern brukes» er feil hierarki.",
    elimination:
      "Stryk B og D fordi de beskriver manglende selektivitet. Stryk C fordi vern skal løse ut ved feil — spørsmålet er hvilket. Velg A når alternativet peker på nærmeste vern.",
  },
  98: {
    lookFor:
      "Spørsmål om selektivitet i RCD-hierarki — kandidaten skal vite at 30 mA gruppe-RCD reagerer ved lokal jordfeil på kurs, mens 300 mA hoved-RCD sitter stille. Vern nærmest feilen først.",
    keywords:
      "«30 mA gruppe-RCD», «300 mA hoved-RCD», «selektivt opplegg», «jordfeil på kurs», «30 mA bør løse ut først», «lokal utkobling» — se etter hierarki og følsomhet.",
    traps:
      "«300 mA alltid slår ut alle kurser uten unntak» ignorerer selektivitetsprinsippet. «Ingen av vernene skal løse ut» og «begge permanent deaktiveres» er farlige og ulovlige.",
    elimination:
      "Stryk B fordi 300 mA er for feil FØR gruppe-RCD, ikke etter. Stryk C og D fordi vern skal reagere ved jordfeil, aldri deaktiveres. Velg A — 30 mA gruppe-RCD løser ut lokalt.",
  },
  99: {
    lookFor:
      "Spørsmål om konsekvenser av feil vernvalg — kandidaten skal kjenne tre dimensjoner: karakteristikk (B/C/D), In koordinert med Iz og Ib, og RCD der det kreves. Feil valg gir brann, utilsiktede utløsninger eller dårlig beskyttelse.",
    keywords:
      "«feil vernvalg», «brann», «utilsiktede utløsninger», «dårlig beskyttelse», «koordinering», «B/C/D», «In», «oversized vern» — se etter sikkerhetskonsekvenser.",
    traps:
      "«Alltid lavere energiforbruk» frister fordi vern «styrer» noe — men vern kontrollerer bare utkobling, ikke forbruk. «Automatisk bedre selektivitet» og «unngåelse av all termisk belastning» er feil.",
    elimination:
      "Stryk B fordi vern påvirker ikke strømregning. Stryk C fordi selektivitet krever bevisst planlegging. Stryk D fordi feil (særlig oversized) vern øker termisk risiko. Velg A.",
  },
  100: {
    lookFor:
      "Spørsmål om hierarki hovedvern vs gruppevern — kandidaten skal skille: hovedvern beskytter hele tavle/inntak, gruppevern beskytter kun sin ene kurs. Ikke forveksle med enkeltforbruker eller PE.",
    keywords:
      "«hovedvern vs gruppevern», «beskytter hele tavle/inntak», «hierarki», «B25», «inntakskabel», «hele fordelingen» — se etter totalbeskyttelse vs kursbeskyttelse.",
    traps:
      "«Kun én lampe» hører til gruppevernet for den kursen, ikke hovedvernet. «Kun PE» og «kun data» er distraktorer som blander vern og ledertype eller enkeltkurs.",
    elimination:
      "Stryk B fordi én lampe = gruppevernets kurs, ikke hovedvern. Stryk C fordi PE er leder, ikke vern. Stryk D fordi datakurs har eget gruppevern. Velg A for hele tavlen/inntak.",
  },
};
