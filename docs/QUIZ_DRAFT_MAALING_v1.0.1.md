# El-Teori — Quiz-utkast Måling og feilsøking (Phase 2)

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Måling og feilsøking Quiz Production  
**Status:** `APPROVED` — klar for mikroleksjoner/seed etter review v2  
**Kilde:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1 · [THEORY_MAALING_CORRECTIONS.md](./THEORY_MAALING_CORRECTIONS.md) · [QUIZ_REVIEW_MAALING.md](./QUIZ_REVIEW_MAALING.md) v1.0.0

**Quiz-notat:** Spenningsmåling følger **korrekt TN-tolkning** (L–N ≈ L–PE ≈ 230 V · N–PE ≈ 0 V). Verifikasjon refererer **NEK 400-6**. v1.0.1 retter **M05, M14, M23, M34** (P1-overlap) og **fasitnøkkel**.

**Omfang:** 6 leksjoner × variabel fordeling = **40 spørsmål**

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 7 | `multimeter-u-i-r` |
| L2 | 7 | `stromtang-belastning` |
| L3 | 7 | `kontinuitet-pe` |
| L4 | 7 | `isolasjon-feilsoking` |
| L5 | 6 | `systematisk-feilsoking` |
| L6 | 6 | `malefeil-eksamen` |

**Modul-ID:** `maaling-feilsoking`  
**Leksjon-ID:** `maaling-feilsoking/{lesson_slug}`

**Statistikk:** 28 situasjonsbaserte spørsmål (70 %) · 12 anvendte spørsmål · alle **K05**  
**Fasitfordeling:** A = 10 · B = 10 · C = 10 · D = 10

**Modulgrense:** Ingen Iz-tabell · Zs-beregning · B/C/D-valg · FEL/NEK-hierarki — henvises til andre moduler.

---

## L1 — Multimeter — spenning, strøm og motstand

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

### Spørsmål M01 *(scenario)*

Lærlingen skal måle om det er **230 V** på stikk i stue. Han setter multimeteret i **A (ampere)**-modus og kobler probene parallelt over stikket «for å være sikker på at det virker». Hva er den umiddelbare faren?

A) Lav impedans i strøm-modus gir **kortslutning** over stikket — skade på meter og fare  
B) Han måler for høy impedans og får 0 V  
C) Spenning kan bare måles med spenningsprøver, aldri multimeter  
D) Strømmodul gir for høy reading som ser ut som 400 V

**Riktig svar:** A

**Forklaring:** Spenning = **parallelt** (U-modus). Strøm-modus = **serie/lav impedans** — parallelt over 230 V er klassisk feil som kortslutter. Modus **før** probene settes.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

---

### Spørsmål M02 *(scenario)*

Eier melder **ingen strøm på kjøkken**. **B20** står **ut**. Montøren måler **0 V L–N** på stikk — forventet. Han slår inn vernet — det **løser umiddelbart igjen**. All last er frakoblet, **230 V L–N** ved tavle på tom kurs. Hva er riktig neste steg?

A) Bytt B20 — vernet er defekt  
B) **Koble til én og én last** med strømtang/multimeter — finn jordfeil eller defekt utstyr (eliminasjon)  
C) Mål **Zs** og regn ut kortslutningsstrøm  
D) Oppgrader til B25 — kursen trenger mer kapasitet

**Riktig svar:** B

**Forklaring:** Umiddelbar utløsning på tom kurs tyder på feil i **fast installasjon** eller **tilkoblet last** ved eliminasjon. Bytte vern uten å finne årsak er symptombehandling — feilsøking først.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

---

### Spørsmål M03 *(scenario)*

Beboer klager på **flimrende lys** og **ovn varmer dårlig**. Du måler ved stikk: **L–N = 230 V**, **L–PE = 228 V**, **N–PE = 42 V**. Hva peker målingen mest sannsynlig mot?

A) Frisk TN-installasjon — alt normalt  
B) Brudd i PE — jordleder mangler  
C) **Løs eller brudd i nøytral** — N flyter ikke på referansepotensial  
D) For lite vern — må oppgraderes til B25

**Riktig svar:** C

**Forklaring:** Frisk TN: **N–PE ≈ 0 V**. Forhøyet **N–PE** med normal **L–N** tyder på **nøytralfeil** — spenningsfall og flimring følger. PE-kontinuitet kan være OK; dette er ikke jording-modulens Zs-tema.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

