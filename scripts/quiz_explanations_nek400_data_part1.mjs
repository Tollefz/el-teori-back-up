/** Phase 2 NEK 400 — quiz explanations N01–N20 (QUIZ_DRAFT_NEK400.md v1.0.1) */

export const EXPLANATIONS_PART1 = {
  N01: {
    whyCorrect:
      "I regelverkshierarkiet for norske lavspenningsanlegg ligger NEK 400 direkte under FEL som standard metode for hvordan kravene oppfylles. Forskriften (FEL) sier hva som skal være oppfylt; normen viser den forventede tekniske veien. Montørens valg av kabel, vern og utførelse skjer innenfor denne rammen — internkontroll er bedriftens system for å etterleve regelverket, ikke selve metoden.",
    concept:
      "Regelverkshierarkiet for lavspenning følger typisk denne kjeden: FEL (juridisk krav) → NEK 400 (norm/metode) → montørens prosjekterings- og utførelsesvalg → internkontroll (bedriftens etterlevelsessystem). NEK 400 er ikke lov, men er via FEL § 10 den normale metoden for å vise at installasjonen er forsvarlig. El-tilsynsloven ligger over FEL i lovhierarkiet; CE-merking alene dokumenterer produkt, ikke hele anlegget.",
    practical:
      "En ny montør spør på jobb: «Hva følger vi egentlig — bedriftens sjekkliste eller noe annet?» Den erfarne kollegaen svarer: «FEL er loven, NEK 400 er boka vi dimensjonerer og monterer etter, og internkontroll er hvordan vi dokumenterer at vi faktisk gjorde det.» I praksis betyr det at kabelvalg og verndimensjonering må kunne forsvares med NEK 400 — ikke bare med «slik har vi alltid gjort».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Mange velger internkontroll fordi det høres «offisielt» ut i bedriften, eller CE-merking fordi produkter alltid har det. Internkontroll er bedriftens system — ikke standardmetoden under FEL. CE gjelder produkt, ikke hele installasjonen.",
    wrong: {
      B: "Internkontroll er bedriftens rutiner, skjemaer og opplæring for å etterleve regelverket. Den erstatter ikke NEK 400 som teknisk metode — den skal sikre at NEK og FEL faktisk følges i praksis.",
      C: "El-tilsynsloven er overordnet lov som gir hjemmel for FEL og tilsyn. Den er ikke «laget rett under FEL» som standard metode for teknisk utførelse — det er NEK 400.",
      D: "CE-merking dokumenterer at et produkt oppfyller relevante EU-krav ved salg. Det erstatter ikke NEK 400 som metode for prosjektering, utførelse og verifikasjon av hele anlegget.",
    },
    rule: "FEL = krav. NEK 400 = metode under FEL. Internkontroll = bedriftens etterlevelse — ikke normen.",
    examStrategy: {
      lookFor:
        "Hierarki-oppgave der spørsmålet ber om hva som kommer «directly under FEL» som standard metode. Kandidaten skal skille juridisk forskrift (FEL), teknisk norm (NEK 400), bedriftssystem (internkontroll) og produktdokumentasjon (CE).",
      keywords:
        "«under FEL», «standard metode», «hvordan kravene oppfylles» og «NEK 400» peker mot A. Internkontroll nevnes ofte som distraktor fordi det er viktig i bedriften — men det er ikke normen.",
      traps:
        "Internkontroll frister fordi montøren møter det daglig. CE-merking frister fordi alt utstyr har det. El-tilsynsloven høres «offisielt» ut, men ligger over FEL — ikke som metode under.",
      elimination:
        "Steg 1: Spørsmålet handler om metode under FEL — ikke lov over eller bedriftssystem. Steg 2: Strikk internkontroll (bedrift, ikke norm). Steg 3: Strikk CE (produkt). Steg 4: Strikk el-tilsynsloven (over FEL). Steg 5: NEK 400 er standard metode.",
    },
  },

  N02: {
    whyCorrect:
      "Dimensjonering av kurs til garasje kan aldri baseres på «vi har alltid brukt 2,5 mm² og B16». FEL § 23 krever forsvarlig vern, og NEK 400 kap. 52 med Tillegg 52B viser strømtåligheten Iz for valgt kabel og forlegning. Omgivelsestemperatur, referansemetode og eventuell gruppering avgjør hva kabelen faktisk tåler — og vernet må dimensjoneres etter Ib og Iz, ikke etter vane.",
    concept:
      "Iz er maksimal strøm kabelen tåler etter tabell og forlegning. Ib er belastningens strøm (P/U). In er vernets nominelle strøm. Kravet er Iz ≥ In ≥ Ib. Tabelloppslag i NEK 400 Tillegg 52B avhenger av tverrsnitt, isolasjon, referansemetode (A/B/C/D) og derating. «Alltid 2,5 mm²» ignorerer last, forlegning og vern — og er ikke et regelverksargument.",
    practical:
      "Montøren skal legge kurs til garasje med varmekabler og arbeidslys. Kollegaen foreslår 2,5 mm² og B16 «som alltid». Montøren regner Ib for planlagt last, slår opp Iz for kabel i plastrør i kald garasje (ref. B), og ser at B16 kan være for stort hvis Iz etter derating er lavere — eller for lite hvis lasten er høy. Han dokumenterer valget i kursfortegnelsen med henvisning til tabell.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Alltid 2,5 mm²» og «garasje er kald» er erfaringsargumenter som ofte velges fordi de høres praktiske ut. Eksamen tester at du kan forsvare dimensjonering med tabelloppslag — ikke med kollegaens vane eller at FEL «ikke krever dokumentasjon» på enkle jobber.",
    wrong: {
      B: "At garasje ofte er kaldere enn stue endrer ikke kravet om tabelloppslag. Kaldere omgivelse kan gi høyere Iz, men du må fortsatt dokumentere valget — ikke anta at «kald = alltid OK».",
      C: "FEL krever forsvarlig vern og dokumentasjon også på «enkle» kurser. Garasjekurs er ikke unntatt dimensjoneringskrav — NEK 400 gjelder fullt ut.",
      D: "Bedriftens rutine kan være strengere enn normen, men kan aldri erstatte NEK 400 som grunnlag. En eldre intern rutine «alltid 2,5 mm²» overstyrer ikke tabellkravene.",
    },
    rule: "Aldri «alltid 2,5 mm²». Slå opp Iz i kap. 52 / Tillegg 52B — sjekk Iz ≥ In ≥ Ib.",
    examStrategy: {
      lookFor:
        "Scenario der erfaring («alltid 2,5 mm² og B16») settes opp mot regelverk. Kandidaten skal velge tabellbasert dimensjonering med forlegning og omgivelsestemperatur — ikke vane, unntak eller bedriftsrutine.",
      keywords:
        "«tabelloppslag», «NEK 400», «forlegning», «omgivelsestemperatur» og «Iz» i alternativ A avslører fasit. «Alltid 2,5 mm²» i distraktorene er et rødt flagg.",
      traps:
        "«Garasje er kald» appellerer til praktisk erfaring. «FEL krever ikke dokumentasjon» er feil på alle nivåer. «Bedriftsrutine overstyrer» høres autoritativt ut — men normen gjelder.",
      elimination:
        "Steg 1: Finn ordet «alltid» — det er sjelden riktig i dimensjonering. Steg 2: Strikk kollegaens vane og garasje-unntak. Steg 3: Strikk FEL-unntak og bedriftsrutine. Steg 4: Velg tabelloppslag med Iz.",
    },
  },

  N03: {
    whyCorrect:
      "FEL § 10 slår fast at installasjon etter NEK 400 normalt oppfyller forskriftens krav — NEK er altså den forventede metoden, ikke et frivillig tillegg. Velger du en annen løsning, må du dokumentere at den gir tilsvarende sikkerhet. Dette er kjernen i forholdet mellom FEL og norm: NEK er standardveien; avvik er mulig, men krever bevis — ikke bare muntlig preferanse.",
    concept:
      "FEL § 10 knytter teknisk etterlevelse til NEK 400 som normal metode for lavspenningsinstallasjoner. Formuleringen «normalt oppfyller» betyr at du ikke trenger egen risikovurdering for hver standardløsning i normen — du følger NEK. Avvik (annet vern, annen kabel, annen forlegning) er tillatt dersom tilsvarende sikkerhet dokumenteres skriftlig. § 10 overfører ikke krav til internkontrollforskriften — den peker på NEK.",
    practical:
      "Prosjekterende velger en løsning som avviker fra NEK 400-tabell for kort kurs i industri. Før montøren starter, må avviket være dokumentert med beregning som viser tilsvarende sikkerhet — ellers kan verken montør eller kontrollør forsvare jobben ved tilsyn. Standard jobb uten avvik: følg NEK 400 og du er «inne» via § 10.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Alternativet «NEK er valgfritt» forveksler § 10 med full frihet. Normen er ikke tvangslov, men er den normale metoden — avvik uten dokumentasjon er ikke «tillatt løsning», det er et regelbrudd.",
    wrong: {
      B: "§ 10 tillater ikke «alle løsninger uten dokumentasjon». Avvik fra NEK krever dokumentert tilsvarende sikkerhet — muntlig preferanse eller «vi har gjort det før» holder ikke.",
      C: "§ 10 viser til gjeldende NEK 400 — ikke en fast utgave fra 2010. Normen oppdateres; FEL peker på NEK som metode, ikke én historisk utgave alene.",
      D: "§ 10 overfører ikke FEL-krav til internkontrollforskriften. Internkontroll er bedriftens system; § 10 handler om teknisk metode via NEK 400.",
    },
    rule: "§ 10: NEK 400 = normal metode. Avvik OK — men kun med dokumentert tilsvarende sikkerhet.",
    examStrategy: {
      lookFor:
        "Paragraf-spørsmål om FEL § 10 og NEK 400. Kandidaten skal kjenne «normalt oppfyllelse» vs «valgfritt uten krav». Eksamen tester presis forståelse av avviksregelen.",
      keywords:
        "«normalt oppfyller», «NEK 400», «avvik» og «dokumentert tilsvarende sikkerhet» hører sammen i riktig svar. «Valgfritt uten dokumentasjon» er motsigelse til § 10.",
      traps:
        "«Valgfritt» frister fordi NEK teknisk sett ikke er lov. «Kun 2010-utgave» tester om kandidaten har hørt om eldre versjoner. «Overfører til internkontroll» blander to ulike begreper.",
      elimination:
        "Steg 1: § 10 handler om NEK som metode — finn det i alternativene. Steg 2: Strikk «valgfritt uten dokumentasjon». Steg 3: Strikk fast utgaveår og internkontroll. Steg 4: Velg normal metode + dokumentert avvik.",
    },
  },

  N04: {
    whyCorrect:
      "Internkontroll er bedriftens eget system for å sikre at FEL, NEK 400 og interne rutiner faktisk følges i praksis — gjennom opplæring, sjekklister, avvikshåndtering og dokumentasjon. Det erstatter ikke FEL-kravene: forskriften gjelder uansett om bedriften har papirer eller ikke. Internkontroll kan være strengere enn minimum, men aldri slappere enn det FEL og NEK krever.",
    concept:
      "Internkontroll (internkontrollforskriften) er et arbeidsgiveransvar for systematisk HMS og etterlevelse. I elektrobransjen inkluderer det rutiner for risikovurdering, opplæring, dokumentasjon og oppfølging — men selve tekniske krav kommer fra FEL og NEK 400. Samsvarserklæring til eier etter FEL § 12 er et konkret leveransekrav ved ferdigstillelse — det er ikke det samme som bedriftens internkontrollsystem.",
    practical:
      "Bedriften har fin internkontroll med egne skjemaer for kursfortegnelse og verifikasjon. Likevel kan anlegget fail tilsyn hvis kabeldimensjonering bryter NEK 400 — fordi internkontroll ikke «erstatter» normen, den skal fange opp brudd før leveranse. Montøren må kunne forsvare tekniske valg med NEK, ikke bare med «vi har skjema for det».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Kandidater tror internkontroll «er det samme som» samsvarserklæring, eller at det «gjelder bare høyspenning/industri». Internkontroll er generelt arbeidsgiveransvar — men det endrer ikke hva FEL krever teknisk.",
    wrong: {
      B: "Samsvarserklæring er et konkret dokument til anleggseier ved ferdigstillelse etter FEL § 12. Internkontroll er bedriftens løpende system — de er relatert, men ikke identiske.",
      C: "Internkontroll gjelder alle arbeidsplasser med ansatte, inkludert boliginstallasjon. Det er ikke begrenset til høyspenning — FEL gjelder lavspenning fullt ut.",
      D: "Internkontroll tillater aldri lavere sikkerhet enn FEL — uansett risikovurdering. Du kan ha strengere rutiner, aldri slappere enn forskriften.",
    },
    rule: "Internkontroll = hvordan bedriften etterlever. FEL + NEK = hva som skal oppfylles.",
    examStrategy: {
      lookFor:
        "Definisjonsoppgave som skiller internkontroll (bedriftssystem) fra FEL (juridisk krav) og samsvarserklæring (leveranse). Kandidaten skal vite at internkontroll støtter etterlevelse — ikke erstatter den.",
      keywords:
        "«bedriftens system», «etterleve regelverket», «erstatter ikke FEL» i alternativ A er nøkkelformuleringer. «Samsvarserklæring» og «lavere sikkerhet» i distraktorene avslører feil.",
      traps:
        "Samsvarserklæring forveksles ofte med internkontroll fordi begge handler om dokumentasjon. «Bare høyspenning» og «lavere sikkerhet ved lav risiko» er klassiske feilfortellinger.",
      elimination:
        "Steg 1: Spørsmålet handler om internkontroll vs FEL/NEK. Steg 2: Strikk «samme som samsvarserklæring». Steg 3: Strikk «bare høyspenning» og «lavere sikkerhet». Steg 4: Velg bedriftssystem som ikke erstatter FEL.",
    },
  },

  N05: {
    whyCorrect:
      "NEK 400 er standard metode for å oppfylle FEL — «slik vi alltid gjør på andre jobber» er erfaring, ikke regelverksargument. Byggherre kan godkjenne mye muntlig, men det fritar ikke for krav om forsvarlig installasjon etter normen eller dokumentert tilsvarende sikkerhet ved avvik. Montøren må kunne vise at valg er forankret i NEK 400, ikke bare i bransjevane.",
    concept:
      "Vanlig praksis i bransjen kan være god — men den har ingen juridisk status alene. FEL § 10 peker på NEK 400 som forventet metode; avvik krever skriftlig dokumentasjon av tilsvarende sikkerhet. NEK gjelder både prosjektering og utførelse — det er ikke «bare for ingeniører». FEL krever langt mer enn at anlegget «ser pent ut».",
    practical:
      "Byggherre på enebolig vil spare tid og ber montøren «gjøre som på forrige prosjekt uten papirer». Montøren svarer at kursfortegnelse, dimensjonering og verifikasjon må følge NEK 400 og FEL § 12 — erfaring fra nabohuset erstatter ikke tabelloppslag og målinger. Erfaring informerer valg; normen beviser at valget er forsvarlig.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Vanlig praksis» og «muntlig godkjenning fra eier» er de vanligste distraktorene — de høres realistiske ut i hverdagen, men eksamen tester regelverk, ikke forhandling med byggherre.",
    wrong: {
      B: "Muntlig godkjenning fra eier endrer ikke FEL-krav. Eier kan velge hvem som utfører, men ikke fritak fra forsvarlig installasjon etter normen eller dokumentert avvik.",
      C: "NEK 400 gjelder fullt ut for utførelse — ikke bare prosjektering. Montøren dimensjonerer vern, velger forlegning og verifiserer etter NEK 400-6.",
      D: "FEL krever langt mer enn estetikk — vern, jording, dokumentasjon og verifikasjon er obligatorisk. «Metode er valgfri» motsier § 10.",
    },
    rule: "«Slik vi alltid gjør» ≠ regelverk. NEK 400 er metode — avvik krever dokumentert sikkerhet.",
    examStrategy: {
      lookFor:
        "Scenario der byggherre ber om å droppe normen til fordel for erfaring. Kandidaten skal forsvare NEK 400 som standard metode og avviksregelen — ikke muntlig avtale eller bransjevane.",
      keywords:
        "«standard metode», «dokumentert tilsvarende sikkerhet», «slik vi alltid gjør er ikke nok» i A er eksplisitte fasitmarkører.",
      traps:
        "«Vanlig praksis erstatter normen» er klassisk eksamensfelle #1 i NEK-modulen. «Bare prosjektering» og «ser pent ut» er absurde, men frister kandidater som er usikre.",
      elimination:
        "Steg 1: Finn «vanlig praksis» eller «muntlig godkjenning» — begge er feil. Steg 2: Strikk B og C. Steg 3: Strikk «ser pent ut». Steg 4: Velg NEK som metode med avviksregel.",
    },
  },

  N06: {
    whyCorrect:
      "Når prosjekterende velger kabeldimensjon som avviker fra NEK 400-tabell, krever FEL § 10 dokumentasjon som viser tilsvarende sikkerhet som ved standard NEK-metode. Det betyr beregninger, vurderinger og skriftlig begrunnelse — ikke muntlig OK fra byggherre eller at løsningen er billigere. Avvik er mulig i norsk regelverk, men bevisbyrden ligger hos den som avviker.",
    concept:
      "§ 10-avvik dekker situasjoner der standard tabell-løsning ikke passer — for eksempel kort kurs, spesiell forlegning eller industriell last. «Tilsvarende sikkerhet» betyr at risiko for brann, elektrisk sjokk og feilfunksjon ikke er høyere enn ved NEK-metode. Pris, erfaring og muntlig godkjenning er ikke dokumentasjon. FEL gir ikke «fritt valg uten papirer».",
    practical:
      "Prosjekterende velger 4 mm² der tabellen antyder 6 mm² fordi kursen er kort og derating minimal. Han legger ved beregning av Iz, spenningfall og verntid — og arkiverer dette i prosjektmappen. Montøren monterer etter den dokumenterte avviks-løsningen. Uten papirer ville tilsyn avvist dimensjoneringen.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Muntlig godkjenning» og «billigere løsning» appellerer til prosjektøkonomi og kundeservice — men § 10 handler om sikkerhet, ikke pris. «Fritt valg uten dokumentasjon» er direkte feil.",
    wrong: {
      B: "Muntlig godkjenning fra byggherre dokumenterer ikke tilsvarende sikkerhet. § 10 krever skriftlig, faglig begrunnelse — ikke avtale om å spare penger.",
      C: "§ 10 gir ikke fritt valg uten dokumentasjon. Avvik er mulig, men da med bevis — standard NEK-metode krever ingen egen risikovurdering.",
      D: "At avviket er billigere er irrelevant for § 10. Sikkerhetsnivået skal være tilsvarende — økonomi er ikke dokumentasjon.",
    },
    rule: "Avvik fra NEK? § 10 krever skriftlig bevis på tilsvarende sikkerhet — ikke muntlig OK.",
    examStrategy: {
      lookFor:
        "Spørsmål om hva § 10 krever ved avvik fra NEK-tabell. Kandidaten skal velge «dokumentert tilsvarende sikkerhet» fremfor muntlig godkjenning, fritt valg eller pris.",
      keywords:
        "«dokumentasjon», «tilsvarende sikkerhet», «NEK-metoden» i alternativ A. «Muntlig», «fritt valg», «billigere» i distraktorene.",
      traps:
        "Muntlig godkjenning er mest realistisk distraktor. «Ingenting — fritt valg» tester om kandidaten har lest § 10. Prisargumentet fanger prosjektorienterte kandidater.",
      elimination:
        "Steg 1: Avvik = dokumentasjon — eliminer «fritt valg» og «muntlig». Steg 2: Strikk pris. Steg 3: Velg dokumentert tilsvarende sikkerhet.",
    },
  },

  N07: {
    whyCorrect:
      "Krav til våtrom — badekar, dusj og soner — finnes i NEK 400-7-701 i 2022-strukturen. Dette er delstandard for spesielle rom med økt risiko for elektrisk sjokk. NEK 400-7-722 gjelder elbillading, ikke våtrom — en vanlig forveksling etter omnummerering i 2022-utgaven.",
    concept:
      "NEK 400:2022 er delt i hoveddeler: del 4 (sikkerhet), del 5 (utstyr og forlegning), del 6 (verifikasjon), del 7 (spesielle installasjoner). Del 7 har underdeler: 7-701 = våtrom/bad, 7-722 = elbillading, 7-712 = solceller osv. Kap. 43 i hoveddelen handler om overstrømsvern — ikke våtromsoner. NEK 400-6 = verifikasjon.",
    practical:
      "Montøren skal montere downlight i dusjsonen og slår opp NEK 400-7-701 for soner, IP-krav og tillatt utstyr i sone 1 og 2. Finner han feil delstandard (7-722), får han krav for ladeboks — helt feil kontekst. Riktig delstandard sparer feil produktvalg og avslag ved kontroll.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** 7-722 = elbillading i 2022-struktur, men eldre utgaver brukte andre nummer. På ELE3030 med 2022: 701 = bad, 722 = elbil. Kap. 43 frister fordi «vern» føles relevant — men våtrom er del 7.",
    wrong: {
      B: "NEK 400-7-722 gjelder lading av elbil — ikke våtrom. I 2022-utgaven er dette en av de vanligste kapittelforvekslingene på eksamen.",
      C: "Kap. 43 dekker overstrømsvern og beskyttelse mot overlast — ikke våtromsoner, IP i dusj eller equipotential bonding i bad.",
      D: "NEK 400-6 dekker verifikasjon og prøving — viktig ved ferdigstillelse av bad, men ikke der krav til våtromsoner står.",
    },
    rule: "701 = våtrom/bad. 722 = elbillading (2022). Ikke forveksl — sjekk del 7-nummer.",
    examStrategy: {
      lookFor:
        "Navigasjonsoppgave i NEK 400:2022-struktur. Kandidaten skal plassere våtrom i del 7-701 og skille fra 7-722 (elbil) og kap. 43 (vern).",
      keywords:
        "«våtrom», «badekar og dusj» → 7-701. «722» og «kap. 43» i distraktorene er feil sted. «400-6» = verifikasjon, ikke romkrav.",
      traps:
        "7-722 frister sterkt — mange har hørt «722» knyttet til våtrom fra eldre materiell. Kap. 43 frister fordi alt «elektrisk» kan føles der.",
      elimination:
        "Steg 1: Våtrom = del 7, ikke hoveddel kap. 43. Steg 2: Strikk 722 (elbil i 2022). Steg 3: Strikk 400-6. Steg 4: Velg 7-701.",
    },
  },

  N08: {
    whyCorrect:
      "Strømtålighet Iz for kabel slår du normalt opp i NEK 400 kap. 52 sammen med Tillegg 52B — der finnes tabeller for ulike tverrsnitt, isolasjonstyper og referansemetoder. Kap. 43 handler om vern, kap. 41 om beskyttelse mot elektrisk sjokk, og 7-701 om våtrom — ingen av disse erstatter tabelloppslag for Iz.",
    concept:
      "Kap. 52 i NEK 400-5 dekker valg og dimensjonering av ledningssystemer. Tillegg 52B inneholder strømtålighetstabeller (Iz) for kobberkabler med ulike forlegningsmetoder (A, B, C, D osv.). Prosessen er: velg referansemetode → slå opp grunn-Iz → derate ved behov → bruk i Iz ≥ In ≥ Ib. Kap. 43 = overstrømsvern; kap. 41 = RCD og beskyttelsestiltak.",
    practical:
      "Montøren dimensjonerer kurs med 3G2,5 mm² i plastrør i vegg. Han åpner Tillegg 52B, finner referansemetode B, leser Iz ≈ 21 A for 2,5 mm² — og velger vern med In ≤ Iz og In ≥ Ib. Slår han feil sted (kap. 43), finner han vernregler — ikke kabelens strømtålighet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Alt om kabel i kap. 43» — mange forveksler vern (43) med kabeldimensjonering (52). Eksamen tester kapittelnavigasjon; 52/52B er fasit for Iz-tabell.",
    wrong: {
      B: "Kap. 43 dekker overstrømsvern og koordinering — ikke strømtålighetstabeller for kabler. Vern dimensjoneres etter Ib og Iz, men Iz finnes i kap. 52.",
      C: "Kap. 41 dekker beskyttelse mot elektrisk sjokk (RCD, SELV osv.) — ikke kabelens termiske strømtålighet.",
      D: "NEK 400-7-701 er våtrom — irrelevant for generelt Iz-oppslag med mindre spesielle forhold i bad soner inngår.",
    },
    rule: "Iz-tabell? Kap. 52 og Tillegg 52B. Kap. 43 = vern — ikke kabelstrøm.",
    examStrategy: {
      lookFor:
        "Kapittelnavigasjon: hvor finner du Iz? Kandidaten skal kjenne 52/52B for kabel og skille fra 43 (vern), 41 (sjokk) og 7-701 (våtrom).",
      keywords:
        "«strømtålighet Iz», «kap. 52», «Tillegg 52B» i A. «Kap. 43» er den klassiske feilen i distraktor B.",
      traps:
        "Kap. 43 er #1 distraktor — «vern og kabel henger sammen» i montørens hode, men tabellen står et annet sted.",
      elimination:
        "Steg 1: Iz = kabel = kap. 52. Steg 2: Strikk 43 (vern). Steg 3: Strikk 41 og 7-701. Steg 4: Velg 52 / Tillegg 52B.",
    },
  },

  N09: {
    whyCorrect:
      "Jording og beskyttelsesledere (PE) er regulert i NEK 400 kap. 54, som inngår i NEK 400-5 (utstyr og forlegning). Her finnes krav til jordleder, equipotential bonding, jordingsarrangement og dimensjonering av PE. Kap. 52 handler om ledningssystemer generelt og Iz-tabeller — kap. 41 om sjokkvern, og 400-6 om verifikasjon.",
    concept:
      "Kap. 54 dekker jordingsanlegg og beskyttelsesledere: valg av jordingsform (TN, TT, IT), PEN/PE/N-ledere, jordingsmotstand og tilkobling av utstyr. PE skal føre feilstrøm ved jordfeil og holde berørbare deler på samme potensial. Dette er grunnlaget for jordfeilvern (RCD) i kap. 41. Verifikasjon av PE-kontinuitet skjer ved ferdigstillelse (NEK 400-6).",
    practical:
      "Montøren terminerer jordleder i stikkontakt og måler PE-kontinuitet med lavohm-meter før overlevering. Reglene for minimum tverrsnitt og terminering finner han i kap. 54 — ikke i Iz-tabellen i 52B. Manglende eller for tynn PE gir avslag ved kontroll selv om faseleder er riktig dimensjonert.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Kap. 52 frister fordi «ledere» ligger der — men PE/jording har eget kapittel (54). Kap. 41 handler om RCD, ikke jordlederens dimensjonering.",
    wrong: {
      B: "Kap. 52 dekker ledningssystemer og Iz-tabeller — PE er der, men jordingskrav og jordingsanlegg er systematisk behandlet i kap. 54.",
      C: "Kap. 41 dekker beskyttelse mot elektrisk sjokk via RCD og andre tiltak — ikke hovedreglene for jordingsanlegg og PE-dimensjonering.",
      D: "NEK 400-6 dekker verifikasjon — du tester PE-kontinuitet der, men kravene til jording står i kap. 54.",
    },
    rule: "Jording og PE → kap. 54. Iz-tabell → kap. 52. Sjokkvern (RCD) → kap. 41.",
    examStrategy: {
      lookFor:
        "Kapitteloppgave om jording/PE. Kandidaten skal plassere kap. 54 og skille fra 52 (Iz), 41 (RCD) og 400-6 (test).",
      keywords:
        "«jording», «beskyttelsesledere», «PE», «kap. 54» i A. «Kap. 52» er nærmest, men feil for jordingsanlegg som tema.",
      traps:
        "Kap. 52 frister fordi alt om «ledere» føles der. 400-6 frister fordi montøren tester PE — men kravene står i 54.",
      elimination:
        "Steg 1: PE/jording = 54. Steg 2: Strikk 52 (Iz-tabell). Steg 3: Strikk 41 (RCD). Steg 4: Strikk 400-6 (test, ikke krav). Steg 5: Velg kap. 54.",
    },
  },

  N10: {
    whyCorrect:
      "Utendørs stikk på terrasse krever mer enn riktig kabeltverrsnitt fra kap. 52. NEK 400-5 kap. 512 og 522 regulerer ytre påvirkninger — IP-grad, fukt, UV, mekanisk belastning — for utstyr og ledningssystemer. I tillegg kreves jordfeilvern etter kap. 41 og FEL § 21 for stikkontakter. Kabel alene dekker ikke det fulle kravbildet.",
    concept:
      "Kap. 512 (utstyr) og 522 (ledningssystemer) i NEK 400-5 klassifiserer ytre påvirkninger og krever egnet IP, materiale og forlegning for omgivelsen. Utendørs terrasse = fukt, regn, frost, ofte RCD 30 mA. Kap. 41 spesifiserer når jordfeilvern kreves. Kap. 52 gir Iz — men IP og miljø er parallellt krav, ikke valgfritt «extra».",
    practical:
      "Montøren velger stikk med minst IP44 for terrasse, kabel merket for utendørs bruk, og monterer bak RCD 30 mA i tavle. Han har allerede funnet 2,5 mm² med Iz ≥ In — men legger til IP-sjekk og RCD før han borer. Uten dette risikerer han korrosion, fuktinntrengning og manglende sjokkvern.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Kun større tverrsnitt» og «IP er valgfritt utendørs» — kandidater som nettopp har lært Iz fokuserer bare på kap. 52. Terrasse krever IP + RCD; kap. 43 dekker ikke ytre påvirkning.",
    wrong: {
      B: "Større tverrsnitt løser overoppheting — ikke fukt, regn eller manglende jordfeilvern. IP er obligatorisk der ytre påvirkning krever det — ikke valgfritt utendørs.",
      C: "Kap. 43 handler om overstrømsvern — ikke IP-grad, UV-bestandighet eller valg av utendørs stikk.",
      D: "Terrasse er ikke unntatt FEL — private anlegg omfattes fullt ut, inkludert utendørs stikk og RCD-krav.",
    },
    rule: "Utendørs: Iz fra kap. 52 + IP fra 512/522 + RCD fra kap. 41. Kabel alene er ikke nok.",
    examStrategy: {
      lookFor:
        "Scenario der montøren har Iz, men mangler miljøkrav. Kandidaten skal identifisere IP (512/522) og RCD (kap. 41) som det som mangler — ikke større kabel eller kap. 43.",
      keywords:
        "«IP», «fukt», «UV», «512/522», «jordfeilvern», «kap. 41» i A. «Kun tverrsnitt» og «IP valgfritt» avslører feil.",
      traps:
        "Større tverrsnitt frister etter Iz-oppgaver. Kap. 43 frister for «vern». «Privat unntatt FEL» er absurd, men velges av usikre kandidater.",
      elimination:
        "Steg 1: Spørsmålet sier Iz er funnet — hva mangler? Steg 2: Strikk «kun tverrsnitt». Steg 3: Strikk kap. 43 og FEL-unntak. Steg 4: Velg IP + RCD.",
    },
  },

  N11: {
    whyCorrect:
      "NEK 400-6 dekker verifikasjon og prøving av elektriske installasjoner — altså hva som skal kontrolleres og måles ved ferdigstillelse og etter endringer. Dette kobles direkte til FEL § 12, som krever kontroll før anlegget tas i bruk. 400-6 er ikke våtrom, solceller eller nettform — det er «testboka» for installatøren.",
    concept:
      "NEK 400-6 (2022) erstatter eldre betegnelser som «NEK 400-61». Den spesifiserer visuell inspeksjon, målinger (isolasjon, jordingsmotstand, RCD, loop impedance der relevant) og dokumentasjon av resultater. Verifikasjon ved ferdigstillelse er installatørens plikt etter FEL § 12 — periodisk elkontroll (NEK 405) er noe annet. Del 7-701 = våtrom; 7-712 = solceller.",
    practical:
      "Et nytt anlegg er ferdig koblet. Montøren følger NEK 400-6: visuell sjekk, isolasjonsmåling, PE-kontinuitet, RCD-test, og fyller ut målerapport som legges ved samsvarserklæringen. Uten 400-6 som referanse vet han ikke hvilke målinger som kreves — «det ser bra ut» er ikke verifikasjon.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** 400-6 forveksles med våtrom (7-701) eller solceller fordi «6» og «7-xx» ligger tett i strukturen. Husk: 400-6 = verifikasjon for hele installasjonen.",
    wrong: {
      B: "Våtrom og dusjsoner finnes i NEK 400-7-701 — ikke i del 6 som handler om prøving og måling.",
      C: "Solcelleanlegg har egen delstandard (7-712) — 400-6 er generell verifikasjon, ikke solcelle-spesifikk prosjektering.",
      D: "Valg av nettform og jordingssystem er kap. 54 og systemprosjektering — ikke verifikasjonsdelen 400-6.",
    },
    rule: "NEK 400-6 = verifikasjon og prøving. Kobles til FEL § 12 ved ferdigstillelse.",
    examStrategy: {
      lookFor:
        "Hva dekker NEK 400-6? Ren navigasjon — skille verifikasjon (del 6) fra våtrom (7-701), sol (7-712) og jording (kap. 54).",
      keywords:
        "«verifikasjon», «prøving», «400-6» i A. «Våtrom», «solcelle», «nettform» i distraktorene peker feil sted.",
      traps:
        "7-701 frister fordi «bad» er kjent. Solceller er aktuelt tema, men feil del. «400-61» er utdatert — 400-6 er 2022-betegnelsen.",
      elimination:
        "Steg 1: 400-6 = sjekk «verifikasjon» i spørsmålet. Steg 2: Strikk våtrom og sol. Steg 3: Strikk nettform. Steg 4: Velg verifikasjon og prøving.",
    },
  },

  N12: {
    whyCorrect:
      "Lading av elbil i carport reguleres av NEK 400-7-722 — ikke 7-701. Del 7-701 gjelder våtrom (bad og dusj). I NEK 400:2022 ble elbillading omnummerert til 722, som erstatter eldre forveksling der våtrom hadde andre nummer. Montøren må slå opp riktig delstandard for ladeboks, kabel, RCD og beskyttelse.",
    concept:
      "NEK 400 del 7 dekker spesielle installasjoner med egne krav utover hovednormen. 7-701: våtromsoner, IP, bonding. 7-722: elbillading — mode, kabeldimensjon, RCD-type, overspenningsvern og kommunikasjon. Produktmanual alene dekker ikke hele installasjonen; normen + FEL gjelder. Carport er ikke unntatt NEK 400.",
    practical:
      "Montøren skal sette opp 11 kW ladeboks i carport. Han åpner NEK 400-7-722 for krav til dedikert kurs, RCD (typisk Type A eller B avhengig av lader), kabeldimensjon og markering. Slår han opp 7-701, finner han dusjsoner — helt feil produkt- og vernvalg.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** 701 vs 722 — eldre lærebøker og muntlig overlevering sier ofte feil nummer. På ELE3030 med 2022: 701 = bad, 722 = elbil. «7-701 dekker begge» er aktivt feil.",
    wrong: {
      B: "Elbillading krever norm — NEK 400-7-722 og FEL. Produktmanual er supplement, ikke erstatning for installasjonskrav.",
      C: "7-701 dekker våtrom — ikke elbillading. Bad og ladeboks har helt ulike risikoprofiler og krav.",
      D: "Carport er en del av installasjonen og omfattes fullt av NEK 400 — ingen generelt unntak for «utendørs carport».",
    },
    rule: "Elbillading → 7-722. Våtrom → 7-701. Ikke bytt om i 2022-strukturen.",
    examStrategy: {
      lookFor:
        "Scenario: feil delstandard for elbillading. Kandidaten skal korrigere 7-701 → 7-722 og avvise «kun manual» og «carport unntatt».",
      keywords:
        "«ladeboks», «elbil», «7-722» i A. «7-701» i spørsmålet er feilen montøren gjorde — fasit peker på 722.",
      traps:
        "7-701 i oppgaveteksten frister til å velge C («dekker begge»). «Kun produktmanual» appellerer til plug-and-play-ladere.",
      elimination:
        "Steg 1: Elbil = 722, ikke 701. Steg 2: Strikk «kun manual». Steg 3: Strikk «701 dekker begge». Steg 4: Strikk carport-unntak. Steg 5: Velg 7-722.",
    },
  },

  N13: {
    whyCorrect:
      "FEL § 12 krever at elektriske anlegg kontrolleres og prøves før de tas i bruk — og at det utstedes samsvarserklæring med dokumentasjon. Dette er det juridiske grunnlaget for verifikasjon ved ferdigstillelse og endring. § 9 handler om ansvar (hvem), § 10 om NEK som metode, og § 27 om spenningsfall — ikke selve kontrollplikten.",
    concept:
      "§ 12 stiller krav til kontroll, prøving og erklæring ved nytt anlegg og ved endringer. NEK 400-6 supplerer med teknisk innhold for hva som skal testes. Samsvarserklæringen attesterer at anlegget er kontrollert i henhold til regelverket. § 9 definerer hvem som har ansvar for etterlevelse og vedlikehold — eier, prosjekterende, utførende — men ikke detaljene i kontrollplikten.",
    practical:
      "Nytt boliganlegg er ferdig. Den utførende firmaet må gjennomføre målinger etter NEK 400-6 og utstede samsvarserklæring før eier tar anlegget i bruk. Uten § 12-oppfyllelse er anlegget juridisk ikke klart — uansett at «strømmen går».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** § 9 og § 12 forveksles konstant — § 9 = ansvar, § 12 = kontroll/prøving. § 10 frister fordi NEK nevnes ofte sammen med verifikasjon.",
    wrong: {
      B: "§ 9 handler om ansvar — hvem forskriften retter seg mot og hvem som skal sørge for etterlevelse. Verifikasjonskravet står i § 12.",
      C: "§ 10 knytter NEK 400 som metode — den sier ikke at kontroll skal utføres før bruk; det er § 12.",
      D: "§ 27 regulerer spenningsfall i forbrukerens anlegg — ikke kontroll og prøving ved ferdigstillelse.",
    },
    rule: "§ 9 = ansvar (hvem). § 12 = kontroll og prøving (hva må gjøres). Ikke bytt.",
    examStrategy: {
      lookFor:
        "FEL-paragrafoppgave: hvilken paragraf krever kontroll før bruk? Skille § 12 (kontroll) fra § 9 (ansvar), § 10 (NEK-metode), § 27 (spenningsfall).",
      keywords:
        "«kontroll og prøving», «før nytt anlegg tas i bruk» → § 12. «Ansvar» peker feil mot § 9.",
      traps:
        "§ 9 er #1 distraktor — «ansvar for kontroll» høres riktig ut, men paragrafen definerer roller, ikke kontrollinnholdet.",
      elimination:
        "Steg 1: «Kontroll før bruk» = § 12. Steg 2: Strikk § 9 (ansvar). Steg 3: Strikk § 10 og § 27. Steg 4: Velg § 12.",
    },
  },

  N14: {
    whyCorrect:
      "FEL § 9 handler primært om ansvar — hvem forskriften retter seg mot, og hvem som skal sørge for at kravene etterleves og at anlegget vedlikeholdes forsvarlig. Det definerer roller for eier, bruker, prosjekterende og utførende. Verifikasjon, isolasjonsmåling og spenningsfall har egne paragrafer (§ 12, § 27 osv.).",
    concept:
      "§ 9 er «ansvarsparagraffen» i FEL: eier har hovedansvar for anlegget, utførende har ansvar for arbeid utført etter regelverket, prosjekterende for prosjekteringsgrunnlag. Den sier ikke hvilke målinger som skal gjøres — det kommer i § 12 med NEK 400-6. Dispensasjon fra NEK 400 følger § 10-regler, ikke § 9.",
    practical:
      "Ved tvist etter brann i el-anlegg spør tilsyn «hvem hadde ansvar for vedlikehold?» — det er § 9-spørsmål. Montøren som utførte arbeid har ansvar for at jobben var forskriftsmessig; eier har ansvar for anlegget over tid. Målekrav ved ferdigstillelse finnes i § 12 — ikke § 9.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** § 9 vs § 12 — kandidater velger § 12 når spørsmålet handler om ansvar, eller § 9 når det handler om kontroll. Les nøyaktig: «ansvar» = § 9, «kontroll/prøving» = § 12.",
    wrong: {
      B: "Krav til isolasjonsmåling ved ferdigstillelse følger § 12 og NEK 400-6 — ikke § 9 som handler om hvem som har ansvar.",
      C: "Spenningsfall er regulert i FEL § 27 med NEK 400-beregning — det er et teknisk krav, ikke ansvarsfordeling.",
      D: "Dispensasjon fra NEK 400 følger § 10 (avvik med dokumentert sikkerhet) — § 9 definerer ikke dispensasjonsprosedyre.",
    },
    rule: "§ 9 = hvem har ansvar. § 12 = kontroll. § 27 = spenningsfall. Les paragrafen spørsmålet peker på.",
    examStrategy: {
      lookFor:
        "Hva handler § 9 om? Kandidaten skal identifisere ansvar/roller og skille fra § 12 (kontroll), § 27 (spenningsfall) og § 10 (NEK/avvik).",
      keywords:
        "«ansvar», «eier, prosjekterende, utførende» i A. «Isolasjonsmåling» og «spenningsfall» peker til andre paragrafer.",
      traps:
        "§ 12 frister fordi verifikasjon er «viktigere» i montørens hverdag. § 27 frister ved dimensjoneringsoppgaver.",
      elimination:
        "Steg 1: Spørsmålet sier «primært om» — finn hovedtema. Steg 2: «Ansvar» → § 9. Steg 3: Strikk måling (§ 12), spenningsfall (§ 27), dispensasjon (§ 10). Steg 4: Velg ansvar.",
    },
  },

  N15: {
    whyCorrect:
      "I NEK 400-tekst betyr «bør» en anbefaling — god praksis som avviker fra, men avvik er mulig med faglig begrunnelse. «Skal» er obligatorisk minimum i normen og det eksamen primært tester. Kandidaten må skille presist: oppfyller du alle «skal»-krav, er du minimum innenfor; «bør» er ofte ekstra sikkerhet eller best practice.",
    concept:
      "NEK 400 bruker normativ språk etter NS-EN praksis: «skal» = krav (obligatorisk for samsvar med normen), «bør» = anbefaling (sterkt ønsket, avvik mulig), «kan» = tillatt alternativ. I FEL er «skal» juridisk bindende. På ELE3030: når oppgaven spør hva som er obligatorisk, leter du etter «skal» — ikke «bør».",
    practical:
      "Normen sier du «bør» merke kurser tydeligere enn minimum — montøren gjør det fordi det er god praksis, selv om «skal»-kravet er enklere. Ved tvil i prosjektering velger montøren alltid «skal»-nivået for å være sikker på samsvar. Eksaminator tester om du kjenner skillet — ikke om du kjenner hver «bør»-setning utenat.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Bør» tolkes som juridisk plikt — kandidater tror anbefaling er lov. Motsatt: noen tror «bør» betyr forbudt. Riktig: anbefaling med mulig begrunnet avvik.",
    wrong: {
      B: "«Bør» i NEK er ikke det samme som «skal» i FEL. Normens «skal» er obligatorisk for normen; FELs «skal» er juridisk — «bør» er svakere enn begge.",
      C: "«Bør» er ikke forbudt praksis — det er anbefalt praksis. Forbudt ville vært formulert som «skal ikke» eller « må ikke».",
      D: "«Bør» og «skal» gjelder i hele NEK 400 for lavspenning — ikke bare høyspenning.",
    },
    rule: "NEK: «skal» = krav. «bør» = anbefaling. Eksamen tester minimum — følg «skal».",
    examStrategy: {
      lookFor:
        "Språkoppgave om normativt språk i NEK 400. Kandidaten skal definere «bør» og skille fra «skal» (obligatorisk) og FEL (juridisk).",
      keywords:
        "«bør», «anbefaling», «skal» som kontrast i A. «Juridisk plikt» og «forbudt» i distraktorene er feiltolkninger.",
      traps:
        "«Samme som FEL» frister fordi alt «høres bindende» ut. «Forbudt» er motsatt feil. «Kun høyspenning» er irrelevant avgrensning.",
      elimination:
        "Steg 1: Definer «bør» = anbefaling. Steg 2: Strikk «juridisk plikt» og «forbudt». Steg 3: Strikk «kun høyspenning». Steg 4: Velg anbefaling med mulig avvik.",
    },
  },

  N16: {
    whyCorrect:
      "Før overlevering av nytt bad krever FEL § 12 kontroll og prøving — isolasjon, PE-kontinuitet, RCD-funksjon og annet etter NEK 400-6. Det skal utstedes samsvarserklæring og oppdateres dokumentasjon (kursfortegnelse, risiko vurdert). At RCD har testknapp og «ser bra ut» er ingen erstatning for målinger og formell erklæring.",
    concept:
      "Verifikasjon ved ferdigstillelse er en plikt, ikke valgfri kvalitetssjekk. NEK 400-6 spesifiserer testmetoder og akseptkriterier. Samsvarserklæring attesterer at anlegget er kontrollert — den går til eier. Internkontrollskjema i bedriften er supplement for arbeidsgiver, men erstatter ikke § 12-leveransen til eier.",
    practical:
      "Montøren fullfører bad med nye kurser, RCD og downlights. Han måler isolasjon mellom fase og jord, sjekker PE kontinuitet til alle punkter, trykker RCD-testknapp og dokumenterer utløsningstid. Deretter fyller han samsvarserklæring og oppdaterer kursfortegnelse i sikringsskapet — før kunden tar badet i bruk.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «RCD har testknapp — da er vi ferdige» er klassisk. Testknapp er ikke full verifikasjon. «Internkontrollskjema erstatter erklæring» forveksler bedrift og eier.",
    wrong: {
      B: "Muntlig bekreftelse til kunde oppfyller ikke FEL § 12. Skriftlig samsvarserklæring og måleresultater kreves.",
      C: "Nytt utstyr og nye kurser krever verifikasjon — «nytt trenger ikke kontroll» er direkte feil.",
      D: "Internkontrollskjema dokumenterer bedriftens prosess internt — eier skal ha samsvarserklæring og relevant dokumentasjon etter § 12.",
    },
    rule: "Ferdig bad? § 12: måle, dokumentere, samsvarserklæring. «Ser bra ut» + testknapp er ikke nok.",
    examStrategy: {
      lookFor:
        "Scenario: montøren vil avslutte uten måling. Kandidaten skal velge § 12-krav (måling, dokumentasjon, samsvarserklæring) — ikke muntlig OK eller kun internkontroll.",
      keywords:
        "«måling», «isolasjon», «PE-kontinuitet», «RCD-funksjon», «samsvarserklæring», «§ 12» i A.",
      traps:
        "RCD testknapp frister — den er én test, ikke full pakke. Internkontroll vs samsvarserklæring forveksles ofte.",
      elimination:
        "Steg 1: «Ser bra ut» = feil — finn måling. Steg 2: Strikk muntlig og «trenger ikke verifikasjon». Steg 3: Strikk kun internkontroll. Steg 4: Velg § 12-pakken.",
    },
  },

  N17: {
    whyCorrect:
      "Verifikasjon ved ferdigstillelse følger FEL § 12 og NEK 400-6 — utføres av installatør ved nytt anlegg eller endring, med samsvarserklæring. Periodisk elkontroll følger NEK 405 og er eiers ansvar over tid for eksisterende anlegg. Det er ulikt tidspunkt, formål, ansvarlig part og dokumentasjon — ikke samme kontroll to ganger.",
    concept:
      "Ferdigstillelse/endring: installatør verifiserer at nytt arbeid oppfyller regelverket (§ 12 + 400-6). Periodisk kontroll: eier (eller engasjert kontrollør) vurderer om eksisterende anlegg fortsatt er forsvarlig (NEK 405) — typisk ved eierskapsskifte, leie, eller jevnlig i næring. NEK 405 erstatter ikke samsvarserklæring; den kommer senere i anleggets livsløp.",
    practical:
      "Montøren leverer nytt anlegg med samsvarserklæring og målerapport (§ 12). Ti år senere selger eier huset — kjøper ber om elkontroll etter NEK 405. Det er eiers løpende ansvar, ikke installatørens opprinnelige leveranse. To ulike dokumenter, to ulike tidspunkter.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Elkontroll erstatter samsvarserklæring» — mange tror periodisk kontroll «tar over». Verifikasjon ved ferdigstillelse kan ikke hoppes over fordi «bolig får elkontroll ved salg senere».",
    wrong: {
      B: "Det er ikke samme dokument eller frekvens — samsvarserklæring ved ferdigstillelse vs elkontrollrapport periodisk.",
      C: "Elkontroll erstatter ikke samsvarserklæring — den supplerer over anleggets levetid. Begge kan være nødvendige, men til ulike tidspunkter.",
      D: "Verifikasjon gjelder alle anlegg inkludert bolig — ikke «kun industri».",
    },
    rule: "Ferdigstillelse: § 12 + NEK 400-6. Periodisk: NEK 405 (eier). Ikke bytt om.",
    examStrategy: {
      lookFor:
        "Skill mellom ferdigstillelse og periodisk kontroll. Kandidaten skal pare § 12/400-6 med installatør og NEK 405 med eier over tid.",
      keywords:
        "«ferdigstillelse», «§ 12», «400-6» vs «periodisk», «NEK 405», «eiers ansvar» i A.",
      traps:
        "«Samme dokument» og «elkontroll erstatter erklæring» er vanlige feil. «Kun industri» avviser bolig unødvendig.",
      elimination:
        "Steg 1: To tidspunkter — nytt vs eksisterende. Steg 2: Strikk «samme dokument». Steg 3: Strikk «erstatter». Steg 4: Velg § 12/400-6 vs NEK 405.",
    },
  },

  N18: {
    whyCorrect:
      "FEL § 12 krever kontroll ved endring av anlegg — også når montøren bare bytter én stikkontakt på eksisterende kurs. Det finnes ikke noe generelt unntak for «små jobber» basert på varighet eller omfang. Omfanget av kontroll kan tilpasses etter NEK 400-6, men plikten til å kontrollere og dokumentere finnes.",
    concept:
      "§ 12 gjelder både nytt anlegg og endringer. «Liten jobb» er et praktisk argument montører bruker, men ikke et FEL-unntak. Minimum kan være visuell inspeksjon, kontroll av berørt del, PE og RCD der relevant — men noe skal gjøres og dokumenteres. Unntak finnes for spesifikke situasoner i regelverket — ikke generelt for «under én time».",
    practical:
      "Montøren bytter defekt stikk i stue — 15 minutters jobb. Han inspiserer terminering, sjekker at jord er koblet, tester RCD-kurs med testknapp og noterer i service rapport / oppdaterer dokumentasjon hos eier. Han sier ikke «for liten jobb — ingen papirer» — fordi § 12 gjelder.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Små jobber unntatt» er kanskje den vanligste feilen i praksis og på eksamen. Tid, pris og enkelthet endrer ikke § 12.",
    wrong: {
      B: "Det finnes ikke FEL-unntak for endringer under én time. Varighet er irrelevant for kontrollplikten.",
      C: "§ 12 omfatter også endringer — ikke bare nye anlegg. «Kun nye anlegg» er direkte feil.",
      D: "Kontroll er ikke betinget av at kunden betaler ekstra — det er lovpålagt ved endring, uavhengig av prising.",
    },
    rule: "§ 12 gjelder ved endring — ingen «liten jobb»-unntak. Kontroller og dokumenter.",
    examStrategy: {
      lookFor:
        "Scenario: «liten jobb» — stikk byttes. Kandidaten skal avvise tids-/omfangsunntak og velge § 12-kontroll ved endring.",
      keywords:
        "«§ 12», «endring», «ingen generelt unntak», «små jobber» som avkreftelse i A.",
      traps:
        "«Under én time» og «kun nye anlegg» er empatiske distraktorer. «Kunden betaler ekstra» kommersialiserer en lovplikt.",
      elimination:
        "Steg 1: Endring = § 12. Steg 2: Strikk tidsunntak. Steg 3: Strikk «kun nye». Steg 4: Strikk betalingsbetingelse. Steg 5: Velg ja med § 12.",
    },
  },

  N19: {
    whyCorrect:
      "Oppvaskmaskin 2300 W ved 230 V gir Ib = P/U = 2300/230 = 10 A. B10 har In = 10 A, som oppfyller In ≥ Ib for vern mot overlast. Dimensjoneringen er altså OK for forholdet mellom last og vern — men Iz for kabelen må fortsatt kontrolleres separat (Iz ≥ In). Oppgaven tester Ib/In, ikke hele kjeden.",
    concept:
      "Ib er belastningens strøm under normal drift. In er vernets nominelle strøm. For vern mot overlast kreves Ib ≤ In. Iz er kabelens strømtålighet etter tabell — krav: Iz ≥ In ≥ Ib. Effektformel: Ib = P/U for resistiv last ved cos φ ≈ 1. B10 betyr In = 10 A; B16 ville også fungert for vern mot denne lasten, men oppgaven spør om B10 spesifikt.",
    practical:
      "Montøren kobler oppvaskmaskin på dedikert kurs med B10 og 1,5 mm² (Iz tilstrekkelig for 10 A). Han regner Ib = 2300/230 = 10 A, bekrefter In = 10 A ≥ Ib, og slår opp Iz ≥ 10 A i 52B. Alt OK — han dokumenterer i kursfortegnelsen.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Ib = 2300 A (glemmer å dele på U) eller In = 230 V (forveksler spenning med strøm). «B16 må alltid på kjøkken» er vane, ikke regel — B10 holder når Ib = 10 A.",
    wrong: {
      B: "Ib = 2300 A er regnefeil — du må dele effekt på spenning: 2300 W / 230 V = 10 A, ikke 2300 A.",
      C: "In er strøm i ampere, ikke spenning i volt. 230 V er nettspenningen — B10 har In = 10 A.",
      D: "Det finnes ikke krav om «alltid B16 på kjøkken». Vern dimensjoneres etter Ib og Iz — B10 er OK når Ib = 10 A og Iz ≥ 10 A.",
    },
    rule: "Ib = P/U. Sjekk In ≥ Ib for vern — og Iz ≥ In for kabel. Ikke forveksl A og V.",
    examStrategy: {
      lookFor:
        "Regneoppgave Ib/In: 2300 W, 230 V, B10. Kandidaten skal regne Ib = 10 A, se In = 10 A ≥ Ib, og merke at Iz fortsatt må sjekkes.",
      keywords:
        "«Ib ≈ 10 A», «In = 10 A», «B10 OK», «Iz må fortsatt kontrolleres» i A. 2300 A og 230 V som In er feil.",
      traps:
        "2300 A er klassisk enhetsfeil. In = 230 V forveksler spenning og strøm. B16-vane fanger kandidater som ikke regner.",
      elimination:
        "Steg 1: Ib = 2300/230 = 10 A. Steg 2: B10 → In = 10 A. Steg 3: In ≥ Ib? Ja. Steg 4: Strikk 2300 A og 230 V. Steg 5: Strikk «alltid B16». Steg 6: Velg A.",
    },
  },

  N20: {
    whyCorrect:
      "Panelovn 5000 W ved 230 V gir Ib = 5000/230 ≈ 21,7 A. Kursen har B20 med In = 20 A — altså In < Ib. Vernet er underdimensjonert for lasten og vil løse ut ved normal drift eller risikerer permanent overbelastning. Kravet Ib ≤ In er brutt. Kabel 2,5 mm² med Iz ≈ 21 A hadde teoretisk passet In = 20 A — men vernet er for lite for 21,7 A last.",
    concept:
      "Full dimensjoneringssjekk: Ib = P/U, deretter Ib ≤ In ≤ Iz (equivalently Iz ≥ In ≥ Ib). Her: Ib ≈ 21,7 A, In = 20 A, Iz ≈ 21 A. Iz ≥ In er oppfylt, men In ≥ Ib er ikke — vern for lite. Løsning: høyere In (f.eks. B25) med bekreftet Iz ≥ 25 A (større kabel eller annen forlegning), eller redusere last. «Det holder litt over» er ikke forsvarlig.",
    practical:
      "Montøren skal koble 5 kW panelovn på eksisterende kurs B20/2,5 mm². Han regner Ib ≈ 21,7 A, ser at In = 20 A < Ib, og konkluderer med oppgradering: B25 + 4 mm² (Iz ≈ 28 A) eller egen kurs dimensjonert riktig. Han skrur ikke opp uten beregning — og setter ikke B32 med 2,5 mm² (Iz-brudd).",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «B20 er riktig når Iz er 21 A» — kandidater sjekker bare Iz ≥ In og glemmer Ib ≤ In. 5000 A er effekt-tall uten deling på U. «Panelovn krever aldri egen kurs» er praksis, ikke regel.",
    wrong: {
      B: "B20 med Iz = 21 A oppfyller Iz ≥ In — men Ib ≈ 21,7 A > In = 20 A. Vern er for lite for lasten; Iz alene er ikke nok.",
      C: "5000 W er effekt — strømmen er 5000/230 ≈ 21,7 A, ikke 5000 A. Enhetsforveksling.",
      D: "Panelovn kan kreve egen kurs etter plan og last — «aldri egen kurs» er ikke regelverksargument og løser ikke In < Ib.",
    },
    rule: "Regn Ib = P/U. Sjekk Ib ≤ In og Iz ≥ In. Her: 21,7 A > 20 A — vern for lite.",
    examStrategy: {
      lookFor:
        "Scenario: 5000 W, B20, Iz 21 A. Kandidaten skal regne Ib ≈ 21,7 A, se In < Ib, og identifisere vern som hovedproblem — ikke bare Iz ≥ In.",
      keywords:
        "«Ib ≈ 21,7 A», «In 20 A», «vern for lite», «Ib ≤ In» i A. «B20 OK når Iz 21» i B er klassisk felle.",
      traps:
        "Iz ≥ In alene (alternativ B) er halv sjekk. 5000 A er tall-feil. Egen kurs-diskusjon distrakter fra In vs Ib.",
      elimination:
        "Steg 1: Ib = 5000/230 ≈ 21,7 A. Steg 2: In = 20 A < Ib — feil. Steg 3: Strikk «B20 OK pga Iz». Steg 4: Strikk 5000 A. Steg 5: Velg vern for lite.",
    },
  },
};
