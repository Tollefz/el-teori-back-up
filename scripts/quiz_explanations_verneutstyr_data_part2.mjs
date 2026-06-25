/** Phase 2 Verneutstyr — quiz explanations VF21–VF40 (QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md) */

export const EXPLANATIONS_PART2 = {
  VF21: {
    whyCorrect:
      "RCD-utløsning ved berøring betyr at strøm har gått gjennom kroppen eller jord — ikke at «ingen skade skjedde». Montøren har plikt til å stoppe arbeidet, sikre situasjonen og følge virksomhetens rutine for hendelse og skadevurdering. Formannens argument om å fortsette koblingen fordi «ingen ble alvorlig skadet» bagatelliserer både strømgjennomgang og HMS-læring. Produksjonspress erstatter aldri korrekt oppfølging etter elektrisk hendelse.",
    concept:
      "L3 kobler teknisk vern til menneskelig skade: RCD er forebygging i anlegget, men utløsning signaliserer kontakt eller feilstrøm. Montørens plikt etter hendelse tilhører K08 — dokumentasjon, varsling og læring — ikke bare «skru videre». Near miss og faktisk skade skal logges skriftlig slik at risiko kan rettes. Å bytte til større vern eller signere § 12 og fortsette adresserer feil problem: hendelsen er allerede skjedd og må vurderes.",
    practical:
      "På byggplass utløser jordfeilbryteren da montør berører feilaktig live klemme. Kollega reiser seg og sier det bare stakk. Formann ber om å fullføre koblingen før lunsj. Riktig handling: stopp arbeid, sikre at ingen utsettes for videre fare, vurder kollegas helse etter rutine (ofte 113 ved mistanke om strømgjennomgang), og meld hendelsen skriftlig — uavhengig av at RCD «tok det».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «RCD reddet — ingen skade — fortsett» er den vanligste distraktoren. Kandidater tror teknisk vern eliminerer behov for oppfølging. «Produksjon først» og «bytt til større RCD» tester om du skiller anleggsvern fra kropp og HMS.",
    wrong: {
      A: "Fortsette kobling fordi produksjon prioriteres ignorerer at strøm har passert kroppen eller jord. RCD-utløsning er et faresignal som krever stopp og vurdering — ikke «business as usual».",
      C: "§ 12-signering handler om ansvar ved etablering/endring av anlegg — den erstatter ikke hendelsesoppfølging etter faktisk elektrisk kontakt. Dokumentasjon etter ulykke/near miss følger interne HMS-rutiner, ikke bare FEL-melding.",
      D: "Bytte RCD til større vern uten analyse skjuler symptomet uten å fjerne årsaken eller vurdere skade. Større terskel kan gi senere utløsning og økt kabelrisiko — og løser ikke plikten til hendelseslogg.",
    },
    rule: "RCD utløst = stopp, sikre, vurder skade, logg hendelse — aldri «fortsett fordi det gikk bra».",
    examStrategy: {
      lookFor: "Scenario der formann vil fortsette etter RCD-utløsning fordi ingen synlig alvorlig skade. Spørsmålet tester montørens plikt etter hendelse, ikke verndimensjonering.",
      keywords: "«RCD utløste», «berøring», «stoppe arbeid», «hendelse/skadevurdering» og «produksjon først» som distraktor.",
      traps: "«Ingen alvorlig skade» og «bytt RCD» frister kandidater som ser teknisk løsning uten HMS. § 12 som «fiks alt» er modulfeil.",
      elimination: "Steg 1: Hendelse skjedde → stopp og rutine. Steg 2: Strikk produksjonspress og større RCD. Steg 3: Strikk § 12 som hendelseserstatning. Steg 4: Velg sikre og dokumentere.",
    },
  },

  VF22: {
    whyCorrect:
      "Første handling ved bevisstløs person med hånd på live stikk er å fjerne spenningen fra situasjonen — frakoble anlegg, slå av hovedbryter eller skille offer med isolerende gjenstand — uten selv å bli offer nummer to. Å gripe offer direkte leder strøm gjennom redderens kropp. Ringing av medisinsk nød eller måling med multimeter kommer etter at spenning er borte og egen sikkerhet er ivaretatt.",
    concept:
      "L4 sekvens starter alltid med egen sikkerhet og frigjøring fra spenning. Offer nummer to er klassisk eksamensstoff: redningsforsøk uten avspenning forverrer ulykken. Isolerende gjenstand betyr tre, plast, tørr klær — aldri metall. Frakobling er foretrukket når trygt tilgjengelig; fysisk skille brukes når bryter ikke nås raskt. Medisinsk hjelp og HLR følger etter spenning er eliminert.",
    practical:
      "Montør finner eier bevisstløs i garasje med hånden på live stikkontakt. Spenning er fortsatt på. Riktig: rop om hjelp, slå av relevant kurs eller hovedbryter hvis trygt, eventuelt skyv bort med tørr trestokk — aldri ta direkte kontakt. Først når strømmen er borte: sjekk bevissthet og pust, ring 113, start HLR ved manglende normal pust.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Grip og dra bort» frister fordi det føles som raskest redning — det er den farligste feilen. «Ring 113 først» og «mål med multimeter» tester rekkefølge: medisinsk nød venter til spenning er borte (med unntak av at noen annen frakobler parallelt).",
    wrong: {
      A: "Direkte grep i offer som står i kontakt med spenning leder strøm gjennom redderen. Muskler kan låse grepet — du blir offer nummer to i stedet for å redde.",
      C: "Medisinsk nød er kritisk, men primært etter frigjøring fra spenning. Å ringe mens offer fortsatt er live løser ikke den umiddelbare dødsfaren og utsetter flere.",
      D: "Multimetermåling på live stikk før frigjøring er feil prioritet og farlig tidssløsing. Spenning skal fjernes med bryter eller isolerende skille — ikke dokumenteres først.",
    },
    rule: "Live offer → frakoble eller skille med isolerende gjenstand før alt annet — aldri direkte grep.",
    examStrategy: {
      lookFor: "Scenario med bevisstløs person i kontakt med spenning. Spørsmålet spør uttrykkelig om «første» handling — ikke hele sekvensen.",
      keywords: "«hånd på live», «spenning fortsatt på», «frakoble/skil», «offer nummer to» og «isolerende gjenstand».",
      traps: "Direkte redning og «ring først» er hovedfeller. Multimeter som «profesjonell» steg avleder fra livreddende rekkefølge.",
      elimination: "Steg 1: Spenning på + kontakt → frigjøring først. Steg 2: Strikk grep og måling. Steg 3: Strikk 113 før spenning borte. Steg 4: Velg frakoble/skil trygt.",
    },
  },

  VF23: {
    whyCorrect:
      "Metallstang leder strøm — den gjør deg til en del av strømveien hvis du skyver kollega løs fra live tavle. Riktig er å frakoble spenning ved bryter/vern eller bruke isolerende gjenstand (tre, plast, tørr klær) for å skille offer uten selv å bli offer nummer to. Vernesko beskytter mot støt gjennom føttene, ikke mot strøm gjennom hele kroppen via ledende redskap.",
    concept:
      "Frigjøring uten avspenning krever materialforståelse: ledere (metall, vann, menneskekropp) vs. isolatorer. AC kan låse musklene — offer som «henger fast» i tavle er klassisk bilde. HLR mens offer står i spenning er livsfarlig for både offer og redder. Hell vann på live tavle øker lekkasistrøm og elektrofare — dobbelt feil.",
    practical:
      "Kollega står fast med arm mot live buss i tavlerom. Du finner metallstang i bilen og tenker «rask løsning». Stopp: bruk hovedbryter/vern hvis trygt tilgjengelig, eller skyv med tørr treplanke. Etter spenning borte: bevissthet, pust, 113, HLR ved behov. Aldri metall, aldri vann på energi.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Metall er OK med vernesko» forveksler fotbeskyttelse med strømvei gjennom armer. «Start HLR med en gang» ignorerer at offer fortsatt er live. Vann som «kjøling» på tavle er absurd distraktor som tester panikk.",
    wrong: {
      B: "Vernesko reduserer ikke fare ved å holde en metallstang mot live deler — strøm går gjennom stang, arm og torso. Fotbeskyttelse erstatter ikke isolerende frigjøring eller avspenning.",
      C: "HLR krever at offer er fri fra spenning. Kompresjoner på person som fortsatt er koblet til strøm utsetter redderen for elektrisk kontakt og løser ikke grunnproblemet.",
      D: "Vann på live tavle øker ledningsevne og kan gi jordfeil eller direkte sjokk. Det er verken frigjøring eller sikker avkjøling — ren fareøkning.",
    },
    rule: "Frigjøring: avspenning eller isolerende gjenstand — aldri metall, aldri vann på live anlegg.",
    examStrategy: {
      lookFor: "Scenario med «rask» metallstang mot live tavle. Tester materialvalg ved frigjøring og offer-nummer-to-prinsippet.",
      keywords: "«metallstang», «live tavle», «isolerende gjenstand», «frakoble spenning» og «ikke metall».",
      traps: "Vernesko + metall og «HLR først» er klassiske feil. Vann på tavle fanger uoppmerksomme.",
      elimination: "Steg 1: Metall mot live → alltid feil. Steg 2: Strikk HLR under spenning. Steg 3: Strikk vann. Steg 4: Velg isolator eller avspenning.",
    },
  },

  VF24: {
    whyCorrect:
      "Medstudenten vil starte HLR mens kollega fortsatt er lammet i live tavle — det er feil rekkefølge. Frigjøring fra spenning må skje først for å unngå offer nummer to og fordi HLR ikke hjelper mens strøm fortsatt går gjennom kroppen. Unormal pust er alvorlig, men prioriteringen ved elulykke er: egen sikkerhet → frakoble/skil → deretter medisinsk nød og HLR.",
    concept:
      "L4 skiller indikasjon for HLR (manglende normal pust etter spenning borte) fra forutsetningen (offer fri fra spenning). «HLR går foran alt» er feil tolkning — det gjelder etter elektrisk fare er eliminert. Venting passivt på ambulanse uten frigjøring lar offer utsettes for videre strømgjennomgang. 112 er distraktor ved medisinsk nød; 113 er riktig nummer i Norge.",
    practical:
      "I tavlerom står kollega fast mot live klemme, pusten er uregelmessig. Medstudent begynner kompresjoner. Du stopper: frakoble kurs/vern eller skil med isolerende gjenstand først. Når strømmen er borte — sjekk pust, ring 113, start HLR hvis ingen normal pust. To personer: én frakobler, én forbereder medisinsk nød.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Han puster ikke — start HLR nå» uten å lese «lammet i tavle med spenning på». Eksamen tester om du ser elektrisk kontekst før generell førstehjelp. «Ring 112» og «vent på ambulanse» er rekkefølgefeil.",
    wrong: {
      A: "HLR er riktig ved manglende normal pust — men bare etter offer er frigjort fra spenning. Kompresjoner på live offer løser ikke strømgjennomgang og utsetter redderen.",
      B: "112 er generelt nødnummer, ikke førstevalg ved medisinsk nød etter strømskade — 113 er mer direkte. Viktigere her: ringing erstatter ikke frigjøring mens spenning er på.",
      C: "Passiv venting uten frigjøring lar strøm fortsette gjennom kroppen. Ambulanse kommer ikke raskt nok til å erstatte umiddelbar avspenning eller isolerende skille.",
    },
    rule: "Live offer → frigjør først — HLR og 113 kommer etter spenning er borte.",
    examStrategy: {
      lookFor: "Scenario der noen vil starte HLR mens offer fortsatt er i kontakt med spenning. Spørsmålet tester rekkefølge, ikke HLR-indikasjon alene.",
      keywords: "«lammet i tavle», «spenning på», «frigjør først», «offer nummer to» og «feil rekkefølge».",
      traps: "«HLR går foran alt» uten elektrisk kontekst er hovedfelle. 112 og passiv venting avleder fra frigjøring.",
      elimination: "Steg 1: Spenning + kontakt → ikke HLR ennå. Steg 2: Strikk «HLR foran alt». Steg 3: Strikk vente uten handling. Steg 4: Velg frigjøring først.",
    },
  },

  VF25: {
    whyCorrect:
      "Kollega er frigjort, bevisstløs, og strømmen er borte — da er primært riktig medisinsk nødnummer i Norge 113 (Akuttmedisin). 112 er generelt nødnummer som kan videresende, men ved strømskade og bevisstløshet er 113 mer direkte og er pensumfasit på ELE3030. Tilskueren som insisterer på 112 tester om kandidaten kjenner norsk nødnummer-hierarki ved medisinsk nød.",
    concept:
      "Modulheader definerer nødnummer for quiz: 113 ved strømskade, bevisstløshet, manglende normal pust. 110 brukes ved brann — ikke som erstatning for medisinsk hjelp ved personskade. 112 passer ved politi/trafikk/kriminalitet — distraktor når stem er medisinsk. Arbeidstilsynet håndterer arbeidsulykke-rapportering, ikke akutt medisinsk nød.",
    practical:
      "Etter frigjøring fra klemme ligger kollega bevisstløs på gulvet. Strøm er bekreftet av. Du ber kollega ringe 113 med sted, hendelse (mulig strømgjennomgang), og tilstand. Følg AMK-instruks — vurder HLR ved manglende normal pust. Ikke la tilskuer overbevise deg om 112 som «hovednummer» ved medisinsk krise.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «112 er hovednødnummeret — tilskuer har rett» er bevisst distraktor. Kandidater som kun husker EU-standard 112 feiler norsk pensum. 110 og Arbeidstilsynet tester modulskille brann vs. medisin vs. rapportering.",
    wrong: {
      A: "110 er brannvesenets nummer — aktuelt ved ild etter lysbue, ikke primært ved bevisstløs person etter strømskade uten pågående brann.",
      B: "112 kan brukes i nød, men ved medisinsk nød etter strømskade er 113 mer direkte og er det ELE3030 forventer. «Generelt hovednummer» er distraktor i medisinsk kontekst.",
      D: "Arbeidstilsynet mottar meldinger om alvorlige arbeidsulykker — det er arbeidsgivers/virksomhetens meldeplikt, ikke akutt nødnummer ved bevisstløs kollega.",
    },
    rule: "Medisinsk nød etter strømskade → 113. 112 er distraktor — 110 ved brann, ikke ved bevisstløshet alene.",
    examStrategy: {
      lookFor: "Scenario etter frigjøring med bevisstløs offer og tilskuer som foreslår 112. Tester norsk nødnummer ved medisinsk nød, ikke generell EU-kunnskap.",
      keywords: "«113 medisinsk», «bevisstløs», «strøm borte», «112 distraktor» og «primært riktig medisinsk nødhjelp».",
      traps: "112 som «hovednummer» og tilskuer-autoritet er hovedfelle. 110 og Arbeidstilsynet tester feil fase (brann/rapportering vs. akutt medisin).",
      elimination: "Steg 1: Medisinsk nød + strømskade → 113. Steg 2: Strikk 112 og 110. Steg 3: Strikk Arbeidstilsynet som akutt. Steg 4: Velg 113.",
    },
  },

  VF26: {
    whyCorrect:
      "Montøren skal ikke gi vann eller drikke til bevisstløs person etter støt — det er faglig riktig «ikke gjør dette». Bevisstløse har nedsatt svelge- og hosterefleks; væske kan gi aspirasjon i luftveiene og forverre situasjonen. Sjekk av pust, følge 113/AMK-instruks og starte HLR ved manglende normal pust er riktige handlinger — spørsmålet spør hva som skal unngås.",
    concept:
      "L4 definerer montørens førstehjelp på ELE3030-nivå: livreddende grep, ikke medisinsk behandling. Drikke til bevisstløs hører ikke hjemme — det er klassisk eksamensfelle som forveksles med «omsorg». Strømskade kan gi indre skade uten synlig sår; væske «lindrer ikke» elektrisk skade. Følg profesjonell nødmedisin via telefon.",
    practical:
      "Kollega er bevisstløs etter støt, spenning av, 113 ringt. Noen vil gi vann «så han ikke dehydrerer». Stopp det: hold personen i sideleie hvis AMK sier det, overvåk pust, start HLR ved manglende normal pust. Ikke mat, ikke drikke, ikke medisiner — vent på helsepersonell.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Gi drikke når han våkner» eller «vann hjelper etter støt» frister med feil omsorg. Spørsmålet er negativt formulert («skal ikke») — les nøye. «Send hjem» er erstattet i v1.0.1 med drikke-fellen.",
    wrong: {
      A: "Sjekke om personen puster normalt er korrekt førstehjelp etter spenning er borte — det er ikke noe montøren skal unngå.",
      B: "Følge 113/AMK-instruks er nettopp riktig — de vil veilede om sideleie, HLR og når ambulanse kommer.",
      D: "Starte HLR ved manglende normal pust er indisert etter frigjøring og nødanrop — det skal gjøres, ikke unngås.",
    },
    rule: "Bevisstløs etter støt: aldri gi drikke eller mat — sjekk pust, ring 113, HLR ved behov.",
    examStrategy: {
      lookFor: "Negativt spørsmål etter støt med spenning borte og 113 ringt. Tester hva som er forbudt, ikke hele sekvensen.",
      keywords: "«ikke gjøre», «bevisstløs», «gi vann/drikke», «aspirasjon» og «følg 113».",
      traps: "Feil omsorg med drikke er hovedfelle. Kandidater velger HLR eller pustesjekk fordi de høres «medisinske» ut — men de er riktige handlinger.",
      elimination: "Steg 1: Spørsmålet ber om «ikke». Steg 2: Strikk pust, 113, HLR — alle riktige. Steg 3: Velg drikke/vann som farlig feil.",
    },
  },

  VF27: {
    whyCorrect:
      "Spenning er borte, offer bevisstløs uten normal pust, og 113 er ringt — neste steg er å starte HLR med brystkompresjoner og følge 113/AMK-instruks. Indikasjonen for HLR er manglende normal pust etter elektrisk fare er eliminert. Hands-only er pensumlinje; montøren skal ikke vente passivt eller drive med sekundære tiltak før livreddende kompresjoner.",
    concept:
      "L4 rekkefølge: frigjøring → 113 → bevissthet/pust → HLR ved behov. Strømskade kan gi hjertestans uten synlig ytre skade. Drikke, blærepunktering og tavlemåling hører ikke til akutt fase. AMK kan veilede kompresjonstakt og sideleie parallelt — start HLR, ikke utsett.",
    practical:
      "Etter frigjøring fra klemme puster ikke kollega normalt. Du har ringt 113 og fått «start kompresjoner». Legg offer på hardt underlag, sentrer hendene på brystet, komprimer rytmisk og følg instruks til ambulanse kommer. En kollega henter AED hvis tilgjengelig og rutine tillater.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Gi drikke» og «punkter blærer» er distraktorer fra brannskade eller feil omsorg. «Mål tavlespenning» er modulfeil — spenning er allerede bekreftet av. Kandidater som er redde for HLR velger passiv venting.",
    wrong: {
      B: "Drikke til bevisstløs er farlig og irrelevant i akutt fase — aspirasjonsfare og ingen effekt på hjertestans etter strømskade.",
      C: "Punktering av blærer ved brannskade er feil førstehjelp (infeksjon, smerte) — og er ikke prioritet når personen ikke puster normalt.",
      D: "Måling av tavlespenning etter bekreftet avspenning er tidssløsing og feil fokus — akutt prioritet er HLR og AMK-oppfølging.",
    },
    rule: "Spenning borte + ingen normal pust + 113 ringt → start HLR (brystkompresjoner).",
    examStrategy: {
      lookFor: "Scenario der alle forutsetninger for HLR er oppfylt: avspennet, bevisstløs, unormal pust, 113 kontaktet. Spør «neste steg».",
      keywords: "«manglende normal pust», «start HLR», «brystkompresjoner», «113/AMK instruks» og «spenning borte».",
      traps: "Drikke, blærer og multimeter er klassiske avledere. Passiv venting uten kompresjoner koster liv.",
      elimination: "Steg 1: Pustesvikt etter elulykke → HLR. Steg 2: Strikk drikke og blærer. Steg 3: Strikk måling. Steg 4: Velg kompresjoner.",
    },
  },

  VF28: {
    whyCorrect:
      "To montører ved bevisstløs person i tavlerom med mulig spenning bør dele roller: én frakobler eller skiller når det er trygt, én ringer 113 og forbereder HLR når spenning er borte. Begge må ikke gripe offer samtidig — det øker risiko for dobbelt offer. Parallell innsats sparer tid uten å ofre sikkerhet.",
    concept:
      "Teamarbeid ved elulykke følger prioritering: eliminer elektrisk fare først, deretter medisinsk nød. Én person kan frakoble hovedbryter mens den andre holder seg klart til 113 og AED. Multimetermåling og «ring formann» erstatter ikke frigjøring. To som ringer 113 uten avspenning lar spenning stå på.",
    practical:
      "Dere finner bevisstløs person med arm mot åpen tavle. Montør 1: «Jeg slår av hovedbryter og verifiserer» — Montør 2: «Jeg ringer 113 og henter førstehjelps/AED». Etter spenning borte: felles vurdering av pust, HLR om nødvendig, overvåking til ambulanse.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Begge griper personen» dupliserer offer-nummer-to-risiko. «Begge ringer 113» uten frakobler er ineffektivt og farlig. Multimeter + formann er «profesjonelle» distraktorer som utsetter frigjøring.",
    wrong: {
      A: "At begge griper offer samtidig dobler risiko for strømgjennomgang — ingen dedikert frakobler, begge kan bli offer nummer to.",
      B: "To personer som bare ringer medisinsk nød uten å fjerne spenning lar offer fortsette i live klemme — feil rollefordeling.",
      C: "Multimetermåling og formann er feil prioritet ved bevisstløs i mulig live tavle — frigjøring og 113 kommer først.",
    },
    rule: "To på stedet: én frakobler/skilr trygt — én 113 og HLR når spenning er borte.",
    examStrategy: {
      lookFor: "Scenario med to montører og bevisstløs i tavlerom med mulig spenning. Tester rollefordeling, ikke enkeltpersons sekvens.",
      keywords: "«to montører», «rollefordeling», «én frakobler», «én ringer 113» og «mulig spenning».",
      traps: "Begge griper og begge ringer uten avspenning er hovedfeller. Formann/multimeter avleder fra akutt.",
      elimination: "Steg 1: Trengs avspenning + medisinsk nød → del roller. Steg 2: Strikk dobbelt grep. Steg 3: Strikk dobbelt 113 uten frakobler. Steg 4: Velg delt ansvar.",
    },
  },

  VF29: {
    whyCorrect:
      "Near miss med live arbeid uten LOTO forrige uke skal meldes skriftlig nå — med dato, fakta og involverte — selv om logging er forsinket. Hendelser uten skade har høy læringsverdi for å hindre neste ulykke. Formanns «muntlig ordner vi» bryter med internkontroll og K08: dokumentasjon muliggjør tiltak som LOTO-opplæring og prosessendring.",
    concept:
      "L5 skiller near miss (ingen skade, men fare var til stede) fra ulykke med skade. Forsinket logging er bedre enn ingen logging — «for sent» er distraktor. § 14 FEL gjelder anleggsmelding, ikke intern near miss. Bytte vern i tavle uten rotårsesanalyse fjerner ikke at live arbeid skjedde uten LOTO.",
    practical:
      "Under HMS-gjennomgang innser montør at kollega jobbet live uten LOTO i forrige uke — ingen ble skadet. Formann vil «ta det muntlig i neste møte». Montøren fyller ut avviksskjema: dato, hva skjedde, hvem, tiltak (LOTO-brudd, opplæring). Eskalerer til verneombud ved behov.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «For sent — teller ikke» og «ingen skade» brukes for å unngå papirarbeid. Skilt fra VF37 (aktiv near miss) — her er det **forsinket** logging ved HMS-gjennomgang. § 14 og «bytt vern» er modulfeil.",
    wrong: {
      A: "Near miss uten skade skal dokumenteres nettopp fordi alvorlig ulykke ble unngått — «teller ikke» er feil forståelse av læringsverdi.",
      C: "§ 14 FEL er melding om elektrisk anlegg ved etablering/endring — ikke erstatning for intern HMS-logging av arbeidsmetodebrudd.",
      D: "Bytte vern adresserer ikke at live arbeid uten LOTO skjedde — rotårsak er prosess, ikke komponentvalg alene.",
    },
    rule: "Near miss → logg skriftlig (dato, fakta, tiltak) — også forsinket. Muntlig alene holder ikke.",
    examStrategy: {
      lookFor: "HMS-gjennomgang avslører ulogget near miss (live uten LOTO, ingen skade). Tester forsinket dokumentasjon vs. bagatellisering.",
      keywords: "«near miss», «aldri logget», «skriftlig nå», «læringsverdi» og «forsinket».",
      traps: "«Ingen skade» og «for sent» er hovedfeller. § 14 og vernbytte avleder fra HMS-prosess.",
      elimination: "Steg 1: Near miss → dokumenter. Steg 2: Strikk «teller ikke» og «for sent». Steg 3: Strikk § 14 og vern. Steg 4: Velg skriftlig melding.",
    },
  },

  VF30: {
    whyCorrect:
      "Ved alvorlig arbeidsulykke med strømskade er det normalt arbeidsgivers meldeplikt overfor Arbeidstilsynet — ikke montørens første eksterne kontakt. Montøren ringer 113 ved liv og helse, varsler internt (leder, verneombud), sikrer område og dokumenterer. Å ringe Arbeidstilsynet før 113 eller som første handling forveksler akutt medisin med tilsynsmelding.",
    concept:
      "L5 skiller akutt fase (113, HLR, sikring) fra rapporteringsfase (intern logg, arbeidsgivers melding til tilsyn ved alvorlig ulykke). Verneombud skal varsles internt, men erstatter ikke 113 ved bevisstløs kollega. Byggeier har ikke generell plikt som første ekstern kontakt til Arbeidstilsynet ved elektroarbeidsulykke.",
    practical:
      "Kollega bevisstløs etter strømskade på byggplass. Du: frigjør hvis nødvendig, ring 113, start HLR ved behov, sikre tavle/område, varsle formann og verneombud. Arbeidsgiver melder senere til Arbeidstilsynet etter rutine — montøren medvirker med fakta, ringer ikke tilsynet først.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Montør ringer Arbeidstilsynet umiddelbart» og «verneombud alltid først» forveksler roller. Spørsmålet er «første ekstern kontakt» til Arbeidstilsynet — svaret er at det er arbeidsgivers oppgave; montørens akutt eksterne er 113.",
    wrong: {
      A: "Montør som ringer Arbeidstilsynet før 113 ved bevisstløs kollega forsinker livreddende hjelp — feil prioritet og feil aktør for tilsynsmelding.",
      B: "Verneombud skal involveres internt, men ved livstruende situasjon er medisinsk nød og frigjøring først — ikke tilsyn som første ekstern kontakt.",
      D: "Byggeier/eier har ikke automatisk plikt som første ekstern melder til Arbeidstilsynet ved arbeidsulykke på bygg — det ligger på arbeidsgiver/entreprenør.",
    },
    rule: "Liv i fare → 113 og intern varsling. Arbeidstilsynet → arbeidsgivers meldeplikt, ikke montørens første eksterne.",
    examStrategy: {
      lookFor: "Alvorlig strømskade med bevisstløs kollega — hvem ringer Arbeidstilsynet som første ekstern? Tester rollefordeling akutt vs. tilsyn.",
      keywords: "«arbeidsgivers meldeplikt», «montør ringer 113», «første ekstern kontakt» og «alvorlig arbeidsulykke».",
      traps: "Montør/VO som første til tilsyn og «113 etter tilsyn» er hovedfeller. Eier som melder avleder.",
      elimination: "Steg 1: Akutt vs. tilsyn — skill dem. Steg 2: Strikk montør/VO til tilsyn først. Steg 3: Strikk eier. Steg 4: Velg arbeidsgiver + montør ringer 113.",
    },
  },

  VF31: {
    whyCorrect:
      "§ 14 FEL gjelder melding om elektrisk anlegg ved etablering, endring eller tilsvarende — ikke erstatning for ulykkes- og HMS-rapportering etter elektroskade. Formann som vil «melde § 14 i morgen» som oppfølging av personskade forveksler FEL-dokumentasjon med intern hendelseslogg og eventuell tilsynsmelding via arbeidsgiver.",
    concept:
      "Modulgrense: `fel-generelt` eier § 9–§ 14; `verneutstyr-forstehjelp` tester at montøren ikke bruker § 14 som universal-løsning. § 14 erstatter ikke 113. Near miss har eget skjema — ikke § 14. § 12-signering ved hver stikk er feil forståelse av ansvarsdokument.",
    practical:
      "Etter elektroskade foreslår formann § 14-melding til DSB som eneste oppfølging. Montøren forklarer: intern ulykkesrapport fylles ut nå, 113/lege vurdering etter behov, arbeidsgiver vurderer melding til Arbeidstilsynet — § 14 brukes ved anleggsendring, ikke som skadejournal.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «§ 14 løser alt etter ulykke» er bevisst distraktor i L5/L6. Kandidater som har hørt «§ 14» i FEL-kontekst velger feil modul. «§ 14 erstatter 113» og «near miss-skjema» er absurde utvidelser.",
    wrong: {
      B: "§ 14 har ingenting med å erstatte medisinsk nød — 113 ved bevisstløshet og strømskade er uavhengig av FEL-melding.",
      C: "Near miss dokumenteres internt i HMS-system — § 14 er anleggsmelding, ikke avviksskjema for arbeidsmetode.",
      D: "§ 12-signering ved hver stikkontakt er feil — § 12 gjelder ansvar ved arbeid på anlegg, ikke per koblingspunkt som rutinepapir.",
    },
    rule: "§ 14 = anleggsmelding — ikke ulykkesrapport, ikke near miss, ikke 113-erstatning.",
    examStrategy: {
      lookFor: "Formann foreslår § 14 etter elektroskade. Tester FEL vs. HMS/ulykkesoppfølging — modulskille.",
      keywords: "«§ 14 FEL», «melding om anlegg», «ikke ulykkesrapport», «etablering/endring».",
      traps: "§ 14 som universal papir og «erstatter 113» frister. Near miss og § 12 per stikk er nabo-feil.",
      elimination: "Steg 1: Personskade → intern HMS, ikke § 14. Steg 2: Strikk 113-erstatning og near miss. Steg 3: Strikk § 12 per stikk. Steg 4: Velg anleggsmelding-definisjon.",
    },
  },

  VF32: {
    whyCorrect:
      "Etter at L4 førstehjelp er i gang og helsepersonell er kontaktet, er montørens rolle å sikre området, varsle internt, dokumentere fakta nøytralt og medvirke i oppfølging — ikke stille medisinsk diagnose, skjule hendelsen eller ringe Arbeidstilsynet før intern varsling. Arbeidsgiver bærer meldeplikt til tilsyn ved alvorlig ulykke; montøren leverer observasjoner.",
    concept:
      "L5 definerer montørperspektiv etter akutt fase: fysisk sikring (ingen re-etablering av spenning), intern eskalering, skriftlig hendelseslogg. Førstehjelp ≠ medisin — montøren følger 113, men «bestemmer behandling» er utenfor kompetanse. Papirarbeid unngås ikke etter alvorlig hendelse — det er K08.",
    practical:
      "Ambulanse er på vei etter strømskade. Montøren: holder uvedkommende borte fra tavle, sørger for at ingen slår på strøm, skriver kort hva som skjedde (tid, sted, handlinger), varsler formann og verneombud. Svarer ærlig i etterforskning uten å tilskrive skyld eller diagnoser.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Stille diagnose» og «skjul for papirarbeid» er ekstreme distraktorer som tester grenser. «Ring Arbeidstilsynet før intern varsling» snur rekkefølge — intern først, tilsyn via arbeidsgiver.",
    wrong: {
      A: "Medisinsk diagnose og behandlingsvalg tilhører helsepersonell — montøren observerer og følger 113, men bestemmer ikke behandlingsplan.",
      B: "Arbeidstilsynet kontaktes via arbeidsgivers meldeplikt — intern varsling (leder, VO) skal skje først slik at område og vitner sikres.",
      C: "Skjule hendelse bryter AML, internkontroll og læringsmulighet — dokumentasjon er plikt, ikke valgfritt ved alvorlig hendelse.",
    },
    rule: "Etter akutt fase: sikre område, varsle internt, dokumenter fakta — medisin og tilsyn er andres roller.",
    examStrategy: {
      lookFor: "Spørsmål om montørens rolle **etter** L4 er i gang og AMK/ambulanse kontaktet — ikke akutt sekvens.",
      keywords: "«sikre område», «varsle internt», «dokumentere fakta», «medvirke» og «ikke erstatte arbeidsgivers meldeplikt».",
      traps: "Medisinsk overreach, skjule hendelse og tilsyn før intern er klassiske feil.",
      elimination: "Steg 1: Akutt over → sikring og dokumentasjon. Steg 2: Strikk diagnose og skjule. Steg 3: Strikk tilsyn før intern. Steg 4: Velg sikre-varsel-dokumenter.",
    },
  },

  VF33: {
    whyCorrect:
      "En enkel intern ulykkes-/hendelsesrapport skal minst inneholde hva som skjedde, hvor, når, hvem som var involvert og hvilke tiltak som ble satt i verk. Dette gir grunnlag for læring, forsikring og eventuell tilsynsmelding. Kun skyldfordeling, vern artikkelnummer eller § 12-tekst alene dekker ikke hendelsesforståelse.",
    concept:
      "K08 og internkontroll krever sporbarhet: fakta før tolkning. Hendelsesrapport er ikke domstol — skyld er sekundært. Tekniske detaljer om vern kan vedlegges, men erstatter ikke narrative fakta. § 12-tekst uten hendelse er meningsløs i ulykkeslogg.",
    practical:
      "Montør fyller avvik etter near miss: «15.03 kl 14:20, tavlerom B2, live arbeid uten LOTO oppdaget av kollega, ingen skade, hovedbryter låst etterpå, opplæring bestilt.» Ikke: «Det var Olas feil» eller «B16 art. 12345» alene.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Kun hvem fikk skylden» appellerer til konflikt — feil rapporttype. «Kun vernets artikkelnummer» er modulfeil fra vern-selektivitet. «Kun § 12» forveksler ansvarsdokument med hendelseslogg.",
    wrong: {
      A: "Skyldfordeling alene gir ikke nok informasjon til å forebygge gjentagelse — fakta om hendelsen må dokumenteres først.",
      B: "Vern artikkelnummer kan være relevant ved teknisk feil, men en ulykkesrapport krever hendelsesbeskrivelse, tid, sted og tiltak — ikke bare komponentdata.",
      D: "§ 12-tekst uten hendelsesfakta dokumenterer ikke hva som skjedde — det er ansvar ved arbeid på anlegg, ikke erstatning for ulykkeslogg.",
    },
    rule: "Ulykkesrapport: hva, hvor, når, hvem, tiltak — fakta før skyld og teknikk-detaljer alene.",
    examStrategy: {
      lookFor: "Anvendt spørsmål om minimum innhold i intern hendelsesrapport — ikke FEL § 14 eller verndimensjonering.",
      keywords: "«hva skjedde», «hvor/når», «involvert», «tiltak satt i verk» og «intern rapport».",
      traps: "Skyld, artikkelnummer og § 12 alene er distraktorer fra feil dokumenttype.",
      elimination: "Steg 1: Hendelseslogg → narrative fakta + tiltak. Steg 2: Strikk skyld alene. Steg 3: Strikk vern/§ 12 alene. Steg 4: Velg full minimumssett.",
    },
  },

  VF34: {
    whyCorrect:
      "Beredskap for montør på byggplass handler om å kjenne nødnummer (113 ved medisinsk nød), møteplass ved evakuering, og førstehjelpsutstyr/AED-rutine etter virksomhetens plan — ikke PVU i bilen alene, jordfeilverndimensjonering eller FSE kapittel utenat.",
    concept:
      "L5 beredskap = forberedt respons før ulykke: hvor er AED, hvem ringer hvem, hvor samles man. PVU (L1) er personlig — beredskap er organisatorisk og stedsspecifik. Dimensjonering av jordfeilvern er `vern-selektivitet`. Full FSE-utenskap er Phase 1 `sikkerhet`, ikke beredskapsspørsmål.",
    practical:
      "Ny montør på byggplass: leser orienteringsskilt for møteplass, finner førstehjelpskap og AED, lagrer 113 på mobil, vet hvem som er verneombud. Ved ulykke: evakuering til møteplass hvis brann — ellers akutt hjelp etter L4. Ikke «jeg har hansker i bilen» som beredskapsplan.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Kun PVU i bilen» forveksler personlig utstyr med stedlig beredskap. «Dimensjonere jordfeilvern» og «FSE utenat» er feil modul — tester modulgrense L5 vs. vern vs. FSE.",
    wrong: {
      A: "PVU i bilen er viktig (L1), men beredskapsspørsmålet handler om nødnummer, møteplass og AED/førstehjelpsrutine — organisatorisk plan på plassen.",
      C: "Jordfeilverndimensjonering er teknisk vern (`vern-selektivitet`) — ikke montørens beredskapsforberedelse ved byggplass.",
      D: "Full FSE kapittel utenat er urealistisk beredskapskrav — praktisk beredskap er kjenne plan, nummer og utstyr på stedet.",
    },
    rule: "Beredskap: nødnummer, møteplass, førstehjelp/AED etter virksomhetens plan.",
    examStrategy: {
      lookFor: "Byggplass-scenario eksplisitt merket «beredskap». Tester hva som er mest relevant før ulykke skjer.",
      keywords: "«nødnummer», «møteplass», «AED/førstehjelpsutstyr», «virksomhetens plan» og «byggplass».",
      traps: "PVU alene, jordfeilvern og FSE-utenskap er modulfeil distraktorer.",
      elimination: "Steg 1: Beredskap = plan og sted. Steg 2: Strikk PVU alene og vern. Steg 3: Strikk FSE utenat. Steg 4: Velg nummer-møteplass-AED.",
    },
  },

  VF35: {
    whyCorrect:
      "Mest kritisk feil er kollegaen som henter isolerte hansker for å «hjelpe skadde ferdig» mens offeret fortsatt står fast i live tavle — det er feil fase: frigjøring og avspenning må komme før PVU på person i kontakt med spenning. Hansker er supplement ved kontrollert arbeid, ikke erstatning for å skille live offer. Eier som slår på belysning og manglende hjelm er sekundært eller distraktor.",
    concept:
      "L6 integrert case tester fase-skille: forebygging/PVU vs. skadebegrensning/frigjøring. PVU hjelper ikke redde live offer uten avspenning — du må fjerne spenning eller bruke isolerende skille. § 14 før arbeid er modulfeil. Integrert scenario krever prioritering av livstruende rekkefølge.",
    practical:
      "Skadde montør fast i live tavle etter støt. Kollega løper etter hansker — feil. Riktig: slå av belysning/kurs hvis det hjelper, frakoble hovedbryter eller skille med isolator, først deretter medisinsk vurdering. Eier holdes borte; belysning uten avspenning løser ikke strømvei gjennom offeret.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Hent hansker» høres faglig riktig ut (L1) — men i live-offer-scenario er det feil fase. v1.0.1 retter dette bevisst bort fra «frigjørings-stem» til «PVU vs frigjøring». Hjelm og § 14 avleder.",
    wrong: {
      B: "Eier som slår på belysning uten å fjerne spenning fra tavle er dårlig praksis, men ikke den mest kritiske feilen når offer fortsatt er live — frigjøring trumfer belysning.",
      C: "Manglende hjelm på skadde montør er PVU-brudd i generell forstand, men når vedkommende står fast i spenning er frigjøring akutt — hjelm løser ikke strømgjennomgang.",
      D: "§ 14 meldes ved anleggsendring — ikke som steg før akutt frigjøring av live offer; fullstendig modulfeil i integrert case.",
    },
    rule: "Live offer → frigjøring/avspenning først — PVU på offer i spenning er feil fase.",
    examStrategy: {
      lookFor: "Integrert case med offer fast live, kollega henter hansker, eier vil ha belysning. Spør «mest kritisk feil» — tester fase-skille PVU vs. L4.",
      keywords: "«feil fase», «frigjøring først», «PVU på live offer», «isolerte hansker» og «fast i live tavle».",
      traps: "Hansker høres riktig ut (L1). Hjelm og § 14 er sekundære distraktorer.",
      elimination: "Steg 1: Live kontakt → frigjøring, ikke PVU. Steg 2: Strikk belysning/hjelm som «mest kritisk». Steg 3: Strikk § 14. Steg 4: Velg kollegaens feil fase (hansker før frigjøring).",
    },
  },

  VF36: {
    whyCorrect:
      "Spørsmålet «første steg før du skifter vern i boligtavle» eies primært av modulen `sikkerhet/arbeid-ved-spenning` — avspenning og LOTO er forebygging, ikke førstehjelp etter ulykke. Verneutstyr-modulen (L4) tar skadebegrensning når ulykken skjedde; isolerte hansker, B16-valg og § 12-signering er feil modul eller feil rekkefølge.",
    concept:
      "L6 eksamen tester modulgrenser: Phase 1 `sikkerhet/arbeid-ved-spenning` = fem sikkerhetsregler, avspenning, LOTO. `verneutstyr-forstehjelp` = PVU, frigjøring etter skade, 113. `vern-selektivitet` = dimensjonering. `fel-generelt` = § 12 ansvar — ikke «første steg før vernbytte».",
    practical:
      "Montør skal bytte automatsikring i boligtavle. Før vernbytte: identifiser riktig kurs, slå av, lås og merk (LOTO), verifiser spenningsløst — deretter bytte B16. Hansker er supplement etter avspenning ved behov; § 12 signeres i ansvarskontekst, ikke som erstatning for LOTO.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Isolerte hansker» og «velg B16» hører hjemme i andre moduler — kandidater velger dem fordi de er «elektrofag». «Signer § 12 først» forveksler ansvarsdokument med arbeidsmetode.",
    wrong: {
      A: "Isolerte hansker tilhører PVU (L1) — de erstatter ikke avspenning/LOTO før vernbytte i tavle; feil modul som «første steg».",
      B: "Valg av B16 er verndimensjonering (`vern-selektivitet`) — riktig etter avspenning og analyse, ikke første steg før du åpner tavle.",
      C: "§ 12-signering er ansvar ved arbeid på anlegg (`fel-generelt`) — ikke erstatning for LOTO-prosedyre før fysisk arbeid i tavle.",
    },
    rule: "Skifte vern i tavle → avspenning/LOTO (`sikkerhet/arbeid-ved-spenning`) — ikke PVU eller dimensjonering først.",
    examStrategy: {
      lookFor: "Meta-spørsmål: hvilken modul eier «første steg før vernbytte»? Tester modulgrense forebygging vs. verneutstyr.",
      keywords: "«første steg», «skifter vern», «avspenning/LOTO», «arbeid-ved-spenning» og «forebygging, ikke ulykke».",
      traps: "Hansker, B16 og § 12 er alle «elektro» — men feil modul. Velg arbeid ved spenning.",
      elimination: "Steg 1: Før arbeid i tavle → LOTO-modul. Steg 2: Strikk PVU og vern. Steg 3: Strikk § 12 som LOTO. Steg 4: Velg sikkerhet/arbeid-ved-spenning.",
    },
  },

  VF37: {
    whyCorrect:
      "Lærling hadde nesten live-kontakt uten skade — near miss skal rapporteres, og man vurderer LOTO/avskjerming (L5 + L2). Formann som nekter rapport fjerner læring og bryter internkontroll. «OK — ingen skade» bagatelliserer fare. HLR-opplæring er irrelevant uten skade; § 12-signering løser ikke near miss.",
    concept:
      "Skilt fra VF29 (forsinket logging ved HMS-gjennomgang): VF37 er aktiv situasjon der formann vil **ikke** skrive rapport nå. Near miss → skriftlig + tiltak. L2 LOTO og L5 varsling henger sammen. Ingen skade betyr ikke ingen handling.",
    practical:
      "Lærling nesten berører live klemme — tilfeldig unngått. Formann: «Ingen så det, vi dropper papir.» Montør/VO: fyll avvik, beskriv situasjon, bestill LOTO-opplæring og avskjermingstiltak. Del erfaring på vernerunde uten å vente til neste uke.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Ingen skade = ingen rapport» er hovedfelle. HLR-opplæring er distraktor (L4 uten ulykke). § 12 er feil dokumenttype.",
    wrong: {
      A: "Near miss uten skade skal likevel rapporteres — «OK ingen skade» stopper læring og lar LOTO-brudd fortsette uadressert.",
      C: "HLR-opplæring er verdifull generelt, men løser ikke rapportering av nesten-live-kontakt — feil tiltak for scenarioet.",
      D: "§ 12-signering av eier erstatter ikke near miss-dokumentasjon og LOTO-vurdering etter arbeidsmetodebrudd.",
    },
    rule: "Near miss → rapporter + vurder LOTO/avskjerming — «ingen skade» er ikke «ingen rapport».",
    examStrategy: {
      lookFor: "Aktiv near miss (nesten live-kontakt), formann nekter rapport. Skilt fra VF29 (forsinket). Tester umiddelbar rapportering + tiltak.",
      keywords: "«near miss», «nesten live-kontakt», «rapporter», «LOTO/avskjerming» og «formann vil ikke skrive».",
      traps: "«Ingen skade OK», HLR og § 12 er distraktorer.",
      elimination: "Steg 1: Near miss → rapport nå. Steg 2: Strikk «OK ingen skade». Steg 3: Strikk HLR og § 12. Steg 4: Velg rapporter + LOTO-vurdering.",
    },
  },

  VF38: {
    whyCorrect:
      "Spørsmålet «kollega bevisstløs med hånd på live klemme — rekkefølge?» hører til L4 (`forstehjelp-elulykker`) i denne modulen — det er ulykkesrespons, ikke dokumentasjon, verndimensjonering eller måling før berøring.",
    concept:
      "L6 tester modulidentifikasjon: «230 V tavle» kan bety forebygging (måling før arbeid → `maaling-feilsoking`) eller ulykke (frigjøring → L4). § 12-dokumentasjon → `fel-generelt`. In for B16 → `vern-selektivitet`. Kontekst «bevisstløs + live klemme» avgjør L4.",
    practical:
      "Eksamen viser fire spørsmålstyper om tavle. Montør klassifiserer: planlagt arbeid → avspenning/LOTO-modul; måling → måling; bevisstløs i kontakt → L4-sekvens; § 12 → FEL. Unngå å svare verndimensjonering på førstehjelp-stem.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Alle alternativer handler om «230 V tavle» — kandidaten må lese **situasjon**, ikke spenning alene. § 12 og In for B16 høres faglig riktige ut i elektromodulen.",
    wrong: {
      A: "Dokumentere § 12 er ansvar/FEL (`fel-generelt`) — ikke rekkefølge ved akutt bevisstløs i live klemme.",
      B: "In for B16 er verndimensjonering (`vern-selektivitet`) — irrelevant når kollega er bevisstløs med hånd på spenning.",
      D: "Måle L–N før berøring av klemme er forebyggende måleprosedyre (`maaling-feilsoking`) — ikke ulykkesrekkefølge L4.",
    },
    rule: "Bevisstløs + live kontakt → L4 førstehjelp-rekkefølge — ikke § 12, vern eller måling.",
    examStrategy: {
      lookFor: "Modulspørsmål: samme «230 V tavle»-kontekst, fire ulike spørsmålstyper — hvilket er L4?",
      keywords: "«bevisstløs», «live klemme», «rekkefølge», «forstehjelp-elulykker» og «under ulykke».",
      traps: "§ 12, B16 og L–N-måling er alle elektro — men feil fase (forebygging/dokumentasjon vs. skade).",
      elimination: "Steg 1: Akutt person + spenning → L4. Steg 2: Strikk § 12 og vern. Steg 3: Strikk måling. Steg 4: Velg frigjørings-rekkefølge.",
    },
  },

  VF39: {
    whyCorrect:
      "Steg 1 i 5-stegs sjekklisten for verneutstyr-scenario er å klassifisere fase: forebygging (arbeid planlagt, ingen skade ennå) eller skade allerede skjedd (frigjøring, 113, HLR). Uten dette velger kandidater feil modul — f.eks. LOTO vs. HLR eller § 12 vs. near miss.",
    concept:
      "L6 eksamensstrategi: (1) fase, (2) modul, (3) eliminer distraktorer, (4) velg handling, (5) dobbeltsjekk nødnummer/rekkefølge. Eliminer § 12 distraktor kommer etter faseklassifisering — ikke som steg 1. Vernkarakteristikk og Iz-beregning er teknisk dimensjonering — irrelevant før fase er avklart.",
    practical:
      "Scenario: «Kollega i tavle.» Steg 1: Er han skadet/bevisstløs eller planlegger vi arbeid? Førstnevnte → L4. «Bytte vern i live tavle» uten skade → avspenning-modul. «Nesten berøring» → near miss L5. Først fase — så modul.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Hoppe rett til «eliminer § 12» eller «velg B16» uten å spørre om ulykke vs. planlagt arbeid. Kandidater som har pugget distraktorer feiler fase-skillet.",
    wrong: {
      A: "Eliminere § 12-distraktor er steg 2–3 etter du vet om spørsmålet gjelder FEL vs. ulykke — ikke første steg i sjekklisten.",
      B: "Velge vernkarakteristikk er dimensjonering — kommer etter fase og modul er identifisert; irrelevant som steg 1 generelt.",
      C: "Regne ut Iz er kabel/vern-koordinering — ikke første steg ved blandede verneutstyr-scenarioer på eksamen.",
    },
    rule: "Eksamen steg 1: forebygging eller skade skjedd? — deretter modul og eliminering.",
    examStrategy: {
      lookFor: "Anvendt spørsmål om 5-stegs sjekkliste — eksplisitt «steg 1». Tester metode før innhold.",
      keywords: "«klassifiser fase», «forebygging», «skade skjedd», «5-stegs sjekkliste» og «steg 1».",
      traps: "§ 12, vernkarakteristikk og Iz er konkrete «handlinger» — frister før faseklassifisering.",
      elimination: "Steg 1 (meta): Fase først. Steg 2: Strikk vern og Iz som steg 1. Steg 3: Strikk § 12-eliminering som steg 1. Steg 4: Velg forebygging vs. skade.",
    },
  },

  VF40: {
    whyCorrect:
      "Etter lysbue med slukket flamme på jakke, våken person med normal pust og brannskade på underarm: kjøl skaden med kjølig vann ca. 10–20 minutter, dekk til, ikke punkter blærer, ring 113 ved tvil om skadeomfang. Arc kan gi dype brannskader selv ved «liten» flamme — medisinsk vurdering ved tvil.",
    concept:
      "L4/L6 brannskade etter el-hendelse: skadebegrensning når spenning borte og person våken. Punktering av blærer øker infeksjonsrisiko — feil førstehjelp. § 12 og RCD-bytt er modulfeil. 113 ved tvil — ikke 110 med mindre brann pågår; flammen er allerede slukket.",
    practical:
      "Montør fikk lysbue, slukket jakke, underarm rød med blærer. Puster normalt, våken. Kollega kjøler med lunkent rennende vann 15 min, dekker med ren bandasje, ringer 113 for vurdering av arc-brannskade (kan være dypere enn den ser). Fortsetter ikke jobb uten legevurdering.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Punkter blærer» er klassisk feil fra gammelt råd. «Bytt RCD» og «§ 12 og fortsett» er teknisk distraktor etter at medisinsk fase gjelder. v1.0.1 unngår 110+113 tvetydighet — fokus kjøling + 113 ved tvil.",
    wrong: {
      A: "Punktering av blærer anbefales ikke — øker infeksjon og smerte; kjøling og dekk til er riktig.",
      B: "§ 12-signering og fortsette jobben ignorerer brannskade etter arc — personen trenger vurdering, ikke produksjon.",
      D: "Bytte RCD til 10 mA er teknisk tiltak i anlegg — det er ikke førstehjelp for eksisterende brannskade på underarm.",
    },
    rule: "Arc-brannskade: kjøl 10–20 min, dekk til, ikke punkter — 113 ved tvil om omfang.",
    examStrategy: {
      lookFor: "Scenario etter slukket flamme: våken, normal pust, brannskade underarm, spenning borte. Tester brannskade-førstehjelp, ikke el-akutt.",
      keywords: "«kjøl med vann», «10–20 min», «ikke punkter blærer», «113 ved tvil» og «arc/lys bue».",
      traps: "Blærepunktering, § 12+jobb og RCD-bytt er hoveddistraktorer.",
      elimination: "Steg 1: Person våken med brannskade → kjøling. Steg 2: Strikk punktering og RCD. Steg 3: Strikk fortsett jobb. Steg 4: Velg kjøl-dekk-113 ved tvil.",
    },
  },
};