---

### Spørsmål M04 *(scenario)*

Kaffemaskin «surler» og **varmer dårlig**. **L–N = 218 V** uten last, **195 V** når maskinen er på. **B16** står. Hva bør du mistenke **først**?

A) **Løs forbindelse** eller dårlig klemme i kurs — spenningsfall under last  
B) Vern er for stort — bytt til B10  
C) Multimeter viser feil — bruk megger  
D) RCD er for følsom

**Riktig svar:** A

**Forklaring:** Stort **spenningsfall under last** uten at vern har løst tyder på **høy impedans** (løs N, løs klemme) — ikke nødvendigvis for lite vern. Kombiner med **strømmåling** (L2).

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

---

### Spørsmål M05 *(scenario)*

Montøren skal bytte stikk på **avspente B16-kurs**. Multimeter viser **0 V L–N** på kursen han skal jobbe på. I **nabokurs** i samme tavle (fortsatt aktiv) måler han **85 V L–N uten last**. Kollegaen sier: «Din kurs er 0 V — start demontering.» Hva er riktig etter **FSE**?

A) Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V  
B) Mål strøm i serie på kursen — det bekrefter avspenning  
C) Megger 500 V på avspente kurs erstatter spenningsprøver  
D) **Multimeter 0 V er ikke tilstrekkelig** — **spenningsprøver på alt du skal røre** og vurder **felles N / indusert spenning** i anlegget

**Riktig svar:** D

**Forklaring:** **0 V** på avspent kurs + **villedende spenning** i nabolag (fantom/indusert — jf. L6) viser at multimeter alene ikke erstatter **fem-stegs avspenning** med **spenningsprøver**. Phase 2 tester **feilsøkingsdisiplin under falsk trygghet** — ikke P1-recall «0 V = trygt?».

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

---

### Spørsmål M06 *(scenario)*

Du skal feilsøke i **hovedfordeling** (230/400 V, inntak nær nett). Multimeteret i bilen er merket **CAT II 250 V**. Hva er riktig vurdering?

A) CAT II er nok — det er bare 230 V  
B) Bruk instrumentet raskt — transienter varer millisekunder  
C) Stikk er CAT II, derfor tavle også  
D) **Utilstrekkelig CAT** — tavle krever typisk **CAT III** (eller høyere)

**Riktig svar:** D

**Forklaring:** **Målepunkt** bestemmer CAT — tavle ≠ stikk. Feil kategori kan gi **instrumentødeleggelse og personskare** ved transienter. Phase 1 ga tabell — her tester vi **valg under feilsøking**.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

---

### Spørsmål M07 *(scenario)*

Montøren skal bekrefte om **230 V** finnes på **L** i en gruppe i tavle (vern inne). Hvordan kobles multimeteret?

A) **Serie** — bryt krets og led strøm gjennom meter  
B) Ω-modus mellom L og N med kurs live  
C) **Parallelt** — **U-modus** mellom L og N (eller L og PE som referanse)  
D) Tang rundt L og N samtidig

**Riktig svar:** C

