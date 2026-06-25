# El-Teori — Quiz-utkast Belysning (Phase 2)

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Belysning Quiz Production  
**Status:** `KLAR FOR FORKLARINGER`  
**Kilde:** [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1 · [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md)  
**Review:** [QUIZ_REVIEW_BELYSNING.md](./QUIZ_REVIEW_BELYSNING.md) v1.0.0 → lukket i v1.0.1

**Endringer v1.0.1:** BL08 omskrevet (lm/strålevinkel, ikke lm/W-valg) · BL09 omskrevet (lysstoff starter/LED-kit) · BL11 omskrevet (ikke-dimbar LED på dimmer) · BL15 omskrevet (lesehjørne, ikke kjøkkenbenk) · BL19 omskrevet (hyllbelysning L3) · BL25 omskrevet (trappeautomat i møterom) · BL31 markdown rettet · BL38 omskrevet (integrert bad/speil L6) · BL12 kosmetikk (⚠️ fjernet) · BL20/BL35 tagg rettet · fasit 10/10/10/10 · K05/K06/K08 synkronisert

**Omfang:** 6 leksjoner = **40 spørsmål**

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 7 | `lys-grunnbegreper` |
| L2 | 7 | `lyskilder` |
| L3 | 7 | `plassering-dimensjonering` |
| L4 | 7 | `styring-belysning` |
| L5 | 6 | `feilsoking-belysning` |
| L6 | 6 | `eksamen-feil-belysning` |

**Modul-ID:** `belysning`  
**Leksjon-ID:** `belysning/{lesson_slug}`

**Statistikk:** 36 situasjonsbaserte spørsmål (**90 %**) · 4 anvendte spørsmål · **K05** = 24 · **K06** = 12 · **K08** = 4  
**Fasitfordeling:** A = 10 · B = 10 · C = 10 · D = 10

**Modulgrense:** Ingen DALI/KNX · lux-memorering · Ib/vern/kabel-regning · kWh-regning · multimeter/luxmeter-prosedyre · kretsskjema-symboler · DIALux/prosjektering. Vekselstrøm/installasjon/måling brukes som **distraktorer** der modul avgjør riktig svar.

---

## Dekningstabell per leksjon

| Leksjon | Spørsmål | Kjerne tema dekket |
|---------|:--------:|-------------------|
| **L1** | BL01–BL07 | lumen · lux · candela · kelvin · Ra/CRI · watt≠lys |
| **L2** | BL08–BL14 | LED · halogen · lysstoff · lm/W · driver · dimbarhet |
| **L3** | BL15–BL21 | bolig/næring · plassering · arbeidslys · generell belysning · K08 doc |
| **L4** | BL22–BL28 | bryter · dimmer · PIR · skumring · trappeautomat |
| **L5** | BL29–BL34 | flimmer · LED/driver · dimmer · sensor · symptom→årsak · K08 |
| **L6** | BL35–BL40 | integrert scenario · modulgrense · eksamensfeller · sjekkliste |

---

## Fordeling K05 / K06 / K08

| Leksjon | K05 | K06 | K08 | Sum |
|---------|:---:|:---:|:---:|:---:|
| L1 | 5 | 2 | 0 | 7 |
| L2 | 1 | 6 | 0 | 7 |
| L3 | 6 | 0 | 1 | 7 |
| L4 | 5 | 2 | 0 | 7 |
| L5 | 4 | 1 | 1 | 6 |
| L6 | 3 | 1 | 2 | 6 |
| **Sum** | **24** | **12** | **4** | **40** |

---

## L1 — Lysmengde, lumen, lux, candela, kelvin

**Leksjon-ID:** `belysning/lys-grunnbegreper`

### Spørsmål BL01 *(scenario)*

Eier vil erstatte **5× 50 W halogen GU10** i stue med **5× 5 W LED**. Hun sier: «5 W er jo ingenting — blir det mørkere?» Armaturer har **~750 lm halogen** vs. **~500 lm LED** per punkt, men LED har **mye høyere lm/W**. Hva er riktig forklaring til kunden?

A) 5 W gir alltid mindre lys — hun må beholde halogen  
B) Watt er det eneste som teller på merkeplate  
C) Halogen er alltid lysere fordi den bruker mer strøm  
D) **Sammenlign lumen (lm) og lm/W** — LED kan gi **nok opplevd lys** til **langt lavere watt**

