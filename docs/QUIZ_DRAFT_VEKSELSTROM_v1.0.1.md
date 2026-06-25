# El-Teori — Quiz-utkast Vekselstrøm og effekt (Phase 2)

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Vekselstrøm Quiz Production  
**Status:** `REVIEW_PASS` — re-audit v2 (se [QUIZ_REVIEW_VEKSELSTROM_v2.md](./QUIZ_REVIEW_VEKSELSTROM_v2.md))  
**Kilde:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1 · [QUIZ_REVIEW_VEKSELSTROM.md](./QUIZ_REVIEW_VEKSELSTROM.md) v1.0.0

**Endringer v1.0.1:** VS20 omskrevet (scenario kWh-regning) · R-K06-META header rettet (K05/K06-telling)

**Omfang:** 6 leksjoner × variabel fordeling = **40 spørsmål**

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 7 | `strom-spenning-effekt` |
| L2 | 7 | `ohms-lov-praksis` |
| L3 | 7 | `effekt-energi-virkningsgrad` |
| L4 | 7 | `enfase-trefase` |
| L5 | 6 | `cos-fi-reaktiv-effekt` |
| L6 | 6 | `eksamen-feil` |

**Modul-ID:** `vekselstrom-effekt`  
**Leksjon-ID:** `vekselstrom-effekt/{lesson_slug}`

**Statistikk:** 29 situasjonsbaserte spørsmål (72,5 %) · 11 anvendte spørsmål · **K05** = 35 · **K06** = 5  
**Fasitfordeling:** A = 10 · B = 10 · C = 10 · D = 10

**Modulgrense:** Ingen Iz-tabell · Zs/jordfeil · RCD-selektivitet · multimeter CAT/prosedyre · kretsskjema · transformator/star-delta · kompleks impedans · kondensatorbank-dimensjonering · motorteori utover cos φ-regning. Unngår Phase 1-identiske stems (enhetsquiz, ren Ohm U=IR uten felt, identisk sum 2370 W stue).

**Dekning:** RMS · Ohm i praksis · effekt · energi · virkningsgrad/η · enfase · trefase · √3 · cos φ · reaktiv effekt · ELE3030-feil

---

## L1 — Strøm, spenning og effekt

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

### Spørsmål VS01 *(scenario)*

Lærlingen måler **L–N** på stikkontakt med multimeter i **AC-modus** og leser **228 V**. Eier spør: «Er det nesten 325 V som står i læreboka?» Hva er riktig forklaring?

A) Ja — 325 V er driftsspenningen montøren skal regne med  
B) **228 V er RMS (effektivverdi)** — det multimeteret viser ved nett · **325 V ≈ toppverdi** (√2 × RMS), ikke grunnlag for P = U × I  
C) 228 V betyr at anlegget er DC  
D) RMS gjelder bare trefase — stikk er alltid toppverdi

**Riktig svar:** B

**Forklaring:** **230 V** (ca.) på nett er **effektivverdi**. Toppspensning ≈ 230 × 1,41 ≈ **325 V** — brukes **ikke** i montør-beregning av effekt. Dette er **RMS i regning**, ikke måleprosedyre (Måling-modulen).

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

---

### Spørsmål VS02 *(scenario)*

Ny **speilovn bad**: merkeplate **2750 W, 230 V AC**, cos φ = 1. Montøren vurderer **dedikert B16-kurs** uten annen stor last. Hva er riktig strømvurdering?

A) I ≈ 6,5 A — B10 holder  
B) I ≈ 9,5 A — B13 er nok  
C) **I ≈ 12,0 A** — **B16** er riktig In-nivå for dedikert kurs (Ib ≈ 2750/230)  
D) I ≈ 17,5 A — krever B20

**Riktig svar:** C

**Forklaring:** I = P/U = 2750/230 ≈ **12,0 A**. Scenarioet tester **AC-effektregning** — ikke vern-karakteristikk (B/C) eller Iz-tabell (NEK).

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

---

