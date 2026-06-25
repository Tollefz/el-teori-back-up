# El-Teori — Quiz-forklaringer Vekselstrøm og effekt v1

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Vekselstrøm Micro Lessons  
**Kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md) (40 spørsmål)  
**Teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1  
**Review:** [QUIZ_REVIEW_VEKSELSTROM_v2.md](./QUIZ_REVIEW_VEKSELSTROM_v2.md) · [PEDAGOGICAL_REVIEW_VEKSELSTROM.md](./PEDAGOGICAL_REVIEW_VEKSELSTROM.md) v1.0.0

---

## Mikroleksjonsformat (9 seksjoner)

| # | Seksjon |
|---|---------|
| 1 | Riktig svar (alternativtekst) |
| 2 | Hvorfor riktig svar er riktig |
| 3 | Hva konseptet betyr |
| 4 | Praktisk eksempel fra elektrikerfaget |
| 5 | ⚠️ Typisk eksamensfelle |
| 6 | Hvorfor de andre svarene er feil |
| 7 | Huskeregel |
| 8 | Hvordan tenke på teoriprøven |
| 9 | Kobling til teori-leksjon |

---
### Spørsmål VS01

**Spørsmål:** Lærlingen måler **L–N** på stikkontakt med multimeter i **AC-modus** og leser **228 V**. Eier spør: «Er det nesten 325 V som står i læreboka?» Hva er riktig forklaring?

**Alternativer:**
- Ja — 325 V er driftsspenningen montøren skal regne med
- 228 V er RMS (effektivverdi) — det multimeteret viser ved nett · 325 V ≈ toppverdi (√2 × RMS), ikke grunnlag for P = U × I
- 228 V betyr at anlegget er DC
- RMS gjelder bare trefase — stikk er alltid toppverdi

#### 1. Riktig svar

228 V er RMS (effektivverdi) — det multimeteret viser ved nett · 325 V ≈ toppverdi (√2 × RMS), ikke grunnlag for P = U × I

#### 2. Hvorfor riktig svar er riktig

Norsk nett er vekselstrøm der spenningen svinger mellom pluss og minus rundt null. Multimeteret i AC-modus viser **effektivverdi (RMS)** — den spenningen som gir samme varmeeffekt som en tilsvarende likestrøm på en ren motstand. **228 V** er helt normalt når nominell verdi er 230 V. **325 V** er omtrent toppverdi (228 × √2 ≈ 322 V) og brukes **ikke** når montøren regner strøm eller effekt fra merkeplate. Læreboka viser begge for å forklare sinusbølgen, ikke fordi montøren skal dimensjonere med toppverdi.

#### 3. Hva konseptet betyr

**RMS (Root Mean Square)** er standardmålet for AC-spenning og -strøm i installasjonsfaget. Det er verdien du leser på instrument, finner på merkeplater og bruker i **P = U × I** for resistiv last. Toppspensning beskriver kurvens maksimum — den er ca. 41 % høyere enn RMS — men den representerer ikke «den virkelige driftsspenningen» for effektberegning. Forståelsen skiller montører som regner riktig vern og kabel fra dem som blander teori om sinusbølge med praktisk dimensjonering.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren feilsøker varmtvannsbereder og måler **227 V AC** L–N. Eier peker på lærebokdiagram med **320 V topp** og mener anlegget er «for svakt». Montøren forklarer at berederen er merket **230 V** nettopp fordi produsenten regner med RMS, og at **P = U × I** med 227 V gir korrekt effekt. Hadde han brukt 320 V i regningen, ville beregnet strøm blitt for lav og feil konklusjon om vern og kabel.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater tror **325 V** er «den riktige» nettspenningen fordi den står i boka eller fordi den er høyere. Eksamen tester om du vet at **multimeter og merkeplate = RMS**, og at **√2 × RMS = topp** — aldri omvendt i P-regning.

#### 6. Hvorfor de andre svarene er feil

- **Ja — 325 V er driftsspenningen montøren skal regne med** — Toppspensning brukes ikke i montørens effekt- og strømberegning; den er en teoretisk kurveverdi, ikke driftsspenning for P = U × I.
- **228 V betyr at anlegget er DC** — DC har konstant spenning uten sinusbølge; 228 V AC L–N på stikk er normalt vekselstrømsnett, ikke batteri.
- **RMS gjelder bare trefase — stikk er alltid toppverdi** — RMS gjelder **all** AC-måling inkludert enfase stikk; stikk viser RMS, ikke toppverdi.

#### 7. Huskeregel

Multimeter AC = **RMS** · topp ≈ **RMS × 1,41** — regn alltid med RMS.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål som sammenligner **målt verdi** med **høyere tall fra lærebok** — tenk RMS vs. topp.
- **Ord som avslører riktig svar:** «multimeter», «effektivverdi», «228 V», «325 V», «P = U × I» peker mot RMS-forklaring.
- **Distraktorer som ofte lurer:** At høyere tall (325) må være «mer korrekt»; at DC blandes inn; at RMS bare gjelder trefase.
- **Slik eliminerer du feil svar:** Steg 1: AC stikk = RMS-måling. Steg 2: 325 ≈ √2 × 230 — topp, ikke drift. Steg 3: Strikk DC-tolkning. Steg 4: Velg RMS-forklaringen.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/strom-spenning-effekt` — Strøm, spenning og effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS02

**Spørsmål:** Ny **speilovn bad**: merkeplate **2750 W, 230 V AC**, cos φ = 1. Montøren vurderer **dedikert B16-kurs** uten annen stor last. Hva er riktig strømvurdering?

**Alternativer:**
- I ≈ 6,5 A — B10 holder
- I ≈ 9,5 A — B13 er nok
- I ≈ 12,0 A — B16 er riktig In-nivå for dedikert kurs (Ib ≈ 2750/230)
- I ≈ 17,5 A — krever B20

#### 1. Riktig svar

I ≈ 12,0 A — B16 er riktig In-nivå for dedikert kurs (Ib ≈ 2750/230)

#### 2. Hvorfor riktig svar er riktig

For resistiv AC-last med cos φ = 1 gjelder **I = P / U**. Med **2750 W** og **230 V** blir Ib = 2750 / 230 ≈ **12,0 A**. Dette er belastningsstrømmen lasten trekker under normal drift. **B16** har nominell strøm **In = 16 A**, som er høyere enn 12,0 A — riktig utgangspunkt for dedikert kurs uten annen last. Oppgaven tester **AC-effektregning**, ikke vernkarakteristikk (B/C-kurver) eller Iz-tabell — men grunnleggende sammenheng mellom effekt, spenning og strøm.

#### 3. Hva konseptet betyr

**Belastningsstrøm (Ib)** er strømmen en last trekker fra nettet ved merket spenning og effekt. For ren varmelast er beregningen enkel: del effekt på spenning. Montøren bruker dette til å vurdere om eksisterende vern tåler lasten, om ny kurs trengs, og om merkeplate stemmer med planlagt installasjon. Speilovn på bad er typisk **dedikert høyeffektlast** som krever egen kurs — feil strømberegning gir feil vernvalg og potensielt overlast.

#### 4. Praktisk eksempel fra elektrikerfaget

Elektriker installerer ny **2750 W speilovn** på bad. Han leser merkeplate, regner **12 A**, og legger **egen 1,5 mm² kurs med B16** fra tavle til ovn — ikke deler med stikk på samme vern. Lærlingen foreslår B13 fordi «det er bare bad», men montøren viser at 12 A overstiger B13s **In = 13 A** uten ønskelig margin, og at B16 er standardvalg for denne effektklassen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater regner feil desimal (f.eks. 2750/230 = 9,5) eller velger **for lite vern** (B10/B13) fordi de glemmer at **In må være større enn Ib**, ikke bare «i nærheten».

#### 6. Hvorfor de andre svarene er feil

- **I ≈ 6,5 A — B10 holder** — 6,5 A tilsvarer ca. 1500 W, ikke 2750 W; regnestykket er matematisk feil for denne lasten.
- **I ≈ 9,5 A — B13 er nok** — 9,5 A gir ca. 2185 W ved 230 V; det dekker ikke 2750 W, og B13 (13 A) ville være for stramt selv om tallet var riktig.
- **I ≈ 17,5 A — krever B20** — 17,5 A tilsvarer ca. 4000 W; speilovnen er 2750 W og trenger ikke B20 for Ib alene.

#### 7. Huskeregel

Resistiv AC: **I = P / U** — speilovn 2750 W → ca. **12 A** → tenk **B16**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Merkeplate med **W og V AC**, cos φ = 1, spørsmål om **strøm og vern-nivå**.
- **Ord som avslører riktig svar:** «2750 W», «230 V AC», «cos φ = 1», «dedikert kurs» — rene P/U-oppgaver.
- **Distraktorer som ofte lurer:** For lave strømverdier (6,5/9,5 A); for høy vern (B20) uten regning.
- **Slik eliminerer du feil svar:** Regn 2750/230 ≈ 12. Sammenlign med In på vern. Strikk alt under 11 A og over 15 A uten regning.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/strom-spenning-effekt` — Strøm, spenning og effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS03

**Spørsmål:** Montøren skal koble **24 V DC styring** fra solcellesystem og **230 V AC varmekabel** samme dag. Lærlingen sier: «Begge er spenning — samme regler.» Hva er riktig?

**Alternativer:**
- Ja — Ohms lov er identisk uten hensyn til AC/DC
- 24 V er farligere enn 230 V fordi det er likstrøm
- Styrespenning kan måles med samme P = U × I uten å lese merkeplate
- 230 V nett er AC (50 Hz) · 24 V batteri/solcelle er DC — ulike felt, ulike formler/kontekst for sikker jobb

#### 1. Riktig svar

230 V nett er AC (50 Hz) · 24 V batteri/solcelle er DC — ulike felt, ulike formler/kontekst for sikker jobb

#### 2. Hvorfor riktig svar er riktig

**230 V fordelingsnett** er vekselstrøm med **50 Hz** — spenning og strøm skifter retning, og multimeteret må stå i **AC-modus**. **24 V solcelle/batteri** er likestrøm — konstant polaritet, **DC-modus** på måler, og helt andre sikkerhetsrutiner (lavere spenning, men likevel riktig avkobling). Ohms lov gjelder begge, men **konteksten** er ulik: nett krever vern, jord, FSE for lavspenning; styring krever riktig polaritet, sikring i DC-krets. Lærlingens påstand om «samme regler» overser dette grunnleggende skillet.

#### 3. Hva konseptet betyr

**AC vs. DC** er første klassifisering montøren gjør i felt. Vekselstrøm dominerer i norske installasjoner fordi nettet er AC — enkelt å transformere, drive motorer og fordele energi. Likestrøm finnes i styring, sol, batteri og elektronikk. Samme symbol **V** (volt) skjuler at **målemetode, farevurdering og typiske formler** (med cos φ, RMS, frekvens) gjelder ulikt. På ELE3030 skal kandidaten **gjenkjenne felt** før regning.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren kobler **230 V varmekabel** i bad og **24 V DC reléstyring** fra solcelle inverter samme dag. For varmekabel: AC-modus, L–N, vern av, FSE rutiner for 230 V. For styring: DC-modus, polaritet, egen DC-sikring — **aldri** måle 230 V AC med DC-innstilling. Lærlingen som «bruker samme regler» risikerer feil måling og undervurderer 230 V nett som **hovedfarer** i oppdraget.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ohms lov er identisk» — sant som formel, men **distraktoren** skjuler at oppgaven tester **felt og sikker kontekst**, ikke ren algebra. Eksamen vil ofte ha **12 V/24 V DC** som distraktor når scenario er **stikkontakt**.

#### 6. Hvorfor de andre svarene er feil

- **Ja — Ohms lov er identisk uten hensyn til AC/DC** — Formelen U = I × R gjelder, men **måling, sikkerhet og effektformler** (RMS, cos φ) er ikke «identiske regler» i montasje.
- **24 V er farligere enn 230 V fordi det er likstrøm** — Farlighet avhenger av spenning, strøm, kroppsmotstand og forhold — 230 V AC nett er **langt mer kritisk** i installasjonsfaget enn 24 V styring.
- **Styrespenning kan måles med samme P = U × I uten å lese merkeplate** — Merkeplate og systemtype (AC/DC) må alltid avklares før måling og regning; blind P = UI uten kontekst er faglig feil.

#### 7. Huskeregel

**Stikk = AC 230 V** · **Batteri/sol = DC** — les system før regning.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med **to ulike system** (nett vs. batteri) — oppgaven tester klassifisering, ikke regning.
- **Ord som avslører riktig svar:** «230 V AC», «50 Hz», «24 V DC», «solcelle», «samme dag» — ulik kontekst.
- **Distraktorer som ofte lurer:** «Ohms lov identisk» (delvis sant, feil svar); DC farligere enn AC uten kontekst.
- **Slik eliminerer du feil svar:** Steg 1: Hvilke system? Steg 2: AC nett vs. DC styring. Steg 3: Strikk ren formel-svar uten felt. Steg 4: Velg svar med begge systemtyper nevnt.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/strom-spenning-effekt` — Strøm, spenning og effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS04

**Spørsmål:** **Varmtvannsbereder** merket **3000 W, 230 V AC**. Multimeter under drift: **U = 228 V AC**, **I = 12 A**. Hva er **beregnet effekt**?

**Alternativer:**
- P ≈ 2736 W (228 × 12) — noe under merkeplate pga. målt U
- P = 3000 W uansett måling
- P = 228 / 12 ≈ 19 W
- P kan ikke beregnes uten cos φ på varmebereder

#### 1. Riktig svar

P ≈ 2736 W (228 × 12) — noe under merkeplate pga. målt U

#### 2. Hvorfor riktig svar er riktig

For **resistiv varmelast** (varmtvannsbereder) er cos φ ≈ **1**, og **P = U × I** med **RMS-verdier** gir øyeblikks effekt. **228 V × 12 A = 2736 W** — noe lavere enn merkeplate **3000 W** fordi merkeplate forutsetter **230 V nominelt**, mens målt spenning er 228 V. Dette er normal variasjon i nett og ikke tegn på feil formel. Montøren bruker **målte verdier** for å vurdere faktisk drift, ikke bare merkeplate.

#### 3. Hva konseptet betyr

**Effektberegning fra måling** kobler instrumentavlesning til fysisk ytelse. Varmtvannsbereder omdanner elektrisk effekt nesten 100 % til varme — cos φ er irrelevant i praksis (≈ 1). Når U er litt under nominelt, faller P proporsjonalt fordi motstanden i elementet er fast og I følger U. Forståelsen skiller **merkeplate (nominell)** fra **målt drift (faktisk)** — viktig ved feilsøking og energivurdering.

#### 4. Praktisk eksempel fra elektrikerfaget

Service på **3000 W bereder**: montøren klemmer tangamperemeter og måler **228 V** og **12 A** samtidig. Han regner **2736 W** og konkluderer at berederen yter normalt — avviket fra 3000 W skyldes nettspenning, ikke defekt element. Eier som forventer «alltid 3000 W» får forklaring om nominell vs. målt verdi. Feilaktig å insistere på 3000 W uansett måling ville skjult reell diagnose.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger **P = 3000 W uansett måling** fordi merkeplate «bestemmer» effekten, eller krever **cos φ** på ren varmelast der cos φ ≈ 1.

#### 6. Hvorfor de andre svarene er feil

- **P = 3000 W uansett måling** — Merkeplate er nominell referanse; **målt U og I** gir faktisk effekt under drift, som kan avvike noe.
- **P = 228 / 12 ≈ 19 W** — Dette deler spenning på strøm i stedet for å multiplisere; P = U × I, ikke U / I.
- **P kan ikke beregnes uten cos φ på varmebereder** — Varmebereder er resistiv last med cos φ ≈ 1; P = U × I er fullt gyldig uten ekstra cos φ-ledd.

#### 7. Huskeregel

Varmebereder/ovn: **P = U × I** med målt RMS — cos φ ≈ 1.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Målte **U og I** gitt, varmelast — multipliser, ikke slå opp merkeplate blindt.
- **Ord som avslører riktig svar:** «varmtvannsbereder», «228 V AC», «12 A», «beregnet effekt».
- **Distraktorer som ofte lurer:** Merkeplate over måling; cos φ på ren varme; U/I i stedet for U×I.
- **Slik eliminerer du feil svar:** Regn 228 × 12. Strikk 19 W (feil operasjon). Strikk cos φ-krav på ovn. Sammenlign med 3000 W som nominell, ikke målt.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/strom-spenning-effekt` — Strøm, spenning og effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS05

