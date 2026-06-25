/** Phase 2 Varme og ventilasjon — quiz explanations VV01–VV10 */

export const EXPLANATIONS_PART1 = {
  VV01: {
    questionFocus:
      "Scenarioet tester forståelse av varmeoverføring og varmetap: hvorfor en panelovn på full effekt likevel kan gi kalde soner ved vindu, og at større watt alene ikke løser komfortproblemet.",
    concept:
      "Panelovn varmer primært via konveksjon — varm luft stiger og sirkulerer i rommet. Vinduer har høyt varmetap: kald overflate, trekk og strålingskjøling mot glass gir kalde soner selv når lufttemperaturen midt i rommet er akseptabel. Ovnens plassering avgjør hvor varm luft leveres; sentral plassering langt fra vindu gir dårlig varmedekning ved yttervegg. Større effekt uten bedre plassering eller tilleggstiltak øker bare energiforbruket uten å fjerne kalde soner ved vinduet.",
    whyCorrect:
      "Riktig svar kobler konveksjon i luft med varmetap ved vindu og peker på plassering og tilleggstiltak fremfor bare større ovn. Ovnen gjør jobben den er designet for — varmer luft — men varmetap ved vindu skaper lokale kalde soner uavhengig av merkeeffekt. Montøren skal forklare fysikken og anbefale realistiske tiltak: bedre plassering, supplerende varme ved vindu, eller bygningsmessige grep — ikke bare «skru opp watt».",
    practical:
      "Montøren befaring stue med 2000 W panelovn midt på vegg. Han måler ikke Ib først — han observerer plassering, vindusareal og klager. Han forklarer eier at ovnen varmer luft via konveksjon, men vinduet tapper varme raskere enn luften når den når glasset. Han anbefaler flytting nærmere kalde soner eller tilleggsvarme ved vindu, og eventuelt tettere vinduer — ikke automatisk større ovn.",
    examTrap:
      "Kandidater velger større watt, varmepumpe med COP, eller gulvvarme som eneste løsning når spørsmålet handler om varmeoverføring og plassering. COP og kWh-regning er modulgrense — fokus er konveksjon versus varmetap ved vindu.",
    correctNote:
      "Treffer konveksjon, varmetap ved vindu og at større ovn alene ikke løser kalde soner uten plassering og tilleggstiltak.",
    wrong: {
      B: "Varmepumpe og COP hører til annet pensum. Spørsmålet handler om panelovn, konveksjon og varmetap — ikke kuldekjøring eller effektivitetsberegning.",
      C: "2000 W er effekt, ikke energi per dag. Watt og kilowattimer forveksles ofte — dette er modulgrense mot vekselstrøm-modulen, og sier ingenting om kalde soner ved vindu.",
      D: "Panelovn er ikke ulovlig i stue. Gulvvarme er ett alternativ blant flere — spørsmålet krever forklaring av varmeoverføring, ikke erstatning av hele varmesystemet.",
    },
    rule: "Konveksjon varmer luft — varmetap ved vindu gir kalde soner. Større watt alene ≠ bedre komfort.",
    examStrategy: {
      lookFor: "Panelovn på full effekt, kalde vinduer, sentral plassering — fysikk og plassering, ikke større watt.",
      keywords: "konveksjon, varmetap, vindu, plassering, tilleggstiltak",
      traps: "COP/varmepumpe, W=kWh per dag, «gulvvarme eneste løsning»",
      elimination: "Steg 1: Er det varmeoverføring? Ja → konveksjon + varmetap. Steg 2: Strikk COP og kWh-regning. Steg 3: Strikk «ulovlig panelovn». Steg 4: Velg plassering og tilleggstiltak.",
    },
  },

  VV02: {
    questionFocus:
      "Scenarioet tester energiøkonomi og fornuftig drift: åpen ytterdør gir stort varmetap mens panelovn går på full effekt — hva er riktig råd uten kWh-regning.",
    concept:
      "Varmetap skjer raskt når ytterdør eller vindu står åpent — varm luft strømmer ut og kald luft strømmer inn. Panelovn på full effekt mot åpent varmetap er direkte energisløsing: ovnen jobber mot uendelig tap uten å oppnå komfort. K06 handler om å unngå unødvendig drift og kombinere fornuftig atferd med styring. Setpunkt og termostat kan redusere effekt når rommet er varmt nok, men grunnregelen er å stenge varmetap før man «skruer opp».",
    whyCorrect:
      "Riktig svar prioriterer å stenge dør/vindu og vurdere setpunkt og styring — unngå full varme samtidig som stort varmetap. Dette er K06-prinsippet om energiøkonomi uten regning: reduser tap og unødvendig drift før du bytter utstyr eller regner forbruk. Montøren skal gi praktisk råd eieren kan følge umiddelbart.",
    practical:
      "Montøren besøker stue vinterkveld: ytterdør står åpen, 2000 W panelovn på maks. Han forklarer at varmen «forsvinner ut» fordi varmetapet er enormt — ovnen kan ikke vinne mot åpen dør. Han ber eier stenge dør, senke unødvendig effekt og sjekke termostatinnstillinger. Han anbefaler ikke varmepumpe eller kWh-kalkulator som første tiltak.",
    examTrap:
      "Kandidater hopper til varmepumpe, kWh-regning eller gulvvarme når spørsmålet eksplisitt handler om atferd og varmetap. «Varmen forsvinner ut» er hint om infiltrasjon — løsningen er stenge tapet, ikke regne eller bytte system.",
    correctNote:
      "Adresserer varmetap direkte og anbefaler setpunkt/styring — K06 uten kWh-regning.",
    wrong: {
      A: "Varmepumpe og COP er modulgrense. Spørsmålet handler om åpen dør og panelovn på full effekt — løsningen er redusere varmetap, ikke bytte varmekilde.",
      C: "kWh-regning for kvelden tilhører vekselstrøm-modulen. Spørsmålet tester komfort og fornuftig drift, ikke enhetsforveksling eller dimensjonering.",
      D: "Gulvvarme som eneste komfortløsning ignorerer at grunnproblemet er åpent varmetap. Ingen varmesystem vinner effektivt mot åpen ytterdør.",
    },
    rule: "Stort varmetap + full ovn = sløsing. Steng tapet først — deretter styring.",
    examStrategy: {
      lookFor: "Åpen dør/vindu + full ovn + klage om kalde soner — atferd og varmetap, ikke regning.",
      keywords: "steng dør, varmetap, setpunkt, styring, unngå full varme",
      traps: "COP, kWh-regning, gulvvarme som eneste svar",
      elimination: "Steg 1: Er varmetapet åpenbart? Ja → steng først. Steg 2: Strikk regning og COP. Steg 3: Velg fornuftig drift og styring.",
    },
  },

  VV03: {
    questionFocus:
      "Spørsmålet tester om kandidaten kan skille varmeoverføringsmåter: gulvvarme via ledning versus panelovn via konveksjon i samme rom.",
    concept:
      "Tre varmeoverføringsmåter: ledning gjennom fast materiale, konveksjon via bevegelig luft/væske, og stråling som elektromagnetiske bølger mot flater og personer. Gulvvarme overfører varme fra varmekabel gjennom såle og flis til føttene — primært ledning. Panelovn varmer luft som stiger og sirkulerer — dominerende konveksjon. Infrarød panelovn bruker stråling, men vanlig panelovn er konveksjonsdominert. Forskjellen forklarer hvorfor gulvvarme føles annerledes enn veggovn.",
    whyCorrect:
      "Riktig svar skiller ledning (gulvvarme gjennom gulv/såle) fra konveksjon (panelovn i luft). Dette er kjernestoff L1 med felt-eksempler montøren møter daglig. Kunden opplever varme annerledes fordi varmen leveres via ulike fysikk — ikke fordi effekten er forskjellig.",
    practical:
      "Kunde spør hvorfor gulvvarme føles «mykere» enn panelovn. Montøren forklarer at gulvvarme varmer via ledning gjennom flis og såle — varme kommer fra under føttene. Panelovn varmer luft som stiger, gir rask lufttemperatur men kalde gulv. Han unngår COP eller watt-diskusjon — fokus er varmeoverføring.",
    examTrap:
      "Kandidater tror gulvvarme varmer med stråling som infrarød ovn, eller at begge bruker kun konveksjon. COP-distraktor tester modulgrense — varmepumpe har ingenting med varmeoverføringsmåte å gjøre.",
    correctNote:
      "Korrekt skille ledning (gulvvarme) og konveksjon (panelovn) med felt-eksempler.",
    wrong: {
      A: "Gulvvarme er ikke primært stråling — den overfører varme via ledning gjennom gulv og såle. Stråling er typisk for infrarød panelovn, ikke standard gulvvarme.",
      B: "Begge systemer er ikke identiske. Panelovn dominerer konveksjon; gulvvarme dominerer ledning — det er nettopp forskjellen kunden opplever.",
      D: "Varmepumpens COP avgør energieffektivitet av varmekilden, ikke hvordan varme overføres til rommet via gulv versus ovn.",
    },
    rule: "Gulvvarme = ledning · Panelovn = konveksjon · Infrarød = stråling.",
    examStrategy: {
      lookFor: "Sammenligning gulvvarme vs panelovn — varmeoverføringsmåter, ikke effekt eller COP.",
      keywords: "ledning, konveksjon, gulv, såle, luft, panelovn",
      traps: "«begge konveksjon», stråling for gulvvarme, COP",
      elimination: "Steg 1: Gulvvarme → ledning gjennom materiale. Steg 2: Panelovn → konveksjon i luft. Steg 3: Strikk COP og «ingen forskjell».",
    },
  },

  VV04: {
    questionFocus:
      "Scenarioet tester brannsikkerhet ved panelovn: for liten avstand til brennbart materiale (gardin) — montørens prioritet er fysisk sikkerhet, ikke dimensjonering.",
    concept:
      "Panelovn produserer høy overflatetemperatur og varm luft som stiger. Produsentkrav og NEK 400 stiller krav til fri avstand til brennbart materiale — typisk minimum 30 cm til gardin, møbler og lignende. Gardin 15 cm fra ovnstoppen som nesten berører ovnen er alvorlig brannrisiko uansett hvor lenge det «har gått slik». K05 krever at montøren prioriterer sikkerhet og informerer eier om risiko og korrekt plassering.",
    whyCorrect:
      "Riktig svar krever økt avstand til brennbart / flytting av ovn eller gardin — brannsikkerhet og produsentkrav. Dette er montørens faglige plikt ved befaring: stoppe farlig drift og anbefale utbedring umiddelbart. Watt, Ib og KNX er irrelevante når fysisk brannfare er identifisert.",
    practical:
      "Montøren ser gardin nesten berørende 2000 W panelovn. Han dokumenterer funn, informerer eier om brannfare og anbefaler flytte gardin eller ovn til produsentens minsteavstand. Han utfører ikke annet arbeid før sikkerhetsrisiko er adressert — uansett at eier sier det har gått i årevis.",
    examTrap:
      "Kandidater velger Ib-beregning, lavere watt eller KNX når scenarioet eksplisitt beskriver brannfare ved avstand. Lavere watt fjerner ikke brannrisiko ved kontakt med brennbart materiale.",
    correctNote:
      "Prioriterer brannsikkerhet og produsentkrav for avstand til brennbart — K05.",
    wrong: {
      A: "Ib-beregning og B10 er dimensjonering fra installasjon/vern-modulen — irrelevant når gardin nesten berører ovnen. Brannsikkerhet kommer først.",
      B: "Lavere watt gjør ikke 15 cm avstand til gardin trygg. Brannrisiko ved brennbart materiale avhenger av temperatur og avstand — ikke bare merkeeffekt.",
      C: "KNX-styring løser ikke fysisk brannfare. Smart styring erstatter ikke krav til fri avstand til gardin og møbler.",
    },
    rule: "Panelovn + brennbart = avstand etter produsent. Brannsikkerhet før dimensjonering.",
    examStrategy: {
      lookFor: "Gardin nær ovn, liten avstand, «gått i årevis» — brannsikkerhet og avstand.",
      keywords: "avstand, brennbart, gardin, flytt, produsentkrav, brann",
      traps: "Ib-regning, lavere watt, KNX",
      elimination: "Steg 1: Er det brannfare? Ja → avstand/flytting. Steg 2: Strikk Ib og KNX. Steg 3: Strikk «lavere watt løser det».",
    },
  },

  VV05: {
    questionFocus:
      "Scenarioet tester regler for varmekabel: klipping og uautorisert skjøting er forbudt uten produsentgodkjenning og NEK 400-7-712.",
    concept:
      "Varmekabel er fabrikklaget med bestemt lengde og motstand. Klipping endrer elektriske egenskaper og kan skape hotspots, brannfare og garantitap. Skjøting krever produsentgodkjent metode og ofte spesialboks — vanlig koblingsboks uten godkjenning er ikke tillatt. NEK 400-7-712 regulerer varmekabel i gulv og frostbeskyttelse. Montøren må følge produsent og norm — ikke «tilpasse» kabelen på stedet.",
    whyCorrect:
      "Riktig svar sier klipping/skjøting kun etter produsent og NEK 400-7-712 — lærlingens handling er feil. Dette er klassisk K05-feil på prøve: kreativ tilpasning av varmekabel uten faglig grunnlag. Riktig løsning er bestille riktig lengde eller bruke godkjent skjøtesystem.",
    practical:
      "Lærling klipper varmekabel og skjøter i vanlig boks. Montøren stopper arbeidet, forklarer at kabelen ikke kan klippes vilkårlig, og bestiller riktig lengde eller produsentgodkjent skjøt. Han dokumenterer avvik og sikrer at feil kabel ikke legges i gulv.",
    examTrap:
      "Kandidater godtar IP44-boks eller Ib-regning etter kortere kabel — dette endrer ikke at uautorisert klipping er forbudt. «Termostat unødvendig» er også feil — gulvvarme krever regulering.",
    correctNote:
      "Klipping og uautorisert skjøting er forbudt — kun etter produsent og NEK 400-7-712.",
    wrong: {
      B: "IP44 beskytter mot fukt i boks — det gjør ikke uautorisert skjøting tillatt. Godkjenning handler om produsentmetode og norm, ikke bare kapslingsklasse.",
      C: "Ib-regning etter kortere kabel er modulgrense og løser ikke at klipping i seg selv er forbudt uten godkjenning.",
      D: "Gulvvarme krever termostat med gulvføler — kortere kabel endrer ikke dette kravet. Regulering er nødvendig uansett lengde.",
    },
    rule: "Varmekabel klippes ikke vilkårlig — følg produsent og NEK 400-7-712.",
    examStrategy: {
      lookFor: "Klipping, skjøting, vanlig koblingsboks — varmekabelregler, ikke dimensjonering.",
      keywords: "klipping, skjøting, produsent, NEK 400-7-712, feil",
      traps: "IP44 OK, Ib på nytt, termostat unødvendig",
      elimination: "Steg 1: Klipping uten godkjenning? Feil. Steg 2: Strikk IP44 og Ib. Steg 3: Velg produsent/norm-krav.",
    },
  },

  VV06: {
    questionFocus:
      "Scenarioet skiller frostbeskyttelse (varmekabel på rør) fra romoppvarming — frostkabel krever egen frosttermostat, ikke romtermostat fra stue.",
    concept:
      "Varmekabel på vannrør i uoppvarmet kjeller er frostbeskyttelse — den skal holde rørtemperaturen over frysepunktet, ikke varme rommet. Frosttermostat (rørtemp) aktiverer kabelen ved lav rørtemperatur uavhengig av stuetemperatur. Romtermostat i stue styrer romoppvarming og har ingen sammenheng med rørtemp i kjeller. Gulvvarme med gulvføler er et tredje system — feil kobling gir enten unødvendig drift eller frostskade.",
    whyCorrect:
      "Riktig svar krever egen frosttermostat (rørtemp) — frostbeskyttelse er ikke romoppvarming. K05 handler om å velge og koble riktig styring til riktig formål. Kobling til stuens romtermostat gir frostskade om vinteren når stua er varm men kjelleren er kald.",
    practical:
      "Montøren planlegger frostkabel på vannrør i kjeller. Eier vil spare kostnad med stuens termostat. Montøren installerer egen frosttermostat på røret, kobler kabelen riktig og dokumenterer at systemet er frostbeskyttelse — ikke del av romoppvarming.",
    examTrap:
      "Kandidater tror én termostat styrer alt, eller kobler frostkabel til gulvføler i gang. Avtrekkskanal-dimensjonering er VVS-distraktor — irrelevant for frostkabel.",
    correctNote:
      "Frostbeskyttelse krever egen frosttermostat (rørtemp) — ikke romtermostat fra stue.",
    wrong: {
      A: "Romtermostat i stue styrer stuens oppvarming — den registrerer ikke rørtemp i kjeller og kan la frostkabel være av når rør fryser.",
      C: "Gulvvarme med gulvføler er romoppvarming — helt annet system enn frostkabel på rør. Feil kobling gir feil funksjon.",
      D: "Avtrekkskanaldimensjonering er VVS og modulgrense — ikke relevant for valg av termostat til frostkabel.",
    },
    rule: "Frostkabel på rør = frosttermostat. Romtermostat styrer rom — ikke rør.",
    examStrategy: {
      lookFor: "Varmekabel på rør, kjeller, stuens termostat — frostbeskyttelse vs romoppvarming.",
      keywords: "frosttermostat, rørtemp, frostbeskyttelse, ikke romoppvarming",
      traps: "én termostat for alt, gulvføler, kanaldimensjonering",
      elimination: "Steg 1: Hva er formålet? Frostbeskyttelse → frosttermostat. Steg 2: Strikk romtermostat og gulvvarme. Steg 3: Strikk VVS.",
    },
  },

  VV07: {
    questionFocus:
      "Scenarioet tester typisk korrekt gulvvarmesystem i bad: varmekabel, termostat med gulvføler og egnet såle/isolasjon.",
    concept:
      "Gulvvarme under flis i bad består av varmekabel (eller mat), termostat med gulvføler for å begrense gulvtemperatur, egnet sålemasse og isolasjon under for å lede varme oppover. Termostat er ikke valgfritt — den regulerer både komfort og sikkerhet mot overoppheting. Dimensjonering av kurs og Ib tilhører installasjon-modulen — varme-ventilasjon eier systemforståelsen. Panelovn under servant og DALI-gateway er feil løsninger for våtromsgulv.",
    whyCorrect:
      "Riktig svar beskriver varmekabel + termostat med gulvføler + egnet såle/isolasjon — standard korrekt system montøren planlegger. K05 krever forståelse av hele kjeden, ikke bare kabel i gulv. Gulvføler begrenser gulvtemp og gir trygg drift i våtrom.",
    practical:
      "Montøren planlegger nytt bad med gulvvarme. Han spesifiserer varmekabel etter produsent, termostat med gulvføler, isolasjon under gulv og såle egnet for flis. Han peker dimensjonering av kurs til installasjon-modulen og dokumenterer systemtype og effekt.",
    examTrap:
      "Kandidater velger varmekabel alene uten termostat, panelovn under servant, eller DALI-gateway. «Enklere» løsninger som panelovn i våtrom er feil for gulvvarme-scenario.",
    correctNote:
      "Typisk korrekt system: varmekabel, termostat med gulvføler, egnet såle/isolasjon.",
    wrong: {
      A: "Varmekabel alene uten termostat gir uregulert drift — risiko for overoppheting og høyt forbruk. Termostat med gulvføler er standard, ikke valgfritt.",
      B: "Panelovn under servant er ikke gulvvarme under flis — spørsmålet handler om planlegging av gulvvarmesystem i bad.",
      D: "DALI-gateway styrer belysning — ikke gulvtemperatur. KNX/DALI er modulgrense for denne modulen.",
    },
    rule: "Gulvvarme bad = kabel + termostat/gulvføler + såle/isolasjon.",
    examStrategy: {
      lookFor: "Nytt bad, gulvvarme under flis — komplett system, ikke enkeltdeler.",
      keywords: "varmekabel, termostat, gulvføler, såle, isolasjon",
      traps: "kabel alene, panelovn, DALI",
      elimination: "Steg 1: Gulvvarme → kabel + regulering. Steg 2: Strikk panelovn og DALI. Steg 3: Velg komplett system.",
    },
  },

  VV08: {
    questionFocus:
      "Scenarioet tester modulgrense: ved dokumentasjon av varmeanlegg er prioritet systemtype, termostat/føler og effekt — ikke Ib-beregning som hovedoppgave.",
    concept:
      "Varme-ventilasjon-modulen eier forståelse av varmesystemer, styring og dokumentasjon på oversiktsnivå. Dimensjonering (Ib, sum watt → kurs) tilhører installasjon og vekselstrøm. K08 krever at montøren dokumenterer hva som er installert: systemtype (panelovn, gulvvarme), effekt, termostat/føler-type. Lærlingen som starter med «tåler 10 A kurs?» hopper over modulens pensum og inn i annen modul.",
    whyCorrect:
      "Riktig svar prioriterer identifisere systemtype, termostat/føler og dokumentere effekt og type — dimensjonering pekes til installasjon/vekselstrøm. Dette er modulgrense-eksempel: quiz i varme-ventilasjon tester systemforståelse og K08-dokumentasjon, ikke Ib-regning.",
    practical:
      "Lærling dokumenterer hytte med panelovn og gulvvarme. Formann retter: først noter systemtype, effekt (2000 W + 500 W), termostat med gulvføler på bad, enkel termostat på stue. Deretter pekes Ib-beregning til riktig modul — ikke som første steg i varme-ventilasjon-dokumentasjon.",
    examTrap:
      "Kandidater velger full Ib-beregning, COP eller kanaldimensjonering når spørsmålet eksplisitt spør om pensum-prioritet for varme-ventilasjon. Alle tre er modulgrense-distraktorer.",
    correctNote:
      "Modulgrense: dokumenter systemtype, termostat/føler og effekt — dimensjonering til annen modul.",
    wrong: {
      A: "Full Ib-beregning er hovedoppgave i installasjon/vekselstrøm — ikke varme-ventilasjon-pensum ved dokumentasjon av systemtype.",
      B: "COP på varmepumpe er utenfor modulen og irrelevant når anlegget er panelovn og gulvvarme.",
      C: "Avtrekkskanaldimensjonering er VVS — ikke elektrikerens hovedoppgave i varme-ventilasjon ved dokumentasjon av varme.",
    },
    rule: "Varme-ventilasjon = system og dokumentasjon. Ib/COP/kanal = annen modul.",
    examStrategy: {
      lookFor: "«Prioritet for pensum», dokumentasjon, panelovn + gulvvarme — modulgrense.",
      keywords: "systemtype, termostat, føler, dokumenter, effekt, dimensjonering pekes bort",
      traps: "Ib-beregning, COP, kanaldimensjonering",
      elimination: "Steg 1: Hvilken modul? Varme-ventilasjon → system/dokumentasjon. Steg 2: Strikk Ib, COP, kanal. Steg 3: Velg identifiser og dokumenter.",
    },
  },

  VV09: {
    questionFocus:
      "Scenarioet tester elektrikerens relevante tiltak ved fukt/mugg på bad uten mekanisk avtrekk: mekanisk avtrekk og tilluftvei.",
    concept:
      "Bad produserer mye fukt ved dusj og vask. Uten mekanisk avtrekk står fukt igjen — kondens på speil og mugg i hjørner. Elektrikerens tiltak er installere/koble mekanisk avtrekksvifte riktig, sikre tilluft via ventil eller spalte. Fukt må transporteres ut — varme alene løser ikke fuktproblemet. Luftmengdeberegning i m³/h er VVS; varmepumpe-COP er modulgrense.",
    whyCorrect:
      "Riktig svar anbefaler mekanisk avtrekk koblet riktig og tilluft via ventil/spalte — fukt ut. K05 krever at montøren kjenner sammenhengen ventilasjon–inneklima og kan foreslå riktig elektro-tiltak. Avtrekk alene uten tilluftvei gir dårlig funksjon — begge deler trengs.",
    practical:
      "Montøren befaring bad med kondens og mugg, lite vindu, ingen vifte. Han anbefaler mekanisk avtrekksvifte med fuktstyring eller tidsprogram, sikrer tilluft via dørspalte eller ventil, og kobler vifte etter norm. Han regner ikke m³/h — det er VVS.",
    examTrap:
      "Kandidater velger m³/h-beregning, varmepumpe uten avtrekk, eller «tilluft unødvendig». Fukt krever avtrekk og luftvei — COP fjerner ikke fukt uten mekanisk ventilasjon.",
    correctNote:
      "Mekanisk avtrekk + tilluftvei er montørens relevante tiltak mot fukt og dårlig inneklima.",
    wrong: {
      B: "Luftmengdeberegning i m³/h er VVS-prosjektering — ikke elektrikerens standardoppgave på pensum-nivå i denne modulen.",
      C: "Varmepumpe med høy COP varmer luft men fjerner ikke fukt uten avtrekk. Fuktproblemet krever mekanisk ventilasjon.",
      D: "Tilluft er nødvendig for at avtrekk skal fungere — uten tilluftvei blir avtrekk ineffektivt og kan skape undertrykk.",
    },
    rule: "Fukt på bad → mekanisk avtrekk + tilluftvei. Varme alene fjerner ikke fukt.",
    examStrategy: {
      lookFor: "Kondens, mugg, bad uten vifte — avtrekk og inneklima, elektriker-tiltak.",
      keywords: "mekanisk avtrekk, tilluft, fukt ut, vifte",
      traps: "m³/h-regning, varmepumpe, tilluft unødvendig",
      elimination: "Steg 1: Fuktproblem → avtrekk. Steg 2: Strikk regning og COP. Steg 3: Velg vifte + tilluft.",
    },
  },

  VV10: {
    questionFocus:
      "Scenarioet tester definisjon av balansert ventilasjon og rollefordeling: tilluft og avtrekk koordinert, elektriker kobler aggregat.",
    concept:
      "Balansert ventilasjon betyr at tilluft og avtrekk er planlagt og koordinert — ikke tilfeldig via sprekker. Boligaggregat med varmegjenvinning leverer filtrert tilluft og tar ut avtrekksluft kontrollert. Elektriker kobler aggregat, motorer og styring; VVS dimensjonerer kanaler og luftmengder. Kun avtrekksvifte på bad uten tilluftsplan er ikke balansert. KNX og m³/h-dimensjonering er modulgrense.",
    whyCorrect:
      "Riktig svar beskriver tilluft og avtrekk koordinert med elektriker som kobler aggregat — luftmengde er VVS. K06 forståelse av balansert system uten å regne kanaler. Dette er pensum-nivå definisjon montøren møter i ny bolig.",
    practical:
      "Ny bolig med boligaggregat. Montøren kobler aggregat, sikring, styring og koordinerer med VVS om ferdigstillelse. Han dimensjonerer ikke kanalnett — han forstår at balansert betyr tilluft + avtrekk planlagt sammen.",
    examTrap:
      "Kandidater tror kun avtrekk på bad er nok, eller at elektriker dimensjonerer m³/h. KNX-bus som standard er modulgrense-distraktor.",
    correctNote:
      "Balansert = tilluft og avtrekk koordinert; elektriker kobler, VVS dimensjonerer luftmengde.",
    wrong: {
      A: "Kun avtrekksvifte på bad uten planlagt tilluft er ikke balansert ventilasjon — resten «ordner seg ikke» via sprekker på pensum-nivå.",
      C: "KNX-bus styrer ikke standard boligventilasjon — modulgrense. Enkel termostat og viftebryter er normalt pensum.",
      D: "Elektriker dimensjonerer ikke kanalnett i m³/h — det er VVS. Modulgrense testes eksplisitt.",
    },
    rule: "Balansert = tilluft + avtrekk planlagt. Elektriker kobler — VVS dimensjonerer luft.",
    examStrategy: {
      lookFor: "Boligaggregat, varmegjenvinning, balansert — definisjon og rollefordeling.",
      keywords: "tilluft, avtrekk, koordinert, aggregat, VVS luftmengde",
      traps: "kun avtrekk, KNX, m³/h dimensjonering",
      elimination: "Steg 1: Balansert → begge retninger. Steg 2: Strikk KNX og m³/h. Steg 3: Velg koordinert + rollefordeling.",
    },
  },
};