### Spørsmål VS03 *(scenario)*

Montøren skal koble **24 V DC styring** fra solcellesystem og **230 V AC varmekabel** samme dag. Lærlingen sier: «Begge er spenning — samme regler.» Hva er riktig?

A) Ja — Ohms lov er identisk uten hensyn til AC/DC  
B) 24 V er farligere enn 230 V fordi det er likstrøm  
C) Styrespenning kan måles med samme **P = U × I** uten å lese merkeplate  
D) **230 V nett er AC (50 Hz)** · **24 V batteri/solcelle er DC** — **ulike felt, ulike formler/kontekst** for sikker jobb

**Riktig svar:** D

**Forklaring:** AC vs. DC er **første skille** på ELE3030. Dette er **ikke** «hva er en volt» (Phase 1), men **felt-tolkning** i montasje.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

---

### Spørsmål VS04 *(scenario)*

**Varmtvannsbereder** merket **3000 W, 230 V AC**. Multimeter under drift: **U = 228 V AC**, **I = 12 A**. Hva er **beregnet effekt**?

A) **P ≈ 2736 W** (228 × 12) — noe under merkeplate pga. målt U  
B) P = 3000 W uansett måling  
C) P = 228 / 12 ≈ 19 W  
D) P kan ikke beregnes uten cos φ på varmebereder

**Riktig svar:** A

**Forklaring:** Resistiv AC-last: **P = U × I** med **RMS**. cos φ ≈ 1 for ovn/bereder — cos φ kommer i L5 for motor.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

---

### Spørsmål VS05 *(scenario)*

Lærlingen skal sjekke om **2 kW varmefolie** kan på **egen B16** (230 V AC, cos φ = 1, ingen annen last). Hva er riktig konklusjon?

A) I ≈ 17 A — B16 er for lite  
B) **I ≈ 8,7 A** — **OK** på B16 alene (Ib under In = 16 A)  
C) I ≈ 4,3 A — B10 er nok  
D) Må regne med 400 V fordi anlegget er trefase

**Riktig svar:** B

**Forklaring:** I = 2000/230 ≈ **8,7 A**. Sammenligning **Ib vs. In** på oversikt — **Iz-tabell** hører til NEK/vern-modul.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

---

### Spørsmål VS06 *(anvendt)*

Norsk fordelingsnett har frekvens **50 Hz**. Hva er **perioden T** for én full sinussyklus?

A) 0,50 s  
B) 0,05 s  
C) **0,02 s** (20 ms)  
D) 50 s

**Riktig svar:** C

**Forklaring:** T = 1/f = 1/50 = **0,02 s**. Ele3030 tester **Hz vs. A** — ikke bare «50 Hz finnes» (Phase 1).

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

---

### Spørsmål VS07 *(anvendt)*

Hvilken påstand om **resistiv AC-last** (ovn, varmekabel) er riktig?

A) P = U × I gjelder bare likestrøm  
B) Toppspensning skal brukes i P-beregning  
C) 50 Hz betyr at effekten er null halve tiden  
D) **P ≈ U × I** med **RMS-verdier** av U og I

**Riktig svar:** D