**Spørsmål:** Lærlingen skal sjekke om **2 kW varmefolie** kan på **egen B16** (230 V AC, cos φ = 1, ingen annen last). Hva er riktig konklusjon?

**Alternativer:**
- I ≈ 17 A — B16 er for lite
- I ≈ 8,7 A — OK på B16 alene (Ib under In = 16 A)
- I ≈ 4,3 A — B10 er nok
- Må regne med 400 V fordi anlegget er trefase

#### 1. Riktig svar

I ≈ 8,7 A — OK på B16 alene (Ib under In = 16 A)

#### 2. Hvorfor riktig svar er riktig

**2 kW = 2000 W** resistiv varmefolie på **230 V AC** gir Ib = 2000 / 230 ≈ **8,7 A**. **B16** har **In = 16 A**, som er betydelig høyere enn 8,7 A — lasten kan drives på **egen B16** uten annen stor last på kursen. cos φ = 1 bekrefter enkel P/U-regning. Oppgaven er typisk bad/gulvvarme-vurdering der montøren raskt sjekker om dedikert kurs holder.

#### 3. Hva konseptet betyr

**Lastvurdering mot vern (Ib vs. In)** er grunnleggende dimensjonering på oversikt: belastningsstrøm må være **under** vernets nominelle strøm med fornuftig margin. Varmefolie er ren resistiv last — enkel å beregne. Feil her gir enten unødvendig tykk kurs og stort vern, eller farlig overlast på for lite vern. Dette er K05-kjerne: **riktig vurdering av strøm og belastning**.

#### 4. Praktisk eksempel fra elektrikerfaget

Renovering bad: **2000 W varmefolie** skal på egen kurs fra tavle. Montøren regner **8,7 A**, velger **B16 og 1,5 mm²** som standard bad-kurs, og dokumenterer at det er god margin. Eier spør om B10 holder «siden det er under 10 A» — montøren forklarer at B10 (10 A) er for stramt (8,7 A + margin + fremtid), mens B16 er riktig praksis for varmekurs.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater bruker **400 V trefase** på **enfase varmefolie 230 V**, eller regner **17 A** ved å doble/feil dele effekten.

#### 6. Hvorfor de andre svarene er feil

- **I ≈ 17 A — B16 er for lite** — 17 A tilsvarer ca. 3900 W ved 230 V; 2 kW gir ca. halvparten — regnestykket er feil.
- **I ≈ 4,3 A — B10 er nok** — 4,3 A tilsvarer ca. 1000 W; varmefolien er 2000 W, dobbelt så høy effekt.
- **Må regne med 400 V fordi anlegget er trefase** — Varmefolie på **230 V AC enfase** bruker **L–N 230 V**, ikke 400 V L–L; trefase i fordeling betyr ikke at hver enfase-last bruker 400 V.

#### 7. Huskeregel

2 kW på 230 V ≈ **8,7 A** — godt innenfor **B16 (16 A)**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** kW-varmelast, **230 V enfase**, cos φ = 1, **B16** — ren Ib/In-vurdering.
- **Ord som avslører riktig svar:** «2 kW», «egen B16», «ingen annen last», «230 V AC».
- **Distraktorer som ofte lurer:** 400 V trefase på enfase last; for høy/lav strøm uten regning.
- **Slik eliminerer du feil svar:** Regn 2000/230 ≈ 8,7. Strikk 400 V (enfase last). Strikk 17 A og 4,3 A. Velg OK på B16.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/strom-spenning-effekt` — Strøm, spenning og effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS06

**Spørsmål:** Norsk fordelingsnett har frekvens **50 Hz**. Hva er **perioden T** for én full sinussyklus?

**Alternativer:**
- 0,50 s
- 0,05 s
- 0,02 s (20 ms)
- 50 s

#### 1. Riktig svar

0,02 s (20 ms)

#### 2. Hvorfor riktig svar er riktig

**Perioden T** er tiden én full sinusbølge bruker — fra null via topp, null, bunn og tilbake. Formelen **T = 1 / f** gir T = 1 / 50 = **0,02 s**, altså **20 millisekunder**. Norsk nett har **50 sykluser per sekund**, ikke 50 sekunder per syklus. Dette er grunnleggende AC-forståelse som skiller frekvens (Hz) fra periode (s).

#### 3. Hva konseptet betyr

**Frekvens (f)** måler hvor mange fullstendige sykluser per sekund — **Hz = 1/s**. **Periode (T)** er den inverse: hvor lang tid én syklus tar. For montøren forklarer 50 Hz at nettet «skifter retning» 100 ganger per sekund (50 full sykluser), men i resistiv last oppleves det som jevn varme og lys uten flimring (med normal armatur). Forståelse hindrer blanding av **Hz med A (ampere)** eller **V (volt)**.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærling spør hvorfor **50 Hz** står på merkeplate sammen med 230 V. Montøren forklarer at nettet leverer vekselstrøm som gjentar seg hver **20 ms**, og at motorer og transformatorer er dimensjonert for denne frekvensen. Ved feilsøking av «flimrende lys» tenker montøren frekvens/styring — ikke periode 50 s, som ville vært absurd langsomt nett.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater tror **50 Hz** betyr **50 sekunder** per syklus, eller velger **0,05 s** (1/20) ved å forveksle tall. Husk: **T = 1/f**, ikke f/T.

#### 6. Hvorfor de andre svarene er feil

- **0,50 s** — Tilsvarer 2 Hz (1/0,5); norsk nett er 50 Hz, ikke 2 Hz.
- **0,05 s** — Tilsvarer 20 Hz (1/0,05); matematisk feil for 50 Hz.
- **50 s** — Dette blander **frekvensverdi (50)** direkte inn som periode uten å invertere; én syklus tar 1/50 s, ikke 50 s.

#### 7. Huskeregel

**T = 1/f** · 50 Hz → **T = 0,02 s (20 ms)**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «50 Hz» og spørsmål om **periode** — inverter frekvensen.
- **Ord som avslører riktig svar:** «perioden T», «én full sinussyklus», «50 Hz».
- **Distraktorer som ofte lurer:** 50 s (bruker tallet 50 feil); 0,05 og 0,50 (feil brøk).
- **Slik eliminerer du feil svar:** Regn 1/50 = 0,02. Strikk alt som gir annen frekvens (2 Hz, 20 Hz). Velg 20 ms.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/strom-spenning-effekt` — Strøm, spenning og effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS07

**Spørsmål:** Hvilken påstand om **resistiv AC-last** (ovn, varmekabel) er riktig?

**Alternativer:**
- P = U × I gjelder bare likestrøm
- Toppspensning skal brukes i P-beregning
- 50 Hz betyr at effekten er null halve tiden
- P ≈ U × I med RMS-verdier av U og I

#### 1. Riktig svar

P ≈ U × I med RMS-verdier av U og I

#### 2. Hvorfor riktig svar er riktig

For **ren motstand** (ovn, varmekabel, glødtråd) er spenning og strøm i fase, og **effektivverdiene (RMS)** av U og I kan brukes direkte i **P = U × I**. Dette gir gjennomsnittlig aktiv effekt — det varmen du faktisk får. Det gjelder **vekselstrøm** likevel som likestrøm for denne lasttypen, fordi RMS allerede «oversetter» sinusbølgen til en praktisk verdi. cos φ ≈ 1, så ingen ekstra faktor trengs.

#### 3. Hva konseptet betyr

**Resistiv AC-last** omdanner elektrisk energi til varme uten vesentlig magnetisk lagring. Montøren møter dette daglig: panelovner, beredere, varmekabler. **RMS-grunnlaget** betyr at multimeterets 230 V og tangens 10 A gir P ≈ 2300 W — uten å tenke på toppverdi eller retningsskifte. Dette er broen mellom AC-teori og praktisk dimensjonering som Phase 2 bygger på Phase 1.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dimensjonerer **gulvvarmekabel 1500 W** på 230 V: I = 1500/230 ≈ 6,5 A, cos φ = 1 antatt. Han bruker **RMS-måling** på ferdig anlegg for å verifisere — ikke toppverdi 325 V. Lærling som tror «effekten er null halve tiden» får forklaring om at varmeintegrasjon over sinusbølgen gir jevn avgivelse ved RMS-regning.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «P = U × I gjelder bare DC» — Phase 1-nivå feil; på ELE3030 skal kandidaten vite at **RMS gjør P = UI gyldig for resistiv AC**.

#### 6. Hvorfor de andre svarene er feil

- **P = U × I gjelder bare likestrøm** — For resistiv AC med RMS er P = U × I fullt gyldig; det er standard montørregning for ovner.
- **Toppspensning skal brukes i P-beregning** — Toppspensning (~325 V) brukes ikke i effektberegning; RMS (230 V) er grunnlaget.
- **50 Hz betyr at effekten er null halve tiden** — Spenning passerer null, men **effekt (varme)** i resistiv last er ikke «av halve tiden» slik brukeren opplever det; RMS-modellen gir riktig gjennomsnittlig P.

#### 7. Huskeregel

Resistiv AC: **P = U × I med RMS** — cos φ ≈ 1, ikke toppverdi.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «resistiv AC-last», «ovn», «varmekabel», «P = U × I».
- **Ord som avslører riktig svar:** «RMS», «effektivverdi», «cos φ ≈ 1».
- **Distraktorer som ofte lurer:** «bare DC»; toppverdi 325 V; «null halve tiden».
- **Slik eliminerer du feil svar:** Resistiv AC + RMS → P ≈ U × I uten ekstra faktor.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/strom-spenning-effekt` — Strøm, spenning og effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS08

**Spørsmål:** **Garasje:** varmeovn **3000 W, 230 V**. **25 m kurs 3G1,5**. Under drift: **U ved tavle = 230 V**, **U ved ovn = 218 V**, **I ved ovn = 12,4 A**. Merkeplate-R ≈ **17,6 Ω**. Hva er mest sannsynlig?

**Alternativer:**
- Spenningsfall i kurs — ovn trolig OK · sjekk kabeldimensjon og klemmer
- Ovnen har intern feil — bytt umiddelbart
- 218 V beviser løs nøytral — start med N–PE (jording-modul)
- R = 218/12,4 er riktig merkeplate-R for all fremtidig regning

#### 1. Riktig svar

Spenningsfall i kurs — ovn trolig OK · sjekk kabeldimensjon og klemmer

#### 2. Hvorfor riktig svar er riktig

**230 V ved tavle** og **218 V ved ovn** under samme last tyder på **spenningsfall** i kabel og tilkoblinger — typisk ved **lang kurs (25 m)** og **1,5 mm²**. Strøm **12,4 A** og beregnet P ≈ 2700 W stemmer med redusert spenning ved ovn, mens **merkeplate-R ≈ 17,6 Ω** (fra U²/P) er **fast referanse** for elementet. Ovnen er sannsynligvis **OK**; problemet er **kretsen**, ikke nødvendigvis defekt varmeelement. Neste steg: sjekk dimensjon, klemmer og spenningsfall — ikke bytte ovn uten grunn.

#### 3. Hva konseptet betyr

**Spenningsfall** oppstår når strøm går gjennom motstand i kabel, skruer og kontakter — spenningen ved last blir lavere enn ved kilden. Symptom: «ovn varmer dårlig» med normal tavle-spenning. Ohms lov kobler lavere U ved fast R til lavere I og P. Montøren skiller **lastfeil** fra **installasjonsfeil** ved å sammenligne målepunkter under **last**, ikke ulastet.

#### 4. Praktisk eksempel fra elektrikerfaget

Garasjeoppdrag: eier klager på **svak varme** fra 3000 W ovn. Montøren måler **230 V ved tavle** og **218 V ved ovn** med ovn på. Han regner spenningsfall **12 V** over 25 m 1,5 mm², sjekker **løse klemmer** i garasjeboksen og vurderer **oppgradering til 2,5 mm²** ved neste rehab — ikke umiddelbar ovnbytte. Jordingstest (N–PE) er irrelevant som **første** forklaring her.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater konkluderer **defekt ovn** ved lav U ved last, eller **løs nøytral** uten scenario-tegn — spenningsfall er standard ELE3030-mønster når **tavle-U er normal** og **ovn-U er lavere**.

#### 6. Hvorfor de andre svarene er feil

- **Ovnen har intern feil — bytt umiddelbart** — Målt I og P stemmer med spenningsfall ved fast element-R; bytte ovn uten å sjekke kurs er forhastet.
- **218 V beviser løs nøytral — start med N–PE (jording-modul)** — Løs nøytral gir andre symptomer (ustabil spenning); her er mønsteret klassisk **spenningsfall under last** med normal tavle-U.
- **R = 218/12,4 er riktig merkeplate-R for all fremtidig regning** — Merkeplate-R beregnes fra **nominell U og P** (U²/P), ikke målt U under spenningsfall; 218/12,4 ≈ 17,6 er tilfeldig lik, men metoden er feil for referanse-R.

#### 7. Huskeregel

Normal tavle-U + lav ovn-U under last = **spenningsfall** — sjekk kabel og klemmer først.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** To målepunkter (tavle vs. last), **lang kurs**, symptom «svak ytelse».
- **Ord som avslører riktig svar:** «U ved tavle 230 V», «U ved ovn 218 V», «25 m», «1,5 mm²».
- **Distraktorer som ofte lurer:** Bytt ovn; løs nøytral; feil R-beregning fra målt U.
- **Slik eliminerer du feil svar:** Tavle OK + ovn lav = fall i kurs. Strikk jord som første svar. Velg kabel/klemme-diagnose.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/ohms-lov-praksis` — Ohms lov i praksis  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS09

