# El-Teori — Quiz-utkast Jording-modulen (Phase 2)

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Jording og potentialutjevning Quiz Production  
**Status:** `REVIEW_PASS` — klar for seed (se PEDAGOGICAL_REVIEW_JORDING.md)  
**Kilde:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) v1.0.1 · [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · NEK 400 kap. 54 · NEK 400-7-701

**Omfang:** 5 leksjoner × 8 spørsmål = **40 spørsmål**

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 8 | `jording-formaal` |
| L2 | 8 | `tn-tt-it` |
| L3 | 8 | `pen-pe-n` |
| L4 | 8 | `potentialutjevning` |
| L5 | 8 | `jordingsanlegg` |

**Modul-ID:** `jording-potentialutjevning`  
**Leksjon-ID:** `jording-potentialutjevning/{lesson_slug}`

**Statistikk:** 22 situasjonsbaserte spørsmål (55 %) · 18 konsept-/systemspørsmål · alle K05

**Norsk standard:** TN-C-S fra nett · splitt PEN i hovedfordeling · FEL § 12 ved verifikasjon

---

## L1 — Formål med jording og beskyttelsesjord

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

### Spørsmål J01 *(scenario)*

Ved verifikasjon av ny stikkontaktkurs måler montøren 0,3 Ω mellom PE-klemme i stikk og PE-skinne i tavle. Automat B16 er montert. Hva er hovedformålet med denne målingen i forhold til jordingsfunksjonen?

A) Bekrefte lav impedans i feilstrømsløyfe slik at vern kan utløse raskt ved jordfeil — ikke «måle jord» generelt  
B) Erstatte isolasjonsmåling L–PE  
C) Dokumentere at PE har samme spenning som N under normal drift  
D) Vise at jordelektroden alene har riktig motstand

**Riktig svar:** A

**Forklaring:** PE-kontinuitet og lav impedans i sløyfe (fase → feil → PE → tilbake) er grunnlaget for automatisk utkobling. Målingen verifiserer feilstrømvei — ikke isolasjon eller jordelektrode alene.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

### Spørsmål J02

Hva skiller beskyttelsesjord (PE) fra funksjonsjord i et TN-anlegg?

A) PE er del av feilbeskyttelsessystemet og skal føre feilstrøm — funksjonsjord er for drift/EMC og erstatter ikke PE  
B) PE og funksjonsjord er alltid samme leder i bolig  
C) Funksjonsjord kan brukes som PE hvis tverrsnittet er stort nok  
D) PE brukes kun i IT-system — aldri i TN

**Riktig svar:** A

**Forklaring:** PE har sikkerhetsfunksjon (feilstrøm + potentialutjevning). Funksjonsjord (f.eks. skjerm, støy) skal ikke erstatte PE. Eksamensfelle: blande «jord» uten å skille formål.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

### Spørsmål J03 *(scenario)*

Klasse I-komfyr er koblet med 5G6. Montøren finner at grønn/gul leder er koblet til N-klemme i tavle fordi «det er jordet uansett i TN». Hva er feilen?

A) PE er koblet som N — arbeidsstrøm kan gå i beskyttelsesleder; ved brudd i N kan kapsling bli spenningssatt  
B) Komfyr krever alltid IT-system  
C) 5G6 kan ikke brukes til komfyr — kun 3G2,5  
D) Feilen er ufarlig fordi TN har felles jordpunkt

**Riktig svar:** A

**Forklaring:** PE og N har samme potensial i normal drift, men **forskjellig funksjon**. PE skal kun føre feilstrøm. Feilkobling gir farlige tilstander ved N-brudd og forstyrrer feilbeskyttelse.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

### Spørsmål J04

Hvorfor er PE obligatorisk for klasse I-utstyr, men normalt unødvendig for klasse II?

A) Klasse I har bare grunnleggende isolasjon — ved feil trengs PE for feilstrømvei; klasse II har dobbelt/forsterket isolasjon uten PE-krav  
B) Klasse II har sterkere PE enn klasse I  
C) Klasse I er unntatt FEL i bolig  
D) Klasse II krever PEN i stedet for PE

**Riktig svar:** A