**Riktig svar:** D

**Forklaring:** Belysning eier **lm/lm/W**-sammenligning — **ikke** kWh-regning (vekselstrøm). Lavere **lm totalt** kan fortsatt oppleves OK med **bedre optikk/plassering**.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lys-grunnbegreper`

---

### Spørsmål BL02 *(scenario)*

Montøren monterer **800 lm downlight** i tak over **4 m kjøkkenbenk**. Eier klager: «Benken er mørk selv om lampen er kraftig.» Hva er **mest sannsynlig** forklaring?

A) 800 lm er for lite — bare watt kan løse det  
B) Lux står på esken — lampen er feil merket  
C) Candela og lux er det samme  
D) **Lux på benken** avhenger av **plassering og avstand** — lm fra kilden gir **ulike lux** på flaten

**Riktig svar:** D

**Forklaring:** **lm** = fra kilden · **lx** = på arbeidsflaten. Lys **midt i tak** gir ofte **skygge på benk** — plassering (L3), ikke mer watt alene.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/lys-grunnbegreper`

---

### Spørsmål BL03 *(scenario)*

Kunde i **soverom** vil ha «**varmt og koselig lys**». Selger foreslår **8 W LED med 4000 K**. Hva bør montøren anbefale?

A) **Lavere kelvin (ca. 2700–3000 K)** — «varmt lys» er **fargetemperatur**, ikke lav watt  
B) 4000 K er alltid best i bolig  
C) Varmt lys oppnås ved å velge lavest mulig watt  
D) Kelvin må matche watt for at lampen skal virke

**Riktig svar:** A

**Forklaring:** **K** beskriver **farge** på hvitt lys. Soverom → **varmt hvitt**. Kelvin ≠ watt (L1).

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/lys-grunnbegreper`

---

### Spørsmål BL04 *(scenario)*

Butikk vil **lyse opp maleri** på vegg — smal **spot** med **høy lysstyrke i sentrum** og **smal strålevinkel**. Hvilket begrep beskriver **styrke i retning**?

A) **Candela (cd)**  
B) Lumen  
C) Lux  
D) lm/W

**Riktig svar:** A

**Forklaring:** **cd** = lysstyrke **i retning** (spot). **lm** = total fra kilde · **lx** = på flaten.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/lys-grunnbegreper`

---

### Spørsmål BL05 *(scenario)*

Klesbutikk klager: «Fargene ser grå ut under nye LED — lyset er lyst nok.» Armaturer har **høy lm**, men **Ra 70**. Hva er sannsynlig årsak?

A) For lav watt  
B) **Lav Ra (CRI)** — dårlig **fargegjengivelse** selv om lux/lm er OK  
C) For høy kelvin alene kan aldri påvirke farge  
D) Ra måles i watt

**Riktig svar:** B

**Forklaring:** **Ra/CRI** beskriver hvor naturtig farger gjengis. Fargekritisk handel → **Ra 80+**, gjerne **90+**.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/lys-grunnbegreper`

---

### Spørsmål BL06 *(anvendt)*

Hvilket utsagn om **lux (lx)** er riktig?

A) Lux er total lysmengde fra pæren  
B) Lux står alltid på emballasjen som hovedtall  
C) **Lux er belysningsstyrke på en flate** (lm/m²) — resultat av kilde og plassering  
D) Lux og lumen er alltid like store tall

**Riktig svar:** C

**Forklaring:** Grunnleggende definisjon L1 — **lm på kilden**, **lx på flaten**.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/lys-grunnbegreper`

---

### Spørsmål BL07 *(scenario)*

Lærling sier: «Denne **6 W LED** er kaldere enn **60 W glødpære** fordi den bruker mindre strøm.» Hva er riktig?

