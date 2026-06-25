# El-Teori — Utvidet teori Phase 1 (Sprint A)

**Versjon:** 1.1.0  
**Dato:** 2026-06-14  
**Sprint:** Theory Expansion — Eksamenskjerne · **Sprint B0 (P0-retting)**  
**Formål:** Oppgradere 10 høyest prioriterte leksjoner fra intro-nivå til eksamensklar kvalitet.  
**Kilde:** [THEORY_GAP_ANALYSIS.md](./THEORY_GAP_ANALYSIS.md) · [THEORY_REVIEW_PHASE1.md](./THEORY_REVIEW_PHASE1.md) · `supabase/seed/phase1_lessons_content.sql`

**Scope:** Kun teori. Ingen kodeendringer. Ingen quiz-generering.

### Korreksjonslogg (Sprint B0 — P0)

| ID | Leksjon | Rettet | Detalj |
|----|---------|--------|--------|
| **P0-1** | `jordfeil-rcd` | ✅ | Type AC/A-tabell korrigert (AC = sinus AC, A = AC + pulserende DC) |
| **P0-2** | `beskyttelse-sjokk` | ✅ | SELV: generelle krav (50 V AC) skilt fra sone 0 (12 V AC) |
| **P0-3** | `kabel-dimensjonering` | ✅ | FEL § 11 (dispensasjon) fjernet → FEL § 22, § 23, § 27 |

**Leksjoner i denne filen:**

| # | Modul | Slug |
|---|-------|------|
| 1 | `installasjon` | `kabel-dimensjonering` |
| 2 | `fel-forskrifter` | `jordfeil-rcd` |
| 3 | `fel-forskrifter` | `beskyttelse-sjokk` |
| 4 | `installasjon` | `jording-potential` |
| 5 | `fel-forskrifter` | `overstrom-beskyttelse` |
| 6 | `sikkerhet` | `internkontroll-hms` |
| 7 | `installasjon` | `vern-selektivitet` |
| 8 | `grunnleggende-elektrisitet` | `ohms-lov` |
| 9 | `grunnleggende-elektrisitet` | `effekt-energi` |
| 10 | `fel-forskrifter` | `rom-soner-ip` |

---

## 1. Kabel og dimensjonering

**Modul:** `installasjon/kabel-dimensjonering`  
**Kompetansemål:** K05  
**Regelverk:** NEK 400 kap. 52 (valg og installasjon av ledningssystemer), FEL § 22 (termiske virkninger), FEL § 23 (overstrøm), FEL § 27 (spenningfall)

---

### Hva må kandidaten kunne?

- Forklare sammenhengen mellom belastningsstrøm (Ib), vern (In) og kabelkapasitet (Iz)
- Velge kabeltverrsnitt etter tabelloppslag i NEK 400, med hensyn til forlegning
- Beregne spenningfall og vurdere om kursen er innenfor grenseverdi
- Tolke kabelmerking (f.eks. 3G2,5, PFSP, PR)
- Begrunne hvorfor man ikke kan «bare legge 2,5 mm² overalt»
- Kjenne dimensjoneringsprosessen: Ib → In → Iz → spenningfall → kortslutning

---

### Faglig teori

Kabeldimensjonering handler om å sikre at ledere tåler belastningen uten overoppheting, og at spenningen ved lasten er tilstrekkelig. Tre størrelser styrer valget:

| Symbol | Betydning |
|--------|-----------|
| **Ib** | Belastningsstrøm — strømmen lasten faktisk trekker |
| **In** | Vernets nominelle strøm (f.eks. B16 = 16 A) |
| **Iz** | Kabelens maksimale strøm etter tabell og forlegning |

**Grunnregel (forenklet):** Iz ≥ In ≥ Ib

**FEL-kobling:**

- **§ 22** — ledere skal dimensjoneres slik at overoppheting/brann unngås (termisk sikkerhet)
- **§ 23** — vern skal beskytte mot overstrøm (overlast og kortslutning)
- **§ 27** — spenningfall skal være innenfor akseptable grenser for utstyret

*(FEL § 11 gjelder dispensasjon — ikke dimensjonering.)*

**Faktorer som reduserer Iz:**

- Høy omgivelsestemperatur (f.eks. isolert loft)
- Gruppering av flere kabler i samme rør/kanal
- Forlegningsmetode (fri luft vs. innebygd i isolasjon)
- Enkeltfase vs. flerfase

**Typiske kabeltyper i bolig:**

- **3G2,5** — 3 ledere (L, N, PE), 2,5 mm² — standard stikkontaktkurs
- **3G1,5** — belysningskurs (typisk 10 A vern)
- **5G6** — komfyrkurs (3-fase + N + PE)

**Spenningsfall:** Lang kurs gir spenningsfall som kan gi dårlig funksjon (komfyr som ikke blir varm nok, flimrende lys). NEK 400 setter grenser — typisk maks **3 % for belysning** og **5 % for andre kurser** (målt fra fordeling til last).

**Dimensjoneringsprosess:**

1. Beregn Ib ut fra effekt: Ib = P / U (1-fase) eller Ib = P / (√3 × U) (3-fase)
2. Velg In ≥ Ib (nærmeste standardverdi: 10, 13, 16, 20, 25, 32 A …)
3. Slå opp Iz i NEK 400 tabell for valgt forlegning og tverrsnitt
4. Kontroller at Iz ≥ In
5. Beregn spenningfall — øk tverrsnitt om nødvendig
6. Verifiser at kortslutningsstrøm er tilstrekkelig for vernets utkoblingstid

---

### Praktisk eksempel

Du skal dimensjonere en dedikert kurs til en varmtvannsbereder i en enebolig. Berederen er merket **5500 W, 230 V, 1-fase**. Kabelen legges i plastrør i isolert veg (referansemetode B1/B2). Kurslengde fra tavle til bereder: **18 meter**.

**Steg 1 — Belastningsstrøm:**

Ib = P / U

Ib = 5500 W / 230 V

Ib = **23,9 A** → velg **In = 25 A** (nærmeste standard over Ib)

**Steg 2 — Tabelloppslag (veiledende, NEK 400):**

For 3G2,5 mm² i rør: Iz ≈ **21 A** (typisk verdi — avhenger av tabell og forhold)

21 A < 25 A → **3G2,5 er IKKE OK**

For 3G4 mm² i rør: Iz ≈ **28 A**

28 A ≥ 25 A → **3G4 er OK** for strømføring

**Steg 3 — Spenningsfall:**

Formel (1-fase): ΔU = 2 × I × L × ρ / A

ρ (kobber) = 0,0175 Ω·mm²/m

ΔU = 2 × 25 × 18 × 0,0175 / 4

ΔU = 2 × 25 × 18 × 0,0175 / 4

ΔU = 15,75 / 4

ΔU = **3,94 V**

ΔU % = (3,94 / 230) × 100

ΔU % = **1,7 %**

1,7 % < 5 % → **spenningfall OK**

**Konklusjon:** Velg **3G4 mm²** kabel og **C25** (eller B25) vern. Dokumenter valget i kursfortegnelsen.

---

### Regneeksempel — Stikkontaktkurs med lang strekning

En stikkontaktkurs har **16 A vern (B16)**, kabel **3G2,5 mm²**, lengde **35 meter**. Total belastning er 3000 W, 230 V.

**Ib:**

Ib = P / U

Ib = 3000 / 230

Ib = **13,0 A**

13,0 A < 16 A → Ib OK

**Spenningsfall:**

ΔU = 2 × I × L × ρ / A

ΔU = 2 × 16 × 35 × 0,0175 / 2,5

ΔU = 19,6 / 2,5

ΔU = **7,84 V**

ΔU % = (7,84 / 230) × 100

ΔU % = **3,4 %**