**Forklaring:** Beskyttelsesklasse avgjør om PE er påkrevd. Klasse II (dobbeltisolert) skal ikke kobles til PE med mindre produkt/normal krever det. Eksamensfelle: «alt trenger jord».

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

### Spørsmål J05 *(scenario)*

RCD 30 mA på vaskekjøkkenkurs utløser jevnlig. Huseieren ber montøren «fjerne jordlederen så RCD-en slutter å plage». Hva er riktig faglig respons?

A) Avvise — PE skal være intakt; finn og utbedre lekkasje/isolasjonssvikt, ikke fjern feilstrømvei  
B) Fjern PE midlertidig og dokumenter muntlig til eier  
C) Bytt RCD til 300 mA i stedet for å finne feil  
D) Koble PE til N i stikkontakten — da forsvinner utløsningen permanent

**Riktig svar:** A

**Forklaring:** RCD som utløser signaliserer feil eller lekkasje. Å fjerne PE eliminerer beskyttelse mot indirekte berøring — livsfarlig og i strid med FEL/NEK. Riktig vei: feilsøk og utbedring.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

### Spørsmål J06

Hva er riktig om PE og RCD i TN-anlegg?

A) De supplerer hverandre — PE gir feilstrømvei; RCD oppdager differanse/lekkasje — RCD erstatter ikke PE  
B) RCD gjør PE overflødig i alle kurser  
C) PE er kun nødvendig der det ikke finnes RCD  
D) RCD krever at N og PE er koblet sammen i hver stikkontakt

**Riktig svar:** A

**Forklaring:** Eksamensfelle: «RCD = slipper PE». Ved indirekte berøring trengs både lavimpedans returvei (PE) og rask utkobling (RCD/MCB). FEL § 21 krever jordfeilvern der relevant.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

### Spørsmål J07 *(scenario)*

Montøren skal montere utendørs stikk med metallkapsling. Kunden spør hvorfor grønn/gul leder må kobles til egen PE-klemme og ikke bare til metallkassen «som jordes via skruene». Hva er riktig svar?

A) PE skal være definert, kontinuerlig beskyttelsesleder tilbake til PE-skinne — tilfeldig kapslingskontakt er ikke godkjent feilstrømvei  
B) Metallkapsling trenger aldri PE utendørs  
C) PE kan kobles via vannrør i stedet  
D) Utendørs stikk er unntatt jordingskrav i TN

**Riktig svar:** A

**Forklaring:** Beskyttelsesjord skal være kontrollert leder med dokumentert kontinuitet. Kapsling jordes via **PE-leder**, ikke bare mekanisk feste. Verifiseres ved ferdigstillelse (FEL § 12).

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

### Spørsmål J08 *(scenario)*

Ved jordfeil i vaskemaskin (L til kapsling) i TN-C-S-anlegg — hvilken beskrivelse av strømveien er riktig?

A) Feilstrøm: fase → kapsling → PE i kurs → PE-skinne → PEN/inntak → jordpunkt ved transformator  
B) Feilstrøm går direkte i jordelektroden uten å passere vern  
C) Feilstrøm returnerer via avløpsrør til kommunalt vann  
D) Feilstrøm går kun via RCD-sensoren — ikke via PE

**Riktig svar:** A

