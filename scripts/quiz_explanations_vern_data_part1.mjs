/** Phase 2 Vern — quiz explanations V01–V20 (QUIZ_DRAFT_VERN_v1.0.1.md) */

export const EXPLANATIONS_PART1 = {
  V01: {
    whyCorrect: "Belysningskurs med LED og stikk i soverom har moderat innrush — typisk boliglast uten dokumentert høy startstrøm. Karakteristikk B gir lavere magnetisk terskel (Im) enn C ved samme In, og utløser derfor raskere ved kortslutning. C20 «fordi det er mer robust» er feil forståelse: C er tilpasset innrush, ikke generelt «sterkere vern». Riktig prosedyre er B med In etter Ib og Iz ≥ In ≥ Ib.",
    concept: "MCB-karakteristikker B, C og D beskriver magnetisk utløseterskel Im — ikke «kvalitet» på vernet. B: typisk 3–5 × In, bolig/generell last. C: 5–10 × In, moderat innrush. D: 10–20 × In, høy innrush (motor, transformator). Ved samme In og samme feilstrøm utløser høyere karakteristikk senere magnetisk — det er en avveining mellom nuisance tripping og kortslutningsbeskyttelse, ikke «bedre/dårligere» generelt.",
    practical: "Montøren dimensjonerer ny belysningskurs: beregner Ib etter planlagt last, velger kabel og In slik at Iz ≥ In ≥ Ib, og setter B16 (eller tilsvarende) — ikke C20 fordi kollegaen «alltid bruker C». Ved kortslutning i stikk skal vernet utløse raskt; unødvendig C kan gi tregere magnetisk utløsning og økt kabelrisiko.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «C er mer robust enn B» er den vanligste distraktoren. Kandidater tror høyere karakteristikk = bedre beskyttelse — tvert imot kan C på ren boliglast gi senere kortslutningsutløsning. «D20 er standard bolig» og «karakteristikk er valgfritt» er også klassiske feil.",
    wrong: {
      B: "C20 er ikke «alltid bedre» — høyere In uten kabelkontroll bryter Iz ≥ In ≥ Ib, og C uten innrush-behov gir senere magnetisk utløsning. «Mer robust» forveksles med «tryggere generelt».",
      C: "D20 er ikke standard boligvern — D er for høy innrush (motor, kompressor). På vanlig stikk/belysning er B normalt riktig; D gir for treg kortslutningsutløsning uten behov.",
      D: "Karakteristikk er ikke valgfritt — B/C/D avgjør når vernet utløser magnetisk vs. tåler startstrøm. In ≥ Ib alene er ikke nok; hele kjeden In, Iz, Ib og karakteristikk må koordineres.",
    },
    rule: "Bolig uten innrush → B. C/D kun ved dokumentert startstrøm. C ≠ «sterkere vern».",
    examStrategy: {
      lookFor: "Scenario der kollega foreslår C eller D «for sikkerhet» på vanlig boliglast. Kandidaten skal velge B med riktig In og forklare at C gir senere magnetisk utløsning uten innrush-behov.",
      keywords: "«LED og stikk», «moderat innrush», «B med riktig In», «senere magnetisk utløsning» og «Iz ≥ In ≥ Ib» peker mot riktig svar.",
      traps: "«C mer robust» og «høyere In = bedre beskyttelse» er hovedfeller. D som «standard bolig» og «karakteristikk valgfritt» frister usikre kandidater.",
      elimination: "Steg 1: Vanlig boliglast uten spesiell innrush → B. Steg 2: Strikk «C alltid bedre» og D-standard. Steg 3: Strikk «karakteristikk valgfritt». Steg 4: Velg B + koordinering.",
    },
  },

  V02: {
    whyCorrect: "Kompressor med startstrøm 7 × In kan utløse B-vern ved hver oppstart fordi B har lav magnetisk terskel (Im typisk 3–5 × In). Løsningen er riktig karakteristikk — C eller D etter produsent og last — ikke blindt større In uten å sjekke Iz ≥ In ≥ Ib. Å skru opp til B25 uten kabelkontroll kan gi In > Iz og ubeskyttet kabel ved overlast.",
    concept: "Inrush og startstrøm krever høyere karakteristikk (C/D), ikke nødvendigvis høyere In. B16 som løser ved oppstart signaliserer at Im er for lav for startstrømmen — ikke at In er for lavt for drift. Karakteristikkendring (B → C/D) øker terskel for magnetisk utløsning ved kortvarig start uten å øke In. Blind In-økning uten Iz-sjekk er klassisk eksamensfelle fra L2.",
    practical: "Eier klager på at B16 løser ved kompressor-oppstart. Montøren leser merkeplate (7 × In), sjekker Ib og Iz på kabel, og vurderer C16 eller D16 etter produsent — ikke B25 «for margin». Han dokumenterer at 21 ≥ 16 ≥ Ib (typisk 2,5 mm²) fortsatt gjelder etter endring.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Skru opp In» er den vanligste feilresponsen på nuisance tripping. Kandidater glemmer karakteristikk og kabelkoordinering — de velger B25 uten Iz-sjekk eller D «på alt».",
    wrong: {
      A: "B25 uten kabelkontroll ignorerer Iz ≥ In ≥ Ib. Større In løser kanskje tripping, men In > Iz gir ubeskyttet kabel ved overlast — hovedfeil på eksamen.",
      B: "D på all boliglast er feil generalisering. D er for svært høy innrush — vanlig stikk og belysning skal ha B. Motor/kompressor vurderes individuelt.",
      D: "Å fjerne vernet er ulovlig og farlig — «intern motorvern» erstatter ikke kursvern og kabelbeskyttelse. Vern skal koordineres med kabel, ikke fjernes.",
    },
    rule: "Tripping ved oppstart → vurder C/D, ikke bare større In. Alltid Iz ≥ In ≥ Ib.",
    examStrategy: {
      lookFor: "Motorscenario med høy startstrøm og B-vern som løser ved oppstart. Kandidaten skal velge karakteristikkendring (C/D) med fortsatt kabelkoordinering.",
      keywords: "«7 × In», «startstrøm», «C eller D etter produsent», «ikke bare øke In» og «Iz ≥ In ≥ Ib» er fasitmarkører.",
      traps: "«Skru opp til B25» er hovedfellen. «D på all boliglast» og «fjern vernet» er absurde distraktorer som tester panikk.",
      elimination: "Steg 1: Startstrøm-problem → karakteristikk, ikke bare In. Steg 2: Strikk blind In-økning. Steg 3: Strikk D på alt og fjern vern. Steg 4: Velg C/D med kabelkontroll.",
    },
  },

  V03: {
    whyCorrect: "Im er automatsikringens magnetiske utløseterskel — den avgjør når vernet utløser ved kortslutning (svært høy feilstrøm). Typisk 3–5 × In for B, høyere for C og D. Dette skilles fra Ik, som er kortslutningsstrømmen i anlegget ved feilpunktet — et anleggsbegrep, ikke vernparameter. På ELE3030 mister mange poeng fordi de bytter om Im og Ik i scenarioer om kortslutning og selektivitet.",
    concept: "Symbolskille er kjernestoff ELE3030: In = nominell strøm (merking B16 → 16 A). Im = magnetisk utløser (kortslutning). Irn = termisk område (overlast). Ik = kortslutningsstrøm i installasjonen. Kandidater forveksler ofte Im og Ik — spørsmålet tester presis terminologi fra L1. Ib er belastning, Iz er kabel — ikke vernparametre. Karakteristikk B/C/D endrer Im-multiplikatoren, ikke In.",
    practical: "Montøren leser merking B16 og vet at magnetisk utløsning skjer typisk ved 48–80 A (3–5 × 16). Ved kortslutning i stikk måler han Ik med loop-tester — det er anleggets feilstrøm, ikke vernets Im. Dimensjonering: Ik ved kursfeil må nå gruppevernets Im for selektiv utløsning (L3).",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Im = kortslutningsstrøm i anlegget» er den vanligste feilen — det er Ik. «Im = kabelens Iz» og «Im = belastning Ib» forveksler vern- og anleggssymboler.",
    wrong: {
      A: "Kortslutningsstrøm i anlegget er Ik — ikke Im. Im er vernets egen terskel for magnetisk utløsning, definert av karakteristikk og In. Denne distraktoren frister fordi spørsmålet handler om kortslutning.",
      B: "Kabelens strømtålighet er Iz — tabellverdi etter installasjonsforhold. Im er vernparameter, ikke kabelparameter. Dimensjonering og vernutløsning er separate steg i kjeden.",
      C: "Belastningens driftsstrøm er Ib — normal drift, ikke kortslutning. Im gjelder magnetisk utløser ved svært høy feilstrøm, typisk hundrevis av ampere.",
    },
    rule: "Im = vernets magnetiske terskel. Ik = anleggets kortslutningsstrøm. Ikke bytt symboler.",
    examStrategy: {
      lookFor: "Rent konseptspørsmål om hva Im betyr på MCB. Kandidaten skal skille Im (vern) fra Ik (anlegg), Ib (last) og Iz (kabel).",
      keywords: "«magnetisk utløseterskel», «3–5 × In for B», «kortslutning» peker mot Im. «Kortslutningsstrøm i anlegget» peker feilaktig mot Ik.",
      traps: "Ik og Im høres like ut — hovedfelle. Iz og Ib er også distraktorer som tester symbolforståelse.",
      elimination: "Steg 1: Spørsmålet handler om vernparameter → Im. Steg 2: Strikk Ik (anlegg). Steg 3: Strikk Iz og Ib. Steg 4: Velg magnetisk utløseterskel.",
    },
  },

  V04: {
    whyCorrect: "D10 på vanlig stikkontaktkurs uten spesiell innrush gir høyest magnetisk terskel (Im typisk 10–20 × In). Ved kortslutning utløser D senere enn B — kabelen kan ta skade (overoppheting) før vernet kobler ut. Bolig = typisk B når ikke dokumentert innrush. D er for transformator, stor motor og kompressor — ikke stue-stikk.",
    concept: "Kortslutningsbeskyttelse krever rask magnetisk utløsning. Høyere karakteristikk = høyere Im = tregere utløsning ved samme If. D10 tåler 100–200 A før magnetisk utløsning — lang tid med høy feilstrøm skader kabel og kan gi brann. «D for ekstra sikkerhet» er motsatt sannhet — det er mer toleranse for startstrøm, ikke bedre kortslutningsvern.",
    practical: "Montøren monterer stue-stikk med D10 «for sikkerhet». Ved kortslutning i stikkontakt merker han at vernet er tregt — kabel isolasjon lukter brent. Riktig valg hadde vært B16 (eller tilsvarende) etter Ib og Iz. D reserveres til kurser med dokumentert høy innrush.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «D løser for raskt» og «D kan ikke brukes i bolig» er feil retning. Hovedrisiko er treg magnetisk utløsning — kabel skades før vern. «D10 har for lav In» forveksler In med karakteristikk.",
    wrong: {
      A: "D løser ikke for raskt — tvert imot for sent ved kortslutning uten innrush-behov. Nuisance tripping er B/C-problem ved oppstart, ikke D på stikk.",
      C: "D10 har ikke «for lav In» til stikk — problemet er karakteristikk D gir for høy Im, ikke at 10 A er for lite som In (dimensjoneres etter Ib).",
      D: "D-vern kan brukes i bolig der det er behov (motor, kompressor) — men ikke som standard på vanlig stikk uten innrush. Absolutt forbud er feil distraktor.",
    },
    rule: "Vanlig stikk uten innrush → B. D = treg kortslutningsutløsning uten behov = kabelrisiko.",
    examStrategy: {
      lookFor: "Scenario med D-vern på vanlig stikk/belysning uten innrush. Kandidaten skal identifisere treg magnetisk utløsning og kabelrisiko ved kortslutning.",
      keywords: "«D10 stikkontakt», «uten spesiell innrush», «tregere magnetisk utløsning», «kabel kan skades» er fasitmarkører.",
      traps: "«Løser for raskt» snur risikoen. «For lav In» og «D forbudt i bolig» er distraktorer som avleder fra karakteristikk-logikk.",
      elimination: "Steg 1: D uten innrush → sen kortslutningsutløsning. Steg 2: Strikk «for raskt» og In-argument. Steg 3: Strikk absolutt boligforbud. Steg 4: Velg treg utløsning + kabelskade.",
    },
  },

  V05: {
    whyCorrect: "Overlast (f.eks. 18 A på B16 over tid) utløses av termisk utløser — bimetall som varmes opp over sekunder til minutter. Kortslutning utløses av magnetisk utløser på millisekunder. Eksamen tester at kandidaten skiller feiltype og utløsemekanisme — ikke bare «vernet løser» generelt.",
    concept: "MCB har to utløsefunksjoner: termisk (Irn-område, typisk 1,13–1,45 × In over tid) for overlast, og magnetisk (Im, typisk 3–5 × In for B) for kortslutning. RCD måler differansestrøm — det er jordfeilvern, ikke overstrømsvern. Elektronisk overvåking uten utløsning finnes i avanserte vern, ikke standard MCB-overlast. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Kurs med B16 drives med 18 A i timevis — vernet løser etter minutter (termisk). Ved kortslutning i stikk løser det på millisekunder (magnetisk). Montøren feilsøker: langsom utløsning = overlast eller feil In; øyeblikkelig = kortslutning eller jordfeil (RCD).",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Overlast = magnetisk» og «kortslutning = termisk» bytter mekanismer. «RCD ved overlast» forveksler verntyper.",
    wrong: {
      B: "Magnetisk utløser reagerer på kortslutning (svært høy strøm) på millisekunder — ikke på moderat overlast over tid. 18 A på B16 er overlast, ikke kortslutning.",
      C: "RCD måler differanse mellom inn- og utgående strøm på L/N — det er jordfeilbeskyttelse, ikke overlastbeskyttelse. Overlast håndteres av MCB termisk.",
      D: "Standard MCB har faktisk utløsning — termisk og magnetisk. «Elektronisk uten utløsning» beskriver ikke vanlig automatsikring ved overlast.",
    },
    rule: "Overlast = termisk (minutter). Kortslutning = magnetisk (ms). RCD = jordfeil.",
    examStrategy: {
      lookFor: "Konseptspørsmål om utløsemekanisme ved overlast. Kandidaten skal velge termisk bimetall — ikke magnetisk, RCD eller elektronisk uten utløsning.",
      keywords: "«18 A på B16 over tid», «overlast», «termisk», «sekunder til minutter» og «bimetall» peker mot riktig svar.",
      traps: "Magnetisk utløser frister fordi «vernet løser» — men tidsskalaen avslører feiltype. RCD er vanlig forveksling fra jordfeilmodulen.",
      elimination: "Steg 1: Moderat strøm over tid = overlast. Steg 2: Strikk magnetisk (kortslutning). Steg 3: Strikk RCD. Steg 4: Velg termisk bimetall.",
    },
  },

  V06: {
    whyCorrect: "Ventilasjonsvifte med 4 × In startstrøm og B10 som løser ved oppstart krever karakteristikkendring — C10 (eller tilsvarende) etter produsent — ikke blind In-økning. Med Iz = 15 A og Ib ≈ 6 A oppfyller C10: 15 ≥ 10 ≥ 6. Løsningen er riktig kurve (B → C), ikke B16 uten videre sjekk.",
    concept: "Scenario tester karakteristikkvalg integrert med koordinering. B10 har Im ≈ 30–50 A — startstrøm 4 × 10 = 40 A kan utløse magnetisk ved oppstart. C10 har høyere Im (5–10 × In). B16 løser kanskje tripping, men er unødvendig stor In hvis C10 holder — og B16 uten behov gir lavere overlastmargin. Fjern vern er aldri riktig.",
    practical: "Garasjevifte trippes av B10 ved hver start. Montøren sjekker merkeplate (4 × In), beregner Ib ≈ 6 A, bekrefter 1,5 mm² med Iz = 15 A, og bytter til C10 — ikke B16 «for margin» og ikke D32 «på alle garasjekurser». Dokumenterer koordinering i målerapport.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Øk til B16 uten sjekk» er hovedfellen — kandidater hopper over karakteristikk. «D32 på alle kurser» og «fjern vernet» er absurde distraktorer.",
    wrong: {
      A: "B16 uten videre sjekk ignorerer at C10 kan være tilstrekkelig med lavere In og riktig karakteristikk. Blind In-økning er ikke førstevalg når karakteristikk er problemet.",
      B: "D32 på alle garasjekurser er feil generalisering — D er for svært høy innrush. Én vifte med 4 × In trenger typisk C, ikke D på hele garasjen.",
      D: "Intern motorvern erstatter ikke kursvern og kabelbeskyttelse. Fjern vern er ulovlig — kabel skal beskyttes mot overlast og kortslutning.",
    },
    rule: "Inrush på B → vurder C (eller D ved ekstrem start). C10: sjekk 15 ≥ 10 ≥ 6.",
    examStrategy: {
      lookFor: "Scenario med moderat startstrøm (4 × In), B-vern som trippes, og oppgitte Ib/Iz. Kandidaten skal velge C10 med koordinering — ikke større B eller D generelt.",
      keywords: "«4 × In», «B10 løser ved oppstart», «C10», «Iz ≥ In ≥ Ib» og «15 ≥ 10 ≥ 6» er fasitmarkører.",
      traps: "B16 «mer margin» frister uten karakteristikkforståelse. D32 og fjern vern er panikk-distraktorer.",
      elimination: "Steg 1: Oppstart-tripping → karakteristikk. Steg 2: Sjekk tall: 15 ≥ 10 ≥ 6. Steg 3: Strikk B16 og D32. Steg 4: Velg C10.",
    },
  },

  V07: {
    whyCorrect: "Karakteristikk C har typisk magnetisk utløseområde 5–10 × In etter IEC 60898. B har 3–5 × In, D har 10–20 × In. Området 1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im — det er en vanlig eksamensfelle å blande termisk og magnetisk. C20 utløser magnetisk typisk ved 100–200 A, mens B20 utløser ved 60–100 A.",
    concept: "Tre karakteristikker — tre Im-områder: B (bolig) 3–5 × In, C (moderat innrush) 5–10 × In, D (høy innrush) 10–20 × In. Termisk område Irn (1,13–1,45 × In) beskriver når vernet utløser ved vedvarende overlast — langsomt, over minutter. Eksamen krever at kandidaten kan tabellen uten å blande symboler. Phase 2 presiserer at karakteristikkvalg påvirker kortslutningsbeskyttelse direkte.",
    practical: "Montøren tolker C20 på motor: magnetisk utløsning typisk ved 100–200 A (5–10 × 20). Han sammenligner med B20 (60–100 A) og forstår hvorfor C tåler høyere startstrøm — men også utløser senere ved kortslutning.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «1,13–1,45 × In» er termisk område — kandidater velger D fordi det «høres teknisk riktig ut» som vernparameter. «3–5 × In» er B, «10–20 × In» er D.",
    wrong: {
      A: "3–5 × In er karakteristikk B — lavest magnetisk terskel, boligstandard. C ligger høyere og tåler mer startstrøm, men utløser senere ved kortslutning.",
      C: "10–20 × In er karakteristikk D — høyest innrush-toleranse. C er mellom B og D — ikke det høyeste området.",
      D: "1,13–1,45 × In gjelder termisk overlastområde (Irn), ikke magnetisk Im. Dette er den klassiske blandingen av utløseområder — tallet høres riktig ut fordi det er et ekte vernparameter.",
    },
    rule: "Magnetisk Im: B 3–5 · C 5–10 · D 10–20 (× In). 1,13–1,45 = termisk, ikke magnetisk.",
    examStrategy: {
      lookFor: "Rent konseptspørsmål om C-karakteristikkens magnetiske utløseområde. Kandidaten skal velge 5–10 × In og skille fra termisk område.",
      keywords: "«karakteristikk C», «magnetisk utløseområde», «IEC 60898» og «5–10 × In» er fasitmarkører.",
      traps: "Termisk område 1,13–1,45 frister fordi det er et ekte vernparameter — men feil type. B- og D-områdene er nabo-distraktorer.",
      elimination: "Steg 1: Spørsmålet ber om magnetisk Im for C. Steg 2: Strikk termisk 1,13–1,45. Steg 3: Strikk B (3–5) og D (10–20). Steg 4: Velg 5–10 × In.",
    },
  },

  V08: {
    whyCorrect: "Varmtvannsbereder 3000 W ved 230 V gir Ib = P/U = 3000/230 ≈ 13 A. Med B16 og 2,5 mm² (Iz = 21 A) oppfyller koordineringen: 21 ≥ 16 ≥ 13. Scenario tester anvendelse av Iz ≥ In ≥ Ib med tall — ikke tabelloppslag eller «B25 alltid på bereder».",
    concept: "Dimensjoneringskjeden: først Ib (belastning), deretter In (vern) og Iz (kabel). Regelen Iz ≥ In ≥ Ib sikrer at vernet beskytter kabelen (In ≤ Iz) og tillater normal drift (In ≥ Ib). Bereder er resistiv last — cos φ ≈ 1 gir enkel P/U-beregning. NEK-modulen dekker tabeller; ELE3030 tester anvendelse.",
    practical: "Montøren dimensjonerer berederkurs: 3000 W → Ib ≈ 13 A, velger 2,5 mm² (Iz = 21 A), setter B16. Sjekker 21 ≥ 16 ≥ 13 og dokumenterer. Han setter ikke B25 «for margin» — det ville fortsatt være OK koordinering, men B16 er tilstrekkelig og gir bedre overlastbeskyttelse.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B25 alltid på bereder» og «3000 W = 3 A» er klassiske feil. «Iz = In er nok — Ib spiller ingen rolle» snur hele dimensjoneringskjeden.",
    wrong: {
      B: "B16 er ikke for lite — 21 ≥ 16 ≥ 13 er oppfylt. «Alltid B25 på bereder» er regel uten tall som ignorerer faktisk Ib og Iz.",
      C: "Ib er sentral i kjeden — In må være ≥ Ib for normal drift. Iz alene eller In alene er ikke tilstrekkelig; alle tre må koordineres.",
      D: "3000 W ved 230 V er ca. 13 A, ikke 3 A. Feil regning (glemmer volt eller dividerer feil) er klassisk eksamensfelle.",
    },
    rule: "Ib = P/U. Sjekk Iz ≥ In ≥ Ib. Bereder ≈ 13 A → B16 på 2,5 mm² ofte OK.",
    examStrategy: {
      lookFor: "Scenario med oppgitt effekt, spenning, kabel og vern. Kandidaten skal regne Ib og verifisere Iz ≥ In ≥ Ib — ikke gjette standardverdier.",
      keywords: "«3000 W», «230 V», «Ib ≈ 13 A», «21 ≥ 16 ≥ 13» og «koordinering OK» er fasitmarkører.",
      traps: "«Alltid B25» og feil P/U-regning er hovedfeller. «Ib irrelevant» snur dimensjoneringslogikken.",
      elimination: "Steg 1: Regn Ib = 3000/230 ≈ 13 A. Steg 2: Sjekk 21 ≥ 16 ≥ 13. Steg 3: Strikk B25-krav og 3 A-feil. Steg 4: Velg koordinering OK.",
    },
  },

  V09: {
    whyCorrect: "B25 på kabel med Iz = 21 A gir In (25) > Iz (21) — kabelen er ikke beskyttet forsvarlig ved overlast. Vernet tillater 25 A gjennom kabel som tåler 21 A — kabelen kan overopphetes mens vernet ikke utløser. «Større vern = tryggere» er klassisk eksamensfelle.",
    concept: "In ≤ Iz er obligatorisk — vernet skal beskytte kabelen. In ≥ Ib sikrer normal drift. Kollegaens «margin» med B25 bryter In ≤ Iz. Riktig løsning: velg In ≤ Iz og In ≥ Ib — f.eks. B16 eller B20 på 2,5 mm² med Iz = 21 og Ib = 14. In = Ib er ikke krav — In kan være høyere enn Ib (men ≤ Iz).",
    practical: "Kurs Ib = 14 A, 2,5 mm² Iz = 21 A. Kollega setter B25. Montøren stopper prosjektet: 25 > 21 — kabel ubeskyttet. Riktig: B16 eller B20 (21 ≥ 20 ≥ 14). Eier får forklaring om at «større sikring» kan gi brannfare, ikke trygghet.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Større vern = tryggere» er hovedfellen. Kandidater velger B32 eller «In må lik Ib» i stedet for å se In > Iz.",
    wrong: {
      A: "B32 forsterker feilen — enda høyere In over Iz. Problemet er oversizing, ikke for lite vern.",
      B: "In må ikke være lik Ib — In skal være ≥ Ib og ≤ Iz. Likhet er unødvendig og forvirrer dimensjoneringskjeden.",
      C: "2,5 mm² med Iz = 21 A kan brukes til 14 A og mer — tabellbegrensning «aldri over 10 A» er feil distraktor uten grunnlag i oppgaven.",
    },
    rule: "In ≤ Iz alltid. «Større vern = tryggere» er feil — In > Iz = kabelrisiko.",
    examStrategy: {
      lookFor: "Scenario der montør velger for stort vern «for margin». Kandidaten skal identifisere In > Iz som hovedfeil.",
      keywords: "«B25», «Iz = 21 A», «In (25) > Iz (21)», «kabel ikke beskyttet» og «større vern = tryggere» er nøkkelord.",
      traps: "Enda større vern (B32) frister. «In = Ib» og «2,5 mm² max 10 A» avleder fra hovedfeilen In > Iz.",
      elimination: "Steg 1: Sammenlign In og Iz — 25 > 21 = feil. Steg 2: Strikk større vern og In=Ib. Steg 3: Velg kabel ubeskyttet ved overlast.",
    },
  },

  V10: {
    whyCorrect: "B10 med Ib = 16 A gir In (10) < Ib (16) — kursen kan ikke drives normalt. Vernet løser ved normal belastning (nuisance tripping / permanent utløsning). Dette er motsatt problem av In > Iz: for lite vern hindrer drift, for stort vern skader kabel.",
    concept: "Hele kjeden Iz ≥ In ≥ Ib må oppfylles. In < Ib: utløsning ved normal last — kurset er ubrukelig. In > Iz: kabel ubeskyttet. In mellom Ib og Iz: koordinering OK. Komfyr Ib = 16 A krever minst In ≥ 16 (typisk B16 eller B20 med riktig Iz). B10 «mer konservativt» er feil — det er for lite, ikke tryggere.",
    practical: "Montøren setter B10 på komfyrkurs Ib = 16 A. Komfyren tripper vernet ved normal baking. Feilsøking: In < Ib — bytt til B16/B20 etter Iz. «Konservativt» betyr lavere In, ikke bedre beskyttelse når In < Ib.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B10 er mer konservativt = bedre» forveksler lav In med trygghet. Kandidater velger «kabel overopphetes» — det er In > Iz-scenario, ikke dette.",
    wrong: {
      A: "B10 er ikke «OK» eller «mer konservativt» når In < Ib — det hindrer normal drift. Konservativt vern har In nær Ib men ≤ Iz, ikke under Ib.",
      C: "Kabel overoppheting ved for lite vern (In < Ib) skjer ikke — vernet løser ved normal last før kabel når fare. Overoppheting uten utløsning er In > Iz-problemet.",
      D: "Vernet som løser ved normal last er ikke «ønskelig» — det er feildimensionering. Kurset skal tåle Ib uten utløsning i normal drift.",
    },
    rule: "In ≥ Ib for normal drift. In < Ib = tripping ved normal last. In > Iz = kabelrisiko.",
    examStrategy: {
      lookFor: "Scenario med In < Ib (B10 på 16 A last). Kandidaten skal velge nuisance tripping / kurset kan ikke drives — ikke kabeloveroppheting.",
      keywords: "«B10», «Ib = 16 A», «In (10) < Ib (16)», «nuisance tripping» og «normal drift» peker mot riktig svar.",
      traps: "«Mer konservativt = OK» og «kabel overopphetes» er feil retning. «Aldri løser» er motsatt av faktisk symptom.",
      elimination: "Steg 1: Sammenlign In og Ib — 10 < 16. Steg 2: Strikk kabeloveroppheting (det er In > Iz). Steg 3: Strikk «konservativt OK». Steg 4: Velg tripping ved normal last.",
    },
  },

  V11: {
    whyCorrect: "Med Ib = 15 A, In = 16 A (B16) og Iz = 21 A oppfyller koordineringen: 21 ≥ 16 ≥ 15. Alle tre ledd i kjeden er OK — montørens konklusjon er riktig. Scenario tester anvendelse med tall, ikke ren formel-recall.",
    concept: "Iz ≥ In ≥ Ib er grunnregelen for overstrømsvern og kabel. In = 16 er minimalt over Ib = 15 — god margin for normal drift. In trenger ikke være lik Ib eller «B20 for margin» når 21 ≥ 16 ≥ 15 allerede oppfylt. Iz er aldri irrelevant når In ≥ Ib — begge ledd må sjekkes. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Etter montering verifiserer montøren: Ib = 15 A (beregnet), B16 montert, 2,5 mm² Iz = 21 A. Sjekkliste: 21 ≥ 16 ≥ 15 — OK. Han dokumenterer i målerapport uten å oppgradere unødvendig til B20.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «In må være nøyaktig lik Ib» og «B20 kreves alltid som margin» er distraktorer når tall allerede stemmer. «Iz irrelevant» snur regelen.",
    wrong: {
      B: "In må ikke være lik Ib — In ≥ Ib er tilstrekkelig. 16 ≥ 15 oppfylt — nøyaktig likhet er unødvendig og feil krav.",
      C: "B20 er ikke «alltid» påkrevd som margin når B16 allerede oppfyller Iz ≥ In ≥ Ib. Unødvendig oversizing kan gi dårligere overlastbeskyttelse.",
      D: "Iz er sentral — In ≤ Iz er obligatorisk. «Irrelevant når In ≥ Ib» ignorerer kabelbeskyttelse helt.",
    },
    rule: "Sjekk alle tre: Iz ≥ In ≥ Ib. 21 ≥ 16 ≥ 15 = OK. In lik Ib er ikke krav.",
    examStrategy: {
      lookFor: "Kontrollscenario med oppgitte Ib, In, Iz der alle tall stemmer. Kandidaten skal bekrefte koordinering OK — ikke introdusere falske krav.",
      keywords: "«21 ≥ 16 ≥ 15», «koordinering OK», «alle tre ledd» og «anvendelse med tall» er fasitmarkører.",
      traps: "In = Ib, B20-påkrevd og Iz irrelevant er distraktorer når regelen allerede er oppfylt.",
      elimination: "Steg 1: Regn/sjekk 21 ≥ 16 ≥ 15. Steg 2: Alle OK → konklusjon riktig. Steg 3: Strikk In=Ib og B20-krav. Steg 4: Velg koordinering OK.",
    },
  },

  V12: {
    whyCorrect: "B20 på kurs med Ib = 12 A og 1,5 mm² (Iz = 15 A) gir In (20) > Iz (15) — den entydige hovedfeilen. Kabelen tåler 15 A, vernet tillater 20 A — ubeskyttet kabel ved overlast. «For sikkerhets skyld» med større vern er klassisk montør- og eksamensfeil.",
    concept: "1,5 mm² med Iz = 15 A krever In ≤ 15. Ib = 12 A tilsier In ≥ 12 — f.eks. B13/B16 (hvis tilgjengelig) eller B16 hvis 16 ≤ 15? B16 ville gi 16 > 15 — også feil. Riktig: In ≤ 15 og ≥ 12, f.eks. B13 eller B15. B20 er klart overshot. Zs/Ia er egen sjekk (jording) — ikke blandet i samme svaralternativ her.",
    practical: "Montøren sier «B20 for sikkerhets skyld» på 1,5 mm² kurs. Faglig leder stopper: 20 > 15 — kabel ubeskyttet. Riktig: B13/B15 eller oppgradere kabel til 2,5 mm² før større In.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B20 for lite for fremtidig last» og «1,5 mm² krever B10» avleder fra hovedfeilen In > Iz. «12 mm² kabel» er absurd distraktor.",
    wrong: {
      A: "B20 er ikke «for lite» — det er for stort i forhold til Iz. Problemet er oversizing mot kabel, ikke underdimensionering.",
      B: "1,5 mm² krever ikke «alltid B10» — Iz = 15 A tillater In opp til 15 A. Feilen er B20 > 15, ikke kabeltype generelt.",
      D: "Ib = 12 A krever ikke 12 mm² — det er absurd distraktor som tester panikk. 1,5 mm² kan tåle 12 A med riktig In ≤ Iz.",
    },
    rule: "In > Iz = hovedfeil. «For sikkerhets skyld» med større vern kan gi kabelbrann.",
    examStrategy: {
      lookFor: "Scenario «B20 for sikkerhets skyld» med oppgitt Iz = 15 A. Kandidaten skal identifisere In (20) > Iz (15) som kritisk feil.",
      keywords: "«B20», «Iz = 15 A», «In (20) > Iz (15)», «kabel ikke beskyttet» og «for sikkerhets skyld» er nøkkelord.",
      traps: "«For lite for fremtid» og «alltid B10 på 1,5 mm²» avleder. «12 mm² kabel» er absurd — strikk umiddelbart.",
      elimination: "Steg 1: Sammenlign In og Iz — 20 > 15. Steg 2: Det er hovedfeilen. Steg 3: Strikk fremtid/mmk-absurd. Steg 4: Velg In > Iz.",
    },
  },

  V13: {
    whyCorrect: "Ib er belastningens driftsstrøm — typisk beregnet som P/U for resistiv last. In er vernets nominelle strøm (B16 → 16 A). Iz er kabelens strømtålighet etter tabell og installasjonsforhold. Eksamen tester at kandidaten regner Ib først — ikke hopper til In.",
    concept: "Dimensjoneringskjeden starter med last: Ib = hvor mye strøm utstyret trekker i normal drift. Deretter velges In (vern) og kabel (Iz) slik at Iz ≥ In ≥ Ib. Ik er kortslutningsstrøm ved feilpunkt — anlegg, ikke last. Symbolforveksling Ib/In/Iz er topp 10-felle i vernmodulen. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Montøren dimensjonerer komfyr: effekt og spenning → Ib. Deretter kabel for Iz ≥ In ≥ Ib. Han sier ikke «B16 fordi komfyr» uten å beregne Ib — og forveksler ikke Ib med In på merking. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Ib = vernets merking B16» forveksler Ib og In. «Ib = Iz tabell» og «Ib = Ik» er symbolfeil.",
    wrong: {
      A: "Vernets nominelle strøm er In — merking B16 betyr In = 16 A, ikke Ib. Ib kommer fra belastningen.",
      C: "Kabelens strømtålighet er Iz — tabellverdi, ikke belastning. Ib er hva lasten trenger, Iz er hva kabelen tåler.",
      D: "Kortslutningsstrøm ved feilpunkt er Ik — feilscenario, ikke normal driftsstrøm Ib.",
    },
    rule: "Ib = last (P/U). In = vern. Iz = kabel. Regn Ib først.",
    examStrategy: {
      lookFor: "Rent konseptspørsmål om hva Ib er i dimensjoneringskjeden. Kandidaten skal velge belastningens driftsstrøm.",
      keywords: "«belastningens driftsstrøm», «P/U», «dimensjoneringskjede» og «regn Ib først» peker mot riktig svar.",
      traps: "In (B16) frister fordi det er et tall i oppgaven. Iz og Ik er nabo-distraktorer.",
      elimination: "Steg 1: Ib = belastning. Steg 2: Strikk In (vern). Steg 3: Strikk Iz (kabel) og Ik (feil). Steg 4: Velg driftsstrøm P/U.",
    },
  },

  V14: {
    whyCorrect: "Med In = 20 A, Iz = 21 A og Ib = 18 A oppfyller koordineringen: 21 ≥ 20 ≥ 18 — teknisk OK. B16 kan anbefales som margin, men B20 er ikke feil etter regelen. Eksamensfelle er In > Iz — ikke «alt annet enn minste mulige vern».",
    concept: "Presis forståelse etter teori v1.0.1: koordinering er matematisk regel, ikke «alltid velg lavest In». B20 med Ib = 18 gir smal margin (20 vs 18) men oppfyller krav. In = Ib er ikke påkrevd. B25 ville bryte Iz (21 ≥ 25 false). Montøren som sier «B20 er for stort» uten In > Iz har misforstått regelen.",
    practical: "Etter feilmontering verifiseres: B20, Iz = 21, Ib = 18. 21 ≥ 20 ≥ 18 — godkjent, men montøren anbefaler B16 for bedre overlastmargin. Feilen var ikke B20 — eventuelt annet (Zs, RCD) må sjekkes separat.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B20 alltid feil når Ib = 18» og «In må lik Ib» er distraktorer. «B25 er riktig» forveksler med In > Iz-scenario.",
    wrong: {
      A: "B20 er ikke «alltid feil» når 21 ≥ 20 ≥ 18 oppfylt — regelen er oppfylt. «For stort» uten In > Iz er feil vurdering.",
      B: "In må ikke være nøyaktig lik Ib — In ≥ Ib er tilstrekkelig. 20 ≥ 18 oppfylt.",
      C: "B25 ville gi In > Iz (25 > 21) — det er feil, ikke riktig løsning. Iz = 21 begrenser In til maks 21 A.",
    },
    rule: "21 ≥ 20 ≥ 18 = OK. Hovedfeil = In > Iz, ikke «B20 for stort» uten tall.",
    examStrategy: {
      lookFor: "Scenario der montør feilaktig sier B20 er for stort. Kandidaten skal verifisere Iz ≥ In ≥ Ib og konkludere teknisk OK.",
      keywords: "«21 ≥ 20 ≥ 18», «koordinering teknisk OK», «B16 kan anbefales» og « ikke In > Iz» er fasitmarkører.",
      traps: "«Alltid feil B20» og In=Ib frister. B25 som «riktig» er motsatt av regelen.",
      elimination: "Steg 1: Sjekk 21 ≥ 20 ≥ 18 — OK. Steg 2: Strikk «B20 alltid feil». Steg 3: Strikk B25. Steg 4: Velg koordinering OK.",
    },
  },

  V15: {
    whyCorrect: "Lokal kortslutning på barnerom skal tas av B16 gruppevern — ikke hele leiligheten. «Alt mørkt ved liten feil» tyder på dårlig selektivitet: hovedvern B63 løste i stedet for (eller sammen med) gruppevern. Større hovedvern alene gir ikke automatisk selektivitet — koordinering av In, Im og tid må planlegges ved tavleprosjektering.",
    concept: "Selektivitet = lokal feil → lokal utkobling. Strømselektivitet: kortslutningsstrøm ved kursfeil skal nå gruppevernets Im før hovedvernets Im. B63 over B16 er nødvendig, ikke tilstrekkelig — koordinering av In, Im og tid kreves. Selektivitet gjelder MCB-hierarki, ikke bare RCD (L4). Cascade (begge løser) er dårligere enn selektivt — brukeropplevelse og driftssikkerhet lider.",
    practical: "Leilighet mørkner totalt ved kortslutning i ett stikk. Montøren sjekker om både B63 og B16 løste (cascade) — da er selektivitet dårlig. Riktig opplegg: gruppevern tar feilen, hoved står. Han dokumenterer funn og anbefaler prosjektrevisjon — ikke større gruppevern eller «det må være slik».",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B16 for lite — må B63 på kurs» og «kortslutning krever total utkobling» er feil. «Selektivitet bare RCD» ignorerer MCB-hierarki (L3).",
    wrong: {
      B: "B63 på kurs er feil dimensjonering — gruppevern skal matche kurs, ikke hovedvern. Problemet er selektivitet, ikke for lite gruppevern. Større gruppe løser ikke cascade-problemet.",
      C: "Kortslutning krever ikke total utkobling — ideelt skal lokal feil tas lokalt. Total mørklegging er symptom på dårlig selektivitet, ikke krav.",
      D: "Selektivitet gjelder absolutt MCB-hierarki — ikke bare RCD. L3 handler om strøm/tid/energi mellom vern generelt; L4 utdyper RCD-hierarki.",
    },
    rule: "Lokal feil → gruppevern. «Alt mørkt» = selektivitetsproblem. Størrelse alene ≠ selektivitet.",
    examStrategy: {
      lookFor: "Scenario: liten feil, hele leilighet mørk. Kandidaten skal velge dårlig selektivitet — hoved løste i stedet for gruppe.",
      keywords: "«hele leiligheten mørk», «gruppevern B16», «hovedvern B63», «selektivitet» og «lokal feil» er nøkkelord.",
      traps: "Større gruppevern og total utkobling er distraktorer. «Bare RCD» blander L3 og L4.",
      elimination: "Steg 1: Lokal feil + total mørk = selektivitet. Steg 2: Strikk B63 på kurs og total utkobling. Steg 3: Strikk «bare RCD». Steg 4: Velg dårlig selektivitet.",
    },
  },

  V16: {
    whyCorrect: "ELE3030 krever oversikt over tre selektivitetsmekanismer: strømselektivitet (In/Im-forskjell), tidsselektivitet (forsinket hovedvern) og energiselektivitet (industri, begrenset pensum). Spenning/strøm/effekt er fysikk — ikke selektivitetsbegreper. Ib/In/Iz er dimensjonering (L2), og 30/100/300 mA er RCD-nivåer (L4).",
    concept: "Strømselektivitet: underordnet vern utløser ved lavere feilstrøm (mindre In/Im). Tidsselektivitet: hovedvern forsinket slik at gruppe rekker først (MCB eller RCD S-type). Energiselektivitet: fuse/vern koordinering i industri. 30/100/300 mA er RCD-nivåer — relatert, men ikke definisjonen av selektivitetsmekanismer generelt. Phase 2 skiller L3 (MCB) fra L4 (RCD) bevisst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Montøren planlegger tavle: B63 hoved, B16 grupper — strømselektivitet. 300 mA S-type hoved-RCD + 30 mA grupper — tidsselektivitet. I næring kan energiselektivitet med sikringer komme — bolig fokuserer på strøm og tid. Han bruker riktig begrep i rapport og muntlig eksamen.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Ib · In · Iz» er dimensjoneringskjede (L2), ikke selektivitet. «30/100/300 mA» er RCD-nivåer — frister fra P1 uten L3-kontekst.",
    wrong: {
      A: "Spenning, strøm og effekt er grunnleggende elektriske størrelser — ikke selektivitetsmekanismer mellom vern. De brukes i beregninger, men er ikke selve koordineringsgrepene.",
      C: "Ib, In og Iz er dimensjoneringskjede for kabel og vern — koordinering, ikke selektivitetsmekanismer mellom hierarkinivåer. Dette er L2-stoff.",
      D: "30/100/300 mA er RCD-terskelnivåer — viktig i L4, men spørsmålet ber om generelle selektivitetsmekanismer (strøm, tid, energi) på oversiktsnivå.",
    },
    rule: "Selektivitet ELE3030: strøm · tid · energi. Ikke Ib/In/Iz eller RCD-mA alene.",
    examStrategy: {
      lookFor: "Konseptspørsmål om tre selektivitetsmekanismer på oversiktsnivå. Kandidaten skal velge strøm, tid, energi.",
      keywords: "«tre mekanismer», «oversiktsnivå», «strømselektivitet», «tidsselektivitet», «energiselektivitet» er fasitmarkører.",
      traps: "Ib/In/Iz frister fra L2. RCD mA-nivåer frister fra P1/L4.",
      elimination: "Steg 1: Selektivitet mellom vern → strøm/tid/energi. Steg 2: Strikk dimensjoneringskjede. Steg 3: Strikk RCD-nivåer som full definisjon. Steg 4: Velg B.",
    },
  },

  V17: {
    whyCorrect: "Påstanden «automatisk selektivitet når hovedvern er større enn gruppevern» er feil. B63 over B16 er nødvendig, ikke tilstrekkelig — selektivitet krever bevisst koordinering av In, Im og tid ved tavleprosjektering. Størrelse alene er ikke garanti.",
    concept: "Klassisk eksamensdistraktor: «større hoved = selektivt». Virkeligheten: kortslutningsstrøm må nå gruppevernets Im, tidsforsinkelse kan være nødvendig, og cascade (begge løser) er dårligere enn selektivt. Gjelder bolig og næring — ikke «bare RCD» eller «bare næring». På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Prosjekterende velger B63 hoved og B16 grupper — men sjekker også Ik ved kursfeil og Im-verdier, eventuelt tidsforsinkelse. Montøren installerer etter prosjekt — han antar ikke selektivitet «automatisk» fordi hoved er større. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Alltid sant i bolig» frister fordi mange boliger har større hoved. «Sant bare RCD/næring» deler feil påstand i stedet for å avvise den.",
    wrong: {
      A: "Ikke alltid sant i bolig — mange boliger opplever cascade nettopp fordi størrelse alene ikke garanterer selektivitet.",
      B: "Selektivitet gjelder ikke bare RCD — MCB-hierarki har egne prinsipper. Påstanden er feil for MCB også.",
      D: "Gjelder ikke «bare næring» — prinsippet om koordinering gjelder bolig og næring. Påstanden er generelt feil.",
    },
    rule: "Større hoved ≠ automatisk selektivt. Planlegg In, Im, tid bevisst.",
    examStrategy: {
      lookFor: "Påstandsspørsmål om «automatisk selektivitet ved større hoved». Kandidaten skal avvise — koordinering kreves.",
      keywords: "«størrelse alene ikke garanti», «bevisst koordinering», «In, Im, tid» og «nødvendig, ikke tilstrekkelig» er fasitmarkører.",
      traps: "«Alltid sant i bolig» er hovedfellen. «Bare RCD» og «bare næring» deler feil logikk.",
      elimination: "Steg 1: Påstand = større = selektivt? Nei. Steg 2: Strikk «alltid sant». Steg 3: Strikk RCD/næring-unntak. Steg 4: Velg feil — koordinering kreves.",
    },
  },

  V18: {
    whyCorrect: "Ved kortslutning på stuekurs med høy Ik skal B16 gruppevern løse — hovedvern B25 skal stå (forutsatt tilstrekkelig Ik for B16s Im). Strømselektivitet: feilstrøm ved kursfeil når gruppevernets Im før hovedvernets Im.",
    concept: "Ideelt selektivt opplegg: lokal feil → lokal vern. B25 hoved har høyere Im enn B16 gruppe — ved kortslutning på stuekursen er If høy nok for B16, men hoved skal tåle kortslutning (Icn) uten å løse først. Full beregning er utover ELE3030 — prinsippet er eksamensnivå. «Hoved løser alltid først» er feil — nærmest nett ≠ først utløst. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Stuekurs kortslutning — B16 løser, B25 står. Montøren bekrefter selektivitet ved inspeksjon: kun én kurs mørk. Hvis begge løste, er selektivitet dårlig — prosjekt må revideres. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «B25 løser først fordi nærmest nett» og «begge skal alltid løse» er feil. «Kortslutning ufarlig» er absurd.",
    wrong: {
      A: "Hovedvern løser ikke «alltid først» — selektivitet sikrer at gruppevern tar lokal feil. Nærmest nett er feil logikk.",
      B: "Begge skal ikke alltid løse — cascade er dårligere enn selektivt. Ideelt: kun gruppevern.",
      C: "Kortslutning er farlig — vern skal utløse raskt. «Ingen vern skal løse» er livsfarlig distraktor.",
    },
    rule: "Kortslutning på kurs → gruppevern løser. Hoved står ved selektivitet.",
    examStrategy: {
      lookFor: "Scenario med B25 hoved, B16 gruppe, kortslutning på gruppekurs. Kandidaten skal velge B16 løser, hoved står.",
      keywords: "«B16 løser», «hovedvern skal stå», «strømselektivitet», «tilstrekkelig Ik for Im» er fasitmarkører.",
      traps: "«Hoved først» og «begge løser» er hovedfeller. «Ufarlig kortslutning» er absurd.",
      elimination: "Steg 1: Feil på kurs → gruppevern. Steg 2: Strikk hoved først og begge løser. Steg 3: Strikk ufarlig. Steg 4: Velg B16 løser.",
    },
  },

  V19: {
    whyCorrect: "Tidsselektivitet betyr at oppstrøms vern har forsinket utløsning slik at underordnet vern rekker å koble ut først. Gjelder MCB med tidsforsinkelse og RCD S-type (L4). Skilles fra strømselektivitet (Im/In) og energiselektivitet.",
    concept: "Tidsforsinkelse på hovedvern gir underordnet vern tid til å utløse ved samme feil. RCD type S (300 mA selektiv) er klassisk tidsselektivt hovedvern mot 30 mA grupper. «Vern utløser raskere jo høyere In» er feil. RCD måler differanse, ikke «tid siden sist utløsning» som hovedfunksjon. På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.",
    practical: "Tavle med 300 mA S-type hoved-RCD og 30 mA gruppe-RCD: ved jordfeil på bad løser 30 mA umiddelbart — S-type venter. Montøren forstår at tidsselektivitet er planlagt grep, ikke tilfeldig. Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Høyere In = raskere utløsning» og «RCD måler tid siden utløsning» forveksler mekanismer. kWh-måler er absurd distraktor.",
    wrong: {
      B: "Høyere In gir ikke automatisk raskere utløsning — karakteristikk og Im avgjør kortslutningsutløsning. Tidsselektivitet handler om forsinkelse, ikke In-størrelse.",
      C: "RCD måler differansestrøm — ikke «tid siden siste utløsning» som hovedfunksjon. S-type har innebygd tidsforsinkelse, men det er ikke det samme som denne påstanden.",
      D: "Selektivitet måles ikke på kWh-måler — absurd distraktor. Tidsselektivitet er vernkoordinering, ikke energimåling.",
    },
    rule: "Tidsselektivitet = forsinket hovedvern → underordnet rekker først.",
    examStrategy: {
      lookFor: "Konseptspørsmål om definisjon av tidsselektivitet. Kandidaten skal velge forsinket oppstrøms utløsning.",
      keywords: "«oppstrøms vern», «forsinket utløsning», «underordnet rekker først» og «tidsselektivitet» er fasitmarkører.",
      traps: "In-størrelse og RCD-tid siden utløsning er distraktorer. kWh-måler er absurd — strikk raskt.",
      elimination: "Steg 1: Tid + selektivitet → forsinket hoved. Steg 2: Strikk In-raskere. Steg 3: Strikk RCD-tid og kWh. Steg 4: Velg forsinket oppstrøms.",
    },
  },

  V20: {
    whyCorrect: "«Selektivitet = 30 mA før 300 mA» er RCD-selektivitet (L4) — ikke fullstendig definisjon av selektivitet generelt. MCB-hierarki har egne prinsipper: strømselektivitet (Im/In), tidsselektivitet og energiselektivitet (L3). Phase 2 skiller L3 og L4 bevisst.",
    concept: "P1 introduserte 30/300 mA som eksempel. P2 går dypere: L3 = MCB/vern generelt, L4 = RCD-hierarki og S-type. Å redusere all selektivitet til RCD-nivåer er eksamensfelle. Selektivitet finnes absolutt i bolig — både MCB og RCD.",
    practical: "Montøren planlegger tavle: B63/B16-selektivitet (L3) og 300 mA S + 30 mA grupper (L4). Han blander ikke begrepene — MCB cascade og RCD-hierarki er relaterte, men ikke identiske definisjoner. Ved kursfeil på stue skal B16 løse uten at hoved tar alt; ved jordfeil på bad skal 30 mA gruppe løse før 300 mA S-type venter.",
    examTrap: "⚠️ **Typisk eksamensfelle:** «Selektivitet bare RCD» og «gjelder MCB og RCD identisk» er feil. «Finnes ikke i bolig» er absurd.",
    wrong: {
      A: "Kandidaten husker «30 mA før 300 mA» fra intro og tror selektivitet kun handler om RCD. Montøren som kun planlegger RCD-hierarki uten B63/B16-koordinering får hele tavlen mørk ved én kursfeil — MCB-selektivitet (strøm/tid) er eget prinsipp, ikke bare RCD-nivåer.",
      C: "Kandidaten tror MCB og RCD følger identiske selektivitetsregler fordi begge er «vern». I praksis dimensjoneres B63/B16 etter Im og Ik, mens 30/300 mA RCD følger tids- og terskel-logikk — to relaterte, men ulike mekanismer som ikke kan slås sammen til én definisjon.",
      D: "Kandidaten mener selektivitet bare gjelder næring og industri. I vanlig boligtavle er B25 hoved + B16 grupper og 300 mA S + 30 mA grupper standard selektivt opplegg — påstanden om at det «ikke finnes i bolig» er grunnleggende feil og ville gi feil prosjektering.",
    },
    rule: "L3: MCB selektivitet (strøm/tid/energi). L4: RCD (30/300 mA, S-type). Ikke én definisjon.",
    examStrategy: {
      lookFor: "Påstandsspørsmål om «30 mA før 300 mA» som full selektivitetsdefinisjon. Kandidaten skal avvise — MCB har egne prinsipper (L3 vs L4).",
      keywords: "«RCD-selektivitet», «MCB-hierarki egne prinsipper», «L3 vs L4» og «ikke fullstendig definisjon» er fasitmarkører.",
      traps: "«Bare RCD» og «identisk MCB/RCD» frister fra P1. «Finnes ikke bolig» er absurd.",
      elimination: "Steg 1: 30/300 = RCD-delsystem. Steg 2: MCB har L3-prinsipper. Steg 3: Strikk «bare RCD» og «identisk». Steg 4: Velg L3 vs L4.",
    },
  },
};