**Forklaring:** Spenning måles **parallelt** i **U-modus**. Serie = strøm. Ω live = meningsløst/feil.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/multimeter-u-i-r`

---

## L2 — Strømtang og belastningsmåling

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

### Spørsmål M08 *(scenario)*

Lærlingen klemmer strømtangen rundt **hele kabelen** (L+N) på komfyrkurs og leser **0 A**. Han konkluderer «ingen forbruk — kursen er død». Hva er feilen?

A) **Kun én strømførende leder** (typisk L) skal gjennom tangen — L+N kansellerer magnetfeltet  
B) Tang måler bare DC — komfyr er AC  
C) 0 A betyr alltid at vern er utløst  
D) Han skulle brukt Ω-modus i stedet

**Riktig svar:** A

**Forklaring:** L og N bærer like strømmer motsatt vei → **felt ≈ 0**. Klem **kun L** (eller N alene). Klassisk felt- og eksamensfeil.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

---

### Spørsmål M09 *(scenario)*

Næringskjøkken: **B32** løser **hver dag kl. 11:30**. Om morgenen holder det. Strømtang på **L** kl. 11:00 viser **28 A** steady-state. Hva er mest sannsynlig?

A) Defekt B32 — bytt vern  
B) **Overlast nær In** — termisk utløsning over tid; vurder fordeling av last eller kursdimensjonering  
C) Kortslutning — kall brannvesen  
D) Jordfeil — mål megger først

**Riktig svar:** B

**Forklaring:** **28 A på B32** over lang tid → **termisk** utløsning. Tidspunkt matcher lunsjlast. Ikke «defekt vern» uten belastningsbilde — **målt I** vs. **In**.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

---

### Spørsmål M10 *(scenario)*

Ny **kompressor** på egen kurs. Vern **løser ved hver oppstart** i **under ett sekund**, deretter OK i drift. Strømtang viser **kortvarig 90 A**, deretter **12 A**. Hva skiller dette fra overlast?

A) Overlast gir også kortvarig 90 A — identisk  
B) Kompressor trenger alltid større vern uten måling  
C) **Kortvarig høy strøm ved start (inrush)** vs. **langvarig Ib > In** — vurder karakteristikk/vern (henvisning vern-modul), ikke bare «for mye strøm»  
D) Tang kan ikke brukes på motor

**Riktig svar:** C

**Forklaring:** **Inrush** = sekunder/brøkdeler. **Overlast** = vedvarende over **In**. Feilsøking skiller **mønster** — uten å duplisere B/C/D-valg som hovedtema.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

---

### Spørsmål M11 *(scenario)*

Eier har koblet **2300 W** panelovn + **800 W** vannkoker på samme **B16**-kurs (alt på samtidig). Hva er **beregnet** total strøm approximativt — og hva peker det mot?

A) **≈ 13,5 A** — innen B16, men lite margin; lang drift nær In kan gi termisk utløsning  
B) 3 A — ingen problem  
C) 32 A — umiddelbar kortslutning  
D) Kan ikke beregnes uten cos φ-tabell fra NEK 400

**Riktig svar:** A

**Forklaring:** I ≈ (2300+800)/230 ≈ **13,5 A**. Innen **In=16 A** men **lite margin** ved samtidighet. Feilsøking: **beregning + tang** — ikke NEK-tabelloppslag.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

---

### Spørsmål M12 *(scenario)*

Stuebelysning **flimrer**. Multimeter viser **230 V L–N** uten last. Strømtang på L viser **0,8 A** med lys på, men eier sier det er «bare LED». Du mistenker **delvis kort** eller **løs klemme**. Hva styrker hypotesen best?

A) **Kombiner U og I** — mål spenning **under samme last** som strømmen ble målt med  
B) Bytt alle LED-pærer før måling  
C) Mål isolasjon med multimeter Ω live  
D) Regn Zs — jording-modulen

**Riktig svar:** A

**Forklaring:** **U uten last** + **I med last** gir ufullstendig bilde. Mål **U under last** samtidig — spenningsfall avslører **impedansfeil**.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

---

### Spørsmål M13 *(scenario)*

**RCD 30 mA** har løst ut. Kollegaen tar strømtangen og klemmer den rundt **PE-leder** «for å se jordfeilstrøm». Hva er riktig?

A) **Feil metode** — jordfeil diagnostiseres med **megger/isolasjon** og **PE-kontinuitet**, ikke tang på PE  
B) God idé — PE bærer feilstrøm  
C) Tang på L+N+PE gir sum av feilstrøm  
D) RCD-tripping krever Zs-måling først

**Riktig svar:** A

**Forklaring:** Tang måler **strøm i én strømførende leder** i normal/feilsøkingskontekst — ikke som erstatning for **isolasjons-** eller **kontinuitetsmåling** ved RCD-feil.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

---

### Spørsmål M14 *(scenario)*

Næringskjøkken: **B32** har **trippet ved lunsj** to dager på rad. Kunden vil **ikke** stenge kursen — produksjon pågår. Kl. 11:10 skal montøren **dokumentere steady-state I** på **L** og vurdere **overlast-hypotese** (sammenlign med **In = 32 A**). Hva velger han?

A) **Strømtang på L** — måler **≈28 A** uten seriebrudd; grunnlag for overlast-vurdering  
B) Multimeter 10 A-stikk **i serie** — krever brudd i kretsen og stopper produksjon  
C) Megger **L–PE** på live kurs — jordfeildiagnose, ikke belastning  
D) Ω-modus **L–N live** — gir spenning, ikke driftsstrøm

**Riktig svar:** A

**Forklaring:** **Tavle-kontekst + dokumentert målt I** kobler til M09/M31 — overlast feilsøkes med **tang uten seriebrudd**, ikke generelt P1 «tang vs multimeter». **28 A nær In** over tid → termisk utløsning.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/stromtang-belastning`