**Forklaring:** I TN lukkes feilkretsen via PE/PEN til jordet nøytralpunkt. Det gir høy nok feilstrøm til vernutløsning. Jordspyd alene er ikke hovedreturvei i TN — det er nettets jordede nøytral.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jording-formaal`

---

## L2 — TN-, TT- og IT-systemer (oversikt)

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

### Spørsmål J09

Hvilket jordingsarrangement er **dominerende** i norske bolig- og småhusanlegg fra lavspenningsnett?

A) TN-C-S — PEN i inntak, splitt til N og PE i hovedfordeling  
B) TT — lokal jordelektrode som eneste returvei  
C) IT — isolert nett uten jordfeilreturvei  
D) TN-S fra nett med separate N og PE hele veien fra transformator til stikk

**Riktig svar:** A

**Forklaring:** Norsk standard: TN-C-S fra nettleverandør. PEN splittes i hovedfordeling. TN-S finnes, men typisk **etter** splitt — ikke som nettform fra gaten i bolig.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

### Spørsmål J10 *(scenario)*

Eier av eldre hytte uten innlagt strøm vil ha solcelle med lokal jordelektrode og **ingen** tilknytning til offentlig TN-nett. Jordfeil skal begrenses via RCD og lav spenning. Hvilket system er mest relevant å vurdere?

A) TT — lokal jordelektrode som feilreturvei; RCD som tilleggsvern  
B) TN-C-S — krever PEN fra nett  
C) IT — krever galvanisk adskilt fordeling uten jordelektrode  
D) TN-C — PEN hele veien til alle kurser uten splitt

**Riktig svar:** A

**Forklaring:** TT: all feilstrøm via **lokal** jordelektrode. Typisk for isolerte anlegg uten TN-inntak. IT krever isolert forsyning — annet prinsipp. Eksamensfelle: TT vs TN i Norge.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

### Spørsmål J11

Hva kjennetegner et **IT-system** på oversiktsnivå?

A) Nøytralpunkt isolert eller jordet via høy impedans — første jordfeil gir lav feilstrøm; overvåking/utbedring kreves  
B) Nøytral og PE er kombinert i PEN hele veien  
C) All feilstrøm returnerer via offentlig TN-PEN  
D) IT er standard i norske eneboliger fra nett

**Riktig svar:** A

**Forklaring:** IT brukes i spesialanlegg (sykehus, UPS-drift). Første jordfeil utløser normalt ikke vern umiddelbart. Ikke boligstandard fra nett. Eksamensfelle: forveksle IT og TN.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

### Spørsmål J12 *(scenario)*

Montøren måler høy jordingsmotstand (RA > 200 Ω) på hyttens jordelektrode i **TT-anlegg**. RCD 30 mA er montert. Hva er hovedkonsekvensen?

A) Feilstrøm ved jordfeil kan bli for lav til rask vernutløsning — RCD kan fortsatt verne person, men loop/feilstrøm må vurderes samlet  
B) Ingen konsekvens — TN og TT har samme krav til RA  
C) Hytta konverteres automatisk til TN-C-S  
D) PE kan fjernes når RA er høy

**Riktig svar:** A

**Forklaring:** I TT er jordelektrode **returvei**. Høy RA → høyere Zs → lavere feilstrøm. RCD beskytter mot lekkasje, men systemforståelse krever at montøren skiller TN (nett-returvei) fra TT (lokal electrode).

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

### Spørsmål J13

Hva er hovedforskjellen mellom TN og TT ved **indirekte berøring**?

A) TN: feilstrøm returnerer via nettets jordede nøytral (PEN/PE) · TT: via lokal jordelektrode og jord  
B) TN har ingen jordelektrode · TT har ingen PE  
C) TN krever aldri RCD · TT krever alltid IT-trafo  
D) Forskjellen er kun navn — funksjonen er identisk

**Riktig svar:** A

**Forklaring:** Kjerneprinsipp på ELE3030: **hvor** feilstrømmen returnerer. TN = nett. TT = jord lokalt. Bestemmer Zs, vernutløsning og feilsøkingsstrategi.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

### Spørsmål J14 *(scenario)*

Nytt næringsbygg får TN-S fra transformatorrom — separate N og PE fra trafo hele veien. Montør fra boligbakgrunn sier: «Det er som TN-C-S, bare to ledere extra.» Hva er riktig presisering?

A) I TN-S er N og PE **aldri** kombinert — det er ikke PEN i fordeling; regler for PEN og splittpunkt gjelder annerledes enn TN-C-S-inntak  
B) TN-S og TN-C-S er identiske etter hovedtavle  
C) TN-S krever IT-trafo i tillegg  
D) TN-S tillater N og PE sammen i underfordelinger

**Riktig svar:** A

**Forklaring:** TN-S: N og PE adskilt fra kilde. TN-C-S: PEN til splitt. Eksamensfelle: tro at «alt TN er likt» — PEN-regler og splitt gjelder spesifikt TN-C-S.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

### Spørsmål J15

Hvorfor er lav **sløyfeimpedans (Zs)** kritisk i TN-system for vernutløsning?

A) Lav Zs gir høy feilstrøm som utløser MCB/vern innen tillatt tid — høy Zs kan gi for langsom utkobling ved jordfeil  
B) Zs måler kun jordelektrodens RA — irrelevant for TN  
C) Zs gjelder bare IT-system  
D) Høy Zs er alltid ønskelig for å spare energi

**Riktig svar:** A

**Forklaring:** Zs = impedans i løkke fase → feil → PE → tilbake. U = Z × I. For rask utkobling ved 230 V må feilstrømmen bli tilstrekkelig høy. Verifiseres ved ferdigstillelse (NEK 400-6).

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

### Spørsmål J16 *(scenario)*

Elevarbeider sier: «Vi har TN fra nett, så jordelektroden i fundamentet brukes bare som pynt.» Hva er riktig i typisk TN-C-S bolig?

A) Jordspyd/fundamentjord er del av jordingsanlegg (utjevning, ekvipotential) — men **feilreturvei** ved jordfeil går primært via PEN til nett, ikke «bare» lokal electrode  
B) Jordspyd er alltid feilreturvei — PEN spiller ingen rolle  
C) TN-C-S har aldri jordelektrode  
D) Fundamentjord erstatter PE-skinne i tavle

**Riktig svar:** A

**Forklaring:** Eksamensfelle: «jordspyd = all jordning». I TN er nettets jordede nøytral hovedreturvei. Lokal electrode kobles typisk til hovedjordingsklemme for utjevning og jordingsanlegg — ikke som erstatning for PEN.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/tn-tt-it`