3,4 % < 5 % → **OK**, men marginalt. Ved lengre kurs eller høyere belastning bør du vurdere **3G4 mm²**.

---

### Typiske feil på teoriprøven

- Velger kabel etter vanlig praksis («alltid 2,5 mm²») uten tabelloppslag
- Glemmer spenningfall på lange kurser
- Forveksler Ib og In — tror B16 betyr «alltid 16 A belastning tillatt»
- Øker sikring uten å sjekke kabel
- Glemmer at Iz avhenger av **forlegning**, ikke bare tverrsnitt
- Regner spenningfall med én vei (glemmer returleder → må gange med 2)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «B16 betyr 16 A overalt» | B16 = vern på 16 A. Kabelens Iz og forlegning bestemmer om det er lov |
| «2,5 mm² tåler 25 A» | Kun i spesielle forlegninger — sjekk alltid tabell |
| «Spenningsfall er ikke viktig i bolig» | Feil — komfyr/varmeovn på lang kurs kan underprestere |
| «Iz = In er nok» | Må også ha Ib ≤ In og spenningfall innenfor grense |
| «3G2,5 betyr 2,5 mm² total» | 3G2,5 = 3 ledere, hver 2,5 mm² tverrsnitt |

---

### Huskeregler

- **Iz ≥ In ≥ Ib** — alltid i den rekkefølgen du sjekker
- Lengre kurs → beregn **spenningfall**
- Komfyr, EV-lader, bereder → **dedikert kurs**, ikke del med andre
- Aldri øk sikring uten å verifisere kabel og forlegning
- Slå opp i **NEK 400 tabell** — ikke gjett
- Dokumenter valg i kursfortegnelse

---

### Hva sensor forventer at du kan

- Gjennomføre en full dimensjonering med begrunnelse for hvert steg
- Forklare hvorfor feil kabeldimensjon gir brannfare
- Tolke kabelmerking og koble til L/N/PE
- Beregne Ib og spenningfall med riktig formel
- Identifisere når tverrsnitt må økes selv om vern «passer»
- Referere til NEK 400 og FEL som grunnlag for valg

---

### Oppsummering

Kabeldimensjonering er en av de mest testede temaene på teoriprøven. Du må beherske koblingen mellom effekt → strøm → vern → kabel → spenningfall. Husk at tabelloppslag er obligatorisk, og at «det vi alltid har gjort» ikke er et faglig argument. En korrekt dimensjonering beskytter mot brann, sikrer funksjon og viser at du kan planlegge arbeid etter regelverk (K01/K05).

---

## 2. Jordfeil og RCD

**Modul:** `fel-forskrifter/jordfeil-rcd`  
**Kompetansemål:** K02  
**Regelverk:** FEL § 22, NEK 400 kap. 41 (beskyttelse mot elektrisk sjokk)

---

### Hva må kandidaten kunne?

- Forklare hva en jordfeil er og hvordan den oppstår
- Beskrive differanseprinsippet i jordfeilvern (RCD/HI)
- Skille 30 mA (personvern) og 300 mA (brann/selektiv)
- Kjenne krav til RCD i ulike rom (våtrom, utendørs, generelt)
- Forklare RCD-typer: AC, A og B (oversikt)
- Tolke testkrav og typiske årsaker til feilutløsning
- Koble jordfeilvern til beskyttelse mot indirekte berøring

---

### Faglig teori

**Jordfeil** oppstår når strøm tar en utilsiktet vei til jord — via skadet isolasjon, fukt, en person, eller feil kobling av N og PE. Strømmen «lekker» ut av den tiltenkte kretsen.

**RCD (Residual Current Device)** / **HI (HFI)** måler **differansestrøm**: differansen mellom strøm inn på fase og strøm ut på nøytral. I en feilfri krets skal de være like. Ved jordfeil lekker strøm til jord — differansen blir ≠ 0 — og vernet utløser.

| IΔn | Typisk bruk |
|-----|-------------|
| **30 mA** | Personbeskyttelse — utkobling typisk ≤ 300 ms ved 230 V |
| **100 mA** | Selektiv vern (industri, noen hovedfordelinger) |
| **300 mA** | Brannbeskyttelse / hoved-RCD i bolig |

**RCD-typer (etter feilstrømform):**

| Type | Detekterer |
|------|------------|
| **AC** | **Sinusformet vekselstøms-jordfeil** (50/60 Hz) — eldre type, begrenset bruk i nytt anlegg |
| **A** | Sinusformet AC **+ pulserende DC** (elektronikk, dimmere, ladere) — **standard i nytt anlegg** |
| **B** | Type A **+ glatt DC** (solcelle, EV-lader med likeretter) — spesialanvendelser |

**Krav (generelt etter FEL/NEK):**

- 30 mA RCD der personer kan berøre utstyr og det er fare for jordfeil (våtrom, utendørs, mange stikkontakter)
- RCD er **feilbeskyttelse** — erstatter ikke grunnleggende isolasjon
- Testknapp minst **månedlig** (brukerinstruks) — verifiserer at mekanismen fungerer
- N og PE skal **aldri** kobles sammen unntatt i hovedfordeling (TN-system)

**Selektivitet:** I bolig med 300 mA hoved-RCD og 30 mA gruppe-RCD skal jordfeil på enkeltkurs løse ut **30 mA-vernet først**. 300 mA er backup/branndifferansevern.

---

### Praktisk eksempel

En bruker klapper til RCD når de kobler inn en gammel kaffetrakter på badet. Du feilsøker:

1. **Kontroller** at stikkontakten er i riktig sone med riktig IP
2. **Mål** isolasjon mellom L-PE og N-PE på uttak (krets avspents)
3. **Koble fra** kaffetrakter — reset RCD. Slår den seg av igjen uten trakter? Feil i fast installasjon
4. **Typisk funn:** fukt i stikk, feil kobling (N og PE byttet), eller lekkasje i trakter (jordfeil > 30 mA)

RCD utløser ved **30 mA lekkasje** — ikke ved «for mye strøm». Trakteren kan trekke bare 5 A (1150 W) og fortsatt utløse RCD hvis 30 mA lekker til jord.

---

### Regneeksempel — Jordfeilstrøm og utløsning

En person berører feilspenning på en kapsling. Jordfeilstrøm gjennom kroppen er **25 mA**. RCD er merket **30 mA, type A**.

**Vurdering:**

IΔn = 30 mA (nominell utløsestrøm)

If = 25 mA (faktisk jordfeilstrøm)

25 mA < 30 mA → RCD utløser **ikke nødvendigvis** umiddelbart (terskel ikke nådd)

Men: RCD utløser typisk mellom **0,5 × IΔn og 1,0 × IΔn**

0,5 × 30 mA = 15 mA → ved 25 mA vil RCD **utløse**

Utkoblingstid ved 230 V og 30 mA: typisk **≤ 300 ms**

**Konklusjon:** 25 mA er farlig for person (kan gi muskel-lammelse), men 30 mA RCD skal utløse og redde liv. Derfor er 30 mA standard for personvern.

---

### Typiske feil på teoriprøven

- Tror RCD beskytter mot overlast (det gjør den ikke — det er MCBs jobb)
- Forveksler 30 mA og 300 mA — når hver brukes
- Tror testknapp verifiserer utløsestrøm (den tester mekanisme, ikke kalibrering)
- Kobler N og PE sammen for å «fikse» jordfeil
- Tror alle RCD-er er like (AC vs. A vs. B)
- Glemmer at RCD krever riktig jordleder (PE) for å fungere

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «RCD = overspenningsvern» | RCD = jordfeilvern. OV er noe annet |
| «16 A sikring beskytter mot jordfeil» | MCB beskytter mot overstrøm. Jordfeil krever RCD |
| «30 mA dreper» | 30 mA er **terskel for utløsning**, ikke strøm gjennom kropp |
| «RCD kan erstatte jordleder» | RCD krever fungerende PE for feilbeskyttelse |
| «Reset uten feilsøk er OK» | Hyppig utløsing = feilsøk obligatorisk |