**Spørsmål:** Varmeovn **2300 W, 230 V** — **R = 23,0 Ω** (fra merkeplate). Ved ovn måles **U = 210 V** under drift. Hva er **I og P**?

**Alternativer:**
- I = 10 A · P = 2300 W
- I ≈ 9,1 A · P ≈ 1910 W
- I = 210/230 = 0,91 A
- I = 23 A · P = 4410 W

#### 1. Riktig svar

I ≈ 9,1 A · P ≈ 1910 W

#### 2. Hvorfor riktig svar er riktig

**Merkeplate-R = 23,0 Ω** er **fast** for varmeelementet (R = U²/P = 230²/2300). Ved målt **U = 210 V** under drift: **I = U / R = 210 / 23 ≈ 9,1 A**. **P = U × I = 210 × 9,1 ≈ 1910 W** (eller P = U²/R). Begge er **lavere** enn nominell 2300 W fordi spenningen ved ovn er redusert — typisk **spenningsfall**. Montøren bruker **merkeplate-R**, ikke R = U/I fra en enkelt måling under fall.

#### 3. Hva konseptet betyr

Når spenning faller i kursen, endres **I og P** proporsjonalt for resistiv last med **konstant R**. Merkeplate gir nominell referanse ved 230 V; feltmåling ved 210 V viser **faktisk ytelse**. Dette er sentral Ohm-anvendelse i Phase 2: ikke anta at merkeplate-P alltid gjelder uansett målt U.

#### 4. Praktisk eksempel fra elektrikerfaget

Feilsøking hybel: **2300 W ovn** gir dårlig varme. Montøren måler **210 V** ved ovn, regner **I = 9,1 A** og **P ≈ 1910 W** — ca. 17 % tap. Han dokumenterer spenningsfall og anbefaler tykkere kabel, ikke ny ovn. Lærling som sier «merkeplate sier 2300 W så P = 2300 W» overser Ohms sammenheng.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge **I = 10 A, P = 2300 W** (nominell verdi) når oppgaven **eksplisitt gir målt U = 210 V** og fast R fra merkeplate.

#### 6. Hvorfor de andre svarene er feil

- **I = 10 A · P = 2300 W** — Dette er nominell drift ved 230 V; målt 210 V gir lavere I og P.
- **I = 210/230 = 0,91 A** — Dette deler spenninger i stedet for å bruke Ohm (I = U/R); enhetsløs feil regning.
- **I = 23 A · P = 4410 W** — 23 A tilsvarer ikke R = 23 Ω ved 210 V (I skulle være 9,1 A); P er absurd høy.

#### 7. Huskeregel

Fast **R fra merkeplate**: **I = U_målt / R** · **P = U × I**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **R gitt** fra merkeplate + **målt U** — regn I og P, ikke nominell P.
- **Ord som avslører riktig svar:** «R = 23,0 Ω», «U = 210 V under drift», «I og P».
- **Distraktorer som ofte lurer:** Nominell 10 A/2300 W; 210/230; 23 A (forveksler R med I).
- **Slik eliminerer du feil svar:** I = 210/23 ≈ 9,1. P ≈ 1910. Strikk nominell og 0,91 A.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/ohms-lov-praksis` — Ohms lov i praksis  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS10

**Spørsmål:** Eier: «Det står 230 V på multimeteret — ovnen må være feil.» Montøren målte **L–N uten last**. Under full ovnlast faller U til **212 V**. Hva burde montøren ha gjort annerledes?

**Alternativer:**
- Måle DC i stedet for AC
- Måle kun strøm — spenning er irrelevant
- Måle under last når symptom er «svak varme»
- Regne Zs før spenning (jording-modul)

#### 1. Riktig svar

Måle under last når symptom er «svak varme»

#### 2. Hvorfor riktig svar er riktig

**Ulastet spenning 230 V** viser at kilden **kan** levere normal spenning uten belastning — det **skjuler** spenningsfall i kabel og kontakter. Symptom **«svak varme»** betyr at last **trekker strøm** — da må spenning måles **under full ovnlast** for å se faktisk U ved ovn (212 V). Dette er standard feilsøkingsprosedyre i Ohm-modulen: **mål der problemet oppstår, under last**.

#### 3. Hva konseptet betyr

Spenningsfall er et **lastfenomen** — uten strøm er det minimalt fall. Montøren som kun måler ulastet, får «alt OK» og feildiagnostiserer lasten. **Måle under last** avdekker kabeldimensjon, dårlige klemmer og lang kurs. Zs og jordingsberegning er **annen modul**; AC vs. DC er irrelevant når symptom er AC-ovn.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier ringer: «Ovnen er dårlig.» Forrige montør målte **230 V ulastet** og avsluttet. Ny montør setter ovn på **full**, måler **212 V** og **11,5 A**, finner **spenningsfall** i 30 m 1,5 mm² kurs og strammer **klemmer** i distribusjonsboks. Feilen var **prosedyre**, ikke multimeter-modus eller Zs.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Tro at **230 V ulastet** «beviser» OK anlegg når oppgaven sier **212 V under last** — eksamen tester **målemetode**, ikke jordingsregning.

#### 6. Hvorfor de andre svarene er feil

- **Måle DC i stedet for AC** — Ovn på 230 V nett krever **AC-måling**; DC-modus gir feil eller meningsløs avlesning — løser ikke «svak varme».
- **Måle kun strøm — spenning er irrelevant** — Strøm alene uten spenning ved last gir ufullstendig bilde; **U under last** er nøkkel for spenningsfall.
- **Regne Zs før spenning (jording-modul)** — Zs hører til **vernutløsning/jording** — ikke første steg ved symptom svak varme og normal ulastet U.

#### 7. Huskeregel

«Svak varme» → mål **U (og I) under last** — ulastet U skjuler spenningsfall.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **Ulastet 230 V** vs. **212 V under last**, symptom varme — prosedyre-spørsmål.
- **Ord som avslører riktig svar:** «uten last», «under full ovnlast», «svak varme».
- **Distraktorer som ofte lurer:** DC-modus; Zs først; strøm alene.
- **Slik eliminerer du feil svar:** Symptom under last = mål under last. Strikk jord/Zs og DC. Velg last-måling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/ohms-lov-praksis` — Ohms lov i praksis  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS11

**Spørsmål:** Ved feilsøking finner montøren **R ≈ 0,2 Ω** mellom L og N i en kurs (normal last frakoblet). **U ≈ 230 V**. Hva forventes?

**Alternativer:**
- I ≈ 0 A — lav R er bra isolasjon
- Vern løser aldri ved lav R
- P = 0 W uansett
- I blir svært høy (I = U/R) — vern skal løse raskt · jobb avspente

#### 1. Riktig svar

I blir svært høy (I = U/R) — vern skal løse raskt · jobb avspente

#### 2. Hvorfor riktig svar er riktig

**R ≈ 0,2 Ω** mellom L og N med **U ≈ 230 V** gir **I = U/R ≈ 230/0,2 = 1150 A** teoretisk — ekstrem **kortslutningsstrøm** (begrenset av nettimpedans i praksis, men fortsatt farlig). Dette er **feiltilstand** (kort, varm kabel, feiltilkobling), ikke god isolasjon. **Vern skal løse raskt**; montøren jobber **avspente** etter sikker avkobling. Ohms lov konsekvens: **lav R → høy I**.

#### 3. Hva konseptet betyr

Motstand mellom L og N under normalt frakoblet last skal være **svært høy** (MΩ) — lav Ω-verdi indikerer **kortslutning** eller alvorlig feil. Montøren kobler dette til **vern utløsning** (detaljer i vern-modul) og **FSE**: aldri jobb live på slik feil. P = U × I blir enorm inntil vern bryter.

#### 4. Praktisk eksempel fra elektrikerfaget

Etter vannskade måler montøren **0,3 Ω** L–N på kjøkkenkurs med alt frakoblet. Han **slår av hovedsikring**, informerer eier om **kortslutningsfare**, finner **vann i stikk** og isolerer kursen. Vern hadde **løst ut** — han bytter ikke vern blindt uten å finne feilkilden. Lærling som tror «lav R er bra» får alvorlig sikkerhetskorreksjon.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Forveksle **lav R mellom L–N** (kort) med **høy isolasjonsmotstand** — «lav ohm = bra» gjelder **isolasjon L–PE**, ikke L–N under feil.

#### 6. Hvorfor de andre svarene er feil

- **I ≈ 0 A — lav R er bra isolasjon** — 0,2 Ω er **ikke** isolasjon — det er nær kortslutning; I blir høy, ikke null.
- **Vern løser aldri ved lav R** — Tvert imot — **lav R gir høy I** som nettopp **skal** utløse vern raskt.
- **P = 0 W uansett** — Med U ≈ 230 V og lav R er P = U × I **svært høy** inntil krets brytes — ikke null.

#### 7. Huskeregel

**L–N R nær 0 Ω** = kortslutning → **høy I** → vern ut · **jobb avspente**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **R i Ω** (ikke MΩ) mellom L–N + 230 V — kortslutningsbilde.
- **Ord som avslører riktig svar:** «0,2 Ω», «L og N», «230 V», «I = U/R».
- **Distraktorer som ofte lurer:** Lav R = bra; vern løser ikke; P = 0.
- **Slik eliminerer du feil svar:** Regn I = U/R → høy. Lav R L–N er feil. Velg vern + avspent jobb.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/ohms-lov-praksis` — Ohms lov i praksis  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS12

**Spørsmål:** To **ovner på samme 230 V kurs** (parallell) er begge på. Hva gjelder for **spenning og strøm**?

**Alternativer:**
- Samme U (≈230 V) over hver · total I er sum av greinstrømmer
- Strømmen er lik i begge ovner alltid
- Spenningen deles — hver får 115 V
- Kun serie-kobling brukes i boligstikk

#### 1. Riktig svar

Samme U (≈230 V) over hver · total I er sum av greinstrømmer

#### 2. Hvorfor riktig svar er riktig

Stikkontakter og kurser i bolig er **parallellkoblet** til samme fase og nøytral. Det betyr at **hver ovn får omtrent samme spenning** — ca. **230 V L–N** — uavhengig av om én eller to er på. Strømmen derimot **summeres** i tilførselsledningen: hvis ovn A trekker 10 A og ovn B 8 A, blir **total Ib ≈ 18 A** i kursen til tavlen. Dette er grunnleggende feltforståelse montøren bruker før vern og kabel dimensjoneres — ikke avansert serie/parallell-regning, men riktig bilde av hvordan boliginstallasjon fungerer.

#### 3. Hva konseptet betyr

I **parallellkrets** har alle greiner **samme spenning** over seg, mens **total strøm** er summen av greinstrømmene. I **seriekrets** er strømmen lik overalt, men spenningen deles. Boligstikk er nesten alltid parallell — derfor kan du plugge inn flere apparater uten at spenningen halveres. Feil forståelse her gir feil dimensjonering: montøren tror kanskje «to ovner deler 230 V» og undervurderer total strøm, eller tror strømmen er lik i begge uten å summere.

#### 4. Praktisk eksempel fra elektrikerfaget

Garasje med **to panelovner** på samme **B16-kurs**. Montøren leser merkeplater: **2000 W + 1500 W** ved 230 V. Han regner **Ib ≈ 8,7 A + 6,5 A ≈ 15,2 A** — under B16, men med liten margin. Hadde han trodd spenningen deles til 115 V per ovn, ville han regnet feil strøm og kanskje lagt **for mange ovner** på kursen. Eier som plugger begge i samtidig uten å vite det, kan utløse vern — montøren må forklare at **strømmen summeres**, ikke spenningen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater forveksler **serie** og **parallell** — tror to laster på samme stikk-kurs får **delt spenning (115 V)** eller at **strømmen alltid er lik** i begge greiner. Eksamen tester om du vet at **stikk = parallell = samme U, sum I**.

#### 6. Hvorfor de andre svarene er feil

- **Strømmen er lik i begge ovner alltid** — Strømmen er lik bare i **serie**; i parallell avhenger greinstrøm av hver ovns effekt og motstand, og total I er summen.
- **Spenningen deles — hver får 115 V** — Dette beskriver **serie-kobling**, ikke parallell stikk på samme 230 V kurs.
- **Kun serie-kobling brukes i boligstikk** — Boliginstallasjon bruker **parallell** til forsyning; serie er unntak (f.eks. julelys-kjeder), ikke standard stikk.

#### 7. Huskeregel

Parallell på samme kurs: **samme U** · **I_total = I₁ + I₂ + …**

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «To laster», «samme kurs», «parallell», «stikk» — tenk parallellkobling.
- **Ord som avslører riktig svar:** «230 V kurs», «begge på», «sum av greinstrømmer».
- **Distraktorer som ofte lurer:** Delt spenning (serie-logikk); lik strøm; at serie er standard i bolig.
- **Slik eliminerer du feil svar:** Steg 1: Stikk = parallell. Steg 2: U lik over hver. Steg 3: I summeres. Strikk serie-tolkninger.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/ohms-lov-praksis` — Ohms lov i praksis  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS13

**Spørsmål:** Hvordan finner montøren **R** fra **merkeplate** (230 V, P watt, cos φ = 1)?

**Alternativer:**
- R = P / U
- R = U² / P
- R = U × I uten måling
- R = √3 × U / P

#### 1. Riktig svar

R = U² / P

#### 2. Hvorfor riktig svar er riktig

For resistiv AC-last med cos φ = 1 gjelder **P = U² / R**. Omformet blir **R = U² / P**. Med **230 V** og f.eks. **2300 W** fra merkeplate: R = 230² / 2300 = **23 Ω**. Dette er **referansemotstand** for varmeelementet ved nominell drift — montøren bruker den i spenningsfall-beregninger og feilsøking når målt U avviker. Formelen kommer direkte fra Ohms lov kombinert med effektformel, ikke fra tilfeldig måling uten kontekst.

#### 3. Hva konseptet betyr