---

## L3 — PEN, PE og N — roller og splittpunkt

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

### Spørsmål J17

Hvor skal PEN normalt **splittes** til separate N og PE i et TN-C-S boliganlegg?

A) I hovedfordeling — splittpunkt der PEN deles; deretter skal N og PE være separate  
B) I hver stikkontakt for enkelthets skyld  
C) PEN skal aldri splittes — fortsett som PEN til alle kurser  
D) Kun i nettstation — ikke i bygget

**Riktig svar:** A

**Forklaring:** TN-C-S: PEN fra inntak → **splitt i hovedfordeling** → N til N-skinne, PE til PE-skinne. Etter splitt: **aldri** koble N og PE sammen igjen. Kjernestoff ELE3030.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

### Spørsmål J18 *(scenario)*

Montøren finner 4-leder inntak (L, L, L, PEN) i gammel tavle. Han fortsetter PEN som grønn/gul leder til alle kurser «fordi det er PE-farge». Hva er feilen?

A) PEN etter splittpunkt skal være **separate** N og PE — PEN videreført som enkeltleder til kurser bryter TN-C-S-prinsippet  
B) PEN skal alltid byttes til rød leder etter tavle  
C) PEN kan brukes som PE i kurser hvis merket «PE»  
D) Feilen er ufarlig i bolig under 50 m²

**Riktig svar:** A

**Forklaring:** Etter splitt: N og PE adskilt. PEN i kurs er feil (unntatt spesielle tilfeller før splitt). Eksamensfelle: grønn/gul farge = PE, men **PEN før splitt** har dobbelt ansvar.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

### Spørsmål J19

Hva er riktig om **penetrering av PEN** gjennom RCD (jordfeilvern)?

A) PEN skal normalt **ikke** passere RCD — RCD monteres etter splitt, på kurser med L, N og PE  
B) PEN skal alltid gjennom 30 mA RCD i inntak  
C) PEN og PE skal kobles sammen etter RCD for å spare ledere  
D) RCD erstatter splittpunkt

**Riktig svar:** A

**Forklaring:** Typisk TN-C-S: splitt PEN før/ved tavle; RCD på utgående kurser der krav. PEN gjennom RCD gir feil drift (summen strømmer). Eksamensfelle på tavleoppsett.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

### Spørsmål J20 *(scenario)*

I underfordeling monteres 1-pol bryter i blå (N) leder for å kunne «slå av lyset helt». PE er intakt. Hva er riktig vurdering?

A) Bryter skal **ikke** plasseres i N alene — ved N-brudd kan L fortsatt være aktiv og kombinert med PE gi farlige tilstander; bruk 2-pol bryter eller kursvern  
B) Bryter i N er alltid OK når PE er intakt  
C) Bryter i PE er bedre alternativ  
D) N skal alltid fjernes — kun L og PE i belysning