---

### Huskeregler

- **30 mA** = personvern · **300 mA** = brann/hoved
- RCD ser **lekkasje**, ikke total strøm
- Test **månedlig** med testknapp
- **A-type** RCD er standard ved elektronisk utstyr
- Aldri koble **N og PE** sammen i underfordeling
- Reset uten feilsøk er **farlig**

---

### Hva sensor forventer at du kan

- Tegne og forklare differanseprinsippet
- Begrunne valg av 30 mA vs. 300 mA
- Plassere RCD-krav i riktig sammenheng (våtrom, utendørs, generelt)
- Skille RCD, MCB og overspenningsvern
- Feilsøke typiske årsaker til RCD-utløsning
- Koble jordfeilvern til FEL krav om beskyttelse mot sjokk

---

### Oppsummering

Jordfeilvern er livredende feilbeskyttelse i norske anlegg. Du må forstå differanseprinsippet, kjenne 30/300 mA, og skille RCD fra overstrømsvern. På eksamen testes både teori (typer, krav) og praktisk forståelse (hvorfor utløser den, hva gjør du etter utløsning). RCD er siste forsvar — kombinert med god isolasjon og jordleder.

---

## 3. Beskyttelse mot elektrisk sjokk

**Modul:** `fel-forskrifter/beskyttelse-sjokk`  
**Kompetansemål:** K02  
**Regelverk:** FEL § 22, NEK 400 kap. 41

---

### Hva må kandidaten kunne?

- Skille grunnleggende beskyttelse og feilbeskyttelse
- Forklare beskyttelse ved automatisk utkobling av strømforsyningen
- Skille direkte og indirekte berøring
- Kjenne SELV, PELV og dobbelt/forsterket isolasjon
- Skille **generelle SELV-grenser** (NEK 400-414) fra **sone 0-krav** (NEK 400-722)
- Forklare utstyrsklasser I, II og III
- Kjenne sammenhengen mellom berøringsspenning, utkoblingstid og jordfeilvern
- Velge riktig beskyttelsestiltak for en gitt situasjon

---

### Faglig teori

FEL krever beskyttelse mot elektrisk sjokk gjennom **to linjer forsvar**:

**1. Grunnleggende beskyttelse** (normaltilstand — ingen feil):

- Isolasjon av speningsførende deler
- Kapsling og avdekking (IP-grad)
- Avstand og hindringer
- SELV/PELV der relevant

**2. Feilbeskyttelse** (når grunnleggende svikter):

- Automatisk utkobling av strømforsyningen
- Dobbelt eller forsterket isolasjon (klasse II)
- Ekstra lav spenning med sikre kilder

**Direkte berøring:** Berøring av speningsførende deler i normal drift. Beskyttes med isolasjon, kapsling, avstand.

**Indirekte berøring:** Berøring av deler som **ikke er speningsførende i normal drift**, men som kan få farlig spenning ved feil (f.eks. vaskemaskin-kar, kapsling). Beskyttes med **jordleder (PE) + automatisk utkobling** (MCB/RCD).

**Beskyttelse ved automatisk utkobling (TN-system):**

Ved jordfeil fører PE feilstrømmen tilbake. Overstrømsvern eller jordfeilvern utløser. Utkoblingstid avhenger av systemspenning og berøringsspenning.

| Systemspenning (veiledende) | Maks utkoblingstid (indirekte berøring) |
|-----------------------------|----------------------------------------|
| 230 V | typisk **≤ 0,4 s** (400 ms) med jordfeilvern |
| 230 V | inntil **5 s** i spesielle tilfeller uten RCD |

**Utstyrsklasser:**

| Klasse | Beskyttelse |
|--------|-------------|
| **I** | Grunnleggende isolasjon + **PE** (jordleder påkrevd) |
| **II** | Dobbelt/forsterket isolasjon — **ingen PE** (symbol: firkant i firkant) |
| **III** | SELV/PELV — **ingen jordleder** nødvendig |

**SELV** (Safety Extra-Low Voltage) — NEK 400-414:

| Situasjon | Maks spenning (veiledende) |
|-----------|----------------------------|
| **Generelt** (tørr luft, beskyttet rom) | **50 V AC** / **120 V DC** |
| **Ledende omgivelser** (f.eks. våtrom utenfor sone 0) | Lavere grenser etter NEK 400-414 tabell |
| **Sone 0** (badekar/dusjbrett) | **12 V AC** / **30 V DC** — NEK 400-722 |

SELV krever **separat sikkerhetskilder** (f.eks. transformator) og skal **ikke** kobles til PE. Forskjell fra PELV.

**PELV** (Protective Extra-Low Voltage): lav spenning med **PE-tilkobling**. Krever riktig kobling og vern.

---

### Praktisk eksempel

En vaskemaskin (klasse I) står i vaskerom. Brukeren kjenner «prikk» på karet ved berøring.

**Feilsøking:**

1. **Stopp bruk** — indirekte berøring indikerer jordfeil
2. **Kontroller PE-tilkobling** — er jordleder koblet og intakt?
3. **Mål** isolasjon L-PE (megger, krets avspents)
4. **Typisk årsak:** fukt i motor, skadet isolasjon, løs PE i stikk

**Beskyttelse som skulle fungert:** 30 mA RCD på kursen skal utløse **før** brukeren merker farlig spenning på karet — hvis RCD og PE fungerer.

---

### Regneeksempel — Berøringsspenning og utkobling

Anta at feilspenning på kapsling (Zs × If) skal utkobles raskt. Forenklet:

Jordfeilstrøm If = **150 mA** (tilstrekkelig for rask utløsning av 30 mA RCD)

Utkoblingstid ved 230 V, 30 mA RCD: **≤ 0,3 s** (300 ms)

**Tids-vurdering:** 300 ms er kortere enn 400 ms-grensen for 230 V → **OK**

Ved **10 A overstrømsvern uten RCD** og høy jordfeilimpedans kan utkobling ta **sekunder** → **farlig** for indirekte berøring. Derfor kreves RCD i de fleste boligkurser.

---

### Typiske feil på teoriprøven

- Tror isolasjon alene er nok (glemmer feilbeskyttelse)
- Forveksler SELV og PELV
- Tror klasse II-utstyr trenger PE (trenger det ikke)
- Skiller ikke direkte og indirekte berøring
- Tror jordfeilvern er grunnleggende beskyttelse (det er feilbeskyttelse)
- Glemmer at PE aldri skal brytes som «løsning»

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Lav spenning = alltid trygt» | SELV krever riktig kilde og installasjon — 24 V feil koblet kan være farlig |
| «SELV = alltid 12 V» | **12 V = sone 0**. Generell SELV opptil **50 V AC** (NEK 400-414) |
| «Klasse II trenger jord» | Klasse II = dobbeltisolert, **ingen PE** |
| «RCD = grunnleggende beskyttelse» | RCD = **feilbeskyttelse** |
| «Indirekte berøring = berøring av fase» | Indirekte = berøring av **kapsling** med feilspenning |
| «PE kan fjernes på klasse I» | Klasse I **krever** PE for feilbeskyttelse |

---

### Huskeregler

- **To linjer forsvar:** isolasjon + automatisk utkobling
- **Direkte** = fase · **Indirekte** = kapsling ved feil
- **Klasse I** = PE · **Klasse II** = dobbeltisolert · **Klasse III** = SELV
- **SELV generelt** opptil 50 V AC · **Sone 0** maks 12 V AC — aldri 230 V i badekar
- Jordfeilvern er **feilbeskyttelse**, ikke erstatning for isolasjon
- Aldri bryt PE for å «fikse» problem

---