**Merkeplate-R** er en **beregnet konstant** som beskriver hvordan en resistiv last oppfører seg ved merket spenning og effekt. Den brukes når montøren skal finne **I eller P ved annen spenning** (spenningsfall), eller verifisere at målt R stemmer med forventet verdi. Det skiller seg fra å måle R med ohmmeter på frakoblet element — her regner montøren fra **P og U på merkeplate** som standard arbeidsverktøy i Phase 2.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren feilsøker **2750 W speilovn** (230 V, cos φ = 1). Merkeplate-R = 230²/2750 ≈ **19,2 Ω**. Ved målt **210 V** ved ovn regner han **I = 210/19,2 ≈ 10,9 A** og **P ≈ 2290 W** — ovnen er OK, kursen har spenningsfall. Lærling som foreslår **R = P/U** (ca. 12 Ω) blander effekt og motstand og får feil I ved redusert spenning.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger **R = P/U** (det gir strøm ved cos φ = 1, ikke motstand) eller **R = U × I** uten å ha målt I — eller tar med **√3** uten trefase-kontekst.

#### 6. Hvorfor de andre svarene er feil

- **R = P / U** — P/U gir **strøm I** ved cos φ = 1, ikke motstand R.
- **R = U × I uten måling** — U × I gir effekt (P), ikke R; I er ukjent uten måling eller beregning.
- **R = √3 × U / P** — √3 hører til **trefase**, ikke enfase merkeplate med cos φ = 1.

#### 7. Huskeregel

Enfase resistiv merkeplate: **R = U² / P** — bruk nominell U og P.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Finn R fra merkeplate», «230 V, P watt, cos φ = 1» — resistiv enfase.
- **Ord som avslører riktig svar:** «merkeplate», «cos φ = 1», «R» — tenk P = U²/R.
- **Distraktorer som ofte lurer:** P/U (strøm); U×I; √3 uten trefase.
- **Slik eliminerer du feil svar:** cos φ = 1 + merkeplate → R = U²/P. Strikk √3 og P/U.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/ohms-lov-praksis` — Ohms lov i praksis  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS14

**Spørsmål:** Varmeovn har **fast R fra merkeplate**. **U faller** fra 230 V til 210 V ved ovn. Hva skjer med **P**?

**Alternativer:**
- P uendret — merkeplate bestemmer
- P stiger fordi U synker
- P faller (P = U²/R eller P = U × I)
- P kan ikke endres uten cos φ

#### 1. Riktig svar

P faller (P = U²/R eller P = U × I)

#### 2. Hvorfor riktig svar er riktig

Varmeelement har **fast R** (ca. konstant over temperaturområde). Når **U synker** fra 230 V til 210 V, følger **I = U/R** og **P = U²/R** (eller P = U × I) — begge **faller**. Eksempel: R = 23 Ω gir ved 230 V ca. 2300 W, ved 210 V ca. **1910 W**. Merkeplate-P gjelder ved **nominell spenning**, ikke automatisk ved lavere målt U. Symptom i felt: «ovnen varmer dårlig» ved spenningsfall i kurs.

#### 3. Hva konseptet betyr

For **resistiv last** er P proporsjonal med **U²** når R er konstant — halvering av U gir omtrent **kvart P**. Montøren kobler dette til **spenningsfall-diagnostikk**: lav U ved ovn betyr ikke nødvendigvis defekt element, men redusert ytelse. cos φ = 1 for ren varmelast gjør regningen enkel; poenget er **Ohms sammenheng**, ikke reaktiv effekt.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier klager på **svak varme** fra garasjeovn. Montøren måler **210 V** ved ovn (230 V ved tavle). Med **R = 17,6 Ω** fra merkeplate regner han **P ≈ 2500 W** i stedet for 3000 W — ovnen er **underdimensjonert i ytelse** pga. kurs, ikke ødelagt. Han anbefaler tykkere kabel, ikke ny ovn. Lærling som sier «merkeplate sier 3000 W så P er uendret» misforstår sammenhengen mellom U, R og P.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Tro at **merkeplate-P alltid gjelder** uansett målt spenning, eller at **lavere U gir høyere P** — motsatt av Ohms lov ved fast R.

#### 6. Hvorfor de andre svarene er feil

- **P uendret — merkeplate bestemmer** — Merkeplate angir P ved **nominell U**; ved lavere U faller faktisk P for fast R.
- **P stiger fordi U synker** — Ved fast R gir lavere U **lavere I og P**, ikke høyere.
- **P kan ikke endres uten cos φ** — Resistiv varmelast (cos φ = 1) endrer P direkte med U; cos φ er irrelevant for denne rene varmeovn-situasjonen.

#### 7. Huskeregel

Fast R + lavere U → **lavere I og P** · symptom: svakere varme.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Fast R», «U faller», «hva skjer med P» — Ohm ved variert spenning.
- **Ord som avslører riktig svar:** «230 V til 210 V», «merkeplate-R», «varmeovn».
- **Distraktorer som ofte lurer:** Merkeplate-P uansett U; P stiger ved lavere U; cos φ som unnskyldning.
- **Slik eliminerer du feil svar:** Fast R + lavere U = lavere P. Strikk «uendret» og «stiger».

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/ohms-lov-praksis` — Ohms lov i praksis  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS15

**Spørsmål:** **Garasje B16** (230 V). Samtidig drift:

| Last | P | cos φ |
|------|:-:|:-:|
| Varmeovn | 2000 W | 1,0 |
| Avtrekksvifte | 400 W | 0,85 |
| LED-armatur | 60 W | 1,0 |

Hva er **Ib** (ca.)?

**Alternativer:**
- 8,7 A — kun ovn teller
- 10,3 A — sum P / U uten cos φ
- 14,5 A — over B16
- ≈ 11,0 A — OK mot B16 (8,7 + 2,0 + 0,3 A)

#### 1. Riktig svar

≈ 11,0 A — OK mot B16 (8,7 + 2,0 + 0,3 A)

#### 2. Hvorfor riktig svar er riktig

Resistive laster med cos φ = 1: **I = P/U**. Ovn: 2000/230 ≈ **8,7 A**. LED: 60/230 ≈ **0,3 A**. Motor/vifte med cos φ = 0,85: **I = P/(U × cos φ) = 400/(230 × 0,85) ≈ 2,0 A**. **Total Ib ≈ 8,7 + 2,0 + 0,3 = 11,0 A** — under **B16 (In = 16 A)**. Feil å summere bare P og dele på U når vifte har cos φ < 1 — da undervurderes motorstrøm.

#### 3. Hva konseptet betyr

**Samtidig belastning** på én kurs krever at montøren **summerer greinstrømmer**, ikke bare effekt uten cos φ. Resistiv last: I = P/U. Motorlast: I = P/(U × cos φ). Dette er grunnleggende **AC-dimensjonering** i Phase 2 — nødvendig når garasje har både ovn og avtrekk.

#### 4. Praktisk eksempel fra elektrikerfaget

Elektriker dimensjonerer **garasje B16** med ovn, vifte og lys. Han regner **11 A total** og velger **B16** med akseptabel margin. Lærling summerer **2460 W / 230 = 10,7 A** uten cos φ på vifte — nesten OK her, men ved lavere cos φ blir feilen kritisk. Montøren dokumenterer samtidighetsantakl i rapport til eier.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **Sum P/U uten cos φ** på motor, eller **telle bare største last** (8,7 A) og ignorere vifte og lys — undervurderer Ib.

#### 6. Hvorfor de andre svarene er feil

- **8,7 A — kun ovn teller** — Vifte og LED bidrar med ca. 2,3 A til; total blir 11 A, ikke 8,7 A.
- **10,3 A — sum P / U uten cos φ** — 2460/230 ≈ 10,7 A ignorerer at vifte trenger høyere I ved cos φ = 0,85; riktig er 11,0 A.
- **14,5 A — over B16** — Matematisk feil; korrekt sum med cos φ gir ca. 11 A, ikke 14,5 A.

#### 7. Huskeregel

Sum Ib på kurs: **resistiv I = P/U** + **motor I = P/(U×cos φ)** — summer greinene.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Tabell med **blandet last**, cos φ varierer — regn hver grein, summer I.
- **Ord som avslører riktig svar:** «samtidig drift», «cos φ = 0,85», «B16», «Ib».
- **Distraktorer som ofte lurer:** Kun ovn; sum P/U; overdrevet høy strøm.
- **Slik eliminerer du feil svar:** Regn ovn 8,7 + vifte 2,0 + LED 0,3 ≈ 11. Sammenlign med B16. Velg 11 A-svaret.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/effekt-energi-virkningsgrad` — Effekt, energi og virkningsgrad  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L3  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS16

**Spørsmål:** **Varmtvannsbereder 2,5 kW** kjører **2 timer per dag**. Hva er **daglig energiforbruk**?

**Alternativer:**
- 5 kWh/dag (2,5 kW × 2 h)
- 2,5 kWh/dag
- 5 kW/dag
- 2500 kWh/dag

#### 1. Riktig svar

5 kWh/dag (2,5 kW × 2 h)

#### 2. Hvorfor riktig svar er riktig

**Energi = effekt × tid**: **E = P × t**. Med **P = 2,5 kW** og **t = 2 h** blir **E = 2,5 × 2 = 5 kWh per dag**. Enheten **kWh** er energi (kW × timer), ikke effekt. Montøren skiller **W/kW** (effekt) fra **kWh** (energi over tid) — sentralt for strømregning og K06.

#### 3. Hva konseptet betyr

**Effekt (P)** sier hvor mye som brukes **nå**. **Energi (E)** sier **totalt forbruk over tid**. Strømregningen fakturerer **kWh**. Bereder som står på 2,5 kW i 2 timer daglig bruker 5 kWh — Phase 2 legger AC-kontekst til Phase 1-formelen.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier spør om **kostnad for bereder**. Montøren leser **2,5 kW**, estimerer **2 t/dag** → **5 kWh/dag** → ca. **150 kWh/mnd**. Lærling svarer «2,5 kWh» og blir korrigert: det er effekt uten tid. Montøren viser at lavere effekt eller kortere tid reduserer kWh.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Blande **kW og kWh** — velge **2,5 kWh** (glemmer tid), **5 kW/dag** (effekt), eller **2500 kWh** (W ikke omregnet til kW).

#### 6. Hvorfor de andre svarene er feil

- **2,5 kWh/dag** — Bare effekt uten å multiplisere med 2 timer; energi krever **P × t**.
- **5 kW/dag** — kW er **effekt**, ikke energi; riktig enhet er kWh.
- **2500 kWh/dag** — 2500 W er ikke omregnet til **2,5 kW**; absurd for boligbereder.

#### 7. Huskeregel

**E = P × t** · **kW × h = kWh** — sjekk enheter.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **kW** + **timer** → **kWh**.
- **Ord som avslører riktig svar:** «2,5 kW», «2 timer per dag», «energiforbruk».
- **Distraktorer som ofte lurer:** Glemme tid; kW i stedet for kWh; W vs kW.
- **Slik eliminerer du feil svar:** Multipliser kW × h. Enhet = kWh.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/effekt-energi-virkningsgrad` — Effekt, energi og virkningsgrad  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L3  
**Kompetansemål:** K06  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS17

**Spørsmål:** **Avtrekksvifte:** merkeplate **P_in = 500 W**, **η = 75 %** (motor). Hva er **mekanisk nyttig effekt P_ut**?

**Alternativer:**
- 500 W — merkeplate er alltid ut
- 375 W (0,75 × 500)
- 625 W
- 75 W

#### 1. Riktig svar

375 W (0,75 × 500)

#### 2. Hvorfor riktig svar er riktig

**Virkningsgrad η = P_ut / P_in**. Med **η = 0,75** og **P_in = 500 W**: **P_ut = 0,75 × 500 = 375 W**. Merkeplate **500 W** er **tilført elektrisk effekt**, ikke mekanisk luftflytting. Resten går til varme og tap i motor.

#### 3. Hva konseptet betyr

**Motor-virkningsgrad** beskriver andel elektrisk effekt som blir **nyttig mekanisk arbeid**. Montøren skiller dette fra **energieffektivitet** (LED vs glød, K06) som handler om lavere P for samme tjeneste.

#### 4. Praktisk eksempel fra elektrikerfaget

Kjøkkenventilasjon: montøren forklarer at **500 W inntak** med **η = 75 %** gir ca. **375 W** mekanisk. Ved strømregning brukes **P_in**. Lærling som tror merkeplate = ut-effekt dimensjonerer feil varme i kapsling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Tro **merkeplate = P_ut**, regne **P_in/η** (625 W), eller velge **75 W** uten regning.

#### 6. Hvorfor de andre svarene er feil

- **500 W — merkeplate er alltid ut** — For motor er merkeplate ofte **P_in**; P_ut = 375 W.
- **625 W** — P_in/η er feil retning — mer ut enn inn er umulig.
- **75 W** — 75 er prosent, ikke watt.

#### 7. Huskeregel

Motor: **P_ut = η × P_in**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «η», «P_in», «mekanisk nyttig effekt».
- **Ord som avslører riktig svar:** «motor», «75 %» — multipliser inn med η.
- **Distraktorer som ofte lurer:** Merkeplate = ut; invertert η.
- **Slik eliminerer du feil svar:** P_ut = 0,75 × 500 = 375.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/effekt-energi-virkningsgrad` — Effekt, energi og virkningsgrad  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L3  
**Kompetansemål:** K06  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS18

**Spørsmål:** Eier vil **senke strømregningen** i stue. Samme **bruktid per dag**. Hvilken anbefaling følger **K06 energieffektivitet**?

**Alternativer:**
- Øk termostat på panelovn
- Bytt B16 til B20 «for sikkerhet»
- Erstatt 60 W glød med 10 W LED der lux-behovet dekkes
- Skru opp effekt på varmeovn for kortere tid

#### 1. Riktig svar

Erstatt 60 W glød med 10 W LED der lux-behovet dekkes

#### 2. Hvorfor riktig svar er riktig

**K06 energieffektivitet** handler om å levere **samme tjeneste med lavere energiforbruk** — ikke om større vern eller mer varme. Når eier vil **senke strømregningen** med **uendret bruktid per dag**, må **P (watt)** ned. **60 W glødlampe → 10 W LED** som dekker samme lux-behov sparer **50 W kontinuerlig** i alle timer lyset er på. Over en måned blir det **merkbar reduksjon i kWh** uten at eier endrer vaner. Dette er produktvalg og rådgivning — ikke kursendring uten lastendring.

#### 3. Hva konseptet betyr

**Energieffektivitet (K06)** skiller seg fra **virkningsgrad η** (motor) og fra **vern-dimensjonering** (In/Ib). Montøren rådgir eier om **lavenergiprodukter** der lux, komfort eller funksjon holdes — lavere **P** over **samme tid t** gir lavere **E = P × t (kWh)**. Strømregningen fakturerer energi over tid, ikke bare effekt «akkurat nå». Derfor er **LED-erstatning** riktig K06-svar, mens «skru opp ovn kortere» ofte øker peak-effekt uten garantert lavere total energi.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren befaring stue: eier klager på **høy strømregning**, men vil beholde **5 timer kveldslys** som i dag. Rommet har **12×60 W glødspotter** = **720 W** i 5 h/dag ≈ **3,6 kWh/dag** bare i lys. Montøren foreslår **10 W LED** med tilsvarende lux — **120 W** totalt ≈ **0,6 kWh/dag**, altså **3 kWh spart per dag**. Han forklarer at **B16 → B20** ikke senker regningen uten lavere last, og at **høyere termostat på panelovn** øker forbruket. Lærlingen noterer: K06 = **lavere P, samme tjeneste, samme tid**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger **vernbytte (B20)** eller **høyere termostat** — det endrer ikke kWh når last og tid er like. ELE3030 tester om du skiller **energieffektivitet** fra **sikkerhetsmargin på vern** og fra **varmere rom = mer energi**.

#### 6. Hvorfor de andre svarene er feil

- **Øk termostat på panelovn** — Mer varme → mer kWh.
- **Bytt B16 til B20** — Endrer ikke forbruk uten lastendring.
- **Skru opp effekt for kortere tid** — Ofte samme/høyere kWh; øker Ib.

#### 7. Huskeregel

Senke kWh: **lavere P × samme tid** — velg effektivere produkter (LED vs glød).

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Senke strømregning», «K06», «samme bruktid», «energieffektivitet».
- **Ord som avslører riktig svar:** «LED vs glød», «lavere P», «samme lux/tjeneste».
- **Distraktorer som ofte lurer:** Vernbytte uten lastendring; mer varme; «kortere tid med høyere effekt».
- **Slik eliminerer du feil svar:** K06 + uendret tid → lavere P. LED erstatter glød når lux dekkes.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/effekt-energi-virkningsgrad` — Effekt, energi og virkningsgrad  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L3  
**Kompetansemål:** K06  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS19