**Riktig svar:** A

**Forklaring:** Eksamensfelle: «bryter i N er trygt». N-brudd + feil kan gi spenning på kapsling. NEK/FEL krever forsvarlig kobling — typisk 2-pol for utkobling av kurs.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

### Spørsmål J21

Hvilken leder i 3G2,5 mm² til stikkontakt fører **arbeidsstrøm tilbake** i normal drift?

A) N (nøytral) — blå  
B) PE (grønn/gul) — feilstrøm og utjevning, ikke planlagt arbeidsstrøm  
C) L og PE deler returstrøm likt  
D) PEN i hver stikkontakt

**Riktig svar:** A

**Forklaring:** Normal drift: L → last → N. PE skal være strømløs (bortsett fra små lekkasjer). Eksamensfelle: PE som «returleder» i normal drift.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

### Spørsmål J22 *(scenario)*

Ved ombygging kobles nytt utstyr: montøren jumper N-skinne og PE-skinne i underfordeling «for bedre jording». Hovedfordeling har allerede splittet PEN. Hva er konsekvensen?

A) Brudd på TN-C-S — N og PE skal være adskilt etter splitt; jumper skaper uønsket arbeidsstrøm i PE og farlige feiltilstander  
B) Tillatt hvis jumper er 6 mm²  
C) Påkrevd i alle underfordelinger  
D) Kun problem i IT-system

**Riktig svar:** A

**Forklaring:** **Eneste** tillatte N–PE-forbindelse er ved splittpunkt/hovedutjevning. Underfordeling-jumper = klassisk feil. Kan gi spenning på rør/kapslinger ved N-feil.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

### Spørsmål J23

Hva kjennetegner PEN-leder **før** splittpunkt i TN-C-S?

A) Kombinert funksjon som både nøytral (arbeidsstrøm) og beskyttelsesjord (feilstrøm) — derfor strengere regler enn ren PE  
B) Kun beskyttelsesjord — ingen arbeidsstrøm  
C) Kun nøytral — PE er separat i inntak  
D) PEN brukes bare i TT-system

**Riktig svar:** A

**Forklaring:** PEN fører **normal returstrøm og feilstrøm**. Derfor: dimensjonering, kontinuitet og **ingen** omkobling/brudd for «service». Splitt isolerer funksjonene.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

### Spørsmål J24 *(scenario)*

Skapleverandør leverer ferdig koblet tavle med PEN-inntak, men PE- og N-skinner er allerede forbundet med removable link merket «fabrikktest». Montøren installerer i bolig med TN-C-S. Hva skal gjøres?

A) Følg dokumentasjon for splittpunkt — link/jumper skal håndteres slik at PEN splittes korrekt til N og PE; ikke la N og PE forbli sammen etter splitt unødig  
B) La link sitte — fabrikktest overstyrer NEK  
C) Fjern PE-skinne helt  
D) Koble PEN direkte til jordelektrode uten N-skinne

**Riktig svar:** A