**Forklaring:** For ren motstand er **RMS** grunnlaget for **P, I, U**-regning. **Målemodus/CAT** er Måling-modulens ansvar.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/strom-spenning-effekt`

---

## L2 — Ohms lov i praksis

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

### Spørsmål VS08 *(scenario)*

**Garasje:** varmeovn **3000 W, 230 V**. **25 m kurs 3G1,5**. Under drift: **U ved tavle = 230 V**, **U ved ovn = 218 V**, **I ved ovn = 12,4 A**. Merkeplate-R ≈ **17,6 Ω**. Hva er mest sannsynlig?

A) **Spenningsfall i kurs** — ovn trolig OK · sjekk kabeldimensjon og klemmer  
B) Ovnen har intern feil — bytt umiddelbart  
C) 218 V beviser løs nøytral — start med N–PE (jording-modul)  
D) R = 218/12,4 er riktig merkeplate-R for all fremtidig regning

**Riktig svar:** A

**Forklaring:** **R = U_nom²/P** fra merkeplate er fast referanse. Lavere U ved ovn med normal tavle-U → **spenningsfall**. Ikke identisk med Phase 1 «2000 W / 205 V»-scenario.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

---

### Spørsmål VS09 *(scenario)*

Varmeovn **2300 W, 230 V** — **R = 23,0 Ω** (fra merkeplate). Ved ovn måles **U = 210 V** under drift. Hva er **I og P**?

A) I = 10 A · P = 2300 W  
B) **I ≈ 9,1 A** · **P ≈ 1910 W**  
C) I = 210/230 = 0,91 A  
D) I = 23 A · P = 4410 W

**Riktig svar:** B

**Forklaring:** **Fast R fra merkeplate:** I = U/R = 210/23 ≈ **9,1 A** · P = U × I ≈ **1910 W**. Spenningsfall reduserer **både I og P**.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

---

### Spørsmål VS10 *(scenario)*

Eier: «Det står 230 V på multimeteret — ovnen må være feil.» Montøren målte **L–N uten last**. Under full ovnlast faller U til **212 V**. Hva burde montøren ha gjort annerledes?

A) Måle DC i stedet for AC  
B) Måle kun strøm — spenning er irrelevant  
C) **Måle under last** når symptom er «svak varme»  
D) Regne Zs før spenning (jording-modul)

**Riktig svar:** C

**Forklaring:** **Spenningsfall** vises under **last**. Ulastet 230 V kan skjule kabel-/klemmeproblem. **Zs** er utenfor denne modulen.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

---

### Spørsmål VS11 *(scenario)*

Ved feilsøking finner montøren **R ≈ 0,2 Ω** mellom L og N i en kurs (normal last frakoblet). **U ≈ 230 V**. Hva forventes?

A) I ≈ 0 A — lav R er bra isolasjon  
B) Vern løser aldri ved lav R  
C) P = 0 W uansett  
D) **I blir svært høy (I = U/R)** — **vern skal løse raskt** · jobb avspente

**Riktig svar:** D

**Forklaring:** **Lav R → høy I** — kortslutningsbilde. **Utløsningstid/Ik** utdypes i vern/jording — her: **Ohm-konsekvens**.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

---

### Spørsmål VS12 *(scenario)*

To **ovner på samme 230 V kurs** (parallell) er begge på. Hva gjelder for **spenning og strøm**?

A) **Samme U (≈230 V) over hver** · **total I er sum** av greinstrømmer  
B) Strømmen er lik i begge ovner alltid  
C) Spenningen deles — hver får 115 V  
D) Kun serie-kobling brukes i boligstikk

**Riktig svar:** A

**Forklaring:** Stikk på samme kurs er **parallell** — **samme U**, **I summeres** til Ib. Dyp serie/parallell-regning er Phase 1 — her: **feltforståelse**.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

---

### Spørsmål VS13 *(anvendt)*

Hvordan finner montøren **R** fra **merkeplate** (230 V, P watt, cos φ = 1)?

A) R = P / U  
B) **R = U² / P**  
C) R = U × I uten måling  
D) R = √3 × U / P

**Riktig svar:** B

**Forklaring:** Fra P = U²/R følger **R = U²/P**. Dette er **Phase 2 spenningsfall-modell** — ikke generell «finn R» uten kontekst (Phase 1).

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

---

### Spørsmål VS14 *(anvendt)*

Varmeovn har **fast R fra merkeplate**. **U faller** fra 230 V til 210 V ved ovn. Hva skjer med **P**?

A) P uendret — merkeplate bestemmer  
B) P stiger fordi U synker  
C) **P faller** (P = U²/R eller P = U × I)  
D) P kan ikke endres uten cos φ

**Riktig svar:** C

**Forklaring:** Ved **samme R** gir lavere U **lavere I og P** — symptom «ovn varmer dårlig».

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/ohms-lov-praksis`

