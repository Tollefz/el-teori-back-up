/** Sprint H3 — ELE3030 eksamstrategi, spørsmål 51–75 */

export const EXAM_STRATEGY = {
  51: {
    lookFor:
      "Spørsmålstype: definisjon av kortslutning versus overlast. Kandidaten bør se etter om spørsmålet handler om plutselig feil med ekstrem strøm, ikke gradvis belastning. Nøkkelord «kortslutning» signaliserer magnetisk utløsning og momentan hendelse.",
    keywords:
      "«Svært høy strøm på kort tid», «momentan», «magnetisk utløser», «L og N direkte», «nær null motstand». Kortslutning = plutselig og ekstrem — ikke langsom oppvarming.",
    traps:
      "Alternativ C «Kun lav strøm over lang tid» beskriver overlast — mange velger det fordi overstrømsvern også beskytter mot begge. B «Ingen strøm» og D «høy spenning uten strøm» er fysisk feil og frister kandidater som ikke skiller strøm og spenning.",
    elimination:
      "Stryk B og D først — kortslutning gir alltid strøm, ikke null eller spenning uten strøm. Mellom A og C: spør «plutselig eller gradvis?». Gradvis = overlast (C). Plutselig og ekstrem = A.",
  },
  52: {
    lookFor:
      "Spørsmålstype: verndimensjonering etter NEK 400/K05. Kandidaten bør se etter koordinering mellom vern, kabel og belastning — ikke estetikk eller romstørrelse. Spørsmålet tester Iz ≥ In ≥ Ib-logikken.",
    keywords:
      "«Kabel og belastning», «Ib», «Iz», «In», «koordinering», «overstrømsvern», «automatsikring». Riktig svar kobler alltid elektriske størrelser, ikke fysiske attributter.",
    traps:
      "Alternativene «Kun farge», «Kun merke på verktøy» og «Kun romstørrelse» virker konkrete og spesifikke — ELE3030 bruker slike distraktorer for å fange kandidater som ikke kjenner dimensjoneringsregelen. Romstørrelse sier ingenting om strømbehov.",
    elimination:
      "Stryk B, C og D umiddelbart — ingen av dem er elektriske dimensjoneringsgrunnlag. A er eneste alternativ som nevner både kabel (Iz) og belastning (Ib). Dobbeltsjekk: vern dimensjoneres etter strøm, ikke farge eller kvadratmeter.",
  },
  53: {
    lookFor:
      "Spørsmålstype: RCD/HI-prinsipp versus automatsikring. Kandidaten bør se etter hva jordfeilvern faktisk måler — differanse, ikke total strøm. Spørsmålet skiller personvern (RCD) fra overstrømsvern.",
    keywords:
      "«Differansestrøm», «lekkasje», «strøm inn og ut», «30 mA», «jordfeilvern», «RCD». Riktig svar handler om ubalanse mellom L og N, ikke absolutt strømnivå.",
    traps:
      "Alternativ B «Kun total strøm uten differanse» beskriver automatsikring — mange forveksler de to verntypene. C «temperatur» og D «luftfuktighet» er åpenbare distraktorer som fanger kandidater som gjetter uten å kjenne RCD-prinsippet.",
    elimination:
      "Stryk C og D — RCD måler elektrisk differanse, ikke fysiske miljøparametre. Mellom A og B: spør «måler vernet differanse eller total strøm?». Total strøm = automat (B). Differanse/lekkasje = RCD (A).",
  },
  54: {
    lookFor:
      "Spørsmålstype: standard RCD-følsomhet for personvern i bolig. Kandidaten bør se etter enhetsfelle — mA versus A. Spørsmålet tester om kandidaten kjenner 30 mA som personverngrense.",
    keywords:
      "«30 mA», «personvern», «personbeskyttelse», «bolig», «jordfeilvern». Riktig svar er alltid i milliampere (mA), aldri ampere (A) for personvern.",
    traps:
      "Alternativene 300 A, 30 A og 3000 mA inneholder tallet 30 og frister kandidater som ikke skiller enheter. 30 A er automatsikringens In; 300 A er industristørrelse; 3000 mA = 3 A er branngrense, ikke personvern.",
    elimination:
      "Stryk B (300 A) og C (30 A) — disse er ampere-enheter for overstrømsvern, ikke RCD-følsomhet. Sammenlign D (3000 mA = 3 A) med A (30 mA): personvern krever lavest verdi. 30 mA er standard — velg A.",
  },
  55: {
    lookFor:
      "Spørsmålstype: definisjon av jordfeil versus normal drift. Kandidaten bør se etter om strøm tar uplanlagt vei til jord — ikke planlagt retur i nøytral. Spørsmålet tester grunnleggende jordfeilforståelse.",
    keywords:
      "«Lekker til jord via feil», «uønsket strømvei», «lekkasjestrøm», «RCD», «skadet isolasjon». Jordfeil = uplanlagt lekkasje, ikke normal N-retur.",
    traps:
      "Alternativ B «Kun går i nøytral planlagt» beskriver normal drift — mange velger det fordi nøytral også er en «tilbakegående» leder. C «Alltid er null» og D «Kun er DC» er distraktorer som blander strømtype og feiltilstand.",
    elimination:
      "Stryk C og D — jordfeil handler om feil strømvei, ikke null strøm eller DC/AC-skille. Mellom A og B: spør «planlagt returvei eller uønsket lekkasje?». Planlagt N-strøm = normal (B). Uønsket til jord = jordfeil (A).",
  },
  56: {
    lookFor:
      "Spørsmålstype: RCD vedlikehold og brukertest. Kandidaten bør se etter hvor ofte testknappen skal brukes — regelmessig, ikke bare ved installasjon. Spørsmålet tester praktisk sikkerhetsrutine.",
    keywords:
      "«Regelmessig», «månedlig», «testknapp», «bruker», «mekanisme», «NEK 400». Riktig svar krever løpende test, ikke engangskontroll.",
    traps:
      "Alternativ C «Kun ved installasjon uten videre» frister fordi elektriker tester ved overtakelse — men RCD kan feile etterpå. B «Aldri» og D «Kun når vernet er defekt» er passive strategier som gir falsk trygghet.",
    elimination:
      "Stryk B og D — aldri teste eller vente til defekt er direkte feil. Mellom A og C: spør «engangskontroll eller løpende rutine?». Kun installasjon = C. Regelmessig/månedlig = A.",
  },
  57: {
    lookFor:
      "Spørsmålstype: IP-gradens betydning (IEC 60529). Kandidaten bør se etter hva IP-koden beskriver — fysisk inntrengning, ikke elektriske størrelser. Spørsmålet tester grunnleggende IP-forståelse.",
    keywords:
      "«Faste partikler og vann», «ingress protection», «kapsling», «støv og vann», «IP-grad». Første siffer = partikler, andre siffer = vann.",
    traps:
      "Alternativene «Kun pris», «Kun spenning» og «Kun strøm» frister kandidater som blander IP med elektriske parametere. IP er mekanisk/fysisk beskyttelse — ikke volt, ampere eller kostnad.",
    elimination:
      "Stryk B, C og D — ingen av dem beskriver fysisk kapsling. A er eneste alternativ som nevner både partikler (støv/fingre) og vann. Dobbeltsjekk: IP = beskyttelse mot inntrengning, ikke elektrisk dimensjonering.",
  },
  58: {
    lookFor:
      "Spørsmålstype: NEK 400 kap. 701 våtrom sone 0. Kandidaten bør se etter strengeste sone — innerst i dusj/kar. Spørsmålet tester spenningskrav: 230 V forbudt, kun SELV ≤ 12 V AC.",
    keywords:
      "«Sone 0», «230 V forbudt», «SELV», «12 V AC», «dusjkabinett», «badekar», «strengest krav». Jo nærmere vann, jo lavere tillatt spenning.",
    traps:
      "Alternativ B «Alle stikk uten krav» og C «Ingen regler» frister fordi kandidater tror innerst sone er «tryggere». Faktisk er sone 0 strengest. D «Kun høyspenning» er absurd distraktor.",
    elimination:
      "Stryk C og D umiddelbart — NEK 400 har detaljerte våtromsregler, og høyspenning er forbudt. Mellom A og B: spør «230 V tillatt i sone 0?». Stikk uten krav = B (feil). 230 V forbudt, SELV ≤ 12 V = A.",
  },
  59: {
    lookFor:
      "Spørsmålstype: IP-kodens to siffer — spesifikt IP44. Kandidaten bør lese andre siffer for vannbeskyttelse: 4 = sprut, 7 = nedsenking. Spørsmålet tester tolkning av IP-kode.",
    keywords:
      "«IP44», «sprut fra alle retninger», «andre siffer = vann», «sone 1 våtrom». IP44 er sprut, ikke nedsenking (IPX7) og ikke ATEX.",
    traps:
      "Alternativ B «Nedsenking i vann (IPX7)» frister fordi 7 > 4 og virker «bedre». C «Kun støv uten vann» (IP4X) og D «ATEX» er distraktorer som tester presis IP-tolkning.",
    elimination:
      "Stryk D — ATEX gjelder eksplosive atmosfærer, ikke våtrom. Sammenlign A og B: andre siffer 4 = sprut (A), siffer 7 = nedsenking (B). Spørsmålet spør om IP44 — velg A.",
  },
  60: {
    lookFor:
      "Spørsmålstype: IP-valg etter miljø — utendørs versus innendørs tørt rom. Kandidaten bør se etter at ytre påvirkninger (regn, støv) krever høyere IP. Spørsmålet tester praktisk utstyrvalg.",
    keywords:
      "«Utendørs», «høyere IP-grad», «innendørs tørt rom», «IP20 innendørs», «IP44 minimum utendørs», «regn og støv».",
    traps:
      "Alternativ B «Lavere IP enn innendørs» og C «IP00» frister kandidater som ikke tenker på miljøet. D «Ingen kapsling» er livsfarlig utendørs — regn og fukt gir kortslutning.",
    elimination:
      "Stryk C og D — IP00 og ingen kapsling er uakseptabelt utendørs. Mellom A og B: spør «høyere eller lavere beskyttelse utendørs?». Utendørs utsettes for regn — alltid høyere IP. Velg A.",
  },
  61: {
    lookFor:
      "Spørsmålstype: riktig instrument for isolasjonsmåling (K14). Kandidaten bør se etter megger/isolasjonstester med høy DC testspenning på avspent kurs — ikke ohmmeter live.",
    keywords:
      "«Isolasjonstester (megger)», «500 V DC», «avspent kurs», «MΩ», «isolasjonsmåling». Megger er dedikert verktøy — ikke multimeter i ohms-modus.",
    traps:
      "Alternativ B «Kun ohmmeter på live kurs» frister fordi ohmmeter også måler motstand — men live ohms-modus er farlig og upålitelig for isolasjon. C «termometer» og D «barometer» er åpenbare distraktorer.",
    elimination:
      "Stryk C og D — temperatur og lufttrykk har ingen relevans for elektrisk isolasjon. Mellom A og B: spør «høy testspenning på avspent kurs eller ohms live?». Live ohmmeter = farlig (B). Megger = A.",
  },
  62: {
    lookFor:
      "Spørsmålstype: multimeterets bruksområde (K14). Kandidaten bør se etter allround-instrument for U, I og R — med begrensninger for spesialmålinger. Spørsmålet tester instrumentvalg.",
    keywords:
      "«Spenning, strøm og motstand», «multimeter», «V AC», «Ω», «tang». Multimeter = grunnleggende elektriske størrelser.",
    traps:
      "Alternativ B «Kun jordingsmotstand uten riktig instrument» frister fordi jordingsmotstand er elektrisk — men krever loop-tester, ikke standard multimeter. C «fukt» og D «trykk» er ikke-elektriske målinger.",
    elimination:
      "Stryk C og D — fukt og trykk krever egne instrumenter. Mellom A og B: spør «kan standard multimeter måle jordingsmotstand alene?». Nei — krever loop-tester (B feil). U, I, R = multimeter (A).",
  },
  63: {
    lookFor:
      "Spørsmålstype: spenningsprøver og FSE arbeidssikkerhet (K14). Kandidaten bør se etter verifisering av spenningsløs tilstand før arbeid — dedikert to-polet instrument.",
    keywords:
      "«Spenningsprøver», «spenningsløs tilstand», «L-N, L-PE, N-PE», «FSE», «null volt», «avspenningskontroll».",
    traps:
      "Alternativ B «Måle isolasjon» forveksler spenningsprøver med megger — begge er måleinstrumenter men helt ulike formål. C «Skjøte kabel» og D «Male tavle» er distraktorer uten målefunksjon.",
    elimination:
      "Stryk C og D — verken kabelskjøt eller maling er spenningsprøverens funksjon. Mellom A og B: spør «fravær av spenning eller isolasjonskvalitet?». Isolasjon = megger (B). Spenningsløs = spenningsprøver (A).",
  },
  64: {
    lookFor:
      "Spørsmålstype: krav til måleinstrumenter — CAT-kategori og kalibrering (K14). Kandidaten bør se etter riktig instrument for målepunkt og gyldig kontroll, ikke farlig bruk.",
    keywords:
      "«CAT», «kalibrert/kontrollert», «egnet for målepunkt», «CAT II/III/IV», «sporbarhet», «IEC 61010».",
    traps:
      "Alternativ D «Brukes i ohms-modus på live kurs» er en dokumentert ulykkesårsak — frister kandidater som undervurderer modusfaren. B «Aldri kontrolleres» og C «Deles uten merking» bryter sporbarhetskrav.",
    elimination:
      "Stryk B, C og D — alle er direkte feil eller farlig praksis. A er eneste alternativ som kombinerer riktig CAT for stedet og kalibrering/kontroll. Dobbeltsjekk: ohms live er alltid feil.",
  },
  65: {
    lookFor:
      "Spørsmålstype: koblingsmetode for spenning versus strøm (K14). Kandidaten bør se etter parallell kobling for spenning — høy impedans, ingen kretsbrudd. Spørsmålet tester grunnleggende måleprinsipp.",
    keywords:
      "«Parallelt med kretsen», «prober over L-N», «høy impedans», «V-modus». Spenning = parallelt; strøm = serielt/tang.",
    traps:
      "Alternativ B «Serielt i kretsen» beskriver strømmåling — mange velger det fordi «noe måles serielt». C «megger på live» og D «hammer» er distraktorer som tester grunnleggende forståelse.",
    elimination:
      "Stryk C og D umiddelbart — megger live og hammer er ikke spenningsmåling. Mellom A og B: spør «parallelt eller serielt?». Strøm = serielt (B). Spenning = parallelt (A).",
  },
  66: {
    lookFor:
      "Spørsmålstype: strømtang — korrekt bruk (K14). Kandidaten bør se etter at tangen omslutter én leder for riktig magnetfelt. Spørsmålet tester induksjonsprinsippet.",
    keywords:
      "«Én leder om gangen», «strømtang», «klemme rundt fase alene», «kansellering». Hele kabel med L og N gir feil avlesning.",
    traps:
      "Alternativ B «Hele kabelen med begge ledere» virker praktisk — kandidater velger det for å slippe å skille lederne. Motstående felt kansellerer og gir ~0 A. C «Kun PE» og D «jordspyd uten leder» gir ikke arbeidsstrøm.",
    elimination:
      "Stryk C og D — PE og jordspyd bærer ikke normal arbeidsstrøm. Mellom A og B: spør «én leder eller hele kabelen?». Hele kabelen = kansellering (B). Én leder = korrekt strøm (A).",
  },
  67: {
    lookFor:
      "Spørsmålstype: sikkerhet ved feil modus på multimeter (K14). Kandidaten bør se etter konsekvenser av ohms- eller ampere-modus på live kurs — kortslutning og personskade.",
    keywords:
      "«Feil modus», «farlig feil», «kortslutning», «ohms-modus live», «bekreft modus og område», «V AC før probing».",
    traps:
      "Alternativ B «Alltid ufarlig» og D «Ikke ha betydning» frister kandidater som aldri har sett konsekvenser. C «Gi bedre resultat» er absurd — feil modus gir farlige, meningsløse avlesninger.",
    elimination:
      "Stryk B, C og D — feil modus er aldri ufarlig eller irrelevant. A er eneste alternativ som beskriver reell fare (kortslutning, instrumentskade). Regel: bekreft V AC/DC og område før probene settes på.",
  },
  68: {
    lookFor:
      "Spørsmålstype: tolkning av 0 V-avlesning (K14/FSE). Kandidaten bør se etter at 0 V kan bety spenningsløst eller åpen krets — aldri automatisk trygt. Spørsmålet tester kritisk tenkning ved avspenning.",
    keywords:
      "«0 V», «spenningsløst eller åpen krets», «kontekst», «L-N, L-PE, N-PE», «spenningsprøver», «ikke nok med én måling».",
    traps:
      "Alternativ B «Alltid trygt å berøre» er livsfarlig antakelse — 0 V på L-N kan skjule spenning på L-PE. C «Alltid kortslutning» og D «Alltid jordfeil» blander feiltilstander med avlesning.",
    elimination:
      "Stryk B umiddelbart — 0 V garanterer aldri trygg berøring uten full polkontroll. Stryk C og D — 0 V er verken alltid kortslutning eller jordfeil. A er eneste som krever kontekst og flere målinger.",
  },
  69: {
    lookFor:
      "Spørsmålstype: enhet for isolasjonsmotstand (K14). Kandidaten bør se etter MΩ (megohm) — høy motstand = god isolasjon. Spørsmålet tester enhetskunnskap, ikke bare tall.",
    keywords:
      "«MΩ (megohm)», «isolasjonsmotstand», «megger», «minimum 1 MΩ», «høy MΩ = god isolasjon». Isolasjon måles i millioner ohm.",
    traps:
      "Alternativene kW, km og Hz er kjente enheter fra elektrikerfaget — frister kandidater som gjetter uten å sjekke enhet. kW = effekt, km = lengde, Hz = frekvens — ingen er motstand.",
    elimination:
      "Stryk B (kW), C (km) og D (Hz) — alle er feil fysisk størrelse for isolasjon. A (MΩ) er eneste motstandsenhet. Regel: isolasjonsmotstand = alltid MΩ, dokumentert i protokoll.",
  },
  70: {
    lookFor:
      "Spørsmålstype: prosedyre for isolasjonsmåling (K14). Kandidaten bør se etter avspent kurs og frakoblet sensitiv elektronikk — aldri live. Spørsmålet tester sikker måleprosedyre.",
    keywords:
      "«Avspent kurs», «uten tilkoblet elektronikk», «500 V DC testspenning», «slå av vern», «LED-driver frakobles». Megger krever full avspenning.",
    traps:
      "Alternativ B «Live anlegg med alt tilkoblet» frister fordi kandidater tror man måler «som det er i drift». D «Kun med spenning på» og C «under regn» er direkte farlige distraktorer.",
    elimination:
      "Stryk B, C og D — live megger er farlig og ødelegger elektronikk. A er eneste alternativ som krever avspenning og frakobling av sensitivt utstyr. Regel: avspenn → koble fra elektronikk → mål → dokumenter.",
  },
  71: {
    lookFor:
      "Spørsmålstype: tolkning av lav isolasjonsmotstand (K15). Kandidaten bør se etter at lav MΩ indikerer isolasjonssvikt — ikke «perfekt» anlegg. Spørsmålet tester retning på skalaen: høy = bra, lav = dårlig.",
    keywords:
      "«Lav isolasjonsmotstand», «mulig feil i isolasjon», «under 1 MΩ», «jordfeil», «feilsøk før idrift». Lav MΩ = alvorlig funn.",
    traps:
      "Alternativ B «Perfekt anlegg alltid» og C «Kun kosmetisk feil» frister kandidater som misforstår at lavt tall = dårlig. D «Ingen betydning» ignorerer brann- og sjokkrisiko ved isolasjonssvikt.",
    elimination:
      "Stryk B, C og D — lav MΩ er aldri perfekt, kosmetisk eller ubetydelig. A er eneste alternativ som krever feilsøk og utbedring. Regel: under 1 MΩ = stopp idrift til feil er funnet.",
  },
  72: {
    lookFor:
      "Spørsmålstype: dokumentasjon av isolasjonsmåling (K14/K20). Kandidaten bør se etter skriftlig protokoll som del av verifikasjon — ikke muntlig eller glemt. Spørsmålet tester internkontroll og sporbarhet.",
    keywords:
      "«Dokumenteres», «måleprotokoll», «samsvarserklæring», «MΩ-verdi», «signatur», «sporbarhet». Verifikasjon uten protokoll er ufullstendig.",
    traps:
      "Alternativene «Glemmes», «Aldri noteres» og «Kun sies muntlig uten logg» frister kandidater som ser dokumentasjon som byråkrati — men NEK 400 og internkontroll krever skriftlig sporbarhet.",
    elimination:
      "Stryk B, C og D — alle bryter dokumentasjonskrav. A er eneste alternativ som krever skriftlig protokoll med kurs, dato, verdi og signatur. Regel: måling uten dokumentasjon = ikke verifisert.",
  },
  73: {
    lookFor:
      "Spørsmålstype: formål med jordingsmåling/loop impedance (K14). Kandidaten bør se etter at feilstrøm har lav impedansvei tilbake slik at vern utløser raskt — ikke spenning eller effekt.",
    keywords:
      "«Feilstrøm har vei til jord», «vern utløser», «loop impedance», «TN-system», «lav impedans». Jordingsmåling = feilbeskyttelse, ikke driftsparametre.",
    traps:
      "Alternativ B «Kun spenning på fase» høres relevant ut fordi ordet «jord» og «spenning» forekommer sammen — men jordingsmåling handler om impedans og vernutløsning. C «effektforbruk» og D «belysningsnivå (lux)» er helt urelaterte.",
    elimination:
      "Stryk C og D — effekt og lux tilhører andre fagområder. Mellom A og B: spør «vernutløsning ved jordfeil eller nettspenning?». Spenning på fase = multimeter (B). Feilstrømvei for vern = A.",
  },
  74: {
    lookFor:
      "Spørsmålstype: PE-lederens funksjon (K05). Kandidaten bør se etter beskyttelsesjord — grønngul, bærer kun feilstrøm, ikke arbeidsstrøm. Spørsmålet tester skille PE versus N og L.",
    keywords:
      "«Beskyttelsesjord», «PE», «protective earth», «grønngul», «feilstrøm», «ikke arbeidsstrøm». PE ≠ N (blå) ≠ L (brun/sort/grå).",
    traps:
      "Alternativ C «Nøytralleder som bærer arbeidstrøm» forveksler PE med N — begge er «tilbakegående» ledere. B «Faseleder» og D «Signalleder» er distraktorer som tester lederidentifikasjon.",
    elimination:
      "Stryk B — faseleder (L) er arbeidsleder inn, ikke jord. Sammenlign A og C: spør «planlagt returstrøm (N) eller feilstrøm (PE)?». Arbeidstrøm = N (C). Beskyttelsesjord = PE (A).",
  },
  75: {
    lookFor:
      "Spørsmålstype: jordingsmåling som del av verifikasjon (K14/K15). Kandidaten bør se etter instrumentell feltmåling ved ferdigstillelse og feilsøking — ikke bare visuell kontroll eller prosjektering.",
    keywords:
      "«Verifikasjon ved ferdigstillelse/feilsøking», «instrumentell måling», «loop impedance», «K14/K15», «feltmåling». Visuell kontroll alene er ikke nok.",
    traps:
      "Alternativ B «Kun visuell kontroll av kabel farge» og C «Kun prosjekteringsfase uten feltmåling» frister fordi de høres fornuftige ut — men faktisk jordingskvalitet kan bare bekreftes med måling i felt.",
    elimination:
      "Stryk B og C — fargekontroll og teoretisk prosjektering erstatter ikke loop-måling. Stryk D — intern revisjon uten teknisk måling er administrativ, ikke verifikasjon. A er eneste alternativ med obligatorisk feltmåling.",
  },
};