**Forklaring:** Tavler leveres ofte med midlertidig forbindelse. Montøren må sikre **korrekt splitt** og hovedutjevning. Eksamensfelle: glemme å fjerne/omkoble fabrikklink etter installasjon.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/pen-pe-n`

---

## L4 — Potentialutjevning og utjevningsledere

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

### Spørsmål J25

Hva skiller **hovedutjevning** fra **supplerende utjevning**?

A) Hovedutjevning kobler hovedjordingsklemme til innkommende ledende deler (rør, konstruksjon) i bygg · Supplerende utjevning kobler lokalt i rom (f.eks. våtrom) mellom utstyr, rør og PE  
B) Hovedutjevning gjelder kun industri · supplerende kun utendørs  
C) Supplerende utjevning erstatter PE i kurser  
D) Begge er identiske — bare ulike navn

**Riktig svar:** A

**Forklaring:** Hovedutjevning ved inntak/tavle. Supplerende i soner med høyere risiko (våtrom NEK 400-7-701). Sammen sikrer de lav potensialforskjell mellom deler bruker kan berøre samtidig.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

### Spørsmål J26 *(scenario)*

Nytt bad etter NEK 400-7-701. Montøren kobler dusjarmatur, badekar og vannrør til **supplerende utjevningsklemme** med 4 mm² grønn/gul. Mangler kobling til PE i tavle. Hva er hovedavviket?

A) Supplerende utjevning skal kobles til **hovedutjevning/PE-system** — lokal klemme alene uten forbindelse til hovedjordingsklemme er ufullstendig  
B) 4 mm² er for stort — kun 1,5 mm² tillatt  
C) Våtrom krever ingen utjevning når RCD finnes  
D) Kun avløpsrør skal utjevnes — ikke dusjarmatur

**Riktig svar:** A

**Forklaring:** Supplerende utjevning er del av totalt utjevningssystem — skal kobles til hovedjordingsklemme/PE. 7-701 stiller krav til ledende deler i våtrom. RCD erstatter ikke utjevning.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

### Spørsmål J27

Hvilke ledende deler skal typisk inngå i **supplerende utjevning** i dusjsonen (NEK 400-7-701)?

A) Dusjarmatur, badekar/dusjbrett, tilgjengelige vann- og avløpsrør, og annet fast utstyr i sonen — koblet til utjevningsklemme  
B) Kun L og N i kursen  
C) Kun synlige PE-ledere i stikk — ikke rør  
D) Kun plast avløpsrør — metall unntatt

**Riktig svar:** A

**Forklaring:** 7-701: reduser potensialforskjell i våtrom. Metallrør, armatur og kar. Plastrør er normalt ikke ledende — eksamensfelle: «alt rør» uten å skille materiale.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

### Spørsmål J28 *(scenario)*

Eier vil ha speil med integrert lys og **ikke** trekke ekstra jordleder «fordi speilet henger på flis». Armaturen har utjevningsklemme. Hva er riktig?

A) Fast metallarmatur med utjevningsklemme skal kobles til supplerende utjevning — «henger på flis» er ikke godkjent jordforbindelse  
B) Flis er ledende nok — ekstra leder unødvendig  
C) Speil med lys er klasse II — alltid uten utjevning  
D) Utjevning i våtrom gjelder kun badekar

**Riktig svar:** A

**Forklaring:** Utjevningsklemme på armatur indikerer krav. Mekanisk kontakt via flis/feste er ikke dokumentert utjevning. Typisk funn ved bad-oppgradering.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

### Spørsmål J29

Hva er formålet med **hovedutjevningsleder** mellom hovedjordingsklemme og innkommende vannrør (metall)?

A) Sikre felles potensial mellom eksterne ledende deler og anleggets PE — redusere spenning ved feil på inntak  
B) Føre arbeidsstrøm fra vannrør  
C) Erstatte hovedsikring  
D) Koble vannrør direkte til N-skinne

**Riktig svar:** A

**Forklaring:** Hovedutjevning binder innkommende ledende tjenester (vann, gass, varme der relevant) til jordingsanlegg. Ved feil utenfor anlegg unngås farlig potensialforskjell inn i bygget.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

### Spørsmål J30 *(scenario)*

Ved renovering byttes kobber vannrør med **plast** (PEX). Gammel hovedutjevning til vannrør er intakt. Hva bør montøren vurdere?

A) Plastrør er normalt ikke ledende — hovedutjevning til vann kan **bortfalle**; dokumenter endring; øvrig utjevning i våtrom gjelder fortsatt  
B) Hovedutjevning til plastrør er obligatorisk med 16 mm²  
C) All utjevning i huset kan fjernes  
D) PEX krever kobling til N i stedet for PE

**Riktig svar:** A

**Forklaring:** Hovedutjevning gjelder **ledende** deler. Plastrør endrer behovet. Supplerende utjevning i bad (armatur, kar) gjelder uansett. Eksamensfelle: «rør = alltid utjevnes».

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

### Spørsmål J31 *(scenario)*

Elevarbeider måler 0,8 V mellom dusjarmatur og avløpsrør i ferdig bad med supplerende utjevning. Begge er koblet til samme klemme. Hva er best faglig tolkning?

A) Lav spenning kan skyldes strøm i PE/utjevning under drift eller dårlig kontakt — utjevning skal gi **nær samme potensial**; undersøk koblinger og kontinuitet til hovedjord  
B) 0,8 V er alltid akseptabelt — ingen handling  
C) Målingen beviser at utjevning er unødvendig  
D) Koble avløp direkte til L for utjevning

**Riktig svar:** A

**Forklaring:** Utjevnet system skal ha minimal potensialforskjell mellom samtidig berørbare deler. Måling trigger sjekk av klemmer, lederdimensjon og forbindelse til hovedjord — ikke ignorere.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

### Spørsmål J32

Hvilket regelverk angir **spesifikke krav** til elektriske installasjoner i våtrom (soner, utjevning, IP)?

A) NEK 400-7-701  
B) NEK 400-7-722  
C) NEK 400 kap. 43 alene  
D) FEL § 27 alene

**Riktig svar:** A

**Forklaring:** 7-701 = våtrom. 722 = elbillading. Kap. 43 = overstrømsvern. Potentialutjevning i bad kobles til 7-701 + kap. 54 — ikke generell «jording» uten romkrav.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/potentialutjevning`