---

## L3 — Kontinuitetsmåling og PE-kontroll

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

### Spørsmål M15 *(scenario)*

Beboer kjenner **svak støt** på **vaskemaskin**. **RCD har ikke løst**. Kurs avspent: **PE stikk → PE tavle = 8 Ω**. Hva er konklusjonen?

A) 8 Ω er OK — RCD ville løst ved feil  
B) Mål **isolasjon** — PE er irrelevant  
C) Bytt RCD til 10 mA  
D) **Brudd/løs PE** — skal være **<< 1 Ω**; reparer før bruk

**Riktig svar:** D

**Forklaring:** PE-kontinuitet skal være **svært lav R**. 8 Ω = **brudd/løs klemme** — «prikk» uten RCD-tripping er mulig. **Kontinuitet**, ikke Zs-regning (jording-modul).

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

---

### Spørsmål M16 *(scenario)*

Ved sluttkontroll sier lærlingen: «**PE har 50 MΩ** — utmerket jord.» Han brukte **megger L–PE** og kaller det «PE-kontinuitet». Hva er feilen?

A) 50 MΩ er for lavt — bytt kabel  
B) PE skal ha **høy MΩ** — han har rett  
C) **Kontinuitet = lav Ω (≈ 0)** · **Isolasjon = høy MΩ** — han har målt feil størrelse for «PE OK»  
D) PE måles med tang i drift

**Riktig svar:** C

**Forklaring:** **Kontinuitet** og **isolasjon** har **motsatte** forventninger. Høy MΩ på L–PE = **god isolasjon** — ikke bevis på **uavbrutt PE-leder**.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

---

### Spørsmål M17 *(scenario)*

Nytt **våtrom** — inspektør spør om **utjevningsforbindelser** er kontrollert. Hvilken måling dokumenterer at **rør/kummer** er koblet til jordnett?

A) **Spenning L–N** ved stikk  
B) Zs ved stikk — full jording-modul  
C) **Kontinuitet (lav Ω)** mellom utjevningspunkt og **PE/ hovedjord** — avspent kurs  
D) Megger 500 V på live armatur

**Riktig svar:** C

**Forklaring:** Utjevning verifiseres med **kontinuitet** — ikke spenning, ikke Zs-beregning. Jording-modul dekker **teori** — her **målemetode** i våtrom.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

---

### Spørsmål M18 *(scenario)*

Montøren får **pip** på multimeter i kontinuitetsmodus PE stikk–tavle. Protokollen krever **tall**. Hva dokumenterer han?

A) **Målt Ω-verdi** (f.eks. 0,15 Ω) — pip er rask sjekk, ikke verifikasjonsdokumentasjon alene  
B) «Pip = OK» — ingen tall nødvendig  
C) «PE finnes» — uten verdi  
D) Spenning L–PE = 230 V

**Riktig svar:** A

**Forklaring:** **FEL § 12** / verifikasjon krever **dokumenterte måleresultater** — ikke bare lyd. Phase 1 intro — Phase 2 tester **feltpraksis**.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

---

### Spørsmål M19 *(scenario)*

Kollegaen vil «raskt sjekke PE» ved å kjøre **megger 500 V** på **live stikk** «uten å slå av — det går jo bra med riktig hansker». Hva er riktig?

A) Aldri — **avspent, låst, spenningsprøver** før megger; live test er farlig og feil  
B) OK med PPE klasse 00  
C) Megger på live er standard for PE-kontinuitet  
D) Bare L–N trenger avspenning

**Riktig svar:** A

**Forklaring:** Megger = **høy testspenning** — kun **avspent** krets. Live = **farlig** og **ugyldig** resultat. Skiller fra Phase 1 generell «megger finnes».

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

---

### Spørsmål M20 *(scenario)*

Etter **stikkbytte** på bad trippes **RCD** når hårføner brukes. **230 V L–N** OK. **PE-kontinuitet stikk–tavle = 0,3 Ω**. **Megger L–PE = 0,8 MΩ** (lav). Hva er mest sannsynlig feil?

