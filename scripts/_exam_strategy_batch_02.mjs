/** Sprint H3 — ELE3030 exam strategy batch 02 (questions 26–50) */

export const EXAM_STRATEGY = {
  26: {
    lookFor:
      "Kandidaten skal gjenkjenne fem-stegs-regelen og FSE-kravet før berøring av ledere: avspenne, sikre mot gjeninnkobling (LOTO), og verifisere spenningsløst med godkjent spenningsprøver. Spørsmålet tester rekkefølge og fullstendighet — ikke bare at noe er slått av.",
    keywords:
      "avspenne, sikre, verifisere spenningsløst, spenningsprøver, LOTO, fem-stegs-regelen, FSE, K03, berøring av ledere, spenningsløst arbeid",
    traps:
      "«Kun slå av lysbryter» lokker fordi lampen slukker, men bryteren garanterer ikke spenningsløse ledere. «Anta at kursen er død» er klassisk ulykkesårsak. «Måle isolasjon først uten avspenning» snur rekkefølgen og er livsfarlig — isolasjonsmåling kommer etter avspenning og verifikasjon.",
    elimination:
      "Kandidaten kan stryke alternativer som hopper over sikring eller verifikasjon, og alt som bare styrer lasten (lys av) uten tavle og spenningsprøver. Riktig svar er det eneste som kombinerer avspenning, sikring og målt spenningsløs tilstand.",
  },
  27: {
    lookFor:
      "Kandidaten skal plassere arbeid ved spenning som unntak fra hovedregelen om spenningsløst arbeid — med særskilte rutiner, dokumentert risikovurdering og godkjent kompetanse. Det er ikke standard praksis selv med isolerte verktøy.",
    keywords:
      "arbeid ved spenning, unntak, særskilte rutiner, risikovurdering, kompetanse, FSE, isolerte verktøy, spenningsløst hovedregel, K03",
    traps:
      "«Tillatt for alle med isolerte verktøy» høres faglig fordi isolasjon er viktig, men verktøy alene gir ikke tillatelse. «Standard uten krav» og «normal praksis uten risikovurdering» snur hovedregelen. Disse distraktorene tester om kandidaten skiller unntak fra hverdagspraksis.",
    elimination:
      "Kandidaten eliminerer svar som gjør arbeid ved spenning til normen eller fri adgang. Isolerte verktøy er forutsetning, ikke fullmakt. Riktig alternativ er det eneste som krever formelle unntaksrutiner.",
  },
  28: {
    lookFor:
      "Kandidaten skal forstå at en stuebryter som slår av lyset ikke garanterer at anlegget er spenningsløst. Spørsmålet skiller mellom «last av» og «verifisert spenningsløs» — sentralt i K03 og FSE.",
    keywords:
      "bryter, spenningsløst, verifisering, spenningsprøver, feilkobling, delt kurs, stue, lyset av, K03",
    traps:
      "«At lyset er av» og «at rommet er mørkt» beskriver lastens tilstand, ikke ledernes spenning. «At bryteren ser pen ut» er irrelevant distraktor. Eksamen vil ofte bruke det kandidaten ser (mørkt rom) mot det kandidaten må måle (0 V).",
    elimination:
      "Kandidaten stryker alt som handler om synlig effekt (lys, mørke, utseende) og beholder kun alternativet om usikker spenningsløs tilstand. Husk: avspenn i tavle + spenningsprøver — ikke stuebryter alene.",
  },
  29: {
    lookFor:
      "Kandidaten skal definere internkontroll som bedriftens proaktive, systematiske HMS-system: kartlegge farer, etablere rutiner og følge dem opp — ikke bare reagere etter hendelser. K01 og internkontrollforskriften er nøkkel.",
    keywords:
      "internkontroll, systematisk, kartlegge farer, rutiner, forebygging, HMS, K01, bedriftens ansvar, Arbeidstilsynet",
    traps:
      "«Kun dokumentere etter ulykker» virker logisk fordi ulykker utløser rapporter, men internkontroll er forebyggende. «Overlate all HMS til den enkelte montør» og «kun følge leverandørmanualer» flytter ansvar vekk fra bedriften — begge er feil.",
    elimination:
      "Kandidaten eliminerer reaktive og delegerende alternativer. Internkontroll krever egne prosedyrer utover produktmanualer. Riktig svar er det eneste som beskriver systematisk farekartlegging og rutiner før skade skjer.",
  },
  30: {
    lookFor:
      "Kandidaten skal skille FEL (lovkrav — hva som skal oppfylles) fra internkontroll (hvordan bedriften gjør det i praksis). Spørsmålet tester forståelse av regelverk versus implementering i elvirksomhet.",
    keywords:
      "FEL, internkontroll, krav, praksis, prosedyrer, implementering, DSB, K01, hvordan bedriften gjør det",
    traps:
      "«Ingenting» velges fordi internkontroll kan virke abstrakt, men det er lovpålagt og konkret. «Kun pris» og «kun farge på verktøy» er absurde distraktorer som tester om kandidaten leser alternativene — de har null HMS-innhold.",
    elimination:
      "Kandidaten stryker alternativer uten systeminnhold og velger det som knytter internkontroll til praktisk etterlevelse av FEL. Husk formelen: FEL = krav, internkontroll = metode og dokumentasjon i bedriften.",
  },
  31: {
    lookFor:
      "Kandidaten skal gjenkjenne HMS som fast forkortelse for Helse, Miljø og Sikkerhet — et etablert arbeidsmiljøbegrep, ikke noe man gjetter fra elektroterminologi.",
    keywords:
      "HMS, helse miljø sikkerhet, arbeidsmiljø, forkortelse, internkontroll, arbeidsmiljøloven, K01",
    traps:
      "«Høy spenning og motstand», «hurtig montasje standard» og «hovedsikring og måler» er fabrikkerte forkortelser med P-H-S-bokstaver som høres faglig ut. Eksamen bruker ofte lydlikhet for å fange kandidater som gjetter i stedet for å lære fast terminologi.",
    elimination:
      "Kandidaten eliminerer alle elektrotekniske gjetninger og velger det eneste arbeidsmiljø-alternativet. HMS er ikke en formel eller komponent — det er rammeverket for helse, miljø og sikkerhet på arbeidsplassen.",
  },
  32: {
    lookFor:
      "Kandidaten skal forstå at dokumentasjon av arbeidsoppdrag skaper etterprøvbart bevis på at rutiner og FEL-krav er fulgt — for tilsyn, kunde og reklamasjon. K01/K20.",
    keywords:
      "dokumentasjon, rutiner fulgt, etterprøvbarhet, internkontroll, samsvarserklæring, måleprotokoll, K01, K20, bevis",
    traps:
      "«Erstatter behov for opplæring» forveksler to HMS-krav som begge er obligatoriske. «Gjør FEL-krav overflødige» og «kun salgsargument» undervurderer dokumentasjonens juridiske og tekniske rolle — den erstatter verken lov eller kompetanse.",
    elimination:
      "Kandidaten stryker alternativer som gjør dokumentasjon overflødig eller erstatter annet krav. Riktig svar er det eneste som knytter dokumentasjon til påviselig etterlevelse av rutiner og regelverk.",
  },
  33: {
    lookFor:
      "Kandidaten skal gjenkjenne PPE som Personal Protective Equipment — personlig verneutstyr. Det er siste forsvarslinje etter tekniske og organisatoriske tiltak, ikke en erstatning for spenningsløst arbeid.",
    keywords:
      "PPE, personlig verneutstyr, verneutstyr, K04, hansker, hjelm, vernebriller, siste forsvarslinje",
    traps:
      "«Potensiell parallell effekt», «primær parallell enhet» og «permanent pen jording» er fabrikkerte P-P-E- eller PE-lignende distraktorer. «Permanent pen jording» forveksler bevisst PPE med PE (beskyttelsesjord) — klassisk eksamensfelle.",
    elimination:
      "Kandidaten eliminerer alle krets- og jordingsforkortelser og velger det eneste som beskriver utstyr personen bærer. PPE = verneutstyr, aldri parallellkobling eller jordleder.",
  },
  34: {
    lookFor:
      "Kandidaten skal vite at vanlige arbeidshansker primært beskytter mot kutt og mekanisk skade — ikke mot elektrisk sjokk. Elektrisk beskyttelse krever isolerende hansker med spenningsklasse etter IEC 60903.",
    keywords:
      "arbeidshansker, kutt, mekanisk, ikke elektrisk sjokk, PPE, K04, isolerende hansker, IEC 60903, spenningsløst arbeid",
    traps:
      "«Mot all høyspenning» og «mot alt» utnytter at hansker ser beskyttende ut — vanlige hansker er ikke testet for spenning og gir livsfarlig falsk trygghet. «Ikke noe» er for ekstremt; hansker har klart mekanisk vernformål.",
    elimination:
      "Kandidaten stryker alternativer som gir elektrisk beskyttelse eller null beskyttelse. Riktig svar er det eneste som begrenser beskyttelsen til kutt/mekanisk og eksplisitt sier at elektrisk sjokk ikke er dekket.",
  },
  35: {
    lookFor:
      "Kandidaten skal vite at verneutstyr alltid inspiseres for skade, merking og gyldighet før bruk — defekt PPE gir falsk trygghet. K04 og internkontroll krever dette som rutine.",
    keywords:
      "inspisere, tilstand, gyldighet, verneutstyr, PPE, CE-merking, testdato, K04, før bruk, hull i hansker",
    traps:
      "«Bruke uten kontroll hvis det ser rent ut» blander renhet med funksjon — et rent hull i isolasjon er like farlig. «Dele med kollega uten merking» og «lagre med skarpe verktøy» er praktiske distraktorer som skjuler mikroskader kandidaten ikke ser uten inspeksjon.",
    elimination:
      "Kandidaten eliminerer alt som hopper over inspeksjon eller ødelegger utstyr. Riktig alternativ er det eneste som krever aktiv kontroll av tilstand og gyldighet før hver bruk.",
  },
  36: {
    lookFor:
      "Kandidaten skal gjenkjenne vernesko som grunnleggende, obligatorisk PPE på byggeplass — uavhengig av oppdragets varighet eller spenningsnivå. EN ISO 20345/S3 er standard referanse.",
    keywords:
      "vernesko, grunnleggende PPE, byggeplass, obligatorisk, EN ISO 20345, S3, K04, HMS-krav, fallende gjenstander",
    traps:
      "«Valgfritt for korte oppdrag» virker rimelig, men HMS har ingen tidsunntak — en fallende gjenstand tar sekunder. «Kun nødvendig ved høyspenning» og «erstattet av joggesko utendørs» blander mekanisk og elektrisk fare feil.",
    elimination:
      "Kandidaten stryker unntak for korte jobber og krav knyttet til spenning alene. Vernesko gjelder mekanisk beskyttelse for alle på anlegg. Riktig svar er det eneste som angir grunnleggende PPE uten unntak.",
  },
  37: {
    lookFor:
      "Kandidaten skal prioritere å fjerne spenningskilden eller skille offeret fra spenning før annen førstehjelp — uten selv å bli offer nummer to. Dette er første tiltak ved strømgjennomgang.",
    keywords:
      "slå av strømmen, skille fra spenning, strømgjennomgang, første tiltak, K03, redder, isolert gjenstand, spenningskilde",
    traps:
      "«Berøre offeret for å vurdere puls» er riktig etter strøm er av — ikke før. «Gi vann for å lade ut» er farlig myte. «Flytte offer umiddelbart uten å sikre strøm» lar spenningskilden være aktiv og gjør redderen utsatt.",
    elimination:
      "Kandidaten eliminerer alt som berører offer eller flytter før strøm er sikret borte. Riktig svar er det eneste som adresserer spenningskilden først — deretter pust, 113 og HLR.",
  },
  38: {
    lookFor:
      "Kandidaten skal huske at 113 er nødnummeret for medisinsk akutthjelp ved strømgjennomgang — etter at strøm er sikret borte og pust vurderes. Nødnumrene må sitte automatisk.",
    keywords:
      "113, medisinsk nød, strømgjennomgang, akutthjelp, AMK, 110 brann, 112 politi, K03, nødnummer",
    traps:
      "110 er brannvesenet — mange husker det fra øvelser, men strømgjennomgang krever medisin. 1881 er opplysning, ikke nød. «Ingen» fanges kandidater som tror offer «ser bra ut» — indre skader kan komme senere.",
    elimination:
      "Kandidaten stryker brann (110), opplysning (1881) og «ingen». Ved strømgjennomgang med behov for medisinsk hjelp er 113 alltid riktig — uansett tilsynelatende tilstand.",
  },
  39: {
    lookFor:
      "Kandidaten skal vite at person etter strømgjennomgang alltid skal vurderes av helsepersonell — også når de virker upåvirket og kan gå. Indre skader, arytmi og nerveskade kan komme timer senere.",
    keywords:
      "helsepersonell, strømgjennomgang, alltid vurderes, indre skader, arytmi, EKG, K03, sen skade, legevakt",
    traps:
      "«Kun sendes hjem uten kontroll» og «ignoreres hvis de kan gå» er klassiske og farlige feil — tilsynelatende normal tilstand betyr ikke uskadt. «Aldri til lege» er direkte livsfarlig råd som noen velger for å unngå «overreaksjon».",
    elimination:
      "Kandidaten eliminerer alle alternativer som avslutter oppfølging uten lege. Strøm gir usynlige skader — kun helsepersonell kan erklære offer trygt. Riktig svar krever alltid medisinsk vurdering.",
  },
  40: {
    lookFor:
      "Kandidaten skal vite at HLR startes når personen ikke puster normalt etter strømgjennomgang (eller annen hendelse) — ikke ved lokale smerter eller trøtthet alene. Fravær av normal pust er indikasjonen.",
    keywords:
      "HLR, hjerte-lungeredning, ikke puster normalt, strømgjennomgang, hjertestans, 113, K03, bevisstløs, indikasjon",
    traps:
      "«Smerter i finger» høres ut som strømskade, men krever sårbehandling — ikke HLR. «Trøtt» og «ber om det uten nød» tester at kandidaten ikke starter HLR på bevisste personer. Forveksling her kan utelate livreddende HLR ved faktisk hjertestans.",
    elimination:
      "Kandidaten stryker alternativer om smerte, trøtthet og frivillig forespørsel uten nød. HLR-indikasjon er fravær av normal pust hos bevisstløs person — da ringes 113 og kompresjoner startes.",
  },
  41: {
    lookFor:
      "Kandidaten skal vite at FEL (Forskrift om elektriske lavspenningsanlegg) gjelder lavspenningsanlegg — bolig, næring og det meste elektrikere installerer daglig. Høyspenning har egne forskrifter.",
    keywords:
      "FEL, lavspenningsanlegg, virkeområde, bolig, næring, K02, NEK 400, 1000 V AC, forskrift",
    traps:
      "«Kun høyspenningsanlegg over 22 kV» snur FELs navn og virkeområde — FEL handler om lavspenning. «Kun tele- og datanett uten strøm» og «kun mobile batterianlegg» snevrer inn til irrelevante delområder.",
    elimination:
      "Kandidaten eliminerer høyspenning og svakstrøm-avgrensninger. FEL = lavspenningsanlegg med strømforsyning. Riktig svar er det bredeste og mest representative virkeområdet for daglig elektrofag.",
  },
  42: {
    lookFor:
      "Kandidaten skal vite at faglig arbeid på elektriske anlegg utføres av registrert elvirksomhet med ansvarlig søker og nødvendig kompetanse — ikke «enhver» selv om begrenset egeninnsats finnes for bruker.",
    keywords:
      "registrert elvirksomhet, faglig arbeid, DSB, ansvarlig søker, K01, K02, ukyndig arbeid, Elsikkerhetsloven, egeninnsats",
    traps:
      "«Enhver uten krav» utnytter at boligeier kan bytte lyspære — men installasjon er unntaket, ikke regelen. «Kun bruker» og «kun nettselskap» flytter ansvar til feil aktør; nettselskapet eier nett til tilknytningspunkt, ikke installasjon inne i bygg.",
    elimination:
      "Kandidaten stryker fri adgang og feil aktør. Egeninnsats er smalt unntak — faglig installasjon krever registrert virksomhet. Riktig svar er det eneste med formell godkjenning og kompetansekrav.",
  },
  43: {
    lookFor:
      "Kandidaten skal forstå at samsvarserklæring dokumenterer at anlegget oppfyller FEL/NEK 400-krav ved ferdigstillelse eller vesentlig endring — et juridisk og teknisk bevis, ikke pris eller alder.",
    keywords:
      "samsvarserklæring, oppfyller krav, FEL, NEK 400, ferdigstillelse, dokumentasjon, K01, ansvarlig søker, kunde",
    traps:
      "«Anlegg er gratis», «anlegg er gammelt» og «anlegg ikke trenger vedlikehold» spiller på ordet «samsvar» uten teknisk innhold. Samsvar handler utelukkende om kravoppfyllelse ved levering — ikke økonomi, alder eller fremtidig vedlikehold.",
    elimination:
      "Kandidaten eliminerer alle ikke-tekniske distraktorer. Riktig alternativ er det eneste som knytter samsvarserklæring til dokumentert etterlevelse av regelverkskrav ved ferdigstilt anlegg.",
  },
  44: {
    lookFor:
      "Kandidaten skal vite at NEK 400 er normen som viser hvordan FEL-krav oppfylles praktisk — tabeller, dimensjonering, beskyttelse og installasjonsmetoder. FEL = krav, NEK 400 = metode.",
    keywords:
      "NEK 400, norm, FEL oppfyllelse, IEC 60364, dimensjonering, tabeller, K02, normativ referanse, praksis",
    traps:
      "«Valgfri veiledning uten teknisk status» undervurderer NEK 400s normative rolle i FEL. «Erstatning for arbeidsmiljøloven» blander regelverk. «Kun industrielle motoranlegg» snevrer inn — NEK 400 gjelder hele lavspenningsinstallasjoner.",
    elimination:
      "Kandidaten stryker valgfrihet, feil lov og for smalt virkeområde. NEK 400 er den praktiske håndboken montøren bruker daglig for å oppfylle FEL — ikke valgfri brosjyre.",
  },
  45: {
    lookFor:
      "Kandidaten skal skille grunnleggende beskyttelse (isolasjon og kapsling mot berøring under normal drift) fra feilbeskyttelse (automatisk utkobling ved isolasjonssvikt). Spørsmålet tester fysiske barrierer.",
    keywords:
      "grunnleggende beskyttelse, isolasjon, kapsling, sjokk, normal drift, K02, FEL, feilbeskyttelse, fysiske barrierer",
    traps:
      "«Kun merking» lokker fordi skilt er synlige HMS-tiltak — merking informerer, hindrer ikke berøring. «Kun maling» er ikke godkjent isolasjon. «Ingen tiltak» bryter FEL direkte — grunnleggende beskyttelse er obligatorisk.",
    elimination:
      "Kandidaten eliminerer passive informasjonstiltak og «ingen tiltak». Riktig svar er det eneste med to fysiske barrierer: isolerte ledere og kapslet utstyr som hindrer berøring av spenningssatte deler.",
  },
  46: {
    lookFor:
      "Kandidaten skal vite at feilbeskyttelse i TN-anlegg inkluderer automatisk utkobling ved jordfeil — typisk via RCD og god PE-forbindelse — slik at spenning på berørbare deler fjernes raskt.",
    keywords:
      "feilbeskyttelse, TN-anlegg, automatisk utkobling, jordfeil, RCD, PE, K02, isolasjonssvikt, utkoblingstid",
    traps:
      "«Kun synlig advarselsmerking» er informasjon, ikke beskyttelse. «Kun bruk av 230 V i alle soner» bryter NEK 400 våtromskrav. «Kun ekstra tykk kabel uten vern» handler om dimensjonering, ikke feilbeskyttelse ved isolasjonssvikt.",
    elimination:
      "Kandidaten stryker merking, feil sonekrav og kabel uten vern. Feilbeskyttelse må aktivt koble ut — RCD og jordfeilvern er kjernen i TN-system. Grunnleggende beskyttelse (isolasjon) er et annet spørsmål.",
  },
  47: {
    lookFor:
      "Kandidaten skal definere SELV (Safety Extra Low Voltage) som sikker ekstra lav spenning — typisk 12–50 V AC fra separat transformator — brukt der 230 V er forbudt, som våtrom sone 0.",
    keywords:
      "SELV, sikker ekstra lav spenning, 12 V, 50 V, transformator, våtrom, sone 0, K02, beskyttelsestiltak, PELV",
    traps:
      "«Alltid 230 V» snur SELV fullstendig — 230 V er det SELV beskytter mot i farlige soner. «Samme som PEN» blander beskyttelsestiltak med inntakssystem. «Kun for motor» er for smalt — SELV brukes i bad, leker, medisinsk utstyr m.m.",
    elimination:
      "Kandidaten eliminerer nettspenning, PEN og for smalt bruksområde. SELV = lav spenning + separat forsyning. Riktig svar er det eneste som beskriver et definert beskyttelsestiltak med lav spenning.",
  },
  48: {
    lookFor:
      "Kandidaten skal gjenkjenne dobbelt eller forsterket isolasjon som godkjent beskyttelsestiltak (klasse II, symbol □□) — alternativ til PE der to isolasjonslag hindrer farlig spenning på berørbare deler.",
    keywords:
      "dobbelt isolasjon, forsterket isolasjon, beskyttelsestiltak, klasse II, K02, FEL, PE ikke nødvendig, håndverktøy",
    traps:
      "«Kun dekor» undervurderer utbredt klasse II-design. «Forbudt» er motsatt sannhet — dobbelt isolasjon er eksplisitt godkjent. «Kun for høyspenning uten regler» snevrer feil — det finnes detaljerte IEC-krav for lavspenning også.",
    elimination:
      "Kandidaten stryker dekor, forbud og feil spenningsområde. Riktig alternativ er det eneste som klassifiserer dobbelt/forsterket isolasjon som formelt beskyttelsestiltak i FEL/NEK 400.",
  },
  49: {
    lookFor:
      "Kandidaten skal vite at overstrømsvern (automatsikring/smeltesikring) beskytter mot overlast (for høy strøm over tid) og kortslutning (momentan ekstremstrøm) — ikke jordfeil eller overspenning.",
    keywords:
      "overstrømsvern, overlast, kortslutning, MCB, termisk, magnetisk, K02, RCD, jordfeil, automatsikring",
    traps:
      "«Kun jordfeil uten overstrøm» forveksler RCD og automat — jordfeil er differansestrøm, ikke total overstrøm. «Kun overspenning fra lyn» er OV/SPD sitt område. «Kun spenningsfall» er dimensjoneringsproblem, utløser ikke overstrømsvern.",
    elimination:
      "Kandidaten eliminerer jordfeil, lyn og spenningsfall. Overstrøm = for mye strøm totalt. Riktig svar er det eneste som nevner begge overstrømstyper automat håndterer: overlast og kortslutning.",
  },
  50: {
    lookFor:
      "Kandidaten skal lese B16 som IEC 60898-merking: kurve B (magnetisk utløsning ved 3–5 × In) og nominell strøm In = 16 A — ikke effekt, spenning eller kabeltverrsnitt.",
    keywords:
      "B16, kurve B, 16 A, nominell strøm, In, utløsekarakteristikk, IEC 60898, automatsikring, K02, K05, dimensjonering",
    traps:
      "«16 kW» forveksler ampere med effekt (16 A × 230 V ≈ 3,7 kW, men B16 angir ikke kW). «16 V» er spenning. «16 mm kabel alltid» binder feil tall til kabel — koordinering Iz ≥ In avgør kabel, ikke automatmerking alene.",
    elimination:
      "Kandidaten stryker kW, V og mm² — tre ulike størrelser som deler tallet 16. Riktig svar er det eneste som skiller bokstav (kurvekarakteristikk) fra tall (ampere): kurve B, 16 A nominell strøm.",
  },
};