---

## L5 — Jordingsanlegg, jordelektrode og måling (teori)

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

### Spørsmål J33

Hva er **hovedjordingsklemme** (HJK) i fordelingstavle?

A) Sentralt tilkoblingspunkt for PE-skinne, hovedutjevningsledere og jordingsleder til jordelektrode  
B) Klemme kun for N-ledere  
C) Valgfri klemme for signalkabler  
D) Samme som PEN-inntak — ingen separat funksjon

**Riktig svar:** A

**Forklaring:** HJK er knutepunkt for hele byggets jordings- og utjevningssystem. PE fra kurser, hovedutjevning og jordelektrode møtes her. Eksamensfelle: forveksle HJK med N-skinne.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

### Spørsmål J34 *(scenario)*

Ved ferdigstillelse av ny bolig skal jordingsanlegg verifiseres. Montøren har målt isolasjon og RCD, men ikke jordingsmotstand eller PE-kontinuitet. Hva mangler i forhold til FEL § 12?

A) FEL § 12 krever kontroll og prøving — jordingsanlegg/PE-kontinuitet inngår i verifikasjon etter NEK 400-6, ikke bare funksjonstest av utstyr  
B) Kun RCD-test er nok i bolig  
C) Jordingsmotstand måles bare i TT — aldri TN  
D) Verifikasjon er eiers ansvar — installatør leverer kun tavle

**Riktig svar:** A

**Forklaring:** § 12: kontroll før bruk. NEK 400-6 spesifiserer målinger inkl. jordings- og utjevningsanlegg, PE kontinuitet, loop impedance der relevant. «RCD har testknapp» ≠ full verifikasjon.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

### Spørsmål J35

Hva er typisk funksjon til **fundamentjordspyd / jordelektrode** i TN-C-S enebolig?

A) Del av jordingsanlegget koblet til HJK — utjevning mot jord og supplement til jordingsanlegg; feilreturvei går primært via nett  
B) Erstatning for PEN fra nettleverandør  
C) Kun lynvern — ingen kobling til PE  
D) Kobles til N-skinne — ikke PE

**Riktig svar:** A

**Forklaring:** Jordspyd kobles til hovedjordingsklemme. I TN er nett jordpunkt for feilstrøm. Elektroden bidrar til jordingsanlegg og potensialutjevning mot jord — ikke PEN-erstatning.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

### Spørsmål J36 *(scenario)*

Loop impedance Zs målt ved komfyrkurs: Zs = 1,2 Ω. Kurs B20, 230 V. Omtrentlig feilstrøm If ≈ 230/1,2 ≈ 192 A. Hva er riktig vurdering for TN-system?

A) Høy nok feilstrøm til rask utløsning av B20 ved jordfeil — forutsatt at måling og kobling er korrekt; Zs dokumenteres ved verifikasjon  
B) Zs er irrelevant når RCD finnes på annen kurs  
C) 192 A er for lavt — alltid minimum 1000 A  
D) Zs gjelder bare TT — målingen er meningsløs i TN

**Riktig svar:** A