### Hva sensor forventer at du kan

- Tegne og forklare to-linjer-modellen
- Velge beskyttelse for gitt scenario (bad, garasje, kontor)
- Skille direkte/indirekte berøring med eksempler
- Koble PE, RCD og MCB til feilbeskyttelse
- Begrunne SELV/PELV i våtrom
- Referere til FEL og NEK 400 kap. 41

---

### Oppsummering

Beskyttelse mot sjokk er kjernen i FEL. Eksamen tester om du forstår **grunnleggende + feilbeskyttelse**, kan skille berøringstyper, og kjenner utstyrsklasser. Husk: isolasjon kan svikte — da må vern kutte strømmen raskt nok. Dette er grunnlaget for alt annet personsikkerhetsstoff.

---

## 4. Jording og potentialutjevning

**Modul:** `installasjon/jording-potential`  
**Kompetansemål:** K05  
**Regelverk:** NEK 400 kap. 54 (jording og beskyttelsesledere), FEL § 22

---

### Hva må kandidaten kunne?

- Forklare formålet med beskyttelsesjord (PE) og potentialutjevning
- Skille TN-S, TN-C-S, TT og IT (oversikt)
- Forklare PEN-leder og splittpunkt i tavle
- Kjenne krav til potentialutjevning i våtrom og garasje
- Forstå sammenhengen mellom jordfeilløkkeimpedans (Zs) og utkoblingstid
- Identifisere jord- og nøytralleder i praksis (farger, merking)

---

### Faglig teori

**PE (beskyttelsesjord)** kobler utstyrskapsler, rør og andre ledende deler til jordelektrode via jordleder. Ved jordfeil fører PE feilstrømmen tilbake slik at vern utløser — **før** farlig spenning bygges opp på kapslingen.

**Potentialutjevning** er elektrisk forbindelse mellom ledende deler (PE-skinne, vannrør, avløpsrør der påkrevd, armatur i våtrom) for å unngå **potensialforskjell** ved feil. Alt skal ha samme potensial.

**Jordingsystemer (IEC/NEK):**

| System | Kjennetegn | Typisk bruk |
|--------|------------|-------------|
| **TN-S** | N og PE separate hele veien | Industri, noen nyanlegg |
| **TN-C-S** | PEN til tavle, deretter N + PE | **Standard Norge** — inntak |
| **TT** | Egen jordelektrode, lokal RCD | Landbruk, hytter uten TN |
| **IT** | Isolert/høy impedans jord | Sykehus, industri (kritisk drift) |

**I TN-C-S (norsk standard):**

- Inntak har **PEN** (kombinert N+PE) fra nett
- I hovedfordeling **splittes PEN** til **N** og **PE**
- PE skal være **kontinuerlig** fra utstyr tilbake til PE-skinne
- N og PE skal **aldri** kobles sammen etter splittpunkt

**Jordfeilløkkeimpedans (Zs):**

Zs = impedans i løkken fase → feil → PE → tilbake til kilde

For rask utkobling må feilstrømmen If = U / Zs være tilstrekkelig høy.

Forenklet maks Zs for B16 ved 230 V (typisk 5 × In = 80 A utløsning):

Zs max = U₀ / Ia

Zs max = 230 V / 80 A

Zs max = **2,88 Ω** (veiledende — sjekk NEK 400 tabeller for nøyaktig verdi)

---

### Praktisk eksempel

Du installerer vaskemaskin i vaskerom. Kabel 3G2,5 med grøn/gul PE.

**Sjekkliste:**

1. PE koblet til **PE-klemme** i stikk — ikke bare L og N
2. Kontinuitet PE fra stikk til tavle (målt med ohmmeter, krets avspents)
3. Potentialutjevning i våtrom: **ikke relevant** her (vaskerom ≠ våtrom sone)
4. RCD 30 mA på kursen — verifiser utløsning med testknapp

**Feil du ser ofte:** PE koblet til N-klemme, eller PE brukt som nøytral «fordi det fungerte».

---

### Regneeksempel — Jordfeilløkkeimpedans

En kurs har B16 vern (kurve B). U₀ = 230 V. Magnetisk utløsning krever typisk **5 × In**.

Ia = 5 × 16 A

Ia = **80 A**

Zs max = U₀ / Ia

Zs max = 230 / 80

Zs max = **2,875 Ω**

**Målt Zs** på kursen = **1,2 Ω**

1,2 Ω < 2,875 Ω → **OK** — tilstrekkelig feilstrøm for rask utkobling

---

### Typiske feil på teoriprøven

- Forveksler N og PE — kobler dem sammen i underfordeling
- Tror PEN kan fortsette som PEN etter tavle (skal splittes)
- Glemmer potentialutjevning i våtrom (rør, armatur)
- Tror jording «tar strømmen til jord» uten at vern utløser
- Forveksler TT og TN — når egen jordelektrode kreves
- Bryter PE for å stoppe «jordfeil» — farlig og ulovlig

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «PE og N er like» | Samme potensial i drift, men **forskjellig funksjon** — aldri bytt |
| «PEN kan brukes som PE overalt» | PEN splittes i tavle — deretter separate N og PE |
| «TT = TN i Norge» | Norge er **TN-C-S** fra nett |
| «Jording er valgfritt» | PE er **obligatorisk** for klasse I-utstyr |
| «Potentialutjevning = jording» | Utjevning kobler ledende deler **til hverandre** og PE |

---

### Huskeregler

- **TN-C-S** er standard i Norge
- **Splitt PEN** kun i hovedfordeling
- PE skal være **kontinuerlig** — aldri bryt
- Potentialutjevning i **våtrom og garasje**
- N og PE **aldri** kobles sammen etter splitt
- Mål Zs ved verifikasjon av ny installasjon

---

### Hva sensor forventer at du kan

- Tegne TN-C-S fra inntak til stikkontakt
- Forklare hvorfor PE er nødvendig for feilbeskyttelse
- Beregne og vurdere Zs (forenklet)
- Planlegge potentialutjevning i våtrom
- Identifisere feil kobling av N/PE
- Koble jording til indirekte berøring og RCD/MCB

---

### Oppsummering

Jording og potentialutjevning er grunnlaget for feilbeskyttelse i TN-anlegg. Uten PE fungerer verken MCB eller RCD som tiltenkt ved indirekte berøring. Eksamen tester systemforståelse (TN-C-S), praktisk kobling (N vs. PE), og grunnleggende Zs-beregning. Dette er intro — Phase 2-modulen `jording-potentialutjevning` utdyper.

---

## 5. Overstrømsbeskyttelse

**Modul:** `fel-forskrifter/overstrom-beskyttelse`  
**Kompetansemål:** K02, K05  
**Regelverk:** NEK 400 kap. 43 (beskyttelse mot overstrøm), FEL § 23

---

### Hva må kandidaten kunne?

- Skille overlast og kortslutning
- Forklare termisk og magnetisk utløsning i MCB
- Tolke merking (B16, C20, D32)
- Velge vern etter belastning og kabelkapasitet
- Forklare kurvekarakteristikker B, C og D
- Kjenne sammenhengen In, Ib, Iz og kortslutningsstrøm (Ik)
- Begrunne koordinering med RCD og selektivitet

---

### Faglig teori

**Overstrøm** = strøm høyere enn nominell verdi. To hovedtyper:

| Type | Karakter | Utløsning |
|------|----------|-----------|
| **Overlast** | For høy belastning over tid (f.eks. 18 A i 16 A kurs) | **Termisk** (langsom, sekunder–minutter) |
| **Kortslutning** | Svært lav impedans, ekstrem strøm (hundrevis–tusenvis A) | **Magnetisk** (rask, millisekunder) |

**MCB (Miniature Circuit Breaker)** — automatsikring:

- **In** = nominell strøm (f.eks. 16 A)
- **Kurve** = utløsekarakteristikk