A) Defekt hårføner alene — ingen installasjonsfeil  
B) **Feil kobling i stikk** — f.eks. **N og PE byttet** eller PE på feil klemme  
C) RCD for følsom  
D) Zs for høy — beregn i jording-modul

**Riktig svar:** B

**Forklaring:** Lav **L–PE isolasjon** + RCD-tripping etter **eget arbeid** → sjekk **kobling**, ikke bare utstyr. PE-kontinuitet kan være OK mens **isolasjon** avslører feil.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

---

### Spørsmål M21 *(scenario)*

Lærlingen sier: «**PE-kontinuitet 0,2 Ω** og **Zs-måling 1,8 Ω** er det samme — begge måler jord.» Hva er riktig?

A) Han har rett — begge er jordingsmotstand  
B) **Kontinuitet** = uavbrutt PE **punkt-til-punkt** · **Zs** = **total feilsløkke** for utkobling — ulike mål (jording-modul dekker Zs-teori)  
C) Zs måles med multimeter pip  
D) Kontinuitet krever megger 500 V

**Riktig svar:** B

**Forklaring:** Modulgrense: denne modulen eier **kontinuitet som feilsøking** — **Zs** henvises til jording/P1 `jordingsmotstand`. Unngår duplikat.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/kontinuitet-pe`

---

## L4 — Isolasjonsmåling og feilsøking

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

### Spørsmål M22 *(scenario)*

**RCD 30 mA** utløser når det **regner**. Inne tørt. **Utelys-kurs** mistenkes. Avspent: **L–PE = 0,4 MΩ**, **L–N = 18 MΩ**. Hva er neste steg?

A) Reset RCD og observer  
B) Bytt RCD — den er gammel  
C) **Feilsøk utelys/boks** — fukt og **L–PE lekkasje**; reparer og **mål på nytt**  
D) Øk vern til B20

**Riktig svar:** C

**Forklaring:** **Lav L–PE** + **fukt-symptom** = klassisk **isolasjonssvikt** utendørs. **L–N OK** avgrenser feil mot jord. Ikke reset uten å finne lekkasje.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

---

### Spørsmål M23 *(scenario)*

Stuekurs etter ny installasjon. Eier krever: «**Megge med TV og ruteren tilkoblet** — dere er ferdige på fem minutter.» Første test med alt på: **L–PE = 0,35 MΩ** (minimum oppgitt **≥ 1 MΩ**). **Avspent**, elektronikk **frakoblet**: **L–PE = 22 MΩ**. Hva er riktig konklusjon?

A) Kursen har **permanent jordfeil** — ikke idriftsett  
B) Multimeter Ω gir samme svar — megger er unødvendig  
C) **Tilkoblet elektronikk ga falskt lav MΩ** — frakoble før megger; **OK etter riktig prosedyre**  
D) 0,35 MΩ er akseptabelt i bolig når elektronikk står på

**Riktig svar:** C

**Forklaring:** **500 V DC** + tilkoblet elektronikk kan gi **villedende lav isolasjon** — Phase 2 tester **tolking og konsekvens**, ikke P1-prosedyre «frakoble elektronikk» som isolert regel. Etter frakobling: **22 MΩ** oppfyller oppgitt krav.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

---

### Spørsmål M24 *(scenario)*

Sluttkontroll: montøren har målt **L–N = 8 MΩ** og skriver «isolasjon OK». Inspektør avviser. Hva mangler mest sannsynlig?

A) Han skulle brukt spenning L–N live  
B) **L–PE og N–PE** — alle kombinasjoner skal måles ved verifikasjon/feilsøking  
C) 8 MΩ er for høyt  
D) Kun Zs gjenstår

**Riktig svar:** B

**Forklaring:** **L–N alene** gir ufullstendig bilde — feil kan sitte **L–PE** eller **N–PE**. Full serie målinger — dokumentert i protokoll.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

---

### Spørsmål M25 *(scenario)*

Ny garasjekurs: **L–PE = 0,3 MΩ** (minimumskrav oppgitt **≥ 1 MΩ**). Eier vil ha strøm «til helgen». Hva er riktig?

A) Idriftsett — 0,3 MΩ er nok for garasje  
B) Bytt RCD — da holder det  
C) Legg til extra PE — da slipper du megger  
D) **Ikke idriftsett** — **reparer, tørk, megger på nytt** til krav oppfylt

**Riktig svar:** D

**Forklaring:** Under **minimum** = **feil** — fukt, skade eller klemme. **FEL § 12** krever forsvarlig anlegg — ikke «nær nok».

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

---

### Spørsmål M26 *(scenario)*

**RCD trippes** på stuekurs. Ved **tavle** med **alle stikk frakoblet**: **L–PE = 25 MΩ** OK. Koble til **lampe A** — tripping. **Lampe B** — OK. Hva peker dette mot?

A) Feil i **fast installasjon** i vegg  
B) Defekt **RCD** — bytt  
C) **Defekt utstyr (lampe A)** eller tilkobling — eliminasjon lokaliserte feilen  
D) Zs for høy i hele boligen

**Riktig svar:** C

**Forklaring:** **Eliminasjon**: god isolasjon ved tavle + feil ved **én last** = feil i **utstyr/tilkobling**, ikke kabel i vegg.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

---

### Spørsmål M27 *(scenario)*

Kunde: «**RCD trippes bare om vinteren** når det er kaldt i garasje.» Inne i garasje: **L–PE varierer 0,6–1,2 MΩ** avhengig av temperatur. Hva er sannsynlig?

A) RCD er for følsom — bytt til 300 mA  
B) **Fukt/kondens** påvirker isolasjon — feilsøk varme/kabel/boks, ikke bare reset  
C) Høy MΩ betyr jordfeil  
D) Vern B16 er for lite

**Riktig svar:** B

**Forklaring:** **Temperatur-/fuktavhengig** isolasjon = **degradering** eller **kondens** — typisk **intermittent** RCD. Megger + inspeksjon — ikke vern/RCD-bytte blindt.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

---

### Spørsmål M28 *(scenario)*

Multimeter i **Ω** viser **2 MΩ** mellom L og PE på **avspent** kurs. Kollegaen sier «2 MΩ er bra — ingen megger nødvendig». Inspektør krever megger. Hvem har rett?

A) Kollegaen — multimeter er nok  
B) Begge — samme måling  
C) Ingen — kun visuell inspeksjon gjelder  
D) **Inspektør** — **megger** med **høy testspenning** avslører **svak isolasjon** multimeter ikke ser

**Riktig svar:** D

**Forklaring:** Multimeter **lav testspenning** vs. megger **500 V DC** — ulike **følsomheter**. Verifikasjon/feilsøking krever **riktig instrument** — ikke Phase 1 «navn på boks».

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/isolasjon-feilsoking`