---

## L3 — Effekt, energi og virkningsgrad

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

### Spørsmål VS15 *(scenario)*

**Garasje B16** (230 V). Samtidig drift:

| Last | P | cos φ |
|------|:-:|:-:|
| Varmeovn | 2000 W | 1,0 |
| Avtrekksvifte | 400 W | 0,85 |
| LED-armatur | 60 W | 1,0 |

Hva er **Ib** (ca.)?

A) 8,7 A — kun ovn teller  
B) 10,3 A — sum P / U uten cos φ  
C) 14,5 A — over B16  
D) **≈ 11,0 A** — **OK** mot B16 (8,7 + 2,0 + 0,3 A)

**Riktig svar:** D

**Forklaring:** Motor: I = 400/(230×0,85) ≈ **2,0 A**. **Ikke** identisk Phase 1 «2370 W stue sum» — her **cos φ** i Ib.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

---

### Spørsmål VS16 *(scenario)*

**Varmtvannsbereder 2,5 kW** kjører **2 timer per dag**. Hva er **daglig energiforbruk**?

A) **5 kWh/dag** (2,5 kW × 2 h)  
B) 2,5 kWh/dag  
C) 5 kW/dag  
D) 2500 kWh/dag

**Riktig svar:** A

**Forklaring:** **E = P × t** med **kW × h = kWh**. Skiller **W** (effekt) og **kWh** (energi) — Phase 2 med **AC-kontekst**, ikke bare formel uten enhetssjekk.

**Kompetansemål:** K06

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

---

### Spørsmål VS17 *(scenario)*

**Avtrekksvifte:** merkeplate **P_in = 500 W**, **η = 75 %** (motor). Hva er **mekanisk nyttig effekt P_ut**?

A) 500 W — merkeplate er alltid ut  
B) **375 W** (0,75 × 500)  
C) 625 W  
D) 75 W

**Riktig svar:** B

**Forklaring:** **Motor-η:** P_ut = η × P_in. **Ikke** bland med K06 «10 W LED vs. 60 W glød» (energieffektivitet).

**Kompetansemål:** K06

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

---

### Spørsmål VS18 *(scenario)*

Eier vil **senke strømregningen** i stue. Samme **bruktid per dag**. Hvilken anbefaling følger **K06 energieffektivitet**?

A) Øk termostat på panelovn  
B) Bytt B16 til B20 «for sikkerhet»  
C) **Erstatt 60 W glød med 10 W LED** der lux-behovet dekkes  
D) Skru opp effekt på varmeovn for kortere tid

**Riktig svar:** C

**Forklaring:** **Lavere P** over samme tid → **lavere kWh**. Dette er **K06**, ikke motor-η. Vern-dimensjon uten lastendring løser ikke forbruk.

**Kompetansemål:** K06

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

---

### Spørsmål VS19 *(scenario)*

**Kjøkken B20** — oppgaven antar **samtidig** bruk: vannkoker **2200 W**, micro **900 W**, kaffemaskin **1000 W** (cos φ = 1). Hva er **Ib**?

A) 13,0 A — OK med stor margin  
B) 21,7 A — over B20  
C) 17,8 A — akkurat på grensen uten margin  
D) **≈ 17,8 A** — **under B20** men **liten margin** · informer eier

**Riktig svar:** D

**Forklaring:** Sum P = 4100 W · Ib = 4100/230 ≈ **17,8 A** < 20 A. Scenarioet er **kjøkken B20**, ikke Phase 1 stue-sum.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

---

### Spørsmål VS20 *(scenario)*

**Panelovn kontor 1,8 kW, 230 V AC** (cos φ = 1) står på **3,5 timer** en dag. Eier spør: «Hvor mye **energi (kWh)** gikk det med?»

A) **6,3 kWh** (1,8 kW × 3,5 h)  
B) 1,8 kWh — effekt og energi er det samme  
C) 6300 kWh — watt ble ikke omregnet til kilowatt  
D) 5,4 kWh — regnet 1,8 × 3 timer uten desimal