A) **Kelvin (K) bestemmer opplevd farge** — lav watt betyr ikke automatisk «varmere» lys  
B) Lavere watt gir alltid lavere kelvin  
C) Glødpære og LED kan ikke sammenlignes  
D) 6 W kan ikke ha 2700 K

**Riktig svar:** A

**Forklaring:** Klassisk L1-felle: **K ≠ watt**. Samme watt kan ha ulik K — velg **K** etter rom.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lys-grunnbegreper`

---

## L2 — LED, halogen, lysstoff, effektivitet

**Leksjon-ID:** `belysning/lyskilder`

### Spørsmål BL08 *(scenario)*

**Verksted**: **500 W halogen arbeidslampe** skal byttes. Leverandør tilbyr **50 W LED arbeidslampe** merket **4500 lm** og **smal strålevinkel**. Montøren skal **kvalitativt** vurdere om erstatningen **dekker arbeidsområdet**. Hva er **riktig faglig tilnærming**?

A) 50 W er for lite — halogen må beholdes  
B) Regn månedlig kWh før valg  
C) Watt er det samme når begge er merket 230 V  
D) **Sammenlign lm og lysfordeling/strålevinkel** — lm alene sier ikke om arbeidsflaten får nok lux

**Riktig svar:** D

**Forklaring:** L2: **lyskildevalg** = **lm + stråle/plassering** — **ikke** kWh-regning (vekselstrøm) og **ikke** watt alene. Erstatter BL08 v1.0.0 (lm/W-valg).

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lyskilder`

---

### Spørsmål BL09 *(scenario)*

**Eldre kontorarmatur** uten merking: montøren ser **T8 rør** og **synlig starter** ved endekappen. Kunde vil bestille **LED-rør «direct fit»** uten videre info. Hva er riktig **før bestilling**?

A) LED-rør kan alltid byttes uten endring  
B) **Gammelt system med starter krever LED-kit/driver eller armaturbytte** — ikke «plug and play» uten sjekk  
C) Bytt kun starter — da virker LED-rør  
D) DALI-gateway må installeres først

**Riktig svar:** B

**Forklaring:** L2: **lysstoffsystem** — skille **rør/starter/ballast** vs. **LED-kit**. Skilt fra BL31 (symptom halvmørk/blink i L5).

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lyskilder`

---

### Spørsmål BL10 *(anvendt)*

Ranger lyskilder etter **typisk lm/W** (høyest først) — montør-perspektiv:

A) **LED → lysstoff (system) → halogen → glødpære**  
B) Halogen → LED → glødpære → lysstoff  
C) Glødpære → halogen → lysstoff → LED  
D) Alle har samme lm/W

**Riktig svar:** A

**Forklaring:** L2-tabell: LED **80–150+** · lysstoff **system ~70–85** · halogen **~15–25** · glød **~10–15**.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lyskilder`

---

### Spørsmål BL11 *(scenario)*

Montøren kobler **LED-panel med integrert driver** merket **«ikke dimbar»** på kurs med **dimmer**. På **fullt lys** er alt OK, men **dimmer på minimum** — **panel blinker av og på**. Hva er **mest sannsynlig** årsak?

A) LED fungerer aldri på 230 V  
B) For mange armaturer på kursen — regn Ib  
C) **Armatur er ikke dimbar** — dimmer på lav steg gir ustabilitet; velg **dimbar armatur** eller **fast kobling uten dimmer**  
D) Alle LED er alltid dimbare

**Riktig svar:** C

**Forklaring:** L2: **dimbarhet** er **ikke** standard — **annen vinkel** enn BL23/BL27 (halogen-dimmer/flimmer). Ib-regning → installasjon (modulgrense).

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lyskilder`

---

### Spørsmål BL12 *(scenario)*

Downlights **50 W halogen** montert **nær isolasjon** i tak. Hva er **sikkerhetsmessig** bekymring montøren må vurdere?

A) Halogen gir ingen varme — isolasjon spiller ingen rolle  
B) Kun RCD er relevant  
C) **Halogen gir høy varme** — **avstand til isolasjon/tre** etter regelverk  
D) Bytt til lysstoff uten videre vurdering

**Riktig svar:** C

**Forklaring:** L2: halogen = **varme + lav lm/W**. LED-anbefales — med **IP/avstand** der relevant.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/lyskilder`