| Kurve | Typisk bruk | Magnetisk utløsning (ca.) |
|-------|-------------|---------------------------|
| **B** | Bolig, resistive laster | 3–5 × In |
| **C** | Motor, litt inrush | 5–10 × In |
| **D** | Høy inrush (transformator, stor motor) | 10–20 × In |

**B16 i bolig** er standard for stikkontaktkurser med 2,5 mm² kabel.

**Vernets oppgaver:**

1. Beskytte **kabel** mot overoppheting (overlast)
2. Bryte **kortslutning** raskt nok (brann, personfare)
3. Være **koordinert** med andre vern (selektivitet)

**I²t (energi):** Kortslutning varmer kabel ekstremt raskt. Vern må bryte før kabel/isolasjon skades. Kabelfabrikant og vern produsent dokumenterer tålighet.

**In velges:** In ≥ Ib og In ≤ Iz (kabelkapasitet). Ik (tilgjengelig kortslutningsstrøm) må være høy nok for magnetisk utløsning.

---

### Praktisk eksempel

En stikkontaktkurs med **B16** og **3G2,5 mm²** brukes til julbelysning + varmeovn. Total effekt **3800 W**.

**Ib:**

Ib = P / U

Ib = 3800 / 230

Ib = **16,5 A**

16,5 A > 16 A → **overlast** over tid

**Resultat:** Vern utløser termisk etter minutter–timer (avhengig av overskridelse). Dette er **korrekt vernfunksjon** — ikke «defekt sikring».

**Løsning:** Reduser last, eller dimensjoner ny kurs med høyere In og større kabel.

---

### Regneeksempel — Magnetisk utløsning B16

Kortslutning på kurs med **B16** (kurve B). Magnetisk utløsning ved **5 × In**.

Ia = 5 × 16 A

Ia = **80 A**

Tilgjengelig kortslutningsstrøm Ik = **120 A** (målt/beregnet)

120 A > 80 A → **magnetisk utløsning** — vern bryter raskt

Hvis Ik = **60 A**:

60 A < 80 A → vern utløser **ikke magnetisk** — kan være **farlig** (langsom utkobling, brann). Krever større Ik eller annen løsning.

---

### Typiske feil på teoriprøven

- Tror B16 tillater 16 A kontinuerlig uansett kabel
- Forveksler B, C og D — velger feil kurve til motor
- Tror sikring og automatsikring er identiske i all bruk
- Glemmer at kortslutning krever **magnetisk** utløsning
- Øker vern uten å sjekke Iz
- Forveksler overlast (langsom) og kortslutning (rask)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «B16 = 16 A alltid OK» | Ib må være ≤ 16 A, og Iz ≥ 16 A |
| «C-kurve i bolig stikk» | B er standard — C ved inrush (motor) |
| «Sikring beskytter mot jordfeil» | Jordfeil = RCD. Overstrøm = MCB |
| «Kortslutning = overlast» | Kortslutning er **umiddelbar**, ekstrem strøm |
| «Større vern = bedre» | For stort vern = kabel branner ved overlast |

---

### Huskeregler

- **B16 + 3G2,5** = standard stikkontakt (med riktig forlegning)
- **Overlast** = termisk · **Kortslutning** = magnetisk
- **In ≥ Ib** og **In ≤ Iz**
- Velg **kurve** etter lasttype (B bolig, C motor)
- Vern beskytter **kabel** — dimensjoner sammen
- Aldri oppgrader vern uten kabelvurdering

---

### Hva sensor forventer at du kan

- Tolke B16, C20 osv. og velge riktig
- Beregne Ib og vurdere overlast
- Forklare termisk vs. magnetisk utløsning
- Vurdere om Ik er tilstrekkelig
- Koble vern til kabeldimensjonering (Iz ≥ In)
- Skille MCB og RCD funksjon

---

### Oppsummering

Overstrømsbeskyttelse er grunnleggende brann- og kabelbeskyttelse. Eksamen tester kurvevalg, overlast vs. kortslutning, og koblingen til dimensjonering. Husk: vernet skal beskytte kabelen — for stort vern er like farlig som for lite.

---

## 6. Internkontroll og HMS

**Modul:** `sikkerhet/internkontroll-hms`  
**Kompetansemål:** K01, K02, K03, K04  
**Regelverk:** Arbeidsmiljøloven, Internkontrollforskriften, FEL

---

### Hva må kandidaten kunne?

- Forklare hva internkontroll innebærer for en el-bedrift
- Skille FEL (lovkrav til anlegg) og internkontroll (bedriftens system)
- Kjenne arbeidsgivers og arbeidstakers plikter
- Beskrive typiske rutiner (spenningsløst, arbeid ved spenning, avvik)
- Forklare dokumentasjonskrav ved arbeidsoppdrag
- Relatere internkontroll til K01 (planlegging og dokumentasjon)
- Kjenne elementer i HMS: fysisk sikkerhet, ergonomi, miljø

---

### Faglig teori

**Internkontroll** er arbeidsgivers systematiske arbeid for å oppfylle krav i helse-, miljø- og sikkerhetslovgivning. For elektrobedrifter inkluderer dette:

1. **Kartlegging** av farer (elektrisk, fall, klem, ergonomi, kjemikalier)
2. **Skriftlige rutiner** for arbeid (SJA, spenningsløst arbeid, arbeid ved spenning, varme arbeider)
3. **Opplæring** av ansatte og lærlinger — dokumentert
4. **Avvikshåndtering** — melde, undersøke, korrigere
5. **Oppsett og revisjon** — årlig gjennomgang av systemet
6. **Dokumentasjon** av arbeid, kontroller og måleresultater

**FEL vs. internkontroll:**

| | FEL | Internkontroll |
|---|-----|----------------|
| **Hva** | Krav til **anlegg** | Krav til **bedriftens arbeid** |
| **Eksempel** | «Anlegg skal være forsvarlig» | «Slik utfører vi spenningsløst arbeid» |
| **Dokument** | Samsvarserklæring | Rutiner, avvikslogger, opplæringsbevis |

**Typiske rutiner i el-bedrift:**

- Spenningsløst arbeid (5-stegs prosedyre)
- Arbeid ved spenning (unntak, to personer)
- Risikovurdering før oppdrag
- Verktøy- og verneutstyrkontroll
- Avfallsortering (kabel, elektronikk, batterier)
- Melding av ulykker og nestenulykker

**Dokumentasjon elektriker lager:**

- Risikovurdering / SJA
- Måleresultater (isolasjon, jordingsmotstand, Zs)
- Avvik fra tegning
- Samsvarserklæring (ved ferdig anlegg)
- FDV-dokumentasjon (overlevering)

**Arbeidstakers plikter:**

- Følge rutiner og instrukser
- Bruke verneutstyr
- Melde avvik og farlige forhold
- Delta i opplæring
- Ikke utføre arbeid uten nødvendig kompetanse

---

### Praktisk eksempel

Du er lærling og skal bytte en gruppevern i aktiv tavle. Du finner ingen skriftlig rutine.

**Riktig handling:**

1. **Stopp** — ikke start uten rutine
2. **Spør** formann/verneombud om bedriftens prosedyre
3. **Gjennomfør** risikovurdering (SJA) — hvem slår av, hvem verifiserer spenningsløs
4. **Dokumenter** arbeidet i arbeidsordre / avvikssystem
5. **Verifiser** med spenningsprøver etter avspenning

**Feil handling:** «Jeg vet hvordan man gjør det» uten rutine — ved ulykke mangler bedriften bevis på systematisk HMS.

---

### Regneeksempel

*(Ikke relevant for denne leksjonen — internkontroll er prosess- og regelverksbasert, ikke beregningsbasert.)*

---

### Typiske feil på teoriprøven