---

## L5 — Systematisk feilsøking

**Leksjon-ID:** `maaling-feilsoking/systematisk-feilsoking`

### Spørsmål M29 *(scenario)*

**Hele kontorfløy** mister strøm kl. 08:00. **Kantine** (egen kurs) har strøm. **Felles RCD/hoved** for kontor står ut. Hvor starter du?

A) Feilsøk **enkelt kontorrom** tilfeldig  
B) Mål **Zs** på hvert kontor  
C) Bytt alle gruppevern  
D) **Tavle + enlinjeskjema** — avgrense **felles nivå** vs. lokal kurs; deretter **hypotese → måling**

**Riktig svar:** D

**Forklaring:** Symptom på **felles nivå** — feilsøking starter der **symptomet** sitter i hierarki, ikke «nærmeste stikk». Vern-selektivitet som **referanse**, ikke hovedtema.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/systematisk-feilsoking`

---

### Spørsmål M30 *(scenario)*

**RCD 30 mA** utløser ved vaskemaskin. Montørens **første handling**?

A) Bytt RCD  
B) Reset og «se om det holder»  
C) Skru opp vern  
D) **Eliminer utstyr** + **megger L–PE** / **PE-kontinuitet** — bekreft jordfeil/isolasjon før komponentbytte

**Riktig svar:** D

**Forklaring:** L5-tabell: **RCD utløser** → **megger/PE**, ikke reset eller bytte RCD først. **Symptom ≠ defekt RCD**.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/systematisk-feilsoking`

---

### Spørsmål M31 *(scenario)*

**B16** løser **etter 20–30 minutter** med ovn og varmeovn på samme kurs. Umiddelbar utløsning **skjer ikke**. Første **målevalg**?