---

### Spørsmål BL13 *(scenario)*

Facility sammenligner **T8 36 W lysstoff** med **36 W LED-armatur** — **samme merket watt**. Leder tror de er **like effektive**. Hva er riktig?

A) **Sammenlign lm og lm/W** — LED-armatur har ofte **høyere lm/W** enn eldre T8-system  
B) Samme watt = samme lm/W alltid  
C) Lysstoff er alltid mer effektivt enn LED  
D) Watt er samme som lumen

**Riktig svar:** A

**Forklaring:** L2: lysstoff **system** inkl. ballast — **ikke** sammenlign bare merket W.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lyskilder`

---

### Spørsmål BL14 *(scenario)*

Montøren skal bytte **T8 rør** med **LED-rør i samme armatur**. Hva må han **alltid** sjekke?

A) Kun at sokkel passer  
B) At **DALI-gateway** finnes  
C) At watt er identisk — da holder det  
D) **LED-rør krever riktig driver/kit** — **starter** fra gammelt rør er **feil løsning**

**Riktig svar:** D

**Forklaring:** L2: **driver** vs. **rør alene**. DALI = modulgrense.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/lyskilder`

---

## L3 — Lysnivå, romtyper, arbeidsområder

**Leksjon-ID:** `belysning/plassering-dimensjonering`

### Spørsmål BL15 *(scenario)*

**Stue med god takbelysning** — eier klager at **lesehjørnet** er **for mørkt** til kveldslesing. Taklyset er **2700 K og jevnt** over rommet. Hva er **beste tiltak**?

A) Øke watt på alle taklamper  
B) Bytt til 5000 K i hele stuen  
C) **Tilføy lokal lese-/arbeidslys i sonen** — generell belysning erstatter ikke **oppgavebelyst** leseflate  
D) Lux er lik overalt når lm er høy nok

**Riktig svar:** C

**Forklaring:** L3 kvalitativ modell: **generell + oppgavebelyst sone** — **ikke** lux-memorering. Skilt fra BL02 (lm/lx kjøkkenbenk i L1).

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/plassering-dimensjonering`

---

### Spørsmål BL16 *(scenario)*

**Bad**: eier vil ha **spotlight rett ned fra tak** midt foran speil. Montøren anbefaler **side- eller frontlys ved speil**. Hvorfor?

A) Spot i tak er alltid best i bad  
B) **Unngå skygge i ansikt** — side/front gir jevnere **ansiktsbelysning**  
C) IP-krav forbyr all belysning i bad  
D) Speil krever alltid 5000 K

**Riktig svar:** B

**Forklaring:** L3 plassering: **bad speil** — ikke bare tak midt. IP → NEK 400-7-701 (oversikt).

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/plassering-dimensjonering`

---

### Spørsmål BL17 *(scenario)*

**Næringsbygg**: etter **kontor-LED-ombygging** skal anlegget **overleveres til facility**. Hva bør montøren **minst** dokumentere (K08)?

A) Kun muntlig gjennomgang  
B) Bare total watt på hovedsikring  
C) **Armaturtype, antall, kelvin** i **kursfortegnelse/FDV** — ikke bare «lamper montert»  
D) Full DALI-programmering er alltid påkrevd

**Riktig svar:** C

**Forklaring:** L3 bolig vs. næring: **K08** enkel **armaturliste/merking**. DALI utenfor scope.

**Kompetansemål:** K08

**Leksjon-ID:** `belysning/plassering-dimensjonering`

---

### Spørsmål BL18 *(scenario)*

Verksted: montør plasserer **belysning bak** arbeidsbenk. Bruker klager på **skygge**. Hva var feil?

A) **Lys skal være foran/for arbeidsflaten** — bak bruker gir skygge  
B) For lav kelvin  
C) For få candela  
D) For høy Ra

