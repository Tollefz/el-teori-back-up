/** Phase 2 Måling og feilsøking — quiz explanations M21–M40 (QUIZ_DRAFT_MAALING.md v1.0.0) */

export const EXPLANATIONS_PART2 = {
  M21: {
    whyCorrect:
      "PE-kontinuitet 0,2 Ω og Zs 1,8 Ω måler ulike ting. Kontinuitet verifiserer uavbrutt PE-leder punkt-til-punkt (stikk–tavle) med lav impedans. Zs er total impedans i feilsløyfen (fase → feil → PE → tilbake til kilde) og avgjør om vern utløser ved jordfeil. Begge er «jordrelatert», men de svarer på forskjellige spørsmål — ikke samme måling.",
    concept:
      "Modulgrense i El-Teori: måling-modulen eier kontinuitet som feilsøkingsverktøy; jording-modulen eier Zs-teori og dimensjonering. Kontinuitet kan være OK (0,2 Ω) mens Zs er for høy (1,8 Ω) hvis resten av feilsløyfen er svak. Å blande begrepene gir feil diagnose og feil tiltak ved verifikasjon.",
    practical:
      "Lærlingen måler 0,2 Ω PE-kontinuitet og tror jobben er ferdig. Montøren forklarer at Zs også må måles for å bekrefte rask utkobling — to separate målinger, to separate kriterier i protokoll. Kontinuitet med multimeter/pip; Zs med loop impedance meter etter metode.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Han har rett — begge er jordingsmotstand» forveksler PE-kontinuitet med loop impedance. Zs inkluderer hele feilsløyfen — ikke bare PE-leder mellom to punkter.",
    wrong: {
      A: "Kontinuitet og Zs er ikke «det samme». 0,2 Ω punkt-til-punkt PE er ikke 1,8 Ω feilsløkke — ulike måleformål og ulike instrumenter/metoder.",
      C: "Zs måles ikke med multimeter pip — det krever loop impedance meter eller beregnet metode. Pip er for kontinuitet.",
      D: "Kontinuitet krever ikke megger 500 V — det er isolasjon. Kontinuitet = lavspennings ohmmeter mellom PE-punkter.",
    },
    rule: "Kontinuitet = PE punkt-til-punkt (lav Ω). Zs = total feilsløkke. Ulike mål.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål som sammenligner PE-kontinuitet og Zs. Kandidaten skal skille punkt-til-punkt leder vs. total feilsløkke.",
      keywords:
        "«kontinuitet punkt-til-punkt», «Zs total feilsløkke», «ulike mål», «jording-modul dekker Zs» er fasitmarkører.",
      traps:
        "«Begge er jordingsmotstand» er hovedfellen. «Zs med pip» og «kontinuitet med megger» forveksler instrumenter.",
      elimination:
        "Steg 1: 0,2 Ω vs 1,8 Ω → ulike størrelser og formål. Steg 2: Strikk «samme måling». Steg 3: Strikk pip for Zs og megger for kontinuitet. Steg 4: Velg ulike mål.",
    },
  },

  M22: {
    whyCorrect:
      "RCD utløser ved regn, tørt inne, utelys-kurs mistenkt. Avspent: L–PE = 0,4 MΩ (lav), L–N = 18 MΩ (OK). Lav L–PE med normal L–N peker mot lekkasje fra fase til jord — typisk fukt i utendørs boks, armatur eller kabel. Neste steg er feilsøk utelys, reparasjon og ny isolasjonsmåling — ikke reset uten å finne lekkasje.",
    concept:
      "Isolasjonsmåling avgrenser feil: L–PE lav + L–N OK = feil mot jord, ikke kort mellom fase og nøytral. Fukt utendørs gir klassisk sesong-/væravhengig RCD-utløsning. Reset uten utbedring gir gjentatt tripping og uadressert sikkerhetsrisiko.",
    practical:
      "Montøren inspiserer utelys-armatur og boks, finner fukt/inngress, tørker og utbedrer tetning. Megger på nytt til L–PE ≥ krav (typisk ≥1 MΩ). Reset RCD og observer over flere regndager. Dokumenter i feilsøkingsrapport.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Reset RCD og observer» velges som enkel løsning. Regn + lav L–PE krever fysisk feilsøk — reset maskerer lekkasje.",
    wrong: {
      A: "Reset uten å finne og utbedre lekkasje gir gjentatt tripping og etterlater jordfeil uadressert.",
      B: "Bytte RCD uten å finne fukt/lekkasje løser ikke isolasjonssvikten — ny RCD vil også trippe.",
      D: "Øke vern til B20 løser ikke jordfeil/isolasjonssvikt — feil vern-type og feil tiltak for RCD-problem.",
    },
    rule: "Regn + lav L–PE + OK L–N → feilsøk utendørs fukt/lekkasje. Reparer, megger på nytt.",
    examStrategy: {
      lookFor:
        "Scenario: RCD ved regn, utelys mistenkt, lav L–PE. Kandidaten skal velge feilsøk utendørs — ikke reset eller RCD-byttet.",
      keywords:
        "«L–PE 0,4 MΩ», «L–N 18 MΩ OK», «fukt utelys», «reparer og mål på nytt» er fasitmarkører.",
      traps:
        "Reset og RCD-byttet er klassiske feil. Vernoppgradering er irrelevant for jordfeil.",
      elimination:
        "Steg 1: Lav L–PE + regn → lekkasje mot jord. Steg 2: L–N OK → avgrenset til L–PE. Steg 3: Strikk reset og RCD-byttet. Steg 4: Velg feilsøk utelys.",
    },
  },

  M23: {
    whyCorrect:
      "Megger bruker høy testspenning (500 V DC) som kan ødelegge elektronikk som TV, soundbar og ruter — selv om de er «av». Inngangskretser og kondensatorer tåler ikke testspenning. Før isolasjonsmåling skal all elektronikk frakobles fra kursen. Dette er standard feilsøkingsdisiplin — ikke tidsbesparende snarvei.",
    concept:
      "Isolasjonsmåling forutsetter at kursen er avspent og fri for skjermbare komponenter som kan ta skade eller gi feilavlesning. Elektronikk koblet til gir parallellbaner og kan både skades og maskere reell isolasjon. Phase 2 tester prosedyre — ikke bare «hva er megger».",
    practical:
      "Montøren ber eier koble fra TV, soundbar og ruter, bekrefter med visuell sjekk og eventuelt spenning L–N = 0. Deretter megger L–N, L–PE, N–PE. Dokumenterer MΩ-verdier. Ingen snarvei med tilkoblet elektronikk.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Megger med alt tilkoblet — sparer tid» appellerer til effektivitet. Skade på kundens utstyr og ugyldige resultater er konsekvensen.",
    wrong: {
      A: "Meggering med tilkoblet elektronikk risikerer skade og gir upålitelige resultater — aldri akseptabelt.",
      C: "Bare L–N er ikke nok — full verifikasjon krever L–PE og N–PE også. Dessuten løser ikke L–N-alene elektronikkproblemet.",
      D: "Multimeter Ω gir lav testspenning og avslører ikke samme isolasjonssvikt som megger — det er ikke «samme resultat» og ikke erstatning.",
    },
    rule: "Før megger: avspent + frakoble elektronikk. Full serie L–N, L–PE, N–PE.",
    examStrategy: {
      lookFor:
        "Scenario: meggering stuekurs med TV/ruter plugget. Kandidaten skal velge frakoble elektronikk.",
      keywords:
        "«frakoble elektronikk», «500 V kan ødelegge», «feilsøkingsdisiplin», «testspenning» er fasitmarkører.",
      traps:
        "«Sparer tid med alt tilkoblet» er hovedfellen. «Bare L–N» og «multimeter Ω i stedet» er distraktorer.",
      elimination:
        "Steg 1: Megger + elektronikk = skade. Steg 2: Strikk «megger med alt tilkoblet». Steg 3: Strikk «bare L–N» og Ω-erstatning. Steg 4: Velg frakoble elektronikk.",
    },
  },

  M24: {
    whyCorrect:
      "Sluttkontroll med kun L–N = 8 MΩ gir ufullstendig bilde. Feil kan sitte i L–PE eller N–PE uten at L–N avslører det. Verifikasjon og feilsøking krever alle relevante kombinasjoner: L–N, L–PE og N–PE — dokumentert i protokoll. Inspektør avviser korrekt fordi måleprogrammet er ufullstendig.",
    concept:
      "Isolasjonsmåling er systematisk: hver lederkombinasjon testes mot jord og hverandre. L–N OK alene utelukker ikke L–PE lekkasje (jordfeil) eller N–PE feil. NEK 400-6 og FEL § 12 forutsetter full serie ved verifikasjon.",
    practical:
      "Montøren supplerer med L–PE og N–PE. Finner kanskje L–PE = 0,5 MΩ som forklarer RCD-problemer — noe L–N alene ikke viste. Full protokoll signeres først når alle kombinasjoner er OK.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «8 MΩ er for høyt» forveksler verdi med ufullstendighet. 8 MΩ kan være OK for L–N — problemet er manglende L–PE og N–PE.",
    wrong: {
      A: "Spenning L–N live er ikke isolasjonsverifikasjon — det er feil metode og farlig som erstatning for megger på avspent kurs.",
      C: "8 MΩ L–N er ikke «for høyt» — det er typisk god isolasjon. Inspektøren avviser pga. ufullstendig måleprogram, ikke for høy verdi.",
      D: "Zs kan gjenstå som eget steg, men det umiddelbare mangler er L–PE og N–PE — ikke Zs som erstatning for full isolasjonsserie.",
    },
    rule: "Isolasjon: mål L–N + L–PE + N–PE. L–N alene = ufullstendig protokoll.",
    examStrategy: {
      lookFor:
        "Scenario: montør har kun L–N i protokoll, inspektør avviser. Kandidaten skal identifisere manglende L–PE og N–PE.",
      keywords:
        "«L–PE og N–PE mangler», «alle kombinasjoner», «ufullstendig protokoll», «verifikasjon» er fasitmarkører.",
      traps:
        "«8 MΩ for høyt» misforstår avvisningen. Spenning live og «kun Zs» er distraktorer.",
      elimination:
        "Steg 1: Kun L–N målt → ufullstendig. Steg 2: Strikk «for høyt» og spenning live. Steg 3: Strikk Zs som erstatning. Steg 4: Velg manglende L–PE og N–PE.",
    },
  },

  M25: {
    whyCorrect:
      "L–PE = 0,3 MΩ er under minimumskrav ≥ 1 MΩ. Under minimum betyr feil — fukt, skade, klemme eller degradering. Eier kan ikke få strøm «til helgen» uten forsvarlig anlegg. Riktig: reparer, tørk, megger på nytt til krav oppfylt — deretter idriftsettelse med dokumentasjon.",
    concept:
      "FEL § 12 krever at anlegg er forsvarlig og verifisert. Isolasjonskrav er absolutte minimumsgrenser — «nær nok» er ikke akseptabelt. Garasje med fukt/kondens kan gi midlertidig lav isolasjon som krever utbedring, ikke unntak.",
    practical:
      "Montøren finner fukt i boks, tørker og varmer, utbedrer tetning, megger på nytt til f.eks. 5 MΩ L–PE. Først da idriftsetter han og signerer protokoll. Eier informeres om forsinkelse — sikkerhet går foran deadline.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Idriftsett — 0,3 MΩ er nok for garasje» appellerer til kundepress og «garasje er mindre kritisk». Krav gjelder uansett romtype.",
    wrong: {
      A: "0,3 MΩ under 1 MΩ minimum er aldri «nok» — verken for garasje eller bolig. Idriftsettelse er ulovlig/uforsvarlig.",
      B: "Bytte RCD løser ikke lav isolasjon — lekkasje forblir og RCD vil trippe eller verre: feil forblir uadressert.",
      C: "Extra PE uten å utbedre isolasjonssvikt løser ikke 0,3 MΩ — og «slippe megger» er brudd på verifikasjon.",
    },
    rule: "Isolasjon under minimum → ikke idriftsett. Reparer, megger på nytt til krav oppfylt.",
    examStrategy: {
      lookFor:
        "Scenario: 0,3 MΩ vs ≥1 MΩ krav, eier vil ha strøm raskt. Kandidaten skal velge utbedring før idriftsettelse.",
      keywords:
        "«under minimum», «ikke idriftsett», «reparer tørk megger på nytt», «FEL § 12 forsvarlig» er fasitmarkører.",
      traps:
        "«Nok for garasje» og RCD-byttet er klassiske feil under kundepress.",
      elimination:
        "Steg 1: 0,3 < 1 MΩ → feil. Steg 2: Strikk idriftsett og RCD-byttet. Steg 3: Strikk extra PE uten megger. Steg 4: Velg reparer og mål på nytt.",
    },
  },

  M26: {
    whyCorrect:
      "RCD trippes på stuekurs. Ved tavle med alle stikk frakoblet: L–PE = 25 MΩ OK. Koble til lampe A → tripping. Lampe B → OK. Eliminasjon lokaliserte feilen til lampe A (eller dens tilkobling) — ikke fast installasjon i vegg eller defekt RCD.",
    concept:
      "Systematisk eliminasjon halverer problemrommet. God isolasjon ved tavle uten last utelukker fast installasjon som primær årsak. Feil ved én spesifikk last peker mot utstyr eller stikk den er koblet til. Dette er kjernemetode i L5 feilsøking.",
    practical:
      "Montøren kobler fra lampe A, inspiserer ledning og stikk, finner kanskje skade i lampeledning eller feil i stikk A er koblet til. Utbedrer eller kasserer lampe A. Reset RCD, test med lampe B og andre laster. Dokumenterer eliminasjonslogg.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Feil i fast installasjon i vegg» ignorerer eliminasjonsresultatet. 25 MΩ ved tavle + feil kun med lampe A peker mot utstyr — ikke kabel i vegg.",
    wrong: {
      A: "Fast installasjon i vegg er usannsynlig når isolasjon ved tavle er OK og kun én last gir tripping.",
      B: "Defekt RCD er usannsynlig når én lampe konsekvent gir tripping og annen lampe ikke — RCD reagerer korrekt på feil.",
      D: "Zs for høy i hele boligen forklarer ikke selektiv tripping med lampe A alene — eliminasjon peker mot lokal utstyr/feil.",
    },
    rule: "Eliminasjon: OK ved tavle + feil med én last → defekt utstyr/tilkobling.",
    examStrategy: {
      lookFor:
        "Scenario: RCD, OK isolasjon ved tavle, tripping kun med lampe A. Kandidaten skal velge defekt utstyr via eliminasjon.",
      keywords:
        "«eliminasjon», «lampe A tripping lampe B OK», «25 MΩ ved tavle», «defekt utstyr» er fasitmarkører.",
      traps:
        "«Fast installasjon i vegg» og «defekt RCD» ignorerer eliminasjonsdata.",
      elimination:
        "Steg 1: OK ved tavle uten last → installasjon sannsynligvis OK. Steg 2: Kun lampe A → utstyr. Steg 3: Strikk vegg og RCD. Steg 4: Velg defekt utstyr/tilkobling.",
    },
  },

  M27: {
    whyCorrect:
      "RCD trippes bare om vinteren i kald garasje. L–PE varierer 0,6–1,2 MΩ med temperatur tyder på fukt/kondens som påvirker isolasjon — ikke følsom RCD eller «høy MΩ = jordfeil». Intermittent sesongfeil krever feilsøk av varme/kabel/boks — ikke blind reset eller RCD-byttet.",
    concept:
      "Isolasjon er temperatur- og fuktavhengig. Kondens på kald kabel/boks i uisolert garasje gir midlertidig lav L–PE som trigger RCD. Variasjon 0,6–1,2 MΩ er rødt flagg — ikke «OK fordi noen ganger over 1 MΩ». Feilsøk fysisk tilstand, forbedre tetning/varme.",
    practical:
      "Montøren inspiserer garasje-boks og kabelinngang, finner kondens, installerer varme/kappe eller flytter boks, tørker og megger ved kald temperatur til stabil OK. Dokumenterer sesongtest. Ikke bytt til 300 mA RCD for å «løse» problemet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «RCD for følsom — bytt til 300 mA» maskerer isolasjonssvikt og svekker personbeskyttelse drastisk.",
    wrong: {
      A: "300 mA RCD reduserer personbeskyttelse — løser ikke fukt/kondens og er feil tiltak for intermittent jordfeil i garasje.",
      C: "Høy MΩ betyr god isolasjon — ikke jordfeil. Variasjon ned til 0,6 MΩ om vinteren er problemet, ikke «høy MΩ».",
      D: "B16 for lite er irrelevant for RCD-tripping pga. isolasjon — dette er jordfeil/lekkasje, ikke overlast.",
    },
    rule: "Sesong-RCD + variabel L–PE → fukt/kondens. Feilsøk fysisk — ikke bytt RCD blindt.",
    examStrategy: {
      lookFor:
        "Scenario: vinter-RCD i garasje, L–PE varierer med temperatur. Kandidaten skal velge fukt/kondens-feilsøk.",
      keywords:
        "«vinteren kald garasje», «L–PE varierer 0,6–1,2 MΩ», «fukt/kondens», «intermittent» er fasitmarkører.",
      traps:
        "«RCD for følsom 300 mA» er hovedfellen. «Høy MΩ = jordfeil» og B16 er distraktorer.",
      elimination:
        "Steg 1: Sesong + variabel isolasjon → fukt. Steg 2: Strikk RCD 300 mA og B16. Steg 3: Strikk «høy MΩ = jordfeil». Steg 4: Velg fukt/kondens-feilsøk.",
    },
  },

  M28: {
    whyCorrect:
      "Multimeter i Ω viser 2 MΩ mellom L og PE på avspent kurs — kollegaen sier «bra, ingen megger nødvendig». Inspektør krever megger med rette: megger 500 V DC avslører svak isolasjon som lavspennings ohmmeter ikke ser. Verifikasjon og feilsøking krever riktig instrument — ikke «good enough» multimeter.",
    concept:
      "Testspenning bestemmer følsomhet. Multimeter Ω bruker typisk noen volt — tåler ikke avdekke fuktighet, kondens eller marginal isolasjon. Megger 500 V er standard for isolasjonsverifikasjon. 2 MΩ på multimeter kan skjule 0,5 MΩ på megger — under krav.",
    practical:
      "Montøren henter megger, megger L–PE og finner kanskje 0,4 MΩ — under krav. Utbedrer, megger på nytt til OK. Inspektør godkjenner megger-resultat — ikke multimeter 2 MΩ alene.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Multimeter er nok» sparer tid men gir falsk trygghet. Eksamen tester instrumentvalg — megger vs. multimeter for isolasjon.",
    wrong: {
      A: "Multimeter lav testspenning er ikke tilstrekkelig for verifikasjons-isolasjon — megger kreves.",
      B: "De er ikke «samme måling» — testspenning og følsomhet er fundamentalt forskjellige.",
      C: "Kun visuell inspeksjon erstatter ikke isolasjonsmåling — absurd distraktor.",
    },
    rule: "Isolasjonsverifikasjon → megger 500 V. Multimeter Ω avslører ikke svak isolasjon.",
    examStrategy: {
      lookFor:
        "Scenario: multimeter 2 MΩ vs. inspektør krever megger. Kandidaten skal støtte inspektør — riktig instrument for isolasjon.",
      keywords:
        "«megger høy testspenning», «multimeter lav spenning», «svak isolasjon multimeter ikke ser», «verifikasjon» er fasitmarkører.",
      traps:
        "«Multimeter nok» og «samme måling» er klassiske feil.",
      elimination:
        "Steg 1: Verifikasjon isolasjon → megger. Steg 2: Strikk multimeter alene og «samme måling». Steg 3: Strikk visuell alene. Steg 4: Velg inspektør har rett.",
    },
  },

  M29: {
    whyCorrect:
      "Hele kontorfløy mister strøm, kantine (egen kurs) har strøm, felles RCD/hoved for kontor står ut. Symptomet sitter på felles nivå — ikke enkelt kontorrom. Feilsøking starter ved tavle og enlinjeskjema for å avgrense hierarki: hva deles, hva er separat. Deretter hypotese → måling systematisk.",
    concept:
      "Systematisk feilsøking følger anleggets struktur. Kantine OK + kontorfløy ute tyder på felles beskyttelse/forsyning for kontor — ikke tilfeldig rom. Enlinjeskjema viser kurs hierarki. Feilsøk der symptommet oppstår i hierarkiet — deretter nedover.",
    practical:
      "Montøren åpner hovedtavle, leser enlinjeskjema, ser at kontorfløy går via felles RCD som står ut. Kantine har egen kurs før RCD. Han feilsøker kurser bak utløst RCD med eliminasjon — ikke tilfeldig rom eller Zs på hvert kontor som første steg.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Feilsøk enkelt kontorrom tilfeldig» ignorerer hierarki. Symptom på felles nivå krever tavle-start — ikke rom-lotteri.",
    wrong: {
      A: "Tilfeldig enkeltrom ignorerer at hele fløy er ute og kantine OK — feil nivå i hierarkiet.",
      B: "Zs på hvert kontor er jording-modul dimensjonering — ikke første steg ved felles RCD ut.",
      C: "Bytte alle gruppevern uten diagnose er symptombehandling og dyrt — finn årsak først.",
    },
    rule: "Symptom på felles nivå → start tavle + enlinjeskjema. Hypotese → måling.",
    examStrategy: {
      lookFor:
        "Scenario: hele fløy ute, annen kurs OK, felles RCD ut. Kandidaten skal velge tavle/hierarki-start.",
      keywords:
        "«tavle + enlinjeskjema», «felles nivå vs lokal kurs», «hypotese → måling», «kantine egen kurs OK» er fasitmarkører.",
      traps:
        "Tilfeldig rom, Zs på hvert kontor, og vernbytte er klassiske feil.",
      elimination:
        "Steg 1: Hele fløy + felles RCD → felles nivå. Steg 2: Kantine OK → avgrenset. Steg 3: Strikk tilfeldig rom og Zs. Steg 4: Velg tavle + skjema.",
    },
  },

  M30: {
    whyCorrect:
      "RCD 30 mA utløser ved vaskemaskin. Første handling: eliminer utstyr (frakoble vaskemaskin, test andre laster) og megger L–PE / PE-kontinuitet — bekreft jordfeil/isolasjon før komponentbytte. Bytte RCD, reset eller skru opp vern er symptombehandling uten diagnose.",
    concept:
      "L5-tabell for RCD-utløsning: megger/PE og eliminasjon først — ikke reset eller bytte RCD. Symptom ≠ defekt RCD. Vaskemaskin kan ha lekkasje, eller installasjon kan ha feil — måling avgjør.",
    practical:
      "Montøren frakobler vaskemaskin. RCD holder → vaskemaskin mistenkt. Megger vaskemaskin og kurs L–PE. Finner lekkasje i maskin eller feil i stikk. Utbedrer, reset, funksjonstest. RCD byttes kun hvis måling bekrefter defekt RCD etter eliminering.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Bytt RCD» og «reset og se om det holder» er hurtigløsninger som maskerer jordfeil.",
    wrong: {
      A: "Bytte RCD uten feilsøk løser ikke lekkasje i vaskemaskin eller installasjon — ny RCD vil også trippe.",
      B: "Reset uten feilsøk er farlig — gjentatt tripping og uadressert jordfeil.",
      C: "Skru opp vern løser ikke RCD-problem — feil vern-type og farlig tiltak.",
    },
    rule: "RCD utløser → eliminer utstyr + megger L–PE + PE-kontinuitet. Ikke bytt RCD først.",
    examStrategy: {
      lookFor:
        "Scenario: RCD ved vaskemaskin, spør om første handling. Kandidaten skal velge eliminasjon + isolasjon/PE — ikke reset eller RCD-byttet.",
      keywords:
        "«eliminer utstyr», «megger L–PE», «PE-kontinuitet», «før komponentbytte», «symptom ≠ defekt RCD» er fasitmarkører.",
      traps:
        "RCD-byttet, reset, og vernoppgradering er klassiske feil.",
      elimination:
        "Steg 1: RCD trippet → finn årsak. Steg 2: Strikk bytt RCD og reset. Steg 3: Strikk skru opp vern. Steg 4: Velg eliminasjon + megger/PE.",
    },
  },

  M31: {
    whyCorrect:
      "B16 løser etter 20–30 minutter med ovn og varmeovn — ikke umiddelbart. Dette tyder på termisk overlast: vedvarende Ib nær eller over In over tid. Første målevalg: strømtang på L for å bekrefte vedvarende høy strøm. Megger L–PE og Zs er feil første steg for termisk mønster.",
    concept:
      "Tidsprofil skiller feiltyper: umiddelbart = kort/jordfeil; etter 20–30 min = termisk overlast. Strømmåling dokumenterer faktisk Ib vs. In. To ovner på B16 kan gi 13–16 A+ vedvarende — termisk akkumulering utløser vern.",
    practical:
      "Montøren klemmer tang på L med begge ovner på, leser f.eks. 15,5 A over 20 min, dokumenterer. Anbefaler fordeling av last eller oppgradering. Megger er irrelevant når mønsteret er termisk overlast.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Megger L–PE» velges fordi «feilsøk = megger». Termisk utløsning etter tid krever strømmåling — ikke isolasjon som første steg.",
    wrong: {
      A: "Megger L–PE er for jordfeil/isolasjon — ikke termisk overlast etter 20–30 min med kjente varmelaster.",
      C: "Zs-beregning er jording-modul — ikke første målevalg for termisk vernutløsning.",
      D: "Bytt til B25 uten å måle og bekrefte overlast er symptombehandling — må Ib først.",
    },
    rule: "Vern løser etter tid → termisk overlast. Første måling: strømtang Ib vs. In.",
    examStrategy: {
      lookFor:
        "Scenario: B16 etter 20–30 min med ovner, ikke umiddelbart. Kandidaten skal velge strømtang som første måling.",
      keywords:
        "«20–30 minutter», «termisk overlast», «strømtang på L», «vedvarende høy I nær In» er fasitmarkører.",
      traps:
        "Megger, Zs, og B25 er feil for termisk tidsmønster.",
      elimination:
        "Steg 1: Etter tid + ovner → termisk. Steg 2: Strikk megger og Zs. Steg 3: Strikk B25 uten måling. Steg 4: Velg strømtang.",
    },
  },

  M32: {
    whyCorrect:
      "Etter reparert løs PE-klemme krever FEL § 12 relevante målinger på nytt — kontinuitet, eventuelt isolasjon — pluss funksjonstest, dokumentert. «Fikset» på SMS eller RCD testknapp alene oppfyller ikke verifikasjon etter reparasjon. Måling bekrefter at tiltaket løste problemet.",
    concept:
      "Reparasjon uten re-verifikasjon er uprofesjonelt og ulovlig. FEL krever at endringer og reparasjoner verifiseres. PE-klemme utbedret → mål PE-kontinuitet på nytt (skal være << 1 Ω), test at «prikk» er borte, dokumenter i rapport.",
    practical:
      "Montøren strammer PE-klemme, måler 0,12 Ω stikk–tavle, tester berøring med spenningssatt kurs (forsvarlig metode) eller isolasjon, signerer protokoll. Eier får dokumentert rapport — ikke SMS.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «RCD testknapp alene» og «ingen kontroll ved reparasjon» undervurderer FEL § 12. Testknapp sjekker RCD — ikke PE-kontinuitet etter reparasjon.",
    wrong: {
      A: "SMS «fikset» uten måledokumentasjon oppfyller ikke FEL § 12 verifikasjonskrav.",
      C: "RCD testknapp verifiserer RCD-funksjon — ikke PE-kontinuitet etter reparert klemme.",
      D: "Ingen kontroll ved reparasjon er direkte brudd på FEL — alltid re-mål etter utbedring.",
    },
    rule: "Etter reparasjon: mål på nytt (kontinuitet/isolasjon) + funksjonstest + dokumenter.",
    examStrategy: {
      lookFor:
        "Scenario: PE-klemme reparert etter «prikk». Kandidaten skal velge re-måling dokumentert — ikke SMS eller testknapp alene.",
      keywords:
        "«FEL § 12», «målinger på nytt», «kontinuitet ev. isolasjon», «funksjonstest dokumentert» er fasitmarkører.",
      traps:
        "SMS, RCD testknapp alene, og «ingen kontroll» er klassiske feil.",
      elimination:
        "Steg 1: Reparasjon → re-verifiser. Steg 2: Strikk SMS og testknapp alene. Steg 3: Strikk «ingen kontroll». Steg 4: Velg mål på nytt + dokumenter.",
    },
  },

  M33: {
    whyCorrect:
      "RCD med 8 kurser tripper. Frakoble 4 kurser → RCD holder. Frakoble 2 til av de gjenværende → tripper igjen. Dette er halvering/eliminasjon — problemrommet innsnevret til 2 aktive kurser blant de 4 som var tilkoblet. Systematisk metode — ikke tilfeldig prøving.",
    concept:
      "Eliminasjon (halvering) er kjernemetode i L5: del problemsettet, observer, halver igjen til én kurs gjenstår. 8 → 4 OK → 4 mistenkt → 2 av → 2 aktive kurser igjen som bærer feil. Effektiv og dokumenterbar feilsøking.",
    practical:
      "Montøren dokumenterer hvilke 4 kurser som var frakoblet første gang, hvilke 2 som ble frakoblet andre gang. Feilsøker de 2 gjenværende aktive med megger og inspeksjon til feil lokaliseres på én kurs.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Tilfeldig prøving uten metode» undervurderer den systematiske halveringen som faktisk ble utført.",
    wrong: {
      A: "Frakobling i halveringsmønster med observasjon av RCD-status er definert eliminasjon — ikke tilfeldig.",
      C: "RCD tåler normal eliminasjon — testing ødelegger ikke vern med mindre det er defekt (usannsynlig når mønster er konsistent).",
      D: "Full Zs-kontroll før eliminasjon er unødvendig tidsbruk — eliminasjon lokaliserer kurs først.",
    },
    rule: "RCD + flere kurser → halver/eliminer til én kurs. Dokumenter hvert steg.",
    examStrategy: {
      lookFor:
        "Scenario: RCD, 8 kurser, halveringsmønster beskrevet. Kandidaten skal gjenkjenne eliminasjon — innsnevret til 2 kurser.",
      keywords:
        "«halvering/eliminasjon», «4 frakoblet holder», «2 til av tripper», «innsnevret til 2 kurser» er fasitmarkører.",
      traps:
        "«Tilfeldig prøving» og «ødelagt RCD» undervurderer metoden.",
      elimination:
        "Steg 1: Systematisk frakobling + observasjon = eliminasjon. Steg 2: Strikk «tilfeldig». Steg 3: Strikk Zs først. Steg 4: Velg halvering til 2 kurser.",
    },
  },

  M34: {
    whyCorrect:
      "«Ingen strøm i soverommet» er symptom — observasjon eier opplever. «B16 utløst» er også symptom/observasjon. Årsak er hvorfor vern løste: overlast, kortslutning, jordfeil — dette finnes ved måling og feilsøking etterpå. Symptom og årsak er grunnleggende faglig skille i systematisk feilsøking.",
    concept:
      "Feilsøkingsdisiplin skiller hva kunden ser (symptom) fra hva tekniker må finne (årsak). Utløst vern er ikke diagnose — det er startpunkt. Slå inn vern uten feilsøk gir gjentakelse. «Defekt vern» som standardårsak er lat diagnose.",
    practical:
      "Montøren noterer: Symptom = ingen strøm soverom. Observasjon = B16 ut. Deretter feilsøker han: strømtang, megger, eliminasjon til årsak identifiseres (f.eks. jordfeil i lampe). Dokumenterer årsak separat fra symptom i rapport.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Symptom og årsak er det samme» og «slå inn vern — ofte holder det» undervurderer feilsøkingsdisiplin.",
    wrong: {
      A: "«Ingen strøm» er hva eier opplever (symptom) — ikke årsaken. Årsak krever feilsøking.",
      C: "Slå inn vern uten feilsøk er symptombehandling — vern vil sannsynligvis løse igjen.",
      D: "Årsak er sjelden «alltid defekt vern» — vern reagerer på underliggende feil i de fleste tilfeller.",
    },
    rule: "Symptom = observasjon. Årsak = hvorfor (måles/finner). Utløst vern ≠ diagnose.",
    examStrategy: {
      lookFor:
        "Konseptspørsmål om symptom vs. årsak ved utløst vern. Kandidaten skal skille observasjon fra diagnose.",
      keywords:
        "«symptom = ingen strøm», «årsak = hvorfor vern løste», «måles/finner du etterpå» er fasitmarkører.",
      traps:
        "«Samme ting» og «slå inn uten feilsøk» er klassiske feil.",
      elimination:
        "Steg 1: Ingen strøm = symptom. Steg 2: Utløst vern = observasjon, ikke årsak. Steg 3: Strikk «samme» og «slå inn uten feilsøk». Steg 4: Velg faglig skille.",
    },
  },

  M35: {
    whyCorrect:
      "Montøren viser 230 V L–N etter stikkbytte på bad og sier «anlegget er OK». Faglig mangler: spenning L–N sier ingenting om PE-kobling eller isolasjon. Etter stikkarbeid skal PE-kontinuitet og megger L–PE verifiseres — klassisk NEK 400-6 / ELE3030-krav. RCD-tripping med hårføner bekrefter at noe mangler.",
    concept:
      "Spenning alene ≠ verifisert installasjon. Stikkarbeid kan gi feilkobling (N/PE byttet) med normal L–N. Full verifikasjon etter endring: kontinuitet PE, isolasjon L–PE/N–PE, funksjonstest RCD. L6 integrert scenario — typisk eksamensfelle.",
    practical:
      "Montøren måler PE-kontinuitet stikk–tavle og megger L–PE. Finner feilkobling, retter, dokumenterer. Hårføner-test uten tripping. 230 V L–N alene var utilstrekkelig «bevis».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «230 V L–N beviser full NEK 400-6-verifikasjon» er den vanligste feilen — spenning er ett av mange målepunkter.",
    wrong: {
      A: "230 V L–N alene oppfyller ikke NEK 400-6 verifikasjon — kontinuitet og isolasjon kreves etter stikkarbeid.",
      C: "Zs er jording-modul — relevant som eget steg, men umiddelbar mangler etter stikkarbeid er PE/isolasjon, ikke Zs alene.",
      D: "RCD testknapp er ett funksjonstest-element — erstatter ikke PE-kontinuitet og isolasjon etter endringsarbeid.",
    },
    rule: "Etter stikkarbeid: PE-kontinuitet + megger L–PE. 230 V L–N alene holder ikke.",
    examStrategy: {
      lookFor:
        "Scenario: stikkbytte bad, RCD tripping, montør viser bare L–N. Kandidaten skal identifisere manglende PE/isolasjon-verifikasjon.",
      keywords:
        "«230 V L–N sier ingenting om PE/isolasjon», «PE-kontinuitet + megger L–PE», «etter stikkarbeid» er fasitmarkører.",
      traps:
        "«L–N = full verifikasjon» er hovedfellen. Zs og testknapp alene er distraktorer.",
      elimination:
        "Steg 1: Stikkarbeid + RCD tripping → mer enn L–N. Steg 2: Strikk «L–N = full verifikasjon». Steg 3: Strikk Zs/testknapp alene. Steg 4: Velg PE + isolasjon.",
    },
  },

  M36: {
    whyCorrect:
      "Spørsmålet ber om hvilken påstand som er FEIL. «Megger på live sparer tid — alltid tillatt med hansker» er livsfarlig og faglig absurd. Megger krever avspent krets. De andre påstandene er korrekte: tang kun L, megger avspent, 0 V krever spenningsprøver.",
    concept:
      "L6 «finn feil påstand» tester sikkerhetsgrunnlag. Megger live = brudd på FSE og meningsløse resultater. Hansker er ikke tillatelse. Dette er topp 10 målefeil på eksamen.",
    practical:
      "Kandidaten skal raskt eliminere tre korrekte påstander og velge den livsfarlige. I praksis: alltid avspenning før megger — ingen unntak for «hansker».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Kandidater leser for fort og velger en «riktig» påstand i stedet for den feilaktige. Spørsmålet ber eksplisitt om FEIL påstand.",
    wrong: {
      A: "Tang rundt kun L gir riktig strøm — dette er korrekt påstand, ikke den feilaktige.",
      B: "Megger krever avspent krets — korrekt påstand.",
      D: "0 V på multimeter krever spenningsprøver før inngrep — korrekt FSE-påstand.",
    },
    rule: "Finn feil påstand: megger live = alltid feil. Les «hvilken er FEIL» nøye.",
    examStrategy: {
      lookFor:
        "Fire påstander, spør hvilken er FEIL. Kandidaten skal velge megger-live-påstanden.",
      keywords:
        "«hvilken er feil», «megger på live», «alltid tillatt med hansker», «L6 topp 10» er markører.",
      traps:
        "Velge riktig påstand (tang, avspent, spenningsprøver) fordi man leser for fort.",
      elimination:
        "Steg 1: Les «FEIL» i oppgaven. Steg 2: Megger live = absurd. Steg 3: Strikk de tre korrekte påstandene om tang, avspenning og spenningsprøver. Steg 4: Velg megger live-påstanden.",
    },
  },

  M37: {
    whyCorrect:
      "90 V L–N uten last som faller til 0 V under liten last tyder på fantom-/indusert spenning ved åpen eller høyimpedans nøytral. Kapasitiv kobling kan gi «villedende» spenning uten fungerende krets. Test under last og sjekk N–PE avslører nøytralfeil — spenning alene ≠ fungerende forsyning.",
    concept:
      "Høyimpedans N gir spenningsdeling og indusert spenning som forsvinner når last trekker strøm og «laster ned» kretsen. N–PE forhøyet bekrefter nøytralproblem. Ingen vern utløst fordi strømmen er minimal — men kretsen er ikke brukbar.",
    practical:
      "Montøren kobler liten last (lampe), ser spenning falle til 0 V, måler N–PE (f.eks. 50 V+). Finner løs N-klemme i boks. Etter reparasjon: 230 V L–N med og uten last, N–PE ≈ 0 V.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Normal variasjon i nett» og «defekt multimeter» undervurderer klassisk fantomspenning ved åpen N.",
    wrong: {
      A: "90 V → 0 V under liten last er ikke normal nettvariasjon — det tyder på åpen/høyimpedans N.",
      B: "Konsistent mønster (90 V uten last, 0 V med last) er sannsynligvis riktig multimeter — ikke defekt instrument.",
      D: "For lav Zs er jording-tema — ikke forklaring på fantomspenning uten last.",
    },
    rule: "Villedende U uten last + fall med last → sjekk N–PE, mistenk åpen N.",
    examStrategy: {
      lookFor:
        "Scenario: 90 V uten last, 0 V med liten last, ingen vern ut. Kandidaten skal velge fantomspenning/åpen N.",
      keywords:
        "«fantom/indusert spenning», «åpen høyimpedans nøytral», «test under last», «N–PE» er fasitmarkører.",
      traps:
        "Nettvariasjon og defekt multimeter er klassiske feil.",
      elimination:
        "Steg 1: U uten last, 0 med last → ikke ekte forsyning. Steg 2: Strikk nettvariasjon og defekt meter. Steg 3: Strikk Zs. Steg 4: Velg fantomspenning/åpen N.",
    },
  },

  M38: {
    whyCorrect:
      "Reset uten feilsøk er farlig — gjentatt tripping, uadressert jordfeil og brannrisiko. RCD indikerer feil som må finnes med isolasjon, PE-kontinuitet og eliminasjon før normal drift gjenopptas. Kundepress endrer ikke faglig plikt.",
    concept:
      "L6 #8: reset uten feilsøk er eksamensfelle og praksisfelle. RCD er indikator — ikke «bare reset og glem». Jordfeil kan eskalere. FEL krever forsvarlig anlegg — reset maskerer feil.",
    practical:
      "Montøren forklarer eier at reset uten diagnose er uakseptabelt, feilsøker med megger og eliminasjon, utbedrer feil, deretter reset og funksjonstest. Dokumenterer — selv under tidspress.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Reset 3 ganger — da holder det statistisk» og «bytt RCD — raskere» appellerer til tidspress — begge er feil.",
    wrong: {
      A: "Reset alene er aldri nok — RCD testknapp er selvtest av vern, ikke feilsøk av jordfeil.",
      B: "Gjentatt reset uten feilsøk er farlig — statistikk erstatter ikke diagnose.",
      C: "Bytte RCD er raskere men løser ikke lekkasje — ny RCD vil også trippe.",
    },
    rule: "RCD trippet → finn årsak (isolasjon/PE/eliminasjon) før reset. Aldri reset alene under press.",
    examStrategy: {
      lookFor:
        "Scenario: eier vil bare resette under tidspress. Kandidaten skal avvise reset uten feilsøk.",
      keywords:
        "«reset uten feilsøk farlig», «finn årsak», «isolasjon/PE/eliminasjon», «L6 #8» er fasitmarkører.",
      traps:
        "Reset 3 ganger og RCD-byttet for hastighet er klassiske feil.",
      elimination:
        "Steg 1: Tripping = feil finnes. Steg 2: Strikk reset alene og «3 ganger». Steg 3: Strikk RCD-byttet for hastighet. Steg 4: Velg feilsøk først.",
    },
  },

  M39: {
    whyCorrect:
      "Eksamensspørsmål om tripping på kjøkkenkurs — hvilken første handling hører IKKE hjemme i måling/feilsøking-modulen. «Regn Zs og sammenlign med tabell 41A» er jording/vern-dimensjonering — ikke standard første feilsøkingssteg her. Strømtang, megger L–PE og PE-kontinuitet er modulens kjerneverktøy ved praktisk feilsøking.",
    concept:
      "Modulgrense L6: Zs-tabell og B/C/D-valg hører til jording/vern-modul. Feilsøking starter med symptom, instrumentvalg (tang, megger, kontinuitet), eliminasjon — ikke loop impedance-beregning som første steg ved tripping.",
    practical:
      "Ved kjøkken-tripping: strømtang for overlast, megger ved RCD-tripping, PE ved «prikk». Zs kan måles senere i verifikasjon — ikke som første feilsøkingshandling i denne modulens kontekst.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Zs høres faglig ut og velges fordi «jord» er i temaet — men modulgrense ekskluderer det som første steg her.",
    wrong: {
      A: "Strømtang for overlast er riktig første handling i modulen — ikke «hører ikke hjemme».",
      C: "Megger L–PE ved RCD-tripping er kjernemetode — hører hjemme.",
      D: "PE-kontinuitet ved «prikk» er modulens tema — hører hjemme.",
    },
    rule: "Modulgrense: Zs-tabell = jording/vern. Feilsøking her = tang/megger/PE/eliminasjon.",
    examStrategy: {
      lookFor:
        "Spør hvilken handling IKKE hører hjemme — modulgrense mot Zs-beregning.",
      keywords:
        "«hører ikke hjemme», «regn Zs tabell 41A», «jording/vern-dimensjonering», «modulgrense L6» er markører.",
      traps:
        "Velge tang/megger/PE fordi de høres riktige ut — spørsmålet ber om unntaket.",
      elimination:
        "Steg 1: «IKKE hjemme» = finn jording-modul-tema. Steg 2: Zs-tabell = jording. Steg 3: Tang, megger, PE = denne modulen. Steg 4: Velg Zs-beregning.",
    },
  },

  M40: {
    whyCorrect:
      "Under tidspress på eksamen: beste rekkefølge før probene settes på ukjent feil i tavle er systematikk — symptom → riktig instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter. L6 fem-stegs sjekkliste slår gjetting og tilfeldig måling.",
    concept:
      "Eksamen tester prosess, ikke bare enkeltmåling. Ukjent feil krever: forstå symptom, velg instrument, vurder sikkerhet (CAT III for tavle, avspenning ved inngrep), deretter mål med dokumentasjon. Megger live, vernbytte først, og tilfeldig måling er farlige/feil.",
    practical:
      "Kandidaten leser scenario, identifiserer symptom (f.eks. vern ut), velger U-modus for spenning eller tang for strøm avhengig av hypotese, sjekker CAT III, noterer verdier. Ved inngrep: avspenning og spenningsprøver først.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Mål alt tilfeldig — tid spart» og «start med megger live» er feller under tidspress — systematikk er raskere på eksamen.",
    wrong: {
      A: "Tilfeldig måling gir kaos og farlige feil — systematikk er effektiv under tidspress.",
      B: "Megger live i tavle er livsfarlig — aldri startpunkt.",
      C: "Bytt vern først uten diagnose er symptombehandling — feil rekkefølge.",
    },
    rule: "Eksamen/tavle: symptom → instrument → sikkerhet (CAT/avspenning) → mål og noter.",
    examStrategy: {
      lookFor:
        "Spørsmål om beste målerutine-rekkefølge under tidspress i tavle. Kandidaten skal velge L6 systematikk.",
      keywords:
        "«symptom → instrument → sikkerhet → mål og noter», «5-stegs sjekkliste», «CAT avspenning», «systematikk» er fasitmarkører.",
      traps:
        "Tilfeldig måling, megger live, og vernbytte først er klassiske feil under tidspress.",
      elimination:
        "Steg 1: Tavle + ukjent feil → systematikk. Steg 2: Strikk tilfeldig og megger live. Steg 3: Strikk vernbytte først. Steg 4: Velg symptom-instrument-sikkerhet-mål.",
    },
  },
};