A) Megger L–PE  
B) **Strømtang på L** — bekreft **vedvarende høy I** nær/over **In** (overlast)  
C) Zs-beregning  
D) Bytt til B25 umiddelbart

**Riktig svar:** B

**Forklaring:** **Tripping etter tid** → **termisk/overlast**-hypotese → **I-måling**. Ikke jordfeil-verktøy som første steg.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/systematisk-feilsoking`

---

### Spørsmål M32 *(scenario)*

Du har reparert **løs PE-klemme** etter «prikk»-meldings. Hva krever **FEL § 12** før overskjøt til eier?

A) Kun «fikset» på SMS  
B) **Relevante målinger på nytt** (kontinuitet, ev. isolasjon) + **funksjonstest** — dokumentert  
C) RCD testknapp alene  
D) Ingen kontroll ved reparasjon

**Riktig svar:** B

**Forklaring:** Etter reparasjon: **verifiser** at tiltaket løste problemet — **mål på nytt**, ikke bare visuell OK.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/systematisk-feilsoking`

---

### Spørsmål M33 *(scenario)*

**RCD** i tavle med **8 kurser** tripper. Du kobler fra **4 kurser** — RCD holder. Koble fra **2 til** av de gjenværende — tripper igjen. Hva har du gjort?

A) Tilfeldig prøving uten metode  
B) **Halvering/eliminasjon** — innsnevret feil til **2 aktive kurser**  
C) Ødelagt RCD ved testing  
D) Full Zs-kontroll nødvendig først

**Riktig svar:** B

**Forklaring:** **Systematisk eliminasjon** — halver problemrommet til **lokal kurs** er identifisert. Kjerne L5-metode.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/systematisk-feilsoking`

---

### Spørsmål M34 *(scenario)*

**B16** står **ut** på soveromskurs. Eier: «**ingen strøm.**» **230 V L–N** ved tavle på kurs (kabel OK). **Ingen last** tilkoblet. Vern **løser umiddelbart** ved innkobling. Første **målevalg**?

A) Strømtang på L — finn **overlast** (typisk ved tripping **etter tid**)  
B) Bytt B16 — vernet er defekt  
C) Reset og «se om det holder» — symptom er «løst»  
D) **Megger L–PE / PE-kontinuitet** — umiddelbar utløsning **uten last** tyder **kort/jordfeil**, ikke overlast

**Riktig svar:** D

**Forklaring:** **Utløst vern = observasjon (symptom)** — **årsak** finnes med **måling**. Umiddelbar utløsning uten last peker mot **hard feil** (kort/jordfeil/isolasjon), ikke overlast (M31). Phase 2 tester **målevalg**, ikke meta-definisjon alene.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/systematisk-feilsoking`

---

## L6 — Målefeil og eksamensfeller

**Leksjon-ID:** `maaling-feilsoking/malefeil-eksamen`

### Spørsmål M35 *(scenario)*

Montøren byttet **stikk på bad**. Eier: «**RCD tripper** med hårføner.» Montøren viser **230 V L–N** og sier «anlegget er OK». Hva er **faglig mangler**?

A) **230 V L–N sier ingenting om PE-kobling/isolasjon** — mål **PE-kontinuitet** og **megger L–PE** etter stikkarbeid  
B) 230 V L–N beviser full **NEK 400-6**-verifikasjon  
C) Han skulle målt Zs  
D) RCD testknapp er nok dokumentasjon

**Riktig svar:** A

**Forklaring:** L6 integrert scenario — **spenning alene ≠ verifisert**. Etter stikkarbeid: **kontinuitet + isolasjon** — klassisk ELE3030.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/malefeil-eksamen`

---

### Spørsmål M36 *(scenario)*

Fire påstander om måling. Hvilken er **feil**?

A) Tang rundt **kun L** gir riktig I  
B) Megger krever **avspent** krets  
C) **Megger på live sparer tid** — alltid tillatt med hansker  
D) 0 V på multimeter krever **spenningsprøver** før inngrep

**Riktig svar:** C

**Forklaring:** «**Finn feil påstand**» — C er livsfarlig og faglig absurd. L6 topp 10 #3.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/malefeil-eksamen`

---

### Spørsmål M37 *(scenario)*

Stikk viser **90 V L–N** uten last — «rar» middels spenning. Ingen vern utløst. Under **liten last** faller spenningen til **0 V**. Hva er sannsynlig?