**Riktig svar:** A

**Forklaring:** L3 grunnregel: **lys foran arbeid, ikke bak** — gjelder kjøkken, verksted, benk.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/plassering-dimensjonering`

---

### Spørsmål BL19 *(scenario)*

**Butikk med høye hyller (3 m)** — **downlights i lavt tak** gir god belysning i **gang**, men **hyllene er mørke på bunnen**. Hva er riktig **dimensjoneringsprinsipp**?

A) Regn lux med DIALux og memorér tabell  
B) Øk watt på alle downlights til maks  
C) **Tilføy armaturer som lyser inn i hyllflatene / juster plassering** — generell gangbelysning lyser ikke **varer/flate**  
D) Bytt til halogen for varmere farge

**Riktig svar:** C

**Forklaring:** L3 **plassering/dimensjonering** — **ikke** styring (PIR flyttet til L4). DIALux = modulgrense.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/plassering-dimensjonering`

---

### Spørsmål BL20 *(anvendt)*

Hva skiller **generell belysning** og **arbeidsbelysning** i praksis?

A) Generell er alltid sterkere enn arbeid  
B) **Arbeidsbelysning rettes mot oppgaveflaten** (benk, skrivebord) og er ofte **høyere nivå enn generell** i rommet  
C) Det er samme krav overalt i bolig  
D) Arbeidsbelysning gjelder bare utendørs

**Riktig svar:** B

**Forklaring:** L3 kjerne — **kvalitativ** vurdering, ikke lux-tabell.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/plassering-dimensjonering`

---

### Spørsmål BL21 *(scenario)*

**Kontor** med **skjermarbeid**: ansatte klager på **blending** fra **downlights rett over pult**. Hva bør montøren vurdere **først**?

A) **Plassering og blendingsrisiko (UGR)** — **jevnere/indirekte** løsning fremfor spot rett i øyehøyde  
B) Bytt til halogen for varmere lys  
C) Øk watt til maks på alle armaturer  
D) Regn lux med DIALux

**Riktig svar:** A

**Forklaring:** L3 næring: **blending** på skjerm — **plassering/type**, ikke watt alene. DIALux = modulgrense.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/plassering-dimensjonering`

---

## L4 — Brytere, dimmere, sensorer, tidsstyring

**Leksjon-ID:** `belysning/styring-belysning`

### Spørsmål BL22 *(scenario)*

**Carport**: eier vil at **utelys** skal **på ved mørke og når noen kommer** — **ikke** på dagtid. Hvilken **kombinasjon** er riktig?

A) **Skumringssensor + PIR (kombisensor)** — **mørkt + bevegelse**  
B) Kun trappeautomat  
C) Kun manuell bryter  
D) Skumringssensor inne i garasje

**Riktig svar:** A

**Forklaring:** L4: **skumring** = lux-grense · **PIR** = bevegelse — **ulike funksjoner**.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/styring-belysning`

---

### Spørsmål BL23 *(scenario)*

Stue med **dimmbare LED-downlights**. Eier har **gammel halogen-dimmer**. **Flimmer** og **summende**. Hva er riktig løsning?

A) Bytt alle LED til halogen  
B) **Bytt til LED-kompatibel dimmer** (ofte **trailing edge**) — sjekk produsent  
C) Installer DALI-gateway  
D) Øk sikringen i tavlen

**Riktig svar:** B

**Forklaring:** L4/L5 klassiker. Vern/sikring → installasjon (modulgrense).

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/styring-belysning`

---

### Spørsmål BL24 *(scenario)*

**Trapp i boligblokk**: lys skal **være på i 5 minutter etter at noen trykker bryter**, deretter av — **uavhengig av bevegelse** i trapperommet. Hvilken styring?

A) PIR alene  
B) Skumringssensor  
C) **Trappeautomat (tidsstyring etter trykk)**  
D) KNX-scene

**Riktig svar:** C