**Riktig svar:** A

**Forklaring:** **E = P × t** · **kW × h = kWh**. Ikke identisk Phase 1 «2 kW × 2 h = 4 kWh» eller VS16 (2,5 kW × 2 h).

**Kompetansemål:** K06

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

---

### Spørsmål VS21 *(anvendt)*

Hva er **virkningsgrad η** for **motor**?

A) Lysutbytte i lumen per watt  
B) **η = P_ut / P_in**  
C) η = P_in / P_ut  
D) η = kWh per måned

**Riktig svar:** B

**Forklaring:** Motor-η er **ut/inn**. **LED vs. glød** er **energieffektivitet (K06)** — eget begrep i teori v1.0.1.

**Kompetansemål:** K06

**Leksjon-ID:** `vekselstrom-effekt/effekt-energi-virkningsgrad`

---

## L4 — Enfase og trefase

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

### Spørsmål VS22 *(scenario)*

Ny **komfyr** merket **11 kW, 400 V 3~**, cos φ ≈ 1. Hva er **fase-strøm I** (ca.)?

A) 47,8 A  
B) 27,5 A  
C) **≈ 15,9 A** (11000 / (1,73 × 400))  
D) 11 A

**Riktig svar:** C

**Forklaring:** Trefase: **I = P / (√3 × U_L-L × cos φ)**. **230 V** i nevneren er klassisk **ELE3030-feil** (L6).

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

---

### Spørsmål VS23 *(scenario)*

Lærling regner **11 kW komfyr** med **I = 11000 / 230 = 47,8 A** og konkluderer **B50**. Merkeplate sier **400 V 3~**. Hva er feilen?

A) cos φ må være 0,8  
B) 11 kW er for lite for trefase  
C) √3 skal **multipliseres med U**, ikke brukes som spenning  
D) **Feil spenning** — skal bruke **400 V L–L** og **√3** i trefaseformel

**Riktig svar:** D

**Forklaring:** **400 V trefase ≠ 230 V stikk**. Riktig I ≈ **15,9 A** — helt annen vernvurdering.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

---

### Spørsmål VS24 *(scenario)*

**Enfase panelovn 5000 W, 230 V** (cos φ = 1). Hvilken **Ib** er riktig?

A) **≈ 21,7 A** (5000/230)  
B) 4,3 A  
C) 15,9 A  
D) 32 A uten regning

**Riktig svar:** A

**Forklaring:** Enfase **L–N 230 V**: I = P/U. **Iz/vern-detalj** i andre moduler — her **I-beregning**.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

---

### Spørsmål VS25 *(scenario)*

**3000 W last**, cos φ = 1. Sammenlign **enfase 230 V** og **trefase 400 V L–L**. Hva er riktig **I per fase/leiter**?

A) Begge gir 13 A  
B) **Enfase ≈ 13,0 A** · **Trefase ≈ 4,3 A** per fase  
C) Trefase gir høyere I alltid  
D) Enfase ≈ 4,3 A · trefase ≈ 13 A

**Riktig svar:** B

**Forklaring:** 3000/230 ≈ **13 A** · 3000/(1,73×400) ≈ **4,3 A**. **Samme P — lavere fase-strøm på trefase**.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

---

### Spørsmål VS26 *(scenario)*

Montøren skal måle spenning på **vanlig stikkontakt i stue** (enfase). Hvilket **målepunkt og spenning** er riktig for **beregning av stikk-last**?

A) L–L **400 V**  
B) L–PE jordingsberegning  
C) **L–N ≈ 230 V AC**  
D) N–PE for å finne Ib

**Riktig svar:** C

**Forklaring:** Stikk = **enfase 230 V L–N**. **400 V L–L** er trefase mellom faser. **N–PE-prosedyre** = Måling-modul.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

---

### Spørsmål VS27 *(anvendt)*

Symmetrisk **trefase** aktiv effekt (ELE3030). Hvilken formel er riktig?