A) Normal variasjon i nett  
B) Defekt multimeter  
C) **Fantom-/indusert spenning** ved **åpen eller høyimpedans nøytral** — test under last og sjekk **N–PE**  
D) For lav Zs

**Riktig svar:** C

**Forklaring:** **Spenning alene ≠ fungerende krets**. Åpen N + kapasitiv kobling gir **villedende U** — test med **last** og **N–PE**.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/malefeil-eksamen`

---

### Spørsmål M38 *(scenario)*

**RCD** trippes i bolig. Eier ber deg «**bare resette** — vi har dårlig tid». Hva er riktig?

A) Reset er nok — RCD er selvtestet  
B) Reset 3 ganger — da holder det statistisk  
C) Bytt RCD — raskere enn feilsøk  
D) Reset uten feilsøk er **farlig** — **finn årsak** med **isolasjon/PE/eliminasjon** først

**Riktig svar:** D

**Forklaring:** L6 #8 — **reset uten feilsøk** = gjentatt tripping og uadressert jordfeil/brannrisiko.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/malefeil-eksamen`

---

### Spørsmål M39 *(scenario)*

Eksamensspørsmål om **tripping på kjøkkenkurs**. Hvilken **første handling** hører **ikke** hjemme i **måling/feilsøking**-modulen som riktig svar?

A) Strømtang for overlast  
B) **Regn Zs og sammenlign med tabell 41A** — jording/vern-dimensjonering, ikke første feilsøkingssteg her  
C) Megger L–PE ved RCD-tripping  
D) PE-kontinuitet ved «prikk»

**Riktig svar:** B

**Forklaring:** **Modulgrense** L6 — Zs-tabell er **jording/vern**, ikke standard **første måling** i feilsøkingsscenario på denne modulen.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/malefeil-eksamen`

---

### Spørsmål M40 *(scenario)*

Du har **2 minutter** på eksamen og skal velge **målerutine** før probene settes på **ukjent feil** i tavle. Hva er **beste rekkefølge**?

A) Mål alt tilfeldig — tid spart  
B) Start med megger live  
C) Bytt vern først — så mål  
D) **Symptom → instrument (U/I/Ω/megger/tang) → sikkerhet (CAT, avspenning) → mål og noter**

**Riktig svar:** D

**Forklaring:** L6 **5-stegs sjekkliste** — systematikk slår gjetting under tidspress.

**Kompetansemål:** K05

**Leksjon-ID:** `maaling-feilsoking/malefeil-eksamen`

---

## Moduloppsummering

| Metrikk | Verdi |
|---------|-------|
| Totalt spørsmål | **40** |
| Scenario | **28 (70 %)** |
| Anvendt/konsept | **12 (30 %)** — alle koblet til målevalg, ikke rene definisjoner |
| Kompetansemål | **K05 (100 %)** |
| Fasit A/B/C/D | **10 / 10 / 10 / 10** |

### Fasitnøkkel (kompakt)

| Spørsmål | Svar | Spørsmål | Svar | Spørsmål | Svar | Spørsmål | Svar |
|:--------:|:----:|:--------:|:----:|:--------:|:----:|:--------:|:----:|
| M01 | A | M11 | A | M21 | B | M31 | B |
| M02 | B | M12 | A | M22 | C | M32 | B |
| M03 | C | M13 | A | M23 | C | M33 | B |
| M04 | A | M14 | A | M24 | B | M34 | D |
| M05 | D | M15 | D | M25 | D | M35 | A |
| M06 | D | M16 | C | M26 | C | M36 | C |
| M07 | C | M17 | C | M27 | B | M37 | C |
| M08 | A | M18 | A | M28 | D | M38 | D |
| M09 | B | M19 | A | M29 | D | M39 | B |
| M10 | C | M20 | B | M30 | D | M40 | D |

**Unngått duplikat:** Phase 1 instrumentkatalog · NEK FEL-hierarki/tabell · Zs/TN-teori · B/C/D/selektivitet som hovedtema.

**Neste steg:** [QUIZ_REVIEW_MAALING_v2.md](./QUIZ_REVIEW_MAALING_v2.md) → [QUIZ_EXPLANATIONS_MAALING_V1.md](./QUIZ_EXPLANATIONS_MAALING_V1.md) (oppdater M05/M14/M23/M34) → seed