**Forklaring:** L4: **trappeautomat ≠ PIR** — **fast tid** etter **bryter**.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/styring-belysning`

---

### Spørsmål BL25 *(scenario)*

**Møterom**: facility kobler **trappeautomat** på **belysning**. Lys slås **av midt i presentasjon** fordi **ingen trykker bryter** på nytt. Hva var **feil produktvalg**?

A) Trappeautomat er ulovlig i næring  
B) **Trappeautomat er laget for kort tid etter trykk** — møterom trenger **manuell bryter/dimmer** eller **justert tidsstyring**  
C) Skumringssensor alene hadde løst det  
D) Øk Ib på kursen

**Riktig svar:** B

**Forklaring:** L4: **trappeautomat vs. romtype** — **ikke** «PIR stille bruker» (BL33). Ib → installasjon (modulgrense).

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/styring-belysning`

---

### Spørsmål BL26 *(scenario)*

Montøren skal styre **fasadebelysning** som **kun skal lyse når det er mørkt ute**. Hvilken sensor?

A) PIR inne i teknikkrom  
B) **Skumringssensor (fotocelle)** — måler **omgivelseslys**  
C) Trappeautomat  
D) Temperaturføler

**Riktig svar:** B

**Forklaring:** L4: **skumring** = **lux-grense ute** · **PIR** = bevegelse.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/styring-belysning`

---

### Spørsmål BL27 *(scenario)*

Lærling spør: «Kan vi bruke **gammel leading-edge dimmer** på **nye LED-paneler** uten å sjekke?» Hva er riktig svar?

A) Ja — alle dimmere er like  
B) Ja — LED er alltid dimbar  
C) Nei — LED krever alltid DALI  
D) **Nei — sjekk dimmerens LED-kompatibilitet og produsentanbefaling**

**Riktig svar:** D

**Forklaring:** L4: **trailing edge** ofte bedre for LED — **alltid sjekk**. DALI = distraktor.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/styring-belysning`

---

### Spørsmål BL28 *(anvendt)*

Hva gjør en **trappeautomat**?

A) Detekterer bevegelse med infrarødt  
B) **Slår på lyset ved trykk og slår av etter innstilt tid**  
C) Måler lux og slår på ved mørke  
D) Styrer all belysning via DALI-bus

**Riktig svar:** B

**Forklaring:** L4 definisjon — skille fra **PIR** og **skumring**.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/styring-belysning`

---

## L5 — Praktiske feil og diagnose

**Leksjon-ID:** `belysning/feilsoking-belysning`

### Spørsmål BL29 *(scenario)*

**Kjøkken**: **3 av 6 LED downlights flimrer** på **dimmer**. Montøren kobler **én armatur direkte uten dimmer** — **fortsatt flimmer**. Hva sjekker han **neste**?

A) **Løse koblinger** i takboks og **armatur/driver** — feilen er **ikke bare dimmer**  
B) Bytt sikring B16  
C) Mål lux med luxmeter først  
D) Installer KNX

**Riktig svar:** A

**Forklaring:** L5: **isolér dimmer** — vedvarende flimmer → **kobling/driver**. Luxmeter → måling-modul.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/feilsoking-belysning`

---

### Spørsmål BL30 *(scenario)*

**Én LED-armatur** lyser ikke — **resten på kursen OK**. Spenning **OK etter bryter**. Montøren bytter armatur med **kjent OK enhet** — **lyser**. Hva var **mest sannsynlig** feil?

A) Hovedsikring  
B) **Defekt armatur/driver** på den ene enheten  
C) Feil i hele kabelen til huset  
D) RCD er feil dimensjonert

**Riktig svar:** B

**Forklaring:** L5 rekkefølge: **symptom → spenning → bytt test** — **lokal feil**.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/feilsoking-belysning`

---

### Spørsmål BL31 *(scenario)*

Eldre **kontor**: **ett lysstoffrør blinker** og **halv mørk**. Nabo-rør lyser normalt. Første tiltak?

A) Bytt alle armaturer i rommet  
B) Bytt RCD  
C) Regn Ib for kursen  
D) **Bytt defekt rør eller starter/driver på det ene armaturet**

**Riktig svar:** D

**Forklaring:** L5 lysstoff: **halv/blink** → **rør/starter/driver** — skilt fra BL09 (systemidentifikasjon i L2).

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/feilsoking-belysning`