**Forklaring:** Zs-beregning: If = U/Zs. Lav Zs → høy If → rask MCB. B20 ved jordfeil krever tilstrekkelig feilstrøm. Eksamensfelle: «Zs bare i TT». Verifiseres etter NEK 400-6.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

### Spørsmål J37 *(scenario)*

Montøren finner korrosjon på jordingsklemme ved jordelektrode. PE-skinne i tavle er OK. Han utelater reparasjon «fordi TN har nett-jord». Hva er riktig?

A) Jordingsanlegg skal være intakt — korrosjon ved HJK/electrode svekker utjevning og kan øke Zs; utbedre og dokumentere  
B) Korrosjon på jordelektrode er alltid ufarlig i TN  
C) Fjern jordelektrode helt i TN  
D) Koble jordelektrode til N i stedet

**Riktig svar:** A

**Forklaring:** Jordingsanlegg er permanent sikkerhetsinstallasjon. Selv i TN skal electrode og klemmer vedlikeholdes. FEL § 12 ved ny/endret installasjon krever forsvarlig tilstand.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

### Spørsmål J38

Hva måles typisk med **jordingsmotstand (RA)** for jordelektrode?

A) Motstand mellom electrode og jord — verifiserer at jordingsanlegget har tilstrekkelig kontakt med jord  
B) Motstand mellom L og N under last  
C) Isolasjon mellom PE og L  
D) Spenningsfall på PEN i inntak

**Riktig svar:** A

**Forklaring:** RA-måling (fall-of-potential e.l.) dokumenterer electrode. Særlig viktig i TT; i TN supplerer det total jordingsanlegg. Skilles fra PE-kontinuitet (lav Ω) og Zs (loop).

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

### Spørsmål J39 *(scenario)*

Ny garasje med egen underfordeling får PE fra hovedtavle via 16 mm² grønn/gul. Montøren vurderer separat jordelektrode i garasjefundament **i tillegg**, koblet til lokal PE-skinne. Hovedtavle har TN-C-S. Hva er riktig prinsipp?

A) Garasje-PE skal føres fra hovedjordingsklemme — lokal electrode kan kobles som **supplement** til samme jordingsanlegg, ikke erstatte hoved-PE; unngå jordingsløkker og spenningsforskjell  
B) Garasje skal alltid ha helt separat TT-system  
C) Lokal electrode skal kobles til N i garasje  
D) PE fra hovedtavle er unødvendig når garasje har jordspyd

**Riktig svar:** A

**Forklaring:** Underbygg skal være del av **samme** jordingsanlegg. PE fra hoved-HJK. Lokal electrode kobles typisk til lokal PE/HJK for utjevning — koordinert, ikke isolert TT uten grunn.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

### Spørsmål J40 *(scenario)*

Eksamensspørsmål: «Hvilken påstand om jording i TN-C-S er **feil**?»

A) PE kan brytes med bryter for service akkurat som N  
B) PEN splittes i hovedfordeling til N og PE  
C) Lav Zs er nødvendig for rask vernutløsning ved jordfeil  
D) Hovedutjevning kobler ledende inntak (vannrør) til hovedjordingsklemme

**Riktig svar:** A

**Forklaring:** Type «finn feil påstand»-oppgave. PE skal **ikke** brytes for drift/service (unntatt spesialtilfeller med tydelig merking og sikkerhet). PEN splitt, Zs og hovedutjevning er korrekte påstander.

**Kompetansemål:** K05

**Leksjon-ID:** `jording-potentialutjevning/jordingsanlegg`

---

## Moduloppsummering

| Metrikk | Verdi |
|---------|-------|
| Totalt spørsmål | 40 |
| Situasjonsbaserte | 22 (55 %) |
| Kompetansemål K05 | 40 |
| Konsept-/systemspørsmål | 18 |

**Neste steg (ikke i dette dokumentet):** Review · seed-import · kobling til mikroleksjon-forklaringer · unngå overlap med Phase 1 `installasjon/jording-potential`

---

## Referanser

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) — P2-02 Jording
- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jording-potential (Phase 1 grunnlag)
- NEK 400 kap. 54 — jordingsanlegg og beskyttelsesledere
- NEK 400-7-701 — våtrom
- NEK 400-6 — verifikasjon · FEL § 12
