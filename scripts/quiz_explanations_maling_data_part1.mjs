/** Phase 2 Måling og feilsøking — quiz explanations M01–M20 (QUIZ_DRAFT_MAALING.md v1.0.0) */

export const EXPLANATIONS_PART1 = {
  M01: {
    whyCorrect:
      "Strømmodul (ampere) har svært lav indre impedans — multimeteret oppfører seg som en nærmest kortslutning når probene kobles parallelt over et spenningspunkt. Ved 230 V på stikkontakt betyr det at store strømmer kan flyte gjennom instrumentet og kursen samtidig. Dette kan ødelegge multimeteret, utløse vern, gi gnist og skadepersonfare. Spenning skal alltid måles i spenningsmodus med høy impedans og parallellkobling — aldri i strømmodul over et live punkt.",
    concept:
      "Multimeterets modus bestemmer hvordan instrumentet kobles inn i kretsen. Spenning (U) måles parallelt — instrumentet «ser» potensialforskjell uten å belaste kretsen merkbart. Strøm (I) måles i serie — kretsen må brytes, og instrumentet har lav impedans slik at strømmen kan flyte gjennom det. Motstand (Ω) brukes på avspent krets. Feil modus er en av de vanligste årsakene til både målefeil og ulykker i praksis og på eksamen.",
    practical:
      "Lærlingen skal sjekke 230 V på stue-stikk. Riktig rutine: velg spenningsmodus AC, sett riktig måleområde (250 V eller auto), koble sort probe til N eller PE som referanse og rød til L — parallelt over stikket. Hadde han brukt strømmodul parallelt, ville vernet sannsynligvis løst umiddelbart og multimeteret tatt skade. Regelen «modus før probene» gjelder alltid.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Kandidater velger «for høy avlesning som ser ut som 400 V» fordi de tror strømmodul «forsterker» spenning. Strømmodul parallelt gir kortslutning, ikke feil spenningsavlesning — faren er lav impedans og høy feilstrøm, ikke feil skala.",
    wrong: {
      B: "Strømmodul parallelt gir ikke «for høy impedans og 0 V» — tvert imot er impedansen ekstremt lav, noe som fører til kortslutningsstrøm, ikke nullavlesning.",
      C: "Spenning kan absolutt måles med multimeter i riktig modus. Påstanden om at spenning «aldri» kan måles med multimeter er grunnleggende feil — spenningsprøver er et supplement ved avspenning, ikke erstatning for multimeter i U-modus.",
      D: "Strømmodul parallelt over 230 V gir ikke «for høy reading som ser ut som 400 V». Instrumentet er ikke designet for parallell spenningsmåling — det kortslutter, det viser ikke feil spenningsverdi.",
    },
    rule: "Modus før probene: U = parallelt/høy Z. I = serie/lav Z. Aldri strømmodul parallelt over spenning.",
    examStrategy: {
      lookFor:
        "Scenario der noen kobler multimeter feil modus parallelt over live punkt. Kandidaten skal identifisere kortslutningsfaren ved lav impedans i strømmodul — ikke spenningsavlesningsfeil.",
      keywords:
        "«A-modus», «parallelt over stikk», «lav impedans», «kortslutning», «modus før probene» peker mot kortslutningsfare.",
      traps:
        "«0 V avlesning» og «400 V feil reading» forveksler strømmodul med spenningsmodus. «Kun spenningsprøver» blander avspenningsrutine med feilsøking av live spenning.",
      elimination:
        "Steg 1: Parallelt + strømmodul = kortslutning. Steg 2: Strikk spenningsavlesningsfeil. Steg 3: Strikk «aldri multimeter for spenning». Steg 4: Velg lav impedans → kortslutning og fare.",
    },
  },

  M02: {
    whyCorrect:
      "Umiddelbar utløsning av B20 på tom kurs — uten tilkoblet last — tyder sterkt på feil i den faste installasjonen: isolasjonssvikt mot jord, kortslutning i kabel/boks, eller skjult defekt som gir feilstrøm ved spenningstilførsel. At det er 230 V L–N ved tavle bekrefter at forsyningen er OK; problemet sitter på kursen. Systematisk eliminasjon ved å koble til én og én kjent last avslører om feilen ligger i fast anlegg eller i spesifikt utstyr.",
    concept:
      "Feilsøking av utløst vern krever skille mellom symptom (ingen strøm, vern ut) og årsak (kort, jordfeil, overlast). Tom kurs som ikke holder inn tyder på hard feil — ikke overlast. Bytte vern uten å finne årsak er symptombehandling og kan gi gjentatt utløsning eller oversere alvorlig installasjonsfeil. Eliminasjonsmetoden halverer problemrommet effektivt.",
    practical:
      "Montøren har bekreftet 0 V ved stikk og 230 V ved tavle. Neste steg: slå inn vern, observer umiddelbar utløsning, koble fra alt permanent tilkoblet. Deretter koble til én enkelt last om gangen — først en enkel lampe, deretter stikk med kjent godt utstyr — og observer når vern løser. Finner han feilen på tom kurs uten last, må han megge L–PE og sjekke kabel/bokser.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Bytt vernet — det er defekt» velges fordi umiddelbar utløsning «føles» som dårlig vern. Termisk eller magnetisk utløsning på defekt kurs er vernets korrekte respons — vernet er sannsynligvis OK.",
    wrong: {
      A: "Umiddelbar utløsning på tom kurs er sjelden tegn på defekt vern alene. Vernet gjør jobben ved å beskytte mot underliggende feil — bytte uten feilsøk maskerer problemet.",
      B: "Zs-beregning og kortslutningsstrøm er jording/vern-dimensjonering — relevant senere, men ikke første steg når vern løser umiddelbart på tom kurs. Her må årsaken lokaliseres først.",
      C: "Oppgradering til B25 løser ikke kortslutning eller jordfeil — det kan forverre situasjonen ved å tillate høyere feilstrøm før utløsning. Kapasitetsproblemer gir termisk utløsning over tid, ikke umiddelbart på tom kurs.",
    },
    rule: "Vern løser umiddelbart på tom kurs → feilsøk installasjon/last eliminasjon. Ikke bytt vern blindt.",
    examStrategy: {
      lookFor:
        "Scenario: vern løser umiddelbart, all last frakoblet, 230 V OK ved tavle. Kandidaten skal velge systematisk eliminasjon fremfor vernbytte eller dimensjonering.",
      keywords:
        "«umiddelbar utløsning», «tom kurs», «230 V ved tavle», «eliminasjon», «én og én last» er fasitmarkører.",
      traps:
        "«Defekt vern» og «oppgrader kapasitet» appellerer til hurtigløsning. Zs-beregning høres faglig ut men er feil modul/timing.",
      elimination:
        "Steg 1: Tom kurs + umiddelbar utløsning = hard feil, ikke overlast. Steg 2: Strikk vernbytte og B25. Steg 3: Strikk Zs som første steg. Steg 4: Velg eliminasjon med strømtang/multimeter.",
    },
  },

  M03: {
    whyCorrect:
      "I frisk TN-installasjon skal N–PE være nær 0 V fordi nøytral og beskyttelsesjord er koblet til samme referansepotensial ved jordingspunkt. N–PE på 42 V med normal L–N (230 V) og nesten normal L–PE (228 V) tyder på at nøytralleder har høy impedans eller brudd — N «flyter» ikke på referansepotensial. Dette gir spenningsfall på nøytral under last, flimrende lys og dårlig varme i ovn — klassisk nøytralfeil.",
    concept:
      "TN-spenningsmåling følger fast mønster: L–N ≈ 230 V, L–PE ≈ 230 V, N–PE ≈ 0 V. Forhøyet N–PE indikerer spenningsforskjell mellom nøytral og jordreferanse — typisk løs klemme, korroderet skrue eller brudd i N-leder et sted i kretsen. PE kan være intakt selv om N er feil — dette er ikke nødvendigvis jordingsbrudd.",
    practical:
      "Montøren måler alle tre kombinasjoner ved stikk og dokumenterer avviket. Han sjekker N-klemmer i stikk, bokser og tavle — ofte finnes løs forbindelse som gir høy impedans under last. Flimring og dårlig ovnvarme bekrefter at spenningsfall skjer når last trekker strøm gjennom dårlig N. Reparer N-lederbanen før du vurderer vern eller dimensjonering.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Brudd i PE» velges fordi N–PE er forhøyet og ordet «jord» trigger jordingsrefleks. L–PE ≈ 228 V tyder på at PE faktisk er til stede — det er N som ikke sitter på referanse.",
    wrong: {
      A: "Frisk TN gir N–PE ≈ 0 V — ikke 42 V. Normal L–N alene er ikke nok til å konkludere «alt OK» når N–PE avviker kraftig.",
      B: "Brudd i PE ville typisk gi andre målebilder — blant annet høyere L–PE-avvik og sikkerhetsproblemer med berøringsspenning. Her er L–PE nesten normal; N–PE er problemet.",
      D: "For lite vern og oppgradering til B25 løser ikke nøytralfeil. Symptomene (flimring, dårlig varme) skyldes spenningsfall på N, ikke overlast på vern.",
    },
    rule: "TN: L–N ≈ L–PE ≈ 230 V, N–PE ≈ 0 V. Høy N–PE → mistenk løs/brudd i nøytral.",
    examStrategy: {
      lookFor:
        "Tre-punkts spenningsmåling med flimring/varighetsproblemer. Kandidaten skal tolke N–PE-avvik som nøytralfeil — ikke frisk TN eller PE-brudd.",
      keywords:
        "«N–PE = 42 V», «L–N normal», «flimrende lys», «ovn varmer dårlig», «nøytral flyter ikke» peker mot løs N.",
      traps:
        "«Frisk TN» ignorerer N–PE. «PE-brudd» forveksles med N-problem. «Oppgrader vern» er irrelevant distraktor.",
      elimination:
        "Steg 1: Sjekk N–PE — 42 V er alvorlig avvik. Steg 2: L–PE OK → PE sannsynligvis intakt. Steg 3: Strikk frisk TN og vernbytte. Steg 4: Velg løs/brudd i nøytral.",
    },
  },

  M04: {
    whyCorrect:
      "Spenningsfall fra 218 V uten last til 195 V under last tyder på høy impedans i kursen — typisk løs klemme, korroderet skrue eller dårlig forbindelse i L eller N. Vernet står, så det er ikke kortslutning eller overstrøm som utløser vern. Kaffemaskinen «surler» og varmer dårlig fordi den får for lav spenning. Dette mønsteret — normal-ish spenning uten last, kraftig fall med last — er klassisk kontaktimpedans.",
    concept:
      "Spenningsfall under last avslører impedansproblemer som ikke synes ved tomgangsmåling. Ohms lov: spenningsfall = I × R, der R er kontakt- eller ledermotstand. Multimeter uten last viser «nær normal» spenning fordi strømmen er minimal. Kombinert med strømmåling (strømtang) gir fullt bilde — høy I med lav U = høy R i kretsen.",
    practical:
      "Montøren måler spenning med og uten kaffemaskin tilkoblet, deretter strøm med tang på L. Høy strøm + lav spenning under last bekrefter impedansfeil. Han inspiserer klemmer i stikk, boks og tavle — ofte finner han varm, misfarget klemme. Etter utbedring måles spenning under last på nytt og dokumenteres.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Vern er for stort — bytt til B10» velges fordi kandidater tror all feil skyldes vern. B16 som står indikerer at vernet ikke ser overlast eller kort — problemet er spenningsfall, ikke verndimensjonering.",
    wrong: {
      B: "Vern som står utelukker at «for stort vern» er problemet. Spenningsfall under last uten utløsning peker mot impedans, ikke feil In.",
      C: "Multimeteret viser konsistent mønster (218 → 195 V) — det er sannsynligvis riktig. Megger brukes på avspent kurs for isolasjon, ikke for å verifisere spenningsfall under last.",
      D: "RCD-følsomhet gir utløsning ved jordfeil/lekkasje — ikke dårlig varme og surling uten RCD-tripping. Symptomene matcher spenningsfall, ikke jordfeilvern.",
    },
    rule: "Stort spenningsfall under last + vern står → mistenk løs klemme/forbindelse. Mål U og I sammen.",
    examStrategy: {
      lookFor:
        "Scenario med spenningsfall ved belastning uten vernutløsning. Kandidaten skal koble mønsteret til høy impedans i kurs — ikke vern, megger eller RCD.",
      keywords:
        "«218 V uten last», «195 V med last», «surler», «varmer dårlig», «spenningsfall under last» → løs forbindelse.",
      traps:
        "Vernbytte og RCD distraksjoner. «Multimeter feil» uten grunn. Kandidater glemmer last-avhengig måling.",
      elimination:
        "Steg 1: Vern står → ikke overstrøm/kort. Steg 2: Spenningsfall under last → impedans. Steg 3: Strikk vern og RCD. Steg 4: Velg løs klemme/forbindelse.",
    },
  },

  M05: {
    whyCorrect:
      "Null volt på multimeter etter utløst B16 garanterer ikke at kursen er spenningsløs. Vern kan ha løst, men feil kurs kan være koblet, annen fase kan være live, eller tilbakekobling kan gi spenning. FSE krever fem-stegs avspenning: planlegg, slå av, verifiser spenningsløs med godkjent spenningsprøver, jord og kortslutt der relevant, og sperre. Multimeter er supplement — spenningsprøver er obligatorisk verifikasjon.",
    concept:
      "Sikker arbeidsrutine ved elektrisk arbeid skiller «sannsynlig avspent» fra «verifisert spenningsløs». Multimeter kan vise 0 V ved feil kurs, utladet batteri, feil modus eller indusert spenning. Spenningsprøver er designet for nettopp denne verifikasjonen og er en del av FSE-kravene. 0 V er observasjon — ikke arbeidstillatelse.",
    practical:
      "Montøren har slått av B16 og målt 0 V L–N. Før han bytter stikk: bruk spenningsprøver på alle faser og relevante ledere i arbeidsområdet, dokumenter avspenning, sett opp sperring mot re-innkobling. Kollegaen som sier «0 V = trygt» hopper over kritisk sikkerhetssteg — det er alvorlig brudd på rutine.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «0 V på multimeter er nok — start arbeid» er den vanligste feilen fordi det føles praktisk og tidsbesparende. Eksamen tester FSE-disiplin, ikke bare måleverdi.",
    wrong: {
      B: "Null volt alene er aldri tilstrekkelig grunnlag for å starte arbeid. FSE krever verifisering med spenningsprøver — multimeter erstatter ikke dette.",
      C: "Strømmåling i serie bekrefter ikke avspenning — det krever at kretsen er live og strøm flyter. Det er feil metode og farlig som «avspenningsbekreftelse».",
      D: "Megger med 500 V testspenning på live kurs er farlig og feil. Megger brukes på avspent kurs for isolasjon — aldri som erstatning for spenningsprøver ved avspenning.",
    },
    rule: "Avspenning: slå av → spenningsprøver på alle ledere → deretter arbeid. 0 V på multimeter ≠ trygt.",
    examStrategy: {
      lookFor:
        "Scenario der kollega/lærling konkluderer «trygt» fra multimeter alene etter utløst vern. Kandidaten skal velge FSE-rutine med spenningsprøver.",
      keywords:
        "«spenningsprøver», «FSE», «fem-stegs avspenning», «multimeter alene erstatter ikke», «0 V garanterer ikke» er fasitmarkører.",
      traps:
        "«0 V er nok» er hovedfellen. Strømmåling og megger som «bekreftelse» er absurde distraktorer som tester sikkerhetsforståelse.",
      elimination:
        "Steg 1: Arbeid på anlegg → FSE gjelder. Steg 2: Multimeter alene → utilstrekkelig. Steg 3: Strikk strøm i serie og megger live. Steg 4: Velg spenningsprøver.",
    },
  },

  M06: {
    whyCorrect:
      "Overvoltageskategori (CAT) angir transienter og energi ved målepunktet — ikke bare nominell spenning. Hovedfordeling er CAT III (eller høyere) fordi kortslutningsstrømmer og overspenninger fra nett kan nå målepunktet direkte. CAT II 250 V er typisk for stikkontakt og enkeltutstyr — utilstrekkelig for tavlemåling ved 230/400 V inntak. Feil kategori kan gi katastrofal instrumentfeil og personskade.",
    concept:
      "CAT-hierarki: CAT IV (inntak/nett) > CAT III (fast installasjon/tavle) > CAT II (stikk/last) > CAT I (beskyttet elektronikk). Målepunktets plassering i anlegget bestemmer krav — ikke hvor du «føler» det er trygt. Transienter ved bryting av kortslutning i tavle kan være langt høyere enn 230 V nominelt. Instrumentets CAT-merking er en sikkerhetsgrense, ikke anbefaling.",
    practical:
      "Montøren skal feilsøke i hovedfordeling og finner CAT II 250 V multimeter i bilen. Riktig: hent CAT III/IV-instrument fra verksted, eller utsett feilsøking til riktig utstyr er tilgjengelig. Å «bare måle raskt» med feil kategori er uakseptabel risiko — transienter varer kort, men konsekvensene er alvorlige.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «CAT II er nok — det er bare 230 V» forveksler nominell spenning med transientenergi. Tavle er ikke stikk — målepunkt bestemmer kategori.",
    wrong: {
      A: "230 V nominelt i tavle betyr ikke CAT II er tilstrekkelig. Tavle er nærmere nett og har høyere transientnivå — typisk CAT III minimum.",
      B: "At transienter varer millisekunder gjør dem ikke harmløse — nettopp kortvarige høyenergihendelser er det CAT-merkingen beskytter mot.",
      C: "Stikkontakt er CAT II, men tavle er et annet målepunkt i anleggshierarkiet. Du kan ikke «nedgradere» kategori fordi spenningen ser lik ut.",
    },
    rule: "Målepunkt bestemmer CAT: tavle/inntak = CAT III+. Stikk = CAT II. Nominell U alene avgjør ikke.",
    examStrategy: {
      lookFor:
        "Scenario der montøren har feil CAT-instrument for tavlemåling. Kandidaten skal vurdere utilstrekkelig kategori — ikke nominell spenning alene.",
      keywords:
        "«hovedfordeling», «CAT II 250 V», «tavle krever CAT III», «målepunkt bestemmer CAT», «transienter» er nøkkelord.",
      traps:
        "«Bare 230 V» og «stikk er CAT II derfor tavle også» er klassiske feil. «Rask måling» undervurderer transientfare.",
      elimination:
        "Steg 1: Målepunkt = tavle → CAT III+. Steg 2: Instrument = CAT II → utilstrekkelig. Steg 3: Strikk nominell spenning-argumenter. Steg 4: Velg utilstrekkelig CAT.",
    },
  },

  M07: {
    whyCorrect:
      "Spenning måles parallelt i spenningsmodus (U-modus) mellom to punkter — typisk L og N, eller L og PE som referanse. Multimeteret kobles inn med høy impedans uten å belaste kretsen. Serie-kobling er for strømmåling og krever brudd i kretsen. Ω-modus på live kurs er meningsløst og feil. Strømtang måler strøm, ikke spenning direkte.",
    concept:
      "Grunnleggende måleprinsipper: U parallelt, I i serie, R på avspent krets. Ved live måling av spenning i tavle velges AC-spenningsmodus, korrekt område, og probene mellom fase og referanse (N eller PE). PE som referanse kan brukes når N er utilgjengelig, men L–N er standard. Feil koblingsmetode gir enten farlig feil eller meningsløse resultater.",
    practical:
      "Montøren skal bekrefte 230 V på L med vern inne. Han velger U-modus AC, setter probene parallelt: rød på L-klemme, sort på N-klemme (eller PE). Avlesning skal være ca. 230 V. Serie-kobling ville kreve å bryte kursen og er feil for spenning. Tang rundt L og N samtidig måler ikke spenning.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Serie — bryt krets og led strøm gjennom meter» forveksler spennings- og strømmåling. Dette er den vanligste grunnleggende feilen på eksamen.",
    wrong: {
      A: "Serie-kobling er strømmåling — kretsen må brytes og strømmen ledes gjennom instrumentet. Spenning måles parallelt uten å bryte kursen.",
      B: "Ω-modus på live kurs mellom L og N gir ikke meningsfull motstandsmåling og kan være farlig/misvisende. Motstand måles på avspent krets.",
      D: "Strømtang rundt L og N samtidig kansellerer magnetfeltet og måler ikke spenning. Tang er for strøm i én leder — multimeter U-modus er for spenning.",
    },
    rule: "Spenning = U-modus, parallelt, L–N (eller L–PE). Serie = strøm. Ω = avspent.",
    examStrategy: {
      lookFor:
        "Spørsmål om korrekt multimeterkobling for spenningsmåling i tavle med vern inne. Kandidaten skal velge parallell U-modus.",
      keywords:
        "«parallelt», «U-modus», «L og N», «spenning måles parallelt» er fasitmarkører.",
      traps:
        "Serie-kobling er hovedfellen. Ω live og tang på L+N er distraktorer som tester grunnleggende forståelse.",
      elimination:
        "Steg 1: Oppgaven = måle spenning → parallelt. Steg 2: Strikk serie og Ω live. Steg 3: Strikk tang. Steg 4: Velg U-modus parallelt L–N.",
    },
  },

  M08: {
    whyCorrect:
      "Strømtang måler magnetfeltet fra strøm i én enkelt leder. Når både L og N føres gjennom tangen, bærer de like store strømmer i motsatt retning — feltene kansellerer og avlesningen blir ca. 0 A. Dette betyr ikke «ingen forbruk», men feil målemetode. Kun én strømførende leder — typisk L — skal gjennom tangens klemme.",
    concept:
      "Strømtang (clamp meter) bruker induksjon til ikke-invasiv strømmåling. Enleder-prinsippet: tangen «ser» nettostrømmen i lederen den omslutter. I TN-system flyter samme strøm i L og N — begge gjennom tang gir null netto felt. Dette er grunnleggende feltteori som ofte testes med «0 A»-scenario som felle.",
    practical:
      "Lærlingen skal måle komfyrforbruk. Han klemmer tangen kun rundt L-leder i kabelen (eller enkeltleder i tavle) og får faktisk strømavlesning. Hadde han inkludert N, ville han konkludert feilaktig at kursen er død. Ved tvil: sammenlign med multimeter-strømmåling i serie på avspent kurs for kalibrering av forståelse.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «0 A betyr kursen er død» er klassisk feiltolkning. Kandidater glemmer kansellering og velger feil konklusjon i stedet for å gjenkjenne målefeilen.",
    wrong: {
      B: "Strømtang måler AC-strøm i komfyrkurs uten problem — komfyr er AC-last. Feilen er kobling (L+N), ikke AC vs. DC.",
      C: "0 A ved feil kobling betyr ikke at vern er utløst — det betyr at feltene kansellerer. Vernstatus må sjekkes separat.",
      D: "Ω-modus erstatter ikke strømtang for belastningsmåling i drift. Spørsmålet handler om tang-feil, ikke instrumentbytte til motstand.",
    },
    rule: "Strømtang: kun én leder (L eller N) gjennom klemme. L+N sammen = ~0 A alltid.",
    examStrategy: {
      lookFor:
        "Scenario der tang gir 0 A på aktiv kurs fordi hele kabelen (L+N) er klemmed. Kandidaten skal identifisere kansellering — ikke død kurs.",
      keywords:
        "«hele kabelen L+N», «kansellerer magnetfelt», «kun én strømførende leder», «0 A feiltolkning» peker mot riktig svar.",
      traps:
        "«Kursen er død» er hovedfellen. AC/DC og vernutløst er irrelevante distraktorer.",
      elimination:
        "Steg 1: L+N i tang → felt ≈ 0. Steg 2: Strikk «død kurs» og «vern ut». Steg 3: Strikk AC/DC og Ω. Steg 4: Velg kansellering pga. feil klemme.",
    },
  },

  M09: {
    whyCorrect:
      "28 A steady-state på B32 (In = 32 A) ved daglig utløsning kl. 11:30 tyder på termisk overlast nær vernets nominelle strøm over lang tid. Morgentimer med lavere last holder fordi kursen er under termisk grense da. Lunsjtidspunktet matcher økt belastning i næringskjøkken — komfyr, varmebenker, oppvask. Vernet gjør jobben ved termisk utløsning — det er sannsynligvis ikke defekt.",
    concept:
      "Automatisk vern har to utløsningsmekanismer: magnetisk (instantan ved høy kortslutningsstrøm) og termisk (vedvarende overlast over tid). Termisk utløsning skjer når Ib nærmer seg eller overstiger In over lengre perioder. Strømtang dokumenterer faktisk belastning — sammenlign med In før du bytter vern. Tidspunkt og mønster er viktige feilsøkingsledetråder.",
    practical:
      "Montøren dokumenterer 28 A kl. 11:00 med tang på L. Han kartlegger tilkoblet utstyr i næringskjøkken og vurderer fordeling av last eller oppgradering av kursdimensjonering. Bytte B32 uten belastningsanalyse løser ikke overlast — nytt vern vil også løse. Eventuelt flytte del last til annen kurs.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Defekt B32 — bytt vern» velges fordi daglig utløsning «føles» som dårlig vern. Målt 28 A på 32 A-vern ved kjent tidspunkt peker mot overlast, ikke defekt.",
    wrong: {
      A: "Defekt vern er mindre sannsynlig når målt strøm (28 A) forklarer termisk utløsning på B32. Vernet reagerer korrekt på overlast.",
      B: "Kortslutning gir umiddelbar magnetisk utløsning — ikke daglig termisk mønster kl. 11:30. 28 A steady-state er ikke kortslutningsnivå.",
      C: "Jordfeil gir typisk RCD-utløsning, ikke B32 termisk mønster. Megger er relevant ved RCD-tripping, ikke som første tolkning av termisk vernutløsning.",
    },
    rule: "Termisk utløsning + målt I nær In → overlast. Dokumenter I med tang før vernbytte.",
    examStrategy: {
      lookFor:
        "Scenario: vern løser daglig på fast tidspunkt, tang viser høy steady-state strøm nær In. Kandidaten skal velge overlast — ikke defekt vern eller kortslutning.",
      keywords:
        "«28 A på B32», «kl. 11:30», «steady-state», «termisk utløsning», «overlast nær In» er fasitmarkører.",
      traps:
        "«Defekt vern» og «kortslutning» er klassiske feil. Jordfeil/megger er feil feiltype for termisk mønster.",
      elimination:
        "Steg 1: Tidspunkt + gjentakelse → belastningsmønster. Steg 2: 28 A/32 A → nær overlast. Steg 3: Strikk defekt vern og kortslutning. Steg 4: Velg overlast/fordeling.",
    },
  },

  M10: {
    whyCorrect:
      "Kompressor gir kortvarig inrush (oppstartstrøm) på ca. 90 A i under ett sekund, deretter normal drift på 12 A. Vern som løser kun ved oppstart tyder på at magnetisk utløsningskarakteristikk reagerer på inrush — ikke vedvarende overlast. Overlast gir langvarig Ib > In uten kortvarig spike. Mønsteret skiller seg: inrush = sekunder/brøkdeler, overlast = minutter/timer.",
    concept:
      "Motor og kompressor har høy startstrøm pga. magnetiseringsbehov og mekanisk motstand. Vernets B/C/D-karakteristikk bestemmer tåleverdig inrush — dette hører hjemme i vern-modulen, men feilsøkeren må gjenkjenne mønsteret. Strømtang dokumenterer tidsprofil: kort spike vs. vedvarende høy strøm. Feildiagnose «overlast» ved inrush fører til feil tiltak.",
    practical:
      "Montøren dokumenterer strømprofil med tang: 90 A i <1 s, deretter 12 A. Han sammenligner med kompressorens merkeplate (startstrøm/In) og vurdér om vernkarakteristikk matcher lasten. Løsning kan være annen karakteristikk, soft-start, eller større vern etter produsent/analyse — ikke blindt «mer kapasitet» uten måling.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Overlast gir også kortvarig 90 A — identisk» forveksler inrush med termisk overlast. Overlast bygger seg opp over tid — den gir ikke typisk 90 A i under ett sekund ved hver oppstart.",
    wrong: {
      A: "Overlast og inrush er ikke identiske. Overlast er vedvarende høy strøm over tid — inrush er kortvarig oppstartsfenomen som normaliserer seg raskt.",
      B: "Større vern uten måling og vurdering av karakteristikk er symptombehandling. Først dokumenter mønster, deretter vurder løsning med produsentdata.",
      D: "Strømtang brukes utmerket på motor/kompressor for å dokumentere startstrøm. Påstanden om at tang «ikke kan brukes» er grunnleggende feil.",
    },
    rule: "Kortvarig høy I ved start = inrush. Vedvarende Ib > In = overlast. Dokumenter tidsprofil.",
    examStrategy: {
      lookFor:
        "Scenario: vern løser kun ved oppstart, tang viser kort 90 A spike deretter 12 A. Kandidaten skal skille inrush fra overlast.",
      keywords:
        "«under ett sekund», «90 A deretter 12 A», «inrush vs. overlast», «kortvarig vs. langvarig» er nøkkelord.",
      traps:
        "«Identisk med overlast» er hovedfellen. «Alltid større vern» og «tang kan ikke brukes» er distraktorer.",
      elimination:
        "Steg 1: Løser ved oppstart + kort spike → inrush. Steg 2: 12 A drift → normal last. Steg 3: Strikk «identisk overlast». Steg 4: Velg inrush vs. vedvarende overlast.",
    },
  },

  M11: {
    whyCorrect:
      "Total effekt 2300 W + 800 W = 3100 W. Ved 230 V gir P = U × I, altså I ≈ 3100/230 ≈ 13,5 A. B16 har In = 16 A, så beregnet strøm er innenfor vernet — men med lite margin ved samtidig drift. Langvarig bruk nær In kan gi termisk utløsning. Dette er et klassisk eksempel på hvorfor beregning og strømtang supplerer hverandre i feilsøking.",
    concept:
      "Enkel effektberegning for resistiv last: I = P/U. For B16-kurs er 13,5 A «lovlig» men tett mot grensen — særlig med samtidighet og termisk akkumulering. Feilsøking krever sammenligning av beregnet Ib med In og eventuelt målt strøm. cos φ er nær 1 for ovn og vannkoker — tabelloppslag er unødvendig for grov vurdering her.",
    practical:
      "Montøren beregner 13,5 A og bekrefter med strømtang ved samtidig bruk. Eier bør informeres om lite margin — vurder fordeling av last (flytt vannkoker til annen kurs) eller oppgradering hvis termisk utløsning oppstår. Dokumenter beregning i feilsøkingsnotat.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «3 A — ingen problem» kommer fra grov feilberegning (kanskje bare 800 W eller feil divisjon). «32 A kortslutning» overdriver kraftig. Eksamen tester enkel P/U-beregning.",
    wrong: {
      A: "3 A er grovt feil — 3100 W/230 V er ca. 13,5 A, ikke 3 A. Kandidaten har enten regnet feil effekt eller brukt feil formel.",
      C: "32 A umiddelbar kortslutning er absurd for 3100 W last. Dette er normal forbrukslast, ikke kortslutningsnivå.",
      D: "cos φ-tabell er unødvendig for ovn og vannkoker — disse har cos φ ≈ 1. Grunnleggende I = P/U er tilstrekkelig for approximativ vurdering.",
    },
    rule: "I ≈ P/U for resistiv last. Sammenlign Ib med In. 13,5 A på B16 = innenfor, lite margin.",
    examStrategy: {
      lookFor:
        "Beregningscenario med to laster på samme kurs. Kandidaten skal regne I ≈ 13,5 A og vurdere margin mot B16.",
      keywords:
        "«2300 W + 800 W», «≈ 13,5 A», «innen B16», «lite margin», «I = P/U» er fasitmarkører.",
      traps:
        "Feil beregning (3 A) og absurd kortslutning (32 A) er distraktorer. cos φ-tabell høres faglig ut men er unødvendig.",
      elimination:
        "Steg 1: Regn 3100/230 ≈ 13,5 A. Steg 2: Sammenlign med B16 (16 A). Steg 3: Strikk 3 A og 32 A. Steg 4: Velg ≈13,5 A med lite margin.",
    },
  },

  M12: {
    whyCorrect:
      "Multimeter viser 230 V L–N uten last — det avslører ikke spenningsfall under belastning. Strømtang viser 0,8 A med lys på, høyere enn forventet for «bare LED». For å bekrefte delvis kort eller løs klemme må spenning måles under samme last som strømmen ble målt med. Da avslører spenningsfall (U synker når I er høy) impedansfeil i kursen.",
    concept:
      "Kombinert U- og I-måling gir fullt feilsøkingsbilde. Tomgangsspenning kan være normal selv med dårlig forbindelse — lasten trekker strøm og spenningen faller. Dette er grunnleggende feilsøkingsprinsipp: mål under samme driftsforhold. Delvis kort eller løs klemme gir unormalt høy strøm for liten last og synlig spenningsfall.",
    practical:
      "Montøren slår på belysningen, klemmer tang på L (0,8 A), og måler samtidig L–N med multimeter. Synker spenningen til f.eks. 200 V under 0,8 A, bekreftes impedansfeil. Han inspiserer klemmer og bokser. Bytte pærer uten måling ville ikke avdekket installasjonsfeil.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Bytt alle LED-pærer før måling» er symptombehandling uten diagnose. Eksamen tester kombinert U+I-metode — ikke utstyrbytte som første steg.",
    wrong: {
      B: "Bytte pærer uten måling under last hopper over feilsøking. Problemet kan sitte i installasjonen — ikke i pærene.",
      C: "Ω-modus på live kurs er feil og farlig. Isolasjon og impedans under last krever spenning- og strømmåling — ikke motstandsmodul live.",
      D: "Zs-beregning er jording-modulens tema — ikke første steg for flimring med målt strøm og normal tomgangsspenning.",
    },
    rule: "Flimring + normal U uten last → mål U under samme last som I. Spenningsfall avslører impedansfeil.",
    examStrategy: {
      lookFor:
        "Scenario: normal tomgangsspenning, unormal strøm med last, flimring. Kandidaten skal velge kombinert U+I under samme last.",
      keywords:
        "«kombiner U og I», «under samme last», «spenningsfall», «impedansfeil» peker mot riktig svar.",
      traps:
        "Pærebytte og Ω live er feil. Zs-beregning er feil modul.",
      elimination:
        "Steg 1: U OK uten last, I høy med last → mål U under last. Steg 2: Strikk pærebytte og Ω live. Steg 3: Strikk Zs. Steg 4: Velg kombinert U+I.",
    },
  },

  M13: {
    whyCorrect:
      "Strømtang på PE-leder er feil metode for RCD-feildiagnose. PE skal normalt ikke bære driftstrøm — tang der gir lite meningsfull informasjon om jordfeil. RCD-utløsning diagnostiseres med isolasjonsmåling (megger L–PE, N–PE), PE-kontinuitet og eliminasjon av last — ikke strømmåling på beskyttelsesjord.",
    concept:
      "Hvert instrument har definert bruksområde. Strømtang måler strøm i strømførende leder under drift (typisk L). Jordfeil lekkasje avsløres av isolasjonssvikt mellom fase/nøytral og jord — målt med megger på avspent kurs. PE-kontinuitet måles med lav Ω. Å blande disse metodene gir feil diagnose og kan være farlig.",
    practical:
      "Kollegaen har RCD 30 mA utløst. Riktig rutine: frakoble last, megge L–PE og N–PE på avspent kurs, mål PE-kontinuitet, eliminer utstyr én og én. Tang på PE gir ingen valid jordfeilstrøm — PE er referanse, ikke feilbane for normal drift.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «God idé — PE bærer feilstrøm» forveksler feilstrøm ved jordfeil (som går L→kapsling→PE) med planlagt driftstrøm i PE. PE skal ikke bære strøm i normal drift.",
    wrong: {
      A: "PE bærer ikke feilstrøm som rutinemåling — ved jordfeil er det feilbanen, men tang på PE er ikke standard diagnosemetode. Isolasjon og eliminasjon er riktig.",
      C: "Tang på L+N+PE gir ikke «sum av feilstrøm» — det kansellerer og gir meningsløse resultater. Feil kobling uansett.",
      D: "RCD-tripping krever ikke Zs-måling som første steg — isolasjon og PE-kontinuitet er mer direkte. Zs er jording-modulens dimensjonering.",
    },
    rule: "RCD-feil → megger/isolasjon + PE-kontinuitet + eliminasjon. Ikke tang på PE.",
    examStrategy: {
      lookFor:
        "Scenario der kollega bruker strømtang på PE for RCD-diagnose. Kandidaten skal avvise metoden og peke mot isolasjon/kontinuitet.",
      keywords:
        "«feil metode», «megger/isolasjon», «PE-kontinuitet», «ikke tang på PE» er fasitmarkører.",
      traps:
        "«PE bærer feilstrøm» og «L+N+PE sum» appellerer til feil forståelse av PE-funksjon.",
      elimination:
        "Steg 1: RCD trippet → isolasjon + eliminasjon. Steg 2: Tang på PE → feil. Steg 3: Strikk «PE bærer feilstrøm». Steg 4: Velg megger/isolasjon.",
    },
  },

  M14: {
    whyCorrect:
      "Strømtang rundt L gir non-invasiv belastningsmåling på ca. 14 A uten å bryte kretsen. Multimeter i serie krever brudd i kretsen og har typisk 10 A-grense — upraktisk for dokumentasjon av driftsstrøm i aktiv tavle. Megger og Ω-modus live er feil instrument for strømmåling.",
    concept:
      "Instrumentvalg avhenger av hva som skal måles og om kretsen skal være intakt. Strømtang = I i drift, non-invasiv. Multimeter strøm = serie, invasive, begrenset kapasitet. Spenning og isolasjon har egne metoder. Phase 2 tester anvendt valg under feilsøking — ikke bare «hvilken boks er megger».",
    practical:
      "Montøren klemmer tangen rundt L-leder i tavle på aktiv kurs og dokumenterer 14 A i driftslogg. Ingen behov for å bryte kursen eller risikere 10 A-grense på multimeter. Ved behov for høyere nøyaktighet kan serie-måling gjøres på avspent kurs med shunt — men tang er standard for felt.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Multimeter i serie på 10 A-stikk» velges fordi kandidater kjenner strømmåling med multimeter — men det krever brudd og er upraktisk for 14 A dokumentasjon i aktiv tavle.",
    wrong: {
      A: "Multimeter strøm krever serie-kobling og kretsbrudd — upraktisk for 14 A dokumentasjon på aktiv kurs. 10 A-grense kan også være marginal.",
      B: "Megger 500 V på live kurs er farlig og måler isolasjon — ikke driftsstrøm. Helt feil instrument.",
      D: "Ω-modus på L–N live måler ikke strøm og gir ikke meningsfull motstand på live kurs.",
    },
    rule: "Driftsstrøm uten kretsbrudd → strømtang på L. Serie multimeter = avspent/invasive.",
    examStrategy: {
      lookFor:
        "Spørsmål om dokumentere ~14 A på aktiv kurs uten brudd. Kandidaten skal velge strømtang non-invasiv.",
      keywords:
        "«strømtang rundt L», «non-invasive», «uten å bryte», «driftsstrøm ≈ 14 A» er fasitmarkører.",
      traps:
        "Multimeter serie høres riktig ut for strøm, men feil i kontekst (live, 14 A, dokumentasjon). Megger og Ω live er absurde.",
      elimination:
        "Steg 1: Aktiv kurs + dokumentere I → tang. Steg 2: Strikk serie multimeter (krever brudd). Steg 3: Strikk megger og Ω. Steg 4: Velg strømtang på L.",
    },
  },

  M15: {
    whyCorrect:
      "PE-kontinuitet stikk til tavle skal være svært lav motstand — typisk << 1 Ω, ofte under 0,5 Ω avhengig av lengde og tverrsnitt. 8 Ω indikerer brudd, løs klemme eller korrosjon i PE-banen. Svak støt på vaskemaskin uten RCD-utløsning er mulig ved høy PE-impedans — feilstrøm finner dårlig vei. Reparer PE før bruk.",
    concept:
      "PE-kontinuitet verifiserer uavbrutt beskyttelsesleder fra utstyrspunkt tilbake til PE-skinne. Lav R er krav — ikke «høy MΩ» som isolasjon. RCD utløser ved differanse L/N — den erstatter ikke PE. Dårlig PE gir dårlig feilbeskyttelse og potensial for berøringsspenning på kapsling uten rask utløsning.",
    practical:
      "Montøren måler 8 Ω på avspent kurs og finner løs PE-klemme i stikk. Han utbedrer, måler på nytt (f.eks. 0,2 Ω), dokumenterer i protokoll. Vaskemaskin skal ikke brukes før PE er OK. Isolasjon er separat måling — PE-kontinuitet må være lav først.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «8 Ω er OK — RCD ville løst ved feil» undervurderer PE-krav. RCD og PE utfyller hverandre — dårlig PE gir dårlig beskyttelse uansett RCD.",
    wrong: {
      A: "8 Ω er langt fra OK for PE-kontinuitet. Krav er << 1 Ω — ikke «RCD tar resten». Svak støt uten tripping bekrefter problemet.",
      B: "Isolasjon er relevant som tillegg, men 8 Ω PE-kontinuitet er allerede kritisk funn — PE er ikke «irrelevant» her.",
      C: "Bytte RCD til 10 mA løser ikke brudd i PE — det er feil tiltak som maskerer grunnleggende sikkerhetsfeil.",
    },
    rule: "PE-kontinuitet << 1 Ω. 8 Ω = brudd/løs PE → reparer før bruk.",
    examStrategy: {
      lookFor:
        "Scenario: svak støt, RCD ikke utløst, PE-kontinuitet 8 Ω. Kandidaten skal konkludere brudd/løs PE.",
      keywords:
        "«8 Ω», «<< 1 Ω», «brudd/løs PE», «svak støt», «reparer før bruk» peker mot riktig svar.",
      traps:
        "«8 Ω OK» og «bytt RCD» er klassiske feil. «PE irrelevant» ignorerer måleresultat.",
      elimination:
        "Steg 1: PE 8 Ω → alvorlig avvik. Steg 2: Strikk «OK» og RCD-byttet. Steg 3: Strikk «PE irrelevant». Steg 4: Velg brudd/løs PE.",
    },
  },

  M16: {
    whyCorrect:
      "Lærlingen har målt isolasjon (høy MΩ mellom L og PE) og kalt det «PE-kontinuitet». Kontinuitet krever lav Ω mellom PE-punkter — typisk pip eller tall under 1 Ω. Isolasjon og kontinuitet har motsatte forventninger: høy MΩ = god isolasjon, lav Ω = uavbrutt leder. Han har målt feil størrelse for det han skulle verifisere.",
    concept:
      "To grunnleggende måletyper: kontinuitet (leder hel? → lav R) og isolasjon (lekkasje? → høy R). Megger L–PE gir isolasjon — ikke bevis for uavbrutt PE-leder. PE kan være brutt og L–PE kan fortsatt vise høy MΩ hvis fase ikke når bruddet. Kontinuitet måles mellom PE-punkter med lavspennings ohmmeter/pip.",
    practical:
      "Ved sluttkontroll skal montøren måle PE-kontinuitet stikk–tavle med ohmmeter (f.eks. 0,15 Ω) og isolasjon L–PE med megger (f.eks. >1 MΩ) — to separate målinger, to separate kriterier. Lærlingen må lære forskjellen før protokoll signeres.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «PE skal ha høy MΩ — han har rett» forveksler isolasjon med kontinuitet. Høy MΩ på L–PE er god isolasjon — ikke PE-kontinuitet.",
    wrong: {
      A: "50 MΩ isolasjon sier ingenting om at PE-leder er uavbrutt. 50 MΩ er god isolasjon — feil måletype for «PE OK» som kontinuitet.",
      B: "PE skal ha lav Ω for kontinuitet — ikke høy MΩ. Påstanden om at høy MΩ bekrefter «utmerket jord» som kontinuitet er grunnleggende feil.",
      D: "Tang i drift måler strøm — ikke PE-kontinuitet. Kontinuitet krever ohmmeter på avspent krets mellom PE-punkter.",
    },
    rule: "Kontinuitet = lav Ω (PE–PE). Isolasjon = høy MΩ (L–PE). Ikke bytt om.",
    examStrategy: {
      lookFor:
        "Scenario der noen kaller megger L–PE «PE-kontinuitet» med høy MΩ. Kandidaten skal identifisere måletype-forveksling.",
      keywords:
        "«kontinuitet = lav Ω», «isolasjon = høy MΩ», «målt feil størrelse», «50 MΩ ≠ kontinuitet» er fasitmarkører.",
      traps:
        "«Høy MΩ = utmerket jord» er hovedfellen. «For lavt 50 MΩ» og «tang i drift» er distraktorer.",
      elimination:
        "Steg 1: 50 MΩ = isolasjon, ikke kontinuitet. Steg 2: Strikk «PE skal ha høy MΩ». Steg 3: Strikk «for lavt» og tang. Steg 4: Velg måletype-forveksling.",
    },
  },

  M17: {
    whyCorrect:
      "Utjevningsforbindelser i våtrom kobler ledende deler (rør, kummer, armatur) til jordnett for lik potensial. Dette verifiseres med kontinuitetsmåling — lav Ω mellom utjevningspunkt og PE/hovedjord — på avspent kurs. Spenning L–N sier ingenting om utjevning. Zs er feilsløkke for utkobling — annet mål.",
    concept:
      "Utjevning er supplementær beskyttelse i våtrom — alle ledende deler skal ha definert forbindelse til PE. Målemetode: ohmmeter mellom utjevningsklemme og PE-skinne/hovedjord. Krav er lav impedans. Jording-modulen dekker Zs-teori — denne modulen eier målemetoden i praksis.",
    practical:
      "Inspektør på nytt våtrom ber om dokumentasjon. Montøren måler f.eks. 0,08 Ω mellom rørutjevningspunkt og PE-skinne med ohmmeter, noterer i verifikasjonsrapport. Ikke megger live, ikke spenning L–N som «bevis».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Zs ved stikk — full jording-modul» velges fordi «jord» trigger Zs-refleks. Utjevning verifiseres med kontinuitet — Zs er dimensjonering av feilsløkke, ikke utjevningsdokumentasjon.",
    wrong: {
      A: "Spenning L–N ved stikk bekrefter forsyning — ikke at rør/kummer er koblet til jordnett via utjevningsforbindelse.",
      B: "Zs måler total feilsløkkeimpedans for utkobling — ikke punkt-til-punkt utjevning. Feil modul og feil måleformål.",
      D: "Megger 500 V på live armatur er farlig og feil. Utjevning måles med kontinuitet på avspent kurs.",
    },
    rule: "Utjevning våtrom → kontinuitet lav Ω til PE/hovedjord. Avspent. Ikke Zs, ikke spenning.",
    examStrategy: {
      lookFor:
        "Spørsmål om dokumentere utjevningsforbindelser i våtrom. Kandidaten skal velge kontinuitet lav Ω til PE.",
      keywords:
        "«utjevningsforbindelser», «kontinuitet lav Ω», «PE/hovedjord», «avspent kurs» er fasitmarkører.",
      traps:
        "Zs og spenning L–N er klassiske feil. Megger live er farlig distraktor.",
      elimination:
        "Steg 1: Utjevning = lik potensial via PE → kontinuitet. Steg 2: Strikk Zs og spenning. Steg 3: Strikk megger live. Steg 4: Velg kontinuitet lav Ω.",
    },
  },

  M18: {
    whyCorrect:
      "Pip på multimeter i kontinuitetsmodus er rask felt-sjekk — nyttig for montør, men utilstrekkelig for verifikasjonsdokumentasjon etter FEL § 12. Protokoll krever dokumenterte tall, f.eks. 0,15 Ω mellom PE stikk og PE tavle. Pip alene gir ingen sporbarhet, ingen sammenligning med krav, og ingen revisjon.",
    concept:
      "FEL og NEK 400-6 krever dokumenterte måleresultater ved verifikasjon. Kontinuitetsmodus med pip er binær (under/ over terskel) — ikke erstatning for numerisk Ω-verdi. Profesjonell praksis: mål, noter tall, sammenlign med krav/retningslinjer. Pip kan brukes som forhåndssjekk før formell måling.",
    practical:
      "Montøren hører pip, men tar deretter ohmmeter-måling og skriver «0,15 Ω» i protokoll. Inspektør godkjenner tall — ikke «pip = OK». Ved avvik (f.eks. 2 Ω) dokumenteres avvik og utbedring før signering.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Pip = OK — ingen tall nødvendig» appellerer til hurtig feltpraksis. Eksamen tester FEL-dokumentasjonskrav — pip er supplement, ikke protokoll.",
    wrong: {
      A: "Pip alene oppfyller ikke verifikasjonsdokumentasjon. FEL § 12 krever måleresultater — ikke bare lydsignal.",
      C: "«PE finnes» uten verdi gir ingen sporbarhet eller sammenligning med krav. Verifikasjon krever tall.",
      D: "Spenning L–PE = 230 V bekrefter fase-til-jord spenning i TN — ikke PE-kontinuitet eller dokumentasjon av lav Ω.",
    },
    rule: "Verifikasjon: dokumenter målt Ω-verdi. Pip = rask sjekk, ikke protokoll alene.",
    examStrategy: {
      lookFor:
        "Scenario der montør vil dokumentere «pip = OK» uten tall. Kandidaten skal velge numerisk Ω-dokumentasjon.",
      keywords:
        "«målt Ω-verdi», «pip er rask sjekk», «FEL § 12», «dokumenterte måleresultater» er fasitmarkører.",
      traps:
        "«Pip = OK alene» er hovedfellen. «PE finnes uten verdi» og spenning L–PE er distraktorer.",
      elimination:
        "Steg 1: Protokoll krever tall → Ω-verdi. Steg 2: Strikk pip alene og «PE finnes». Steg 3: Strikk spenning. Steg 4: Velg målt Ω dokumentert.",
    },
  },

  M19: {
    whyCorrect:
      "Megger bruker høy testspenning (typisk 500 V DC) og skal kun brukes på avspent, verifisert spenningsløs krets etter FSE-rutine. Live meggering er livsfarlig — testspenning på 230 V AC gir kortslutning, skade på instrument og person, og ugyldige resultater. Hansker erstatter ikke avspenning.",
    concept:
      "Isolasjonsmåling krever at kretsen er spenningsløs: slå av, lås, spenningsprøver, deretter megger. PPE beskytter ved uhell — det er ikke tillatelse til å megge live. Megger på live gir meningsløse resultater fordi nettspenning interfererer. Phase 2 skiller «megger finnes» (P1) fra «megger brukes riktig» (P2).",
    practical:
      "Kollegaen foreslår live meggering — montøren avviser, slår av kurs, verifiserer med spenningsprøver, låser, deretter megger L–PE og N–PE. Dokumenterer MΩ-verdier i protokoll. Ingen PPE gjør live megger akseptabelt.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «OK med PPE klasse 00» og «megger på live er standard» appellerer til «jeg har verneutstyr». PPE er siste forsvar — avspenning er obligatorisk.",
    wrong: {
      B: "PPE klasse 00 beskytter ikke mot live meggering med 500 V testspenning på 230 V AC-anlegg. Avspenning er obligatorisk — hansker er ikke løsning.",
      C: "Megger på live er aldri standard for PE-kontinuitet eller isolasjon. Det er farlig og gir ugyldige resultater.",
      D: "Bare L–N trenger ikke avspenning er absurd — all meggering krever avspent krets. Alle ledere skal verifiseres spenningsløse.",
    },
    rule: "Megger = avspent + låst + spenningsprøver. Aldri live. PPE erstatter ikke avspenning.",
    examStrategy: {
      lookFor:
        "Scenario der kollega vil megge live «med hansker». Kandidaten skal avvise — avspenning obligatorisk.",
      keywords:
        "«aldri live megger», «avspent låst spenningsprøver», «farlig og feil», «500 V testspenning» er fasitmarkører.",
      traps:
        "PPE og «standard live megger» er klassiske feil. «Bare L–N» er absurd.",
      elimination:
        "Steg 1: Megger + live = farlig. Steg 2: Strikk PPE og «standard live». Steg 3: Strikk «bare L–N». Steg 4: Velg aldri — avspenning først.",
    },
  },

  M20: {
    whyCorrect:
      "Etter stikkbytte på bad trippes RCD ved hårføner. L–N OK, PE-kontinuitet 0,3 Ω (OK), men megger L–PE = 0,8 MΩ (lav). Lav L–PE isolasjon etter eget arbeid tyder sterkt på feilkobling i stikk — typisk N og PE byttet eller PE på feil klemme. PE-kontinuitet kan være OK mens isolasjon avslører feil kobling.",
    concept:
      "Etter endringsarbeid på stikk skal både kontinuitet og isolasjon verifiseres. Feil kobling gir ofte: normal spenning L–N (apparent OK), OK PE-kontinuitet (PE-leder finnes), men lav L–PE isolasjon og RCD-tripping ved belastning. Hårføner alene som årsak er mindre sannsynlig rett etter montørens stikkarbeid.",
    practical:
      "Montøren åpner stikk, finner N og PE byttet på klemmene, retter kobling, megger på nytt (>1 MΩ L–PE), tester RCD med hårføner. Dokumenterer i protokoll. Ikke skyld på utstyr uten å sjekke eget arbeid først.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Defekt hårføner alene» velges fordi hårføner er i scenarioet. Timing etter stikkbytte + lav L–PE peker mot installasjonsfeil — ikke tilfeldig utstyr.",
    wrong: {
      A: "Defekt hårføner alene er mulig, men rett etter stikkbytte med lav L–PE isolasjon er feilkobling mer sannsynlig. Sjekk eget arbeid først.",
      B: "RCD «for følsom» er sjelden årsak når isolasjon L–PE er 0,8 MΩ — det er faktisk lekkasje/feil, ikke følsomhetsproblem.",
      D: "Zs for høy er jording-modulens dimensjonering — ikke første forklaring på RCD-tripping etter stikkarbeid med lav L–PE.",
    },
    rule: "RCD etter stikkarbeid + lav L–PE → sjekk kobling (N/PE byttet). Kontinuitet alene holder ikke.",
    examStrategy: {
      lookFor:
        "Scenario: RCD etter stikkbytte, OK PE-kontinuitet, lav L–PE. Kandidaten skal mistenke feilkobling — ikke utstyr alene.",
      keywords:
        "«etter stikkbytte», «lav L–PE 0,8 MΩ», «N og PE byttet», «feil kobling i stikk» er fasitmarkører.",
      traps:
        "«Defekt hårføner» og «RCD for følsom» er klassiske feil. Zs er feil modul.",
      elimination:
        "Steg 1: Etter eget arbeid + lav L–PE → kobling. Steg 2: Strikk hårføner alene og RCD-følsom. Steg 3: Strikk Zs. Steg 4: Velg feilkobling N/PE.",
    },
  },
};