A) P = 3 × U × I  
B) P = U × I / √3  
C) P = 400 × I (uten cos φ)  
D) **P = √3 × U_L-L × I × cos φ**

**Riktig svar:** D

**Forklaring:** **U = 400 V L–L** · **√3 ≈ 1,73**. Ingen transformator- eller stjerne/delta-utledning.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

---

### Spørsmål VS28 *(anvendt)*

Hva er **√3** avrundet brukt på ELE3030?

A) **≈ 1,73**  
B) 1,41  
C) 2,00  
D) 3,00

**Riktig svar:** A

**Forklaring:** **1,41 ≈ √2** (RMS–topp) — **ikke** trefase. **3,0** er distraktor fra «3 faser».

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/enfase-trefase`

---

## L5 — Cos φ og reaktiv effekt

**Leksjon-ID:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`

### Spørsmål VS29 *(scenario)*

**Avtrekksvifte 230 V:** merkeplate **P = 1500 W**, **cos φ = 0,8**. Hva er **Ib**?

A) 6,5 A (P/U uten cos φ)  
B) **≈ 8,2 A** (1500 / (230 × 0,8))  
C) 10,0 A  
D) 4,1 A

**Riktig svar:** B

**Forklaring:** **I = P / (U × cos φ)**. cos φ = 1 gir **6,5 A** — **undervurdering** (teori-eksempel).

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`

---

### Spørsmål VS30 *(scenario)*

To laster: **ovn P = 2300 W, cos φ = 1** og **motor P = 2300 W, cos φ = 0,75** — begge **230 V**. Hvilken har **høyest strøm**?

A) Ovnen  
B) Lik strøm — samme P  
C) **Motoren** (I ≈ 13,3 A vs. ovn ≈ 10,0 A)  
D) Kan ikke sammenlignes uten Q-regning

**Riktig svar:** C

**Forklaring:** **Lavere cos φ → høyere I** ved samme P. **Ikke** motorteor — bare **Ib-formel**.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`

---

### Spørsmål VS31 *(scenario)*

Målt på **230 V enfase-last:** **I = 10 A**, **P = 2000 W**. Hva er **cos φ** (ca.)?

A) 1,00  
B) 0,50  
C) 0,75  
D) **≈ 0,87** (P/S = 2000/2300)

**Riktig svar:** D

**Forklaring:** S = U × I = **2300 VA** · cos φ = P/S ≈ **0,87**.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`

---

### Spørsmål VS32 *(scenario)*

Garagekurs dimensjonert med **Ib = P/U** (cos φ = 1) for **kompressor P = 4000 W, cos φ = 0,85**. Hva skjedde?

A) **Ib er undervurdert** — reell I ≈ 4000/(230×0,85) ≈ **20,5 A**, ikke ≈ 17,4 A  
B) Beregningen er alltid konservativ — trygg margin  
C) Strømmen blir lavere enn beregnet  
D) cos φ påvirker ikke Ib på motor

**Riktig svar:** A

**Forklaring:** **Antatt cos φ = 1 på motor** er klassisk feil. **Kondensatorbank** er utenfor pensum.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`

---

### Spørsmål VS33 *(anvendt)*

Hva er **tilsynelatende effekt S** (enfase)?

A) S = P × cos φ  
B) **S = U × I** (VA)  
C) S = Q / U  
D) S = kWh per time

**Riktig svar:** B

**Forklaring:** **S = U × I** · **P = S × cos φ**. Skille **W** og **VA** på eksamen.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`

---

### Spørsmål VS34 *(anvendt)*

Hva er riktig om **reaktiv effekt Q** og **strømregning (kWh)**?

A) Q vises direkte på strømmåleren som kWh  
B) cos φ = 0 er målet for alle anlegg  
C) **kWh forbruk følger aktiv effekt P** — Q påvirker **I/S**, ikke kWh direkte  
D) Q erstatter P i P = U × I

**Riktig svar:** C

**Forklaring:** **Reaktiv effekt** styrer **strøm** — **kWh** måles på **P**. **cos φ = 0** er teoretisk ekstrem (beholdt distraktor).

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`

