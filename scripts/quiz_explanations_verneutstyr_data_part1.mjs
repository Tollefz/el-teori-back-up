/** Phase 2 Verneutstyr — quiz explanations VF01–VF20 (QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md) */

export const EXPLANATIONS_PART1 = {
  VF01: {
    whyCorrect: "Scenarioet tester om kandidaten skiller vanlige arbeidshansker fra elektrisk sjokkvern og kjenner tiltakshierarkiet. Vanlige hansker beskytter mot mekanisk slitasje og kuttskader, ikke mot strømgjennomgang ved berøring av live deler. Når kurser ved siden av er spenningssatt, er riktig respons å stoppe arbeidet og kreve avspenning, fysisk avsperring og organisatorisk sikring — ikke «være forsiktig» med feil utstyr.",
    concept: "Personlig verneutstyr for elektrisk arbeid har spesifikke klasser og bruksområder. Isolerte hansker etter EN 60903 er designet og testet for definerte spenninger og har periodisk kontroll. Vanlige arbeidshansker mangler elektrisk isolasjon og kan til og med holde fuktighet som forverrer kontakt. FSE og interne rutiner plasserer avspenning og arbeidsplasssikring før live-arbeid med unntak. PVU erstatter aldri eliminering av faren.",
    practical: "Lærlingen står foran aktiv næringstavle med live kurser i nærheten. Formannen foreslår vanlige hansker. Montøren stopper, dokumenterer situasjonen og krever at relevante kurser spenningssettes av, låses og merkes før kabeltrekking fortsetter. Han tar ikke imot «forsiktig live»-rutine når arbeidet kan gjøres spenningsløst. Eventuelt isolert verneutstyr vurderes kun etter godkjent risikovurdering.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater tror «hansker = beskyttelse mot strøm» eller at isolerte hansker gjør live arbeid til normal praksis. Formannens autoritet og nærhet til 230 V får mange til å akseptere farlig arbeidsmetode i stedet for å eskalere krav om avspenning.",
    wrong: {
      A: "Vanlige arbeidshansker har ingen dokumentert elektrisk isolasjonsevne. De gir falsk trygghet ved berøring av spenningsførende deler og beskytter ikke mot sjokk på 230 V.",
      B: "Isolerte hansker er supplement ved godkjent unntaksarbeid, ikke grunnlag for å gjøre live kobling til standard rutine. Avspenning og arbeidsplasssikring kommer først i hierarkiet.",
      C: "PVU kan aldri erstatte avspenning uansett hvor «forsiktig» montøren er. «Forsiktig» uten riktig tiltak fjerner ikke spenningen fra live kurser ved siden av.",
    },
    rule: "Vanlige hansker ≠ sjokkvern. Live nærhet → stopp og krev avspenning.",
    examStrategy: {
      lookFor: "Scenario der formann foreslår vanlige hansker ved arbeid nær live anlegg. Kandidaten skal avvise og kreve ordentlig arbeidsplasssikring.",
      keywords: "«vanlige arbeidshansker», «live kurser ved siden av», «stoppe», «avspenning» og «arbeidsplasssikring» peker mot riktig respons.",
      traps: "«Hansker = trygg mot strøm» og «isolerte hansker gjør live OK» er hovedfeller. «PVU erstatter avspenning» tester hierarkiforståelse.",
      elimination: "Steg 1: Vanlige hansker gir ikke sjokkvern. Steg 2: Strikk live som rutine og PVU som erstatning. Steg 3: Velg stopp og krav om avspenning.",
    },
  },

  VF02: {
    whyCorrect: "Spørsmålet tester rekkefølgen i tiltakshierarkiet ved reduksjon av sjokkfare. Første riktige tiltak er avspenning og sikring av anlegget — spenningssetting av, verifisering og LOTO der rutinen krever det. Isolerte hansker og isolert verktøy er personlig verneutstyr som kun supplerer når eliminering av faren ikke er mulig. Eiers forslag om «hansker og koble raskt» hopper over det viktigste steget.",
    concept: "Tiltakshierarkiet rangerer tiltak etter effektivitet: eliminering, substitusjon, teknisk vern, organisatorisk tiltak, og til slutt personlig verneutstyr. Ved arbeid i boligtavle skal normal prosedyre være spenningsløst arbeid. PVU som isolerte hansker beskytter individet, men fjerner ikke faren ved feil eller skadet utstyr. Vernebriller og vernesko adresserer andre risikoer enn hovedfaren — spenning på anlegget.",
    practical: "Montøren skal koble i boligtavle. Eier vil spare tid med live kobling. Montøren forklarer at han først slår av relevant hovedbryter eller kursvern, verifiserer spenningsfrihet, låser og merker, og først da utfører arbeidet. Isolerte hansker tas kun i bruk hvis godkjent unntak og risikovurdering krever det — ikke som standard snarvei.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater velger isolert utstyr fordi det «høres riktig ut elektrisk», men glemmer at avspenning alltid kommer først. «To personer i rommet» og «vernesko først» er distraktorer som flytter fokus fra hovedtiltaket.",
    wrong: {
      A: "Isolerte hansker og verktøy er PVU — supplement, ikke første tiltak. De erstatter ikke avspenning når arbeidet kan gjøres spenningsløst, som er normalt i boligtavle.",
      B: "Vernebriller og vernesko beskytter mot mekanisk skade og synlighet, ikke mot hovedsjokkfaren. Live kobling uten avspenning er feil uansett fot- og øyevern.",
      D: "To personer i rommet gir ikke sikkerhet mot elektrisk sjokk. Det er organisatorisk tiltak som ikke fjerner spenningen og erstatter ikke avspenning og arbeidsplasssikring.",
    },
    rule: "Sjokkfare → avspenning først. PVU er siste supplement, ikke snarvei.",
    examStrategy: {
      lookFor: "Scenario der noen foreslår hansker og rask live kobling. Kandidaten skal identifisere avspenning som første tiltak i hierarkiet.",
      keywords: "«første tiltak», «tiltakshierarkiet», «avspenning», «PVU supplement» og «ikke førstevalg» er fasitmarkører.",
      traps: "Isolert utstyr frister fordi det er elektrisk relevant — men rekkefølgen avgjør. To personer og vernesko er klassiske feilprioriteringer.",
      elimination: "Steg 1: Spør om «første» tiltak → hierarkiet. Steg 2: Strikk PVU og live som start. Steg 3: Velg avspenning og sikring av anlegg.",
    },
  },

  VF03: {
    whyCorrect: "Spørsmålet tester inspeksjon og bruk av isolerte hansker før arbeid ved spenning. Et lite hull i håndflaten bryter isolasjonen fullstendig — strøm finner vei gjennom fuktig hud og defekt materiale. Skadet hanske gir falsk trygghet fordi resten ser fin ut, men elektrisk vern er alt-eller-ingenting. Riktig handling er å ikke bruke hansken og skaffe godkjent erstatning.",
    concept: "Isolerte hansker er personlig verneutstyr med definert spenningssone og visuell inspeksjon før hver bruk. Hull, rifter, oljeflekker eller herdet materiale kompromitterer isolasjonen. EN 60903 krever periodisk testing og merking. Tape over hull, doble vanlige hansker eller bruk på «den andre hånden» er uakseptable improvisasjoner som ikke gir dokumentert beskyttelse. Falsk trygghet er ofte farligere enn bevisst avspenning.",
    practical: "Montøren skal jobbe ved spenning etter godkjent unntak. Ved inspeksjon finner han hull i høyre håndflate. Han legger hansken til side, henter reserve fra lager eller avbestiller live-arbeid til erstatning er klar. Han taper ikke over hullet og bruker ikke vanlige hansker utenpå — det gir ingen elektrisk isolasjon.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Resten ser fin ut» og «bare én liten klemme» får kandidater til å akseptere skadet utstyr. Tape og doble vanlige hansker høres praktiske ut, men gir ingen godkjent isolasjon.",
    wrong: {
      B: "Hull i høyre håndflate gjør hele hansken ubrukelig for elektrisk vern. Å bruke den på venstre hånd løser ikke isolasjonsbruddet — strømvei og kontakt avgjøres av arbeidssituasjonen, ikke hvilken hånd som bærer skaden.",
      C: "Tape over hull gir ikke godkjent isolasjon og kan løsne under arbeid. Det er improvisasjon uten test og merking — ikke erstatning for skadet verneutstyr.",
      D: "Doble vanlige arbeidshansker har ingen dokumentert elektrisk isolasjonsevne. De gir falsk trygghet og kan holde fukt som forverrer kontakt mot live deler.",
    },
    rule: "Hull i isolert hanske = kassér. Ingen tape, ingen doble vanlige hansker.",
    examStrategy: {
      lookFor: "Scenario med skadet isolert hanske og press for å fortsette. Kandidaten skal velge å ikke bruke og erstatte.",
      keywords: "«lite hull», «resten ser fin ut», «falsk trygghet», «ikke bruk» og «skadet isolasjon» peker mot riktig svar.",
      traps: "«Bare venstre hånd» og «tape over» er praktiske distraktorer. «Doble vanlige hansker» tester om kandidaten kjenner krav til isolasjon.",
      elimination: "Steg 1: Hull = brudd i isolasjon. Steg 2: Strikk tape, doble hansker og «annen hånd». Steg 3: Velg ikke bruk og erstatning.",
    },
  },

  VF04: {
    whyCorrect: "Spørsmålet skiller isolert verktøy fra lisens til live arbeid. 1000 V-merket skrujern betyr at verktøyet er designet og testet for isolasjon opp til den klassen — det gjør ikke live jobb på 230 V til standard praksis. FSE og firmas rutiner krever spenningsløst arbeid som hovedregel. Isolert verktøy er supplement ved godkjent unntak, sammen med avspenning der mulig, risikovurdering og riktig PVU.",
    concept: "Isolert håndverktøy etter IEC 60900 har merking for maksimal spenning og kategori. Verktøyet reduserer risiko ved utilsiktet berøring, men eliminerer ikke faren ved arbeid på spenningsførende deler. Vernesko beskytter mot mekanisk skade, ikke strømgjennomgang. RCD reduserer konsekvens ved jordfeil, men erstatter ikke krav om avspenning. Live arbeid krever særskilt kompetanse, godkjenning og ofte to personer — ikke bare riktig skrujern.",
    practical: "Lærlingen vil klemme live stikk med 1000 V-skrujern. Den erfarne montøren stopper ham: verktøyet er til unntaksarbeid etter risikovurdering, ikke til rutinekobling i stikk. Jobben gjøres spenningsløst med avsperring. Isolert verktøy ligger i bilen som reserve for situasjoner der avspenning er umulig — ikke som standardutstyr for hver klemme.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «1000 V-verktøy = trygg live jobb» er den vanligste feilen. Kandidater legger sammen riktig verktøy med feil arbeidsmetode. Vernesko og RCD som «full sikring» forsterker misforståelsen.",
    wrong: {
      A: "1000 V-merking beskriver verktøyets isolasjonsevne, ikke tillatelse til live arbeid som standard. Live kobling krever godkjent unntak, risikovurdering og ofte flere tiltak — ikke bare riktig skrujern.",
      B: "Vernesko beskytter mot støt, penetrering og fall — ikke mot strøm gjennom kroppen ved berøring av live deler. Sko + isolert verktøy erstatter ikke avspenning som hovedregel.",
      D: "RCD reduserer utløsningstid ved jordfeil, men gjør ikke live arbeid trygt eller tillatt som rutine. Den erstatter ikke spenningsløst arbeid og arbeidsplasssikring.",
    },
    rule: "Isolert verktøy = unntak, ikke lisens til live rutine.",
    examStrategy: {
      lookFor: "Scenario der lærling tror 1000 V-verktøy gjør live stikk trygt. Kandidaten skal avvise live som standard praksis.",
      keywords: "«1000 V-merket», «live på 230 V», «unntak», «ikke lisens» og «FSE/rutine» er fasitmarkører.",
      traps: "Verktøymerking forveksles med arbeidstillatelse. Vernesko og RCD som «full pakke» er klassiske distraktorer.",
      elimination: "Steg 1: Merking ≠ live-lisens. Steg 2: Strikk «all live trygg» og sko/RCD som erstatning. Steg 3: Velg unntak, ikke standard.",
    },
  },

  VF05: {
    whyCorrect: "Spørsmålet plasserer personlig verneutstyr i det femte og siste leddet av tiltakshierarkiet. PVU aktiveres når eliminering av faren, substitusjon, teknisk vern og organisatoriske tiltak ikke alene er tilstrekkelige. Det er aldri førstevalg før avspenning, erstatter ikke teknisk vern som RCD og kapsling, og gjelder ikke bare høyspenning — men for alle nivåer der residual risiko krever personlig beskyttelse.",
    concept: "Tiltakshierarkiet er grunnlaget for arbeidsmiljøloven og FSE-praksis. Eliminering betyr å fjerne spenningen. Substitusjon kan være lavspenningsutstyr eller fjernbetjening. Teknisk vern inkluderer dobbelisolasjon, kapsling og jordfeilvern. Organisatorisk tiltak er opplæring, adgangskontroll og arbeidstillatelser. PVU — isolerte hansker, vernebriller, vernesko — beskytter den enkelte når resterende risiko ikke kan fjernes. Feil plassering av PVU gir systematisk undervurdering av faren.",
    practical: "I risikovurdering for tavlearbeid lister montøren først avspenning og LOTO, deretter kapsling og skilting, deretter adgangskontroll — og noterer isolerte hansker kun hvis spenning ikke kan fjernes. Han argumenterer ikke for «hansker først» i møte med formann. PVU sjekkes, merkes og inspiseres, men planlegging starter alltid høyere i hierarkiet.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater plasserer PVU først fordi det er «det montøren tar på seg», eller tror PVU erstatter teknisk vern. «Kun høyspenning» snevrer inn et prinsipp som gjelder generelt.",
    wrong: {
      A: "PVU er aldri første tiltak før avspenning. Å starte med hansker uten å eliminere faren er motsatt av hierarkiet og gir falsk trygghet ved live arbeid.",
      B: "PVU erstatter ikke teknisk vern som kapsling, isolasjon og RCD. Begge har roller, men teknisk vern kommer før organisatorisk og personlig vern i hierarkiet.",
      C: "PVU gjelder ikke bare høyspenning. Lavspenningsarbeid kan også kreve verneutstyr når residual risiko finnes — men det er fortsatt siste forsvar, ikke førstevalg.",
    },
    rule: "PVU = siste forsvar. Eliminer og teknisk vern først.",
    examStrategy: {
      lookFor: "Rent plasserings-spørsmål om PVU i tiltakshierarkiet. Kandidaten skal velge siste forsvar.",
      keywords: "«siste forsvar», «eliminerings-hierarkiet», «supplement» og «ikke alene nok» peker mot riktig plassering.",
      traps: "«Første tiltak» og «erstatning for teknisk vern» er speilbilder av riktig svar. «Kun høyspenning» snevrer feilaktig.",
      elimination: "Steg 1: Hierarki har fem nivåer. Steg 2: Strikk første, erstatning og kun HS. Steg 3: Velg siste forsvar.",
    },
  },

  VF06: {
    whyCorrect: "Spørsmålet tester hva vernesko faktisk beskytter mot. S3-vernesko gir beskyttelse mot støt, fall, penetrering og olje — mekaniske og ergonomiske risikoer ved kabeltrekking. De leder ikke strøm bort som jordingsleder og gir ingen isolasjon mot strømgjennomgang via kroppen ved berøring av live deler. Kollegas påstand om «trygg mot strøm gjennom kroppen» er farlig misforståelse.",
    concept: "Vernesko klassifiseres etter EN ISO 20345 med sikkerhetsskoletter som S1, S3 og tillegg som penetrasjonsbestandig såle. Elektrisk isolasjon finnes i spesialsko (ESD/ isolerende fotvern) — ikke standard S3. Strømgjennomgang avhenger av spenning, fukt, kontakt og kroppens strømvei — vernesko endrer ikke dette ved berøringsskade. Vernesko erstatter ikke isolerte hansker. Synlighet (reflex) er ett av flere krav, ikke hovedformålet med S3.",
    practical: "Montøren trekker kabel i næring med S3-vernesko og isolerte hansker der rutinen krever. Kollega sier skoene gjør ham «trygg mot strøm». Montøren korrigerer: skoene beskytter mot knust glass og tungt fall, men ved berøring av live klemme går strømmen gjennom kroppen uavhengig av fotbeskyttelse. Avspenning og riktig PVU er fortsatt avgjørende.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Vernesko = elektrisk sikkerhet» er vanlig blant lærlinger. Kandidater forveksler mekanisk fotvern med sjokkvern eller tror sko leder strøm til jord som installasjonens PE-leder.",
    wrong: {
      A: "Vernesko leder ikke strøm bort som jordingsleder. PE-leder i anlegget har helt annen funksjon. Sko gir ikke elektrisk beskyttelse mot strømgjennomgang ved berøring.",
      C: "S3-vernesko erstatter ikke isolerte hansker. Fot og hånd har ulike vernekrav — elektrisk arbeid ved spenning krever isolert håndvern, ikke bare vernesko.",
      D: "Synlighet kan være et tilleggskrav, men S3 omfatter støtbeskyttelse, penetrasjon og oljeresistens. Å redusere vernesko til «kun synlighet» misser hovedfunksjonen.",
    },
    rule: "Vernesko = mekanisk fotvern. Ikke sjokkvern ved berøring.",
    examStrategy: {
      lookFor: "Scenario der kollega overvurderer vernesko mot strømgjennomgang. Kandidaten skal skille mekanisk og elektrisk vern.",
      keywords: "«vernesko S3», «støt/fall/penetrering», «ikke strømgjennomgang» og «kroppen» er fasitmarkører.",
      traps: "«Leder strøm bort som jord» og «erstatter hansker» tester elektrisk misforståelse. «Kun synlighet» er for snever.",
      elimination: "Steg 1: Vernesko = fot, mekanisk. Steg 2: Strikk jordleder og hanske-erstatning. Steg 3: Velg støt/fall, ikke strøm gjennom kropp.",
    },
  },

  VF07: {
    whyCorrect: "Spørsmålet tester håndtering av utløpt testdato på isolerte hansker. Periodisk testing og merking er lovpålagt kontroll — utløpt dato betyr at hansken ikke er godkjent for bruk. Formanns «bare én klemme» er press som ikke endrer kravet. Riktig handling er å ikke bruke hansken, skaffe erstatning eller ettersende til test, og melde avvik etter firmas rutine.",
    concept: "Isolerte hansker skal visuelt inspiseres før hver bruk og periodisk testes etter EN 60903 med merking av testdato og maks spenning. Utløpt test betyr at isolasjonsevnen ikke er verifisert innen gyldig intervall. Engangsbruk «én gang» uten gyldig test er like feil. Vasking fornyer ikke testdato — det er visuell rens, ikke elektrisk godkjenning. Å bytte til vanlige hansker uten å si fra skjuler avvik og øker risiko.",
    practical: "Montøren finner utløpt testdato i firmabilen før klemme ved spenning. Formann presser på. Montøren bruker ikke hansken, henter reserve fra lager eller utsetter jobben, og logger avvik i HMS-system. Han bytter ikke til vanlige hansker i smug — det bryter både vernekrav og meldeplikt.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Bare én gang» og «vaske = fornyet» frister under tidspress. Kandidater undervurderer at testdato er juridisk og faglig grense, ikke «papir tull».",
    wrong: {
      B: "Én gangs bruk uten gyldig test er uakseptabelt. Isolasjon kan være degradert usynlig — testdatoen er nettopp kontrollen som verifiserer at hansken fortsatt holder.",
      C: "Vasking fjerner smuss, ikke utløpt test. Elektrisk isolasjonsevne verifiseres kun ved godkjent test — vasking fornyer ikke merking eller godkjenning.",
      D: "Vanlige hansker uten merking gir ingen sjokkvern og er feil erstatning. Å bytte i smug uten avviksmelding bryter rutine og skjuler systemfeil i utstyrskontroll.",
    },
    rule: "Utløpt testdato = ikke bruk. Erstatte, ettersende, meld avvik.",
    examStrategy: {
      lookFor: "Scenario med utløpt test og formanns press. Kandidaten skal velge å ikke bruke og følge avviksrutine.",
      keywords: "«utløpt testdato», «erstatte/ettersende», «melde avvik», «ikke bruke» peker mot riktig handling.",
      traps: "«Én klemme» og «vaske = OK» er tidspress-feller. «Vanlige hansker i stedet» dobler feilen.",
      elimination: "Steg 1: Utløpt test = ugyldig. Steg 2: Strikk engangsbruk og vask. Steg 3: Velg erstatning og avviksmelding.",
    },
  },

  VF08: {
    whyCorrect: "Scenarioet i butikk etter stengetid tester arbeidsplasssikring utover av bryter. Hovedbryter av fjerner spenning, men uten hengelås, skilt og adgangskontroll kan andre — som rengjøringspersonale med nøkkel — slå på igjen uten å vite at montør arbeider i tavle. Mest kritisk mangel er LOTO og skilting som fysisk og organisatorisk sperrer området.",
    concept: "Arbeidsplasssikring etter FSE omfatter avspenning, verifisering av spenningsfrihet, låsing og merking (LOTO), og kontroll av hvem som har adgang. Av bryter alene er reversibelt — hve som helst med nøkkel kan energisere anlegget igjen. Multimeter bekrefter spenning, men erstatter ikke lås. Isolerte hansker er PVU for montøren, ikke sikring av arbeidsområdet. § 12 samsvarserklæring gjelder dokumentasjon av ferdig anlegg, ikke aktiv arbeidsplasssikring.",
    practical: "Montøren bytter kurser i butikk. Han slår av hovedbryter, men glemmer hengelås og skilt. Rengjøringspersonale kommer. Montøren stopper jobben, installerer LOTO på bryter, henger «Elektro arbeider — ikke slå på», og sikrer at nøkkel ikke er tilgjengelig for uvedkommende. Først da fortsetter han med verifisert spenningsfrihet.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Av = sikret» er den vanligste feilen. Kandidater velger multimeter eller hansker fordi det «høres elektrisk riktig ut», men misser at andre mennesker kan reenergisere anlegget.",
    wrong: {
      A: "Multimeter bekrefter spenning i øyeblikket, men hindrer ikke at andre slår på bryteren senere. Måling er verifisering, ikke adgangskontroll og fysisk sperring.",
      B: "Isolerte hansker beskytter montøren ved unntaksarbeid — de sikrer ikke arbeidsplassen mot at uvedkommende reenergiserer anlegget. Det er arbeidsplasssikring, ikke PVU.",
      D: "§ 12 samsvarserklæring dokumenterer at ferdig installasjon er forskriftsmessig — den har ingen rolle i aktiv LOTO og adgangskontroll under vedlikehold.",
    },
    rule: "Av bryter ≠ sikret. LOTO + skilt + adgangskontroll.",
    examStrategy: {
      lookFor: "Scenario med av bryter men ingen lås, og uvedkommende med nøkkel. Kandidaten skal identifisere LOTO/adgangskontroll som kritisk mangel.",
      keywords: "«ingen hengelås», «rengjøringspersonale med nøkkel», «LOTO/skilt», «adgangskontroll» er fasitmarkører.",
      traps: "Multimeter og hansker frister som «elektriske» svar. § 12 er irrelevant distraktor for aktiv jobb.",
      elimination: "Steg 1: Av ≠ låst. Steg 2: Strikk måling og PVU som områdesikring. Steg 3: Velg LOTO og adgangskontroll.",
    },
  },

  VF09: {
    whyCorrect: "Scenarioet i bolig rehab tester beskyttelse av uvedkommende ved åpen tavle med live kurser. Eier og barn i rommet utsettes for berøringsfare og bueglød. Riktig respons er informere, etablere fysisk sperring eller adgangskontroll, og sikre at uvedkommende ikke er i faresonen — ikke akseptere «eiers hus» som unnskyldning.",
    concept: "Arbeidsplasssikring omfatter organisatoriske og fysiske tiltak for å hindre at andre utsettes for fare. Åpen tavle med spenningsførende deler krever avsperring med tape, gjerde eller lukket dør, og tydelig kommunikasjon. Vernebriller til barn beskytter ikke mot elektrisk berøring. «Hold avstand» uten skilt og fysisk barriere er utilstrekkelig når barn kan bevege seg uforutsigbart. Montøren har ansvar for sikker arbeidsplass uavhengig av eiers eiendomsrett.",
    practical: "Montøren jobber med åpen tavle — live kurser ved siden av. Eier og barn kommer inn. Montøren stopper arbeidet, forklarer faren rolig, setter opp fysisk sperre ved dørkarm, henger advarselsskilt, og ber om at rommet holdes stengt til jobben er ferdig og tavle er lukket. Han fortsetter ikke «fordi det er deres hus».",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Eiers hus = OK adgang» får kandidater til å akseptere farlig situasjon. «Vernebriller til barn» og «hold avstand uten skilt» høres hjelpsomme ut, men adresserer ikke berøringsfaren.",
    wrong: {
      A: "At det er eiers bolig endrer ikke montørens ansvar for arbeidsplasssikring. Uvedkommende, inkludert barn, skal ikke ha adgang til faresonen ved live deler.",
      C: "Vernebriller beskytter øyet mot partikler — ikke mot elektrisk berøring av spenningsførende deler. Barn i tavlerom krever adgangskontroll, ikke briller.",
      D: "Muntlig «hold avstand» uten fysisk sperring og skilt er utilstrekkelig — spesielt med barn som ikke forstår konsekvensen av berøring av live klemmer.",
    },
    rule: "Uvedkommende ut av faresonen. Fysisk sperre + informasjon.",
    examStrategy: {
      lookFor: "Scenario med åpen tavle og eier/barn som går inn. Kandidaten skal velge adgangskontroll og fysisk sperring.",
      keywords: "«åpen tavle», «live kurser», «barn», «fysisk sperre», «adgangskontroll» peker mot riktig svar.",
      traps: "«Eiers hus» og «vernebriller» er empatiske distraktorer som ignorerer elektrisk fare. «Avstand uten skilt» er for svakt.",
      elimination: "Steg 1: Live tavle + uvedkommende = stopp. Steg 2: Strikk eiendomsrett og briller. Steg 3: Velg sperring og adgangskontroll.",
    },
  },

  VF10: {
    whyCorrect: "Scenarioet i tavlerom tester forsvar av etablert LOTO mot organisatorisk brudd. Montøren har hengelås og skilt — vaktmester med nøkkel utgjør trussel om reenergisering. Riktig handling er å stoppe vaktmester, verifisere at LOTO står, og eskalere manglende organisatorisk sperring til ansvarlig leder — ikke fjerne lås eller la ham inn.",
    concept: "LOTO kombinerer fysisk lås, merking og prosedyre som hindrer utilsiktet energisering. Nøkkel hos uvedkommende undergraver hele prinsippet — vaktmester kan slå på uten å lese skilt. Fjerne lås «midlertidig» eller jobbe raskere uten lås neste gang normaliserer brudd. Montøren har stoppageplikt ved fare. Eskalering sikrer at byggdrift får rutiner for nøkkel og adgang til tavlerom under elektroarbeid.",
    practical: "Montøren jobber i næringstavl med egen hengelås og skilt. Vaktmester vil inn med nøkkel. Montøren fysisk hindrer bryterbetjening, viser skiltet, og ringer formann/HS-ansvarlig for permanent adgangsregel. Han fjerner ikke låsen for «bare sjekke» og fullfører ikke jobben uten LOTO neste gang for å spare tid.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Han er ansatt» får kandidater til å akseptere brudd. «Fjerne lås midlertidig» og «jobbe uten lås neste gang» er farlige kompromisser under tidspress.",
    wrong: {
      B: "At vaktmester er ansatt gir ikke rett til å bryte LOTO. Ansettelsesforhold erstatter ikke prosedyre — tavlerom under arbeid skal være fysisk og organisatorisk sperret.",
      C: "Midlertidig fjerning av lås åpner for reenergisering mens montør arbeider. Det er alvorlig brudd på arbeidsplasssikring — aldri akseptabelt for «bare sjekke».",
      D: "Å droppe LOTO neste gang for å spare tid normaliserer systemfeil. Hastverk erstatter ikke hengelås, skilt og verifisert spenningsfrihet.",
    },
    rule: "LOTO skal stå. Stopp inntrengere. Eskaler brudd.",
    examStrategy: {
      lookFor: "Scenario med etablert LOTO og vaktmester med nøkkel. Kandidaten skal stoppe, verifisere og eskalere.",
      keywords: "«LOTO», «vaktmester med nøkkel», «stoppe», «eskalere», «organisatorisk sperring» er fasitmarkører.",
      traps: "«Ansatt = OK» og «midlertidig fjern lås» er autoritets- og tidspress-feller.",
      elimination: "Steg 1: LOTO under angrep → stopp. Steg 2: Strikk la inn og fjern lås. Steg 3: Velg stopp og eskalering.",
    },
  },

  VF11: {
    whyCorrect: "Spørsmålet tester fullstendig arbeidsplasssikring versus «av bryter = ferdig». Avspenning er første steg, men arbeidsplassen er ikke sikret før lås, skilt, verifisering av spenningsfrihet og kontroll av adgang er på plass. Bryteren kan slås på igjen av andre; montøren kan ha slått feil bryter. Riktig vurdering er at avspenning må suppleres med LOTO og adgangskontroll.",
    concept: "FSE fem-trinns modell for arbeid ved anlegg: planlegg, avspenn, verifiser spenningsfrihet, jord og kortslutt der påkrevd, og sperr. «Av» uten lås dekker ikke trinn fire og fem. Muntlig informasjon til eier erstatter ikke fysisk sperring. Å huske riktig bryter reduserer feil, men eliminerer ikke mulighet for at andre energiserer. Arbeidsplasssikring er systemtiltak, ikke én handling.",
    practical: "Montøren sier «jeg slo av hovedbryteren» og begynner i tavle. Kollega stopper ham: hvor er hengelås, skilt og spenningsmåling? Montøren installerer LOTO, måler alle faser, henger skilt, og sperrer dør før han rører klemmer. Han stoler ikke på hukommelse alene.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Ingen spenning = ferdig» er den vanligste feilvurderingen. Kandidater aksepterer muntlig informasjon eller «riktig bryter i hodet» som tilstrekkelig sikring.",
    wrong: {
      B: "Ingen spenning i øyeblikket betyr ikke at arbeidsplassen er sikret. Andre kan slå på, eller feil kurs kan fortsatt være live. LOTO og adgangskontroll mangler.",
      C: "Å huske hvilken bryter som ble slått av reduserer feil, men hindrer ikke at andre reenergiserer. Minne erstatter ikke lås og skilt.",
      D: "Muntlig informasjon til eier er utilstrekkelig organisatorisk sikring. Fysisk lås, skilt og verifisert spenningsfrihet kreves i tillegg til eventuell muntlig avklaring.",
    },
    rule: "Av bryter er start — ikke slutt. Lås, skilt, mål, sperr adgang.",
    examStrategy: {
      lookFor: "Scenario der montør tror av bryter alene sikrer arbeidsplassen. Kandidaten skal avvise «ferdig»-vurderingen.",
      keywords: "«slo av hovedbryteren», «må suppleres», «lås/skilt», «kontroll av adgang» peker mot riktig svar.",
      traps: "«Ingen spenning = ferdig» og «eier informert» er plausible men feil. «Husker bryter» tester delvis sannhet.",
      elimination: "Steg 1: Av ≠ sikret. Steg 2: Strikk ferdig og muntlig OK. Steg 3: Velg supplering med LOTO og adgang.",
    },
  },

  VF12: {
    whyCorrect: "Spørsmålet skiller arbeidsplasssikring fra teknisk dimensjonering og dokumentasjon. Grøft med live kabel i nærheten krever fysisk avsperring — gjerde, tape, skilt — som hindrer uvedkommende i å trå inn i faresonen. Dette er arbeidsplasssikring: sikre området og andre, ikke dimensjonere vern eller signere papirer.",
    concept: "Arbeidsplasssikring adresserer fare for personer i og rundt arbeidsområdet. Live kabel i grøftnærhet gir berørings- og bueglødsfare for uvedkommende på byggplass. Gjerde og skilting er organisatorisk og fysisk tiltak. RCD-bytte er teknisk vern i anlegget, ikke avsperring av grøft. Vern dimensjonering etter Iz er kabelbeskyttelse. § 12 gjelder ferdig anlegg — ikke aktiv byggplass.",
    practical: "Montøren graver nær live kabel merket på plan. Han setter opp gjerde og rød/gul tape rundt faresonen, henger «Fare — spenning» og instruerer anleggsleder om adgang. Han bytter ikke RCD eller dimensjonerer vern som svar på grøftfare — det løser ikke at snekker kan gå inn i sonen.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater velger «elektriske» svar som RCD og verndimensjonering fordi spørsmålet nevner live kabel — men spørsmålet handler spesifikt om fysisk avsperring av grøft.",
    wrong: {
      A: "RCD-bytte er teknisk vern mot jordfeil i anlegget — det avsperrer ikke grøft eller hindrer uvedkommende i å trå inn nær live kabel.",
      B: "Vern dimensjonering etter Iz beskytter kabel mot overlast — ikke personer som beveger seg inn i grøftområde med live ledning i nærheten.",
      C: "§ 12 samsvarserklæring dokumenterer ferdig installasjon — den erstatter ikke fysisk gjerde, tape og skilt på aktiv byggplass.",
    },
    rule: "Grøft + live nærhet → gjerde, tape, skilt. Ikke verndimensjonering.",
    examStrategy: {
      lookFor: "Spørsmål om fysisk avsperring av grøft med live kabel. Kandidaten skal velge gjerde/tape/skilt.",
      keywords: "«fysisk avsperring», «grøft», «live kabel», «gjerde/tape/skilt», «uvedkommende» er fasitmarkører.",
      traps: "RCD, Iz og § 12 er «elektriske» distraktorer som ikke svarer på arbeidsplasssikring-spørsmålet.",
      elimination: "Steg 1: Les «arbeidsplasssikring» og «fysisk avsperring». Steg 2: Strikk RCD, vern og § 12. Steg 3: Velg gjerde/tape/skilt.",
    },
  },

  VF13: {
    whyCorrect: "Spørsmålet tester grunnleggende skille mellom personlig verneutstyr og arbeidsplasssikring. PVU beskytter den enkelte montøren — hansker, briller, sko. Arbeidsplasssikring sikrer området og andre mot fare — LOTO, skilting, avsperring, adgangskontroll. Begge er nødvendige, men adresserer ulike risikoer og aktører.",
    concept: "PVU er individorientert og følger tiltakshierarkiets siste ledd. Arbeidsplasssikring er områdeorientert og inkluderer at andre ikke utsettes for fare og at anlegget ikke reenergiseres utilsiktet. De er komplementære, ikke identiske. Arbeidsplasssikring er ikke «kun papir» — LOTO, gjerde og skilt er fysiske tiltak. Å bytte om person og område er vanlig eksamensfeil som viser manglende systemforståelse.",
    practical: "Montøren tar isolerte hansker (PVU) og etablerer hengelås på hovedbryter med skilt (arbeidsplasssikring). Han forklarer lærling: hansker beskytter deg; lås og skilt beskytter alle i bygget mot at strøm slås på mens dere jobber. Begge deler planlegges, men løser forskjellige problemer.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater bytter om «person» og «område» eller tror begrepene er identiske fordi begge brukes i elektro-HMS.",
    wrong: {
      A: "Formuleringen bytter om begrepene. PVU beskytter personen; arbeidsplasssikring sikrer området og andre — ikke omvendt.",
      B: "PVU og arbeidsplasssikring overlapper i mål om sikkerhet, men er ikke identiske. De har ulike tiltak, ansvar og plass i hierarkiet.",
      D: "Arbeidsplasssikring omfatter fysiske tiltak som LOTO, gjerde og skilt — ikke bare papir og dokumentasjon.",
    },
    rule: "PVU = person. Arbeidsplasssikring = område og andre.",
    examStrategy: {
      lookFor: "Rent definisjonsspørsmål om skille PVU vs arbeidsplasssikring. Kandidaten skal velge person vs område.",
      keywords: "«PVU beskytter personen», «arbeidsplasssikring sikrer området/andre» er fasitformulering.",
      traps: "Byttet person/område og «identiske» er speilfeil. «Kun papir» undervurderer fysiske tiltak.",
      elimination: "Steg 1: PVU = individ. Steg 2: Arbeidsplass = område/andre. Steg 3: Strikk bytte og identisk.",
    },
  },

  VF14: {
    whyCorrect: "Near miss der vaktmester nesten slo på strøm uten skade skal likevel rapporteres. Hendelsen avslører svakhet i organisatorisk sikring — LOTO var nesten brutt. Riktig handling er å rapportere near miss, vurdere tiltak mot adgang og eskalere rutineforbedring — ikke vente på skade eller melde § 14 til DSB.",
    concept: "Near miss er hendelse uten skade som kunne gitt alvorlig utfall. Rapportering muliggjør læring før ulykke skjer. HMS-systemer bruker near miss til å styrke LOTO, nøkkelkontroll og opplæring. § 14 til DSB gjelder alvorlige ulykker og visse hendelser — ikke hver near miss i butikk. Bytte alle vern i tavle er irrelevant for adgangsbrudd. Ingen handling normaliserer brudd som «nesten».",
    practical: "Montøren fullfører jobb i butikk og oppdager at vaktmester nesten energiserte tavle — LOTO holdt, men var sårbart. Han logger near miss i firmas system samme dag, foreslår lås på tavlerom og opplæring for vaktmester. Han bytter ikke vern og venter ikke på neste «nesten».",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Ingen skade = ingen handling» er den vanligste feilen. Kandidater overmelder til § 14/DSB eller velger teknisk tiltak (bytte vern) som ikke adresserer organisatorisk svakhet.",
    wrong: {
      A: "Ingen skade betyr ikke ingen handling. Near miss indikerer systemsvikt — neste gang kan LOTO faktisk brytes med alvorlig utfall.",
      C: "§ 14-melding til DSB gjelder definerte alvorlige hendelser — ikke rutinemessig near miss uten skade. Feil rapporteringskanal avleder fra intern læring.",
      D: "Bytte vern i tavle adresserer ikke at uvedkommende nesten reenergiserte anlegget. Problemet er adgang og LOTO — ikke verndimensjonering.",
    },
    rule: "Near miss → rapporter og forbedre rutine. Ikke vent på skade.",
    examStrategy: {
      lookFor: "Scenario med near miss og LOTO nesten brutt uten skade. Kandidaten skal velge rapportering og tiltak.",
      keywords: "«near miss», «nesten brutt», «rapportere», «adgang/organisatorisk sikring» peker mot riktig svar.",
      traps: "«Ingen skade» og § 14-overmelding er hovedfeller. «Bytte vern» er teknisk distraktor.",
      elimination: "Steg 1: Near miss = læringsmulighet. Steg 2: Strikk ingen handling og § 14. Steg 3: Velg rapporter og vurder tiltak.",
    },
  },

  VF15: {
    whyCorrect: "RCD utløst ved berøring av live klemme betyr antatt strømgjennomgang — selv om kollega sier «jeg er fin». RCD begrenser tid og strøm, men eliminerer ikke skade. Riktig respons er stopp arbeid, ring 113, vurder skade og følg førstehjelp. Fortsette jobben eller sende hjem uten vurdering er farlig fordi hjerterytmeforstyrrelser kan komme senere.",
    concept: "Strømgjennomgang kan gi brannskader, muskelkontraksjoner, hjerterytmeforstyrrelser og indre skade uten synlige ytre tegn. RCD utløser typisk ved 30 mA differansestrøm — den redder liv, men er ikke garanti for null skade. Ventrikkelflimmer kan oppstå ved lav spenning med gunstig strømvei. Måling av spenning på person er feil og farlig. Førstehjelp ved elulykke: sikre scene, vurder bevissthet og pust, ring 113, overvåk til ambulanse.",
    practical: "Kollega berører live klemme, RCD løser, han rister av seg stikket. Montøren stopper all jobb, sørger for at kollega sitter rolig, ringer 113, forklarer RCD-utløsning og ber om vurdering selv uten synlig sår. Han fortsetter ikke kobling og sender ikke kollega alene hjem.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «RCD reddet — fortsett» undervurderer skade. «Ingen sår = send hjem» og «mål spenning på kollega» er farlige distraktorer.",
    wrong: {
      B: "RCD reduserte konsekvens, men strømgjennomgang kan ha skjedd. Fortsette jobb uten medisinsk vurdering ignorerer risiko for sen hjerterytmeforstyrrelse.",
      C: "Manglende synlig sår betyr ikke ingen skade. Indre og elektriske skader kan være alvorlige uten ytre tegn — 113 skal vurderes.",
      D: "Måling av spenning på person er feil fremgangsmåte og utsetter måler for fare. Riktig er å sikre scene og kontakte medisinsk hjelp.",
    },
    rule: "RCD utløst ved berøring → stopp, ring 113, vurder skade.",
    examStrategy: {
      lookFor: "Scenario med RCD utløsning og kollega som «er fin». Kandidaten skal velge stopp og 113.",
      keywords: "«RCD utløst», «antatt strømgjennomgang», «stopp arbeid», «ring 113» er fasitmarkører.",
      traps: "«RCD reddet — fortsett» og «ingen sår» er hovedfeller. Måling på person er absurd distraktor.",
      elimination: "Steg 1: RCD + berøring = strømgjennomgang antatt. Steg 2: Strikk fortsett og send hjem. Steg 3: Velg stopp og 113.",
    },
  },

  VF16: {
    whyCorrect: "Spørsmålet tester strømvei og hvorfor hånd-til-hånd er særlig farlig. Når strømmen går inn i den ene hånden og ut den andre, passerer den tvers gjennom brystet og hjertet — høy risiko for ventrikkelflimmer ved tilstrekkelig strøm og tid. Dette er klassisk lærestoff om alvorlighetsfaktorer ved strømgjennomgang.",
    concept: "Kroppens motstand og strømvei avgjør strømstyrke gjennom vitale organer. Hånd-hånd over 230 V med god kontakt kan gi farlig strøm gjennom hjertet. Fot-fot kan også være alvorlig, men «alltid ufarlig» er feil. Høyspenning er ikke eneste farlige nivå — lavspenning med fukt og god kontakt dreper årlig. Statisk utladning har helt andre energinivåer enn nettspenning og er distraktor.",
    practical: "Montøren forklarer lærling ved tavle: hvis du berører live fase med en hånd og jordet kapsling med den andre, går strømmen gjennom armer og bryst. Derfor jobbes spenningsløst, med LOTO og verktøy som hindrer to-punkts kontakt. Han viser at strømvei — ikke bare volt — avgjør faren.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Fot-fot alltid ufarlig» og «kun høyspenning farlig» forenkler L3-stoff. Kandidater glemmer at hjertet ligger i strømveien ved hånd-hånd.",
    wrong: {
      A: "Fot-fot kan fortsatt gi alvorlig strømgjennomgang avhengig av spenning, fukt og tid — det er ikke «alltid ufarlig» selv om hjertet ofte unngås sammenlignet med hånd-hånd.",
      B: "Høyspenning er spesielt farlig, men ikke eneste nivå som kan drepe. 230 V med gunstig strømvei gjennom hjertet er dokumentert dødelig.",
      C: "Statisk utladning fra gulv har helt andre energi- og strømnivåer enn nettspenning ved berøring av live klemme — irrelevant som strømvei i dette spørsmålet.",
    },
    rule: "Hånd-hånd → strøm tvers gjennom hjertet. Særlig farlig.",
    examStrategy: {
      lookFor: "Spørsmål om særlig farlig strømvei gjennom hjertet. Kandidaten skal velge hånd til hånd.",
      keywords: "«tvers gjennom hjertet», «hånd til hånd», «strømvei» peker mot riktig svar.",
      traps: "«Fot-fot ufarlig» og «kun høyspenning» er forenklinger. Statisk utladning er irrelevant.",
      elimination: "Steg 1: Hjertet i strømveien → hånd-hånd. Steg 2: Strikk fot-fot absolutt og kun HS. Steg 3: Velg hånd til hånd.",
    },
  },

  VF17: {
    whyCorrect: "Lærlingens påstand at 230 V «ikke kan drepe» er farlig feil. Nettspenning i bad med fuktig gulv, bar fot og god kontakt på defekt stikk gir lav hudmotstand og effektiv strømvei — dødsfall skjer årlig i Norge ved lavspenning. Riktig vurdering er at 230 V kan være dødelig, spesielt med fukt og gunstig strømvei.",
    concept: "Alvorlighet av strømgjennomgang avhenger av spenning, strømstyrke, tid, strømvei og hudmotstand. Fukt reduserer motstand drastisk — bar fot på vått gulv øker strøm. Bad er sone med forhøyet risiko i NEK 400. RCD reduserer utløsningstid, men «alltid ufarlig» er feil — feil RCD, manglende RCD eller strømvei uten jordfeil kan fortsatt gi farlig strøm. 400 V er farlig, men ikke eneste nivå.",
    practical: "Lærling vil jobbe i bad uten sko på vått gulv. Den erfarne montøren stopper ham: 230 V her er mer farlig enn tørt kontor — fukt og bar fot senker motstand. De sjekker RCD, bruker isolert verktøy ved unntak, men hovedregel er avspenning. Han forteller om reelle ulykker med «bare 230 V».",
    examTrap: "⚠️ **Typisk eksamensfelle:** «230 V er hverdagsstrøm = ufarlig» er vanlig hverdagslogikk som feiler på eksamen. «RCD gjør alt trygt» og «kun 400 V farlig» er relaterte feller.",
    wrong: {
      A: "230 V er hverdagsstrøm, men det betyr ikke ufarlig. Fukt, bar fot og god kontakt gir tilstrekkelig strøm gjennom kroppen til å forårsake dødsfall.",
      C: "RCD reduserer risiko ved jordfeil, men garanterer ikke at 230 V er ufarlig i alle situasjoner — feil dimensjon, manglende vern eller strømvei uten jordfeil kan fortsatt være dødelig.",
      D: "400 V er farlig, men det er feil å begrense dødelig strøm til høyspenning alene. Lavspenning med fukt har dokumentert dødsfall.",
    },
    rule: "230 V + fukt + god kontakt = dødelig risiko. Ikke undervurder.",
    examStrategy: {
      lookFor: "Scenario der lærling undervurderer 230 V i fuktig bad. Kandidaten skal avvise «kan ikke drepe».",
      keywords: "«230 V», «fuktig gulv», «bar fot», «kan være dødelig», «fukt og strømvei» er fasitmarkører.",
      traps: "«Hverdagsstrøm = trygg» og «RCD alltid» er hovedfeller. «Kun 400 V» er for snever.",
      elimination: "Steg 1: Bad + fukt + 230 V = høy risiko. Steg 2: Strikk ufarlig og RCD-garanti. Steg 3: Velg dødelig med fukt.",
    },
  },

  VF18: {
    whyCorrect: "Workshop-påstanden om at fot-fot «alltid er ufarlig» fordi strømmen ikke går gjennom hjertet er forenklet og farlig. Fot-fot kan fortsatt gi alvorlig strømgjennomgang — strømstyrke, tid, fukt og spenning avgjør. Muskelkontraksjon, forbrenning og hjertepåvirkning kan oppstå. Riktig L3-forståelse er å ikke anta ufarlig basert på strømvei alene.",
    concept: "Strømvei påvirker hvilke organer som utsettes, men eliminerer ikke fare ved fot-fot. Våt betong gir god kontakt og lav motstand — strøm kan bli høy nok til skade selv uten tvers gjennom hjertet. Hånd-hånd er spesielt farlig, men fot-fot er ikke «alltid ufarlig». RCD i bygget reduserer utløsningstid ved jordfeil, men erstatter ikke forsiktighet og avspenning. Antakelser om ufarlig strømvei har forårsaket undervurdering av skader.",
    practical: "Etter øvelse med strøm fot-fot over våt betong sier kollega det var ufarlig. Montøren korrigerer: lavere risiko enn hånd-hånd, men ved tilstrekkelig strøm og tid kan skade oppstå — spesielt med vått underlag. De diskuterer målt strøm og tid, ikke bare «fot = trygt».",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Ikke gjennom hjertet = ufarlig» er den vanligste feilslutningen etter workshop. Kandidater velger absolutt «alltid ufarlig» for fot-fot eller tror RCD nuller all risiko.",
    wrong: {
      A: "Fot-fot er ikke alltid ufarlig på 230 V. Våt betong, god kontakt og tilstrekkelig tid kan gi alvorlig strømgjennomgang selv uten klassisk hjertestravers.",
      C: "Hånd-hånd er spesielt farlig, men det betyr ikke at andre strømveier er ufarlige. Fot-fot kan gi muskelskade, forbrenning og hjerterytmepåvirkning.",
      D: "RCD i bygget reduserer risiko ved jordfeil, men gjør ikke all strømvei ufarlig — feil vern, høy strøm eller kort varighet før utløsning kan fortsatt skade.",
    },
    rule: "Fot-fot ≠ alltid ufarlig. Strøm, tid og fukt avgjør.",
    examStrategy: {
      lookFor: "Scenario der kollega konkluderer fot-fot er ufarlig etter øvelse. Kandidaten skal avvise absolutt påstand.",
      keywords: "«fot til fot», «kan fortsatt være alvorlig», «strøm, tid og fukt», «ikke anta ufarlig» peker mot riktig svar.",
      traps: "«Alltid ufarlig» og «kun hånd-hånd skader» er absolutte feller. RCD som universal løsning er distraktor.",
      elimination: "Steg 1: Ingen absolutt ufarlig strømvei. Steg 2: Strikk «alltid» og «kun hånd-hånd». Steg 3: Velg fortsatt alvorlig mulig.",
    },
  },

  VF19: {
    whyCorrect: "Spørsmålet tester hvilke faktorer som bestemmer alvorligheten av strømgjennomgang. Kontaktflate og kvalitet, tid strømmen flyter, fukt som senker hudmotstand, og strømvei gjennom kroppen er de sentrale faktorene. Vernets merkestrøm, § 12 eller «kun høyspenning» adresserer ikke biomekanikken i kroppen ved ulykke.",
    concept: "Alvorlighetsmodell for strømskade: I = U/R der R avhenger av fukt og kontakt. Lengre tid øker energi og hjertepåvirkning. Strømvei gjennom hjertet øker dødsrisiko. Merkestrøm på vern beskriver utløsergrense, ikke skade på person. § 12 er dokumentasjon av anlegg. 230 V kan være dødelig — høyspenning er ikke eneste relevante spenning. Eksamen tester helhetlig risikovurdering, ikke enkeltparameter.",
    practical: "Montøren vurderer risiko før arbeid i fuktig kjeller: dårlig kontakt gir høyere R, men våt betong og bar hud gir lav R. Han planlegger avspenning, kort arbeidstid ved eventuelt unntak, og unngår strømvei hånd-hånd. Han sier ikke «det er bare 230 V» uten å vurdere fukt og kontakt.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater velger «kun vernets merkestrøm» eller «kun høyspenning» fordi det høres teknisk ut — men spørsmålet handler om biologiske og fysiske faktorer ved strømgjennomgang.",
    wrong: {
      B: "Vernets merkestrøm beskriver når vernet utløser — ikke hvor hardt personen skades ved strømgjennomgang. Skade avhenger av faktisk strøm, tid og kroppens strømvei.",
      C: "§ 12 samsvarserklæring dokumenterer at installasjonen er forskriftsmessig — den påvirker ikke alvorligheten av en pågående strømgjennomgang i kroppen.",
      D: "Høyspenning er farlig, men det er feil å begrense alvorlighetsfaktorer til kun høyspenning. 230 V med fukt og gunstig strømvei kan være dødelig.",
    },
    rule: "Alvorlighet: kontakt + tid + fukt + strømvei. Ikke bare volt.",
    examStrategy: {
      lookFor: "Anvendt spørsmål om faktorer for alvorlig strømgjennomgang. Kandidaten skal velge kontakt, tid, fukt og strømvei.",
      keywords: "«kontaktflate», «tid», «fukt», «strømvei gjennom kroppen» er fasitmarkører.",
      traps: "Merkestrøm, § 12 og «kun høyspenning» er tekniske distraktorer som ikke svarer på biologisk skade.",
      elimination: "Steg 1: Spør om skadealvorlighet på person. Steg 2: Strikk vern, § 12 og kun HS. Steg 3: Velg kontakt, tid, fukt, strømvei.",
    },
  },

  VF20: {
    whyCorrect: "Scenarioet med støt, låst grep, besvimelse og fall fra stige tester sekundær skade. Primær skade er elektrisk — sekundær er fall og mulig hodeskade fra stigen. Kollega må vurdere begge: sikre mot videre strøm, frigjøre forsiktig, og vurdere fall/skade — ikke kun elektrisk forbrenning på finger.",
    concept: "Elulykker gir ofte kaskadeskader: muskelkontraksjon låser grep om live deler, bevisstløshet gir fall, fall fra høyde gir brudd og hodeskade. Førstehjelp må adressere elektrisk fare først (frakoble spenning), deretter traume. § 14-melding og RCD-dimensjonering er irrelevant i akutt fase. Brannskade på finger kan finnes, men fall fra stige er den åpenbare sekundærskaden kollega må prioritere i vurderingen.",
    practical: "Montør får støt, klamrer seg til live klemme, besvimer og faller fra stige. Kollega slår av spenning, skiller offer med isolerende gjenstand, lar ham ligge rolig, sjekker pust og bevissthet, og vurderer hode/nakke etter fall — ringer 113 med info om både strøm og fall. Han fokuserer ikke bare på fingertupp.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater fokuserer kun på elektrisk skade og overser fall. § 14 og RCD-dimensjonering er «elektriske» distraktorer som ikke svarer på akutt sekundærskade.",
    wrong: {
      A: "Elektrisk forbrenning på finger kan forekomme, men scenarioet beskriver eksplisitt fall fra stige og besvimelse — hodeskade er den sentrale sekundærskaden som må vurderes.",
      B: "§ 14-melding til DSB er ikke akutt førstehjelpstiltak etter fall og strømskade — det kommer eventuelt senere i oppfølging, ikke som umiddelbar kollegavurdering.",
      C: "RCD-dimensjonering er teknisk planlegging — irrelevant når kollega skal vurdere skade etter støt, låst grep og fall fra stige.",
    },
    rule: "Støt + fall → vurder hodeskade og traume, ikke bare elektrisk skade.",
    examStrategy: {
      lookFor: "Scenario med støt, låst grep, besvimelse og fall. Kandidaten skal identifisere fall/hodeskade som sekundær skade.",
      keywords: "«faller fra stige», «besvimer», «sekundær skade», «fall/hodeskade» peker mot riktig svar.",
      traps: "Fingerforbrenning fokuserer for smalt. § 14 og RCD er administrative/tekniske distraktorer.",
      elimination: "Steg 1: Fall fra stige nevnt → traume. Steg 2: Strikk forbrenning alene og § 14/RCD. Steg 3: Velg fall/hodeskade.",
    },
  },
};
