/** NEK 400 quiz explanations — spørsmål N21–N40 (QUIZ_DRAFT_NEK400.md v1.0.1) */

export const EXPLANATIONS_PART2 = {
  N21: {
    whyCorrect:
      "Kjøkkenovnen på 6900 W ved 230 V trekker Ib ≈ 30 A (6900 ÷ 230). Montøren har satt B32, som gir In = 32 A. Kabelen 3G2,5 mm² i rør har Iz ≈ 21 A. Her brytes det grunnleggende kravet Iz ≥ In: vernets nominelle strøm (32 A) er høyere enn kabelens strømtålighet (21 A). Automaten vil derfor ikke løse ut før kabelen er overbelastet og overopphetet. «For sikkerhets skyld» med større vern er nettopp det motsatte av sikker dimensjonering — det fjerner kabelbeskyttelsen.",
    concept:
      "Dimensjonering av kurser følger kjeden Iz ≥ In ≥ Ib. Ib er belastningens strøm, In er vernets nominelle strøm, og Iz er maksimal strøm kabelen tåler etter tabell og forlegning. Alle tre ledd må oppfylles. Når In overstiger Iz, er kabelen ikke beskyttet forsvarlig — uansett hvor «trygt» det føles å velge et større vern. NEK 400 kap. 52 og tabelloppslag i Tillegg 52B/52C er grunnlaget for Iz.",
    practical:
      "Montøren skal montere kjøkkenovn og finner at eksisterende kurs har 3G2,5 mm² og B32. Han beregner Ib = 6900/230 ≈ 30 A og ser at In (32 A) > Iz (21 A). Riktig løsning er enten større kabel (f.eks. 4 mm² med Iz ≈ 28 A og B25, eller 6 mm² med B32) eller dedikert kurs med korrekt dimensjonering — ikke å beholde B32 på 2,5 mm².",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Mange tror større vern = tryggere installasjon. Spørsmålet tester om du ser at B32 på tynn kabel fjerner beskyttelsen. Alternativ D (Ib ≈ 3 A) er absurd regnefeil. Alternativ B og C avviser grunnleggende tabelloppslag.",
    wrong: {
      B: "B32 er ikke «alltid riktig på kjøkken». Kjøkken har ofte høy effekt, men vern og kabel må dimensjoneres etter Ib og Iz — ikke etter romtype. Her er B32 for stort i forhold til kabelens Iz.",
      C: "Ovner krever absolutt tabelloppslag og beregning av Ib. Effekt i watt må omregnes til ampere, og Iz må dokumenteres for valgt forlegning.",
      D: "Ib ≈ 3 A er grovt feil regning (6900/230 ≈ 30 A, ikke 3). Selv med riktig Ib ville B32 på 2,5 mm² være feil pga. Iz ≥ In-bruddet.",
    },
    rule: "Sjekk alltid Iz ≥ In ≥ Ib. Hvis In > Iz, er kabelen ikke beskyttet — uansett rom eller «sikkerhetsmargin» i vernvalg.",
    examStrategy: {
      lookFor:
        "Scenario med høy effekt (ovn/bereder), tynn kabel og «generøst» vern. Kandidaten skal regne Ib, sammenligne med In og Iz, og identifisere brudd på Iz ≥ In. Eksamen tester om du ser at større vern kan være farligere.",
      keywords:
        "«B32», «3G2,5 mm²», «Iz ≈ 21 A», «6900 W» og «kabelen beskyttes ikke» peker mot A. Regnestykket Ib = P/U og kravet Iz ≥ In er nøkkelen.",
      traps:
        "Større vern frister som «sikkerhets skyld». Feil Ib-beregning (3 A) distraherer. «B32 er alltid riktig på kjøkken» utnytter praksis uten normgrunnlag.",
      elimination:
        "Steg 1: Regn Ib = 6900/230 ≈ 30 A. Steg 2: In = 32 A (B32). Steg 3: Sammenlign In (32) med Iz (21) — In > Iz → kabel ikke beskyttet. Steg 4: Velg A.",
    },
  },
  N22: {
    whyCorrect:
      "Montøren har sjekket Iz ≥ In (21 ≥ 16) og konkludert OK, men glemt det tredje leddet: In ≥ Ib. Lasten på 3800 W ved 230 V gir Ib = 3800/230 ≈ 16,5 A. Det er høyere enn B16s In = 16 A. Vernet er altså for lite — det vil løse ut ved normal drift eller være permanent overbelastet. Iz ≥ In alene er aldri tilstrekkelig; hele kjeden Iz ≥ In ≥ Ib må oppfylles.",
    concept:
      "Strømdimensjonering har tre symboler: Ib (belastning), In (vern) og Iz (kabel). Rekkefølgen i kravet er logisk: kabelen må tåle vernet (Iz ≥ In), og vernet må tåle lasten (In ≥ Ib). Eksamen tester ofte at kandidater stopper etter to ledd. 3800 W er typisk vaskemaskin eller oppvaskmaskin — rett under eller over B16-grensen.",
    practical:
      "Montøren kobler 3800 W last på eksisterende kurs med B16 og 2,5 mm². Han må regne Ib ≈ 16,5 A og se at B16 er marginalt for lite. Løsning: B20 med bekreftet Iz ≥ 20, eller redusere last, eller dedikert kurs. Å kun sjekke Iz ≥ In er en klassisk feil i felt og på eksamen.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Iz ≥ In er oppfylt, derfor OK» — det er akkurat det montøren i oppgaven gjør feil. Eksamen vil at du skal fullføre sjekken med Ib. Alternativ B (Iz = Ib) og D (B16 kan aldri med 2,5 mm²) er absolutte påstander som er feil.",
    wrong: {
      B: "Iz må ikke være lik Ib. Iz er kabelens maksimale strøm, Ib er faktisk belastning. De møtes sjelden — det viktige er Iz ≥ In ≥ Ib.",
      C: "3800 W ved 230 V er helt normalt i et 230 V enfaset anlegg. Det krever ikke 400 V — det krever riktig Ib-beregning og vern.",
      D: "B16 med 2,5 mm² kan være riktig når Ib ≤ 16 A og Iz ≥ 16 A. Problemet her er at Ib (16,5 A) overstiger In (16 A), ikke kombinasjonen i seg selv.",
    },
    rule: "Full sjekk: regn Ib = P/U, finn In fra vernet, finn Iz fra tabell. Alle tre: Iz ≥ In ≥ Ib.",
    examStrategy: {
      lookFor:
        "Oppgave der én del av kjeden ser OK ut (Iz ≥ In), men last er gitt i watt. Kandidaten må regne Ib og oppdage In < Ib. Dette er en av de vanligste NEK 400-typene på teoriprøven.",
      keywords:
        "«3800 W», «B16», «sjekker kun Iz ≥ In», «Ib ≈ 16,5 A» og «vern er for lite» leder til A.",
      traps:
        "Stoppe etter Iz ≥ In. Tro at 3800 W krever 400 V. Absolutte regler om B16 og 2,5 mm².",
      elimination:
        "Steg 1: Ib = 3800/230 ≈ 16,5 A. Steg 2: In = 16 A. Steg 3: 16,5 > 16 → vern for lite. Steg 4: Iz ≥ In alene er ikke nok. Steg 5: Velg A.",
    },
  },
  N23: {
    whyCorrect:
      "El-kjelen på 4600 W ved 230 V gir Ib = 4600/230 = 20 A. Kursen har B16 (In = 16 A) og 3G2,5 mm² (Iz ≈ 21 A). Her er In < Ib — vernet er for lite for lasten. Kabelen hadde teknisk sett tålt B20 (Iz 21 ≥ 20), men vernet på 16 A vil løse ut ved normal drift. Riktig respons er høyere In (f.eks. B20) med bekreftet Iz ≥ In, eller annen dimensjonering — ikke å anta at «det holder kortvarig».",
    concept:
      "Når Ib > In, er vernet underdimensjonert for lasten. Dette er uavhengig av B-karakteristikk — karakteristikken bestemmer hvordan vernet løser ut, ikke hvor høy nominell strøm det har. 4600 W er typisk el-kjele; 20 A er standard belastningsnivå som krever minst B20 der Iz tillater det.",
    practical:
      "Montøren skal koble el-kjele og ser B16 på kursen. Han regner 20 A belastning og velger B20 eller B25 avhengig av Iz og fremtidig last. Han dokumenterer at Iz ≥ In ≥ Ib. Å beholde B16 betyr at kjelen enten ikke kan brukes fullt, eller at vernet slår ut kontinuerlig.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «B16 dekker opptil 20 A» — feil, B16 dekker nominelt 16 A. Noen tror B-karakteristikk gjør Iz irrelevant (alternativ D). 4600 W = 4600 A (alternativ C) er en enhetsfelle.",
    wrong: {
      B: "B16 har In = 16 A nominelt. Den «dekker» ikke 20 A last — vernet er for lite når Ib = 20 A.",
      C: "4600 W er effekt i watt, ikke ampere. Ib = P/U = 4600/230 ≈ 20 A. Enhetsforveksling er klassisk felle.",
      D: "B-karakteristikk endrer ikke kravet Iz ≥ In ≥ Ib. Iz er alltid relevant for kabelbeskyttelse.",
    },
    rule: "Regn Ib = P/U. Hvis Ib > In, er vernet for lite — oppgrader In (og bekreft Iz ≥ In) eller reduser last.",
    examStrategy: {
      lookFor:
        "Scenario med kjele/ovn, gitt watt, B16 og 2,5 mm². Kandidaten regner Ib og sammenligner med In. Fokus på In ≥ Ib, ikke bare kabel.",
      keywords:
        "«4600 W», «B16», «Ib ≈ 20 A», «vern for lite» og «høyere In med bekreftet Iz» peker mot A.",
      traps:
        "Tro B16 tåler 20 A. Ignorere Iz. Enhetsfeil watt vs. ampere.",
      elimination:
        "Steg 1: Ib = 4600/230 = 20 A. Steg 2: In = 16 A. Steg 3: 20 > 16 → vern for lite. Steg 4: Velg A.",
    },
  },
  N24: {
    whyCorrect:
      "Varmtvannsbereder 7200 W ved 230 V gir Ib = 7200/230 ≈ 31,3 A. Med veiledende Iz: 2,5 mm² ≈ 21 A, 4 mm² ≈ 28 A — ingen av disse tåler In ≥ Ib. 6 mm² gir Iz ≈ 36 A, og B32 (In = 32 A) oppfyller Iz ≥ In ≥ Ib (36 ≥ 32 ≥ 31,3). Alternativ D (4 mm² + B25) feiler fordi Iz 28 A < Ib 31,3 A hvis In settes tilstrekkelig høyt, og B25 alene dekker ikke 31,3 A last.",
    concept:
      "Høyeffektberedere krever ofte 6 mm² og B32 i bolig. Dimensjoneringsprosessen: P → Ib → velg In ≥ Ib → velg kabel med Iz ≥ In. Tabellverdier 2,5/4/6 mm² er veiledende for ref. B i denne modulen. 7200 W er over typisk 5500 W-bereder og krever tykkere kabel.",
    practical:
      "Montøren dimensjonerer ny berederkurs: regner 31,3 A, velger 3G6 mm² i plastrør ref. B, setter B32, dokumenterer Iz fra tabell og sjekker spenningfall på lang kurs. Han installerer ikke 2,5 mm² «som resten av huset».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Velge 4 mm² + B25 fordi «det ser stort nok ut». 28 A Iz og 25 A In er under 31,3 A Ib. Beholde 2,5 mm² med B32 (N21-type feil) er alternativ B.",
    wrong: {
      B: "3G2,5 mm² med B32 gir In > Iz — kabel beskyttes ikke. Samme feil som «større vern uten større kabel».",
      C: "B16 på 2,5 mm² gir både In < Ib og utilstrekkelig Iz for 7200 W — dobbelt feil.",
      D: "4 mm² (Iz ≈ 28 A) og B25 dekker ikke Ib ≈ 31,3 A. Trenger 6 mm² og høyere In.",
    },
    rule: "Høy effekt → regn Ib først. Velg kabel og vern slik at Iz ≥ In ≥ Ib. For 7200 W: typisk 6 mm² + B32.",
    examStrategy: {
      lookFor:
        "Bereder-scenario med watt og tabellverdier for 2,5/4/6 mm². Kandidaten må regne Ib ≈ 31 A og eliminere for tynne kabler og feil vern.",
      keywords:
        "«7200 W», «31,3 A», «3G6», «B32», «Iz ≈ 36 A» og tabellverdier i oppgaven leder til A.",
      traps:
        "4 mm² ser «nesten» riktig ut. B32 på 2,5 mm². Glemme Ib-beregning.",
      elimination:
        "Steg 1: Ib = 7200/230 ≈ 31,3 A. Steg 2: 2,5 mm² (21 A) og 4 mm² (28 A) holder ikke. Steg 3: 6 mm² (36 A) + B32 oppfyller kjeden. Steg 4: Velg A.",
    },
  },
  N25: {
    whyCorrect:
      "Iz er symbolet for strømtålighet — den maksimale strømmen en kabel kan føre kontinuerlig under gitte forutsetninger (tverrsnitt, isolasjon, materiale, forlegning, temperatur og gruppering). Den hentes fra tabeller i NEK 400 Tillegg 52B/52C etter valgt referansemetode, og justeres med deratingfaktorer til effektiv Iz. Iz er altså kabelens «tak», ikke lastens strøm (Ib) eller vernets nominelle strøm (In).",
    concept:
      "De tre sentrale symbolene i kap. 52: Ib = belastningsstrøm (fra P/U), In = vernets nominelle strøm (fra merking B16, C20 osv.), Iz = kabelens tillatte strøm etter tabell og forlegning. Forveksling av disse er eksamensfelle #1 i strømdimensjonering. Iz avhenger av hvor kabelen er lagt — samme 2,5 mm² har ulik Iz i rør, i vegg og klamret.",
    practical:
      "Montøren slår opp 3G2,5 mm² i plastrør ref. B i tabell og finner Iz ≈ 21 A. Han bruker dette i sjekken Iz ≥ In ≥ Ib — ikke Ib eller In som Iz. Ved gruppering multipliserer han med faktor for effektiv Iz.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Velge Ib (belastning) eller In (vern) som definisjon av Iz. Kortslutningsstrøm (alternativ D) er helt annet begrep fra kap. 43/transformator.",
    wrong: {
      B: "Belastningens strøm er Ib, ikke Iz. Ib beregnes fra forbrukerens effekt, Iz fra kabeltabell.",
      C: "Vernets nominelle strøm er In. Iz beskriver kabelen, ikke vernet — selv om kravet kobler dem (Iz ≥ In).",
      D: "Kortslutningsstrøm i transformator er beregning for kortslutningsbeskyttelse, ikke symbol Iz for kabel strømtålighet.",
    },
    rule: "Husk: Ib = last, In = vern, Iz = kabel (tabell + forlegning). Iz ≥ In ≥ Ib.",
    examStrategy: {
      lookFor:
        "Ren definisjonsoppgave om symboler i kabeldimensjonering. Kandidaten skal skille Ib, In og Iz uten regning.",
      keywords:
        "«Iz», «kabeldimensjonering», «tabell og forlegning», «maksimal strøm kabelen tåler» → A.",
      traps:
        "Ib og In høres «elektriske» ut og frister. Kortslutningsstrøm virker faglig for den som har hørt om Ik.",
      elimination:
        "Steg 1: Spørsmålet spør om Iz. Steg 2: Strikk Ib (belastning) og In (vern). Steg 3: Strikk kortslutningsstrøm. Steg 4: Velg A — kabel etter tabell.",
    },
  },
  N26: {
    whyCorrect:
      "Med Ib = 22 A, In = 25 A (B25) og Iz ≈ 28 A (3G4 mm² i rør) oppfylles kjeden: Ib 22 ≤ In 25 ≤ Iz 28, altså Iz ≥ In ≥ Ib. Dimensjoneringen er OK for strømføring. Dette er et «positivt» scenario som tester om kandidaten kan bekrefte riktig dimensjonering — ikke bare finne feil.",
    concept:
      "Et korrekt dimensjonert kurs har alltid tre ledd på plass. 4 mm² i rør ref. B med Iz ≈ 28 A tåler B25 når lasten er 22 A. Marginen (28 vs. 25 vs. 22) er sunn. Eksamen bruker også slike «alt OK»-oppgaver for å fange kandidater som leter etter feil overalt.",
    practical:
      "Montøren verifiserer garasjekurs: 22 A last, B25, 4 mm², Iz 28 A fra tabell. Han noterer OK i kontrollskjema og går videre til spenningfall og vernkoordinering. Alt er innenfor.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Tro at B25 «krever 6 mm²» (absolutt regel, feil) eller at Ib må være lik In. Noen velger «Nei» fordi de forventer alltid en feil i scenariooppgaver.",
    wrong: {
      B: "B25 krever ikke alltid 6 mm². Det avhenger av Iz for valgt forlegning — her tåler 4 mm² B25 med margin.",
      C: "Ib må ikke være lik In. Kravet er In ≥ Ib, ikke likhet. 22 ≤ 25 er OK.",
      D: "In spiller sentral rolle — det er leddet mellom kabel (Iz) og last (Ib). Å ignorere In er feil.",
    },
    rule: "Sjekk alle tre: Iz ≥ In ≥ Ib. Hvis alle oppfylt, er strømdimensjoneringen OK (spenningfall er separat sjekk).",
    examStrategy: {
      lookFor:
        "Scenario med alle tre tall oppgitt (Ib, In, Iz). Kandidaten skal verifisere kjeden — her er svaret «Ja, OK».",
      keywords:
        "«Ib 22 A», «In 25 A», «Iz 28 A», «Iz ≥ In ≥ Ib oppfylt» peker mot A.",
      traps:
        "Leter etter feil som ikke finnes. Absolutte regler om tverrsnitt vs. vern.",
      elimination:
        "Steg 1: 22 ≤ 25? Ja. Steg 2: 25 ≤ 28? Ja. Steg 3: Iz ≥ In ≥ Ib oppfylt. Steg 4: Velg A — dimensjonering OK.",
    },
  },
  N27: {
    whyCorrect:
      "Referansemetode A — kabel innebygd i isolert vegg eller lagt over isolasjon — gir dårligst varmeavledning blant A, B og C. Derfor normalt lavest Iz for samme tverrsnitt. Metode B (i rør i vegg) har bedre avledning enn A. Metode C (klamret i fri luft) har best avledning og høyest Iz. Eksamen sammenligner A/B/C; metode D (jord) har egen tabell og inngår ikke i denne sammenligningen.",
    concept:
      "Referansemetoder i NEK 400 beskriver hvordan kabelen er lagt, og bestemmer hvilken tabellkolonne og hvilken grunn-Iz som gjelder. Dårlig varmeavledning → lavere tillatt strøm. Bolig med etterisolerte vegger og kabler i isolasjon (typisk loft/tak) er ofte metode A — ikke B «bare fordi det er rør».",
    practical:
      "Montøren legger kabel i isolert takhelling og må bruke ref. A i tabelloppslag — ikke ref. B fra vana «rør i vegg». Feil metode gir for høy Iz og for optimistisk dimensjonering.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Tro metode A gir høyest Iz (alternativ D) eller at A/B/C alltid er like. «Rør = B» oversimplifiserer — rør i isolert konstruksjon kan være A.",
    wrong: {
      B: "Metode B (rør i vegg) gir normalt høyere Iz enn A fordi varmeavledningen er bedre enn innebygd i isolasjon.",
      C: "Metode C gir typisk høyest Iz blant A/B/C — klamret i fri luft avleder varme best.",
      D: "A, B og C gir ikke identisk Iz. Forlegning påvirker strømtålighet vesentlig.",
    },
    rule: "Dårligst kjøling = lavest Iz: A (isolert) < B (rør) < C (klamret/fri luft) for samme kabel.",
    examStrategy: {
      lookFor:
        "Sammenligning av referansemetoder A, B, C for samme tverrsnitt. Kandidaten skal vite hvilken som gir lavest Iz.",
      keywords:
        "«lavest Iz», «metode A», «innebygd isolert vegg», «over isolasjon» → A.",
      traps:
        "Bytte A og C. Tro alle metoder er like. Blande inn metode D.",
      elimination:
        "Steg 1: Dårligst varmeavledning? Innebygd i isolasjon (A). Steg 2: Strikk B og C (høyere Iz). Steg 3: Strikk D (identisk). Steg 4: Velg A.",
    },
  },
  N28: {
    whyCorrect:
      "Effektiv Iz er grunn-Iz fra tabellen multiplisert med alle relevante korreksjonsfaktorer — gruppering, omgivelsestemperatur, harmoniske (industri) og eventuelle andre deratingfaktorer fra Tillegg 52. Man multipliserer, ikke adderer. Resultatet brukes i Iz ≥ In ≥ Ib. Derating gjelder lavspenning og bolig like fullt som industri.",
    concept:
      "Prosess: (1) bestem sted og referansemetode, (2) slå opp grunn-Iz i tabell, (3) identifiser faktorer (f.eks. 5 kabler i rør → gruppering 0,65), (4) effektiv Iz = tabell-Iz × faktorer, (5) dimensjoner vern og bekreft kjeden. Feil å tro derating bare gjelder høyspenning eller at man «legger til» gruppering.",
    practical:
      "Montøren har 21 A grunn-Iz for 2,5 mm² og fire kurser i samme rør. Grupperingsfaktor 0,65 gir effektiv Iz = 21 × 0,65 ≈ 13,7 A. B16 er for stort — han må redusere antall kabler, øke tverrsnitt eller senke In.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Addere i stedet for multiplisere (alternativ B). Tro effektiv Iz = In × Ib (meningsløs formel, alternativ D).",
    wrong: {
      B: "Man multipliserer tabell-Iz med faktorer (f.eks. 0,65), ikke adderer. Addisjon gir feil resultat.",
      C: "Derating gjelder absolutt lavspenningsinstallasjoner i bolig og næring — ikke bare høyspenning.",
      D: "Effektiv Iz = In × Ib er ikke en gyldig formel. Iz kommer fra kabel og tabell, ikke produkt av vern og last.",
    },
    rule: "Effektiv Iz = tabell-Iz × gruppering × temperatur × … (alle relevante faktorer). Deretter Iz ≥ In ≥ Ib.",
    examStrategy: {
      lookFor:
        "Definisjon av effektiv Iz etter derating. Kandidaten skal kjenne multiplikasjonsprosessen fra tabell til faktisk Iz.",
      keywords:
        "«effektiv Iz», «tabell-Iz × faktorer», «gruppering, temperatur» → A.",
      traps:
        "Addisjon i stedet for multiplikasjon. Begrense derating til høyspenning. Feil formel In × Ib.",
      elimination:
        "Steg 1: Derating = faktorer på tabellverdi. Steg 2: Multiplikasjon, ikke addisjon. Steg 3: Strikk C og D. Steg 4: Velg A.",
    },
  },
  N29: {
    whyCorrect:
      "Fire 3G2,5 mm²-kurser i samme stålrør gir grupperingsfaktor ≈ 0,65. Effektiv Iz = 21 × 0,65 ≈ 13,7 A. B16 har In = 16 A, som er høyere enn effektiv Iz (13,7 A). Da er In > Iz — kabelen beskyttes ikke forsvarlig i gruppen. B16 er for stort (alternativet sier «for stort» i betydningen at vernet tillater mer strøm enn kabelen tåler i denne føringen).",
    concept:
      "Gruppering reduserer Iz fordi flere belastede kabler deler samme varmeavgivelse i begrenset rom (rør, kabelstige). Jo flere kabler, jo lavere faktor. Eksamen tester konsekvens: vern dimensjonert for enkeltkabel alene (B16 for 2,5 mm²) kan være feil i gruppe.",
    practical:
      "Montøren skal legge fire kurser i ett rør og oppdager effektiv Iz ≈ 13,7 A. Han bytter til B10/B13 der det passer, fordeler på flere rør, eller øker tverrsnitt — han beholder ikke B16 på alle uten ny beregning.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «2,5 mm² tåler alltid 16 A» uten gruppering. Tro gruppering øker Iz (alternativ D) eller bare gjelder industri (C).",
    wrong: {
      B: "B16 er ikke alltid OK for 2,5 mm² når gruppering reduserer effektiv Iz under 16 A.",
      C: "Gruppering gjelder i bolig og næring — ikke bare industri. Fire kurser i stålrør er typisk næring/bolig.",
      D: "Flere kabler i samme føring reduserer effektiv Iz — de øker den ikke.",
    },
    rule: "Ved gruppering: regn effektiv Iz først. Hvis In > effektiv Iz, er vernet for stort og kabelen underbeskyttet.",
    examStrategy: {
      lookFor:
        "Scenario med flere kabler i samme rør, grupperingsfaktor oppgitt, B16 på alle. Kandidaten regner effektiv Iz og sammenligner med In.",
      keywords:
        "«grupperingsfaktor 0,65», «13,7 A», «B16», «In > effektiv Iz» → A.",
      traps:
        "Enkeltkabel-Iz uten derating. Tro B16 alltid OK for 2,5 mm².",
      elimination:
        "Steg 1: 21 × 0,65 ≈ 13,7 A. Steg 2: In = 16 A > 13,7 A. Steg 3: Kabel ikke beskyttet i gruppe. Steg 4: Velg A.",
    },
  },
  N30: {
    whyCorrect:
      "Kabel lagt i isolert tak er referansemetode A (innebygd i/isolert konstruksjon), ikke B (rør i vegg). Montøren som bruker Iz ≈ 21 A fra ref. B tar for høy Iz — metode A gir lavere Iz for samme 2,5 mm². Dimensjoneringen blir for optimistisk: vern og kabel kan være for svake for faktisk varmeavledning.",
    concept:
      "Referansemetode bestemmes av den faktiske forlegningen, ikke av «rør» alene. Rør lagt i isolert takhelling er fortsatt dårlig varmeavledning → metode A. Eksamensfelle: «rør = alltid B». Riktig metode → riktig tabell-Iz → riktig In.",
    practical:
      "Montøren etterisolrerer loft og legger plastrør i isolasjon. Han slår opp ref. A, finner lavere Iz enn 21 A, og dimensjonerer vern deretter — kanskje B13 i stedet for B16 hvis effektiv Iz krever det.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Anta tak = referansemetode C uten grunn, eller at 2,5 mm² har samme Iz overalt. Tro metode A gir høyere Iz enn B — det er motsatt.",
    wrong: {
      B: "Tak er ikke «alltid» ref. C. Isolert tak med kabel innebygd i isolasjon er typisk ref. A.",
      C: "2,5 mm² har ulik Iz avhengig av referansemetode og derating — aldri «samme overalt».",
      D: "Metode A gir lavere Iz enn B, ikke høyere — dårligere varmeavledning.",
    },
    rule: "Bestem referansemetode fra faktisk forlegning: isolert konstruksjon → A, ikke B-tabell «av vane».",
    examStrategy: {
      lookFor:
        "Scenario der montøren bruker feil tabell (ref. B) for isolert tak. Kandidaten skal kjenne A vs. B og konsekvens for Iz.",
      keywords:
        "«isolert tak», «ref. metode A», «feil referansemetode», «lavere Iz enn ref. B» → A.",
      traps:
        "Tak = C. Rør = alltid B. Samme Iz uansett.",
      elimination:
        "Steg 1: Isolert tak → ref. A. Steg 2: A gir lavere Iz enn B. Steg 3: Feil tabell → for optimistisk dimensjonering. Steg 4: Velg A.",
    },
  },
  N31: {
    whyCorrect:
      "To faktorer som typisk reduserer Iz i praksis er gruppering av kabler i samme føring og høy omgivelsestemperatur (loft, teknisk rom, sol, lukkede bokser). Begge krever multiplikasjon med korreksjonsfaktorer fra tabell. Lav last og kort kurslengde påvirker ikke tabell-Iz direkte. PE-farge og 230 V nett endrer ikke Iz. B-karakteristikk og jordet system er vern/systemvalg, ikke derating av kabel.",
    concept:
      "Deratingfaktorer i NEK 400 Tillegg 52: temperatur (omgivelse over 30 °C), gruppering (flere kabler), og i industri harmoniske strømmer. Montøren må vurdere miljøet der kabelen ligger — ikke bare tverrsnitt og vern.",
    practical:
      "Montøren legger fem kabler i ett rør (gruppering) i teknisk rom med 40 °C (temperaturfaktor). Han multipliserer begge faktorer på grunn-Iz før han velger In.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Velge «B-karakteristikk og jordet system» fordi det høres faglig ut, men det endrer ikke kabelens tabell-Iz.",
    wrong: {
      B: "Lav last og kort kurslengde påvirker spenningfall og energiforbruk, ikke tabell-Iz for strømtålighet.",
      C: "PE-farge og 230 V er standard i Norge, men endrer ikke Iz fra tabelloppslag.",
      D: "B-karakteristikk og jordet TN-system er valg om vern og system — ikke deratingfaktorer for kabel Iz.",
    },
    rule: "Typiske Iz-reduserere: gruppering + høy omgivelsestemperatur. Slå opp faktorer og multipliser.",
    examStrategy: {
      lookFor:
        "Spørsmål om hvilke to faktorer reduserer Iz. Kandidaten skiller kabelmiljø (temperatur, gruppering) fra system/vernvalg.",
      keywords:
        "«gruppering», «omgivelsestemperatur», «reduserer Iz» → A.",
      traps:
        "B-karakteristikk og jordet system. PE-farge og 230 V. Kurslengde.",
      elimination:
        "Steg 1: Hva reduserer tabell-Iz? Gruppering og temperatur. Steg 2: Strikk B, C, D. Steg 3: Velg A.",
    },
  },
  N32: {
    whyCorrect:
      "Referansemetode C — kabel klamret direkte på betongvegg i teknisk rom (fri luft/god kontakt med omgivelsen) — gir normalt høyere Iz enn ref. B (kabel i plastrør i vegg) for samme tverrsnitt. Bedre varmeavledning tillater høyere strøm. Samme kabel ≠ samme Iz overalt.",
    concept:
      "Referansemetode C utnytter at kabelen avleder varme til omgivelsen effektivt. Ref. B i rør har isolerende rør og begrenset luftsirkulasjon. I tekniske rom velges ofte C ved klamring på betong — montøren får høyere Iz og kan eventuelt bruke tynnere kabel ved samme last (med full sjekk av kjeden).",
    practical:
      "Montøren klamrer 3G2,5 mm² på betong i kjeller (ref. C) og slår opp høyere Iz enn kollegaen som la samme kabel i rør i vegg (ref. B). Han dokumenterer valgt referansemetode i prosjekt.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Tro ref. C gir lavere Iz «fordi veggen er tykk» (C) eller at metode ikke spiller rolle (D).",
    wrong: {
      B: "Ref. C og B gir ikke identisk Iz — varmeavledning er forskjellig.",
      C: "Tykk vegg reduserer ikke Iz for ref. C — klamret på betong gir bedre avledning, høyere Iz.",
      D: "Referansemetode påvirker Iz direkte — det er hele poenget med metode A/B/C/D.",
    },
    rule: "C (klamret/fri luft) > B (rør) > A (isolert) for Iz — samme tverrsnitt.",
    examStrategy: {
      lookFor:
        "Sammenligning ref. C vs. B for samme tverrsnitt. Kandidaten skal vite at C normalt gir høyest Iz av de to.",
      keywords:
        "«ref. C», «klamret betong», «høyere Iz enn ref. B» → A.",
      traps:
        "Identisk Iz. C lavere pga. vegg. Metode irrelevant.",
      elimination:
        "Steg 1: C = bedre kjøling enn rør i vegg. Steg 2: Høyere Iz for C. Steg 3: Velg A.",
    },
  },
  N33: {
    whyCorrect:
      "Fem kabler i samme rør (to eksisterende + tre nye) utløser krav om grupperingsfaktor fra NEK 400 Tillegg 52B/52C. Effektiv Iz reduseres for alle kurser i gruppen. Montøren må sjekke Iz ≥ In for hver kurs — ikke anta at 2,5 mm² «tåler 16 A» uansett. «Mater én rør til» uten derating er klassisk brannrisiko.",
    concept:
      "Gruppering gjelder når flere strømførende kabler ligger tett sammen og deler varme. Fem 3G2,5 mm² i ett rør gir betydelig lavere effektiv Iz enn én kabel alene. Dimensjonering av hovedsikring erstatter ikke per-kurs Iz ≥ In.",
    practical:
      "Montøren i næringsbygg skal mate tre nye kurser i rør med to eksisterende. Han beregner grupperingsfaktor for 5 kabler, effektiv Iz, og vurderer om B16 fortsatt er OK — ofte må han fordele på flere rør eller øke tverrsnitt.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «2,5 mm² tåler 16 A uansett» (B) eller at kun spenningfall/hovedsikring trengs (C, D).",
    wrong: {
      B: "2,5 mm² tåler ikke 16 A uansett antall kabler i samme rør — gruppering reduserer effektiv Iz.",
      C: "Spenningfall er separat sjekk. Gruppering er obligatorisk vurdering, ikke valgfritt.",
      D: "Hovedsikring dimensjonerer ikke enkeltkurser — hver kurs trenger Iz ≥ In ≥ Ib.",
    },
    rule: "Flere kabler i samme føring → grupperingsfaktor → effektiv Iz → sjekk alle kurser.",
    examStrategy: {
      lookFor:
        "Næringsbygg-scenario: mate flere kurser i eksisterende rør. Totalt antall kabler (5) utløser gruppering.",
      keywords:
        "«fem kabler», «grupperingsfaktor», «Tillegg 52B/52C», «effektiv Iz» → A.",
      traps:
        "Enkeltkabel-tankegang. Kun spenningfall. Bare hovedsikring.",
      elimination:
        "Steg 1: 5 kabler = gruppering. Steg 2: Effektiv Iz reduseres. Steg 3: Sjekk Iz ≥ In per kurs. Steg 4: Velg A.",
    },
  },
  N34: {
    whyCorrect:
      "Utendørs kabel i lukket plastboks på sørvegg med direkte sol gir høyere omgivelsestemperatur enn tabell for 25 °C innendørs. Effektiv Iz blir lavere enn tabellverdien — dimensjonering basert på innendørs tabell er for optimistisk. Sol og kapsling er temperaturderating, ikke bare IP eller UV.",
    concept:
      "NEK 400 kap. 512/522 dekker ytre påvirkninger inkl. temperatur. Utendørs ≠ automatisk bedre kjøling — lukket boks i sol kan bli varmere enn innendørs. Montøren må bruke temperaturkorreksjon og eventuelt lavere In eller større tverrsnitt.",
    practical:
      "Montøren monterer boks på sørvegg og velger kabel/vern etter forhøyet omgivelsestemperatur (f.eks. 40–50 °C i boks), ikke 25 °C standard. Han vurderer også IP og UV-bestandighet — men Iz-korreksjon er kritisk for brannsikkerhet.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Utendørs gir alltid bedre kjøling» (B) eller at sol kun påvirker IP (C). UV alene (D) er relevant for isolasjon, men løser ikke overoppheting.",
    wrong: {
      B: "Utendørs i lukket boks i sol kan gi dårligere kjøling enn innendørs — høyere temperatur, lavere Iz.",
      C: "Sol påvirker omgivelsestemperatur og dermed Iz — ikke bare IP-grad.",
      D: "UV-bestandighet beskytter isolasjon mot sollys over tid, men overstyrer ikke behov for temperaturderating av Iz.",
    },
    rule: "Utendørs + sol + lukket kapsling → høy temperatur → lavere effektiv Iz enn innendørs tabell.",
    examStrategy: {
      lookFor:
        "Scenario utendørs med sol og lukket boks; montøren bruker innendørs 25 °C-tabell. Risiko = for lav Iz.",
      keywords:
        "«sol», «lukket plastboks», «høyere temperatur», «lavere effektiv Iz» → A.",
      traps:
        "Utendørs = bedre kjøling. Kun IP. Kun UV.",
      elimination:
        "Steg 1: Sol + lukket boks = høy temp. Steg 2: Lavere Iz enn tabell. Steg 3: Dimensjonering for lav. Steg 4: Velg A.",
    },
  },
  N35: {
    whyCorrect:
      "Påstanden i alternativ A er feil: NEK 400 er ikke norsk lov på lik linje med straffeloven. NEK 400 er en norm (NEK/EN) som viser anerkjent metode for å oppfylle krav i Forskrift om elektriske lavspenningsanlegg (FEL). FEL er forskrift og juridisk bindende. NEK er referansenorm som praksis bygger på — avvik krever dokumentert tilsvarende sikkerhet.",
    concept:
      "Hierarki: FEL (forskrift/lov) → NEK 400 (norm/metode) → prosjektering/utførelse/verifikasjon. Eksamensfelle #1 i NEK-modulen: «NEK = lov». Straffeloven er helt irrelevant for normstatus — det er en bevisst absurd sammenligning i alternativ A.",
    practical:
      "Montøren følger NEK 400 i daglig arbeid fordi det er anerkjent metode under FEL, ikke fordi NEK er straffelov. Ved avvik dokumenterer han tilsvarende sikkerhet. Inspektør sjekker mot FEL og refererer til NEK.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Spørsmålet spør hvilken påstand som er FEIL — velg A. Mange velger feilaktig B, C eller D fordi de er sanne påstander om NEK.",
    wrong: {
      B: "Dette er riktig: NEK 400 viser hvordan FEL oppfylles — derfor er B en sann påstand, ikke «feil».",
      C: "Riktig: avvik fra NEK krever dokumentert tilsvarende sikkerhet — sann påstand.",
      D: "Riktig: NEK brukes ved prosjektering, utførelse og verifikasjon — sann påstand.",
    },
    rule: "NEK 400 = norm, FEL = forskrift. NEK er ikke lov som straffeloven. Spørsmål om «feil påstand» → A.",
    examStrategy: {
      lookFor:
        "Negativ formulering: «hvilken påstand er feil». Kandidaten må skille sann NEK-forståelse fra overdrevet «NEK = lov».",
      keywords:
        "«feil påstand», «ikke lov», «straffeloven», «norm som viser hvordan FEL oppfylles» — A er feil, B/C/D er sanne.",
      traps:
        "Velge en sann påstand (B/C/D) når spørsmålet ber om den feilaktige. Tro NEK har samme juridiske status som lov.",
      elimination:
        "Steg 1: Les «feil». Steg 2: A sier NEK = lov som straffeloven — det er feil. Steg 3: B, C, D er korrekte NEK-beskrivelser. Steg 4: Velg A.",
    },
  },
  N36: {
    whyCorrect:
      "Hovedproblemet er at montøren hevet In fra B10 til B20 uten å finne årsaken til utløsning. Ib ved normal drift er 12–14 A — under B10 (10 A) tyder utløsning på feil, kortvarig overlast, defekt apparat eller feil kobling, ikke nødvendigvis for lite vern. Å «skru opp» vernet maskerer problemet. Iz ≥ In (21 ≥ 20) kan være oppfylt, men prosessen bryter god vernpraksis og FEL § 23-intensjon om forsvarlig anlegg.",
    concept:
      "Vern skal dimensjoneres riktig — ikke brukes som «quick fix». Symptombehandling med større vern kan føre til at kabelen utsettes for langvarig overlast nær 20 A uten at vernet beskytter optimalt, og den underliggende feilen forblir. Eksamen tester profesjonell holdning, ikke bare Iz-tall.",
    practical:
      "Montøren skal finne hvorfor B10 løste ut: måle Ib, sjekke vaskemaskin, lekkasjestrøm, løse kontakter. Han bytter ikke blindt til B20. Hvis 14 A er normal drift, er B10 faktisk for lite og B16 kan være riktig — men etter bevis, ikke uten årsakssøk.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Fokusere på «2,5 mm² tåler aldri 20 A» (B — for absolutt) eller «B20 alltid riktig» (C). FEL krever ikke B10 på alle stikk (D).",
    wrong: {
      B: "2,5 mm² med Iz ≈ 21 A kan teknisk tåle B20 (Iz ≥ In). Problemet er prosess, ikke at 20 A er umulig på 2,5 mm².",
      C: "B20 er ikke alltid riktig — avhenger av Ib og årsak til utløsning. Blind oppgradering er feil.",
      D: "FEL krever ikke B10 på alle stikkontakter — dimensjonering følger last og norm.",
    },
    rule: "Finn årsak før du endrer vern. Ikke masker feil med høyere In uten dokumentert grunnlag.",
    examStrategy: {
      lookFor:
        "Etisk/prosess-scenario: vern byttet uten feilsøking. Kandidaten skal identifisere årsakssøk som hovedproblem.",
      keywords:
        "«slår ut sikringen», «byttet B10 til B20», «uten årsakssøk», «maskerer feil» → A.",
      traps:
        "Fokus på tall (2,5 mm² vs. 20 A). Absolutte vernregler. FEL § om B10.",
      elimination:
        "Steg 1: Symptom = utløsning. Steg 2: Handling = skru opp vern uten diagnose. Steg 3: Hovedfeil = prosess. Steg 4: Velg A.",
    },
  },
  N37: {
    whyCorrect:
      "FEL § 12 krever at elektriske anlegg skal kontrolleres, dokumenteres og erklæres før idriftsettelse. Muntlig «alt fungerer» uten målerapport og samsvarserklæring er brudd på forskriften. Eier skal ha dokumentasjon. Internkontroll i bedriften erstatter ikke overlevering til eier. NEK 400-6 beskriver hva som testes — FEL sier at det skal gjøres og dokumenteres.",
    concept:
      "Verifikasjon er juridisk plikt (FEL), ikke valgfri god praksis. Samsvarserklæring, måleresultater og kontroll omfatter isolasjon, kontinuitet, polaritet, RCD der aktuelt osv. Type 5-oppgave på eksamen: scenario + riktig regelverkshjemmel.",
    practical:
      "Montøren fullfører boliginstallasjon, utfører målinger per NEK 400-6, fyller ut samsvarserklæring og overleverer til eier. Muntlig OK alene holder ikke ved tilsyn eller forsikringssak.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Tro små boliger (< 50 m²) er unntatt (B) eller at internkontroll erstatter eierdokumentasjon (C). NEK 400-6 alene uten FEL (D) er halv sannhet.",
    wrong: {
      B: "Boligstørrelse fritar ikke for FEL § 12 krav om kontroll og dokumentasjon før bruk.",
      C: "Internkontroll er bedriftens system — den erstatter ikke samsvarserklæring til anleggseier.",
      D: "NEK 400-6 sier hvordan verifiseres — FEL § 12 sier at det skal gjøres og dokumenteres. Begge gjelder.",
    },
    rule: "Ferdig anlegg → kontroll + dokumentasjon + samsvarserklæring (FEL § 12) før bruk.",
    examStrategy: {
      lookFor:
        "Overleveringsscenario uten dokumentasjon. Kandidaten kjenner FEL § 12 som juridisk krav.",
      keywords:
        "«muntlig alt fungerer», «samsvarserklæring», «FEL § 12», «kontroll og dokumentasjon» → A.",
      traps:
        "Små boliger unntatt. Internkontroll = nok. Bare NEK 400-6.",
      elimination:
        "Steg 1: Ingen dokumentasjon ved overlevering. Steg 2: FEL § 12 krever kontroll/erklæring. Steg 3: Velg A.",
    },
  },
  N38: {
    whyCorrect:
      "Krav til IP-grad (ingress protection) og ytre påvirkninger for utstyr og ledningssystemer finnes i NEK 400-5 kapittel 512 (utstyr) og 522 (ledningssystemer). Dette er del 5 av normen — valg av utstyr og installasjonsmetoder med hensyn til miljø. Kap. 43 handler om beskyttelse mot elektrisk sjokk m.m., ikke primært IP-tabeller. NEK 400-7-722 er elbillading. FEL § 27 gjelder spenningfall, ikke IP.",
    concept:
      "NEK 400 er delt i deler (-1 til -7). Del 5 (512/522) dekker utstyr og ledningssystemers egnethet for omgivelser — IP, fukt, støv, mekanisk påkjenning. Montøren slår opp riktig del når eksamen spør «hvor finner du …».",
    practical:
      "Montøren velger stikkontakt IP44 for bad og IP65 for utendørs boks — grunnlaget ligger i NEK 400-5 kap. 512 for utstyr og 522 for hvordan ledningssystemet beskyttes.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Velge «kun kap. 43» (generell beskyttelse) eller 722 (elbil) eller FEL § 27 (spenningfall).",
    wrong: {
      B: "Kap. 43 dekker beskyttelsestiltak generelt, ikke primært IP-grad og ytre påvirkning for utstyr/ledning i del 5.",
      C: "NEK 400-7-722 gjelder elbillading — ikke generell IP for utstyr og ledningssystemer.",
      D: "FEL § 27 regulerer spenningfall i forbrukerens anlegg — ikke IP-klassifisering.",
    },
    rule: "IP og ytre påvirkning → NEK 400-5 kap. 512 (utstyr) og 522 (ledningssystemer).",
    examStrategy: {
      lookFor:
        "Normstruktur-spørsmål: hvor i NEK 400:2022 finnes IP og ytre påvirkning. Kandidaten kjenner del 5 kap. 512/522.",
      keywords:
        "«IP-grad», «ytre påvirkninger», «NEK 400-5», «kap. 512 / 522» → A.",
      traps:
        "Kap. 43. 722 elbil. FEL § 27 spenningfall.",
      elimination:
        "Steg 1: IP = del 5. Steg 2: 512 utstyr, 522 ledning. Steg 3: Strikk B, C, D. Steg 4: Velg A.",
    },
  },
  N39: {
    whyCorrect:
      "Bereder 5500 W ved 230 V gir Ib ≈ 5500/230 ≈ 23,9 A. B25 gir In = 25 A. Kabel 3G2,5 mm² i plastrør har Iz ≈ 21 A. Her er In (25 A) > Iz (21 A) — kravet Iz ≥ In er brutt. Kabelen beskyttes ikke forsvarlig selv om Ib ≤ In. Alternativ B (B25 for lite) er feil fordi Ib ≈ 24 A < In 25 A — vernet er stort nok for lasten, men for stort for kabelen.",
    concept:
      "Klassisk eksamensoppgave: fokus på Iz ≥ In, ikke bare In ≥ Ib. Montøren kan ha tenkt «bereder trenger kraftig vern» uten å sjekke kabel. Løsning: større kabel (4 mm², Iz ≈ 28 A) med B25, eller lavere In med bekreftet Iz ≥ In og tilstrekkelig In ≥ Ib.",
    practical:
      "Montøren dimensjonerer berederkurs: regner 24 A, ser at B25 på 2,5 mm² gir In > Iz. Han oppgraderer til 4 mm² eller velger B20 hvis Iz og Ib tillater — dokumenterer kjeden.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Velge B fordi «24 A trenger mer enn B20» — ignorerer at hovedbruddet er In > Iz. Alternativ C (alltid 6 mm²) er for absolutt.",
    wrong: {
      B: "Ib ≈ 24 A er under In 25 A — vernet er ikke «for lite» for lasten. Hovedavviket er In > Iz, ikke In < Ib.",
      C: "5500 W krever ikke alltid 6 mm² — 4 mm² kan holde med riktig In når Iz ≥ In ≥ Ib oppfylles.",
      D: "B25 kan brukes på bereder med tilstrekkelig kabeltverrsnitt — problemet er 2,5 mm² med B25.",
    },
    rule: "Sjekk Iz ≥ In først ved «for stort vern»-scenario. In > Iz = kabel underbeskyttet.",
    examStrategy: {
      lookFor:
        "Bereder + 2,5 mm² + høyt vern (B25). Kandidaten regner Ib og sammenligner In med Iz.",
      keywords:
        "«5500 W», «B25», «Iz ≈ 21 A», «In > Iz», «kabel beskyttes ikke» → A.",
      traps:
        "Tro B25 er for lite vern (B). Alltid 6 mm² (C). B25 aldri på bereder (D).",
      elimination:
        "Steg 1: Ib ≈ 24 A. Steg 2: In = 25 A ≥ Ib OK. Steg 3: Iz = 21 A < In 25 A — brudd. Steg 4: Velg A.",
    },
  },
  N40: {
    whyCorrect:
      "Krav om spenningfall i forbrukerens anlegg følger Forskrift om elektriske lavspenningsanlegg (FEL) § 27. NEK 400 kap. 52 og tilhørende beregninger supplerer med metode og grenseverdier (typisk 3 % for belysning, 5 % for andre forbrukere fra hovedfordeling). Strømdimensjonering (Iz ≥ In ≥ Ib) og spenningfall er to separate sjekker — begge må oppfylles.",
    concept:
      "Topp 10-felle i modulen: spenningfall glemt. Lang kurs (45 m garasje) kan ha OK Iz men for høyt spenningfall. FEL § 27 er forskriftshjemmel; NEK gir beregning. § 9, internkontroll og «valgfritt i bolig» er feil spor.",
    practical:
      "Montøren dimensjonerer 45 m kurs til garasje: beregner Ib og Iz, deretter spenningfall ΔU = f(I, L, S, materiale). Hvis over grense, øker han tverrsnitt eller reduserer lengde — selv om Iz-kjeden var OK.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Tro spenningfall er valgfritt i bolig (D) eller finnes kun i internkontroll (C). FEL § 9 handler om andre forhold — ikke spenningfall som § 27.",
    wrong: {
      B: "FEL § 9 omhandler ikke spenningfall i forbrukerens anlegg — § 27 er riktig hjemmel.",
      C: "Internkontrollforskriften alene dekker ikke spenningfallkrav — FEL § 27 + NEK beregning gjelder.",
      D: "Spenningfall er ikke valgfritt i bolig — det er lovkrav med normativ beregning.",
    },
    rule: "To sjekker: (1) Iz ≥ In ≥ Ib, (2) spenningfall FEL § 27 + NEK kap. 52. Lang kurs → alltid regn ΔU.",
    examStrategy: {
      lookFor:
        "Scenario med lang kurs der Ib og Iz er OK, men spenningfall glemt. Spørsmål om regelverkshjemmel for spenningfall.",
      keywords:
        "«spenningfall», «FEL § 27», «NEK 400 kap. 52», «45 m garasje» → A.",
      traps:
        "FEL § 9. Kun internkontroll. Valgfritt i bolig.",
      elimination:
        "Steg 1: Spenningfall = egen sjekk ved siden av Iz. Steg 2: FEL § 27 er hjemmel. Steg 3: NEK kap. 52 beregning. Steg 4: Velg A.",
    },
  },
};