**Spørsmål:** **Kjøkken B20** — oppgaven antar **samtidig** bruk: vannkoker **2200 W**, micro **900 W**, kaffemaskin **1000 W** (cos φ = 1). Hva er **Ib**?

**Alternativer:**
- 13,0 A — OK med stor margin
- 21,7 A — over B20
- 17,8 A — akkurat på grensen uten margin
- ≈ 17,8 A — under B20 men liten margin · informer eier

#### 1. Riktig svar

≈ 17,8 A — under B20 men liten margin · informer eier

#### 2. Hvorfor riktig svar er riktig

Sum **P = 2200 + 900 + 1000 = 4100 W**. Med cos φ = 1: **Ib = 4100/230 ≈ 17,8 A**. **B20** har **In = 20 A** — teknisk under grense, men **liten margin** ved samtidig bruk. Montøren **informerer eier** om ikke å kjøre alt samtidig uten å vite det, eller vurderer oppdeling.

#### 3. Hva konseptet betyr

**Kjøkkenkurser** dimensjoneres for **realistisk samtidighet** — vannkoker + micro + kaffe er klassisk høybelastning. Montøren regner **sum Ib**, sammenligner med **In**, og vurderer **margin** — ikke bare «under grense = alltid OK».

#### 4. Praktisk eksempel fra elektrikerfaget

Nytt kjøkken: montøren legger **B20 dedikert** med **4100 W samtidig** i dokumentasjon. Ved befaring viser han eier at **17,8 A** er nær **20 A** — kort overlast kan utløse vern. Anbefaler **separate kurser** for komfyr vs. småapparater ved rehab.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge **13 A** (regner feil sum), **21,7 A** (5000 W-feil), eller «akkurat på grensen» uten **informer eier**-nyansen.

#### 6. Hvorfor de andre svarene er feil

- **13,0 A** — Tilsvarer ca. 3000 W, ikke 4100 W sum.
- **21,7 A — over B20** — 21,7 A = 5000 W; oppgaven har 4100 W → 17,8 A.
- **17,8 A — akkurat på grensen uten margin** — 17,8 < 20 A; riktig svar inkluderer **liten margin** og **informere eier**.

#### 7. Huskeregel

Kjøkken sum: **Ib = ΣP / U** (cos φ = 1) — sjekk margin mot **In**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Flere apparater, **samtidig**, **B20** — sum og margin.
- **Ord som avslører riktig svar:** «4100 W», «17,8 A», «liten margin».
- **Distraktorer som ofte lurer:** Feil sum; 5000 W-tall; «på grensen» uten eier-info.
- **Slik eliminerer du feil svar:** 4100/230 ≈ 17,8. Under 20 A med liten margin.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/effekt-energi-virkningsgrad` — Effekt, energi og virkningsgrad  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L3  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS20

**Spørsmål:** **Panelovn kontor 1,8 kW, 230 V AC** (cos φ = 1) står på **3,5 timer** en dag. Eier spør: «Hvor mye **energi (kWh)** gikk det med?»

**Alternativer:**
- 6,3 kWh (1,8 kW × 3,5 h)
- 1,8 kWh — effekt og energi er det samme
- 6300 kWh — watt ble ikke omregnet til kilowatt
- 5,4 kWh — regnet 1,8 × 3 timer uten desimal

#### 1. Riktig svar

6,3 kWh (1,8 kW × 3,5 h)

#### 2. Hvorfor riktig svar er riktig

**E = P × t = 1,8 kW × 3,5 h = 6,3 kWh**. Panelovn er allerede i **kW** på merkeplate — multipliser med **timer** for energi. cos φ = 1 for ren varme; AC-kontekst endrer ikke energiformelen.

#### 3. Hva konseptet betyr

**kWh** måler **energi brukt over tid**, ikke momentan effekt. Montøren omregner for eier som spør om «hvor mye strøm gikk med» — ofte mener de **kWh på regningen**, ikke ampere.

#### 4. Praktisk eksempel fra elektrikerfaget

Kontor med **1,8 kW panelovn** på **3,5 h** en kald dag. Montøren svarer **6,3 kWh** og sammenligner med **daglig snitt** for å vurdere om termostat er for høy. Lærling sier «1,8 kWh» — blander effekt og energi.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **1,8 kWh** (glemmer tid), **5,4 kWh** (rundet 3,5 h til 3), **6300 kWh** (kW vs W).

#### 6. Hvorfor de andre svarene er feil

- **1,8 kWh** — Effekt uten tid; energi krever **× timer**.
- **6300 kWh** — 1,8 kW, ikke 1800 W direkte × h uten enhetssjekk gir absurd tall.
- **5,4 kWh** — 1,8 × 3 = 5,4; oppgaven sier **3,5 timer**.

#### 7. Huskeregel

**kWh = kW × timer** — bruk desimal tid (3,5 h).

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **kW** + **timer** (desimal) → kWh.
- **Ord som avslører riktig svar:** «1,8 kW», «3,5 timer», «energi».
- **Distraktorer som ofte lurer:** Effekt = energi; avrundet tid; W-feil.
- **Slik eliminerer du feil svar:** 1,8 × 3,5 = 6,3 kWh.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/effekt-energi-virkningsgrad` — Effekt, energi og virkningsgrad  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L3  
**Kompetansemål:** K06  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS21

**Spørsmål:** Hva er **virkningsgrad η** for **motor**?

**Alternativer:**
- Lysutbytte i lumen per watt
- η = P_ut / P_in
- η = P_in / P_ut
- η = kWh per måned

#### 1. Riktig svar

η = P_ut / P_in

#### 2. Hvorfor riktig svar er riktig

**Virkningsgrad** for motor defineres som **forholdet mellom nyttig mekanisk effekt ut og elektrisk effekt inn**: **η = P_ut / P_in**. Verdi mellom 0 og 1 (eller 0–100 %). **P_ut** er det viften/pumpen leverer; **P_in** er det nettet må levere.

#### 3. Hva konseptet betyr

η beskriver **tap i motor** — varme, friksjon, magnetiske tap. Montøren bruker det ved tolkning av merkeplate og ved sammenligning av motorer. **Ikke** det samme som **lumen/W** (lys) eller **kWh/mnd** (forbruk over tid).

#### 4. Praktisk eksempel fra elektrikerfaget

Ved valg av **avtrekksvifte** sammenligner montøren to modeller: samme **P_in**, ulik **η** — høyere η gir mer luft for samme strømregning. Lærling blander med **LED lumen/W** — annet fagbegrep (K06 lys, ikke motor-η).

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **η = P_in/P_ut** (invertert), eller velge **lumen/W** eller **kWh** — feil begrep.

#### 6. Hvorfor de andre svarene er feil

- **Lysutbytte i lumen per watt** — Gjelder **belysning**, ikke motor-virkningsgrad.
- **η = P_in / P_ut** — Invertert; η kan ikke overstige 1 for normal motor.
- **η = kWh per måned** — Forbruk over tid, ikke virkningsgrad.

#### 7. Huskeregel

Motor-η: **ut delt inn** — **η = P_ut / P_in**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «motor», «virkningsgrad η» — definisjon.
- **Ord som avslører riktig svar:** «P_ut», «P_in» — ut/inn.
- **Distraktorer som ofte lurer:** Invertert forhold; lys; kWh.
- **Slik eliminerer du feil svar:** Motor → η = P_ut/P_in.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/effekt-energi-virkningsgrad` — Effekt, energi og virkningsgrad  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L3  
**Kompetansemål:** K06  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS22

**Spørsmål:** Ny **komfyr** merket **11 kW, 400 V 3~**, cos φ ≈ 1. Hva er **fase-strøm I** (ca.)?

**Alternativer:**
- 47,8 A
- 27,5 A
- ≈ 15,9 A (11000 / (1,73 × 400))
- 11 A

#### 1. Riktig svar

≈ 15,9 A (11000 / (1,73 × 400))

#### 2. Hvorfor riktig svar er riktig

Trefase aktiv effekt: **I = P / (√3 × U_L-L × cos φ)**. Med **P = 11 000 W**, **U = 400 V L–L**, **cos φ ≈ 1**: **I = 11000 / (1,73 × 400) ≈ 15,9 A** per fase. **230 V** i nevneren (47,8 A) er klassisk **enfase-feil** på trefase merkeplate.

#### 3. Hva konseptet betyr

**400 V 3~** betyr **tre faser** mellom **L1–L2–L3** med **400 V L–L** — ikke 230 V stikk. Strømmen **deles** over tre faser via √3, så fase-strøm blir **lavere** enn tilsvarende enfase ved samme effekt. Montøren leser merkeplate **3~** før formelvalg.

#### 4. Praktisk eksempel fra elektrikerfaget

Ny **11 kW komfyr** til **400 V 3~**. Montøren regner **≈ 16 A** og velger **3-pol vern** i riktig størrelse — ikke **B50** som lærlingen foreslo med 230 V-regning. Kabel og vern dimensjoneres fra **korrekt fase-strøm**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **I = P/230** på **400 V 3~** merkeplate → **47,8 A** — dobbelt feil (enfase + feil U).

#### 6. Hvorfor de andre svarene er feil

- **47,8 A** — 11000/230; bruker **230 V enfase** på **400 V trefase**.
- **27,5 A** — 11000/400 uten **√3**; undervurderer ikke trefasefordeling korrekt.
- **11 A** — Tall fra **11 kW** uten regning; ikke fase-strøm.

#### 7. Huskeregel

**400 V 3~**: **I = P / (1,73 × 400 × cos φ)**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «400 V 3~», «kW» — trefaseformel med √3.
- **Ord som avslører riktig svar:** «3~», «400 V», «fase-strøm».
- **Distraktorer som ofte lurer:** 230 V; uten √3; 11 A.
- **Slik eliminerer du feil svar:** 11000/(1,73×400) ≈ 15,9 A.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/enfase-trefase` — Enfase og trefase  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS23

**Spørsmål:** Lærling regner **11 kW komfyr** med **I = 11000 / 230 = 47,8 A** og konkluderer **B50**. Merkeplate sier **400 V 3~**. Hva er feilen?

**Alternativer:**
- cos φ må være 0,8
- 11 kW er for lite for trefase
- √3 skal multipliseres med U, ikke brukes som spenning
- Feil spenning — skal bruke **400 V L–L** og **√3** i trefaseformel

#### 1. Riktig svar

Feil spenning — skal bruke **400 V L–L** og **√3** i trefaseformel

#### 2. Hvorfor riktig svar er riktig

**400 V 3~** krever **I = P/(√3 × U_L-L × cos φ) ≈ 15,9 A** — ikke **P/230**. Lærlingen behandler trefase komfyr som **enfase stikk**, får **47,8 A** og **feil B50** — i virkelighet **ca. 16 A** og helt annen vernvurdering.

#### 3. Hva konseptet betyr

**Merkeplate er kontrakt** for formelvalg: **230 V 1~** vs **400 V 3~** avgjør om √3 og hvilken spenning. Feil tolkning gir **overdimensjonert vern og kabel** (dyrt) eller motsatt **undervurdering** i andre tilfeller.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren retter lærling: «**3~ og 400 V** — da er det **15,9 A**, ikke 48 A. B50 er absurd for 11 kW komfyr.» Dokumenterer riktig Ib i samsvarsbrev. Eier sparer unødig tykk kabel hvis feilen oppdages tidlig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **230 V på alt** — ELE3030 tester om du leser **3~** og **400 V** før regning.

#### 6. Hvorfor de andre svarene er feil

- **cos φ må være 0,8** — cos φ endrer tallet, men **hovedfeilen** er **230 V uten √3** på trefase.
- **11 kW er for lite for trefase** — 11 kW er normalt for komfyr **400 V 3~**.
- **√3 skal multipliseres med U** — Halv-riktig meta; oppgaven spør om **feil spenning + trefaseformel**, ikke isolert √3-regel.

#### 7. Huskeregel