---

## L6 — Typiske eksamensoppgaver og feil

**Leksjon-ID:** `vekselstrom-effekt/eksamen-feil`

### Spørsmål VS35 *(scenario)*

**Verksted:** ny **kompressor 400 V 3~**, **P = 5500 W**, **cos φ = 0,85**. Eksisterende **3-pol B16**. Hva er riktig **strømvurdering** (ELE3030-nivå)?

A) I ≈ 23,9 A — B16 for lite  
B) I ≈ 15,9 A — cos φ irrelevant  
C) I ≈ 6,5 A — B16 stort nok  
D) **I ≈ 9,4 A** — **B16 OK** for Ib (sjekk startstrøm/Iz i praksis — utenfor ren regning)

**Riktig svar:** D

**Forklaring:** I = 5500/(1,73×400×0,85) ≈ **9,4 A**. Distraktor **5500/230** er **feil U**. **Inrush** nevnes — ikke industridimensjonering.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/eksamen-feil`

---

### Spørsmål VS36 *(scenario)*

Eksamensscenario: «Motor merket 230 V, P og cos φ gitt — finn I.» Hva er **steg 1** i **5-stegs sjekklisten**?

A) **AC eller DC?** (nett vs. batteri)  
B) Regn √3 umiddelbart  
C) Slå opp Iz-tabell  
D) Tegn enlinjeskjema

**Riktig svar:** A

**Forklaring:** Sjekkliste: **AC/DC → enfase/trefase → cos φ → formel → enheter**. **Iz-tabell** = NEK · **enlinje** = Kretsskjema.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/eksamen-feil`

---

### Spørsmål VS37 *(scenario)*

På teoriprøven: «Beregn **Zs** for vernutløsning ved endepunkt.» Hvilket svar viser **modulgrense-forståelse**?

A) Zs = U/I fra lasten  
B) **Dette hører primært til jording/vern-modulen** — ikke kjernen i vekselstrøm  
C) Zs = √3 × U × I  
D) Zs = P × cos φ

**Riktig svar:** B

**Forklaring:** **Zs, Ik, utløsningstid** = jording + vern. Vekselstrøm kan **peke** dit — ikke **eie** beregningen.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/eksamen-feil`

---

### Spørsmål VS38 *(scenario)*

Distraktor på eksamen: «**cos φ = 0** gir lavest strøm og er best for anlegget.» Hva er riktig?

A) Ja — ingen reaktiv strøm  
B) cos φ = 0 er standard for norske boliger  
C) **cos φ nær 1 er effektivt** — **0 er teoretisk ekstrem**, ikke mål  
D) cos φ gjelder bare trefase

**Riktig svar:** C

**Forklaring:** **cos φ = 0** er **gyldig distraktor** (teori P2-5). **Motor** krever magnetiserende strøm — cos φ < 1, men **nær 1** er ønskelig.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/eksamen-feil`

---

### Spørsmål VS39 *(scenario)*

**B16-kurs** har allerede **varmtvannsbereder 3000 W** (cos φ = 1). Eier kobler **tilleggsvarme 2000 W** på samme kurs. Hva er **Ib** og vurdering?

A) Ib ≈ 8,7 A — fortsatt OK  
B) Ib ≈ 13 A — OK med margin  
C) Ib ≈ 17,4 A — grenseverdi OK  
D) **Ib ≈ 21,7 A** — **over B16** (5000/230) · egen kurs nødvendig

**Riktig svar:** D

