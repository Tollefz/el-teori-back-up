/** Phase 2 Varme og ventilasjon — quiz explanations VV11–VV20 */

export const EXPLANATIONS_PART2 = {
  VV11: {
    questionFocus:
      "Spørsmålet skiller varmegjenvinner fra varmepumpe — to ulike systemer med ulike prinsipper, uten COP-beregning.",
    concept:
      "Varmegjenvinner overfører varme fra avtrekksluft til tilluft via varmeveksler — gjenbruker energi som ellers ville gått ut. Varmepumpe bruker kuldekjøringssyklus for å hente varme fra uteluft, grunn eller avtrekk — annet prinsipp og annet system. Varmegjenvinner reduserer varmetap via avtrekk, men slår ikke av behov for oppvarming helt. COP og SCOP tilhører varmepumpe-pensum utenfor denne modulen.",
    whyCorrect:
      "Riktig svar forklarer at varmegjenvinner overfører varme fra avtrekksluft til tilluft, mens varmepumpe er annet system — modulgrense på ELE3030. K06 forståelse uten beregning. Eierens forveksling er vanlig i felt og på eksamen.",
    practical:
      "Eier spør om varmegjenvinner er det samme som varmepumpe på tak. Montøren forklarer enkelt: gjenvinner tar varme fra luft som går ut og gir den til luft som kommer inn — som et varmeveksler-system i ventilasjonen. Varmepumpe er separat anlegg. Han unngår COP-diskusjon.",
    examTrap:
      "Kandidater sier ja og nevner COP, eller tror gjenvinner eliminerer all oppvarming. Begge er feil — prinsippforskjell og modulgrense.",
    correctNote:
      "Varmegjenvinner = varme fra avtrekk til tilluft. Varmepumpe = annet system — modulgrense.",
    wrong: {
      A: "Varmegjenvinner har ikke COP som varmepumpe — det er varmeveksling i ventilasjonsanlegg, ikke kuldekjøringssyklus.",
      B: "Varmegjenvinner kjører ikke kuldekjøring om vinteren — den overfører varme mellom luftstrømmer via veksler.",
      D: "Varmegjenvinner reduserer varmetap — den eliminerer ikke behov for oppvarming helt, spesielt ved lave utetemperaturer.",
    },
    rule: "Gjenvinner = avtrekk → tilluft. Varmepumpe = annet system. Ikke forveksle.",
    examStrategy: {
      lookFor: "«Er det det samme?» varmegjenvinner vs varmepumpe — prinsipp og modulgrense.",
      keywords: "avtrekksluft, tilluft, varmeveksler, annet system, modulgrense",
      traps: "COP, kuldekjøring, «slår av oppvarming»",
      elimination: "Steg 1: Gjenvinner → luft-til-luft veksling. Steg 2: Strikk COP og kuldekjøring. Steg 3: Velg prinsippforskjell.",
    },
  },

  VV12: {
    questionFocus:
      "Scenarioet tester gulvføler versus romføler: gulv for varmt med kun veggtermostat — sannsynlig årsak er manglende gulvbegrensning.",
    concept:
      "Gulvvarme reguleres best med gulvføler som begrenser maks gulvtemperatur og gir jevn komfort. Romføler alene måler lufttemperatur — når luften er OK kan gulvet fortsatt bli for varmt fordi ledning fortsetter å varme såle/flis. Termostat med kun romføler er ofte utilstrekkelig for gulvvarme i bad. Gulvføler/begrensning er standard i typisk korrekt løsning.",
    whyCorrect:
      "Riktig svar peker på manglende gulvføler/begrensning — romføler alene er ofte utilstrekkelig. K05 feildiagnose: eier klager gulv for varmt, luft OK — dette matcher overregulering via gulv uten gulvtemp-begrensning. Høyere watt eller KNX løser ikke grunnproblemet.",
    practical:
      "Montøren sjekker bad med gulvvarme: veggtermostat uten gulvføler, gulv føles hett, luft 21 °C. Han anbefaler termostat med gulvføler eller ettermontering av gulvsensor, justerer setpunkt og begrensning. Han bytter ikke til høyere watt-kabel.",
    examTrap:
      "Kandidater velger høyere watt, KNX-scene eller kWh-besparelse når symptomet er gulv for varmt med romføler alene — klassisk L4-oppgave.",
    correctNote:
      "Manglende gulvføler/begrensning — romføler alene utilstrekkelig for gulvvarme.",
    wrong: {
      A: "Høyere watt forverrer problemet — mer effekt gir varmere gulv. Symptomet krever bedre regulering, ikke mer effekt.",
      B: "KNX-scene er modulgrense og løser ikke manglende gulvføler i enkel termostatløsning.",
      C: "kWh-besparelse via lavere setpunkt kan gjøre luften kaldere uten å løse at gulvet overopphetes — feil diagnose.",
    },
    rule: "Gulvvarme → termostat med gulvføler. Romføler alene gir ofte for varmt gulv.",
    examStrategy: {
      lookFor: "Gulv for varmt, luft OK, kun romtermostat — gulvføler mangler.",
      keywords: "gulvføler, begrensning, romføler, utilstrekkelig, gulv for varmt",
      traps: "høyere watt, KNX, kWh-regning",
      elimination: "Steg 1: Symptom gulv vs luft → sjekk følertype. Steg 2: Strikk watt og KNX. Steg 3: Velg gulvføler.",
    },
  },

  VV13: {
    questionFocus:
      "Scenarioet tester K06 energiøkonomi for hytte: programmerbar termostat med natt-/bortesenkning uten å fryse innbo.",
    concept:
      "Hytta står tom store deler av uken — full oppvarming 24/7 er unødvendig energibruk. Programmerbar termostat med bortemodus (f.eks. 15 °C borte, 21 °C ved ankomst) reduserer timer med full effekt uten frostskade på innbo. K06 handler om smartere styring, ikke bare lavere watt eller merkebytte. KNX/DALI er modulgrense; høyere setpunkt sparer aldri energi.",
    whyCorrect:
      "Riktig svar anbefaler programmerbar termostat med natt-/bortesenkning — K06-kjerne uten regning. Færre timer med høy effekt gir lavere forbruk mens innbo beskyttes mot frost. Bytte merke uten endre innstillinger endrer ingenting.",
    practical:
      "Montøren installerer programmerbar termostat på hytte med panelovn og gulvvarme. Han setter bortemodus 15 °C og komfort 21 °C ved ankomst fredag. Eier sparer strøm uten å rive ut isolasjon eller regne kWh.",
    examTrap:
      "Kandidater velger merkebytte, KNX eller høyere setpunkt. «Jevnere temperatur sparer» er vanlig misforståelse — høyere setpunkt øker forbruk.",
    correctNote:
      "Programmerbar termostat med bortesenkning — K06 styring uten frost på innbo.",
    wrong: {
      B: "Bytte merke uten endre innstillinger gir samme drift og samme forbruk — løser ikke tom hytte-problemet.",
      C: "KNX/DALI er modulgrense — enkel programmerbar termostat er pensum og tilstrekkelig for hytte.",
      D: "Høyere setpunkt om vinteren øker energiforbruk — det sparer ikke. K06 krever lavere unødvendig drift.",
    },
    rule: "Tom hytte → bortesenkning. Styring sparer — ikke bare lavere watt.",
    examStrategy: {
      lookFor: "Hytta tom, spare strøm, ikke fryse — programmerbar termostat/bortemodus.",
      keywords: "programmerbar, bortesenkning, natt, setpunkt, ankomst",
      traps: "merkebytte, KNX, høyere setpunkt",
      elimination: "Steg 1: Tom bygg → senk når unødvendig. Steg 2: Strikk KNX og høyere temp. Steg 3: Velg tidsprogram.",
    },
  },

  VV14: {
    questionFocus:
      "Scenarioet tester natt senking i bolig: gammel termostat uten klokke holder 22 °C hele døgnet — anbefaling er programmerbar termostat med natt senking.",
    concept:
      "Konstant 22 °C hele døgnet gir unødvendig oppvarming om natten når husstanden sover og komfortkrav er lavere. Programmerbar termostat med natt senking (lavere setpunkt natt) reduserer timer med full effekt — K06 uten kWh-regning. Skilt fra VV02 (varmetap/atferd) og VV13 (hytte bortemodus). Lavere watt på ovn endrer ikke at termostaten holder 22 °C døgnet rundt.",
    whyCorrect:
      "Riktig svar anbefaler programmerbar termostat med natt senking — lavere setpunkt når husstanden sover. Dette adresserer eierens klage (for varmt om natten) og spareønske uten å fryse om morgenen. Styring, ikke større/l mindre ovn.",
    practical:
      "Montøren bytter gammel termostat uten klokke med programmerbar modell. Han setter 22 °C dag/kveld og 18–19 °C natt, forklarer at ovnen slipper å gå fullt når soverommet ikke trenger maks komfort. Han regner ikke ukeforbruk i kWh.",
    examTrap:
      "Kandidater velger lavere watt ovn, kWh-regning eller KNX. «Lavere watt = mindre strøm automatisk» er feil når termostaten holder samme setpunkt.",
    correctNote:
      "Programmerbar termostat med natt senking — K06 via styring i bolig.",
    wrong: {
      A: "Lavere watt panelovn brukes fortsatt fullt til setpunkt nås — termostat uten klokke holder 22 °C uansett watt. Styring er løsningen.",
      C: "kWh-regning for ukeforbruk er modulgrense — spørsmålet handler om natt senking, ikke regning.",
      D: "KNX/DALI er ikke eneste løsning — enkel programmerbar termostat er normalt pensum i bolig.",
    },
    rule: "22 °C døgnet rundt = sløsing. Natt senking via programmerbar termostat.",
    examStrategy: {
      lookFor: "Gammel termostat, 22 °C hele døgnet, for varmt om natten — natt senking.",
      keywords: "programmerbar, natt senking, klokke, setpunkt, sover",
      traps: "lavere watt, kWh, KNX eneste",
      elimination: "Steg 1: Konstant temp → tidsprogram. Steg 2: Strikk watt og regning. Steg 3: Velg natt senking.",
    },
  },

  VV15: {
    questionFocus:
      "Eksamensspørsmål-stil: påstand om KNX-termostat som standard i hytte — riktig svar er at enkel termostat er normalt pensum, KNX er modulgrense.",
    concept:
      "ELE3030 varme-ventilasjon dekker enkel termostat, viftebryter, gulvføler og tidsur — ikke KNX, DALI eller bus-systemer. KNX-termostat i hytte er mulig i praksis, men ikke påkrevd i TEK17 og ikke pensum. DALI styrer belysning, ikke gulvvarme som standard. Modulgrense-distraktorer testes for å eliminere feil svar.",
    whyCorrect:
      "Riktig svar sier nei — enkel termostat og viftebryter er normalt pensum; KNX/DALI er modulgrense. K05 forståelse av hva montøren faktisk møter og installerer på ELE3030-nivå, ikke avansert automasjon.",
    practical:
      "Montøren installerer enkel termostat og viftebryter på hytte — standard løsning. KNX tilbys ikke som «påkrevd» og er utenfor pensum. Han dokumenterer enkel styring.",
    examTrap:
      "Kandidater tror KNX er påkrevd i TEK17 eller at DALI styrer gulvvarme. Bus-programmering for panelovn er modulgrense.",
    correctNote:
      "Enkel termostat er pensum — KNX/DALI er modulgrense, ikke standard krav.",
    wrong: {
      A: "KNX er ikke påkrevd i TEK17 for bolig — distraktor som tester modulgrense.",
      B: "DALI styrer belysning — ikke gulvvarme som standard. Feil system og modulgrense.",
      D: "Montør må ikke alltid programmere bus for panelovn — enkel termostat er normalt.",
    },
    rule: "Pensum = enkel termostat/vifte. KNX/DALI = modulgrense.",
    examStrategy: {
      lookFor: "«KNX standard», «påkrevd», «utdatert enkel» — modulgrense eliminering.",
      keywords: "enkel termostat, normalt pensum, modulgrense, ikke påkrevd",
      traps: "TEK17 KNX, DALI gulvvarme, bus alltid",
      elimination: "Steg 1: Er KNX pensum? Nei → modulgrense. Steg 2: Strikk TEK17 og DALI. Steg 3: Velg enkel styring.",
    },
  },

  VV16: {
    questionFocus:
      "Feilsøking gulvvarme: setpunkt 20 °C, romføler 22 °C, ingen call for varme — første vurdering er normal regulering, ikke kabelbrudd.",
    concept:
      "Termostat sammenligner setpunkt med romtemperatur. Når romtemp (22 °C) er over setpunkt (20 °C), er det ingen behov for tilført varme — systemet regulerer korrekt av. Eier opplever «virker ikke» kan skyldes forventning om varmere gulv, feil følerplassering eller tidsprogram — ikke nødvendigvis kabelbrudd. Systematisk feilsøking: les termostat, sjekk føler og program før kostbar utskifting.",
    whyCorrect:
      "Riktig svar sier termostat har oppnådd setpunkt — normal regulering; sjekk tidsprogram/føler før kabelbytte. K05 systematisk feilsøking: symptom (ingen varme) forklares av reguleringslogikk, ikke automatisk kabelbrudd.",
    practical:
      "Montøren leser termostat: setpunkt 20, rom 22, ingen call. Han forklarer eier at systemet ikke skal varme når rommet er varmere enn ønsket. Han sjekker tidsprogram, følerplassering og gulvføler før han bestiller nytt gulv.",
    examTrap:
      "Kandidater velger kabelbrudd, Ib-regning eller varmepumpe når romtemp over setpunkt er oppgitt — klassisk L5-felle.",
    correctNote:
      "Romtemp over setpunkt → normal regulering. Sjekk program/føler før kabelbytte.",
    wrong: {
      A: "Kabelbrudd uten videre sjekk er forhastet når termostat viser romtemp over setpunkt — ingen call for varme er forventet oppførsel.",
      B: "Ib-regning er modulgrense og svarer ikke på hvorfor termostaten ikke kaller for varme.",
      C: "Varmepumpe er irrelevant for elektrisk gulvvarme-feilsøking — feil system.",
    },
    rule: "Romtemp > setpunkt → ingen varme. Sjekk termostat før kabel.",
    examStrategy: {
      lookFor: "«Virker ikke», setpunkt 20, rom 22, ingen call — regulering før kabel.",
      keywords: "oppnådd setpunkt, romføler, normal regulering, tidsprogram, føler",
      traps: "kabelbrudd med en gang, Ib, varmepumpe",
      elimination: "Steg 1: Les termostat. Rom > setpunkt? Normal av. Steg 2: Strikk kabel og Ib. Steg 3: Sjekk program/føler.",
    },
  },

  VV17: {
    questionFocus:
      "Scenarioet tester RCD-trip ved gulvvarme: montøren skal stoppe, dokumentere funn og vurdere isolasjonsfeil — ikke bytte RCD alene.",
    concept:
      "Jordfeilbryter som løser ut ved påslag av gulvvarme indikerer lekkasjestrøm — sannsynlig isolasjonsfeil i kabel, skade eller fukt. Å bytte til høyere mA-verdi (30 mA → 300 mA) fjerner symptomet uten å løse faren — ulovlig og farlig. K08 krever dokumentasjon av funn før utbedring. Isolasjonsmåling etter prosedyre tilhører måling-modul, men montøren skal initiere og dokumentere.",
    whyCorrect:
      "Riktig svar: stopp arbeid, dokumenter funn og mistenkt isolasjonsfeil, mål isolasjon etter prosedyre — ikke bytt RCD alene. K08 dokumentasjon + K05 sikkerhet. Symptom→årsak, ikke symptom→maskering.",
    practical:
      "RCD tripper ved gulvvarme på bad. Montøren stopper, noterer symptom i rapport, avviser «bytt til 30 mA»-forslag fra forrige montør, planlegger isolasjonsmåling etter maaling-feilsoking-prosedyre. Han dokumenterer funn før utbedring.",
    examTrap:
      "Kandidater velger bytte RCD til 300 mA, cos φ-regning eller kanaldimensjonering — farlig feil som maskerer isolasjonsfeil.",
    correctNote:
      "Stopp, dokumenter, mistenk isolasjonsfeil — mål isolasjon. Ikke bytt RCD alene.",
    wrong: {
      B: "Bytte RCD til 300 mA maskerer isolasjonsfeil og reduserer personvern — farlig og feil løsning.",
      C: "cos φ på varmekabel er modulgrense og løser ikke RCD-trip ved isolasjonsfeil.",
      D: "Avtrekkskanaldimensjonering adresserer ikke elektrisk isolasjonsfeil i varmekabel — feil fagområde.",
    },
    rule: "RCD tripper → mistenk isolasjon. Dokumenter — ikke svekk vern.",
    examStrategy: {
      lookFor: "RCD tripper, gulvvarme på, «bytt RCD» — dokumenter isolasjonsfeil.",
      keywords: "stopp, dokumenter, isolasjonsfeil, mål isolasjon, ikke bytt RCD",
      traps: "300 mA RCD, cos φ, kanal",
      elimination: "Steg 1: RCD-trip → isolasjon. Steg 2: Strikk RCD-bytte og VVS. Steg 3: Velg stopp og dokumenter.",
    },
  },

  VV18: {
    questionFocus:
      "Feilsøking stille bad-vifte: første elektriske steg er sjekke sikring, bryter og spenning — systematisk før viftebytte.",
    concept:
      "Stille avtrekksvifte kan skyldes ingen spenning, utløst sikring, feil bryter, løs kobling eller defekt motor. Systematisk feilsøking starter med strømforsyning: sikring, bryter, spenning til motor. m³/h-måling er VVS; COP og KNX er modulgrense. Eiers syn at «luftskifte ikke trengs» endrer ikke at montøren feilsøker elektrisk når vifte er installert.",
    whyCorrect:
      "Riktig svar: sjekk sikring, bryter og spenning — systematisk før viftebytte. K05 symptom → spenning → styring. Bytte vifte uten å sjekke strømforsyning er ineffektivt og dyrt.",
    practical:
      "Bad-vifte stille. Montøren sjekker sikring i tavle, bryter på vegg, spenning ved motor/klemme. Han finner kanskje utløst sikring eller feil bryter — ikke defekt vifte. Han måler ikke m³/h.",
    examTrap:
      "Kandidater hopper til m³/h, COP eller KNX-reset når spørsmålet spør om første elektriske steg.",
    correctNote:
      "Systematisk: sikring, bryter, spenning — før viftebytte.",
    wrong: {
      A: "m³/h med anemometer er VVS/feil modul — første steg for elektriker er strømforsyning.",
      C: "COP på ventilasjonsaggregat er modulgrense og irrelevant for enkel bad-vifte.",
      D: "KNX-gateway reset er modulgrense — bad-vifte har typisk enkel bryter, ikke bus.",
    },
    rule: "Stille vifte → sjekk strøm først. Sikring, bryter, spenning.",
    examStrategy: {
      lookFor: "Stille vifte, feilsøk elektrisk, første steg — spenning før bytte.",
      keywords: "sikring, bryter, spenning, systematisk, motor",
      traps: "m³/h, COP, KNX",
      elimination: "Steg 1: Elektrisk feilsøking → strøm. Steg 2: Strikk VVS og bus. Steg 3: Velg sikring/bryter/spenning.",
    },
  },

  VV19: {
    questionFocus:
      "«Hvilken påstand er feil?» — feil påstand er at elektriker dimensjonerer luftmengde i m³/h for boligaggregat.",
    concept:
      "Varmegjenvinning reduserer varmetap via avtrekksluft — riktig prinsipp. Gulvvarme i bad krever typisk termostat med gulvføler — riktig. Balansert ventilasjon har både tilluft og avtrekk — riktig. Elektriker dimensjonerer ikke luftmengde i m³/h — det er VVS. Klassisk L6 «feil påstand»-oppgave som tester modulgrense.",
    whyCorrect:
      "Riktig svar er påstand C — den er feil. Elektriker kobler aggregat og forstår prinsipper, men m³/h-dimensjonering tilhører VVS. A, B og D er korrekte prinsipper som distraktorer hvis kandidaten leter feil.",
    practical:
      "Montøren kobler boligaggregat og koordinerer med VVS som har dimensjonert luftmengder. Han regner ikke m³/h selv — han kjenner modulgrensen.",
    examTrap:
      "Kandidater velger A, B eller D som «feil» fordi de høres «for absolutte» ut — men C er den faktisk feil påstanden om rollefordeling.",
    correctNote:
      "Feil påstand: elektriker dimensjonerer m³/h — det er VVS.",
    wrong: {
      A: "Varmegjenvinning kan redusere varmetap via avtrekksluft — dette er riktig prinsipp, ikke feil påstand.",
      B: "Gulvvarme i bad krever typisk termostat med gulvføler — riktig standardløsning, ikke feil.",
      D: "Balansert ventilasjon har både tilluft og avtrekk — korrekt definisjon, ikke feil påstand.",
    },
    rule: "m³/h = VVS. Elektriker kobler — dimensjonerer ikke luftmengde.",
    examStrategy: {
      lookFor: "«Hvilken påstand er feil?» — modulgrense m³/h og rollefordeling.",
      keywords: "feil påstand, m³/h, VVS, elektriker kobler",
      traps: "velge riktig prinsipp som «feil» fordi det høres absolutt ut",
      elimination: "Steg 1: Les alle fire. Steg 2: Hvilken bryter modulgrense? m³/h = VVS. Steg 3: Velg C.",
    },
  },

  VV20: {
    questionFocus:
      "Integrert bad-scenario: gulvvarme, avtrekksvifte, gulvføler — best K06-tiltak uten regning er tidsprogram på gulvvarme og vifte ved behov, ikke max drift 24/7.",
    concept:
      "Lavt forbruk og godt inneklima krever smart drift: gulvvarme med tidsprogram (ikke max 24/7), avtrekksvifte ved fukt/behov (ikke konstant). Termostat med gulvføler regulerer temp; tidsprogram reduserer unødvendige timer. KNX, kanalberegning og varmepumpe-COP er modulgrense-distraktorer. Integrert L6-scenario binder L2–L5-prinsipper.",
    whyCorrect:
      "Riktig svar: tidsprogram på gulvvarme + avtrekksvifte ved behov/fukt — ikke max drift 24/7. K06 energiøkonomi og inneklima uten regning. Dokumentasjon (K08) ved utførelse er god praksis, men MCQ-fasit peker på driftstiltak.",
    practical:
      "Montøren setter tidsprogram på gulvvarme (senk natt), kobler vifte med fukt- eller tidsstyring, justerer gulvføler. Eier får lavere forbruk og mindre fukt — uten KNX eller kanalberegning.",
    examTrap:
      "Kandidater velger KNX, kanal 160 mm eller varmepumpe COP — alle modulgrense når spørsmålet spør om best K06-tiltak for integrert bad.",
    correctNote:
      "Tidsprogram gulvvarme + vifte ved behov — K06 uten max drift 24/7.",
    wrong: {
      A: "KNX-programmering er ikke påkrevd — modulgrense. Enkel tidsprogram og fuktstyring er pensum.",
      B: "Kanal 160 mm og trykkfall er VVS — ikke K06-tiltak for elektriker i integrert bad-scenario.",
      C: "Varmepumpe COP er modulgrense — scenarioet har gulvvarme og avtrekksvifte, ikke varmepumpevalg.",
    },
    rule: "Bad: tidsprogram varme + vifte ved fukt. Ikke max 24/7.",
    examStrategy: {
      lookFor: "Integrert bad, lavt forbruk, inneklima — tidsprogram og behovsstyring.",
      keywords: "tidsprogram, avtrekksvifte, fukt, ikke max 24/7, K06",
      traps: "KNX, kanal, varmepumpe COP",
      elimination: "Steg 1: K06 uten regning → styring. Steg 2: Strikk KNX, kanal, COP. Steg 3: Velg tidsprogram + vifte ved behov.",
    },
  },
};