Se merkeplate: **3~ + 400 V** → **√3** og **400 V L–L** — aldri 230 V alene.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Lærling-feil med **230** på **400 V 3~** — identifiser spenningsfeil.
- **Ord som avslører riktig svar:** «400 V 3~», «47,8 A», «B50» — feil kategori.
- **Distraktorer som ofte lurer:** cos φ-snarvei; «for lite kW».
- **Slik eliminerer du feil svar:** Hovedfeil = 230 V på trefase. Velg 400 V + √3.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/enfase-trefase` — Enfase og trefase  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS24

**Spørsmål:** **Enfase panelovn 5000 W, 230 V** (cos φ = 1). Hvilken **Ib** er riktig?

**Alternativer:**
- ≈ 21,7 A (5000/230)
- 4,3 A
- 15,9 A
- 32 A uten regning

#### 1. Riktig svar

≈ 21,7 A (5000/230)

#### 2. Hvorfor riktig svar er riktig

Enfase resistiv: **I = P/U = 5000/230 ≈ 21,7 A**. **5000 W** på **230 V L–N** er **høy belastning** — krever **B25 eller dedikert kurs**, ikke standard B16. Oppgaven tester **ren enfase I-beregning** før vern/Iz-detaljer i andre moduler.

#### 3. Hva konseptet betyr

**Enfase 230 V** bruker **P/U** uten √3. **5 kW** er typisk **garasje/boligovn** som **ikke** kan deles med annen stor last på **B16**. Montøren kjenner **typiske Ib-grenser** for standard vern.

#### 4. Praktisk eksempel fra elektrikerfaget

**5000 W garasjeovn** på **230 V**: montøren regner **21,7 A**, legger **egen kurs B25** (eller B32 avhengig av tabell) — ikke **B16** med annen last. Lærling som svarer **15,9 A** har brukt trefaseformel på enfase.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **√3** på **enfase 230 V**, eller **32 A uten regning**.

#### 6. Hvorfor de andre svarene er feil

- **4,3 A** — Trefase 3000 W-nivå; feil kategori for 5000 W enfase.
- **15,9 A** — 11 kW trefase-resultat; ikke enfase 5 kW.
- **32 A uten regning** — Gjetning; riktig regning gir 21,7 A.

#### 7. Huskeregel

Enfase cos φ = 1: **I = P/U** — 5 kW @ 230 V ≈ **22 A**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «230 V», «enfase», «5000 W» — P/U.
- **Ord som avslører riktig svar:** «panelovn», «230 V», ingen «3~».
- **Distraktorer som ofte lurer:** Trefase-tall; gjetning 32 A.
- **Slik eliminerer du feil svar:** 5000/230 ≈ 21,7 A.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/enfase-trefase` — Enfase og trefase  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS25

**Spørsmål:** **3000 W last**, cos φ = 1. Sammenlign **enfase 230 V** og **trefase 400 V L–L**. Hva er riktig **I per fase/leiter**?

**Alternativer:**
- Begge gir 13 A
- Enfase ≈ 13,0 A · Trefase ≈ 4,3 A per fase
- Trefase gir høyere I alltid
- Enfase ≈ 4,3 A · trefase ≈ 13 A

#### 1. Riktig svar

Enfase ≈ 13,0 A · Trefase ≈ 4,3 A per fase

#### 2. Hvorfor riktig svar er riktig

**Enfase:** 3000/230 ≈ **13,0 A** i én leder. **Trefase:** 3000/(1,73×400) ≈ **4,3 A per fase**. **Samme P** — **lavere fase-strøm på trefase** fordi effekten fordeles over tre faser med √3-sammenheng.

#### 3. Hva konseptet betyr

Sammenligning viser **hvorfor industri og store laster bruker trefase** — mindre strøm per leder ved samme effekt. Montøren forstår at **3000 W på 230 V** belaster **én fase** tungt, mens **400 V 3~** sprer lasten.

#### 4. Praktisk eksempel fra elektrikerfaget

Verksted vurderer **3 kW maskin**: enfase krever **13 A** fra **én fase** i tavle; trefase **4,3 A per fase** — lettere for balanse og kabel. Montøren forklarer eier **hvorfor 400 V 3~** er valgt på ny maskin.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **Bytte om** enfase/trefase-tall, eller tro **trefase alltid gir høyere I**.

#### 6. Hvorfor de andre svarene er feil

- **Begge gir 13 A** — Trefase gir **4,3 A**, ikke 13 A.
- **Trefase gir høyere I alltid** — Motsatt ved samme P; trefase gir **lavere fase-strøm**.
- **Enfase ≈ 4,3 A · trefase ≈ 13 A** — **Byttet om** — klassisk distraktor.

#### 7. Huskeregel

Samme P: **enfase høyere I** · **trefase lavere I per fase** (√3).

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **Sammenligning** 230 V vs 400 V 3~ — regn begge.
- **Ord som avslører riktig svar:** «3000 W», «per fase», «L–L».
- **Distraktorer som ofte lurer:** Byttet om; «alltid høyere».
- **Slik eliminerer du feil svar:** 3000/230≈13; 3000/(1,73×400)≈4,3.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/enfase-trefase` — Enfase og trefase  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS26

**Spørsmål:** Montøren skal måle spenning på **vanlig stikkontakt i stue** (enfase). Hvilket **målepunkt og spenning** er riktig for **beregning av stikk-last**?

**Alternativer:**
- L–L **400 V**
- L–PE jordingsberegning
- L–N ≈ 230 V AC
- N–PE for å finne Ib

#### 1. Riktig svar

L–N ≈ 230 V AC

#### 2. Hvorfor riktig svar er riktig

**Enfase stikk** i bolig er **L + N** med **ca. 230 V AC** mellom **L–N**. Dette er spenningen i **P = U × I** og **I = P/U** for stikk-last. **400 V L–L** er **mellom faser** i trefase — ikke stikk. **N–PE** og **L–PE Zs** hører til **jording/måling** — ikke grunnleggende Ib for stikk.

#### 3. Hva konseptet betyr

Riktig **målepunkt** sikrer riktig **dimensjonering**. Montøren som måler **400 V** på stikk (hvis mulig feiltilkobling) eller bruker **jordingsmål** for strømberegning blander **moduler**. Stikk-last = **230 V L–N enfase**.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal beregne **Ib for 2000 W stikkovn**: bruker **230 V L–N** → **8,7 A**. Lærling måler **L–L** i feil trinn og får **400 V** — feil kontekst. **N–PE** brukes ved **jordfeil-feilsøking**, ikke P/U på ovn.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **400 V på stikk** eller **Zs/N–PE** når oppgaven er **enfase stikk-last**.

#### 6. Hvorfor de andre svarene er feil

- **L–L 400 V** — Trefase spenning; **stikk er enfase L–N ~230 V**.
- **L–PE jordingsberegning** — Zs/jording — annen modul.
- **N–PE for å finne Ib** — N–PE gir **ikke Ib**; strøm kommer fra **P/U** med **L–N**.

#### 7. Huskeregel

Stikk = **L–N ≈ 230 V AC** for P og I.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «stikkontakt», «enfase», «stikk-last».
- **Ord som avslører riktig svar:** «230 V», «L–N», «stue stikk».
- **Distraktorer som ofte lurer:** 400 V; jord/Zs; N–PE.
- **Slik eliminerer du feil svar:** Enfase stikk → L–N 230 V.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/enfase-trefase` — Enfase og trefase  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS27

**Spørsmål:** Symmetrisk **trefase** aktiv effekt (ELE3030). Hvilken formel er riktig?

**Alternativer:**
- P = 3 × U × I
- P = U × I / √3
- P = 400 × I (uten cos φ)
- P = √3 × U_L-L × I × cos φ

#### 1. Riktig svar

P = √3 × U_L-L × I × cos φ

#### 2. Hvorfor riktig svar er riktig

Standard **trefase aktiv effekt** (symmetrisk): **P = √3 × U_L-L × I × cos φ**, der **U** er **spenning linje–linje (400 V)** og **I** er **fase-/linjestrøm**. **P = 3×U×I** uten definisjon av U (fase vs linje) er tvetydig/feil på ELE3030. **cos φ** må være med for motorlast.

#### 3. Hva konseptet betyr

Formelen kobler **400 V nett**, **fase-strøm** og **aktiv effekt** for dimensjonering. Montøren gjenkjenner den fra merkeplate **3~** og bruker **1,73** som √3. Uten cos φ for motor gir feil P og Ib.

#### 4. Praktisk eksempel fra elektrikerfaget

**Kompressor 400 V 3~**: montøren leser **I** og **cos φ**, regner **P** eller omvendt med **√3 × 400**. Lærling bruker **P = 400 × I** uten √3 og cos φ — feil for alt unntatt ren resistiv tilfeldighet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **P = 3UI** uten L–L, **P = UI/√3** (invertert), **uten cos φ** på motor.

#### 6. Hvorfor de andre svarene er feil

- **P = 3 × U × I** — Mangler **√3** og klar **U_L-L**-definisjon; feil standardformel.
- **P = U × I / √3** — **Invertert** — gir for lav P.
- **P = 400 × I (uten cos φ)** — Mangler **√3** og **cos φ**; ufullstendig.

#### 7. Huskeregel

Trefase P: **√3 × U_L-L × I × cos φ** — U er **400 V L–L**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «symmetrisk trefase», «aktiv effekt», «ELE3030».
- **Ord som avslører riktig svar:** «√3», «U_L-L», «cos φ».
- **Distraktorer som ofte lurer:** 3UI; delt på √3; uten cos φ.
- **Slik eliminerer du feil svar:** Velg formel med **√3 × U_L-L × I × cos φ**.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/enfase-trefase` — Enfase og trefase  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS28

**Spørsmål:** Hva er **√3** avrundet brukt på ELE3030?

**Alternativer:**
- ≈ 1,73
- 1,41
- 2,00
- 3,00

#### 1. Riktig svar

≈ 1,73

#### 2. Hvorfor riktig svar er riktig

**√3 ≈ 1,732** avrundes til **1,73** i all **trefase-regning** på ELE3030 — i **I = P/(√3×U×cos φ)** og **P = √3×U×I×cos φ** når **U** er **linje–linje (L–L)** og **P** er **total aktiv effekt**. Konstanten kommer fra geometrien i et symmetrisk trefasesystem, ikke fra «tre faser = tallet 3». **1,41 ≈ √2** brukes til **RMS–topp** på enfase AC (230 V → ~325 V), **ikke** i trefase strøm- og effektformler. Montøren må ha **1,73** i hode eller på formelark — det er standard avrunding på sensor.

#### 3. Hva konseptet betyr

**√3** oppstår fordi de tre fasene er **120°** forskjøvet — summen av tre sinusbølger gir annen forbindelse mellom **fase-strøm**, **linje-spenning** og **total effekt** enn i enfase. Montøren trenger ikke utlede beviset, men **må skille √3 (trefase) fra √2 (RMS/topp)** og fra distraktoren **3,0** («tre faser»). Feil konstant gir **feil Ib** — og dermed feil vern- og kabelvurdering på **400 V 3~**-utstyr som komfyr, kompressor og varmepumpe.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren dimensjonerer **11 kW komfyr, 400 V 3~**, cos φ ≈ 1: **I = 11000 / (1,73 × 400) ≈ 15,9 A** per fase — han bruker **1,73**, ikke **1,41** fra RMS-topp og ikke **11000/230**. Lærling som regner **47,8 A** har brukt **enfase-spenning** på **trefase merkeplate** — klassisk felt- og eksamen-feil. Ved **5500 W motor 400 V 3~, cos φ 0,85** blir nevneren **1,73 × 400 × 0,85 ≈ 588** og **I ≈ 9,4 A** — igjen med **√3 ≈ 1,73**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **√2 (1,41)** fra RMS-topp brukes i trefase — gir systematisk feil strøm. Like feil: **3,0** fordi oppgaven sier «tre faser», eller **2,00** uten faglig grunn. Sensor forventer **1,73** når formelen inneholder **√3**.

#### 6. Hvorfor de andre svarene er feil

- **1,41** — **√2** — RMS/topp AC, ikke trefase.
- **2,00** — Ingen standard rolle i disse formlene.
- **3,00** — «Tre faser» ≠ tallet 3 i formelen; **√3 ≈ 1,73**.

#### 7. Huskeregel

Trefase: **√3 ≈ 1,73** · RMS-topp: **√2 ≈ 1,41** — ikke bytt om.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «√3 avrundet», «ELE3030», «trefase», «400 V 3~», formel med **√3**.
- **Ord som avslører riktig svar:** «1,73»; distraktor **1,41** (= √2) og **3,00** (= «tre faser»-feil).
- **Distraktorer som ofte lurer:** √2 fra enfase RMS; tallet 3; tilfeldig 2,00.
- **Slik eliminerer du feil svar:** Trefase i formel → **1,73**. Enfase RMS-topp → **1,41** — annet spørsmål.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/enfase-trefase` — Enfase og trefase  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS29

**Spørsmål:** **Avtrekksvifte 230 V:** merkeplate **P = 1500 W**, **cos φ = 0,8**. Hva er **Ib**?

**Alternativer:**
- 6,5 A (P/U uten cos φ)
- ≈ 8,2 A (1500 / (230 × 0,8))
- 10,0 A
- 4,1 A

#### 1. Riktig svar

≈ 8,2 A (1500 / (230 × 0,8))

#### 2. Hvorfor riktig svar er riktig

Motor/vifte: **I = P / (U × cos φ) = 1500 / (230 × 0,8) ≈ 8,2 A**. **P/U uten cos φ** gir **6,5 A** — **undervurdering** som kan gi for lite vern og overlast. cos φ = 0,8 betyr at **tilsynelatende effekt S** er høyere enn **P** for samme strømbehov.

#### 3. Hva konseptet betyr

**cos φ** kobler **aktiv effekt P** (det som gjør arbeid) til **strøm I**. Lavere cos φ → **høyere I** ved samme P. Montøren **må lese cos φ** på merkeplate for motorer og ventilasjon — ikke anta 1,0.

#### 4. Praktisk eksempel fra elektrikerfaget

Kjøkken **1500 W vifte**, cos φ **0,8**: montøren dimensjonerer for **8,2 A**, ikke **6,5 A**. Ved **B10** (10 A) er margin liten — vurder **B13/B16**. Lærling som ignorerer cos φ risikerer **varmt vern** ved drift.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **I = P/U** på motor — **6,5 A** distraktor er bevisst feil.

#### 6. Hvorfor de andre svarene er feil

- **6,5 A (P/U uten cos φ)** — Glemmer cos φ; undervurderer med ca. 26 %.
- **10,0 A** — Overdimensjon uten regningsgrunnlag fra oppgaven.
- **4,1 A** — Halvering/feil; ikke 1500/(230×0,8).

#### 7. Huskeregel

