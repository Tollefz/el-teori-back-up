/** Phase 2 Vern — quiz explanations V21–V40 (QUIZ_DRAFT_VERN_v1.0.1.md) */

export const EXPLANATIONS_PART2 = {
  V21: {
    whyCorrect: "Når både hovedvern og gruppevern løser ved kortslutning på én maskinkurs (cascade), er resultatet dårligere enn selektivt opplegg. Ideelt skal gruppevern ta lokal feil alene — hovedvern skal tåle kortslutning (Icn) uten å koble ut hele hallen. «Backup» er at hoved tåler feilen, ikke at alt mørklegges.",
    concept: "Cascade = begge nivåer utløser — dårlig brukeropplevelse og unødvendig utkobling. Selektivt = kun gruppevern. Strømselektivitet krever koordinering av In, Im og Ik. Selektivitet er ikke ulovlig i næring — tvert imot ofte krav. RCD er ett verktøy — MCB-selektivitet er like viktig. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Eier klager: «Hele hallen mørk ved én maskinfeil.» Montøren finner B100 hoved og B25 gruppe begge utløst. Faglig vurdering: dårlig selektivitet — prosjekt bør revideres med riktig Im-koordinering eller tidsforsinkelse. Ikke «normalt backup».",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Normalt og ønskelig backup» er hovedfellen — kandidater tror dobbel utløsning er «sikrere». «Selektivitet ulovlig næring» og «kun RCD» er distraktorer.",
    wrong: {
      A: "Cascade er ikke «normalt og ønskelig» — det er dårligere enn selektivt. Backup betyr hoved tåler feil, ikke at alt kobles ut.",
      B: "Selektivitet er ikke ulovlig i næring — hierarki gjelder bolig og næring. Cascade er uønsket, ikke påkrevd.",
      D: "RCD kan gi selektivitet, men MCB-hierarki har egne prinsipper — «kun RCD» ignorerer strømselektivitet mellom automater.",
    },
    rule: "Cascade = dårlig. Lokal feil → kun gruppevern. Hoved tåler (Icn).",
    examStrategy: {
      lookFor: "Næringsscenario: lokal feil, hele hall mørk, begge vern utløst. Kandidaten skal velge dårligere enn selektivt — gruppe skal ta feilen alene.",
      keywords: "«cascade», «gruppe + hoved løste», «hele hallen mørk», «gruppevern tar feilen alene» og «Icn» er nøkkelord.",
      traps: "«Normalt backup» er hovedfellen. «Ulovlig næring» og «kun RCD» avleder.",
      elimination: "Steg 1: Begge løste = cascade = dårlig. Steg 2: Strikk «normalt backup». Steg 3: Strikk ulovlig/kun RCD. Steg 4: Velg dårligere enn selektivt.",
    },
  },

  V22: {
    whyCorrect: "Ved jordfeil 25 mA på bad under 30 mA gruppe-RCD skal 30 mA gruppe-RCD løse umiddelbart — 300 mA type S hoved-RCD venter pga. tidsselektivitet. Tester S-type/tidsselektivitet, ikke bare P1 «30 mA før 300 mA»-intro.",
    concept: "S-type (selektiv/tidsforsinket) hoved-RCD har forsinket utløsning — underordnet 30 mA rekker å koble ut først. Ved lokal jordfeil under gruppe-RCD skal ikke hoved ta hele boligen umiddelbart. 300 mA terskel gjelder hoved — ikke at «ingen løser under 300 mA» ved lokal feil. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Jordfeil på våtrom — kun bad mister strøm, resten av boligen står. Montøren bekrefter S-type hoved ikke løste — tidsselektivitet fungerer. Feilsøker badkurs, ikke hele inntak. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Type S løser umiddelbart — hele boligen mørk» snur S-type logikk. «Ingen løser — under 300 mA» forveksler hovedterskel med gruppe.",
    wrong: {
      A: "Type S løser ikke umiddelbart ved lokal jordfeil under gruppe-RCD — den venter (tidsselektivitet). Umiddelbar hovedutløsning = dårlig selektivitet.",
      B: "Jordfeil 25 mA utløser typisk 30 mA gruppe-RCD — «ingen løser» er feil. Hoved ser ikke nødvendigvis lokal feil først.",
      C: "RCD deaktiveres ikke permanent ved én utløsning — de resettes. Permanent deaktivering er feil forståelse.",
    },
    rule: "S-type hoved venter. 30 mA gruppe tar lokal jordfeil først.",
    examStrategy: {
      lookFor: "RCD-hierarki: 300 mA S-type hoved + 30 mA gruppe, jordfeil på bad. Kandidaten skal velge gruppe løser, S-type venter.",
      keywords: "«300 mA type S», «30 mA gruppe», «tidsselektivitet», «underordnet kobler ut først» er fasitmarkører.",
      traps: "S-type umiddelbar hovedutløsning og «under 300 mA ingen» er hovedfeller.",
      elimination: "Steg 1: Lokal jordfeil under 30 mA RCD → gruppe løser. Steg 2: S-type venter. Steg 3: Strikk hoved umiddelbart og ingen løser. Steg 4: Velg D.",
    },
  },

  V23: {
    whyCorrect: "Hele boligen mister strøm ved jordfeil på vaskemaskin fordi kun 300 mA hoved-RCD finnes — ingen 30 mA gruppe-RCD foran vaskemaskinkursen. Lokal jordfeil tas av hoved-RCD i stedet for gruppe — feil RCD-hierarki/plassering.",
    concept: "«Alt mørkt ved jordfeil» = typisk feil plassering eller manglende gruppe-RCD. 300 mA er brannvern/selektivitet mot hoved — ikke erstatning for 30 mA personvern på utsatte kurser. Skiller seg fra jording-modulens PE/PEN — her er vernhierarki. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Vaskemaskin jordfeil — hele huset mørk. Montøren ser 300 mA hoved uten 30 mA foran maskin. Løsning: RCBO 30 mA eller gruppe-RCD 30 mA foran vaskemaskin — ikke «bytt vaskemaskin alene». Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Vaskemaskin defekt — ingen vern hjelper» og «300 mA for følsomt» avleder fra hierarki. «PEN gjennom RCD» er jording-tema.",
    wrong: {
      B: "Defekt maskin kan være årsak til jordfeil — men riktig RCD-hierarki begrenser utkobling til kurs. Vern kan gi selektiv utkobling.",
      C: "300 mA er mindre følsomt enn 30 mA — problemet er manglende gruppe-RCD, ikke at 300 mA er «for følsomt».",
      D: "Selektivitet krever ikke PEN gjennom RCD — det er jording-modulens fokus. Her er feil RCD-nivå/plassering.",
    },
    rule: "Lokal jordfeil → lokal RCD. Kun 300 mA hoved = hele huset mørk.",
    examStrategy: {
      lookFor: "Scenario: jordfeil på én kurs, hele bolig mørk, kun 300 mA hoved. Kandidaten skal velge feil RCD-hierarki.",
      keywords: "«hele boligen», «300 mA hoved», «ingen 30 mA foran», «feil hierarki» og «lokal jordfeil» er nøkkelord.",
      traps: "Defekt maskin og «for følsomt» avleder. PEN/RCD er feil modul.",
      elimination: "Steg 1: Én kurs feil + helt mørk = manglende gruppe-RCD. Steg 2: Strikk defekt alene og følsomhet. Steg 3: Velg feil hierarki.",
    },
  },

  V24: {
    whyCorrect: "S-type / tidsforsinket hoved-RCD gir tidsselektivitet — underordnet 30 mA RCD rekker å koble ut før hoved-RCD. Det er planlagt grep i vernhierarki (NEK 400-5-53 kap. 536), ikke energisparing eller erstatning for 30 mA på alle kurser.",
    concept: "300 mA S-type ved inntak + 30 mA på grupper er standard selektivt opplegg. S-type venter typisk 150–500 ms — gruppe 30 mA utløser raskere. Erstatter ikke 30 mA der personvern kreves — supplerer hierarkiet. PE er fortsatt obligatorisk. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Montøren monterer 300 mA S-type hoved og 30 mA på våtrom/stikk etter NEK. Ved jordfeil på bad: 30 mA løser, S-type står. Han dokumenterer hierarki i enlinjeskjema. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Redusere energiforbruk» og «erstatte 30 mA på alle kurser» forveksler formål. «Unngå PE» er livsfarlig distraktor.",
    wrong: {
      A: "S-type reduserer ikke energiforbruk — den gir tidsforsinkelse for selektivitet. Formål er vernkoordinering, ikke økonomi.",
      C: "S-type erstatter ikke 30 mA på kurser der personvern kreves — den koordinerer med 30 mA grupper, erstatter dem ikke.",
      D: "PE er obligatorisk uavhengig av RCD-type — S-type «unngår behov for PE» er farlig feil.",
    },
    rule: "S-type = tidsselektivitet. 30 mA grupper + 300 mA S hoved. PE fortsatt påkrevd.",
    examStrategy: {
      lookFor: "Konseptspørsmål om hovedformål med S-type hoved-RCD. Kandidaten skal velge tidsselektivitet for underordnet 30 mA.",
      keywords: "«tidsselektivitet», «underordnet 30 mA rekker først», «S-type», «vernhierarki» er fasitmarkører.",
      traps: "Energi, erstatte 30 mA og unngå PE er distraktorer — strikk livsfarlige og irrelevante.",
      elimination: "Steg 1: S-type → tid. Steg 2: Strikk energi og erstatte 30 mA. Steg 3: Strikk unngå PE. Steg 4: Velg tidsselektivitet.",
    },
  },

  V25: {
    whyCorrect: "Isolasjonssvikt på inntaksleder mellom 300 mA hoved-RCD og 30 mA gruppe-RCD-er plasserer feilen oppstrøms gruppe-RCD-ene. Jordfeilstrøm ~150 mA utløser primært 300 mA hoved-RCD — gruppe-RCD nedstrøms ser ikke denne feilen.",
    concept: "Feilplassering avgjør hvilket vern som løser. Oppstrøms feil → hoved-RCD. Nedstrøms feil → gruppe-RCD. 150 mA > 30 mA terskel, men bad-RCD ser ikke inntaksfeil. Feil oppstrøms underordnet RCD → hoved tar feilen.",
    practical: "Jordfeil på inntak mellom hoved og gruppe-RCD — hoved 300 mA løser, hele boligen mørk. Montøren feilsøker inntaksleder og klemmer, ikke bad-RCD som «nærmest feilen». Enlinjeskjema viser at feilen sitter før alle 30 mA grupper.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «30 mA bad tar 150 mA» — feilplassering. «150 mA under 300 mA ingen» ignorerer oppstrøms feil synlig for hoved.",
    wrong: {
      A: "Kandidaten ser 150 mA > 30 mA og velger bad-RCD fordi «høyere strøm utløser lavere terskel». Montøren som bytter bad-RCD ved inntaksfeil finner feilen igjen — gruppe-RCD er nedstrøms feilpunktet og ser ikke lekkasje på inntaket mellom hoved og grupper.",
      B: "Kandidaten tror RCBO på stue «beskytter hele huset» fordi den har både MCB og RCD. RCBO dekker kun sin egen kurs — isolasjonssvikt på inntak oppstrøms alle grupper når kun 300 mA hoved, som ser feilen før noen RCBO.",
      D: "Kandidaten sammenligner 150 mA med 300 mA terskel og konkluderer «under terskel = ingen utløsning». 150 mA er under 300 mA, men feilen er synlig for hoved-RCD i kjeden — montøren som utelater hoved feilsøker i feil ende av installasjonen.",
    },
    rule: "Feil oppstrøms gruppe-RCD → hoved-RCD. Feilplassering avgjør vern.",
    examStrategy: {
      lookFor: "Scenario: feil på inntak mellom 300 mA hoved og 30 mA grupper. Kandidaten skal velge 300 mA hoved — feil oppstrøms grupper.",
      keywords: "«oppstrøms gruppe-RCD», «inntaksleder», «300 mA hoved», «feilplassering» er nøkkelord.",
      traps: "Gruppe-RCD på bad og «under 300 mA ingen» er hovedfeller.",
      elimination: "Steg 1: Tegn hierarki — feil mellom hoved og grupper. Steg 2: Oppstrøms feil → hoved. Steg 3: Strikk bad-RCD. Steg 4: Velg 300 mA hoved.",
    },
  },

  V26: {
    whyCorrect: "300 mA RCD som eneste jordfeilvern på utendørs stikk der NEK krever 30 mA personvern gir manglende personbeskyttelse. 300 mA erstatter ikke 30 mA der det kreves — uavhengig av «robusthet» eller intakt PE.",
    concept: "IΔn-nivå: 30 mA = personvern (utsatte kurser, utendørs stikk etter NEK). 300 mA = brannvern/selektivitet mot hoved — grovere terskel. PE intakt erstatter ikke 30 mA der RCD kreves.",
    practical: "Montøren monterer utendørs stikk med kun 300 mA hoved — inspektør avviser ved sluttkontroll. Riktig: RCBO 30 mA B16 eller 30 mA gruppe-RCD foran utendørs kurs. PE alene gir ikke rask nok utkobling ved berøringsspenning på vått utendørs område.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «300 mA mer robust» og «PE intakt = RCD valgfritt» er hovedfeller. «Selektivt nok alene» ignorerer personvernskrav.",
    wrong: {
      A: "Kandidaten tror høyere mA-tall betyr «sterkere beskyttelse». 300 mA er grovere terskel — den utløser senere og ved høyere lekkasjestrøm. Montøren som velger 300 mA alene på utendørs stikk oppfyller ikke personvernskrav selv om vernet «tåler mer strøm».",
      B: "Kandidaten mener TN-system med intakt PE gjør RCD overflødig. PE og RCD supplerer hverandre — RCD gir rask utkobling ved farlig berøringsspenning som PE alene ikke forhindrer raskt nok. Inspektør avviser utendørs stikk uten 30 mA der NEK krever det.",
      D: "Kandidaten tror 300 mA alene er «selektivt nok» og dekker alt. Selektivitet handler om hvilket vern som løser — ikke om å erstatte 30 mA personvern. Utendørs stikk krever 30 mA uavhengig av at 300 mA hoved finnes oppstrøms.",
    },
    rule: "Utendørs stikk: 30 mA personvern. 300 mA erstatter ikke 30 mA der krav.",
    examStrategy: {
      lookFor: "Scenario: kun 300 mA på utendørs stikk med NEK-krav 30 mA. Kandidaten skal velge manglende personbeskyttelse.",
      keywords: "«utendørs stikk», «NEK krever 30 mA», «300 mA erstatter ikke», «personbeskyttelse mangler» er fasitmarkører.",
      traps: "Robusthet, PE intakt og selektiv alene er distraktorer.",
      elimination: "Steg 1: NEK krever 30 mA utendørs. Steg 2: Kun 300 mA = feil. Steg 3: Strikk robust/PE-valgfritt. Steg 4: Velg personvern mangler.",
    },
  },

  V27: {
    whyCorrect: "Kun 300 mA hoved-RCD på badekurs uten 30 mA der FEL/NEK krever personvern er brudd på personbeskyttelse. 300 mA er ikke primær personvern på utsatte kurser som våtrom — uavhengig av PE.",
    concept: "Lovkrav 30 mA våtrom vs selektivitetsplanlegging 300 mA S hoved. V26 (utendørs) og V27 (våtrom) tester IΔn-nivå og krav — ikke jording-modulens PE-fokus.",
    practical: "Montøren monterer badekurs bak 300 mA hoved uten 30 mA — avvik ved sluttkontroll. Riktig: 30 mA RCBO eller gruppe-RCD foran bad, 300 mA S-type hoved for selektivitet. Faglig leder stopper montøren som sier «300 mA dekker badet fordi det er hoved-RCD».",
    examTrap: "⚠️ **Typisk eksamensfelle:** Identiske distraktorer som V26 — «300 mA robust», «PE intakt valgfritt», «selektivt nok alene».",
    wrong: {
      A: "Kandidaten velger «300 mA er mer robust» og tror hoved-RCD automatisk dekker våtrom. 300 mA er for grov terskel for personvern i dusj/bad — montøren som utelater 30 mA på badekurs bryter personvernskrav uansett hoved-RCD.",
      C: "Kandidaten mener PE i våtrom gjør 30 mA RCD unødvendig. PE og 30 mA har ulike funksjoner — RCD oppdager farlig lekkasjestrøm raskt. Sluttkontroll avviser badekurs uten 30 mA selv med perfekt jordingsanlegg.",
      D: "Kandidaten tror 300 mA hoved alene gir «selektivt nok» opplegg på bad. Selektiv plan bruker 30 mA + 300 mA S sammen — ikke 300 mA alene på kurser der 30 mA personvern er påkrevd.",
    },
    rule: "Våtrom = 30 mA personvern. 300 mA hoved ≠ erstatning for 30 mA på bad.",
    examStrategy: {
      lookFor: "Scenario: badekurs kun bak 300 mA hoved. Kandidaten skal velge brudd på personbeskyttelse.",
      keywords: "«badekurs», «FEL/NEK 30 mA», «300 mA ikke personvern», «våtrom» er fasitmarkører.",
      traps: "Samme distraktorer som V26 — les kravkontekst (våtrom vs utendørs).",
      elimination: "Steg 1: Våtrom krever 30 mA. Steg 2: Kun 300 mA = brudd. Steg 3: Strikk robust/PE/selektiv alene. Steg 4: Velg personbeskyttelse brudd.",
    },
  },

  V28: {
    whyCorrect: "RCBO 30 mA B16 på hver stikkontaktkurs eliminerer ikke behov for selektivitetsplan mot 300 mA hoved-RCD. RCBO = kombi MCB+RCD på kurs — hierarki mot hoved må fortsatt vurderes. «RCBO = ferdig plan» er eksamensfelle.",
    concept: "RCBO forenkler kursnivå — men hoved-RCD og selektivitet (S-type, tidsforsinkelse) gjelder hele kjeden. RCBO erstatter ikke MCB alene — det kombinerer dem.",
    practical: "Montøren setter RCBO 30 mA på alle stikk og hopper over 300 mA S hoved — ved jordfeil kan feil konfigurasjon gi uønsket utkobling av hele boligen. Riktig: RCBO per kurs + 300 mA S hoved med dokumentert selektivitetsplan i enlinjeskjema.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «RCBO eliminerer all RCD-koordinering» og «hoved-RCD alltid fjernes» er hovedfeller.",
    wrong: {
      B: "Kandidaten tror RCBO «løser alt» fordi den kombinerer MCB og RCD på kurs. RCBO dekker kun sin kurs — hierarki mot 300 mA hoved gjelder fortsatt for brannvern og koordinering. Montøren som fjerner hoved-RCD uten vurdering kan bryte NEK-krav til brannbeskyttelse.",
      C: "Kandidaten mener RCBO gjør hoved-RCD overflødig i alle prosjekter. Noen prosjekter kan forenkle, men generelt kreves vurdering av brannvern og selektivitet — faglig leder avviser «alltid fjern hoved» som standard.",
      D: "Kandidaten forveksler RCBO med ren MCB og tror RCBO ikke har overstrømsvern. RCBO integrerer MCB-funksjon — den erstatter ikke behovet for vern, den kombinerer MCB og RCD i én enhet per kurs.",
    },
    rule: "RCBO på kurs + plan mot hoved-RCD. RCBO ≠ ferdig selektivitetsplan.",
    examStrategy: {
      lookFor: "Scenario: RCBO på alle kurser, montør mener 300 mA hoved unødvendig. Kandidaten skal avvise — selektivitet gjelder hele kjeden.",
      keywords: "«RCBO + hoved krever plan», «selektivitet hele kjeden», «RCBO ≠ ferdig plan» er fasitmarkører.",
      traps: "RCBO eliminerer koordinering og fjern hoved er hovedfeller.",
      elimination: "Steg 1: RCBO = kursnivå. Steg 2: Hoved-hierarki gjelder fortsatt. Steg 3: Strikk eliminerer koordinering. Steg 4: Velg plan fortsatt nødvendig.",
    },
  },

  V29: {
    whyCorrect: "Kortslutning mellom fase og nøytral i tavle rett etter B16 (på kurs-side av gruppevernet) skal tas av B16 gruppevern — feilen er etter gruppevern på den kursen. Hovedvern B63 beskytter hovedside/busser foran gruppevern.",
    concept: "Feilplassering avgjør vern — L5-kjerne. «I tavle» er ikke automatisk hovedvern — se om feilen er før eller etter gruppevern på enlinjeskjema.",
    practical: "Montøren tegner enlinjeskjema: B63 → B16 → kabel → stikk. Kortslutning rett etter B16 = gruppevernets side. B16 løser — B63 står ved selektivitet. Kollegaen som bytter B63 «fordi feilen er i tavle» tar feil nivå.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Feil i tavle = hovedvern» uten presis plassering. «300 mA RCD alltid» forveksler verntyper.",
    wrong: {
      A: "Kandidaten ser «i tavle» og velger automatisk hovedvern B63. Feilen er rett etter B16 på kurs-side — det er fortsatt den kursens gruppevern som skal løse. Montøren som feilsøker hoved ved klemmebrudd etter B16 mister tid og kan skade selektivitet.",
      B: "Kandidaten tror RCD alltid skal løse ved feil i tavle. RCD utløser ved jordfeil/differanse — L-N kortslutning tas av MCB (B16). Montøren som venter på RCD-utløsning ved kortslutning finner aldri riktig vern.",
      D: "Kandidaten velger hovedbryter fordi den «styrer hele tavlen». Hovedbryter isolerer — den har ikke overstrømsvernfunksjon og utløser ikke ved kortslutning. Det er B16 som er vernet på kursen.",
    },
    rule: "Etter gruppevern på kurs → gruppevern løser. Før gruppevern → hoved.",
    examStrategy: {
      lookFor: "Enlinjeskjema: kortslutning rett etter B16. Kandidaten skal velge B16 gruppevern — feil etter gruppe på kurs.",
      keywords: "«rett etter B16», «kurs-side», «gruppevern», «feilplassering» er nøkkelord.",
      traps: "«I tavle = hoved» og RCD for kortslutning er hovedfeller.",
      elimination: "Steg 1: Tegn posisjon — etter B16 = kurs. Steg 2: Strikk hoved og RCD. Steg 3: Velg B16.",
    },
  },

  V30: {
    whyCorrect: "Kortslutning i stikkontakt på kjøkken (nedstrøms kabel i vegg) skal ved ideal selektivitet løses av B20 kjøkken-gruppevern — feil på kurs, ikke i tavle foran gruppe. B63 hoved skal stå.",
    concept: "Feil på kurs → gruppevern. L5 tester feilplassering, ikke P1-definisjon av hovedvern alene. «Kortslutning» endrer ikke hvilket nivå i hierarkiet som skal løse — feilplassering i forhold til gruppevern avgjør.",
    practical: "Kjøkkenstikk kortslutning — kun kjøkken mørk, resten av boligen har strøm. Montøren bekrefter B20 løste og B63 stod. Han feilsøker stikk og kabel i vegg — ikke bytter B63 «fordi kortslutning er alvorlig». Eier merker at komfyr og stue fortsatt har strøm — det bekrefter selektiv utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B63 hoved alltid ved kortslutning» uten feilplassering.",
    wrong: {
      B: "Kandidaten tror «kortslutning er alvorlig, derfor hovedvern». Alvorlighet endrer ikke feilplassering — feil i stikk nedstrøms B20 skal tas av B20 ved selektivitet. Montøren som bytter B63 gir unødvendig total utkobling ved hver stikkfeil.",
      C: "Kandidaten velger hovedbryter fordi den «kobler ut alt». Hovedbryter er manuell isolering — den utløser ikke automatisk ved kortslutning. Det er B20 som er overstrømsvernet på kjøkkenkursen.",
      D: "Kandidaten tror måleren «ser» feilen og kobler ut. Måleren har ingen vernfunksjon — den registrerer forbruk. Feilsøking starter ved B20 som vern for kjøkkenkursen.",
    },
    rule: "Feil i stikk på kurs → gruppevern (B20). Hoved står ved selektivitet.",
    examStrategy: {
      lookFor: "Scenario: kortslutning i kjøkkenstikk, B63 hoved + B20 kjøkken. Kandidaten skal velge B20.",
      keywords: "«stikkontakt kjøkken», «nedstrøms kabel», «B20 gruppevern», «selektivitet» er fasitmarkører.",
      traps: "Hoved alltid og hovedbryter/måler er distraktorer.",
      elimination: "Steg 1: Feil på kurs utenfor tavle → gruppe. Steg 2: Strikk B63 og hovedbryter. Steg 3: Velg B20.",
    },
  },

  V31: {
    whyCorrect: "Kortslutning L-N på samleskinne etter hovedvern B63, men før B20 kjøkken-gruppevern, skal primært løses av hovedvern B63 — feilen er foran gruppevernet på hovedside, ikke på kjøkkenkurs.",
    concept: "L5 enlinjeskjema: hovedside (busser, samleskinne) vs kurs (nedstrøms gruppevern). «Nærmest uttak» er feil logikk — feilplassering i forhold til gruppevern avgjør. Samleskinne er hovedside selv om kjøkkenkurs er «nær» i plan.",
    practical: "Montøren feilsøker kortslutning på samleskinne — B63 løste, B20 stod. Hele tavle/kurser mister strøm via hoved — riktig for bussfeil. Kollegaen som vil bytte B20 «fordi kjøkken er nærmest» tar feil nivå og finner feilen igjen etter bytte.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B20 nærmest uttak» og «lavest In» er hovedfeller. RCD for L-N er feil verntype.",
    wrong: {
      A: "Kandidaten velger B20 kjøkken fordi «nærmest uttak» høres logisk ut. Feilen sitter på samleskinne før B20 — gruppevern beskytter nedstrøms kurs, ikke buss. Montøren som bytter B20 finner feilen igjen på hovedside.",
      B: "Kandidaten tror RCD løser ved kortslutning fordi «alt i tavle går via RCD». RCD utløser ved jordfeil — L-N kortslutning på samleskinne tas av MCB (B63 hoved), ikke RCD.",
      C: "Kandidaten velger «lavest In i tavlen» som regel. Feilplassering avgjør vern — ikke minste In. B16 stue har lavere In enn B63, men feilen er foran alle grupper på hovedside.",
    },
    rule: "Feil på samleskinne før gruppevern → hovedvern B63.",
    examStrategy: {
      lookFor: "Enlinjeskjema: L-N på samleskinne etter B63, før B20. Kandidaten skal velge B63 hoved.",
      keywords: "«samleskinne», «før B20», «foran gruppevern», «hovedvern B63» er fasitmarkører.",
      traps: "Nærmest uttak, RCD og lavest In er distraktorer.",
      elimination: "Steg 1: Feil før gruppevern → hoved. Steg 2: Strikk B20 og RCD. Steg 3: Velg B63.",
    },
  },

  V32: {
    whyCorrect: "Hovedvern ved kortslutning i tavle må ha Icn (bryteevne) dimensjonert for forventet kortslutningsstrøm Ik i tavle — den skal kunne bryte feilstrømmen ved bussfeil. Zs/Ia gjelder rask utkobling på kurs (jording-modul), ikke hovedvernets bryteevne.",
    concept: "Icn = kortslutningsbryteevne — vernet skal tåle og bryte Ik ved feil i tavle. In = sum av Ib er feil. Ik min via Zs per kurs er kursnivå.",
    practical: "Prosjekterende velger B63 med Icn ≥ Ik i tavle (f.eks. 6 kA). Montøren installerer etter prosjekt — han forveksler ikke Icn med Zs/Ia på enkeltkurser. Ved bussfeil skal hovedvern bryte, ikke «henge» med sveiset kontakt.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Ik min via Zs per kurs» og «In = sum Ib» forveksler Icn med kursdimensjonering.",
    wrong: {
      B: "Kandidaten blander jording-modul (Zs/Ia for rask utkobling på kurs) med hovedvernets bryteevne. Zs/Ia sier om B16 utløser raskt nok på stuekurs — Icn sier om B63 tåler å bryte kortslutning i tavle. Montøren som måler Zs på hovedside svarer på feil spørsmål.",
      C: "Kandidaten summerer alle Ib og velger hoved In derfra. Hoved In velges etter lastfordeling og selektivitet — ikke enkel sum. Tavle med B63 + seks B16-kurser har ikke B63 = sum av alle Ib.",
      D: "Kandidaten mener nettet «beskytter» og hovedvern ikke trenger bryte kortslutning. Hovedvern skal bryte feilstrøm ved bussfeil — utilstrekkelig Icn gir sveising og brannfare i tavle.",
    },
    rule: "Hovedvern Icn ≥ Ik i tavle. Zs/Ia = kursnivå (jording). Ikke bland begrep.",
    examStrategy: {
      lookFor: "Konseptspørsmål om hovedvern bryteevne ved tavle-kortslutning. Kandidaten skal velge Icn dimensjonert for Ik i tavle.",
      keywords: "«Icn», «bryteevne», «Ik i tavle», «kortslutning i tavle» er fasitmarkører.",
      traps: "Zs/Ia, sum Ib og «trenger ikke bryte» er distraktorer.",
      elimination: "Steg 1: Tavle kortslutning → Icn. Steg 2: Strikk Zs/Ia og sum Ib. Steg 3: Velg Icn ≥ Ik.",
    },
  },

  V33: {
    whyCorrect: "Kortslutning på samleskinne/hovedside foran alle gruppevern skal utløse hovedvern — feil er foran gruppevern, gruppe kan ikke selektivt ta bussfeil. Gruppevern beskytter nedstrøms kurs, ikke hovedsiden eller samleskinne.",
    concept: "Tabell feilplassering fra teori L5. Bussfeil = hovedvern. Kursfeil = gruppevern. «Nærmest» og «lavest In» er feil regler — tegn enlinjeskjema og finn feil foran eller etter gruppevern.",
    practical: "Kortslutning på samleskinne — B63 løser, alle grupper mister strøm. Montøren reparerer hovedside — ikke bytter B16 stue «fordi nærmest feilen». Gruppevern kan ikke selektivt beskytte buss foran seg; hele installasjonen mister strøm via hoved — forventet ved bussfeil.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B16 stue nærmest» og «ingen vern — buss beskyttet av nett» er hovedfeller.",
    wrong: {
      A: "Kandidaten velger B16 stue fordi det er «nærmest feilen» på samleskinne. B16 er gruppevern nedstrøms — feil på hovedside foran alle grupper tas av hovedvern. Montøren som bytter B16 finner kortslutningen fortsatt på buss.",
      C: "Kandidaten tror nettet beskytter buss og vern er unødvendig. Buss-kortslutning skal utløse hovedvern — nett alene beskytter ikke installasjonens samleskinne mot termisk skade.",
      D: "Kandidaten velger 30 mA RCD fordi «jordfeilvern dekker alt». RCD utløser ved jordfeil — L-N kortslutning på samleskinne krever MCB (hovedvern), ikke RCD.",
    },
    rule: "Bussfeil foran gruppe → hovedvern. Gruppevern = nedstrøms kurs only.",
    examStrategy: {
      lookFor: "Scenario: kortslutning samleskinne/hovedside. Kandidaten skal velge hovedvern — feil foran gruppe.",
      keywords: "«samleskinne», «hovedside», «foran gruppevern», «hovedvern» er nøkkelord.",
      traps: "Nærmest gruppe og nett-beskyttelse er hovedfeller.",
      elimination: "Steg 1: Feil foran alle grupper → hoved. Steg 2: Strikk B16 og nett. Steg 3: Velg hovedvern.",
    },
  },

  V34: {
    whyCorrect: "Underfordeling i næring: Hoved → UF hovedvern → Gruppevern — selektivitet kreves på hvert nivå. Gruppevern skal ta lokal maskinkurs-feil uten å koble ut hele bygget. Samme prinsipp som bolig, utvidet hierarki.",
    concept: "Hierarki gjentas per nivå — ikke «selektivitet bare bolig» eller «ett vern nok». Underfordeling legger til nivå uten å fjerne behov for gruppevern på maskinkurser.",
    practical: "Næringsbygg med hoved, underfordeling og maskinkurser — montøren sjekker at lokal feil kun mørklegger én kurs. Ved feil på maskinkurs skal gruppevern i UF løse — ikke hoved i inntak som tar hele bygget. Eier i næring forventer at én maskinfeil ikke stopper hele produksjonen.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Selektivitet bare bolig» og «ett vern nok» er hovedfeller.",
    wrong: {
      A: "Kandidaten tror selektivitet kun gjelder bolig fordi de har øvd mest på det. Næring har ofte strengere hierarki med hoved → UF → gruppe. Montøren som setter ett hovedvern uten gruppevern på maskinkurser får hele hallen mørk ved én feil.",
      B: "Kandidaten mener «ett stort vern i inntak er enklere og nok». Lokal maskinfeil skal tas av gruppevern — ellers mørklegges hele bygget unødvendig. Dette er dårligere brukeropplevelse og dårligere selektivitet.",
      C: "Kandidaten tror underfordeling erstatter gruppevern. UF legger til nivå — gruppevern på maskinkurser er fortsatt nødvendig for lokal feilbeskyttelse og selektivitet.",
    },
    rule: "Selektivitet på hvert nivå: hoved → UF → gruppe. Lokal feil → lokal vern.",
    examStrategy: {
      lookFor: "Næringsscenario med underfordeling og maskinkurs. Kandidaten skal velge selektivitet på hvert nivå.",
      keywords: "«underfordeling», «hvert nivå», «gruppevern lokal feil», «hierarki» er fasitmarkører.",
      traps: "Bare bolig, ett vern og UF fjerner gruppe er distraktorer.",
      elimination: "Steg 1: Hierarki = selektivitet per nivå. Steg 2: Strikk bolig-only og ett vern. Steg 3: Velg gruppe tar lokal feil.",
    },
  },

  V35: {
    whyCorrect: "C25 på 2,5 mm² (Iz = 21 A) med Ib = 18 A gir In (25) > Iz (21) — kabel ubeskyttet. Vern løser ikke ved 18 A overlast — varm luft i tavle tyder på kabeloveroppheting. Hovedfeil er In > Iz, ikke C-karakteristikk alene.",
    concept: "Integrert L6-scenario: oversizing + feil karakteristikk. B20/B16 ville oppfylt 21 ≥ In ≥ 18. Hovedpoeng er In > Iz.",
    practical: "Eier klager varm tavle — montøren finner C25 på 2,5 mm², Ib = 18 A. 25 > 21 — kabel driven ved 18–21 A uten vernutløsning. Riktig: B16 eller B20 som oppfyller 21 ≥ In ≥ 18.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «C alltid feil på bereder» og «C25 for lite — C32» avleder fra In > Iz.",
    wrong: {
      A: "Kandidaten fokuserer på C-karakteristikk og mener «C er alltid feil på bereder». Hovedfeilen er In (25) > Iz (21) — kabelen er ubeskyttet uansett karakteristikk. Montøren som bytter B→C uten å senke In løser ikke varmgang.",
      B: "Kandidaten tror Ib = 18 A krever 4 mm² automatisk. 2,5 mm² med Iz = 21 A holder for Ib = 18 A — problemet er vernet (In = 25), ikke kabeldimensjon. Unødvendig 4 mm² avleder fra In > Iz.",
      D: "Kandidaten vil «løse» med større vern C32. Det forsterker In > Iz — kabelen blir enda mer ubeskyttet. Større vern er ikke tryggere når In > Iz.",
    },
    rule: "Varm tavle + In > Iz = kabel overopphetet. Sjekk 21 ≥ In ≥ Ib først.",
    examStrategy: {
      lookFor: "L6-scenario: C25, Iz = 21, Ib = 18, varm tavle. Kandidaten skal velge In > Iz som hovedfeil.",
      keywords: "«In (25) > Iz (21)», «varm luft tavle», «kabel ubeskyttet» er nøkkelord.",
      traps: "C-karakteristikk og 4 mm² avleder fra In > Iz.",
      elimination: "Steg 1: 25 > 21 = hovedfeil. Steg 2: Strikk C-alltid-feil og 4 mm². Steg 3: Velg kabel ubeskyttet.",
    },
  },

  V36: {
    whyCorrect: "D20 på ren LED-belysning uten innrush gir treg kortslutningsutløsning — feil karakteristikk uten behov. D har Im 10–20 × In — kabel kan skades før vern ved kortslutning. «Ekstra sikkerhet» med D er motsatt sannhet.",
    concept: "L6 gjentar L1-prinsipp: D uten innrush = sen magnetisk utløsning. D20 er ikke standard norske boliger — B er. «Sterkere vern» (høyere karakteristikk) kan gi tregere kortslutningsbeskyttelse, ikke bedre.",
    practical: "Montøren bytter D20 til B16 på LED-kurs etter kortslutningsincident — kabel skadet ved treg utløsning. Kollegaen valgte D «for ekstra sikkerhet», men høyere Im ga senere kortslutningsbeskyttelse — motsatt av intensjonen. LED har ingen innrush som tilsier D.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Raskere utløsning enn B20» og «nuisance tripping oppstart» snur D-logikk.",
    wrong: {
      A: "Kandidaten tror D20 gir raskere utløsning enn B20 fordi D «er sterkere». D har høyere Im og utløser senere magnetisk — kabel kan skades før vern. Montøren som velger D på LED uten innrush øker kortslutningsrisiko.",
      C: "Kandidaten forventer nuisance tripping ved oppstart — som på motor/kompressor. LED har lav innrush — tripping er ikke D-problemet her. Feilen er treg kortslutningsutløsning, ikke tripping ved oppstart.",
      D: "Kandidaten mener D20 er «standard boligvern når man er usikker». B er standard for vanlig last i norske boliger — D er for dokumentert høy innrush (motor, kompressor).",
    },
    rule: "LED uten innrush → B. D = treg kortslutning uten behov.",
    examStrategy: {
      lookFor: "L6: D20 på LED «ekstra sikkerhet». Kandidaten skal velge treg kortslutningsutløsning.",
      keywords: "«D20 LED», «uten innrush», «treg kortslutning», «feil karakteristikk» er fasitmarkører.",
      traps: "Raskere enn B og nuisance tripping snur risiko.",
      elimination: "Steg 1: D uten innrush → sen kortslutning. Steg 2: Strikk raskere og tripping. Steg 3: Velg treg utløsning.",
    },
  },

  V37: {
    whyCorrect: "Ved «sikringen løser hele tiden» skal første steg være avklare feiltype — overlast, kortslutning eller jordfeil — før vern byttes. L6 5-stegs sjekkliste: feiltype først. Tripping kan være jordfeil (RCD), ikke bare In for lavt.",
    concept: "Symptom ≠ automatisk årsak. Bytte til større vern uten diagnose kan gi In > Iz. Ignorere karakteristikk og anta «for lite vern» er feil.",
    practical: "Vaskemaskin trippes — montøren starter sjekkliste: jordfeil? overlast? kortslutning? Finner jordfeil i stikk — utbedrer, bytter ikke blindt til B25. Kollegaen som «alltid skrur opp» maskerer jordfeil og kan gi In > Iz.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Bytt større vern umiddelbart» og «tripping = alltid for lite vern» er hovedfeller.",
    wrong: {
      A: "Kandidaten vil «fikse raskt» med større vern. Uten diagnose kan B25 gi In > Iz og maskere jordfeil som fortsatt er farlig. Montøren som skrur opp uten å finne jordfeil sender defekt anlegg tilbake til eier.",
      B: "Kandidaten ignorerer karakteristikk helt og fokuserer kun In. Karakteristikk er relevant etter feiltype er avklart — tripping ved oppstart kan være B vs C/D, ikke bare In. Men første steg er fortsatt feiltype, ikke karakteristikk alene.",
      C: "Kandidaten antar tripping alltid betyr «for lite vern». Jordfeil, kortslutning og feil karakteristikk gir også tripping — større vern løser ikke jordfeil og kan forverre kabelbeskyttelse.",
    },
    rule: "Tripping → diagnose feiltype først. Deretter vern/karakteristikk.",
    examStrategy: {
      lookFor: "L6 sjekkliste-scenario: repeterende tripping. Kandidaten skal velge avklare feiltype før vernbytte.",
      keywords: "«første steg», «overlast · kortslutning · jordfeil», «før vern byttes» er fasitmarkører.",
      traps: "Større vern umiddelbart og «alltid for lite vern» er hovedfeller.",
      elimination: "Steg 1: Repeterende tripping → diagnose. Steg 2: Strikk større vern og for lite antagelse. Steg 3: Velg avklare feiltype.",
    },
  },

  V38: {
    whyCorrect: "«Større vern er alltid tryggere» er typisk eksamensdistraktor — oversizing gir In > Iz og dårlig kabelbeskyttelse. A, B og C er korrekte påstander: Iz ≥ In ≥ Ib, lokal feil via gruppevern, 30 mA og 300 mA har ulikt formål.",
    concept: "L6 topp 10-felle: større vern = tryggere. Riktige påstander brukes som distraktorer i «hvilken er distraktor»-oppgaver.",
    practical: "Montøren avviser kollega som «alltid bruker størst mulig vern» — forklarer at B25 på 2,5 mm² (Iz = 21 A) gir In > Iz og varm kabel. Korrekte regler (A, B, C) høres viktige ut, men oppgaven ber om den vanlige feilpåstanden.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater velger A, B eller C fordi de «høres viktige ut» — oppgaven ber om distraktoren.",
    section6Title: "Hvorfor du ikke velger de andre (korrekte påstander)",
    wrong: {
      A: "Kandidaten velger Iz ≥ In ≥ Ib fordi det «høres viktig ut» — men det er en korrekt regel, ikke eksamensdistraktoren. Oppgaven ber om den typiske feilpåstanden «større vern = tryggere», ikke en korrekt koordineringsregel.",
      B: "Kandidaten velger «lokal feil via gruppevern» fordi selektivitet er et nøkkelord — men det er korrekt prinsipp, ikke distraktoren. Montøren som kan denne regelen har lært riktig — oppgaven tester om du skiller korrekt regel fra vanlig feilgeneraliserering.",
      C: "Kandidaten velger «30 mA og 300 mA ulikt formål» fordi RCD er sentralt — men det er korrekt faglig påstand. Distraktoren er oversizing: «større vern er alltid tryggere» gir In > Iz og dårlig kabelbeskyttelse.",
    },
    rule: "Distraktor: «større vern = tryggere». Riktig: Iz ≥ In ≥ Ib.",
    examStrategy: {
      lookFor: "Spørsmål om typisk eksamensdistraktor. Kandidaten skal velge «større vern alltid tryggere».",
      keywords: "«eksamensdistraktor», «større vern alltid tryggere», «oversizing In > Iz» er fasitmarkører.",
      traps: "A, B, C er korrekte — velg D som eneste feil generell påstand.",
      elimination: "Steg 1: Les «distraktor». Steg 2: A, B, C korrekte — strikk. Steg 3: Velg D.",
    },
  },

  V39: {
    whyCorrect: "FEL § 12 krever verifikasjon — vern skal prøves for funksjon, ikke bare visuell inspeksjon og RCD testknapp. Måling der relevant (loop, isolasjon) inngår. Testknapp alene dekker ikke vernutløsning og koordinering i praksis.",
    concept: "§ 12 verifikasjon vs § 9. Vernfunksjon: test av utløsning, koordinering der mulig. RCD testknapp sjekker RCD — ikke MCB overlast/magnetisk. Full verifikasjon dokumenterer at anlegget er trygt i drift, ikke bare visuelt OK.",
    practical: "Montøren etter FEL § 12: visuell inspeksjon, RCD testknapp, funksjonstest av vern, relevante målinger — dokumenterer alt i målerapport. Inspektør avviser «kun testknapp» fordi MCB-utløsning og koordinering ikke er verifisert. Testknapp bekrefter RCD — ikke at B16 utløser ved overlast.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Testknapp er nok» og «§ 12 kun dokumentasjon» er hovedfeller.",
    wrong: {
      A: "Kandidaten tror RCD testknapp dekker all verifikasjon fordi «RCD er det viktigste». Testknapp sjekker RCD-funksjon — ikke MCB overlast/magnetisk utløsning eller selektivitet. Montøren som hopper over vernfunksjonstest leverer ufullstendig § 12-dokumentasjon.",
      B: "Kandidaten mener § 12 kun krever papir uten måling. FEL § 12 krever at vern prøves og relevante målinger utføres — ikke bare skjema fylt ut. Inspektør avviser anlegg uten funksjonstest.",
      C: "Kandidaten tror verifikasjon er valgfritt i bolig. FEL § 12 gjelder ved ny installasjon/endring — verifikasjon er ikke valgfritt. Montøren som utelater funksjonstest bryter krav uansett bolig/næring.",
    },
    rule: "§ 12: vern prøves + måling der relevant. Testknapp ≠ full verifikasjon.",
    examStrategy: {
      lookFor: "Scenario: kun RCD testknapp, mangler vern/koordinering-test. Kandidaten skal velge funksjonstest + måling.",
      keywords: "«FEL § 12», «vern prøves», «funksjon», «måling der relevant» er fasitmarkører.",
      traps: "Testknapp nok, kun dokumentasjon og valgfritt bolig er distraktorer.",
      elimination: "Steg 1: § 12 = full verifikasjon. Steg 2: Strikk testknapp alene. Steg 3: Velg funksjon + måling.",
    },
  },

  V40: {
    whyCorrect: "Påstand C er feil: 300 mA RCD på våtrom erstatter ikke 30 mA personvern der det kreves. A, B og D er korrekte: motor 8×In kan tripping B → vurder C/D; In > Iz gir kabelrisiko; «automatisk selektivitet» uten koordinering er upålitelig.",
    concept: "Integrert «hvilken er feil»-oppgave L6 — kombinerer L1–L5. 300 mA vs 30 mA er gjentatt tema.",
    practical: "Fire montører diskuterer — faglig leder peker på C som feil: bad krever 30 mA uavhengig av 300 mA hoved. A, B og D er korrekte faglige uttalelser som lærlingen må skille fra den ene feil påstanden.",
    examTrap: "⚠️ **Typisk eksamensfelle:** Kandidater velger A eller B — oppgaven ber om den feil påstanden C om 300 mA på våtrom.",
    section6Title: "Hvorfor du ikke velger de andre (korrekte påstander)",
    wrong: {
      A: "Kandidaten velger A fordi motor/startstrøm er et kjent tema — men A er korrekt faglig råd (B kan tripping ved 8×In, vurder C/D). Oppgaven ber om den feil påstanden, ikke en korrekt motorvurdering.",
      B: "Kandidaten velger B fordi In > Iz er klassisk eksamensfelle — men B er korrekt. Feilpåstanden er C om 300 mA på våtrom. Montøren som kan In > Iz har lært L2 — oppgaven tester integrert vurdering av flere uttalelser.",
      D: "Kandidaten velger D fordi selektivitet krever koordinering — men D er korrekt. «Automatisk selektivitet uten plan» er upålitelig. C om 300 mA våtrom er den eneste feil påstanden i diskusjonen.",
    },
    rule: "300 mA erstatter aldri 30 mA på våtrom. Finn feil påstand i integrert oppgave.",
    examStrategy: {
      lookFor: "«Hvilken påstand er feil» med fire montøruttalelser. Kandidaten skal velge C — 300 mA erstatter ikke 30 mA personvern.",
      keywords: "«300 mA våtrom», «erstatter ikke 30 mA», «hvilken er feil» er fasitmarkører.",
      traps: "A, B, D er korrekte — ikke velg dem. C er eneste feil.",
      elimination: "Steg 1: Evaluer hver påstand. Steg 2: A, B, D korrekte. Steg 3: C feil om 300 mA våtrom. Steg 4: Velg C.",
    },
  },
};