**Forklaring:** **Sum Ib** på **samme kurs**. Integrert **eksamen-feil** — ikke separat modul.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/eksamen-feil`

---

### Spørsmål VS40 *(anvendt)*

Hvilket tema er **utenfor** `vekselstrom-effekt`-modulens kjerne på ELE3030?

A) **Transformatorberegning og star-delta-motor**  
B) P = U × I × cos φ  
C) Spenningsfall med Ohms lov  
D) kWh fra P × t

**Riktig svar:** A

**Forklaring:** Modulen dekker **AC-effekt, √3, cos φ intro** — **ikke** elkraft-dypdykk. **Star-delta** er eksplisitt utenfor scope.

**Kompetansemål:** K05

**Leksjon-ID:** `vekselstrom-effekt/eksamen-feil`

---

## Vedlegg — fasitnøkkel

| ID | Svar | Leksjon | Type | K |
|----|:----:|---------|------|---|
| VS01 | B | L1 | scenario | K05 |
| VS02 | C | L1 | scenario | K05 |
| VS03 | D | L1 | scenario | K05 |
| VS04 | A | L1 | scenario | K05 |
| VS05 | B | L1 | scenario | K05 |
| VS06 | C | L1 | anvendt | K05 |
| VS07 | D | L1 | anvendt | K05 |
| VS08 | A | L2 | scenario | K05 |
| VS09 | B | L2 | scenario | K05 |
| VS10 | C | L2 | scenario | K05 |
| VS11 | D | L2 | scenario | K05 |
| VS12 | A | L2 | scenario | K05 |
| VS13 | B | L2 | anvendt | K05 |
| VS14 | C | L2 | anvendt | K05 |
| VS15 | D | L3 | scenario | K05 |
| VS16 | A | L3 | scenario | K06 |
| VS17 | B | L3 | scenario | K06 |
| VS18 | C | L3 | scenario | K06 |
| VS19 | D | L3 | scenario | K05 |
| VS20 | A | L3 | scenario | K06 |
| VS21 | B | L3 | anvendt | K06 |
| VS22 | C | L4 | scenario | K05 |
| VS23 | D | L4 | scenario | K05 |
| VS24 | A | L4 | scenario | K05 |
| VS25 | B | L4 | scenario | K05 |
| VS26 | C | L4 | scenario | K05 |
| VS27 | D | L4 | anvendt | K05 |
| VS28 | A | L4 | anvendt | K05 |
| VS29 | B | L5 | scenario | K05 |
| VS30 | C | L5 | scenario | K05 |
| VS31 | D | L5 | scenario | K05 |
| VS32 | A | L5 | scenario | K05 |
| VS33 | B | L5 | anvendt | K05 |
| VS34 | C | L5 | anvendt | K05 |
| VS35 | D | L6 | scenario | K05 |
| VS36 | A | L6 | scenario | K05 |
| VS37 | B | L6 | scenario | K05 |
| VS38 | C | L6 | scenario | K05 |
| VS39 | D | L6 | scenario | K05 |
| VS40 | A | L6 | anvendt | K05 |

**Fasitfordeling:** A = 10 · B = 10 · C = 10 · D = 10  
**Scenario/anvendt:** 29 scenario + 11 anvendt = 72,5 % situasjonsbasert

---

## Vedlegg — dekning og modulgrense

| Tema | Spørsmål (ca.) | Modul |
|------|:--------------:|-------|
| RMS / AC-grunnlag | VS01, VS03, VS07 | VS |
| Effekt P = UI | VS02, VS04, VS05 | VS |
| 50 Hz / periode | VS06 | VS |
| Ohm / spenningsfall | VS08–VS14 | VS |
| Energi kWh | VS16, VS20 | VS |
| η / K06 | VS17, VS18, VS21 | VS |
| Ib sum / cos φ | VS15, VS19, VS39 | VS |
| Enfase 230 V | VS24, VS26 | VS |
| Trefase / √3 | VS22, VS23, VS25, VS27, VS28, VS35 | VS |
| cos φ / S / Q | VS29–VS34 | VS |
| Eksamen / modulgrense | VS36–VS40 | VS |

**Unngått (henvisning i distraktor/forklaring):** Iz-tabell (NEK) · Zs/jordfeil · RCD · CAT/måleprosedyre · enlinjeskjema · Phase 1 ren enhetsquiz · identisk P1 sum 2370 W