Motor Ib: **I = P / (U × cos φ)** — aldri P/U alene.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «cos φ = 0,8», motor/vifte, **P og U gitt**.
- **Ord som avslører riktig svar:** «1500 W», «0,8» — del på **U×cos φ**.
- **Distraktorer som ofte lurer:** 6,5 A uten cos φ.
- **Slik eliminerer du feil svar:** 1500/(230×0,8) ≈ 8,2 A.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/cos-fi-reaktiv-effekt` — Cos φ og reaktiv effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS30

**Spørsmål:** To laster: **ovn P = 2300 W, cos φ = 1** og **motor P = 2300 W, cos φ = 0,75** — begge **230 V**. Hvilken har **høyest strøm**?

**Alternativer:**
- Ovnen
- Lik strøm — samme P
- Motoren (I ≈ 13,3 A vs. ovn ≈ 10,0 A)
- Kan ikke sammenlignes uten Q-regning

#### 1. Riktig svar

Motoren (I ≈ 13,3 A vs. ovn ≈ 10,0 A)

#### 2. Hvorfor riktig svar er riktig

Ovn: **I = 2300/230 = 10,0 A**. Motor: **I = 2300/(230×0,75) ≈ 13,3 A**. **Samme P**, men **lavere cos φ** på motor → **høyere I**. Dette er ren **Ib-formel** — ikke avansert Q-regning nødvendig for sammenligning.

#### 3. Hva konseptet betyr

**cos φ** påvirker **strøm** ved samme aktiv effekt. Montøren forstår at **2300 W motor** trenger **tykkere kabel/ større vern** enn **2300 W ovn** — viktig ved valg av **samme kurs** (feil!).

#### 4. Praktisk eksempel fra elektrikerfaget

Garage med **2300 W ovn** og **2300 W kompressor** (cos φ 0,75): montøren summerer **10 + 13,3 ≈ 23,3 A**, ikke **20 A** som «samme effekt»-intuisjon tilsier. Separate kurser anbefales.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «**Samme P = samme I**» — ignorerer cos φ.

#### 6. Hvorfor de andre svarene er feil

- **Ovnen** — Ovn har **lavere I** (10 A) ved cos φ = 1.
- **Lik strøm — samme P** — Feil; cos φ skiller dem.
- **Kan ikke sammenlignes uten Q-regning** — **I = P/(U×cos φ)** er nok her.

#### 7. Huskeregel

Samme P: **lavere cos φ → høyere I**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** To laster, **samme P**, **ulik cos φ** — sammenlign I.
- **Ord som avslører riktig svar:** «0,75» vs «1,0», «høyest strøm».
- **Distraktorer som ofte lurer:** Samme P = samme I.
- **Slik eliminerer du feil svar:** Regn begge I; motor høyest.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/cos-fi-reaktiv-effekt` — Cos φ og reaktiv effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS31

**Spørsmål:** Målt på **230 V enfase-last:** **I = 10 A**, **P = 2000 W**. Hva er **cos φ** (ca.)?

**Alternativer:**
- 1,00
- 0,50
- 0,75
- ≈ 0,87 (P/S = 2000/2300)

#### 1. Riktig svar

≈ 0,87 (P/S = 2000/2300)

#### 2. Hvorfor riktig svar er riktig

**S = U × I = 230 × 10 = 2300 VA**. **cos φ = P/S = 2000/2300 ≈ 0,87**. Aktiv effekt **P** er mindre enn **S** fordi lasten har **reaktiv komponent** — typisk motor eller spole, ikke ren ovn.

#### 3. Hva konseptet betyr

**cos φ** måler **hvor mye av S som er aktiv P**. Ved **cos φ = 1** ville **P = 2300 W**. Målt **2000 W** viser **cos φ < 1**. Montøren bruker **P, U, I** fra felt til å estimere cos φ ved feilsøking.

#### 4. Praktisk eksempel fra elektrikerfaget

Verksted **230 V motor**: clamp **I = 10 A**, wattmeter **P = 2000 W**. Montøren regner **cos φ ≈ 0,87** — akseptabelt for mange motorer. Ved **cos φ = 0,5** (distraktor) ville **P = 1150 W** — stemmer ikke med måling.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **cos φ = 1** fordi **U og I** er kjent — glemmer at **P < U×I**.

#### 6. Hvorfor de andre svarene er feil

- **1,00** — Krever **P = 2300 W**; oppgaven har **2000 W**.
- **0,50** — P/S = 0,5 → P = 1150 W; stemmer ikke.
- **0,75** — P/S = 0,75 → P = 1725 W; for lavt.

#### 7. Huskeregel

**cos φ = P / (U × I)** — regn **S = UI** først.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **P, U, I** gitt — finn cos φ.
- **Ord som avslører riktig svar:** «2000 W», «10 A», «230 V».
- **Distraktorer som ofte lurer:** cos φ = 1 automatisk.
- **Slik eliminerer du feil svar:** S = 2300; 2000/2300 ≈ 0,87.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/cos-fi-reaktiv-effekt` — Cos φ og reaktiv effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS32

**Spørsmål:** Garagekurs dimensjonert med **Ib = P/U** (cos φ = 1) for **kompressor P = 4000 W, cos φ = 0,85**. Hva skjedde?

**Alternativer:**
- Ib er undervurdert — reell I ≈ 4000/(230×0,85) ≈ 20,5 A, ikke ≈ 17,4 A
- Beregningen er alltid konservativ — trygg margin
- Strømmen blir lavere enn beregnet
- cos φ påvirker ikke Ib på motor

#### 1. Riktig svar

Ib er undervurdert — reell I ≈ 4000/(230×0,85) ≈ 20,5 A, ikke ≈ 17,4 A

#### 2. Hvorfor riktig svar er riktig

**P/U** med cos φ = 1 antatt: **4000/230 ≈ 17,4 A**. **Riktig motor**: **4000/(230×0,85) ≈ 20,5 A** — **ca. 3 A høyere**. **B16 (16 A)** eller **B20** valgt på 17,4 A er **for lite** — vern kan løse ved drift, kabel varmes.

#### 3. Hva konseptet betyr

**Anta cos φ = 1 på motor** er **klassisk dimensjoneringsfeil**. Reell strøm følger **cos φ på merkeplate**. Montøren leser **alltid cos φ** for motor/kompressor — kondensatorbank er utenfor pensum, men **riktig Ib-regning** er ikke.

#### 4. Praktisk eksempel fra elektrikerfaget

Garage **4000 W kompressor**, cos φ **0,85**: montøren oppdager **B16** valgt med **17,4 A-beregning**. Oppgraderer til **B25** etter **20,5 A** reell Ib. Eier informeres om **startstrøm** (utover ren regning) i praksis.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Tro beregning er **«konservativ»** eller at **cos φ ikke påvirker Ib** — motsatt for motor.

#### 6. Hvorfor de andre svarene er feil

- **Beregningen er alltid konservativ** — **Undervurdering** er **ikke** konservativ — det er **farlig**.
- **Strømmen blir lavere enn beregnet** — Reell I er **høyere** når cos φ < 1 brukes riktig.
- **cos φ påvirker ikke Ib på motor** — **Direkte feil** — cos φ er i **I = P/(U×cos φ)**.

#### 7. Huskeregel

Motor/kompressor: **aldri anta cos φ = 1** uten merkeplate.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Dimensjonert med P/U», «kompressor», **cos φ gitt**.
- **Ord som avslører riktig svar:** «undervurdert», «20,5 A vs 17,4 A».
- **Distraktorer som ofte lurer:** Konservativ; cos φ irrelevant.
- **Slik eliminerer du feil svar:** Regn med cos φ 0,85 → høyere I → undervurdert.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/cos-fi-reaktiv-effekt` — Cos φ og reaktiv effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS33

**Spørsmål:** Hva er **tilsynelatende effekt S** (enfase)?

**Alternativer:**
- S = P × cos φ
- S = U × I (VA)
- S = Q / U
- S = kWh per time

#### 1. Riktig svar

S = U × I (VA)

#### 2. Hvorfor riktig svar er riktig

Enfase **tilsynelatende effekt**: **S = U × I**, enhet **VA** (volt-ampere). **Aktiv effekt**: **P = S × cos φ** (watt). **S = P × cos φ** er **feil** — inverterer forholdet. Montøren skiller **VA** og **W** på merkeplate og måler.

#### 3. Hva konseptet betyr

**S** beskriver **total «strømleveranse»** fra nett — både aktiv og reaktiv del. **P** er den delen som blir **nyttig arbeid/varme**. Uten **S** kan man ikke finne **cos φ = P/S**. Eksamen tester **enheter**: VA vs W vs kWh.

#### 4. Praktisk eksempel fra elektrikerfaget

Motor **U = 230 V**, **I = 10 A**: montøren regner **S = 2300 VA**. Med **P = 2000 W** blir **cos φ = 2000/2300**. Lærling som sier **S = P × cos φ** får **1600** — feil størrelsesorden og enhet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **S = P × cos φ** eller **kWh/time** — feil formel/enhet.

#### 6. Hvorfor de andre svarene er feil

- **S = P × cos φ** — Feil; riktig er **P = S × cos φ**.
- **S = Q / U** — Ikke standard definisjon for S på dette nivået.
- **S = kWh per time** — kWh/time ≈ **kW (P)**, ikke **S i VA**.

#### 7. Huskeregel

Enfase: **S = U × I (VA)** · **P = S × cos φ (W)**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Definisjon **S**, **enfase**, **enhet VA**.
- **Ord som avslører riktig svar:** «tilsynelatende effekt», «VA».
- **Distraktorer som ofte lurer:** P×cos φ; kWh.
- **Slik eliminerer du feil svar:** S = UI → velg VA-svaret.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/cos-fi-reaktiv-effekt` — Cos φ og reaktiv effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS34

**Spørsmål:** Hva er riktig om **reaktiv effekt Q** og **strømregning (kWh)**?

**Alternativer:**
- Q vises direkte på strømmåleren som kWh
- cos φ = 0 er målet for alle anlegg
- kWh forbruk følger aktiv effekt P — Q påvirker I/S, ikke kWh direkte
- Q erstatter P i P = U × I

#### 1. Riktig svar

kWh forbruk følger aktiv effekt P — Q påvirker I/S, ikke kWh direkte

#### 2. Hvorfor riktig svar er riktig

**Strømregning (kWh)** måler **aktiv energi** over tid — **E = P × t**. **Reaktiv effekt Q** påvirker **strøm I** og **S = UI**, men **faktureres ikke som kWh** på standard husstandsmåler (simplified pensum). **cos φ nær 1** er mål — **cos φ = 0** er teoretisk ekstrem distraktor.

#### 3. Hva konseptet betyr

Montøren skiller **hva strømselskapet fakturerer** (kWh fra **P**) fra **høyere strøm** pga. **Q** (dimensjonering, varme i kabel). Motor med lav cos φ kan ha **høy I** uten proporsjonalt høyere **kWh** — avhenger av **P**, ikke Q alene.

#### 4. Praktisk eksempel fra elektrikerfaget

Garage **kompressor** med **cos φ 0,85**: montøren dimensjonerer kabel for **høy I**, forklarer eier at **kWh** følger **faktisk P (watt)** på wattmeter — **Q** er grunn til at **sikring** må dimensjoneres for **I**, ikke bare P/U.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Tro **Q vises som kWh** på måler, eller **cos φ = 0** er best.

#### 6. Hvorfor de andre svarene er feil

- **Q vises direkte på strømmåleren som kWh** — Standard måler viser **kWh (aktiv energi)**, ikke Q direkte.
- **cos φ = 0 er målet for alle anlegg** — **cos φ nær 1** er effektivt; 0 er teoretisk, ikke mål.
- **Q erstatter P i P = U × I** — **P = U × I × cos φ** (aktiv); Q er **separat** reaktiv komponent.

#### 7. Huskeregel

**kWh følger P** · **Q driver I/S** — dimensjoner for **I**, regn kWh på **P**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **Q vs kWh** — hva påvirker hva.
- **Ord som avslører riktig svar:** «strømregning», «kWh», «reaktiv».
- **Distraktorer som ofte lurer:** Q = kWh; cos φ = 0 mål.
- **Slik eliminerer du feil svar:** kWh = P×t; Q påvirker I, ikke kWh direkte.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/cos-fi-reaktiv-effekt` — Cos φ og reaktiv effekt  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS35

**Spørsmål:** **Verksted:** ny **kompressor 400 V 3~**, **P = 5500 W**, **cos φ = 0,85**. Eksisterende **3-pol B16**. Hva er riktig **strømvurdering** (ELE3030-nivå)?

**Alternativer:**
- I ≈ 23,9 A — B16 for lite
- I ≈ 15,9 A — cos φ irrelevant
- I ≈ 6,5 A — B16 stort nok
- I ≈ 9,4 A — B16 OK for Ib (sjekk startstrøm/Iz i praksis — utenfor ren regning)

#### 1. Riktig svar

I ≈ 9,4 A — B16 OK for Ib (sjekk startstrøm/Iz i praksis — utenfor ren regning)

#### 2. Hvorfor riktig svar er riktig

**Trefase kompressor** på **400 V L–L** med **cos φ = 0,85** krever full formel: **I = P / (√3 × U × cos φ)**. Med **P = 5500 W**, **U = 400 V** og **√3 ≈ 1,73** blir nevneren 1,73 × 400 × 0,85 ≈ **588**, og **I ≈ 5500/588 ≈ 9,4 A**. **B16 (In = 16 A)** har god margin over **Ib ≈ 9,4 A** for normal drift. Klassisk distraktor **5500/230 ≈ 23,9 A** bruker **feil spenning** (enfase stikk i stedet for trefase L–L). Oppgaven er **ELE3030-nivå**: ren **Ib-regning** — **startstrøm (inrush)** og **Iz-tabell** nevnes som **felt utover ren regning**, ikke som grunn til å velge B25 uten tall.

#### 3. Hva konseptet betyr

Integrert **eksamensoppgave** kombinerer **trefase**, **cos φ < 1** og **vern-vurdering (Ib vs. In)**. Montøren må **lese merkeplate** (400 V 3~) før regning, bruke **√3** og **cos φ**, og sammenligne **Ib** med **In** — uten å hoppe til **Iz** eller industridimensjonering. Modulen eier **formel og oversikt**; vern-modulen eier **utløsningstid, inrush og koordinering** i dybde.

#### 4. Praktisk eksempel fra elektrikerfaget

Verksted får ny **5500 W skruekompressor**, merkeplate **400 V 3~, cos φ 0,85**. Montøren regner **9,4 A**, sjekker **eksisterende 3-pol B16** — **OK for Ib** ved normal drift. Han noterer i rapport: «Ved oppstart kan **inrush** kort overstige Ib — vernkarakteristikk vurderes ved behov (vern-modul).» Lærling som regner **5500/230** og krever **B25** har **feil systemspenning** og overdimensjonerer unødig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **5500/230 ≈ 23,9 A** på **400 V trefase**-oppgave — sensor bruker dette som distraktor; eller **15,9 A** ved å glemme **cos φ 0,85**.

#### 6. Hvorfor de andre svarene er feil

- **I ≈ 23,9 A — B16 for lite** — **230 V enfase-feil** på trefase kompressor.
- **I ≈ 15,9 A — cos φ irrelevant** — 11 kW/1,73×400 uten cos φ; feil effekt og ignorerer cos φ 0,85.
- **I ≈ 6,5 A — B16 stort nok** — For lavt; P/U uten √3 og cos φ.

#### 7. Huskeregel