- Tror internkontroll er valgfritt for små bedrifter
- Forveksler internkontroll og FEL
- Glemmer arbeidstakers plikter (tror alt er arbeidsgivers ansvar)
- Tror muntlig instruksjon er nok (skriftlige rutiner kreves)
- Undervurderer dokumentasjon («ikke dokumentert = ikke gjort»)
- Glemmer opplæringskrav for lærlinger

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Internkontroll = FEL» | FEL = anlegg · Internkontroll = bedriftens HMS-system |
| «Bare arbeidsgiver har ansvar» | **Arbeidstaker** skal følge rutiner og melde avvik |
| «Muntlig er nok» | **Skriftlige rutiner** er krav |
| «Internkontroll gjelder ikke lærlinger» | Lærlinger er **arbeidstakere** — samme plikter |
| «Dokumentasjon er ekstra» | Dokumentasjon er **lovkrav** og faglig standard |

---

### Huskeregler

- **Spør** hvis du ikke kjenner rutinen
- **Dokumenter** det du gjør
- **Meld avvik** — også nestenulykker
- FEL = **anlegg** · Internkontroll = **arbeid**
- Internkontroll er **lovkrav** for alle arbeidsgivere
- Opplæring skal være **dokumentert**

---

### Hva sensor forventer at du kan

- Forklare internkontroll med egne ord
- Gi eksempler på rutiner og dokumentasjon
- Skille arbeidsgiver- og arbeidstakerplikter
- Koble internkontroll til K01 (planlegging)
- Begrunne hvorfor «ikke dokumentert = ikke gjort»
- Referere til arbeidsmiljøloven og internkontrollforskriften

---

### Oppsummering

Internkontroll er grunnlaget for systematisk sikkerhet i el-bedrifter. Eksamen tester om du forstår **systemet**, ikke bare faglige regler. Som elektriker er du en del av internkontrollen — du følger rutiner, dokumenterer og melder avvik. Dette understøtter K01 direkte.

---

## 7. Vern og selektivitet

**Modul:** `installasjon/vern-selektivitet`  
**Kompetansemål:** K05  
**Regelverk:** NEK 400 kap. 53 (selektivitet, koordinering)

---

### Hva må kandidaten kunne?

- Forklare selektivitet og hvorfor det er viktig
- Skille hovedvern og gruppevern
- Forklare strøm-, tids- og energi-selektivitet (oversikt)
- Beskrive 300 mA / 30 mA koordinering i bolig
- Vurdere konsekvenser av dårlig koordinering
- Feilsøke «hele huset mørkt» vs. «ett rom mørkt»
- Koble selektivitet til overstrømsvern og RCD

---

### Faglig teori

**Selektivitet** (selectivity) betyr at vernet **nærmest feilen** skal løse ut — ikke vern høyere opp i hierarkiet. Målet er minimal utkobling og enklere feilsøking.

**Vernhierarki i bolig:**

```
Nett → Hovedvern (63A?) → Hoved-RCD (300mA?) → Gruppevern (B16) + Gruppe-RCD (30mA) → Kurs
```

**Typer selektivitet:**

| Type | Prinsipp |
|------|----------|
| **Strøm-selektivitet** | Hovedvern har høyere terskel (f.eks. 300 mA vs. 30 mA) |
| **Tids-selektivitet** | Hovedvern har forsinkelse — gruppevern løser først |
| **Energi-selektivitet** | Spesialvern (industri) — vurderer I²t |

**Overstrøm (MCB):** Ved kortslutning på én kurs skal **gruppevernet (B16)** løse ut. Hovedvern (f.eks. 63 A) skal **stå** — den krever høyere feilstrøm for utløsning.

**Jordfeil (RCD):** Ved jordfeil på kurs med 30 mA RCD skal **30 mA** løse før **300 mA** hoved-RCD. Hoved-RCD er brannbeskyttelse og backup.

**Konsekvenser av dårlig selektivitet:**

- Hele boligen mister strøm ved liten feil
- Vanskelig feilsøking (mange kurser berørt)
- Brannrisiko hvis vern ikke løser raskt nok ved kortslutning
- Unødig nedetid for bruker

**Selektivitet vs. overbelastning:** «Hele hybelen mister strøm når kaffetrakteren slås på» kan være **overbelastning på felles kurs** — ikke selektivitetsfeil. Skille årsak før diagnosen.

---

### Praktisk eksempel

Kortslutning i stikkontakt på kjøkkenkurs. **B16** gruppevern og **63 A** hovedvern.

**Forventet:** B16 løser ut — kun kjøknet mørkt. Hovedvern står.

**Hvis hele huset mørkt:** Mulige årsaker:

1. Feilen er **før** gruppevern (hovedkabel, hovedvern)
2. Gruppevern **defekt** — hovedvern løser i stedet
3. **Feil koordinering** — hovedvern for følsomt
4. Kortslutning i **tavle** på felles skinne

**Feilsøking:** Start ved berørt kurs — isoler og test. Sjekk om gruppevern har utløst visuelt.

---

### Regneeksempel — RCD-selektivitet

Hoved-RCD: **300 mA**, tidsforsinkelse **500 ms** (selektiv type)

Gruppe-RCD: **30 mA**, standard utkobling **≤ 300 ms**

Jordfeilstrøm på kurs: **40 mA**

**Gruppe-RCD (30 mA):**

40 mA > 30 mA → **utløser** (typisk innen 300 ms)

**Hoved-RCD (300 mA):**

40 mA < 300 mA → **utløser IKKE**

**Resultat:** Kun én kurs kobles ut → **selektivitet OK**

Ved jordfeil **350 mA** (alvorlig feil):

Begge kan utløse — hoved-RCD som backup.

---

### Typiske feil på teoriprøven

- Tror selektivitet bare gjelder RCD (gjelder også MCB)
- Forveksler selektivitet og overbelastning
- Tror hovedvern alltid skal løse ved kortslutning på kurs
- Glemmer 30 mA / 300 mA hierarki
- Tror «hele huset mørkt» alltid er selektivitetsfeil

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Selektivitet = samme vern overalt» | **Forskjellige terskler** oppover i hierarki |
| «300 mA erstatter 30 mA» | 300 mA = hoved/brann · 30 mA = person på kurs |
| «B16 og hovedvern løser likt» | B16 løser ved **lavere** feilstrøm på sin kurs |
| «Overbelastning = selektivitetsfeil» | Overbelastning = for mye last — annet problem |
| «Selektivitet er valgfritt» | **Koordinering** er krav i NEK 400 |

---

### Huskeregler

- **Gruppevern** skal løse ved lokal feil
- **30 mA før 300 mA** ved jordfeil
- Selektivitet gjelder **MCB og RCD**
- «Hele huset mørkt» → sjekk **hovedvern** og felles feil
- «Ett rom mørkt» → sjekk **gruppevern**
- Koordinering planlegges ved **tavleprojektering**

---

### Hva sensor forventer at du kan

- Tegne vernhierarki for typisk boligtavle
- Forklare 30/300 mA koordinering
- Skille selektivitetsfeil og overbelastning
- Feilsøke total vs. delvis utkobling
- Koble selektivitet til NEK 400 kap. 53
- Begrunne hvorfor dårlig koordinering er problematisk

---

### Oppsummering

Selektivitet sikrer at feil isoleres til minst mulig område. Eksamen tester hierarkiforståelse (hoved vs. gruppe) og RCD-koordinering. Husk: riktig vern nærmest feilen — ikke hele anlegget uten grunn.

---

## 8. Ohms lov

**Modul:** `grunnleggende-elektrisitet/ohms-lov`  
**Kompetansemål:** foundation → K05, K14  
**Regelverk:** Grunnleggende fysikk — underbygger dimensjonering og feilsøking

---

### Hva må kandidaten kunne?

