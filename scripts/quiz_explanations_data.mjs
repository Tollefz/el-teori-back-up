/** Sprint C — pedagogical explanations for all 100 Phase 1 quiz questions */

export const EXPL = {
  1: {
    why: "Spenning (U) er potensialforskjellen som driver strøm. SI-enheten er **volt (V)**. På teoriprøven blandes ofte enheter — volt er spenning, ikke strøm, motstand eller effekt.",
    wrong: {
      B: "**Ampere (A)** måler strøm (I) — hvor mye ladning som flyter per sekund. Eksempel: B16-sikring = 16 A, ikke volt.",
      C: "**Ohm (Ω)** måler motstand (R). Motstand begrenser strøm ved gitt spenning (Ohms lov).",
      D: "**Watt (W)** måler effekt (P) — energi per sekund (P = U × I).",
    },
    rule: "**V**olt = spenning. Rekkefølge: U (V) → I (A) → P (W), via R (Ω).",
  },
  2: {
    why: "Norge har **230 V AC** fase–nøytral (L–N) i boliger. 400 V er fase–fase (L–L) til f.eks. komfyr — ikke standard stikkontakt.",
    wrong: {
      B: "**400 V** er spenning mellom to faser (L1–L2), ikke fase–nøytral. Vanlig stikk har 230 V.",
      C: "**110 V** brukes i USA/Japan — ikke norsk standard.",
      D: "**24 V** er typisk styrespenning eller SELV — ikke hovedspenning fra nettet.",
    },
    rule: "Norsk bolig: **230 V** L–N, **400 V** L–L. Spør «mellom hvilke ledere?»",
  },
  3: {
    why: "Strøm (I) er ladningstransport per tid og måles i **ampere (A)**. Sikringer og strømtang angis i ampere.",
    wrong: {
      B: "**Spenning** måles i volt — potensialforskjell, ikke ladning per sekund.",
      C: "**Motstand** måles i ohm — hvor vanskelig strøm flyter.",
      D: "**Effekt** (watt) er U × I — avledet størrelse, ikke grunnenheten for strøm.",
    },
    rule: "**A**mpere = strøm. «Hvor mye som flyter» → ampere.",
  },
  4: {
    why: "Norsk fordelingsnett leverer **vekselstrøm (AC)** 50 Hz. Transformatorer og distribusjon forutsetter AC.",
    wrong: {
      B: "**Likestrøm (DC)** finnes i batterier og etter likeretting — ikke i hovednettet til bolig.",
      C: "**Pulsstrøm** er ikke standard nettform.",
      D: "Nettet leverer definitivt strøm — alternativet er feil.",
    },
    rule: "Norsk nett = **AC 50 Hz**. DC = batteri/lader.",
  },
  5: {
    why: "Ohms lov: **U = I × R**. Grunnlaget for alle strømberegninger — finn U, I eller R når to andre er kjent.",
    wrong: {
      B: "**P = U × I** er effektformelen, ikke Ohms lov.",
      C: "**R = P × I** er dimensjonsfeil.",
      D: "**I = P × R** er feil — riktig: I = U/R eller I = P/U.",
    },
    rule: "Ohm: **U = I × R**. Avled: I = U/R, R = U/I.",
  },
  6: {
    why: "I = U/R = 230/23 = **10 A**. Typisk eksamensregning med varmelast og nettspenning.",
    wrong: {
      B: "5 A = regnefeil (feil divisor eller enhet).",
      C: "23 A = vanlig feil: tar R-verdien som strøm uten å regne.",
      D: "230 A krever R ≈ 1 Ω — nesten kortslutning.",
    },
    rule: "Strøm = **U ÷ R**. V/Ω = A.",
  },
  7: {
    why: "Fra I = U/R: lavere R og samme U gir **høyere strøm**. Forklarer inrush og kortslutningsstrøm.",
    wrong: {
      B: "Strømmen reduseres bare hvis R **øker** (eller U synker).",
      C: "Strømmen endres når R endres.",
      D: "Null strøm bare ved åpen krets (R → ∞).",
    },
    rule: "Lavere R + samme U = **høyere I**.",
  },
  8: {
    why: "Kortslutning = **svært lav impedans** (nær 0 Ω) → I = U/R blir ekstremt høy. Vern må bryte raskt (magnetisk utløsning).",
    wrong: {
      B: "Høy R og lav I = normal last — motsatt av kortslutning.",
      C: "Kortslutning gir maksimal strøm, ikke null.",
      D: "«Konstant effekt» er ikke definisjonen av kortslutning.",
    },
    rule: "Kortslutning = **nær 0 Ω → farlig høy strøm**.",
  },
  9: {
    why: "Resistiv belastning: **P = U × I**. Gjelder varmeovn, glødepære (cos φ ≈ 1).",
    wrong: {
      B: "P = U/I er dimensjonsfeil.",
      C: "P = R × I er feil — bruk P = I²R eller P = U²/R.",
      D: "P = U² × R er feil — riktig: **P = U²/R** (R i nevner).",
    },
    rule: "Effekt: **P = U × I**. Også P = I²R og P = U²/R.",
  },
  10: {
    why: "E = P × t. 2000 W = 2 kW. **2 kW × 2 h = 4 kWh** — det strømregningen bruker.",
    wrong: {
      B: "2 kWh = 2 kW × 1 time — feil tid.",
      C: "4000 kWh = regnefeil.",
      D: "1 kWh = halvparten av effekt eller tid.",
    },
    rule: "**kWh = kW × timer**.",
  },
  11: {
    why: "**Effekt** (øyeblikks omsetning) = **watt (W)**. **Energi** (over tid) = Wh/kWh.",
    wrong: {
      B: "**Wh** er energi, ikke effekt.",
      C: "Joule/s = watt; «joule per time» er ikke standard effektenhet.",
      D: "VAh brukes med reaktiv komponent — grunnenheten for effekt er watt.",
    },
    rule: "**W** = effekt nå. **Wh/kWh** = energi over tid.",
  },
  12: {
    why: "P = U × I = 230 × 10 = **2300 W** — typisk 10 A-kurslast.",
    wrong: {
      B: "23 W = desimalfeil (100× for lite).",
      C: "230 W ≈ 1 A, ikke 10 A.",
      D: "0,043 W er absurd.",
    },
    rule: "**230 × 10 = 2300 W**.",
  },
  13: {
    why: "I **seriekobling** er det bare én strømvei — **samme strøm** gjennom alle elementer (Kirchhoffs 1. lov).",
    wrong: {
      B: "«Delt likt» gjelder spenning i serie (uten like R) eller strøm i **parallell** — ikke strøm i serie.",
      C: "Strøm er null bare ved åpen krets.",
      D: "Strøm avhenger av både U og R, ikke «spenning alene».",
    },
    rule: "Serie: **samme I** overalt. Parallell: **samme U** over grener.",
  },
  14: {
    why: "I **parallellkobling** er alle grener koblet over samme to punkter — **lik spenning** over hver gren.",
    wrong: {
      B: "Spenning deles i **serie**, ikke parallell.",
      C: "0 V bare hvis kretsen er avbrutt.",
      D: "Spenninger **summeres** i serie, ikke parallell.",
    },
    rule: "Parallell = **samme U**. Serie = **samme I**.",
  },
  15: {
    why: "Boligkurser er **parallelle** — hver får 230 V L–N uavhengig. Én kurs kan slås ut uten at alle mister spenning.",
    wrong: {
      B: "Seriekobling av kurser ville gi spenningsdeling og felles strømgrense — uaktuelt.",
      C: "«Blandet serie kun» finnes ikke som standard boligpraksis.",
      D: "Serie alene ville slå ut hele kjeden ved én feil.",
    },
    rule: "Bolig = **kurser i parallell** fra tavle.",
  },
  16: {
    why: "Serie: **R_total = R1 + R2 + …** — motstandene summeres.",
    wrong: {
      B: "Motstand **synker** i parallell, ikke serie.",
      C: "R = 0 bare ved ideell kortslutning uten last.",
      D: "R_total avhenger av antall og verdi.",
    },
    rule: "Serie: **R adderes**. Parallell: **1/R_total = 1/R1 + 1/R2**.",
  },
  17: {
    why: "**Enlinjeskjema** viser oversikt over kretser, vern og komponenter — elektrisk sammenheng, ikke fysisk plassering.",
    wrong: {
      B: "Fysisk plassering = **installasjonstegning** / plantegning.",
      C: "Jordingsmotstand dokumenteres i målerapport, ikke enlinjeskjema alene.",
      D: "Priser hører til anbud, ikke kretsskjema.",
    },
    rule: "Enlinje = **hva er koblet til hva** (elektrisk).",
  },
  18: {
    why: "Normal strømvei: **fase (L) → last → nøytral (N)**. PE er beskyttelse, ikke arbeidsstrøm.",
    wrong: {
      B: "N til PE uten last er feil kobling — PE skal ikke bære arbeidsstrøm.",
      C: "PE til L direkte = kortslutning/jordfeil.",
      D: "«Jord til jord» er ikke definert strømvei.",
    },
    rule: "Arbeidsstrøm: **L → last → N**. PE = beskyttelse.",
  },
  19: {
    why: "Bryter skal bryte **fase (L)** slik at lasten er spenningsløs ved av. Bryter i N alene er livsfarlig (L kan fortsatt være spenningssatt).",
    wrong: {
      B: "Bryter kun i **nøytral** etterlater fase spenningssatt — forbudt som eneste bryter.",
      C: "PE skal aldri brytes for normal av/på.",
      D: "PEN splittes til N og PE — bryter plasseres i L, ikke i PEN etter splitt som eneste sikring.",
    },
    rule: "Bryter alltid i **L** — aldri kun i N.",
  },
  20: {
    why: "Kretsskjema viser **elektrisk sammenheng** — symboler og forbindelser, ikke nødvendigvis fysisk rekkefølge i rommet.",
    wrong: {
      B: "Romplassering = plantegning.",
      C: "Kabelpris = anbudsunderlag.",
      D: "Arbeidstid = produksjonsplanlegging.",
    },
    rule: "Skjema ≠ **fysisk layout**.",
  },
  21: {
    why: "Risikovurdering **identifiserer farer og velger tiltak før arbeid** — grunnlag for trygg utførelse (K01).",
    wrong: {
      B: "Dokumentasjon **etter** ulykker er reaktivt — internkontroll krever forebygging.",
      C: "Arbeid ved spenning er unntak, ikke hovedregel.",
      D: "Vern i tavle erstatter ikke risikovurdering av arbeidsmetode.",
    },
    rule: "Risiko **før** arbeid — identifiser, vurder, tiltak.",
  },
  22: {
    why: "Risiko = **sannsynlighet × konsekvens**. Lav sannsynlighet + høy konsekvens kan fortsatt kreve tiltak.",
    wrong: {
      B: "Spenning og strøm er **fysiske størrelser**, ikke risikomodell.",
      C: "Kabel og vern er tiltak — ikke risikodefinisjon.",
      D: "Pris og tid er økonomi, ikke risikovurdering.",
    },
    rule: "Risiko = **sannsynlighet × konsekvens**.",
  },
  23: {
    why: "Elektrofarer: **elektrisk sjokk, brann, lysbue**. Disse adresseres i risikovurdering og FSE.",
    wrong: {
      B: "Ergonomi kan være HMS, men spørsmålet om **typisk elektrofare** — sjokk og brann er sentrale.",
      C: "Administrative forsinkelser er ikke sikkerhetsfare.",
      D: "Kosmetiske skader er ikke typisk hovedfare.",
    },
    rule: "Elektro: tenk **sjokk, brann, lysbue**.",
  },
  24: {
    why: "Risikovurdering skal **dokumenteres** — sporbarhet i internkontroll (K01). Muntlig uten logg holder ikke ved tilsyn.",
    wrong: {
      B: "Kun muntlig = ikke etterprøvbart — brudd på internkontroll.",
      C: "Vern erstatter ikke risikovurdering av arbeidsoppgaven.",
      D: "Rutine krever også vurdering — «vi gjør det alltid sånn» må dokumenteres.",
    },
    rule: "Risikovurdering = **skriftlig og etterprøvbar**.",
  },
  25: {
    why: "**Spenningsløst arbeid** er hovedregelen i FSE/FEL. Arbeid ved spenning krever særskilt tillatelse og rutiner.",
    wrong: {
      B: "Arbeid ved spenning er **unntak**, ikke standard.",
      C: "Verktøy alene erstatter ikke spenningsløs metode.",
      D: "HMS kreves alltid — ikke «uten HMS».",
    },
    rule: "Hovedregel: **spenningsløst**. Unntak = særskilt.",
  },
  26: {
    why: "Fem-stegs-regelen: **avspenn → sikre → verifiser spenningsløst** (spenningsprøver) før berøring. Lysbryter alene er ikke nok.",
    wrong: {
      B: "Kun lysbryter = ingen sikring mot feilkobling eller annen fase.",
      C: "«Anta død kurs» har drept montører — alltid verifiser.",
      D: "Isolasjonsmåling på live anlegg er feil rekkefølge og farlig.",
    },
    rule: "**Avspenn → sikre → mål med spenningsprøver** før berøring.",
  },
  27: {
    why: "Arbeid ved spenning er **unntak** med skriftlige rutiner, risikovurdering og dokumentert kompetanse — ikke for alle.",
    wrong: {
      B: "Ingen krav = brudd på FSE.",
      C: "Isolerte verktøy alene gir ikke generell tillatelse.",
      D: "Normal praksis uten risikovurdering er forbudt.",
    },
    rule: "Ved spenning = **unntak + rutine + kompetanse**.",
  },
  28: {
    why: "Stuebryter garanterer ikke **spenningsløst anlegg** — feil kobling, feil kurs eller flere kilder kan gi spenning likevel.",
    wrong: {
      B: "Lyset av betyr ikke nødvendigvis at **alle** ledere er spenningsløse.",
      C: "Mørkt rom ≠ sikker kurs.",
      D: "Estetikk er irrelevant for sikkerhet.",
    },
    rule: "**Bryter av ≠ verifisert spenningsløs** — mål alltid.",
  },
  29: {
    why: "Internkontroll = **systematisk kartlegge farer og ha rutiner** — proaktivt HMS-arbeid (K01).",
    wrong: {
      B: "Kun etter ulykker = reaktivt, ikke internkontroll.",
      C: "HMS er **bedriftens ansvar**, ikke bare montørens.",
      D: "Leverandørmanualer supplerer — erstatter ikke egne rutiner.",
    },
    rule: "Internkontroll = **systematisk + rutiner + dokumentasjon**.",
  },
  30: {
    why: "**FEL sier hva** som skal oppfylles; **internkontroll sier hvordan** bedriften gjør det i praksis.",
    wrong: {
      B: "Pris er ikke forskjellsrollen.",
      C: "Verktøyfarge er irrelevant.",
      D: "Internkontroll sier definitivt noe — implementering av krav.",
    },
    rule: "**FEL = krav**. **Internkontroll = hvordan**.",
  },
  31: {
    why: "**HMS = Helse, Miljø og Sikkerhet** — overordnet begrep i arbeidslivet.",
    wrong: {
      B: "«Høy spenning og motstand» er fabrikkert forkortelse.",
      C: "«Hurtig montasje standard» finnes ikke.",
      D: "«Hovedsikring og måler» er feil.",
    },
    rule: "**H**else **M**iljø **S**ikkerhet.",
  },
  32: {
    why: "Dokumentasjon **viser at rutiner er fulgt** — viktig ved tilsyn, reklamasjon og læring (K01/K20).",
    wrong: {
      B: "Dokumentasjon **supplerer** opplæring — erstatter den ikke.",
      C: "FEL-krav forblir — dokumentasjon viser etterlevelse.",
      D: "Mer enn salg — juridisk og kvalitetssikring.",
    },
    rule: "Dokumenter = **bevis på etterlevelse**.",
  },
  33: {
    why: "**PPE = Personlig verneutstyr** (hansker, hjelm, vernesko, briller).",
    wrong: {
      B: "«Potensiell parallell effekt» er fabrikkert.",
      C: "«Primær parallell enhet» finnes ikke.",
      D: "«Permanent pen jording» er feil.",
    },
    rule: "**P**ersonlig **P**rotective **E**quipment = verneutstyr.",
  },
  34: {
    why: "Vanlige hansker beskytter mot **kutt og mekanisk skade** — **ikke** mot elektrisk sjokk ved spenning. PPE erstatter ikke spenningsløst arbeid.",
    wrong: {
      B: "Ingen vanlige hansker beskytter mot **høyspenning** generelt.",
      C: "PPE beskytter mot **noe** — ikke «alt».",
      D: "Hansker har klart vernformål — kutt.",
    },
    rule: "Hansker ≠ **elektrisk isolasjon** ved spenning.",
  },
  35: {
    why: "Før bruk: **inspiser tilstand, merking, gyldighet** (sertifikat, hull, elde). Defekt PPE kan gi falsk trygghet.",
    wrong: {
      B: "«Ser rent ut» = utilstrekkelig — sjekk isolasjon og dato.",
      C: "Deling uten kontroll = ukjent slitasje.",
      D: "Lagring med skarpe verktøy kan skade isolasjon.",
    },
    rule: "**Inspiser PPE hver gang** før bruk.",
  },
  36: {
    why: "**Vernesko er grunnleggende PPE** på byggeplass — beskyttelse mot fallende gjenstander og punktering (K04).",
    wrong: {
      B: "Korte oppdrag fritar ikke — HMS gjelder alltid på anlegg.",
      C: "Vernesko gjelder **all** byggeplass, ikke bare høyspenning.",
      D: "Joggesko oppfyller ikke krav til vernesko (tåhette, såle).",
    },
    rule: "Byggeplass = **vernesko minimum**.",
  },
  37: {
    why: "Første tiltak: **slå av strøm / skille offeret fra spenning** uten selv å bli offer (avstand, isolert gjenstand, hovedbryter).",
    wrong: {
      B: "Vann «lader ikke ut» — farlig og feil.",
      C: "Berøre offer som kan være spenningssatt = du blir offer #2.",
      D: "Flytte uten å sikre strøm = fortsatt fare.",
    },
    rule: "**Strøm av først** — beskytt deg selv.",
  },
  38: {
    why: "Akutt medisinsk nød = **113** (Norge). 110 = politi, 1881 = katalog.",
    wrong: {
      B: "**110** = politi.",
      C: "**1881** = opplysningen/katalog.",
      D: "Alltid ring nødnummer ved alvorlig strømgjennomgang.",
    },
    rule: "Medisinsk nød = **113**.",
  },
  39: {
    why: "Strømgjennomgang krever **alltid vurdering av helsepersonell** — indre skader (arytmi, forbrenning) kan komme timer senere.",
    wrong: {
      B: "Lege/vurdering kan være livsnødvendig.",
      C: "«Kan gå» ≠ frisk — klassisk feil.",
      D: "Ignorere = livsfarlig.",
    },
    rule: "Strømgjennomgang → **alltid lege/113**.",
  },
  40: {
    why: "**HLR** når personen **ikke puster normalt** — ikke ved smerte i finger eller tretthet alene.",
    wrong: {
      B: "Finger smerte = førstehjelp, ikke nødvendigvis HLR.",
      C: "Trøtthet alene = ikke HLR-indikasjon.",
      D: "HLR uten nød (normal pust) er feil.",
    },
    rule: "HLR når: **ingen normal pust**.",
  },
  41: {
    why: "**FEL** (Forskrift om elektriske lavspenningsanlegg) gjelder **elektriske lavspenningsanlegg** — bolig, næring, installasjoner opp til definert grense (typisk 1000 V AC).",
    wrong: {
      B: "Høyspenning over 22 kV har **egne** forskrifter — ikke FEL alene.",
      C: "Tele/datanett uten strømforsyning er utenfor FELs kjerne.",
      D: "Mobile batterianlegg kan omfattes når de er del av lavspenningsanlegg — FEL er ikke «kun» dette unntaket.",
    },
    rule: "FEL = **elektriske lavspenningsanlegg**.",
  },
  42: {
    why: "Faglig arbeid skal utføres av **registrert elvirksomhet** med ansvarlig søker og riktig kompetanse (K01/K02).",
    wrong: {
      B: "«Enhver uten krav» = ukyndig arbeid — forbudt for de fleste installasjoner.",
      C: "Bruker kan gjøre **begrenset** egeninnsats — ikke alt faglig arbeid.",
      D: "Nettselskap eier nett, ikke all installasjon i bygget.",
    },
    rule: "Faglig installasjon = **registrert elvirksomhet**.",
  },
  43: {
    why: "**Samsvarserklæring** dokumenterer at anlegget **oppfyller krav** ved ferdigstillelse/endring — juridisk og praktisk bevis.",
    wrong: {
      B: "Gratis = irrelevant.",
      C: "Alder dokumenteres ikke som «samsvar» alene.",
      D: "Vedlikehold kreves uansett — samsvar gjelder oppfyllelse ved utlevering.",
    },
    rule: "Samsvarserklæring = **anlegget oppfyller krav**.",
  },
  44: {
    why: "**NEK 400** er normen som viser **hvordan FEL oppfylles praktisk** — dimensjonering, vern, jording. FEL = lovkrav, NEK 400 = metode.",
    wrong: {
      B: "NEK 400 erstatter **ikke** arbeidsmiljøloven.",
      C: "NEK 400 er **normativ** referanse — ikke «valgfri brochure».",
      D: "NEK 400 gjelder **lavspenning generelt**, ikke kun industri.",
    },
    rule: "**FEL = krav**. **NEK 400 = hvordan**.",
  },
  45: {
    why: "**Grunnleggende beskyttelse** = isolasjon, kapsling, avstand — hindrer **direkte** berøring av spenningssatte deler.",
    wrong: {
      B: "Maling alene er ikke godkjent beskyttelse.",
      C: "Merking er **informasjon**, ikke fysisk beskyttelse.",
      D: "Ingen tiltak = brudd på FEL.",
    },
    rule: "Grunnleggende = **isolasjon + kapsling**. Feil = **utkobling** (RCD, automat).",
  },
  46: {
    why: "I **TN-anlegg** er **automatisk utkobling ved jordfeil** (RCD/automat + PE) sentral **feilbeskyttelse** — rask nok til å begrense sjokk.",
    wrong: {
      B: "Advarselsmerking alene = grunnleggende/info — ikke feilbeskyttelse.",
      C: "230 V i alle soner er **feil** (våtrom sone 0).",
      D: "Tykk kabel uten vern løser ikke feilbeskyttelse.",
    },
    rule: "TN feilbeskyttelse = **automatisk utkobling** + PE.",
  },
  47: {
    why: "**SELV** = Safety Extra Low Voltage — **sikker ekstra lav spenning** (typisk ≤ 50 V AC generelt, strengere i våtrom).",
    wrong: {
      B: "230 V er **ikke** SELV.",
      C: "PEN er jord/nøytral-kombinasjon — ikke SELV.",
      D: "SELV brukes også utenfor motor (våtrom, leker).",
    },
    rule: "SELV = **ekstra lav spenning** med sikker isolasjon.",
  },
  48: {
    why: "**Dobbelt/forsterket isolasjon** er godkjent **beskyttelsestiltak** (klasse II-utstyr) — to isolasjonslag uten PE.",
    wrong: {
      B: "Dekor = irrelevant.",
      C: "Regler finnes også for lavspenning (klasse II).",
      D: "Ikke forbudt — utbredt i ladekabler og verktøy.",
    },
    rule: "Klasse II = **dobbelt isolasjon**, ingen PE.",
  },
  49: {
    why: "**Overstrømsvern** beskytter mot **overlast** (for høy strøm over tid) og **kortslutning** (svært høy momentanstrøm).",
    wrong: {
      B: "Overspenning (lyn) = **overspenningsvern (OV)**, ikke overstrømsvern.",
      C: "Jordfeil uten overstrøm = **RCD**, ikke automat alene.",
      D: "Spenningsfall dimensjonerer kabel — vern utløser på **strøm**.",
    },
    rule: "Overstrøm = **overlast + kortslutning**.",
  },
  50: {
    why: "**B16** = kurve **B**, **16 A** nominell strøm (In). B-kurve for bolig/generell bruk.",
    wrong: {
      B: "16 kW er effekt, ikke merking.",
      C: "16 V er spenning.",
      D: "16 mm² er kabel — ikke automatmerking.",
    },
    rule: "**B16** = kurve B + **16 A In**.",
  },
  51: {
    why: "Kortslutning gir **svært høy strøm** på kort tid — magnetisk utløsning i automat må slå til.",
    wrong: {
      B: "Kortslutning = maks strøm, ikke null.",
      C: "Overlast = lavere strøm over **lang** tid — annen utløsningsmekanisme.",
      D: "Kortslutning har både spenning og høy strøm.",
    },
    rule: "Kortslutning = **høy I, kort tid** → magnetisk utløsning.",
  },
  52: {
    why: "Vern dimensjoneres mot **kabel (Iz)** og **belastning (Ib)** — koordinert valg (K05).",
    wrong: {
      B: "Farge = irrelevant.",
      C: "Verktøymerke = irrelevant.",
      D: "Romstørrelse påvirker ikke In direkte.",
    },
    rule: "**In, Ib, Iz** — koordiner vern, last og kabel.",
  },
  53: {
    why: "**RCD/HI** sammenligner inn- og utgående strøm — utløser ved **differansestrøm (lekkasje)** til jord.",
    wrong: {
      B: "Total strøm uten differanse = vanlig strømtransformator, ikke jordfeilvern.",
      C: "Temperatur = termisk overvåking, annet prinsipp.",
      D: "Luftfuktighet måles ikke av RCD.",
    },
    rule: "RCD = **differansestrøm** (lekkasje).",
  },
  54: {
    why: "**30 mA** RCD er standard **personbeskyttelse** i bolig — utløser før farlig sjokkvarighet.",
    wrong: {
      B: "300 A er strøm, ikke lekkasje.",
      C: "30 A er overstrøm — ikke RCD-terskel.",
      D: "3000 mA (3 A) er brannvern/aggregat — ikke person.",
    },
    rule: "Personvern = **30 mA**. Brann/aggregat = **300 mA**.",
  },
  55: {
    why: "**Jordfeil** = strøm **lekkasjer til jord** via feil (isolasjonssvikt, kropp, vann).",
    wrong: {
      B: "Planlagt strøm i N er **normal drift**, ikke jordfeil.",
      C: "Jordfeil gir nettopp **unormal** strøm til jord.",
      D: "Jordfeil kan være AC eller DC avhengig av anlegg.",
    },
    rule: "Jordfeil = **uønsket strøm til jord**.",
  },
  56: {
    why: "RCD **testknapp** skal brukes **regelmessig** (typisk månedlig av bruker) — simulerer differansestrøm.",
    wrong: {
      B: "Aldri teste = dårlig vedlikehold.",
      C: "Kun ved installasjon = utilstrekkelig.",
      D: "Test ved defekt er for sent — forebyggende test.",
    },
    rule: "Test RCD **månedlig** med testknapp.",
  },
  57: {
    why: "**IP-grad** (Ingress Protection) angir beskyttelse mot **faste partikler** (1. siffer) og **vann** (2. siffer).",
    wrong: {
      B: "Pris = irrelevant.",
      C: "Spenning = isolasjonsklasse, ikke IP.",
      D: "Strøm = ikke IP.",
    },
    rule: "**IP** = støv/partikler + vann.",
  },
  58: {
    why: "**Sone 0** (badekar/dusj) — **230 V forbudt**. Kun **SELV ≤ 12 V AC** (NEK 400 våtrom).",
    wrong: {
      B: "Stikk uten krav = farlig i sone 0.",
      C: "Strenge regler gjelder — ikke «ingen regler».",
      D: "Høyspenning er aldri tillatt i våtrom.",
    },
    rule: "Sone 0 = **ingen 230 V** — max **12 V AC SELV**.",
  },
  59: {
    why: "**IP44**: 4 = verktøy/staver >1 mm; 4 = **sprut fra alle retninger** — typisk utendørs stikk.",
    wrong: {
      B: "Nedsenking = **IPX7/IP67**.",
      C: "Kun støv uten vann = IP4X eller lavere vannsiffer.",
      D: "ATEX = eksplosive atmosfærer — annet regelverk.",
    },
    rule: "IP44 = **sprutbeskyttet** — 2. siffer 4 = sprut.",
  },
  60: {
    why: "Utendørs utstyr trenger **høyere IP** enn tørt innendørs — regn, snø, støv.",
    wrong: {
      B: "Lavere IP utendørs = vanninntrengning.",
      C: "IP00 = ingen beskyttelse — uegnet utendørs.",
      D: "Kapsling kreves — «ingen» er feil.",
    },
    rule: "Utendørs = **høyere IP** enn tørt rom.",
  },
  61: {
    why: "**Isolasjonstester (megger)** bruker høy DC-testspenning (250/500/1000 V) på **avspent** kurs — måler MΩ.",
    wrong: {
      B: "Ohmmeter på live = **farlig** og feil.",
      C: "Termometer = temperatur.",
      D: "Barometer = trykk.",
    },
    rule: "Isolasjon = **megger på avspent kurs**.",
  },
  62: {
    why: "**Multimeter** måler spenning, strøm og motstand — allround, velg riktig modus og CAT.",
    wrong: {
      B: "Jordingsmotstand krever **dedikert metode/instrument** — ikke vanlig multimeter alene.",
      C: "Fukt = fuktmåler.",
      D: "Trykk = manometer.",
    },
    rule: "Multimeter = **U, I, R** — sjekk modus.",
  },
  63: {
    why: "**Spenningsprøver** verifiserer **spenningsløs tilstand** — dedikert, to-polet, etter avspenning.",
    wrong: {
      B: "Isolasjon = megger.",
      C: "Skjøte kabel = montasje.",
      D: "Male tavle = vedlikehold.",
    },
    rule: "Spenningsløs? → **spenningsprøver**.",
  },
  64: {
    why: "Instrumenter skal ha riktig **CAT-kategori** for målepunkt og være **kalibrert/kontrollert**.",
    wrong: {
      B: "Aldri kontrollere = brudd på målerutine.",
      C: "Deling uten merking = sporbarhetsproblem.",
      D: "Ohms-modus på live = **farlig**.",
    },
    rule: "**CAT + kalibrering** — aldri ohms på live.",
  },
  65: {
    why: "Spenning måles **parallelt** med lasten (samme punkter) — høy impedans, belaster ikke kretsen.",
    wrong: {
      B: "Serielt = **strømmåling** (eller kortslutning ved spenning).",
      C: "Megger på live = feil.",
      D: "Hammer = irrelevant.",
    },
    rule: "**Spenning parallelt**, **strøm serie/tang**.",
  },
  66: {
    why: "Strømtang klemmer **én leder** — begge lederne gir motstrøm og feil avlesning (~0 A).",
    wrong: {
      B: "Hele kabelen = felles magnetfelt kanselleres.",
      C: "Kun PE gir ikke laststrøm.",
      D: "Jordspyd uten leder = feil metode.",
    },
    rule: "Tang = **én leder om gangen**.",
  },
  67: {
    why: "Feil modus (f.eks. ampere på spenning) kan **kortslutte** gjennom meter og gi **farlig feil**.",
    wrong: {
      B: "Alltid ufarlig = falsk — alvorlige ulykker dokumentert.",
      C: "Feil modus gir ikke bedre resultat.",
      D: "Modus har **alltid** betydning.",
    },
    rule: "**Bekreft modus og område** før måling.",
  },
  68: {
    why: "**0 V** kan bety spenningsløst **eller** åpen krets/feil målepunkt — må tolkes med kontekst og flere målinger.",
    wrong: {
      B: "0 V ≠ automatisk trygt — verifiser med prosedyre.",
      C: "0 V er ikke kortslutning (da ville strøm flyte).",
      D: "0 V er ikke jordfeil-indikator alene.",
    },
    rule: "**0 V = tolke kontekst** — ikke anta trygt.",
  },
  69: {
    why: "Isolasjonsmotstand oppgis i **MΩ (megohm)** — høy verdi = god isolasjon.",
    wrong: {
      B: "kW = effekt.",
      C: "km = lengde.",
      D: "Hz = frekvens.",
    },
    rule: "Isolasjon = **MΩ** (høy = god).",
  },
  70: {
    why: "Isolasjonsmåling på **avspent kurs** — koble fra elektronikk som kan skades av testspenning.",
    wrong: {
      B: "Live med alt tilkoblet = **farlig** og kan ødelegge utstyr.",
      C: "Regn = dårlig arbeidsforhold, ikke krav.",
      D: "Med spenning på = feil metode.",
    },
    rule: "Megger = **avspent + frakoblet elektronikk**.",
  },
  71: {
    why: "Lav MΩ = **sviktende isolasjon** → risiko for jordfeil, varmgang, brann — feilsøk før idrift.",
    wrong: {
      B: "Lav isolasjon er **aldrig** «perfekt anlegg».",
      C: "Ikke kosmetisk — **sikkerhetsfare**.",
      D: "Har stor betydning — kan utløse RCD/brann.",
    },
    rule: "Lav MΩ → **feilsøk før drift**.",
  },
  72: {
    why: "Isolasjonsresultat skal **dokumenteres** — del av verifikasjon (K14/K20) og samsvar.",
    wrong: {
      B: "Glemme = dårlig kvalitetssikring.",
      C: "Alltid noteres ved formell verifikasjon.",
      D: "Muntlig uten logg = ikke etterprøvbart.",
    },
    rule: "Måleresultat = **skriv det ned**.",
  },
  73: {
    why: "Jordingsmåling/loop verifiserer at **feilstrøm har vei til jord** slik at vern utløser tilstrekkelig raskt.",
    wrong: {
      B: "Fasespenning alene = annen måling.",
      C: "Effekt = lastberegning.",
      D: "Belysningsnivå = lux.",
    },
    rule: "God jord = **vern kan utløse ved feil**.",
  },
  74: {
    why: "**PE** = Protective Earth = **beskyttelsesjord** — fører feilstrøm, skal ikke bære arbeidsstrøm.",
    wrong: {
      B: "Faseleder = L.",
      C: "N bærer arbeidsstrøm — PE gjør ikke det.",
      D: "Signalleder = styring/kommunikasjon.",
    },
    rule: "**PE = beskyttelsesjord** — aldri arbeidsstrøm.",
  },
  75: {
    why: "Jordingsmåling er del av **verifikasjon** ved ferdigstillelse og **feilsøking** — ikke bare teori.",
    wrong: {
      B: "Kun farge = visuell kontroll, ikke erstatning.",
      C: "Feltmåling kreves — ikke kun prosjektering.",
      D: "Teknisk måling, ikke bare revisjon på papir.",
    },
    rule: "Ferdig anlegg → **mål jord/loop**.",
  },
  76: {
    why: "Dårlig jordforbindelse → **høy impedans** → for lite feilstrøm → vern utløser **ikke raskt nok** (farlig spenning på kapsling).",
    wrong: {
      B: "Lavere regning = irrelevant.",
      C: "Isolasjon forbedres ikke av dårlig jord.",
      D: "Alvorlig konsekvens — livsfare.",
    },
    rule: "Dårlig PE = **feilbeskyttelse svikter**.",
  },
  77: {
    why: "Etter avspenning: **verifiser spenningsløst med spenningsprøver** før berøring — obligatorisk steg.",
    wrong: {
      B: "Anta = livsfarlig.",
      C: "Se på bryter = utilstrekkelig.",
      D: "Kollega uten måling = ikke verifikasjon.",
    },
    rule: "**Mål — ikke anta** spenningsløs.",
  },
  78: {
    why: "Sikker rutine: **planlegg → avspenn → verifiser → mål → dokumenter**.",
    wrong: {
      B: "Kun live = unntak, ikke rutine.",
      C: "Dokument uten måling = verdiløst.",
      D: "Hoppe over verifikasjon = brudd på FSE.",
    },
    rule: "**Plan → avspenn → verifiser → mål → dokumenter**.",
  },
  79: {
    why: "Ohm-modus på live kurs = **farlig** — lav impedans i meter kan gi høy strøm/kortslutning.",
    wrong: {
      B: "Aldri anbefalt på live.",
      C: "Ikke påkrevd — forbudt.",
      D: "Kan være dødelig — ikke ufarlig.",
    },
    rule: "**Aldri ohms-modus på spenningssatt anlegg**.",
  },
  80: {
    why: "**LOTO** = Lock-Out Tag-Out — **lås og merk** strømforsyning slik at den ikke kan kobles inn under arbeid.",
    wrong: {
      B: "Low ohm test only = fabrikkert.",
      C: "Light on terminal open = fabrikkert.",
      D: "Long operation time out = fabrikkert.",
    },
    rule: "**LOTO = lås + merkelapp** på bryter.",
  },
  81: {
    why: "**Hovedbryter** kan **frakoble hele fordelingen** — sentral av/på for tavle ved arbeid eller brann.",
    wrong: {
      B: "Måle spenning = måler, ikke hovedfunksjon.",
      C: "Merke kurser = kursfortegnelse.",
      D: "Jorde anlegget = jordspyd/PE — ikke hovedbryter alene.",
    },
    rule: "Hovedbryter = **hele tavle av/på**.",
  },
  82: {
    why: "**Gruppevern (MCB)** beskytter **enkeltkurs** — ved feil slås én kurs ut, ikke nødvendigvis hele tavle.",
    wrong: {
      B: "Hele inntak = **hovedvern**.",
      C: "OV for hele bygget = overspenningsvern, ikke gruppevern.",
      D: "Jordspyd = jordelektrode, ikke kursvern.",
    },
    rule: "Gruppevern = **én kurs**.",
  },
  83: {
    why: "**Overspenningsvern (OV)** beskytter mot **transienter/overspenning** (lyn, bryteroperasjoner) — ikke overlast.",
    wrong: {
      B: "Overlast langsomt = **automat/termisk**.",
      C: "Jordfeil = **RCD**.",
      D: "Mørke = irrelevant.",
    },
    rule: "OV = **overspenning**. Automat = **overstrøm**.",
  },
  84: {
    why: "**Kursfortegnelse** skal være **tydelig og oppdatert** — NEK 400/FEL krav til merking og sikker drift.",
    wrong: {
      B: "Manglers = brudd — farlig ved feilsøking/brann.",
      C: "Kun muntlig = utilstrekkelig.",
      D: "Skjules = motsatt av krav.",
    },
    rule: "Tavle = **oppdatert kursliste**.",
  },
  85: {
    why: "Fra nett: **inntak → måler → hovedvern → kurser** — standard fordelingskjede i bolig.",
    wrong: {
      B: "Kurs før inntak = fysisk umulig.",
      C: "Inntak alltid først fra nett.",
      D: "PE til L direkte = kortslutning.",
    },
    rule: "**Nett → inntak → måler → hoved → kurser**.",
  },
  86: {
    why: "Komfyr har **egen kurs** med høyere In (typisk 16–20 A) og større kabel — 7–8 kW last.",
    wrong: {
      B: "Delt med 10 lamper = overbelastning og dårlig praksis.",
      C: "Alle kurser har vern — komfyr inkludert.",
      D: "6 A = for lite (max ~1380 W).",
    },
    rule: "Stor last (komfyr) = **egen kurs**.",
  },
  87: {
    why: "**Ib** (belastningsstrøm) brukes til å **dimensjonere vern og kabel** — fra P/U og samtidighetsfaktor.",
    wrong: {
      B: "Kabelisolasjonsfarge = standard NEK, ikke beregnet fra Ib.",
      C: "Målerplassering = installasjonsvalg.",
      D: "Antall stikk krever Ib-beregning — ikke «uten belastning».",
    },
    rule: "**Ib → velg In og kabel (Iz)**.",
  },
  88: {
    why: "**TN-C-S**: PEN (kombinert N+PE) **splittes til N og PE i fordelingstavle** — typisk norsk bolig.",
    wrong: {
      B: "Splitt i hver stikk = TN-S etter tavle, ikke der PEN kommer inn.",
      C: "Solcelle = irrelevant.",
      D: "Splitt skjer alltid i praksis ved tavle.",
    },
    rule: "TN-C-S: **PEN → N + PE i tavle**.",
  },
  89: {
    why: "**PE** gir **feilstrømvei** til jord slik vern utløser, og **utjevner potensial** på kapslinger.",
    wrong: {
      B: "PE skal **ikke** øke spenning i N.",
      C: "PE **supplerer** RCD — erstatter ikke.",
      D: "Kabeldimensjon følger Ib/Iz — PE reduserer den ikke.",
    },
    rule: "PE = **feilstrøm + utjevning**.",
  },
  90: {
    why: "**Potentialutjevning** kobler **ledende deler** (rør, kummer, armatur) for **lik potensial** — unngår farlig spenning ved feil.",
    wrong: {
      B: "Kun fase-fase = spenningsforsyning, ikke utjevning.",
      C: "N og L = arbeidskrets.",
      D: "Utjevning kobler definitivt noe.",
    },
    rule: "Utjevning = **samme potensial på alt ledende**.",
  },
  91: {
    why: "I **TN-system** returnerer feilstrøm via **PE/PEN til jordet nøytralpunkt** i transformator — lukket feilsløyfe.",
    wrong: {
      B: "Luft er ikke returvei for feilstrøm.",
      C: "Isolasjon hindrer strøm — PE er nettopp lederen.",
      D: "Batteri er ikke nettets jordretur.",
    },
    rule: "TN: feilstrøm → **PE/PEN → trafostasjon**.",
  },
  92: {
    why: "**PE skal aldri brytes** for å «fikse» jordfeil — brudd gir livsfarlig spenning på kapsling og RCD-problemer.",
    wrong: {
      B: "Fjerne PE = **forbudt** og farlig.",
      C: "PE erstatter **aldri** N.",
      D: "PE er aldri fase.",
    },
    rule: "**Aldri bryt PE** — feilsøk riktig.",
  },
  93: {
    why: "Kabeldimensjon etter **belastning (Ib)** og **forlegning** (installasjonsmetode → **Iz** fra tabell).",
    wrong: {
      B: "Farge = standard, ikke dimensjonering.",
      C: "Verktøymerke = irrelevant.",
      D: "Lengde alene uten strøm = ufullstendig.",
    },
    rule: "**Ib + forlegning → Iz → velg mm²**.",
  },
  94: {
    why: "**3G2,5** = **3 ledere**, **2,5 mm²** tverrsnitt (G = med jord/grønn-gul i eldre merking).",
    wrong: {
      B: "kW og timer = effekt og tid.",
      C: "V og A = spenning og strøm.",
      D: "3 kurs = antall kurser, ikke kabelmerking.",
    },
    rule: "**3G2,5** = 3 leder + **2,5 mm²**.",
  },
  95: {
    why: "Grunnregel: **Iz ≥ In ≥ Ib** — kabel tåler vern, vern tåler last.",
    wrong: {
      B: "Minst mulig kabel = brannfare.",
      C: "Størst vern uten kontroll = kabel kan overopphetes.",
      D: "FEL/NEK har klare regler.",
    },
    rule: "**Iz ≥ In ≥ Ib** — alltid.",
  },
  96: {
    why: "For liten kabel ved høy strøm → **overoppheting** → isolasjonssvikt → **brannfare**.",
    wrong: {
      B: "Høyere risiko, ikke lavere.",
      C: "Isolasjon **degraderes** ved varme.",
      D: "Termisk effekt er reell og alvorlig.",
    },
    rule: "Undersized kabel = **varme + brann**.",
  },
  97: {
    why: "**Selektivitet** = vern **nærmest feilen** løser ut **først** — minimal påvirkning av resten.",
    wrong: {
      B: "Hele anlegget ut = **manglende** selektivitet.",
      C: "Ingen utløsning = vern gjør ikke jobben.",
      D: "Kun hovedvern = ingen lokal beskyttelse.",
    },
    rule: "Selektiv = **lokal utkobling først**.",
  },
  98: {
    why: "Ved jordfeil på kurs bak **30 mA gruppe-RCD** skal **30 mA løse ut før 300 mA hoved-RCD** — lokal utkobling.",
    wrong: {
      B: "300 mA først = dårlig selektivitet — mange kurser mister strøm.",
      C: "Minst ett vern **skal** utløse ved jordfeil.",
      D: "Deaktivering = farlig og feil.",
    },
    rule: "**30 mA før 300 mA** ved selektivt opplegg.",
  },
  99: {
    why: "Feil vernvalg → **brann** (for stort vern), **utilsiktede utkoblinger** (for lite vern/feil kombinasjon), eller **dårlig beskyttelse**.",
    wrong: {
      B: "Lavere energiforbruk = irrelevant.",
      C: "Selektivitet kommer av **planlegging**, ikke automatisk.",
      D: "Termisk belastning **økes** ved feil vern.",
    },
    rule: "Feil vern = **brann eller dårlig drift**.",
  },
  100: {
    why: "**Hovedvern** beskytter **hele tavle/inntak** — øverst i hierarkiet før gruppevern.",
    wrong: {
      B: "Én lampe = sikring/automat på **lyskurs**.",
      C: "PE er jordleder, ikke overstrømsvern.",
      D: "Data = svakstrøm — annet vern.",
    },
    rule: "Hovedvern = **hele tavle**. Gruppe = **én kurs**.",
  },
};