---

### Spørsmål BL32 *(scenario)*

**Utendørs downlight** ved inngang — **RCD løser** når lyset **slås på** etter regnvær. Hva er **mest sannsynlig**?

A) For mange watt på kursen  
B) Feil kelvin valgt  
C) **Fukt/feil IP eller isolasjonssvikt** i armatur/kobling  
D) PIR er feilkoblet — alltid bytt sensor

**Riktig svar:** C

**Forklaring:** L5: **RCD ved påslag** → **fukt/IP/isolasjon**. Person/RCD-dybde → andre moduler.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/feilsoking-belysning`

---

### Spørsmål BL33 *(scenario)*

**WC i næring**: **PIR** slår **av lyset** mens bruker **står stille** for lenge. Facility vil ha **mindre klager** uten å fjerne sparing. Hva er **beste** justering?

A) Fjern all automatikk  
B) Bytt til DALI  
C) Skru ned kelvin  
D) **Øk tidsforsinkelse** eller **kombiner med manuell override** — **PIR-tuning**, ikke bare bytte armatur

**Riktig svar:** D

**Forklaring:** L4/L5: **sensorfeil** = **feil type eller feil justering** — skilt fra BL25 (trappeautomat i møterom).

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/feilsoking-belysning`

---

### Spørsmål BL34 *(scenario)*

Etter **dimmer-bytte** i bolig løser montøren **flimmer**. Eier ber om **skriftlig overlevering** til **forsikring**. Hva bør **noteres** (K08)?

A) Kun «jobb utført»  
B) **Dimmer-type (LED/trailing edge)** og **armatur** som ble testet OK  
C) Full kWh-beregning for året  
D) DALI-adresseliste

**Riktig svar:** B

**Forklaring:** L5/L3 K08: **enkel dokumentasjon** av **utstyr/valg** — ikke kWh (vekselstrøm).

**Kompetansemål:** K08

**Leksjon-ID:** `belysning/feilsoking-belysning`

---

## L6 — Typiske eksamensoppgaver og feil

**Leksjon-ID:** `belysning/eksamen-feil-belysning`

### Spørsmål BL35 *(scenario)*

Eksamen: «Hvilken påstand er **feil**?»

A) lm/W beskriver energieffektivitet for lyskilder  
B) 4000 K er kjøligere enn 2700 K  
C) Lux kan måles på arbeidsflaten  
D) **DALI er standard dimmer i norsk bolig**

**Riktig svar:** D

**Forklaring:** L6 klassiker — **DALI = bus-system**, utenfor pensum.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/eksamen-feil-belysning`

---

### Spørsmål BL36 *(scenario)*

Oppgave i **belysningsmodulen**: «**12 downlights à 7 W** + **under skap 20 W** — **holder B16?** Regn **Ib**.» Hva er riktig **modulmessig** respons?

A) Regn og svar B16 holder alltid  
B) Dette er **K06** — velg LED  
C) **Peke til `installasjon` / `vekselstrom-effekt`** — **Ib-regning** er **modulgrense** i belysning-quiz  
D) Svar med lux-tabell fra NS 8200

**Riktig svar:** C

**Forklaring:** L6 modulgrense-tabell — sum W kan **nevnes**, **Ib** eies av **annen modul**.

**Kompetansemål:** K08

**Leksjon-ID:** `belysning/eksamen-feil-belysning`

---

### Spørsmål BL37 *(scenario)*

Integrert scenario: **Kjøkken rehab** — eier vil ha **varmt lys**, **lavt forbruk**, **nok lys på benk**. Forslag: **8× 7 W LED 2700 K**, **dimmer**, **3 spots over benk**. Hvilket alternativ er **feil**?

A) **2700 K** for varmt uttrykk i stue-sone  
B) **Ekstra punkter over benk** for arbeidslys  
C) **7 W LED** fremfor halogen for K06  
D) «Bytt til **50 W halogen** — varmere lys og lavere forbruk»

**Riktig svar:** D

**Forklaring:** L6 integrert: **varmt = K** · **lavt forbruk = LED/lm/W** — halogen gir **ikke** lavere forbruk.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/eksamen-feil-belysning`