- Formulere Ohms lov: U = I × R
- Omregne til I = U / R og R = U / I
- Beregne spenning, strøm og motstand i enkle kretser
- Kjenne gyldighetsområde (lineære motstander)
- Koble Ohms lov til feilsøking og kortslutning
- Utføre enhetssjekk (V/Ω = A)

---

### Faglig teori

**Ohms lov** beskriver sammenhengen mellom spenning (U), strøm (I) og motstand (R) i lineære kretser ved konstant temperatur:

**U = I × R**

| Størrelse | Symbol | Enhet |
|-----------|--------|-------|
| Spenning | U | volt (V) |
| Strøm | I | ampere (A) |
| Motstand | R | ohm (Ω) |

**Omregninger:**

I = U / R

R = U / I

**Gyldighet:** Ohms lov gjelder for **lineære** motstander — kobberledere, varmeelementer, glødlamper (tilnærmet). Den gjelder **ikke** direkte for motorer, elektronikk, LED uten videre analyse.

**Praktisk betydning:**

- Høyere spenning → høyere strøm (samme R)
- Høyere motstand → lavere strøm (samme U)
- **Kortslutning** (R ≈ 0 Ω) → I → svært høy → vern må kutte

**Feilsøking med Ohms lov:**

- 230 V over last, 0 A strøm → **åpen krets** (brudd)
- 0 V over last, høy strøm → **kortslutning** forbi last
- Forventet strøm stemmer ikke → feil i last, kobling eller måling

---

### Praktisk eksempel

Du feilsøker en varmekolbe som ikke varmer. Merket **230 V, 2000 W**. Måler spenning: **230 V**. Måler strøm: **0 A**.

**Beregning forventet motstand:**

P = U × I → I = P / U

I = 2000 / 230

I = **8,7 A**

R = U / I

R = 230 / 8,7

R = **26,4 Ω**

**Funn:** 0 A strøm tross 230 V → **åpen krets** inne i kolben (bruddet varmelement). Ohms lov bekrefter at strøm ikke kan flyte.

---

### Regneeksempel 1 — Finn strøm

Varmeovn R = **46 Ω**, tilkoblet **230 V**.

I = U / R

I = 230 / 46

I = **5 A**

**Enhetssjekk:** V / Ω = A ✓

---

### Regneeksempel 2 — Finn motstand

Lampe trekker **0,5 A** fra **230 V** nett.

R = U / I

R = 230 / 0,5

R = **460 Ω**

---

### Regneeksempel 3 — Finn spenning

Motor har R = **10 Ω** (forenklet), strøm **8 A**.

U = I × R

U = 8 × 10

U = **80 V**

*(I praksis er motor ikke ren resistans — dette er læringseksempel.)*

---

### Regneeksempel 4 — Kortslutning

Kabellengde med R = **0,01 Ω**, U = **230 V**.

I = U / R

I = 230 / 0,01

I = **23 000 A**

→ Vern **må** bryte umiddelbart — ellers brann og personfare.

---

### Typiske feil på teoriprøven

- Feil enhet (glemmer Ω, bruker kW som R)
- Bytter U og I i formelen
- Bruker Ohms lov på motor/elektronikk uten forbehold
- Glemmer enhetssjekk
- Forveksler R og P (motstand vs. effekt)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «Høy R = høy strøm» | **Høy R = lav strøm** (ved samme U) |
| «Ohms lov gjelder overalt» | Kun **lineære** kretser ved stabil T |
| «0 V = 0 A alltid» | Kortslutning kan ha **høy A** ved lav spenning over last |
| «P = R × I» | P = U × I = I²R = U²/R — ikke P = R × I |
| «230 V dreper alltid» | Strømen gjennom kroppen avgjør — avhenger av R |

---

### Huskeregler

- **U = I × R** — memorer, resten utledes
- **Enhetssjekk:** V / Ω = A
- Kortslutning = **lav R, høy I** → vern utløser
- Ohms lov på **ukjent last** — verifiser at den er lineær
- Ved feilsøking: mål **både U og I**

---

### Hva sensor forventer at du kan

- Løse standard oppgaver (finn U, I, R) uten hjelpemidler
- Forklare med egne ord hva loven betyr
- Koble til feilsøking (åpen krets, kortslutning)
- Utføre enhetssjekk
- Begrunne når loven ikke gjelder direkte

---

### Oppsummering

Ohms lov er grunnlaget for all elektrisk beregning på teoriprøven. Du må kunne formelen, tre omregninger, og koble til praksis. Øv regneeksempler til det sitter — eksamen har nesten alltid minst én Ohms lov-oppgave.

---

## 9. Effekt og energi

**Modul:** `grunnleggende-elektrisitet/effekt-energi`  
**Kompetansemål:** foundation → K05, K06  
**Regelverk:** Grunnleggende — underbygger dimensjonering

---

### Hva må kandidaten kunne?

- Skille effekt (W) og energi (Wh/kWh)
- Beregne effekt med P = U × I, P = I²R, P = U²/R
- Omregne W ↔ kW og Wh ↔ kWh
- Beregne energiforbruk over tid: E = P × t
- Vurdere total belastning på kurs (sum av effekter)
- Koble effekt til vern- og kabeldimensjonering

---

### Faglig teori

**Effekt (P)** — hvor kraftig lasten er **akkurat nå**:

- Enhet: **watt (W)** eller **kilowatt (kW)**
- 1 kW = 1000 W

**Energi (E)** — hvor mye som er brukt **over tid**:

- Enhet: **wattime (Wh)** eller **kilowattime (kWh)**
- 1 kWh = 1000 Wh

**Formler (resistiv/DC-lignende last):**

P = U × I

P = I² × R

P = U² / R

E = P × t

**Total belastning på kurs:** Legg sammen effekter på samme kurs. Total P / U = Ib → sammenlign med In.

**Sammenheng med dimensjonering:**

- Effekt → Ib → vern → kabel
- 2300 W på 230 V = 10 A → krever minst 10 A vern (typisk B13 eller B16)

**Energi og kostnad:**

E (kWh) = P (kW) × t (timer)

Nettleie og strømpris baseres på kWh.

---

### Praktisk eksempel

Stuekurs har **B16** (16 A). Tilkoblet: TV 150 W, PC 300 W, varmeovn 2000 W, lamper 100 W.

**Total effekt:**

P total = 150 + 300 + 2000 + 100

P total = **2550 W**

**Belastningsstrøm:**

Ib = P / U

Ib = 2550 / 230

Ib = **11,1 A**

11,1 A < 16 A → **OK for vern**

Hvis varmeovn økes til 3000 W:

P total = 3550 W

Ib = 3550 / 230 = **15,4 A** → fortsatt OK, men marginalt

Ved 4000 W varmeovn: Ib = 17,4 A > 16 A → **overlast** over tid

---

### Regneeksempel 1 — Effekt fra U og I

Stikkontakt måler **230 V**, last trekker **6 A**.

P = U × I

P = 230 × 6

P = **1380 W**

---

### Regneeksempel 2 — Energi over tid

Varmtvannsbereder **2000 W** kjører **3 timer** per døgn.

P = 2000 W = **2 kW**

E = P × t

E = 2 kW × 3 h

E = **6 kWh** per døgn

Per måned (30 dager):

E = 6 × 30

E = **180 kWh**

---

### Regneeksempel 3 — Finn strøm fra effekt

Komfyr **7360 W**, **230 V** (1-fase, forenklet).

Ib = P / U

Ib = 7360 / 230

Ib = **32 A**

→ Krever **C32** eller **B32** og **minst 6 mm²** (tabelloppslag) — ikke B16/2,5 mm²!

---

### Typiske feil på teoriprøven

