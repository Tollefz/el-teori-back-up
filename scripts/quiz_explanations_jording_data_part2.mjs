/** Phase 2 Jording — quiz explanations J21–J40 (QUIZ_DRAFT_JORDING.md v1.0.0) */

export const EXPLANATIONS_PART2 = {
  J21: {
    whyCorrect:
      "I normal drift fører nøytrallederen planlagt returstrøm fra lasten tilbake til kilden. Faseleder leverer strøm inn; nøytral tar den tilbake. Beskyttelsesjord skal være strømløs i normal drift og aktiveres først ved feil — den er ikke returleder for arbeidsstrøm.",
    concept:
      "3G2,5 mm² til stikk har tre ledere: fase (brun/sort/grå), nøytral (blå) og beskyttelsesjord (grønn/gul). Nøytral er en strømførende arbeidsleder som bærer returstrøm under normal belastning. PE har sikkerhetsfunksjon: feilstrømvei og potentialutjevning. Samme potensial mellom N og PE i TN betyr ikke at de er utbyttbare — funksjonen er helt forskjellig. PEN finnes kun før splittpunkt i inntak, aldri som enkeltleder i stikk etter tavle.",
    practical:
      "Montøren kobler stikk med 3G2,5: brun til faseklemme, blå til nøytral, grønn/gul til PE. Ved feilsøking måler han spenning fase–nøytral (~230 V) og bekrefter at PE er strømløs i normal drift. Feiler han ved å koble grønn/gul til nøytral «fordi det er jordet uansett», skaper han farlig feilkobling som kan gi arbeidsstrøm i beskyttelsesleder.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Mange velger beskyttelsesjord fordi den heter «jord» og føles som returvei. PE fører kun feilstrøm — aldri planlagt arbeidsstrøm. Alternativet om at fase og PE deler retur likt er fysisk feil.",
    wrong: {
      B: "Beskyttelsesjord er feilstrømvei og utjevning — ikke returleder for normal belastning. At den er grønn/gul og «jordet» gjør den ikke til nøytral. Arbeidsstrøm i PE er et alvorlig avvik.",
      C: "Fase og beskyttelsesjord deler ikke returstrøm i normal drift. Kun nøytral har den rollen. Denne distraktoren tester om kandidaten forstår at PE skal være strømløs i drift.",
      D: "PEN er kombinert nøytral og beskyttelsesjord i inntak før splitt — den finnes ikke i hver stikkontakt. Etter hovedfordeling er det separate N- og PE-ledere.",
    },
    rule: "Normal drift: fase inn → last → nøytral tilbake. PE = feilstrøm, ikke arbeidsstrøm.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om lederroller i stikkontaktkabel. Kandidaten skal identifisere nøytral som returleder og avvise at PE eller PEN har den funksjonen i normal drift.",
      keywords:
        "«arbeidsstrøm tilbake», «normal drift», «3G2,5» og «nøytral/blå» peker mot riktig svar. «PE som retur» og «PEN i stikk» er røde flagg.",
      traps:
        "Beskyttelsesjord frister fordi den er «jordet» og knyttet til jordingsanlegg. PEN i stikk høres teknisk ut, men gjelder kun før splitt i TN-C-S.",
      elimination:
        "Steg 1: Spørsmålet handler om normal drift — ikke feil. Steg 2: Strikk PE og PEN som returleder. Steg 3: Strikk delt retur mellom fase og PE. Steg 4: Velg nøytral.",
    },
  },

  J22: {
    whyCorrect:
      "Etter at PEN er splittet i hovedfordeling, skal nøytral og beskyttelsesjord følge separate baner — de skal aldri kobles sammen igjen i underfordeling. En jumper mellom N-skinne og PE-skinne bryter TN-C-S-prinsippet, kan gi arbeidsstrøm i PE og skape farlige potensialer på rør og kapslinger ved nøytralfeil.",
    concept:
      "TN-C-S: PEN fra nett → splitt i hovedtavle → separate N og PE ut i anlegget. Eneste tillatte N–PE-forbindelse er ved splittpunkt og hovedutjevning — ikke i underfordelinger. Jumper i garasje eller kjeller «for bedre jording» er klassisk montørfeil. Konsekvenser: uforutsigbar feilstrømfordeling, RCD kan feilutløse eller ikke utløse, potensial på ledende deler ved visse feiltyper.",
    practical:
      "Ved ombygging finner montøren bro mellom N-skinne og PE-skinne i garasjetavle. Selv om hovedtavle har korrekt splitt, gjør denne broen hele anlegget ugyldig med hensyn til NEK 400 kap. 54. Riktig handling: fjern jumper, sørg for at PE-skinne har egen forbindelse til hoved-PE, og verifiser kontinuitet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Større tverrsnitt gjør det OK» og «påkrevd i underfordelinger» appellerer til praktisk erfaring — men ingen dimensjon eller plassering rettferdiggjør N–PE-gjenforening etter splitt.",
    wrong: {
      B: "6 mm² eller annet tverrsnitt endrer ikke regelen. N–PE-forbindelse etter splitt er forbudt uansett lederstørrelse — det er et systemprinsipp, ikke et dimensjoneringsspørsmål.",
      C: "Underfordelinger skal ikke ha N–PE-jumper — tvert imot skal PE fortsette uavbrutt og adskilt fra N. Dette alternativet snur logikken helt.",
      D: "Problemet er spesifikt for TN-systemer med splittet PEN — ikke begrenset til IT. I IT gjelder andre regler, men jumper etter TN-C-S-splitt er feil uansett.",
    },
    rule: "Etter splitt: N og PE adskilt — aldri jumper i underfordeling.",
    examStrategy: {
      lookFor:
        "Scenario der montøren kobler N-skinne til PE-skinne etter at hovedfordeling allerede har splittet PEN. Kandidaten skal gjenkjenne brudd på TN-C-S og konsekvenser for feilbeskyttelse.",
      keywords:
        "«jumper N og PE», «etter splitt», «underfordeling» og «TN-C-S» i oppgaven. «Tillatt med 6 mm²» og «påkrevd i underfordelinger» avslører distraktorer.",
      traps:
        "Tverrsnittsargumentet frister montører som tenker «tykk leder = tryggere jord». «Kun problem i IT» tester om kandidaten blander systemtyper.",
      elimination:
        "Steg 1: Etter splitt = N og PE aldri sammen. Steg 2: Strikk tverrsnitts-unntak og «påkrevd jumper». Steg 3: Strikk IT-begrensning. Steg 4: Velg brudd på TN-C-S med feilkonsekvenser.",
    },
  },

  J23: {
    whyCorrect:
      "Før splittpunkt i TN-C-S bærer PEN dobbelt ansvar: den fungerer som nøytral med planlagt returstrøm og som beskyttelsesjord ved feil. Derfor gjelder strengere krav til dimensjonering, kontinuitet og at lederen ikke brytes for «service» — splitt isolerer funksjonene til separate N og PE.",
    concept:
      "PEN (Protective Earth Neutral) finnes fra nett/transformator til hovedfordeling. Normal drift: returstrøm som nøytral. Ved jordfeil: feilstrøm tilbake via samme leder. Merkes typisk blå med grønn/gul striper i Norge. Etter splitt har N kun arbeidsstrøm og PE kun feilstrøm — PEN skal ikke fortsette ut i installasjonen. PEN er et TN-begrep, ikke TT.",
    practical:
      "Montøren ser 4-leder inntak (L, L, L, PEN) i hovedtavle og forstår at grønn/gul-striper på blå leder betyr PEN — ikke ren PE. Ved splitt kobles PEN til både N-skinne og PE-skinne/hovedjordingsklemme. Feil: å fortsette PEN som enkeltleder ut til kurser etter tavle.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «PEN = bare jord» eller «PEN = bare nøytral» — begge halve sannheter. PEN kombinerer begge funksjoner. «PEN bare i TT» forveksler systemtyper.",
    wrong: {
      B: "PEN er ikke kun beskyttelsesjord — den bærer også normal returstrøm som nøytral. Ren PE etter splitt har ikke den doble rollen.",
      C: "I TN-C-S-inntak er PE ikke separat fra nøytral — de er kombinert i PEN til splittpunkt. Separat PE og N finnes først etter hovedfordeling.",
      D: "PEN er typisk for TN-systemer (TN-C, TN-C-S), ikke TT. TT har separat N og PE uten PEN fra nett.",
    },
    rule: "PEN før splitt = nøytral + beskyttelsesjord i én leder. Strengere regler enn ren PE.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om PEN-lederens karakteristikk før splitt i TN-C-S. Kandidaten skal beskrive dobbelt funksjon — ikke redusere PEN til kun jord eller kun nøytral.",
      keywords:
        "«før splittpunkt», «PEN», «kombinert funksjon» og «arbeidsstrøm og feilstrøm» i riktig svar. «Kun beskyttelsesjord» og «PEN i TT» er feil.",
      traps:
        "«Kun beskyttelsesjord» frister fordi PEN har «Earth» i navnet. «PE separat i inntak» forveksler TN-C-S med TN-S.",
      elimination:
        "Steg 1: PEN = dobbelt ansvar. Steg 2: Strikk «kun jord» og «kun nøytral». Steg 3: Strikk «PEN i TT». Steg 4: Velg kombinert funksjon.",
    },
  },

  J24: {
    whyCorrect:
      "Tavler leveres ofte med midlertidig forbindelse mellom N-skinne og PE-skinne for fabrikktest. Ved installasjon i TN-C-S bolig må montøren sikre korrekt splitt av PEN og håndtere linken slik at N og PE ikke forblir unødig sammen etter splittpunkt — i tråd med leverandørens dokumentasjon og NEK 400 kap. 54.",
    concept:
      "Splittpunkt er hjertet i TN-C-S: PEN deles til N og PE ved hovedfordeling. Fabrikklink er ikke permanent løsning i ferdig anlegg — den må fjernes eller omkobles etter prosedyre. Hovedjordingsklemme kobler PE-skinne, jordleder fra elektrode og hovedutjevning. Å koble PEN direkte til jordelektrode uten N-skinne bryter systemet.",
    practical:
      "Montøren monterer ferdig koblet tavle og leser installasjonsveiledning: «Fjern removable link etter PEN er splittet og hovedutjevning er koblet.» Han splitter PEN, kobler jordleder til hovedjordingsklemme, og tar ut fabrikklinken. Glemmer han dette, har han i praksis PEN hele veien — klassisk feil ved tavleleveranser.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Fabrikktest overstyrer NEK» — leverandørens testoppsett gjelder ikke ferdig installasjon. «Fjern PE-skinne helt» er absurd, men tester om kandidaten forstår at begge skinner trengs etter splitt.",
    wrong: {
      B: "Fabrikktest er midlertidig — den overstyrer ikke NEK 400. Montøren har ansvar for korrekt splitt og endelig kobling ved ferdigstillelse etter FEL § 12.",
      C: "PE-skinne skal ikke fjernes — den er nødvendig for beskyttelsesjord til alle kurser og utjevning. Kun fabrikklinken skal håndteres, ikke hele PE-systemet.",
      D: "PEN skal splittes til N og PE — ikke kobles direkte til jordelektrode uten N-skinne. Nøytral må forgrenes til kurser via N-skinne.",
    },
    rule: "Fabrikklink = midlertidig. Splitt PEN korrekt — N-skinne og PE-skinne adskilt etter tavle.",
    examStrategy: {
      lookFor:
        "Scenario med ferdig koblet tavle og removable link. Kandidaten skal vite at montøren må sikre korrekt splitt — ikke la fabrikkoppsett stå uendret i TN-C-S.",
      keywords:
        "«fabrikktest», «removable link», «splitt PEN» og «dokumentasjon» i oppgaven. «Fabrikktest overstyrer NEK» er klassisk distraktor.",
      traps:
        "«La link sitte» frister fordi tavle «virker» ved test. «Fjern PE-skinne» og «PEN direkte til elektrode» er ekstreme alternativer som avslører feilforståelse.",
      elimination:
        "Steg 1: Fabrikklink er midlertidig. Steg 2: Strikk «fabrikktest overstyrer NEK». Steg 3: Strikk fjerne PE og direkte PEN–elektrode. Steg 4: Velg korrekt splitt etter dokumentasjon.",
    },
  },

  J25: {
    whyCorrect:
      "Hovedutjevning binder hovedjordingsklemme til innkommende ledende deler i bygget — typisk metall vannrør, avløp og gass ved inntak. Supplerende utjevning kobler lokalt i rom som våtrom ledende deler bruker kan berøre samtidig — armatur, kar og rør — til utjevningspunkt som er koblet til PE-systemet.",
    concept:
      "Potentialutjevning (bonding) sikrer lik potensial mellom ledende deler — ikke identisk med jording alene. Hovedutjevning ved inntak/tavle: byggets hovedledende strukturer og tjenester. Supplerende utjevning: tillegg der hovedutjevning alene ikke er nok — NEK 400-7-701 for våtrom. Supplerende utjevning erstatter ikke PE i kurser — den supplerer. Begge ender på PE/hovedjordingsklemme.",
    practical:
      "Ved ny enebolig kobler montøren hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør og metall avløp. I badet kobler han supplerende utjevning mellom dusjarmatur, badekar og tilgjengelige metallrør — alt via lokal utjevningsklemme tilbake til PE. To nivåer, ett jordingsanlegg.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Supplerende erstatter PE» — PE fra kurs til utstyr og utjevning mellom deler er begge nødvendige. «Kun industri/utendørs» blander plassering med funksjon.",
    wrong: {
      B: "Hovedutjevning gjelder alle byggtyper med ledende inntak — ikke bare industri. Supplerende utjevning er typisk innendørs i våtrom, ikke «kun utendørs».",
      C: "Supplerende utjevning erstatter ikke PE i kurser. PE fører feilstrøm fra utstyr; utjevning binder ledende deler til hverandre og til PE — begge trengs.",
      D: "Hoved- og supplerende utjevning har ulike omfang og plassering — de er ikke bare ulike navn på det samme. Hoved = bygginngang, supplerende = lokalt i risikozoner.",
    },
    rule: "Hovedutjevning = inntak/bygg · Supplerende = våtrom/lokalt · Begge → PE.",
    examStrategy: {
      lookFor:
        "Definisjonsspørsmål som skiller hovedutjevning og supplerende utjevning. Kandidaten skal plassere hoved ved inntak og supplerende i rom som bad — og vite at supplerende ikke erstatter PE.",
      keywords:
        "«hovedjordingsklemme», «innkommende rør», «våtrom» og «lokal utjevning» i riktig svar. «Erstatter PE» og «identiske» er feil.",
      traps:
        "«Erstatter PE» er vanligste feil — montører tror utjevning i bad gjør stikk-PE overflødig. Industri/utendørs-begrensning forveksler typisk plassering.",
      elimination:
        "Steg 1: To nivåer — hoved vs supplerende. Steg 2: Strikk «erstatter PE» og «identiske». Steg 3: Strikk feil plassering (kun industri/utendørs). Steg 4: Velg inntak vs våtrom.",
    },
  },

  J26: {
    whyCorrect:
      "Supplerende utjevning er del av det totale utjevningssystemet og må være koblet til hovedutjevning og PE-system via hovedjordingsklemme. En lokal utjevningsklemme i bad uten forbindelse tilbake til hovedjord gir isolert «øy» — den oppfyller ikke NEK 400-7-701 og NEK 400 kap. 54.",
    concept:
      "Utjevningskjede: ledende deler i dusjsonen → supplerende utjevningsleder → utjevningsklemme → PE → hovedjordingsklemme → jordingsanlegg. 4 mm² grønn/gul er ofte riktig dimensjon for supplerende utjevning i våtrom — problemet er manglende tilknytning til hovedsystem, ikke tverrsnittet alene. RCD erstatter ikke utjevning — de løser ulike risikoer.",
    practical:
      "Montøren har koblet dusjarmatur, kar og vannrør til lokal klemme med 4 mm² — men glemt leder tilbake til PE-skinne i tavle. Ved verifikasjon måler han brudd i utjevningskjeden. Riktig: trekke utjevningsleder fra lokal klemme til PE/hovedjordingsklemme og dokumentere kontinuitet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «4 mm² er for stort» — dimensjon er sjelden hovedpoeng; manglende kobling til hovedsystem er avviket. «RCD gjør utjevning overflødig» er livsfarlig feilforståelse.",
    wrong: {
      B: "4 mm² er normalt akseptabelt for supplerende utjevning i våtrom — hovedavviket er manglende kobling til hovedjordingsklemme/PE, ikke at lederen er for tykk.",
      C: "RCD oppdager lekkasje/differanse — den erstatter ikke krav om potentialutjevning mellom ledende deler i våtrom. NEK 400-7-701 krever utjevning uavhengig av RCD.",
      D: "Utjevning gjelder ikke «kun avløpsrør» — dusjarmatur, badekar og tilgjengelige vannrør inngår typisk. Begrenset til avløp er feil forståelse av 7-701.",
    },
    rule: "Supplerende utjevning må kobles til hovedjordingsklemme — lokal klemme alene holder ikke.",
    examStrategy: {
      lookFor:
        "Scenario i nytt bad der supplerende utjevning er delvis utført men ikke koblet til hovedsystem. Kandidaten skal identifisere manglende forbindelse til PE/hovedjord — ikke dimensjon eller RCD-unntak.",
      keywords:
        "«supplerende utjevningsklemme», «mangler kobling til PE/tavle» og «hovedutjevning» i oppgaven. «RCD erstatter utjevning» er distraktor.",
      traps:
        "4 mm² «for stort» tester dimensjonering uten grunnlag. «Kun avløpsrør» snevrer inn kravene feil.",
      elimination:
        "Steg 1: Supplerende må kobles til hovedsystem. Steg 2: Strikk tverrsnitts-distraktor. Steg 3: Strikk RCD-unntak og «kun avløp». Steg 4: Velg manglende tilknytning til hovedjord.",
    },
  },

  J27: {
    whyCorrect:
      "NEK 400-7-701 krever at ledende deler i dusjsonen som kan berøres samtidig, kobles med supplerende utjevning: dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør av metall, og annet fast utstyr i sonen — alt til utjevningsklemme koblet til PE.",
    concept:
      "Våtrom: redusert kroppsimpedans gjør selv moderate potensialforskjeller farlige. Supplerende utjevning reduserer spenning mellom det du berører samtidig — f.eks. armatur og rør. Plastrør er normalt ikke ledende og utjevnes ikke. PE i stikk dekker utstyrets feilstrømvei — utjevning binder ledende deler i rommet. Fase- og nøytralledere i kursen er ikke utjevningsobjekter.",
    practical:
      "Montøren planlegger bad etter 7-701: identifiserer metall dusjarmatur med utjevningsklemme, innfelte blandebatterier med metallrør synlige, og gulvvarmeskjerm der relevant. Alt kobles til supplerende utjevningsklemme med grønn/gul leder til PE. Plast avløp utelates — det leder ikke strøm.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Alt rør skal utjevnes» uten å skille metall og plast. «Kun synlig PE i stikk» — utjevning gjelder ledende installasjonsdeler, ikke bare kursets beskyttelsesjord.",
    wrong: {
      B: "Fase- og nøytralledere i kursen er arbeidsledere — de er ikke objekter for supplerende utjevning. Utjevning gjelder ledende deler bruker kan berøre, koblet til PE.",
      C: "Synlig PE i stikk dekker utstyrets jord — supplerende utjevning gjelder i tillegg rør, armatur og kar i dusjsonen. PE alene i stikk er ikke nok for full 7-701-etterlevelse.",
      D: "Plast avløpsrør er normalt ikke ledende og skal ikke utjevnes. Metall avløp og vannrør skal — «kun plast» snur kravene.",
    },
    rule: "7-701 dusj: armatur, kar, metall rør og fast utstyr → supplerende utjevning. Plast rør unntatt.",
    examStrategy: {
      lookFor:
        "Spørsmål om hvilke deler som inngår i supplerende utjevning i dusjsonen. Kandidaten skal liste armatur, kar, metall rør — og skille fra plast og kursets L/N.",
      keywords:
        "«dusjarmatur», «badekar», «vann- og avløpsrør», «utjevningsklemme» og «7-701» i riktig svar.",
      traps:
        "«Alt rør» uten materialskille. «Kun PE i stikk» undervurderer romkrav. «Kun plast avløp» er direkte feil.",
      elimination:
        "Steg 1: Ledende deler i dusjsonen. Steg 2: Strikk L/N i kurs. Steg 3: Strikk «kun stikk-PE» og «kun plast». Steg 4: Velg armatur, kar og metall rør.",
    },
  },

  J28: {
    whyCorrect:
      "Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning med definert leder — «henger på flis» gir ikke dokumentert elektrisk forbindelse. Mekanisk feste via flis og mur er ikke godkjent jordforbindelse; potensialforskjell kan oppstå mellom armatur og andre ledende deler i våtrommet.",
    concept:
      "Utjevningsklemme på armatur er produsentens signal om at utjevning kreves. NEK 400-7-701: ledende deler i våtrom skal ha felles potensial. Flis er isolerende — den leder ikke strøm pålitelig. Klasse II (dobbeltisolert) kan være uten PE-krav, men metallarmatur med utjevningsklemme er klasse I eller har utjevningskrav — ikke automatisk klasse II.",
    practical:
      "Eier vil spare kabel ved speil med integrert belysning i bad. Montøren ser utjevningsklemme på armatur og forklarer at grønn/gul utjevningsleder må føres til supplerende utjevningsklemme — uavhengig av at speilet henger på flisvegg. Verifiserer kontinuitet ved ferdigstillelse.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Flis er ledende nok» — flis og fugemasse er ikke dokumentert utjevning. «Klasse II alltid uten utjevning» — utjevningsklemme tilsier noe annet. «Utjevning kun for badekar» snevrer 7-701 feil.",
    wrong: {
      B: "Fliser og fugemasse er ikke godkjent erstatning for utjevningsleder. Potensialutjevning krever definert, verifiserbar elektrisk forbindelse — ikke tilfeldig mekanisk kontakt.",
      C: "Klasse II har dobbelt/forsterket isolasjon uten PE-krav — men armatur med utjevningsklemme indikerer behov for utjevning. Ikke alle speil med lys er klasse II.",
      D: "Supplerende utjevning i våtrom gjelder alle relevante ledende deler i sonen — ikke bare badekar. Dusjarmatur og annet fast utstyr inngår.",
    },
    rule: "Utjevningsklemme = koble til supplerende utjevning. Flis/feste er ikke jordforbindelse.",
    examStrategy: {
      lookFor:
        "Scenario der eier/montør vil droppe utjevningsleder til speil/armatur i bad. Kandidaten skal avvise «flis som jord» og kreve kobling til supplerende utjevning.",
      keywords:
        "«utjevningsklemme», «henger på flis», «våtrom» og «ekstra jordleder» i oppgaven.",
      traps:
        "Flis som leder frister fordi det «ser solid ut». Klasse II-unntak brukes feilaktig på utstyr med utjevningsklemme.",
      elimination:
        "Steg 1: Utjevningsklemme = krav. Steg 2: Strikk flis og klasse II-generalisering. Steg 3: Strikk «kun badekar». Steg 4: Velg kobling til supplerende utjevning.",
    },
  },

  J29: {
    whyCorrect:
      "Hovedutjevningsleder sikrer felles potensial mellom innkommende ledende tjenester — som metall vannrør — og anleggets PE/jordingsanlegg. Ved feil utenfor anlegget unngås farlig potensialforskjell inn i bygget mellom rør og jordet utstyr bruker kan berøre samtidig.",
    concept:
      "Hovedutjevning (main protective bonding) ved inntak: kobler hovedjordingsklemme til ledende deler fra utenfor — vann, gass, varme (metall) der relevant. Formål: lik potensial ved feil, ikke å føre arbeidsstrøm. Vannrør kobles til PE/hovedjordingsklemme — aldri til N-skinne. Erstatter ikke hovedsikring — det er vern, ikke utjevning.",
    practical:
      "Ved ny enebolig kobler montøren 6 mm² (typisk) hovedutjevningsleder fra hovedjordingsklemme til innkommende kobber vannrør rett etter vannmåler. Ved feil på nettsiden av inntak heves ikke røret til farlig potensial i forhold til vaskemaskinens kapsling — begge er utjevnet til samme jordingsanlegg.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Vannrør fører strøm» eller «koble til nøytral» — hovedutjevning er sikkerhetsforbindelse, ikke arbeidsleder. «Erstatter sikring» blander vern og utjevning.",
    wrong: {
      B: "Hovedutjevning fører ikke arbeidsstrøm fra vannrør — den sikrer felles potensial ved feil. Vannrør er ikke returleder for elektrisk last.",
      C: "Hovedutjevning erstatter ikke hovedsikring eller kursvern — den er beskyttelsestiltak mot potensialforskjell, ikke overstrømsvern.",
      D: "Vannrør utjevnes til PE/hovedjordingsklemme — aldri til N-skinne. Kobling til nøytral ville blande arbeids- og beskyttelsessystem.",
    },
    rule: "Hovedutjevning: ledende inntak → hovedjordingsklemme. Potensialutjevning — ikke arbeidsstrøm.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om formål med hovedutjevningsleder til vannrør. Kandidaten skal velge felles potensial/redusert spenning ved feil — ikke strømføring eller vernerstatning.",
      keywords:
        "«felles potensial», «hovedjordingsklemme», «innkommende vannrør» og «redusere spenning ved feil».",
      traps:
        "Arbeidsstrøm i rør og nøytral-kobling er klassiske feil. «Erstatter sikring» tester blanding av kap. 43 og kap. 54.",
      elimination:
        "Steg 1: Utjevning = potensial, ikke strøm. Steg 2: Strikk arbeidsstrøm og N-kobling. Steg 3: Strikk sikringserstatning. Steg 4: Velg felles potensial med PE.",
    },
  },

  J30: {
    whyCorrect:
      "Plastrør (PEX) er normalt ikke ledende — hovedutjevning til vanninntak kan da bortfalle fordi det ikke finnes ledende vannrør å utjevne. Montøren bør dokumentere endringen. Supplerende utjevning i våtrom for armatur, kar og metallrør gjelder fortsatt uavhengig av plast inntak.",
    concept:
      "Hovedutjevning gjelder ledende deler — typisk metall vann-, gass- og avløpsrør ved inntak. Bytte til PEX fjerner det ledende inntaksobjektet. Det betyr ikke at all utjevning i huset kan fjernes — bad har egne 7-701-krav. Plastrør kobles ikke til nøytral — det er ikke en erstatning for PE. Obligatorisk 16 mm² til plast finnes ikke.",
    practical:
      "Ved renovering byttes kobber vannrør med PEX hele veien til vannmåler. Montøren vurderer om gammel hovedutjevningsklemme til vann kan fjernes — dokumenterer i rapport at inntak ikke lenger er ledende. I badet fortsetter han supplerende utjevning til dusjarmatur og synlige metallrør.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Rør = alltid utjevnes» — material må vurderes. «All utjevning kan fjernes» overgeneralisering fra ett plastinntak. «PEX til nøytral» er absurd men tester systemforståelse.",
    wrong: {
      B: "Det finnes ikke krav om obligatorisk hovedutjevning til plastrør med 16 mm² — plast leder normalt ikke og utjevnes ikke.",
      C: "At vanninntak blir plast fjerner ikke supplerende utjevning i våtrom eller andre ledende deler i bygget. «All utjevning» er feil generalisering.",
      D: "PEX kobles ikke til nøytral — plastrør er ikke en elektrisk leder. Utjevning skjer via PE, ikke nøytral.",
    },
    rule: "Hovedutjevning gjelder ledende inntak. Plast vann → ofte bortfall. Bad-utjevning gjelder uansett.",
    examStrategy: {
      lookFor:
        "Scenario med bytte fra kobber til PEX vannrør. Kandidaten skal vurdere bortfall av hovedutjevning til vann, dokumentasjon, og at våtromsutjevning består.",
      keywords:
        "«PEX/plast», «ikke ledende», «hovedutjevning bortfaller», «dokumenter» og «våtrom gjelder fortsatt».",
      traps:
        "«Alltid utjevne rør» uten materialskille. «Fjern all utjevning» og «PEX til nøytral» er ekstreme distraktorer.",
      elimination:
        "Steg 1: Plast = ikke ledende inntak. Steg 2: Strikk obligatorisk plast-utjevning og «fjern alt». Steg 3: Strikk nøytral-kobling. Steg 4: Velg bortfall hovedutjevning vann + våtrom gjelder.",
    },
  },

  J31: {
    whyCorrect:
      "I et korrekt utjevnet system skal samtidig berørbare deler ha nær samme potensial — 0,8 V mellom armatur og avløp som begge er koblet til samme klemme tyder på dårlig kontakt, løs kobling eller strøm i PE/utjevning under drift. Det utløser undersøkelse av klemmer, lederdimensjon og kontinuitet til hovedjord — ikke passiv aksept.",
    concept:
      "Potentialutjevning skal minimere spenning mellom deler bruker berører samtidig. Selv «lave» volt i våtrom kan gi mer strøm gjennom kroppen pga. redusert hudmotstand. Målt spenning kan skyldes: dårlig klemme, delt strøm i utjevningsleder, induktiv/kapasitiv kopling, eller feil i koblingsskjema. 0,8 V er ikke automatisk «OK» uten kontekst — verifikasjon krever vurdering.",
    practical:
      "Elevarbeider måler 0,8 V mellom dusjarmatur og avløpsrør — begge skal være utjevnet. Han sjekker klemmene, strammer løse forbindelser, måler kontinuitet til hovedjordingsklemme og vurderer om strøm flyter i utjevningsleder under drift. Finner løs klemme og utbedrer — spenningen faller til nesten null.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «0,8 V er alltid akseptabelt» — utjevning skal gi minimal forskjell; måling trigger sjekk. «Beviser at utjevning er unødvendig» snur logikken. «Koble avløp til fase» er livsfarlig distraktor.",
    wrong: {
      B: "0,8 V er ikke automatisk akseptabelt mellom utjevnede deler i våtrom — det indikerer at noe bør undersøkes. Passiv aksept uten feilsøk er feil faglig praksis.",
      C: "Målt potensialforskjell tyder på at utjevningen ikke fungerer optimalt — det beviser ikke at utjevning er overflødig, tvert imot at den bør forbedres.",
      D: "Kobling av avløp til fase er livsfarlig og absurd — det løser ingen utjevningsproblem og skaper direkte berøringsfare.",
    },
    rule: "Utjevnet system = minimal potensialforskjell. Målt spenning → sjekk klemmer og kontinuitet til hovedjord.",
    examStrategy: {
      lookFor:
        "Scenario med spenningsmåling mellom utjevnede deler i ferdig bad. Kandidaten skal tolke avvik som tegn på feil — ikke akseptere eller fjerne utjevning.",
      keywords:
        "«0,8 V», «samme klemme», «utjevning», «undersøk koblinger» og «kontinuitet til hovedjord».",
      traps:
        "«Alltid akseptabelt» frister kandidater som vil unngå arbeid. «Unødvendig utjevning» og fase-kobling er feil retning.",
      elimination:
        "Steg 1: Utjevnet = lav forskjell. Steg 2: 0,8 V → undersøk. Steg 3: Strikk «akseptabelt uten handling» og «fjern utjevning». Steg 4: Velg feilsøk av koblinger.",
    },
  },

  J32: {
    whyCorrect:
      "NEK 400-7-701 er delstandarden for elektriske installasjoner i våtrom — badekar og dusj — med krav til soner, IP-grad, utjevning og tillatt utstyr. Dette er riktig regelverk for bad/dusj — ikke 7-722 (elbillading), ikke kap. 43 alene (overstrømsvern), og ikke FEL § 27 isolert.",
    concept:
      "NEK 400:2022 del 7 har spesialinstallasjoner: 7-701 = våtrom, 7-722 = elbillading, 7-712 = solceller osv. Kap. 54 (jording/utjevning) gjelder generelt, men våtromsspesifikke soner og utjevningskrav står i 7-701. Kap. 43 = overstrømsvern. FEL § 20–21 krever sjokkbeskyttelse, men detaljkrav for bad finnes i NEK 400-7-701.",
    practical:
      "Montøren skal prosjektere nytt bad og slår opp NEK 400-7-701 for sone 0, 1 og 2, IP-krav på armaturer og krav til supplerende utjevning. Finner han 7-722, leser han krav for ladeboks — feil rom, feil norm. Kombinerer 7-701 med kap. 54 for utjevningsprinsipper.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** 7-722 = elbillading i 2022-struktur — mange forveksler med våtrom fra eldre materiell. Kap. 43 frister fordi «vern» føles relevant. FEL alene gir ikke soneplan.",
    wrong: {
      B: "NEK 400-7-722 gjelder lading av elbil — ikke våtrom. I 2022-utgaven er dette en av de vanligste kapittelforvekslingene på ELE3030.",
      C: "Kap. 43 dekker overstrømsvern og beskyttelse mot overlast — ikke våtromsoner, IP i dusj eller supplerende utjevning.",
      D: "FEL § 27 og generelle FEL-paragrafer krever forsvarlig anlegg, men spesifikke krav til bad/dusj (soner, IP, utjevning) står i NEK 400-7-701 — ikke FEL alene.",
    },
    rule: "Våtrom/bad/dusj → NEK 400-7-701. 722 = elbil. Kap. 43 = vern — ikke våtrom.",
    examStrategy: {
      lookFor:
        "Navigasjonsoppgave: hvilket regelverk for våtrom? Kandidaten skal plassere bad/dusj i 7-701 og skille fra 7-722, kap. 43 og FEL isolert.",
      keywords:
        "«våtrom», «soner», «utjevning», «IP» og «7-701» hører sammen. «722» og «kap. 43» er feil sted.",
      traps:
        "7-722 er sterkeste distraktor — sjekk alltid 2022-nummerering. Kap. 43 frister for alt «elektrisk sikkerhet».",
      elimination:
        "Steg 1: Våtrom = del 7. Steg 2: Strikk 722 (elbil). Steg 3: Strikk kap. 43 og FEL alene. Steg 4: Velg 7-701.",
    },
  },

  J33: {
    whyCorrect:
      "Hovedjordingsklemme (HJK) er det sentrale tilkoblingspunktet i hovedfordeling der PE-skinne, hovedutjevningsledere og jordleder fra jordelektrode møtes. Det er knutepunktet for hele byggets jordings- og utjevningssystem — ikke nøytralskinne, ikke valgfri signalklemme, og ikke identisk med PEN-inntak.",
    concept:
      "Komponenter i jordingskjede: jordelektrode → jordleder → hovedjordingsklemme → PE-skinne → PE til kurser og utjevning. HJK skiller seg fra N-skinne — nøytral forgrenes separat etter splitt. PEN-inntak er før splitt; HJK er etter splitt der PE-systemet samles. Signalkabler har ikke sikkerhetsfunksjon som HJK.",
    practical:
      "Montøren terminerer jordleder fra fundamentjordspyd på hovedjordingsklemme, kobler PE-skinne dit, og kobler hovedutjevning fra vannrør til samme klemme. N-skinne har egen bane — han forveksler ikke HJK med nøytralinjen «fordi begge er i tavle».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «HJK = N-skinne» — de er nære hverandre fysisk, men helt forskjellig funksjon. «HJK = PEN-inntak» forveksler før og etter splitt.",
    wrong: {
      B: "Hovedjordingsklemme er for PE, jordleder og utjevning — ikke for nøytralledere. N-skinne har eget tilkoblingspunkt etter splitt.",
      C: "HJK er obligatorisk knutepunkt for jordingsanlegg — ikke valgfri klemme for signalkabler. Sikkerhetsjording og signaljord skilles.",
      D: "PEN-inntak er kombinert leder før splitt. Hovedjordingsklemme er knutepunkt for PE-system etter splitt — de har ulike roller.",
    },
    rule: "HJK = knutepunkt: PE-skinne + jordleder + hovedutjevning. Ikke N-skinne.",
    examStrategy: {
      lookFor:
        "Definisjonsspørsmål om hovedjordingsklemme i fordelingstavle. Kandidaten skal beskribe sentralt PE/utjevnings/jordingspunkt — ikke nøytral eller PEN.",
      keywords:
        "«hovedjordingsklemme», «PE-skinne», «jordelektrode», «hovedutjevning» i riktig svar.",
      traps:
        "N-skinne forveksling er #1 — begge i tavle. «PEN-inntak» tester splittforståelse.",
      elimination:
        "Steg 1: HJK = jordings/PE-knutepunkt. Steg 2: Strikk N-skinne og signalklemme. Steg 3: Strikk PEN-inntak. Steg 4: Velg PE + jordleder + utjevning.",
    },
  },

  J34: {
    whyCorrect:
      "FEL § 12 krever kontroll og prøving ved ferdigstillelse — jordingsanlegg, PE-kontinuitet og relevante målinger inngår i verifikasjon etter NEK 400-6, ikke bare isolasjon og RCD-funksjonstest. «RCD har testknapp» erstatter ikke full verifikasjon av jordings- og utjevningsanlegg.",
    concept:
      "FEL § 12 = kontroll og prøving før idriftsettelse. NEK 400-6 spesifiserer: visuell inspeksjon, kontinuitet PE, isolasjon, funksjon RCD, loop impedance (Zs) der relevant, jordingsanlegg. Jordingsmotstand (RA) er særlig kritisk i TT, men jordingsanlegg verifiseres også i TN. Verifikasjon er installatørens leveranse — ikke bare eiers ansvar.",
    practical:
      "Montøren har målt isolasjon og testet RCD, men glemt PE-kontinuitet og Zs på stikkontaktkurs. Ved sluttkontroll avvises rapporten — han går tilbake, måler lav Ω PE-kontinuitet og loop impedance, og oppdaterer verifikasjonsrapport etter FEL § 12.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «RCD-test er nok i bolig» — halv verifikasjon. «Jordingsmotstand bare TT» — jordingsanlegg verifiseres i TN også. «Verifikasjon er eiers ansvar» — installatør leverer dokumentert kontroll.",
    wrong: {
      B: "RCD-test alene dekker ikke jordingsanlegg, PE-kontinuitet eller loop impedance. Testknapp bekrefter RCD-funksjon — ikke hele jordingsystemet.",
      C: "Jordingsanlegg og PE-kontinuitet verifiseres i TN også — ikke bare TT. RA kan ha annen vekt, men jordingsanlegg er del av systemet.",
      D: "Installatør har ansvar for verifikasjon ved ferdigstillelse etter FEL § 12 — eier mottar dokumentasjon, men utførende skal kontrollere og prøve.",
    },
    rule: "FEL § 12 + NEK 400-6: full verifikasjon — PE-kontinuitet, jordingsanlegg, Zs — ikke bare RCD.",
    examStrategy: {
      lookFor:
        "Scenario der montøren har hoppet over jordingsrelaterte målinger. Kandidaten skal identifisere mangler i forhold til FEL § 12 og NEK 400-6.",
      keywords:
        "«FEL § 12», «verifikasjon», «PE-kontinuitet», «jordingsanlegg» og «NEK 400-6».",
      traps:
        "RCD alene frister fordi det er «enkel test». TT-begrensning på jordingsmotstand er halv sannhet.",
      elimination:
        "Steg 1: § 12 = full kontroll. Steg 2: Strikk «RCD nok» og «bare TT». Steg 3: Strikk «eiers ansvar». Steg 4: Velg jordingsanlegg/PE inngår.",
    },
  },

  J35: {
    whyCorrect:
      "Fundamentjordspyd eller jordelektrode i TN-C-S enebolig er del av jordingsanlegget koblet til hovedjordingsklemme — for utjevning mot jord og som supplement til jordingsanlegg. Feilreturvei ved jordfeil går primært via nettets jordede nøytral (PEN), ikke «bare» via lokal elektrode.",
    concept:
      "TN-C-S: nett/transformator jord ─ PEN ─ splitt ─ PE ─ jordleder ─ jordelektrode. Elektroden bidrar til jordingsanlegg og potentialutjevning mot jord. Ved jordfeil i kapsling lukkes kretsen hovedsakelig via PE → PEN → transformator — jordspyd alene er ikke hovedreturvei. Elektrode kobles til PE/hovedjord — aldri til N-skinne. Ikke kun lynvern.",
    practical:
      "Montøren kobler jordleder fra fundamentjordspyd til hovedjordingsklemme i hovedtavle sammen med PE-skinne og hovedutjevning. Elevarbeider som sier «jordspyd er pynt i TN» får forklaring: det er del av jordingsanlegg, men feilstrøm returnerer via nett — ikke primært via spyd alene.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Jordspyd = all jordning» eller «jordspyd erstatter PEN» — motsatte feil. «Kun lynvern» og «koble til N» er direkte feil.",
    wrong: {
      B: "Jordelektrode erstatter ikke PEN fra nettleverandør — PEN er feilreturvei i TN. Elektrode supplerer jordingsanlegg, den erstatter ikke nettjord.",
      C: "Fundamentjord er koblet til jordingsanlegg for feilbeskyttelse og utjevning — ikke «kun lynvern» uten kobling til PE.",
      D: "Jordelektrode kobles til hovedjordingsklemme/PE — aldri til N-skinne. N og jordingsanlegg har adskilte funksjoner etter splitt.",
    },
    rule: "TN-C-S: jordspyd → HJK (utjevning/anlegg). Feilretur = primært via nett/PEN.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om jordelektrodes rolle i TN-C-S bolig. Kandidaten skal skille jordingsanlegg (elektrode) fra feilreturvei (nett/PEN).",
      keywords:
        "«fundamentjordspyd», «hovedjordingsklemme», «feilreturvei via nett» og «supplement».",
      traps:
        "«Erstatter PEN» og «kun lynvern» er motsatte feil. N-kobling forveksler jordings- og nøytralsystem.",
      elimination:
        "Steg 1: Elektrode = jordingsanlegg. Steg 2: Feilretur = nett. Steg 3: Strikk PEN-erstatning og N-kobling. Steg 4: Velg HJK + nett som hovedretur.",
    },
  },

  J36: {
    whyCorrect:
      "Med Zs = 1,2 Ω og 230 V gir omtrentlig feilstrøm If ≈ 192 A — det er tilstrekkelig for rask magnetisk utløsning av B20 (typisk krav ~5 × In = 100 A). Forutsatt korrekt måling og kobling, dokumenteres Zs ved verifikasjon som OK for automatisk utkobling ved jordfeil i TN-system.",
    concept:
      "Loop impedance Zs = total impedans i feilløkke fase → feil → PE → tilbake. If ≈ U₀/Zs. For B20 ved 230 V: If ≈ 192 A >> 100 A (5 × 20 A) — rask utløsning. Zs gjelder TN — det er hovedparameter for vernutløsning, ikke «bare TT». RCD på annen kurs erstatter ikke Zs-krav på denne kursen. 192 A er ikke «for lavt» — det er høyt nok for B20.",
    practical:
      "Montøren måler Zs = 1,2 Ω ved komfyrkurs med B20. Han regner If ≈ 230/1,2 ≈ 192 A, sammenligner med magnetisk utløsning (~100 A for B20), og dokumenterer OK i verifikasjonsrapport. Hadde Zs vært 3 Ω, ville If ≈ 77 A — under utløsningsgrense for B20.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Zs bare i TT» — feil; Zs er hovedparameter i TN. «192 A for lavt — minimum 1000 A» blander kortslutningsstrøm med feilstrøm. «RCD på annen kurs» er irrelevant.",
    wrong: {
      B: "RCD på annen kurs endrer ikke Zs-krav for komfyrkursen med B20. Hver kurs vurderes for egen feilstrømvei og vernutløsning.",
      C: "192 A er mer enn tilstrekkelig for B20 magnetisk utløsning (~100 A). Minimum 1000 A er ikke generelt krav for alle kurser — det avhenger av vern og Zs.",
      D: "Loop impedance Zs er sentral i TN-system for verifikasjon av automatisk utkobling — målingen er meningsfull og ofte påkrevd, ikke «bare TT».",
    },
    rule: "If ≈ U/Zs. Lav Zs → høy If → rask vern. Zs dokumenteres ved verifikasjon i TN.",
    examStrategy: {
      lookFor:
        "Scenario med Zs-måling, vern (B20) og enkel If-beregning. Kandidaten skal vurdere tilstrekkelig feilstrøm for rask utløsning — ikke avvise Zs i TN.",
      keywords:
        "«Zs = 1,2 Ω», «B20», «If ≈ 192 A», «rask utløsning» og «TN-system».",
      traps:
        "«Zs bare TT» er klassisk ELE3030-felle. «1000 A minimum» og «RCD på annen kurs» fanger kandidater uten Zs-forståelse.",
      elimination:
        "Steg 1: Regn If = U/Zs. Steg 2: Sammenlign med 5×In for B20. Steg 3: Strikk TT-begrensning og 1000 A-krav. Steg 4: Velg tilstrekkelig feilstrøm.",
    },
  },

  J37: {
    whyCorrect:
      "Jordingsanlegg skal være intakt uansett TN eller TT — korrosjon ved jordelektrode eller hovedjordingsklemme svekker utjevning og kan øke impedans i jordingskjeden. Selv om feilretur primært går via nett i TN-C-S, må electrode og klemmer vedlikeholdes, utbedres og dokumenteres — «nett-jord» er ikke unnskyldning for dårlig lokal jordingsanlegg.",
    concept:
      "Jordingsanlegg er permanent sikkerhetsinstallasjon: jordelektrode, jordleder, hovedjordingsklemme. Korrosjon gir dårlig kontakt → høyere impedans → svekket utjevning mot jord og potensielt høyere Zs. FEL § 12 ved ny/endret installasjon krever forsvarlig tilstand. Fjerning av elektrode eller kobling til N er feil.",
    practical:
      "Montøren finner korrosjon på jordingsklemme ved fundamentjordspyd. PE-skinne i tavle er OK, men han utbedrer klemme og jordleder, måler RA eller kontinuitet, og dokumenterer i verifikasjonsrapport — ikke utelater reparasjon med henvisning til TN-inntak.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Korrosjon ufarlig i TN» — jordingsanlegg skal være intakt. «Fjern elektrode i TN» og «koble til N» er direkte feil tiltak.",
    wrong: {
      B: "Korrosjon ved jordelektrode er ikke «alltid ufarlig» i TN — den svekker jordingsanlegget og skal utbedres. Nett-jord erstatter ikke lokal electrode vedlikehold.",
      C: "Jordelektrode skal ikke fjernes i TN — den er del av jordingsanlegget koblet til hovedjordingsklemme, selv om feilretur går via nett.",
      D: "Jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne. N-kobling ville være systemfeil.",
    },
    rule: "Jordingsanlegg intakt i TN og TT. Korrosjon → utbedre og dokumentere — ikke ignorere.",
    examStrategy: {
      lookFor:
        "Scenario der montøren vil utelate reparasjon av jordingsklemme «fordi TN har nettjord». Kandidaten skal avvise dette og kreve utbedring.",
      keywords:
        "«korrosjon», «jordelektrode», «jordingsanlegg intakt», «utbedre» og «dokumentere».",
      traps:
        "«Ufarlig i TN» er hoveddistraktor. «Fjern elektrode» og «koble til N» er ekstreme feil.",
      elimination:
        "Steg 1: Jordingsanlegg = alltid vedlikehold. Steg 2: Strikk «ufarlig i TN». Steg 3: Strikk fjerne elektrode og N-kobling. Steg 4: Velg utbedre og dokumentere.",
    },
  },

  J38: {
    whyCorrect:
      "Jordingsmotstand (RA) måler motstanden mellom jordelektrode og jord — den verifiserer at jordingsanlegget har tilstrekkelig elektrisk kontakt med jordmassen. Det skiller seg fra loop impedance (hele feilløkke), PE-kontinuitet (lav Ω leder) og isolasjon eller spenningsfall på nøytral.",
    concept:
      "RA-måling (fall-of-potential e.l.) dokumenterer electrodekvalitet. Særlig kritisk i TT der lokal jord er feilreturvei. I TN supplerer RA total jordingsanlegg — feilretur går via nett, men electrode skal fortsatt ha god jordkontakt. Skille: RA = electrode↔jord · Zs = fase→feil→PE→tilbake · PE-kontinuitet = leder uavbrutt · L–N-motstand = arbeidskrets, ikke jord.",
    practical:
      "Montøren måler RA på hyttens jordspyd i TT-anlegg og dokumenterer f.eks. 80 Ω. I TN-bolig kan han måle RA som del av verifikasjon av jordingsanlegg — men vurderer loop impedance separat for vernutløsning. Han forveksler ikke RA med Zs eller PE-kontinuitet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Forveksle RA med Zs eller PE-kontinuitet — tre ulike målinger med ulike formål. «L–N under last» og «isolasjon PE–L» er feil måleobjekt.",
    wrong: {
      B: "Motstand mellom fase og nøytral under last er arbeidskrets/impedans — ikke jordingsmotstand. RA måler electrode mot jord, ikke L–N.",
      C: "Isolasjon mellom PE og fase er isolasjonsmåling — ikke jordingsmotstand. RA gjelder electrode og jordmasse.",
      D: "Spenningsfall på PEN i inntak er nett-/forbruksmåling — ikke RA. Jordingsmotstand er electrode-spesifikk.",
    },
    rule: "RA = electrode mot jord. Skille fra Zs (feilløkke) og PE-kontinuitet (leder).",
    examStrategy: {
      lookFor:
        "Definisjonsspørsmål om hva jordingsmotstand RA måler. Kandidaten skal velge electrode–jord og skille fra Zs, kontinuitet og isolasjon.",
      keywords:
        "«jordingsmotstand RA», «elektrode og jord», «tilstrekkelig kontakt med jord».",
      traps:
        "L–N-motstand og isolasjon PE–L frister fordi de også er «ohm-målinger». PEN-spenningsfall er tredje distraktor.",
      elimination:
        "Steg 1: RA = electrode ↔ jord. Steg 2: Strikk L–N og isolasjon. Steg 3: Strikk PEN-spenningsfall. Steg 4: Velg electrode mot jordmasse.",
    },
  },

  J39: {
    whyCorrect:
      "Garasje-PE skal føres fra hovedjordingsklemme via definert jordleder — lokal jordelektrode kan kobles som supplement til samme jordingsanlegg for utjevning, men erstatter ikke hoved-PE. Koordinert tilkobling unngår jordingsløkker og spenningsforskjell mellom bygg — garasje skal ikke bli isolert TT uten grunn.",
    concept:
      "Underbygg er del av samme TN-C-S-anlegg: PE fra hoved-HJK til garasje-PE-skinne. Lokal electrode kobles typisk til lokal PE/HJK for utjevning mot grunn — parallelt med hoved-PE, ikke i stedet for. Separat TT i garasje uten grunn er feil. PE fra hovedtavle er alltid nødvendig. Lokal electrode kobles aldri til N.",
    practical:
      "Montøren legger 16 mm² grønn/gul PE fra hovedjordingsklemme til garasjetavle og kobler i tillegg jordspyd i garasjefundament til lokal PE-skinne — begge del av samme jordingsanlegg. Han sørger for at det ikke oppstår spenningsforskjell mellom hovedhus og garasje ved feil.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Garasje = eget TT-system» uten grunn — eller «PE unødvendig med jordspyd». «Lokal electrode til N» er systemfeil.",
    wrong: {
      B: "Garasje skal ikke automatisk ha helt separat TT-system når hovedtavle har TN-C-S — den skal være del av samme jordingsanlegg med PE fra hoved-HJK.",
      C: "Lokal jordelektrode kobles til PE/hovedjordingsklemme — aldri til N-skinne i garasje. N og jordingsanlegg skal holdes adskilt.",
      D: "PE fra hovedtavle er nødvendig for feilstrømvei og utjevning — lokal jordspyd supplerer, den erstatter ikke hoved-PE.",
    },
    rule: "Garasje = samme jordingsanlegg. PE fra hoved-HJK + lokal electrode som supplement.",
    examStrategy: {
      lookFor:
        "Scenario med garasje-underfordeling, PE fra hoved og lokal jordelektrode. Kandidaten skal velge koordinert supplement — ikke separat TT eller N-kobling.",
      keywords:
        "«PE fra hovedjordingsklemme», «supplement», «samme jordingsanlegg», «unngå jordingsløkker».",
      traps:
        "«Alltid eget TT» og «PE unødvendig med spyd» er motsatte feil. N-kobling i garasje er klassisk felle.",
      elimination:
        "Steg 1: Garasje = del av hovedanlegg. Steg 2: PE fra hoved alltid. Steg 3: Strikk separat TT og «PE unødvendig». Steg 4: Velg supplement koordinert.",
    },
  },

  J40: {
    whyCorrect:
      "Påstanden om at beskyttelsesjord kan brytes med bryter for service «akkurat som nøytral» er feil — PE skal være permanent til stede og aldri brytes for drift eller feilsøking. De andre påstandene er korrekte: PEN splittes i hovedfordeling, lav Zs er nødvendig for rask vernutløsning, og hovedutjevning kobler ledende inntak til hovedjordingsklemme.",
    concept:
      "Type «finn feil påstand»-oppgave. PE: kontinuerlig, ubrytelig, ubyttelig — vern bryter fase (og ev. nøytral med 2-pol), aldri PE. Unntak finnes for spesialtilfeller med tydelig merking og sikkerhet — ikke generell «service-bryter». TN-C-S: splitt PEN → N + PE. Zs lav → høy If → rask MCB. Hovedutjevning: vannrør etc. → HJK.",
    practical:
      "Elevarbeider møter «smart» løsning med bryter i PE for «sikker feilsøking». Faglærer avviser: bryt fase med korrekt vern — PE skal aldri brytes. Ved eksamen: les alle påstander, identifiser den som bryter grunnregelen om ubrytelig PE.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Ved «finn feil påstand» velger mange en korrekt påstand fordi de ikke leser «feil» i spørsmålet. PE-bryter høres «praktisk» ut — men er direkte forbudt som normal løsning.",
    wrong: {
      B: "PEN splittes i hovedfordeling til separate nøytral og beskyttelsesjord — dette er korrekt TN-C-S-praksis, ikke feil påstand.",
      C: "Lav loop impedance (Zs) er nødvendig for tilstrekkelig feilstrøm og rask vernutløsning ved jordfeil i TN — korrekt påstand.",
      D: "Hovedutjevning kobler ledende inntak som vannrør til hovedjordingsklemme — korrekt beskrivelse av hovedutjevning.",
    },
    rule: "PE aldri brytes for service. Ved «finn feil»: les alle påstander — PE-bryter er feil.",
    examStrategy: {
      lookFor:
        "«Finn feil påstand» om TN-C-S jording. Kandidaten må lese «feil» i spørsmålet og identifisere PE-bryter som den uriktige — ikke velge en korrekt påstand.",
      keywords:
        "«feil påstand», «PE brytes», «splitt PEN», «lav Zs», «hovedutjevning» — kun PE-bryter er feil.",
      traps:
        "Velge korrekt påstand (splitt, Zs, hovedutjevning) fordi den «høres riktig ut» — spørsmålet ber om den som er FEIL.",
      elimination:
        "Steg 1: Les «feil påstand» to ganger. Steg 2: PE-bryter = grunnregelbrudd. Steg 3: Bekreft at splitt, Zs og hovedutjevning er korrekte. Steg 4: Velg PE kan brytes som service.",
    },
  },
};