---

### Spørsmål BL38 *(scenario)*

Eksamen — integrert stem: **Bad speil** · **4000 K downlight rett i tak** · **dimbar LED** · eier vil «**jevnt ansiktslys**». Hvilket **første grep** er **mest riktig** (L6)?

A) **Vurder plassering (side/frontlys) og dimbarhet/K** — tak midt gir **skygge** uansett watt  
B) Bytt til 2700 K alene — da er speil OK  
C) Mål lux med luxmeter og slå opp NS-tabell  
D) Regn Ib for speilkurs

**Riktig svar:** A

**Forklaring:** L6 integrert: **plassering + K + dimmer** — **ikke** watt≠lm-recall (BL01). Luxmeter/Ib = modulgrense.

**Kompetansemål:** K05

**Leksjon-ID:** `belysning/eksamen-feil-belysning`

---

### Spørsmål BL39 *(scenario)*

Oppgave viser **PIR i gang** og spør: «Hvor mye **kWh spares** per år med sensor vs. lyset alltid på?» Hvilken modul eier **regningen**?

A) Belysning — sensor er K06  
B) Kretsskjema — tegn PIR  
C) Måling — mål strøm først  
D) **`vekselstrom-effekt` — E = P × t** — belysning eier **at sensor reduserer tid**

**Riktig svar:** D

**Forklaring:** L6 quiz-design: **kWh-regning** → vekselstrøm · belysning = **kvalitativ K06**.

**Kompetansemål:** K06

**Leksjon-ID:** `belysning/eksamen-feil-belysning`

---

### Spørsmål BL40 *(scenario)*

Før svar på **belysningsoppgave** med **bryter, watt, lux og dimmer** i samme stem — hva er **steg 1** i L6-sjekklisten?

A) Regn Ib med en gang  
B) Velg høyest watt  
C) **Klassifiser: begrep / kilde / rom / styring / feil / modulgrense?**  
D) Slå opp DALI-manual

**Riktig svar:** C

**Forklaring:** L6 **5-stegs sjekkliste** — **modul og oppgavetype** først.

**Kompetansemål:** K08

**Leksjon-ID:** `belysning/eksamen-feil-belysning`

---

## Oppsummering — leveranse

| Metrikk | Verdi |
|---------|:-----:|
| **Antall spørsmål** | **40** |
| **Scenarioandel** | **36 / 40 = 90 %** (≥ 70 % krav) |
| **K05** | **24** |
| **K06** | **12** |
| **K08** | **4** |
| **Fasit A** | **10** |
| **Fasit B** | **10** |
| **Fasit C** | **10** |
| **Fasit D** | **10** |

| Leksjon | Antall | Spørsmål |
|---------|:------:|----------|
| L1 `lys-grunnbegreper` | 7 | BL01–BL07 |
| L2 `lyskilder` | 7 | BL08–BL14 |
| L3 `plassering-dimensjonering` | 7 | BL15–BL21 |
| L4 `styring-belysning` | 7 | BL22–BL28 |
| L5 `feilsoking-belysning` | 6 | BL29–BL34 |
| L6 `eksamen-feil-belysning` | 6 | BL35–BL40 |

**Status:** **KLAR FOR FORKLARINGER**

**Neste steg (utenfor dette dokumentet):** QUIZ_EXPLANATIONS_BELYSNING_v1.md → seed for `belysning`.

---

## Referanser

- [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1
- [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md)
- [QUIZ_REVIEW_BELYSNING.md](./QUIZ_REVIEW_BELYSNING.md) v1.0.0
- [QUIZ_REVIEW_BELYSNING_v2.md](./QUIZ_REVIEW_BELYSNING_v2.md)
- [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)
- [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)