**400 V 3~ motor**: **I = P/(1,73×400×cos φ)** — sjekk **In** mot Ib.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** **400 V 3~**, **cos φ**, **B16** — full trefaseformel.
- **Ord som avslører riktig svar:** «5500 W», «0,85», «3~».
- **Distraktorer som ofte lurer:** 230 V; uten cos φ.
- **Slik eliminerer du feil svar:** 5500/(1,73×400×0,85) ≈ 9,4 A → B16 OK.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/eksamen-feil` — Typiske eksamensoppgaver og feil  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L6  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS36

**Spørsmål:** Eksamensscenario: «Motor merket 230 V, P og cos φ gitt — finn I.» Hva er **steg 1** i **5-stegs sjekklisten**?

**Alternativer:**
- AC eller DC? (nett vs. batteri)
- Regn √3 umiddelbart
- Slå opp Iz-tabell
- Tegn enlinjeskjema

#### 1. Riktig svar

AC eller DC? (nett vs. batteri)

#### 2. Hvorfor riktig svar er riktig

**5-stegs sjekkliste** (L6): **(1) AC eller DC?** → **(2) enfase eller trefase?** → **(3) cos φ?** → **(4) riktig formel** → **(5) enheter**. Før du regner **√3** eller **Iz**, må du vite om det er **AC nett** eller **DC batteri/solcelle** — ulike formler og sikkerhetskontekst.

#### 3. Hva konseptet betyr

Eksamen tester **prosedyre**, ikke bare regning. **Steg 1** unngår **DC-formler på AC-motor** og omvendt. **Iz-tabell** = NEK/kabel-modul · **enlinje** = kretsskjema-modul — kommer **etter** systemtype er avklart.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærling får oppgave med **230 V motor**: montøren spør «**AC eller DC?**» først — merkeplate **230 V AC** → enfase AC-formler. Hadde det vært **24 V DC styring**, ville **√3 og cos φ** vært feil spor.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Hoppe til **√3** eller **Iz** uten **AC/DC** og **enfase/trefase** — feil rekkefølge.

#### 6. Hvorfor de andre svarene er feil

- **Regn √3 umiddelbart** — Steg 2–3 mangler; **230 V motor** kan være **enfase** uten √3.
- **Slå opp Iz-tabell** — **NEK/kabel** — ikke steg 1 i vekselstrøm-sjekkliste.
- **Tegn enlinjeskjema** — **Kretsskjema-modul** — ikke første steg for «finn I».

#### 7. Huskeregel

Sjekkliste: **AC/DC → 1~/3~ → cos φ → formel → enheter**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «**steg 1**», «**5-stegs sjekkliste**», «finn I».
- **Ord som avslører riktig svar:** «AC eller DC» — alltid først.
- **Distraktorer som ofte lurer:** √3; Iz; enlinje.
- **Slik eliminerer du feil svar:** Steg 1 = systemtype AC/DC.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/eksamen-feil` — Typiske eksamensoppgaver og feil  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L6  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS37

**Spørsmål:** På teoriprøven: «Beregn **Zs** for vernutløsning ved endepunkt.» Hvilket svar viser **modulgrense-forståelse**?

**Alternativer:**
- Zs = U/I fra lasten
- Dette hører primært til jording/vern-modulen — ikke kjernen i vekselstrøm
- Zs = √3 × U × I
- Zs = P × cos φ

#### 1. Riktig svar

Dette hører primært til jording/vern-modulen — ikke kjernen i vekselstrøm

#### 2. Hvorfor riktig svar er riktig

**Zs (loop impedance)**, **Ik**, **utløsningstid** og **vern mot jordfeil** hører til **jording/vern-modulen**. Vekselstrøm-modulen kan **peke** dit (f.eks. «sjekk Zs i vern-modul»), men **eier ikke** Zs-beregningen på ELE3030. Modulgrense-forståelse unngår **tidssløsing på feil pensum**.

#### 3. Hva konseptet betyr

ELE3030 er **modulært**. Montøren vet **hva vekselstrøm dekker**: **P, I, U, cos φ, √3, kWh, η intro** — ikke **full jordfeil-beregning**. Eksamen kan teste om kandidaten **gjenkjenner** tema utenfor kjerne.

#### 4. Praktisk eksempel fra elektrikerfaget

Teorilærling blir spurt om **Zs ved endepunkt**: svarer «**det lærer vi i jording/vern** — her regner vi **Ib** fra merkeplate». Viser **moduldisiplin** — ikke avviser viktigheten av Zs, men **plasserer** det riktig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Prøve **Zs = U/I fra last** eller **blande √3/P×cos φ** — improvisert feilformel.

#### 6. Hvorfor de andre svarene er feil

- **Zs = U/I fra lasten** — Feil fysikk og feil modul; Zs er **impedans i feilsløyfe**, ikke last U/I.
- **Zs = √3 × U × I** — Meningsløs kombinasjon; ingen Zs-definisjon.
- **Zs = P × cos φ** — Blander effekt og impedans.

#### 7. Huskeregel

**Zs, Ik, utløsning** → **jording/vern-modul** — ikke vekselstrøm-kjerne.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «**Zs**», «**modulgrense**», «ikke kjernen».
- **Ord som avslører riktig svar:** «jording/vern-modulen».
- **Distraktorer som ofte lurer:** Improviserte formler med U/I eller √3.
- **Slik eliminerer du feil svar:** Zs → jording/vern — pek til riktig modul.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/eksamen-feil` — Typiske eksamensoppgaver og feil  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L6  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS38

**Spørsmål:** Distraktor på eksamen: «**cos φ = 0** gir lavest strøm og er best for anlegget.» Hva er riktig?

**Alternativer:**
- Ja — ingen reaktiv strøm
- cos φ = 0 er standard for norske boliger
- cos φ nær 1 er effektivt — 0 er teoretisk ekstrem, ikke mål
- cos φ gjelder bare trefase

#### 1. Riktig svar

cos φ nær 1 er effektivt — 0 er teoretisk ekstrem, ikke mål

#### 2. Hvorfor riktig svar er riktig

**cos φ = 1** betyr **all S er aktiv P** — mest effektivt. **cos φ = 0** betyr **ingen aktiv effekt** (teoretisk ren reaktiv last) — **ikke mål** for installasjon. **cos φ nær 1** reduserer **unødvendig strøm** og **S**. Distraktoren «cos φ = 0 gir lavest strøm» er **logisk felle** — ved cos φ = 0 er **P = 0**, ikke «best anlegg».

#### 3. Hva konseptet betyr

Montøren forstår **cos φ som effektivitetsmål**, ikke «null er best». **Motor** har **cos φ < 1** pga. magnetisering, men **nær 1** er ønskelig. Eksamen bruker **cos φ = 0** som **bevisst distraktor** (teori P2-5).

#### 4. Praktisk eksempel fra elektrikerfaget

Eier spør om **cos φ på regninga**: montøren forklarer at **høy cos φ (nær 1)** betyr **mindre «sløsing»** i strøm — **ikke** at null er ideal. **Kondensatorbank** er utenfor pensum, men **målet** er forstått.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **«cos φ = 0 er best»** — høres «teknisk» ut med «ingen reaktiv strøm», men er **feil mål**.

#### 6. Hvorfor de andre svarene er feil

- **Ja — ingen reaktiv strøm** — Ingen reaktiv strøm ved cos φ = 0, men **ingen nyttig P heller** — ikke «best».
- **cos φ = 0 er standard for norske boliger** — Boliger har **blandet last** med cos φ **varierende**, typisk **mot 1** for varme, **<1** for motor — aldri **0** som standard.
- **cos φ gjelder bare trefase** — **cos φ gjelder enfase og trefase** AC.

#### 7. Huskeregel

**cos φ nær 1 = effektivt** · **cos φ = 0 = teori, ikke mål**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «**cos φ = 0** best» — distraktor — tenk **mål nær 1**.
- **Ord som avslører riktig svar:** «teoretisk ekstrem», «nær 1 effektivt».
- **Distraktorer som ofte lurer:** «ingen reaktiv strøm = best».
- **Slik eliminerer du feil svar:** Mål = nær 1, ikke 0.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/eksamen-feil` — Typiske eksamensoppgaver og feil  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L6  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS39

**Spørsmål:** **B16-kurs** har allerede **varmtvannsbereder 3000 W** (cos φ = 1). Eier kobler **tilleggsvarme 2000 W** på samme kurs. Hva er **Ib** og vurdering?

**Alternativer:**
- Ib ≈ 8,7 A — fortsatt OK
- Ib ≈ 13 A — OK med margin
- Ib ≈ 17,4 A — grenseverdi OK
- Ib ≈ 21,7 A — over B16 (5000/230) · egen kurs nødvendig

#### 1. Riktig svar

Ib ≈ 21,7 A — over B16 (5000/230) · egen kurs nødvendig

#### 2. Hvorfor riktig svar er riktig

Sum **P = 3000 + 2000 = 5000 W**. cos φ = 1: **Ib = 5000/230 ≈ 21,7 A**. **B16 (In = 16 A)** er **overskredet** — **egen kurs** eller **fjern tilleggsvarme** nødvendig. Klassisk **eksamen-feil** i felt: eier «kobler på» uten å summere **Ib**.

#### 3. Hva konseptet betyr

**Samme kurs = sum Ib** ved samtidig drift. Montøren vurderer **tilleggslast** mot **In**, ikke bare «hver for seg under B16». **3000 W alene** ≈ **13 A** — OK; **+2000 W** → **21,7 A** — **ikke OK**.

#### 4. Praktisk eksempel fra elektrikerfaget

Hybel: **bereder 3000 W** på **B16**. Eier installerer **2000 W panelovn** på samme kurs. Montøren måler **overlast**, regner **21,7 A**, **flytter ovn til egen kurs B16**. Dokumenterer **Ib-sum** i eiers brukerveiledning.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Regne **bare bereder (13 A)** eller **17,4 A** uten full sum — **ikke se 5000 W total**.

#### 6. Hvorfor de andre svarene er feil

- **Ib ≈ 8,7 A** — 2000 W alene; ignorerer **3000 W bereder**.
- **Ib ≈ 13 A — OK med margin** — Kun **bereder**; tilleggsvarme **ikke** inkludert.
- **Ib ≈ 17,4 A — grenseverdi OK** — 4000 W sum; oppgaven har **5000 W** → **21,7 A**.

#### 7. Huskeregel

Tillegg på **samme kurs**: **sum alle P** → **Ib** → sammenlign **In**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «**allerede** bereder» + «**tillegg**» — **sum**.
- **Ord som avslører riktig svar:** «5000 W», «21,7 A», «over B16».
- **Distraktorer som ofte lurer:** Enkeltlast-tall; 4000 W sum.
- **Slik eliminerer du feil svar:** 5000/230 ≈ 21,7 > 16 → egen kurs.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/eksamen-feil` — Typiske eksamensoppgaver og feil  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L6  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---
### Spørsmål VS40

**Spørsmål:** Hvilket tema er **utenfor** `vekselstrom-effekt`-modulens kjerne på ELE3030?

**Alternativer:**
- Transformatorberegning og star-delta-motor
- P = U × I × cos φ
- Spenningsfall med Ohms lov
- kWh fra P × t

#### 1. Riktig svar

Transformatorberegning og star-delta-motor

#### 2. Hvorfor riktig svar er riktig

**Modulen `vekselstrom-effekt`** dekker **AC-effekt, enfase/trefase intro, √3, cos φ intro, kWh, virkningsgrad η og typiske regne- og feilscenarier** på ELE3030-nivå. **Transformatorberegning** (omsetning, tap, dimensjonering) og **star-delta (Y/Δ) motortilkobling** (dreiemoment, start, omkobling) ligger **utenfor kjerne** — de hører til **elkraft/industri** og utdypes senere. **P = U × I × cos φ**, **spenningsfall med Ohm**, og **kWh fra P × t** er **eksplisitt innhold** i L1–L6 og derfor **ikke** riktig svar på «utenfor kjerne».

#### 3. Hva konseptet betyr

**Modulscope** hjelper kandidaten **fokusere pensum** og **gjenkjenne distraktorer** som ser «elektriske» ut men tilhører **annen modul eller høyere utdanning**. Teori v1.0.1 lister **transformator og star-delta** som **eksplisitt utenfor** — viktig for **eksamensforberedelse** slik at tid brukes på **√3, cos φ, Ib og kWh**, ikke industridypdykk montøren ikke skal mestre på ELE3030.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærling leser **star-delta** i lærebok og spør montøren: «Er dette pensum til teoriprøven?» Montøren svarer: «**ELE3030 vekselstrøm** — lær **230 vs. 400 V**, **√3** og **cos φ** først; **transformator og Y/Δ** kommer senere i utdanningen. På jobb leser du **merkeplate** og regner **Ib** — du kobler ikke om motor delta uten spesialkurs.» Montøren peker på **moduloversikt** i teoriheftet for å unngå overstudering.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Tro **alt AC-relatert** er i modulen — **star-delta** og **transformator** er **scope-grense**; distraktorer lister **kjerne-tema** (P, kWh, spenningsfall) for å teste om du kan **skille innhold fra utvidelse**.

#### 6. Hvorfor de andre svarene er feil

- **P = U × I × cos φ** — **Kjerne** i modulen (L5).
- **Spenningsfall med Ohms lov** — **Kjerne** (L2).
- **kWh fra P × t** — **Kjerne** (L3).

#### 7. Huskeregel

**Utenfor kjerne:** **transformator** · **star-delta** — **innenfor:** P, I, U, √3, cos φ, kWh, spenningsfall.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «**utenfor** modulens **kjerne**» — scope-spørsmål.
- **Ord som avslører riktig svar:** «transformator», «star-delta».
- **Distraktorer som ofte lurer:** Pensum-tema listet som innhold (P, kWh, spenningsfall).
- **Slik eliminerer du feil svar:** Velg det som **ikke** står i modulens L1–L6 kjerne — transformator/YΔ.

#### 9. Kobling til teori-leksjon

**Leksjon:** `vekselstrom-effekt/eksamen-feil` — Typiske eksamensoppgaver og feil  
**Utvidet teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) § L6  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)

---

## Statistikk

| Metrikk | Verdi |
|---------|-------|
| **Mikroleksjoner totalt** | 40 |
| **K05** | 35 |
| **K06** | 5 |
| **L1** (`strom-spenning-effekt`) | 7 |
| **L2** (`ohms-lov-praksis`) | 7 |
| **L3** (`effekt-energi-virkningsgrad`) | 7 |
| **L4** (`enfase-trefase`) | 7 |
| **L5** (`cos-fi-reaktiv-effekt`) | 6 |
| **L6** (`eksamen-feil`) | 6 |

**Notat:** Hver mikroleksjon (seksjon 2–8) har **minimum 200 ord** unikt innhold per spørsmål.