- Forveksler W og kWh (effekt vs. energi)
- Glemmer å omregne kW til W (eller omvendt)
- Legger ikke sammen effekter på samme kurs
- Tror 2000 W «alltid går på 10 A sikring» uten beregning
- Glemmer tid i energi-beregning (E = P × t)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «kW = kWh» | kW = **effekt** · kWh = **energi** |
| «2000 W = 2 kWh» | 2000 W = **2 kW effekt** — kWh krever tid |
| «Effekt og energi er like» | Effekt = **nå** · Energi = **over tid** |
| «P = U / I» | P = **U × I** (multiplikasjon) |
| «Summere strøm uten P» | Ib = **P total / U** — ikke bare «legg ampere» |

---

### Huskeregler

- **Effekt = nå** · **Energi = over tid**
- **P = U × I** — din venn ved dimensjonering
- **1 kW = 1000 W** · **1 kWh = 1000 Wh**
- Legg sammen **effekter** på samme kurs
- Effekt → Ib → sammenlign med **In**
- E = P × t — husk **timer**

---

### Hva sensor forventer at du kan

- Beregne P, I, E i standard oppgaver
- Skille effekt og energi med eksempler
- Vurdere om kurs tåler total last
- Koble effekt til dimensjonering
- Omregne enheter (W/kW, Wh/kWh)

---

### Oppsummering

Effekt og energi er grunnleggende for dimensjonering og energivurdering. Eksamen tester beregninger og forståelse av forskjellen mellom W og kWh. Husk: sum effekter på kurs → Ib → vern.

---

## 10. Rom, soner og IP-grad

**Modul:** `fel-forskrifter/rom-soner-ip`  
**Kompetansemål:** K02  
**Regelverk:** NEK 400-722 (våtrom), NEK 700-514 (ytre påvirkninger), FEL

---

### Hva må kandidaten kunne?

- Tolke IP-grad (to siffer: partikler + vann)
- Kjenne våtrom soner 0, 1, 2 og tillatt utstyr/spenning
- Velge utstyr etter miljø (tørt, fuktig, utendørs)
- Forklare ytre påvirkninger og konsekvenser for materiell
- Kjenne krav til RCD i våtrom
- Plassere stikkontakter og armatur riktig i bad/dusj

---

### Faglig teori

**IP-grad (Ingress Protection)** — to siffer:

| Siffer | Første (0–6) | Andre (0–9) |
|--------|--------------|-------------|
| Betydning | Beskyttelse mot **partikler/berøring** | Beskyttelse mot **vann** |
| Eksempel | 4 = partikler > 1 mm | 4 = sprut alle retninger |

**Vanlige IP-grader:**

| IP | Typisk bruk |
|----|-------------|
| **IP20** | Tørt innendørs (standard kapsling) |
| **IP44** | Sprut — bad sone 2, utendørs beskyttet |
| **IP54** | Støv + sprut |
| **IP65** | Støvtett, vannstråler — utendørs, industri |
| **IP67** | Kort nedsenking |

**Våtrom soner (NEK 400-722):**

| Sone | Område | Spenning | Utstyr |
|------|--------|----------|--------|
| **0** | Inne i badekar/dusjbrett | **Kun SELV ≤ 12 V AC** | Ingen 230 V |
| **1** | Over kar til dusjhode (vertikal sone) | 230 V svært begrenset | IPX4+, fast montert, RCD |
| **2** | 60 cm horisontalt fra sone 1 | 230 V med krav | IP44+, 30 mA RCD, riktig plassering |
| **Utenfor** | Resten av rommet | Normal krav | 30 mA RCD anbefalt/krav |

**Sone 0:** Ingen stikkontakter. Ingen 230 V. Kun SELV (f.eks. 12 V belysning via separat trafo).

**Sone 1 og 2:** Fast tilkoblet utstyr (lampe, vifte) med riktig IP. Stikkontakter unngås i sone 1; i sone 2 kun med RCD og riktig høyde.

**Ytre påvirkninger (NEK 700-514):** Temperatur, fukt, korrosjon, støt, mekanisk belastning — påvirker valg av kapsling, materiale og forlegning.

**Utendørs:** Minst IP44, gjerne IP65 for utsatte punkter. Korrosjonsbestandig materiell (rustfritt, galvanisert).

---

### Praktisk eksempel

Du skal montere stikkontakt på bad. Veggen er **45 cm** fra dusjvegg (innenfor sone 2).

**Krav:**

1. **IP44** minimum på stikkontakt
2. **30 mA RCD** på kursen
3. Plassering **utenfor sone 1** — 45 cm fra dusj kan være sone 2
4. **Ikke** i sone 0 eller 1
5. Høyde typisk minst **25 cm** over gulv (unngå direkte sprut)

**Feil:** Standard IP20 stikkontakt i dusjsonen — **ulovlig og farlig**.

---

### Regneeksempel — Sonegrenser

Bad er **2 m bredt**. Dusj i hjørnet. Sone 2 strekker seg **60 cm** horisontalt fra dusjvegg.

**Tilgjengelig vegg 80 cm fra dusj:**

80 cm > 60 cm → **utenfor sone 2**

→ Normal IP20 kan vurderes, men **30 mA RCD** kreves fortsatt for stikkontakter i bad (generelt krav).

**Vegg 50 cm fra dusj:**

50 cm < 60 cm → **i sone 2**

→ **IP44** + RCD + vurder plassering.

---

### Typiske feil på teoriprøven

- Tror IP44 er «vanntett» (det er sprutbeskyttet)
- Plasserer 230 V stikk i sone 0 eller 1
- Glemmer RCD-krav i våtrom
- Forveksler sone 1 og 2 avstander
- Tror IP20 er OK på bad
- Glemmer utendørs krav (IP44/IP65)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «IP44 = vanntett» | IP44 = **sprut** — ikke nedsenking |
| «230 V OK i badekar» | **Sone 0 = kun SELV ≤ 12 V** |
| «Bad = samme krav overalt» | **Soner** bestemmer krav |
| «IP65 bare industri» | IP65 brukes **utendørs** |
| «RCD ikke nødvendig på bad» | **30 mA RCD** er standard krav |

---

### Huskeregler

- **Sone 0 = ingen 230 V** — kun SELV
- **IP44** minimum i sone 2 og utendørs
- **30 mA RCD** i våtrom
- Velg IP etter **miljø**, ikke pris
- Sone 2 = **60 cm** horisontalt fra dusj
- Utendørs = høyere IP + korrosjonsbestandig

---

### Hva sensor forventer at du kan

- Tegne/ beskrive soner 0, 1, 2 på bad
- Tolke IP44, IP65 osv.
- Velge riktig utstyr til gitt sone
- Begrunne SELV i sone 0
- Koble ytre påvirkninger til materiellvalg
- Referere til NEK 400-722

---

### Oppsummering

IP og våtromssoner er høyfrekvent eksamensstoff. Du må kunne sonene, IP-tolkning, og krav til spenning/RCD. Husk: sone 0 er absolutt — aldri 230 V i badekar.

---

## Vedlegg

### Neste steg (Sprint B i gap-analyse)

Følgende 10 leksjoner er neste i køen for utvidelse:

`fel-innledning` · `inntak-kurser` · `fordelingstavle` · `isolasjonsmotstand` · `maleinstrumenter` · `risikovurdering` · `verneutstyr` · `arbeid-ved-spenning` · `elektriske-storrelser` · `sikker-maling`

### Integrasjon i app

Denne filen er **teoriutkast for faglig review**. Etter godkjenning importeres innhold til `supabase/seed/phase1_lessons_content.sql` med `metadata.content_version: "2.0.0"`. Ingen quiz endres før teori er godkjent.

### Referanser

- [THEORY_GAP_ANALYSIS.md](./THEORY_GAP_ANALYSIS.md)
- [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md)
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md)
- NEK 400 (lavspenningsanlegg)
- FEL — Forskrift om elektriske lavspenningsanlegg
